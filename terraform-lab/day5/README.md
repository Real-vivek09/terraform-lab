# Day 5: Automation and Validation

## Objective

Learn how to implement automated validation and quality checks for Terraform configurations using CI/CD workflows and validation rules.

## Steps Performed

### 1. Variable Validation

Implemented custom validation rules for Terraform variables:

```hcl
variable "environment_name" {
  validation {
    condition     = can(regex("^(dev|staging|prod)$", var.environment_name))
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "resource_tags" {
  validation {
    condition     = length(var.resource_tags) >= 2
    error_message = "Must provide at least 2 tags."
  }
}
```

**Key Concepts**:
- Custom validation rules
- Regex pattern matching
- Error messaging
- Required field validation

### 2. Configuration Files

Created structured configuration files:

- **main.tf**: Core infrastructure and validation logic
- **variables.tf**: Input variables with validation
- **outputs.tf**: Output values for consumption
- **validation_template.tpl**: Template for validation reports
- **dev.tfvars**: Development environment configuration
- **staging.tfvars**: Staging environment configuration
- **prod.tfvars**: Production environment configuration

### 3. Environment-Specific Configurations

Three environment configurations demonstrating multi-env setup:

| Environment | File | Purpose |
|-------------|------|---------|
| Development | dev.tfvars | Local development setup |
| Staging | staging.tfvars | Test environment |
| Production | prod.tfvars | Live environment |

### 4. Automation Concepts Demonstrated

#### A. Terraform Validation
- Type validation
- Custom validation rules
- Pattern matching

#### B. File Generation
- Dynamic file creation
- Template-based content
- Environment-specific files

#### C. Resource Tags
- Consistent tagging strategy
- Tag validation
- Tag propagation

### 5. Terraform Commands Executed

```bash
# Initialize the working directory
terraform init

# Validate configuration
terraform validate

# Plan with dev environment
terraform plan -var-file="dev.tfvars"

# Plan with staging environment
terraform plan -var-file="staging.tfvars"

# Plan with production environment
terraform plan -var-file="prod.tfvars"

# Apply configuration
terraform apply -var-file="dev.tfvars"

# Show outputs
terraform output

# Destroy resources
terraform destroy -var-file="dev.tfvars"
```

## Configuration Features

### 1. Variable Validation

**Environment Validation**:
Only accepts: `dev`, `staging`, `prod`

**Tag Validation**:
Requires at least 2 tags on all resources

### 2. Dynamic Content

**Validation Report**:
- Generated with timestamp
- Shows environment details
- Lists validation checks
- Confirms deployment readiness

**Environment Configuration**:
- `.env.dev`, `.env.staging`, `.env.prod`
- Environment variables
- Deployment metadata

### 3. Output Values

```hcl
environment_name          # Current environment
validation_report_path    # Path to validation file
environment_config_path   # Path to env config
resource_tags            # Applied tags
validation_status        # Overall status
```

## Key Learning Outcomes

✅ **Terraform Validation Rules**
- Custom validation for variables
- Type checking and constraints
- Error messaging

✅ **Configuration Management**
- Environment-specific configurations
- Variable files (.tfvars)
- Multi-environment support

✅ **Automation Best Practices**
- Consistent naming conventions
- Tag standardization
- Configuration templates

✅ **Quality Checks**
- Pre-deployment validation
- Configuration consistency
- Error prevention

## Directory Structure

```
day5/
├── main.tf                     # Core configuration
├── variables.tf               # Variable definitions with validation
├── outputs.tf                 # Output values
├── validation_template.tpl    # Validation report template
├── dev.tfvars                 # Development variables
├── staging.tfvars             # Staging variables
├── prod.tfvars                # Production variables
└── README.md                  # This file
```

## Generated Files (After terraform apply)

```
day5/
├── validation_report_dev.txt      # Dev validation report
├── validation_report_staging.txt  # Staging validation report
├── validation_report_prod.txt     # Prod validation report
├── .env.dev                       # Dev environment config
├── .env.staging                   # Staging environment config
└── .env.prod                      # Prod environment config
```

## Example Usage

### 1. Initialize Terraform
```bash
cd terraform-lab/day5
terraform init
```

### 2. Validate Configuration
```bash
terraform validate
```

### 3. Plan for Development
```bash
terraform plan -var-file="dev.tfvars"
```

Expected output shows:
- Validation checks passed
- 2 resources to create (validation file + env config)
- Output values

### 4. Apply for Development
```bash
terraform apply -var-file="dev.tfvars" -auto-approve
```

Generates:
- `validation_report_dev.txt`
- `.env.dev`

### 5. View Outputs
```bash
terraform output
```

### 6. Switch to Staging
```bash
terraform plan -var-file="staging.tfvars"
terraform apply -var-file="staging.tfvars" -auto-approve
```

### 7. Switch to Production
```bash
terraform plan -var-file="prod.tfvars"
terraform apply -var-file="prod.tfvars" -auto-approve
```

## Validation Error Examples

### Invalid Environment
```
Error: Invalid value for variable

  on variables.tf line X, in variable "environment_name":

  Environment must be 'dev', 'staging', or 'prod'.
```

### Insufficient Tags
```
Error: Invalid value for variable

  on variables.tf line X, in variable "resource_tags":

  Must provide at least 2 tags.
```

## CI/CD Integration

This configuration integrates with GitHub Actions workflow:

1. **Format Check**
   ```bash
   terraform fmt -check
   ```

2. **Validation**
   ```bash
   terraform validate
   ```

3. **Plan Generation**
   ```bash
   terraform plan -var-file="dev.tfvars"
   terraform plan -var-file="staging.tfvars"
   terraform plan -var-file="prod.tfvars"
   ```

## Best Practices Demonstrated

✅ **Variable Validation**
- Validate inputs early
- Provide clear error messages
- Prevent invalid configurations

✅ **Environment Management**
- Separate tfvars per environment
- Consistent configuration
- Easy switching

✅ **Resource Tagging**
- Mandatory tags
- Organization and tracking
- Cost allocation

✅ **Automation**
- Template-based content
- Dynamic file generation
- Environment awareness

## Related Assignments

- **Day 1**: Basic Terraform workflow foundations
- **Day 2**: Variables and variable files (.tfvars)
- **Day 3**: Docker container management
- **Day 4**: Terraform modules and reusability
- **Day 5**: Validation and automation (this assignment)

## Cleanup

Remove all generated files:
```bash
terraform destroy -var-file="dev.tfvars" -auto-approve
```

Or manually:
```bash
rm -f validation_report_*.txt .env.*
```

## Summary

This assignment demonstrates how to:
1. Implement Terraform variable validation
2. Create environment-specific configurations
3. Automate file generation
4. Validate configurations before deployment
5. Manage multi-environment infrastructure

**Status**: ✅ Complete and ready for GitHub submission

---

**Last Updated**: 2026-03-18
**Assignment**: 5 - Automation and Validation
