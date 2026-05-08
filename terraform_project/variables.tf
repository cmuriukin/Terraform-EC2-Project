variable "instance_type" {
  type        = string
  default     = "t2.micro"
  description = "Instance type"
}

variable "pem_key" {
  type        = string
  default     = "my-web-server"
  description = "SSH key name"
}

variable "pem_public_key_path" {
  type        = string
  default     = "/home/ubuntu/terraform/my-web-server.pub"
  description = "Path to the public key for AWS key pair"
}

variable "user" {
  type        = string
  default     = "ubuntu"
  description = "Remote User"
}

variable "pem_key_path" {
  type        = string
  default     = "/home/ubuntu/terraform/my-web-server.pem"
  description = "Path to the private PEM key for SSH"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC"
}

variable "public_subnet_cidr" {
  type        = string
  default     = "10.0.1.0/24"
  description = "CIDR block for the public subnet"
}

variable "availability_zone" {
  type        = string
  default     = "eu-west-2a"
  description = "Availability zone for the public subnet"
}

variable "ssh_cidr" {
  type        = string
  default     = "0.0.0.0/0"
  description = "CIDR block allowed to access SSH"
}

variable "http_cidr" {
  type        = string
  default     = "0.0.0.0/0"
  description = "CIDR block allowed to access HTTP"
}

variable "file_source" {
  type        = string
  default     = "/home/ubuntu/terraform/ec2_instance/ip_notepad.txt"
  description = "Source file path"
}

variable "file_dest" {
  type        = string
  default     = "/home/ubuntu/ip_notepad.txt"
  description = "Destination file path"
}

# variable "instance_name" {
#   type        = string
# }

# variable "local_output_file" {
#   type        = string
#   default     = "ip_notepad.txt"
#   description = "Target file path"
# }

