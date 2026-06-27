locals {
  postgres_server_name = replace("${var.name_prefix}-pg", "-", "")
  database_name        = "payops"
  admin_username       = "payopsadmin"
}

resource "random_password" "postgres_admin" {
  length           = 24
  special          = true
  override_special = "!#%*()-_=+[]{}<>:?"
}

resource "azurerm_postgresql_flexible_server" "main" {
  name                = local.postgres_server_name
  resource_group_name = var.resource_group_name
  location            = var.location

  version = "16"
  zone    = "1"

  administrator_login    = local.admin_username
  administrator_password = random_password.postgres_admin.result

  sku_name   = "B_Standard_B1ms"
  storage_mb = 32768

  backup_retention_days        = 7
  geo_redundant_backup_enabled = false

  public_network_access_enabled = true

  tags = var.tags
}

resource "azurerm_postgresql_flexible_server_database" "payops" {
  name      = local.database_name
  server_id = azurerm_postgresql_flexible_server.main.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "allow_azure_services" {
  name             = "allow-azure-services"
  server_id        = azurerm_postgresql_flexible_server.main.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}

resource "azurerm_key_vault_secret" "postgres_admin_username" {
  name         = "postgres-admin-username"
  value        = local.admin_username
  key_vault_id = var.keyvault_id

  depends_on = [
    azurerm_postgresql_flexible_server.main
  ]
}

resource "azurerm_key_vault_secret" "postgres_admin_password" {
  name         = "postgres-admin-password"
  value        = random_password.postgres_admin.result
  key_vault_id = var.keyvault_id

  depends_on = [
    azurerm_postgresql_flexible_server.main
  ]
}

resource "azurerm_key_vault_secret" "postgres_host" {
  name         = "postgres-host"
  value        = azurerm_postgresql_flexible_server.main.fqdn
  key_vault_id = var.keyvault_id
}

resource "azurerm_key_vault_secret" "postgres_database" {
  name         = "postgres-database"
  value        = local.database_name
  key_vault_id = var.keyvault_id
}
