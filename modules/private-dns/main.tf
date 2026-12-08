resource "azurerm_private_dns_zone" "this" {
  name                = var.zone_name
  resource_group_name = var.resource_group_name

  tags = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "this" { #Connects the Private DNS Zone to the Virtual Network. This allows resources in the VNet to resolve DNS names in the Private DNS Zone.
  name                  = var.link_name
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.this.name
  virtual_network_id    = var.virtual_network_id

  registration_enabled = false

  tags = var.tags
}