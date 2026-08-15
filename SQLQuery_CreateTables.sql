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
