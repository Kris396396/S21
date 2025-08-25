SELECT missing_date::date 
FROM generate_series('2022-01-01', '2022-01-10', interval '1 day') AS missing_date
LEFT JOIN 
    (SELECT * 
    FROM person_visits pv
    WHERE (pv.person_id = '1' OR pv.person_id = '2') AND (pv.visit_date BETWEEN '2022-01-01' AND '2022-01-10')) table2
ON (missing_date = table2.visit_date)
WHERE visit_date is NULL
ORDER BY 1;