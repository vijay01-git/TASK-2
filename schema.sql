-- Iron Lady Management System - MySQL Database Schema

-- Create and select the database
CREATE DATABASE IF NOT EXISTS ironlady;
USE ironlady;

-- 1. Programs Table
CREATE TABLE IF NOT EXISTS programs (
    program_id INT PRIMARY KEY AUTO_INCREMENT,
    program_name VARCHAR(255) NOT NULL,
    description TEXT,
    duration VARCHAR(100),
    fees DECIMAL(10, 2) DEFAULT 0.0,
    start_date VARCHAR(50),
    status VARCHAR(50) DEFAULT 'Active'
);

-- 2. Learners Table
CREATE TABLE IF NOT EXISTS learners (
    learner_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    experience_level VARCHAR(100),
    enrolled_program INT,
    enrolled_date VARCHAR(50),
    enrollment_status VARCHAR(50) DEFAULT 'Enrolled',
    CONSTRAINT fk_program FOREIGN KEY (enrolled_program) REFERENCES programs(program_id) ON DELETE SET NULL
);

-- Seed initial programs
INSERT INTO programs (program_name, description, duration, fees, start_date, status) VALUES 
('Executive Leadership', 'Advanced leadership training for aspiring executives.', '6 Months', 45000.0, '2026-03-01', 'Active'),
('Tech Mastery', 'Intensive full-stack development program.', '4 Months', 35000.0, '2026-04-15', 'Active'),
('Business Automation', 'Learn to automate internal business processes.', '3 Months', 25000.0, '2026-05-20', 'Active');
