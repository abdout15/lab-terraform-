variable "project_name" {
  description = "Nom du projet."
  type        = string
}

variable "environment" {
  description = "Environnement de déploiement."
  type        = string
}

variable "instance_name" {
  description = "Nom logique de l'instance, par exemple web ou app."
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC dans lequel créer le Security Group."
  type        = string
}

variable "subnet_id" {
  description = "ID du subnet dans lequel créer l'instance EC2."
  type        = string
}

variable "instance_type" {
  description = "Type de l'instance EC2."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Adresse IP autorisée à accéder en SSH."
  type        = string
  default     = null
}


variable "associate_public_ip_address" {
  description = "Indique si l'instance reçoit une adresse IP publique."
  type        = bool
  default     = false
}

variable "allow_http" {
  description = "Indique si le port HTTP 80 est autorisé."
  type        = bool
  default     = false
}

variable "allow_ssh" {
  description = "Indique si le port SSH 22 est autorisé."
  type        = bool
  default     = false
}

variable "source_security_group_id" {
  description = "Security Group autorisé à accéder à l'instance."
  type        = string
  default     = null
}

variable "user_data" {
  description = "Script exécuté au premier démarrage de l'instance."
  type        = string
  default     = null
}
