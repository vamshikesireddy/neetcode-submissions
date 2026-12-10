-- Write your query below
WITH CTE_result AS
(
SELECT o.customer_id AS customer_id, 
DATE_TRUNC('month', o.order_date) AS sales_month, 
SUM(o.quantity * p.price )AS total_spent,
ROW_NUMBER() OVER (PARTITION BY customer_id) AS rn
FROM orders o
JOIN product p
    ON o.product_id = p.product_id
WHERE o.order_date >= '2020-06-01' AND o.order_date < '2020-08-01'
GROUP BY 1,2
HAVING SUM(o.quantity * p.price ) >= 100
)


SELECT r.customer_id AS customer_id, c.name as name
FROM CTE_result as r
JOIN customers c
ON r.customer_id = c.customer_id
WHERE r.rn > 1
;

