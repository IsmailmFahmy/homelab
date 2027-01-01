resource "proxmox_virtual_environment_vm" "docker" {
  node_name = "proxmox"
  name = "docker"
  vm_id = 180
  started = true
  on_boot = true
  scsi_hardware = "virtio-scsi-single"
  boot_order = ["scsi0", "ide2", "net0"]
  network_device {
    bridge      = "vmbr0"
    firewall    = true
    mac_address = "BC:24:11:CE:61:41"
  }

  agent {
    enabled = true
  }
  cpu {
    type = "x86-64-v2-AES"
  }
  memory {
    dedicated = 2048
  }
  disk {
    datastore_id = "local-lvm"
    interface = "scsi0"
    size = 30
    file_format = "raw"
    iothread = true
  }
  cdrom {
    file_id = "local:iso/ubuntu-26.04-live-server-amd64.iso"
    interface = "ide2"
  }
  operating_system {
    type = "l26"
  }

  lifecycle {
    prevent_destroy = true
  }
}
