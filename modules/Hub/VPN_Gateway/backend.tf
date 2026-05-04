# VPN Gateway Terraform State Backend Storage Account

resource "azurerm_storage_account" "tfstate_vpn_gateway" {
  name                     = var.tf_vpn_gateway_storage_account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
}


# Virtual Network Terraform state Backend Storage Container

resource "azurerm_storage_container" "tfstate_container_vpn_gateway" {
  name                  = "${var.tf_vpn_gateway_storage_account_name}-container"
  storage_account_name  = azurerm_storage_account.tfstate_vpn_gateway.name
  container_access_type = var.container_access_type
}