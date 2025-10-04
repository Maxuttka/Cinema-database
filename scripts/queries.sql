-- Получить список фильмов определенного жанра вышедших после 2000 года
SELECT title, genre, release_date
FROM Movies
WHERE genre = 'Боевик' AND release_date > '2000-01-01';

-- Подсчитать количество сеансов для каждого фильма
SELECT m.title, COUNT(s.session_id) AS session_count
FROM Movies m
JOIN Sessions s ON m.movie_id = s.movie_id
GROUP BY m.title
ORDER BY session_count DESC;

-- Найти фильмы у которых количество сеансов больше 2
SELECT m.title, COUNT(s.session_id) AS session_count
FROM Movies m
JOIN Sessions s ON m.movie_id = s.movie_id
GROUP BY m.title
HAVING COUNT(s.session_id) > 2;

-- Найти топ 5 клиентов с наибольшим количеством купленных билетов
SELECT c.name, COUNT(t.ticket_id) AS ticket_count
FROM Customers c
JOIN Tickets t ON c.customer_id = t.customer_id
GROUP BY c.name
ORDER BY ticket_count DESC
LIMIT 5;

-- Найти фильмы у которых нет сеансов
SELECT m.title
FROM Movies m
LEFT JOIN Sessions s ON m.movie_id = s.movie_id
WHERE s.session_id IS NULL;

-- Найти всех залы и соответствующие им сеансы (включая залы без сеансов)
SELECT h.name AS hall_name, s.session_id, s.start_time
FROM Halls h
RIGHT JOIN Sessions s ON h.hall_id = s.hall_id;

-- Найти всех клиентов и билеты (включая клиентов без билетов и билеты без владельцев)
SELECT c.name, t.ticket_id, t.price
FROM Customers c
FULL JOIN Tickets t ON c.customer_id = t.customer_id;

-- Использование скалярного подзапроса: Найти клиентов купивших билеты дороже средней цены
SELECT name FROM Customers
WHERE customer_id IN (
    SELECT customer_id FROM Tickets WHERE price > (SELECT AVG(price) FROM Tickets)
);

-- Использование не скалярного подзапроса: Найти всех клиентов которые купили билеты на фильмы жанра 'Драма'
SELECT name FROM Customers
WHERE customer_id IN (
    SELECT DISTINCT t.customer_id FROM Tickets t
    JOIN Sessions s ON t.session_id = s.session_id
    JOIN Movies m ON s.movie_id = m.movie_id
    WHERE m.genre = 'Драма'
);

-- Найти все билеты которые дороже хотя бы одного билета из сеанса 1
SELECT * FROM Tickets
WHERE price > ANY (
    SELECT price FROM Tickets WHERE session_id = 1
);

-- Найти всех клиентов которые купили хотя бы один билет
SELECT name FROM Customers c
WHERE EXISTS (
    SELECT * FROM Tickets t WHERE t.customer_id = c.customer_id
);

-- Найти клиентов с одинаковыми номерами телефонов
SELECT c1.name, c2.name, c1.phone
FROM Customers c1
JOIN Customers c2 ON c1.phone = c2.phone AND c1.customer_id <> c2.customer_id;

-- Нумерация билетов по сеансам
SELECT t.ticket_id, t.session_id,
       ROW_NUMBER() OVER (PARTITION BY t.session_id) AS rank
FROM Tickets t;

-- Найти билеты цена которых выше среднего в этом сеансе
SELECT * FROM (
    SELECT ticket_id, session_id, price,
           AVG(price) OVER (PARTITION BY session_id) AS avg_price
    FROM Tickets
) WHERE price > avg_price;

-- Определить предыдущую цену билета в данном сеансе
SELECT ticket_id, session_id, price,
           LAG(price) OVER (PARTITION BY session_id) AS prev_price
FROM Tickets;
