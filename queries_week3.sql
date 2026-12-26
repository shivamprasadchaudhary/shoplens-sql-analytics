-- =====================================================================
-- ShopLens Week 3: Analytical Queries (CTEs, Subqueries & Views)
-- =====================================================================

-- Q1: Monthly revenue trend & MoM growth
WITH monthly_base AS (
    SELECT
        month_start,
        total_orders,
        active_customers,
        gross_revenue,
        LAG(gross_revenue) OVER (ORDER BY month_start) AS prev_month_revenue
    FROM public.monthly_revenue
)
SELECT
    month_start,
    total_orders,
    active_customers,
    gross_revenue,
    prev_month_revenue,
    ROUND(
        ((gross_revenue - prev_month_revenue) / NULLIF(prev_month_revenue, 0)) * 100,
        2
    ) AS mom_growth_pct
FROM monthly_base
ORDER BY month_start;

-- Q2: Customer spend, order counts & spend quartiles
WITH order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS order_value
    FROM public.orders o
    JOIN public.order_items oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, o.customer_id, o.order_date
),
customer_metrics AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,
        COUNT(ot.order_id) AS orders_count,
        MIN(ot.order_date) AS first_order_date,
        MAX(ot.order_date) AS last_order_date,
        COALESCE(SUM(ot.order_value), 0) AS total_spend
    FROM public.customers c
    LEFT JOIN order_totals ot ON ot.customer_id = c.customer_id
    GROUP BY c.customer_id, c.customer_name, c.city
)
SELECT
    customer_id,
    customer_name,
    city,
    orders_count,
    first_order_date,
    last_order_date,
    total_spend,
    NTILE(4) OVER (ORDER BY total_spend DESC) AS spend_quartile
FROM customer_metrics
ORDER BY total_spend DESC, customer_id
LIMIT 25;

-- Q3: Products priced above their category average
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    (
        SELECT ROUND(AVG(p2.price), 2)
        FROM public.products p2
        WHERE p2.category = p.category
    ) AS category_avg_price
FROM public.products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM public.products p2
    WHERE p2.category = p.category
)
ORDER BY p.category, p.price DESC;

-- Q4: Product revenue & share of total revenue
WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.quantity) AS units_sold,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM public.order_items oi
    JOIN public.products p ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT
    product_id,
    product_name,
    category,
    units_sold,
    revenue,
    ROUND(
        (revenue / NULLIF((SELECT SUM(quantity * unit_price) FROM public.order_items), 0)) * 100,
        2
    ) AS revenue_share_pct
FROM product_sales
ORDER BY revenue DESC;

-- Q5: Above-average spenders from customer_summary view
SELECT
    customer_id,
    customer_name,
    city,
    total_orders,
    total_spend
FROM public.customer_summary
WHERE total_spend > (
    SELECT AVG(total_spend) FROM public.customer_summary
)
ORDER BY total_spend DESC;