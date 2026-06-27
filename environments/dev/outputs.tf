output "resource_group_name" {
  description = "Main PayOps dev resource group name."
  value       = azurerm_resource_group.main.name
}

output "vnet_name" {
  description = "Virtual network name."
  value       = module.network.vnet_name
}

output "vnet_id" {
  description = "Virtual network ID."
  value       = module.network.vnet_id
}

output "aks_subnet_id" {
  description = "AKS subnet ID."
  value       = module.network.aks_subnet_id
}

output "private_endpoint_subnet_id" {
  description = "Private endpoint subnet ID."
  value       = module.network.private_endpoint_subnet_id
}

output "acr_name" {
  description = "Azure Container Registry name."
  value       = module.acr.acr_name
}

output "acr_login_server" {
  description = "Azure Container Registry login server."
  value       = module.acr.acr_login_server
}

output "keyvault_name" {
  description = "Azure Key Vault name."
  value       = module.keyvault.keyvault_name
}

output "keyvault_uri" {
  description = "Azure Key Vault URI."
  value       = module.keyvault.keyvault_uri
}

output "postgres_server_name" {
  description = "PostgreSQL Flexible Server name."
  value       = module.postgres.postgres_server_name
}

output "postgres_fqdn" {
  description = "PostgreSQL Flexible Server FQDN."
  value       = module.postgres.postgres_fqdn
}

output "postgres_database_name" {
  description = "PostgreSQL database name."
  value       = module.postgres.postgres_database_name
}

output "aks_cluster_name" {
  description = "AKS cluster name."
  value       = module.aks.aks_cluster_name
}

output "aks_cluster_id" {
  description = "AKS cluster ID."
  value       = module.aks.aks_cluster_id
}

output "aks_kubelet_identity_object_id" {
  description = "AKS kubelet identity object ID."
  value       = module.aks.aks_kubelet_identity_object_id
}
