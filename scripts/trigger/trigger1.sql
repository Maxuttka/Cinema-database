-- Автоматическое обновнение таблицы customer_history при обновлении таблицы customers
CREATE FUNCTION update_customer_history()
RETURNS TRIGGER AS $$
BEGIN
    IF OLD.name <> NEW.name OR
       OLD.email <> NEW.email OR
       OLD.phone <> NEW.phone THEN
       UPDATE Customer_history
       SET session_end = CURRENT_DATE
       WHERE customer_id = OLD.customer_id AND session_end IS NULL;

       INSERT INTO Customer_History (customer_id, name, email, phone, session_start, session_end)
       VALUES (NEW.customer_id, NEW.name, NEW.email, NEW.phone, CURRENT_DATE, NULL);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_customer_history
AFTER UPDATE ON Customers
FOR EACH ROW
EXECUTE FUNCTION update_customer_history();
