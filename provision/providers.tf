terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.70" # NOTE: Run `terraform init -upgrade` 4 the latest version
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_host_endpoint_url
  insecure  = var.proxmox_host_endpoint_insecure
  api_token = var.proxmox_host_endpoint_api_token

  ssh {
    username = var.proxmox_host_ssh_user

    private_key = file(var.proxmox_host_ssh_skey)
    agent       = true

    #node {
    #  name    = "pve" # node_name
    #  address = "https://example.com"
    #  port    = 22
    #}
  }
}
