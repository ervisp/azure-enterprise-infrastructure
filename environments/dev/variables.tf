variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Development Resource Group"
  type        = string

}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

variable "vnet_name" {
  description = "Development Virtual Network Name"
  type        = string
}

variable "address_space" {
  description = "Virtual Network address space"
  type        = list(string)
}

variable "subnets" {
  description = "Development subnet configuration"

  type = map(object({
    address_prefixes = list(string)
    create_nsg       = optional(bool, true)
    nsg_rules = optional(list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })), [])
  }))
}

variable "network_location" {
  description = "Azure region for the virtual network"
  type        = string
}

variable "storage_account_name" {
  description = "Development Storage Account name"
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID"
  type        = string
}

variable "key_vault_name" {
  description = "Development Key Vault name"
  type        = string
}