-- Быстро найти все версии данных для конкретного клиента
CREATE INDEX idx_history_by_customer
ON Customer_history (customer_id);
