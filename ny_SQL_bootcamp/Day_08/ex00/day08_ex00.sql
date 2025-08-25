-- Session #1
BEGIN;
UPDATE pizzeria
SET rating = 5 WHERE name = 'Pizza Hut';

-- Session #1
-- рейтинг у пиццы Pizza Hut в таблице pizzeria в session #1 
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2
-- рейтинг у пиццы Pizza Hut в таблице pizzeria в session #1 
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
-- коммитим изменения
COMMIT;

-- Session #2
-- новый рейтинг в session #2 после коммита в Session #1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';