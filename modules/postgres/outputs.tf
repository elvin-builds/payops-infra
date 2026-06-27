output "postgres_server_name" {
  description = "PostgreSQL Flexible Server name."
  value       = azurerm_postgresql_flexible_server.main.name
}

output "postgres_fqdn" {
  description = "PostgreSQL Flexible Server FQDN."
  value       = azurerm_postgresql_flexible_server.main.fqdn
}

output "postgres_database_name" {
  description = "PostgreSQL database name."
  value       = azurerm_postgresql_flexible_server_database.payops.name
}

output "postgres_admin_username_secret_name" {
  description = "Key Vault secret name for PostgreSQL admin username."
  value       = azurerm_key_vault_secret.postgres_admin_username.name
}

output "postgres_admin_password_secret_name" {
  description = "Key Vault secret name for PostgreSQL admin password."
  value       = azurerm_key_vault_secret.postgres_admin_password.name
}
