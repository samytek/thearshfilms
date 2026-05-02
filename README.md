# The Arsh Films Atelier - Backend

Spring Boot backend service for The Arsh Films Atelier contact form and email functionality.

## Features

- REST API for contact enquiries
- Email sending with HTML templates using Thymeleaf
- Environment-based configuration (local/prod)
- CORS configuration for frontend integration
- Input validation
- Comprehensive logging

## Prerequisites

- Java 17 or higher
- Maven 3.6+
- Gmail account with App Password (for email functionality)

## Email Setup (IMPORTANT)

**Before running the application, you MUST set up Gmail App Password:**

1. Read `EMAIL_SETUP.md` for detailed instructions
2. Enable 2-Factor Authentication on your Gmail account
3. Generate an App Password at: https://myaccount.google.com/apppasswords
4. Update `application-local.properties` or set environment variables

**Quick Setup:**
```bash
# Copy environment template
cp ../.env.example .env

# Edit .env with your Gmail App Password
# MAIL_PASSWORD=your-16-char-app-password
```

## Environment Setup

### 1. Clone and Setup

```bash
git clone <your-repo-url>
cd thearshfilms
```

### 2. Environment Variables

Create environment variables for email configuration:

#### For Local Development:
```bash
export MAIL_USERNAME=your-email@gmail.com
export MAIL_PASSWORD=your-app-password
export SPRING_PROFILES_ACTIVE=local
```

#### For Production:
```bash
export MAIL_USERNAME=your-production-email@gmail.com
export MAIL_PASSWORD=your-production-app-password
export SPRING_PROFILES_ACTIVE=prod
export SERVER_PORT=8080
export CORS_ALLOWED_ORIGINS=https://yourdomain.com,https://www.yourdomain.com
```

### 3. Gmail App Password Setup

1. Enable 2-Factor Authentication on your Google account
2. Go to [Google App Passwords](https://myaccount.google.com/apppasswords)
3. Generate an App Password for "Mail"
4. Use this 16-character password (no spaces) as `MAIL_PASSWORD`

## Running the Application

### Local Development

#### Option 1: Using the convenience script (Recommended)
```bash
# Windows
run-local.bat

# Linux/Mac
chmod +x run-local.sh
./run-local.sh
```

#### Option 2: Manual setup
```bash
# 1. Copy environment template
cp ../.env.example .env

# 2. Edit .env with your email credentials
# Update MAIL_USERNAME and MAIL_PASSWORD

# 3. Run with Maven
./mvnw spring-boot:run -Dspring-boot.run.profiles=local

# Or with environment variables
SPRING_PROFILES_ACTIVE=local ./mvnw spring-boot:run
```

### Production
```bash
# Using Maven
mvn spring-boot:run -Dspring-boot.run.profiles=prod

# Or build and run JAR
mvn clean package -Dspring.profiles.active=prod
java -jar target/thearshfilms-0.0.1-SNAPSHOT.jar --spring.profiles.active=prod
```

## Environment Variables

The application requires email configuration. You can provide these in several ways:

### 1. Environment Variables (Recommended for production)
```bash
export MAIL_USERNAME=your-email@gmail.com
export MAIL_PASSWORD=your-16-char-app-password
```

### 2. .env file (For local development)
```bash
cp .env.example .env
# Edit .env with your credentials
```

### 3. Spring Boot properties
The application will use these sources in order:
1. Command line arguments
2. Environment variables (MAIL_USERNAME, MAIL_PASSWORD)
3. .env file
4. application-{profile}.properties defaults
5. application.properties defaults

## Troubleshooting

### "Could not resolve placeholder 'MAIL_USERNAME'"
- **Cause**: Email credentials not configured
- **Solution**: Set MAIL_USERNAME and MAIL_PASSWORD environment variables or update .env file

### Email not sending
- Verify Gmail App Password is correct (16 characters, no spaces)
- Check Gmail security settings
- Review application logs for SMTP errors

### CORS errors
- Ensure CORS_ALLOWED_ORIGINS includes your frontend URL
- For local development: `http://localhost:4200`
- For production: `https://yourdomain.com`

## API Endpoints

### POST /api/enquiries
Send a contact enquiry.

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "phone": "+1234567890",
  "services": "Photography",
  "eventDate": "2024-12-31",
  "guestCount": "50",
  "location": "Mumbai",
  "message": "Additional details..."
}
```

**Response:**
```json
{
  "message": "Enquiry sent successfully"
}
```

## Configuration Files

- `application.properties` - Base configuration
- `application-local.properties` - Local development overrides
- `application-prod.properties` - Production configuration

## Email Template

The email template is located at `src/main/resources/templates/enquiry-email.html` and uses Thymeleaf for dynamic content.

## Deployment

### Option 1: Standalone Backend
Deploy the Spring Boot application to your preferred cloud platform (Heroku, AWS, DigitalOcean, etc.).

### Option 2: Combined with Frontend
For a monolithic deployment, you can serve the Angular frontend from Spring Boot by:
1. Building the Angular app: `ng build --configuration=production`
2. Copying `dist/thearshfilms_FE/browser/*` to `src/main/resources/static/`
3. Deploying the Spring Boot application

## Security Notes

- Never commit email credentials to version control
- Use environment variables for all sensitive configuration
- Consider using a dedicated email service (SendGrid, Mailgun) for production
- Enable HTTPS in production environment

## Monitoring

Check application logs for email sending status:
- Successful sends: `INFO` level logs
- Failures: `ERROR` level logs with stack traces

## Troubleshooting

### Email Not Sending
1. Verify Gmail credentials and App Password
2. Check firewall settings for SMTP port 587
3. Review application logs for detailed error messages

### CORS Issues
1. Verify `CORS_ALLOWED_ORIGINS` environment variable
2. Check that frontend is calling the correct API URL
3. Ensure HTTPS is properly configured in production