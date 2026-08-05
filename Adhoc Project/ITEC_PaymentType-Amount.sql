SELECT 
    ISNULL(vip.ประเภท,'Total') AS Type,
    COUNT(*)                     AS จำนวนรายการ,
    FORMAT(SUM(vip.[จำนวนเงินที่ได้รับ]),'N0') AS ยอดเงินรวม  -- แปลงเป็น number พร้อมคอมม่า
FROM [PROJECT_1].[dbo].[view_itec_payment] vip
WHERE vip.[Create Time] BETWEEN '2026-01-01' AND '2026-01-31'
GROUP BY vip.ประเภท
WITH ROLLUP
HAVING GROUPING(vip.ประเภท) = 0 OR vip.ประเภท IS NULL
ORDER BY 
    CASE WHEN vip.ประเภท IS NULL THEN 1 ELSE 0 END, 
    vip.ประเภท;