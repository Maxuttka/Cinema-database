CREATE TABLE Movies (
    movie_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    duration INT NOT NULL,
    genre VARCHAR(200) NOT NULL,
    release_date DATE NOT NULL
);
