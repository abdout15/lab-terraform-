variable "project_name" {
  description = "Nom du projet."
  type        = string
}

variable "environment" {
  description = "Environnement."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR du VPC."
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR du subnet public."
  type        = string
}

variable "private_subnet_cidr" {
  description = "CIDR du subnet privé."
  type        = string
}

