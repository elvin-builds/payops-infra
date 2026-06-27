variable "project_name" {
  description = "Project name used for naming Azure resources."
  type        = string
  default     = "payops"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}
