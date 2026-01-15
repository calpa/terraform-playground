# Docker Container Demo with Terraform

This Terraform configuration demonstrates how to manage Docker containers using Terraform's Docker provider.

## Overview

This demo creates and manages a HashiCorp Vault container using infrastructure as code principles.

## Files Structure

```
docker-container/
├── main.tf          # Terraform provider configuration
├── docker.tf        # Docker image and container resources
├── README.md        # This documentation
└── terraform.tfstate # State file (auto-generated)
```

## Resources Created

- **Docker Image**: `hashicorp/vault:1.17.1`
- **Docker Container**: `terraform_vault`
  - Port mapping: `8200:8200` (host:container)
  - Restart policy: `unless-stopped`

## Prerequisites

1. **Docker Engine**: Install and start Docker
   ```bash
   # macOS
   brew install --cask docker
   
   # Start Docker Desktop
   ```

2. **Terraform**: Install Terraform CLI
   ```bash
   # macOS
   brew install terraform
   ```

## Usage

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Plan the deployment**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply
   ```

4. **Verify the container**:
   ```bash
   docker ps
   # Should show terraform_vault container running
   
   # Access Vault UI
   open http://localhost:8200
   ```

5. **Clean up resources**:
   ```bash
   terraform destroy
   ```

## Container Details

### Vault Configuration
- **Image**: `hashicorp/vault:1.17.1`
- **Container Name**: `terraform_vault`
- **Port**: 8200 (HTTP API and UI)
- **Restart Policy**: `unless-stopped`

### Accessing Vault
Once running, you can access Vault at:
- **UI**: http://localhost:8200
- **API**: http://localhost:8200/v1/

## Terraform Provider Configuration

```hcl
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}
```

## Docker Resources

```hcl
resource "docker_image" "vault" {
  name = "hashicorp/vault:1.17.1"
}

resource "docker_container" "vault" {
  image = docker_image.vault.image_id
  name  = "terraform_vault"
  
  ports {
    internal = 8200
    external = 8200
  }
  
  restart = "unless-stopped"
}
```

## Benefits of Using Terraform for Docker

1. **Infrastructure as Code**: Version control your container configurations
2. **Reproducibility**: Consistent deployments across environments
3. **State Management**: Terraform tracks container state and changes
4. **Multi-Provider**: Manage containers alongside other infrastructure
5. **Lifecycle Management**: Easy updates, scaling, and cleanup

## Common Operations

### Check Container Status
```bash
terraform show
docker ps | grep terraform_vault
```

### View Container Logs
```bash
docker logs terraform_vault
```

### Access Container Shell
```bash
docker exec -it terraform_vault sh
```

### Update Container
Modify `docker.tf` and run:
```bash
terraform plan
terraform apply
```

## Troubleshooting

### Docker Daemon Not Running
```bash
# Start Docker Desktop or Docker daemon
docker version
```

### Port Already in Use
Change the external port in `docker.tf`:
```hcl
ports {
  internal = 8200
  external = 8201  # Use different port
}
```

### Permission Issues
```bash
# Add user to docker group (Linux/macOS)
sudo usermod -aG docker $USER
# Log out and back in
```

## Next Steps

- Add environment variables for Vault configuration
- Implement volume mounts for data persistence
- Add network configuration for multi-container setups
- Explore other Docker resources (networks, volumes, secrets)
