@echo off
REM Test Email Configuration
REM This script tests if your Gmail App Password is working

echo ========================================
echo  Email Configuration Test
echo ========================================
echo.

echo Testing email configuration...
echo.

REM Run a quick test to see if the app starts and can authenticate
.\mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=local -Dspring-boot.run.arguments=--spring.mail.test-connection=true > email-test.log 2>&1

echo Test completed. Check email-test.log for results.
echo.
echo If you see "Authentication failed" errors, your App Password is incorrect.
echo Follow EMAIL_SETUP.md to generate a new App Password.
echo.
pause