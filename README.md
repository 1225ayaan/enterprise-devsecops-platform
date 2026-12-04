# Enterprise-Grade DevSecOps Platform

A hands-on DevSecOps portfolio project focused on building, testing, securing, and managing application infrastructure using modern DevOps tools and cloud technologies.

## Project Overview

This project demonstrates a step-by-step DevSecOps workflow, including Docker containerization, automated CI pipelines, application testing, container vulnerability scanning, Infrastructure as Code (IaC) using Terraform, AWS infrastructure security analysis, application monitoring, and PowerShell automation.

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
- Verified that the working tree was clean and synchronized with the remote repository.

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

# Day 7 – Application Monitoring and Logging

## Objective

Reviewed application health, Docker container logs, resource utilization, and AWS CloudWatch logging configuration as part of the DevSecOps monitoring and observability workflow.

All monitoring activities were performed locally. No AWS infrastructure was deployed.

## 1. Docker Container Monitoring

- Inspected existing Docker containers using `docker ps -a`.
- Identified the stopped application container.
- Reviewed container logs using `docker logs devsecops-app`.
- Successfully restarted the Flask application container.
- Verified that the container was running on port 5000.

## 2. Application Health Checks

Verified both Flask application endpoints:

| Endpoint | Result |
|---|---|
| `/health` | HTTP 200 – healthy |
| `/` | HTTP 200 – Application working successfully |

Performed five consecutive health checks using PowerShell.

**Health Check Results: 5/5 Successful**

All five checks returned the expected `healthy` status.

## 3. Docker Resource Monitoring

Inspected container resource utilization using:

`docker stats devsecops-app --no-stream`

| Metric | Observed Value |
|---|---:|
| CPU Usage | 0.03% |
| Memory Usage | 22.5 MiB |
| Memory Utilization | 1.26% |
| Running Processes | 1 |
| Network Input | 6.01 kB |
| Network Output | 4.09 kB |
| Block I/O Read | 27.8 MB |
| Block I/O Write | 0 B |

These values represent a point-in-time resource snapshot and not continuous monitoring.

## 4. Application Log Analysis

Reviewed Flask application logs and confirmed successful requests to the home and health endpoints.

The logs showed:

- Successful Flask application startup.
- Successful HTTP 200 response from `/`.
- Successful HTTP 200 response from `/health`.
- No application errors in the inspected log output.

The Flask development-server warning was also observed. A production WSGI server should be used for production deployments.

## 5. AWS CloudWatch Logging Configuration Review

Reviewed the Terraform logging configuration in `terraform/logging.tf`.

Components reviewed:

- CloudWatch Log Group: `/aws/vpc/devsecops-flow-logs`
- Log retention: 7 days
- IAM Role for VPC Flow Logs
- IAM inline policy for CloudWatch Logs
- VPC Flow Logs with `traffic_type = "ALL"`
- CloudWatch Logs as the configured destination

The Terraform configuration was reviewed locally. Actual CloudWatch log ingestion was not verified because AWS infrastructure has not been deployed.

## 6. Terraform Configuration Validation

Executed the following Terraform checks:

- `terraform fmt -check` – Successful
- `terraform validate` – Successful
- `terraform plan` – Successful

Terraform configuration validation completed successfully.

## 7. Terraform Plan Summary

| Metric | Result |
|---|---:|
| Resources to create | 12 |
| Resources to change | 0 |
| Resources to destroy | 0 |
| AWS region | eu-north-1 |
| Terraform validation | Successful |

The execution plan includes the VPC, subnet, Internet Gateway, route table, Security Groups, IAM resources, CloudWatch Log Group, and VPC Flow Logs.

## 8. Deployment and Cost Considerations

- No `terraform apply` was executed.
- No AWS infrastructure was deployed during Day 7.
- CloudWatch logging and VPC Flow Logs remain configured in Terraform but are not active AWS services for this project.
- AWS deployment remains subject to further cost assessment and explicit approval.

## Day 7 Completion Summary

Completed local Docker monitoring, application health checks, container resource inspection, application log analysis, and Terraform logging configuration review.

**Monitoring verification was limited to the local application and container. Live AWS CloudWatch monitoring and log ingestion remain pending infrastructure deployment.**

## Day 7 Screenshots and Evidence

### 1. Application Health Checks

![Day 7 Application Health Checks](screenshots/Day%207/Application_Health_Checks.PNG)

### 2. Docker Resource Monitoring

![Day 7 Docker Resource Monitoring](screenshots/Day%207/Docker_Resource_Monitoring.PNG)

### 3. Terraform Configuration Validation

![Day 7 Terraform Validation](screenshots/Day%207/Terraform_Validation.PNG)

### 4. Terraform Infrastructure Execution Plan

**Plan Evidence – Part 1**

![Day 7 Terraform Plan Part 1](screenshots/Day%207/Terraform_Plan1.PNG)

**Plan Evidence – Part 2**

![Day 7 Terraform Plan Part 2](screenshots/Day%207/Terraform_Plan2.PNG)

**Plan Evidence – Part 3**

![Day 7 Terraform Plan Part 3](screenshots/Day%207/Terraform_Plan3.PNG)

**Plan Evidence – Part 4**

![Day 7 Terraform Plan Part 4](screenshots/Day%207/Terraform_Plan4.PNG)

**Plan Evidence – Part 5**

![Day 7 Terraform Plan Part 5](screenshots/Day%207/Terraform_Plan5.PNG)

**Plan Evidence – Part 6**

![Day 7 Terraform Plan Part 6](screenshots/Day%207/Terraform_Plan6.PNG)

**Plan Evidence – Part 7**

![Day 7 Terraform Plan Part 7](screenshots/Day%207/Terraform_Plan7.PNG)

---

# Day 8 – PowerShell Automation and Validation

## Objective

Developed a PowerShell automation script to execute essential DevSecOps project validation tasks through a single command.

## 1. Automation Script

Created the automation script:

`scripts/day8-automation.ps1`

The script automates the following tasks:

- Verifies the project Python virtual environment.
- Runs Python application unit tests using pytest.
- Builds the Docker image.
- Checks Terraform formatting.
- Validates Terraform configuration.
- Displays individual success or failure messages for each check.
- Stops execution if a validation step fails.

## 2. Automation Execution

Executed the automation script from the project root using PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\day8-automation.ps1
```

## 3. Automation Results

| Validation | Result |
|---|---|
| Python Application Tests | 2 Passed |
| Docker Image Build | Passed |
| Terraform Format Check | Passed |
| Terraform Validation | Passed |
| Overall Automation | Successful |

### Python Application Tests

- Total tests executed: 2
- Passed: 2
- Failed: 0

### Docker Image Build

Successfully built the Docker image:

`devsecops-platform:day8`

### Terraform Validation

- `terraform fmt -check -recursive` – Successful
- `terraform validate` – Successful

## 4. Day 8 Screenshot Evidence

### PowerShell Automation Execution

![Day 8 Automation Success](screenshots/Day%208/Day8_Automation_Success.PNG)

## 5. Deployment Status

- PowerShell automation completed successfully.
- Python application tests passed.
- Docker image built successfully.
- Terraform formatting and validation completed successfully.
- No AWS infrastructure was deployed during this automation.
- No `terraform apply` was executed.

## Day 8 Completion Summary

Successfully implemented and executed a PowerShell automation script that combines application testing, Docker image building, and Terraform validation into a repeatable workflow.

**Overall Result: All Day 8 automation checks passed successfully.**

AWS infrastructure deployment and live CloudWatch verification remain pending.

---

# Day 9 – Final Testing and Project Verification

## Objective

Performed final application testing, Docker image verification, container vulnerability scan review, Terraform security analysis, and infrastructure configuration validation.

## 1. Python Application Tests

Executed the automated test suite:

```powershell
.\.venv\Scripts\python.exe -m pytest tests -v
```

Results:

- Total tests: 2
- Passed: 2
- Failed: 0

Both the home endpoint and health endpoint tests passed successfully.

## 2. Docker Image Build and Verification

Successfully built the final Docker image:

`devsecops-platform:day9`

Verified that the following project image tags were available locally:

- `devsecops-platform:v1`
- `devsecops-platform:day8`
- `devsecops-platform:day9`

Docker image build and local image verification completed successfully.

## 3. Trivy Vulnerability Scan Review

Reviewed the successful GitHub Actions Trivy scan using `aquasecurity/trivy-action@v0.36.0`.

| Scan Detail | Result |
|---|---|
| Trivy version | 0.70.0 |
| Scanned image | devsecops-platform:v1 |
| Debian OS package vulnerabilities | 0 |
| Python dependency vulnerabilities | 0 |
| HIGH and CRITICAL vulnerability gate | Passed |
| GitHub Actions scan | Successful |

The Trivy verification was performed through GitHub Actions. A local Windows Trivy installation was not used.

## 4. Checkov Terraform Security Review

Executed Checkov against the Terraform configuration.

| Security Metric | Result |
|---|---:|
| Passed checks | 29 |
| Failed checks | 3 |
| Skipped checks | 0 |

The three previously documented findings remain:

- CKV_AWS_158 – CloudWatch Log Group KMS encryption.
- CKV_AWS_338 – CloudWatch Log Group retention period.
- CKV2_AWS_5 – Application Security Group attachment.

These findings were reviewed and documented, not represented as resolved.

## 5. Terraform Final Validation

Executed the final Terraform checks:

- `terraform fmt -check -recursive` – Successful
- `terraform validate` – Successful
- `terraform plan` – Successful

### Final Terraform Plan Summary

| Metric | Result |
|---|---:|
| Resources to add | 12 |
| Resources to change | 0 |
| Resources to destroy | 0 |
| AWS region | eu-north-1 |

Terraform formatting, configuration validation, and execution plan review completed successfully.

## 6. Deployment Status

- Final Terraform plan reviewed successfully.
- No `terraform apply` was executed.
- No AWS infrastructure was deployed.
- Live AWS CloudWatch log ingestion was not verified.
- Deployment remains pending separate cost assessment and explicit approval.

## Day 9 Completion Summary

Completed final Python testing, Docker image build and verification, Trivy scan review, Checkov security analysis, and Terraform formatting, validation, and plan review.

**Final local validation: Successful.**

The nine-day DevSecOps portfolio project implementation, testing, and documentation are complete. Actual AWS deployment and live CloudWatch verification remain outside the completed scope.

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
- [x] VPC Flow Logs Terraform configuration
- [x] AWS infrastructure deployment readiness review
- [x] Local application health monitoring
- [x] Docker container log and resource monitoring
- [x] Terraform logging configuration review
- [x] PowerShell automation scripts and validation
- [x] Final testing and documentation
- [ ] AWS infrastructure deployment and live CloudWatch verification

---

# Author

GitHub: https://github.com/1225ayaan

## Project Repository

https://github.com/1225ayaan/enterprise-devsecops-platform