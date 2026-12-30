##################################  VMs  ##################################
resource "proxmox_virtual_environment_vm" "homeserver_vm_truedockernas" {
  name        = "True-DockerNAS"
  description = "TrueNAS + Docker"
  node_name   = var.proxmox_host_node_name

  vm_id   = 201
  on_boot = true

  agent {
    enabled = true
  }

  machine = "q35" # 4 reliable PCIe passthrough

  bios = "ovmf" # UEFI boot
  efi_disk {
    datastore_id      = var.proxmox_storage_local_id
    type              = "4m"
    pre_enrolled_keys = false # Disable Secure Boot
  }

  cpu {
    cores = 4
    type  = "host" # Pass VM the physical server's CPU model + ISA (rather than emulating a generic virtual processor); CON: Live migration limits
    units = 100
  }
  memory {
    dedicated = 16384
    floating  = 0 # Disable ballooning
  }

  disk {
    datastore_id = var.proxmox_storage_local_id
    interface    = "scsi0"
    size         = 32    # GB
    file_format  = "raw" # No COW
    ssd          = true
    discard      = "on"
  }

  # HBA passthrough
  #   NOTE: VERIFY: IOMMU enabled: `sudo dmesg | grep -e DMAR -e IOMMU`
  #   MAPPING:
  #     ~~FIND HBA: `lspci -nn | grep -iE "sas|raid|scsi|hba|lsi|broadcom"`~~
  #     FIND NVME: `lspci -nn | grep -i nvme` -> vendor:id
  hostpci {
    device  = "hostpci0"
    mapping = "lsi-hba" # Or use id = "0000:02:00.0"
    pcie    = true
    rombar  = false # Don't load Option ROMs from passed-through PCIe devices during boot 2 (a) avoid freezes due to incompatibilities w/ KVM's virtual UEFI, (b) have faster boot times
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  operating_system {
    type = "l26" # Linux 2.6+ kernel
  }
}
