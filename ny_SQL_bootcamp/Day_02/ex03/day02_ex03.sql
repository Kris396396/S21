WITH d AS
    (SELECT d::date
    FROM generate_series('2022-01-01', '2022-01-10', interval '1 day') AS d)
SELECT d::date AS missing_date
FROM 
    (SELECT * FROM person_visits pv WHERE person_id IN (1,2)) as pv 
RIGHT JOIN d as d 
ON pv.visit_date = d
WHERE pv.id is null
ORDER BY 1;