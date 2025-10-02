terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

module "network" {
  source = "./modules/network"
  providers = {
    docker = docker
  }
}

module "db" {
  source       = "./modules/db"
  network_name = module.network.name
  mysql_port   = var.mysql_port
  providers = {
    docker = docker
  }
}

module "php" {
  source       = "./modules/php"
  network_name = module.network.name
  providers = {
    docker = docker
  }
  depends_on = [module.db]
}

module "node" {
  source       = "./modules/node"
  network_name = module.network.name
  providers = {
    docker = docker
  }
}
