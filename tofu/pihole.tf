
resource "proxmox_virtual_environment_container" "pihole" {
  node_name = "proxmox"
  unprivileged = true
  tags = ["adblock", "community-script"]
  memory {
    swap = 512
  }
  disk {
    datastore_id = "local-lvm"
    size = 2
  }
  features {
    nesting = true
    keyctl = true
  }
  initialization {
    hostname = "pihole"
    ip_config {
      ipv4 {
        address = "192.168.1.102/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:63:B0:DA"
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

resource "nginxproxymanager_proxy_host" "pihole" {
  domain_names = ["pihole.parac.fyi"]

  forward_scheme = "https"
  forward_host   = "192.168.1.102"
  forward_port   = 443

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
