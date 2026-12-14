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
  name   = "prod-net"
}

module "nodes" {
  source       = "../../modules/nodes"
  env          = "prod"
  node_count   = 2
  network_name = module.network.name
}

module "cluster" {
  source       = "../../modules/cluster"
  cluster_name = "prod-cluster"
}
