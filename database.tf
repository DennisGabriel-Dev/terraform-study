module "db" {
  source         = "./modules/postgres"
  password       = var.db_password
  container_name = "my-postgres"
  volume_name    = "db-data"
  network_name   = docker_network.app.name
}

module "db_staging" {
  source         = "./modules/postgres"
  password       = var.db_staging_password
  container_name = "db-staging-container"
  volume_name    = "db-data-staging"
  network_name   = docker_network.app.name
}