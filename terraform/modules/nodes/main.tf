terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

resource "docker_image" "ubuntu" {
  name = "ubuntu:22.04"
}


resource "docker_container" "node" {
  count   = var.node_count
  name    = "${var.env}-node-${count.index + 1}"
  image   = docker_image.ubuntu.image_id
  command = ["sleep", "infinity"]

  networks_advanced {
    name = var.network_name
  }
}