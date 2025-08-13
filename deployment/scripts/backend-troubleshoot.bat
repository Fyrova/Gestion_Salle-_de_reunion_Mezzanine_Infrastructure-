@echo off
echo ========================================
echo EDBM Backend Troubleshooting Script
echo ========================================

echo.
echo 1. Checking Docker status...
docker --version
if %errorlevel% neq 0 (
    echo ERROR: Docker is not installed or not in PATH
    pause
    exit /b 1
)

echo.
echo 2. Stopping existing containers...
docker-compose down

echo.
echo 3. Checking PostgreSQL...
docker-compose up -d postgresql
timeout /t 10 /nobreak

echo.
echo 4. Checking PostgreSQL health...
docker-compose exec postgresql pg_isready -U postgres
if %errorlevel% neq 0 (
    echo ERROR: PostgreSQL failed to start
    docker-compose logs postgresql
    pause
    exit /b 1
)

echo.
echo 5. Rebuilding backend...
docker-compose build --no-cache backend

echo.
echo 6. Starting backend...
docker-compose up -d backend

echo.
echo 7. Waiting for backend to start...
timeout /t 30 /nobreak

echo.
echo 8. Checking backend status...
docker-compose ps

echo.
echo 9. Checking backend logs...
docker-compose logs --tail=50 backend

echo.
echo 10. Testing backend endpoint...
curl -I http://localhost:8080/auth/login || echo "Backend not responding"

echo.
echo ========================================
echo Troubleshooting complete!
echo If backend is still not working, check:
echo - Docker logs: docker-compose logs backend
echo - PostgreSQL logs: docker-compose logs postgresql
echo ========================================
pause
