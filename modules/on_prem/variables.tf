# Variables for 0n-prem module

variable "vnet_on_prem_name" {
  type    = string
  default = "on-prem-vnet"
}

# Resource Group

variable "rg_on_prem" {
  type    = string
  default = "rg-on-prem"
}


# Location
variable "location" {
  type    = string
  default = "westeurope"
}


variable "vnet_on_prem_address_space" {
  type    = list(string)
  default = ["10.20.0.0/16"]
}

variable "subnet_on_prem_name" {
  type    = string
  default = "on-prem-subnet"
}

variable "subnet_on_prem_address_prefixes" {
  type    = string
  default = "10.20.1.0/24"
}

# on-prem security group variables

variable "ping_port_on_prem" {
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
    name                       = "Allow-on-prem-to-Firewall"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Icmp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "10.1.2.0/26"
    destination_address_prefix = "*"
  }
}

# Allow SSH from on-prem to Firewall

variable "allow_on_prem_ssh" {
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
    name                       = "Allow-on-prem-to-Firewall-SSH"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "10.1.2.0/26"
    destination_address_prefix = "*"
  }
}

# Public Ip for Local Network Gateway

variable "public_ip_lng" {
  type    = string
  default = "public-ip-lng"
}

variable "public_ip_static" {
  type    = string
  default = "Static"
}

variable "public_ip_standard" {
  type    = string
  default = "Standard"
}

# VPN Connection variables

variable "type_connection" {
  type    = string
  default = "IPsec"
}

variable "shared_key" {
  type        = string
  description = "Shared key for VPN connection"
  sensitive   = true
  default     = ""
}

variable "nic_count_machines" {
  type    = number
  default = 2
}

variable "nic_on_prem_name" {
  type    = string
  default = "on-prem-nic"
}

variable "FirewallSubnet_id" {
  type = string
}

variable "vpn_gateway_id" {
  type = string
}

variable "public_key" {
  type      = string
  sensitive = true
}

# Create NIC for Spokke1 VM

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