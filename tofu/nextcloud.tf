resource "proxmox_virtual_environment_vm" "nextcloud" {
  node_name = "proxmox"
  name = "nextcloud-vm"
  vm_id = 164
  tags = ["community-script"]
  tablet_device = false
  boot_order = ["scsi0", "scsi1"]
  network_device {
    bridge      = "vmbr0"
    firewall    = false
    mac_address  = "02:00:CB:E2:1A:5F"
  }
  agent {
    enabled = true
  }
  cpu {
    cores = 3
    type = "kvm64"
  }
  memory {
    dedicated = 4096
  }
  disk {
    datastore_id = "HDD1"
    interface = "scsi0"
    size = 600
    file_format = "raw"
    discard = "on"
    ssd = true
  }
  disk {
    datastore_id = "HDD1"
    interface = "scsi1"
    size = 1
    file_format = "raw"
    discard = "on"
    ssd = true
  }
  efi_disk {
    datastore_id = "HDD1"
    type = "4m"
  }
  operating_system {
    type = "l26"
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [description]
  }
}
