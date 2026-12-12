output "names" {
  value = docker_container.node[*].name
}