#!/bin/bash
# The Arsh Films Atelier - Local Development Script
# This script helps you run the backend with proper environment variables

echo "========================================"
echo " The Arsh Films Atelier - Backend Setup"
echo "========================================"
echo

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "WARNING: .env file not found!"
    echo "Please copy .env.example to .env and update your email credentials."
    echo
    echo "Continuing with default values (may not work for email)..."
    echo
fi

echo "Starting Spring Boot application with local profile..."
echo

# Load environment variables from .env file if it exists
if [ -f ".env" ]; then
    export $(grep -v '^#' .env | xargs)
fi

# Run the application
./mvnw spring-boot:run -Dspring-boot.run.profiles=local

echo
echo "Application stopped."