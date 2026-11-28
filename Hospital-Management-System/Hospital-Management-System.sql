CREATE DATABASE hospital_management;

USE hospital_management;

SHOW DATABASES;
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

SHOW TABLES;
INSERT INTO Patients (patient_name, age, gender, phone)
VALUES
('Rahul Sharma', 25, 'Male', '9876543210'),
('Priya Verma', 30, 'Female', '9876543211'),
('Amit Patel', 40, 'Male', '9876543212'),
('Neha Singh', 22, 'Female', '9876543213'),
('Rohit Jain', 35, 'Male', '9876543214');
INSERT INTO Doctors (doctor_name, specialization)
VALUES
('Dr. Rajesh Kumar', 'Cardiologist'),
('Dr. Anjali Mehta', 'Dermatologist'),
('Dr. Suresh Patel', 'Neurologist');
INSERT INTO Appointments
(patient_id, doctor_id, appointment_date, status)
VALUES
(1, 1, '2026-11-20', 'Completed'),
(2, 2, '2026-11-21', 'Pending'),
(3, 1, '2026-11-22', 'Completed'),
(4, 3, '2026-11-23', 'Cancelled'),
(5, 2, '2026-11-24', 'Pending');
SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Appointments;
SELECT
    p.patient_name,
    d.doctor_name,
    d.specialization,
    a.appointment_date,
    a.status
FROM Appointments a
INNER JOIN Patients p
ON a.patient_id = p.patient_id
INNER JOIN Doctors d
ON a.doctor_id = d.doctor_id;
SELECT
    p.patient_name,
    a.appointment_date,
    a.status
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id;
SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
LEFT JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;
CREATE VIEW patient_appointment_view AS
SELECT
    p.patient_name,
    p.age,
    p.gender,
    d.doctor_name,
    d.specialization,
    a.appointment_date,
    a.status
FROM Patients p
JOIN Appointments a
ON p.patient_id = a.patient_id
JOIN Doctors d
ON a.doctor_id = d.doctor_id;
SELECT * FROM patient_appointment_view;
SELECT *
FROM patient_appointment_view
WHERE status = 'Pending';
SELECT
    patient_name,
    doctor_name,
    appointment_date,
    status,
    CASE
        WHEN status = 'Completed' THEN 'Appointment Done'
        WHEN status = 'Pending' THEN 'Waiting'
        WHEN status = 'Cancelled' THEN 'Not Available'
        ELSE 'Unknown Status'
    END AS appointment_result
FROM patient_appointment_view;
SELECT
    status,
    COUNT(*) AS total_appointments
FROM Appointments
GROUP BY status;
SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name;
SELECT
    doctor_id,
    COUNT(*) AS total_appointments
FROM Appointments
GROUP BY doctor_id
HAVING COUNT(*) > 1;
SELECT *
FROM Appointments
ORDER BY appointment_date DESC;
SELECT patient_name
FROM Patients
WHERE patient_id IN (
    SELECT patient_id
    FROM Appointments
    WHERE status = 'Completed'
);
SELECT
    COUNT(*) AS total_appointments,
    MAX(appointment_date) AS latest_appointment,
    MIN(appointment_date) AS first_appointment
FROM Appointments;
DESCRIBE Patients;
DESCRIBE Doctors;
DESCRIBE Appointments;
ALTER TABLE Patients
ADD CONSTRAINT unique_phone UNIQUE (phone);
ALTER TABLE Patients
ADD CONSTRAINT chk_patient_age
CHECK (age BETWEEN 1 AND 120);
