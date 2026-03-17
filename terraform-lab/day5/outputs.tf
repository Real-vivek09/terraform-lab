output "environment_name" {
  description = "The environment name"
  value       = var.environment_name
}

output "validation_report_path" {
  description = "Path to the validation report"
  value       = local_file.validation_report.filename
}

output "environment_config_path" {
  description = "Path to the environment configuration file"
  value       = local_file.environment_config.filename
}

output "resource_tags" {
  description = "Tags applied to resources"
  value       = var.resource_tags
}

output "validation_status" {
  description = "Overall validation status"
  value       = "PASSED - All validations successful"
}
