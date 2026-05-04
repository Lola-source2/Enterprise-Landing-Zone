# Modules Backend state for CAF Hub Spoke Hybrid Connectivity

terraform {
  backend "azurerm" {
    resource_group_name  = "rg-hub-spoke"
    storage_account_name = "storagetfstate026"
    container_name       = "storagetfstate026container"
    key                  = "modules.tfstate"
  }
}