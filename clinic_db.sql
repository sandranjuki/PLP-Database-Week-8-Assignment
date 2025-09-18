-- =====================================
-- Clinic Booking System Database
-- =====================================

-- 1. Create Database
DROP DATABASE IF EXISTS ClinicDB;
CREATE DATABASE ClinicDB;
USE ClinicDB;

-- 2. Drop tables if they already exist (for safe re-runs)
DROP TABLE IF EXISTS Prescriptions;
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Doctors;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Patients;

-- 3. Create Tables

-- Patients Table
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- Departments Table
CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- Doctors Table
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department_id INT NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Appointments Table
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    reason VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Prescriptions Table
CREATE TABLE Prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    instructions VARCHAR(255),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 4. Add Indexes on Foreign Keys for Performance
CREATE INDEX idx_doctors_department ON Doctors(department_id);
CREATE INDEX idx_appointments_patient ON Appointments(patient_id);
CREATE INDEX idx_appointments_doctor ON Appointments(doctor_id);
CREATE INDEX idx_prescriptions_appointment ON Prescriptions(appointment_id);

-- 5. Insert Sample Data

-- Insert Departments
INSERT INTO Departments (name) VALUES 
('Pediatrics'), 
('Surgery'), 
('General Medicine');

-- Insert Doctors
INSERT INTO Doctors (first_name, last_name, department_id, phone_number, email) VALUES
('John', 'Doe', 1, '0712345678', 'john.doe@example.com'),
('Mary', 'Anne', 2, '0723456789', 'mary.anne@example.com'),
('Peter', 'Smith', 3, '0734567890', 'peter.smith@example.com');

-- Insert Patients
INSERT INTO Patients (first_name, last_name, date_of_birth, phone_number, email) VALUES
('Jane', 'Smith', '1990-05-10', '0701122334', 'jane.smith@example.com'),
('Michael', 'Johnson', '1985-11-20', '0702233445', 'michael.johnson@example.com');

-- Insert Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, reason) VALUES
(1, 1, '2025-09-10 10:00:00', 'Regular Checkup'),
(2, 2, '2025-09-12 14:30:00', 'Surgery Consultation');

-- Insert Prescriptions
INSERT INTO Prescriptions (appointment_id, medicine_name, dosage, instructions) VALUES
(1, 'Paracetamol', '500mg', 'Take twice daily after meals'),
(2, 'Amoxicillin', '250mg', 'Take three times daily for 7 days');
