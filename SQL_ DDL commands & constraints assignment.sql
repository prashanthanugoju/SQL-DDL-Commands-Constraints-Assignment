CREATE DATABASE Employee;
 use employee;
# Departments_Table
 CREATE table Departments (
    department_ID INT(15) PRIMARY KEY UNIQUE,
    department_name VARCHAR(100) not NULL
 );
 # Location_Table
CREATE table Location (
    Location_ID int(10) PRIMARY KEY,
    Location VARCHAR(30)
);
# Employee_Table
CREATE TABLE Employees(
    Employee_ID INT PRIMARY KEY not null,
    Employee_Name VARCHAR(50),
    Gender ENUM("M","F"),
    Hire_Date DATE,
    Age int,
    Designation varchar(50),
    department_ID int,
    Location_ID int,
    Salary decimal(10,2),
    FOREIGN KEY (department_ID)
        REFERENCES departments(department_ID),
    FOREIGN KEY (Location_ID)
        REFERENCES Location(Location_ID)
);
DESCRIBE employees;
# Add a new column named "email" to the Employees table to store employee email addresses.

ALTER TABLE employees
add Email VARCHAR(50);

# Modify the data type of the "designation" column in the Employees table to support a wider range of values.

ALTER table employees MODIFY COLUMN Designation VARCHAR(120);
DESCRIBE employees;

# Drop the “age” column from the Employees table.

ALTER TABLE employees
Drop column age ;


# Rename the “hire_date” column to “date_of_joining”.

ALTER Table employees 
rename column hire_date to  Date_of_joining;


# Rename the "Departments" table to "Departments_Info".

ALTER TABLE departments
rename to Departments_Info;

# Rename the "Location" table to "Locations".

ALTER TABLE location rename to Locations;

# Write an SQL statement to truncate the Employees table.

TRUNCATE TABLE employees;

# Write the SQL statements to drop the Employees table and then the “employee” database.

drop TABLE employees;
drop DATABASE employee;

# Drop the 'employee' database if it exists and recreate it using the provided schema, ensuring that all tables are created with the appropriate constraints as instructed.

Drop DATABASE IF EXISTS employee;

# Ensure that the "department_id" uniquely identifies each department.
alter TABLE departments MODIFY COLUMN department_ID;

# Set up constraints on the "department_name" to avoid duplicate and null entries.
alter TABLE departments MODIFY COLUMN department_name VARCHAR (100) not null;

# Establish a mechanism to automatically generate unique identifiers for each location, ensuring that they are incremented sequentially.

alter TABLE location MODIFY COLUMN Location_ID int AUTO_INCREMENT PRIMARY KEY;

# Implement constraints to prevent the insertion of null and duplicate locations.
 ALTER TABLE location MODIFY COLUMN Location VARCHAR(30) not NULL UNIQUE;

# Guarantee that each employee has a distinct identifier.
ALTER TABLE employees MODIFY COLUMN Employee_ID int NOT null PRIMARY key;

# Create a restriction to ensure that the employee's name is always provided.
ALTER TABLE employees MODIFY COLUMN Employee_Name VARCHAR(55) NOT NULL;

# Limit the acceptable values for the "gender" field to only 'M' or 'F'.

ALTER TABLE employees MODIFY COLUMN Gender CHAR(1) not NULL CHECK(gender in ("M","F"));

# Enforce a condition to ensure that the employee's age is 18 or above.

ALTER TABLE employees MODIFY COLUMN Age int NOT NULL CHECK(age>=18);

# Automatically assign the current date to the "hire_date" field if not specified.

ALTER TABLE employees MODIFY COLUMN Hire_Date DATE not NULL DEFAULT (CURRENT_DATE);

# Establish links between the "department_id" and "location_id" fields in the "employees" table and their respective tables.


