USE Northwind

/*A. Select + Like '%'*/
/*1*/
--SELECT EmployeeID, FirstName, LastName, Title, BirthDate 
--FROM Employees
--WHERE Title LIKE '%Sales%'

/*2*/
--SELECT ProductID, ProductName, UnitPrice, UnitsInStock
--FROM Products
--WHERE ProductID LIKE '5%' OR ProductID LIKE '_5%'

/*B. Outer Join*/
/*3*/
--SELECT e.EmployeeID, e.FirstName, e.LastName, e.City, c.CustomerID, c.CompanyName
--FROM Employees AS e
--FULL OUTER JOIN Customers AS c ON e.City = c.City
--WHERE e.EmployeeID IS NOT NULL
--ORDER BY e.EmployeeID, c.CustomerID

/*C. Group By*/
/*4*/
--SELECT od.ProductID, YEAR(o.OrderDate) 'Year', MONTH(o.OrderDate) 'Month', SUM(od.Quantity) 'total quantity'
--FROM Orders AS o
--JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--GROUP BY od.ProductID ,YEAR(o.OrderDate), MONTH(o.OrderDate)
--ORDER BY od.ProductID DESC ,YEAR(o.OrderDate) DESC, MONTH(o.OrderDate) DESC

/*D. Inner Join + Group By*/
/*5*/
--SELECT e1.EmployeeID, CONCAT(e1.FirstName, ' ', e1.LastName) 'Name', COUNT(*) 'Employee Num'
--FROM Employees AS e1
--INNER JOIN Employees AS e2 ON e1.EmployeeID = e2.ReportsTo
--GROUP BY e1.EmployeeID, e1.FirstName, e1.LastName

/*E. Inner Join + Group By + DatePart(Quarter)*/
/*6*/
--SELECT DATEPART(QUARTER, o.OrderDate) 'Quarter', SUM(od.Quantity * od.UnitPrice) 'total amount'
--FROM Orders AS o
--JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--GROUP BY DATEPART(QUARTER, o.OrderDate)
--ORDER BY DATEPART(QUARTER, o.OrderDate) ASC


/*F. Outer Join + Group by + ISNULL*/
/*7*/
--SELECT e.EmployeeID, CONCAT(e.FirstName, ' ',e.LastName) 'Full Name', ISNULL(SUM(od.Quantity * od.UnitPrice),0) 'total amount'
--FROM Employees AS e
--LEFT JOIN Orders AS o ON e.EmployeeID = o.EmployeeID
--JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--GROUP BY e.EmployeeID, e.FirstName, e.LastName
--ORDER BY SUM(od.Quantity * od.UnitPrice) DESC

/*8*/
--SELECT c.CustomerID, c.CompanyName, ISNULL(SUM(od.Quantity * od.UnitPrice),0) 'total amount'
--FROM Customers AS c
--LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
--JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--GROUP BY c.CustomerID, c.CompanyName
--ORDER BY SUM(od.Quantity * od.UnitPrice) DESC

/*9*/
--SELECT p.ProductID, p.ProductName, ISNULL(SUM(o.Quantity * o.UnitPrice),0) 'total amount'
--FROM Products AS p
--LEFT JOIN [Order Details] AS o ON p.ProductID = o.ProductID
--GROUP BY p.ProductID, p.ProductName
--ORDER BY [total amount] DESC

/*G.Group By + Having*/
/*10*/
--SELECT c.CategoryID, COUNT(p.ProductID) 'item num'
--FROM Categories AS c
--LEFT JOIN Products AS p ON c.CategoryID = p.CategoryID
--GROUP BY c.CategoryID
--HAVING COUNT(p.ProductID) > 10
--ORDER BY [item num] DESC

/*Group By + Having + 年度 DatePart函數*/
/*11*/
--SELECT e.EmployeeID, COUNT(*) 'order num'
--FROM Employees AS e
--JOIN Orders AS o ON e.EmployeeID = o.EmployeeID
--WHERE DATEPART(YEAR,o.OrderDate) = 1996
--GROUP BY e.EmployeeID
--HAVING COUNT(*) > 4
--ORDER BY e.EmployeeID

/*12*/
--SELECT p.ProductID, COUNT(od.OrderID) 'order amount'
--FROM Products AS p
--JOIN [Order Details] AS od ON p.ProductID = od.ProductID
--JOIN Orders AS o ON od.OrderID = o.OrderID
--WHERE DATEPART(YEAR, o.OrderDate) = 1998
--GROUP BY p.ProductID
--HAVING COUNT(od.OrderID) > 20
--ORDER BY p.ProductID

/*I. Join + Group By + Having + 年度 DatePart函數*/
/*13*/
--SELECT c.CustomerID, SUM(od.Quantity * od.UnitPrice) 'total amount'
--FROM Customers AS c
--JOIN Orders AS o ON o.CustomerID = c.CustomerID
--JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--WHERE DATEPART(YEAR, o.OrderDate) = 1997
--GROUP BY c.CustomerID
--HAVING SUM(od.Quantity * od.UnitPrice) > 5000
--ORDER BY [total amount] DESC

/*J. Join + Group By + Having +年度 DatePart函數 + 前X筆*/
/*14*/
--SELECT TOP 3 od.ProductID, SUM(od.Quantity * od.UnitPrice) 'total amount'
--FROM [Order Details] AS od
--JOIN Orders AS o ON od.OrderID = o.OrderID
--WHERE DATEPART(YEAR, o.OrderDate) = 1996
--GROUP BY od.ProductID
--HAVING SUM(od.Quantity * od.UnitPrice) >=5000 AND SUM(od.Quantity * od.UnitPrice) <=10000
--ORDER BY [total amount] DESC

/*15*/
--SELECT TOP 10 c.CustomerID, SUM(od.Quantity * od.UnitPrice) 'total amount'
--FROM Customers AS c
--JOIN Orders AS o ON c.CustomerID = o.CustomerID
--JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--WHERE DATEPART(YEAR, o.OrderDate) = 1997
--GROUP BY c.CustomerID
--HAVING SUM(od.Quantity * od.UnitPrice) > 5000
--ORDER BY [total amount] ASC

/*K. CASE*/
/*16*/
--SELECT p.ProductID, p.ProductName, p.UnitPrice 'price before',
--	[price after] = CASE 
--	WHEN p.UnitPrice > 60 THEN p.UnitPrice * 1.2
--	WHEN p.UnitPrice <=60 AND p.UnitPrice >= 40 THEN p.UnitPrice * 1.15
--	WHEN p.UnitPrice < 40 THEN p.UnitPrice * 1.1
--	END
--FROM Products AS p

/*17*/
--SELECT p.ProductID, p.ProductName, p.UnitPrice 'price before',
--	[price after] = CASE
--	WHEN p.UnitPrice > 80 AND p.UnitPrice * 1.2 > 120 THEN p.UnitPrice * 1.2 * 0.9
--	WHEN p.UnitPrice > 80 AND p.UnitPrice * 1.2 <= 120 THEN p.UnitPrice * 1.2
--	WHEN p.UnitPrice <= 80 AND p.UnitPrice >=40 THEN p.UnitPrice * 1.15
--	WHEN p.UnitPrice < 40 THEN p.UnitPrice * 1.1
--	END
--FROM Products AS p
--ORDER BY [price after] DESC

/*18*/
--SELECT p.ProductID, p.ProductName, p.UnitPrice 'price before',
--	[price after] = CASE p.CategoryID
--	WHEN 1 THEN p.UnitPrice * 1.15
--	WHEN 2 THEN p.UnitPrice * 1.2
--	ELSE p.UnitPrice * 1.25
--	END
--FROM Products AS p

/*19*/
--SELECT e.EmployeeID, CONCAT(e.FirstName,' ',e.LastName) 'Full Name', e.Title, 
--	[Courtesy] = CASE e.TitleOfCourtesy
--	WHEN 'Mr.'THEN '先生'
--	WHEN 'Mrs.' THEN '女士'
--	WHEN 'Ms.' THEN '女士'
--	WHEN 'Dr.' THEN '博士'
--	ELSE 'NA'
--	END
--FROM Employees AS e

/*20*/
--SELECT TOP 10 p.ProductID, SUM(od.Quantity * od.UnitPrice) '銷售總金額',
-- [等級] = CASE
-- WHEN SUM(od.Quantity * od.UnitPrice) > 100000 THEN '極優'
-- WHEN SUM(od.Quantity * od.UnitPrice) <= 100000 AND SUM(od.Quantity * od.UnitPrice) >= 50000 THEN '優'
-- WHEN SUM(od.Quantity * od.UnitPrice) < 50000 THEN '尚可'
-- END
--FROM Products AS p
--JOIN [Order Details] AS od ON p.ProductID = od.ProductID
--GROUP BY p.ProductID
--ORDER BY 銷售總金額 DESC

/*L. 子查詢 + NOT EXISTS / NOT IN*/
/*21*/
--SELECT o.OrderID, o.OrderDate, o.CustomerID, o.EmployeeID
--FROM Orders AS o
--WHERE o.OrderID NOT IN (SELECT DISTINCT od.OrderID FROM [Order Details] AS od)

/*22*/
--SELECT c.CustomerID, c.CompanyName, c.ContactName
--FROM Customers AS c
--WHERE c.CustomerID NOT IN (SELECT O.CustomerID FROM Orders AS O)

/*M. 子查詢 + NOT EXISTS / NOT IN + 指定日期*/
/*23*/
--SELECT c.CustomerID, c.CompanyName, c.ContactName
--FROM Customers AS c
--WHERE c.CustomerID NOT IN 
--	(SELECT DISTINCT o.CustomerID
--	FROM Orders AS o
--	WHERE DATEPART(YEAR, o.OrderDate) = 1996 AND DATEPART(MONTH,o.OrderDate) = 5)

/*N. 子查詢 + NOT EXISTS / NOT IN + 指定日期 + JOIN*/
/*24*/
--SELECT c.CategoryID, c.CategoryName
--FROM Categories AS c
--WHERE c.CategoryID NOT IN 
--	(SELECT DISTINCT p.CategoryID
--	FROM Orders AS o
--	JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--	JOIN Products AS p ON od.ProductID = p.ProductID
--	WHERE CAST(o.OrderDate AS date) = '1997-06-02')

/*O. 多層子查詢 + NOT EXISTS / NOT IN + 指定日期 + JOIN*/
/*25*/
--SELECT p.ProductID, p.ProductName, p.CategoryID
--FROM Products AS p
--WHERE p.CategoryID IN 
--	(SELECT DISTINCT c.CategoryID
--	FROM Categories AS c
--	WHERE c.CategoryID NOT IN 
--		(SELECT DISTINCT p.CategoryID
--		FROM Orders AS o
--		JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--		JOIN Products AS p ON od.ProductID = p.ProductID
--		WHERE CAST(o.OrderDate AS date) = '1997-06-02'))

/*P. DateDiff函數 + ROUND函數 ???*/
/*26*/
--SELECT EmployeeID, CONCAT(FirstName,' ',LastName) 'Name', HireDate, DATEDIFF(YEAR,HireDate,GETDATE()) '年資'
--FROM Employees
--WHERE DATEDIFF(YEAR,HireDate,GETDATE()) > 14

/*Q. 資料排序後取前N筆*/
/*27*/
--SELECT TOP 50 OrderID, ProductID, Quantity, UnitPrice
--FROM [Order Details]
--ORDER BY UnitPrice DESC, OrderID DESC, ProductID DESC

/*R. 資料排序後取前N筆 + Join*/
/*28*/
--SELECT TOP 15 c.CustomerID, SUM(od.Quantity * od.UnitPrice) 'total amount'
--FROM Customers AS c
--JOIN Orders AS o ON c.CustomerID = o.CustomerID
--JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--GROUP BY c.CustomerID
--ORDER BY [total amount] DESC

/*S. 資料排序後取前N筆 + Join + 巢狀子查詢*/
/*29*/
--SELECT AVG([total amount]) '客戶交易總金額前十五名之平均值'
--FROM (SELECT TOP 15 c.CustomerID, SUM(od.Quantity * od.UnitPrice) 'total amount'
--		FROM Customers AS c
--		JOIN Orders AS o ON c.CustomerID = o.CustomerID
--		JOIN [Order Details] AS od ON o.OrderID = od.OrderID
--		GROUP BY c.CustomerID
--		ORDER BY [total amount] DESC) AS result

/*30*/
--SELECT TOP 3 CategoryID, COUNT(ProductID) '品項數'
--FROM Products
--GROUP BY CategoryID
--ORDER BY [品項數] DESC