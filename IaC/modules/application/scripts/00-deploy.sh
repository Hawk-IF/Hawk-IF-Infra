#!/usr/bin/env bash

set -euo pipefail

echo "[INFO] Iniciando implantação..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOCKER_DIR="$(realpath "$SCRIPT_DIR/../docker")"

# Validações de Variáveis de Infraestrutura e Docker
: "${PROJECT_NAME:?PROJECT_NAME não definida}"
: "${ENVIRONMENT:?ENVIRONMENT não definida}"
: "${ENV_FILE_DOCKER_RESOURCES_PATH:?Arquivo de recursos Docker não definido}"
: "${NGINX_PORT:?NGINX_PORT não definida}"
: "${BACKEND_IMAGE_DOCKER:?BACKEND_IMAGE_DOCKER não definida}"
: "${FRONTEND_IMAGE_DOCKER:?FRONTEND_IMAGE_DOCKER não definida}"

# Validações de Aplicação e Geral
: "${DEBUG:?DEBUG não definida}"
: "${SECRET_KEY:?SECRET_KEY não definida}"
: "${CORS_ALLOWED_ORIGINS:?CORS_ALLOWED_ORIGINS não definida}"

# Validações de JWT
: "${JWT_SECRET_KEY:?JWT_SECRET_KEY não definida}"
: "${JWT_ALGORITHM:?JWT_ALGORITHM não definida}"
: "${ACCESS_TOKEN_EXPIRE_MINUTES:?ACCESS_TOKEN_EXPIRE_MINUTES não definida}"
: "${REFRESH_TOKEN_EXPIRE_DAYS:?REFRESH_TOKEN_EXPIRE_DAYS não definida}"

# Validações de Banco de Dados (Postgres)
: "${POSTGRES_DB:?POSTGRES_DB não definida}"
: "${POSTGRES_USER:?POSTGRES_USER não definida}"
: "${POSTGRES_PASSWORD:?POSTGRES_PASSWORD não definida}"
: "${POSTGRES_SERVER:?POSTGRES_SERVER não definida}"
: "${POSTGRES_PORT:?POSTGRES_PORT não definida}"

# Validações de Redis e Celery
: "${REDIS_HOST:?REDIS_HOST não definida}"
: "${REDIS_PORT:?REDIS_PORT não definida}"
: "${REDIS_DB:?REDIS_DB não definida}"
: "${REDIS_PASSWORD:?REDIS_PASSWORD não definida}"
: "${CELERY_BROKER_URL:?CELERY_BROKER_URL não definida}"
: "${CELERY_RESULT_BACKEND:?CELERY_RESULT_BACKEND não definida}"

# Validações de Web
: "${VITE_API_URL:?VITE_API_URL não definida}"
: "${VITE_API_TIMEOUT:?VITE_API_TIMEOUT não definida}"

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
