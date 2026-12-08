-- Write your query below
SELECT left_operand, operator, right_operand,
CASE 
    WHEN operator = '=' THEN left_value = right_value
    WHEN operator = '>' THEN left_value > right_value
    WHEN operator = '<' THEN left_value < right_value
END as value
FROM
(
SELECT e.left_operand, v.value as left_value, e.operator, e.right_operand, v1.value as right_value
FROM expressions e
RIGHT JOIN variables v
    ON e.left_operand = v.name
RIGHT JOIN variables v1
    ON e.right_operand = v1.name
)
WHERE left_operand IS NOT NULL;