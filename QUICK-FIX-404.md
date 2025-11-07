# 🆘 Quick Fix for 404 Error

## Problem Fixed ✅

I've identified and fixed the main issue causing your 404 error:

### What was wrong:
- The `web.xml` file was missing a **welcome file configuration**
- When you accessed `/wiki-app/`, Tomcat didn't know which page to serve by default

### What I fixed:
- Added welcome file configuration to `web.xml`
- Rebuilt the application with the corrected configuration
- The new WAR file is ready for deployment

## 🚀 Quick Deployment Steps

### 1. Stop Tomcat (if running)
```cmd
# Go to your Tomcat bin directory
cd C:\path\to\tomcat\bin
shutdown.bat
```

### 2. Remove old deployment
```cmd
# Delete any existing wiki-app files from Tomcat webapps
del "C:\path\to\tomcat\webapps\wiki-app.war"
rmdir /s "C:\path\to\tomcat\webapps\wiki-app"
```

### 3. Deploy new WAR file
```cmd
# Copy the newly built WAR file to Tomcat webapps
copy "C:\Users\foryo\OneDrive - Melbourne Polytechnic\BIT235\assignment 2\wiki-app\target\wiki-app.war" "C:\path\to\tomcat\webapps\"
```

### 4. Start Tomcat
```cmd
# Go to Tomcat bin directory and start
cd C:\path\to\tomcat\bin
startup.bat
```

### 5. Test the application
- Wait 30 seconds for deployment
- Open browser and go to: **http://localhost:8080/wiki-app/**
- You should now see the Melbourne Polytechnic Wiki landing page!

## 🎯 Expected Result

After following these steps, you should see:
- **Landing page** with Melbourne Polytechnic Wiki branding
- **Enter Wiki** and **Admin Login** buttons
- **Professional styling** with gradient background
- **Feature cards** explaining the wiki functionality

## 🔧 Alternative Test URLs

If `/wiki-app/` still doesn't work, try these URLs directly:

1. **http://localhost:8080/wiki-app/index.jsp** (Direct JSP access)
2. **http://localhost:8080/wiki-app/home** (Wiki home page)
3. **http://localhost:8080/wiki-app/articles** (Articles listing)

## 📞 If Still Having Issues

If you're still getting 404 errors, check:

1. **Tomcat Logs**: Look at `logs/catalina.out` for error messages
2. **WAR Deployment**: Verify the WAR file expanded into a `wiki-app` folder
3. **Port Number**: Make sure Tomcat is running on port 8080
4. **File Permissions**: Ensure Tomcat can read/write in webapps directory

## 💡 Quick Debug Commands

```cmd
# Check if Tomcat is running on port 8080
netstat -an | findstr :8080

# List files in Tomcat webapps
dir "C:\path\to\tomcat\webapps"

# Check if wiki-app folder was created
dir "C:\path\to\tomcat\webapps\wiki-app"
```

The main fix has been applied - you just need to redeploy the updated WAR file! 🎉