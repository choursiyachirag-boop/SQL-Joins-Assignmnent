use pw_assignmnet;
create table customers
(Customerid int primary key,
CustomerName Varchar(50),
City Varchar(30));
INSERT INTO Customers VALUES
(1,'John Smith','New York'),
(2,'Mary Johnson','Chicago'),
(3,'Peter Adams','Los Angeles'),
(4,'Robert White','Houston'),
(5,'Nancy Miller','Miami');

Create table Orders
(Orderid int primary key,
Customerid int,
Orderdate date,
Amount int);
INSERT INTO Orders VALUES
(101,1,'2024-10-01',250),
(102,2,'2024-10-05',300),
(103,1,'2024-10-07',150),
(104,3,'2024-10-10',450),
(105,6,'2024-10-12',400);

CREATE TABLE Payments 
(PaymentID VARCHAR(10) PRIMARY KEY,
    CustomerID INT,
    PaymentDate DATE,
    Amount INT);
    INSERT INTO Payments VALUES
('P001',1,'2024-10-02',250),
('P002',2,'2024-10-06',300),
('P003',3,'2024-10-11',450),
('P004',4,'2024-10-15',200);
    
    CREATE TABLE Employees 
    (EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerID INT);
    Insert into Employees values
    (1,'Alex Green',NULL),
    (2,'Brian Lee',1),
    (3,'Carol Ray',1),
    (4,'David Kim',2),
    (5,'Eva Smith',2);
    
    ##Q1.;
    
SELECT DISTINCT c.*
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

##Q2.;

SELECT c.*, OrderID, Amount
FROM Customers c
LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID;

##Q3.;

SELECT o.*, CustomerName
FROM Orders o
LEFT JOIN Customers c 
ON o.CustomerID = c.CustomerID;

##Q4.;

SELECT CustomerName, OrderID
FROM Customers c
LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID
UNION
SELECT CustomerName, OrderID
FROM Customers c
RIGHT JOIN Orders o 
ON c.CustomerID = o.CustomerID;

##Q5.;

SELECT c.*
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

##Q6.;

SELECT c.CustomerID,CustomerName
FROM Customers C
JOIN Payments P 
ON C.CustomerID = P.CustomerID
left JOIN Orders O 
ON C.CustomerID = O.CustomerID
WHERE orderid IS NULL;

##Q7.;

SELECT *
FROM Customers c
JOIN Orders o;

##Q8.;

SELECT CustomerName,o.Amount AS OrderAmount,p.Amount AS PaymentAmount
FROM Customers c
LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID
LEFT JOIN Payments p 
ON o.CustomerID = p.CustomerID;

##Q9.

SELECT DISTINCT c.*
FROM Customers c
JOIN Orders o 
ON c.CustomerID = o.CustomerID
JOIN Payments p 
ON c.CustomerID = p.CustomerID;

    
    
    