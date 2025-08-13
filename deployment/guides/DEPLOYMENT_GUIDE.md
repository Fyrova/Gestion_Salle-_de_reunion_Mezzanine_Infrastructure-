# Guide de Déploiement Local avec Docker

Ce guide vous explique comment déployer l'application EDBM Meeting Room Management en local avec Docker.

## Prérequis

- Docker Desktop installé et en cours d'exécution
- Docker Compose installé
- Git (optionnel)

## Structure du Projet

```
edbm-meeting-room-management/
├── docker-compose.yml          # Configuration Docker Compose
├── .env                        # Variables d'environnement
├── edbm-meeting-room-management-backend/
│   └── demo/
│       └── Dockerfile.backend  # Dockerfile pour le backend Spring Boot
└── edbm-meeting-room-management-frontend/
    └── Dockerfile.frontend     # Dockerfile pour le frontend Next.js
```

## Étapes de Déploiement

### 1. Cloner ou préparer le projet
Assurez-vous que tous les fichiers sont présents dans le répertoire racine.

### 2. Configuration des variables d'environnement
Le fichier `.env` contient déjà la configuration par défaut. Vous pouvez le modifier si nécessaire.

### 3. Lancer les services

```bash
# Construire et lancer tous les services
docker-compose up --build

# Pour lancer en arrière-plan
docker-compose up -d --build
```

### 4. Accéder aux services

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080
- **Base de données Postgresql**: localhost:3306

### 5. Arrêter les services

```bash
# Arrêter proprement
docker-compose down

# Arrêter et supprimer les volumes
docker-compose down -v
```

## Commandes Utiles

### Vérifier l'état des conteneurs
```bash
docker-compose ps
```

### Voir les logs
```bash
# Logs de tous les services
docker-compose logs

# Logs d'un service spécifique
docker-compose logs backend
docker-compose logs frontend
docker-compose logs mysql
```

### Accéder aux conteneurs
```bash
# Accéder au conteneur MySQL
docker exec -it edbm-mysql mysql -u edbm_user -p

# Accéder au conteneur backend
docker exec -it edbm-backend bash

# Accéder au conteneur frontend
docker exec -it edbm-frontend sh
```

### Reconstruire un service spécifique
```bash
docker-compose build backend
docker-compose build frontend
```

## Configuration de la Base de Données

La base de données est automatiquement initialisée avec le fichier `base_de_donnee.sql` lors du premier démarrage.

### Informations de connexion
- **Host**: localhost
- **Port**: 3306
- **Database**: edbm_meeting_rooms
- **Username**: edbm_user
- **Password**: edbm_password

## Dépannage

### Problèmes de ports déjà utilisés
Si les ports 3000, 8080 ou 3306 sont déjà utilisés, modifiez le fichier `docker-compose.yml` :

```yaml
ports:
  - "3001:3000"  # Frontend sur le port 3001
  - "8081:8080"  # Backend sur le port 8081
  - "3307:3306"  # MySQL sur le port 3307
```

### Problèmes de build
```bash
# Nettoyer les images et conteneurs
docker-compose down -v
docker system prune -a

# Reconstruire depuis zéro
docker-compose up --build --force-recreate
```

### Vérifier la connectivité
```bash
# Tester la connexion à la base de données
docker exec -it edbm-backend curl mysql:3306

# Tester l'API backend
curl http://localhost:8080/api/reservations
```

## Structure des Services

### MySQL (mysql:8.0)
- Conteneur: `edbm-mysql`
- Volume persistant: `mysql_data`
- Initialisation automatique avec `base_de_donnee.sql`

### Backend Spring Boot
- Conteneur: `edbm-backend`
- Build multi-stage avec Maven
- Connexion automatique à MySQL

### Frontend Next.js
- Conteneur: `edbm-frontend`
- Build optimisé pour la production
- Variables d'environnement configurées

## Notes Importantes

1. **Premier démarrage**: Le premier démarrage peut prendre plusieurs minutes pour télécharger les images et construire les conteneurs.

2. **Données persistantes**: Les données MySQL sont persistantes grâce au volume `mysql_data`.

3. **Développement**: Pour le développement, vous pouvez utiliser `docker-compose up` sans `--build` pour des builds plus rapides.

4. **Logs**: Utilisez `docker-compose logs -f` pour suivre les logs en temps réel.
