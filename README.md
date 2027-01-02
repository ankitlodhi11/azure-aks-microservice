git add README.mdcroservices Deployment – CloudPulse

[![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-blue)](https://azure.microsoft.com/)
[![Kubernetes](https://img.shields.io/badge/Container-Kubernetes-blue)](https://kubernetes.io/)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-purple)](https://www.terraform.io/)
[![Docker](https://img.shields.io/badge/Container-Docker-blue)](https://www.docker.com/)
[![Azure DevOps](https://img.shields.io/badge/CI%2FCD-Azure%20DevOps-blue)](https://azure.microsoft.com/en-us/products/devops)

## 📌 Project Overview

This project demonstrates an end-to-end deployment of a containerized microservices application named **CloudPulse** on Microsoft Azure Kubernetes Service (AKS).

The infrastructure is provisioned using Terraform, while Docker is used to containerize the application. Application images are stored in Azure Container Registry (ACR) and deployed to AKS using Kubernetes manifests.

External application traffic is routed through Azure Application Gateway Ingress Controller (AGIC).

The project also includes an Azure DevOps pipeline for Terraform validation, security scanning, cost estimation, manual approval, and infrastructure deployment.

## 🌐 Live Application

**Application URL:** http://aaoindiadekhe.online/

## 🏗️ Architecture Overview

### Application Deployment Flow

```text
Developer
    |
    v
Source Code Repository (GitHub)
    |
    v
Docker Build
    |
    v
Azure Container Registry (ACR)
    |
    v
Azure Kubernetes Service (AKS)
    |
    v
Kubernetes Deployment
    |
    v
Kubernetes Service
    |
    v
AGIC Ingress Controller
    |
    v
Azure Application Gateway
    |
    v
Custom Domain
    |
    v
CloudPulse Application
```

### Infrastructure Deployment Flow

```text
GitHub Repository
       |
       v
Azure DevOps Pipeline
       |
       v
Checkov Security Scan
       |
       v
Terraform Init
       |
       v
Terraform Plan
       |
       v
Infracost Cost Estimation
       |
       v
Manual Approval
       |
       v
Terraform Apply
       |
       v
Azure Infrastructure
```

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | Microsoft Azure |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Orchestration | Kubernetes, AKS |
| Container Registry | Azure Container Registry |
| Ingress | Azure Application Gateway, AGIC |
| CI/CD | Azure DevOps |
| Security Scanning | Checkov |
| Cost Estimation | Infracost |
| Version Control | Git, GitHub |
| Deployment | Kubernetes YAML Manifests |

## 📂 Repository Structure

```text
azure-aks-microservice/
│
├── infra-env/
│   └── dev/
│
├── manifest/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
│
├── modules/
│
├── azure-pipelines.yml
│
├── .gitignore
├── LICENSE
└── README.md
```

## ⚙️ Infrastructure Provisioning

Terraform is used to provision and manage Azure infrastructure.

Key implementation areas:

- Reusable Terraform modules.
- Environment-based infrastructure configuration.
- Remote Terraform state management using Azure Storage.
- Infrastructure planning and deployment through Azure DevOps.

## 🐳 Docker and Azure Container Registry

The application is containerized using Docker.

Images are pushed to Azure Container Registry (ACR), which acts as the private container image repository for AKS.

## ☸️ Kubernetes Deployment

Kubernetes manifests are used to deploy and expose the application.

Key Kubernetes resources:

- Deployment – manages application pods and replicas.
- Service – provides stable internal application access.
- Ingress – manages external HTTP routing.

## 🌐 Application Traffic Management

Azure Application Gateway Ingress Controller (AGIC) integrates Kubernetes Ingress resources with Azure Application Gateway.

The custom domain routes external application requests through Application Gateway to the Kubernetes service.

## 🔄 Azure DevOps Pipeline

The infrastructure pipeline includes:

1. Checkov – Terraform infrastructure security scanning.
2. Terraform Init – initializes the Terraform working directory and remote backend.
3. Terraform Plan – previews infrastructure changes.
4. Infracost – estimates infrastructure costs.
5. Manual Validation – approval before infrastructure deployment.
6. Terraform Apply – provisions infrastructure in Azure.

## 🚀 Application Access

Visit the live application:

http://aaoindiadekhe.online/

## 📚 Source Code

**GitHub Repository:**

https://github.com/ankitlodhi11/azure-aks-microservice

## 🎯 Key Learning Outcomes

- Hands-on experience with Azure Kubernetes Service.
- Infrastructure automation using Terraform.
- Docker image build and registry integration.
- Kubernetes deployment and service management.
- Application traffic routing using Azure Application Gateway and AGIC.
- Terraform security scanning and cost estimation.
- Infrastructure CI/CD automation using Azure DevOps.

---

**Author:** Ankit Lodhi

**Focus Areas:** Azure Cloud | Azure DevOps | Kubernetes | Terraform | DevSecOps
<<<<<<< HEAD
=======


cd "D:\Study notes\azure-aks-microservice"
code README.md

>>>>>>> punit
