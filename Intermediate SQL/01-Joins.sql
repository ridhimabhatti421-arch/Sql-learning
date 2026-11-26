
/*
   JOINS:
         Inner Join
         Outer Join


*/


SELECT *
FROM EmployeeData


SELECT *
FROM EmployeeSalary


INSERT INTO EmployeeData VALUES
(1011,'Ryan','Howard',26,'Male'),
(NULL,'Holly','Flax', NULL, NULL),
(1013,'Darryl','Philbin', NULL,'Male')

INSERT INTO EmployeeSalary VALUES
(1010,NULL, 47000),
(NULL ,'Salesman',43000)


SELECT *
FROM EmployeeData
Inner Join EmployeeSalary
   ON EmployeeData.EmployeeID = EmployeeSalary.EmployeeID
 

SELECT *
FROM EmployeeData
Full Outer Join EmployeeSalary
   ON EmployeeData.EmployeeID = EmployeeSalary.EmployeeID


SELECT *
FROM EmployeeData
Left Outer Join EmployeeSalary
   ON EmployeeData.EmployeeID = EmployeeSalary.EmployeeID



SELECT *
FROM EmployeeData
Right Outer Join EmployeeSalary
   ON EmployeeData.EmployeeID = EmployeeSalary.EmployeeID




SELECT EmployeeData.EmployeeID, FirstName, LastName, JobTitle, salary
FROM EmployeeData
Right Outer Join EmployeeSalary
   ON EmployeeData.EmployeeID= EmployeeSalary.EmployeeID




-- Who is the highest earning person after Micheal
SELECT  EmployeeData.EmployeeID, FirstName, LastName, salary
FROM EmployeeData 
Inner JOin EmployeeSalary
  ON EmployeeData.EmployeeID=EmployeeSalary.EmployeeID
WHERE FirstName <> 'Micheal' 
ORDER BY salary DESC



-- calculate average salary for a salesman

SELECT JobTitle, AVG(salary) AS SalesmanSalary
FROM EmployeeSalary
Inner Join EmployeeData
   ON EmployeeData.EmployeeID=EmployeeSalary.EmployeeID
WHERE JobTitle='Salesman'
GROUP BY JobTitle