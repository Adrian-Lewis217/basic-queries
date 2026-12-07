-- 1. What is the name of the table that holds the items Northwind sells?
-- products

/* 2. Write a query to list the product id, product name, and unit price of every
product. */
-- USE northwind;

Select ProductID,ProductName,UnitPrice
From products;

/* 3. Write a query to list the product id, product name, and unit price of every
product. Except this time, sort them in ascending order by price. */
Select ProductID,ProductName,UnitPrice
From products-- 
Order By UnitPrice;

/* 4. What are the products that we carry where the unit price is $7.50 or less? */
Select ProductName,UnitPrice
From products
WHERE UnitPrice < 7.50;

/* 5. What are the products that we carry where we have at least 100 units on hand?
Order them in descending order by price. */
SELECT ProductName,UnitPrice,UnitsInStock
FROM products
WHERE UnitsInStock < 100
ORDER BY UnitPrice DESC;

/* 6. What are the products that we carry where we have at least 100 units on hand?
Order them in descending order by price. If two or more have the same price, list
those in ascending order by product name. */
SELECT DISTINCT ProductName,UnitPrice,UnitsInStock
FROM products
WHERE UnitsInStock < 100
ORDER BY UnitPrice DESC;

/* 7. What are the products that we carry where we have no units on hand, but 1 or
more units of them on backorder? Order them by product name. */
SELECT DISTINCT ProductName,UnitPrice,UnitsInStock
FROM products
WHERE UnitsInStock = 0 AND UnitsOnOrder >= 1
ORDER BY ProductName;