variable "project_name" {
  description = "Nome do projeto."
  type        = string
}

variable "nginx_port" {
  description = "Porta de exposição do Nginx."
  type        = number
}

variable "backend_image_docker" {
  description = "Imagem docker do Backend (nome:tag)"
  type        = string
}

variable "frontend_image_docker" {
  description = "Imagem docker do Frontend (nome:tag)"
  type        = string
}

variable "backend_path_volume_hot_reloading" {
  description = "Caminho local do código do Backend para montagem de volume."
  type        = string
  nullable    = true
  default     = null
}

variable "frontend_path_volume_hot_reloading" {
  description = "Caminho local do código do Frontend para montagem de volume."
  type        = string
  nullable    = true
  default     = null
}

variable "environment" {
  description = "Ambiente de execução."
  type        = string
}



# --- Aplicação ---
variable "debug" {
  description = "Modo de depuração ativado ou desativado."
  type        = bool
  default     = false
}

variable "secret_key" {
  description = "Chave secreta geral da aplicação."
  type        = string
  sensitive   = true
}

variable "cors_allowed_origins" {
  description = "Origens permitidas para CORS."
  type        = list(string)
}

variable "host_api" {
  description = "Host da API"
  type        = string
}


# --- Dependências ---
variable "install_docker" {
  description = "Define se o Docker será instalado."
  type        = bool
  default     = true
}

variable "install_docker_buildx" {
  description = "Define se o Docker Buildx será instalado."
  type        = bool
  default     = true
}

variable "install_docker_compose" {
  description = "Define se o Docker Compose será instalado."
  type        = bool
  default     = true
}



# --- JWT ---
variable "jwt_secret_key" {
  description = "Chave secreta exclusiva para assinatura dos tokens JWT."
  type        = string
  sensitive   = true
}

variable "jwt_algorithm" {
  description = "Algoritmo de criptografia do JWT."
  type        = string
  default     = "HS256"
}

variable "access_token_expire_minutes" {
  description = "Tempo de expiração do token de acesso em minutos."
  type        = number
  default     = 30
}

variable "refresh_token_expire_days" {
  description = "Tempo de expiração do token de atualização em dias."
  type        = number
  default     = 7
}



# --- Banco de Dados (Postgres) ---
variable "postgres_db" {
  description = "Nome do banco de dados PostgreSQL."
  type        = string
}

variable "postgres_user" {
  description = "Usuário do PostgreSQL."
  type        = string
}

variable "postgres_password" {
  description = "Senha do PostgreSQL."
  type        = string
  sensitive   = true
}

variable "postgres_server" {
  description = "Endereço do servidor PostgreSQL."
  type        = string
}

variable "postgres_port" {
  description = "Porta do servidor PostgreSQL."
  type        = number
  default     = 5432
}



# --- Redis e Celery ---
variable "redis_host" {
  description = "Endereço do host Redis."
  type        = string
}

variable "redis_port" {
  description = "Porta do Redis."
  type        = number
  default     = 6379
}

variable "redis_db" {
  description = "Número do banco de dados do Redis."
  type        = number
  default     = 0
}

variable "redis_password" {
  description = "Senha do Redis."
  type        = string
  sensitive   = true
}

variable "celery_broker_url" {
  description = "URL do broker para o Celery."
  type        = string
}

variable "celery_result_backend" {
  description = "URL do backend de resultados para o Celery."
  type        = string
}



# --- Web ---
variable "vite_api_url" {
  description = "URL base da API consumida pelo frontend."
  type        = string
}

variable "vite_api_timeout" {
  description = "Tempo limite (timeout) em milissegundos para as requisições da API."
  type        = number
  default     = 10000
}
