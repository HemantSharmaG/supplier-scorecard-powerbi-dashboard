-- Create Database
CREATE DATABASE supplier_scorecard;
USE supplier_scorecard;

-- Suppliers Table
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100),
    category VARCHAR(50),
    region VARCHAR(50)
);

-- Purchase Orders Table
CREATE TABLE purchase_orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_id INT,
    order_date DATE,
    expected_delivery DATE,
    actual_delivery DATE,
    quantity_ordered INT,
    quantity_received INT,
    quantity_defective INT,
    order_value DECIMAL(10,2),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Insert Sample Suppliers
INSERT INTO suppliers (supplier_name, category, region) VALUES
('Alpha Parts Co', 'Electronics', 'North'),
('Beta Manufacturing', 'Mechanical', 'South'),
('Gamma Supplies', 'Raw Materials', 'East'),
('Delta Components', 'Electronics', 'West'),
('Epsilon Goods', 'Packaging', 'North');

-- Insert Sample Orders (last 12 months)
INSERT INTO purchase_orders (supplier_id, order_date, expected_delivery, actual_delivery, quantity_ordered, quantity_received, quantity_defective, order_value) VALUES
(1, '2025-03-01', '2025-03-10', '2025-03-10', 500, 500, 5, 12000),
(1, '2025-04-01', '2025-04-10', '2025-04-13', 300, 300, 2, 8000),
(2, '2025-03-05', '2025-03-15', '2025-03-15', 1000, 990, 10, 5000),
(2, '2025-05-01', '2025-05-10', '2025-05-08', 800, 800, 0, 6500),
(3, '2025-04-10', '2025-04-20', '2025-04-25', 2000, 1980, 50, 3000),
(3, '2025-06-01', '2025-06-10', '2025-06-15', 1500, 1500, 30, 4500),
(4, '2025-03-20', '2025-03-30', '2025-03-29', 700, 700, 3, 15000),
(4, '2025-07-01', '2025-07-10', '2025-07-10', 400, 398, 1, 9000),
(5, '2025-05-15', '2025-05-25', '2025-05-28', 3000, 2950, 60, 2000),
(5, '2025-08-01', '2025-08-10', '2025-08-10', 2500, 2500, 20, 2500),
(1, '2025-09-01', '2025-09-10', '2025-09-10', 600, 600, 4, 14000),
(2, '2025-10-01', '2025-10-10', '2025-10-12', 900, 895, 8, 5500),
(3, '2025-11-01', '2025-11-10', '2025-11-10', 1200, 1200, 15, 3800),
(4, '2025-12-01', '2025-12-10', '2025-12-09', 500, 500, 2, 11000),
(5, '2026-01-01', '2026-01-10', '2026-01-14', 2000, 1980, 45, 2200);

-- Create a View for Power BI 
CREATE VIEW vw_supplier_performance AS
SELECT 
    s.supplier_id,
    s.supplier_name,
    s.category,
    s.region,
    p.order_id,
    p.order_date,
    p.expected_delivery,
    p.actual_delivery,
    p.quantity_ordered,
    p.quantity_received,
    p.quantity_defective,
    p.order_value,
    CASE WHEN p.actual_delivery <= p.expected_delivery THEN 1 ELSE 0 END AS is_on_time,
    DATEDIFF(p.actual_delivery, p.expected_delivery) AS delivery_delay_days,
    (p.quantity_received - p.quantity_defective) AS quantity_accepted,
    ROUND((p.quantity_defective / p.quantity_received) * 100, 2) AS defect_rate_pct
FROM suppliers s
JOIN purchase_orders p ON s.supplier_id = p.supplier_id;