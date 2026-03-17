terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "local" {}

resource "local_file" "configured" {
  filename = "${path.module}/${var.filename}"
  content  = var.message
}
