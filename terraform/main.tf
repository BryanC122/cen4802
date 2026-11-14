
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

resource "docker_network" "task_network" {
  name   = "cen4802-iac-network"
  driver = "bridge"
}

resource "docker_container" "task_app" {
  name         = "cen4802-iac-app"
  image        = "cen4802-midterm:8"
  network_mode = docker_network.task_network.name

  ports {
    internal = 8080
    external = 8083
  }

  must_run = true
}
