#!/bin/bash
echo "Starting EDBM Meeting Room Management Backend..."

# Check if PostgreSQL is running
if ! pg_isready -h localhost -p 5432 -U postgres > /dev/null 2>&1; then
    echo "PostgreSQL is not running. Starting PostgreSQL..."
    # For Windows with PostgreSQL installed
    pg_ctl -D "C:\Program Files\PostgreSQL\15\data" start
    sleep 5
fi

# Navigate to backend directory
cd edbm-meeting-room-management-backend/demo

# Check if Maven is available
if command -v mvn &> /dev/null; then
    echo "Building and starting Spring Boot application..."
    mvn spring-boot:run
elif command -v ./mvnw &> /dev/null; then
    echo "Building and starting Spring Boot application with Maven wrapper..."
    ./mvnw spring-boot:run
else
    echo "Maven not found. Please install Maven or use the Maven wrapper."
    exit 1
fi
