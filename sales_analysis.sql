```sql
-- =========================================
-- SALES DATA ANALYSIS PROJECT
-- =========================================


-- 1. GENERAL SALES ANALYSIS

SELECT
    COUNT(*) AS total_orders,
    SUM(amount) AS total_revenue,
    AVG(amount) AS average_order,
    MAX(amount) AS highest_order,
    MIN(amount) AS lowest_order
FROM Orders;


-- 2. PRODUCT SALES ANALYSIS

SELECT
    product,
    COUNT(*) AS total_sold,
    SUM(amount) AS total_revenue
FROM Orders
GROUP BY product
ORDER BY total_revenue DESC;


-- 3. CUSTOMER ANALYSIS

SELECT
    Customers.name,
    COUNT(Orders.order_id) AS total_orders,
    SUM(Orders.amount) AS total_spent,
    AVG(Orders.amount) AS average_order
FROM Customers
INNER JOIN Orders
ON Customers.id = Orders.customer_id
GROUP BY Customers.id, Customers.name
ORDER BY total_spent DESC;


-- 4. MONTHLY SALES ANALYSIS

SELECT
    strftime('%Y-%m', order_date) AS sales_month,
    COUNT(*) AS total_orders,
    SUM(amount) AS monthly_revenue
FROM Orders
GROUP BY sales_month
ORDER BY sales_month;


-- 5. TOP 3 CUSTOMERS

SELECT
    Customers.name,
    SUM(Orders.amount) AS total_spent
FROM Customers
INNER JOIN Orders
ON Customers.id = Orders.customer_id
GROUP BY Customers.id, Customers.name
ORDER BY total_spent DESC
LIMIT 3;


-- 6. CUSTOMERS WITHOUT ORDERS

SELECT
    Customers.name
FROM Customers
LEFT JOIN Orders
ON Customers.id = Orders.customer_id
WHERE Orders.customer_id IS NULL;


-- 7. RUNNING TOTAL

SELECT
    order_id,
    amount,
    SUM(amount) OVER(ORDER BY order_id) AS running_total
FROM Orders;


-- 8. AVERAGE ORDER ANALYSIS

SELECT
