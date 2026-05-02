# The Arsh Films Atelier - Email Setup Guide

## Current Configuration Status

**Gmail Account:** samshaikh889844@gmail.com
**Status:** ❌ Authentication Failing (needs App Password)

## Gmail App Password Setup (REQUIRED)

Your email authentication is failing because Gmail requires an App Password for SMTP access.

### Step-by-Step Instructions:

1. **Enable 2-Factor Authentication (2FA) on Gmail:**
   - Go to: https://myaccount.google.com/security
   - Sign in with: **samshaikh889844@gmail.com**
   - Under "Signing in to Google", click "2-Step Verification"
   - Follow the steps to enable 2FA

2. **Generate App Password:**
   - Go to: https://myaccount.google.com/apppasswords
   - Sign in with: **samshaikh889844@gmail.com**
   - Under "Select app", choose "Mail"
   - Under "Select device", choose "Other (custom name)"
   - Enter "The Arsh Films" as the custom name
   - Click "Generate"

3. **Copy the App Password:**
   - Gmail will show you a 16-character password (no spaces)
   - Example: `abcd efgh ijkl mnop`
   - Copy this password exactly as shown

4. **Update Configuration - Choose ONE method:**

   **Method A: Environment Variable (Recommended)**
   ```cmd
   set MAIL_PASSWORD=your-16-char-app-password
   ```

   **Method B: Edit Properties File**
   - Open `src/main/resources/application-local.properties`
   - Replace `YOUR_NEW_APP_PASSWORD_HERE` with your 16-character App Password
   - Save the file

5. **Test Your App Password:**
   ```powershell
   # Set your password
   $env:MAIL_PASSWORD = "your-16-char-password"

   # Test authentication
   powershell -ExecutionPolicy Bypass -File quick-test.ps1
   ```

6. **Start Application:**
   ```cmd
   .\mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=local
   ```

## Troubleshooting Authentication Errors

### "535-5.7.8 Username and Password not accepted"

This error means your App Password is incorrect or not properly configured.

**Quick Fix Steps:**

1. **Delete Old App Password:**
   - Go to: https://myaccount.google.com/apppasswords
   - Find and delete any existing "The Arsh Films" password

2. **Create New App Password:**
   - Click "Generate" for a new App Password
   - Select "Mail" → "Other (custom name)" → "The Arsh Films"
   - Copy the 16-character password exactly (no spaces)

3. **Set Environment Variable:**
   ```cmd
   set MAIL_PASSWORD=abcd efgh ijkl mnop
   ```
   (Replace with your actual password)

4. **Test Authentication:**
   ```cmd
   powershell -ExecutionPolicy Bypass -File test-smtp.ps1
   ```

### Common Issues:

- **Spaces in App Password:** Gmail shows App Passwords with spaces, but you must remove them
- **Wrong Account:** Make sure you're signed into samshaikh889844@gmail.com
- **2FA Disabled:** App Passwords require 2-Factor Authentication
- **Expired Password:** App Passwords can expire; generate a new one
- **Case Sensitivity:** Email addresses are case-insensitive, but passwords are case-sensitive

### Test Scripts:

- **`test-smtp.bat`** - Windows batch file test
- **`test-smtp.ps1`** - PowerShell test script

Run these to verify your App Password works before starting the application.

## Security Notes

- App Passwords are specific to each application
- You can revoke App Passwords anytime from your Google account
- Never share your App Password or commit it to version control
- Use environment variables in production deployments