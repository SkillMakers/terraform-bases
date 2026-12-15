terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "postgres" {
  name = "postgres:17-alpine"
}

resource "docker_volume" "donnees" {
  name = "donnees-boutique"
}

resource "docker_container" "base" {
  name    = "base-boutique"
  image   = docker_image.postgres.image_id
  restart = "no"
  env     = ["POSTGRES_PASSWORD=${var.mot_de_passe}"]

  ports {
    internal = 5432
    external = var.port
  }

  volumes {
    volume_name    = docker_volume.donnees.name
    container_path = "/var/lib/postgresql/data"
  }
}
