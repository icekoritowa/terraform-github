terraform {
  required_version = ">= 1.6.0"
  required_providers {
    restapi = {
      source  = "Mastercard/restapi"
      version = "1.20.0"
    }
    github = {
      source  = "integrations/github"
      version = "6.6.0"
    }
  }
}
provider "github" {
  owner = var.github_owner
}

variable "github_api_token" {
  type      = string
  sensitive = true
}
provider "restapi" {
  uri = "https://api.github.com"
  headers = {
    Authorization = "Bearer ${var.github_api_token}"
    Accept        = "application/vnd.github+json"
  }
  write_returns_object = true
}
