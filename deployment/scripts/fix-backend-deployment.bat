@echo off
echo Fixing EDBM Backend Deployment...

echo.
echo 1. Stopping existing containers...
docker-compose down

echo.
echo 2. Cleaning up Docker resources...
docker system prune -f

echo.
echo 3. Rebuilding backend container...
docker-compose build backend

echo.
echo 4. Starting services with health checks...
docker-compose up -d

echo.
echo 5. Waiting for services to be ready...
timeout /t 30 /nobreak

echo.
echo 6. Checking backend health...
docker-compose ps

echo.
echo 7. Testing backend endpoint...
curl -I http://localhost:8080/auth/login || echo "Backend not responding"

echo.
echo If backend is still not working, check logs:
echo docker-compose logs backend

pause
