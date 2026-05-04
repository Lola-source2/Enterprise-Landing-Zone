# resource Group On-Prem

resource "azurerm_resource_group" "rg-on-prem" {
  name     = var.rg_on_prem
  location = var.location
}

# on-prem virtual network and subnet

resource "azurerm_virtual_network" "on_prem_vnet" {
  name                = var.vnet_on_prem_name
  resource_group_name = azurerm_resource_group.rg-on-prem.name
  location            = var.location
  address_space       = var.vnet_on_prem_address_space

}

resource "azurerm_subnet" "subnet_on_prem" {
  name                 = var.subnet_on_prem_name
  resource_group_name  = azurerm_resource_group.rg-on-prem.name
  virtual_network_name = azurerm_virtual_network.on_prem_vnet.name
  address_prefixes     = [var.subnet_on_prem_address_prefixes]


}

# on-prem allowed Private IP for Azure Firewall 


resource "azurerm_network_security_group" "nsg_on_prem" {
  name                = "${var.ping_port_on_prem.name}-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg-on-prem.name

  security_rule {
    name                       = var.ping_port_on_prem.name
    priority                   = var.ping_port_on_prem.priority
    direction                  = var.ping_port_on_prem.direction
    access                     = var.ping_port_on_prem.access
    protocol                   = var.ping_port_on_prem.protocol
    source_port_range          = var.ping_port_on_prem.source_port_range
    destination_port_range     = var.ping_port_on_prem.destination_port_range
    source_address_prefixes    = [var.ping_port_on_prem.source_address_prefix]
    destination_address_prefix = var.ping_port_on_prem.destination_address_prefix


  }

}

# Allow SSH

resource "azurerm_network_security_group" "nsg_on_prem_ssh" {
  name                = "${var.allow_on_prem_ssh.name}-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg-on-prem.name

  security_rule {
    name                       = var.allow_on_prem_ssh.name
    priority                   = var.allow_on_prem_ssh.priority
    direction                  = var.allow_on_prem_ssh.direction
    access                     = var.allow_on_prem_ssh.access
    protocol                   = var.allow_on_prem_ssh.protocol
    source_port_range          = var.allow_on_prem_ssh.source_port_range
    destination_port_range     = var.allow_on_prem_ssh.destination_port_range
    source_address_prefixes    = [var.allow_on_prem_ssh.source_address_prefix]
    destination_address_prefix = var.allow_on_prem_ssh.destination_address_prefix


  }

}


# Association of NSG with Subnet in On-Prem Ping
resource "azurerm_subnet_network_security_group_association" "nsg_association_on_prem" {
  subnet_id                 = azurerm_subnet.subnet_on_prem.id
  network_security_group_id = azurerm_network_security_group.nsg_on_prem.id
}

# allow SSH from Firewall to On-Prem
resource "azurerm_subnet_network_security_group_association" "nsg_association_on_prem_ssh" {
  subnet_id                 = azurerm_subnet.subnet_on_prem.id
  network_security_group_id = azurerm_network_security_group.nsg_on_prem_ssh.id
}



# Local Network Gateway Public IP

resource "azurerm_public_ip" "public_ip_local_network_gateway" {
  name                = var.public_ip_lng
  location            = var.location
  resource_group_name = azurerm_resource_group.rg-on-prem.name
  allocation_method   = var.public_ip_static
  sku                 = var.public_ip_standard

}

# Create Local Network Gateway
resource "azurerm_local_network_gateway" "onprem" {
  name                = "${var.vnet_on_prem_name}-local-network-gateway"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg-on-prem.name

  gateway_address = azurerm_public_ip.public_ip_local_network_gateway.ip_address
  address_space   = azurerm_virtual_network.on_prem_vnet.address_space

}


# VPN Connection between Azure Firewall and on-prem local network gateway

resource "azurerm_virtual_network_gateway_connection" "vpn_connection" {
  name                = "${var.vnet_on_prem_name}-vpn-connection"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg-on-prem.name

  type                       = var.type_connection
  virtual_network_gateway_id = var.vpn_gateway_id
  local_network_gateway_id   = azurerm_local_network_gateway.onprem.id

  shared_key = var.shared_key

}


# NIC for Linux VM in on-prem 

resource "azurerm_network_interface" "nic_on_prem_machines" {
  count               = var.nic_count_machines
  name                = var.nic_on_prem_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg-on-prem.name
  ip_configuration {
    name                          = "${var.nic_on_prem_name}-ipconfig"
    subnet_id                     = azurerm_subnet.subnet_on_prem.id
    private_ip_address_allocation = var.dynamic_private_ip_allocation
  }

}


# Linux VM in on-prem

resource "azurerm_linux_virtual_machine" "on_prem_machines" {
  count               = var.nic_count_machines
  name                = "${var.vnet_on_prem_name}-linux-vm-${count.index + 1}"
  resource_group_name = azurerm_resource_group.rg-on-prem.name
  location            = var.location
  size                = var.size
  admin_username      = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.nic_on_prem_machines[count.index].id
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



