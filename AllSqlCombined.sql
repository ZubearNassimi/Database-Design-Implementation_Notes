-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-- Lesson 1
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

-- A) Data Manipulation Language (DML)
    --Retrieving, creating, removing or changing database records.

        --Ex. SELECT * FROM MYTABLE

            --Basically consists of four SQL statements

                -- A-1) Select >> to retrieve records from on or more tables
                -- A-2) Insert >> to add new records into tables
                -- A-3) Delete >> to remove existing records from a table
                -- A-4) Update >> to change existing records in a given table

-- B) Data Definition Language (DDL)
    -- Creating, Removing or Changing database objects

        --Ex. CREATE A TABLE

            --Basically we'll cover three statements

            -- B-1) Create >> Create a new object like a table, a procedure or a view
            -- B-2) Drop >> Remove an object from the database
            -- B-3) Alter >> Change object structure

-- Overview Example. An order table
-- Starting with DLL

-- DDL statement to creat order table
Create TABLE purchase_order (
            order_id        int,
            customer_id     int,
            order_date      datetime,
            payment_method  varchar(30)
)

    -- DML Insert my first order
    Insert into purchase_order
    values (0423, 001, '2021-09-29', 'Cash')

    -- DML Select all the records from purchase_order
    Select order_id, customer_id, order_date, payment_method
    From purchase_order

    -- DML Delete last placed order (Order_id=423)
    Delete from purchase_order where order_id = 423

    -- DDL statment to change the column definition
    Alter Table purchase_order
    alter column order_date DATE

    -- DDL statement to drop the purchase_order table
    drop table purchase_order

    -- Try to recreate the table with auto increment (identity ) set to auto generate order id

            Create TABLE purchase_order (
                order_id        int identity (1,1),
                customer_id     int,
                order_date      datetime,
                payment_method  varchar(30)
            )

    -- Re run the insert statement but with order ids automatically generated
    Insert into purchase_order (customer_id, order_date, payment_method)
    values (001,'2021-09-29', 'Cash')

    select * from purchase_order

    Delete from purchase_order where order_id > 2

    -- DML change customer id for order_id = 2
    Update purchase_order
    Set customer_id = 3
    Where order_id = 2

    -- DDL statment to add new (order_status) column to the table
    Alter table purchase_order
    add order_status varchar(10)

    Select * from purchase_order

    -- Change the records to set orders 1 and 2 into a draft status
    update purchase_order
    set order_status = 'Draft'
    where order_id in (1,2)
    

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
--Lesson 2
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------


-- Create Schema Orders
-- Create Table Orders.purchase_order

-- In your case don't include Orders schema in the table definition
Create Table purchase_order2
(
    order_Id              Int                Primary key Identity (1,1) , -- Identity indicates an auto incrementing field
    order_date            Datetime           Not Null                   , -- does not accept empty values, Field mandatory
    customer_id           Int                Not Null                   ,
    payment_method        Varchar(30)        Null                       , -- optional, can start without payment method
    order_status          varchar(10)        Not Null Default ('Draft')   -- Default value is given
--  primary key (order_id)              another method
)

select * from purchase_order2

--1) Numeric Data Types
        -- Int, Long, Decimal / Float, Double and Numeric.

--2) String (Character Data Types)
        -- Char (fixed length character string), 
        -- varchar (variable length character string), 
        -- nchar (unicode fixed length Char),
        -- nvarchar (unicode varchar, unicode fields allow/support multiple languages within the same field). 
        -- Large text data types (similar to blobs) include Text, nText and nvarchar(max)
            -- which store the actual data outside the table and use a pointer to link to the data.

--3) Date / Time Data Types
        -- Date, Time, Datetime (smalldatetime, datetime, datetime2), utc time

--other data types less frequently used
--4) Blob 
--5) Geo 
--6) JSON and XML

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
--Lesson 3      (chat room) + lesson
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

drop table chat_room
drop table chat_user
drop table room_member

Create table chat_room (
    room_id int primary key identity (1,1),
    room_name varchar(255),
    room_desc nvarchar(2048), -- square bracket skips reserved words ex: [description]
    create_date datetime default getdate(),   -- gets date automatically
    created_by nvarchar(255) default suser_sname()  -- saves sql user name
    )

Select suser_name(), getdate()

Create table chat_user (
    user_id int primary key identity(1,1),
    first_name nvarchar(50) not null,
    last_name nvarchar(50) not null,
    email_address nvarchar(255),
    registration_date datetime,
    create_date datetime default getdate(),
    created_by nvarchar(50) default suser_sname()
)

Create table room_member (
    room_member_id int primary key identity(1,1),
    user_id int not null,
    room_id int not null,
    [status] varchar(15),
    is_moderator char(1) default 'N',
    created_date datetime default getdate(),
    created_by nvarchar(50) default suser_sname(),
    foreign key (user_id) references chat_user(user_id),
    foreign key (room_id) references chat_room(room_id)
)

Create table [message] (
    message_id int primary key identity(1,1),
    message_text nvarchar(2048),
    creator_member_id int not null, -- or creator_member_id int Foreign key references room_member(room_member_id)
    created_date datetime default getdate(),
    created_by nvarchar(50) default suser_sname(),
    [status] varchar(20),
    message_type char(1), -- T for text, P for image, V for video, A for audio
    foreign key (creator_member_id) references room_member(room_member_id)
)

Create table image_message(
    image_message_id int primary key identity(1,1),
    message_id int not null,
    content nvarchar(2048),
    foreign key (message_id) references [message](message_id)
)

Create table audio_message(
    audio_message_id int primary key identity(1,1),
    message_id int not null,
    content nvarchar(2048),
    foreign key (message_id) references [message](message_id)
)

--In some case the Primary key is a composite
-- Here is an example using a flight table

Create table flight(
    flight_no varchar(20),
    flight_date datetime,
    departure_city varchar(20),
    arrival_city varchar(20),
    Primary key (flight_no, flight_date)
)

drop table flight

-- sql server import is an extension that lets you import excel tables in azure.

-- SQL server management studio (windows only)
-- Azure data studio is new (cloud based)



-- Table Constraints inclue the following

-- Primary key
-- Foreign key
-- Null / Not Null (Optional / Mandatory)
-- Default
-- Unique (only 1 instance of the value can exits in the table)
-- Check (check for a specific condition)
-- Computed Field (calculate field value as a function of other fields on the fly)
-- Auto Increment identity (start, step) -- identity(1,1) start with 1 and increment by 1.
-- Constraints creation can be done in multiple ways
    --a) inline with the field
        Create Table employee (
            employee_id int primary key
        )
    --b) Separate Attribute in the table
        Create Table employee (
            employee_id int,
            primary key (employee_id)
        )
    --c) Separate constraint object
        Create Table employee (
            employee_id int,
            first_name varchar(255),
            CONSTRAINT pk_employee_234 Primary key (employee_id)
        )
    --d) Inside Alter Table Statement
        Create Table employee (
            employee_id int,
            first_name varchar(255)
        )
        Alter Table employee
        Add CONSTRAINT pk_employee_234 Primary key (employee_id)



-- Primary keys are always Unique
-- Not every Unique key is a primary key



-- Adding a UNIQUE email_address field to the employee table

    Create Table employee (
        employee_id int primary key,
        first_name varchar(255),
        last_name varchar(255),
        email_address varchar(255) Unique
    )

    -- Adding a join_date to the employee table
        -- a) Using a new Create Statement
                Create Table employee (
                    employee_id int primary key,
                    first_name varchar(255),
                    last_name varchar(255),
                    salary decimal check (salary > 1000),
                    email_address varchar(255) Unique,
                    join_date date check (join_date < getdate())
                 )

        -- b) Using an Alter Statement
                Alter Table employee
                Add join_date date


    /*
        Example of adding a new field to existing table
        Select * from [Individual DB Logins]
        Alter Table [Individual DB Logins]
        Add student_no varchar (15)
    */



-- Adding a computed field - years_in_service
    Create Table employee (
        employee_id         int primary key identity(1,1),
        first_name          varchar(255) not null,
        last_name           varchar(255) not null,
      --department          int Foreign key references department(department_id),
        email_address       varchar(255) not null Unique,
        bonus_percentage    decimal      null,
        salary              decimal check (salary > 1000),
        comment             nvarchar(2048) null,
        join_date           date check (join_date < getdate()) not null,
        years_in_service    as datediff (Year, join_date, getdate()),
        create_date         datetime Not Null default (getdate())
        -- fist value can be day,weeks,month,years.
        -- Second value is begining value
        -- third value is end value
    )

    Select datediff(Day, '2021-01-01', getdate()) as days_since_year_start, 
           getdate() as today_date

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
--Lesson 4      (school table)
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

Create Table program
(
    program_id int primary key identity(1,1),
    program_name nvarchar(50) not null,
    year_connected datetime not null,
    credit_points numeric (10) null,
    create_date datetime default getdate()
)

Create table student
(
    student_id int primary key identity(1,1),
    first_name nvarchar(50),
    last_name nvarchar(50),
    date_of_birth nvarchar(50),
    email_address  nvarchar(50) Not Null Unique,
    phone_number numeric(10),
    create_date datetime default getdate()
)

Create Table program_enrollment
(
    program_id int, 
    student_id int, 
    enrollment_date datetime not null,
    enrollment_status char(1) not null, -- A for Active, I for Inactive
    create_date datetime not null default getdate(),
    primary key (program_id, student_id),
    foreign key (program_id) references program (program_id),
    foreign key (student_id) references student (student_id)
)

Create Table course
(
    course_id int primary key identity(1,1),
    title nvarchar(50) not null,
    program_id int not null,
    credit_points numeric(10) null,
    is_elective char(1) not null, -- Y for yes, N for no
    course_outline_url nvarchar(256) null,
    create_date datetime not null,
    foreign key (program_id) references program (program_id)
)

Create Table course_attempt
(
    course_attempt_id int primary key identity(1,1),
    student_id int not null,
    course_id int not null,
    term NUMERIC(6) not null,
    attempt_status nvarchar(50) not null,
    final_mark int null,
    comments nvarchar(256) null,
    create_date datetime not null,
    foreign key (student_id) references student (student_id)
)

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
--Lesson 5 (Quiz)
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

Use HR
GO

-- 1. Print complete details of employees whose last name starts with letter E.

Select      *
from        EMPLOYEES
where       last_name like 'E%'


-- 2. Print first name, last name and salary of employees whose salary is either between 1000 and 5000.

Select  first_name, last_name, Salary 
FROM    EMPLOYEES
where   salary between 1000 and 5000


-- 3. Print number of jobs registered in jobs table. We need number.

Select  count(*) as jobs_registered
from    jobs


-- 4. List all cities by making sure no city should come twice and in descending order.

select distinct     city
from                locations
order by            city desc


-- 5. List all employees who dont receive a commision

select *
from EMPLOYEES
where commission_pct IS NULL

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
--Lesson Normalization
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-- 1) Relational Database Theory - Normalization

-- The rules around the five normal forms. Read the below articles

http://www.bkent.net/Doc/simple5.htm
http://beginnersbook.com/2015/05/normalization-in-dbms/

/* FIRST NORMAL FORM
First normal form [1] deals with the "shape" of a record type.

Under first normal form, all occurrences of a record type must contain the same number of fields.

First normal form excludes variable repeating fields and groups. 
This is not so much a design guideline as a matter of definition. 
Relational database theory doesn't deal with records having a variable number of fields.

*/

-- Let's build a table that voilates 1st Normal Form

Create Table ProductSuppliers (product_id int		Primary Key, 
							   product_name			nvarchar(255),
							   Supplier1			nvarchar(255),
							   Supplier1Address		nvarchar(255),
							   Supplier2			nvarchar(255),
							   Supplier2Address		nvarchar(255), 
							   Supplier3			nvarchar(255),
							   Supplier3Address		nvarchar(255),)

-- This table violates 1st normal form
-- How to resolve 1st Normal Form Violation

Create Table Product ( Product_id int, 
					   product_name nvarchar(255))

Create Table ProductSupplier (ProductSupplierId   int Primary Key,
							  Product_id int		,
							  Supplier				nvarchar(255),  -- Non key field
							  SupplierAddress		nvarchar(255))  -- Non Key field dependant on Supplier field

-- Now we comply with First Normal Form requirement.
-- We will store one record per supplier within the same structure.


/*
Second normal form is violated when a non-key field is a fact about a subset of a key. 
It is only relevant when the key is composite, i.e., consists of several fields. 
Consider the following inventory record:

---------------------------------------------------
| PART | WAREHOUSE | QUANTITY | WAREHOUSE-ADDRESS |
====================-------------------------------
  001    BRAM01       2500		10 Main St. Brampton
  002	 TOR032       5000      20 Bay St. Toronto
  001    TOR032       3000      20 Bay St. Toronto
  002	 BRAM01		  1000		10 Main St. Brampton

The key here consists of the PART and WAREHOUSE fields together, 
but WAREHOUSE-ADDRESS is a fact about the WAREHOUSE alone. The basic problems with this design are:


The warehouse address is repeated in every record that refers to a part stored in that warehouse.
If the address of the warehouse changes, every record referring to a part stored in that warehouse must be updated.
Because of the redundancy, the data might become inconsistent, with different records showing different addresses for the same warehouse.
If at some point in time there are no parts stored in the warehouse, there may be no record in which to keep the warehouse's address.
To satisfy second normal form, the record shown above should be decomposed into (replaced by) the two records:

-------------------------------  --------------------------------- 
| PART | WAREHOUSE | QUANTITY |  | WAREHOUSE | WAREHOUSE-ADDRESS |
====================-----------  =============--------------------
When a data design is changed in this way, replacing unnormalized records with normalized records, the process is referred to as normalization. The term "normalization" is sometimes used relative to a particular normal form. Thus a set of records may be normalized with respect to second normal form but not with respect to third.

The normalized design enhances the integrity of the data, by minimizing redundancy and inconsistency, but at some possible performance cost for certain retrieval applications. Consider an application that wants the addresses of all warehouses stocking a certain part. In the unnormalized form, the application searches one record type. With the normalized design, the application has to search two record types, and connect the appropriate pairs.

*/


/*

Third normal form is violated when a non-key field is a fact about another non-key field, as in

------------------------------------
| EMPLOYEE | DEPARTMENT | LOCATION |
============------------------------
The EMPLOYEE field is the key. If each department is located in one place, 
then the LOCATION field is a fact about the DEPARTMENT -- in addition to being a fact about the EMPLOYEE.
The problems with this design are the same as those caused by violations of second normal form:

The department's location is repeated in the record of every employee assigned to that department.
If the location of the department changes, every such record must be updated.
Because of the redundancy, the data might become inconsistent, with different records showing different locations for the same department.
If a department has no employees, there may be no record in which to keep the department's location.
To satisfy third normal form, the record shown above should be decomposed into the two records:

-------------------------  -------------------------
| EMPLOYEE | DEPARTMENT |  | DEPARTMENT | LOCATION |
============-------------  ==============-----------
To summarize, a record is in second and third normal forms if every field is either part of the key or provides a (single-valued) fact about exactly the whole key and nothing else.

*/

-- Using above example from 1st Normal form 
Create Table Product ( Product_id int, 
					   product_name nvarchar(255))

Create Table ProductSupplier (ProductSupplierId Int Primary Key
							  Product_id int		,
							  Supplier				nvarchar(255),  -- Non key field
							  SupplierAddress		nvarchar(255))  -- Non Key field dependant on Supplier field
-- Table ProductSupplier Violates 3rd normal form

-- Sample Data in ProductSupplier Table

/*
ProductSupplierId		ProductId		Supplier		SupplierAddress
-----------------------------------------------------------------------
001						AB01			GreenComp1		25 Main St, Brampton
002						AC02			GreenComp1      25 Main St, Brampton	<-- This address repeats with every																				occurance of GreenComp1 Supplier
*/

 -- Create A new Supplier Table
Create Table Supplier (Supplier_id int primary key,
					   SupplierName		nvarchar(255),
					   SupplierAddress  nvarchar(255)
					   )
					   
Drop table ProductSupplier  -- Drop the previously created table

Create Table ProductSupplier (ProductSupplierId Int Primary key, 
							  Product_id int,
							  Supplier_id int)

-- We ended up with three tables that satisfy 1st, 2nd and 3rd Normal Forms
-- These tables are Product, Supplier and ProductSupplier

-- When a 3rd Normal Form is satisified, then it means the 1st and 2nd Normal forms are already satisfied for the design.
 
--Next week in class exercise will involve staff about Normalization.


-- 2) More on Database Views

Use Section12
GO
Create View vw_EmpDept

As

Select E.*, D.department_name, L.city
from	HR..employees as E 
inner Join HR..departments as D On E.department_id = D.department_id
Inner Join HR..locations  as L on D.location_id  = L.location_id

GO

-- A Select Statement
Select E.*, D.department_name, L.city
from HR..employees as E 
inner Join HR..departments as D On E.department_id = D.department_id
Inner Join HR..locations  as L on D.location_id  = L.location_id
Where city = 'Seattle'

-- A Select Statement
Select * from vw_EmpDept where city = 'Seattle'

 -- A view is a like a virtual table that we can use to select from 
 -- However views don't usually have data stored into them. Instead SQL saves views as internal Select statements that would be executed in the background to get the data.

Select * from (	Select E.*, D.department_name, L.city
				From HR..employees as E 
				inner Join HR..departments as D On E.department_id = D.department_id
				Inner Join HR..locations  as L on D.location_id  = L.location_id) as A
Where A.city = 'Seattle'

-- 3) Stored procedures are SQL programs created and saved within each database. 
	-- These programs contains procedural logic such as conditions (If statements),
	-- Loops (While statements ...) and error handling (try catch blocks).
	 
-- Stored procedures can have parameters and can return values. 
-- Each select statement inside the stored procedure would return a result set

-- Stored procedures are usually used to save complex processing logic within the database layer. 

-- Sample Stored Procedure Creation Scripts

Create Procedure [dbo].[sp_FindDepartmentDetails]

		@Emp_id numeric(6)  -- Input Parameter
AS

Begin
	Declare @Dept_id Int
	Declare @MaxSalary float 
	
	Select  @Dept_id = department_id 
	from	employees 
	where	employee_id = @emp_id
	
	if @Dept_id = 60 
		Select * from departments where department_id = 60
-- Print @Emp_Id
	else 
		print 'Not in dept 60'

	Select * from HR..employees
	return @dept_id
End
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
--Lesson 6 (BIG lesson)
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

Use HR
GO

---------------------------------------------------------------------------------

-- Data Retrieval - The Select Statement

Select 'Hello World';
Select 5 * 3;

---------------------------------------------------------------------------------

-- Using Built in Functions
Select getdate()
Select (substring('Hello World', 1, 5))

---------------------------------------------------------------------------------

-- A simple Select statement consist of a Select and a From Clauses
-- The star sign * above tells the engine to retrieve all the columns
Select	    *		
From		employees

---------------------------------------------------------------------------------

-- Alternatively, we can pick only the columns required
Select first_name, last_name From EMPLOYEES
Select concat (last_name, ', ', first_name) as full_name 
from EMPLOYEES

Select		department_id,
			first_name,
			last_name,
			email,
			hire_date, 
			salary
From		employees

---------------------------------------------------------------------------------

-- Use the Top n statement to retrieve a limited number of records. This could be good when inspecting large tables.
Select		top 5 first_name,
			last_name,
			email,
			phone_number,
			hire_date, 
			salary,
			department_id
From		employees

Select  Top 5 percent * from employees

---------------------------------------------------------------------------------

-- In addition to Select and From, we can use Order By to sort the results by any field
Select		top 3 first_name,
			last_name,
			email,
			hire_date, 
			salary,
			department_id
From		employees
Order by Salary -- asc  -- The default is ascending

-- Or
Select		 first_name,
			last_name,
			email,
			hire_date, 
			salary,
			department_id
From		employees
Order by Salary desc  -- Highest salary first

-- Or
Select      first_name,
			last_name,
			email,
			hire_date, 
			salary,
			department_id
From		employees
Order by  department_id asc, Salary desc

---------------------------------------------------------------------------------

-- We can also use the Where Clause to retrieve only the records that are matching a specific set of conditions
-- Important Note: SQL Clauses have to come in exact order. Select, From, Where then Order By

Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			department_id
From		employees
Where		salary >  10000
Order by Salary desc

---------------------------------------------------------------------------------

-- Where supports multiple conditions separated by logical operators
Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			department_id
From		employees
Where		salary > 10000 
and			department_id  != 90  -- !=, <> these symbols mean not equal
Order by	Salary desc

---------------------------------------------------------------------------------

-- Pick Employees where first name contains 'Th'. We can use the Like operator
Select 		*
FROM		EMPLOYEES
WHERE		first_name like '%MA%'  -- % is wild card character to indicate any number of any charachters   

---------------------------------------------------------------------------------

-- The IN operator allows to pick records matching a set of values
Select 		*
From 		EMPLOYEES
WHERE		DEPARTMENT_ID IN ( 90, 30)

Select * from EMPLOYEES
Where 	Job_id Not IN ('PU_Man', 'PU_Clerk')

Select * from EMPLOYEES
Where 	SALARY between 1000 and 6000

Select * from EMPLOYEES where HIRE_DATE between '2002-01-01' and '2002-12-31'

---------------------------------------------------------------------------------

-- To list all departments names except for dept 90, 
Select		department_name 
From		departments 
Where		department_id != 90

---------------------------------------------------------------------------------

-- We can also retrieve data from more than one table
-- Let's start by reading the records from both tables (Employees and Departments)
Select		department_id,
			first_name,
			last_name,
			email,
			hire_date, 
			salary
From		employees
Where		salary > 10000 
and			department_id  != 90  
Order by	Salary desc

Select 		department_id, * 
from 		employees

Select		department_id, department_name 
From		departments 

-- Suppose that we need to have department names in the retrieved list.
Select		departments.department_id,
			employees.department_id,
			department_name,
			first_name,
			last_name,
			email,
			hire_date, 
			salary
From		employees, departments
Where		departments.department_id = employees.department_id
Order by Salary desc

Select 	Employees.* , DEPARTMENTS.DEPARTMENT_ID,  Departments.DEPARTMENT_NAME
from 	EMPLOYEES, DEPARTMENTS 
where 	EMPLOYEE_id != 100   -- Filtering 
AND		Employees.DEPARTMENT_ID = Departments.DEPARTMENT_ID  -- Join Condition 

-- To convert the above statement into an ANSI compliant SQL statement, we should use Inner Join
Select 		EMPLOYEES.* , DEPARTMENTS.DEPARTMENT_ID,  Departments.DEPARTMENT_NAME
from 		EMPLOYEES  
Inner JOIN 	DEPARTMENTS ON 	Employees.DEPARTMENT_ID = Departments.DEPARTMENT_ID  -- Join Condition 
where 		EMPLOYEE_id != 100   -- Filtering 

---------------------------------------------------------------------------------

Select		department_id,
			department_name,
			first_name,
			last_name,
			email,
			hire_date, 
			salary
From		employees Inner Join departments
ON			departments.department_id = employees.department_id
Order by Salary desc
-- The above query will fail because the department_id field in Select Clause needs to be qualified. SQL Engine finds two department_id fields and can't tell which one is required. 
Select		departments.department_id,
			department_name,
			first_name,
			last_name,
			email,
			hire_date, 
			salary
From		employees Inner Join departments
ON			departments.department_id = employees.department_id
Order by Salary desc

-- We need to tell SQL engine which table to use for pulling department_id. This is done by putting table name or alias before the field name. 

-- One way of doing it 
Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			departments.department_id,
			departments.department_name
From		employees, departments
Where		salary > 10000
And			employees.department_id != 90
And			departments.department_id = employees.department_id
Order by Salary desc


-- We could also use aliases. In the below query we use D for Departments and E for Employees. 
Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			E.department_id,
			D.*
From		employees E, departments D
Where		salary > 10000
And			D.department_name != 'Executive'
And			E.department_id = D.department_id
Order by Salary desc

-- Note here that we are retrieving all the columns from the department table using the syntax D.*

---------------------------------------------------------------------------------

-- The intuition of combining two tables
Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			employees.department_id,
			department_name
From		employees, departments
Where		departments.department_id = employees.department_id
Order by Salary desc

---------------------------------------------------------------------------------

select count(*) from employees  			-- 107
Select count(*) from departments 			-- 27

-- Get the count of employees with first_name containing 'MA'
Select 		count(*)
FROM		EMPLOYEES
WHERE		first_name like '%MA%'  -- % is wild card character to indicate any number of any charachters   

---------------------------------------------------------------------------------

-- The Where Clause also support some other comparison operators such as the IN, Like and Exists
-- For Example if we want to list emmployes from only departmnets 90, 110 and 80
Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			E.department_id,
			D.*
From		employees E, departments D
Where		salary > 10000
And			E.department_id = D.department_id
And			(E.department_id = 90 Or E.department_id = 80 Or E.department_id = 110)
Order by Salary desc

---------------------------------------------------------------------------------

-- alternatively use the IN operator to have the same effect
Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			E.department_id,
			D.*
From		employees E, departments D
Where		salary > 10000
And			E.department_id = D.department_id
And			E.department_id IN (90,110, 80)   -- Department ID has to be one of the listed departments after IN

---------------------------------------------------------------------------------

Select * from DEPARTMENTS

-- But can we find what are the specific departments that are listed inside the Employees table??
Select distinct DEPARTMENT_id from EMPLOYEES

Select count(distinct DEPARTMENT_id) from EMPLOYEES

-- We may use the statement below. One problem with it, is that it result in repeating the same department ids multiple times (One for each employee)
Select department_id 
From	employees
-- Run the above query and note how department Id 90 is repeated at least 3 times because it appears once for each employee. Also note total result count is 106
-- Can we fix this?

-- The answer is yes. We can use the Distinct keyword inside the Select Clause
Select distinct department_id 
from  employees
-- Note now we get only 12 departments and no repeated values. Distinct keep one copy of repeated results. 
-- One other issue you may note is the presence of Null department Id
-- This is because some of the employees have No (Null) departments. We can find out who those employees are by using Where Department_id IS Null 

---------------------------------------------------------------------------------

Select * from employees
Where department_id Is Null
-- Employee Id 178 has his department id not set (Kept at NULL value). 
-- Note above to find Null records we should use IS operator. We cannot use equal sign (=) as it will give incorrect results

-- Try this statement
Select * from employees
Where department_id = Null

-- Then, what if I wanted to get the department name along with the id
Select  E.department_id , D.department_name
from	employees E, departments D
Where	E.department_id = D.department_id

/*
 Select		[Top ] [Distinct] [*] [Count(*)] {field_list}
 From		{tables_list}
 Where		{conditions_list} AND|OR 
 Order By	{field_list}

*/

---------------------------------------------------------------------------------

Select concat (first_name, ' ', last_name) as full_name, *
from EMPLOYEES
Where DEPARTMENT_ID = 50

---------------------------------------------------------------------------------

---***********************************************************
-- Summary (Aggregate) Functions
-- Used for Analytical Processing
---***********************************************************

-- Get summary values from employees table for all employees
Select  Count(*) as no_employees, Sum(Salary) total_salary_paid, Min(Salary) as lowest_salary, Max(Salary) Highest_Salary, avg(Salary) as average_salary 
From EMPLOYEES

Select sum(salary)
from EMPLOYEES 

Order by 1

Select 	DEPARTMENT_ID, 
		count(EMPLOYEE_ID) No_of_Emp,
		sum(salary) Total_Salary_by_department,
		avg(Salary) average_salary
from   	EMPLOYEES 
Where 	DEPARTMENT_ID is not Null
Group By DEPARTMENT_ID
-- Having 	Avg(Salary) < 10000  -- Comes after the group by and cannot be used without the Group by Clause
Order by 1
-- Adjust the above query to slice the summaries by Job_ID instead of Department_id

Select Department_id, Job_id, count(employee_id) no_of_emp, avg(Salary) AVG_SALARY
from EMPLOYEES
group by department_id, JOB_ID 
having count(*)> 5

Select Job_id, Year(hire_date) as Year_Hired,  count(employee_id) no_of_emp, avg(Salary) AVG_SALARY
from EMPLOYEES
group by  JOB_ID, Year(hire_date)  
having count(*)> 5
Order by JOB_ID, Year_Hired

select * from EMPLOYEES

Select * from EMPLOYEES



Select count(Counts.emp_count) 
From (  Select DEPARTMENT_ID, count(*) emp_count
		From EMPLOYEES
		Group by DEPARTMENT_ID
		Having count(*) > 5
	) as Counts 


-- Get the summary grouped by Department
Select department_id, Count(*) as no_employees, Sum(Salary) total_salary_paid, Min(Salary) as lowest_salary, Max(Salary) Highest_Salary, avg(Salary) as average_salary 
From EMPLOYEES
Group by Department_id

Select * from EMPLOYEES
-- What about using Aggregate functions
-- Aggregate functions such Avg, Count, Sum, Min, Max, etc.. are functions that are applied to the rows within the table to
--  generate a summary value like average, count, total, etc...

-- The below query would list the count of emploeyes, their average salary, minimum salary and maximum salary for department id 80
Select  Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Where	department_id = 80

-- We can repeat the query for each department such as 70 below
Select  Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary',
        sum(salary) as 'Total paid salary'
From	employees 
Where	department_id = 70

-- Can we get this same results for more than one department only by adding a where condition 
Select  Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Where	department_id in (80,70)

-- Note in the above query, the result came combined for both departments. What if we still want to get each department result as a separate record.

-- This can be achieved by the another clause within the Select Statement. It is the Group By Clause.

-- We obviously need to have department id added to our select fields. Then we need to put a GROUP BY clause 
-- GROUP BY let SQL know that our summary functions will be done based on the group by fields

Select  department_id,  -- Add department_id to select fields
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Where department_id in (80, 70)
Group by department_id
--- In the above example, The summary functions such as Avg(Salary) is calculated once for each department and the listed along with that department id.


-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
--Midterm (end)
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------


Select  Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees

Select  department_id,
		year(hire_date) 'Year of hiring' ,
		job_id,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees
Group by department_id , year(hire_date), job_id
order by department_id, year(hire_date)

-- Checking the count of locations
Select count(location_id) 
from Locations

Select country_id, count(location_id) 'No of Locations'
from Locations
--Where country_id = 'CA' or country_id = 'US'  -- Where country_id IN ('US','CA')
Group by country_id
Order by 2 desc

-- Find the number of Locations in CA and US
Select country_id, count(location_id) 'No of Locations'
from Locations
Where country_id = 'CA' or country_id = 'US'  -- Where country_id IN ('US','CA')

-- Find the number of Locations in each country
Select country_id, count(location_id) 'No of Locations'
from Locations
Group by country_id
Order by 2 desc

-- Find the number of Locations in each country. Exclude Countries with single locations
Select country_id, city, count(location_id) 'No of Locations'
from Locations
Group by country_id
Having count(location_id) > 1
Order by 2 desc


Select * from employees
-- In fact if we remove the Where condition, we will get summary of each department within the company. Not only 80 and 70
Select  department_id,  -- Add department_id to select fields
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
-- Where department_id in (80, 70)
Group by department_id
--- I removed Where above by commenting it. SQL will not process it.

-- We can group by more than one field. Like in the below example.
Select  department_id, job_id,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Group by department_id, job_id
Order by department_id, job_id


--- Group by can be also based on a function like the hiring year of each employee. see below
Select  Year(hire_date) Hire_year,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Group by Year(hire_date)
order by year(hire_date) -- Month


-- Using HAVING Clause to filter out some records based on Aggregate functions results
Select  Year(hire_date),
		department_id,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Group by Year(hire_date), department_id
Having Avg(Salary) > 5000
order by year(hire_date), department_id


-- The below query would list the count of emploeyes, their average salary, minimum salary and maximum salary for departments with an avarage salary > 5000
Select  department_id,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Group by department_id
Having  avg(salary) < 5000  

-- Another example of using Having clause.  Having doesn't work without Group by and it is basically just like Where by on the grouping results

Select  department_id,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Where	department_id != 90
Group by department_id
Having AVG(Salary) > 6000 and count(*) > 1
order by 1

-- You may note in above examples, Group by Clause has certain syntax rule that we needd to abide to. Otherwise SQL will complain wiht ana error.

--- Basically any field returned in the select list, other than the aggregate function fields, will need to be included in the group by Clause.

-- Group by can be combined with both Where conditions and Order by list
Select  department_id,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees 
Group by department_id
Order by 'No of Employees' desc -- Will that work ????? if not what is the alternative

-- Saving Results into a new table
Select  department_id,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
Into	Section12..DepartmentSummary		-- INTO is useful to dump query output into a new table. It creates the table and store the results inside it
From	employees 
Group by department_id
Order by 'No of Employees' desc 

Select * from Section12..DepartmentSummary


---***********************************************************
-- Joins: Inner Join, Outer Join, Cross Join and Self Join
---***********************************************************
-- When we try to select from more than one table, we can actually have more than one table listed in the FROM clause
Select * from DEPARTMENTS
-- 27 departments and 107 employees. One of the employees has no department

Select * 
From	employees E , departments D
Order by employee_id
-- However in the above example, you would note that we get over 2000 records instead of the expected 106 employees records. Why??
-- Basically SQL retrieve for each record in Employees table, all the 27 departments in department table. In essence the result count will be 
-- the multiplication of 106 x 27. This is called Cross Join or Cartesian Product. It often results in wrong results and can cause severe performance issues if the joined tables are large in records

-- To fix this, we need to tell SQL Engine to merge the tables only when the department ids in both tables are equal. As in the below example  
Select * 
From	employees E , departments D
Where  E.department_id = D.department_id

--- The above query works perfectly fine. However, there is another way of doing it. See below

-- ANSI 92 SQL Standard Syntax (inner join will show null values, outer joins will not)
Select  	*
From		employees E 
Inner Join 	departments D ON E.department_id = D.department_id  -- JOIN CONDITION
WHERE		JOB_ID = 'ST_CLERK'  -- FILTER CONDITION


Select  	*
From		employees E 
Left Outer Join 	departments D ON E.department_id = D.department_id  -- JOIN CONDITION

Select  	*
From		employees E 
Right Outer Join 	departments D ON E.department_id = D.department_id  -- JOIN CONDITION
order by E.EMPLOYEE_ID

Select  	*
From		employees E 
Full Outer Join 	departments D ON E.department_id = D.department_id  -- JOIN CONDITION
order by E.EMPLOYEE_ID


/*  
INNER JOIN is the most used construct in SQL: it joins two tables together, selecting only those row combinations for which a JOIN condition is true.

This query:

SELECT			*
FROM			table1
Inner JOIN		table2
ON				table2.b = table1.a

Reads:

For each row from table1, select all rows from table2 where the value of field b is equal to that of field a

Note that this condition can be rewritten as this:

SELECT  *
FROM    table1, table2
WHERE   table2.b = table1.a

, in which case it reads as following:

Make a set of all possible combinations of rows from table1 and table2 and of this set select only the rows where the value of field b is equal to that of field a
These conditions are worded differently, but they yield the same result and database systems are aware of that. Usually both these queries are optimized to use the same execution plan.
The former syntax is called ANSI syntax, and it is generally considered more readable and is recommended to use.

*/


-- Let's see other Join scenarios. Refer to the created Grocery Stock and Grocery Price tables
Use section7 
GO

Select * from grocery_stock
Select * from grocery_price

-- A) Get all items in stock that have Prices tags 
--    to show them in company online store
Select GS.item_no, GS.quantity, 
		GP.item_no, GP.item_name, 
		GP.item_price 
from grocery_stock GS Inner Join grocery_price GP
ON GS.item_no = GP.item_no

-- Above, we used Inner Join to exclude items that are not yet priced or are out of stock

-- B) What if we wanted to get all the items in stock even the ones that are not yet priced. 
Select GS.item_no, GS.quantity, 
		GP.item_no, GP.item_name, 
		GP.item_price 
from grocery_stock GS Left Join grocery_price GP
ON GS.item_no = GP.item_no
-- The above query does that by using Left Join. Left Join can also be written as Left Outer Join

-- C) The logic can be reversed if for example the need to find all items prices even if for out of stock items.
Select GS.item_no, GS.quantity, 
		GP.item_no, GP.item_name, 
		GP.item_price 
from grocery_stock GS right Join grocery_price GP
ON GS.item_no = GP.item_no
-- The above query does that by using Right Join. Right Join can also be written as Right Outer Join

-- Note that in the above examples Grocery_Stock Table is considered the Left Table and Grocery_Price Table is the Right table
-- Order of tables can be switched as far as Left and Right Joined are also flipped. Try that yourself.

-- D) Finally, what if we wanted all the records from both tables.
Select GS.item_no, GS.quantity, 
		GP.item_no, GP.item_name, 
		GP.item_price 
from grocery_stock GS Full Outer Join grocery_price GP
ON GS.item_no = GP.item_no
-- We can do that by applying Full Outer Join


-- Here is another Join example where we use Group by and Summary functions
Select  D.department_id, D.department_name,
		Count(*) As 'No of Employees', 
		Avg(salary) as 'Avg Salary' ,
		min(salary) as 'Lowest Salary',
		max(salary) as 'Highst Salary'
From	employees E
Inner Join departments D ON E.department_id = D.department_id
Where	E.department_id in (50, 80, 90)
Group by D.department_id, D.department_name
Order by 4

--?? Q: What will this query result in 
Select		first_name,
			last_name,
			email,
			hire_date, 
			salary,
			E.department_id,
			D.*
From		employees E, departments D
Where		salary > 10000
And			E.department_id = D.department_id
And			E.department_id in (90,110, 80)
Order by Salary desc


-- Another Example to find Job History of employees
-- 
SELECT * FROM job_history

Select e.employee_id, first_name, last_name, d.department_id, department_name, jh.job_id, jh.start_date, jh.end_date
from job_history JH, employees E, departments D
where jh.employee_id = e.employee_id
anD	  jh.department_id = d.department_id
AND JH.employee_id = 102

Select e.employee_id, first_name, last_name, d.department_id, department_name, jh.job_id, jh.start_date, jh.end_date
from   job_history JH
Inner Join employees E ON jh.employee_id = E.employee_id
Inner Join  departments D ON jh.department_id = d.department_id
where  JH.employee_id = 101

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

Select Job_id, year(hire_date) as year_hired, count(employee_id) no_of_emp, avg(salary) avg_salary
from EMPLOYEES
group by JOB_ID, year(hire_date)
having count(*)>5
order by job_id, year_hired

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

USE hr
GO

USE SECTION8

CREATE TABLE Room
(roomID INTEGER,
RoomType VARCHAR(12),
CampusID VARCHAR(2))

CREATE TABLE Campus
(CampusID VARCHAR(2),
CampusName VARCHAR(24))

INSERT INTO Campus VALUES ('D', 'Davis Campus')
INSERT INTO Campus VALUES ('H', 'HMC ')
INSERT INTO Campus VALUES ('T', 'Trafalgar Campus')

INSERT INTO Room VALUES (1, 'Class','D')
INSERT INTO Room VALUES (2, 'Lab','T')
INSERT INTO Room VALUES (3, 'Class','T')
INSERT INTO Room VALUES (4, 'Lab','D')
INSERT INTO Room VALUES (5, 'Class','D')
INSERT INTO Room VALUES (6, 'Admin','D')
INSERT INTO Room VALUES (7, 'Admin','T')
INSERT INTO Room VALUES (8, 'Class','T')
INSERT INTO Room VALUES (9, 'Lab','NA')
INSERT INTO Room VALUES (10, 'Class',NULL)

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

-- 

Select *
Into Section1..employees2018
From employees


--1) Views 
	-- View Definition (A DDL Concept)
	
	Create View v_emp_locs
	As
	Select E.*, D.department_name, L.city
	from employees as E 
	inner Join departments as D On E.department_id = D.department_id
	Inner Join locations  as L on D.location_id  = L.location_id
	GO
	-- Usage of Views (A DML tool)
	Select * from v_emp_locs where first_name = 'Steven' and last_name = 'King'

-- Other DML statements (Insert, Update and Delete)
--2) Insert Statement

	--2a) Insert Values
	
	-- Basic Insert (Using a temp table). A Temp table is a table that lives temporarly and gets distroyed once the session is closed. It identified by # sign in the beginning of its name.
	Drop Table if Exists #Student	

	Create table #Student (student_no int primary key, 
						   full_name nvarchar(255), 
						   student_status Varchar(20) Null)
	

	Select * from #Student

	-- Insert single hardcoded row into the table using Values Clause
	Insert into #Student 
	Values ( 1232, 'Karl', 'Enrolled')

	-- Supplying incomplete list of values would fail unless we specify column names in the Insert Clause
	Insert into #Student 
	Values ( 1232, 'Karl')

	-- We can also insert more than one record into the table using the form below. It is a best practice to pass field names in the Insert Clause
	insert into #Student (student_no, full_name)
	Values ( 1212, 'Salem'),
		   (12343, 'Mike')

	-- Further we can insert more than one record into the table using the form below. We can change the order of fields as far as we keep the change consistent with inserted values
	insert into #Student (full_name, student_no)
	Values ( 'Sandie', 4322),
		   ( 'Peter', 7840),
		   ( 'John', 5437)

	-- Double to check to see inserted rows.
	Select * from #Student

-- 2b) Insert using results of select
select * from Section7.S7U1.message

-- First lets create a table 
Drop Table if Exists #Emp 
Create Table #Emp (employee_name nvarchar(50), 
				   Salary decimal,
				   new_salary Decimal,
				   department_name nvarchar(50), 
				   manager_name nvarchar(50), 
				   state_province nvarchar(50), 
				   country_id char(2))

--- Insert Records for US Employees into the new temporary table
Insert into #Emp (employee_name, Salary, department_name, manager_name, state_province, country_id)
Select  	E.First_Name + ' '+ E.LAST_NAME as Employee_name, E.Salary, D.DEPARTMENT_NAME, Mgrs.FIRST_NAME + ' ' + Mgrs.LAST_NAME as Manager_Name,
            L.STATE_PROVINCE, L.COUNTRY_ID
From		HR..Employees E 
Left Outer Join 	HR..Departments D ON E.department_id = D.department_id  -- JOIN CONDITION
Inner Join  HR..Locations L ON D.LOCATION_ID = L.LOCATION_ID
Inner Join  HR..EMPLOYEES Mgrs ON  Mgrs.EMPLOYEE_ID = D.MANAGER_ID
Where       country_id = 'US'

Select * from #Emp
--Print first name and last name of employees whose salary is 
-- either below 1000 or above 5000.

(salary < 1000 or salary > 5000)

Select * from HR..DEPARTMENTS

Salary Not Between 1000 and 5000
		   -- (not) IN , (not) Like and Is (not) Null	
-- We can also use Select INTO clause to create and populate a target table in one query 
Select  	E.First_Name + ' '+ E.LAST_NAME as Employee_name, E.Salary,0.0 AS NEW_SALARY, D.DEPARTMENT_NAME, Mgrs.FIRST_NAME + ' ' + Mgrs.LAST_NAME as Manager_Name,
            L.STATE_PROVINCE, L.COUNTRY_ID
INTO		EMPLOYEE_SALARY
From		HR..Employees E 
Left Outer Join 	HR..Departments D ON E.department_id = D.department_id  -- JOIN CONDITION
Inner Join  HR..Locations L ON D.LOCATION_ID = L.LOCATION_ID
Inner Join  HR..EMPLOYEES Mgrs ON  Mgrs.EMPLOYEE_ID = D.MANAGER_ID
Where       country_id = 'US'

-- We need to increase the salaries of all Employees
UPDATE     	#Emp
SET			new_salary = Salary * 1.1

-- Or Cancel that
Update 		#Emp
Set 		new_salary = Null

-- And increase the salaries of employees receiving less than 7000.
Update 		#Emp
SET			new_salary = Salary * 1.1
WHERE		salary < 7000


Select * from #Emp

Select * from S7U1.EMPLOYEE_SALARY

-- Transactional Processing, the tables in the transaction will be
-- locked for other users or connections
BEGIN TRAN

	UPDATE 		S7U1.EMPLOYEE_SALARY
	SET			SALARY = E2.NEW_SALARY
	FROM		S7U1.EMPLOYEE_SALARY E1
	INNER JOIN 	#EMP E2 ON E1.Employee_name  = E2.employee_name
	WHERE 		E2.new_salary IS NOT NULL

	SELECT 	*
	INTO 	S7U1.PROMOTED_EMPS
	FROM 	#Emp
	WHERE	new_salary IS NOT NULL

COMMIT

ROLLBACK

SELECT * FROM S7U1.EMPLOYEE_SALARY
SELECT * FROM PROMOTED_EMPS

-- 	Drop table Evaluations  -- (Use this to drop and recreate the table)

--  Let's create an Employee evaluation table 
	Create Table Evaluations (	evaluation_id int identity(1,1) primary key, 
								emp_id int not null, 
								calendar_year numeric(4) Not null, 
								evalution_status nvarchar(20) Null,
								evaluation_results int null, 
								comments nvarchar(2048) null,
								create_date datetime not null default getdate())

-- Note in the above table, we used some new tricks. First we used the Identity(1,1) function to define an auto increment field, evaluation_id that starts with value 1 and increases by one with every insert. We also tagged the evaluation_id field as primary key. That means it will be a unique field with each new row having a distinct value

-- Secondly, we difined some fields as optional (Null) and others are mandatory (Not Null). 
-- Lastly, we added a create_date datetime field with a default value of GetDate().. Remember what does this function do!!!

-- Now an Insert statement can use the output of a Select statement beneath it to push the resulting records into the target table. Take a look into the below query.

	Insert into Evaluations (emp_id, evalution_status, evaluation_results, comments, calendar_year)	
	Select employee_id,'draft' , 0 , 'No evalution Yet', '2017'
	from employees

-- Check the results
	select * from Evaluations

	--2c)
	-- Inspect Employees table
select * from employees
-- Begin / Commit Tran and Data fix Example
Begin Tran
Update employees
Set commission_pct = 0.12

select * from employees
-- If begin tran was used, we can revert our changes by using Rollback
Rollback

-- If we are Ok with the changes, we need to confirm them as soon as possible to allow other users access to the data. In other words, without a commit, an open transaction will LOCK the table and no other users would be able to access the data
Commit

Select * from employees

Select * from hr..employees

Begin Tran

-- An update can be used to fix data based on a source table
Update section7.s1u49.employees
Set commission_pct = HE.commission_pct
From hr..employees HE Inner Join Section1.s1u49.employees SE
ON HE.employee_id = SE.employee_id

Select SE.employee_id, SE.commission_pct , HE.commission_pct as original_commission
From hr..employees HE Inner Join Section1.s1u49.employees SE
ON HE.employee_id = SE.employee_id

commit

	--2d) Insert from a Select with a Join 

	Create Table Evaluations2 (	evaluation_id int identity(1,1) primary key, 
								emp_id int not null, 
								calendar_year numeric(4) null, 
								evalution_status nvarchar(20) Null,
								evaluation_results int null, 
								comments nvarchar(2048) null,
								department_name nvarchar(50) null,
								City nvarchar(50) null,
								create_date datetime not null default getdate())


--3) Update Statement
	-- We use Update statement to change values in one or more fields within one or more records in the table.

--3a) Direct Update. This is when we apply an update based on conditions within the updated table

-- Or update without conditions!! which results in changing all the rows in the table. like the below statement
	Update Evaluations 
	Set		evaluation_results = 100, 
			comments = 'Trial Evaluation'

	-- Manually reverting above mistake 
	Update Evaluations 
	Set		evaluation_results = 0, 
			comments = 'No Results yet'

-- Usually we want to qualify our updates with where conditions so as to limit the effect to only needed records

-- Like in the statement below
	Update Evaluations
	Set		evaluation_results = 100,
			comments = 'He is the CEO'
	Where	emp_id = 100

-- Check the table to see the result of the update
	Select * from Evaluations

-- 3b) Indirect Updates
--  Just like in Select statements, we can use joins inside update statements.
--  That is to apply an update on records based on the outcome of Join statement
--  The statement below is an example where we update the evaluation of Steven King based on his first and last name in Employees table. This is done by Joining Employees table with Evaluations table. 
	Update Evaluations
	Set		evaluation_results = 100,
			comments = 'He is the CEO'
--	SELECT  *	-- I sometimes use this SELECT for debuging purposes where i run it before executing the Update.
	from    Evaluations EV Inner Join employees AS E 
	On		EV.emp_id = E.employee_id
	Where	E.first_name = 'Steven' and E.last_name = 'King'


-- 4) Delete Statement
	-- We use a delete statement to remove records from tables. 

-- 4a) Direct Delete
-- A simple Delete statement like the one below can be Disastrous if it wasn't intended
-- As it would remove all the records in the table.

Delete from employees 

-- A more careful approach would be to qualify the statement with a where clause to delete only required records. 
-- For Example: 
Delete employees 
where employee_id = 100

-- or sometimes written in the other form
Delete From employees
Where employee_id = 100


--4b) Delete using Joins. Again we can use joins to apply deletes with conditions based on values in other tables.
-- For example
	Delete  Evaluations
	from    Evaluations EV Inner Join employees AS E 
	On		EV.emp_id = E.employee_id
	Where	E.first_name = 'Steven' and E.last_name = 'King'

-- A Begin Tran Statement allows you to Undo a specific DML statement(s) with a following rollback. 
-- Note though that such action would require an explicit Commit to confirm the DML statement(s)

-- Below is an example of a Delete statement that is enclosed with Begin Tran  & Commit 
Begin Tran

-- The statement itself deletes the evaluation of Steven King based on his name in Employees table. The employees table is joined with Evaluations table to identify records that require deletion
	Delete  Evaluations
--	Select  *
	from    Evaluations EV Inner Join employees AS E 
	On		EV.emp_id = E.employee_id
	Where	E.first_name = 'Steven' and E.last_name = 'King'
	
Rollback  -- To cancel previous transaction
-- Or 
Commit -- To confirm that previous transaction

-- To check if employee id 100 is still there in the table.
Select * from Evaluations where emp_id = 100


-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------

-- 1) Relational Database Theory - Normalization

-- The rules around the five normal forms. Read the below articles

http://www.bkent.net/Doc/simple5.htm
http://beginnersbook.com/2015/05/normalization-in-dbms/

/* FIRST NORMAL FORM
First normal form [1] deals with the "shape" of a record type.

Under first normal form, all occurrences of a record type must contain the same number of fields.

First normal form excludes variable repeating fields and groups. 
This is not so much a design guideline as a matter of definition. 
Relational database theory doesn't deal with records having a variable number of fields.

*/

-- Let's build a table that voilates 1st Normal Form

Create Table ProductSuppliers (product_id int		Primary Key, 
							   product_name			nvarchar(255),
							   Supplier1			nvarchar(255),
							   Supplier1Address		nvarchar(255),
							   Supplier2			nvarchar(255),
							   Supplier2Address		nvarchar(255), 
							   Supplier3			nvarchar(255),
							   Supplier3Address		nvarchar(255),)

-- This table violates 1st normal form
-- How to resolve 1st Normal Form Violation

Create Table Product ( Product_id int, 
					   product_name nvarchar(255))

Create Table ProductSupplier (ProductSupplierId   int Primary Key,
							  Product_id int		,
							  Supplier				nvarchar(255),  -- Non key field
							  SupplierAddress		nvarchar(255))  -- Non Key field dependant on Supplier field

-- Now we comply with First Normal Form requirement.
-- We will store one record per supplier within the same structure.


/*
Second normal form is violated when a non-key field is a fact about a subset of a key. 
It is only relevant when the key is composite, i.e., consists of several fields. 
Consider the following inventory record:

---------------------------------------------------
| PART | WAREHOUSE | QUANTITY | WAREHOUSE-ADDRESS |
====================-------------------------------
  001    BRAM01       2500		10 Main St. Brampton
  002	 TOR032       5000      20 Bay St. Toronto
  001    TOR032       3000      20 Bay St. Toronto
  002	 BRAM01		  1000		10 Main St. Brampton

The key here consists of the PART and WAREHOUSE fields together, 
but WAREHOUSE-ADDRESS is a fact about the WAREHOUSE alone. The basic problems with this design are:


The warehouse address is repeated in every record that refers to a part stored in that warehouse.
If the address of the warehouse changes, every record referring to a part stored in that warehouse must be updated.
Because of the redundancy, the data might become inconsistent, with different records showing different addresses for the same warehouse.
If at some point in time there are no parts stored in the warehouse, there may be no record in which to keep the warehouse's address.
To satisfy second normal form, the record shown above should be decomposed into (replaced by) the two records:

-------------------------------  --------------------------------- 
| PART | WAREHOUSE | QUANTITY |  | WAREHOUSE | WAREHOUSE-ADDRESS |
====================-----------  =============--------------------
When a data design is changed in this way, replacing unnormalized records with normalized records, the process is referred to as normalization. The term "normalization" is sometimes used relative to a particular normal form. Thus a set of records may be normalized with respect to second normal form but not with respect to third.

The normalized design enhances the integrity of the data, by minimizing redundancy and inconsistency, but at some possible performance cost for certain retrieval applications. Consider an application that wants the addresses of all warehouses stocking a certain part. In the unnormalized form, the application searches one record type. With the normalized design, the application has to search two record types, and connect the appropriate pairs.

*/


/*

Third normal form is violated when a non-key field is a fact about another non-key field, as in

------------------------------------
| EMPLOYEE | DEPARTMENT | LOCATION |
============------------------------
The EMPLOYEE field is the key. If each department is located in one place, 
then the LOCATION field is a fact about the DEPARTMENT -- in addition to being a fact about the EMPLOYEE.
The problems with this design are the same as those caused by violations of second normal form:

The department's location is repeated in the record of every employee assigned to that department.
If the location of the department changes, every such record must be updated.
Because of the redundancy, the data might become inconsistent, with different records showing different locations for the same department.
If a department has no employees, there may be no record in which to keep the department's location.
To satisfy third normal form, the record shown above should be decomposed into the two records:

-------------------------  -------------------------
| EMPLOYEE | DEPARTMENT |  | DEPARTMENT | LOCATION |
============-------------  ==============-----------
To summarize, a record is in second and third normal forms if every field is either part of the key or provides a (single-valued) fact about exactly the whole key and nothing else.

*/

-- Using above example from 1st Normal form 
Create Table Product ( Product_id int, 
					   product_name nvarchar(255))

Create Table ProductSupplier (ProductSupplierId Int Primary Key
							  Product_id int		,
							  Supplier				nvarchar(255),  -- Non key field
							  SupplierAddress		nvarchar(255))  -- Non Key field dependant on Supplier field
-- Table ProductSupplier Violates 3rd normal form

-- Sample Data in ProductSupplier Table

/*
ProductSupplierId		ProductId		Supplier		SupplierAddress
-----------------------------------------------------------------------
001						AB01			GreenComp1		25 Main St, Brampton
002						AC02			GreenComp1      25 Main St, Brampton	<-- This address repeats with every																				occurance of GreenComp1 Supplier
*/

 -- Create A new Supplier Table
Create Table Supplier (Supplier_id int primary key,
					   SupplierName		nvarchar(255),
					   SupplierAddress  nvarchar(255)
					   )
					   
Drop table ProductSupplier  -- Drop the previously created table

Create Table ProductSupplier (ProductSupplierId Int Primary key, 
							  Product_id int,
							  Supplier_id int)

-- We ended up with three tables that satisfy 1st, 2nd and 3rd Normal Forms
-- These tables are Product, Supplier and ProductSupplier

-- When a 3rd Normal Form is satisified, then it means the 1st and 2nd Normal forms are already satisfied for the design.
 
--Next week in class exercise will involve staff about Normalization.


-- 2) More on Database Views

Use Section12
GO
Create View vw_EmpDept

As

Select E.*, D.department_name, L.city
from	HR..employees as E 
inner Join HR..departments as D On E.department_id = D.department_id
Inner Join HR..locations  as L on D.location_id  = L.location_id

GO

-- A Select Statement
Select E.*, D.department_name, L.city
from HR..employees as E 
inner Join HR..departments as D On E.department_id = D.department_id
Inner Join HR..locations  as L on D.location_id  = L.location_id
Where city = 'Seattle'

-- A Select Statement
Select * from vw_EmpDept where city = 'Seattle'

 -- A view is a like a virtual table that we can use to select from 
 -- However views don't usually have data stored into them. Instead SQL saves views as internal Select statements that would be executed in the background to get the data.

Select * from (	Select E.*, D.department_name, L.city
				From HR..employees as E 
				inner Join HR..departments as D On E.department_id = D.department_id
				Inner Join HR..locations  as L on D.location_id  = L.location_id) as A
Where A.city = 'Seattle'

-- 3) Stored procedures are SQL programs created and saved within each database. 
	-- These programs contains procedural logic such as conditions (If statements),
	-- Loops (While statements ...) and error handling (try catch blocks).
	 
-- Stored procedures can have parameters and can return values. 
-- Each select statement inside the stored procedure would return a result set

-- Stored procedures are usually used to save complex processing logic within the database layer. 

-- Sample Stored Procedure Creation Scripts

Create Procedure [dbo].[sp_FindDepartmentDetails]

		@Emp_id numeric(6)  -- Input Parameter
AS

Begin
	Declare @Dept_id Int
	Declare @MaxSalary float 
	
	Select  @Dept_id = department_id 
	from	employees 
	where	employee_id = @emp_id
	
	if @Dept_id = 60 
		Select * from departments where department_id = 60
-- Print @Emp_Id
	else 
		print 'Not in dept 60'

	Select * from HR..employees
	return @dept_id
End

-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------
-----------------------------------------------------------------------