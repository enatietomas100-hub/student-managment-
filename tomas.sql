create database bank_managment_system;
use bank_managment_system;
create table employee(
emp_id int primary key,
name varchar(50),
DOB date,
gender varchar(2),
salary float,
);

create table branch(
branch_id int primary key,
addres varchar(16),
name varchar(34),
phone varchar(14),
emaile varchar(23)
 );

create table customer(
 cust_id int primary key,
 name varchar(20),
 age int,
 gender varchar(2),
 phone varchar(67),
 email varchar(30),
 addres varchar(43)
 );

 create table accont(
 acco_id int primary key,
 acc_type varchar(20),
 balance float,
cust_id int,
foreign key(cust_id) references 
 customer(cust_id),
 branch_id int,
 foreign key(branch_id) references 
 branch(branch_id),
 opend_date date

 );
 create table tranzaction(
 tra_id int primary key,
 tanz_type varchar(14),
 amount float,
 acco_id int,
 foreign key( acco_id)references
  accont( acco_id),
 tra_date date
 );

 create table tansfer(
 trans_id int primary key,
 fromacco_id int,
 toacco_id int,
  foreign key ( fromacco_id) references
  accont(acco_id),
  foreign key ( toacco_id) references
  accont(acco_id),
  balance float
 );

 create table loan(
 loan_id int primary key,
 loan_date date,
 loa_amount float,
 intrest_ret float,
 cust_id int,
 foreign key (cust_id)references customer(cust_id), 
 );
 create table loan_payment(
 loapy_id int primary key,
 amount float,
 pyment_date date,
  loan_id int,
  foreign key (loan_id )references loan(loan_id), 
 );
 insert into employee values( 1234,'tomas','2004-03-23','M',20005.456), 
 ( 23456,'kefie','2004-03-23','f',299998.456),
 ( 9090,'TSEDI','1998-23-09','F',34545.34),
( 3232,'HABTIE','2006-04-23','M',1205.4),
( 1212,'merkew','2004-03-23','M',21205.90),
( 2331,'alem','1994-04-20','f',10000.000),
( 10934,'bogalech','2004-03-23','f',2032.456),
( 11110,'smato','2004-03-23','M',20005.456),
( 3443,'tomiachin','2004-03-23','M',20005.456),
( 9834,'mekdes','20002-01-12','f',12223.45);
alter table employee 
add age int
go
update employee 
set age = 23
where emp_id = 1234
select *from employee;
delete employee
where emp_id = 10934

insert into branch values(
7654321,'bahir dar','tana dar','+251998793967','tomas234@gmail.com' ),
(
76543,'bahir dar','peda poly','+2519987967','haba2112@gmail.com' ),
(
7651,'bahir dar','tana poly','+251993967','siret1113@gmail.com' )
select *from branch;
INSERT INTO customer VALUES
    (87887, 'hohuy', 23, 'm', '+2519844007', 'huhuy7@gmail.com', 'gojam'),
    (2342, 'boy', 24, 'm', '+25197699869', 'boy80@gmail.com', 'addis ababa'),
    (8908, 'ery', 98, 'm', '+25134565435', 'ery7@gmail.com', 'welo'),
    (5467, 'yuyu', 45, 'm', '+25187997697', 'yuyu77@gmail.com', 'gondar'),
    (5645, 'rbu', 56, 'f', '+25176886547', 'rbu23498@gmail.com', 'tigray'),
    (3728, 'tete', 76, 'f', '+2519899754', 'tete97@gmail.com', 'jima')
	go
SELECT * FROM customer;