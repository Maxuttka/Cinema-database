-- Покупка билета для клиента на сеанс на указанное место
CREATE PROCEDURE buy_ticket(
    p_customer_id INT,
    p_session_id INT,
    p_seat_number VARCHAR(10),
    p_price DECIMAL(8, 2)
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Tickets (session_id, customer_id, seat_number, price)
    VALUES (p_session_id, p_customer_id,  p_seat_number, p_price);
END;
$$;
