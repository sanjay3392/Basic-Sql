-- Select all columns from the 'customers' table
SELECT * FROM customers;

-- Select specific columns
SELECT first_name, last_name, email FROM customers;

-- Use aliases to rename columns in the output
SELECT first_name AS "First Name", last_name AS "Last Name" FROM customers;

-- Find all customers from a specific city
SELECT * FROM customers WHERE city = 'London';

-- Find products with a price greater than 100
SELECT product_name, price FROM products WHERE price > 100;

-- Use AND/OR for multiple conditions
SELECT * FROM employees WHERE department = 'Sales' AND salary > 50000;
SELECT * FROM products WHERE category = 'Electronics' OR category = 'Books';

-- Find data that contains a specific pattern (using % as a wildcard)
SELECT * FROM customers WHERE first_name LIKE 'Joh%'; -- Finds John, Johanna, etc.


-- Sort customers by last name alphabetically (A-Z)
SELECT * FROM customers ORDER BY last_name ASC;

-- Sort products by price from highest to lowest
SELECT * FROM products ORDER BY price DESC;

-- Sort by multiple columns (e.g., by country, then by city within each country)
SELECT company_name, city, country FROM customers
ORDER BY country ASC, city ASC;

-- Insert a new customer, specifying the columns and values
INSERT INTO customers (first_name, last_name, email, city)
VALUES ('Alice', 'Smith', 'alice.smith@email.com', 'Paris');

-- Insert a new product (if you are providing a value for every column in order)
INSERT INTO products VALUES (105, 'New Widget', 29.99);


-- Update the price for a specific product
UPDATE products SET price = 24.99 WHERE product_id = 101;

-- Update multiple columns for a specific customer
UPDATE customers
SET city = 'Berlin', phone = '+49-30-123456'
WHERE customer_id = 5;


-- Delete a specific customer
DELETE FROM customers WHERE customer_id = 10;

-- Delete all orders that are older than 10 years
DELETE FROM orders WHERE order_date < '2014-01-01';


-- Goal: Get a sorted list of the names and emails of customers in London
-- who have gmail addresses, ordered by their last name.

SELECT
    first_name AS "First Name",
    last_name AS "Last Name",
    email AS "Email"
FROM customers
WHERE city = 'London' -- First condition
    AND email LIKE '%@gmail.com' -- Second condition
ORDER BY last_name ASC; -- Sort the final result