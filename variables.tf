variable "web_containers" {
  type        = map(number)
  description = "Container web: nome => porta externa"
  default = {
    web   = 5000
    admin = 5002
  }

  validation {
    condition     = alltrue([for nome in keys(var.web_containers) : length(nome) >= 3])
    error_message = "O nome de cada container deve possuir ao menos 3 caracteres"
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

variable "db_staging_password" {
  type        = string
  description = "Senha do Postgres de STAGING"
  sensitive   = true
}
