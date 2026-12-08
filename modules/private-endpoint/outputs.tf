output "private_endpoint_id" {
  description = "Private Endpoint resource ID"
  value       = azurerm_private_endpoint.this.id
}

output "private_ip_address" {
  description = "Private Endpoint IP address"
  value       = azurerm_private_endpoint.this.private_service_connection[0].private_ip_address
}