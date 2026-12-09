-- Write your query below

WITH CTE_tran AS
(
SELECT account, SUM(amount) AS balance
FROM transactions
GROUP BY 1
HAVING SUM(amount) > 10000
)

SELECT u.name as name, t.balance AS balance
FROM CTE_tran AS t
JOIN users u
    ON t.account = u.account
;

