@echo off
REM Test Email After Fix
REM Run this after updating your App Password

echo ========================================
echo  TESTING EMAIL CONFIGURATION
echo ========================================
echo.

echo Make sure you've set your App Password first:
echo set MAIL_PASSWORD=your-16-char-app-password
echo.

timeout /t 3 >nul

echo Starting application for testing...
echo (Will run for 30 seconds, then stop)
echo.

start /B .\mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=local > test-output.log 2>&1
timeout /t 30 >nul
taskkill /f /im java.exe >nul 2>&1

echo.
echo Test completed. Check test-output.log for results.
echo Look for "Enquiry email sent successfully" or authentication errors.
echo.
echo If you see authentication errors, double-check your App Password.
echo.
pause