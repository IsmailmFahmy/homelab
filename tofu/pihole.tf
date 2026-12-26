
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
