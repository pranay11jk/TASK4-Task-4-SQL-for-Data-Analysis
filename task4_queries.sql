

-- A. SELECT / WHERE / ORDER BY / GROUP BY
SELECT * FROM payments LIMIT 10;
SELECT order_id, payment_type, payment_value FROM payments;
SELECT * FROM payments WHERE payment_type = 'boleto';
SELECT * FROM payments ORDER BY payment_value DESC LIMIT 5;
SELECT payment_type, AVG(payment_value) AS avg_payment FROM payments GROUP BY payment_type;

-- B. JOINS (INNER, LEFT, RIGHT)
SELECT p.order_id, p.payment_value, pr.product_category
FROM payments p INNER JOIN products pr ON p.order_id = pr.order_id;
SELECT p.order_id, p.payment_value, pr.product_category
FROM payments p LEFT JOIN products pr ON p.order_id = pr.order_id;
SELECT pr.order_id, pr.product_category, p.payment_value
FROM products pr LEFT JOIN payments p ON p.order_id = pr.order_id;
SELECT p.payment_type, pr.product_category, p.payment_value
FROM payments p JOIN products pr ON p.order_id = pr.order_id WHERE p.payment_value > 100;
SELECT pr.product_category, COUNT(p.order_id) AS total_orders
FROM products pr LEFT JOIN payments p ON p.order_id = pr.order_id GROUP BY pr.product_category;

-- C. SUBQUERIES
SELECT order_id, payment_value FROM payments
WHERE payment_value > (SELECT AVG(payment_value) FROM payments);
SELECT DISTINCT payment_type FROM payments
WHERE payment_value = (SELECT MAX(payment_value) FROM payments);
SELECT * FROM payments
WHERE payment_value IN (SELECT payment_value FROM payments ORDER BY payment_value DESC LIMIT 3);
SELECT order_id, payment_installments FROM payments
WHERE payment_installments > (SELECT AVG(payment_installments) FROM payments);
SELECT * FROM payments WHERE order_id IN (SELECT order_id FROM products);

-- D. AGGREGATE FUNCTIONS
SELECT SUM(payment_value) AS total_revenue FROM payments;
SELECT AVG(payment_value) AS avg_payment FROM payments;
SELECT MAX(payment_value) AS max_pay, MIN(payment_value) AS min_pay FROM payments;
SELECT payment_type, COUNT(*) AS count_type FROM payments GROUP BY payment_type;
SELECT payment_installments, SUM(payment_value) AS total_value FROM payments GROUP BY payment_installments;

-- E. VIEWS
CREATE VIEW high_value_payments AS
SELECT * FROM payments WHERE payment_value > 100;
CREATE VIEW avg_payment_type AS
SELECT payment_type, AVG(payment_value) AS avg_value FROM payments GROUP BY payment_type;
CREATE VIEW product_payment_summary AS
SELECT pr.product_category, AVG(p.payment_value) AS avg_value
FROM payments p JOIN products pr ON p.order_id = pr.order_id GROUP BY pr.product_category;
CREATE VIEW total_by_installment AS
SELECT payment_installments, SUM(payment_value) AS total_value FROM payments GROUP BY payment_installments;
CREATE VIEW top5_payments AS
SELECT * FROM payments ORDER BY payment_value DESC LIMIT 5;

-- F. INDEX OPTIMIZATION
CREATE INDEX idx_order_id ON payments(order_id);
CREATE INDEX idx_payment_type ON payments(payment_type);
CREATE INDEX idx_payment_value ON payments(payment_value);
CREATE INDEX idx_product_category ON products(product_category);
DROP INDEX IF EXISTS idx_payment_type;

