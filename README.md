# Automated Multi-Environment Deployment Pipeline

An end-to-end DevOps project demonstrating automated application deployment across Development, Staging, and Production environments using Amazon Web Services (AWS), Terraform, Docker, and GitHub Actions.

## Project Overview

This project implements an automated multi-environment deployment pipeline for a React-based Learning Management System (LMS).

The objective is to demonstrate practical DevOps engineering skills through Infrastructure as Code (IaC), containerization, cloud infrastructure management, CI/CD automation, and secure AWS authentication.

The application is deployed across three independent environments, with shared infrastructure components to minimize unnecessary duplication.

## Architecture Overview

### Environment Strategy

| Environment | Git Branch | Deployment Target |
|---|---|---|
| Development | `release/dev` | AWS EC2 |
| Staging | `release/staging` | AWS EC2 |
| Production | `main` | AWS EC2 |

Each environment has its own GitHub Actions workflow and dedicated EC2 deployment target.

### AWS Infrastructure

The project uses the following AWS services:

- **Amazon VPC:** Shared networking infrastructure.
- **Amazon EC2:** Hosts the containerized application in each environment.
- **Amazon ECR:** Stores Docker images.
- **AWS IAM:** Manages permissions for EC2 and GitHub Actions.
- **AWS Systems Manager:** Executes remote deployment commands without SSH access.
- **AWS IAM OIDC Identity Provider:** Enables GitHub Actions to authenticate with AWS without long-lived access keys.
- **Terraform:** Provisions and manages cloud infrastructure.

## CI/CD Pipeline

The deployment process follows these stages:

1. A developer pushes changes to an environment branch.
2. GitHub Actions checks out the source code.
3. Node.js dependencies are installed.
4. ESLint validates the application.
5. The React application is built.
6. A Docker image is created and tagged using the Git commit SHA.
7. The image is pushed to Amazon ECR.
8. GitHub Actions authenticates with AWS through OIDC.
9. AWS Systems Manager executes deployment commands on the target EC2 instance.
10. The deployment is verified through an application health check.

The deployment process includes rollback logic to restore the previous container image if the new deployment fails its health check.

## Infrastructure as Code

Terraform configurations are organized into reusable modules and environment-specific directories.

The reusable modules cover:

- EC2 instances
- IAM roles and instance profiles
- Security groups
- VPC networking
- Subnets and route tables
- GitHub Actions IAM roles
- Amazon ECR

The Development, Staging, and Production environments reuse shared infrastructure where appropriate while maintaining separate application resources.

## Security Implementation

Security measures implemented include:

- OIDC-based GitHub Actions authentication.
- No long-lived AWS access keys stored in GitHub Actions.
- Environment-specific IAM roles.
- AWS Systems Manager instead of SSH for remote deployment.
- IMDSv2 enforcement on EC2 instances.
- Encrypted EBS root volumes.
- ECR access controlled through IAM permissions.

**Current limitation:** The application is exposed over HTTP. HTTPS and production-grade ingress security are planned improvements.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| CI/CD | GitHub Actions |
| Authentication | AWS IAM, OIDC |
| Remote Execution | AWS Systems Manager |
| Frontend | React, Vite |
| Web Server | Nginx |
| Runtime | Node.js |

## Key DevOps Skills Demonstrated

- Multi-environment cloud infrastructure design.
- Infrastructure provisioning using reusable Terraform modules.
- AWS IAM role and policy configuration.
- GitHub Actions CI/CD pipeline development.
- OIDC-based cloud authentication.
- Docker image creation and registry management.
- Automated deployment using AWS Systems Manager.
- Deployment health checks and rollback mechanisms.
- Git branching and environment promotion.

## Future Improvements

- Implement HTTPS.
- Add monitoring, logging, and alerting.
- Introduce automated integration tests.

## Repository

**GitHub:** https://github.com/e-kamasah/lms-lunch