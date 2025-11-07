# 🔐 SK Wiki Admin Quick Start

## ⚡ **Ready-to-Use Admin Credentials**

Your database is pre-configured with these admin accounts:

### 🎯 **Login Credentials:**
```
Username: admin
Password: password123
```

### 🎯 **Alternative Admin Accounts:**
```
Username: skadmin    | Password: admin123
Username: editor1    | Password: password123  
Username: author1    | Password: password123
```

---

## 🚀 **Quick Setup Steps:**

### 1. **Setup Database** (in MySQL Workbench)
- Open `database-setup.sql` 
- Execute the script (⚡ button)
- Verify `wiki_db` database is created

### 2. **Test Database Connection**
- Visit: `http://localhost:8081/wiki-app/admin/db-test`
- Should show: ✅ Connection successful + Admin accounts ready

### 3. **Login as Admin**
- Visit: `http://localhost:8081/wiki-app/login`
- Username: `admin`
- Password: `password123`
- Click **Login**

### 4. **Access Admin Dashboard**
- Visit: `http://localhost:8081/wiki-app/admin`
- Start managing your wiki content!

---

## 📋 **Admin Features Available:**

- ✅ **Create Articles** - Rich content with HTML formatting
- ✅ **Edit Articles** - Update existing content
- ✅ **Delete Articles** - Remove unwanted content  
- ✅ **Create Categories** - Organize your content
- ✅ **Edit Categories** - Update category information
- ✅ **Delete Categories** - Remove empty categories
- ✅ **View Statistics** - Monitor your wiki growth
- ✅ **Database Testing** - Verify system health

---

## 🌐 **Important URLs:**

| Function | URL |
|----------|-----|
| **Home Page** | `http://localhost:8081/wiki-app/home` |
| **Admin Login** | `http://localhost:8081/wiki-app/login` |
| **Admin Dashboard** | `http://localhost:8081/wiki-app/admin` |
| **Manage Articles** | `http://localhost:8081/wiki-app/admin/articles` |
| **Manage Categories** | `http://localhost:8081/wiki-app/admin/categories` |
| **Database Test** | `http://localhost:8081/wiki-app/admin/db-test` |

---

## ✅ **Test Checklist:**

- [ ] Database script executed successfully
- [ ] Can login with admin/password123
- [ ] Admin dashboard shows statistics
- [ ] Can create new article
- [ ] Can edit existing article
- [ ] Can create new category
- [ ] Can edit existing category
- [ ] Database test shows connection success

---

## 🎉 **You're Ready!**

Your SK Wiki with complete CRUD functionality is now configured with admin access. Start creating amazing content! 🚀

**Need help?** Check the detailed guides:
- `ADMIN-LOGIN-SETUP.md` - Detailed admin setup
- `MYSQL-WORKBENCH-SETUP.md` - Database setup
- `CRUD-SETUP-GUIDE.md` - Complete feature guide