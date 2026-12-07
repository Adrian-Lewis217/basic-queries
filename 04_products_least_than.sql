-- 1. What is the name of the table that holds the items Northwind sells?
-- products

/* 2. Write a query to list the product id, product name, and unit price of every
product. */
-- USE northwind;

-- Select ProductID,ProductName,UnitPrice
-- From products

/* 3. Write a query to list the product id, product name, and unit price of every
product. Except this time, sort them in ascending order by price. */
-- Select ProductID,ProductName,UnitPrice
-- From products-- 
-- Order By UnitPrice

/* 4. What are the products that we carry where the unit price is $7.50 or less? */
Select ProductName,UnitPrice
From products
WHERE UnitPrice < 7.50