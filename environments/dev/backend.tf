terraform {
  backend "azurerm" {
    resource_group_name  = "rg-payops-tfstate"
    storage_account_name = "payopstfstate1807"
    container_name       = "tfstate"
    key                  = "payops-dev.tfstate"
  }
}
