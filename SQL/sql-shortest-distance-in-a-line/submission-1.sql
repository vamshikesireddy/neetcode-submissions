-- Write your query below
SELECT MIN(shortest) as shortest
FROM
(
SELECT x, ABS(x - LEAD(x,1,0) OVER()) AS shortest
FROM point);