-- Проверяет занято ли место на определённый сеанс
CREATE FUNCTION is_seat_occupied(
    p_session_id INT,
    p_seat_number VARCHAR(10)
) 
RETURNS BOOLEAN
LANGUAGE plpgsql
AS $$
DECLARE
    seat INT;
BEGIN
    SELECT COUNT(*) INTO seat
    FROM Tickets
    WHERE session_id = p_session_id
      AND seat_number = p_seat_number;
    RETURN seat > 0;
END;
$$;
