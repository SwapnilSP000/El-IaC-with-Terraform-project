# Terraform Docker DevOps Project

![License](https://img.shields.io/badge/license-MIT-green)
![Terraform](https://img.shields.io/badge/Terraform-1.5%2B-7B42BC)
![Docker](https://img.shields.io/badge/Docker-Local%20Container-blue)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF)

A beginner-friendly DevOps portfolio project that provisions a local Nginx container with Terraform and Docker.

---

## Project Status

*   ✅ Terraform Configuration Completed
*   ✅ Docker Container Provisioned
*   ✅ Terraform State Verified
*   ✅ Infrastructure Destroyed Successfully
*   ✅ Jenkins Pipeline Added
*   ✅ GitHub Actions Validation Added
*   ✅ Documentation Completed

---

## Table of Contents

- [Project Overview](#project-overview)
- [Learning Outcomes](#learning-outcomes)
- [Skills Demonstrated](#skills-demonstrated)
- [Project Highlights](#project-highlights)
- [Project Outcome](#project-outcome)
- [Lessons Learned](#lessons-learned)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Terraform Commands](#terraform-commands)
- [Docker Commands](#docker-commands)
- [Jenkins Pipeline](#jenkins-pipeline)
- [Execution Screenshots](#execution-screenshots)
- [Troubleshooting](#troubleshooting)
- [Project Structure](#project-structure)
- [License](#license)

---

## Project Overview

This project demonstrates a simple local Infrastructure as Code (IaC) workflow using Terraform to manage local Docker containers. 

### Why Terraform?
Terraform allows you to define, provision, and configure infrastructure using a clean declarative language (HCL). Instead of manually launching servers or configuring containers, you define the desired state in files, and Terraform handles the creation and destruction.

### Why Docker?
Docker packages applications and their environment into lightweight containers. By combining Terraform with the Docker provider, we can locally simulate real-world cloud provisioning flows without incurring cloud costs.

### What Infrastructure is Created?
The configuration pulls a specific Nginx container image and deploys a single local container exposing web services on your local port `8081`.

---

## Learning Outcomes

By completing this project, I have developed a solid understanding of:
- **Infrastructure as Code (IaC)**: Setting up environments declaratively.
- **Terraform Providers**: Configuring the `kreuzwerker/docker` provider to interact with the Docker Engine.
- **Resource Lifecycle**: Managing creation, updates, and destruction of resources.
- **Terraform State**: How the state file (`terraform.tfstate`) is used to map resources to configurations.
- **Variables & Outputs**: Dynamically defining input parameters and surfacing endpoint information (like URLs).
- **CI/CD Basics**: Automating infrastructure format checks and validation steps.
- **Jenkins**: Writing a local declarative pipeline to run verification checks automatically.
- **GitHub Actions**: Creating workflow validations on code pushes and pull requests.

---

## Skills Demonstrated

- **Infrastructure & Containerization**: Terraform, Docker, HCL
- **Continuous Integration (CI/CD)**: Jenkins, GitHub Actions
- **Version Control & Repository Best Practices**: Git, GitHub, `.gitignore` configuration
- **Scripting & OS Basics**: PowerShell / Shell scripting, Linux filesystem concepts

---

## Project Highlights

- **Local Infrastructure Provisioning**: Fully automates Nginx setup on local workstations.
- **Docker Container Management**: Manages image pull, port mappings, and lifecycle cleanly using IaC.
- **Automated Validation**: Integrated format checking (`terraform fmt`) and validation checks.
- **Infrastructure Lifecycle**: Clear procedures for initializing, planning, executing, and tearing down environments.
- **Beginner-Friendly Layout**: Explicit separation of files for easy codebase onboarding.

---

## Project Outcome

The project successfully demonstrates provisioning a local Docker container using Terraform and managing the full infrastructure lifecycle. All local validation stages completed successfully, verified by both local execution and automated checks via GitHub Actions and Jenkins.

---

## Lessons Learned

- **State Importance**: State management is the backbone of Terraform; keeping it updated and properly ignored via `.gitignore` is crucial for avoiding conflicts.
- **Pipeline Consistency**: Ensuring validation runs in automated environments (GitHub Actions/Jenkins) matches local executions precisely.
- **Port Mapping**: Managing local host port availability is a key troubleshooting step for container deployments.

---

## Architecture

```text
Developer
  ↓
GitHub Repository
  ↓
Jenkins Pipeline / GitHub Actions
  ↓
Terraform
  ↓
Docker Provider
  ↓
Docker Engine
  ↓
Nginx Container
  ↓
http://localhost:8081
```

---

## Prerequisites

Install the following tools:
- Terraform
- Docker Desktop or Docker Engine
- Git
- PowerShell, Bash, or Git Bash

---

## Quick Start

1. Clone the repository.
2. Start Docker.
3. Change into the project folder.
4. Run the commands below.

---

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

---

## Docker Commands

Useful Docker commands for local verification:

```bash
docker ps
docker logs <container-name>
docker rm -f <container-name>
docker images
```

---

## Jenkins Pipeline

The Jenkins pipeline runs the main Terraform workflow in an automated way.

Stages:
1. **Checkout**: Retrieves source code.
2. **Terraform Init**: Downloads provider plugins.
3. **Terraform Validate**: Checks HCL validity.
4. **Terraform Plan**: Generates an execution plan.
5. **Terraform Apply**: Provisions the local Docker container.

---

## Execution Screenshots

| Step | Screenshot |
|------|------------|
| Terraform Init | *[Placeholder for screenshots/terraform-init.png]* |
| Terraform Validate | *[Placeholder for screenshots/terraform-validate.png]* |
| Terraform Plan | ![Terraform Plan](screenshots/terraform-plan.png) |
| Terraform Apply | ![Terraform Apply](screenshots/terraform-apply.png) |
| Docker Container | ![Docker Container](screenshots/docker-ps.png) |
| Nginx Running | *[Placeholder for screenshots/nginx-browser.png]* |
| Terraform State | ![Terraform State](screenshots/terraform-state.png) |
| Terraform Destroy | ![Terraform Destroy](screenshots/terraform-destroy.png) |
| Jenkins Dashboard | *[Placeholder for screenshots/jenkins-dashboard.png]* |
| Jenkins Pipeline | *[Placeholder for screenshots/jenkins-pipeline.png]* |

*Note: Missing screenshots are kept as placeholders for future local environments.*

---

## Troubleshooting

If the container does not start:
- Confirm Docker is running.
- Verify the port `8081` is not already in use.
- Run `terraform destroy` and then `terraform apply` again.

---

## Project Structure

```text
.github/         GitHub Actions workflow
docs/            Project documentation
screenshots/     Execution screenshots
scripts/         Helper shell scripts
tests/           Validation notes
terraform/       Terraform configuration files
```

---

## License

This project is licensed under the MIT License.
