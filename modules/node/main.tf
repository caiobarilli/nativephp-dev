terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

resource "docker_image" "node" {
  name         = "node:20"
  keep_locally = false
}

resource "docker_container" "node" {
  name  = "nativephp-node"
  image = docker_image.node.name

  networks_advanced {
    name = var.network_name
  }

  volumes {
    host_path      = abspath("${path.module}/../../app")
    container_path = "/workspace"
  }

  command = ["tail", "-f", "/dev/null"]
}

variable "network_name" {}
