module "network" {
  source = "./modules/network"

  project_name = var.project_name
  environment  = var.environment

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
}

module "web" {
  source = "./modules/compute"

  project_name  = var.project_name
  environment   = var.environment
  instance_name = "web"

  vpc_id    = module.network.vpc_id
  subnet_id = module.network.public_subnet_id

  instance_type               = var.instance_type
  associate_public_ip_address = true

  allow_http = true
  allow_ssh  = true

  allowed_ssh_cidr         = var.allowed_ssh_cidr
  source_security_group_id = null

  user_data = <<-EOF
    #!/bin/bash
    dnf install -y nginx
    systemctl enable nginx
    systemctl start nginx
  EOF
}

module "app" {
  source = "./modules/compute"

  project_name  = var.project_name
  environment   = var.environment
  instance_name = "app"

  vpc_id    = module.network.vpc_id
  subnet_id = module.network.private_subnet_id

  instance_type = var.instance_type

  associate_public_ip_address = false

  allow_http = false
  allow_ssh  = false

  allowed_ssh_cidr = null

  source_security_group_id = module.web.security_group_id

  user_data = null
}



