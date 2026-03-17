output "container_id" {
  description = "The ID of the created Docker container"
  value       = docker_container.nginx.id
}

output "container_name" {
  description = "The name of the created Docker container"
  value       = docker_container.nginx.name
}

output "image_id" {
  description = "The ID of the Docker image"
  value       = docker_image.nginx.image_id
}

output "service_url" {
  description = "The URL to access the nginx service"
  value       = "http://localhost:${var.container_port}"
}

output "container_port" {
  description = "The external port mapping"
  value       = var.container_port
}
