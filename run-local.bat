@echo off
REM The Arsh Films Atelier - Local Development Script
REM This script helps you run the backend with proper environment variables

echo ========================================
echo  The Arsh Films Atelier - Backend Setup
echo ========================================
echo.

REM Check if .env file exists
if not exist ".env" (
    echo WARNING: .env file not found!
    echo Please copy .env.example to .env and update your email credentials.
    echo.
    echo Continuing with default values (may not work for email)...
    echo.
)

echo Starting Spring Boot application with local profile...
echo.

REM Run the application
.\mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=local

echo.
echo Application stopped.
pause