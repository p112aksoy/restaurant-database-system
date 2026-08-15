-- FUNCTION--

--Personellerin ismini birleþtiren Function
CREATE FUNCTION GetFullName(@FirstName VARCHAR(50),@LastName VARCHAR(50))
RETURNS VARCHAR(50)
AS 
BEGIN
  RETURN(@FirstName + ' ' + @LastName)
END;

SELECT dbo.GetFullName(e.First_Name,e.Last_Name) AS FullName
FROM Employee AS e

--Restorant ID ye göre personellerin bilgisi FUNCTION
CREATE FUNCTION GetEmployeeByRestaourant(@Restaurant_ID INT)
RETURNS TABLE
AS 
RETURN (
SELECT First_Name,Last_Name
FROM Employee
WHERE Restaurant_ID=@Restaurant_ID);
SELECT * FROM dbo.GetEmployeeByRestaourant(1012);

------------------------------------------------------------

--PROCEDURE--

--sp_AddReservation create procedure****
CREATE PROCEDURE sp_AddReservation
@Table_ID INT,
@Customer_ID INT,
@Date DATE,
@Time TIME,
@Result_Message NVARCHAR(100) OUTPUT
AS 
BEGIN 
SET NOCOUNT ON;

IF EXISTS(SELECT 1 FROM Reservation WHERE Table_ID= @Table_ID AND Date =@Date AND Time =@Time)
BEGIN
SET @Result_Message= 'In this time and date, table has  already reservated.'
RETURN
END
DECLARE @NewReservationID INT= (SELECT ISNULL (MAX(Reservation_ID), 2000)+1 FROM Reservation)

INSERT INTO Reservation(Reservation_ID,Date, Time,Table_ID,Customer_ID) 
VALUES (@NewReservationID,@Date,@Time,@Table_ID,@Customer_ID)

SET @Result_Message = 'reservation is added succesfully. ID : ' + CAST (@NewReservationID AS NVARCHAR)
END

--prosedürün çalýþmasý**
DECLARE @Msg NVARCHAR(100)
EXEC sp_AddReservation 
@Table_ID = 33,
@Customer_ID=40,
@Date='2025-05-23',
@Time='18:00:00',
@Result_Message=@Msg OUTPUT;
SELECT @Msg;


--sp_GetWaiterPerformance create procedure**
CREATE PROCEDURE sp_GetWaiterPerformance
@Employee_ID INT,
@PerformanceNote NVARCHAR(100) OUTPUT
AS
BEGIN
SET NOCOUNT ON;

DECLARE @Complaint_Count INT 
SELECT @Complaint_Count= Complaint_Count FROM Waiter WHERE Employee_ID= @Employee_ID
 IF @Complaint_Count IS NULL 
 BEGIN
 SET @PerformanceNote ='Can not find waiter.'
 RETURN
 END

 SET @PerformanceNote = CASE
 WHEN @Complaint_Count <=5 THEN 'Perfect performance!'
 WHEN @Complaint_Count <=10 THEN 'Warn the waiter!'
 ELSE 'Critical situation!'
 END
 END

--prosedürün çalýþmasý***
DECLARE @Note NVARCHAR(100)
EXEC sp_GetWaiterPerformance @Employee_ID=114, @PerformanceNote =@Note OUTPUT
SELECT @Note


CREATE PROCEDURE sp_UpdateCustomerAddress
@Customer_ID INT,
@NewProvice NVARCHAR(50),
@NewCounty NVARCHAR(50),
@ResultMessage NVARCHAR(100) OUTPUT
AS
BEGIN
SET NOCOUNT ON;
IF NOT EXISTS (SELECT 1 FROM Address WHERE Customer_ID=@Customer_ID)
BEGIN
SET @ResultMessage='There has no address by customer!'
RETURN
END

UPDATE Address
SET Province=@NewProvice,
County=@NewCounty
WHERE Customer_ID=@Customer_ID;

SET @ResultMessage='Address is updated with successfully!'
END

--Prosedürün çalýþmasý***
DECLARE @RsltMsg NVARCHAR(100)
EXEC sp_UpdateCustomerAddress
@Customer_ID=10,
@NewProvice='Ankara',
@NewCounty='Kýzýlay',
@ResultMessage=@RsltMsg OUTPUT;
SELECT @RsltMsg;