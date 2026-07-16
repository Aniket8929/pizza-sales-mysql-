CREATE DATABASE pizza_sales;
USE pizza_sales;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    date DATE NOT NULL,
    time TIME NOT NULL
);

-- ===========================================
-- Create Pizza Types Table
-- ===========================================

CREATE TABLE pizza_types (
    pizza_type_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(30) NOT NULL,
    ingredients TEXT NOT NULL
);

-- ===========================================
-- Create Pizzas Table
-- ===========================================

CREATE TABLE pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type_id VARCHAR(50) NOT NULL,
    size VARCHAR(5) NOT NULL,
    price DECIMAL(5,2) NOT NULL
);

-- ===========================================
-- Create Order Details Table
-- ===========================================

CREATE TABLE order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    pizza_id VARCHAR(50) NOT NULL,
    quantity INT NOT NULL
);





ALTER TABLE pizzas
ADD CONSTRAINT fk_pizzas_pizza_types
FOREIGN KEY (pizza_type_id)
REFERENCES pizza_types(pizza_type_id);

ALTER TABLE order_details
ADD CONSTRAINT fk_order_details_orders
FOREIGN KEY (order_id)
REFERENCES orders(order_id);

ALTER TABLE order_details
ADD CONSTRAINT fk_order_details_pizzas
FOREIGN KEY (pizza_id)
REFERENCES pizzas(pizza_id);

DESC orders;
DESC order_details;
DESC pizza_types;
DESC pizzas;

select * from orders;
select * from pizzas;
select * from pizza_types;
select * from order_details;