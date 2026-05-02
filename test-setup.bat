@echo off
REM Quick Email Setup Test
REM Run this to test your Gmail App Password

echo ========================================
echo  QUICK EMAIL SETUP TEST
echo ========================================
echo.
echo This will test if your Gmail App Password works.
echo.
echo Make sure you've set your App Password first:
echo $env:MAIL_PASSWORD = "your-16-char-app-password"
echo.
echo Press any key to test...
pause >nul

echo.
powershell -ExecutionPolicy Bypass -File quick-test.ps1

echo.
echo If the test FAILED:
echo 1. Go to https://myaccount.google.com/apppasswords
echo 2. Generate a NEW App Password
echo 3. Set it: $env:MAIL_PASSWORD = "new-password"
echo 4. Run this test again
echo.
pause