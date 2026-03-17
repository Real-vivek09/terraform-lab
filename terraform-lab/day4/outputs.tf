output "nginx_8081" {
  description = "Details for nginx container on port 8081"
  value = {
    container_name = module.nginx_8081.container_name
    container_id   = module.nginx_8081.container_id
    service_url    = module.nginx_8081.service_url
    image_id       = module.nginx_8081.image_id
  }
}

output "nginx_8082" {
  description = "Details for nginx container on port 8082"
  value = {
    container_name = module.nginx_8082.container_name
    container_id   = module.nginx_8082.container_id
    service_url    = module.nginx_8082.service_url
    image_id       = module.nginx_8082.image_id
  }
}

output "all_services" {
  description = "Summary of all services"
  value = {
    service_1 = module.nginx_8081.service_url
    service_2 = module.nginx_8082.service_url
  }
}
