# Used to reroute Cloudflare dns as my dynamic IP changes.
resource "proxmox_virtual_environment_container" "ddns_changer" {
  node_name = "proxmox"
  unprivileged = true
  started = false
  start_on_boot = false
  memory {
    dedicated = 256
    swap = 256
  }
  disk {
    datastore_id = "local-lvm"
    size = 1
  }
  features {
    nesting = true
  }
  initialization {
    hostname = "ddns-changer"
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
  network_interface {
    name = "eth0"
    mac_address = "BC:24:11:90:A3:4F"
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
