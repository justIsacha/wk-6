-- Retrieve employee details with their office information
SELECT 
    e.firstName, 
    e.lastName, 
    e.email, 
    e.officeCode
FROM employees e
INNER JOIN offices o --ensures only employees with a matching officeCode in offices are included.
    ON e.officeCode = o.officeCode;

-- Retrieve product details with their product line info
SELECT 
    p.productName, 
    p.productVendor, 
    p.productLine
FROM products p
LEFT JOIN productlines pl --returns all products, even if they don’t have a matching record in productlines.
    ON p.productLine = pl.productLine;

-- Retrieve the first 10 orders with customer info
SELECT 
    o.orderDate, 
    o.shippedDate, 
    o.status, 
    o.customerNumber
FROM customers c
RIGHT JOIN orders o -- ensures all orders are included, even if a customer record is missing.
    ON c.customerNumber = o.customerNumber
LIMIT 10;
