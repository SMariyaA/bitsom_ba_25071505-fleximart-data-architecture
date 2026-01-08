# Star Schema Design for FlexiMart Data Warehouse

## Section 1: Schema Overview

### FACT TABLE: fact_sales
**Grain:** One row per product per order line item  
**Business Process:** Sales transactions  

**Measures:**
- quantity_sold: Number of units sold
- unit_price: Price per unit at time of sale
- discount_amount: Discount applied to the sale
- total_amount: Final amount after discount

**Foreign Keys:**
- date_key → dim_date
- product_key → dim_product
- customer_key → dim_customer

---

### DIMENSION TABLE: dim_date
**Purpose:** Enables time-based analysis  
**Type:** Conformed dimension  

**Attributes:**
- date_key (PK): Surrogate key (YYYYMMDD)
- full_date: Actual date
- day_of_week: Day name
- day_of_month: Numeric day
- month: Month number (1–12)
- month_name: Month name
- quarter: Q1–Q4
- year: Calendar year
- is_weekend: Boolean flag

---

### DIMENSION TABLE: dim_product
**Purpose:** Stores product details  

**Attributes:**
- product_key (PK): Surrogate key
- product_id: Source system product ID
- product_name: Name of the product
- category: Product category
- subcategory: Product subcategory
- unit_price: Standard product price

---

### DIMENSION TABLE: dim_customer
**Purpose:** Stores customer information  

**Attributes:**
- customer_key (PK): Surrogate key
- customer_id: Source system customer ID
- customer_name: Full customer name
- city: Customer city
- state: Customer state
- customer_segment: Customer segment

---

## Section 2: Design Decisions (150 words)

The star schema is designed at the transaction line-item level, meaning each record in the fact table represents a single product sold in an order. This granularity allows detailed analysis such as product performance, customer behavior, and time-based trends. Surrogate keys are used instead of natural keys to improve query performance and ensure stability, even if source system identifiers change.

This design supports drill-down and roll-up operations by enabling aggregation across different dimensions such as time, product category, and customer segment. For example, sales can be analyzed yearly, quarterly, or monthly using the date dimension. The denormalized structure of the star schema simplifies queries and improves performance for analytical workloads.

---

## Section 3: Sample Data Flow

**Source Transaction:**  
Order #101, Customer John Doe, Product Laptop, Quantity 2, Price 50000  

**Data Warehouse Representation:**

**fact_sales:**  
date_key: 20240115  
product_key: 5  
customer_key: 12  
quantity_sold: 2  
unit_price: 50000  
total_amount: 100000  

**dim_date:**  
date_key: 20240115, full_date: 2024-01-15, month: 1, quarter: Q1  

**dim_product:**  
product_key: 5, product_name: Laptop, category: Electronics  

**dim_customer:**  
customer_key: 12, customer_name: John Doe, city: Mumbai  