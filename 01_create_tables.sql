-- STEP 1: Create the database and two tables.
-- Warning: this deletes any old copies of these two tables first,
-- so you can safely run the project again from the start.

CREATE DATABASE IF NOT EXISTS product_sales_ranking;
USE product_sales_ranking;

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;

-- One row for each product
CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category     VARCHAR(50) NOT NULL
);

-- One row for each sale
CREATE TABLE sales (
    sale_id    INT PRIMARY KEY,
    product_id INT NOT NULL,
    sale_date  DATE NOT NULL,
    quantity   INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products (product_id)
);
