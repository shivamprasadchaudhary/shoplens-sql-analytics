-- =====================================================================
-- ShopLens Week 3: Staging, Cleaning, Deduplication & Sequence Sync
-- =====================================================================

CREATE TABLE IF NOT EXISTS public.staging_customers (
    customer_name TEXT,
    email         TEXT,
    city          TEXT
);

CREATE TABLE IF NOT EXISTS public.staging_orders (
    order_id_raw   TEXT,
    customer_email TEXT,
    order_date_raw TEXT
);

CREATE TABLE IF NOT EXISTS public.staging_order_items (
    order_id   INTEGER,
    product_id INTEGER,
    quantity   INTEGER,
    unit_price NUMERIC(10,2)
);

BEGIN;

INSERT INTO public.customers (customer_name, email, city)
SELECT DISTINCT ON (LOWER(TRIM(email)))
    TRIM(customer_name),
    LOWER(TRIM(email)),
    NULLIF(TRIM(city), '')
FROM public.staging_customers
WHERE email IS NOT NULL
  AND TRIM(email) <> ''
  AND customer_name IS NOT NULL
  AND TRIM(customer_name) <> ''
ORDER BY LOWER(TRIM(email))
ON CONFLICT (email) DO NOTHING;

SELECT setval(
    pg_get_serial_sequence('public.customers', 'customer_id'),
    COALESCE((SELECT MAX(customer_id) FROM public.customers), 1)
);

COMMIT;

BEGIN;

WITH cleaned_orders AS (
    SELECT DISTINCT ON (NULLIF(TRIM(order_id_raw), '')::INTEGER)
        NULLIF(TRIM(order_id_raw), '')::INTEGER AS order_id,
        LOWER(TRIM(customer_email)) AS email,
        CASE
            WHEN TRIM(order_date_raw) ~ '^\d{4}-\d{2}-\d{2}$' THEN TRIM(order_date_raw)::DATE
            WHEN TRIM(order_date_raw) ~ '^\d{2}/\d{2}/\d{4}$' THEN TO_DATE(TRIM(order_date_raw), 'DD/MM/YYYY')
            ELSE NULL
        END AS order_date
    FROM public.staging_orders
    WHERE order_id_raw ~ '^\d+$'
    ORDER BY NULLIF(TRIM(order_id_raw), '')::INTEGER
)
INSERT INTO public.orders (order_id, customer_id, order_date)
OVERRIDING SYSTEM VALUE
SELECT co.order_id, c.customer_id, co.order_date
FROM cleaned_orders co
JOIN public.customers c ON c.email = co.email
WHERE co.order_date IS NOT NULL
ON CONFLICT (order_id) DO NOTHING;

SELECT setval(
    pg_get_serial_sequence('public.orders', 'order_id'),
    COALESCE((SELECT MAX(order_id) FROM public.orders), 1)
);

COMMIT;

BEGIN;

INSERT INTO public.order_items (order_id, product_id, quantity, unit_price)
SELECT s.order_id, s.product_id, s.quantity, s.unit_price
FROM public.staging_order_items s
JOIN public.orders o ON o.order_id = s.order_id
JOIN public.products p ON p.product_id = s.product_id
WHERE s.quantity > 0
  AND NOT EXISTS (
      SELECT 1
      FROM public.order_items oi
      WHERE oi.order_id = s.order_id
        AND oi.product_id = s.product_id
        AND oi.quantity = s.quantity
        AND oi.unit_price = s.unit_price
  );

SELECT setval(
    pg_get_serial_sequence('public.order_items', 'order_item_id'),
    COALESCE((SELECT MAX(order_item_id) FROM public.order_items), 1)
);

COMMIT;

SELECT
    (SELECT COUNT(*) FROM public.customers)   AS customers_cnt,
    (SELECT COUNT(*) FROM public.products)    AS products_cnt,
    (SELECT COUNT(*) FROM public.orders)      AS orders_cnt,
    (SELECT COUNT(*) FROM public.order_items) AS order_items_cnt;