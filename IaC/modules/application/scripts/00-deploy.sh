#!/usr/bin/env bash

set -euo pipefail

echo "[INFO] Iniciando implantação..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOCKER_DIR="$(realpath "$SCRIPT_DIR/../docker")"

: "${ENV_FILE_DOCKER_RESOURCES_PATH:?Arquivo de recursos Docker não definido}"

deploy_service() {
  local service="$1"
  local compose_files=("-f" "$DOCKER_DIR/$service/docker-compose.yaml")

  if [[ "$service" == "backend" && -n "${BACKEND_PATH_VOLUME_HOT_RELOADING:-}" ]]; then
    echo "[INFO] Aplicando volume de hot-reloading no backend..."
    compose_files+=("-f" "$DOCKER_DIR/$service/docker-compose.override.yaml")
  fi

  if [[ "$service" == "frontend" && -n "${FRONTEND_PATH_VOLUME_HOT_RELOADING:-}" ]]; then
    echo "[INFO] Aplicando volume de hot-reloading no frontend..."
    compose_files+=("-f" "$DOCKER_DIR/$service/docker-compose.override.yaml")
  fi

  docker compose \
    --env-file "$ENV_FILE_DOCKER_RESOURCES_PATH" \
    "${compose_files[@]}" \
    up -d
}

deploy_service nginx
deploy_service database
deploy_service redis
deploy_service backend
deploy_service frontend

echo "[INFO] Implantação concluída!"
