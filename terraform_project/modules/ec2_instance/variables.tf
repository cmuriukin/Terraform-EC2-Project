variable "instance_type" {
  type = string
}

variable "pem_key" {
  type = string
}

variable "pem_public_key_path" {
  type = string
}

variable "user" {
  type = string
}

variable "pem_key_path" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "file_source" {
  type = string
}

variable "file_dest" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "volume_size" {
  type        = number
  default     = 12
  description = "Root volume size in GB"
}

variable "volume_type" {
  type        = string
  default     = "gp3"
  description = "Root volume type"
}

variable "local_output_file" {
  type = string
}

