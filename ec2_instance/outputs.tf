output "instance_public_ip_address" {
  value       = aws_instance.example.public_ip
  description = "This is the Public IP Address"
}

output "instance_private_ip_address" {
  value       = aws_instance.example.private_ip
  description = "This is the private IP Address"
}

output "instance_public_dns" {
  value       = aws_instance.example.public_dns
  description = "This is the Public DNS"
}

output "vpc_id" {
  value       = aws_vpc.main.id
  description = "ID of the created VPC"
}

output "public_subnet_id" {
  value       = aws_subnet.public.id
  description = "ID of the public subnet"
}

output "security_group_id" {
  value       = aws_security_group.web_server.id
  description = "ID of the security group for the instance"
}
