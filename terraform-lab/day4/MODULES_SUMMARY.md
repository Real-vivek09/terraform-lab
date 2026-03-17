# Assignment 4: Terraform Modules - Complete Implementation

## Status: ✅ SUCCESS

### Project Structure

```
terraform-lab/day4/
├── main.tf                          # Root configuration (provider + module calls)
├── outputs.tf                       # Root outputs (aggregates module outputs)
├── modules/
│   └── nginx_container/             # Reusable module
│       ├── main.tf                  # Container & image resources
│       ├── variables.tf             # Module input variables
│       └── outputs.tf               # Module output variables
└── terraform.tfstate                # Infrastructure state
```

### Module Design

#### Module: `nginx_container`

**Purpose**: Reusable module for creating a single nginx container with custom port mapping

**Input Variables**:
- `container_name` (string, required): Name of the Docker container
- `container_port` (number, required): External port to map (80→custom_port)
- `image_name` (string, optional): Docker image name (default: "nginx:latest")

**Output Variables**:
- `container_id`: Full container ID
- `container_name`: Container name
- `image_id`: Image SHA256 hash
- `service_url`: Formatted URL string
- `container_port`: External port number

**Resources Created by Module**:
1. `docker_image.nginx` - Pulls or references the Docker image
2. `docker_container.nginx` - Creates and manages the container

### Root Configuration

**Provider Configuration**:
- Docker provider (kreuzwerker/docker v3.6.2)

**Module Instantiations**:

1. **nginx_8081 module**:
   ```hcl
   module "nginx_8081" {
     source = "./modules/nginx_container"
     container_name = "terraform-nginx-8081"
     container_port = 8081
     image_name     = "nginx:latest"
   }
   ```

2. **nginx_8082 module**:
   ```hcl
   module "nginx_8082" {
     source = "./modules/nginx_container"
     container_name = "terraform-nginx-8082"
     container_port = 8082
     image_name     = "nginx:latest"
   }
   ```

### Deployment Results

#### Containers Created
```
CONTAINER ID   IMAGE          STATUS         PORTS                  NAMES
41126793ce7d   dec7a90bd097   Up 6 seconds   0.0.0.0:8081->80/tcp   terraform-nginx-8081
db34c1b2b4ed   dec7a90bd097   Up 5 seconds   0.0.0.0:8082->80/tcp   terraform-nginx-8082
```

#### Service URLs
- **Service 1**: http://localhost:8081
- **Service 2**: http://localhost:8082

### Terraform Outputs

```hcl
all_services = {
  "service_1" = "http://localhost:8081"
  "service_2" = "http://localhost:8082"
}

nginx_8081 = {
  "container_id"   = "41126793ce7d0be33142f0863401ab448ce853711519a72f1d736be8c1b3aef6"
  "container_name" = "terraform-nginx-8081"
  "image_id"       = "sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112"
  "service_url"    = "http://localhost:8081"
}

nginx_8082 = {
  "container_id"   = "db34c1b2b4ed016a994497762317937751a6ff21339b380110cbe0a98dd223ad"
  "container_name" = "terraform-nginx-8082"
  "image_id"       = "sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112"
  "service_url"    = "http://localhost:8082"
}
```

### Verification

✅ **Both containers running**:
- Container on port 8081: Responding with welcome page
- Container on port 8082: Responding with welcome page

✅ **Port mapping verified**:
- 8081→80 (internal nginx port)
- 8082→80 (internal nginx port)

✅ **Module reusability demonstrated**:
- Same module used twice with different parameters
- Produces two independent containers
- Outputs properly aggregated

### Key Learning Outcomes

✅ **Terraform Modules**: Created reusable, parametrized infrastructure components
✅ **Module Inputs**: Used variables to customize container behavior
✅ **Module Outputs**: Leveraged outputs to expose container details
✅ **Module Composition**: Called same module multiple times with different configurations
✅ **Output Aggregation**: Combined module outputs in root outputs
✅ **DRY Principle**: Eliminated code duplication through modular design

### Command Reference

```bash
# Initialize
terraform init

# Plan
terraform plan

# Apply
terraform apply -auto-approve

# Show outputs
terraform output

# Destroy all resources
terraform destroy -auto-approve

# Show module structure
terraform providers

# Show state
terraform state list
```

### Module Reusability Benefits

1. **Code Reuse**: Write once, use multiple times
2. **Maintainability**: Changes in one place affect all instantiations
3. **Scalability**: Easy to add more containers by adding module calls
4. **Consistency**: Ensures all containers follow same pattern
5. **Abstraction**: Hides complexity of Docker resource configuration

### Next Steps

To add more containers, simply add more module instances:
```hcl
module "nginx_8083" {
  source = "./modules/nginx_container"
  container_name = "terraform-nginx-8083"
  container_port = 8083
  image_name     = "nginx:latest"
}
```

This demonstrates the power of IaC: scaling infrastructure is as simple as adding configuration!
