# Spoke Marketing Terraform State Backend Storage Account

resource "azurerm_storage_account" "tfstate_spoke_marketing" {
  name                     = var.tf_spoke_marketing_storage_account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
}


# Spoke Marketing Terraform state Backend Storage Container

resource "azurerm_storage_container" "tfstate_container_spoke_marketing" {
  name                  = "${var.tf_spoke_marketing_storage_account_name}-container"
  storage_account_name  = azurerm_storage_account.tfstate_spoke_marketing.name
  container_access_type = var.container_access_type
}
