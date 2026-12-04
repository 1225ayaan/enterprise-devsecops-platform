# CloudWatch Log Group for VPC Flow Logs
resource "aws_cloudwatch_log_group" "vpc_flow_logs" {
  name              = "/aws/vpc/devsecops-flow-logs"
  retention_in_days = 7

  tags = {
    Name    = "devsecops-vpc-flow-logs"
    Project = "Enterprise-DevSecOps"
  }
}

# IAM Role for VPC Flow Logs
resource "aws_iam_role" "flow_logs_role" {
  name = "devsecops-vpc-flow-logs-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "vpc-flow-logs.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# IAM Policy for CloudWatch Logs
resource "aws_iam_role_policy" "flow_logs_policy" {
  name = "devsecops-vpc-flow-logs-policy"
  role = aws_iam_role.flow_logs_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogStreams"
        ]
        Resource = "${aws_cloudwatch_log_group.vpc_flow_logs.arn}:*"
      },
      {
        Effect = "Allow"
        Action = [
          "logs:DescribeLogGroups"
        ]
        Resource = "*"
      }
    ]
  })
}

# Enable VPC Flow Logs
resource "aws_flow_log" "devsecops_flow_log" {
  vpc_id               = aws_vpc.devsecops_vpc.id
  traffic_type         = "ALL"
  log_destination_type = "cloud-watch-logs"
  log_destination      = aws_cloudwatch_log_group.vpc_flow_logs.arn
  iam_role_arn         = aws_iam_role.flow_logs_role.arn

  depends_on = [
    aws_iam_role_policy.flow_logs_policy
  ]

  tags = {
    Name    = "devsecops-vpc-flow-log"
    Project = "Enterprise-DevSecOps"
  }
}