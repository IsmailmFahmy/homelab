resource "proxmox_virtual_environment_container" "alpine_wireguard" {
  node_name = "proxmox"
  unprivileged = true
  tags = ["alpine", "community-script", "vpn"]
  memory {
    dedicated = 256
    swap = 512
  }
  disk {
    datastore_id = "local-lvm"
    size = 1
  }
  features {
    nesting = true
    keyctl = true
  }
  initialization {
    hostname = "alpine-wireguard"
    ip_config {
      ipv4 {
        address = "192.168.1.100/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:AB:10:A5"
  }
  operating_system {
    template_file_id = ""
    type = "alpine"
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [description, operating_system[0].template_file_id]
  }
}
