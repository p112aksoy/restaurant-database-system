----CREATE----
----Complain Table
CREATE TABLE Complain (
    Complain_ID INT PRIMARY KEY,
    Customer_ID INT,
    Subject VARCHAR(255),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

----Customer Table
CREATE TABLE Customer (
   Customer_ID INT PRIMARY KEY,
   Name VARCHAR(50),
   Last_Name VARCHAR(50),
   Mail VARCHAR(100)
);

----Address Table
CREATE TABLE Address (
    Address_ID INT PRIMARY KEY,
    Customer_ID INT,
    Province VARCHAR(50),
    County VARCHAR(50),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

----Make Table
CREATE TABLE Make (
    Customer_ID INT,
    Reservation_ID INT,
    Attendance_Status VARCHAR(20),
    PRIMARY KEY (Customer_ID, Reservation_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY (Reservation_ID) REFERENCES Reservation(Reservation_ID)
);

----Reservation Table
CREATE TABLE Reservation (
    Reservation_ID INT PRIMARY KEY,
    Date DATE,
    Time TIME,
    Table_ID INT,
    Customer_ID INT,
    FOREIGN KEY (Table_ID) REFERENCES Table_(Table_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

----Table Table
CREATE TABLE Table_ (
    Table_ID INT PRIMARY KEY,
    Restaurant_ID INT,
    Location VARCHAR(50),
    Limitation INT,
    FOREIGN KEY (Restaurant_ID) REFERENCES Restaurant(Restaurant_ID)
);

----Restaurant Table
CREATE TABLE Restaurant (
    Restaurant_ID INT PRIMARY KEY,
    Phone_Number VARCHAR(20),
    Restaurant_Name VARCHAR(50),
    Number_of_Employee INT,
    Capacity_of_Restaurant INT
);

----Employee Table
CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Salary DECIMAL(10,2),
    Restaurant_ID INT,
    Employee_Job VARCHAR(50),
    Hire_Date DATE,
    FOREIGN KEY (Restaurant_ID) REFERENCES Restaurant(Restaurant_ID)
);

----Shift Table
CREATE TABLE Shift (
    Shift_ID INT PRIMARY KEY,
    Start_Time TIME,
    Finish_Time TIME,
	Shift_Type VARCHAR(50)
);

----Work Table
CREATE TABLE Work (
    Employee_ID INT,
    Shift_ID INT,
    Work_Date DATE,
    PRIMARY KEY (Employee_ID, Shift_ID),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Shift_ID) REFERENCES Shift(Shift_ID)
);

----Cleaner Table 
CREATE TABLE Cleaner (
    Employee_ID INT PRIMARY KEY,
	  Area VARCHAR(50),
	  Experiment_Year INT,
	  FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

----CargoOfficer Table
CREATE TABLE CargoOfficer(
    Employee_ID INT PRIMARY KEY,
    Vehicle_Plate VARCHAR(50),
    Experiment_Year INT,
    Max_Cargo_Capacity INT,
    Service_ID INT,
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Service_ID) REFERENCES Take_Away(Service_ID)
);

----Cashier Table
CREATE TABLE Cashier(
    Employee_ID INT PRIMARY KEY,
    Daily_Sales_Total INT,
    Experiment_Year INT,
    Error_Rate INT,
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

----Waiter Table
CREATE TABLE Waiter (
    Employee_ID INT PRIMARY KEY,
    Languages VARCHAR(50),
	  Complaint_Count INT,
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

----Chef Table
CREATE TABLE Chef(
    Employee_ID INT PRIMARY KEY,
    Menu_ID INT,
    Positions VARCHAR(50),
    Skills_ID INT,
    Experiment_Year INT,
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Menu_ID) REFERENCES Menu(Menu_ID),
    FOREIGN KEY (Skills_ID) REFERENCES Skills(Skills_ID)
);

----Skills Table
CREATE TABLE Skills(
    Skills_ID INT PRIMARY KEY,
    Skills_Name VARCHAR(50),
    Category VARCHAR(50)
);

----Menu Table
CREATE TABLE Menu (
    Menu_ID INT PRIMARY KEY,
    Menu_Name VARCHAR(100),
    Publicate_Date DATE
);

----Products Table
CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Kind VARCHAR(50),
    Menu_ID INT,
    Product_Price INT,
    FOREIGN KEY (Menu_ID) REFERENCES Menu(Menu_ID)
);

----Comment Table
CREATE TABLE Comment (
    Comment_ID INT PRIMARY KEY,             
    Customer_ID INT,                        
    Product_ID INT,                          
    Point INT,                               
    Comment_Text TEXT,                      
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),  
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)   
);

----Orders Tablosu
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Order_Type VARCHAR(50),
    Order_Name VARCHAR(100),
    Customer_ID INT,
    Employee_ID INT,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

----Take_Away Tablosu
CREATE TABLE Take_Away (
    Service_ID INT PRIMARY KEY,        
    Address_ID INT,                    
    Order_ID INT, 
    Employee_ID INT,
    FOREIGN KEY (Address_ID) REFERENCES Address(Address_ID), 
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
);

----Payment Tablosu
CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,    
    Order_ID INT,                  
    Way VARCHAR(50),      
    Employee_ID INT,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
	
);

----OrderDetail Table
CREATE TABLE OrderDetail (
    OrderDetail_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    Note VARCHAR(255),
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);


----INSERT---- 
--Complain Table
INSERT INTO Complain (Complain_ID, Customer_ID, Subject)
VALUES
(1000, 10, 'The soup was cold.'),
(2000, 10, 'Late delivery of food.'),
(3000, 20, 'Waiter was rude.');

--Customer Table
INSERT INTO Customer (Customer_ID, Name, Last_Name, Mail)
VALUES 
(10, 'John', 'Smith', 'johnsm@j.com'),
(20, 'Emily', 'Davis', 'emilyda@e.com'),
(30, 'David', 'Clear', 'davidc@k.com'),
(40, 'Sue', 'Can', 'sue@c.com'),
(50, 'Suzan', 'Key', 'suzank@c.com'),
(60, 'Jessie', 'Say', 'jessies@j.com');

--Adress Table
INSERT INTO Address (Address_ID, Customer_ID, Province, County)
VALUES 
(101, 10, 'Istanbul', 'Uskudar'),
(102, 20, 'Istanbul', 'Kadikoy'),
(103, 30, 'Istanbul', 'Besiktas'),
(104, 40, 'Istanbul', 'Maltepe'),
(105, 50, 'Istanbul', 'Kartal'),
(106, 60, 'Istanbul', 'Fatih');

--Make Table
INSERT INTO Make (Customer_ID, Reservation_ID, Attendance_Status)
VALUES 
(10, 1112, 'Attended'),
(20, 2209, 'No-Show');

--Reservation Table
INSERT INTO Reservation(Reservation_ID, Date, Time, Table_ID, Customer_ID)
VALUES 
(1112, '2025-05-09', '14:30:00', 11, 10),
(2209, '2025-05-22', '15:00:00', 22, 20),
(2210, '2025-05-23', '16:00:00', 33, 30),
(2211, '2025-05-24', '17:00:00', 44, 40), 
(2212, '2025-05-25', '19:00:00', 55, 50),
(2213, '2025-05-25', '21:00:00', 66, 60); 

--Table_ Table
INSERT INTO Table_ (Table_ID, Restaurant_ID, Location, Limitation)
VALUES 
(11, 1012, 'near to garden(k11)', 4),
(22, 2012, 'insede of cafe(i22)',10),
(33, 1012, 'near to garden(k11)', 4),
(44, 2012, 'insede of cafe(i22)',10),
(55, 1012, 'near to garden(k11)', 4),
(66, 2012, 'insede of cafe(i22)',10);

--Restaurant Table
INSERT INTO Restaurant (Restaurant_ID, Phone_Number, Restaurant_Name, Number_of_Employee, Capacity_of_Restaurant)
VALUES 
(1012, '0212 651 98 00', 'Kuðu Restaurant', '40', '100'),
(2012, '0212 544 67 78', 'Lale Restaurant', '50', '200');

--Employee Table
INSERT INTO Employee (Employee_ID, First_Name, Last_Name, Salary, Restaurant_ID, Employee_Job, Hire_Date)
VALUES
(111, 'Ahmet', 'Yilmaz', 15000.00, 1012, 'Cleaner','2023-01-15'),
(112, 'Elif', 'Kaya', 13500.50, 1012, 'Cargo Officer','2023-02-10'),
(113, 'Mehmet', 'Demir', 14500.00, 2012, 'Cashier','2023-02-20'),
(114, 'Zeynep', 'Celik', 12000.00, 2012,'Waiter','2023-03-05' ),
(115, 'Timur',  'Cevik', 13000.00, 1012,'Chef','2023-03-15' ),
(116, 'Murat', 'Yilmaz', 15000.00, 1012,'Cleaner' ,'2023-04-01'),
(117, 'Ela', 'Kati', 13500.50, 1012,'Cargo Officer' ,'2023-04-12'),
(118, 'Mehmet', 'Altin', 14500.00, 2012,'Cashier' ,'2023-04-22'),
(119, 'Zeynep', 'Gamze', 12000.00, 2012,'Waiter' ,'2023-05-01'),
(120, 'Hasan',  'Bayram', 13000.00, 1012,'Chef' ,'2023-05-10');

--Shift Table
INSERT INTO Shift (Shift_ID, Start_Time, Finish_Time,Shift_Type)
VALUES
(15, '08:00:00', '16:00:00','Morning'),
(21, '16:00:00', '00:00:00','Evening'),
(32, '00:00:00', '08:00:00','Night');

--Work Table
INSERT INTO Work (Employee_ID, Shift_ID, Work_Date)
VALUES
(111, 15, '2025-05-10'),  
(112, 21, '2025-05-10'),  
(113, 15, '2025-05-11'),  
(114, 32, '2025-05-11'),  
(115, 21, '2025-05-10'),
(116, 15, '2025-05-12'),  
(117, 21, '2025-05-12'),  
(118, 15, '2025-05-13'),  
(119, 32, '2025-05-13'),  
(120, 21, '2025-05-12');

--Cleaner Table
INSERT INTO Cleaner (Employee_ID,Area,Experiment_Year)
VALUES
(111,'Kitchen',9),
(116,'Ýnside the Restaurant',7)

--CargoOfficer Table
INSERT INTO CargoOfficer (Employee_ID,Vehicle_Plate,Experiment_Year,Max_Cargo_Capacity,Service_ID)
VALUES
(112,'34 A 123',5,10,11111),
(117,'34 B 123',15,15,22222)

--Cashier Table
INSERT INTO Cashier (Employee_ID,Daily_Sales_Total,Experiment_Year,Error_Rate)
VALUES
(113,'15000',10,5),
(118,'20000',20,2)

--Waiter Table
INSERT INTO Waiter(Employee_ID, Languages,Complaint_Count) 
VALUES
(114, 'English',5),
(119, 'French',10);

--Skills Table
INSERT INTO Skills (Skills_ID, Skills_Name, Category)
VALUES
(201, 'Grilling', 'Cooking Technique'),
(202, 'Sauce Making', 'Cooking Technique');

-- Chef Table
INSERT INTO Chef (Employee_ID, Menu_ID, Positions, Skills_ID, Experiment_Year)
VALUES 
(115, 60, 'Head Chef', 201, 8),
(120, 62, 'Sous Chef', 202, 5);

--Menu Table
INSERT INTO Menu (Menu_ID, Menu_Name, Publicate_Date)
VALUES
(60, 'Breakfast Menu', '2025-05-01'),
(61, 'Lunch Menu', '2025-05-05'),
(62, 'Dinner Menu', '2025-05-07');

--Products Table
INSERT INTO Products (Product_ID, Product_Name, Kind, Menu_ID,Product_Price)
VALUES
(101, 'Menemen', 'food', 60,500),
(102, 'Toast', 'snak', 60,50),
(103, 'Fried Chicken', 'Main food', 61,550),
(104, 'Mercimek Soup', 'Soup', 61,100),
(105, 'Kebap', 'Main food', 62,1500),
(106, 'Kunefe', 'dessert', 62,120);

--Comment Table
INSERT INTO Comment (Comment_ID, Customer_ID, Product_ID, Point, Comment_Text)
VALUES
(887, 10, 101, 5, 'Menemen is delicious, ý love it!'),
(888, 10, 102, 3, 'Toast is little bit dry, but it is acceptable.'),
(889, 20, 103, 5, 'Fried Chicken is good, you should try!'),
(900, 20, 104, 4, 'Mercimek soup is perfect!'),
(901, 10, 105, 3, 'Kebap is little bit salty but delicious.'),
(902, 20, 106, 5, 'Kunefe is so nice, i can buy it again!');

--Orders Table
INSERT INTO Orders (Order_ID, Order_Type, Order_Name, Customer_ID,Employee_ID)
VALUES 
(1001, 'Online', 'Mercimek Soup Order', 10,114),
(1002, 'In-Store', 'Menemen Order', 20,119),
(1003, 'Online', 'Toast',20,112),
(1004, 'Online', 'Fried Chicken', 10,112);

--Take_Away Table
INSERT INTO Take_Away (Service_ID, Address_ID, Order_ID,Employee_ID) 
VALUES
(11111, 101, 1001,112),   
(22222, 102, 1002,117),  
(33333, 101, 1001,112);

--Payment Table
INSERT INTO Payment (Payment_ID,Order_ID, Way,Employee_ID)
VALUES
(188, 1001, 'credit card',113),         
(388, 1002, 'bank transfer',118); 

--OrderDetail Table
INSERT INTO OrderDetail (OrderDetail_ID, Order_ID, Product_ID, Quantity, Note)
VALUES
(1, 1001, 101, 2, 'Extra spicy'),
(2, 1001, 102, 1, 'No butter'),
(3, 1002, 103, 1, 'Well cooked');

