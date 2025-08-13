@echo off
REM Script de démarrage rapide pour EDBM Meeting Room Management (Windows CMD)
REM Ce script automatise le déploiement local avec Docker

echo 🚀 Démarrage de l'application EDBM Meeting Room Management...
echo ============================================================

REM Vérifier si Docker est installé
docker --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker n'est pas installé. Veuillez installer Docker Desktop.
    pause
    exit /b 1
)

REM Vérifier si Docker Compose est installé
docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker Compose n'est pas installé.
    pause
    exit /b 1
)

REM Vérifier si Docker est en cours d'exécution
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker n'est pas en cours d'exécution. Veuillez démarrer Docker Desktop.
    pause
    exit /b 1
)

echo ✅ Docker et Docker Compose sont disponibles
echo.

REM Nettoyer les conteneurs existants
echo 🧹 Nettoyage des conteneurs existants...
docker-compose down -v 2>nul

REM Construire et lancer les services
echo 🏗️  Construction et lancement des services...
docker-compose up --build -d

REM Attendre que les services soient prêts
echo ⏳ Attente du démarrage des services...
timeout /t 30 /nobreak >nul

REM Vérifier l'état des services
echo.
echo 📊 État des services:
docker-compose ps

REM Afficher les URLs d'accès
echo.
echo 🌐 Services disponibles:
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:8080
echo    Postgresql : http://localhost:3306
echo.
echo 📋 Pour voir les logs: docker-compose logs -f
echo 🛑 Pour arrêter: docker-compose down
echo.
echo ✅ Déploiement terminé avec succès!
pause
