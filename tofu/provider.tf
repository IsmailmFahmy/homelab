variable "proxmox_endpoint" {
  type = string
}

variable "proxmox_api_token" {
  type = string
  sensitive = true
}


terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.127.0" # x-release-please-version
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

