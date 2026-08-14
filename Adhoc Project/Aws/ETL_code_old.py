import sys
from awsglue.transforms import *
from awsglue.utils import getResolvedOptions
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job
from pyspark.sql import SparkSession
from pyspark.sql.functions import (
    col, trim, upper, when, lit, regexp_replace, regexp_extract, length,
    row_number, coalesce
)
from pyspark.sql.types import StringType, BooleanType
from pyspark.sql.window import Window

## @params: [JOB_NAME]
args = getResolvedOptions(sys.argv, ['JOB_NAME'])

# Initialize Spark with Iceberg configurations
spark = SparkSession.builder \
    .config("spark.sql.extensions", "org.apache.iceberg.spark.extensions.IcebergSparkSessionExtensions") \
    .config("spark.sql.catalog.glue_catalog", "org.apache.iceberg.spark.SparkCatalog") \
    .config("spark.sql.catalog.glue_catalog.warehouse", "s3://com7data-silver/detail-sale/") \
    .config("spark.sql.catalog.glue_catalog.catalog-impl", "org.apache.iceberg.aws.glue.GlueCatalog") \
    .config("spark.sql.catalog.glue_catalog.io-impl", "org.apache.iceberg.aws.s3.S3FileIO") \
    .getOrCreate()

sc = spark.sparkContext
glueContext = GlueContext(sc)
job = Job(glueContext)
job.init(args['JOB_NAME'], args)

# =============================================================================
# EXTRACT: Read from Bronze layer (CSV)
# =============================================================================
source_path = "s3://com7data-bronze/detail-sale/ITEC Item.csv"

df_raw = spark.read \
    .option("header", "true") \
    .option("inferSchema", "false") \
    .option("quote", '"') \
    .option("escape", '"') \
    .option("multiLine", "true") \
    .option("encoding", "UTF-8") \
    .csv(source_path)

print(f"[EXTRACT] Raw record count: {df_raw.count()}")
print(f"[EXTRACT] Columns: {df_raw.columns}")

# =============================================================================
# TRANSFORM: Clean and standardize data
# =============================================================================

# Rename columns to snake_case (remove special chars)
df = df_raw \
    .withColumnRenamed("ItemId", "item_id") \
    .withColumnRenamed("ItemName", "item_name") \
    .withColumnRenamed("CategoryName", "category_name") \
    .withColumnRenamed("SubCategoryName", "sub_category_name") \
    .withColumnRenamed("Model/Series", "model_series") \
    .withColumnRenamed("Brand", "brand")

# --- Trim whitespace ---
for c in df.columns:
    df = df.withColumn(c, trim(col(c)))

# --- Handle NULL string values ---
for c in df.columns:
    df = df.withColumn(c, when(col(c) == "NULL", lit(None)).otherwise(col(c)))

# --- Standardize Brand ---
df = df.withColumn("brand_clean", upper(trim(col("brand"))))
# Remove trailing/leading whitespace artifacts
df = df.withColumn("brand_clean", regexp_replace(col("brand_clean"), r"\s+", " "))

# --- Parse & Classify item_id ---
# Extract base_item_id: strip known suffixes (D7, -FA, -D, etc.)
df = df.withColumn(
    "base_item_id",
    regexp_replace(col("item_id"), r"(D7|-FA|-D|D)$", "")
)

# Classify item_id_type based on pattern
df = df.withColumn(
    "item_id_type",
    when(col("item_id").rlike(r"^\d{12,15}$"), lit("BARCODE"))
    .when(col("item_id").rlike(r"^\d{12,15}D7$"), lit("BARCODE_DEMO"))
    .when(col("item_id").rlike(r"^\d{12,15}-FA$"), lit("BARCODE_FA"))
    .when(col("item_id").rlike(r"^\d{9,15}"), lit("NUMERIC_CODE"))
    .when(col("item_id").rlike(r"^BBP"), lit("BBP"))
    .when(col("item_id").rlike(r"^COMSETDIY"), lit("BUNDLE"))
    .when(col("item_id").rlike(r"^TRADEUP"), lit("TRADEUP"))
    .when(col("item_id").rlike(r"^SERV"), lit("SERVICE"))
    .when(col("item_id").rlike(r"^A\d{3,}|^A_"), lit("APPLE_CODE"))
    .otherwise(lit("OTHER"))
)

# Extract item_id_suffix (D7, FA, etc.)
df = df.withColumn(
    "item_id_suffix",
    when(col("item_id").rlike(r"D7$"), lit("D7"))
    .when(col("item_id").rlike(r"-FA$"), lit("FA"))
    .when(col("item_id").rlike(r"-D$"), lit("D"))
    .otherwise(lit(None))
)

# Flag invalid/suspicious item_ids (contains spaces, quotes, Thai chars, or too short)
df = df.withColumn(
    "is_valid_item_id",
    when(col("item_id").rlike(r'["\s]'), lit(False))
    .when(length(col("item_id")) < 3, lit(False))
    .when(col("item_id").rlike(r"[\u0E00-\u0E7F]"), lit(False))
    .otherwise(lit(True))
)

print(f"[TRANSFORM] item_id_type distribution:")
df.groupBy("item_id_type").count().orderBy(col("count").desc()).show(15)
print(f"[TRANSFORM] Invalid item_id count: {df.filter(col('is_valid_item_id') == False).count()}")

# --- Classify product type ---
df = df.withColumn(
    "is_demo",
    when(col("item_name").startswith("D7@"), lit(True))
    .when(col("category_name").contains("Demo"), lit(True))
    .when(col("category_name") == "BTB Demo", lit(True))
    .otherwise(lit(False))
)

df = df.withColumn(
    "is_service",
    when(col("category_name").isin("Service", "Smile"), lit(True))
    .when(col("brand_clean") == "SERVICE", lit(True))
    .otherwise(lit(False))
)

df = df.withColumn(
    "is_promo",
    when(col("category_name").isin("Promo Operator", "Reserve"), lit(True))
    .otherwise(lit(False))
)

df = df.withColumn(
    "product_status",
    when(col("is_demo"), lit("DEMO"))
    .when(col("is_service"), lit("SERVICE"))
    .when(col("is_promo"), lit("PROMO"))
    .otherwise(lit("ACTIVE"))
)

# --- Standardize Category ---
df = df.withColumn("category_clean", trim(upper(col("category_name"))))
df = df.withColumn("sub_category_clean", trim(upper(col("sub_category_name"))))

# --- Clean item_name (remove D7@ prefix for clean name) ---
df = df.withColumn(
    "item_name_clean",
    when(col("item_name").startswith("D7@ "), regexp_replace(col("item_name"), r"^D7@ ", ""))
    .when(col("item_name").startswith("D7@"), regexp_replace(col("item_name"), r"^D7@", ""))
    .otherwise(col("item_name"))
)

# --- Deduplication ---
# Keep one record per item_id, prioritize: ACTIVE > DEMO > SERVICE > PROMO
# If same status, keep the one with more complete data (non-null fields)
status_priority = when(col("product_status") == "ACTIVE", lit(1)) \
    .when(col("product_status") == "DEMO", lit(2)) \
    .when(col("product_status") == "SERVICE", lit(3)) \
    .when(col("product_status") == "PROMO", lit(4)) \
    .otherwise(lit(5))

# Score completeness: count non-null fields
completeness_score = (
    when(col("brand").isNotNull(), lit(1)).otherwise(lit(0)) +
    when(col("model_series").isNotNull(), lit(1)).otherwise(lit(0)) +
    when(col("category_name").isNotNull(), lit(1)).otherwise(lit(0)) +
    when(col("sub_category_name").isNotNull(), lit(1)).otherwise(lit(0))
)

window_spec = Window.partitionBy("item_id").orderBy(
    status_priority.asc(),
    completeness_score.desc()
)

df = df.withColumn("_row_num", row_number().over(window_spec))

dedup_count_before = df.count()
df = df.filter(col("_row_num") == 1).drop("_row_num")
dedup_count_after = df.count()
print(f"[DEDUP] Before: {dedup_count_before}, After: {dedup_count_after}, Removed: {dedup_count_before - dedup_count_after}")

# --- Select final columns ---
df_final = df.select(
    col("item_id"),
    col("base_item_id"),
    col("item_id_type"),
    col("item_id_suffix"),
    col("is_valid_item_id"),
    col("item_name"),
    col("item_name_clean"),
    col("category_name"),
    col("category_clean"),
    col("sub_category_name"),
    col("sub_category_clean"),
    col("model_series"),
    col("brand"),
    col("brand_clean"),
    col("product_status"),
    col("is_demo"),
    col("is_service"),
    col("is_promo")
)

print(f"[TRANSFORM] Final record count: {df_final.count()}")
print(f"[TRANSFORM] Product status distribution:")
df_final.groupBy("product_status").count().show()

# =============================================================================
# LOAD: Write to Silver layer as Apache Iceberg
# =============================================================================

# Drop existing table to recreate with new schema
spark.sql("DROP TABLE IF EXISTS glue_catalog.com7_silver.itec_item")

# Create Iceberg table if not exists
spark.sql("""
    CREATE TABLE IF NOT EXISTS glue_catalog.com7_silver.itec_item (
        item_id STRING,
        base_item_id STRING,
        item_id_type STRING,
        item_id_suffix STRING,
        is_valid_item_id BOOLEAN,
        item_name STRING,
        item_name_clean STRING,
        category_name STRING,
        category_clean STRING,
        sub_category_name STRING,
        sub_category_clean STRING,
        model_series STRING,
        brand STRING,
        brand_clean STRING,
        product_status STRING,
        is_demo BOOLEAN,
        is_service BOOLEAN,
        is_promo BOOLEAN
    )
    USING iceberg
    LOCATION 's3://com7data-silver/detail-sale/itec_item/'
    TBLPROPERTIES (
        'table_type' = 'ICEBERG',
        'format' = 'parquet',
        'write.format.default' = 'parquet',
        'write.parquet.compression-codec' = 'snappy'
    )
""")

# Write data using overwrite (full refresh)
df_final.writeTo("glue_catalog.com7_silver.itec_item") \
    .overwritePartitions()

print("[LOAD] Data written to Iceberg table: glue_catalog.com7_silver.itec_item")
print("[LOAD] Location: s3://com7data-silver/detail-sale/itec_item/")

job.commit()
print("[DONE] ETL Job completed successfully.")