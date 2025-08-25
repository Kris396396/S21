CREATE OR REPLACE FUNCTION fnc_persons(pgender varchar DEFAULT 'female')
	RETURNS TABLE (
        id bigint ,
		name varchar ,
		age integer ,
		gender varchar ,
		address varchar
) 
AS $$
BEGIN
	RETURN QUERY
	SELECT 
		*
	FROM person p
	WHERE p.gender = pgender;
END;
$$
LANGUAGE 'plpgsql';

select *
from fnc_persons(pgender := 'male');

select *
from fnc_persons();
