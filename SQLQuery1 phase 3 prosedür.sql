--PROCEDURE--

--sp_AddReservation create procedure****
--CREATE PROCEDURE sp_AddReservation
--@Table_ID INT,
--@Customer_ID INT,
--@Date DATE,
--@Time TIME,
--@Result_Message NVARCHAR(100) OUTPUT
--AS 
--BEGIN 
--SET NOCOUNT ON;

--IF EXISTS(SELECT 1 FROM Reservation WHERE Table_ID= @Table_ID AND Date =@Date AND Time =@Time)
--BEGIN
--SET @Result_Message= 'In this time and date, table has  already reservated.'
--RETURN
--END
--DECLARE @NewReservationID INT= (SELECT ISNULL (MAX(Reservation_ID), 2000)+1 FROM Reservation)

--INSERT INTO Reservation(Reservation_ID,Date, Time,Table_ID,Customer_ID) 
--VALUES (@NewReservationID,@Date,@Time,@Table_ID,@Customer_ID)

--SET @Result_Message = 'reservation is added succesfully. ID : ' + CAST (@NewReservationID AS NVARCHAR)
--END

----prosedürün çalýþmasý**
--DECLARE @Msg NVARCHAR(100)
--EXEC sp_AddReservation 
--@Table_ID = 33,
--@Customer_ID=40,
--@Date='2025-05-23',
--@Time='18:00:00',
--@Result_Message=@Msg OUTPUT;
--SELECT @Msg;


----sp_GetWaiterPerformance create procedure**
--CREATE PROCEDURE sp_GetWaiterPerformance
--@Employee_ID INT,
--@PerformanceNote NVARCHAR(100) OUTPUT
--AS
--BEGIN
--SET NOCOUNT ON;

--DECLARE @Complaint_Count INT 
--SELECT @Complaint_Count= Complaint_Count FROM Waiter WHERE Employee_ID= @Employee_ID
-- IF @Complaint_Count IS NULL 
-- BEGIN
-- SET @PerformanceNote ='Can not find waiter.'
-- RETURN
-- END

-- SET @PerformanceNote = CASE
-- WHEN @Complaint_Count <=5 THEN 'Perfect performance!'
-- WHEN @Complaint_Count <=10 THEN 'Warn the waiter!'
-- ELSE 'Critical situation!'
-- END
-- END

----prosedürün çalýþmasý***
--DECLARE @Note NVARCHAR(100)
--EXEC sp_GetWaiterPerformance @Employee_ID=114, @PerformanceNote =@Note OUTPUT
--SELECT @Note


--CREATE PROCEDURE sp_UpdateCustomerAddress
--@Customer_ID INT,
--@NewProvice NVARCHAR(50),
--@NewCounty NVARCHAR(50),
--@ResultMessage NVARCHAR(100) OUTPUT
--AS
--BEGIN
--SET NOCOUNT ON;
--IF NOT EXISTS (SELECT 1 FROM Address WHERE Customer_ID=@Customer_ID)
--BEGIN
--SET @ResultMessage='There has no address by customer!'
--RETURN
--END

--UPDATE Address
--SET Province=@NewProvice,
--County=@NewCounty
--WHERE Customer_ID=@Customer_ID;

--SET @ResultMessage='Address is updated with successfully!'
--END

----Prosedürün çalýþmasý***
--DECLARE @RsltMsg NVARCHAR(100)
--EXEC sp_UpdateCustomerAddress
--@Customer_ID=10,
--@NewProvice='Ankara',
--@NewCounty='Kýzýlay',
--@ResultMessage=@RsltMsg OUTPUT;
--SELECT @RsltMsg;

-----------------------------------
--TRIGGER--

--YENÝ MÜÞTERÝ KAYIT 
--CREATE TABLE CustomerLog(
--Log_ID INT IDENTITY(1,1) PRIMARY KEY,
--Customer_ID INT,
--Name NVARCHAR(50),
--LogDate DATETIME DEFAULT GETDATE()
--);
--GO
--CREATE TRIGGER trg_AfterCustomerInsert ON Customer 
--AFTER INSERT 
--AS
--BEGIN 
--INSERT INTO CustomerLog(Customer_ID,Name)
--SELECT Customer_ID, Name
--FROM INSERTED 
--END
--TABLOYA KAYIT ATMA
--INSERT INTO Customer (Customer_ID,Name,Last_Name,Mail)
--VALUES(70, 'Veli','þaþmaz','velisasmaz@gmail.com');



--ADDRESS KAYIT GÜNCELLEME
--CREATE TABLE Address_Update_Log(
--Log_ID INT IDENTITY(1,1) PRIMARY KEY,
--Address_ID INT,
--Old_Province VARCHAR(50),
--New_Province VARCHAR(50),
--Change_Date DATETIME DEFAULT GETDATE()--GETDATE DATE FUNCTION
--);
--GO
--CREATE TRIGGER trg_After_Address_Update ON Address
--AFTER UPDATE
--AS
--BEGIN
--INSERT INTO Address_Update_Log( Address_ID, Old_Province,New_Province)
--SELECT 
--DELETED.Address_ID,
--DELETED.Province,
--INSERTED.Province
--FROM INSERTED

--INNER JOIN DELETED ON INSERTED.Address_ID= DELETED.Address_ID
--END;

--GÜNCELLEME YAPILMA AÞAMA
--UPDATE Address 
--SET Province= 'Ýzmir', County='Foça'
--WHERE Address_ID=101



