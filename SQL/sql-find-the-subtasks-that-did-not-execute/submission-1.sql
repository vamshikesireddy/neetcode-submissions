-- Write your query below

WITH RECURSIVE task_rec AS
(
    SELECT task_id, subtasks_count, 1 AS subtask_id
    FROM tasks
    UNION ALL
    SELECT t.task_id, t.subtasks_count , t.subtask_id + 1 
    FROM task_rec t
    WHERE t.subtask_id < t.subtasks_count

)

-- SELECT * FROM task_rec

SELECT task_id, subtask_id
FROM task_rec
WHERE (task_id, subtask_id)
NOT IN(
    SELECT task_id, subtask_id 
    FROM executed
)
ORDER BY 1,2
;