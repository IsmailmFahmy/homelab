resource "proxmox_virtual_environment_container" "tailscale" {
  node_name = "proxmox"
  memory {
    dedicated = 256
    swap = 256
  }
  disk {
    datastore_id = "local-lvm"
    size = 1
  }
  device_passthrough {
    path = "/dev/net/tun"
    mode = "0660"
  }
  initialization {
    hostname = "tailscale"
    ip_config {
      ipv4 {
        address = "192.168.1.165/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:62:00:BA"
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
