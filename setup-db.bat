@REM Blood Bank Management System - MySQL Setup
@REM Run this batch file to initialize the database
@REM Requires MySQL to be installed and added to PATH

@echo off
echo Installing Blood Bank Management System Database...
echo.

REM Change to script directory
cd /d "%~dp0"

REM Execute SQL file with MySQL
mysql -u root -p < setup.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [SUCCESS] Database setup completed!
    echo Default Admin: admin / admin123
    echo Default User: user / user123
    pause
) else (
    echo.
    echo [ERROR] Database setup failed. Make sure MySQL is installed and running.
    echo.
    echo To install MySQL:
    echo 1. Download: https://dev.mysql.com/downloads/mysql/
    echo 2. Run installer and complete setup
    echo 3. Add MySQL bin folder to system PATH
    echo 4. Run this batch file again
    pause
)
