--COMPLEX SQL QUERY--

--personeller ve restoranda çalýþan çalýþanlarýn bilgileri**
--SELECT 
--e.Employee_ID,
--e.First_Name,
--e.Last_Name,
--e.Restaurant_ID,
--r.Restaurant_Name
--FROM Employee AS e
--INNER JOIN Restaurant AS r ON e.Restaurant_ID= r.Restaurant_ID 

--Kuðu restorantýnda çalýþan personellerin bilgileri
--SELECT 
--e.Employee_ID,
--e.First_Name,
--e.Last_Name,
--e.Restaurant_ID,
--r.Restaurant_Name
--FROM Employee AS e
--INNER JOIN Restaurant AS r ON e.Restaurant_ID= r.Restaurant_ID 
--WHERE r.Restaurant_Name='Kugu Restaurant'


--employee deki þefin özellikleri**
--SELECT
--e.Employee_ID,
--CONCAT (e.First_Name, ' ', e.Last_Name) AS Full_Name,
--c.Positions,
--s.Skills_Name,
--s.Category,
--c.Experiment_Year
--FROM Employee AS e
--INNER JOIN Chef AS c ON e.Employee_ID= c.Employee_ID
--INNER JOIN Skills AS s ON c.Skills_ID= s.Skills_ID


--müþterilerin rexervasyon bilgileri**
--SELECT 
--c.Customer_ID,
--CONCAT (c.Name, ' ', c.Last_Name) AS Full_Name,
--r.Reservation_ID,
--re.Restaurant_Name,
--t.Table_ID,
--CONVERT (VARCHAR(5),r.Time) AS TimeInfo
--FROM Customer AS c
--INNER JOIN Reservation AS r ON c.Customer_ID= r.Customer_ID
--INNER JOIN Table_ AS t ON r.Table_ID= t.Table_ID
--INNER JOIN Restaurant AS re ON t.Restaurant_ID= re.Restaurant_ID



--sipariþ isim ve diðer bilgileri**
--SELECT 
--o.Order_ID,
--od.OrderDetail_ID,
--p.Product_ID,
--o.Order_Type,
--o.Order_Name,
--p.Kind,
--od.Quantity,
--p.Product_Price
--FROM Orders AS o 
--INNER JOIN OrderDetail AS od ON o.Order_ID= od.Order_ID
--INNER JOIN Products AS p ON od.Product_ID= p.Product_ID
--WHERE Order_Type='Online'
 


--kargocu sipariþleri belirli adreslere götürdüðünün bilgisi**
--SELECT 
--ca.Service_ID,
--e.Employee_Job,
--CONCAT (e.First_Name, ' ', e.Last_Name) AS Full_Name,
--ca.Vehicle_Plate,
--o.Order_Name,
--ad.County,
--ad.Province
--FROM CargoOfficer AS ca
--INNER JOIN Take_Away AS ta ON ca.Service_ID= ta.Service_ID
--INNER JOIN Address AS ad ON ad.Address_ID= ta.Address_ID
--INNER JOIN Orders AS o ON ta.Order_ID= o.Order_ID
--INNER JOIN Employee AS e ON ca.Employee_ID= e.Employee_ID

--Personellerin çalýþtýðý restorant gruplamasýna göre sayýlarý
--SELECT
--re.Restaurant_Name AS RestaurantName,
--COUNT(Employee_ID) AS CountOfEmployee
--FROM Employee AS e
--INNER JOIN Restaurant AS re ON e.Restaurant_ID= re.Restaurant_ID
--GROUP BY re.Restaurant_ID , re.Restaurant_Name
--HAVING AVG(e.Salary)> 12000

--ORDER BY ve Limit 
--SELECT TOP 8
--First_Name AS EmployeeName,
--Last_Name AS LastName
--FROM Employee
--ORDER BY First_Name ASC

--employee sayýsý**
--SELECT 
--COUNT (First_Name ) AS TotalEmployeeCount
--FROM Employee 


--kaç tane ürün olduðu ve fiyatlarýn ortalamasý**
--SELECT
--COUNT(Product_Name) AS TotalProductQuantity, 
--AVG (Product_Price) AS AverageProductPrice
--FROM Products

-- max min maaþ hesaplama**
--SELECT 
--MAX(Salary) AS MaxSalary,
--MIN(Salary) AS MinSalary
--FROM Employee

--Yapýlan yorumlarýn puan ortalamasý
--SELECT
--AVG(Point) AS AvgPoint
--FROM Comment
---------LEFT JOIN---------
--SELECT 
--c.Customer_ID,
--c.Name,
--c.Last_Name,
--c.Mail,
--co.Subject as Complain_Subject
--FROM Customer c
--LEFT JOIN Complain co ON c.Customer_ID=co.Customer_ID --soldaki veri customer verileri hepsi gelir karþýsýna eþleþenleri getirir.
---------RIGHT JOIN---------
--SELECT
--c.Customer_ID,
--c.Name,
--c.Last_Name,
--co.Subject
--FROM Customer c
--RIGHT JOIN Complain co ON  c.Customer_ID =co.Customer_ID --right join, left join in tam tersi.

--SELECT 
--m.Menu_ID,
--p.Product_Name,
--p.Product_Price
--FROM Menu m
--RIGHT JOIN Products p ON m.Menu_ID=p.Menu_ID


-------------------------------------------------------------

-- FUNCTION--

--Personellerin ismini birleþtiren Function
--CREATE FUNCTION GetFullName(@FirstName VARCHAR(50),@LastName VARCHAR(50))
--RETURNS VARCHAR(50)
--AS 
--BEGIN
--  RETURN(@FirstName + ' ' + @LastName)
--END;

--SELECT dbo.GetFullName(e.First_Name,e.Last_Name) AS FullName
--FROM Employee AS e

--Restorant ID ye göre personellerin bilgisi FUNCTION
--CREATE FUNCTION GetEmployeeByRestaourant(@Restaurant_ID INT)
--RETURNS TABLE
--AS 
--RETURN (
--SELECT First_Name,Last_Name
--FROM Employee
--WHERE Restaurant_ID=@Restaurant_ID);
--SELECT * FROM dbo.GetEmployeeByRestaourant(1012);



