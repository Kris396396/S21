CREATE OR REPLACE FUNCTION fnc_fib(n integer DEFAULT 10)
	RETURNS bigint AS 
$$
BEGIN
	IF n=0
		THEN RETURN 0;
	ELSIF n = 1 OR n = 2 
		THEN RETURN 1;
	ELSE 
		RETURN fnc_fib(n-1) + fnc_fib(n-2);
	END IF;
END;
$$
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop integer DEFAULT 10)
    RETURNS TABLE (fibonacci bigint) AS 
$$
BEGIN
    RETURN QUERY
    SELECT fnc_fib(i)
	FROM generate_series(0,pstop) AS i;
END;
$$
LANGUAGE 'plpgsql';

SELECT * FROM fnc_fibonacci(20);

SELECT * FROM fnc_fibonacci();
