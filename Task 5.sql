Step 1: Create Tables

 Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Product VARCHAR(100),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

Step 2: Insert Sample Data

INSERT INTO Customers (CustomerID, CustomerName, City) VALUES
(1, 'Div', 'Pune'),
(2, 'Savu', 'Mumbai'),
(3, 'Piuu', 'Delhi');

INSERT INTO Orders (OrderID, CustomerID, Product) VALUES
(101, 1, 'Laptop'),
(102, 1, 'Mouse'),
(103, 2, 'Keyboard'),
(104, 4, 'Monitor');

Step 3: Practice Different Joins

1. INNER JOIN (only matching rows in both tables)

SELECT Customers.CustomerName, Orders.Product
FROM Customers
INNER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

* Shows only customers who have placed orders.


2. LEFT JOIN (all from left, matched from right)

SELECT Customers.CustomerName, Orders.Product
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

*Shows all customers, even those with no orders (Product will be NULL).

3. RIGHT JOIN (all from right, matched from left)

SELECT Customers.CustomerName, Orders.Product
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

*Shows all orders, even if the customer does not exist in Customers (CustomerName will be NULL).

4. FULL OUTER JOIN (all rows from both, match where possible)

*For MySql

SELECT Customers.CustomerName, Orders.Product
FROM Customers
FULL OUTER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

*For SQLite (use UNION of LEFT + RIGHT)

SELECT Customers.CustomerName, Orders.Product
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
UNION
SELECT Customers.CustomerName, Orders.Product
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

