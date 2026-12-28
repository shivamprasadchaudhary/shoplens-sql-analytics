-- =====================================================================
-- ShopLens Week 4: Sales Analytics Report (10 Business Questions)
-- =====================================================================

-- Q1: Top 5 products by total revenue
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM public.order_items oi
JOIN public.products p ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue DESC
LIMIT 5;

-- Q2: Revenue and share by product category
WITH cat_rev AS (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price) AS category_revenue
    FROM public.order_items oi
    JOIN public.products p ON p.product_id = oi.product_id
    GROUP BY p.category
)
SELECT
    category,
    category_revenue,
    ROUND(
        (category_revenue * 1.0 / NULLIF(SUM(category_revenue) OVER (), 0)) * 100,
        2
    ) AS revenue_share_pct
FROM cat_rev
ORDER BY category_revenue DESC;

-- Q3: Best-selling month by gross revenue
SELECT
    month_start,
    total_orders,
    active_customers,
    gross_revenue
FROM public.monthly_revenue
ORDER BY gross_revenue DESC
LIMIT 1;

-- Q4: Month-over-month (MoM) revenue growth (stretch goal via LAG)
SELECT
    month_start,
    gross_revenue,
    LAG(gross_revenue) OVER (ORDER BY month_start) AS prev_month_revenue,
    ROUND(
        (
            (gross_revenue - LAG(gross_revenue) OVER (ORDER BY month_start)) * 1.0
            / NULLIF(LAG(gross_revenue) OVER (ORDER BY month_start), 0)
        ) * 100,
        2
    ) AS mom_growth_pct
FROM public.monthly_revenue
ORDER BY month_start;

-- Q5: Repeat-customer rate (2+ orders / all ordering customers)
WITH ordering_customers AS (
    SELECT
        customer_id,
        COUNT(*) AS orders_count
    FROM public.orders
    GROUP BY customer_id
)
SELECT
    COUNT(*) FILTER (WHERE orders_count >= 2) AS repeat_customers,
    COUNT(*) AS total_ordering_customers,
    ROUND(
        (COUNT(*) FILTER (WHERE orders_count >= 2) * 1.0 / NULLIF(COUNT(*), 0)) * 100,
        2
    ) AS repeat_customer_rate_pct
FROM ordering_customers;

-- Q6: Average Order Value (AOV) across all orders
WITH order_vals AS (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM public.orders o
    JOIN public.order_items oi ON oi.order_id = o.order_id
    GROUP BY o.order_id
)
SELECT
    COUNT(*) AS total_orders,
    ROUND(AVG(order_total), 2) AS avg_order_value
FROM order_vals;

-- Q7: Top 10 customers by total spend (reusing customer_summary)
SELECT
    customer_id,
    customer_name,
    city,
    total_orders,
    total_spend
FROM public.customer_summary
ORDER BY total_spend DESC
LIMIT 10;

-- Q8: Revenue by city
SELECT
    city,
    COUNT(*) AS customers_in_city,
    SUM(total_orders) AS total_orders,
    SUM(total_spend) AS total_revenue
FROM public.customer_summary
GROUP BY city
ORDER BY total_revenue DESC NULLS LAST;

-- Q9: Products with zero or lowest order volume (tail / slow movers)
SELECT
    p.product_id,
    p.product_name,
    p.category,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS revenue
FROM public.products p
LEFT JOIN public.order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY units_sold ASC, p.product_name;

-- Q10: High-value vs. one-time customer breakdown
SELECT
    CASE
        WHEN total_orders = 0 THEN 'No Orders'
        WHEN total_orders = 1 THEN 'One-Time'
        ELSE 'Repeat (2+)'
    END AS customer_segment,
    COUNT(*) AS customers_count,
    ROUND(AVG(total_spend), 2) AS avg_spend
FROM public.customer_summary
GROUP BY 1
ORDER BY customers_count DESC;









