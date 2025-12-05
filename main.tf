terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.19.0"
    }
  }
}

provider "docker" {}

# PostgreSQL Container
resource "docker_image" "postgres_image" {
  name = "postgres:latest"
}

resource "docker_container" "postgres_container" {
  name  = "postgres_db"
  image = docker_image.postgres_image.name
  ports {
    internal = 5432
    external = var.postgres_port
  }
  env = [
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "POSTGRES_DB=${var.postgres_db}"
  ]
}

# Application Container
resource "docker_image" "app_image" {
  name         = "web_app:latest"
  build {
    path       = "${path.module}"
    dockerfile = "Dockerfile"
  }
}

resource "docker_container" "app_container" {
  name  = "web_app"
  image = docker_image.app_image.name
  ports {
    internal = 80
    external = var.app_port
  }
  depends_on = [docker_container.postgres_container]
}
