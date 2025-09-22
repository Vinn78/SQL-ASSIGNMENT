CREATE DATABASE Retail_StoreDB;
USE Retail_StoreDB;

CREATE TABLE Customers (
Customer_ID INT PRIMARY KEY,
NAME VARCHAR(50),
Email VARCHAR(50) UNIQUE,
PhoneNumber VARCHAR(10) UNIQUE
);

CREATE TABLE Products (
Product_ID INT PRIMARY KEY,
Product_Name VARCHAR(50),
Price DECIMAL(6,2),
Stock INT
);

CREATE TABLE Orders (
Order_ID INT PRIMARY KEY,
Customer_ID INT,
Order_Date DATE,
Total_Amount DECIMAL(6,2)
);

CREATE TABLE OrderDetails (
OrderDetail_ID INT PRIMARY KEY,
Order_ID INT,
Product_ID INT,
Quantity INT,
SubTotal DECIMAL(6,2)
);

CREATE TABLE Payments (
Payment_ID INT PRIMARY KEY,
Order_ID INT,
Payment_Date DATE,
Amount DECIMAL(6,2),
Payment_Method VARCHAR(50)
);

INSERT INTO Customers VALUES
(23100,'Vinayak Goyal', 'vinayakgoyal5490@gmail.com','9127402745'),
(23102,'Parth Arora','partharora345@gmail.com','9127890347'),
(23103,'Kavyansh Chandel','kavya34nsh23@gmail.com','7120934678'),
(23104,'Niel Jacob','niel56jacob99@gmail.com','8790234167'),
(23105,'Dev Parik','dev12parik44@gmail.com','7689260238'),
(23106,'Sarvesh Waani','sarveshwaani345@gmail.com','7789230123'),
(23107,'Vasva Kumar','vasva2309@gmail.com','7923076581'),
(23108,'Vihaan Tiwari','tiwari33vihaan12@gmail.com','8901212178'),
(23109,'Sakaar Singh','sakaarsingh021@gmail.com','6729103474'),
(23110,'Devansh Singhal','devansh1230@gmail.com','8923710234'),
(23111,'Ashish Kumar','ashishkumar3019@gmail.com','9012387645'),
(23112,'Alka Munjal','alkamunjal1770@gmail.com','9087890934'),
(23113,'Sahas Swamy','sahasswamy767@gmail.com','9809874578'),
(23114,'Aryan Kumar','aryankumar990@gmail.com','6678345091'),
(23115,'Yug Goyal','yug435@gmailcom','7878789456'),
(23116,'Rijul Madan','rijulmadan1109@gmail.com','7453109845'),
(23117,'Shourya Rajput','shouryarajput912@gmail.com','9898347676'),
(23118,'Vinayak Sikri','vinayaksikri0230@gmail.com','9821220902'),
(23119,'Karan Chaudhary','karan17chaudhary@gmail.com','7689023465'),
(23120,'Saksham Mehla','saksham89972@gmail.com','8923189110');

INSERT INTO Products VALUES 
(1021,'LAPTOP',1670000,60),
(3022,'MOUSE',1400,400),
(2023,'KEYBOARD',2500,30),
(4324,'MOUSEPAD',400,60),
(4325,'PENDIRVE',2500,155),
(1226,'HARDDISK',10000,55),
(6727,'NVMERAM',6000,20),
(9828,'POWERBANK',4500,40), 
(5429,'CHARGER',2400,35),
(3430,'CABLE',2200,35),
(1231,'TV',57000,200),
(1632,'MONITOR',78000,135), 
(8733,'SMARTPHONE',94000,255),
(6734,'PLAYSTATION',65000,200),
(6435,'HEADPHONE',15400,140),
(9236,'TWS',6500,50),
(4537,'NECKBAND',3400,30),
(7738,'SPEAKER',4400,70),
(8839,'SMARTWATCH',25000,35),
(2340,'PROJECTOR',34000,30);

INSERT INTO Orders VALUES
(1,23100,'2025-09-01',234000),
(2,23100,'2025-09-02',23000),
(3,23104,'2025-09-03',453000),
(4,23104,'2025-09-04',78900),
(5,23104,'2025-09-05',34200),
(6,23104,'2025-09-06',223000),
(7,23107,'2025-09-07',89000),
(8,23100,'2025-09-08',56700),
(9,23110,'2025-09-09',102000),
(10,23110,'2025-09-10',23400),
(11,23111,'2025-09-11',89800),
(12,23112,'2025-09-12',45600),
(13,23113,'2025-09-13',340000),
(14,23114,'2025-09-14',430000),
(15,23115,'2025-09-15',54000),
(16,23116,'2025-09-16',32421),
(17,23117,'2025-09-17',98574),
(18,23118,'2025-09-18',93847),
(19,23119,'2025-09-19',450000),
(20,23120,'2025-09-20',34398);

INSERT INTO OrderDetails VALUES
(1,1,1021,23,34234232),
(2,2,3022,34,42424234),
(3,3,2023,54,43532523),
(4,4,4324,53,53453523),
(5,5,4325,65,45324524),
(6,6,1021,75,3453523),
(7,7,6727,54,32452343),
(8,8,9828,75,45234245),
(9,9,1021,110,37434532),
(10,10,2023,12,3452345),
(11,11,1231,76,3325234),
(12,12,1021,98,5235234),
(13,13,1021,65,3455646),
(14,14,6734,34,2423453),
(15,15,1021,53,4534456),
(16,16,9236,21,4523532),
(17,17,2023,34,3523455),
(18,18,2023,87,56765756),
(19,19,1021,28,6565464),
(20,20,2340,120,43464363);

INSERT INTO Payments VALUES
(1,1,'2025-09-01',234234,'UPI'),
(2,2,'2025-09-02',242342,'CREDIT CARD'),
(3,3,'2025-09-03',765656,'UPI'),
(4,4,'2025-09-04',353433,'UPI'),
(5,5,'2025-09-05',434556,'UPI'),
(6,6,'2025-09-06',512344,'UPI'),
(7,7,'2025-09-07',654435,'CREDIT CARD'),	
(8,8,'2025-09-08',423434,'CREDIT CARD'),
(9,9,'2025-09-09',546543,'CREDIT CARD'),
(10,10,'2025-09-10',345433,'CASH'),
(11,11,'2025-09-11',354352,'CASH'),
(12,12,'2025-09-12',234235,'CASH'),
(13,13,'2025-09-13',875757,'UPI'),
(14,14,'2025-09-14',435254,'UPI'),
(15,15,'2025-09-15',234234,'CASH'),
(16,16,'2025-09-16',234253,'CASH'),
(17,17,'2025-09-17',546454,'CREDIT CARD'),
(18,18,'2025-09-18',876544,'DEBIT CARD'),
(19,19,'2025-09-19',342223,'DEBIT CARD'),
(20,20,'2025-09-20',976544,'DEBIT CARD');
SELECT * FROM Customers;
SELECT * FROM Products; 
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM Payments;


-- Q1. What are the products having stock less than 50? 
SELECT Product_ID, Product_Name, Stock
FROM Products WHERE Stock < 50;

-- Q2. What are the details of all orders placed by the customer with ID 23100?
SELECT Orders.Order_ID, Orders.Order_Date, Orders.Total_Amount
FROM Orders WHERE Customer_ID = 23100;

-- Q3. Who were the customers that made payments using Cash?
SELECT DISTINCT Customers.Customer_ID, Customers.Name
FROM Customers JOIN Orders ON Customers.Customer_ID = Orders.Customer_ID JOIN Payments ON Orders.Order_ID = Payments.Order_ID
WHERE Payments.Payment_Method = 'Cash';

-- Q4. Which orders have a total amount greater than 300000?
SELECT Order_ID, Customer_ID, Order_Date, Total_Amount
FROM Orders WHERE Total_Amount > 300000;

-- Q5. What products were included in order ID 7, along with their quantity and subtotal?
SELECT OrderDetail_ID, Product_ID, Quantity, SubTotal
FROM OrderDetails WHERE Order_ID = 7;

-- Q6. What are the top 3 products with the highest total quantity ordered?
SELECT Products.Product_Name, SUM(OrderDetails.Quantity) AS Total_Ordered
FROM OrderDetails JOIN Products ON OrderDetails.Product_ID = Products.Product_ID
GROUP BY Products.Product_Name
ORDER BY Total_Ordered DESC
LIMIT 3;	
