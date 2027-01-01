resource "proxmox_virtual_environment_container" "immich" {
  node_name = "proxmox"
  unprivileged = true
  tags = ["community-script", "photos"]
  cpu {
    cores = 4
  }
  memory {
    dedicated = 6144
    swap = 512
  }
  disk {
    datastore_id = "HDD1"
    size = 60
  }
  features {
    nesting = true
    keyctl = true
  }
  device_passthrough {
    path = "/dev/dri/renderD128"
    mode = "0660"
    gid = 992
  }
  device_passthrough {
    path = "/dev/dri/card0"
    mode = "0660"
    gid = 44
  }
  initialization {
    hostname = "immich"
    ip_config {
      ipv4 {
        address = "192.168.1.166/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:CD:2D:B5"
  }
  operating_system {
    template_file_id = ""
    type = "debian"
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [description, operating_system[0].template_file_id]
  }
}

resource "nginxproxymanager_proxy_host" "immich" {
  domain_names = ["immich.parac.fyi"]

  forward_scheme = "http"
  # forward_host   = proxmox_virtual_environment_container.immich.ipv4.eth0
  # forward_port   = 2283

  # This is immich-upload-optimizer on the docker vm
  forward_host   = proxmox_virtual_environment_vm.docker.ipv4_addresses[1][0]
  forward_port   = 2284

  caching_enabled         = true
  allow_websocket_upgrade = true
  block_exploits          = true


  # certificate_id  = nginxproxymanager_certificate_letsencrypt.wildcard.id
  certificate_id  = 41
  ssl_forced      = true
  hsts_enabled    = false
  hsts_subdomains = false
  http2_support   = true
}
