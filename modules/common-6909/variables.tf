variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "log_analytics_name" {
  description = "Name of the Log Analytics Workspace"
  type        = string
}

variable "recovery_vault_name" {
  description = "Name of the Recovery Services Vault"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the storage account for boot diagnostics"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}
