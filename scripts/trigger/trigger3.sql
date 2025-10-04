-- Скидка для клиента(если клиент купил больше 5 билетов, то на новый делается скидка 10%)
CREATE FUNCTION apply_discount()
RETURNS TRIGGER AS $$
DECLARE
    ticket_count INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO ticket_count
    FROM Tickets
    WHERE customer_id = NEW.customer_id;
    IF ticket_count > 5 THEN
        UPDATE Tickets
        SET price = NEW.price * 0.9
        WHERE ticket_id = NEW.ticket_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_apply_discount
AFTER INSERT ON Tickets
FOR EACH ROW
EXECUTE FUNCTION apply_discount();
