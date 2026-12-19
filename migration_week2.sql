-- 1. Create normalized order_items table (PostgreSQL)
CREATE TABLE order_items (
    order_item_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. Backfill existing order lines and drop denormalized columns from orders
BEGIN;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, o.product_id, o.quantity, p.price
FROM orders o
JOIN products p ON o.product_id = p.product_id;

ALTER TABLE orders
    DROP COLUMN product_id,
    DROP COLUMN quantity;

COMMIT;

-- 3. Reseed additional items so orders contain multiple products (1-4 items)
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT
    oi.order_id,
    p.product_id,
    1 AS quantity,
    p.price AS unit_price
FROM order_items oi
JOIN products p
    ON p.product_id = ((oi.product_id % 20) + 1)
WHERE oi.order_id BETWEEN 1 AND 30
  AND NOT EXISTS (
      SELECT 1
      FROM order_items existing
      WHERE existing.order_id = oi.order_id
        AND existing.product_id = p.product_id
  );

-- 4. Constraint verification INSERT showing CHECK or FOREIGN KEY

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES (1, 1, 0, 55000);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES (1, 1, -2, 55000);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES (9999, 1, 1, 55000);

SELECT COUNT(*) AS total_order_items
FROM order_items;