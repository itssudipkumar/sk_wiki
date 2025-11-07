# 🗄️ MySQL Workbench Database Setup Guide

## Quick Database Setup for SK Wiki

### Step 1: Open MySQL Workbench
1. **Launch MySQL Workbench** on your computer
2. **Connect** to your local MySQL server (usually localhost:3306)
3. **Enter your MySQL root password** when prompted

### Step 2: Execute the Database Script
1. **Open the SQL file**:
   - Go to **File → Open SQL Script**
   - Navigate to your project folder: 
     `c:\Users\foryo\OneDrive - Melbourne Polytechnic\BIT235\assignment 2\wiki-app\database-setup.sql`
   - Click **Open**

2. **Execute the script**:
   - You'll see the SQL script content in the editor
   - Click the **⚡ Execute** button (lightning bolt icon)
   - Or press **Ctrl + Shift + Enter**

### Step 3: Verify Database Creation
After execution, you should see:
```
✅ Database setup completed successfully!
✅ Created tables: users, categories, articles
✅ Total categories: 3
✅ Total articles: 6
✅ Total users: 3
```

### Step 4: Check Database Structure
In the **Navigator** panel (left side):
1. **Refresh** the SCHEMAS list
2. Expand **wiki_db** database
3. Expand **Tables** - you should see:
   - `articles`
   - `categories` 
   - `users`

### Step 5: Test Your Wiki Application
1. **Start Tomcat** (if not already running)
2. **Open browser** and visit: `http://localhost:8081/wiki-app/admin/db-test`
3. **Verify connection** - you should see:
   - ✅ Database connection successful
   - Articles in Database: 6
   - Categories in Database: 3

### Step 6: Access Admin Dashboard
Visit: `http://localhost:8081/wiki-app/admin`

You should now see your **SK Wiki Admin Dashboard** with:
- Statistics showing your content
- Quick action buttons to manage articles/categories
- Recent articles list

---

## 🎯 Ready to Use CRUD Operations!

### Create New Content:
- **Create Article**: `/admin/articles?action=new`
- **Create Category**: `/admin/categories?action=new`

### Manage Existing Content:
- **Manage Articles**: `/admin/articles`
- **Manage Categories**: `/admin/categories`

### Test Database:
- **Connection Test**: `/admin/db-test`

---

## 🚨 Troubleshooting

### If database connection fails:
1. **Check MySQL is running** in Services
2. **Verify password** in MySQL Workbench connection
3. **Re-run the database script** if tables are missing

### If 404 errors occur:
1. **Restart Tomcat** server
2. **Clear browser cache**
3. **Check Tomcat logs** for errors

### Test URLs:
- **Home**: `http://localhost:8081/wiki-app/home`
- **Admin**: `http://localhost:8081/wiki-app/admin`
- **Database Test**: `http://localhost:8081/wiki-app/admin/db-test`

---

## ✅ Success Checklist

- [ ] MySQL Workbench connected to localhost
- [ ] database-setup.sql executed successfully  
- [ ] wiki_db database created with 3 tables
- [ ] Test data populated (6 articles, 3 categories, 3 users)
- [ ] Tomcat running on port 8081
- [ ] Admin dashboard accessible
- [ ] Database connection test passes

**Once all items are checked, your SK Wiki with full CRUD functionality is ready to use!** 🚀