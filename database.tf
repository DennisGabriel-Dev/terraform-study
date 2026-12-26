moved {
  from = docker_volume.db_data
  to   = module.db.docker_volume.db_data
}

moved {
  from = docker_image.postgres
  to   = module.db.docker_image.postgres
}

moved {
  from = docker_container.db
  to   = module.db.docker_container.db
}

module "db" {
  source         = "./modules/postgres"
  password       = var.db_password
  container_name = "my-postgres"
  volume_name    = "db-data"
  network_name   = docker_network.app.name
}