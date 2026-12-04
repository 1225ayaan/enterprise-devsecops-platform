resource "aws_security_group" "devsecops_sg" {
  name        = "devsecops-security-group"
  description = "Security group for DevSecOps application"
  vpc_id      = aws_vpc.devsecops_vpc.id

  dynamic "ingress" {
    for_each = var.allowed_http_cidr == null ? [] : [var.allowed_http_cidr]

    content {
      description = "Allow HTTP traffic from approved IP range"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = [ingress.value]
    }
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "devsecops-security-group"
    Project     = "Enterprise-DevSecOps"
    Environment = "development"
  }
}