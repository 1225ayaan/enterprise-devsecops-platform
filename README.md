# Enterprise-Grade DevSecOps Platform

A hands-on DevSecOps portfolio project focused on building, testing, securing, and deploying applications using modern DevOps tools and cloud technologies.

## Project Overview

This project demonstrates a step-by-step implementation of a DevSecOps workflow, including Docker containerization, automated CI pipelines, application testing, and container vulnerability scanning.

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

# Technologies Used

- Python
- Flask
- Docker
- Git and GitHub
- GitHub Actions
- Pytest
- Trivy
- YAML
- PowerShell

---

# Run Locally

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

# Project Roadmap

- [x] Flask application and Docker containerization
- [x] GitHub Actions CI pipeline
- [x] Automated application testing
- [x] Trivy container vulnerability scanning
- [ ] Terraform Infrastructure as Code
- [ ] AWS cloud deployment
- [ ] Monitoring and logging
- [ ] Automation scripts

---

# Author

GitHub: https://github.com/1225ayaan

Project Repository:
https://github.com/1225ayaan/enterprise-devsecops-platform
