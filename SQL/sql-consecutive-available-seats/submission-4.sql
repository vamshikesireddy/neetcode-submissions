-- Write your query below
SELECT seat_id
FROM
(
SELECT seat_id, free,
LAG(free, 1, 0) OVER() as lag_seat,
LEAD(free, 1, 0) OVER() as lead_seat
FROM cinema)
WHERE free = 1 AND (lag_seat = 1 or lead_seat = 1); 