CREATE TABLE Customer_History (
    history_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    session_start TIMESTAMP NOT NULL,
    session_end TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
