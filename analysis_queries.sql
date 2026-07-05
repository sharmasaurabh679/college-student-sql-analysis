-- =====================================================
-- COLLEGE STUDENT ELIGIBILITY ANALYSIS
-- BASIC SQL PROJECT - VERSION 1
-- =====================================================


-- Question 1:
-- Find the names and subjects of students
-- whose roll number is between 7 and 18
-- and whose subject is B-Tech, BBA, or Pharma.

SELECT name, subject
FROM student
WHERE
    id BETWEEN 7 AND 18
    AND subject IN ('B-Tech', 'BBA', 'Pharma');


-- Question 2:
-- Find only the names of students whose exact roll numbers
-- are 2, 5, 8, 13, 18, or 24
-- and whose subject is B-Tech or Pharma.

SELECT name
FROM student
WHERE
    id IN (2, 5, 8, 13, 18, 24)
    AND subject IN ('B-Tech', 'Pharma');


-- Question 3:
-- Find the names and subjects of students
-- whose roll number is between 10 and 20.

SELECT name, subject
FROM student
WHERE id BETWEEN 10 AND 20;


-- Question 4:
-- Find only the names of students
-- whose subject is BBA, MBA, or MCA.

SELECT name
FROM student
WHERE subject IN ('BBA', 'MBA', 'MCA');


-- Question 5:
-- Find the names and subjects of B-Tech students
-- whose roll number is between 1 and 8
-- or between 18 and 24.

SELECT name, subject
FROM student
WHERE
    subject = 'B-Tech'
    AND (
        id BETWEEN 1 AND 8
        OR id BETWEEN 18 AND 24
    );


-- Question 6:
-- Find only the names of students satisfying either rule:
-- students with roll numbers between 5 and 16
-- whose subject is BBA or Pharma,
-- OR students with roll numbers between 17 and 25
-- whose subject is B-Tech or MBA.

SELECT name
FROM student
WHERE
    (
        id BETWEEN 5 AND 16
        AND subject IN ('BBA', 'Pharma')
    )
    OR
    (
        id BETWEEN 17 AND 25
        AND subject IN ('B-Tech', 'MBA')
    );


-- Question 7:
-- Find the names and subjects of students
-- whose exact roll number is 3, 9, 15, or 21
-- and whose subject is MBA.

SELECT name, subject
FROM student
WHERE
    id IN (3, 9, 15, 21)
    AND subject = 'MBA';


-- Question 8:
-- Find only the names of students
-- whose exact roll number is 5, 6, 11, 17, or 23
-- and whose subject is Pharma.

SELECT name
FROM student
WHERE
    id IN (5, 6, 11, 17, 23)
    AND subject = 'Pharma';


-- Question 9:
-- Find the names and subjects of students satisfying either rule:
-- students with roll numbers between 7 and 18
-- whose subject is B-Tech, BBA, or Pharma,
-- OR students whose exact roll number is 20, 21, 23, or 26
-- and whose subject is MBA or MCA.

SELECT name, subject
FROM student
WHERE
    (
        id BETWEEN 7 AND 18
        AND subject IN ('B-Tech', 'BBA', 'Pharma')
    )
    OR
    (
        id IN (20, 21, 23, 26)
        AND subject IN ('MBA', 'MCA')
    );


-- Question 10:
-- Find only the names of BBA students
-- whose roll number is between 4 and 13
-- or between 19 and 25.

SELECT name
FROM student
WHERE
    subject = 'BBA'
    AND (
        id BETWEEN 4 AND 13
        OR id BETWEEN 19 AND 25
    );


-- Question 11:
-- Find the names and subjects of students
-- whose subject is B-Tech or BBA
-- and whose roll number is between 1 and 8
-- or between 13 and 19.

SELECT name, subject
FROM student
WHERE
    subject IN ('B-Tech', 'BBA')
    AND (
        id BETWEEN 1 AND 8
        OR id BETWEEN 13 AND 19
    );


-- Question 12:
-- Find only the names of students satisfying any rule:
-- B-Tech students whose exact roll number is
-- 1, 2, 8, 12, 18, or 24,
-- OR Pharma students whose exact roll number is
-- 5, 6, 11, 17, or 23,
-- OR MBA or MCA students whose roll number
-- is between 9 and 21.

SELECT name
FROM student
WHERE
    (
        subject = 'B-Tech'
        AND id IN (1, 2, 8, 12, 18, 24)
    )
    OR
    (
        subject = 'Pharma'
        AND id IN (5, 6, 11, 17, 23)
    )
    OR
    (
        subject IN ('MBA', 'MCA')
        AND id BETWEEN 9 AND 21
    );


-- Question 13:
-- Find the names and subjects of students satisfying either rule:
-- students with roll numbers between 8 and 18
-- whose subject is B-Tech, BBA, or Pharma,
-- OR students with roll numbers between 19 and 26
-- whose subject is MBA or MCA.

SELECT name, subject
FROM student
WHERE
    (
        id BETWEEN 8 AND 18
        AND subject IN ('B-Tech', 'BBA', 'Pharma')
    )
    OR
    (
        id BETWEEN 19 AND 26
        AND subject IN ('MBA', 'MCA')
    );


-- Question 14:
-- Find only the names of students satisfying any rule:
-- B-Tech students whose roll number is between 1 and 8
-- or between 18 and 24,
-- OR BBA students whose roll number is between 4 and 13
-- or between 19 and 25,
-- OR Pharma students whose exact roll number is
-- 5, 6, 11, 17, or 23.

SELECT name
FROM student
WHERE
    (
        subject = 'B-Tech'
        AND (
            id BETWEEN 1 AND 8
            OR id BETWEEN 18 AND 24
        )
    )
    OR
    (
        subject = 'BBA'
        AND (
            id BETWEEN 4 AND 13
            OR id BETWEEN 19 AND 25
        )
    )
    OR
    (
        subject = 'Pharma'
        AND id IN (5, 6, 11, 17, 23)
    );


-- Question 15 - FINAL BUSINESS LOGIC CHALLENGE:
-- Find the names and subjects of students satisfying any rule:
--
-- B-Tech students qualify only when their exact roll number is
-- 1, 2, 8, 12, 18, or 24.
--
-- BBA students qualify when their roll number is between
-- 4 and 13 or between 19 and 25.
--
-- Pharma students qualify only when their exact roll number is
-- 5, 6, 11, 17, or 23.
--
-- MBA students qualify when their roll number is between 9 and 21.
--
-- MCA students qualify when their roll number is between
-- 14 and 20 or between 24 and 26.

SELECT name, subject
FROM student
WHERE
    (
        subject = 'B-Tech'
        AND id IN (1, 2, 8, 12, 18, 24)
    )
    OR
    (
        subject = 'BBA'
        AND (
            id BETWEEN 4 AND 13
            OR id BETWEEN 19 AND 25
        )
    )
    OR
    (
        subject = 'Pharma'
        AND id IN (5, 6, 11, 17, 23)
    )
    OR
    (
        subject = 'MBA'
        AND id BETWEEN 9 AND 21
    )
    OR
    (
        subject = 'MCA'
        AND (
            id BETWEEN 14 AND 20
            OR id BETWEEN 24 AND 26
        )
    );