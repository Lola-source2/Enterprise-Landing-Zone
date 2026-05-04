#

data "azurerm_resource_group" "rg-hub-spoke" {
  name = var.rg-hub-spoke

}

# Public IP for Azure VPN Gateway

resource "azurerm_public_ip" "public_ip_vpn_gateway" {
  name                = var.public_ip_name
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name
  allocation_method   = var.public_ip_static
  sku                 = var.public_ip_standard
}

# Creation of Azure VPN Gateway

resource "azurerm_virtual_network_gateway" "vpn_gateway" {
  name                = var.vpn_gateway_name
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name

  type     = var.type_vpn
  vpn_type = var.vpn_type_RouteBased

  active_active = var.active_active
  enable_bgp    = var.enable_bgp
  sku           = var.sku_basic

  ip_configuration {
    name                          = "${var.configuration_name}-vpn-gateway"
    public_ip_address_id          = azurerm_public_ip.public_ip_vpn_gateway.id
    private_ip_address_allocation = var.private_ip_address_allocation
    subnet_id                     = var.GatewaySubnet
  }

}
