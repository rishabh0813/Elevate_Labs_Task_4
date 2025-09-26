create database E_commerce;
use E_commerce;
SELECT 
    *
FROM
    ecommerce_orders
-- Use SELECT, WHERE, ORDER BY, GROUP BY
SELECT 
    brand, SUM(total_sales) AS total_revenue
FROM
    ecommerce_orders
GROUP BY brand
ORDER BY total_revenue DESC;
-- Write subqueries
SELECT 
    Customer_Name, SUM(total_sales) AS customer_spend
FROM
    ecommerce_orders
GROUP BY customer_name
HAVING SUM(total_sales) > (SELECT 
        AVG(total_sales)
    FROM
        ecommerce_orders);
SELECT 
    order_number, product, total_sales
FROM
    ecommerce_orders
WHERE
    total_sales > (SELECT 
            MAX(cost)
        FROM
            ecommerce_orders);
-- Use JOINS (INNER, LEFT, RIGHT)
CREATE TABLE state_info (
    State_Code VARCHAR(10) PRIMARY KEY,
    State_Name VARCHAR(100)
);

INSERT INTO state_info (State_Code, State_Name) VALUES
('AP', 'Andhra Pradesh'),
('AS', 'Assam'),
('BR', 'Bihar'),
('CG', 'Chhattisgarh'),
('DL', 'Delhi'),
('MH', 'Maharashtra'),
('TN', 'Tamil Nadu'),
('KA', 'Karnataka');

SELECT 
    e.Order_Number, e.Customer_Name, s.State_Name, e.Total_Sales
FROM
    ecommerce_orders e
        INNER JOIN
    state_info s ON e.State_Code = s.State_Code
ORDER BY e.Total_Sales DESC;

SELECT 
    e.Order_Number, e.Customer_Name, s.State_Name, e.Total_Sales
FROM
    ecommerce_orders e
        LEFT JOIN
    state_info s ON e.State_Code = s.State_Code
ORDER BY e.Order_Number;

SELECT 
    s.State_Name, e.Order_Number, e.Customer_Name, e.Total_Sales
FROM
    ecommerce_orders e
        RIGHT JOIN
    state_info s ON e.State_Code = s.State_Code
ORDER BY s.State_Name;

-- Aggregate functions (SUM, AVG)
-- Average sales per order
SELECT 
    AVG(total_sales) AS avg_sales_per_order
FROM
    ecommerce_orders;

-- Total revenue per category
SELECT 
    category, SUM(total_sales) AS revenue
FROM
    ecommerce_orders
GROUP BY category
ORDER BY revenue DESC;

-- Create Views for analysis
-- Monthly revenue view
CREATE VIEW monthly_revenue AS
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(total_sales) AS revenue
    FROM
        ecommerce_orders
    GROUP BY month;

-- Top customers view
CREATE VIEW top_customers AS
    SELECT 
        customer_name, SUM(total_sales) AS total_revenue
    FROM
        ecommerce_orders
    GROUP BY customer_name
    ORDER BY total_revenue DESC
    LIMIT 10;


















