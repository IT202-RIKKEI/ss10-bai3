USE dtb_ss10;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

INSERT INTO Departments
VALUES
(1, 'Noi'),
(2, 'Ngoai'),
(3, 'Nhi');

INSERT INTO Patients
VALUES
(1, 'Minh Thu', 30),
(2, 'Hong Van', 40),
(3, 'Cao Cuong', 25);

INSERT INTO Invoices
VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

SELECT * FROM Departments;

SELECT * FROM Patients;

SELECT * FROM Invoices;

CREATE VIEW Department_Revenue_View AS
SELECT
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i
ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = 99999
WHERE Dept_Name = 'Noi';

SHOW CREATE VIEW Department_Revenue_View;

DROP VIEW Department_Revenue_View;