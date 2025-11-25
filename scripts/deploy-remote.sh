#!/usr/bin/env bash
# Script para ejecutar en servidor remoto (ejecutar con user que tenga docker & nginx)
# Uso: ./deploy-remote.sh blue|green image:tag


set -euo pipefail
TARGET=${1:-}
IMAGE=${2:-}
if [[ -z "$TARGET" || -z "$IMAGE" ]]; then
echo "Usage: $0 blue|green image:tag" >&2
exit 2
fi


# Pull image (asume Docker repo accesible)
sudo docker pull $IMAGE


# Stop old container, run new with port mapping según target
if [[ "$TARGET" == "blue" ]]; then
PORT=3001
NAME=app-blue
else
PORT=3002
NAME=app-green
fi


# Stop old container if existe
if sudo docker ps -a --format '{{.Names}}' | grep -q "^$NAME$"; then
sudo docker rm -f $NAME || true
fi


sudo docker run -d --name $NAME -e BG_COLOR=$TARGET -e PORT=3000 -p ${PORT}:3000 $IMAGE


# Switch nginx to target
sudo /usr/local/bin/switch-nginx.sh $TARGET


# Healthcheck
sleep 1
curl -s -H "Host: nueva-app.com" http://127.0.0.1 || true


echo "Deployed $IMAGE as $TARGET on port $PORT"