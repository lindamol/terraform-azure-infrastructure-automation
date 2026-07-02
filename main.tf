module "rgroup" {
  source = "./modules/rgroup-6909"

  resource_group_name = "${var.resource_prefix}-RG"
  location            = var.location
  tags                = local.common_tags
}

module "network" {
  source = "./modules/network-6909"

  resource_group_name     = module.rgroup.resource_group_name
  location                = var.location
  vnet_name               = "${var.resource_prefix}-VNET"
  subnet_name             = "${var.resource_prefix}-SUBNET"
  nsg_name                = "${var.resource_prefix}-NSG"
  vnet_address_space      = var.vnet_address_space
  subnet_address_prefixes = var.subnet_address_prefixes
  tags                    = local.common_tags
}

module "common" {
  source = "./modules/common-6909"

  resource_group_name  = module.rgroup.resource_group_name
  location             = var.location
  log_analytics_name   = "${var.resource_prefix}-LAW"
  recovery_vault_name  = "rsv-${var.resource_prefix}"
  storage_account_name = var.common_storage_account_name
  tags                 = local.common_tags
}

module "vmlinux" {
  source = "./modules/vmlinux-6909"

  resource_group_name          = module.rgroup.resource_group_name
  location                     = var.location
  subnet_id                    = module.network.subnet_id
  admin_username               = var.admin_username
  vm_size                      = var.linux_vm_size
  ssh_public_key_path          = var.ssh_public_key_path
  ssh_private_key_path         = var.ssh_private_key_path
  boot_diagnostics_storage_uri = module.common.storage_account_primary_blob_endpoint
  linux_vms                    = var.linux_vms
  tags                         = local.common_tags
}

module "vmwindows" {
  source = "./modules/vmwindows-6909"

  resource_group_name          = module.rgroup.resource_group_name
  location                     = var.location
  resource_prefix              = var.resource_prefix
  subnet_id                    = module.network.subnet_id
  admin_username               = var.admin_username
  admin_password               = var.windows_admin_password
  vm_size                      = var.windows_vm_size
  windows_vm_count             = var.windows_vm_count
  boot_diagnostics_storage_uri = module.common.storage_account_primary_blob_endpoint
  tags                         = local.common_tags
}

module "datadisk" {
  source = "./modules/datadisk-6909"

  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  resource_prefix     = var.resource_prefix
  linux_vm_ids        = module.vmlinux.linux_vm_ids
  windows_vm_ids      = module.vmwindows.windows_vm_ids
  tags                = local.common_tags
}

module "loadbalancer" {
  source = "./modules/loadbalancer-6909"

  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  resource_prefix     = var.resource_prefix
  linux_nic_ids       = module.vmlinux.linux_nic_ids

  linux_nic_ip_config_names = {
    for key, vm in var.linux_vms : key => "${vm.name}-ipconfig"
  }

  tags = local.common_tags
}

module "database" {
  source = "./modules/database-6909"

  resource_group_name    = module.rgroup.resource_group_name
  location               = var.location
  resource_prefix        = var.resource_prefix
  administrator_login    = var.postgres_admin_username
  administrator_password = var.postgres_admin_password
  tags                   = local.common_tags
}
