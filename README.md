# Terraform Docker DevOps Project

![License](https://img.shields.io/badge/license-MIT-green)
![Terraform](https://img.shields.io/badge/Terraform-1.5%2B-7B42BC)
![Docker](https://img.shields.io/badge/Docker-Local%20Container-blue)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF)

A beginner-friendly DevOps portfolio project that provisions a local Nginx container with Terraform and Docker.

## Table of Contents

- [Overview](#overview)
- [Learning Outcomes](#learning-outcomes)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Terraform Commands](#terraform-commands)
- [Docker Commands](#docker-commands)
- [Jenkins Pipeline](#jenkins-pipeline)
- [Troubleshooting](#troubleshooting)
- [Common Terraform Commands](#common-terraform-commands)
- [Project Structure](#project-structure)
- [License](#license)

## Overview

This project demonstrates a simple local Infrastructure as Code workflow:

- use the Docker provider in Terraform
- pull the Nginx image
- create a Docker container
- expose the application at http://localhost:8080

## Learning Outcomes

By completing this project, you will understand:

- how Terraform provisions local infrastructure
- how providers work in Terraform
- how Docker containers can be managed from IaC
- how a simple CI pipeline can automate validation steps

## Architecture

```text
Developer
  ↓
GitHub Repository
  ↓
Jenkins Pipeline
  ↓
Terraform
  ↓
Docker Provider
  ↓
Docker Engine
  ↓
Nginx Container
  ↓
http://localhost:8080
```

## Prerequisites

Install the following tools:

- Terraform
- Docker Desktop or Docker Engine
- Git
- PowerShell, Bash, or Git Bash

## Quick Start

1. Clone the repository.
2. Start Docker.
3. Change into the project folder.
4. Run the commands below.

## Terraform Commands

Run these from the repository root:

```bash
terraform -chdir=terraform init
terraform -chdir=terraform validate
terraform -chdir=terraform plan
terraform -chdir=terraform apply -auto-approve
terraform -chdir=terraform state list
terraform -chdir=terraform destroy -auto-approve
```

## Docker Commands

Useful Docker commands:

```bash
docker ps
docker logs <container-name>
docker rm -f <container-name>
docker images
```

## Jenkins Pipeline

The Jenkins pipeline runs the main Terraform workflow in an automated way.

Stages:

1. Checkout
2. Terraform Init
3. Terraform Validate
4. Terraform Plan
5. Terraform Apply

Post actions:

- show a success message when the pipeline completes
- show a failure message when it fails
- clean the workspace at the end

## Troubleshooting

If the container does not start:

- confirm Docker is running
- verify the port 8080 is not already in use
- run terraform destroy and then terraform apply again

## Common Terraform Commands

```bash
terraform -chdir=terraform fmt -recursive
terraform -chdir=terraform validate
terraform -chdir=terraform plan
terraform -chdir=terraform apply -auto-approve
terraform -chdir=terraform destroy -auto-approve
```

## Project Structure

```text
.github/         GitHub Actions workflow
scripts/         Helper shell scripts
docs/            Project documentation
screenshots/     Screenshot placeholders
tests/           Validation notes
terraform/       Terraform configuration files
```

## License

This project is licensed under the MIT License.
