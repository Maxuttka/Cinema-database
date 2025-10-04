-- Проверка что стоимость билета положительная
CREATE FUNCTION check_ticket_price()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.price <= 0 THEN
        RAISE EXCEPTION 'Ticket price must be positive';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_ticket_price
BEFORE INSERT ON Tickets
FOR EACH ROW
EXECUTE FUNCTION check_ticket_price();
