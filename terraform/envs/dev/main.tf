terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
    kind = {
      source  = "tehcyx/kind"
      version = "~> 0.6"
    }
  }
}

provider "docker" {}
provider "kind" {}

module "network" {
  source = "../../modules/network"
  name   = "dev-net"
}

module "nodes" {
  source       = "../../modules/nodes"
  env          = "dev"
  node_count   = 1
  network_name = module.network.name
}

module "cluster" {
  source       = "../../modules/cluster"
  cluster_name = "dev-cluster"
}
