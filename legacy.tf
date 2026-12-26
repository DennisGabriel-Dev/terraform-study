# import {
#   to = docker_volume.legado
#   id = "volume-legado"
# }

resource "docker_volume" "legado" {
  name = "volume-legado"
}