-- Hostel Management System Database Schema

-- 1. Create tables
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('ADMIN', 'STUDENT') NOT NULL
);

CREATE TABLE rooms (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(50) NOT NULL UNIQUE,
    capacity INT NOT NULL,
    occupied BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE,
    room_id BIGINT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE SET NULL
);

CREATE TABLE maintenance_requests (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    room_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    description TEXT NOT NULL,
    status ENUM('PENDING', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    remarks TEXT,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);

CREATE TABLE room_booking_requests (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    room_id BIGINT NOT NULL,
    status ENUM('PENDING', 'APPROVED', 'REJECTED', 'CANCELLED') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    admin_remarks TEXT,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

-- 2. Insert sample data (Order is important to avoid errors!)

-- Insert Admin User (Password is 'admin123')
INSERT INTO users (name, email, password, role) VALUES 
('Admin User', 'admin@hostel.com', '$2a$10$8.uXv37y3Z6W5rY6U1O3u.uXv37y3Z6W5rY6U1O3u.uXv37y3Z6W5', 'ADMIN');

-- Insert Sample Rooms
INSERT INTO rooms (room_number, capacity) VALUES 
('101', 2),
('102', 2),
('103', 1),
('201', 4),
('202', 3);

-- Insert Student User (Password is 'student123')
INSERT INTO users (name, email, password, role) VALUES 
('John Doe', 'john@example.com', '$2a$10$8.uXv37y3Z6W5rY6U1O3u.uXv37y3Z6W5rY6U1O3u.uXv37y3Z6W5', 'STUDENT');

-- Link User to Student table and assign Room 101
INSERT INTO students (user_id, room_id) VALUES 
(2, 1);

-- Insert Sample Maintenance Request (linked to the student we just created)
INSERT INTO maintenance_requests (room_id, student_id, description, status) VALUES
(1, 1, 'Leaky faucet in bathroom', 'PENDING');