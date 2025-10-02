terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

resource "docker_image" "php" {
  name         = "php:8.2-cli"
  keep_locally = false
}

resource "docker_container" "php" {
  name  = "nativephp-app"
  image = docker_image.php.name

  networks_advanced {
    name = var.network_name
  }

  volumes {
    host_path      = abspath("${path.module}/../../app")
    container_path = "/var/www/html"
  }

  command = ["tail", "-f", "/dev/null"]

  ports {
    internal = 8000
    external = var.php_port
  }
}

variable "network_name" {}

variable "php_port" {
  default = 8000
}
