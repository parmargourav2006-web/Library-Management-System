CREATE DATABASE LibraryManagementSystem;

USE LibraryManagementSystem;
CREATE TABLE Category
(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE Books
(
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10,2),
    total_stock INT,
    available_stock INT,
    status VARCHAR(20),

    FOREIGN KEY(category_id)
    REFERENCES Category(category_id)
);

CREATE TABLE Members
(
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE IssueRecords
(
    issue_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    issue_date DATE,
    return_date DATE,

    FOREIGN KEY(member_id)
    REFERENCES Members(member_id),

    FOREIGN KEY(book_id)
    REFERENCES Books(book_id)
);
INSERT INTO Category VALUES
(1,'Programming'),
(2,'Database'),
(3,'Fiction'),
(4,'Science');
INSERT INTO Books VALUES
(101,'C++ Programming','Bjarne Stroustrup',1,599,10,10,'Available'),

(102,'Database System Concepts','Korth',2,799,8,8,'Available'),

(103,'Harry Potter','J.K. Rowling',3,499,15,15,'Available'),

(104,'Physics Fundamentals','Halliday',4,699,5,5,'Available');
INSERT INTO Members VALUES
(1,'Rahul Sharma','9876543210','rahul@gmail.com'),

(2,'Priya Singh','9876543211','priya@gmail.com'),

(3,'Amit Verma','9876543212','amit@gmail.com');
INSERT INTO Books
VALUES
(105,'Java Programming','James Gosling',
1,650,12,12,'Available');
SELECT * FROM Books;
SELECT b.book_id,
       b.title,
       b.author,
       c.category_name
FROM Books b
JOIN Category c
ON b.category_id = c.category_id;
UPDATE Books
SET price = 750
WHERE book_id = 104;
DELETE FROM Books
WHERE book_id = 105;
INSERT INTO IssueRecords
VALUES
(1,1,101,CURDATE(),NULL);
UPDATE Books
SET available_stock = available_stock - 1
WHERE book_id = 101;
UPDATE Books
SET status = 'Issued'
WHERE book_id = 101
AND available_stock = 0;
UPDATE IssueRecords
SET return_date = CURDATE()
WHERE issue_id = 1;
UPDATE Books
SET available_stock = available_stock + 1
WHERE book_id = 101;
UPDATE Books
SET status = 'Available'
WHERE book_id = 101;