
# Enterprise DevSecOps Platform

A hands-on DevSecOps portfolio project focused on building, securing, deploying, and monitoring applications using modern DevOps tools and cloud technologies.

## Day 1 – Project Setup and Docker

### Implemented
- Created a Python Flask application.
- Developed a health-check endpoint.
- Containerized the application using Docker.
- Built a Docker image.
- Ran the application inside a Docker container.
- Initialized Git version control.
- Pushed the project to GitHub.

### Tech Stack
- Python
- Flask
- Docker
- Git
- GitHub
- PowerShell

## Project Structure

```text
DevSecOps-Platform/
├── app/
│   ├── app.py
│   └── requirements.txt
├── Dockerfile
├── .dockerignore
└── .gitignore
```

## Run Locally

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r app/requirements.txt
python app/app.py
```

## Build Docker Image

```powershell
docker build -t devsecops-platform:v1 .
```

## Run Docker Container

```powershell
docker run -d --name devsecops-app -p 5000:5000 devsecops-platform:v1
```

## Application Endpoints

- Home: http://localhost:5000/
- Health: http://localhost:5000/health

Expected health response:

```json
{
  "status": "healthy"
}
```

## Roadmap

- GitHub Actions CI/CD pipeline
- Terraform Infrastructure as Code
- AWS cloud deployment
- Security scanning with Trivy
- Monitoring and logging

## Author

GitHub: https://github.com/1225ayaan

Project Repository:
https://github.com/1225ayaan/enterprise-devsecops-platform
