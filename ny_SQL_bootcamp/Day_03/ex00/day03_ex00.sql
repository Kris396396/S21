SELECT menu.pizza_name, menu.price, pizzeria.name AS pizzeria_name, pv.visit_date
FROM person_visits pv
JOIN person
  ON person.id = pv.person_id
JOIN menu
  ON pv.pizzeria_id = menu.pizzeria_id
JOIN pizzeria
  ON pv.pizzeria_id = pizzeria.id
WHERE person.name = 'Kate' and menu.price BETWEEN 800 AND 1000
ORDER BY 1,2,3