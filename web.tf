resource "docker_image" "web" {
  name = "nginx:alpine"
}

moved {
  from = docker_image.nginx
  to   = docker_image.web
}

resource "docker_container" "web" {
  for_each = var.web_containers

  name  = each.key
  image = docker_image.web.image_id

  lifecycle {
    precondition {
      condition     = each.value != 5432
      error_message = "A porta 5432 é reservada para o Postgres."
    }
  }

  ports {
    internal = 80
    external = each.value
  }

  networks_advanced {
    name = docker_network.app.name
  }
}