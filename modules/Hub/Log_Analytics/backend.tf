# Log Analytics Terraform State Backend Storage Account

resource "azurerm_storage_account" "tfstate_log_analytics" {
  name                     = var.tf_log_analytics_storage_account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
}


# Log Analytics Terraform state Backend Storage Container

resource "azurerm_storage_container" "tfstate_container_log_analytics" {
  name                  = "${var.tf_log_analytics_storage_account_name}-container"
  storage_account_name  = azurerm_storage_account.tfstate_log_analytics.name
  container_access_type = var.container_access_type
}