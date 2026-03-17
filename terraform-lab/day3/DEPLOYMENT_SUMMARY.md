# Assignment 3: Docker Container Management with Terraform

## Deployment Status: ✅ SUCCESS

### Container Details
- **Container ID**: dc19f4215e7adf1560d0a79af26a847ed8af19f58466f99c16c017d387cf6529
- **Container Name**: terraform-nginx
- **Image**: nginx:latest
- **Status**: Running (Up 6+ seconds)

### Network Configuration
- **Internal Port**: 80 (nginx default)
- **External Port**: 8080 (host machine)
- **Protocol**: TCP
- **IP Binding**: 0.0.0.0:8080 (all interfaces)

### Service URL
**http://localhost:8080**

### Docker Provider Configuration
- **Provider**: kreuzwerker/docker v3.6.2
- **Source**: kreuzwerker/docker
- **Terraform Version**: 1.5.7

### Resources Created
1. **docker_image.nginx** - Pulled nginx:latest image
2. **docker_container.nginx_container** - Created and running container

### Terraform Outputs
```
container_id   = "dc19f4215e7adf1560d0a79af26a847ed8af19f58466f99c16c017d387cf6529"
container_name = "terraform-nginx"
image_id       = "sha256:c881927c4077710ac4b1da63b83aa163937fb47457950c267d92f7e4dedf4aec"
service_url    = "http://localhost:8080"
```

### Verification
- ✅ Container is running
- ✅ Port mapping is active (0.0.0.0:8080->80/tcp)
- ✅ nginx web server is responding
- ✅ HTML content is served correctly

### Access Instructions
Open in browser:
1. http://localhost:8080
2. You should see the nginx welcome page

### Management Commands
```bash
# View container status
docker ps --filter name=terraform-nginx

# View container logs
docker logs terraform-nginx

# Destroy with Terraform
terraform destroy -auto-approve
```
