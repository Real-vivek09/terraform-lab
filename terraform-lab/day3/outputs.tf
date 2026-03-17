output "service_url" {
  description = "The URL to access the nginx service"
  value       = "http://localhost:8080"
}

output "container_id" {
  description = "The ID of the Docker container"
  value       = docker_container.nginx_container.id
}

output "container_name" {
  description = "The name of the Docker container"
  value       = docker_container.nginx_container.name
}

output "image_id" {
  description = "The ID of the nginx image"
  value       = docker_image.nginx.image_id
}
