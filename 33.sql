use supermarket;
show tables;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    product_name VARCHAR(100));
    
INSERT INTO customers (customer_id, name, email, product_name) VALUES
(1, 'Ravi', 'ravi@example.com', 'Laptop'),
(2, 'Priya', NULL, 'Mobile'),
(3, 'Anil', 'anil@example.com', 'Tablet'),
(4, 'Kiran', 'kiran@example.com', 'Headphones'),
(5, 'Meena', NULL, 'Camera'),
(6, 'Rajesh', 'rajesh@example.com', 'Printer'),
(7, 'Sita', 'sita@example.com', 'Keyboard'),
(8, 'Arjun', NULL, 'Mouse'),
(9, 'Vijay', 'vijay@example.com', 'Monitor'),
(10, 'Deepa', 'deepa@example.com', 'Speakers'),
(11, 'Naveen', NULL, 'Smartwatch'),
(12, 'Lakshmi', 'lakshmi@example.com', 'Projector'),
(13, 'Hari', 'hari@example.com', 'Router'),
(14, 'Swathi', 'swathi@example.com', 'Hard Drive'),
(15, 'Manoj', NULL, 'Power Bank'),
(16, 'Kavya', 'kavya@example.com', 'SSD'),
(17, 'Sunil', 'sunil@example.com', 'RAM'),
(18, 'Pooja', NULL, 'Microphone'),
(19, 'Gopal', 'gopal@example.com', 'Webcam'),
(20, 'Shreya', 'shreya@example.com', 'Charger');

select name from customers LIMIT 11,5;