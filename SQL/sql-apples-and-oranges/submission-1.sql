-- Write your query below
SELECT sale_date, diff
FROM
(
SELECT sale_date,  
sold_num - LEAD(sold_num) OVER(PARTITION BY sale_date) AS diff
FROM sales)
WHERE diff IS NOT NULL
;
