# E-Commerce Infrastructure on Azure

## Overview

This repository contains the Infrastructure as Code (IaC) configuration used to deploy and manage the Azure infrastructure for my full-stack MERN e-commerce application.

The project demonstrates practical cloud engineering, infrastructure automation and DevOps concepts using Microsoft Azure, Terraform, Docker and GitHub.

---

## Project Outcome

✅ Successfully deployed a full-stack MERN e-commerce application to Microsoft Azure.

The deployed environment includes:

- Azure Virtual Machine (Ubuntu Linux)
- Azure Virtual Network (VNet)
- Subnet Configuration
- Network Security Group (NSG)
- Public IP Address
- Azure Storage Account
- Docker Containerised Frontend
- Node.js Backend API
- MongoDB Atlas Integration
- Infrastructure as Code using Terraform

The application is fully operational and accessible through the Azure-hosted environment.

---

## Project Gallery

### Azure Infrastructure

![Azure Infrastructure](portfolio-assets/02-azure-resource-group.png)

### Docker Deployment

![Docker Deployment](portfolio-assets/04-docker-container-running.png)

### MongoDB Atlas Database

![MongoDB Atlas](portfolio-assets/06-mongodb-atlas-cluster.png)

### Application Deployment Verification

![Backend API Running](portfolio-assets/05-backend-api-running.png)

---

## Why I Built This

I created this project to gain practical experience with cloud infrastructure, automation, deployment processes and modern DevOps practices.

Coming from a manufacturing, logistics and ERP background, I wanted to better understand how modern software applications are deployed, secured, monitored and maintained in cloud environments.

This project provided hands-on experience with real-world cloud deployment challenges including networking, security, containerisation, database connectivity and infrastructure automation.

---

## Project Goals

- Design and deploy secure cloud infrastructure
- Gain hands-on Azure experience
- Learn Infrastructure as Code (IaC)
- Deploy containerised applications using Docker
- Explore CI/CD concepts using GitHub Actions
- Implement cloud networking and security
- Develop Linux administration skills
- Understand cloud-based database integration

---

## Technologies Used

### Cloud & Infrastructure

- Microsoft Azure
- Terraform
- Azure Virtual Machines
- Azure Virtual Network (VNet)
- Azure Network Security Groups (NSG)
- Azure Storage Accounts

### Application Deployment

- Docker
- Ubuntu Linux
- Node.js
- React
- Express

### Database

- MongoDB Atlas

### DevOps & Automation

- Git
- GitHub
- GitHub Actions

---

## Deployed Infrastructure

The deployment currently contains:

- Resource Group
- Virtual Machine (Ubuntu)
- Virtual Network
- Subnet
- Network Interface
- Public IP Address
- Network Security Group
- Storage Account
- Docker Runtime Environment

Terraform is used to provision and manage all Azure resources.

---

## Relevant Infrastructure Concepts

This project demonstrates several modern cloud and DevOps concepts:

- Infrastructure as Code (Terraform)
- Cloud Networking
- Virtual Machines
- Network Security Groups
- Containerisation (Docker)
- Linux Administration
- Cloud Databases
- Source Control
- CI/CD Concepts
- Cloud Security
- Monitoring and Troubleshooting
- Infrastructure Documentation

---

## Architecture

![Architecture Diagram](architecture.png)

### High-Level Architecture

```text
User Browser
        │
        ▼
Azure Public IP
        │
        ▼
Ubuntu Virtual Machine
        │
 ┌──────┴──────┐
 ▼             ▼
Docker      Node.js API
Frontend         │
                 ▼
          MongoDB Atlas
```

---

## Features

### Infrastructure as Code

Infrastructure is provisioned and managed using Terraform, providing repeatable and consistent deployments on an Azure-hosted Ubuntu virtual machine.

### Cloud Deployment

The project demonstrates deployment of a complete MERN application into a cloud environment.

### Security

The infrastructure incorporates:

- Network Security Groups
- Controlled inbound access
- Public and private networking concepts
- Secure database authentication
- HTTPS-ready architecture

### Database Integration

MongoDB Atlas is used as the cloud-hosted database service for user authentication and order management.

---

## Challenges and Lessons Learned

During this project I gained practical experience troubleshooting:

- Terraform state management
- Azure region and resource availability issues
- Virtual machine provisioning
- Linux administration
- Docker deployments
- Network Security Group configuration
- MongoDB Atlas connectivity
- Frontend and backend integration
- Cloud networking concepts

These challenges provided valuable real-world experience in cloud infrastructure deployment and troubleshooting.

---

## Current Status

✅ Infrastructure deployed

✅ Azure Virtual Machine operational

✅ Docker deployment operational

✅ Frontend application deployed

✅ Backend API deployed

✅ MongoDB Atlas connected

✅ User authentication functional

✅ End-to-end application deployment completed

---

## Future Improvements

- Azure Container Apps deployment
- Kubernetes orchestration
- Automated CI/CD releases
- Infrastructure testing
- Monitoring dashboards
- Application logging
- Multi-environment deployments (Development/Test/Production)
- Azure Key Vault integration

---

## About Me

I currently work in a manufacturing environment supporting ERP-driven processes, planning, logistics and continuous improvement initiatives.

Alongside my operational experience, I am actively developing my skills in:

- Software Development
- Cloud Engineering
- Infrastructure Automation
- DevOps
- Azure
- Terraform
- Docker

This repository represents my practical learning journey into cloud infrastructure and modern platform engineering.

---

## Related Repository

Application Repository:

https://github.com/chrisegan22/ecommerce

---

## Connect

GitHub:

https://github.com/chrisegan22

---

## Disclaimer

This repository is a personal learning and portfolio project created for educational and professional development purposes.

No proprietary, confidential or employer-owned information is contained within this repository.

---

## License

MIT License