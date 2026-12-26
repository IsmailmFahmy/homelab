resource "proxmox_virtual_environment_container" "nginxproxymanager" {
  node_name = "proxmox"
  unprivileged = true
  tags = ["community-script", "proxy"]
  cpu {
    cores = 2
  }
  memory {
    dedicated = 2048
    swap = 512
  }
  disk {
    datastore_id = "local-lvm"
    size = 8
  }
  features {
    nesting = true
    keyctl = true
  }
  initialization {
    hostname = "nginxproxymanager"
    ip_config {
      ipv4 {
        address = "192.168.1.126/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:DA:99:E2"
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
