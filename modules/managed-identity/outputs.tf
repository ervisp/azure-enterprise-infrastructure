output "identity_id" {
  description = "Azure resource ID of the identity"
  value       = azurerm_user_assigned_identity.this.id
}

output "client_id" {
  description = "Managed Identity client ID"
  value       = azurerm_user_assigned_identity.this.client_id
}

output "principal_id" {
  description = "Microsoft Entra service principal object ID"
  value       = azurerm_user_assigned_identity.this.principal_id
}