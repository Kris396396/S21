WITH
    male AS 
        (SELECT pz.name AS pizzeria_name
        FROM person_order po
        JOIN menu m
            ON po.menu_id = m.id
        JOIN pizzeria pz
            ON m.pizzeria_id = pz.id
        JOIN person p
            ON po.person_id = p.id
        WHERE gender = 'male'),
    female AS 
        (SELECT pz.name AS pizzeria_name
        FROM person_order po
        JOIN menu m
            ON po.menu_id = m.id
        JOIN pizzeria pz
            ON m.pizzeria_id = pz.id
        JOIN person p
            ON po.person_id = p.id
        WHERE gender = 'female'),
    male_only AS 
        (SELECT * FROM male
        EXCEPT
        SELECT * FROM female),
    female_only AS 
        (SELECT * FROM female
        EXCEPT
        SELECT * FROM male)
SELECT *
FROM male_only
UNION
SELECT *
FROM female_only
ORDER BY pizzeria_name;