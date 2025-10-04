CREATE TABLE Tickets (
    ticket_id SERIAL PRIMARY KEY,
    session_id INT NOT NULL,
    customer_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    price DECIMAL(8, 2) NOT NULL,
    FOREIGN KEY (session_id) REFERENCES Sessions(session_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
