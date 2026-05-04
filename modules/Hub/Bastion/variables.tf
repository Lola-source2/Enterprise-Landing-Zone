# Variables for Bastion module
variable "bastion_name" {
  type    = string
  default = "bastion-hub"
}


variable "public_ip_name" {
  type    = string
  default = "public-ip-bastion"
}

variable "public_ip_static" {
  type    = string
  default = "Static"
}

variable "public_ip_standard" {
  type    = string
  default = "Standard"
}


variable "configuration_name" {
  type    = string
  default = "configuration"
}

variable "AzureBastionSubnet" {
  type = string
  default = "10.1.3.0/27"

}

variable "vnet_id" {
  type = string
}



variable "subnet_spoke_finance_id" {
  type = string
}

variable "subnet_spoke_marketing_id" {
  type = string
}


variable "rg-hub-spoke" {
  type    = string
  default = "rg-hub-spoke"

}


variable "location" {
  type    = string
  default = "North Europe"
}


variable "allow_bastion_to_spokes" {
  type = object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefixes      = list(string)
    destination_address_prefix = string

  })
  default = {
    name                       = "Allow-Bastion-to-Spokes"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefixes      = ["10.2.1.0/24","10.3.1.0/24"]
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
    name                       = "Deny-Internet-to-Bastion"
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

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "source_address_prefixes" {
  type    = list(string)
  default = []
}