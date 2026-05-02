@echo off
REM Email Authentication Test
REM This script tests your Gmail SMTP authentication

echo ========================================
echo  GMAIL SMTP AUTHENTICATION TEST
echo ========================================
echo.

echo Current Configuration:
echo Email: samshaikh889844@gmail.com
echo Password: [SET VIA ENVIRONMENT VARIABLE]
echo.
echo If authentication fails, try these steps:
echo.
echo 1. REGENERATE APP PASSWORD:
echo    - Go to: https://myaccount.google.com/apppasswords
echo    - Delete any existing "The Arsh Films" password
echo    - Create NEW App Password for "The Arsh Films"
echo    - Copy the 16-character password (NO SPACES)
echo.
echo 2. SET ENVIRONMENT VARIABLE:
echo    set MAIL_PASSWORD=your-new-16-char-password
echo.
echo 3. TEST AGAIN:
echo    Run this script again
echo.
echo Press any key to start test...
pause >nul

echo.
echo Testing authentication...
echo.

REM Test with a simple SMTP connection
powershell -Command "& {try { $smtp = New-Object Net.Mail.SmtpClient('smtp.gmail.com', 587); $smtp.EnableSsl = $true; $smtp.Credentials = New-Object System.Net.NetworkCredential('samshaikh889844@gmail.com', $env:MAIL_PASSWORD); $smtp.Send('test@example.com', 'test@example.com', 'Test', 'Test'); Write-Host 'SUCCESS: Authentication works!' -ForegroundColor Green} catch {Write-Host 'FAILED: Authentication failed. Check your App Password.' -ForegroundColor Red; Write-Host $_.Exception.Message}}"

echo.
echo Test completed.
echo.
pause