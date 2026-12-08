output "private_dns_zone_id" {
  description = "Private DNS Zone resource ID"
  value       = azurerm_private_dns_zone.this.id
}

output "private_dns_zone_name" {
  description = "Private DNS Zone name"
  value       = azurerm_private_dns_zone.this.name
}

output "virtual_network_link_id" {
  description = "Virtual Network link ID"
  value       = azurerm_private_dns_zone_virtual_network_link.this.id
}