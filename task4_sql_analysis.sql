
-- Task 4 SQL Queries

-- 1. Sample rows
SELECT * FROM customers LIMIT 5;

-- 2. Count by state
SELECT customer_state, COUNT(*) FROM customers GROUP BY customer_state;

-- 3. Filter SP customers
SELECT customer_city, customer_state FROM customers WHERE customer_state='SP';

-- 4. Aggregates
SELECT customer_state, COUNT(*) AS total_customers, AVG(customer_zip_code_prefix) AS avg_zip_prefix
FROM customers GROUP BY customer_state;

-- 5. Subquery example
SELECT customer_state, customer_city, total_customers
FROM (
  SELECT customer_state, customer_city, COUNT(*) AS total_customers
  FROM customers GROUP BY customer_state, customer_city
)
WHERE total_customers > 1;

-- 6. Join example
SELECT c.customer_city, c.customer_state, s.region
FROM customers c INNER JOIN states s
  ON c.customer_state = s.state_code;

-- 7. View and index
CREATE VIEW sp_customers AS SELECT * FROM customers WHERE customer_state='SP';
CREATE INDEX idx_state ON customers(customer_state);
