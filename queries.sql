-- =============== INSERT DATA ==================

INSERT INTO subscription_plan(plan_name,price,duration,features)
VALUES('Basic',100,'1 Month', 'unlimited product add'),
('Half Yearly',500,'6 Month', 'unlimited product add'),
('Yearly',1000,'12 Month', 'unlimited product add');


INSERT INTO vendor(business_name,contact_person,email,phone_number,business_address,plan_id)
VALUES('SmartTech Ltd.','Rahim Khan','rahim@smarttech.com','017XXXXXXXX','Dhaka, Bangladesh',1),
('Walton Digi-Tech','Kabir Shah','kabirshah@walton.com','017XXXXXXXX','Dhaka, Bangladesh',2),
('Computer Mania BD','Rofik Ali','rofikali@gmail.com','017XXXXXXXX','Dhaka, Bangladesh',3);


INSERT INTO product(name,description,price,stock_quantity,status,vendor_id)
VALUES('Laptop','Best laptop in 2026',75000,10,'active',1),
('Intel Computer','intel core i5 14th gen',55000,5,'active',2),
('AMD Computer','AMD Ryzen 5 5500g',45000,20,'active',3),
('Apple','Expensive',150000,5,'inactive',3);


INSERT INTO category(name,description)
VALUES('Electronics','All kind of Electronics product will include in this category'),
('Computers','All computers'),
('Expensive','All Expensive items');


INSERT INTO product_category(product_id,category_id)
VALUES(1,1),
(2,2),
(3,2),
(4,3);


INSERT INTO customer(name,email,phone_number,address)
VALUES('kowshik','kowshikkumarkundu1@gmail.com','01890559627','Gazipur,Dhaka'),
('Shafiq','shafiq@gmail.com','017777777777','Dhaka'),
('Kuddush','kuddush@gmail.com','0199999999999','Sirajganj'),
('Karim Uddin','karimuddin@gmail.com','01788888888','Ishwardi,Pabna'),
('rahim','oldcustomer@gmail.com','017777777777','Dhaka');


INSERT INTO orders(total_amount,order_status,customer_id)
VALUES(45000,'Pending',1),
(150000,'Pending',3),
(75000,'Pending',4),
(195000,'Pending',1),
(75000,'Pending',3),
(75000,'Pending',2);  

INSERT INTO payment(method,amount,payment_status,order_id)
VALUES('Cash on Delivery',45000,'Not Paid',1);


INSERT INTO order_item(quantity,unit_price,subtotal,product_id,order_id)
VALUES(1,45000,45000,3,1),
(1,150000,150000,4,2),
(1,75000,75000,1,3),
(1,150000,150000,4,5),
(1,45000,45000,3,5),
(1,75000,75000,1,6),
(1,75000,75000,1,4);


-- =============== SQL QUERY ==================

-- Question:7 Update the stock quantity of "Laptop" product to 15
UPDATE product
SET stock_quantity = 15
WHERE name = 'Laptop';


-- Question:8 Delete a customer whose email is "oldcustomer@gmail.com"
DELETE FROM customer
WHERE email = 'oldcustomer@gmail.com';


-- Question:9 Write a query to display all vendors along with their subscription plan name and price.
SELECT v.business_name,sp.plan_name,sp.price
FROM subscription_plan AS sp
JOIN vendor AS v
ON sp.plan_id = v.plan_id;


-- Question:10 Find all products under the category "Electronics" with their name, price, and stock
quantity.
SELECT p.name,p.price,p.stock_quantity
FROM product AS p
JOIN product_category AS pc
ON p.product_id = pc.product_id
JOIN category AS c
ON c.category_id = pc.category_id
WHERE c.name = 'Electronics';


-- Question:11 List all orders placed by customer "Karim Uddin", showing order_id, date, total_amount,
-- and status.
SELECT c.name, o.order_id,o.order_date,o.total_amount,o.order_status
FROM customer AS c
JOIN orders AS o
ON o.customer_id = c.customer_id
WHERE c.name = 'Karim Uddin';


-- Question:12 Show the payment details (method, amount, status) for order_id = 1.
SELECT p.method,p.amount,p.payment_status
FROM payment AS p
JOIN orders AS o
ON p.order_id = o.order_id
WHERE p.order_id = 1;


-- Question:13 Find the top 5 best-selling products based on total quantity sold.
SELECT p.name,
SUM(oi.quantity) AS total_sold
FROM order_item oi
JOIN product AS p
ON oi.product_id = p.product_id
GROUP BY p.product_id, p.name
ORDER BY total_sold DESC
LIMIT 5;