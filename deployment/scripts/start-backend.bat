@echo off
echo Starting EDBM Meeting Room Management Backend...

REM Check if PostgreSQL is running
pg_isready -h localhost -p 5432 -U postgres > nul 2>&1
if %errorlevel% neq 0 (
    echo PostgreSQL is not running. Please start PostgreSQL service first.
    pause
    exit /b 1
)

REM Navigate to backend directory
cd edbm-meeting-room-management-backend\demo

REM Check if Maven is available
where mvn >nul 2>&1
if %errorlevel% equ 0 (
    echo Building and starting Spring Boot application...
    mvn spring-boot:run
) else (
    echo Maven not found. Using Maven wrapper...
    mvnw.cmd spring-boot:run
)

pause
