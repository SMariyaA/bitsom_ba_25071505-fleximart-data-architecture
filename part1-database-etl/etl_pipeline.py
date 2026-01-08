"""
FlexiMart ETL Pipeline - FINAL SIMPLE VERSION
Works when CSV files are in the same folder as this script.
"""

import pandas as pd
import mysql.connector
import re

# =========================
# 1. EXTRACT
# =========================

customers = pd.read_csv("customers_raw.csv")
products = pd.read_csv("products_raw.csv")
sales = pd.read_csv("sales_raw.csv")

cust_before = len(customers)
prod_before = len(products)
sales_before = len(sales)

# =========================
# 2. TRANSFORM
# =========================

# ----- CUSTOMERS -----
customers = customers.drop_duplicates()
customers = customers.dropna(subset=["email"])

def clean_phone(phone):
    if pd.isna(phone):
        return None
    digits = re.sub(r"\D", "", str(phone))
    if len(digits) == 10:
        return "+91-" + digits
    return None

customers["phone"] = customers["phone"].apply(clean_phone)

customers["registration_date"] = pd.to_datetime(
    customers["registration_date"],
    errors="coerce"
).dt.date

cust_after = len(customers)

# ----- PRODUCTS -----
products = products.drop_duplicates()
products["category"] = products["category"].str.strip().str.title()
products = products.dropna(subset=["price"])
products["stock_quantity"] = products["stock_quantity"].fillna(0).astype(int)

prod_after = len(products)

# ----- SALES -----
sales = sales.drop_duplicates()

sales["transaction_date"] = pd.to_datetime(
    sales["transaction_date"],
    errors="coerce"
).dt.date

sales = sales.dropna(subset=["transaction_date", "customer_id", "product_id"])

sales["quantity"] = sales["quantity"].fillna(1).astype(int)
sales["unit_price"] = sales["unit_price"].fillna(0)
sales["status"] = sales["status"].fillna("Completed")

sales_after = len(sales)

# =========================
# 3. LOAD
# =========================

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="fleximart"
)
cur = conn.cursor()

# ----- LOAD CUSTOMERS -----
for _, r in customers.iterrows():
    try:
        cur.execute("""
            INSERT INTO customers
            (first_name, last_name, email, phone, city, registration_date)
            VALUES (%s, %s, %s, %s, %s, %s)
        """, (
            r.first_name,
            r.last_name,
            r.email,
            r.phone,
            r.city,
            r.registration_date
        ))
    except:
        pass

# ----- LOAD PRODUCTS -----
for _, r in products.iterrows():
    try:
        cur.execute("""
            INSERT INTO products
            (product_name, category, price, stock_quantity)
            VALUES (%s, %s, %s, %s)
        """, (
            r.product_name,
            r.category,
            r.price,
            r.stock_quantity
        ))
    except:
        pass

# ----- LOAD ORDERS & ORDER ITEMS -----
for _, r in sales.iterrows():
    total = r.quantity * r.unit_price

    cur.execute("""
        INSERT INTO orders
        (customer_id, order_date, total_amount, status)
        VALUES (%s, %s, %s, %s)
    """, (
        int(r.customer_id),
        r.transaction_date,
        total,
        r.status
    ))

    order_id = cur.lastrowid

    cur.execute("""
        INSERT INTO order_items
        (order_id, product_id, quantity, unit_price, subtotal)
        VALUES (%s, %s, %s, %s, %s)
    """, (
        order_id,
        int(r.product_id),
        int(r.quantity),
        float(r.unit_price),
        total
    ))

conn.commit()

# =========================
# 4. DATA QUALITY REPORT
# =========================

with open("data_quality_report.txt", "w") as f:
    f.write("FlexiMart Data Quality Report\n")
    f.write("-----------------------------\n\n")
    f.write(f"Customers before cleaning: {cust_before}\n")
    f.write(f"Customers after cleaning: {cust_after}\n\n")
    f.write(f"Products before cleaning: {prod_before}\n")
    f.write(f"Products after cleaning: {prod_after}\n\n")
    f.write(f"Sales before cleaning: {sales_before}\n")
    f.write(f"Sales after cleaning: {sales_after}\n")

cur.close()
conn.close()

print("✅ ETL completed successfully")
print("📄 data_quality_report.txt generated")