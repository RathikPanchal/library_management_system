-- Library_Management_System_Project2

-- Creating a Branch Table
CREATE TABLE branch(
	branch_id varchar(20) primary key,
	manager_id varchar(20),
	branch_address varchar(150),
	contact_no varchar(20)

);
select * from branch;

-- create a employees table
create table employees(
	emp_id varchar(20) primary key,
	emp_name varchar(50),
	position varchar(30),
	salary int,
	branch_id varchar(20)  -- FK

);
select * from employees;

-- create books table
create table books(
	isbn varchar(20) primary key,
	book_title varchar(50),
	category varchar(25),
	rental_price float,
	status varchar(20),
	author varchar(35),
	publisher varchar(55)

);
select * from books;

-- create members tables
create table members(
	member_id varchar(20) primary key,
	member_name varchar(40),
	member_address varchar(75),
	reg_date date
);
select * from members;

-- create issue_date table
DROP TABLE IF EXISTS issued_status;
create table issued_status(
	issued_id varchar(20) primary key,
	issued_member_id varchar(30), -- FK
	issued_book_name varchar(50),
	issued_date date,
	issued_book_isbn varchar(50), -- FK
	issued_emp_id varchar(15) -- FK

);
select * from issued_status;

-- create return_issues table
DROP TABLE IF EXISTS return_issues;
create table return_issues(
	return_id varchar(30) primary key,
	issued_id varchar(40),
	return_book_name varchar(50),
	return_date date,
	return_book_isbn varchar(50)

);
select * from return_issues;

-- Foreign Key
ALTER TABLE issued_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
references members(member_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_books
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issued_status
ADD CONSTRAINT fk_employees
FOREIGN KEY (issued_emp_id)
references employees(emp_id);
