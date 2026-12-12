variable "env" {
  type        = string
  description = "Nom de l'environnement (dev ou prod)"
}

variable "network_name" {
  type        = string
  description = "Nom du réseau Docker à rejoindre"
}

variable "node_count" {
  type    = number
  default = 1

  validation {
    condition     = var.node_count >= 1 && var.node_count <= 5
    error_message = "node_count doit être compris entre 1 et 5."
  }
}
