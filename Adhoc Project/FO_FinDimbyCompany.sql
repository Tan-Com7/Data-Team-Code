SELECT tfdvs.CompanyName ,tfdvs.GroupCategoryCode , tfdvs.GroupCategoryName , tfdvs.CategoryCode , tfdvs.CategoryName , tfdvs.SubCategoryCode , tfdvs.SubCategoryName 
FROM syndpdev001.dbo.tm_FinDimValueSet tfdvs 
WHERE tfdvs.CompanyCode = '02'
AND tfdvs.SubCategoryCode IS NOT NULL 
ORDER BY tfdvs.SubCategoryCode ASC