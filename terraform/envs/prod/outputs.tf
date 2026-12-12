output "nodes" {
  value = module.nodes.names
}

output "kubeconfig_path" {
  value = module.cluster.kubeconfig_path
}
