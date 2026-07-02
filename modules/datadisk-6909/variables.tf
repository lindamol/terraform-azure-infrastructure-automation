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

variable "linux_vm_ids" {
  description = "Linux VM IDs"
  type        = map(string)
}

variable "windows_vm_ids" {
  description = "Windows VM IDs"
  type        = map(string)
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}
