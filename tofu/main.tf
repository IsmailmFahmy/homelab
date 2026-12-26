variable "bws_token" {
  type = string
  sensitive = true 
}

locals {
  cloudflare_account_id = "ff74f28a3e22651085531ffab0aaa4d0"
}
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
    bitwarden-secrets = {
      source  = "bitwarden/bitwarden-secrets"
      version = "1.0.1"
    }
  }
}

provider "proxmox" {
  endpoint  = "https://proxmox.parac.fyi"
  api_token = data.bitwarden-secrets_secret.proxmox_api_token.value

  # because self-signed TLS certificate is in use
  insecure = true
}


provider "nginxproxymanager" {
  url  = "http://npm.parac.fyi:81"
  username = "homelab@parac.fyi"
  password = data.bitwarden-secrets_secret.nginxproxymanager_password.value
}

provider "cloudflare" {
  api_token = data.bitwarden-secrets_secret.cloudflare_api_token.value

}
provider "bitwarden-secrets" {
  api_url         = "https://api.bitwarden.eu"
  identity_url    = "https://identity.bitwarden.eu"
  access_token    = var.bws_token
  organization_id = "365b960c-be71-439f-848a-b52c00f65ebe"
}

# Terraform State

resource "cloudflare_r2_bucket" "tfstate" {
  account_id = local.cloudflare_account_id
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
    endpoints = { s3 = "https://${local.cloudflare_account_id}.r2.cloudflarestorage.com" }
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
