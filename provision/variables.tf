variable "proxmox_host_endpoint_url" {
  type = string
}

variable "proxmox_host_endpoint_api_token" {
  type        = string
  description = "<user>@<realm>!<token_id>=<token>"
  sensitive   = true
}

variable "proxmox_host_endpoint_insecure" {
  type        = bool
  description = "Skip TLS cert verification"
  default     = true
}

variable "proxmox_host_user" {
  type    = string
  default = "gg"
}

variable "proxmox_host_node_name" {
  type = string
}

variable "proxmox_host_name" {
  type = string
}

##################################

variable "proxmox_vm_cloudinit_user" {
  type    = string
  default = "gg"
}

variable "proxmox_vm_cloudinit_ssh_pkey" {
  type = string
}

##################################

variable "proxmox_storage_local_id" {
  type    = string
  default = "local-btrfs"
}

variable "proxmox_storage_local_path" {
  type    = string
  default = "/var/lib/pve/local-btrfs"
}
