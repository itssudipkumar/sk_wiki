# VS Code Tomcat Deployment Fix

## Problem Identified:
The VS Code Tomcat extension deployed your application but **didn't include the compiled Java classes**. This is why you're getting `ClassNotFoundException`.

## Quick Fix Steps:

### Step 1: Stop the Tomcat Server in VS Code
1. Open VS Code Command Palette (`Ctrl+Shift+P`)
2. Type: `Tomcat: Stop Server`
3. Select your Tomcat server and stop it

### Step 2: Clean the Deployment
1. Delete the deployed application:
   ```powershell
   Remove-Item -Recurse -Force "c:\Users\foryo\AppData\Roaming\Code\User\workspaceStorage\58fe8ac8f4eac3f732757b71ed145945\adashen.vscode-tomcat\tomcat\apache-tomcat-9.0.110\webapps\webapp"
   ```

### Step 3: Build Your Project First
1. In VS Code terminal, run:
   ```powershell
   mvn clean compile
   ```

### Step 4: Deploy the WAR File Instead
1. Build the WAR file:
   ```powershell
   mvn package
   ```
2. Copy the WAR file to Tomcat webapps:
   ```powershell
   Copy-Item "target\wiki-app.war" "c:\Users\foryo\AppData\Roaming\Code\User\workspaceStorage\58fe8ac8f4eac3f732757b71ed145945\adashen.vscode-tomcat\tomcat\apache-tomcat-9.0.110\webapps\"
   ```

### Step 5: Start Tomcat
1. Open Command Palette (`Ctrl+Shift+P`)
2. Type: `Tomcat: Start Server`
3. Select your server

### Step 6: Test
- URL will be: `http://localhost:8080/wiki-app/` (not `/webapp/`)
- Login: `http://localhost:8080/wiki-app/login`

## Alternative: Use Command Line Deployment

If VS Code extension keeps causing issues, you can deploy manually:

1. **Find your Tomcat installation**: `c:\apache-tomcat-9.0.110`
2. **Stop VS Code Tomcat**: Use Command Palette
3. **Deploy to main Tomcat**:
   ```powershell
   # Stop any running Tomcat
   & "c:\apache-tomcat-9.0.110\bin\shutdown.bat"
   
   # Clean webapps
   Remove-Item -Force "c:\apache-tomcat-9.0.110\webapps\wiki-app.war" -ErrorAction SilentlyContinue
   Remove-Item -Recurse -Force "c:\apache-tomcat-9.0.110\webapps\wiki-app" -ErrorAction SilentlyContinue
   
   # Deploy new WAR
   Copy-Item "target\wiki-app.war" "c:\apache-tomcat-9.0.110\webapps\"
   
   # Start Tomcat
   & "c:\apache-tomcat-9.0.110\bin\startup.bat"
   ```

## Verification Commands:
```powershell
# Check if classes are deployed
dir "path\to\webapps\wiki-app\WEB-INF\classes\edu\mp\wiki\controller\WikiHomeServlet.class"

# Check Tomcat logs
Get-Content "path\to\tomcat\logs\catalina.out" -Tail 20
```

## Why This Happened:
- VS Code Tomcat extension sometimes deploys source files directly
- It didn't trigger Maven compilation
- Your Java classes weren't included in the deployment
- The extension is more suitable for simple projects

## Recommendation:
Use the WAR file deployment method for production-like deployment with all dependencies and compiled classes.