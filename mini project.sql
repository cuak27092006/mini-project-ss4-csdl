DROP DATABASE OnlineLearning; 
CREATE DATABASE OnlineLearning; 
USE OnlineLearning; 

CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT, 
    FullName VARCHAR(100) NOT NULL, 
    BirthDate DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL 
);

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL, 
    Email VARCHAR(100) UNIQUE NOT NULL 
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL, 
    Description TEXT, 
    TotalSessions INT CHECK (TotalSessions > 0),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID) 
);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT, 
    StudentID INT, 
    CourseID INT, 
    EnrollDate DATE, 
    UNIQUE (StudentID, CourseID), 
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID), 
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID) 
);

CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT, 
    StudentID INT, 
    CourseID INT, 
    MidScore FLOAT CHECK (MidScore BETWEEN 0 AND 10),
    FinalScore FLOAT CHECK (FinalScore BETWEEN 0 AND 10), 
    UNIQUE (StudentID, CourseID), 
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID) 
);

INSERT INTO Student (FullName, BirthDate, Email) VALUES
('Nguyễn Văn A', '2000-01-01', 'a@gmail.com'), 
('Trần Thị B', '2001-02-02', 'b@gmail.com'),
('Lê Văn C', '2000-03-03', 'c@gmail.com'),
('Phạm Văn D', '2002-04-04', 'd@gmail.com'),
('Hoàng Văn E', '2001-05-05', 'e@gmail.com');

INSERT INTO Instructor (FullName, Email) VALUES
('Thầy A', 'tA@gmail.com'), 
('Thầy B', 'tB@gmail.com'),
('Thầy C', 'tC@gmail.com'),
('Thầy D', 'tD@gmail.com'),
('Thầy E', 'tE@gmail.com');

INSERT INTO Course (CourseName, Description, TotalSessions, InstructorID) VALUES
('SQL Cơ bản', 'Học SQL', 20, 1), 
('Java', 'Lập trình Java', 25, 2),
('Web', 'HTML CSS JS', 30, 3),
('Python', 'Python cơ bản', 15, 4),
('AI', 'Trí tuệ nhân tạo', 40, 5);

INSERT INTO Enrollment (StudentID, CourseID, EnrollDate) VALUES
(1,1,'2025-01-01'),
(2,2,'2025-01-02'),
(3,3,'2025-01-03'),
(4,4,'2025-01-04'),
(5,5,'2025-01-05');

INSERT INTO Result (StudentID, CourseID, MidScore, FinalScore) VALUES
(1,1,8,9), 
(2,2,7,8),
(3,3,6,7),
(4,4,9,9),
(5,5,5,6);

UPDATE Student
SET Email = 'newemail@gmail.com' 
WHERE StudentID = 1;

UPDATE Course
SET Description = 'SQL nâng cao' 
WHERE CourseID = 1;

UPDATE Result
SET FinalScore = 10 
WHERE StudentID = 1 AND CourseID = 1;

DELETE FROM Result
WHERE StudentID = 5 AND CourseID = 5; 

DELETE FROM Enrollment
WHERE EnrollmentID = 5; 

SELECT * FROM Student; 
SELECT * FROM Instructor; 
SELECT * FROM Course; 
SELECT * FROM Enrollment; 
SELECT * FROM Result; 