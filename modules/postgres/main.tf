resource "docker_volume" "db_data" {
  name = var.volume_name
  lifecycle {
    prevent_destroy = true
  }
}

resource "docker_image" "postgres" {
  name         = "postgres:17-alpine"
  keep_locally = true
}

resource "docker_container" "db" {
  name  = var.container_name
  image = docker_image.postgres.image_id

  env = [
    "POSTGRES_PASSWORD=${var.password}",
    "POSTGRES_DB=db_postgres"
  ]

  networks_advanced {
    name = var.network_name
  }

  volumes {
    volume_name    = docker_volume.db_data.name
    container_path = "/var/lib/postgresql/data"
  }
}