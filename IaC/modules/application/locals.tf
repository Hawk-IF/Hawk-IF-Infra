locals {
  project_prefix = "${var.project_name}-${var.environment}"

  scripts_path = "${path.module}/scripts"
  deploy_script_path = "${local.scripts_path}/00-deploy.sh"
  destroy_script_path = "${local.scripts_path}/00-destroy.sh"

  runtime_env = {
    PROJECT_NAME                   = var.project_name
    ENVIRONMENT                    = var.environment
    PROJECT_PREFIX                 = local.project_prefix
    ENV_FILE_DOCKER_RESOURCES_PATH = var.env_file_docker_resources_path

    BACKEND_IMAGE_DOCKER               = var.backend_image_docker
    FRONTEND_IMAGE_DOCKER              = var.frontend_image_docker
    BACKEND_PATH_VOLUME_HOT_RELOADING  = var.backend_path_volume_hot_reloading != null ? var.backend_path_volume_hot_reloading : ""
    FRONTEND_PATH_VOLUME_HOT_RELOADING = var.frontend_path_volume_hot_reloading != null ? var.frontend_path_volume_hot_reloading : ""

    NGINX_PORT = var.nginx_port

    # Aplicação / Geral
    DEBUG                = var.debug
    SECRET_KEY           = var.secret_key
    CORS_ALLOWED_ORIGINS = jsonencode(var.cors_allowed_origins)
    HOST_API = var.host_api

    # JWT
    JWT_SECRET_KEY              = var.jwt_secret_key
    JWT_ALGORITHM               = var.jwt_algorithm
    ACCESS_TOKEN_EXPIRE_MINUTES = var.access_token_expire_minutes
    REFRESH_TOKEN_EXPIRE_DAYS   = var.refresh_token_expire_days

    # PostgreSQL
    POSTGRES_DB       = var.postgres_db
    POSTGRES_USER     = var.postgres_user
    POSTGRES_PASSWORD = var.postgres_password
    POSTGRES_SERVER   = var.postgres_server
    POSTGRES_PORT     = var.postgres_port

    # Redis e Celery
    REDIS_HOST            = var.redis_host
    REDIS_PORT            = var.redis_port
    REDIS_DB              = var.redis_db
    REDIS_PASSWORD        = var.redis_password
    CELERY_BROKER_URL     = var.celery_broker_url
    CELERY_RESULT_BACKEND = var.celery_result_backend

    # Web
    VITE_API_URL     = var.vite_api_url
    VITE_API_TIMEOUT = var.vite_api_timeout
  }
}