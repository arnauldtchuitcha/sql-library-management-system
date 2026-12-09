SELECT * FROM books;
SELECT * FROM branch;
SELECT * FROM employees;
SELECT * FROM issued_status;
SELECT * FROM members;
SELECT * FROM return_status;

-- CREATE TABLE
DROP TABLE IF EXISTS Books;
CREATE TABLE Books
( isbn VARCHAR(20) PRIMARY KEY ,
  book_title VARCHAR(75),
  category VARCHAR(10),
  rental_price FLOAT,
  status VARCHAR(15),
  author VARCHAR(35),
  publisher VARCHAR(55)
);
ALTER TABLE Books
MODIFY category VARCHAR(20);
DROP TABLE IF EXISTS Branch;
CREATE TABLE Branch
( branch_id VARCHAR(10) PRIMARY KEY,
  manager_id VARCHAR(10),
  branch_address VARCHAR(55),
  contact_no VARCHAR(10)
);
ALTER TABLE Branch
MODIFY contact_no VARCHAR(20);

DROP TABLE IF EXISTS employees;
CREATE TABLE employees
( emp_id VARCHAR(10) PRIMARY KEY,
  emp_name VARCHAR(25),
  position VARCHAR(15),
  salary INT,
  branch_id VARCHAR(25)
);
ALTER TABLE employees
MODIFY salary float;

DROP TABLE IF EXISTS members;
CREATE TABLE members
( member_id VARCHAR(10) PRIMARY KEY,
  member_name VARCHAR(25),
  member_address VARCHAR(75),
  reg_date DATE
);
ALTER TABLE members
MODIFY reg_date VARCHAR(15);

DROP TABLE IF EXISTS issued_status;
CREATE TABLE issued_status
( issued_id VARCHAR(10) PRIMARY KEY,
  issued_member_id VARCHAR(10),-- FK
  issued_book_name VARCHAR(75), -- FK
  issued_date DATE,
  issued_book_isbn VARCHAR(25),
  issued_emp_id VARCHAR(10) -- FK
);
ALTER TABLE issued_status
MODIFY issued_date VARCHAR(15);

DROP TABLE IF EXISTS return_status;
CREATE TABLE return_status
( return_id VARCHAR(10) PRIMARY KEY,
  issued_id VARCHAR(10),
  return_book_name VARCHAR(75),
  return_date DATE,
  return_book_isbn VARCHAR(20)
);
ALTER TABLE return_status
MODIFY return_date VARCHAR(15);

-- Primary key
ALTER TABLE books MODIFY isbn VARCHAR(20) PRIMARY KEY;
ALTER TABLE members MODIFY member_id VARCHAR(7) PRIMARY KEY;
ALTER TABLE employees MODIFY emp_id VARCHAR(7) PRIMARY KEY;

-- Foreign key
ALTER TABLE  issued_status ADD CONSTRAINT FOREIGN KEY (issued_member_id) REFERENCES members (member_id);
ALTER TABLE  issued_status ADD CONSTRAINT FOREIGN KEY (issued_book_isbn) REFERENCES books (isbn);
ALTER TABLE  issued_status ADD CONSTRAINT FOREIGN KEY (issued_emp_id) REFERENCES employees (emp_id);
ALTER TABLE  employees ADD CONSTRAINT FOREIGN KEY (branch_id) REFERENCES branch (branch_id);
ALTER TABLE  return_status ADD CONSTRAINT FOREIGN KEY (issued_id) REFERENCES issued_status (issued_id);

-- Question 1: create a new book record
INSERT INTO books (isbn,book_title,category,rental_price,status,author,publisher)
VALUES
('978-1-60129-456-2','To kill Mockingbird','Classic',6.00,'yes','Harper Lee','J.B Lipincott & Co.');
SELECT * FROM Books;

-- Question 2: Update an existing member's address

UPDATE members
SET member_address = '125 Main St'
WHERE member_name = 'Alice Johnson';
SELECT * FROM members;

-- Question 3: Delete a record from the issued statut table

DELETE FROM issued_status
WHERE issued_id = 'IS121';

-- Question 3: Retrieve all books issues by a specific employee 'E101'
SELECT * FROM issued_status
WHERE issued_emp_id = 'E101';

-- Question 5: List members who have issued more than One book
SELECT issued_member_id,count(issued_book_isbn) as total_books_issued FROM issued_status
group by 1
HAVING total_books_issued >=2
order by 2 desc;

-- Question 6: Create summary tables: Use CTAS to generate new tables based on query results - each book and total_book_cnt**

CREATE TABLE book_cnts
AS
SELECT 
     b.isbn,
     b.book_title,
     COUNT(ist.issued_id) as no_issued
FROM books as b
JOIN 
issued_status as ist
ON ist.issued_book_isbn = b.isbn
GROUP BY 1,2 ;

SELECT * FROM
book_cnts;

-- Question 7 : Retrieve all books in a specific category
SELECT * from books
where category= 'Classic';

-- Question 8 : Find total rental income by category

SELECT 
     b.category,
    sum(b.rental_price),
    count(*)
FROM books as b
JOIN 
issued_status as ist
ON ist.issued_book_isbn = b.isbn
GROUP BY 1 ; 

-- Question 9 : List Members who registered in the last 180 days
SHOW COLUMNS from members;
INSERT INTO members(member_id, member_name, member_address, reg_date)
VALUES ('C201', 'Eltigre','1709 Main St','2026-04-04'),
       ('C202', 'Arnauld','1708 Main St','2026-04-05'),
       ('C203', 'Romuald','1711 Main St','2026-04-24');
SELECT * FROM members
WHERE reg_date >= CURRENT_DATE - INTERVAL 180 DAY;

-- Question 10 : List employees with their branch Manager's name and their branch details
SHOW COLUMNS from members;

SELECT 
e1.*,
b.manager_id,
e2.emp_name as manager
FROM employees e1
JOIN
branch b
on e1.branch_id=b.branch_id
JOIN 
employees e2
on b.manager_id=e2.emp_id;

-- Task 11 : Create a table of books with rental Price above a certain threshold 7USD (CTAS)
CREATE TABLE books_price_greater_than_7
AS
SELECT * FROM books
WHERE rental_price >7;

-- Task 12: Retrieve the list of books not yet returned
SELECT * FROM issued_status ist
LEFT JOIN return_status rs
on rs.issued_id=ist.issued_id
WHERE rs.return_id IS NULL;

/*Task 13: Identify memebers with overdue books
Write a query to identify member's who have overdue books (assume a 30 days return period).
Display the member,s_id, member's_name, book title, issue date, days overdue

issued_status == members == books == return_status
filter books which is return
overdue > 30*/
SELECT CURRENT_DATE;


SELECT 
ist.issued_member_id,
m.member_name,
bk.book_title,
ist.issued_date,
rs.return_date,
CURRENT_DATE-ist.issued_date as over_dues_days
FROM
issued_status as ist
JOIN
members as m
on m.member_id=ist.issued_member_id
JOIN
books as bk
on bk.isbn=ist.issued_book_isbn
LEFT JOIN 
return_status as rs
on rs.issued_id=ist.issued_id
WHERE return_date is NULL
AND (CURRENT_DATE-ist.issued_date) > 30
ORDER BY 1;

-- Task 14: Update books status on return
-- Write a query to update the status of books in the books table to "Yes" when they are returned(based on entries in the return_status table)
SELECT * FROM issued_status;
SELECT * FROM books 
WHERE isbn = '978-1-60129-456-2';

UPDATE books
SET status = 'no'
WHERE isbn = '978-1-60129-456-2';

SELECT * FROM return_status
WHERE issued_id = 'IS130';

ALTER TABLE return_status ADD Book_quality VARCHAR(10);
INSERT INTO return_status (return_id, issued_id, return_date, book_quality)
values ('R5125','IS130', CURRENT_DATE,'Good');
SELECT * FROM return_status
WHERE issued_id = 'IS130';


CREATE TABLE active_members
AS SELECT * FROM members
WHERE member_id IN (SELECT DISTINCT issued_member_id
				    FROM issued_status
                    WHERE issued_date >= CURRENT_DATE - INTERVAL '2 MONTH'
				   );
                   
  



