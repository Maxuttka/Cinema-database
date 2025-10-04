-- Быстро найти занято ли место на конкретный сеанс
CREATE INDEX idx_session_seat
ON Tickets (session_id, seat_number);
