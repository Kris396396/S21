CREATE OR REPLACE FUNCTION func_minimum(arr NUMERIC[])
	RETURNS NUMERIC AS 
$$
BEGIN
	RETURN(    
		SELECT MIN(num) 
	    FROM unnest(arr) AS num
	);
END;
$$
LANGUAGE 'plpgsql';

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -2.0, 36.0, 4.4]);
