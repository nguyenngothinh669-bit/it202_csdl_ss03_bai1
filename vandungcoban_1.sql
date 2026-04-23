CREATE DATABASE Session03_db; 
USE Session03_db; 
 
CREATE TABLE PRODUCTS (
	ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50), 
    OriginalPrice DECIMAL(18,2)
); 

INSERT INTO PRODUCTS (ProductID,ProductName,Category,OriginalPrice)
VALUES 
(1,'iphone 15','Electronics',20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000); 

SELECT * FROM PRODUCTS ; 

START TRANSACTION;
SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCTS 
SET OriginalPrice = OriginalPrice * 0.9 
WHERE Category = 'Electronics' ; 

COMMIT ; 
 