resource "azurerm_virtual_network" "this" { 
  name                = var.vnet_name
  address_space       = var.address_space
  location            = var.location
  resource_group_name = var.resource_group_name
  
}

resource "azurerm_subnet" "this" {
  for_each = var.subnets  #tf will create a subnet for each element of the map
  name                 = each.key #Recover the name of the subnet from the key of the map
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_network_security_group" "this" {
  for_each = {                                      #Create a NSG only for the subnets that have create_nsg set to true
    for name, subnet in var.subnets :
    name => subnet if subnet.create_nsg
  }

  name                = "nsg-${each.key}"
  location            = var.location
  resource_group_name = var.resource_group_name

  dynamic "security_rule" {   # Create a dynamic block for each security rule defined in the nsg_rules list of the subnet
    for_each = each.value.nsg_rules

    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }
}

resource "azurerm_subnet_network_security_group_association" "this" {  #Associate every subnet with its corresponding NSG if create_nsg is set to true
  for_each = {
    for name, subnet in var.subnets :
    name => subnet if subnet.create_nsg
  }

  subnet_id = azurerm_subnet.this[each.key].id

  network_security_group_id = azurerm_network_security_group.this[each.key].id
}