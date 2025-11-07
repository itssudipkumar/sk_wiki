# 🔐 Admin Login Setup Guide for SK Wiki

## 📋 Pre-configured Admin Accounts

Your database script already includes these admin accounts ready to use:

### 🚀 **Ready-to-Use Admin Credentials:**

| Username | Password | Role |
|----------|----------|------|
| `admin` | `password123` | Main Administrator |
| `skadmin` | `admin123` | SK Wiki Admin |
| `editor1` | `password123` | Content Editor |
| `author1` | `password123` | Content Author |

---

## 🎯 **How to Login as Admin:**

### Step 1: Setup Database (if not done yet)
1. **Open MySQL Workbench**
2. **Execute** the `database-setup.sql` script
3. **Verify** that the `users` table is created with admin accounts

### Step 2: Test Admin Login
1. **Start Tomcat** server
2. **Visit**: `http://localhost:8081/wiki-app/login`
3. **Enter credentials**:
   - **Username**: `admin`
   - **Password**: `password123`
4. **Click Login** → Should redirect to `welcome.jsp`

### Step 3: Access Admin Dashboard
1. **Direct Access**: Visit `http://localhost:8081/wiki-app/admin`
2. **From Navigation**: Click "Admin" in the top menu
3. **Start Managing**: Create/edit articles and categories

---

## 🛠️ **Alternative: Create Your Own Admin Account**

### Option 1: Use Registration Form
1. **Visit**: `http://localhost:8081/wiki-app/register.jsp`
2. **Create account** with your preferred username/password
3. **Login** with your new credentials

### Option 2: Add Directly to Database
If you want to add admin accounts directly in MySQL Workbench:

```sql
-- Add new admin account
INSERT INTO users (username, password) VALUES 
('youradmin', '$2a$10$rqwJXm.5Z8hQ8dJ1ZKnq2OwW8sK3.yBqOyA8DlNxLbF6D.fO2ZBKS');
-- This creates username: 'youradmin' with password: 'password123'
```

---

## 🔧 **Generate Custom Password Hashes**

If you want to create accounts with different passwords, you can use this Java snippet:

```java
import org.mindrot.jbcrypt.BCrypt;

public class PasswordHasher {
    public static void main(String[] args) {
        String password = "yournewpassword";
        String hashed = BCrypt.hashpw(password, BCrypt.gensalt());
        System.out.println("Hashed password: " + hashed);
    }
}
```

Then use the generated hash in your SQL INSERT statement.

---

## 🎯 **Quick Test Workflow:**

### 1. **Test Database Connection**
Visit: `http://localhost:8081/wiki-app/admin/db-test`
- Should show: ✅ Database connection successful
- Should show: 4 users in database

### 2. **Test Login**
Visit: `http://localhost:8081/wiki-app/login`
- Username: `admin`
- Password: `password123`
- Should redirect to welcome page

### 3. **Test Admin Dashboard**
Visit: `http://localhost:8081/wiki-app/admin`
- Should show admin dashboard with statistics
- Should have buttons to manage articles/categories

### 4. **Test CRUD Operations**
- **Create Article**: Click "Create New Article"
- **Manage Articles**: Click "Manage Articles"
- **Create Category**: Click "Create New Category"
- **Manage Categories**: Click "Manage Categories"

---

## 🚨 **Troubleshooting Login Issues**

### Login fails with correct credentials:
1. **Check database**: Verify users table exists and has data
2. **Check BCrypt**: Ensure password hashes are correct
3. **Check connection**: Visit `/admin/db-test` to verify database connectivity

### 404 errors on login:
1. **Restart Tomcat** server
2. **Clear browser cache**
3. **Check URL**: Use `http://localhost:8081/wiki-app/login` (not `/login`)

### Cannot access admin features:
1. **Login first** using valid credentials
2. **Direct access**: Try `http://localhost:8081/wiki-app/admin` directly
3. **Check deployment**: Ensure latest WAR file is deployed

---

## ✅ **Success Checklist:**

- [ ] Database script executed successfully
- [ ] Users table created with 4 admin accounts
- [ ] Can login with admin/password123
- [ ] Admin dashboard accessible
- [ ] Can create/edit articles
- [ ] Can create/edit categories
- [ ] Database test page shows connection success

---

## 🎉 **Ready to Use!**

Once you can login with the admin credentials, you have full access to:

- **Article Management**: Full CRUD operations for articles
- **Category Management**: Full CRUD operations for categories  
- **Dashboard**: Statistics and quick access to all functions
- **Database Tools**: Connection testing and monitoring

**Your SK Wiki admin system is fully configured and ready!** 🚀

---

## 🔒 **Security Notes:**

- **Change default passwords** in production
- **Use strong passwords** for real deployments
- **Consider adding role-based access** for larger teams
- **Regular backup** of your database for data protection