-- =====================================================================
-- ITT117: Introduction to Data Science and Programming
-- Student: Najee Wright (ID# 20243401)
-- Lecturer: Stefan Watson
-- Dataset: Global Superstore (2011 - 2014)
-- Environment: SQLite / sqliteonline.com
-- =====================================================================

-- ---------------------------------------------------------------------
-- Relational Table Definitions (for multi-table JOIN analysis)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS orders (
    order_id VARCHAR(50) PRIMARY KEY,
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    market VARCHAR(50),
    region VARCHAR(50),
    year INT
);

CREATE TABLE IF NOT EXISTS order_items (
    item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales DECIMAL(12, 2),
    quantity INT,
    discount DECIMAL(5, 2),
    profit DECIMAL(12, 2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Note: Single-table queries below reference Superstore_Analysis1CleanedData
-- (imported/cleaned Superstore dataset).


-- ---------------------------------------------------------------------
-- Query 1: Category Comparison (Total Sales, Total Profit, Avg Profit)
-- Research Question: How do Sales and Profit compare across the three
-- main Categories (Office Supplies, Technology, Furniture)?
-- ---------------------------------------------------------------------
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit
FROM Superstore_Analysis1CleanedData
GROUP BY category
ORDER BY total_sales DESC;


-- ---------------------------------------------------------------------
-- Query 2: Discount Tier Impact on Orders, Sales, and Profit
-- Research Question: How does Discount affect Profit?
-- ---------------------------------------------------------------------
SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount (0%)'
        WHEN discount <= 0.20 THEN 'Low (1%-20%)'
        WHEN discount <= 0.50 THEN 'Medium (21%-50%)'
        ELSE 'High (>50%)'
    END AS discount_tier,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit
FROM Superstore_Analysis1CleanedData
GROUP BY discount_tier
ORDER BY avg_profit DESC;


-- ---------------------------------------------------------------------
-- Query 3: Market & Year Performance Trend (2011 - 2014)
-- Research Question: How did Sales and Profit change from 2011 to 2014
-- across different Markets or Regions?
-- ---------------------------------------------------------------------
SELECT
    market,
    year,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM Superstore_Analysis1CleanedData
GROUP BY market, year
ORDER BY market ASC, year ASC;


-- ---------------------------------------------------------------------
-- Query 4 (JOIN 1): Orders by Market and Shipping Mode
-- Joins 'orders' and 'order_items' on order_id to compare order count,
-- total sales, and total profit across markets and shipping modes.
-- ---------------------------------------------------------------------
SELECT
    o.market,
    o.ship_mode,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.market, o.ship_mode
ORDER BY o.market ASC, total_sales DESC;


-- ---------------------------------------------------------------------
-- Query 5 (JOIN 2): Annual Category Profit Above $50,000 (2011 - 2014)
-- Joins 'orders' and 'order_items' on order_id and uses HAVING to
-- filter category-year groups exceeding $50,000 in total profit.
-- ---------------------------------------------------------------------
SELECT
    o.year,
    oi.category,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.year, oi.category
HAVING SUM(oi.profit) > 50000
ORDER BY o.year ASC, total_profit DESC;