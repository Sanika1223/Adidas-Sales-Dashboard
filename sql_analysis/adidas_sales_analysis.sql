-- 1. CUSTOMERS
CREATE TABLE IF NOT EXISTS public.customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(20),
    age INTEGER,
    city VARCHAR(100),
    state VARCHAR(100),
    registration_date DATE,
    customer_segment VARCHAR(50),
    loyalty_tier VARCHAR(50)
);

-- 2. PRODUCTS
CREATE TABLE IF NOT EXISTS public.products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    subcategory VARCHAR(100),
    product_collection VARCHAR(100),
    gender_target VARCHAR(30),
    available_sizes TEXT,
    colour VARCHAR(50),
    product_launch_date DATE,
    original_price INTEGER,
    product_cost NUMERIC(12,2),
    discount_percentage INTEGER,
    product_rating NUMERIC(3,2),
    rating_count INTEGER,
    product_status VARCHAR(50),
    original_price_original VARCHAR(50)
);

-- 3. STORES
CREATE TABLE IF NOT EXISTS public.stores (
    store_id VARCHAR(20) PRIMARY KEY,
    store_name VARCHAR(150),
    city VARCHAR(100),
    state VARCHAR(100),
    store_type VARCHAR(50),
    opening_date DATE,
    store_status VARCHAR(30)
);

-- 4. ORDERS
CREATE TABLE IF NOT EXISTS public.orders (
    order_id VARCHAR(30) PRIMARY KEY,
    customer_id VARCHAR(20),
    order_date DATE,
    order_status VARCHAR(50),
    sales_channel VARCHAR(50),
    store_id VARCHAR(20),
    order_value NUMERIC(14,2),
    device_type VARCHAR(50),
    invalid_customer_id_flag BOOLEAN
);

-- 5. ORDER ITEMS
CREATE TABLE IF NOT EXISTS public.order_items (
    order_item_id VARCHAR(30) PRIMARY KEY,
    order_id VARCHAR(30),
    product_id VARCHAR(20),
    quantity INTEGER,
    size VARCHAR(30),
    colour VARCHAR(50),
    original_price INTEGER,
    discount_percentage NUMERIC(8,2),
    selling_price NUMERIC(12,2),
    line_total NUMERIC(14,2),
    selling_price_original NUMERIC(12,2),
    negative_quantity_flag BOOLEAN,
    calculated_line_total NUMERIC(14,2),
    line_total_mismatch_flag BOOLEAN,
    selling_price_corrected_flag BOOLEAN
);

-- 6. PAYMENTS
CREATE TABLE IF NOT EXISTS public.payments (
    payment_id VARCHAR(30) PRIMARY KEY,
    order_id VARCHAR(30),
    payment_date DATE,
    payment_method VARCHAR(50),
    order_amount NUMERIC(14,2),
    amount_paid NUMERIC(14,2),
    payment_status VARCHAR(50),
    overpayment_flag BOOLEAN,
    refunded_nonzero_flag BOOLEAN,
    excess_amount NUMERIC(14,2)
);

-- 7. INVENTORY
CREATE TABLE IF NOT EXISTS public.inventory (
    inventory_id VARCHAR(30) PRIMARY KEY,
    product_id VARCHAR(20),
    warehouse_id VARCHAR(30),
    snapshot_date DATE,
    available_units INTEGER,
    reorder_level INTEGER,
    stock_status VARCHAR(30),
    stock_status_mismatch_flag BOOLEAN
);

-- 8. MARKETING
CREATE TABLE IF NOT EXISTS public.marketing (
    campaign_id VARCHAR(30) PRIMARY KEY,
    campaign_name VARCHAR(150),
    campaign_type VARCHAR(50),
    start_date DATE,
    end_date DATE,
    target_category VARCHAR(100),
    discount_percentage INTEGER,
    campaign_budget BIGINT
);

-- 9. RETURNS
CREATE TABLE IF NOT EXISTS public.returns (
    return_id VARCHAR(30),
    order_id VARCHAR(30),
    product_id VARCHAR(20),
    order_date DATE,
    return_date DATE,
    return_reason VARCHAR(100),
    refund_amount NUMERIC(14,2),
    return_status VARCHAR(50),
    missing_return_id_flag BOOLEAN
);

-- 10. SHIPPING
CREATE TABLE IF NOT EXISTS public.shipping (
    shipment_id VARCHAR(30) PRIMARY KEY,
    order_id VARCHAR(30),
    delivery_partner VARCHAR(100),
    warehouse_id VARCHAR(30),
    dispatch_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    delivery_days NUMERIC(8,2),
    shipping_cost NUMERIC(12,2),
    delivery_status VARCHAR(50),
    missing_partner_flag BOOLEAN,
    actual_delivery_date_original VARCHAR(50),
    invalid_delivery_date_flag BOOLEAN,
    delivery_days_original NUMERIC(8,2)
);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

SELECT 'customers' AS table_name, COUNT(*) AS records FROM public.customers
UNION ALL
SELECT 'products', COUNT(*) FROM public.products
UNION ALL
SELECT 'stores', COUNT(*) FROM public.stores
UNION ALL
SELECT 'orders', COUNT(*) FROM public.orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM public.order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM public.payments
UNION ALL
SELECT 'inventory', COUNT(*) FROM public.inventory
UNION ALL
SELECT 'marketing', COUNT(*) FROM public.marketing
UNION ALL
SELECT 'returns', COUNT(*) FROM public.returns
UNION ALL
SELECT 'shipping', COUNT(*) FROM public.shipping;

-- ==========================================
-- 1. OVERALL BUSINESS PERFORMANCE
-- ==========================================

-- Total Orders, Customers, Products and Revenue

SELECT
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT ROUND(SUM(order_value)::NUMERIC, 2) FROM orders) AS total_revenue;

-- Average Order Value (AOV)

SELECT
    ROUND(AVG(order_value)::NUMERIC, 2) AS average_order_value
FROM orders;

-- Year-wise Business Performance

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_value)::NUMERIC, 2) AS total_revenue,
    ROUND(AVG(order_value)::NUMERIC, 2) AS average_order_value
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;

-- Year-over-Year Revenue Growth

WITH yearly_sales AS (
    SELECT
        EXTRACT(YEAR FROM order_date) AS order_year,
        SUM(order_value) AS total_revenue
    FROM orders
    GROUP BY EXTRACT(YEAR FROM order_date)
)

SELECT
    order_year,
    ROUND(total_revenue::NUMERIC, 2) AS total_revenue,
    ROUND(
        (
            (total_revenue - LAG(total_revenue) OVER (ORDER BY order_year))
            / NULLIF(LAG(total_revenue) OVER (ORDER BY order_year), 0)
        ) * 100,
        2
    ) AS revenue_growth_percentage
FROM yearly_sales
ORDER BY order_year;

-- Monthly Revenue Trend

SELECT
    DATE_TRUNC('month', order_date)::DATE AS order_month,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_value)::NUMERIC, 2) AS monthly_revenue
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY order_month;

-- ==========================================
-- 2. SALES ANALYSIS
-- ==========================================

-- Revenue by Product Category

SELECT
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.line_total)::NUMERIC, 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE oi.negative_quantity_flag = FALSE
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Revenue by Sales Channel

SELECT
    sales_channel,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_value)::NUMERIC, 2) AS total_revenue,
    ROUND(AVG(order_value)::NUMERIC, 2) AS average_order_value,
    ROUND(
        SUM(order_value) * 100.0 /
        SUM(SUM(order_value)) OVER (),
        2
    ) AS revenue_percentage
FROM orders
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- State-wise Sales Performance

SELECT
    s.state,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.order_value)::NUMERIC, 2) AS total_revenue,
    ROUND(AVG(o.order_value)::NUMERIC, 2) AS average_order_value
FROM orders o
JOIN stores s
    ON o.store_id = s.store_id
GROUP BY s.state
ORDER BY total_revenue DESC;

-- Monthly Sales Performance

SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_value)::NUMERIC, 2) AS total_revenue
FROM orders
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY year, month;

-- Top 10 Best-Selling Products

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.line_total)::NUMERIC, 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE oi.negative_quantity_flag = FALSE
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_units_sold DESC
LIMIT 10;

-- Top 10 Products by Revenue

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.line_total)::NUMERIC, 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE oi.negative_quantity_flag = FALSE
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_revenue DESC
LIMIT 10;

-- Sales by Product Category and Gender

SELECT
    p.category,
    p.gender_target,
    SUM(oi.quantity) AS total_units_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.line_total)::NUMERIC, 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE oi.negative_quantity_flag = FALSE
GROUP BY
    p.category,
    p.gender_target
ORDER BY
    p.category,
    total_revenue DESC;

-- Revenue by Discount Range

SELECT
    CASE
        WHEN discount_percentage = 0 THEN 'No Discount'
        WHEN discount_percentage <= 10 THEN '1-10%'
        WHEN discount_percentage <= 20 THEN '11-20%'
        WHEN discount_percentage <= 30 THEN '21-30%'
        ELSE 'Above 30%'
    END AS discount_range,

    SUM(quantity) AS total_units_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(line_total)::NUMERIC, 2) AS total_revenue,
    ROUND(AVG(selling_price)::NUMERIC, 2) AS average_selling_price

FROM order_items
WHERE negative_quantity_flag = FALSE
GROUP BY 1
ORDER BY 1;

-- Revenue by Discount Range

SELECT
    CASE
        WHEN discount_percentage = 0 THEN 'No Discount'
        WHEN discount_percentage <= 10 THEN '1-10%'
        WHEN discount_percentage <= 20 THEN '11-20%'
        WHEN discount_percentage <= 30 THEN '21-30%'
        ELSE 'Above 30%'
    END AS discount_range,
    SUM(quantity) AS total_units_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(line_total)::NUMERIC, 2) AS total_revenue,
    ROUND(AVG(selling_price)::NUMERIC, 2) AS avg_selling_price
FROM order_items
WHERE negative_quantity_flag = FALSE
GROUP BY 1
ORDER BY
    CASE
        WHEN discount_range = 'No Discount' THEN 1
        WHEN discount_range = '1-10%' THEN 2
        WHEN discount_range = '11-20%' THEN 3
        WHEN discount_range = '21-30%' THEN 4
        ELSE 5
    END;

-- Customer Segment Performance

SELECT
    c.customer_segment,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.order_value)::NUMERIC, 2) AS total_revenue,
    ROUND(AVG(o.order_value)::NUMERIC, 2) AS avg_order_value
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_segment
ORDER BY total_revenue DESC;

-- Customer Loyalty Tier Analysis

SELECT
    c.loyalty_tier,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.order_value)::NUMERIC, 2) AS total_revenue,
    ROUND(AVG(o.order_value)::NUMERIC, 2) AS avg_order_value
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.loyalty_tier
ORDER BY total_revenue DESC;

-- Repeat vs One-Time Customers

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
)

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders
FROM customer_orders
GROUP BY 1;

-- Top 10 Customers by Revenue

SELECT
    c.customer_id,
    c.customer_name,
    c.customer_segment,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.order_value)::NUMERIC, 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.customer_segment
ORDER BY total_revenue DESC
LIMIT 10;

-- Customer Registration Trend

SELECT
    EXTRACT(YEAR FROM registration_date) AS registration_year,
    COUNT(customer_id) AS new_customers
FROM customers
WHERE registration_date IS NOT NULL
GROUP BY 1
ORDER BY 1;

-- Product Category Performance

SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS total_products,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.line_total)::NUMERIC, 2) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.negative_quantity_flag = FALSE
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Top Rated Products

SELECT
    product_id,
    product_name,
    category,
    product_rating,
    rating_count
FROM products
WHERE product_rating IS NOT NULL
ORDER BY product_rating DESC, rating_count DESC
LIMIT 10;

-- Product Status Distribution

SELECT
    product_status,
    COUNT(*) AS total_products
FROM products
GROUP BY product_status
ORDER BY total_products DESC;

-- Average Discount by Category

SELECT
    p.category,
    ROUND(AVG(oi.discount_percentage)::NUMERIC, 2) AS avg_discount,
    ROUND(SUM(oi.line_total)::NUMERIC, 2) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.negative_quantity_flag = FALSE
GROUP BY p.category
ORDER BY avg_discount DESC;

-- Overall Inventory Status

SELECT
    stock_status,
    COUNT(*) AS total_records,
    SUM(available_units) AS total_available_units
FROM inventory
GROUP BY stock_status;

-- Inventory by Product Category

SELECT
    p.category,
    SUM(i.available_units) AS total_stock,
    COUNT(i.inventory_id) AS inventory_records,
    COUNT(*) FILTER (
        WHERE i.stock_status = 'Reorder'
    ) AS reorder_records
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
GROUP BY p.category
ORDER BY total_stock DESC;

-- Products Requiring Replenishment

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(i.available_units) AS available_units,
    SUM(i.reorder_level) AS reorder_level
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.stock_status = 'Reorder'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY available_units ASC;

-- Inventory Data Quality Check

SELECT
    stock_status,
    stock_status_mismatch_flag,
    COUNT(*) AS total_records
FROM inventory
GROUP BY
    stock_status,
    stock_status_mismatch_flag
ORDER BY total_records DESC;

-- Delivery Status Distribution

SELECT
    delivery_status,
    COUNT(*) AS total_shipments,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM shipping
GROUP BY delivery_status
ORDER BY total_shipments DESC;

-- Delivery Partner Performance

SELECT
    delivery_partner,
    COUNT(*) AS total_deliveries,
    ROUND(AVG(delivery_days)::NUMERIC, 2) AS avg_delivery_days,
    ROUND(AVG(shipping_cost)::NUMERIC, 2) AS avg_shipping_cost
FROM shipping
WHERE delivery_status = 'Delivered'
  AND delivery_days IS NOT NULL
  AND delivery_partner IS NOT NULL
GROUP BY delivery_partner
ORDER BY avg_delivery_days ASC;

-- Cancellation Rate by Delivery Partner

SELECT
    delivery_partner,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE delivery_status = 'Cancelled'
    ) AS cancelled_shipments,
    ROUND(
        COUNT(*) FILTER (
            WHERE delivery_status = 'Cancelled'
        ) * 100.0 / COUNT(*),
        2
    ) AS cancellation_percentage
FROM shipping
WHERE delivery_partner IS NOT NULL
GROUP BY delivery_partner
ORDER BY cancellation_percentage DESC;

-- Monthly Delivery Performance

SELECT
    DATE_TRUNC('month', dispatch_date)::DATE AS dispatch_month,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE delivery_status = 'Delivered'
    ) AS delivered_shipments,
    ROUND(
        AVG(delivery_days) FILTER (
            WHERE delivery_status = 'Delivered'
        )::NUMERIC,
        2
    ) AS avg_delivery_days
FROM shipping
GROUP BY 1
ORDER BY 1;

-- Return Status Distribution

SELECT
    return_status,
    COUNT(*) AS total_returns,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS return_percentage
FROM returns
GROUP BY return_status
ORDER BY total_returns DESC;

-- Return Reasons Analysis

SELECT
    return_reason,
    COUNT(*) AS total_returns,
    ROUND(SUM(refund_amount)::NUMERIC, 2) AS total_refund_amount
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;

-- Returns by Product Category

SELECT
    p.category,
    COUNT(r.return_id) AS total_returns,
    ROUND(SUM(r.refund_amount)::NUMERIC, 2) AS total_refund_amount
FROM returns r
JOIN products p
    ON r.product_id = p.product_id
GROUP BY p.category
ORDER BY total_returns DESC;

-- Monthly Return Trend

SELECT
    DATE_TRUNC('month', return_date)::DATE AS return_month,
    COUNT(*) AS total_returns,
    ROUND(SUM(refund_amount)::NUMERIC, 2) AS total_refunds
FROM returns
WHERE return_date IS NOT NULL
GROUP BY 1
ORDER BY 1;

-- Campaign Type Performance

SELECT
    campaign_type,
    COUNT(*) AS total_campaigns,
    ROUND(AVG(discount_percentage)::NUMERIC, 2) AS avg_discount,
    ROUND(SUM(campaign_budget)::NUMERIC, 2) AS total_budget,
    ROUND(AVG(campaign_budget)::NUMERIC, 2) AS avg_budget
FROM marketing
GROUP BY campaign_type
ORDER BY total_budget DESC;

-- Marketing Budget by Category

SELECT
    target_category,
    COUNT(*) AS total_campaigns,
    ROUND(SUM(campaign_budget)::NUMERIC, 2) AS total_budget,
    ROUND(AVG(discount_percentage)::NUMERIC, 2) AS avg_discount
FROM marketing
GROUP BY target_category
ORDER BY total_budget DESC;

-- Campaign Duration Analysis

SELECT
    campaign_type,
    ROUND(
        AVG(end_date - start_date)::NUMERIC,
        2
    ) AS avg_campaign_duration_days,
    MIN(end_date - start_date) AS shortest_campaign_days,
    MAX(end_date - start_date) AS longest_campaign_days
FROM marketing
GROUP BY campaign_type;

-- Payment Status Distribution

SELECT
    payment_status,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS transaction_percentage,
    ROUND(SUM(order_amount)::NUMERIC, 2) AS total_order_amount,
    ROUND(SUM(amount_paid)::NUMERIC, 2) AS total_amount_paid
FROM payments
GROUP BY payment_status
ORDER BY total_transactions DESC;

-- Payment Method Performance

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE payment_status = 'Paid'
    ) AS successful_transactions,
    ROUND(SUM(amount_paid)::NUMERIC, 2) AS total_amount_paid
FROM payments
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- Outstanding Payment Analysis

SELECT
    COUNT(*) FILTER (
        WHERE order_amount > amount_paid
    ) AS outstanding_records,
    ROUND(
        SUM(order_amount - amount_paid)::NUMERIC,
        2
    ) AS total_difference,
    ROUND(
        AVG(order_amount - amount_paid)::NUMERIC,
        2
    ) AS average_difference
FROM payments
WHERE order_amount > amount_paid;

-- Overpayment Analysis

SELECT
    COUNT(*) AS overpayment_records,
    ROUND(SUM(excess_amount)::NUMERIC, 2) AS total_excess_amount
FROM payments
WHERE overpayment_flag = TRUE;

-- Payment Method and Status Analysis

SELECT
    payment_method,
    payment_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_paid)::NUMERIC, 2) AS total_amount_paid
FROM payments
GROUP BY payment_method, payment_status
ORDER BY payment_method, total_transactions DESC;