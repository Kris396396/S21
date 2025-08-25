WITH not_order AS 
    (SELECT id AS menu_id
    FROM menu
    WHERE NOT EXISTS (SELECT id FROM person_order po WHERE po.menu_id = menu.id)
    ORDER BY menu_id)
SELECT menu.pizza_name, menu.price, pz.name AS pizzeria_name
FROM not_order
    JOIN menu 
    ON not_order.menu_id = menu.id
    JOIN pizzeria pz 
    ON menu.pizzeria_id = pz.id
ORDER BY pizza_name, price;