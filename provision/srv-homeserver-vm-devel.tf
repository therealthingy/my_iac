##################################  ISOs  ##################################
resource "proxmox_download_file" "homeserver_img_ubuntu" {
  content_type = "iso"
  url          = "https://cloud-images.ubuntu.com/resolute/current/resolute-server-cloudimg-amd64.img"

  datastore_id = var.proxmox_storage_local_id
  node_name    = var.proxmox_host_node_name

  overwrite = false # Prevent re-downloading when daily image changes
}

##################################  VMs  ##################################
resource "proxmox_virtual_environment_vm" "homeserver_vm_devel" {
  name        = "Devel-VM"
  description = "Devel VM"
  node_name   = var.proxmox_host_node_name

  vm_id   = 202
  on_boot = true

  agent {
    enabled = true
  }

  machine = "q35"

  bios = "ovmf"
  efi_disk {
    datastore_id      = var.proxmox_storage_local_id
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
    datastore_id = var.proxmox_storage_local_id
    ip_config {
      ipv4 {
        address = "dhcp" # (static: "192.168.1.50/24", gateway = "192.168.1.1")
      }
    }

    user_account {
      username = var.proxmox_vm_cloudinit_user
      keys     = [trimspace(file(var.proxmox_vm_cloudinit_ssh_pkey))]
    }
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  operating_system {
    type = "l26"
  }
}
