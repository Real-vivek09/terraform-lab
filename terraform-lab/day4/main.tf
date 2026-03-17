terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

# First nginx container on port 8081
module "nginx_8081" {
  source = "./modules/nginx_container"

  container_name = "terraform-nginx-8081"
  container_port = 8081
  image_name     = "nginx:latest"
}

# Second nginx container on port 8082
module "nginx_8082" {
  source = "./modules/nginx_container"

  container_name = "terraform-nginx-8082"
  container_port = 8082
  image_name     = "nginx:latest"
}
