
#

data "azurerm_resource_group" "rg-hub-spoke" {
  name = var.rg-hub-spoke

}

# Public IP for Azure Bastion

resource "azurerm_public_ip" "public_ip_bastion" {
  name                = var.public_ip_name
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name
  allocation_method   = var.public_ip_static
  sku                 = var.public_ip_standard


}

# Creation of Azure Bastion

resource "azurerm_bastion_host" "AzureBastion" {
  name                = var.bastion_name
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name

  ip_configuration {
    name                 = var.configuration_name
    subnet_id            = var.AzureBastionSubnet
    public_ip_address_id = azurerm_public_ip.public_ip_bastion.id
  }

}


# Bastion NSG

resource "azurerm_network_security_group" "nsg_bastion" {
  name                = "${var.allow_bastion_to_spokes.name}-nsg"
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name

  security_rule {
    name                       = var.allow_bastion_to_spokes.name
    priority                   = var.allow_bastion_to_spokes.priority
    direction                  = var.allow_bastion_to_spokes.direction
    access                     = var.allow_bastion_to_spokes.access
    protocol                   = var.allow_bastion_to_spokes.protocol
    source_port_range          = var.allow_bastion_to_spokes.source_port_range
    destination_port_range     = var.allow_bastion_to_spokes.destination_port_range
    source_address_prefixes    = var.allow_bastion_to_spokes.source_address_prefixes
    destination_address_prefix = var.allow_bastion_to_spokes.destination_address_prefix


  }
  tags = var.tags
}


# Deny All Inbound Traffic to Spoke Marketing from Internet

resource "azurerm_network_security_group" "deny_nsg_internet" {
  name                = "${var.deny_internet.name}-nsg"
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name

  security_rule {
    name                       = var.deny_internet.name
    priority                   = var.deny_internet.priority
    direction                  = var.deny_internet.direction
    access                     = var.deny_internet.access
    protocol                   = var.deny_internet.protocol
    source_port_range          = var.deny_internet.source_port_range
    destination_port_range     = var.deny_internet.destination_port_range
    source_address_prefix      = var.deny_internet.source_address_prefix
    destination_address_prefix = var.deny_internet.destination_address_prefix


  }

}


