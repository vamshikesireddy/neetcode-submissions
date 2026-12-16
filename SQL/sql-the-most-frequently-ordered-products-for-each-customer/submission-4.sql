-- Write your query below


WITH most_orders AS
(
SELECT customer_id, product_id,
RANK() OVER(PARTITION BY customer_id ORDER BY COUNT(product_id) DESC) as rn
FROM orders
GROUP BY 1,2)


SELECT m.customer_id, m.product_id, p.product_name
FROM most_orders m
JOIN products p
    ON m.product_id = p.product_id
JOIN customers c
    ON m.customer_id = c.customer_id
WHERE rn = 1 
;