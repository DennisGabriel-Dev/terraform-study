# Old web containers code, without use map
# variable "web_container_name" {
#   type        = string
#   description = "Nome do container web"

#   validation {
#     condition     = length(var.web_container_name) >= 3
#     error_message = "O container deve possuir ao menos 3 caracteres"
#   }
# }

# variable "porta" {
#   type        = number
#   description = "Porta exposta na máquina"
#   default     = 5000

#   validation {
#     condition     = var.porta >= 1024 && var.porta <= 65535
#     error_message = "A porta deve estar entre 1024 e 65535. Valor recebido: ${var.porta}."
#   }
# }

# New code, using map, to create two web containers
variable "web_containers" {
  type        = map(number)
  description = "Container web: nome => porta externa"
  default = {
    web   = 5000
    admin = 5002
  }
  validation {
    condition     = alltrue([for porta in var.web_containers : porta >= 1024 && porta <= 65535])
    error_message = "A porta deve estar entre 1024 e 65535."
  }

  validation {
    condition     = length(distinct(values(var.web_containers))) == length(var.web_containers)
    error_message = "Cada container precisa de uma porta diferente"
  }
}

variable "db_password" {
  type        = string
  description = "Senha do Postgres"
  sensitive   = true
}