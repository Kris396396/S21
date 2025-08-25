COMMENT ON table person_discounts
    IS 'Таблица со скидками для клиента по каждой пиццерии';

COMMENT ON column person_discounts.id
	IS 'id - идентификатор';

COMMENT ON column person_discounts.person_id
	IS 'person_id - идентификатор клиента';

COMMENT ON column person_discounts.pizzeria_id
	IS 'pizzeria_id - идентификатор пиццерии';

COMMENT ON column person_discounts.discount
	IS 'discount - скидка от 0 до 100 для клиента по каждой пиццерии';