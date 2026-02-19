# 3-Tier Architecture Using Terraform

This project provisions a 3-tier architecture on AWS using Terraform, following Infrastructure as Code (IaC) principles 📜. It automates the creation of networking, compute, and routing components to deploy a scalable, secure cloud infrastructure 🔐.

The architecture is designed for real-world production use cases like web applications 🌐, SaaS platforms, and microservices-based systems ⚙️.

## Architecture

![architecture](Image/Architecture.png)

### 1. Web-Tier
 -  EC2 instances in public subnets
 -  Internet-facing
 - Handles HTTP traffic

### 2. App-Tier
 - EC2 instances in private subnets
 - Communicates only with Web Tier and Database Tier
 - No direct internet access

### DB-Tier
 - EC2 instance in private subnet
 - Accessible only from Application Tier

## Step 1 : Write Files

Write the Terraform Files : 
1. main.tf
2. variable.tf
3. output.tf

## Step 2 : Deploy Infrastructure
```
# Step 1: Initialize Terraform
terraform init

# Step 2: Preview infrastructure changes
terraform plan

# Step 3: Deploy infrastructure
terraform apply --auto-approve
```

## Step 3 : Resources Created

The following AWS resources will be automatically created using Terraform:

- VPC  
- Public Subnets  
- Private Subnets  
- Internet Gateway  
- Route Tables  
- Route Table Associations  
- EC2 Instances (Web Tier)  
- EC2 Instances (App Tier)  
- EC2 Instance (DB Tier)  
- Security Groups  
- Networking Components  
- AWS Provider Configuration  
- Remote Backend (S3 for Terraform state) 


## Conclusion

This project demonstrates the use of **Terraform to build a scalable, secure, and production-style 3-tier architecture on AWS** using Infrastructure as Code (IaC).

It provides a strong foundation for:
- Cloud architecture learning  
- DevOps practice  
- Terraform automation  
- Real-world infrastructure design  

This architecture can be easily extended with services like **Load Balancers, Auto Scaling Groups, RDS, and CI/CD pipelines** for full production deployments.

