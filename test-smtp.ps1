# Test Gmail SMTP Authentication
# Run this to verify your App Password works

param(
    [string]$AppPassword = $env:MAIL_PASSWORD
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " GMAIL SMTP AUTHENTICATION TEST" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if (-not $AppPassword) {
    Write-Host "ERROR: No App Password found!" -ForegroundColor Red
    Write-Host "Set it with: `$env:MAIL_PASSWORD = 'your-16-char-password'" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Or run: .\test-smtp.ps1 -AppPassword 'your-password-here'" -ForegroundColor Yellow
    exit 1
}

Write-Host "Testing authentication for: samshaikh889844@gmail.com" -ForegroundColor White
Write-Host "Using App Password: $($AppPassword.Length) characters" -ForegroundColor White
Write-Host ""

try {
    $smtp = New-Object Net.Mail.SmtpClient('smtp.gmail.com', 587)
    $smtp.EnableSsl = $true
    $smtp.Timeout = 10000
    $smtp.Credentials = New-Object System.Net.NetworkCredential('samshaikh889844@gmail.com', $AppPassword)

    # Try to send a test email (will fail but test auth)
    $smtp.Send('test@example.com', 'test@example.com', 'Test Subject', 'Test Body')

    Write-Host "✅ SUCCESS: Authentication works!" -ForegroundColor Green
    Write-Host "Your App Password is correct." -ForegroundColor Green

} catch {
    Write-Host "❌ FAILED: Authentication failed" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "Troubleshooting:" -ForegroundColor Yellow
    Write-Host "1. Make sure 2FA is enabled on your Gmail account" -ForegroundColor Yellow
    Write-Host "2. Regenerate App Password at: https://myaccount.google.com/apppasswords" -ForegroundColor Yellow
    Write-Host "3. Make sure you're using the App Password, not your regular password" -ForegroundColor Yellow
    Write-Host "4. Remove any spaces from the App Password" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')