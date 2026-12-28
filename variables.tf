# ------------------------------------------------------------------------------
# File: variables.tf
# Repo:  https://codeberg.org/arpatek/terraform-xo
# Description: Input variable definitions for the terraform-xo provisioner.
#
# Author: Juan Garcia (arpatek)
# Created: 2025-06-12
# License: MIT
# ------------------------------------------------------------------------------

# XO API token used to authenticate with the Xen Orchestra server
# Marked sensitive to avoid exposing in CLI or logs
variable "xo_token" {
  description = "API token for Xen Orchestra authentication"
  type        = string
  sensitive   = true
}

# SHA-512 hashed password for the VM user created via cloud-init
# Example: generated using `openssl passwd -6`
variable "user_password_hash" {
  description = "SHA-512 hashed password for the VM user"
  type        = string
  sensitive   = true
}

# Public key installed for the VM user; SSH accepts keys only
# Example: the contents of ~/.ssh/<host>.key.pub
variable "ssh_public_key" {
  description = "SSH public key for the VM user (password SSH login is disabled)"
  type        = string
}

# Web socket for Xen Orchestra server
variable "xo_url" {
  description = "WebSocket URL for the Xen Orchestra API (e.g. ws://xo.local)"
  type        = string
}

# The Storage Repository (SR) to attach to the VM's virtual disk.
# This must match the name_label of an existing SR in XO (e.g. "Local storage").
variable "xo_storage" {
  description = "The name_label of the Xen Orchestra Storage Repository (SR) to use"
  type        = string
}

# Template used for VM cloning in Xen Orchestra.
# Should be a cloud-init enabled template that is clean and preconfigured.
# Accepts either a name_label (e.g., "Tmpl-Debian12-CloudInit") or a UUID.
variable "xo_template" {
  description = "Name or UUID of the template VM in XO to use as a base"
  type        = string
}

# The virtual network to which the VM should be connected.
# This must match the name_label of an existing network in XO (e.g. "Pool-wide network associated with eth0").
variable "xo_network" {
  description = "The name_label of the Xen Orchestra network to attach to the VM"
  type        = string
}

# Optional description to assign to the virtual machine.
# This appears in XO/XCP-ng as the VM's description field.
# You can override this via tfvars, or leave the default.
variable "vm_description" {
  description = "Optional description of the VM"
  type        = string
  default     = "Provisioned by Terraform via XO"
}

# Number of VMs to provision in a single apply
variable "vm_count" {
  description = "Number of virtual machines to create"
  type        = number
  default     = 1  # Safe default; can be overridden in terraform.tfvars
}

# The name of the virtual machine as it will appear in XO/XCP-ng
variable "vm_name" {
  description = "Name of the VM to create"
  type        = string
  default     = "dev-vm"
}

# Username to be created on the VM using cloud-init
# This user typically has sudo access
variable "vm_user" {
  description = "Username for the cloud-init user"
  type        = string
  default     = "cloudadmin"
}

# Hostname to assign to the VM (used by cloud-init and system configuration)
variable "hostname" {
  description = "Hostname of the VM"
  type        = string
}

# Number of virtual CPUs to allocate to the VM
variable "cpu" {
  description = "Number of vCPUs"
  type        = number
  default     = 1
}

# Amount of RAM to allocate, in gigabytes
variable "memory_gb" {
  description = "RAM in GB"
  type        = number
  default     = 2
}

# Size of the VM's disk in gigabytes
variable "disk_gb" {
  description = "Disk size in GB"
  type        = number
  default     = 16
}

