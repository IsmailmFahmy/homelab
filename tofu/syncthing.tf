resource "proxmox_virtual_environment_container" "syncthing" {
  node_name = "proxmox"
  unprivileged = true
  memory {
    swap = 512
  }
  disk {
    datastore_id = "local-lvm"
    size = 10
  }
  features {
    nesting = true
  }
  initialization {
    hostname = "syncthing"
    ip_config {
      ipv4 {
        address = "192.168.1.125/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:FD:5A:33"
    firewall = true
  }
  operating_system {
    template_file_id = ""
    type = "alpine"
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [operating_system[0].template_file_id]
  }
}
resource "nginxproxymanager_proxy_host" "syncthing" {
  domain_names = ["syncthing.parac.fyi"]

  forward_scheme = "http"
  forward_host   = proxmox_virtual_environment_container.syncthing.ipv4.eth0
  forward_port   = 8384

  caching_enabled         = false
  allow_websocket_upgrade = true
  block_exploits          = true


  # certificate_id  = nginxproxymanager_certificate_letsencrypt.wildcard.id
  certificate_id  = 41
  ssl_forced      = true
  hsts_enabled    = false
  hsts_subdomains = false
  http2_support   = true
}
