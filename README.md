# Enterprise-Grade DevSecOps Platform

A hands-on DevSecOps portfolio project focused on building, testing, securing, and managing application infrastructure using modern DevOps tools and cloud technologies.

## Project Overview

This project demonstrates a step-by-step DevSecOps workflow, including Docker containerization, automated CI pipelines, application testing, container vulnerability scanning, Infrastructure as Code (IaC) using Terraform, and AWS infrastructure security analysis.

The objective is to demonstrate practical knowledge of DevOps automation, container security, cloud infrastructure, and security-focused development practices.

---

# Day 1 – Project Setup and Docker Containerization

## Implemented

- Created a Python Flask application.
- Developed a health-check endpoint.
- Created a Dockerfile.
- Containerized the Flask application.
- Built a Docker image.
- Ran the application inside a Docker container.
- Verified application endpoints.
- Initialized Git version control and pushed the project to GitHub.

## Day 1 Screenshots

### 1. Application and Project Setup

![Day 1 Application](screenshots/Day%201/Enterprise_DevsecOps_project.PNG)

### 2. Docker Implementation

![Day 1 Docker](screenshots/Day%201/Enterprise_DevsecOps_project1.PNG)

---

# Day 2 – CI Pipeline and Automated Testing

## Implemented

- Integrated GitHub Actions.
- Created an automated CI workflow.
- Configured Python environment.
- Installed project dependencies.
- Added automated application tests using pytest.
- Tested Flask application endpoints.
- Integrated Docker image build into the CI pipeline.
- Verified successful GitHub Actions execution.

## Day 2 Screenshots

### 1. GitHub Actions Workflow

![Day 2 GitHub Actions](screenshots/Day%202/Enterprise_DevsecOps_project2.PNG)

### 2. Automated Testing

![Day 2 Automated Tests](screenshots/Day%202/Enterprise_DevsecOps_project3.PNG)

### 3. Docker Build in CI Pipeline

![Day 2 Docker Build](screenshots/Day%202/Enterprise_DevsecOps_project4.PNG)

---

# Day 3 – Container Security Scanning with Trivy

## Implemented

- Integrated Trivy vulnerability scanner into GitHub Actions.
- Automated Docker image security scanning.
- Scanned operating system packages and Python dependencies.
- Configured HIGH and CRITICAL vulnerability detection.
- Configured the security gate using exit-code 1.
- Updated Docker base image packages to address detected vulnerabilities.
- Verified successful security scanning.

## Security Scan Results

- OS vulnerabilities: 0
- Python dependency vulnerabilities: 0
- HIGH and CRITICAL findings: 0
- Trivy scan: Successful

## Day 3 Screenshots

### 1. Trivy Security Scan

![Day 3 Trivy Scan](screenshots/Day%203/Enterprise_DevsecOps_project5.PNG)

### 2. GitHub Actions Successful Workflow

![Day 3 Workflow Success](screenshots/Day%203/Enterprise_DevsecOps_project6.PNG)

---

# Day 4 – AWS Infrastructure as Code with Terraform

## Implemented

- Installed and configured Terraform CLI.
- Configured the AWS provider.
- Selected AWS region `eu-north-1` (Stockholm).
- Created Terraform configuration for an AWS VPC.
- Defined a subnet with automatic public IP assignment disabled.
- Configured an Internet Gateway.
- Created a public route table.
- Configured an internet route and subnet association.
- Created an AWS Security Group.
- Used Terraform input variables for HTTP ingress configuration.
- Added CIDR validation to the input variable.
- Implemented dynamic ingress rules so HTTP access is disabled by default.
- Configured Terraform outputs for VPC, subnet, and security group IDs.
- Added Terraform-related exclusions to `.gitignore`.
- Validated and reviewed the infrastructure execution plan.
- Pushed Terraform configuration to GitHub.

## Security Considerations

- HTTP ingress is optional and disabled by default.
- An approved CIDR range must be explicitly supplied to enable HTTP ingress.
- CIDR input is validated through Terraform variable validation.
- Outbound traffic is restricted to HTTPS (TCP 443) and DNS (UDP 53).
- Automatic public IP assignment is disabled on the subnet.
- The subnet still has a route to the Internet Gateway; it is not a fully isolated private subnet.
- Terraform state and local provider cache files are excluded from Git tracking.

## Terraform Validation

- `terraform fmt` – Successful
- `terraform validate` – Successful
- `terraform plan` – Successful
- Original Day 4 plan: 7 to add, 0 to change, 0 to destroy.

**Deployment Status:** Terraform configuration and execution plan were completed. AWS infrastructure deployment was not performed.

---

# Day 5 – Terraform Security Hardening with Checkov

## Implemented

- Installed and configured Checkov for Terraform security analysis.
- Scanned AWS infrastructure configuration for security misconfigurations.
- Disabled automatic public IP assignment on the subnet.
- Restricted Security Group outbound traffic to HTTPS (TCP 443) and DNS (UDP 53).
- Restricted the default VPC Security Group by removing inbound and outbound rules.
- Configured VPC Flow Logs to capture all traffic.
- Created a CloudWatch Log Group with 7-day retention.
- Configured an IAM role and policy for VPC Flow Logs.
- Reviewed Terraform configuration using `terraform fmt` and `terraform validate`.
- Reviewed the Terraform execution plan without deploying AWS resources.

## Checkov Security Scan Results

| Security Metric | Result |
|---|---:|
| Passed checks | 29 |
| Failed checks | 3 |
| Skipped checks | 0 |

## Remaining Findings and Decisions

**1. CKV_AWS_158 – CloudWatch Log Group Encryption**

The CloudWatch Log Group does not use a customer-managed KMS key. KMS encryption is deferred for this development setup to avoid additional cost and complexity.

**2. CKV_AWS_338 – CloudWatch Log Retention**

Log retention is configured for 7 days instead of the 365-day minimum expected by this Checkov check. Short retention is intentional for this development environment.

**3. CKV2_AWS_5 – Security Group Attachment**

The application Security Group is not attached to an EC2 instance or network interface because compute resources have not yet been provisioned.

These findings have been reviewed and documented. They are not being represented as resolved.

## Day 5 Security Scan Evidence

![Day 5 Checkov Terraform Security Scan](screenshots/Day%205/Day5_Checkov_Security_Scan.png)

## Terraform Validation

- `terraform fmt` – Successful
- `terraform validate` – Successful
- `terraform plan` – Successful
- Planned resources: 12 to add, 0 to change, 0 to destroy.

**Deployment Status:** Terraform plan reviewed successfully. No `terraform apply` was performed, and no AWS infrastructure was deployed.

---

# Day 6 – AWS Infrastructure Deployment Readiness Review

## Objective

Performed a structured deployment-readiness review of the Terraform-based AWS infrastructure, focusing on configuration validation, security controls, provider consistency, state management, and Git repository security.

## Activities Completed

- Verified AWS CLI identity and configured AWS region.
- Reviewed Terraform infrastructure configuration files.
- Executed `terraform fmt -check` successfully.
- Executed `terraform validate` successfully.
- Generated and reviewed the Terraform execution plan.
- Reviewed VPC, subnet, Internet Gateway, and route table configuration.
- Reviewed Security Group ingress and egress rules.
- Reviewed IAM permissions configured for VPC Flow Logs.
- Reviewed CloudWatch Log Group configuration and retention settings.
- Verified AWS provider configuration.
- Verified the Terraform dependency lock file.
- Reviewed Terraform state availability.
- Reviewed `.gitignore` exclusions for Terraform-related files.
- Verified Git repository status and tracked provider lock file.
- Confirmed that the working tree was clean and synchronized with the remote repository.

## Terraform Plan Summary

| Metric | Result |
|---|---|
| Resources to create | 12 |
| Resources to change | 0 |
| Resources to destroy | 0 |
| Terraform validation | Successful |
| AWS region | eu-north-1 |
| AWS provider version | 6.75.0 |

## Security Review

- Automatic public IP assignment is disabled on the subnet.
- Default Security Group ingress and egress rules are restricted.
- Application Security Group HTTP ingress is optional and disabled by default.
- Outbound Security Group traffic is restricted to HTTPS and DNS.
- VPC Flow Logs are configured to capture all traffic.
- IAM permissions for Flow Logs delivery were reviewed.
- Terraform state and sensitive variable files are excluded through `.gitignore`.
- Terraform provider lock file is tracked in Git for dependency consistency.

## Findings and Considerations

- CloudWatch Log Group retention is configured for 7 days.
- Customer-managed KMS encryption is not configured.
- Application Security Group is not yet attached to an EC2 instance or network interface.
- CloudWatch Logs and VPC Flow Logs may incur AWS charges after deployment.
- Infrastructure deployment requires a further cost and security assessment.

The findings and limitations were reviewed and documented. No unresolved security finding is represented as fixed.

## Day 6 Implementation Evidence

### 1. Terraform Configuration Validation

![Day 6 Terraform Validation](screenshots/Day%206/Terraform_Validation.PNG)

### 2. Terraform Infrastructure Execution Plan

![Day 6 Terraform Plan](screenshots/Day%206/Terraform_Plan.PNG)

### 3. GitHub Commit and Push

![Day 6 GitHub Commit and Push](screenshots/Day%206/GitHub_Commit_Push.PNG)

## Deployment Readiness Status

Terraform configuration validation, security review, and deployment planning were completed successfully.

No `terraform apply` was executed. No AWS infrastructure was deployed during this review.

AWS deployment remains pending further cost assessment and explicit deployment approval.

---

# Technologies Used

- Python
- Flask
- Docker
- Git and GitHub
- GitHub Actions
- Pytest
- Trivy
- Checkov
- Terraform
- AWS
- Amazon VPC
- Amazon CloudWatch
- HCL
- YAML
- PowerShell

---

# Run Locally

Run the following commands from the project root:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r app/requirements.txt
python app/app.py
```

# Build Docker Image

```powershell
docker build -t devsecops-platform:v1 .
```

# Run Docker Container

```powershell
docker run -d --name devsecops-app -p 5000:5000 devsecops-platform:v1
```

# Application Endpoints

- Home: http://localhost:5000/
- Health: http://localhost:5000/health

Expected health response:

```json
{
  "status": "healthy"
}
```

---

# Terraform Commands

Run these commands from the Terraform directory:

```powershell
cd terraform
terraform init
terraform fmt
terraform validate
terraform plan
```

Note: `terraform plan` reviews proposed infrastructure changes. It does not deploy resources.

---

# Project Roadmap

- [x] Flask application and Docker containerization
- [x] GitHub Actions CI pipeline
- [x] Automated application testing
- [x] Trivy container vulnerability scanning
- [x] Terraform Infrastructure as Code configuration
- [x] Terraform security analysis with Checkov
- [x] VPC Flow Logs configuration
- [x] AWS infrastructure deployment readiness review
- [ ] AWS infrastructure deployment and verification
- [ ] Monitoring and logging verification
- [ ] Automation scripts
- [ ] Final testing and documentation

---

# Author

GitHub: https://github.com/1225ayaan

## Project Repository

https://github.com/1225ayaan/enterprise-devsecops-platform