output "role_assignment_id" {
  description = "RBAC role assignment ID"
  value       = azurerm_role_assignment.this.id
}