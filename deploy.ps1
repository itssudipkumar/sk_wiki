# Tomcat Deployment Script for Windows
# Run this script to deploy the updated wiki-app

# Step 1: Build the project
Write-Host "Building the project..." -ForegroundColor Green
mvn clean package

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build successful!" -ForegroundColor Green
    
    # Step 2: Define Tomcat path (update this to match your Tomcat installation)
    $TOMCAT_HOME = "C:\apache-tomcat-9.0.110"  # Update this path
    $WEBAPPS_DIR = "$TOMCAT_HOME\webapps"
    $WAR_FILE = "target\wiki-app.war"
    
    # Check if Tomcat directory exists
    if (Test-Path $TOMCAT_HOME) {
        Write-Host "Tomcat found at: $TOMCAT_HOME" -ForegroundColor Green
        
        # Step 3: Stop Tomcat (if running)
        Write-Host "Stopping Tomcat..." -ForegroundColor Yellow
        try {
            & "$TOMCAT_HOME\bin\shutdown.bat"
            Start-Sleep -Seconds 5
        } catch {
            Write-Host "Tomcat may not be running or failed to stop." -ForegroundColor Yellow
        }
        
        # Step 4: Remove old deployment
        $OLD_APP_DIR = "$WEBAPPS_DIR\wiki-app"
        $OLD_WAR = "$WEBAPPS_DIR\wiki-app.war"
        
        if (Test-Path $OLD_APP_DIR) {
            Write-Host "Removing old application directory..." -ForegroundColor Yellow
            Remove-Item -Recurse -Force $OLD_APP_DIR
        }
        
        if (Test-Path $OLD_WAR) {
            Write-Host "Removing old WAR file..." -ForegroundColor Yellow
            Remove-Item -Force $OLD_WAR
        }
        
        # Step 5: Copy new WAR file
        if (Test-Path $WAR_FILE) {
            Write-Host "Deploying new WAR file..." -ForegroundColor Green
            Copy-Item $WAR_FILE $WEBAPPS_DIR
            
            # Step 6: Start Tomcat
            Write-Host "Starting Tomcat..." -ForegroundColor Green
            Start-Process -FilePath "$TOMCAT_HOME\bin\startup.bat" -NoNewWindow
            
            Write-Host "Deployment complete!" -ForegroundColor Green
            Write-Host "Your application should be available at: http://localhost:8080/wiki-app/" -ForegroundColor Cyan
            Write-Host "Admin login: http://localhost:8080/wiki-app/login" -ForegroundColor Cyan
        } else {
            Write-Host "WAR file not found: $WAR_FILE" -ForegroundColor Red
        }
    } else {
        Write-Host "Tomcat not found at: $TOMCAT_HOME" -ForegroundColor Red
        Write-Host "Please update the TOMCAT_HOME variable in this script." -ForegroundColor Yellow
    }
} else {
    Write-Host "Build failed! Please check the errors above." -ForegroundColor Red
}