output "peering_id" {
  description = "ID of the VNet peering"
  value       = azurerm_virtual_network_peering.this.id
}

output "peering_name" {
  value = azurerm_virtual_network_peering.this.name
}