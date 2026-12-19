# ShopLens: E-commerce Sales Analytics (Week 1)

This project sets up an e-commerce relational database in PostgreSQL and runs SQL queries to analyze customers, products, and orders.

## Project Files
- schema.sql — Creates the customers, products, and orders tables.
- seed.sql — Inserts sample data (15 customers, 20 products, and 40 orders).
- queries_week1.sql — Contains 8 SQL queries for data filtering, sorting, joins, and calculated columns.

## How to Run the Scripts in pgAdmin 4
1. Open pgAdmin 4 and create a new database named shoplens.
2. Right-click the shoplens database and select Query Tool.
3. Open and run **schema.sql** first to create the database tables.
4. Open and run **seed.sql** second to populate the tables with data.
5. Open and run **queries_week1.sql** last to view the analysis results.

## Output Screenshots

### 1. Database Tables & Sample Data
![Tables Overview 1](tables_overview%201.png)
![Tables Overview 2](tables_overview%202.png)
![Tables Overview 3](tables_overview%203.png)

### 2. Week 1 Query Results (Queries 1–8)
![Query 1 Result](query_results%201.png)
![Query 2 Result](query_results%202.png)
![Query 3 Result](query_results%203.png)
![Query 4 Result](query_results%204.png)
![Query 5 Result](query_results%205.png)
![Query 6 Result](query_results%206.png)
![Query 7 Result](query_results%207.png)
![Query 8 Result](query_results%208.png)

## Week 2: Order Items, JOINs & Revenue by Category

### One-to-Many Schema Design
In Week 2, `orders` was normalized by extracting product line items into a new `order_items` table:
- **One-to-many relationships:** `orders` (1) → `order_items` (many) and `products` (1) → `order_items` (many), allowing a single order to contain multiple products.
- **Historical pricing:** `unit_price` is stored on `order_items` so future changes in `products.price` do not alter past order totals.
- **Data integrity:** Enforced via `NOT NULL`, `FOREIGN KEY` constraints on `order_id` and `product_id`, and `CHECK (quantity > 0)` to reject zero, negative, or orphan inserts.

### How to Run in pgAdmin
1. Open the **Query Tool** on your `shoplens` database.
2. Open and execute `migration_week2.sql` (run the commented bad-insert checks one by one to confirm constraint failures).
3. Open and execute `queries_week2.sql` to run the 8 assessment queries and line-item check.

### Screenshots
### Screenshots
- revenue_by_category.png — Revenue grouped by product category (ORDER BY total_revenue DESC).
- revenue_by_category_graph.png — Bar chart of total revenue by category plotted in pgAdmin Graph Visualiser (Q4).
- query_8_unsold.png — Total quantity sold per product including unsold items using LEFT JOIN (Q8).
- constraint_check.png — Failed INSERT in pgAdmin demonstrating CHECK or FOREIGN KEY enforcement.

![Revenue by Category](revenue_by_category.png)
![Total Revenue by Category Graph](revenue_by_category_graph.png)
![Unsold Products Query](query_8_unsold.png)
![Constraint Check](constraint_check.png)
