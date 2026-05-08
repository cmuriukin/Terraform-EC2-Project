terraform {
  backend "s3" {
    bucket       = "class-25-terraform-eu-west-2-an"
    key          = "statefile.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true # S3 native locking
  }
}

module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
  ssh_cidr           = var.ssh_cidr
  http_cidr          = var.http_cidr
}

module "web_server" {
  source              = "./modules/ec2_instance"
  instance_type       = var.instance_type
  pem_key             = var.pem_key
  pem_public_key_path = var.pem_public_key_path
  user                = var.user
  pem_key_path        = var.pem_key_path
  file_source         = var.file_source
  file_dest           = var.file_dest
  instance_name       = "webServer"
  local_output_file   = "ip_notepad.txt"
  subnet_id           = module.vpc.public_subnet_id
  security_group_id   = module.vpc.web_sg_id
}
