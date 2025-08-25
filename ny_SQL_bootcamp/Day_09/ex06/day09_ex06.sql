CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(pperson varchar DEFAULT 'Dmitriy', pprice NUMERIC DEFAULT 500, pdate date DEFAULT '2022-01-08')
	RETURNS TABLE (pizzeria_name varchar
	)
AS $$
BEGIN
	RETURN QUERY
	SELECT 
		p."name" 
	FROM menu m 
	INNER JOIN pizzeria p ON p.id = m.pizzeria_id 
	INNER JOIN person_visits pv ON pv.pizzeria_id =m.pizzeria_id 
	INNER JOIN person per ON per.id = pv.person_id 
	WHERE pv.visit_date = pdate AND  per.name = pperson AND m.price < pprice;
END;
$$
LANGUAGE 'plpgsql';
	

select *
from fnc_person_visits_and_eats_on_date(pprice := 800);

select *
from fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');