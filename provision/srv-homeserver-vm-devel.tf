locals {
  vm_id = 202
}

resource "proxmox_virtual_environment_vm" "homeserver_vm_devel" {
  name        = "${var.proxmox_host_node_name}-devel"
  description = "Devel VM"

  node_name = var.proxmox_host_node_name

  vm_id   = local.vm_id
  on_boot = true

  machine = "q35"

  bios = "ovmf"
  efi_disk {
    datastore_id      = var.proxmox_storage_local_id
    file_format       = "raw"
    type              = "4m"
    pre_enrolled_keys = false # Disable Secure Boot
  }

  cpu {
    cores = 8
    type  = "host"
    units = 100
  }
  memory {
    dedicated = 16384
    floating  = 4096
  }

  scsi_hardware = "virtio-scsi-single"
  disk {
    datastore_id = var.proxmox_storage_local_id
    size         = 100 # GB
    file_format  = "raw"
    interface    = "scsi0"
    iothread     = true
    ssd          = true
    discard      = "on"
    cache        = "writeback" # Better 4 small-file writes
    #
    file_id = proxmox_download_file.homeserver_img_ubuntu.id
  }

  # Cloud-Init
  initialization {
    datastore_id        = var.proxmox_storage_local_id
    vendor_data_file_id = proxmox_virtual_environment_file.homeserver_snippet_ubuntu_cloudinit_qemu_agent.id

    file_format = "raw"

    user_account {
      username = var.proxmox_vm_cloudinit_user
      password = var.proxmox_vm_cloudinit_pw
      keys     = [trimspace(file(var.proxmox_vm_cloudinit_ssh_pkey))]
    }

    ip_config {
      ipv4 {
        #address = "dhcp"
        address = "${var.proxmox_network_ipv4_prefix_octets}.${local.vm_id}/24"
        gateway = "${var.proxmox_network_ipv4_prefix_octets}.${var.proxmox_network_gateway_octet}"
      }
    }
  }

  network_device {
    bridge = "vmbr0"
    #vlan_id = 3
    model = "virtio"
  }

  operating_system {
    type = "l26"
  }

  agent {
    enabled = true
    trim    = true # QEMU Guest Agent triggers `fstrim` (within VM) after moving a disk or cloning a VM
  }
}
