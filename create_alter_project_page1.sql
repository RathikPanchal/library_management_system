-- Library_Management_System Project2

-- create branch table
DROP TABLE IF EXISTS branch;
CREATE TABLE branch(
	branch_id varchar(20) primary key,
	manager_id varchar(20),
	branch_address varchar(50),
	contact_no varchar(15)
);
select * from branch;

-- create table employees
DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
	emp_id varchar(10) primary key,
	emp_name varchar(25),
	position varchar(25),
	salary float,
	branch_id varchar(25)

);

DROP TABLE IF EXISTS books;
create table books (
	isbn varchar(20) primary key,
	book_title varchar(75),
	category varchar(10),
	rental_price float,
	status varchar(15),
	author varchar(35),
	publisher varchar(55)
);
alter table books
alter column category type varchar(40);

-- create table members
DROP TABLE IF EXISTS members;
create table members(
	member_id varchar(20) primary key,
	member_name varchar(20),
	member_address varchar(40),
	reg_date date

);

-- create table issued_status
DROP TABLE IF EXISTS issued_status;
create table issued_status(
	issued_id varchar(20) primary key,
	issued_member_id varchar(20),
	issued_book_name varchar(20),
	issued_date	date,
	issued_book_isbn varchar(50),
	issued_emp_id varchar(20)
);

alter table issued_status
alter column issued_book_name type varchar(100);

-- create table return_status
DROP TABLE IF EXISTS return_status;
create table return_status(
	return_id varchar(20) primary key,
	issued_id varchar(20),
	return_book_name varchar(50),
	return_date date,
	return_book_isbn varchar(50)
);

-- Add foreign keys
ALTER TABLE issued_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_books
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issued_status
ADD CONSTRAINT fk_employees
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);

ALTER TABLE employees
ADD CONSTRAINT fk_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);


ALTER TABLE return_status
ADD CONSTRAINT fk_issued_status
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);






