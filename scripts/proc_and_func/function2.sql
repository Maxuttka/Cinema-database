-- Колличество купленных билетов для конкретного клиента
CREATE FUNCTION customer_tickets_count(
    p_customer_id INT
) 
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    t INT;
BEGIN
    SELECT COUNT(*) INTO t
    FROM Tickets
    WHERE customer_id = p_customer_id;
    RETURN t;
END;
$$;
