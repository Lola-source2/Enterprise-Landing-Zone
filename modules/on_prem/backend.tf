# On-Prem Terraform State Backend Storage Account

resource "azurerm_storage_account" "tfstate_on_prem" {
  name                     = var.tf_on_prem_storage_account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.location_on_prem
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
}


# On-Prem Terraform state Backend Storage Container

resource "azurerm_storage_container" "tfstate_container_on_prem" {
  name                  = "${var.tf_on_prem_storage_account_name}-container"
  storage_account_name  = azurerm_storage_account.tfstate_on_prem.name
  container_access_type = var.container_access_type
}