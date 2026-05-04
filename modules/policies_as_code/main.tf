data "azurerm_resource_group" "rg-hub-spoke" {
  name = var.rg-hub-spoke

}

# Policy Definitions for Preventing Public IP into Virtual Machines

resource "azurerm_policy_definition" "deny_public_ip" {

  name = var.policy_name


  policy_type  = var.policy_type
  mode         = var.mode
  display_name = var.display_name

  policy_rule = jsonencode({
    "if" : {
      "field" : var.field_public_ip,
      "equals" : var.equals_false
    },
    "then" : {
      "effect" : var.effect_deny
    }
  })

}

# Policy Assignment to Deny Public IP at Resource Group Level (Spoke1-Marketing)

resource "azurerm_resource_group_policy_assignment" "deny_public_ip_assign_spoke1" {
  name = "${var.policy_name}-assignment-spoke1-marketing"

  display_name         = "${var.display_name} Assignment for Spoke1-Marketing"
  policy_definition_id = azurerm_policy_definition.deny_public_ip.id
  resource_group_id    = var.resource_group_spoke_marketing_id

}

# Policy Assignment to Deny Public IP at Resource Group Level (Spoke2-Finance)

resource "azurerm_resource_group_policy_assignment" "deny_public_ip_assign_spoke2" {
  name                 = "${var.policy_name}-assignment-spoke2-finance"
  display_name         = "${var.display_name} Assignment for Spoke2-Finance"
  policy_definition_id = azurerm_policy_definition.deny_public_ip.id
  resource_group_id    = var.resource_group_spoke_finance_id

}

# Policy Definition for Virtual Machines Size Restriction

resource "azurerm_policy_definition" "allowed_vm_sizes" {
  name         = var.policy_name_vm_sizes
  policy_type  = var.policy_type
  mode         = var.mode
  display_name = var.display_name_vm_sizes

  policy_rule = jsonencode({
    "if" : {
      "field" : var.field_vm_size,
      "notIn" : var.allowed_vm_sizes_list
    },
    "then" : {
      "effect" : var.effect_deny
    }
  })

}

# Policy Assignment for Virtual Machines Size Restriction at Resource Group Level (Spoke1-Marketing)

resource "azurerm_resource_group_policy_assignment" "deny_vm_size_assign_spoke1" {
  name                 = "${var.policy_name_vm_sizes}-assignment-spoke1-marketing"
  display_name         = "${var.display_name_vm_sizes} Assignment for Spoke1-Marketing"
  policy_definition_id = azurerm_policy_definition.allowed_vm_sizes.id
  resource_group_id    = var.resource_group_spoke_marketing_id

}

# Policy Assignment for Virtual Machines Size Restriction at Resource Group Level (Spoke2-Finance)

resource "azurerm_resource_group_policy_assignment" "deny_vm_size_assign_spoke2" {
  name                 = "${var.policy_name_vm_sizes}-assignment-spoke2-finance"
  display_name         = "${var.display_name_vm_sizes} Assignment for Spoke2-Finance"
  policy_definition_id = azurerm_policy_definition.allowed_vm_sizes.id
  resource_group_id    = var.resource_group_spoke_finance_id

}