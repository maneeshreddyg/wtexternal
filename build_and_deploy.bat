@echo off
setlocal

echo =========================================
echo Setting up EmployeeApp on Tomcat 9
echo =========================================

:: Set Paths
set TOMCAT_DIR=C:\Users\CSE-E130-Sys17\Downloads\apache-tomcat-9.0.117\apache-tomcat-9.0.117
set WEBAPPS_DIR=%TOMCAT_DIR%\webapps
set APP_DIR=%WEBAPPS_DIR%\EmployeeApp
set SRC_DIR=C:\Users\CSE-E130-Sys17\Desktop\WT-EXTERNAL2\EmployeeCRUD

echo 1. Creating folder structure in Tomcat...
if not exist "%APP_DIR%" mkdir "%APP_DIR%"
if not exist "%APP_DIR%\WEB-INF" mkdir "%APP_DIR%\WEB-INF"
if not exist "%APP_DIR%\WEB-INF\classes" mkdir "%APP_DIR%\WEB-INF\classes"
if not exist "%APP_DIR%\WEB-INF\lib" mkdir "%APP_DIR%\WEB-INF\lib"

echo 2. Copying JSP files...
copy /Y "%SRC_DIR%\*.jsp" "%APP_DIR%\" >nul

echo 3. Downloading MySQL JDBC Driver (Internet required)...
powershell -Command "Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.30/mysql-connector-java-8.0.30.jar' -OutFile '%APP_DIR%\WEB-INF\lib\mysql-connector-java-8.0.30.jar'"

echo 4. Compiling Java files...
javac -cp "%TOMCAT_DIR%\lib\servlet-api.jar" -d "%APP_DIR%\WEB-INF\classes" "%SRC_DIR%\*.java"

if %ERRORLEVEL% neq 0 (
    echo.
    echo ERROR: Compilation failed! Make sure JDK is installed and added to your PATH.
    pause
    exit /b
)

echo.
echo =========================================
echo SUCCESS! Application deployed successfully!
echo =========================================
echo.
echo Now, follow these steps:
echo 1. Open MySQL and run the code inside 'database.sql' to create the table.
echo 2. Go to %TOMCAT_DIR%\bin and double-click "startup.bat" to start the server.
echo 3. Open your browser and go to http://localhost:8080/EmployeeApp/list
echo.
