---========JOINS IN SQL  =======-------

/*DEMO
Assume that a Manager for a company you are currently employed as a DBA requires some reports to present to auditors. The company’s name is called KiawiTechIT Academy and has a database called AuditDB with four tables created to capture information for Employees, Departments, Managers and Projects within the company.*/


----Creating a database AuditDB

Create database AuditDB

use AuditDB;

CREATE TABLE Employee
(
Emp_ID nvarchar(5) NOT NULL PRIMARY KEY,
Emp_Name VARCHAR(15) Not NULL,
Salary Int,
SSN INT NOT NULL UNIQUE,
Dept_ID nvarchar(5) not NULL,
Manager_ID nvarchar(5) NOT NULL
);


CREATE TABLE Manager
(
Manager_ID nvarchar(5) not null,
Manager_Name varchar(15),
Dept_ID nvarchar(5) not NULL
);


CREATE TABLE Department
(
Dept_ID nvarchar(5) not null,
Dept_Name varchar(15)
);


CREATE TABLE Project
(
Project_ID nvarchar(5) not null,
Project_Name varchar(30),
Project_Member_ID nvarchar(5) not NULL
);

---Inserting data into a table

INSERT INTO Employee VALUES ('E1', 'Levi', 45002, 2312, 'D1', 'M1')
INSERT INTO Employee VALUES ('E2', 'William', 25007, 3412, 'D1', 'M1')
INSERT INTO Employee VALUES ('E3', 'Sammy', 55010, 5423, 'D2', 'M2')
INSERT INTO Employee VALUES ('E4', 'Goddy', 30007, 2034, 'D2', 'M2')
INSERT INTO Employee VALUES ('E5', 'Kirian', 65008, 5634, 'D10', 'M3')
INSERT INTO Employee VALUES ('E6', 'Brian', 40012, 3545, 'D10', 'M3')
INSERT INTO Employee VALUES ('E7', 'Lemuel', 50654, 8901, 'D5', 'M2')
INSERT INTO Employee VALUES ('E8', 'Regan', 65090, 7356, 'D6', 'M5')
INSERT INTO Employee VALUES ('E9', 'Grace', 40032, 9067, 'D9', 'M4')
INSERT INTO Employee VALUES ('E10', 'Solang', 50035, 8632, 'D10', 'M4')


INSERT INTO Manager VALUES ('M1', 'Denis',  'D3')
INSERT INTO Manager VALUES ('M2', 'Ernest', 'D2')
INSERT INTO Manager VALUES ('M3', 'Cyprain', 'D3')
INSERT INTO Manager VALUES ('M4', 'Maxime', 'D1')
INSERT INTO Manager VALUES ('M5', 'Zebedee',  'D4')

INSERT INTO Department VALUES ('D1', 'IT')
INSERT INTO Department VALUES ('D2', 'HR')
INSERT INTO Department VALUES ('D3', 'Finance')
INSERT INTO Department VALUES ('D4', 'Admin')
INSERT INTO Department VALUES ('D5', 'Marketing')


INSERT INTO Project VALUES ('P1', 'Data Migration', 'E1')
INSERT INTO Project VALUES ('P1', 'Data Migration', 'E2')
INSERT INTO Project VALUES ('P1', 'Data Migration', 'E3')
INSERT INTO Project VALUES ('P2', 'Index Maintenance', 'M3')
INSERT INTO Project VALUES ('P3', 'Virtualization',  'E3')
INSERT INTO Project VALUES ('P4', 'Database Security', 'E4')
INSERT INTO Project VALUES ('P5', 'Replication', 'E5')
INSERT INTO Project VALUES ('P5', 'Replication', 'E6')
INSERT INTO Project VALUES ('P6', 'Log Shipping', 'E2')
INSERT INTO Project VALUES ('P7', 'Patches', 'M1')

select * from Employee;
select * from Department;
select * from Manager;
select * from Project;

----Most important joins in sql are INNER JOINS, LEFT OUTER JOINS, RIGHT OUTER JOINS AND SELF JOINS

--Questions

--1.  Fetch data from the tables showing the employee name and the department they belong to.

--2. Fetch data for ALL employees names and the department they belong to.

--3. Fetch data for ALL employees names, their Salaries, SSN and the department they belong to.

--4. Fetch data of Department names with ALL the manager names supervising the department.

--5. Fetch data of ALL Department names with the manager names supervising the departments.

--6. Fetch details of ALL employees, their manager, their departments and ALL the projects they work on
--NB: Task is to fetch only all the employees

--7. Fetch details of ALL employees, their manager, their departments and the projects they work on

--8. Fetch details of ALL employees, ALL manager, ALL departments and ALL the projects they work on

--9. CROSS JOIN = returns CARTESIAN PRODUCT - every record from the left hand table will match with	records from the right side table
