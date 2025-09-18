-- SELECT * FROM salesdb.productdetails;

/*
Question 1 Achieving 1NF (First Normal Form) 🛠️
You are given the following table ProductDetail:
In the table above, the Products column contains multiple values, which violates 1NF.
Write an SQL query to transform this table into 1NF, ensuring that each row represents a single product for an order
*/
INSERT INTO productdetails (OrderID, CustomerName,Product)
values ("101", "John Doe", "Laptop"),
		("101", "John Doe", "Mouse"),
("102",	"Jane Smith",	"Tablet"),
("102",	"Jane Smith",	"Keyboard"),
("102",	"Jane Smith",	"Mouse"),
("103",	"Emily Clark",	"Phone");


-- Drop tables if they already exist to ensure a clean run.
-- This is useful for testing the script multiple times.
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS OrderItems;

-- 1. Create the 'Orders' table to store order details.
-- This table removes the partial dependency of CustomerName on OrderID.
-- The primary key is OrderID.
CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerName VARCHAR(255)
);

-- 2. Populate the 'Orders' table with unique OrderID and CustomerName pairs
-- from the original OrderDetails table. The DISTINCT keyword is crucial
-- to avoid duplicate entries for each OrderID.
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT
  OrderID,
  CustomerName
FROM
  OrderDetails;

-- 3. Create the 'OrderItems' table to store product and quantity information.
-- The composite primary key is (OrderID, Product).
CREATE TABLE OrderItems (
  OrderID INT,
  Product VARCHAR(255),
  Quantity INT,
  PRIMARY KEY (OrderID, Product),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- 4. Populate the 'OrderItems' table with the product and quantity data,
-- linking it to the Orders table via OrderID.
INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT
  OrderID,
  Product,
  Quantity
FROM
  OrderDetails;

-- Optional: You can now query your new tables to verify the transformation.
SELECT * FROM Orders;
SELECT * FROM OrderItems;


