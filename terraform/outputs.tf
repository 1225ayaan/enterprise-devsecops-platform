output "vpc_id" {
  description = "ID of the DevSecOps VPC"
  value       = aws_vpc.devsecops_vpc.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public_subnet.id
}

output "security_group_id" {
  description = "ID of the DevSecOps security group"
  value       = aws_security_group.devsecops_sg.id
}