-- ================================================
-- HOSPITAL MANAGEMENT DATABASE
-- SQL FILE: hospital_management.sql
-- Includes: Tables, Inserts, CRUD operations, Queries
-- ================================================

-- ================================================
-- 1. Patients Table
-- ================================================
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255),
    registration_date DATE
);

INSERT INTO Patients VALUES
(1, 'Amit Sharma', '1990-05-15', 'Male', '9876543210', 'amit@gmail.com', 'Delhi', '2024-01-10'),
(2, 'Neha Patel', '1988-07-22', 'Female', '9823456710', 'neha@gmail.com', 'Mumbai', '2024-02-12'),
(3, 'Ravi Kumar', '1995-11-30', 'Male', '9898765432', 'ravi@gmail.com', 'Chennai', '2024-03-05'),
(4, 'Priya Singh', '1992-09-19', 'Female', '9812345678', 'priya@gmail.com', 'Kolkata', '2024-04-21'),
(5, 'Arjun Mehta', '1985-01-10', 'Male', '9801234567', 'arjun@gmail.com', 'Pune', '2024-05-25');

-- ================================================
-- 2. Doctors Table
-- ================================================
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(100),
    consultation_fee DECIMAL(10,2)
);

INSERT INTO Doctors VALUES
(101, 'Dr. Ramesh Gupta', 'Cardiologist', '9876500001', 'ramesh@hospital.com', 'Mon-Fri', 800),
(102, 'Dr. Sneha Nair', 'Dermatologist', '9876500002', 'sneha@hospital.com', 'Tue-Sat', 600),
(103, 'Dr. Manish Rao', 'Orthopedic', '9876500003', 'manish@hospital.com', 'Mon-Thu', 700),
(104, 'Dr. Kavita Shah', 'Pediatrician', '9876500004', 'kavita@hospital.com', 'Wed-Sun', 650),
(105, 'Dr. Ajay Patel', 'Dentist', '9876500005', 'ajay@hospital.com', 'Mon-Fri', 500);

-- ================================================
-- 3. Appointments Table
-- ================================================
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments VALUES
(201, 1, 101, '2024-06-10', 'Completed'),
(202, 2, 102, '2024-06-15', 'Scheduled'),
(203, 3, 103, '2024-06-18', 'Cancelled'),
(204, 4, 104, '2024-06-20', 'Completed'),
(205, 5, 105, '2024-06-25', 'Scheduled');

-- ================================================
-- 4. Medical_Records Table
-- ================================================
CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(255),
    prescription VARCHAR(255),
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Medical_Records VALUES
(301, 1, 101, 'Hypertension', 'Amlodipine 5mg daily', '2024-06-10'),
(302, 2, 102, 'Acne', 'Topical cream twice daily', '2024-06-15'),
(303, 3, 103, 'Fracture', 'Plaster and rest', '2024-06-18'),
(304, 4, 104, 'Fever', 'Paracetamol 500mg', '2024-06-20'),
(305, 5, 105, 'Toothache', 'Painkiller and cleaning', '2024-06-25');

-- ================================================
-- 5. Billing Table
-- ================================================
CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

INSERT INTO Billing VALUES
(401, 1, 201, 800.00, 'Paid', '2024-06-10'),
(402, 2, 202, 600.00, 'Pending', '2024-06-15'),
(403, 3, 203, 700.00, 'Cancelled', '2024-06-18'),
(404, 4, 204, 650.00, 'Paid', '2024-06-20'),
(405, 5, 205, 500.00, 'Pending', '2024-06-25');

-- ================================================
-- 6. Departments Table
-- ================================================
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

INSERT INTO Departments VALUES
(501, 'Cardiology'),
(502, 'Dermatology'),
(503, 'Orthopedics'),
(504, 'Pediatrics'),
(505, 'Dentistry');

-- ================================================
-- 7. Doctor_Department Table
-- ================================================
CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Doctor_Department VALUES
(101, 501),
(102, 502),
(103, 503),
(104, 504),
(105, 505);

-- ================================================
-- 8. CRUD Operations (Ans-1)
-- ================================================
-- Insert new records
INSERT INTO Patients VALUES (6, 'Rohit Jain', '1993-03-10', 'Male', '9823459999', 'rohit@gmail.com', 'Jaipur', '2025-01-10');
INSERT INTO Doctors VALUES (106, 'Dr. Meena Rao', 'Neurologist', '9876500006', 'meena@hospital.com', 'Mon-Fri', 1200);
INSERT INTO Appointments VALUES (206, 6, 106, '2025-02-12', 'Scheduled');

-- Update patient address
UPDATE Patients 
SET address = 'Hyderabad' 
WHERE patient_id = 3;

-- Delete cancelled appointments older than 6 months
DELETE FROM Appointments
WHERE status = 'Cancelled'
  AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- ================================================
-- 9. WHERE, HAVING, LIMIT (Ans-2)
-- ================================================
-- Patients registered in last year
SELECT * FROM Patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Top 5 highest-paying patients
SELECT p.name, b.amount
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
ORDER BY b.amount DESC
LIMIT 5;

-- Doctors charging more than ₹1000
SELECT * FROM Doctors
WHERE consultation_fee > 1000;

-- ================================================
-- 10. Operators (AND, OR, NOT) (Ans-3)
-- ================================================
-- Scheduled appointments for doctor_id = 3
SELECT * FROM Appointments
WHERE status = 'Scheduled' AND doctor_id = 3;

-- Doctors specializing in Cardiology OR Neurology
SELECT * FROM Doctors
WHERE specialization = 'Cardiologist' OR specialization = 'Neurologist';

-- Patients who have NOT visited in past year
SELECT * FROM Patients
WHERE patient_id NOT IN (
    SELECT DISTINCT patient_id 
    FROM Appointments
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

-- ================================================
-- 11. Sorting & Grouping (ORDER BY, GROUP BY) (Ans-4)
-- ================================================
-- List doctors by specialization
SELECT * FROM Doctors
ORDER BY specialization;

-- Number of patients assigned to each doctor
SELECT d.name AS doctor_name, COUNT(a.patient_id) AS total_patients
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.name;

-- Total revenue per department
SELECT dept.department_name, SUM(b.amount) AS total_revenue
FROM Billing b
JOIN Appointments a ON b.appointment_id = a.appointment_id
JOIN Doctor_Department dd ON a.doctor_id = dd.doctor_id
JOIN Departments dept ON dd.department_id = dept.department_id
GROUP BY dept.department_name;

-- ================================================
-- 12. Aggregate Functions (SUM, AVG, MAX, MIN, COUNT) (Ans-5)
-- ================================================
-- Total revenue collected
SELECT SUM(amount) AS total_revenue FROM Billing;

-- Most visited doctor
SELECT d.name, COUNT(a.appointment_id) AS visits
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.name
ORDER BY visits DESC;

-- Average consultation fee
SELECT AVG(consultation_fee) AS avg_fee FROM Doctors;

-- ================================================
-- 13. Primary & Foreign Key Explanation (Ans-6)
-- Already defined in table creation.

-- ================================================
-- 14. Joins Examples (Ans-7)
-- ================================================
-- INNER JOIN: Doctors and Departments
SELECT d.name AS doctor_name, dept.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd ON d.doctor_id = dd.doctor_id
INNER JOIN Departments dept ON dd.department_id = dept.department_id;

-- LEFT JOIN: Patients with completed appointments
SELECT p.name, a.status
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed';

-- RIGHT JOIN: Appointments with no payment
SELECT a.appointment_id, a.status, b.payment_status
FROM Appointments a
RIGHT JOIN Billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status IS NULL;

-- FULL OUTER JOIN (using UNION)
SELECT p.patient_id, p.name
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.patient_id IS NULL
UNION
SELECT p.patient_id, p.name
FROM Patients p
RIGHT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE p.patient_id IS NULL;

-- ================================================
-- 15. Subqueries (Ans-8)
-- ================================================
-- Doctors who handled more than 50 patients
SELECT doctor_id, COUNT(patient_id) AS total_patients
FROM Appointments
GROUP BY doctor_id
HAVING COUNT(patient_id) > 50;

-- Patient who spent most on treatments
SELECT name
FROM Patients
WHERE patient_id = (
    SELECT patient_id
    FROM Billing
    WHERE amount = (
        SELECT MAX(amount)
        FROM Billing
    )
);

-- Appointments where doctor specializes in Dermatology
SELECT * FROM Appointments
WHERE doctor_id IN (
    SELECT doctor_id FROM Doctors WHERE specialization = 'Dermatologist'
);

-- ================================================
-- 16. Date & Time Functions (Ans-9)
-- ================================================
-- Extract month from appointment_date
SELECT MONTH(appointment_date) AS visit_month, COUNT(*) AS total_visits
FROM Appointments
GROUP BY MONTH(appointment_date);

-- Add admission and discharge dates
ALTER TABLE Medical_Records
ADD COLUMN admission_date DATE,
ADD COLUMN discharge_date DATE;

UPDATE Medical_Records SET admission_date = '2024-01-14', discharge_date = '2024-01-16' WHERE record_id = 301;
UPDATE Medical_Records SET admission_date = '2024-01-09', discharge_date = '2024-01-09' WHERE record_id = 302;
UPDATE Medical_Records SET admission_date = '2024-01-11', discharge_date = '2024-01-12' WHERE record_id = 303;
UPDATE Medical_Records SET admission_date = '2024-01-07', discharge_date = '2024-01-10' WHERE record_id = 304;
UPDATE Medical_Records SET admission_date = '2024-01-07', discharge_date = '2024-01-10' WHERE record_id = 305;

-- Calculate hospital stay duration
SELECT record_id, patient_id,
DATEDIFF(discharge_date, admission_date) AS stay_duration_days
FROM Medical_Records
WHERE discharge_date IS NOT NULL;

-- Format treatment_date as DD-MM-YYYY
SELECT record_id, DATE_FORMAT(treatment_date, '%d-%m-%Y') AS formatted_date
FROM Medical_Records;

-- ================================================
-- 17. String Functions (Ans-10)
-- ================================================
-- Convert patient names to uppercase
SELECT UPPER(name) AS upper_name FROM Patients;

-- Trim doctor names
SELECT TRIM(name) AS clean_name FROM Doctors;

-- Replace missing phone numbers
SELECT IFNULL(phone_number, 'Not Available') AS phone_number FROM Patients;

-- ================================================
-- 18. Window Functions (Ans-11)
-- ================================================
-- Rank doctors by number of patients
SELECT d.name,
       COUNT(a.patient_id) AS total_patients,
       RANK() OVER (ORDER BY COUNT(a.patient_id) DESC) AS rank_position
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.name;

-- Cumulative revenue per month
SELECT MONTH(payment_date) AS month,
       SUM(amount) AS monthly_revenue,
       SUM(SUM(amount)) OVER (ORDER BY MONTH(payment_date)) AS cumulative_revenue
FROM Billing
GROUP BY MONTH(payment_date);

-- Running total of appointments
SELECT appointment_date,
       COUNT(*) AS total_appointments,
       SUM(COUNT(*)) OVER (ORDER BY appointment_date) AS running_total
FROM Appointments
GROUP BY appointment_date;

-- ================================================
-- 19. CASE Expressions (Ans-12)
-- ================================================
-- Patient Risk Level
SELECT p.name,
       COUNT(m.record_id) AS total_records,
       CASE
           WHEN COUNT(m.record_id) > 5 THEN 'High'
           WHEN COUNT(m.record_id) BETWEEN 3 AND 5 THEN 'Medium'
           ELSE 'Low'
       END AS patient_risk_level
FROM Patients p
LEFT JOIN Medical_Records m ON p.patient_id = m.patient_id
GROUP BY p.name;

-- Add doctor experience column
ALTER TABLE Doctors
ADD COLUMN years_of_experience INT;

UPDATE Doctors SET years_of_experience=20 WHERE doctor_id=101;
UPDATE Doctors SET years_of_experience=10 WHERE doctor_id=102;
UPDATE Doctors SET years_of_experience=5 WHERE doctor_id=103;
UPDATE Doctors SET years_of_experience=11 WHERE doctor_id=104;
UPDATE Doctors SET years_of_experience=5 WHERE doctor_id=105;
UPDATE Doctors SET years_of_experience=2 WHERE doctor_id=106;

-- Doctor Category by Experience
SELECT name,
       CASE
           WHEN years_of_experience > 15 THEN 'Senior'
           WHEN years_of_experience BETWEEN 5 AND 15 THEN 'Mid-Level'
           ELSE 'Junior'
       END AS doctor_category
FROM Doctors;

-- ================================================
-- END OF FILE
-- ================================================
