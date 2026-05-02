# 📋 Gestionnaire de Tâches — Docker Compose

Application web full-stack (Frontend + Backend + PostgreSQL) déployée avec Docker Compose.

## Architecture

```
┌─────────────────────────────────────────────────┐
│  frontend-net                                    │
│  ┌──────────────┐     ┌──────────────────────┐  │
│  │  Frontend    │────▶│  Backend API         │  │
│  │  nginx:80    │     │  Node.js:3000        │  │
│  └──────────────┘     └──────────────────────┘  │
│                                │                 │
└────────────────────────────────┼─────────────────┘
                                 │  backend-net
                    ┌────────────▼─────────────┐
                    │  PostgreSQL:5432          │
                    │  (isolé du frontend)      │
                    └──────────────────────────┘
```

## Lancement rapide

```bash
# Cloner le projet
git clone <votre-repo>
cd mon-projet

# Démarrer tous les services
docker compose up --build -d

# Accéder à l'application
# Ouvrir http://localhost:8080
```

## Commandes utiles

```bash
# Voir les logs
docker compose logs -f

# Voir le statut et health checks
docker compose ps

# Statistiques CPU/mémoire
docker stats

# Arrêter sans supprimer les volumes (données conservées)
docker compose down

# Arrêter ET supprimer les volumes (ATTENTION : supprime les données)
docker compose down -v
```

## Tests de validation

### Test 1 — Health check backend
```bash
curl http://localhost:3000/health
# Réponse : {"status":"healthy","database":"connected"}
```

### Test 2 — API GET tâches
```bash
curl http://localhost:3000/api/tasks
```

### Test 3 — API POST nouvelle tâche
```bash
curl -X POST http://localhost:3000/api/tasks \
  -H "Content-Type: application/json" \
  -d '{"title":"Ma tâche","description":"Test","status":"todo"}'
```

### Test 4 — Isolation réseau (doit ÉCHOUER)
```bash
# Le frontend ne doit PAS pouvoir contacter la DB directement
docker exec tasks-frontend ping database
# Attendu : ping: bad address 'database'
```

### Test 5 — Persistance des données
```bash
# 1. Ajouter des données via l'interface
# 2. Arrêter les conteneurs
docker compose down
# 3. Redémarrer
docker compose up -d
# 4. Vérifier que les données sont toujours là
```

### Test 6 — Ressources
```bash
docker stats --no-stream
```

### Test 7 — Health checks
```bash
docker inspect tasks-backend --format='{{.State.Health.Status}}'
docker inspect tasks-database --format='{{.State.Health.Status}}'
```

## Structure du projet

```
mon-projet/
├── docker-compose.yml     # Orchestration des 3 services
├── .env                   # Variables d'environnement (ne pas commiter !)
├── .gitignore
├── frontend/
│   ├── Dockerfile         # Multi-stage build, nginx:alpine
│   ├── .dockerignore
│   ├── nginx.conf
│   ├── entrypoint.sh
│   └── src/
│       └── index.html     # Interface CRUD complète
├── backend/
│   ├── Dockerfile         # Multi-stage build, node:alpine
│   ├── .dockerignore
│   ├── package.json
│   └── src/
│       └── index.js       # API REST Express + PostgreSQL
└── database/
    └── init.sql           # Schéma + données de test
```
