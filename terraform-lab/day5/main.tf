terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "local" {}

# Day 5: Automation and Validation
# This configuration demonstrates Terraform validation and automation concepts

# Create a validation report file
resource "local_file" "validation_report" {
  filename = "${path.module}/validation_report_${var.environment_name}.txt"

  content = templatefile("${path.module}/validation_template.tpl", {
    environment     = var.environment_name
    timestamp       = timeadd(timestamp(), "0s")
    resource_count  = 1
    validation_status = "PASSED"
    tags            = jsonencode(var.resource_tags)
  })

  depends_on = []
}

# Create environment-specific configuration
resource "local_file" "environment_config" {
  filename = "${path.module}/.env.${var.environment_name}"

  content = <<-EOT
    ENVIRONMENT=${var.environment_name}
    DEPLOYMENT_DATE=${timestamp()}
    CONFIG_STATUS=validated
  EOT
}
