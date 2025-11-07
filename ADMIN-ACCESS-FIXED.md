# Admin Access Setup Guide

## Issues Fixed:
1. **No Session Management** - Added proper session handling in LoginServlet
2. **No Admin Role Check** - Added admin role checking in UserDAO
3. **No Access Control** - Added authentication checks to admin servlets
4. **Login Flow Issues** - Improved login flow to redirect to admin panel for admin users

## Setup Steps:

### 1. Database Setup
Run the SQL script `admin-user-setup.sql` in your MySQL database:

```sql
-- Add admin column to users table
ALTER TABLE users ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;

-- Create an admin user (password is 'password' - change this!)
INSERT INTO users (username, password, is_admin) 
VALUES ('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMye.Z7.mBt6Ny9.IM.8.Fj4q0XYzWbK6q6', TRUE)
ON DUPLICATE KEY UPDATE is_admin = TRUE;

-- Make existing admin users admin
UPDATE users SET is_admin = TRUE WHERE username IN ('admin', 'administrator');
```

### 2. Deploy the Application
1. Build the project: `mvn clean package`
2. Deploy the WAR file to your Tomcat server
3. Ensure your database connection is working

### 3. Test Admin Access

#### Method 1: Using database admin user
1. Go to: `http://localhost:8080/wiki-app/login`
2. Login with: `username: admin`, `password: password`
3. You should be redirected to: `http://localhost:8080/wiki-app/admin`

#### Method 2: If you have existing users
1. Update an existing user to be admin:
   ```sql
   UPDATE users SET is_admin = TRUE WHERE username = 'yourusername';
   ```
2. Login with that user

### 4. Access Admin Features
- **Admin Dashboard**: `/admin`
- **Category Management**: `/admin/categories`
- **Article Management**: `/admin/articles`

### 5. Security Features Added:
- Session-based authentication
- Admin role checking
- Automatic redirect to login for unauthorized access
- Proper logout functionality at `/logout`

## Default Admin Credentials:
- **Username**: admin
- **Password**: password

**⚠️ IMPORTANT**: Change the default admin password immediately after first login!

## Troubleshooting:

### If admin page still doesn't work:
1. Check if `is_admin` column exists in users table
2. Verify admin user has `is_admin = TRUE`
3. Clear browser cache/cookies
4. Check Tomcat logs for errors
5. Ensure database connection is working

### If login fails:
1. Verify user exists in database
2. Check password hash (BCrypt)
3. Ensure database connection is working
4. Check application logs

### If redirected to login repeatedly:
1. Check session configuration
2. Verify servlet mappings in web.xml
3. Check browser cookies are enabled