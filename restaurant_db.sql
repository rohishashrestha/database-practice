-- Creating table for the Restaurant Management System

CREATE TABLE Customer (
    Cus_id INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE Staff (
    Staff_id INT PRIMARY KEY,
    Name VARCHAR(100),
    Role VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE "Table" (
    Table_id INT PRIMARY KEY,
    Seat INT,
    Status VARCHAR(20)
);

CREATE TABLE Reservation (
    Reservation_id INT PRIMARY KEY,
    Cus_id INT,
    Table_id INT,
    Reservation_Datetime TIMESTAMP ,
    Status VARCHAR(20),
    FOREIGN KEY (Cus_id) REFERENCES Customer(Cus_id),
    FOREIGN KEY (Table_id) REFERENCES "Table"(Table_id)
);

CREATE TABLE Menu (
    Menu_id INT PRIMARY KEY,
    Name VARCHAR(100),
    Description TEXT,
    Price DECIMAL(10,2),
    Category VARCHAR(50)
);

CREATE TABLE "Order" (
    Order_id INT PRIMARY KEY,
    Cus_id INT,
    Table_id INT,
    Staff_id INT,
    Order_Datetime TIMESTAMP,
    FOREIGN KEY (Cus_id) REFERENCES Customer(Cus_id),
    FOREIGN KEY (Table_id) REFERENCES "Table"(Table_id),
    FOREIGN KEY (Staff_id) REFERENCES Staff(Staff_id)
);

CREATE TABLE Order_item (
    Orderitem_id INT PRIMARY KEY,
    Order_id INT,
    Menu_id INT,
    Quantity INT,
    FOREIGN KEY (Order_id) REFERENCES "Order"(Order_id),
    FOREIGN KEY (Menu_id) REFERENCES Menu(Menu_id)
);

CREATE TABLE Payment (
    Payment_id INT PRIMARY KEY,
    Order_id INT,
    Payment_Datetime TIMESTAMP,
    Payment_method VARCHAR(50),
    Amount DECIMAL(10,2),
    FOREIGN KEY (Order_id) REFERENCES "Order"(Order_id)
); 


--CRUD Operations

--1. Create (Insert)
INSERT INTO Customer (Cus_id, Name, Phone, Email) VALUES
(1, 'Rohisha Shrestha', '9841000000', 'rohisha@mail.com'),
(2, 'Nobita Nobi', '9841111111', 'nobita@gmail.com'),
(3, 'Shizuka Minamoto', '9821346576', 'shizuka@gmail.com'),
(4, 'Yumeko Kawai', '9847098765', 'yumeko@gmail.com'),
(5, 'Rachel Green', '9851157809', 'rachel@gmail.com'),
(6, 'Joey Tribbiani', '9802222222', 'joey@gmail.com');

INSERT INTO Staff (Staff_id, Name, Role, Phone, Email) VALUES
(1, 'Suneo Honekawa', 'Waiter', '9841235632', 'suneo@mail.com'),
(2, 'Nobisuke Nobi', 'Manager', '9841395870', 'nobisuke@mail.com'),
(3, 'Hidetoshi Dekisugi', 'Waiter', '9812329043', 'dekisugi@mail.com'),
(4, 'Crayon Shinchan', 'Waiter', '9809324589', 'shinchan@mail.com'),
(5, 'Tamako Nobi', 'Chef', '98133235612', 'tamako@mail.com');

INSERT INTO "Table" (Table_id, Seat, Status) VALUES
(1, 4, 'Available'),
(2, 6, 'Available'),
(3, 4, 'Available'),
(4, 6, 'Reserved'),
(5, 8, 'Available'),
(6, 4, 'Reserved'),
(7, 4, 'Available'),
(8, 4, 'Reserved'),
(9, 2, 'Available'),
(10, 6, 'Available'),
(11, 2, 'Available');

INSERT INTO Reservation (Reservation_id, Cus_id, Table_id, Reservation_Datetime, Status) VALUES
(1, 2, 4, '2025-07-25 12:00:00', 'Confirmed'),
(2, 3, 5, '2025-07-25 14:00:00', 'Confirmed'),
(3, 4, 6, '2025-07-25 15:00:00', 'Pending'),
(4, 5, 8, '2025-07-25 18:00:00', 'Confirmed');

INSERT INTO Menu (Menu_id, Name, Description, Price, Category) VALUES
(1, 'Margherita Pizza', 'Classic cheese pizza', 500.00, 'Main'),
(2, 'Cold Coffee', 'Chilled coffee with ice cream', 250.00, 'Drinks'),
(3, 'Burger', 'Veg/Ham/Chicken patty burger', 300.00, 'Main'),
(4, 'French Fries', 'Crispy fries with dip', 150.00, 'Snacks'),
(5, 'Pasta Alfredo', 'Creamy white sauce pasta', 450.00, 'Main'),
(6, 'Lemon Iced Tea', 'Refreshing lemon iced tea', 180.00, 'Drinks'),
(7, 'Spaghetti', 'Tossed in a rich, slow-simmered tomato sauce', 350.00, 'Snacks'),
(8, 'Club Sandwich', 'Double-layered sandwich with fries', 320.00, 'Main'),
(9, 'Hot Chocolate', 'Warm chocolate drink with cream', 200.00, 'Drinks'),
(10, 'Spring Rolls', 'Crispy vegetable rolls', 180.00, 'Snacks'),
(11, 'Green Salad', 'Healthy mix of veggies and dressing', 220.00, 'Snacks'),
(12, 'Mango Smoothie', 'Chilled mango drink', 270.00, 'Drinks');

INSERT INTO "Order" (Order_id, Cus_id, Table_id, Staff_id, Order_Datetime) VALUES
(101, 2, 4, 1, '2025-07-25 12:15:00'),
(102, 3, 5, 3, '2025-07-25 14:10:00'),
(103, 5, 8, 4, '2025-07-25 18:05:00');

INSERT INTO Order_item (Orderitem_id, Order_id, Menu_id, Quantity) VALUES
(1, 101, 1, 2),
(2, 101, 2, 1),
(3, 102, 3, 1),
(4, 103, 4, 3);

INSERT INTO Payment (Payment_id, Order_id, Payment_Datetime, Payment_method, Amount) VALUES
(1, 101, '2025-07-27 12:45:00', 'Cash', 1250.00),
(2, 102, '2025-07-27 14:35:00', 'Card', 300.00),
(3, 103, '2025-07-27 18:40:00', 'UPI', 450.00);

-- 2. Read

SELECT * FROM Staff; -- select all employees

SELECT Name, Email FROM Customer; -- get all customers name and email

SELECT * FROM "Order"; -- view all order

SELECT * FROM Reservation -- view reservation only for table 1
WHERE Table_id = 4;

SELECT * FROM "Order" -- getting order made betwen two dates
WHERE Order_Datetime BETWEEN '2025-07-01' AND '2025-07-26';

SELECT * FROM Customer -- finding customer whose name starts with 'R'
WHERE Name LIKE 'R%';

SELECT * FROM Payment
WHERE Amount > 1000;

SELECT Name, Role FROM Staff
WHERE Role = 'Waiter';

-- 3. Update 

UPDATE "Table"  -- updating table status to occupied
SET Status = 'Reserved'
WHERE Table_id = 3;
SELECT * FROM "Table";

UPDATE Payment -- changing the payment method
SET Payment_Method = 'eSewa'
WHERE Payment_id = 1;
SELECT * FROM Payment;

UPDATE Customer 
SET Phone = '9811895671' WHERE Cus_id = 1;
SELECT * FROM Customer;

-- 4. Delete

DELETE FROM Reservation
WHERE Reservation_id = 2;
SELECT * FROM Reservation;

DELETE FROM Customer
WHERE Cus_id = 1;
SELECT * FROM Customer;

DELETE FROM "Table"
WHERE Table_id = 2;
SELECT * FROM "Table";

-- Adding Constraints
ALTER TABLE Customer ADD CONSTRAINT unique_email UNIQUE (Email);
ALTER TABLE Menu ADD CONSTRAINT chk_price CHECK (Price > 0);
-- ALTER TABLE "Table" ADD CONSTRAINT def_status DEFAULT 'Available' FOR Status;


-- Commit
BEGIN;

INSERT INTO Customer (Cus_id, Name, Phone, Email)
VALUES (7, 'Monica Geller', '9804444444', 'monica@gmail.com');

COMMIT;
SELECT * FROM Customer;

-- Rollback 
BEGIN;

UPDATE Payment
SET Amount = Amount * 1.20
WHERE Payment_method = 'UPI';

ROLLBACK;
SELECT * FROM Payment;

-- Rollback to Savepoint
BEGIN;

INSERT INTO Menu (Menu_id, Name, Description, Price, Category) VALUES
(13, 'Momo', 'Veg/Buff/Pork flavorful, bite-sized dumplings Classic cheese pizza', 150.00, 'Main');

INSERT INTO "Order" (Order_id, Cus_id, Table_id, Staff_id, Order_Datetime) VALUES
(104, 5, 6, 1, '2025-07-25 17:15:00');

SAVEPOINT before_payment;

INSERT INTO Payment (Payment_id, Order_id, Payment_Datetime, Payment_method, Amount) VALUES
(4, 104, '2025-07-27 12:45:00', 'Cash', 150.00);

ROLLBACK TO SAVEPOINT before_payment;

-- The order and menu insertion stays, but the payment is undone

COMMIT;

SELECT * FROM "Order";
SELECT * FROM Menu;
SELECT * FROM Payment;

-- Inner Join
SELECT C.Name, O.Order_id, P.Amount
FROM Customer C
INNER JOIN "Order" O ON C.Cus_id = O.Cus_id
INNER JOIN Payment P ON O.Order_id = P.Order_id;

-- Left Join with where condition on right join
SELECT C.Name, R.Reservation_Datetime
FROM Customer C
LEFT JOIN Reservation R ON C.Cus_id = R.Cus_id
WHERE R.Status = 'Confirmed';

-- Self Join on Table, for hierarchical data 

ALTER TABLE Staff ADD Manager_id INT;
-- Assign Nobisuke (id: 2) as manager for waiters
UPDATE Staff
SET Manager_id = 2
WHERE Role = 'Waiter';
-- manager id for chef and manager is null
UPDATE Staff
SET Manager_id = NULL
WHERE Role IN ('Manager', 'Chef');

SELECT S1.Name AS Staff, S2.Name AS Manager
FROM Staff S1
JOIN Staff S2 ON S1.Manager_id = S2.Staff_id;

-- pagination for every 20 record
SELECT * FROM Menu
ORDER BY Menu_id
LIMIT 5 OFFSET 0;
--or 
--SELECT * FROM Menu
--ORDER BY Menu_id
--OFFSET 0 ROWS FETCH NEXT 20 ROWS ONLY;

SELECT * FROM Menu
ORDER BY Menu_id
LIMIT 5 OFFSET 5;

SELECT * FROM Menu
ORDER BY Menu_id
LIMIT 5 OFFSET 10;


-- Top 10 records
SELECT * FROM Menu
ORDER BY Price DESC
LIMIT 10;


--Max annual salary of staff
ALTER TABLE Staff ADD Salary NUMERIC(10, 2);

UPDATE Staff SET Salary = 20000 WHERE Staff_id = 1;
UPDATE Staff SET Salary = 50000 WHERE Staff_id = 2;
UPDATE Staff SET Salary = 22000 WHERE Staff_id = 3;
UPDATE Staff SET Salary = 21000 WHERE Staff_id = 4;
UPDATE Staff SET Salary = 45000 WHERE Staff_id = 5;

SELECT MAX(Salary * 12) AS Max_Annual_Salary FROM Staff;
-- or
--SELECT *, (Salary * 12) AS Annual_Salary
--FROM Staff
--WHERE (Salary * 12) = (
--    SELECT MAX(Salary * 12) FROM Staff
--);


select * from Staff;
 