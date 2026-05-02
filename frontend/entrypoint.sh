#!/bin/sh
# Remplace le placeholder __API_URL__ par la vraie valeur de la variable d'environnement
API_URL=${API_URL:-http://backend:3000}

sed -i "s|__API_URL__|${API_URL}|g" /usr/share/nginx/html/index.html

echo "Frontend démarré avec API_URL=${API_URL}"
nginx -g "daemon off;"
