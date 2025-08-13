@echo off
echo 🚀 Fixing deployment with network connectivity issues...

REM Create backup
copy docker-compose.yml docker-compose.yml.backup

REM Update docker-compose to use local builds with network fixes
echo Updating Docker configuration...

REM Create a simple docker-compose override for network issues
echo services: > docker-compose.override.yml
echo   frontend: >> docker-compose.override.yml
echo     build: >> docker-compose.override.yml
echo       context: ./edbm-meeting-room-management-frontend >> docker-compose.override.yml
echo       dockerfile: Dockerfile.frontend >> docker-compose.override.yml
echo       args: >> docker-compose.override.yml
echo         - NPM_CONFIG_REGISTRY=https://registry.npmjs.org/ >> docker-compose.override.yml
echo         - NPM_CONFIG_FETCH_RETRIES=5 >> docker-compose.override.yml
echo     environment: >> docker-compose.override.yml
echo       - NEXT_PUBLIC_API_URL=http://localhost:8080 >> docker-compose.override.yml
echo       - NODE_ENV=development >> docker-compose.override.yml

REM Stop existing services
echo Stopping existing services...
docker-compose down

REM Try to build with network retry
echo Building services with network fixes...
docker-compose build --no-cache --progress=plain

IF %ERRORLEVEL% NEQ 0 (
    echo ⚠️ Build failed, trying alternative approach...
    
    REM Use pre-built approach
    echo Using pre-built approach...
    cd edbm-meeting-room-management-frontend
    
    REM Install dependencies locally first
    echo Installing frontend dependencies locally...
    npm install
    
    REM Build locally
    echo Building frontend locally...
    npm run build
    
    cd ..
    
    REM Update docker-compose to use local build
    echo Using local build...
    docker-compose -f docker-compose.yml up -d --build
) ELSE (
    echo ✅ Build successful, starting services...
    docker-compose up -d
)

echo ⏳ Waiting for services to start...
timeout /t 30 /nobreak

echo 📋 Checking service status...
docker-compose ps

echo 📋 Testing API endpoints...
curl -f http://localhost:8080/api/health || echo ⚠️ Backend health check failed
curl -f http://localhost:3000 || echo ⚠️ Frontend check failed

echo ✅ Deployment fix complete!
echo 🌐 Frontend: http://localhost:3000
echo 🔧 Backend: http://localhost:8080
pause
