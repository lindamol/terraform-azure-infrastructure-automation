variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_prefix" {
  description = "Last 4 digits of Humber ID"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for Windows VM"
  type        = string
}

variable "admin_username" {
  description = "Admin username for Windows VM"
  type        = string
}

variable "admin_password" {
  description = "Admin password for Windows VM"
  type        = string
  sensitive   = true
}

variable "vm_size" {
  description = "Windows VM size"
  type        = string
}

variable "windows_vm_count" {
  description = "Number of Windows VMs"
  type        = number
}

variable "boot_diagnostics_storage_uri" {
  description = "Storage account blob endpoint for boot diagnostics"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}
