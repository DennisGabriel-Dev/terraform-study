variable "web_container_name" {
  type        = string
  description = "Nome do container web"

  validation {
    condition     = length(var.web_container_name) >= 3
    error_message = "O container deve possuir ao menos 3 caracteres"
  }
}

variable "porta" {
  type        = number
  description = "Porta exposta na máquina"
  default     = 5000

  validation {
    condition     = var.porta >= 1024 && var.porta <= 65535
    error_message = "A porta deve estar entre 1024 e 65535. Valor recebido: ${var.porta}."
  }
}

output "application_url" {
  value = "URL do app disponível em: http://localhost:${var.porta}"
}


terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "web" {
  name = "nginx:alpine"
}

moved {
  from = docker_image.nginx
  to   = docker_image.web
}

resource "docker_container" "web" {
  name  = var.web_container_name
  image = docker_image.web.image_id

  lifecycle {
    precondition {
      condition     = var.porta != 5432
      error_message = "A porta 5432 é reservada para o Postgres."
    }
  }

  ports {
    internal = 80
    external = var.porta
  }

  networks_advanced {
    name = docker_network.app.name
  }
}


variable "db_password" {
  type        = string
  description = "Senha do Postgres"
  sensitive   = true
}

resource "docker_network" "app" {
  name = "app-network"
}

resource "docker_volume" "db_data" {
  name = "db-data"
}

resource "docker_image" "postgres" {
  name = "postgres:17-alpine"
}

resource "docker_container" "db" {
  name  = "my-postgres"
  image = docker_image.postgres.image_id

  env = [
    "POSTGRES_PASSWORD=${var.db_password}",
    "POSTGRES_DB=db_postgres"
  ]

  networks_advanced {
    name = docker_network.app.name
  }

  volumes {
    volume_name    = docker_volume.db_data.name
    container_path = "/var/lib/postgresql/data"
  }
}