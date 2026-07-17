output "instance_id" {
  description = "ID de l'instance EC2."
  value       = aws_instance.main.id
}

output "public_ip" {
  description = "Adresse IP publique de l'instance."
  value       = aws_instance.main.public_ip
}

output "private_ip" {
  description = "Adresse IP privée de l'instance."
  value       = aws_instance.main.private_ip
}

output "security_group_id" {
  description = "ID du Security Group."
  value       = aws_security_group.main.id
}

