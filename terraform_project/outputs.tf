output "instance_public_ip_address" {
  value       = module.web_server.public_ip
  description = "This is the Public IP Address"
}

output "instance_private_ip_address" {
  value       = module.web_server.private_ip
  description = "This is the private IP Address"
}

output "instance_public_dns" {
  value       = module.web_server.public_dns
  description = "This is the Public DNS"
}

