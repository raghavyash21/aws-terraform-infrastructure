# AWS Infrastructure Automation Using Terraform & GitHub Actions

**Owner:** Yash Vardhan Raghav

## 1. Project Overview

This project provisions and manages AWS infrastructure using Terraform and automates the deployment process through GitHub Actions.

The infrastructure is deployed in the **US East (N. Virginia) – `us-east-1`** region.

The project demonstrates Infrastructure as Code (IaC), reusable Terraform modules, secure remote state management, and CI/CD automation.

## 2. Architecture

The deployment includes:

- Amazon VPC
- Two public subnets
- Internet Gateway
- Route table and subnet associations
- Security Group
- EC2 instance
- Elastic IP
- Amazon S3 application bucket
- IAM Role and Instance Profile

## 3. Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Git and GitHub
- GitHub Actions
- Amazon EC2
- Amazon VPC
- Amazon S3
- AWS IAM
- Nginx

## 4. Project Structure

```text
aws-terraform-infrastructure/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── modules/
│   ├── networking/
│   └── compute/
│
├── terraform-state-bootstrap/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── backend.tf
├── versions.tf
├── terraform.tfvars
├── .gitignore
└── README.md
```

## 5. Terraform Modules

### Networking Module

Responsible for creating:

- VPC
- Public subnets
- Internet Gateway
- Route table
- Route table associations
- Security Group

### Compute Module

Responsible for creating:

- EC2 instance
- Elastic IP
- IAM Role and Instance Profile
- Nginx web server using EC2 User Data

## 6. Remote State Management

Terraform uses an Amazon S3 bucket for remote state storage.

The backend is configured with Terraform-supported state locking using `use_lockfile = true`.

Terraform state files and sensitive local configuration files are excluded from Git using `.gitignore`.

## 7. Security Configuration

The project implements:

- IAM Role and Instance Profile for EC2
- GitHub Actions authentication using AWS OIDC
- No hardcoded AWS access keys in the workflow
- Security Group rules for required web traffic
- S3 bucket versioning
- S3 server-side encryption
- S3 public access protection
- Remote Terraform state storage

## 8. GitHub Actions CI/CD Pipeline

The workflow is located at:

`.github/workflows/terraform.yml`

The pipeline performs the following steps:

1. Checkout repository
2. Configure AWS credentials using OIDC
3. Set up Terraform
4. Terraform Format
5. Terraform Init
6. Terraform Validate
7. Terraform Plan
8. Upload Terraform Plan as an artifact
9. Run the approved Terraform Apply workflow
10. Display Terraform Outputs
11. Validate EC2 and the web server

Pushes to the `main` branch trigger the workflow. A manual workflow dispatch with the apply confirmation set to `yes` runs the Apply job.

## 9. Deployment Instructions

### Prerequisites

- AWS account
- Terraform installed
- AWS CLI installed
- Git installed
- GitHub repository
- AWS IAM OIDC configuration for GitHub Actions

### Clone the Repository

```bash
git clone https://github.com/raghavyash21/aws-terraform-infrastructure.git
```

### Open the Project Directory

```bash
cd aws-terraform-infrastructure
```

### Initialize Terraform

```bash
terraform init
```

### Format Terraform Files

```bash
terraform fmt -recursive
```

### Validate Configuration

```bash
terraform validate
```

### Preview Infrastructure Changes

```bash
terraform plan
```

### Apply Infrastructure Changes

```bash
terraform apply
```

### View Deployment Outputs

```bash
terraform output
```

## 10. Deployment Outputs

The successful GitHub Actions deployment reported:

| Output | Deployed value |
|---|---|
| AWS Region | `us-east-1` |
| EC2 Instance ID | `i-0c1c143d284ffa533` |
| Elastic IP | `3.224.7.238` |
| Application URL | http://3.224.7.238 |
| Environment | `dev` |
| VPC ID | `vpc-0b664acf32db9a8e4` |

### Application Landing Page

**Successfully deployed with Terraform!**

Automated using AWS and GitHub Actions.

## 11. Verification

The deployment was verified through:

- Successful GitHub Actions Plan job
- Successful GitHub Actions Apply job
- Terraform output generation
- EC2 instance running
- EC2 status checks passing
- HTTP access to the application through the Elastic IP
- AWS S3 bucket configuration
- Security Group HTTP inbound rule

## 12. Project Evidence

Project evidence screenshots should be saved in the `screenshots/` directory.

Recommended evidence:

- GitHub Actions successful workflow
- Terraform Plan and Apply logs
- Terraform outputs
- Working application in browser
- EC2 instance running
- VPC and subnet configuration
- Security Group inbound rules
- S3 versioning and encryption
- S3 public access protection
- IAM Role and Instance Profile
- Remote state bucket configuration

## 13. Repository

**GitHub Repository:**  
https://github.com/raghavyash21/aws-terraform-infrastructure

## 14. Project Information

| Field | Details |
|---|---|
| Project | AWS Infrastructure Automation Using Terraform & GitHub Actions |
| Owner | Yash Vardhan Raghav |
| Cloud Provider | Amazon Web Services |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| Region | US East (N. Virginia) |

---

**Developed by Yash Vardhan Raghav**