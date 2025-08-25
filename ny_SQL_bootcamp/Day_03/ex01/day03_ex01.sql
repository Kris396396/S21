SELECT id AS menu_id
FROM menu
WHERE NOT EXISTS (SELECT id FROM person_order po WHERE po.menu_id = menu.id)
ORDER BY menu_id;