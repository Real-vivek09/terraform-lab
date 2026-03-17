variable "container_name" {
  description = "The name of the Docker container"
  type        = string
}

variable "container_port" {
  description = "The external port to map to the container's port 80"
  type        = number
}

variable "image_name" {
  description = "The Docker image name (e.g., nginx:latest)"
  type        = string
  default     = "nginx:latest"
}
