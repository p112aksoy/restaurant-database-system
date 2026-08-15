--TRIGGER--

--YENÝ MÜÞTERÝ KAYIT 
CREATE TABLE CustomerLog(
Log_ID INT IDENTITY(1,1) PRIMARY KEY,
Customer_ID INT,
Name NVARCHAR(50),
LogDate DATETIME DEFAULT GETDATE()
);
GO
CREATE TRIGGER trg_AfterCustomerInsert ON Customer 
AFTER INSERT 
AS
BEGIN 
INSERT INTO CustomerLog(Customer_ID,Name)
SELECT Customer_ID, Name
FROM INSERTED 
END
--TABLOYA KAYIT ATMA
INSERT INTO Customer (Customer_ID,Name,Last_Name,Mail)
VALUES(70, 'Veli','þaþmaz','velisasmaz@gmail.com');



--ADDRESS KAYIT GÜNCELLEME
CREATE TABLE Address_Update_Log(
Log_ID INT IDENTITY(1,1) PRIMARY KEY,
Address_ID INT,
Old_Province VARCHAR(50),
New_Province VARCHAR(50),
Change_Date DATETIME DEFAULT GETDATE()--GETDATE DATE FUNCTION
);
GO
CREATE TRIGGER trg_After_Address_Update ON Address
AFTER UPDATE
AS
BEGIN
INSERT INTO Address_Update_Log( Address_ID, Old_Province,New_Province)
SELECT 
DELETED.Address_ID,
DELETED.Province,
INSERTED.Province
FROM INSERTED

INNER JOIN DELETED ON INSERTED.Address_ID= DELETED.Address_ID
END;

--GÜNCELLEME YAPILMA AÞAMA
UPDATE Address 
SET Province= 'Ýzmir', County='Foça'
WHERE Address_ID=101



