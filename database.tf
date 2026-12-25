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