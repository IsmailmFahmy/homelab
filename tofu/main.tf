variable "proxmox_endpoint" { type = string }
variable "proxmox_api_token" {
  type = string
  sensitive = true
}
variable "nginxproxymanager_url" { type = string }
variable "nginxproxymanager_email" { type = string }
variable "nginxproxymanager_password" {
  type = string
  sensitive = true
}
variable "cloudflare_api_token" {
  type = string
  sensitive = true
}
variable "cloudflare_account_id" { type = string }

# variable "r2_access_key_id" {
#   type      = string
#   sensitive = true
# }
#
# variable "r2_secret_access_key" {
#   type      = string
#   sensitive = true
# }


terraform {
  # required_version = "> 1.15"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.127.0" # x-release-please-version
    }
    nginxproxymanager = {
      source  = "Sander0542/nginxproxymanager"
      version = "1.4.0"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.30.0"
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  # api_token = "user@realm!tokenid=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"


  # because self-signed TLS certificate is in use
  insecure = true
}


provider "nginxproxymanager" {
  url  = var.nginxproxymanager_url
  username = var.nginxproxymanager_email
  password = var.nginxproxymanager_password
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

# Terraform State

resource "cloudflare_r2_bucket" "tfstate" {
  account_id = var.cloudflare_account_id
  name       = "tfstate"

  lifecycle {
    prevent_destroy = true
  }
}

terraform {
  backend "s3" {
    bucket    = "tfstate"
    key       = "homelab/terraform.tfstate"
    region    = "auto"
    endpoints = { s3 = "https://${var.cloudflare_account_id}.r2.cloudflarestorage.com" }
    profile = "r2"
    # access_key = var.r2_access_key_id
    # secret_key = var.r2_secret_access_key

    use_path_style              = true
    use_lockfile                = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}
