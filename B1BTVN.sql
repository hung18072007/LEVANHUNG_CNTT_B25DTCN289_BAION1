CREATE DATABASE BAION1;
USE BAION1;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(15, 2) CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0912345678', 'Hanoi', 'VIP'),
('Tran Thi B', '0987654321', 'HCM', 'Normal'),
('Le Van C', '0901112223', 'Danang', 'VIP'),
('Pham Minh D', '0934445556', 'Can Tho', 'Normal'),
('Hoang An E', '0978889990', 'Hai Phong', 'Normal'),
('Do Thanh F', '0961234567', 'Hue', 'Normal'),
('Bui Bich G', '0945556667', 'Vinh', 'Normal');


INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop Dell', 'Electronics', 20000000, 50),
('iPhone 15', 'Electronics', 25000000, 30),
('Mechanical Keyboard', 'Electronics', 1500000, 100),
('Sofa Bed', 'Furniture', 5000000, 10),
('Dining Table', 'Furniture', 3000000, 15),
('Office Chair', 'Furniture', 1200000, 20),
('T-Shirt', 'Fashion', 200000, 200),
('Jeans', 'Fashion', 400000, 150),
('Sneakers', 'Fashion', 800000, 80),
('Old Monitor', 'Electronics', 1000000, 0);


INSERT INTO orders (customer_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(4, 'completed'),
(5, 'completed');


INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 20000000), (1, 2, 1, 25000000), (1, 3, 2, 3000000),
(2, 4, 1, 5000000), (2, 5, 1, 3000000),
(3, 1, 1, 20000000),
(4, 7, 2, 400000), (4, 8, 1, 400000),
(5, 9, 1, 800000), (5, 6, 2, 2400000), (5, 1, 1, 20000000), (5, 2, 1, 25000000);
UPDATE products 
SET stock = stock - 5 
WHERE id = 1;