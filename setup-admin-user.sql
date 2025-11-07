-- Database Setup for Admin User
-- Run these SQL commands in your MySQL database

-- First, check if the is_admin column exists
DESCRIBE users;

-- Add is_admin column if it doesn't exist
ALTER TABLE users ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;

-- Check current users
SELECT username, is_admin FROM users;

-- Create admin user with BCrypt hashed password for "password"
INSERT INTO users (username, password, is_admin) 
VALUES ('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMye.Z7.mBt6Ny9.IM.8.Fj4q0XYzWbK6q6', TRUE)
ON DUPLICATE KEY UPDATE 
    password = '$2a$10$N9qo8uLOickgx2ZMRZoMye.Z7.mBt6Ny9.IM.8.Fj4q0XYzWbK6q6',
    is_admin = TRUE;

-- Alternative: Make an existing user admin (replace 'yourusername' with actual username)
-- UPDATE users SET is_admin = TRUE WHERE username = 'yourusername';

-- Verify the admin user was created
SELECT username, password, is_admin FROM users WHERE username = 'admin';

-- Check all users and their admin status
SELECT username, is_admin FROM users;