-- Project 2: Retail Sales Analysis using MySQL
-- Stage 2.2: Database Creation
-- Author: Atharva Amardeep Kulkarni

	

CREATE TABLE IF NOT EXISTS retail_sales (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    discount DECIMAL(5,4) NOT NULL,
    sales DECIMAL(12,2) NOT NULL,
    cost DECIMAL(12,2) NOT NULL,
    unit_cost DECIMAL(12,2) NOT NULL,
    profit DECIMAL(12,2) NOT NULL,
    profit_margin DECIMAL(12,6) NOT NULL
);

-- Verify table creation
SHOW TABLES;

-- Verify table structure
DESCRIBE retail_sales;

-- Verify total number of columns
SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'retail_sales_db'
AND table_name = 'retail_sales';

-- Verify initial record count
SELECT COUNT(*) AS total_records
FROM retail_sales;

-- =============================================
-- Stage 2.4: Dataset Import Verification
-- =============================================

USE retail_sales_db;

-- Verify total imported records
SELECT COUNT(*) AS total_imported_records
FROM retail_sales;

-- Display first 10 records
SELECT *
FROM retail_sales
ORDER BY order_id
LIMIT 10;

-- Verify unique order IDs
SELECT COUNT(DISTINCT order_id) AS unique_order_ids
FROM retail_sales;

-- Verify date range
SELECT
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date
FROM retail_sales;

-- =============================================
-- Stage 2.5: SQL Data Validation
-- =============================================

USE retail_sales_db;

-- 1. Financial and structural validation

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_order_ids,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(cost), 2) AS total_cost,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(sales), 2) AS average_transaction_value,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS overall_profit_margin
FROM retail_sales;

-- 2. Check missing values

SELECT COUNT(*) AS records_with_missing_values
FROM retail_sales
WHERE order_id IS NULL
   OR order_date IS NULL
   OR customer_id IS NULL
   OR customer_name IS NULL
   OR region IS NULL
   OR category IS NULL
   OR product_name IS NULL
   OR quantity IS NULL
   OR unit_price IS NULL
   OR discount IS NULL
   OR sales IS NULL
   OR cost IS NULL
   OR unit_cost IS NULL
   OR profit IS NULL
   OR profit_margin IS NULL
   OR TRIM(order_id) = ''
   OR TRIM(customer_id) = ''
   OR TRIM(customer_name) = ''
   OR TRIM(region) = ''
   OR TRIM(category) = ''
   OR TRIM(product_name) = '';
   
   -- 3. Check duplicate order IDs

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 4. Validate profitable and loss-making transactions

SELECT
    SUM(CASE WHEN profit > 0 THEN 1 ELSE 0 END)
        AS profitable_transactions,

    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
        AS loss_making_transactions,

    SUM(CASE WHEN profit = 0 THEN 1 ELSE 0 END)
        AS break_even_transactions
FROM retail_sales;

-- 5. Verify profit calculations

SELECT COUNT(*) AS profit_mismatch_records
FROM retail_sales
WHERE ROUND(sales - cost, 2) <> profit;	

-- 6. Check invalid numerical values

SELECT COUNT(*) AS invalid_records
FROM retail_sales
WHERE quantity <= 0
   OR unit_price < 0
   OR cost < 0
   OR sales < 0
   OR unit_cost < 0
   OR discount < 0
   OR discount > 1;
   
   -- 7. Verify distinct categorical values

SELECT
    COUNT(DISTINCT category) AS total_categories,
    COUNT(DISTINCT region) AS total_regions,
    COUNT(DISTINCT product_name) AS total_products,
    COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;

-- =============================================
-- Stage 2.5: Final Consolidated Data Validation
-- =============================================

USE retail_sales_db;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(cost), 2) AS total_cost,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(sales), 2) AS average_order_value,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage,
    SUM(CASE WHEN profit > 0 THEN 1 ELSE 0 END)
        AS profitable_orders,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
        AS loss_making_orders,
    SUM(CASE WHEN profit = 0 THEN 1 ELSE 0 END)
        AS break_even_orders,
    SUM(CASE WHEN ROUND(sales - cost, 2) <> profit
        THEN 1 ELSE 0 END) AS profit_mismatches,
    SUM(CASE WHEN quantity <= 0
        OR unit_price < 0
        OR cost < 0
        OR sales < 0
        OR unit_cost < 0
        OR discount < 0
        OR discount > 1
        THEN 1 ELSE 0 END) AS invalid_records
FROM retail_sales;
-- =============================================
-- Stage 2.6: SQL Business Analysis
-- Group A: Basic Data Retrieval
-- =============================================

USE retail_sales_db;

-- Query 1: Display all records

SELECT *
FROM retail_sales;

-- Query 2: Display product names and categories

SELECT
    product_name,
    category
FROM retail_sales;

-- Query 3: Display unique categories

SELECT DISTINCT category
FROM retail_sales
ORDER BY category;
-- Query 4: Display unique regions

SELECT DISTINCT region
FROM retail_sales
ORDER BY region;

-- Query 5: Filter transactions by region

SELECT *
FROM retail_sales
WHERE region = 'West';
-- Query 6: Transactions with sales above 1000

SELECT *
FROM retail_sales
WHERE sales > 1000;

-- Query 7: Sort sales in descending order

SELECT
    order_id,
    product_name,
    category,
    sales
FROM retail_sales
ORDER BY sales DESC;

-- Query 8: Sort sales in ascending order

SELECT
    order_id,
    product_name,
    category,
    sales
FROM retail_sales
ORDER BY sales ASC;
-- Query 9: Total transactions

SELECT COUNT(*) AS total_transactions
FROM retail_sales;

-- Query 10: Total sales

SELECT ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales;

-- Query 11: Total profit

SELECT ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales;
-- Query 12: Average transaction sales

SELECT ROUND(AVG(sales), 2) AS average_sales
FROM retail_sales;
-- Query 13: Maximum transaction sales

SELECT MAX(sales) AS maximum_sales
FROM retail_sales;
-- Query 14: Minimum transaction sales

SELECT MIN(sales) AS minimum_sales
FROM retail_sales;


-- Business Performance Analysis
-- Query 15: Category-wise total sales

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

-- Query 16: Region-wise total sales

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

-- Query 17: Product-wise total quantity sold

SELECT
    product_name,
    SUM(quantity) AS total_quantity
FROM retail_sales
GROUP BY product_name
ORDER BY total_quantity DESC;

-- Query 18: Category-wise total profit

SELECT
    category,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;

-- Query 19: Region-wise transaction count

SELECT
    region,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY region
ORDER BY total_transactions DESC;

-- Query 20: Highest-selling product by revenue

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY product_name
ORDER BY total_sales DESC, product_name ASC
LIMIT 1;

-- =============================================
-- Stage 2.7: Business Observations
-- =============================================

-- Observation 1: Category Performance
-- Technology is the leading category with total
-- sales of 639512.88, contributing approximately
-- 66.92% of overall sales revenue.

-- Observation 2: Regional Performance
-- South is the highest-performing region with
-- total sales of 299380.41 and 281 transactions.
-- Northeast generates the lowest sales revenue
-- of 204168.78.

-- Observation 3: Product Demand
-- The 5-Shelf Bookcase has the highest quantity
-- sold, with 152 units.

-- Observation 4: Profitability
-- Technology generates the highest total profit
-- of 142759.37. However, Office Supplies has
-- the highest profit margin of approximately
-- 26.98%.

-- Observation 5: Product Revenue
-- Desktop Copier is the highest revenue-generating
-- product with total sales of 203637.64,
-- contributing approximately 21.31% of total sales.

-- Observation 6: Loss-Making Transactions
-- Out of 1000 transactions, 928 are profitable
-- and 72 are loss-making. The overall profit
-- margin is 22.49%.

-- Observation 7: Regional Transaction Efficiency
-- Midwest generates the second-highest sales
-- revenue despite having the fewest transactions.
-- This indicates a higher average transaction
-- value than the other regions.


-- =============================================
-- Business Recommendations
-- =============================================

-- Recommendation 1:
-- Maintain sufficient inventory of high-revenue
-- Technology products to support sales performance.

-- Recommendation 2:
-- Investigate opportunities to improve sales in
-- the Northeast region through targeted marketing
-- and customer engagement.

-- Recommendation 3:
-- Maintain appropriate inventory levels for
-- high-demand products such as the 5-Shelf Bookcase.

-- Recommendation 4:
-- Explore opportunities to increase Office Supplies
-- sales because the category has the highest
-- aggregate profit margin.

-- Recommendation 5:
-- Review pricing, discounts and product costs
-- associated with the 72 loss-making transactions.

-- Recommendation 6:
-- Monitor dependence on Desktop Copier sales
-- and explore revenue diversification opportunities.

-- Query 21: Category-wise profit margin

SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM retail_sales
GROUP BY category
ORDER BY profit_margin_percentage DESC;

-- Query 22: Region-wise average order value

SELECT
    region,
    COUNT(*) AS total_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_order_value
FROM retail_sales
GROUP BY region
ORDER BY average_order_value DESC;
-- Query 23: Monthly sales and profit trends

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM retail_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month ASC;

SELECT COUNT(*) AS records_with_missing_values
FROM retail_sales
WHERE order_id IS NULL
   OR order_date IS NULL
   OR customer_id IS NULL
   OR customer_name IS NULL
   OR region IS NULL
   OR category IS NULL
   OR product_name IS NULL
   OR quantity IS NULL
   OR unit_price IS NULL
   OR discount IS NULL
   OR sales IS NULL
   OR cost IS NULL
   OR unit_cost IS NULL
   OR profit IS NULL
   OR profit_margin IS NULL
   OR TRIM(order_id) = ''
   OR TRIM(customer_id) = ''
   OR TRIM(customer_name) = ''
   OR TRIM(region) = ''
   OR TRIM(category) = ''
   OR TRIM(product_name) = '';