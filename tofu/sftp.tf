resource "proxmox_virtual_environment_container" "sftpgo" {
  node_name = "proxmox"
  unprivileged = true
  tags = ["community-script", "ftp", "sftp"]
  cpu {
    cores = 2
  }
  memory {
    dedicated = 2048
    swap = 512
  }
  disk {
    datastore_id = "HDD1"
    size = 25
  }
  features {
    nesting = true
    keyctl = true
  }
  initialization {
    hostname = "sftpgo"
    ip_config {
      ipv4 {
        address = "192.168.1.103/24"
        gateway = "192.168.1.1"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:69:92:58"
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
