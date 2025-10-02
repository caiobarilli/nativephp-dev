terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

resource "docker_network" "dev_network" {
  name = "nativephp_network"
}

output "name" {
  value = docker_network.dev_network.name
}
