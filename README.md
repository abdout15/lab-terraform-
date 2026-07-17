# Lab Terraform – Mini Plateforme Web sur AWS

## Description

Ce projet a été réalisé dans le cadre du laboratoire Terraform (Séances 1 à 3).

L'objectif est de déployer automatiquement une mini plateforme Web sur AWS en utilisant Terraform et les bonnes pratiques suivantes :

- Modularisation
- Variables typées
- Outputs
- Modules réutilisables
- Code maintenable
- Infrastructure as Code (IaC)

---

# Architecture

Le projet déploie les ressources suivantes :

- VPC
- Subnet Public
- Subnet Privé
- Internet Gateway
- Route Table Publique
- Association Route Table
- Security Group Web
- Security Group App
- Instance EC2 Web
- Instance EC2 App

Architecture :

Internet
|
Internet Gateway
|
VPC (10.0.0.0/16)
|
+-----------------------------+
|                             |
Subnet Public             Subnet Privé
10.0.1.0/24              10.0.2.0/24
|                             |
EC2 Web                  EC2 App
Nginx                     Application

---

# Structure du projet

```
lab-terraform/
│
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── README.md
│
└── modules/
    ├── network/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── compute/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

---

# Variables principales

- project_name
- environment
- aws_region
- vpc_cidr
- public_subnet_cidr
- private_subnet_cidr
- instance_type
- allowed_ssh_cidr

---

# Déploiement

Initialisation

```bash
terraform init
```

Validation

```bash
terraform validate
```

Formatage

```bash
terraform fmt -recursive
```

Planification

```bash
terraform plan -out=tfplan
```

Déploiement

```bash
terraform apply tfplan
```

Suppression

```bash
terraform destroy
```

---

# Outputs

Après le déploiement :

- VPC ID
- Web Public IP
- Web URL
- App Private IP

---

# Technologies

- Terraform
- AWS
- Amazon EC2
- Amazon VPC
- Internet Gateway
- Route Tables
- Security Groups
- Amazon Linux 2023
- Nginx

---

# Auteur

Abdoulaye  Traoré

AWS Cloud & Network Infrastructure Engineer 