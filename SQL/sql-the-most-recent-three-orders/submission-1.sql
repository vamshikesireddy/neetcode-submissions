-- Write your query below
WITH latest_orders AS
(
SELECT customer_id, order_id, order_date
FROM
(
SELECT customer_id, order_id, order_date,
DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY order_date DESC) as rank
FROM orders
)
WHERE rank <=3
)

SELECT c.name as customer_name, l.customer_id, l.order_id, l.order_date
FROM latest_orders l
JOIN customers c
    ON l.customer_id = c.customer_id
ORDER BY 1,2,4 DESC;