# Terraform Lab - Infrastructure as Code Learning

This repository contains a complete Terraform learning lab with progressive assignments covering basics to advanced topics.

## 📁 Repository Structure

```
terraform-lab/
├── day1/               # Basic Terraform workflow
├── day2/               # Variables and variable files
├── day3/               # Docker container management
├── day4/               # Terraform modules
│   └── modules/
│       └── nginx_container/  # Reusable module
├── day5/               # Automation and validation
├── .github/workflows/
│   └── terraform-check.yml  # CI/CD pipeline
└── README.md           # This file
```

## 📚 Assignments Overview

### Assignment 1: Introduction to Terraform
**Location**: `terraform-lab/day1/`

Learn the Terraform workflow:
- `terraform init` - Initialize working directory
- `terraform plan` - Preview changes
- `terraform apply` - Apply infrastructure
- Variables and outputs

**Key Concepts**:
- Terraform initialization
- Provider configuration (local)
- Resource creation
- Output variables

### Assignment 2: Variables and Configurations
**Location**: `terraform-lab/day2/`

Master parameterized configurations:
- Input variables with types
- Variable files (tfvars)
- Environment-specific configurations
- Dynamic resource creation

**Key Concepts**:
- Input variables
- Variable files (.tfvars)
- Environment-based configuration
- Multiple deployments

### Assignment 3: Docker Container Management
**Location**: `terraform-lab/day3/`

Manage containers with Terraform:
- Docker provider configuration
- Image pulling and versioning
- Container port mapping
- Service management

**Key Concepts**:
- Terraform providers
- Container provisioning
- Port mapping and networking
- Service URLs and outputs

### Assignment 4: Terraform Modules
**Location**: `terraform-lab/day4/`

Create reusable infrastructure components:
- Module creation and structure
- Input and output variables
- Module composition and instantiation
- Code reuse patterns

**Key Concepts**:
- Terraform modules
- Reusable components
- Module inputs/outputs
- DRY (Don't Repeat Yourself) principle

### Assignment 5: Automation and Validation
**Location**: `.github/workflows/terraform-check.yml`

Automate quality checks with CI:
- GitHub Actions workflow
- Terraform formatting validation
- Configuration validation
- Plan generation for all assignments

**Key Concepts**:
- CI/CD automation
- Infrastructure validation
- Code quality checks
- Automated testing

## 🚀 Quick Start

### Prerequisites
```bash
# Install Terraform
brew install terraform

# Install Docker
# Download from https://www.docker.com/products/docker-desktop/

# Initialize git repository (already done)
git init
```

### Running Locally

#### Day 1 - Basic Terraform
```bash
cd terraform-lab/day1
terraform init
terraform plan
terraform apply
terraform destroy
```

#### Day 2 - Variables
```bash
cd terraform-lab/day2
terraform init
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
terraform destroy -var-file="dev.tfvars"
```

#### Day 3 - Docker Containers
```bash
cd terraform-lab/day3
terraform init
terraform plan
terraform apply
# Access: http://localhost:8080
terraform destroy
```

#### Day 4 - Modules
```bash
cd terraform-lab/day4
terraform init
terraform plan
terraform apply
# Access: http://localhost:8081 and http://localhost:8082
terraform destroy
```

#### Day 5 - Automation and Validation
```bash
cd terraform-lab/day5
terraform init
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
terraform plan -var-file="staging.tfvars"
terraform apply -var-file="staging.tfvars"
terraform destroy
```

### Assignment 5: Automation and Validation
**Location**: `terraform-lab/day5/`

Master validation and automation:
- Custom variable validation
- Environment-specific configurations
- Validation reports and automation
- Multi-environment management

**Key Concepts**:
- Variable validation rules
- Custom error messages
- Environment-based configuration
- Configuration validation and automation

The GitHub Actions workflow automatically runs on every push:

### Workflow: `terraform-check.yml`

**Triggers**:
- Push to `main` or `master` branch
- Changes to `terraform-lab/**` or workflow file
- Pull requests to `main` or `master`

**Steps**:
1. **Checkout Code**: Download repository
2. **Setup Terraform**: Install Terraform v1.5.7
3. **Format Check**: `terraform fmt -check`
4. **Validate**: `terraform init && terraform validate`
5. **Plan**: `terraform plan` for each configuration
6. **Results**: Report pass/fail status

**Matrix Strategy**:
The workflow runs checks for all configurations:
- `terraform-lab/day1`
- `terraform-lab/day2`
- `terraform-lab/day3`
- `terraform-lab/day4`

### Workflow Status

View workflow runs in GitHub:
```
Repository → Actions → Terraform Validation
```

## 📋 Terraform Commands Reference

```bash
# Initialization
terraform init                    # Initialize working directory

# Planning and Validation
terraform plan                    # Preview changes
terraform plan -var-file="dev.tfvars"  # Plan with variables
terraform fmt -check              # Check formatting
terraform validate                # Validate configuration

# Applying Changes
terraform apply                   # Apply infrastructure
terraform apply -auto-approve     # Skip confirmation

# Cleanup
terraform destroy                 # Destroy infrastructure
terraform destroy -auto-approve   # Skip confirmation

# State Management
terraform state list              # List resources in state
terraform state show RESOURCE     # Show resource details
terraform refresh                 # Refresh state

# Inspection
terraform output                  # Show outputs
terraform show                    # Show current state
terraform providers               # Show used providers
```

## 🎯 Learning Outcomes

After completing all assignments, you will understand:

✅ **Terraform Basics**
- Workflow (init, plan, apply, destroy)
- Configuration structure
- Providers and resources

✅ **Configuration Management**
- Variables and variable files
- Outputs and data sources
- Environment-specific configs

✅ **Provider Ecosystem**
- Multiple provider types
- Resource configuration
- Networking and port mapping

✅ **Advanced Patterns**
- Modules and composition
- Code reuse and DRY
- Modular architecture

✅ **Automation**
- CI/CD integration
- Quality checks
- Automated validation

## 📝 File Structure

```
.
├── .github/
│   └── workflows/
│       └── terraform-check.yml      # CI/CD workflow
├── .gitignore                       # Git ignore rules
├── README.md                        # This file
└── terraform-lab/
    ├── day1/
    │   ├── main.tf
    │   ├── variables.tf
    │   ├── outputs.tf
    │   └── hello.txt               # Generated file
    ├── day2/
    │   ├── main.tf
    │   ├── variables.tf
    │   ├── outputs.tf
    │   ├── dev.tfvars
    │   └── prod.tfvars
    ├── day3/
    │   ├── main.tf
    │   ├── outputs.tf
    │   └── DEPLOYMENT_SUMMARY.md
    └── day4/
        ├── main.tf
        ├── outputs.tf
        ├── MODULES_SUMMARY.md
        └── modules/
            └── nginx_container/
                ├── main.tf
                ├── variables.tf
                └── outputs.tf
```

## 🔍 Validation

All configurations are validated automatically by the CI workflow:

```yaml
- Terraform Format Check: terraform fmt -check
- Configuration Validation: terraform validate
- Plan Generation: terraform plan
```

## 🆘 Troubleshooting

### Docker daemon not running
```bash
# Start Docker Desktop or
open /Applications/Docker.app
```

### Provider version conflicts
```bash
# Force provider update
rm -rf .terraform .terraform.lock.hcl
terraform init
```

### Port already in use
```bash
# Find process using port
lsof -i :8080

# Kill process if needed
kill -9 <PID>
```

### Terraform state lock
```bash
# Force unlock (use with caution)
terraform force-unlock <LOCK_ID>
```

## 📚 Resources

- [Terraform Official Documentation](https://www.terraform.io/docs/)
- [Terraform Registry](https://registry.terraform.io/)
- [Docker Provider](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs)
- [HashiCorp Learn - Terraform](https://learn.hashicorp.com/terraform)

## 📊 Git Workflow

### Adding Files to Version Control

```bash
# Stage files
git add terraform-lab/ .github/ .gitignore README.md

# Commit changes
git commit -m "Add Terraform lab assignments 1-5"

# View status
git status

# View history
git log --oneline
```

### GitHub Integration

1. Create repository on GitHub
2. Add remote:
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/terraform-lab.git
   git branch -M main
   git push -u origin main
   ```

3. Workflow runs automatically on push
4. View results in Actions tab

## 🎓 Next Steps

1. Complete all assignments locally
2. Push to GitHub repository
3. Verify CI workflow passes
4. Extend with additional assignments
5. Explore Terraform Cloud integration

## 📄 License

This lab material is provided for educational purposes.

---

**Happy Learning!** 🚀

For questions or issues, refer to the Terraform documentation or GitHub Issues.
