

# Resource Group

data "azurerm_resource_group" "rg_hub_spoke" {
  name = var.rg_hub_spoke

}

# Virtual Network

resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = data.azurerm_resource_group.rg_hub_spoke.name
  location            = data.azurerm_resource_group.rg_hub_spoke.location
  address_space       = var.vnet_address_space

}

# Subnet for Azure VPN Gateway
resource "azurerm_subnet" "GatewaySubnet" {
  name                 = var.subnet_gateway_name
  resource_group_name  = data.azurerm_resource_group.rg_hub_spoke.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.GatewaySubnet]

  depends_on = [azurerm_virtual_network.vnet]

}

# Subnet for Azure Firewall
resource "azurerm_subnet" "AzureFirewallSubnet" {
  name                 = var.subnet_firewall_name
  resource_group_name  = data.azurerm_resource_group.rg_hub_spoke.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.AzureFirewallSubnet]

  depends_on = [azurerm_virtual_network.vnet]


}

# Subnet for Azure Bastion
resource "azurerm_subnet" "AzureBastionSubnet" {
  name                 = var.subnet_bastion_name
  resource_group_name  = data.azurerm_resource_group.rg_hub_spoke.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.AzureBastionSubnet]

  depends_on = [azurerm_virtual_network.vnet]

}











