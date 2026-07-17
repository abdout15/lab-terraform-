variable "project_name" {
  description = "Nom du projet utilisé dans les tags et le nommage des ressources."
  type        = string
}

variable "environment" {
  description = "Environnement de déploiement."
  type        = string

  validation {
    condition = contains(
      ["dev", "staging", "prod"],
      var.environment
    )

    error_message = "La valeur doit être dev, staging ou prod."
  }
}

variable "aws_region" {
  description = "Région AWS où les ressources seront créées."
  type        = string
  default     = "eu-west-3"
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Bloc CIDR du subnet public."
  type        = string
}

variable "private_subnet_cidr" {
  description = "Bloc CIDR du subnet privé."
  type        = string
}

variable "instance_type" {
  description = "Type de l'instance EC2."
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "Adresse IP autorisée à accéder au serveur en SSH."
  type        = string
}

