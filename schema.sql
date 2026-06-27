-- subscription_plan TABLE
-- =======================

CREATE TABLE subscription_plan(
plan_id SERIAL PRIMARY KEY,
plan_name VARCHAR(100) NOT NULL,
price DECIMAL(10,2),
duration VARCHAR(100),
features TEXT
);


-- vendor TABLE
-- ============

CREATE TABLE vendor(
vendor_id SERIAL PRIMARY KEY,
business_name VARCHAR(100) NOT NULL,
contact_person VARCHAR(100),
email VARCHAR(100) UNIQUE,
phone_number VARCHAR(30) NOT NULL,
business_address TEXT NOT NULL,
plan_id INT,

FOREIGN KEY(plan_id)
REFERENCES subscription_plan(plan_id)
);


-- product TABLE
-- =============

CREATE TABLE product(
product_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
description TEXT,
price DECIMAL(10,2) NOT NULL,
stock_quantity INT DEFAULT 0,
status VARCHAR(20)
CHECK(status IN ('active','inactive')),
vendor_id INT,

FOREIGN KEY(vendor_id)
REFERENCES vendor(vendor_id)
);


-- category TABLE
-- ==============  

CREATE TABLE category(
category_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
description TEXT
);


-- product_category TABLE
-- ====================== 

CREATE TABLE product_category(
product_id INT,
category_id INT,
PRIMARY KEY(product_id, category_id),

FOREIGN KEY(product_id)
REFERENCES product(product_id),

FOREIGN KEY(category_id)
REFERENCES category(category_id)
);


-- customer TABLE
-- ==============

CREATE TABLE customer(
customer_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone_number VARCHAR(30) NOT NULL,
address TEXT
);    


-- orders TABLE
-- ============

CREATE TABLE orders(
order_id SERIAL PRIMARY KEY,
order_date DATE DEFAULT CURRENT_DATE,
total_amount DECIMAL(10,2),
order_status VARCHAR(20)
CHECK (order_status IN
('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
customer_id INT,

FOREIGN KEY(customer_id)
REFERENCES customer(customer_id)
);


-- order_item TABLE
-- ================

CREATE TABLE order_item(
id SERIAL PRIMARY KEY,
quantity INT NOT NULL,
unit_price DECIMAL(10,2),
subtotal DECIMAL(10,2),
product_id INT,
order_id INT,

FOREIGN KEY(product_id)
REFERENCES product(product_id),

FOREIGN KEY(order_id)
REFERENCES orders(order_id)
);


-- payment TABLE
-- =============

CREATE TABLE payment(
payment_id SERIAL PRIMARY KEY,
unique_id UUID DEFAULT gen_random_uuid(),
method VARCHAR(25)
CHECK(method IN(
'Card','Bkash','PayPal', 'Cash on Delivery')
),
amount DECIMAL(10,2),
payment_date DATE DEFAULT CURRENT_DATE,
payment_status VARCHAR(20)
CHECK(payment_status IN(
'Paid','Not Paid'
)),
order_id INT UNIQUE,

FOREIGN KEY(order_id)
REFERENCES orders(order_id)
);



