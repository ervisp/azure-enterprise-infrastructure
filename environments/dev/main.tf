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
