-- Script to add admin support to existing users table

-- Add is_admin column to users table if it doesn't exist
ALTER TABLE users ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;

-- Create an admin user (replace 'admin' and 'password' with your desired credentials)
-- The password will be hashed by the application
INSERT INTO users (username, password, is_admin) 
VALUES ('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMye.Z7.mBt6Ny9.IM.8.Fj4q0XYzWbK6q6', TRUE)
ON DUPLICATE KEY UPDATE is_admin = TRUE;

-- Make any existing 'admin' users into admin role
UPDATE users SET is_admin = TRUE WHERE username IN ('admin', 'administrator');

-- Show all users and their admin status
SELECT username, is_admin FROM users;