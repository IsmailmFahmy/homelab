resource "proxmox_virtual_environment_container" "plane" {
  node_name = "proxmox"
  unprivileged = true
  tags = ["community-script", "project-management"]
  cpu {
    cores = 4
  }
  memory {
    dedicated = 6144
    swap = 512
  }
  disk {
    datastore_id = "HDD1"
    size = 16
  }
  features {
    nesting = true
    keyctl = true
  }
  initialization {
    hostname = "plane"
    ip_config {
      ipv4 {
        address = "192.168.1.106/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:3C:9F:48"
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

resource "nginxproxymanager_proxy_host" "plane" {
  domain_names = ["plane.parac.fyi"]

  forward_scheme = "http"
  forward_host   = proxmox_virtual_environment_container.plane.ipv4.eth0
  forward_port   = 80

  caching_enabled         = true
  allow_websocket_upgrade = true
  block_exploits          = true


  # certificate_id  = nginxproxymanager_certificate_letsencrypt.wildcard.id
  certificate_id  = 41
  ssl_forced      = true
  hsts_enabled    = false
  hsts_subdomains = false
  http2_support   = true

  advanced_config = <<EOT
client_max_body_size 20m;
proxy_buffering off;
proxy_read_timeout 300s;
EOT

}

