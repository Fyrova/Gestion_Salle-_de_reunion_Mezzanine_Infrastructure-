@echo off
echo 🚀 Fixing deployment issues...

REM Create backup
copy docker-compose.yml docker-compose.yml.backup

REM Update backend CORS configuration
echo Updating backend CORS configuration...
cd edbm-meeting-room-management-backend\demo\src\main\java\edbm\salle\demo\config

echo package edbm.salle.demo.config; > WebConfig.java
echo. >> WebConfig.java
echo import org.springframework.context.annotation.Configuration; >> WebConfig.java
echo import org.springframework.web.servlet.config.annotation.CorsRegistry; >> WebConfig.java
echo import org.springframework.web.servlet.config.annotation.WebMvcConfigurer; >> WebConfig.java
echo. >> WebConfig.java
echo @Configuration >> WebConfig.java
echo public class WebConfig implements WebMvcConfigurer { >> WebConfig.java
echo. >> WebConfig.java
echo     @Override >> WebConfig.java
echo     public void addCorsMappings(CorsRegistry registry) { >> WebConfig.java
echo         registry.addMapping("/**") >> WebConfig.java
echo                 .allowedOrigins( >> WebConfig.java
echo                     "http://localhost:3000", >> WebConfig.java
echo                     "http://frontend:3000", >> WebConfig.java
echo                     "http://localhost", >> WebConfig.java
echo                     "http://backend:8080" >> WebConfig.java
echo                 ) >> WebConfig.java
echo                 .allowedMethods("GET", "POST", "PUT", "DELETE", "OPTIONS") >> WebConfig.java
echo                 .allowedHeaders("*") >> WebConfig.java
echo                 .allowCredentials(true); >> WebConfig.java
echo     } >> WebConfig.java
echo } >> WebConfig.java

cd ..\..\..\..\..\..\..\..\..

echo ✅ Configuration updated!
echo 🔄 Restarting services...

REM Stop and restart services
docker-compose down
docker-compose build --no-cache
docker-compose up -d

echo ⏳ Waiting for services to start...
timeout /t 30 /nobreak

echo 📋 Checking service status...
docker-compose ps

echo 📋 Checking backend logs...
docker-compose logs backend --tail=20

echo 📋 Checking frontend logs...
docker-compose logs frontend --tail=20

echo ✅ Deployment fix complete!
echo 🌐 Frontend should be accessible at: http://localhost:3000
echo 🔧 Backend API should be accessible at: http://localhost:8080
pause
