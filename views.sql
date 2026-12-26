-- =====================================================================
-- ShopLens Week 3: Reporting Views
-- =====================================================================

CREATE OR REPLACE VIEW public.monthly_revenue AS
SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS month_start,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS active_customers,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS gross_revenue
FROM public.orders o
JOIN public.order_items oi ON oi.order_id = o.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month_start;

CREATE OR REPLACE VIEW public.customer_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS last_order_date,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spend
FROM public.customers c
LEFT JOIN public.orders o ON o.customer_id = c.customer_id
LEFT JOIN public.order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.customer_name, c.email, c.city;