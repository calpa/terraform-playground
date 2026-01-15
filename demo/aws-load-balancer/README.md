# AWS Frontend-Backend with Load Balancers

This Terraform configuration creates a complete AWS infrastructure demonstrating Application and Network Load Balancers with frontend and backend applications.

## Architecture

- **Frontend**: Go web application served by Application Load Balancer (ALB)
- **Backend**: Go API server served by Network Load Balancer (NLB)
- **EC2 Instances**: Separate instances for frontend and backend
- **Security Groups**: Proper network security configuration
- **Target Groups**: Health checks and traffic routing

## Files Structure

```
aws-fe-be/
├── main.tf              # Provider and EC2 instances
├── variables.tf         # Input variables
├── load_balancers.tf    # ALB, NLB, and target groups
├── security_groups.tf   # Security group configurations
├── outputs.tf          # Output values
├── backend_user_data.sh # Backend application setup
├── frontend_user_data.sh # Frontend application setup
└── README.md           # This file
```

## Usage

1. **Configure Variables**: Update `terraform.tfvars` with your values:
   ```hcl
   vpc_id            = "your-vpc-id"
   public_subnet_ids = ["subnet-xxx", "subnet-yyy"]
   frontend_ami_id   = "ami-xxx"
   backend_ami_id    = "ami-yyy"
   key_name          = "your-key-pair"
   ```

2. **Initialize and Apply**:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

3. **Access Applications**:
   - Frontend: `http://<alb-dns-name>`
   - Backend API: `http://<nlb-dns-name>:8080/api`

## Applications

### Backend API
- **Port**: 8080
- **Endpoints**:
  - `/health` - Health check endpoint
  - `/api` - Main API endpoint
- **Response**: JSON with message, timestamp, and hostname

### Frontend Web App
- **Port**: 80
- **Functionality**: 
  - Displays frontend information
  - Calls backend API through NLB
  - Shows real-time backend response

## Load Balancer Configuration

### Network Load Balancer (NLB)
- **Type**: Network Load Balancer
- **Protocol**: TCP
- **Target**: Backend EC2 instance
- **Health Check**: HTTP `/health` endpoint

### Application Load Balancer (ALB)
- **Type**: Application Load Balancer
- **Protocol**: HTTP
- **Target**: Frontend EC2 instance
- **Health Check**: HTTP `/` endpoint

## Security Groups

- **Backend SG**: Allows traffic from NLB on port 8080
- **Frontend SG**: Allows traffic from ALB on port 80
- **NLB SG**: Allows inbound traffic on port 8080
- **ALB SG**: Allows inbound HTTP traffic on port 80

## Features

- **Auto Healing**: Health checks monitor instance health
- **Traffic Distribution**: Load balancers distribute traffic
- **Scalability**: Easy to add more instances to target groups
- **Security**: Proper security group isolation
- **Monitoring**: Health checks and logging

## Cleanup

```bash
terraform destroy
```
