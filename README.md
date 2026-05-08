# Terraform EC2 Project

This directory contains Terraform code to provision a basic AWS EC2 instance with a VPC and supporting networking resources.

## Structure

- `ec2_instance/`
  - Root Terraform module for a standalone EC2 instance deployment.
  - Includes `main.tf`, `variables.tf`, `outputs.tf`, and `providers.tf`.
  - Creates an EC2 instance with SSH and HTTP connectivity through a security group.

- `terraform_project/`
  - Root Terraform workspace that composes reusable modules.
  - Uses `modules/vpc` to create a VPC, public subnet, internet gateway, route table, and security group.
  - Uses `modules/ec2_instance` to create an EC2 instance inside the VPC.
  - Includes `main.tf`, `variables.tf`, `outputs.tf`, `providers.tf`.

- `terraform_project/modules/vpc/`
  - VPC module for building AWS networking resources.
  - Exposes outputs for `vpc_id`, `public_subnet_id`, and `web_sg_id`.

- `terraform_project/modules/ec2_instance/`
  - EC2 instance module for launching an instance in a provided subnet.
  - Accepts a subnet ID, security group ID, key pair config, and remote provisioning settings.

## Usage

1. Place your SSH private key at the path configured in `terraform_project/variables.tf`.
2. Ensure your public key exists at the configured `pem_public_key_path`.
3. Run in `terraform/terraform_project`:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## Notes

- The current setup uses `eu-west-2` and `eu-west-2a` by default.
- Add any local state, `.pem`, or output files to `.gitignore`.
- `terraform/terraform_project` is intended as the main composition project.
