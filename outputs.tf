output "application_url" {
  value = {
    for nome, porta in var.web_containers :
    nome => "http://localhost:${porta}"
  }
}
