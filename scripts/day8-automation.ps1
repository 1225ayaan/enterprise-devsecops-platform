
$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path -Parent $PSScriptRoot
$TerraformDir = Join-Path $ProjectRoot "terraform"
$PythonExe = Join-Path $ProjectRoot ".venv\Scripts\python.exe"

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host " DAY 8 - DEVSECOPS AUTOMATION" -ForegroundColor Cyan
Write-Host "====================================`n" -ForegroundColor Cyan

function Run-Check {
    param (
        [string]$Name,
        [scriptblock]$Command
    )

    Write-Host "`n[RUNNING] $Name" -ForegroundColor Yellow

    try {
        $global:LASTEXITCODE = 0
        & $Command

        if ($LASTEXITCODE -ne 0) {
            throw "$Name failed with exit code $LASTEXITCODE"
        }

        Write-Host "[PASSED] $Name" -ForegroundColor Green
    }
    catch {
        Write-Host "[FAILED] $Name" -ForegroundColor Red
        throw
    }
}

Push-Location $ProjectRoot

try {
    if (-not (Test-Path $PythonExe)) {
        throw "Project virtual environment Python was not found."
    }

    Run-Check "Python Application Tests" {
        & $PythonExe -m pytest tests -v
    }

    Run-Check "Docker Image Build" {
        docker build -t devsecops-platform:day8 .
    }

    Push-Location $TerraformDir

    try {
        Run-Check "Terraform Format Check" {
            terraform fmt -check -recursive
        }

        Run-Check "Terraform Validation" {
            terraform validate
        }
    }
    finally {
        Pop-Location
    }

    Write-Host "`n====================================" -ForegroundColor Green
    Write-Host " ALL DAY 8 AUTOMATION CHECKS PASSED!" -ForegroundColor Green
    Write-Host "====================================`n" -ForegroundColor Green
}
finally {
    Pop-Location
}
