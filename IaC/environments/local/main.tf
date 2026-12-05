module "dependencies" {
  source = "../../modules/dependencies"

  install_docker         = var.install_docker
  install_docker_buildx  = var.install_docker_buildx
  install_docker_compose = var.install_docker_compose
}

module "docker" {
  source = "../../modules/docker"

  project_name                   = var.project_name
  environment                    = var.environment
  env_file_docker_resources_path = local.env_file_docker_resources_path

  depends_on = [module.dependencies]
}

module "application" {
  source = "../../modules/application"

  project_name                       = var.project_name
  environment                        = var.environment
  env_file_docker_resources_path     = local.env_file_docker_resources_path
  nginx_port                         = var.nginx_port
  backend_image_docker               = var.backend_image_docker
  frontend_image_docker              = var.frontend_image_docker
  backend_path_volume_hot_reloading  = var.backend_path_volume_hot_reloading
  frontend_path_volume_hot_reloading = var.frontend_path_volume_hot_reloading

  # Aplicação / Geral
  debug                = var.debug
  secret_key           = var.secret_key
  cors_allowed_origins = var.cors_allowed_origins
  host_api             = var.host_api

  # JWT
  jwt_secret_key              = var.jwt_secret_key
  jwt_algorithm               = var.jwt_algorithm
  access_token_expire_minutes = var.access_token_expire_minutes
  refresh_token_expire_days   = var.refresh_token_expire_days

  # Banco de Dados (Postgres)
  postgres_db       = var.postgres_db
  postgres_user     = var.postgres_user
  postgres_password = var.postgres_password
  postgres_server   = var.postgres_server
  postgres_port     = var.postgres_port

  # Redis e Celery
  redis_host            = var.redis_host
  redis_port            = var.redis_port
  redis_db              = var.redis_db
  redis_password        = var.redis_password
  celery_broker_url     = var.celery_broker_url
  celery_result_backend = var.celery_result_backend

  # Web
  vite_api_url     = var.vite_api_url
  vite_api_timeout = var.vite_api_timeout

  depends_on = [module.docker]
}
