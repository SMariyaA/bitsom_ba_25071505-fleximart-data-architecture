-- ===============================
-- INSERT INTO dim_date (Jan–Feb 2024)
-- ===============================

INSERT INTO dim_date VALUES
(20240101,'2024-01-01','Monday',1,1,'January','Q1',2024,false),
(20240102,'2024-01-02','Tuesday',2,1,'January','Q1',2024,false),
(20240103,'2024-01-03','Wednesday',3,1,'January','Q1',2024,false),
(20240104,'2024-01-04','Thursday',4,1,'January','Q1',2024,false),
(20240105,'2024-01-05','Friday',5,1,'January','Q1',2024,false),
(20240106,'2024-01-06','Saturday',6,1,'January','Q1',2024,true),
(20240107,'2024-01-07','Sunday',7,1,'January','Q1',2024,true),
(20240201,'2024-02-01','Thursday',1,2,'February','Q1',2024,false),
(20240202,'2024-02-02','Friday',2,2,'February','Q1',2024,false),
(20240203,'2024-02-03','Saturday',3,2,'February','Q1',2024,true),
(20240204,'2024-02-04','Sunday',4,2,'February','Q1',2024,true);

-- ===============================
-- INSERT INTO dim_product
-- ===============================

INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('P001','Laptop Pro','Electronics','Laptop',50000),
('P002','Smartphone X','Electronics','Mobile',30000),
('P003','Wireless Earbuds','Electronics','Audio',5000),
('P004','Office Chair','Furniture','Seating',12000),
('P005','Dining Table','Furniture','Table',25000),
('P006','Running Shoes','Apparel','Footwear',7000),
('P007','Jacket','Apparel','Outerwear',6000),
('P008','T-Shirt','Apparel','Topwear',1500),
('P009','LED TV','Electronics','Television',45000),
('P010','Bluetooth Speaker','Electronics','Audio',8000),
('P011','Sofa','Furniture','Seating',40000),
('P012','Bookshelf','Furniture','Storage',10000),
('P013','Jeans','Apparel','Bottomwear',3000),
('P014','Smart Watch','Electronics','Wearable',12000),
('P015','Tablet','Electronics','Tablet',20000);

-- ===============================
-- INSERT INTO dim_customer
-- ===============================

INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('C001','John Doe','Mumbai','Maharashtra','Retail'),
('C002','Jane Smith','Delhi','Delhi','Retail'),
('C003','Amit Kumar','Bangalore','Karnataka','Corporate'),
('C004','Sara Khan','Hyderabad','Telangana','Retail'),
('C005','Rahul Verma','Pune','Maharashtra','Corporate'),
('C006','Neha Patel','Ahmedabad','Gujarat','Retail'),
('C007','Vikram Singh','Jaipur','Rajasthan','Retail'),
('C008','Ananya Roy','Kolkata','West Bengal','Corporate'),
('C009','Rohit Mehta','Surat','Gujarat','Retail'),
('C010','Priya Nair','Kochi','Kerala','Retail'),
('C011','Arjun Rao','Chennai','Tamil Nadu','Corporate'),
('C012','Simran Kaur','Amritsar','Punjab','Retail');

-- ===============================
-- INSERT INTO fact_sales
-- ===============================

INSERT INTO fact_sales
(date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount)
VALUES
(20240101,1,1,2,50000,0,100000),
(20240102,2,2,1,30000,2000,28000),
(20240103,3,3,3,5000,0,15000),
(20240104,4,4,1,12000,1000,11000),
(20240105,5,5,1,25000,0,25000),
(20240106,6,6,2,7000,0,14000),
(20240107,7,7,1,6000,500,5500),
(20240201,8,8,4,1500,0,6000),
(20240202,9,9,1,45000,3000,42000),
(20240203,10,10,2,8000,0,16000),
(20240204,11,11,1,40000,2000,38000),
(20240201,12,12,1,10000,0,10000),
(20240202,13,1,3,3000,0,9000),
(20240203,14,2,1,12000,1000,11000),
(20240204,15,3,2,20000,0,40000);