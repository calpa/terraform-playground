# Terraform Playground

[![Terraform](https://img.shields.io/badge/Terraform-1.0+-blue.svg)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-orange.svg)](https://aws.amazon.com/)
[![Docker](https://img.shields.io/badge/Docker-Container-blue.svg)](https://www.docker.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> 🎓 A comprehensive collection of Terraform examples and demos for studying and learning infrastructure as code

## Overview

This repository contains practical Terraform examples designed to help you learn and understand various infrastructure concepts and cloud services. Each demo is self-contained and demonstrates real-world scenarios.

## 🚀 Demos

### [AWS Load Balancer Demo](demo/aws-load-balancer/)
- **Technology**: AWS Application Load Balancer (ALB) & Network Load Balancer (NLB)
- **Architecture**: Frontend/Backend applications with Go
- **Features**: Auto-healing, health checks, traffic distribution
- **Learning**: Load balancing concepts, security groups, target groups

### [Docker Container Demo](demo/docker-container/)
- **Technology**: Docker containers with Terraform
- **Application**: HashiCorp Vault
- **Features**: Container lifecycle management, port mapping
- **Learning**: Docker provider, container orchestration basics

## 📁 Repository Structure

```
terraform-playground/
├── demo/
│   ├── aws-load-balancer/     # AWS ALB/NLB with Go apps
│   └── docker-container/      # Docker container management
├── README.md                  # This file
├── LICENSE                    # MIT License
└── .gitignore                 # Git ignore rules
```

## 🛠️ Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [AWS CLI](https://aws.amazon.com/cli/) (for AWS demos)
- [Docker](https://www.docker.com/get-started) (for Docker demos)
- AWS Account (for AWS demos)

## 🎯 Learning Objectives

This repository helps you master:

- **Infrastructure as Code**: Declarative resource management
- **AWS Services**: Load balancers, VPC, EC2, security groups
- **Container Orchestration**: Docker with Terraform
- **Best Practices**: Modular design, security, scalability
- **Real-world Scenarios**: Production-like architectures

## 🚀 Quick Start

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd terraform-playground
   ```

2. **Choose a demo**:
   ```bash
   cd demo/aws-load-balancer    # or demo/docker-container
   ```

3. **Initialize Terraform**:
   ```bash
   terraform init
   ```

4. **Plan and apply**:
   ```bash
   terraform plan
   terraform apply
   ```

5. **Clean up**:
   ```bash
   terraform destroy
   ```

## 📚 What You'll Learn

### AWS Load Balancer Demo
- ✅ Create VPC, subnets, and networking
- ✅ Deploy Application and Network Load Balancers
- ✅ Configure security groups and target groups
- ✅ Deploy Go applications with health checks
- ✅ Understand traffic distribution patterns

### Docker Container Demo
- ✅ Manage Docker images and containers
- ✅ Configure port mapping and restart policies
- ✅ Use Terraform Docker provider
- ✅ Implement container lifecycle management

## 🔧 Configuration

### AWS Credentials
Configure AWS credentials before running AWS demos:

```bash
aws configure
# OR export environment variables
export AWS_ACCESS_KEY_ID="your-key"
export AWS_SECRET_ACCESS_KEY="your-secret"
export AWS_DEFAULT_REGION="us-east-1"
```

### Terraform Variables
Each demo may have specific variables. Check individual `variables.tf` files:

```bash
terraform plan -var="instance_type=t3.micro"
```

## 🎓 Study Path

1. **Beginner**: Start with Docker Container Demo
   - Learn basic Terraform concepts
   - Understand resource lifecycle
   - Practice state management

2. **Intermediate**: Move to AWS Load Balancer Demo
   - Learn cloud infrastructure
   - Understand networking concepts
   - Practice security configurations

3. **Advanced**: Extend and customize demos
   - Add monitoring and logging
   - Implement multi-environment setups
   - Explore advanced Terraform features

## 🤝 Contributing

This is a learning repository. Feel free to:
- 🐛 Report issues or suggest improvements
- 💡 Add new demos or examples
- 📝 Improve documentation
- 🔄 Update examples to latest best practices

## 📖 Additional Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest)
- [Docker Provider Documentation](https://registry.terraform.io/providers/kreizwerker/docker/latest)
- [Terraform Best Practices](https://www.terraform.io/docs/cloud-docs/best-practices/index.html)

## ⚠️ Important Notes

- **Cost Awareness**: Some AWS resources may incur costs. Always clean up with `terraform destroy`
- **Security**: Never commit sensitive credentials to version control
- **Learning Focus**: These demos prioritize education over production readiness
- **Region Compatibility**: Some resources may vary by AWS region

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- Built for educational purposes and learning Terraform
- Inspired by real-world infrastructure patterns
- Community-driven examples and best practices

**Happy learning! 🚀**
