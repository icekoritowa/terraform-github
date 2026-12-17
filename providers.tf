terraform {
  required_version = ">= 1.6.0"
  required_providers {
    restful = {
      source  = "magodo/restful"
      version = "0.26.0"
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
provider "restful" {
  base_url = "https://api.github.com"
  header = {
    Authorization = "Bearer ${var.github_api_token}"
    Accept        = "application/vnd.github+json"
  }
}
