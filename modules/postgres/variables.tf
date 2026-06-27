variable "name_prefix" {
  description = "Name prefix for PostgreSQL resources."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name."
  type        = string
}

variable "keyvault_id" {
  description = "Key Vault ID where PostgreSQL password will be stored."
  type        = string
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {}
}
