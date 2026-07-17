output "vpc_id" {
  description = "ID du VPC."
  value       = module.network.vpc_id
}

output "web_public_ip" {
  description = "Adresse IP publique de l'instance Web."
  value       = module.web.public_ip
}

output "web_url" {
  description = "URL HTTP de l'instance Web."
  value       = "http://${module.web.public_ip}"
}

output "app_private_ip" {
  description = "Adresse IP privée de l'instance App."
  value       = module.app.private_ip
}