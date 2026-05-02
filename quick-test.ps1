# Quick Email Test
# Run this after setting your correct App Password

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " QUICK EMAIL AUTHENTICATION TEST" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if password is set
if (-not $env:MAIL_PASSWORD) {
    Write-Host "❌ ERROR: MAIL_PASSWORD environment variable not set!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Set it first:" -ForegroundColor Yellow
    Write-Host '$env:MAIL_PASSWORD = "your-16-char-app-password"' -ForegroundColor White
    exit 1
}

Write-Host "Testing with email: samshaikh889844@gmail.com" -ForegroundColor White
Write-Host "Password length: $($env:MAIL_PASSWORD.Length) characters" -ForegroundColor White
Write-Host ""

try {
    # Create SMTP client
    $smtp = New-Object Net.Mail.SmtpClient('smtp.gmail.com', 587)
    $smtp.EnableSsl = $true
    $smtp.Timeout = 10000
    $smtp.Credentials = New-Object System.Net.NetworkCredential('samshaikh889844@gmail.com', $env:MAIL_PASSWORD)

    # Try to authenticate by attempting to send (will fail but tests auth)
    $smtp.Send('test@example.com', 'test@example.com', 'Test', 'Test')

    Write-Host "✅ SUCCESS: Authentication works!" -ForegroundColor Green
    Write-Host "Your App Password is correct." -ForegroundColor Green
    Write-Host ""
    Write-Host "Now start your application:" -ForegroundColor Cyan
    Write-Host ".\mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=local" -ForegroundColor White

} catch {
    Write-Host "❌ FAILED: Authentication failed" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "Troubleshooting:" -ForegroundColor Yellow
    Write-Host "1. Make sure you copied the App Password correctly (no spaces)" -ForegroundColor Yellow
    Write-Host "2. Try regenerating the App Password" -ForegroundColor Yellow
    Write-Host "3. Verify 2FA is enabled on your Gmail account" -ForegroundColor Yellow
    Write-Host "4. Check that you're using samshaikh889844@gmail.com" -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Press Enter to exit"