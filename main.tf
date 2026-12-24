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

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_container" "web" {
  name  = var.web_container_name
  image = docker_image.nginx.image_id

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
}