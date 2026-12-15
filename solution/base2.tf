resource "docker_volume" "donnees_blog" {
  name = "donnees-blog"
}

resource "docker_container" "base_blog" {
  name  = "base-blog"
  image = docker_image.postgres.image_id
  env   = ["POSTGRES_PASSWORD=${var.mot_de_passe}"]

  ports {
    internal = 5432
    external = 5442
  }

  volumes {
    volume_name    = docker_volume.donnees_blog.name
    container_path = "/var/lib/postgresql/data"
  }
}
