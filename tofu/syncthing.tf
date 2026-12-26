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
