USE Academy;
GO

DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS Groups;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Faculties;
GO

CREATE TABLE Faculties (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name != ''),
    Dean NVARCHAR(MAX) NOT NULL CHECK (Dean != '')
);

CREATE TABLE Departments (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Financing MONEY NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name != '')
);

CREATE TABLE Groups (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(10) NOT NULL UNIQUE CHECK (Name != ''),
    Rating INT NOT NULL CHECK (Rating >= 0 AND Rating <= 5),
    Year INT NOT NULL CHECK (Year >= 1 AND Year <= 5)
);

CREATE TABLE Teachers (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    EmploymentDate DATE NOT NULL CHECK (EmploymentDate >= '1990-01-01'),
    Name NVARCHAR(MAX) NOT NULL CHECK (Name != ''),
    Premium MONEY NOT NULL DEFAULT 0 CHECK (Premium >= 0),
    Salary MONEY NOT NULL CHECK (Salary > 0),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname != ''),
    IsAssistant BIT NOT NULL DEFAULT 0,
    IsProfessor BIT NOT NULL DEFAULT 0,
    Position NVARCHAR(50) NOT NULL
);

INSERT INTO Faculties (Name, Dean) VALUES
('Computer Science', 'Dr. Anderson'),
('Mathematics', 'Dr. Peterson'),
('Physics', 'Dr. Thompson'),
('Economics', 'Dr. Martinez'),
('Engineering', 'Dr. Robinson');

INSERT INTO Departments (Name, Financing) VALUES
('Software Development', 50000),
('Applied Mathematics', 10000),
('Theoretical Physics', 30000),
('Microeconomics', 8000),
('Mechanical Engineering', 55000),
('Database Systems', 15000),
('Artificial Intelligence', 45000);

INSERT INTO Groups (Name, Rating, Year) VALUES
('CS-101', 5, 1),
('CS-201', 4, 2),
('MA-101', 5, 1),
('PH-301', 3, 3),
('EC-401', 4, 4),
('EN-501', 5, 5),
('CS-502', 2, 5),
('MA-503', 3, 5),
('PH-504', 4, 5);

INSERT INTO Teachers (Name, Surname, Salary, Premium, EmploymentDate, IsAssistant, IsProfessor, Position) VALUES
('John', 'Smith', 1200, 500, '2010-09-01', 0, 1, 'Professor'),
('Jane', 'Doe', 800, 300, '2008-03-15', 1, 0, 'Assistant'),
('Michael', 'Johnson', 1100, 450, '2005-01-20', 0, 1, 'Professor'),
('Emily', 'Williams', 600, 180, '2012-08-10', 1, 0, 'Assistant'),
('David', 'Brown', 1050, 400, '2000-06-05', 0, 1, 'Professor'),
('Sarah', 'Jones', 500, 150, '2015-02-14', 1, 0, 'Assistant'),
('Robert', 'Davis', 900, 350, '1995-11-30', 0, 0, 'Lecturer'),
('Lisa', 'Miller', 1100, 500, '2003-04-25', 0, 1, 'Professor'),
('James', 'Wilson', 450, 120, '2018-09-01', 1, 0, 'Assistant'),
('Maria', 'Garcia', 1300, 600, '1992-07-15', 0, 1, 'Professor'),
('Thomas', 'Anderson', 520, 170, '2016-05-20', 1, 0, 'Assistant'),
('Patricia', 'Taylor', 1150, 550, '1998-02-10', 0, 1, 'Professor'),
('Daniel', 'White', 480, 190, '2019-09-15', 1, 0, 'Assistant'),
('Susan', 'Harris', 950, 400, '2007-11-05', 0, 0, 'Lecturer'),
('Richard', 'Clark', 1080, 480, '1997-08-22', 0, 1, 'Professor');

GO

SELECT Name, Financing, Id 
FROM Departments;

SELECT Name AS 'Group Name', Rating AS 'Group Rating'
FROM Groups;

SELECT 
    Surname,
    CAST((Salary / Premium * 100) AS DECIMAL(10,2)) AS 'Salary to Premium %',
    CAST((Salary / (Salary + Premium) * 100) AS DECIMAL(10,2)) AS 'Salary to Total %'
FROM Teachers
WHERE Premium > 0;

SELECT 
    'The dean of faculty ' + Name + ' is ' + Dean + '.' AS Faculty_Info
FROM Faculties;

SELECT Surname
FROM Teachers
WHERE IsProfessor = 1 AND Salary > 1050;

SELECT Name
FROM Departments
WHERE Financing < 11000 OR Financing > 25000;

SELECT Name
FROM Faculties
WHERE Name != 'Computer Science';

SELECT Surname, Position
FROM Teachers
WHERE IsProfessor = 0;

SELECT Surname, Position, Salary, Premium
FROM Teachers
WHERE IsAssistant = 1 AND Premium BETWEEN 160 AND 550;

SELECT Surname, Salary
FROM Teachers
WHERE IsAssistant = 1;

SELECT Surname, Position
FROM Teachers
WHERE EmploymentDate < '2000-01-01';

SELECT Name AS 'Name of Department'
FROM Departments
WHERE Name < 'Software Development'
ORDER BY Name;

SELECT Surname
FROM Teachers
WHERE IsAssistant = 1 AND (Salary + Premium) <= 1200;

SELECT Name
FROM Groups
WHERE Year = 5 AND Rating BETWEEN 2 AND 4;

SELECT Surname
FROM Teachers
WHERE IsAssistant = 1 AND (Salary < 550 OR Premium < 200);

SELECT * FROM Faculties;
SELECT * FROM Departments;
SELECT * FROM Groups;
SELECT * FROM Teachers;

SELECT 
    Position,
    COUNT(*) AS Count,
    AVG(Salary) AS AvgSalary,
    AVG(Premium) AS AvgPremium
FROM Teachers
GROUP BY Position;

SELECT TOP 5 Name, Surname, (Salary + Premium) AS TotalSalary, Position
FROM Teachers
ORDER BY TotalSalary DESC;
