
CREATE TABLE sales (
                       sale_id SERIAL PRIMARY KEY,
                       customer_id INT NOT NULL,
                       product_id INT NOT NULL,
                       sale_date DATE NOT NULL,
                       amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0)
);

INSERT INTO sales (customer_id, product_id, sale_date, amount)
VALUES
    (1, 101, '2025-01-10', 500000),
    (1, 102, '2025-01-15', 700000),
    (2, 101, '2025-01-20', 300000),
    (2, 103, '2025-01-25', 900000),
    (3, 102, '2025-02-01', 1200000);

CREATE VIEW customer_sales AS
SELECT customer_id, SUM(amount) AS total_sales
FROM sales
GROUP BY customer_id;

SELECT * FROM customer_sales
WHERE total_sales > 1000;