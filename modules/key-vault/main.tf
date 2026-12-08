resource "azurerm_key_vault" "this" {
  name                = var.key_vault_name
  resource_group_name = var.resource_group_name
  location            = var.location
  tenant_id           = var.tenant_id

  sku_name = "standard"

  rbac_authorization_enabled = true

  public_network_access_enabled = var.public_network_access_enabled

  soft_delete_retention_days = 7    #The number of days that the Key Vault will be retained after it is deleted. The minimum value is 7 days, and the maximum value is 90 days. After this period, the Key Vault and its contents will be permanently deleted and cannot be recovered.
  purge_protection_enabled   = true #Denies the permanent deletion of the Key Vault and its contents. When purge protection is enabled, the Key Vault can only be deleted by a user with the appropriate permissions, and it cannot be permanently deleted until purge protection is disabled.

  tags = var.tags
}