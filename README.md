# Clinic Booking System Database (MySQL)

## 📖 Overview
This project implements a **Clinic Booking System** using **MySQL**.  
It is designed to manage patients, doctors, departments, appointments, and prescriptions in a clinical setting.  
The schema is relational, with constraints and indexes to ensure data integrity and performance.



 🔑 Key Features

- **Patients**: Stores patient information.  
- **Departments**: Organizes doctors by specialty (e.g., Pediatrics, Surgery).  
- **Doctors**: Stores doctor details and links them to departments.  
- **Appointments**: Manages patient-doctor bookings.  
- **Prescriptions**: Records medicines prescribed during appointments.  


## 📊 Relationships

- **One-to-Many**: One Department → Many Doctors  
- **One-to-Many**: One Doctor → Many Appointments  
- **One-to-Many**: One Patient → Many Appointments  
- **One-to-Many**: One Appointment → Many Prescriptions  

All foreign keys use **ON DELETE CASCADE** and **ON UPDATE CASCADE** for data consistency.


## 🛠️ In This Version;

- **Drop & Recreate Tables**: The script safely drops existing tables before creating new ones (easier re-runs).  
- **Indexes on Foreign Keys**: Added for performance when querying relationships.  
- **Sample Data with Comments**: Clearly separated INSERT sections for readability.  
- **Data Integrity**: UNIQUE constraints on phone numbers and emails prevent duplicates.  


