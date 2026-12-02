SELECT student_id, exam_id, score
FROM
(SELECT student_id, exam_id, score, 
ROW_NUMBER() OVER(PARTITION BY student_id ORDER BY score DESC, exam_id) AS row_num
FROM exam_results)
WHERE row_num = 1;