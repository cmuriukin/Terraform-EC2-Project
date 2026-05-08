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
  description = "CIDR block allowed for SSH access"
}

variable "http_cidr" {
  type        = string
  default     = "0.0.0.0/0"
  description = "CIDR block allowed for HTTP access"
}
