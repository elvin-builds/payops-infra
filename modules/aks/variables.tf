variable "name_prefix" {
  description = "Name prefix for AKS resources."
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

variable "aks_subnet_id" {
  description = "Subnet ID where AKS nodes will be deployed."
  type        = string
}

variable "acr_id" {
  description = "Azure Container Registry ID for AcrPull role assignment."
  type        = string
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {}
}
