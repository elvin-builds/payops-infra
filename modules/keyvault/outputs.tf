output "keyvault_name" {
  description = "Azure Key Vault name."
  value       = azurerm_key_vault.main.name
}

output "keyvault_id" {
  description = "Azure Key Vault ID."
  value       = azurerm_key_vault.main.id
}

output "keyvault_uri" {
  description = "Azure Key Vault URI."
  value       = azurerm_key_vault.main.vault_uri
}
