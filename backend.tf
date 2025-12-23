terraform {
  backend "azurerm" {
    resource_group_name  = "bkrg"
    storage_account_name = "bkstrg1"
    container_name       = "bkcontainer"
    key                  = "infra.terraform.tfstate"
  }
}   