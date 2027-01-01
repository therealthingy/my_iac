##################################  ISOs  ##################################
resource "proxmox_download_file" "homeserver_img_ubuntu" {
  content_type = "iso"
  url          = "https://cloud-images.ubuntu.com/resolute/current/resolute-server-cloudimg-amd64.img"

  datastore_id = var.proxmox_storage_local_id
  node_name    = var.proxmox_host_node_name

  overwrite           = false # Prevent re-downloading when daily image changes
  overwrite_unmanaged = true
}

resource "proxmox_virtual_environment_file" "homeserver_snippet_ubuntu_cloudinit_qemu_agent" {
  content_type = "snippets"

  datastore_id = var.proxmox_storage_local_id
  node_name    = var.proxmox_host_node_name

  overwrite = true

  source_raw {
    file_name = "ubuntu-cloudinit-install-qemu_agent.yaml"
    data      = <<-EOF
      #cloud-config
      packages:
        - qemu-guest-agent
      runcmd:
        - systemctl enable --now qemu-guest-agent
    EOF
  }
}
