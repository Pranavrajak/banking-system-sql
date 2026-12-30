CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL
);

INSERT INTO branches (
branch_id,
name, 
address, 
city) VALUES(1, 'TOMMY', 'A1', 'A2'),
(2, 'HIMANSHI', 'B1', 'B2'),
(3, 'SHEKHAR', 'C1', 'C2'),
(4, 'PAYAL', 'D1', 'D2'),
(5, 'MANSHI', 'E1', 'E2');


SELECT * FROM branches;



CREATE TABLE customers (
    cust_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL
);

INSERT INTO customers (
cust_id, 
name, 
dob, 
email) VALUES(1, 'RISHU', '2005-12-12', 'ABC@gmail.com'),
(2, 'PRANAV', '2004-06-09', 'XyZ@gmail.com'),
(3, 'RAVI', '2003-06-25', 'asd@gmail.com'),
(4, 'MOHAN', '2006-12-24', 'hjk@gmail.com'),
(5, 'SYAM', '2005-08-26', 'jgjhjh@gmail.com'),
(6, 'RAM', '2007-12-18', 'hjgjh@gmail.com'),
(7, 'ANKIT', '2000-05-18', 'uyeriyg@gmail.com'),
(8, 'ANKUSH', '2007-06-19', 'shbhjsj@gamil.com'),
(9, 'HIANSHU', '2008-03-27', 'uygduys@gmail.com'),
(10, 'NAVIN', '2005-08-19', 'ksdjn@gmail.com');


SELECT * FROM customers;

CREATE TABLE account (
    acc_no BIGINT PRIMARY KEY,
    acc_type VARCHAR(100) NOT NULL,
    acc_balance DECIMAL(10,2) DEFAULT 0.00,
    cust_id INT,
    branch_id INT,
    FOREIGN KEY (cust_id) REFERENCES customers (cust_id),
    FOREIGN KEY (branch_id) REFERENCES branches (branch_id)
);

INSERT INTO account (
acc_no, 
acc_type, 
acc_balance, 
cust_id, 
branch_id) VALUES(123456789, 'SAVING', 2000.00, 1, 1),
(2345624365, 'SAVING', 23000.00, 2, 2),
(6724276367, 'CURRENT', 7000.00, 3, 3),
(463747837, 'CURRENT', 5000.00, 4, 4),
(7345768, 'CURRENT', 40000.00, 5, 5);

SELECT * FROM account;



CREATE TABLE empolyee (
    e_id INT PRIMARY KEY,
    branch_id INT,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2),
    hire_date DATE,
    FOREIGN KEY (branch_id) REFERENCES branches (branch_id)
);

INSERT INTO empolyee (
e_id, 
branch_id, 
name, 
position, 
salary, 
hire_date) VALUES(10, 1, 'SURYA', 'HR', 10000.00, '2026-12-23'),
(20, 2, 'NICK', 'HR', 10000.00, '2026-12-22'),
(30, 3, 'MAYA', 'CR', 20000.00, '2026-11-20'),
(40, 4, 'MAHI', 'CM', 2000.00, '2020-12-24'),
(50, 5, 'AMAN', 'EMPLOYEE', 200.00, '2020-10-25');


SELECT * FROM empolyee;



CREATE TABLE loan (
    loan_id INT PRIMARY KEY,
    loan_type VARCHAR(100) NOT NULL,
    loan_intrate DECIMAL(10,2) NOT NULL,
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES branches (branch_id)
);

INSERT INTO loan (
loan_id, 
loan_type, 
loan_intrate, 
branch_id) VALUES(90, 'CAR LOAN', 14.60, 1),
(91, 'HOME LOAD', 12.60, 2),
(92, 'BIKE LOAN', 13.98, 3),
(93, 'HOME LOAN', 13.00, 4),
(94, 'STUDENT LOAN', 5.00, 5);

SELECT * FROM loan;




CREATE TABLE trasactions (
    trans_id BIGINT PRIMARY KEY,
    trans_amount DECIMAL(15,2) NOT NULL,
    trans_type VARCHAR(100) NOT NULL,
    trans_date TIMESTAMP NOT NULL,
    acc_no BIGINT,
    FOREIGN KEY (acc_no) REFERENCES account (acc_no)
);

INSERT INTO trasactions (
trans_id, 
trans_amount, 
trans_type, 
trans_date, 
acc_no) VALUES(12, 20000.00, 'NET_BANKING', '2026-12-24 12:44:26.646601', 123456789),
(13, 10000.00, 'UPI', '2026-12-24 12:44:26.646601', 2345624365),
(14, 30000.00, 'UPI', '2026-12-24 12:44:26.646601', 6724276367),
(15, 5000.00, 'UPI', '2026-12-24 12:44:26.646601', 7345768),
(16, 40000.00, 'UPI', '2026-12-24 12:44:26.646601', 463747837);

SELECT * FROM trasactions;


