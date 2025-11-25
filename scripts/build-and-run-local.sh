#!/usr/bin/env bash
set -euo pipefail


# Construir y levantar los contenedores locales (blue y green + nginx)
cd infra
docker compose up --build -d


echo "Containers:"
docker ps --filter "name=app-" --filter "name=nginx" --format "table {{.Names}} {{.Status}}"


echo "Access via http://localhost (use Host header nueva-app.com to hit the service)"