@echo off
echo ================================
echo Melbourne Polytechnic Wiki Build
echo ================================
echo.

echo Step 1: Cleaning previous build...
call mvn clean
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven clean failed!
    pause
    exit /b 1
)

echo.
echo Step 2: Compiling the application...
call mvn compile
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven compile failed!
    pause
    exit /b 1
)

echo.
echo Step 3: Packaging the application...
call mvn package
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven package failed!
    pause
    exit /b 1
)

echo.
echo ================================
echo Build completed successfully!
echo ================================
echo.
echo WAR file location: target/wiki-app.war
echo.
echo Next steps:
echo 1. Make sure MySQL is running
echo 2. Run the database setup script (database-setup.sql)
echo 3. Deploy the WAR file to Tomcat
echo 4. Access: http://localhost:8080/wiki-app/
echo.
pause