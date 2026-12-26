
variable "password" {
  type        = string
  description = "Senha do Postgres"
  sensitive   = true
}

variable "container_name" {
  type        = string
  description = "Nome do container do Postgres"
}

variable "volume_name" {
  type        = string
  description = "Nome do volume de dados"
}

variable "network_name" {
  type        = string
  description = "Rede em que o container vai entrar"
}