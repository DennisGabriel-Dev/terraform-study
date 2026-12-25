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