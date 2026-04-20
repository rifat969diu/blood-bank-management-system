-- Blood Bank Management System Database Schema
-- Created: 2026-04-20

DROP DATABASE IF EXISTS blood_bank;
CREATE DATABASE blood_bank;
USE blood_bank;

-- Admin Login Table
CREATE TABLE login (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userName VARCHAR(100) UNIQUE NOT NULL,
    pass VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- User Login Table
CREATE TABLE userLogin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userName VARCHAR(100) UNIQUE NOT NULL,
    pass VARCHAR(100) NOT NULL,
    usertype VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Blood Donor Table
CREATE TABLE donor (
    donorId INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    fatherName VARCHAR(100),
    motherName VARCHAR(100),
    dateOfBirth DATE,
    gender VARCHAR(10),
    phoneNumber VARCHAR(15),
    bloodGroup VARCHAR(5),
    location VARCHAR(100),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_bloodGroup (bloodGroup),
    INDEX idx_location (location)
);

-- Blood Stock Table
CREATE TABLE stock (
    stockId INT AUTO_INCREMENT PRIMARY KEY,
    bloodGroup VARCHAR(5) NOT NULL UNIQUE,
    quantity INT DEFAULT 0,
    location VARCHAR(100),
    lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Blood Donation History
CREATE TABLE donation_history (
    donationId INT AUTO_INCREMENT PRIMARY KEY,
    donorId INT NOT NULL,
    bloodGroup VARCHAR(5),
    quantityDonated INT,
    donationDate DATE,
    nextDonationDate DATE,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donorId) REFERENCES donor(donorId) ON DELETE CASCADE,
    INDEX idx_donorId (donorId),
    INDEX idx_donationDate (donationDate)
);

-- Blood Request Table
CREATE TABLE blood_request (
    requestId INT AUTO_INCREMENT PRIMARY KEY,
    bloodGroup VARCHAR(5) NOT NULL,
    quantity INT NOT NULL,
    location VARCHAR(100),
    hospitalName VARCHAR(100),
    patientName VARCHAR(100),
    purpose VARCHAR(200),
    requestDate DATE,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_bloodGroup (bloodGroup),
    INDEX idx_requestDate (requestDate)
);

-- Stock Transaction Log
CREATE TABLE stock_transaction (
    transactionId INT AUTO_INCREMENT PRIMARY KEY,
    bloodGroup VARCHAR(5) NOT NULL,
    transactionType VARCHAR(20),
    quantity INT,
    reason VARCHAR(200),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_bloodGroup (bloodGroup),
    INDEX idx_transaction_date (transaction_date)
);

-- Insert Default Admin Account
INSERT INTO login (userName, pass) VALUES ('admin', 'admin123');

-- Insert Default User Account
INSERT INTO userLogin (userName, pass, usertype) VALUES ('user', 'user123', 'user');

-- Initialize Blood Stock with All Blood Groups
INSERT INTO stock (bloodGroup, quantity, location) VALUES
('A+', 0, 'Main Store'),
('A-', 0, 'Main Store'),
('B+', 0, 'Main Store'),
('B-', 0, 'Main Store'),
('AB+', 0, 'Main Store'),
('AB-', 0, 'Main Store'),
('O+', 0, 'Main Store'),
('O-', 0, 'Main Store');

-- Sample Donor Data (Optional)
INSERT INTO donor (name, fatherName, motherName, dateOfBirth, gender, phoneNumber, bloodGroup, location, email, address, city, state) VALUES
('John Doe', 'Robert Doe', 'Jane Smith', '1990-05-15', 'Male', '9876543210', 'O+', 'Mumbai', 'john@example.com', '123 Main St', 'Mumbai', 'Maharashtra'),
('Sarah Khan', 'Ahmed Khan', 'Fatima Khan', '1992-08-22', 'Female', '9876543211', 'A+', 'Delhi', 'sarah@example.com', '456 Park Ave', 'Delhi', 'Delhi'),
('Raj Patel', 'Vikram Patel', 'Priya Patel', '1988-03-10', 'Male', '9876543212', 'B+', 'Bangalore', 'raj@example.com', '789 Tech Road', 'Bangalore', 'Karnataka');

-- Create Views for Reports
CREATE VIEW donor_count_by_blood_group AS
SELECT bloodGroup, COUNT(*) as donor_count
FROM donor
GROUP BY bloodGroup;

CREATE VIEW stock_status AS
SELECT bloodGroup, quantity, 
    CASE 
        WHEN quantity = 0 THEN 'Critical'
        WHEN quantity < 5 THEN 'Low'
        WHEN quantity < 20 THEN 'Medium'
        ELSE 'High'
    END as stock_status
FROM stock;
