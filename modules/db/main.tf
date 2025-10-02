terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

resource "docker_image" "mysql" {
  name         = "mysql:8"
  keep_locally = false
}

resource "docker_container" "db" {
  name  = "nativephp-db"
  image = docker_image.mysql.name

  networks_advanced {
    name = var.network_name
  }

  env = [
    "MYSQL_ROOT_PASSWORD=rootpass",
    "MYSQL_DATABASE=nativephp",
    "MYSQL_USER=nativeuser",
    "MYSQL_PASSWORD=nativepass"
  ]

  ports {
    internal = 3306
    external = var.mysql_port
  }

  volumes {
    volume_name    = docker_volume.db_data.name
    container_path = "/var/lib/mysql"
  }
}

resource "docker_volume" "db_data" {
  name = "db_data"
}

variable "network_name" {}

variable "mysql_port" {
  default = 3306
}
