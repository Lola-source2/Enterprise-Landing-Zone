
#

data "azurerm_resource_group" "rg-hub-spoke" {
  name = var.rg-hub-spoke

}

# Creation of Public IP for Azure Firewall

resource "azurerm_public_ip" "public_ip_firewall" {
  name                = var.public_ip_name
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name
  allocation_method   = var.public_ip_static
  sku                 = var.public_ip_standard

}

# Creation of Azure Firewall

resource "azurerm_firewall" "firewall" {
  name                = "${var.firewall_name}-Firewall"
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name
  sku_name            = var.azfw_vnet
  sku_tier            = var.tier_standard

  ip_configuration {
    name                 = var.name_configuration
    subnet_id            = var.AzureFirewallSubnet
    public_ip_address_id = azurerm_public_ip.public_ip_firewall.id
  }

}

# Firewall Rules

resource "azurerm_firewall_policy" "hub_policy" {
  name                = "${var.firewall_name}-policy"
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name

}

resource "azurerm_firewall_policy_rule_collection_group" "network_rules" {
  name               = "hub-network-rules"
  firewall_policy_id = azurerm_firewall_policy.hub_policy.id
  priority           = var.priority_network_rules

  network_rule_collection {
    name     = "${var.firewall_name}-network-rules"
    priority = var.priority_network_rules
    action   = var.action_allow

    # Allow Bastion to Spokes
    rule {
      name                  = var.name_allow_bastion_to_spokes
      source_addresses      = [var.BastionSubnet_prefix]
      destination_addresses = [var.subnet_spoke_finance_prefix, var.subnet_spoke_marketing_prefix]
      destination_ports     = var.destination_ports
      protocols             = var.protocols
    }

    # Allow Spoke1 to Spoke2
    rule {
      name                  = var.name_spoke1_to_spoke2
      source_addresses      = [var.subnet_spoke_finance_prefix]
      destination_addresses = [var.subnet_spoke_marketing_prefix]
      destination_ports     = var.destination_ports
      protocols             = var.protocols
    }

    # Spokes to  OnPrem
    rule {
      name                  = var.name_spokes_to_onprem
      source_addresses      = [
        var.subnet_spoke_finance_prefix, 
        var.subnet_spoke_marketing_prefix
        ]
      destination_addresses = [var.on_prem_subnet_prefix]
      destination_ports     = var.destination_ports
      protocols             = var.protocols
    }

    # OnPrem to Spokes
    rule {
      name                  = var.name_onprem_to_spokes
      source_addresses      = [var.on_prem_subnet_prefix]
      destination_addresses = [var.subnet_spoke_finance_prefix, var.subnet_spoke_marketing_prefix]
      destination_ports     = var.destination_ports
      protocols             = var.protocols
    }
  }

}