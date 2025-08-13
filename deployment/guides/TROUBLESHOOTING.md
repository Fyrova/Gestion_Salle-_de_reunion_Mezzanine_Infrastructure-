# Guide de Dépannage - Docker Deployment

## Problèmes Courants et Solutions

### 1. Erreur de connexion Docker
**Erreur**: `failed to resolve reference "docker.io/library/mysql:8.0"`
**Cause**: Problème de réseau ou DNS

**Solutions**:
```bash
# Redémarrer Docker Desktop
# Dans PowerShell en tant qu'administrateur:
Restart-Service docker

# Ou via l'interface Docker Desktop
```

### 2. Problème de version dans docker-compose.yml
**Erreur**: `the attribute 'version' is obsolete`
**Solution**: C'est juste un avertissement, pas une erreur bloquante

### 3. Conteneurs qui ne démarrent pas
**Solutions**:
```bash
# Nettoyer complètement
docker system prune -a
docker volume prune

# Reconstruire sans cache
docker-compose build --no-cache
docker-compose up
```

### 4. Problèmes de ports déjà utilisés
**Solutions**:
```bash
# Vérifier les ports utilisés
netstat -ano | findstr :3306
netstat -ano | findstr :8080
netstat -ano | findstr :3000

# Modifier les ports dans docker-compose.yml si nécessaire
```

## Configuration Réseau Alternative

### Option 1: Utiliser des images locales
```bash
# Télécharger les images manuellement
docker pull mysql:8.0
docker pull openjdk:17-jdk-slim
docker pull node:18-alpine
```

### Option 2: Configuration avec restart policy
Les fichiers ont déjà été mis à jour avec `restart: unless-stopped`

### Option 3: Utiliser Docker avec WSL2
1. Ouvrir Docker Desktop
2. Aller dans Settings > Resources > WSL Integration
3. Activer l'intégration WSL2

## Commandes de Diagnostic

```bash
# Vérifier l'état de Docker
docker info

# Vérifier les images disponibles
docker images

# Vérifier les conteneurs en cours
docker ps -a

# Voir les logs détaillés
docker-compose logs mysql
docker-compose logs backend
docker-compose logs frontend
```

## Solutions Rapides

### Méthode 1: Utiliser Docker Desktop
1. Ouvrir Docker Desktop
2. Attendre que Docker soit complètement démarré
3. Exécuter `start.bat` ou `start.ps1`

### Méthode 2: Commandes manuelles
```bash
# Dans PowerShell
docker-compose up --build -d

# Vérifier les logs
docker-compose logs -f
```

### Méthode 3: Configuration alternative
Si les problèmes persistent, utiliser une configuration simplifiée:

```yaml
# docker-compose.override.yml
services:
  mysql:
    image: mysql:8.0.36
    ports:
      - "3307:3306"  # Port alternatif
```

## Vérification de l'installation

```bash
# Tester la connexion MySQL
docker exec -it edbm-mysql mysql -u edbm_user -p

# Tester l'API backend
curl http://localhost:8080/api/reservations

# Tester le frontend
curl http://localhost:3000
```

## Support Windows Spécifique

### PowerShell (Recommandé)
```powershell
# Exécuter en tant qu'administrateur si nécessaire
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\start.ps1
```

### CMD
```cmd
start.bat
```

## Notes Importantes
- Assurez-vous que Docker Desktop est bien démarré
- Vérifiez que les ports 3000, 8080 et 3306 ne sont pas utilisés
- Attendez quelques minutes après le démarrage pour que tous les services soient prêts
- Les premiers builds peuvent prendre 5-10 minutes
