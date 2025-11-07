# Manual Deployment Guide

## The Error You're Seeing
```
ClassNotFoundException: edu.mp.wiki.controller.WikiHomeServlet
```

This means Tomcat is trying to load an old version of your application where the WikiHomeServlet class doesn't exist or wasn't compiled properly.

## Solution: Redeploy the Application

### Step 1: Build the Project
```powershell
mvn clean package
```

### Step 2: Stop Tomcat
- If using Tomcat Manager: Go to http://localhost:8080/manager and stop the wiki-app
- If using command line: Run `shutdown.bat` in your Tomcat bin directory
- If using IDE: Stop the server from your IDE

### Step 3: Remove Old Deployment
Navigate to your Tomcat webapps directory (usually `C:\apache-tomcat-x.x.x\webapps\`) and:
1. Delete the `wiki-app` folder (if it exists)
2. Delete the `wiki-app.war` file (if it exists)

### Step 4: Deploy New WAR File
1. Copy `target\wiki-app.war` from your project directory
2. Paste it into Tomcat's `webapps` directory
3. Tomcat will automatically extract it when started

### Step 5: Start Tomcat
- Start Tomcat using `startup.bat` or your IDE
- Wait for deployment to complete (check logs)

### Step 6: Test the Application
1. Go to: http://localhost:8080/wiki-app/
2. Try the login: http://localhost:8080/wiki-app/login
3. Test admin access with the credentials from the setup guide

## Alternative: Use the PowerShell Script
Run the `deploy.ps1` script after updating the TOMCAT_HOME path:
```powershell
.\deploy.ps1
```

## Troubleshooting

### If you still get ClassNotFoundException:
1. Check Tomcat logs in `logs\catalina.out` or `logs\localhost.log`
2. Verify the WAR file was extracted properly
3. Check that all .class files exist in `webapps\wiki-app\WEB-INF\classes\`
4. Restart Tomcat completely

### If you can't find your Tomcat directory:
- Check your IDE settings
- Look for folders like `apache-tomcat-*` in Program Files
- Check environment variables like CATALINA_HOME

### If the build fails:
1. Check for compilation errors
2. Ensure all dependencies are available
3. Run `mvn clean` first to clear any cached issues

## Quick Verification Commands
```powershell
# Check if WAR file was created
dir target\wiki-app.war

# Check if WikiHomeServlet was compiled
dir target\classes\edu\mp\wiki\controller\WikiHomeServlet.class

# Check Tomcat webapps directory
dir "C:\apache-tomcat-*\webapps\"
```