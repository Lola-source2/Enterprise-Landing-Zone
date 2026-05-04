variable "rg_spoke_finance" {
  type    = string
  default = "rg-spoke-finance"
}

variable "location" {
  type    = string
  default = "North Europe"
}

# Virtual Network For Spoke Finance

variable "vnet_spoke_finance_name" {
  type    = string
  default = "vnet-spoke-finance"
}

variable "spoke_finance_address_space" {
  type    = list(string)
  default = ["10.2.0.0/16"]
}

variable "spoke_finance_address_prefixes" {
  type    = string
  default = "10.2.1.0/24"
}



# Variables for Peering

variable "allow_forwarded_traffic" {
  type    = bool
  default = true
}

variable "allow_gateway_transit" {
  type    = bool
  default = false
}

# Variables for User Defined Route

variable "route_name" {
  type    = string
  default = "route-to-hub"

}

variable "default_address_prefix" {
  type    = string
  default = "0.0.0.0/0"
}

variable "next_hop_virtual_appliance" {
  type    = string
  default = "VirtualAppliance"
}




variable "public_key" {
  type      = string
  sensitive = true
}

variable "allow_bastion" {
  type = object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string

  })
  default = {
    name                       = "Allow-Bastion-to-Spoke-finance"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "10.1.3.0/27"
    destination_address_prefix = "*"
  }
}

# Allow ICMP from Firewall to spokes

variable "allow_ping" {
  type = object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string

  })
  default = {
    name                       = "Allow-ping"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Icmp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "10.1.2.0/26"
    destination_address_prefix = "*"
  }
}


# Deny all inbound traffic from Internet to Spoke1

variable "deny_internet" {
  type = object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  })
  default = {
    name                       = "Deny-Internet-to-Spoke-finance"
    priority                   = 300
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "Internet"
    destination_address_prefix = "*"
  }
}

variable "vnet_id" {
  type = string
}

# Create NIC for Spoke1 VM

variable "create_nic_spoke" {
  type    = number
  default = 2
}

variable "dynamic_private_ip_allocation" {
  type    = string
  default = "Dynamic"
}

variable "size" {
  type    = string
  default = "Standard_B1s"
}

variable "admin_username" {
  type      = string
  default   = "azureuser"
  sensitive = true
}

variable "os_disk" {
  type = object({
    caching              = string
    storage_account_type = string
  })
  default = {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}

variable "source_image_reference" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "firewall_ip_address" {
  type = string

}

variable "hub_to_spoke_finance_name" {
  type    = string
  default = "hub-to-spoke-finance"
}



variable "spoke_to_hub_finance_name" {
  type    = string
  default = "spoke-to-hub-finance"
}

variable "resource_group_name" {
  type    = string
  default = ""
}

variable "vnet_name" {
  type = string
}