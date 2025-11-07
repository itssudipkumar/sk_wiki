# Database Setup for Comments Feature

## Issue: Post Comment Button Not Working

The most likely cause is that the **comments table doesn't exist** in your database yet.

## Quick Fix Steps:

### 1. **Check Database Connection**
Visit: `http://localhost:8080/wiki-app/test/comments`

This will show you:
- ✅ If database connection works
- ✅ If comments table exists
- ❌ What's missing and needs to be fixed

### 2. **Create Comments Table**
If the table doesn't exist, run this SQL in your MySQL database:

```sql
CREATE TABLE IF NOT EXISTS comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    article_id INT NOT NULL,
    commenter_name VARCHAR(100) NOT NULL,
    comment_text TEXT NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (article_id) REFERENCES articles(article_id) ON DELETE CASCADE,
    INDEX idx_article_id (article_id),
    INDEX idx_created_date (created_date)
);
```

### 3. **How to Run the SQL:**

#### **Option A: MySQL Workbench**
1. Open MySQL Workbench
2. Connect to your database
3. Click "Create a new SQL tab"
4. Paste the SQL above
5. Click the Execute button (⚡)

#### **Option B: Command Line**
```bash
mysql -u your_username -p your_database_name
# Enter your password when prompted
# Then paste the CREATE TABLE statement
```

#### **Option C: phpMyAdmin** (if using XAMPP/WAMP)
1. Open phpMyAdmin in browser
2. Select your wiki database
3. Click "SQL" tab
4. Paste the SQL statement
5. Click "Go"

### 4. **Verify the Fix**
1. After creating the table, refresh: `http://localhost:8080/wiki-app/test/comments`
2. You should see "✅ Comments Table: EXISTS"
3. Try posting a comment on any article

## Common Issues & Solutions:

### **Issue 1: Foreign Key Error**
**Error**: `Cannot add foreign key constraint`
**Solution**: Make sure the `articles` table exists first

### **Issue 2: Database Not Found**
**Error**: `Unknown database 'wiki_db'`
**Solution**: 
1. Check your `DBUtil.java` for correct database name
2. Create the database if it doesn't exist:
```sql
CREATE DATABASE IF NOT EXISTS wiki_db;
USE wiki_db;
```

### **Issue 3: Permission Denied**
**Error**: `Access denied for user`
**Solution**: Check your database credentials in `DBUtil.java`

## Test Article Comments:

### **Before Database Fix:**
- Comment form appears but button doesn't work
- No error messages shown
- Comments section shows "0 comments"

### **After Database Fix:**
- Comment button works and shows success message
- Comments appear immediately after posting
- Comment count updates correctly

## Debug Information:

The application now includes detailed logging. Check your Tomcat logs at:
`c:\apache-tomcat-9.0.110\logs\catalina.out`

You'll see messages like:
```
CommentServlet: addComment method called
CommentDAO: Attempting to add comment for article 1
CommentDAO: Database connection successful
CommentDAO: Operation successful
```

## Still Not Working?

1. **Check the test page**: `http://localhost:8080/wiki-app/test/comments`
2. **Look at Tomcat logs** for detailed error messages
3. **Verify database connection** in the existing admin test: `http://localhost:8080/wiki-app/admin/db-test`

The database test page will tell you exactly what's wrong and how to fix it!