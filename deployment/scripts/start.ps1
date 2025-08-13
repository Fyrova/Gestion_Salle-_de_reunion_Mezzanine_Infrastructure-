# Script de démarrage rapide pour EDBM Meeting Room Management (Windows PowerShell)
# Ce script automatise le déploiement local avec Docker

Write-Host "🚀 Démarrage de l'application EDBM Meeting Room Management..." -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green

# Vérifier si Docker est installé
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Docker n'est pas installé. Veuillez installer Docker Desktop." -ForegroundColor Red
    exit 1
}

# Vérifier si Docker Compose est installé
if (-not (Get-Command docker-compose -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Docker Compose n'est pas installé." -ForegroundColor Red
    exit 1
}

# Vérifier si Docker est en cours d'exécution
try {
    docker info | Out-Null
    Write-Host "✅ Docker et Docker Compose sont disponibles" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker n'est pas en cours d'exécution. Veuillez démarrer Docker Desktop." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Nettoyer les conteneurs existants
Write-Host "🧹 Nettoyage des conteneurs existants..." -ForegroundColor Yellow
docker-compose down -v 2>$null

# Construire et lancer les services
Write-Host "🏗️  Construction et lancement des services..." -ForegroundColor Yellow
docker-compose up --build -d

# Attendre que les services soient prêts
Write-Host "⏳ Attente du démarrage des services..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Vérifier l'état des services
Write-Host ""
Write-Host "📊 État des services:" -ForegroundColor Cyan
docker-compose ps

# Afficher les URLs d'accès
Write-Host ""
Write-Host "🌐 Services disponibles:" -ForegroundColor Cyan
Write-Host "   Frontend: http://localhost:3000" -ForegroundColor Yellow
Write-Host "   Backend API: http://localhost:8080" -ForegroundColor Yellow
Write-Host "   Postgresql:http://localhost:3306" -ForegroundColor Yellow
Write-Host ""
Write-Host "📋 Pour voir les logs: docker-compose logs -f" -ForegroundColor Gray
Write-Host "🛑 Pour arrêter: docker-compose down" -ForegroundColor Gray
Write-Host "✅ Déploiement terminé avec succès!" -ForegroundColor Green

# Option pour ouvrir automatiquement le navigateur
$openBrowser = Read-Host "Voulez-vous ouvrir le frontend dans votre navigateur ? (o/n)"
if ($openBrowser -eq "o" -or $openBrowser -eq "O") {
    Start-Process "http://localhost:3000"
}
