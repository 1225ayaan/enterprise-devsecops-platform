
# Create AWS VPC
resource "aws_vpc" "devsecops_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "devsecops-vpc"
    Environment = "development"
    Project     = "Enterprise-DevSecOps"
  }
}

# Create Public Subnet
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.devsecops_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = false

  tags = {
    Name = "devsecops-public-subnet"
  }
}

# Create Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.devsecops_vpc.id

  tags = {
    Name = "devsecops-igw"
  }
}

# Create Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.devsecops_vpc.id

  tags = {
    Name = "devsecops-public-route-table"
  }
}

# Add Internet Route
resource "aws_route" "internet_route" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

# Associate Route Table with Public Subnet
resource "aws_route_table_association" "public_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

# Restrict the Default VPC Security Group
resource "aws_default_security_group" "default" {
  vpc_id = aws_vpc.devsecops_vpc.id

  ingress = []
  egress  = []

  tags = {
    Name        = "devsecops-default-security-group"
    Project     = "Enterprise-DevSecOps"
    Environment = "development"
  }
}
