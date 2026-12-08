-- Write your query below
WITH p_volume as(
SELECT product_id, (width * length * height) AS volume
FROM products
)

SELECT w.name AS warehouse_name, SUM(w.units * p.volume) as volume
FROM warehouse w
JOIN p_volume as p
    ON w.product_id = p.product_id
GROUP BY 1
;