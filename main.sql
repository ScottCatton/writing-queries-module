-- Create and use shopping database 
CREATE DATABASE shopping;
USE shopping;

-- Drop Table product_categories;
CREATE TABLE product_categories(
    id int primary key auto_increment,
    title varchar(45)
);
-- drop table products;
CREATE TABLE products(
    id int primary key auto_increment,
    title varchar(45),
    description MEDIUMTEXT,
    product_category_id int,
    foreign key (product_category_id) references product_categories(id),
    price double,
    quantity int
);
-- Drop Table orders;
CREATE TABLE orders(
    id int primary key auto_increment,
    product_id int,
    foreign key (product_id) references products(id),
    name varchar(45),
    email varchar(45),
    order_date DATETIME
);

-- Insert dummy data
INSERT INTO product_categories(title) VALUES ("Grocery"), ("Electronics"), ("Apparel"), ("Other");
INSERT INTO products(title, description, product_category_id, price, quantity) VALUES ("Broccoli", "Fresh from the local farms", 1, 3.99, 10), ("Salmon", "Fillet of Atlantic Salmon", 1, 19.99, 5), ("Laptop", "Lenovo brand laptop", 2, 999.99, 2), ("Sweater", "Casual style sweater", 3, 49.99, 4), ("Bicycle", "10 speed bicycle", 4, 699.99, 2);
INSERT INTO orders(product_id, name, email, order_date) VALUES (3, "Scott's Order", "scott@demo.ca", now()),(1, "Scott's Order 2", "scott@demo.ca", now()), (3, "John's Order", "john@demo.ca", now()), (4, "Jim's Order", "jim@demo.ca", now());
INSERT INTO orders(product_id, name, email, order_date) VALUES (2, "Another Order", "another@demo.ca", now());
INSERT INTO orders(product_id, name, email, order_date) VALUES (1, "Another Order 2", "another2@demo.ca", now());

-- Queries based on requirements
-- 1. Get all orders from the most recent to the oldest.
SELECT * FROM orders o order by o.order_date desc;
-- 2. Get all products belonging to a particular category (Grocery)
SELECT * FROM products p WHERE p.product_category_id = 1;
-- 3. Get the top three most expensive products in the products table.
SELECT * FROM products p order by price desc limit 3;
-- 4. Get the total number of products under each product category.
SELECT product_category_id AS "Category id", count(product_category_id) AS "# of products" FROM products GROUP BY product_category_id;
-- 5. Get the top three selling products based on the number of orders.
SELECT p.title AS "Top 3 Product Ordered", p.product_category_id AS "Category id", count(o.product_id) AS "# of orders" FROM products p JOIN orders o ON p.id = o.product_id GROUP BY p.title, p.product_category_id ORDER BY count(o.product_id) desc limit 3;