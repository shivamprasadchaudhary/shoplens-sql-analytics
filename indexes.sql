-- =====================================================================
-- ShopLens Week 3: Indexing & EXPLAIN Performance Verification
-- =====================================================================

-- Part A: BEFORE index baseline 

EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, customer_id, order_date
FROM public.orders
WHERE order_date >= DATE '2026-09-01';

-- Part B: Create indexes

CREATE INDEX IF NOT EXISTS idx_orders_order_date ON public.orders (order_date);
CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON public.orders (customer_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order_id ON public.order_items (order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product_id ON public.order_items (product_id);
ANALYZE public.orders;
ANALYZE public.order_items;

-- Part C: AFTER index verification 

EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, customer_id, order_date
FROM public.orders
WHERE order_date >= DATE '2026-09-01';












