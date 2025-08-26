CREATE TABLE Member (
    Member_Id NUMBER(5) PRIMARY KEY,
    Member_Name VARCHAR2(30),
    Member_address VARCHAR2(50),
    Acc_Open_Date DATE,
    Membership_type VARCHAR2(20),
    Fees_paid NUMBER(4),
    Max_Books_Allowed NUMBER(2),
    Penalty_Amount NUMBER(7,2)
);

CREATE TABLE Books (
    Book_No NUMBER(6) PRIMARY KEY,
    Book_Name VARCHAR2(30),
    Author_name VARCHAR2(30),
    Cost NUMBER(7,2),
    Category CHAR(10)
);

CREATE TABLE Issue (
    Lib_Issue_Id NUMBER(10) PRIMARY KEY,
    Book_No NUMBER(6),
    Member_Id NUMBER(5),
    Issue_Date DATE,
    Return_date DATE,
    CONSTRAINT fk_book FOREIGN KEY (Book_No) REFERENCES Books(Book_No),
    CONSTRAINT fk_member FOREIGN KEY (Member_Id) REFERENCES Member(Member_Id)
);

INSERT INTO Member VALUES (101, 'Ritika Ghosh', '123 Elm St', TO_DATE('15-MAY-2006', 'DD-MON-YYYY'), 'Annual', 500, 5, 150.00);
INSERT INTO Member VALUES (102, 'Gaurav Iyer', '456 Oak St', TO_DATE('20-JAN-2007', 'DD-MON-YYYY'), 'Lifetime', 1000, 10, 0.00);
INSERT INTO Member VALUES (103, 'Ronit Sen', '789 Pine St', TO_DATE('10-SEP-2006', 'DD-MON-YYYY'), 'Half Yearly', 300, 3, 50.50);
INSERT INTO Member VALUES (104, 'Nidhi Rao', '321 Maple St', TO_DATE('12-MAR-2008', 'DD-MON-YYYY'), 'Quarterly', 200, 2, 75.25);

INSERT INTO Books VALUES (1001, 'Mastering SQL', 'Loni', 550.00, 'Database');
INSERT INTO Books VALUES (1002, 'Advanced RDBMS', 'Loni', 620.00, 'RDBMS');
INSERT INTO Books VALUES (1003, 'Intro to Science', 'Ray', 700.00, 'Science');
INSERT INTO Books VALUES (1004, 'SQL Basics', 'Toni', 500.00, 'Database');
INSERT INTO Books VALUES (1005, 'Fiction World', 'Roni', 480.00, 'Fiction');
INSERT INTO Books VALUES (1006, 'Data Management', 'Loni', 580.00, 'Management');
 TRUNCATE TABLE ISSUE;

INSERT INTO Issue VALUES (7001, 1001, 101, TO_DATE('10-JUN-2006', 'DD-MON-YYYY'), TO_DATE('15-JUL-2006', 'DD-MON-YYYY'));
INSERT INTO Issue VALUES (7002, 1002, 101, TO_DATE('20-JUL-2006', 'DD-MON-YYYY'), NULL);
INSERT INTO Issue VALUES (7003, 1003, 102, TO_DATE('05-FEB-2007', 'DD-MON-YYYY'), TO_DATE('10-MAR-2007', 'DD-MON-YYYY'));
INSERT INTO Issue VALUES (7004, 1004, 103, TO_DATE('01-NOV-2006', 'DD-MON-YYYY'), NULL);
INSERT INTO Issue VALUES (7005, 1005, 104, TO_DATE('01-APR-2008', 'DD-MON-YYYY'), NULL);
INSERT INTO Issue VALUES (7006, 1006, 104, TO_DATE('15-APR-2008', 'DD-MON-YYYY'), NULL);


SELECT * FROM BOOKS;
-- 1:
SELECT * FROM BOOKS WHERE AUTHOR_NAME = 'Loni' AND COST <=600;

SELECT * FROM ISSUE;
-- 2:
SELECT * FROM ISSUE WHERE RETURN_DATE IS NULL;

-- 3:
UPDATE ISSUE SET RETURN_DATE = '31-Dec-2006' WHERE  RETURN_DATE IS NULL AND Lib_Issue_Id NOT IN(7005, 7006);

-- 4: 
SELECT *, Return_date - Issue_date AS Days_Issued FROM Issue WHERE Return_date IS NOT NULL AND (Return_date - Issue_date) > 30;

-- 5:
SELECT * FROM BOOKS WHERE COST BETWEEN 500 AND 750 AND Category = 'Database';

-- 6:
SELECT * FROM BOOKS WHERE CATEGORY IN ('Science', 'Database', 'Fiction', 'Management');
-- 7:
SELECT * FROM MEMBER ORDER BY PENALTY_AMOUNT DESC;

-- 8:
SELECT * FROM Books ORDER BY Category ASC, Cost DESC;

-- 9:
SELECT * FROM BOOKS WHERE BOOK_NAME LIKE '%SQL%';

-- 10: 
SELECT * FROM Member WHERE (Member_Name LIKE 'R%' OR Member_Name LIKE 'G%') AND Member_Name LIKE '%I%';

-- 11:
SELECT INITCAP(Book_Name) , UPPER(Author_name) FROM Books ORDER BY Book_Name DESC;

-- 12:
SELECT Lib_Issue_Id, TO_CHAR(Issue_Date, 'Day, Month, DD, YYYY') , TO_CHAR(Return_date, 'Day, Month, DD, YYYY') FROM Issue WHERE Member_Id = 101;

-- 13:
SELECT Book_No, Book_Name, Author_name, Cost,
       CASE 
           WHEN Category = 'Database' THEN 'D'
           WHEN Category = 'Science' THEN 'S'
           WHEN Category = 'RDBMS' THEN 'R'
           ELSE 'O'
       END AS Category_Code
FROM Books;

-- 14:
SELECT * FROM Member WHERE EXTRACT(YEAR FROM Acc_Open_Date) = 2006;

-- 15:
SELECT Lib_Issue_Id, Issue_Date, Return_date, (Return_date - Issue_Date) AS Days_Issued FROM Issue WHERE Return_date IS NOT NULL;
-- 16:
SELECT * FROM MEMBER ORDER BY Acc_Open_Date;

-- 17:
SELECT COUNT(BOOK_NO) FROM ISSUE WHERE MEMBER_ID = 101;

-- 18:
SELECT SUM(PENALTY_AMOUNT) FROM MEMBER;

-- 19:
SELECT COUNT(MEMBER_ID) FROM MEMBER;

-- 20: 
SELECT COUNT(BOOK_NO) FROM ISSUE ; 

-- 21:
SELECT AVG(FEES_PAID) FROM MEMBER;

-- 22:
SELECT Lib_Issue_Id,Issue_Date, Return_date,MONTHS_BETWEEN(Return_date, Issue_Date) AS Months_Issued FROM Issue WHERE Return_date IS NOT NULL;

-- 23:
SELECT Member_Name, LENGTH(Member_Name) AS Name_Length FROM Member; 

-- 24:
SELECT Member_Name, SUBSTR(Membership_type, 1, 5) AS Membership_Code FROM Member;

-- 25:
SELECT Lib_Issue_Id, Issue_Date, LAST_DAY(Issue_Date) AS Last_Day_Of_Issue_Month FROM Issue;