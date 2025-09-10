/*
Assignment 1: Database Setup and Basic Operations
Objective: Set up the database structure for the university course management system and practice basic SQL operations.

Database Setup:

Create a database named University.

Create the following tables with appropriate data types, constraints and keys:

Users (UserId INT PRIMARY KEY, UserName VARCHAR(64) NOT NULL, FirstName VARCHAR(64) NOT NULL, 
LastName VARCHAR(64) NOT NULL, EmailAddress VARCHAR(128) NOT NULL, PhoneNumber VARCHAR(16) NOT NULL, Role VARCHAR(32) NOT NULL)

Courses (CourseId INT PRIMARY KEY, CourseName VARCHAR(100) NOT NULL,
TeacherId INT NULL, StartDate DateTime NOT NULL, EndDate DateTime NOT NULL, SyllabusId NULL)

Assignments (AssignmentId INT PRIMARY KEY, CourseId INT NOT NULL, AssignmentTitle VARCHAR(128) NOT NULL,
Description TEXT NULL, Weight float NOT NULL, MaxGrade INT NOT NULL, DueDate DATE NOT NULL)

Comments(CommentId INT PRIMARY KEY, AssignmentId INT NOT NULL, 
CreatedByUserId not null, CreatedDate DATE TIME NOT NULL, CommentContent TEXT NULL)

Grades (GradeId INT PRIMARY KEY, AssignmentId INT NOT NULL, StudentId INT NOT NULL, Grade INT NULL)

Syllabus (SyllabusId INT PRIMARY KEY, Description TEXT NULL)

An email address must be unique in the user table.
Requirements:
*/

--CREAT DATABASE
CREATE DATABASE University ;

-- CREATE TABLE Assignments
CREATE TABLE Assignments (
AssignmentId INT PRIMARY KEY ,
CourseId INT NOT NULL,
AssignmentTitle VARCHAR(128) NOT NULL,
Description VARCHAR(MAX) NULL,
Weight float NOT NULL,
MaxGrade INT NOT NULL,
DueDate DATE NOT NULL
)

-- CREATE TABLE Comments
CREATE TABLE Comments (
CommentId INT PRIMARY KEY,
AssignmentId INT NOT NULL, 
CreatedByUserId INT NOT NULL,
CreatedDate DATETIME NOT NULL,
CommentContent TEXT NULL
)

-- CREATE TABLE Grades
CREATE TABLE Grades (
GradeId INT PRIMARY KEY,
AssignmentId INT NOT NULL,
StudentId INT NOT NULL,
Grade INT NULL
)

-- CREATE TABLE Syllabus
CREATE TABLE Syllabus (
SyllabusId INT PRIMARY KEY,
Description VARCHAR(MAX) NULL
)


-- 1. Write SQL statements to INSERT data for all the interns into the user table with Role ‘Student’.
INSERT INTO Users (UserId,UserName,FirstName,LastName,EmailAddress,PhoneNumber,Role)
VALUES 
(1, 'abuAusama', 'AlaaEddin', 'Yahia', 'alaaddin1@gmail.com', '222221', 'Student'),
(2, 'mohammad22', 'Mohammad', 'Ali', 'mohammad22@gmail.com', '222222', 'Student'),
(3, 'sara01', 'Sara', 'Khaled', 'sara01@gmail.com', '222223', 'Student'),
(4, 'ahmad_k', 'Ahmad', 'Karim', 'ahmadk@gmail.com', '222224', 'Student'),
(5, 'leen_99', 'Leen', 'Omar', 'leen99@gmail.com', '222225', 'Student'),
(6, 'firas88', 'Firas', 'Hassan', 'firas88@gmail.com', '222226', 'Student'),
(7, 'rana77', 'Rana', 'Samir', 'rana77@gmail.com', '222227', 'Student'),
(8, 'yousef55', 'Yousef', 'Nabil', 'yousef55@gmail.com', '222228', 'Student'),
(9, 'dina66', 'Dina', 'Mousa', 'dina66@gmail.com', '222229', 'Student'),
(10, 'huda33', 'Huda', 'Salem', 'huda33@gmail.com', '222230', 'Student');
SELECT* FROM Users

-- 2.Write SQL statements to INSERT data for Sami, Feryal into the user table with Role ‘Teacher’.
INSERT INTO Users (UserId,UserName,FirstName,LastName,EmailAddress,PhoneNumber,Role)
VALUES
(11, 'Sami123', 'Sami', 'hijazi','sami@gmail.com', '222231', 'Teacher'),
(12, 'Feryal33', 'Feryal', 'tulaimat', 'feryal33@gmail.com', '222232', 'Teacher')
SELECT* FROM Users

-- 3. Write SQL statements to INSERT data for SQL, C#, Entity Framework, Web API and React Courses.
INSERT INTO Courses (CourseId, CourseName, TeacherId, StartDate, EndDate, SyllabusId)
VALUES
(1, 'SQL', 11, '2025-02-01', '2025-03-01', 1),
(2, 'C#', 11, '2025-03-05', '2025-04-05', 2),
(3, 'Entity Framework', 12, '2025-04-10', '2025-05-10', 3),
(4, 'Web API', 11, '2025-05-15', '2025-06-15', 4),
(5, 'React', 12, '2025-06-20', '2025-07-20', 5);
SELECT* FROM Courses

-- 4.Write SQL Statements to INSERT at least 5 Assignments for each Course with random due dates (past & future).

-- Assignments for SQL (CourseId = 1)
INSERT INTO Assignments (AssignmentId, CourseId, AssignmentTitle, Description, Weight, MaxGrade, DueDate)
VALUES
(101, 1, 'SQL Basics Quiz', 'Covers SELECT, WHERE, and ORDER BY', 0.1, 100, '2025-01-15'),
(102, 1, 'Joins Practice', 'Exercises on INNER and OUTER JOIN', 0.2, 100, '2025-03-01'),
(103, 1, 'Normalization Task', 'Design a normalized schema', 0.2, 100, '2024-12-20'),
(104, 1, 'Stored Procedures', 'Write basic procedures', 0.25, 100, '2025-02-10'),
(105, 1, 'Final SQL Project', 'Build a small database system', 0.25, 100, '2025-04-01');

-- Assignments for C# (CourseId = 2)
INSERT INTO Assignments (AssignmentId, CourseId, AssignmentTitle, Description, Weight, MaxGrade, DueDate)
VALUES
(201, 2, 'C# Basics Quiz', 'Covers variables and operators', 0.1, 100, '2025-01-20'),
(202, 2, 'OOP Assignment', 'Implement classes and inheritance', 0.2, 100, '2025-03-05'),
(203, 2, 'Collections Task', 'Practice with Lists and Dictionaries', 0.15, 100, '2024-11-25'),
(204, 2, 'LINQ Queries', 'Write LINQ queries for data', 0.25, 100, '2025-02-18'),
(205, 2, 'Final C# Project', 'Build a console app', 0.3, 100, '2025-04-10');

-- Assignments for Entity Framework (CourseId = 3)
INSERT INTO Assignments (AssignmentId, CourseId, AssignmentTitle, Description, Weight, MaxGrade, DueDate)
VALUES
(301, 3, 'Intro to EF', 'Setup DbContext and models', 0.1, 100, '2025-01-25'),
(302, 3, 'Migrations Task', 'Create and apply migrations', 0.2, 100, '2025-02-28'),
(303, 3, 'Relationships', 'Implement 1-to-many and many-to-many', 0.25, 100, '2024-12-15'),
(304, 3, 'LINQ with EF', 'Use LINQ queries with EF', 0.2, 100, '2025-03-15'),
(305, 3, 'Final EF Project', 'Build a database-first app', 0.25, 100, '2025-04-20');

-- Assignments for Web API (CourseId = 4)
INSERT INTO Assignments (AssignmentId, CourseId, AssignmentTitle, Description, Weight, MaxGrade, DueDate)
VALUES
(401, 4, 'API Basics Quiz', 'Covers REST concepts', 0.1, 100, '2025-01-30'),
(402, 4, 'Controllers Task', 'Implement API controllers', 0.2, 100, '2025-02-20'),
(403, 4, 'Routing Assignment', 'Work with attribute routing', 0.2, 100, '2024-11-30'),
(404, 4, 'JWT Authentication', 'Secure API with JWT', 0.25, 100, '2025-03-10'),
(405, 4, 'Final API Project', 'Develop a CRUD Web API', 0.25, 100, '2025-04-25');

-- Assignments for React (CourseId = 5)
INSERT INTO Assignments (AssignmentId, CourseId, AssignmentTitle, Description, Weight, MaxGrade, DueDate)
VALUES
(501, 5, 'React Basics Quiz', 'Covers JSX and components', 0.1, 100, '2025-02-02'),
(502, 5, 'Props and State Task', 'Practice with props and useState', 0.2, 100, '2025-02-22'),
(503, 5, 'Hooks Assignment', 'Use useEffect and custom hooks', 0.2, 100, '2024-12-10'),
(504, 5, 'Routing Task', 'Implement React Router', 0.25, 100, '2025-03-18'),
(505, 5, 'Final React Project', 'Build a full SPA', 0.25, 100, '2025-04-30');
SELECT* FROM Assignments

-- 5.Write SQL Statements to INSERT at least 10 comments for random assignments.
INSERT INTO Comments(CommentId ,AssignmentId , CreatedByUserId ,CreatedDate ,CommentContent)
VALUES
(1, 101, 1, '2025-01-16', 'This assignment was clear and easy.'),
(2, 102, 2, '2025-02-25', 'Had some trouble with the JOIN queries.'),
(3, 103, 3, '2024-12-22', 'Normalization part was confusing.'),
(4, 104, 4, '2025-02-12', 'Stored procedures are very useful!'),
(5, 105, 5, '2025-04-02', 'The final project was challenging but fun.'),
(6, 201, 6, '2025-01-21', 'C# basics quiz was straightforward.'),
(7, 202, 7, '2025-03-06', 'Inheritance took me some time to understand.'),
(8, 303, 8, '2024-12-16', 'The relationships assignment was tricky.'),
(9, 404, 9, '2025-03-11', 'JWT authentication was hard at first.'),
(10, 505, 10, '2025-05-01', 'Really enjoyed building the final React project!');
SELECT* FROM Comments

-- 6.Write SQL Statement to INSERT random grades for all students for every assignment.
INSERT INTO Grades (GradeId, AssignmentId, StudentId, Grade)
VALUES
-- Grades for Assignment 101 (SQL Basics Quiz)
(1, 101, 1, 85),
(2, 101, 2, 90),
(3, 101, 3, 78),
(4, 101, 4, 92),
(5, 101, 5, 66),
(6, 101, 6, 74),
(7, 101, 7, 88),
(8, 101, 8, 95),
(9, 101, 9, 81),
(10, 101, 10, 69),
-- Grades for Assignment 102 (Joins Practice)
(11, 102, 1, 72),
(12, 102, 2, 85),
(13, 102, 3, 91),
(14, 102, 4, 64),
(15, 102, 5, 87),
(16, 102, 6, 76),
(17, 102, 7, 93),
(18, 102, 8, 55),
(19, 102, 9, 80),
(20, 102, 10, 97);
SELECT* FROM Grades

--7.Write SQL Statement to INSERT Syllabus for each Course.
INSERT INTO Syllabus (SyllabusId, Description)
VALUES
(1, 'SQL: Covers database fundamentals, SELECT queries, joins, normalization, stored procedures, and indexing.'),
(2, 'C#: Introduction to C#, OOP concepts, classes, inheritance, collections, and LINQ.'),
(3, 'Entity Framework: DbContext setup, Code First & Database First, migrations, relationships, and LINQ integration.'),
(4, 'Web API: RESTful principles, API controllers, routing, CRUD operations, JWT authentication, and testing.'),
(5, 'React: Components, JSX, props and state, hooks, routing, state management, and building a SPA.');
SELECT* FROM Syllabus

--8.Write a SELECT query to list all courses.
SELECT * FROM courses

--9.Write a SELECT query to find all assignments for a specific course.
SELECT * FROM Assignments WHERE CourseId = 3;

-- 10.Write a SELECT query to find all students (users with the role 'Student').
SELECT * FROM Users WHERE Role='student'

-- 11.Write an UPDATE statement to change a student's role.
UPDATE Users 
SET FirstName = 'kaled'
WHERE UserId=2
SELECT * FROM Users WHERE Role='student'

-- 12.Write a DELETE statement to remove a specific comment.
DELETE Comments WHERE CommentId=2
SELECT * FROM Comments 


--13.Write a query to list all students along with their grades for a specific course.
SELECT u.UserId,u. FirstName, u.LastName, a.AssignmentTitle, g.Grade
FROM Users u JOIN Grades g ON u.UserId = g.StudentId
JOIN Assignments a ON g.AssignmentId = a.AssignmentId
JOIN Courses c ON a.CourseId = c.CourseId
WHERE c.CourseName = 'React'
ORDER BY u.UserId, a.AssignmentId;

--14.Write a query to calculate the average grade for each course.//Problem//
SELECT 
    c.CourseId,
    c.CourseName,
    AVG(CAST(g.Grade AS FLOAT)) AS AverageGrade
FROM Courses c
JOIN Assignments a ON c.CourseId = a.CourseId
JOIN Grades g ON a.AssignmentId = g.AssignmentId
GROUP BY c.CourseId, c.CourseName
ORDER BY c.CourseId;



-- 15.Write a query to list all courses with their respective syllabuses.
SELECT c.CourseName , s.Description FROM Courses c JOIN Syllabus s 
ON c.SyllabusId = s.SyllabusId


SELECT* FROM Courses
SELECT* FROM Comments
SELECT* FROM Assignments


-- 16.Write a query to find all comments for a specific course.
SELECT c.CourseId, c.CourseName, cm.CommentContent
FROM Comments cm
JOIN Assignments a ON cm.AssignmentId = a.AssignmentId
JOIN Courses c ON a.CourseId = c.CourseId
WHERE c.CourseName = 'React'

-- 17. Create a stored procedure to add a new student.
CREATE PROCEDURE AddNewStudent
	@UserName VARCHAR(64),
    @FirstName VARCHAR(64),
    @LastName VARCHAR(64),
    @EmailAddress VARCHAR(128),
    @PhoneNumber VARCHAR(16)
AS
BEGIN
  INSERT INTO Users (UserName, FirstName, LastName, EmailAddress, PhoneNumber, Role)
  VALUES (@UserName, @FirstName, @LastName, @EmailAddress, @PhoneNumber, 'Student');
END

-- 18.Create a stored procedure to add a new Assignment. Make sure the course assignments weights don’t go above 100.
CREATE PROCEDURE AddNewAssignment
	@AssignmentId INT,
    @CourseId INT ,
    @AssignmentTitle VARCHAR(128),
    @Description VARCHAR(MAX) ,
    @Weight float ,
    @MaxGrade INT ,
    @DueDate DATE
AS
BEGIN
  INSERT INTO Assignments (AssignmentId ,CourseId  ,AssignmentTitle ,Description ,Weight  , MaxGrade , DueDate )
  VALUES (@AssignmentId ,@CourseId  ,@AssignmentTitle ,@Description ,@Weight  , @MaxGrade , @DueDate );
END

-- 19.Calculate function to calculate the Student Grade in a Course. Return ‘A', 'B’, etc…
CREATE FUNCTION dbo.CalculateStudentGrade (@Grade FLOAT)
RETURNS CHAR(2)
AS
BEGIN
    DECLARE @LetterGrade CHAR(2)
    IF @Grade >= 90
        SET @LetterGrade = 'A'
    ELSE IF @Grade >= 80
        SET @LetterGrade = 'B'
    ELSE IF @Grade >= 70
        SET @LetterGrade = 'C'
    ELSE IF @Grade >= 60
        SET @LetterGrade = 'D'
    ELSE
        SET @LetterGrade = 'F'
    RETURN @LetterGrade
END
SELECT dbo.CalculateStudentGrade(65) AS Grade

-- 20.Create a function to calculate the GPA of a student.
CREATE FUNCTION dbo.CalculateStudentGPA ( @StudentId INT )
RETURNS DECIMAL(4,2)
AS
BEGIN
    DECLARE @GPA DECIMAL(4,2);
    ;WITH CourseGrades AS
    (
        SELECT 
            a.CourseId,
            (SUM(g.Grade) * 100.0 / SUM(a.MaxGrade)) AS Percentage
        FROM Grades g
        JOIN Assignments a ON g.AssignmentId = a.AssignmentId
        WHERE g.StudentId = @StudentId
        GROUP BY a.CourseId
    )
    SELECT @GPA = AVG(
        CASE 
            WHEN Percentage >= 90 THEN 4.0
            WHEN Percentage >= 80 THEN 3.0
            WHEN Percentage >= 70 THEN 2.0
            WHEN Percentage >= 60 THEN 1.0
            ELSE 0.0
        END
    )
    FROM CourseGrades;

    RETURN @GPA;
END;
SELECT dbo.CalculateStudentGPA(3) AS StudentGPA;
