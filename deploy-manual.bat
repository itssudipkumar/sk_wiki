@echo off
echo.
echo ========================================
echo    Wiki App Manual Deployment Script
echo ========================================
echo.

REM Stop VS Code Tomcat (you need to do this manually in VS Code)
echo 1. Please stop Tomcat in VS Code first:
echo    - Press Ctrl+Shift+P
echo    - Type: "Tomcat: Stop Server"
echo    - Stop the server
echo.
pause

REM Build the project
echo Building the project...
call mvn clean package

if %ERRORLEVEL% NEQ 0 (
    echo Build failed! Please check the errors.
    pause
    exit /b 1
)

REM Deploy to main Tomcat
set TOMCAT_HOME=c:\apache-tomcat-9.0.110
set WEBAPPS_DIR=%TOMCAT_HOME%\webapps

echo.
echo Deploying to main Tomcat at: %TOMCAT_HOME%
echo.

REM Stop main Tomcat if running
echo Stopping main Tomcat...
if exist "%TOMCAT_HOME%\bin\shutdown.bat" (
    call "%TOMCAT_HOME%\bin\shutdown.bat"
    timeout /t 5 /nobreak > nul
)

REM Clean old deployment
echo Cleaning old deployment...
if exist "%WEBAPPS_DIR%\wiki-app.war" del /f "%WEBAPPS_DIR%\wiki-app.war"
if exist "%WEBAPPS_DIR%\wiki-app" rmdir /s /q "%WEBAPPS_DIR%\wiki-app"

REM Deploy new WAR
echo Deploying new WAR file...
copy "target\wiki-app.war" "%WEBAPPS_DIR%\"

REM Start Tomcat
echo Starting Tomcat...
call "%TOMCAT_HOME%\bin\startup.bat"

echo.
echo ========================================
echo    Deployment Complete!
echo ========================================
echo.
echo Your application should be available at:
echo   http://localhost:8080/wiki-app/
echo.
echo Admin login at:
echo   http://localhost:8080/wiki-app/login
echo   Username: admin
echo   Password: password
echo.
echo Press any key to open the application...
pause

REM Open browser
start http://localhost:8080/wiki-app/

echo Done!