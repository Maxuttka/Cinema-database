-- Рассписание сеансов с фильмами и залами
CREATE VIEW session_schedule AS
SELECT 
    s.session_id AS session_id,
    m.title AS film,
    h.name AS hall,
    s.start_time
FROM 
    Sessions s
JOIN 
    Movies m ON s.movie_id = m.movie_id
JOIN 
    Halls h ON s.hall_id = h.hall_id
ORDER BY
    s.start_time;
