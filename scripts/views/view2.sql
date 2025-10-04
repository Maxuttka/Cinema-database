-- Клиенты и их купленные билеты
CREATE VIEW clients_tickets AS
SELECT
    c.name AS customer,
    m.title AS film,
    h.name AS hall,
    s.start_time,
    t.seat_number,
    t.price
FROM
    Tickets t
JOIN
    Customers c ON t.customer_id = c.customer_id
JOIN
    Sessions s ON t.session_id = s.session_id
JOIN
    Movies m ON s.movie_id = m.movie_id
JOIN
    Halls h ON s.hall_id = h.hall_id
ORDER BY
    c.name, s.start_time;
