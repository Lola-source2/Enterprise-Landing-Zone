
variable "rg-hub-spoke" {
  type    = string
  default = "rg-hub-spoke"

}


variable "location" {
  type    = string
  default = "North Europe"
}



variable "vnet_id" {
  type = string
}

variable "AzureFirewallSubnet" {
  type = string
  default = ""
}

# Public IP Variables

variable "public_ip_name" {
  type    = string
  default = "pip-hub"
}

variable "public_ip_static" {
  type    = string
  default = "Static"
}

variable "public_ip_standard" {
  type    = string
  default = "Standard"
}


# Firewall Creation Variables

variable "firewall_name" {
  type    = string
  default = "azfw-hub"
}

variable "azfw_vnet" {
  type    = string
  default = "AZFW_VNet"
}

variable "tier_standard" {
  type    = string
  default = "Standard"
}

variable "name_configuration" {
  type    = string
  default = "configuration"
}



# Firewall Rules variables

variable "priority_network_rules" {
  type    = number
  default = 100
}

variable "action_allow" {
  type    = string
  default = "Allow"
}

# Bastion to spoke variables
variable "name_allow_bastion_to_spokes" {
  type    = string
  default = "Allow-Bastion-to-Spokes"
}

variable "BastionSubnet_prefix" {
  type    = string
  default = ""
}

variable "destination_ports" {
  type    = list(string)
  default = ["22"]
}

variable "protocols" {
  type    = list(string)
  default = ["TCP"]
}

variable "name_spoke1_to_spoke2" {
  type    = string
  default = "Allow-Spoke1-to-Spoke2"
}
variable "subnet_spoke_finance_prefix" {
  type    = string
  default = ""

}

variable "subnet_spoke_marketing_prefix" {
  type    = string
  default = ""

}

variable "name_spokes_to_onprem" {
  type    = string
  default = "Allow-Spokes-to-OnPrem"
}

variable "name_onprem_to_spokes" {
  type    = string
  default = "Allow-OnPrem-to-Spokes"
}

variable "on_prem_subnet_prefix" {
  type    = string
  default = ""
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
