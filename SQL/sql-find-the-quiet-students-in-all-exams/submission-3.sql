-- Write your query below
WITH final_id AS(
    SELECT student_id
    FROM
    (
        SELECT exam_id, student_id, score,
        CASE 
            WHEN score != MAX(score) OVER(PARTITION BY exam_id) AND 
                score != MIN(score) OVER(PARTITION BY exam_id) THEN 'quite'
            ELSE 'Not quite'
        END AS ans,
        CASE 
            WHEN score = MAX(score) OVER(PARTITION BY exam_id) OR 
                score = MIN(score) OVER(PARTITION BY exam_id) THEN 1
            ELSE 0
        END AS ans_1
        FROM exam
    )
    GROUP BY student_id
    HAVING sum(ans_1) = 0
    ORDER BY 1
)

SELECT f.student_id, s.student_name
FROM final_id f
JOIN student s
    ON f.student_id = s.student_id
;