# ============================================================
# STAGE 1 — Builder (optionnel ici car HTML vanilla)
# ============================================================
FROM node:20-alpine AS builder

WORKDIR /app
COPY src/ ./src/

# ============================================================
# STAGE 2 — Production avec nginx léger
# ============================================================
FROM nginx:alpine AS production

# Créer un utilisateur non-root
RUN addgroup -S webgroup && adduser -S webuser -G webgroup

# Copier le HTML depuis le builder
COPY --from=builder /app/src/ /usr/share/nginx/html/

# Copier la config nginx et le script d'entrée
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Donner les droits nginx à l'utilisateur
RUN chown -R webuser:webgroup /usr/share/nginx/html \
    && chown -R webuser:webgroup /var/cache/nginx \
    && chown -R webuser:webgroup /var/log/nginx \
    && touch /var/run/nginx.pid \
    && chown webuser:webgroup /var/run/nginx.pid

USER webuser

# Variable d'environnement pour l'URL du backend
ENV API_URL=http://backend:3000

EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
  CMD curl -f http://localhost:80/ || exit 1

ENTRYPOINT ["/entrypoint.sh"]
