# ============================================================
# STAGE 1 — Builder : installe les dépendances
# ============================================================
FROM node:20-alpine AS builder

WORKDIR /app

# Copier package.json en premier pour profiter du cache Docker
COPY package.json ./

# Installer TOUTES les dépendances (y compris devDependencies si besoin)
RUN npm install --omit=dev

# ============================================================
# STAGE 2 — Production : image légère finale
# ============================================================
FROM node:20-alpine AS production

# Créer un utilisateur non-root pour la sécurité
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Copier uniquement les dépendances installées depuis le builder
COPY --from=builder /app/node_modules ./node_modules

# Copier le code source
COPY src/ ./src/
COPY package.json ./

# Changer le propriétaire des fichiers
RUN chown -R appuser:appgroup /app

# Utiliser l'utilisateur non-root
USER appuser

# Variables d'environnement (valeurs par défaut, surchargées par Docker Compose)
ENV PORT=3000
ENV DB_HOST=database
ENV DB_PORT=5432
ENV DB_NAME=tasksdb
ENV DB_USER=taskuser
ENV DB_PASSWORD=changeme

# Exposer le port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --retries=3 --start-period=40s \
  CMD wget -qO- http://localhost:3000/health || exit 1

# Démarrer l'application
CMD ["node", "src/index.js"]
