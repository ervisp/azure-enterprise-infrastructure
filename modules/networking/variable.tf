variable "resource_group_name" {
  description = "Resource Group where the Vnet will be created"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "address_space" {
  description = "Address space of the Virtual Network"
  type        = list(string)
}

variable "subnets" {
  description = "Subnet configuration with NSG rules"

  type = map(object({
    address_prefixes = list(string)

    create_nsg = optional(bool, true) #It means that if the user does not provide a value for this variable, it will default to true. This is useful when you want to provide a default behavior for a resource or module, but still allow the user to override it if needed.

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