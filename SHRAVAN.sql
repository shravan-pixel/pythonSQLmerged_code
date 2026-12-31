create database db_shravan;
use db_shravan;

create table TEST(
ID INT,
FIRST_NAME VARCHAR(50),
LAST_NAME VARCHAR(50),
CITY VARCHAR(50),
SALARY INT);

SELECT * FROM TEST;




INSERT INTO TEST VALUES
(1, 'SHRAVAN','ODEDRA','VADODARA',50000),
(2, 'HRUTWA','PANDYA','VADODARA',150000),
(3, 'PURVESH','SHAH','ANAND',750000),
(4, 'JALPA','DESAI','ANAND',25000),
(5, 'SHREYA','PATEL','SURAT',30000),
(6, 'RINA','KOHLI','ANAND',85000),
(7, 'TINA','SHARMA','SURAT',40000),
(8, 'ALIA','KOHLI','VADODARA',85000);

SELECT COUNT(*) AS COUNT_RECORD FROM TEST;
SELECT MIN(SALARY) AS MIN_SALARY FROM TEST;
SELECT MAX(SALARY) AS MAX_SALARY FROM TEST;
SELECT AVG(SALARY) AS AVG_SALARY FROM TEST;
SELECT SUM(SALARY) AS SUM_SALARY FROM TEST;

SELECT * FROM TEST;

-- WHERE CLAUSE

SELECT * FROM TEST WHERE CITY = 'ANAND';
SELECT * FROM TEST WHERE LAST_NAME = 'PATEL';
SELECT FIRST_NAME,CITY FROM TEST WHERE CITY='ANAND';
SELECT * FROM TEST WHERE SALARY = 15000;
SELECT * FROM TEST WHERE ID = 2 AND CITY = 'VADODARA';
SELECT * FROM TEST WHERE ID = 2 OR CITY = 'VADODARA';
SELECT * FROM TEST WHERE SALARY < 20000;
SELECT * FROM TEST WHERE SALARY > 20000;
SELECT * FROM TEST WHERE SALARY BETWEEN 20000 AND 50000;
SELECT * FROM TEST WHERE CITY = 'ANAND' AND SALARY > 20000;
SELECT DISTINCT(CITY) FROM TEST;

-- LIKE OPERATORS
SELECT * FROM TEST WHERE FIRST_NAME LIKE 'H%';
SELECT * FROM TEST WHERE FIRST_NAME LIKE '%A';
SELECT * FROM TEST WHERE FIRST_NAME LIKE 'S%N';
SELECT * FROM TEST WHERE FIRST_NAME LIKE 'S____%';
SELECT * FROM TEST WHERE FIRST_NAME LIKE '%NA%';

-- ORDER BY
SELECT * FROM TEST ORDER BY SALARY;
SELECT * FROM TEST ORDER BY SALARY ASC;
SELECT * FROM TEST ORDER BY SALARY DESC;
SELECT * FROM TEST ORDER BY FIRST_NAME;
SELECT * FROM TEST ORDER BY FIRST_NAME ASC;
SELECT * FROM TEST ORDER BY FIRST_NAME DESC;
SELECT * FROM TEST WHERE SALARY > 30000 ORDER BY SALARY;

SELECT * FROM TEST LIMIT 10;


-- BASIC HAVING - AVERAGE SALARY GREATER THAN 20000 BY CITY
SELECT city,SUM(SALARY) AS SUM_SALARY
FROM TEST
GROUP BY CITY
HAVING SUM(SALARY) > 20000;

-- HAVING WITH COUNT - CITIES WITH MORE THAN 1 EMPLOYEES
SELECT CITY,COUNT(*) AS EMPLOYEE_COUNT FROM TEST GROUP BY CITY HAVING COUNT(*) > 2;

-- HAVING WITH MULTIPLE CONDITIONS - CITIES WITH HIGH AVERAGE SALARY AND MULTIPLE EMPLOYEES
SELECT CITY,COUNT(*) AS EMPLOYEE_COUNT, AVG(SALARY) AS AVG_SALARY,SUM(SALARY) AS TOTAL_SALARY FROM TEST GROUP BY CITY HAVING AVG(SALARY) > 55000 AND COUNT(*) > 2;

-- HAVING WITH MIN OR MAX - DEPARTMENTS WHERE MINIMUM SALARY IS ABOVE 50000
SELECT CITY,MIN(SALARY) AS MIN_SALARY,MAX(SALARY) AS MAX_SALARY FROM TEST GROUP BY CITY HAVING MIN(SALARY) > 10000

CREATE DATABASE CONSTRAINDB;
USE CONSTRAINDB;

CREATE TABLE EMPLOYEE123 (
Id INT PRIMARY KEY,
EmpName VARCHAR(100) NOT NULL,
Dept VARCHAR(50) CHECK (Dept IN ('IT', 'HR', 'FINANCE', 'MARKETING', 'SALES')),
City VARCHAR(10) DEFAULT 'Unknown',
Salary INT CHECK (Salary >= 50000));

INSERT INTO EMPLOYEE123 (Id, EmpName, Dept, City, Salary) VALUES
(1, 'JOHN SMITH','IT','NEW YORK',75000),
(2, 'MARY JOHNSON','HR','CHICAGO',65000),
(3, 'JAMES BROWN','FINANCE','BOSTON',80000),
(4, 'LISA DAVIS','MARKETING','SEATTLE',70000),
(5, 'ROBERT WILSON','IT','AUSTIN',82000),
(6, 'EMMA TAYLOR','SALES','DENVER',68000),
(7, 'MICHAEL LEE','FINANCE','MIAMI',77000),
(8, 'SARAH ADAMS','HR','PHOENIX',62000),
(9, 'DAVID CLARK','MARKETING','HOUSTON',72000),
(10, 'LAURA WHITE','SALES','NULL',69000);

SELECT * FROM EMPLOYEE123;
SELECT COUNT(EmpName) FROM EMPLOYEE123;
SELECT COUNT(*) FROM EMPLOYEE123;
SELECT MAX(SALARY) AS MAX_SALARY FROM EMPLOYEE123;
SELECT EmpName FROM EMPLOYEE123 WHERE Salary= (SELECT MAX(SALARY) FROM EMPLOYEE123);


INSERT INTO EMPLOYEE123 (ID, EmpNAME, Dept, Salary)
VALUES (11, 'ANNA GREEN','SALES',67000);

INSERT INTO EMPLOYEE123 (ID, EmpNAME, Dept, City, Salary)
VALUES (12, 'PATRICK JANE','ASSITANT','NULL',55000);

INSERT INTO EMPLOYEE123 (ID, EmpNAME, Dept, City, Salary)
VALUES (11, 'PATRICK JANE','HR','NULL',49000);

CREATE TABLE Student1(
Student_ID INT AUTO_INCREMENT PRIMARY KEY,
First_Name VARCHAR(25),
Last_Name VARCHAR(25));

INSERT INTO Student1 (First_Name, Last_Name)VALUES
('KAVISHA', 'PARIKH');


INSERT INTO Student1 (Student_ID, First_Name, Last_Name)VALUES
(80,'DEEKSHA','JAIN');

INSERT INTO Student1 (Student_ID, First_Name, Last_Name)VALUES
(1011,'JOHN','DOE');


--
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    City VARCHAR(50),
    Department VARCHAR(50),
    Position VARCHAR(100),
    Salary INT
);

INSERT INTO Employees VALUES
(1,  'Neha',    'Sharma',     'Gandhinagar', 'HR',         'HR Manager',              64256),
(2,  'Rohan',   'Shah',       'Junagadh',    'Developer',  'Senior Software Engineer',112397),
(3,  'Bhavna',  'Patel',      'Ahmedabad',   'Developer',  'Software Engineer',       63657),
(4,  'Vivek',   'Rana',       'Nadiad',      'Manager',    'Project Manager',         108563),
(5,  'Sanjay',  'Vyas',       'Bhavnagar',   'HR',         'HR Executive',            93878),
(6,  'Tanvi',   'Pandya',     'Ahmedabad',   'Tester',     'Senior QA Engineer',      90392),
(7,  'Pallavi', 'Pandya',     'Vadodara',    'HR',         'HR Manager',              79118),
(8,  'Karan',   'Mehta',      'Bhavnagar',   'Developer',  'Full Stack Developer',    82052),
(9,  'Rajesh',  'Kapadia',    'Gandhinagar', 'Manager',    'Delivery Manager',        95217),
(10, 'Vishal',  'Shah',       'Bhavnagar',   'Developer',  'Software Engineer',       107357),
(11, 'Nikhil',  'Kapadia',    'Anand',       'Support',    'IT Support Specialist',   60203),
(12, 'Vikas',   'Patel',      'Rajkot',      'Accountant', 'Senior Accountant',       45458),
(13, 'Vivek',   'Shah',       'Bhavnagar',   'Accountant', 'Accounts Manager',        94429),
(14, 'Divya',   'Joshi',      'Anand',       'Sales',      'Sales Executive',         62460),
(15, 'Kavita',  'Mehta',      'Nadiad',      'Tester',     'QA Lead',                 105010),
(16, 'Swati',   'Joshi',      'Jamnagar',    'Marketing',  'Digital Marketing Executive', 70382),
(17, 'Sonali',  'Trivedi',    'Anand',       'Manager',    'Operations Manager',      65021),
(18, 'Rahul',   'Thakkar',    'Bhavnagar',   'Accountant', 'Junior Accountant',       43675),
(19, 'Riya',    'Naik',       'Anand',       'HR',         'Talent Acquisition Specialist', 100435),
(20, 'Ankita',  'Chauhan',    'Vadodara',    'Accountant', 'Finance Executive',       53301),
(21, 'Swati',   'Vyas',       'Junagadh',    'Accountant', 'Senior Accountant',       111622),
(22, 'Bhavna',  'Naik',       'Bhavnagar',   'Sales',      'Sales Manager',           63746),
(23, 'Rohan',   'Rana',       'Jamnagar',    'Developer',  'Frontend Developer',      41175),
(24, 'Neha',    'Gupta',      'Vadodara',    'Marketing',  'Marketing Manager',       113172),
(25, 'Vikas',   'Bhatt',      'Bhavnagar',   'Support',    'Technical Support Engineer', 96348),
(26, 'Richa',   'Pandya',     'Junagadh',    'Manager',    'Team Lead',               50014),
(27, 'Vishal',  'Pandya',     'Anand',       'Developer',  'Backend Developer',       73469),
(28, 'Bhavna',  'Joshi',      'Jamnagar',    'Manager',    'Project Manager',         69522),
(29, 'Saurabh', 'Joshi',      'Junagadh',    'Developer',  'Senior Software Engineer',116959),
(30, 'Shalini', 'Rana',       'Nadiad',      'HR',         'HR Executive',            55032),
(31, 'Divya',   'Joshi',      'Junagadh',    'Admin',      'Office Administrator',    35074),
(32, 'Yash',    'Thakkar',    'Jamnagar',    'Manager',    'Operations Manager',      49662),
(33, 'Divya',   'Dave',       'Rajkot',      'Manager',    'Branch Manager',          66571),
(34, 'Gaurav',  'Mehta',      'Surat',       'Finance',    'Finance Analyst',         44071),
(35, 'Vishal',  'Gupta',      'Vadodara',    'Finance',    'Senior Finance Manager',  107063),
(36, 'Arjun',   'Pandya',     'Junagadh',    'Support',    'Customer Support Executive', 90461),
(37, 'Riya',    'Vyas',       'Rajkot',      'Accountant', 'Accounts Executive',      87296),
(38, 'Divya',   'Chauhan',    'Junagadh',    'Finance',    'Finance Executive',       50860),
(39, 'Swati',   'Trivedi',    'Surat',       'Sales',      'Sales Executive',         37757),
(40, 'Tanvi',   'Vyas',       'Rajkot',      'Support',    'Support Engineer',        63864),
(41, 'Amit',    'Mehta',      'Ahmedabad',   'HR',         'HR Assistant',            43834),
(42, 'Rahul',   'Thakkar',    'Surat',       'Admin',      'Admin Executive',         66195),
(43, 'Kavita',  'Solanki',    'Rajkot',      'Admin',      'Office Coordinator',      52342),
(44, 'Gaurav',  'Naik',       'Jamnagar',    'HR',         'HR Manager',              96993),
(45, 'Prakash', 'Desai',      'Surat',       'Developer',  'Software Developer',      91498),
(46, 'Rajesh',  'Parikh',     'Bhavnagar',   'Finance',    'Finance Manager',         42100),
(47, 'Karan',   'Patel',      'Bhavnagar',   'Sales',      'Business Development Executive', 49322),
(48, 'Swati',   'Desai',      'Rajkot',      'Admin',      'Admin Manager',           93800),
(49, 'Rohan',   'Parikh',     'Vadodara',    'Accountant', 'Senior Accountant',       95637),
(50, 'Swati',   'Mehta',      'Jamnagar',    'Admin',      'Administrative Assistant',47833);


-- Find all employees who work in the 'Developer'department
SELECT * FROM Employees WHERE Department = 'Developer';

-- Find employees whose salary is greater than 80,000
SELECT * FROM Employees WHERE Salary > 80000;

-- Find all HR department employees from Ahmedabad or Gandhinagar
SELECT * FROM Employees WHERE Department = 'HR' AND City IN ('Ahmedabad', 'Gandhinagar');

-- Find employees with 'Manager' in their Position
SELECT * FROM Employees WHERE Position LIKE '%Manager%';

-- Find employees who live in Bhavnagar and earn more than 90,000
SELECT * FROM Employees WHERE City = 'Bhavnagar' AND Salary > 90000;

-- Count number of employees in each department
SELECT Department, COUNT(*) AS TotalEmployees FROM Employees GROUP BY Department;

-- Find average salary for each department
SELECT Department, AVG(Salary) AS AverageSalary FROM Employees GROUP BY Department;

-- Find total salary paid in each city
SELECT City, SUM(Salary) AS TotalSalary FROM Employees GROUP BY City;

-- Find highest salary in each department
SELECT Department, MAX(Salary) AS HighestSalary FROM Employees GROUP BY Department;

-- Show number of employees per city
SELECT City, COUNT(*) AS TotalEmployees FROM Employees GROUP BY City;

-- Show departments that have more than 5 employees
SELECT Department, COUNT(*) AS TotalEmployees FROM Employees GROUP BY Department HAVING COUNT(*) > 5;

-- Show departments where average salary is greater than 70,000
SELECT Department, AVG(Salary) AS AverageSalary FROM Employees GROUP BY Department HAVING AVG(Salary) > 70000;

-- Find cities where total salary is more than 4,00,000
SELECT City, SUM(Salary) AS TotalSalary FROM Employees GROUP BY City HAVING SUM(Salary) > 400000;

-- Show departments that have at least 3 different positions
SELECT Department, COUNT(DISTINCT Position) AS TotalPositions FROM Employees GROUP BY Department HAVING COUNT(DISTINCT Position) >= 3;

-- Find cities with more than 4 employees
SELECT City, COUNT(*) AS TotalEmployees FROM Employees GROUP BY City HAVING COUNT(*) > 4;

-- Average salary per department for employees earning more than 50,000
SELECT Department, AVG(Salary) AS AverageSalary FROM Employees WHERE Salary > 50000 GROUP BY Department;

-- Count of employees per city where salary > 60,000
SELECT City, COUNT(*) AS TotalEmployees FROM Employees WHERE Salary > 60000 GROUP BY City;

-- Show departments where average salary > 80,000 and only for Developers & HR
SELECT Department, AVG(Salary) AS AverageSalary FROM Employees WHERE Department IN ('Developer', 'HR')  GROUP BY Department HAVING AVG(Salary) > 80000;

-- Find cities where the minimum salary is greater than 45,000
SELECT City, MIN(Salary) AS MinimumSalary FROM Employees GROUP BY City HAVING MIN(Salary) > 45000;

-- Number of employees per department who are from Ahmedabad or Surat
SELECT Department, COUNT(*) AS TotalEmployees FROM Employees WHERE City IN ('Ahmedabad', 'Surat') GROUP BY Department;

-- Departments where maximum salary is above 1,00,000
SELECT Department, MAX(Salary) AS MaximumSalary FROM Employees GROUP BY Department HAVING MAX(Salary) > 100000;

-- Show cities with average salary between 60,000 and 90,000
SELECT City, AVG(Salary) AS AverageSalary FROM Employees GROUP BY City HAVING AVG(Salary) BETWEEN 60000 AND 90000;

-- Find departments having more than 4 employees and average salary less than 75,000
SELECT Department, COUNT(*) AS TotalEmployees, AVG(Salary) AS AverageSalary FROM Employees GROUP BY Department HAVING COUNT(*) > 4 AND AVG(Salary) < 75000;

-- Count employees in each department who live outside Ahmedabad
SELECT Department, COUNT(*) AS TotalEmployees FROM Employees WHERE City <> 'Ahmedabad' GROUP BY Department;

-- Show departments with more than 2 employees earning above 90,000 
SELECT Department, COUNT(*) AS TotalEmployees  FROM Employees WHERE Salary > 90000 GROUP BY Department HAVING COUNT(*) > 2;
CREATE TABLE Student1(
ID INT , NAME VARCHAR(255) , PERCENTAGE INT );

INSERT INTO Student1
VALUES (1,'Atul',90),
(2,'Vishal',91),
(3,'Shailesh',3),
(4,'Niraj',92),
(5,'Chetan',89),
(6,'Sangram',87),
(7,'Rohit',87),
(8,'Prashant',93),
(9,'Ravi',91),
(10,'Akansha',94),
(11,'Falak',86);

# Creates first group with 3 rows and four group with 2 rows each.
select ID, NAME, PERCENTAGE, NTILE(3) OVER (ORDER BY Percentage DESC) as NTILEGROUP1 FROM Student1;
select ID, NAME, PERCENTAGE, NTILE(4) OVER (ORDER BY Percentage DESC) as NTILEGROUP1 FROM Student1;
select ID, NAME, PERCENTAGE, NTILE(6) OVER (ORDER BY Percentage DESC) as NTILEGROUP1 FROM Student1;


CREATE TABLE Student2(
ID INT, NAME VARCHAR(255), Subject VARCHAR(20), Marks INT);

INSERT INTO Student2
VALUES (1,'Atul','English',90),
(2,'Vishal','English',91),
(3,'Shailesh','English',3),
(4,'Niraj','English',92),
(5,'Chetan','English',89),
(6,'Sangram','English',87),
(7,'Rohit','Math',87),
(8,'Prashant','Math',93),
(9,'Ravi','Math',91),
(10,'Akansha','Math',94),
(11,'Falak','Math',86),
(12,'Avni','Math',73);

select ID, NAME, Subject, Marks, NTILE(2) OVER (PARTITION BY Subject ORDER BY Marks DESC) as NTILEGROUP2 FROM Student2;

CREATE TABLE Student3(
ID INT, NAME VARCHAR(255), Subject VARCHAR(20), Marks INT);

INSERT INTO Student3
VALUES (1,'Atul','English',90),
(2,'Vishal','English',91),
(3,'Shailesh','English',3),
(4,'Niraj','English',92),
(5,'Chetan','English',89),
(6,'Sangram','English',87),
(7,'Rohit','Math',87),
(8,'Prashant','Math',93),
(9,'Ravi','Math',91),
(10,'Akansha','Math',94),
(11,'Falak','Math',86),
(12,'Avni','Math',73),
(13,'Aadesh','English',83),
(14,'Ranjana','Math',94);


select ID, NAME, Subject, Marks, NTILE(2) OVER (PARTITION BY Subject ORDER BY Marks DESC) as NTILEGROUP3 FROM Student3;


CREATE DATABASE LEAD_LAG;
USE LEAD_LAG;
CREATE TABLE sales_table (
Employee_Name VARCHAR(45) NOT NULL,
Year INT NOT NULL,
Country VARCHAR(45) NOT NULL,
Product VARCHAR(45) NOT NULL,
Sale DECIMAL(12,2) NOT NULL);

INSERT INTO sales_table VALUES
('Stephen',2017,'India','Laptop',10000),
('Stephen',2018,'India','Laptop',15000),
('Stephen',2019,'India','TV',20000),
('Bob',2017,'US','Computer',15000),
('Bob',2018,'US','Computer',10000),
('Bob',2019,'US','TV',20000),
('Mandy',2017,'Canada','Mobile',20000),
('Mandy',2018,'Canada','Calculator',1500),
('Mandy',2019,'Canada','Mobile',25000);


/* LEAD FUNCTION
this function allows us to look forward rows or succeeding rows to get/access the value of that row from the current row. it is very useful method to calculate subsequent rows within the same output.*/
SELECT Year, Product, Sale, LEAD(Sale,1) OVER (PARTITION BY Year ORDER BY Country) AS Next_Sale FROM sales_table;

SELECT Year, Product, Sale, LEAD(Sale,1,0) OVER (PARTITION BY Year ORDER BY Country) AS Previous_Sale_LAG FROM sales_table;

/* LAG FUNCTION
this function allows us to look information about backword rows or preceding rows to get/access the value of a previous row from the current row. it is very useful method to calculate difference between current and the previous row within the same result set.*/


create database rollup_cube_pp
use rollup_cube_pp 

create table emp (
id int,
name varchar(30) not null,
gender varchar(30) not null,
salary int not null,
department varchar(30) not null
);

insert into emp values
(1,'krupa','female',32000,'Sales'),
(2,'karan','male',42000,'HR'),
(3,'charchil','male',12000,'IT'),
(4,'archil','male',32000,'maketing'),
(5,'binita','female',22000,'finces'),
(6,'chelsa','female',31000,'Sales'),
(7,'tyu','male',25000,'HR'),
(8,'lkj','female',22000,'IT'),
(9,'lkjh','female',42000,'maketing'),
(10,'fghjkd','male',15000,'finces'),
(11,'hefyg','female',33000,'Sales'),
(12,'podnrb','female',32000,'HR'),
(13,'tehk','male',18000,'IT'),
(14,'thdgt','male',20000,'maketing'),
(15,'ahfhn','female',32000,'finces');

select * from emp;

select department,sum(salary) from emp group by department;

-- ROLLUP modifoer used to p[roduce the summary output, including extra rows that represent super-agg--multipule levels of analyze
SELECT department, SUM(salary) FROM emp GROUP BY department WITH ROLLUP;

select coalesce(department,'all department') as department,sum(salary) from emp group by department WITH ROLLUP;

select coalesce(department,'all department') as department,coalesce(gender,'all gender') as gender,sum(salary) from emp group by department, gender WITH rollup;


-- CUBE
SELECT department, SUM(salary) AS total_salary
FROM emp
GROUP BY department
UNION ALL
SELECT 'all department', SUM(salary)
FROM emp;


SELECT department, gender, SUM(salary) AS total_salary
FROM emp
GROUP BY department, gender
UNION ALL
SELECT department, 'all gender', SUM(salary)
FROM emp
GROUP BY department
UNION ALL
SELECT 'all department', gender, SUM(salary)
FROM emp
GROUP BY gender
UNION ALL
SELECT 'all department', 'all gender', SUM(salary)
FROM emp;

--

CREATE DATABASE SQL_Practice;
USE SQL_Practice;


-- SALESPEOPLE TABLE
CREATE TABLE Salespeople (
    SNUM INT PRIMARY KEY,
    SNAME VARCHAR(30),
    CITY VARCHAR(30),
    COMM DECIMAL(4,2)
);

INSERT INTO Salespeople VALUES
(1001, 'Peel', 'London', 0.12),
(1002, 'Serres', 'San Jose', 0.13),
(1004, 'Motika', 'London', 0.11),
(1007, 'Rifkin', 'Barcelona', 0.15),
(1003, 'AxelRod', 'New York', 0.10),
(1005, 'Fran', 'London', 0.26);


-- CUSTOMERS TABLE
CREATE TABLE Customers (
    CNUM INT PRIMARY KEY,
    CNAME VARCHAR(30),
    CITY VARCHAR(30),
    RATING INT,
    SNUM INT,
    FOREIGN KEY (SNUM) REFERENCES Salespeople(SNUM)
);

INSERT INTO Customers VALUES
(2001, 'Hoffman', 'London', 100, 1001),
(2002, 'Giovanni', 'Rome', 200, 1003),
(2003, 'Liu', 'San Jose', 200, 1002),
(2004, 'Grass', 'Berlin', 300, 1002),
(2006, 'Clemens', 'London', 100, 1001),
(2008, 'Cisneros', 'San Jose', 300, 1007),
(2007, 'Pereira', 'Rome', 100, 1004);


-- ORDERS TABLE
CREATE TABLE Orders (
    ONUM INT PRIMARY KEY,
    AMT DECIMAL(10,2),
    ODATE DATE,
    CNUM INT,
    SNUM INT,
    FOREIGN KEY (CNUM) REFERENCES Customers(CNUM),
    FOREIGN KEY (SNUM) REFERENCES Salespeople(SNUM)
);

INSERT INTO Orders VALUES
(3001, 18.69, '1996-10-03', 2008, 1007),
(3003, 767.19, '1996-10-03', 2001, 1001),
(3002, 1900.10, '1996-10-03', 2007, 1004),
(3005, 5160.45, '1996-10-03', 2003, 1002),
(3006, 1098.16, '1996-10-03', 2008, 1007),
(3009, 1713.23, '1996-10-04', 2002, 1003),
(3007, 75.75, '1996-10-04', 2002, 1003),
(3008, 4723.00, '1996-10-05', 2006, 1001),
(3010, 1309.95, '1996-10-06', 2004, 1002),
(3011, 9891.88, '1996-10-06', 2006, 1001);

-- Q1 List all the columns of the Salespeople table.
SELECT * FROM Salespeople;

-- Q2 List all customers with a rating of 100.
SELECT * FROM Customers WHERE RATING = 100;

-- Q3 Find all records in the Customer table with NULL values in the city column.
SELECT * FROM Customers WHERE CITY IS NULL;

-- Q4 Find the largest order taken by each salesperson on each date.
SELECT SNUM, ODATE, MAX(AMT) AS Largest_Order FROM Orders GROUP BY SNUM, ODATE;

-- Q5 Arrange the Orders table by descending customer number.
SELECT * FROM Orders ORDER BY CNUM DESC;

-- Q6 Find which salespeople currently have orders in the Orders table.
SELECT DISTINCT SNUM FROM Orders;

-- Q7 List names of all customers matched with the salespeople serving them.
SELECT Customers.CNAME, Salespeople.SNAME FROM Customers JOIN Salespeople ON Customers.SNUM = Salespeople.SNUM;

-- Q8 Find the names and numbers of all salespeople who had more than one customer.
SELECT Salespeople.SNUM, Salespeople.SNAME
FROM Salespeople
JOIN Customers
ON Salespeople.SNUM = Customers.SNUM
GROUP BY Salespeople.SNUM, Salespeople.SNAME
HAVING COUNT(Customers.CNUM) > 1;

-- Q9 Count the orders of each of the salespeople and output the results in descending order.
SELECT SNUM, COUNT(ONUM) AS Total_Orders
FROM Orders
GROUP BY SNUM
ORDER BY Total_Orders DESC;

-- Q10 List the Customer table if and only if one or more of the customers in the Customer table are located in San Jose.
SELECT *
FROM Customers
WHERE EXISTS (
    SELECT *
    FROM Customers
    WHERE CITY = 'San Jose'
);

-- Q11