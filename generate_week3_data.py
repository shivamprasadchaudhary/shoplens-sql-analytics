import csv
import random
from datetime import datetime, timedelta
from pathlib import Path

random.seed(42)
out = Path("data_week3")
out.mkdir(exist_ok=True)

cities = ["Delhi", "Mumbai", "Jaipur", "Ahmedabad", "Pune", "Lucknow", "Patna", "Kolkata", "Bengaluru"]

# Existing product prices from your seed.sql (IDs 1..20)
product_prices = {
    1: 55000.00, 2: 25000.00, 3: 1500.00, 4: 1200.00, 5: 3500.00,
    6: 599.00, 7: 1499.00, 8: 2499.00, 9: 2999.00, 10: 1299.00,
    11: 3500.00, 12: 1200.00, 13: 2200.00, 14: 4500.00, 15: 499.00,
    16: 450.00, 17: 550.00, 18: 650.00, 19: 500.00, 20: 600.00,
}

# Staging customers (includes 1 duplicate email to prove cleaning)
with (out / "staging_customers.csv").open("w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["customer_name", "email", "city"])
    for i in range(16, 221):
        w.writerow([f"Customer {i}", f"customer{i}@shoplens.in", random.choice(cities)])
    w.writerow(["Rahul Duplicate", "rahul@gmail.com", "Delhi"])
    w.writerow(["Blank Email", "   ", "Mumbai"])

# New orders (41..1200 -> 1,160 new + 40 existing = 1,200 total orders)
start_dt = datetime(2026, 3, 1)
orders = []
with (out / "staging_orders.csv").open("w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["order_id_raw", "customer_email", "order_date_raw"])
    for oid in range(41, 1201):
        email = f"customer{random.randint(16, 220)}@shoplens.in"
        dt = start_dt + timedelta(days=random.randint(0, 240))
        date_str = dt.strftime("%Y-%m-%d") if oid % 5 else dt.strftime("%d/%m/%Y")
        w.writerow([str(oid), email, date_str])
        orders.append((oid, email, dt.strftime("%Y-%m-%d")))
    # Dirty rows for staging proof
    w.writerow(["41", "customer16@shoplens.in", "2026-03-01"])
    w.writerow(["1201", "missing@shoplens.in", "bad-date"])

# Order items for new orders (1-4 items each)
with (out / "staging_order_items.csv").open("w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["order_id", "product_id", "quantity", "unit_price"])
    for oid, _, _ in orders:
        for pid in random.sample(list(product_prices.keys()), k=random.randint(1, 4)):
            w.writerow([oid, pid, random.randint(1, 4), product_prices[pid]])

print("Generated matched Week 3 CSVs in data_week3/")
