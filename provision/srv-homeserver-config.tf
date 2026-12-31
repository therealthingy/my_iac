
##################################  STORAGE  ##################################
# Create Storage specifically 4 BTRFS (instead of using the builtin `local`) w/o COW
resource "proxmox_storage_directory" "homeserver_storage_local" {
  id      = var.proxmox_storage_local_id
  path    = var.proxmox_storage_local_path
  nodes   = [var.proxmox_host_node_name]
  content = ["images", "iso", "rootdir", "snippets", "vztmpl"]
}
