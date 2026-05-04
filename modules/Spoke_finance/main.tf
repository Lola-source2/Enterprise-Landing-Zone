


# Resource Group for Finance Team Spoke

resource "azurerm_resource_group" "rg_spoke_finance" {
  name     = var.rg_spoke_finance
  location = var.location
}

# Virtual Network For Spoke Finance 

resource "azurerm_virtual_network" "vnet_spoke_finance" {
  name                = var.vnet_spoke_finance_name
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name
  location            = var.location
  address_space       = var.spoke_finance_address_space


}

resource "azurerm_subnet" "subnet_spoke_finance" {
  name                = "${var.vnet_spoke_finance_name}-subnet"
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name

  virtual_network_name = azurerm_virtual_network.vnet_spoke_finance.name
  address_prefixes     = [var.spoke_finance_address_prefixes]

}


# Peering Between Hub and Spoke Finance

resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name                      = var.hub_to_spoke_finance_name
  resource_group_name       = var.resource_group_name
  virtual_network_name      = var.vnet_name
  remote_virtual_network_id = azurerm_virtual_network.vnet_spoke_finance.id

  allow_forwarded_traffic = var.allow_forwarded_traffic
  allow_gateway_transit   = var.allow_gateway_transit
}

# Peering Between Spoke Finance and Hub
resource "azurerm_virtual_network_peering" "spoke_to_hub_finance" {
  name                      = var.spoke_to_hub_finance_name
  resource_group_name       = azurerm_resource_group.rg_spoke_finance.name
  virtual_network_name      = azurerm_virtual_network.vnet_spoke_finance.name
  remote_virtual_network_id = var.vnet_id

  allow_forwarded_traffic = var.allow_forwarded_traffic
  allow_gateway_transit   = var.allow_gateway_transit

}

# User Define Route for spoke to route traffic to Azure Firewall in Hub

resource "azurerm_route_table" "route_table_spoke_finance" {
  name                = "${var.vnet_spoke_finance_name}-route-table"
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name
  location            = azurerm_resource_group.rg_spoke_finance.location

  route {
    name                   = "${var.route_name}-spoke_finance"
    address_prefix         = var.default_address_prefix
    next_hop_type          = var.next_hop_virtual_appliance
    next_hop_in_ip_address = var.firewall_ip_address
  }

}




# Associate UDR to subnet in spoke Finance

resource "azurerm_subnet_route_table_association" "spoke_finance_assoc" {
  subnet_id      = azurerm_subnet.subnet_spoke_finance.id
  route_table_id = azurerm_route_table.route_table_spoke_finance.id

}


# Security Rule to Allow Bastion Host to Access Virtual Machines in Spoke Finance
resource "azurerm_network_security_group" "nsg_spoke_finance" {
  name                = "${var.vnet_spoke_finance_name}-nsg"
  location            = azurerm_resource_group.rg_spoke_finance.location
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name

  security_rule {
    name                       = var.allow_bastion.name
    priority                   = var.allow_bastion.priority
    direction                  = var.allow_bastion.direction
    access                     = var.allow_bastion.access
    protocol                   = var.allow_bastion.protocol
    source_port_range          = var.allow_bastion.source_port_range
    destination_port_range     = var.allow_bastion.destination_port_range
    source_address_prefixes    = [var.allow_bastion.source_address_prefix]
    destination_address_prefix = var.allow_bastion.destination_address_prefix



  }

}

# Allow Ping from Firewall

resource "azurerm_network_security_group" "nsg_allow_ping" {
  name                = "${var.vnet_spoke_finance_name}-allow-ping"
  location            = azurerm_resource_group.rg_spoke_finance.location
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name

  security_rule {
    name                       = var.allow_ping.name
    priority                   = var.allow_ping.priority
    direction                  = var.allow_ping.direction
    access                     = var.allow_ping.access
    protocol                   = var.allow_ping.protocol
    source_port_range          = var.allow_ping.source_port_range
    destination_port_range     = var.allow_ping.destination_port_range
    source_address_prefixes    = [var.allow_ping.source_address_prefix]
    destination_address_prefix = var.allow_ping.destination_address_prefix



  }

}

# Deny All Inbound Traffic to Spoke Finance from Internet

resource "azurerm_network_security_group" "deny_nsg_spoke_finance" {
  name                = "${var.vnet_spoke_finance_name}-deny-internet"
  location            = azurerm_resource_group.rg_spoke_finance.location
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name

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

# Association of NSG with Subnet in Spoke Finance

resource "azurerm_subnet_network_security_group_association" "nsg_association_spoke_finance" {
  subnet_id                 = azurerm_subnet.subnet_spoke_finance.id
  network_security_group_id = azurerm_network_security_group.nsg_spoke_finance.id
}

# Allow Ping from Firewall to Spoke Finance
resource "azurerm_subnet_network_security_group_association" "nsg_association_spoke_finance_allow_ping" {
  subnet_id                 = azurerm_subnet.subnet_spoke_finance.id
  network_security_group_id = azurerm_network_security_group.nsg_allow_ping.id
}

# Deny NSG Association with Subnet in Spoke Finance
resource "azurerm_subnet_network_security_group_association" "deny_nsg_association_spoke_finance" {
  subnet_id                 = azurerm_subnet.subnet_spoke_finance.id
  network_security_group_id = azurerm_network_security_group.deny_nsg_spoke_finance.id
}

# Creation of NIC in Spoke2

resource "azurerm_network_interface" "nic_spoke_finance" {
  count               = var.create_nic_spoke
  name                = "${var.vnet_spoke_finance_name}-nic"
  location            = azurerm_resource_group.rg_spoke_finance.location
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name
  ip_configuration {
    name                          = "${var.vnet_spoke_finance_name}-ipconfig"
    subnet_id                     = azurerm_subnet.subnet_spoke_finance.id
    private_ip_address_allocation = var.dynamic_private_ip_allocation
  }

}

# Linux VM for Spoke Finance Team

resource "azurerm_linux_virtual_machine" "finance_vm" {
  count               = var.create_nic_spoke
  name                = "${var.vnet_spoke_finance_name}-linux-vm-${count.index + 1}"
  resource_group_name = azurerm_resource_group.rg_spoke_finance.name
  location            = azurerm_resource_group.rg_spoke_finance.location
  size                = var.size
  admin_username      = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.nic_spoke_finance[count.index].id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.public_key
  }

  os_disk {
    caching              = var.os_disk.caching
    storage_account_type = var.os_disk.storage_account_type
  }

  source_image_reference {
    publisher = var.source_image_reference.publisher
    offer     = var.source_image_reference.offer
    sku       = var.source_image_reference.sku
    version   = var.source_image_reference.version
  }

}