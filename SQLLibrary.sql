-- Drop everything
DROP PROCEDURE get_user_borrowings;
DROP FUNCTION subscription_total;
DROP TRIGGER trg_borrowing_user_check_subscription;
DROP TRIGGER trg_borrowing_default_due;
DROP TABLE Subscription_Payments CASCADE CONSTRAINTS;
DROP TYPE payment_ntt FORCE;

DROP TABLE Borrowing_Book_obj CASCADE CONSTRAINTS;
DROP TABLE Borrowing_obj CASCADE CONSTRAINTS;
DROP TABLE Payment_obj CASCADE CONSTRAINTS;
DROP TABLE Subscription_obj CASCADE CONSTRAINTS;
DROP TABLE PhysicalBooks_obj CASCADE CONSTRAINTS;
DROP TABLE EBooks_obj CASCADE CONSTRAINTS;
DROP TABLE Books_obj CASCADE CONSTRAINTS;
DROP TABLE Teachers_obj CASCADE CONSTRAINTS;
DROP TABLE Students_obj CASCADE CONSTRAINTS;
DROP TABLE Users_obj CASCADE CONSTRAINTS;

DROP TYPE borrowing_t FORCE;
DROP TYPE payment_t FORCE;
DROP TYPE subscription_t FORCE;
DROP TYPE physicalbook_t FORCE;
DROP TYPE ebook_t FORCE;
DROP TYPE book_t FORCE;
DROP TYPE teacher_t FORCE;
DROP TYPE student_t FORCE;
DROP TYPE user_t FORCE;

-- Creating Object Types
CREATE TYPE user_t AS OBJECT (
    user_id     NUMBER,
    name        VARCHAR2(100),
    email       VARCHAR2(150),
    join_date   DATE
) NOT FINAL;
/

CREATE TYPE student_t UNDER user_t (
    enrollment_no VARCHAR2(50),
    major         VARCHAR2(100)
);
/

CREATE TYPE teacher_t UNDER user_t (
    employee_id VARCHAR2(50),
    department  VARCHAR2(100)
);
/

CREATE TYPE book_t AS OBJECT (
    book_id      NUMBER,
    title        VARCHAR2(200),
    author       VARCHAR2(150),
    publish_year NUMBER,
    genre        VARCHAR2(100)
) NOT FINAL;
/

CREATE TYPE ebook_t UNDER book_t (
    file_size_mb NUMBER,
    format       VARCHAR2(50)
);
/

CREATE TYPE physicalbook_t UNDER book_t (
    shelf_location VARCHAR2(50)
);
/

CREATE TYPE subscription_t AS OBJECT (
    subscription_id NUMBER,
    start_date      DATE,
    end_date        DATE,
    plan_type       VARCHAR2(50),
    payment_status  VARCHAR2(50),
    user_ref        REF user_t
);
/

CREATE TYPE payment_t AS OBJECT (
    payment_id   NUMBER,
    amount       NUMBER(8,2),
    method       VARCHAR2(50),
    payment_date DATE,
    subscription_ref REF subscription_t
);
/

CREATE TYPE borrowing_t AS OBJECT (
    borrowing_id NUMBER,
    borrow_date  DATE,
    return_date  DATE,
    due_date     DATE,
    user_ref     REF user_t
);
/

-- Creating Object Tables
CREATE TABLE Users_obj OF user_t (
    CONSTRAINT pk_users PRIMARY KEY (user_id),
    CONSTRAINT uq_user_email UNIQUE (email)
);

CREATE TABLE Students_obj OF student_t (
    CONSTRAINT pk_students PRIMARY KEY (user_id),
    CONSTRAINT fk_students_user FOREIGN KEY (user_id)
        REFERENCES Users_obj(user_id)
);

CREATE TABLE Teachers_obj OF teacher_t (
    CONSTRAINT pk_teachers PRIMARY KEY (user_id),
    CONSTRAINT fk_teachers_user FOREIGN KEY (user_id)
        REFERENCES Users_obj(user_id)
);

CREATE TABLE Books_obj OF book_t (
    CONSTRAINT pk_books PRIMARY KEY (book_id)
);

CREATE TABLE EBooks_obj OF ebook_t (
    CONSTRAINT pk_ebooks PRIMARY KEY (book_id),
    CONSTRAINT fk_ebooks_book FOREIGN KEY (book_id)
        REFERENCES Books_obj(book_id)
);

CREATE TABLE PhysicalBooks_obj OF physicalbook_t (
    CONSTRAINT pk_physicalbooks PRIMARY KEY (book_id),
    CONSTRAINT fk_physicalbooks_book FOREIGN KEY (book_id)
        REFERENCES Books_obj(book_id)
);

CREATE TABLE Subscription_obj OF subscription_t (
    CONSTRAINT pk_subscription PRIMARY KEY (subscription_id),
    SCOPE FOR (user_ref) IS Users_obj
);

CREATE TABLE Payment_obj OF payment_t (
    CONSTRAINT pk_payment1 PRIMARY KEY (payment_id),
    CONSTRAINT chk_payment_method1 CHECK (method IN ('Credit Card', 'Bank Transfer')),
    SCOPE FOR (subscription_ref) IS Subscription_obj
);

CREATE TABLE Borrowing_obj OF borrowing_t (
    CONSTRAINT pk_borrowing PRIMARY KEY (borrowing_id),
    SCOPE FOR (user_ref) IS Users_obj 
);

-- Relationship table
CREATE TABLE Borrowing_Book_obj (
    borrowing_ref REF borrowing_t,
    book_ref      REF book_t
);

-- Insert Users
INSERT INTO Users_obj VALUES (
    student_t(1, 'Kaung Khant Soe Han', 'kaungkhant@gmail.com', DATE '2023-01-15', 'STU001', 'Computer Science')
);

INSERT INTO Users_obj VALUES (
    student_t(2, 'Kyaw Kyaw', 'kyawkyaw@gmail.com', DATE '2023-02-10', 'STU002', 'Information Technology')
);

INSERT INTO Users_obj VALUES (
    teacher_t(3, 'San Tun', 'santun@gmail.com', DATE '2023-03-05', 'EMP001', 'Computer Science')
);

INSERT INTO Users_obj VALUES (
    student_t(4, 'Aya', 'ayaaya@gmail.com', DATE '2023-03-20', 'STU003', 'Software Engineering')
);

INSERT INTO Users_obj VALUES (
    student_t(5, 'Kyal Sin', 'kyalsin@gmail.com', DATE '2023-04-02', 'STU004', 'Data Science')
);

INSERT INTO Users_obj VALUES (
    teacher_t(6, 'Zaw Moe', 'zawmoe@gmail.com', DATE '2023-04-15', 'EMP002', 'Information Systems')
);

INSERT INTO Users_obj VALUES (
    student_t(7, 'Yadanar', 'yadanar@gmail.com', DATE '2023-05-01', 'STU005', 'Cyber Security')
);

INSERT INTO Users_obj VALUES (
    student_t(8, 'Maung Kyaw', 'maungkyaw@gmail.com', DATE '2023-05-18', 'STU006', 'Artificial Intelligence')
);

INSERT INTO Users_obj VALUES (
    teacher_t(9, 'Soe Sandar', 'soesandar@gmail.com', DATE '2023-06-05', 'EMP003', 'Data Analytics')
);

INSERT INTO Users_obj VALUES (
    student_t(10, 'Aung Kaung', 'aungkaung@gmail.com', DATE '2023-06-22', 'STU007', 'Cloud Computing')
);

-- Insert Students
INSERT INTO Students_obj VALUES (
    student_t(1, 'Kaung Khant Soe Han', 'kaungkhant@gmail.com', DATE '2023-01-15', 'STU001', 'Computer Science')
);
INSERT INTO Students_obj VALUES (
    student_t(2, 'Kyaw Kyaw', 'kyawkyaw@gmail.com', DATE '2023-02-10', 'STU002', 'Information Technology')
);
INSERT INTO Students_obj VALUES (
    student_t(4, 'Aya', 'ayaaya@gmail.com', DATE '2023-03-20', 'STU003', 'Software Engineering')
);
INSERT INTO Students_obj VALUES (
    student_t(5, 'Kyal Sin', 'kyalsin@gmail.com', DATE '2023-04-02', 'STU004', 'Data Science')
);
INSERT INTO Students_obj VALUES (
    student_t(7, 'Yadanar', 'yadanar@gmail.com', DATE '2023-05-01', 'STU005', 'Cyber Security')
);
INSERT INTO Students_obj VALUES (
    student_t(8, 'Maung Kyaw', 'maungkyaw@gmail.com', DATE '2023-05-18', 'STU006', 'Artificial Intelligence')
);
INSERT INTO Students_obj VALUES (
    student_t(10, 'Aung Kaung', 'aungkaung@gmail.com', DATE '2023-06-22', 'STU007', 'Cloud Computing')
);

-- Insert Teachers
INSERT INTO Teachers_obj VALUES (
    teacher_t(3, 'San Tun', 'santun@gmail.com', DATE '2023-03-05', 'EMP001', 'Computer Science')
);
INSERT INTO Teachers_obj VALUES (
    teacher_t(6, 'Zaw Moe', 'zawmoe@gmail.com', DATE '2023-04-15', 'EMP002', 'Information Systems')
);
INSERT INTO Teachers_obj VALUES (
    teacher_t(9, 'Soe Sandar', 'soesandar@gmail.com', DATE '2023-06-05', 'EMP003', 'Data Analytics')
);

-- Insert Books
INSERT INTO Books_obj VALUES (book_t(1, 'Database Systems: The Complete Book', 'Hector Garcia-Molina', 2008, 'Education'));
INSERT INTO Books_obj VALUES (book_t(2, 'Clean Code', 'Robert C. Martin', 2008, 'Programming'));
INSERT INTO Books_obj VALUES (book_t(3, 'Introduction to Algorithms', 'Thomas H. Cormen', 2009, 'Education'));
INSERT INTO Books_obj VALUES (book_t(4, 'Artificial Intelligence: A Modern Approach', 'Stuart Russell', 2010, 'AI'));
INSERT INTO Books_obj VALUES (book_t(5, 'Design Patterns', 'Erich Gamma', 1994, 'Software Engineering'));
INSERT INTO Books_obj VALUES (book_t(6, 'The Pragmatic Programmer', 'Andrew Hunt', 1999, 'Programming'));
INSERT INTO Books_obj VALUES (book_t(7, 'Deep Learning', 'Ian Goodfellow', 2016, 'AI'));
INSERT INTO Books_obj VALUES (book_t(8, 'Data Science from Scratch', 'Joel Grus', 2015, 'Data Science'));
INSERT INTO Books_obj VALUES (book_t(9, 'Cybersecurity and Cyberwar', 'P.W. Singer', 2014, 'Cyber Security'));
INSERT INTO Books_obj VALUES (book_t(10, 'Eloquent JavaScript', 'Marijn Haverbeke', 2018, 'Programming'));

--Insert EBooks
INSERT INTO EBooks_obj VALUES (ebook_t(1, 'Database Systems: The Complete Book', 'Hector Garcia-Molina', 2008, 'Education', 25.5, 'PDF'));
INSERT INTO EBooks_obj VALUES (ebook_t(2, 'Clean Code', 'Robert C. Martin', 2008, 'Programming', 5.2, 'EPUB'));
INSERT INTO EBooks_obj VALUES (ebook_t(3, 'Introduction to Algorithms', 'Thomas H. Cormen', 2009, 'Education', 30.1, 'PDF'));
INSERT INTO EBooks_obj VALUES (ebook_t(4, 'Artificial Intelligence: A Modern Approach', 'Stuart Russell', 2010, 'AI', 12.4, 'MOBI'));
INSERT INTO EBooks_obj VALUES (ebook_t(5, 'Design Patterns', 'Erich Gamma', 1994, 'Software Engineering', 8.7, 'PDF'));

--Insert Physical Books
INSERT INTO PhysicalBooks_obj VALUES (physicalbook_t(6, 'The Pragmatic Programmer', 'Andrew Hunt', 1999, 'Programming', 'A1-12'));
INSERT INTO PhysicalBooks_obj VALUES (physicalbook_t(7, 'Deep Learning', 'Ian Goodfellow', 2016, 'AI', 'B2-05'));
INSERT INTO PhysicalBooks_obj VALUES (physicalbook_t(8, 'Data Science from Scratch', 'Joel Grus', 2015, 'Data Science', 'C3-21'));
INSERT INTO PhysicalBooks_obj VALUES (physicalbook_t(9, 'Cybersecurity and Cyberwar', 'P.W. Singer', 2014, 'Cyber Security', 'D4-07'));
INSERT INTO PhysicalBooks_obj VALUES (physicalbook_t(10, 'Eloquent JavaScript', 'Marijn Haverbeke', 2018, 'Programming', 'E5-14'));

-- Insert Subscription
INSERT INTO Subscription_obj
VALUES (subscription_t(1, DATE '2023-01-15', DATE '2023-07-15', 'Premium', 'Active',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 1)));
INSERT INTO Subscription_obj
VALUES (subscription_t(2, DATE '2023-02-10', DATE '2023-08-10', 'Standard', 'Expired',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 2)));
INSERT INTO Subscription_obj
VALUES (subscription_t(3, DATE '2023-03-05', DATE '2023-09-05', 'Basic', 'Active',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 3)));
INSERT INTO Subscription_obj
VALUES (subscription_t(4, DATE '2023-03-20', DATE '2023-09-20', 'Premium', 'Expired',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 4)));
INSERT INTO Subscription_obj
VALUES (subscription_t(5, DATE '2023-04-02', DATE '2023-10-02', 'Standard', 'Expired',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 5)));
INSERT INTO Subscription_obj
VALUES (subscription_t(6, DATE '2023-04-15', DATE '2023-10-15', 'Basic', 'Active',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 6)));
INSERT INTO Subscription_obj
VALUES (subscription_t(7, DATE '2023-05-01', DATE '2023-11-01', 'Premium', 'Active',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 7)));
INSERT INTO Subscription_obj
VALUES (subscription_t(8, DATE '2023-05-18', DATE '2023-11-18', 'Standard', 'Active',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 8)));
INSERT INTO Subscription_obj
VALUES (subscription_t(9, DATE '2023-06-05', DATE '2023-12-05', 'Basic', 'Active',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 9)));
INSERT INTO Subscription_obj
VALUES (subscription_t(10, DATE '2023-06-22', DATE '2023-12-22', 'Premium', 'Active',
                      (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 10)));

-- Insert Payment
INSERT INTO Payment_obj 
VALUES (payment_t(1, 20.00, 'Credit Card', DATE '2023-01-15',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 1)));
INSERT INTO Payment_obj 
VALUES (payment_t(2, 15.00, 'Bank Transfer', DATE '2023-02-10',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 2)));
INSERT INTO Payment_obj 
VALUES (payment_t(3, 10.00, 'Credit Card', DATE '2023-03-05',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 3)));
INSERT INTO Payment_obj 
VALUES (payment_t(4, 20.00, 'Credit Card', DATE '2023-03-20',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 4)));
INSERT INTO Payment_obj 
VALUES (payment_t(5, 15.00, 'Bank Transfer', DATE '2023-04-02',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 5)));
INSERT INTO Payment_obj 
VALUES (payment_t(6, 10.00, 'Credit Card', DATE '2023-04-15',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 6)));
INSERT INTO Payment_obj 
VALUES (payment_t(7, 20.00, 'Credit Card', DATE '2023-05-01',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 7)));
INSERT INTO Payment_obj 
VALUES (payment_t(8, 15.00, 'Bank Transfer', DATE '2023-05-18',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 8)));
INSERT INTO Payment_obj 
VALUES (payment_t(9, 10.00, 'Credit Card', DATE '2023-06-05',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 9)));
INSERT INTO Payment_obj 
VALUES (payment_t(10, 20.00, 'Bank Transfer', DATE '2023-06-22',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 10)));
INSERT INTO Payment_obj 
VALUES (payment_t(11, 20.00, 'Credit Card', DATE '2023-11-01',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 11)));
INSERT INTO Payment_obj 
VALUES (payment_t(12, 25.00, 'Credit Card', DATE '2025-09-16',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 1)));
INSERT INTO Payment_obj 
VALUES (payment_t(13, 15.00, 'Bank Transfer', DATE '2025-08-27',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 2)));
INSERT INTO Payment_obj 
VALUES (payment_t(14, 40.00, 'Credit Card', DATE '2025-07-03',
    (SELECT REF(s) FROM Subscription_obj s WHERE s.subscription_id = 3)));

-- Insert Borrowings
INSERT INTO Borrowing_obj 
VALUES (borrowing_t(1, DATE '2023-07-01', DATE '2023-07-15', DATE '2023-07-15',
    (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 1)));
INSERT INTO Borrowing_obj 
VALUES (borrowing_t(2, DATE '2023-07-05', DATE '2023-07-20', DATE '2023-07-20',
    (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 2)));
INSERT INTO Borrowing_obj 
VALUES (borrowing_t(3, DATE '2023-07-10', DATE '2023-07-25', DATE '2023-07-25',
    (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 4)));
INSERT INTO Borrowing_obj 
VALUES (borrowing_t(4, DATE '2023-08-01', DATE '2023-08-16', DATE '2023-08-16',
    (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 5)));
INSERT INTO Borrowing_obj 
VALUES (borrowing_t(5, DATE '2023-08-03', DATE '2023-08-18', DATE '2023-08-18',
    (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 7)));

-- Link Borrowings to Books
INSERT INTO Borrowing_Book_obj VALUES (
    (SELECT REF(b) FROM Borrowing_obj b WHERE b.borrowing_id = 1),
    (SELECT REF(bk) FROM Books_obj bk WHERE bk.book_id = 2)
);
INSERT INTO Borrowing_Book_obj VALUES (
    (SELECT REF(b) FROM Borrowing_obj b WHERE b.borrowing_id = 1),
    (SELECT REF(bk) FROM Books_obj bk WHERE bk.book_id = 6)
);

INSERT INTO Borrowing_Book_obj VALUES (
    (SELECT REF(b) FROM Borrowing_obj b WHERE b.borrowing_id = 2),
    (SELECT REF(bk) FROM Books_obj bk WHERE bk.book_id = 3)
);

INSERT INTO Borrowing_Book_obj VALUES (
    (SELECT REF(b) FROM Borrowing_obj b WHERE b.borrowing_id = 3),
    (SELECT REF(bk) FROM Books_obj bk WHERE bk.book_id = 8)
);
INSERT INTO Borrowing_Book_obj VALUES (
    (SELECT REF(b) FROM Borrowing_obj b WHERE b.borrowing_id = 3),
    (SELECT REF(bk) FROM Books_obj bk WHERE bk.book_id = 9)
);

INSERT INTO Borrowing_Book_obj VALUES (
    (SELECT REF(b) FROM Borrowing_obj b WHERE b.borrowing_id = 4),
    (SELECT REF(bk) FROM Books_obj bk WHERE bk.book_id = 1)
);

INSERT INTO Borrowing_Book_obj VALUES (
    (SELECT REF(b) FROM Borrowing_obj b WHERE b.borrowing_id = 5),
    (SELECT REF(bk) FROM Books_obj bk WHERE bk.book_id = 7)
);

-- nested table
CREATE OR REPLACE TYPE payment_ntt AS TABLE OF payment_t;
/

CREATE TABLE Subscription_Payments (
  subscription_ref REF subscription_t,
  payments payment_ntt
) NESTED TABLE payments STORE AS subscription_payments_ntt;
/

INSERT INTO Subscription_Payments
SELECT 
  REF(s),
  CAST(
    MULTISET(
      SELECT VALUE(p)
      FROM Payment_obj p
      WHERE DEREF(p.subscription_ref).subscription_id = s.subscription_id
    ) AS payment_ntt
  )
FROM Subscription_obj s;

SELECT 
  DEREF(sp.subscription_ref).subscription_id AS sub_id,
  p.payment_id,
  p.amount,
  p.method,
  p.payment_date
FROM Subscription_Payments sp,
     TABLE(sp.payments) p
ORDER BY sub_id, p.payment_id;


-- trigger 1
CREATE OR REPLACE TRIGGER trg_borrowing_default_due
BEFORE INSERT ON Borrowing_obj
FOR EACH ROW
BEGIN
  IF :NEW.due_date IS NULL THEN
    :NEW.due_date := NVL(:NEW.borrow_date, TRUNC(SYSDATE)) + 14;
  END IF;
END;
/

-- Trigger 1 test
INSERT INTO Borrowing_obj (borrowing_id, borrow_date, due_date, user_ref)
VALUES (
  101,
  DATE '2023-09-29',
  NULL,
  (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 10)
);

SELECT borrowing_id, borrow_date, due_date, DEREF(user_ref).name AS user_name
FROM Borrowing_obj
WHERE borrowing_id = 101;

-- trigger 2
CREATE OR REPLACE TRIGGER trg_borrowing_user_check_subscription
BEFORE INSERT ON Borrowing_obj
FOR EACH ROW
DECLARE
  v_cnt INTEGER;
  v_borrow_date DATE;
BEGIN
  -- get borrow_date from borrowing ref
  v_borrow_date := :NEW.borrow_date;

  SELECT COUNT(*) INTO v_cnt
  FROM Subscription_obj s
  WHERE s.user_ref = :NEW.user_ref
    AND s.end_date >= v_borrow_date;

  IF v_cnt = 0 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Borrowing denied: user has no active subscription on borrow date.');
  END IF;
END;
/

-- Trigger 2 test
INSERT INTO Users_obj
VALUES (
  student_t(999, 'Test User', 'testuser@example.com', DATE '2025-09-29', 'STU999', 'Test Major')
);
INSERT INTO Borrowing_obj (borrowing_id, borrow_date, due_date, user_ref)
VALUES (
  200,
  DATE '2025-09-29',
  NULL,
  (SELECT REF(u) FROM Users_obj u WHERE u.user_id = 999)
);

-- Subscription total function
CREATE OR REPLACE FUNCTION subscription_total (p_sub_id IN NUMBER) RETURN NUMBER IS
  v_sum NUMBER := 0;
BEGIN
  SELECT NVL(SUM(p.amount),0)
  INTO v_sum
  FROM Payment_obj p
  WHERE DEREF(p.subscription_ref).subscription_id = p_sub_id;

  RETURN v_sum;
END;
/

SELECT subscription_total(1) FROM DUAL;

-- Get user borrowings preocedure
CREATE OR REPLACE PROCEDURE get_user_borrowings (p_user_id IN NUMBER) IS
BEGIN
  FOR r IN (
    SELECT b.borrowing_id,
           b.borrow_date,
           b.due_date
    FROM Borrowing_obj b
    WHERE DEREF(b.user_ref).user_id = p_user_id
    ORDER BY b.borrow_date DESC
  ) LOOP
    DBMS_OUTPUT.PUT_LINE(
      'Borrowing ID: ' || r.borrowing_id ||
      ' Borrowed: ' || TO_CHAR(r.borrow_date, 'YYYY-MM-DD') ||
      ' Due: ' || TO_CHAR(r.due_date, 'YYYY-MM-DD')
    );
  END LOOP;
END;
/

SET SERVEROUTPUT ON
BEGIN
  get_user_borrowings(1);
END;
/
