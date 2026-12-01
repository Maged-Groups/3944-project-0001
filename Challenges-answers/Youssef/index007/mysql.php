/*
USE data2;
-- //Subquery Challenges// --
SELECT* FROM customers;
SELECT* FROM orders;
SELECT* FROM products;
-- Challenge 1: Customers Without Orders
SELECT
    customerNumber,
    customerName,
    country
FROM customers
WHERE customerNumber NOT IN (
    SELECT customerNumber
    FROM orders
);
-- Challenge 2: Expensive Products
SELECT 
    p.productCode,
    p.productName,
    p.productLine,
    p.buyPrice
FROM products AS p
WHERE p.buyPrice > (
    SELECT AVG(p2.buyPrice)
    FROM products AS p2
    WHERE p2.productLine = p.productLine
);

-- or
SELECT
    productCode,
    productName,
    buyPrice
FROM products
WHERE buyPrice > (
    SELECT AVG(buyPrice)
    FROM products
);

SELECT* FROM customers;
-- Challenge 3: Customers Above Average Credit
SELECT
    customerName,
    creditLimit
FROM customers
WHERE creditLimit > (
    SELECT AVG(creditLimit)
    FROM customers
);
-- Challenge 4: Employees Without Customers
SELECT* FROM customers;
SELECT* FROM employees;
SELECT
    employeeNumber,
    firstName,
    lastName,
    jobTitle
FROM employees
WHERE employeeNumber NOT IN (
    SELECT DISTINCT salesRepEmployeeNumber
    FROM customers
    WHERE salesRepEmployeeNumber IS NOT NULL
);
-- Challenge 5: Products Never Ordered
SELECT * FROM products;
SELECT * FROM orderdetails;

SELECT productCode, productName, productLine FROM products WHERE productCode NOT IN (SELECT DISTINCT productCode FROM orderdetails);

-- Challenge 6: Customers With Large Orders so Total value greater >50000
SELECT * FROM customers;
SELECT * FROM orderdetails;

-- 1 way tried without join 3 tables includes  *
SELECT customerNumber, customerName FROM customers
WHERE customerNumber IN (
    SELECT customerNumber
    FROM orders WHERE orderNumber IN (
        SELECT orderNumber
        FROM orderdetails
        GROUP BY orderNumber
        HAVING SUM(quantityOrdered * priceEach) > 50000));

-- or other way type 
SELECT customerNumber, customerName FROM customers
WHERE customerNumber IN (
    SELECT o.customerNumber FROM orders o
    JOIN orderdetails od ON o.orderNumber = od.orderNumber
    GROUP BY o.orderNumber, o.customerNumber
    HAVING SUM(od.quantityOrdered * od.priceEach) > 50000);

-- Challenge 7: Products Above Their Product Line Average

SELECT * FROM `products`;

SELECT p1.productCode, p1.productName, p1.productLine, p1.buyPrice
FROM products p1
WHERE p1.buyPrice > (
SELECT AVG(p2.buyPrice)
FROM products p2
WHERE p2.productLine = p1.productLine);

-- //Derived Table Challenges//
-- challenge 8 , 9 and 14 is dificult for me ?????

-- Challenge 10: Order Total Values

SELECT * FROM `orderdetails`;

SELECT orderNumber, totalOrderValue
FROM (
    SELECT orderNumber, SUM(quantityOrdered * priceEach) totalOrderValue
    FROM orderdetails GROUP BY orderNumber) orderTotals;

-- Challenge 11: Best Selling Products

SELECT * FROM `products`;

SELECT * FROM `orderdetails`;

SELECT p.productCode, p.productName, s.totalQuantity
FROM products p
JOIN (
    SELECT productCode, SUM(quantityOrdered) totalQuantity
    FROM orderdetails
    GROUP BY productCode
) s ON p.productCode = s.productCode
ORDER BY s.totalQuantity DESC
LIMIT 5;

-- Challenge 12: Customer Payments Summary

SELECT * FROM `customers`;

SELECT * FROM `payments`;

SELECT c.customerNumber, c.customerName, COALESCE(p.totalPayments, 0) totalPayments
FROM customers c
LEFT JOIN (
    SELECT customerNumber, SUM(amount) totalPayments
    FROM payments
    GROUP BY customerNumber
) p ON c.customerNumber = p.customerNumber;

-- Challenge 13: Product Line Statistics

SELECT * FROM `products`;

SELECT productLine, totalProducts, averagePrice, highestPrice
FROM (
    SELECT 
        productLine,
        COUNT(productCode) totalProducts,
        AVG(buyPrice) averagePrice,
        MAX(buyPrice) highestPrice
    FROM products
    GROUP BY productLine
) line_stats;



