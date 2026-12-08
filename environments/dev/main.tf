terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

module "resource_group" {
  source = "../../modules/resource-group"

  resource_group_name = var.resource_group_name
  location            = var.location


  tags = {
    environment = "dev"
    project     = "azure-enterprise"
    managed_by  = "terraform"
  }
}

module "networking" {
  source = "../../modules/networking"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.network_location

  vnet_name     = var.vnet_name
  address_space = var.address_space
  subnets       = var.subnets

}

module "storage" {
  source = "../../modules/storage"

  storage_account_name = var.storage_account_name
  resource_group_name  = module.resource_group.resource_group_name
  location             = var.network_location

  account_tier                  = "Standard"
  account_replication_type      = "LRS"
  public_network_access_enabled = false

  tags = {
    environment = "dev"
    project     = "azure-enterprise"
    managed_by  = "terraform"
  }
}

module "private_dns_blob" {
  source = "../../modules/private-dns"

  zone_name           = "privatelink.blob.core.windows.net"
  resource_group_name = module.resource_group.resource_group_name
  virtual_network_id  = module.networking.vnet_id
  link_name           = "link-blob-dev"

  tags = {
    environment = "dev"
    project     = "azure-enterprise"
    managed_by  = "terraform"
  }
}

module "private_endpoint_storage" {
  source = "../../modules/private-endpoint"

  private_endpoint_name = "pe-storage-dev"
  resource_group_name   = module.resource_group.resource_group_name
  location              = var.network_location

  subnet_id = module.networking.subnet_ids["snet-private-endpoints"]

  private_connection_resource_id = module.storage.storage_account_id

  subresource_names = ["blob"]

  private_dns_zone_ids = [
    module.private_dns_blob.private_dns_zone_id
  ]

  tags = {
    environment = "dev"
    project     = "azure-enterprise"
    managed_by  = "terraform"
  }
}

module "key_vault" {
  source = "../../modules/key-vault"

  key_vault_name      = var.key_vault_name
  resource_group_name = module.resource_group.resource_group_name
  location            = var.network_location
  tenant_id           = var.tenant_id

  public_network_access_enabled = false

  tags = {
    environment = "dev"
    project     = "azure-enterprise"
    managed_by  = "terraform"
  }
}

module "managed_identity" {
  source = "../../modules/managed-identity"

  identity_name       = "id-app-dev"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.network_location

  tags = {
    environment = "dev"
    project     = "azure-enterprise"
    managed_by  = "terraform"
  }
}

module "key_vault_secrets_rbac" {
  source = "../../modules/rbac"

  scope                = module.key_vault.key_vault_id
  principal_id         = module.managed_identity.principal_id
  role_definition_name = "Key Vault Secrets User"
}