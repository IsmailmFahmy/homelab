variable "proxmox_endpoint" {
  type = string
}

variable "proxmox_api_token" {
  type = string
  sensitive = true
}

variable "nginxproxymanager_url" {
  type = string
}


variable "nginxproxymanager_email" {
  type = string
}

variable "nginxproxymanager_password" {
  type = string
  sensitive = true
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


