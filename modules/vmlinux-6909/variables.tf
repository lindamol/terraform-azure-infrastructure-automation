variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for Linux VMs"
  type        = string
}

variable "admin_username" {
  description = "Admin username for Linux VMs"
  type        = string
}

variable "vm_size" {
  description = "Linux VM size"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key for provisioner"
  type        = string
}

variable "boot_diagnostics_storage_uri" {
  description = "Storage account blob endpoint for boot diagnostics"
  type        = string
}

variable "linux_vms" {
  description = "Map of Linux VMs"
  type = map(object({
    name      = string
    hostname  = string
    dns_label = string
  }))
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}
