output "storage_account_id" { #The Private endpoint needs to know to which Azure resource it should connect to.
  description = "Storage Account resource ID"
  value       = azurerm_storage_account.this.id
}

output "storage_account_name" {
  description = "Storage Account name"
  value       = azurerm_storage_account.this.name
}

output "primary_blob_endpoint" {
  description = "Primary Blob Storage endpoint"
  value       = azurerm_storage_account.this.primary_blob_endpoint
}