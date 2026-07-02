variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region for project resources"
  type        = string
}

variable "humber_id" {
  description = "Full Humber ID"
  type        = string
}

variable "resource_prefix" {
  description = "Last 4 digits of Humber ID used as resource prefix"
  type        = string
}

variable "admin_username" {
  description = "Admin username for virtual machines"
  type        = string
}

variable "linux_vm_size" {
  description = "Linux VM size"
  type        = string
}

variable "windows_vm_size" {
  description = "Windows VM size"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}

variable "common_storage_account_name" {
  description = "Storage account name for common services and VM boot diagnostics"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key for Linux VMs"
  type        = string
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key for Linux VM provisioner"
  type        = string
}

variable "linux_vms" {
  description = "Map of Linux VMs to create using for_each"
  type = map(object({
    name      = string
    hostname  = string
    dns_label = string
  }))
}

variable "windows_admin_password" {
  description = "Admin password for Windows VM"
  type        = string
  sensitive   = true
}

variable "windows_vm_count" {
  description = "Number of Windows VMs to create using count"
  type        = number
}

variable "postgres_admin_username" {
  description = "PostgreSQL administrator username"
  type        = string
}

variable "postgres_admin_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}
