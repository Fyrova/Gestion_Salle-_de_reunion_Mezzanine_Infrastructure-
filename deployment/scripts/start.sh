#!/bin/bash

# Script de démarrage rapide pour EDBM Meeting Room Management
# Ce script automatise le déploiement local avec Docker

echo "🚀 Démarrage de l'application EDBM Meeting Room Management..."
echo "============================================================"

# Vérifier si Docker est installé
if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé. Veuillez installer Docker Desktop."
    exit 1
fi

# Vérifier si Docker Compose est installé
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose n'est pas installé."
    exit 1
fi

# Vérifier si Docker est en cours d'exécution
if ! docker info &> /dev/null; then
    echo "❌ Docker n'est pas en cours d'exécution. Veuillez démarrer Docker Desktop."
    exit 1
fi

echo "✅ Docker et Docker Compose sont disponibles"
echo ""

# Nettoyer les conteneurs existants
echo "🧹 Nettoyage des conteneurs existants..."
docker-compose down -v 2>/dev/null || true

# Construire et lancer les services
echo "🏗️  Construction et lancement des services..."
docker-compose up --build -d

# Attendre que les services soient prêts
echo "⏳ Attente du démarrage des services..."
sleep 30

# Vérifier l'état des services
echo ""
echo "📊 État des services:"
docker-compose ps

# Afficher les URLs d'accès
echo ""
echo "🌐 Services disponibles:"
echo "   Frontend: http://localhost:3000"
echo "   Backend API: http://localhost:8080"
echo "   postgreSQL: http://localhost:3306"
echo ""
echo "📋 Pour voir les logs: docker-compose logs -f"
echo "🛑 Pour arrêter: docker-compose down"
echo ""
echo "✅ Déploiement terminé avec succès!"
