# Resource Group

variable "rg_hub_spoke" {
  type    = string
  default = "rg-hub-spoke"
}

# Location 
variable "location" {
  type    = string
  default = "North Europe"
}

# Virtual Network
variable "vnet_name" {
  type    = string
  default = "vnet-hub"
}

# Virtual Network Address Space
variable "vnet_address_space" {
  type    = list(string)
  default = ["10.1.0.0/16"]
}

# Subnet Name
variable "subnet_gateway_name" {
  type    = string
  default = "GatewaySubnet"
}


variable "subnet_firewall_name" {
  type    = string
  default = "FirewallSubnet"
}

variable "subnet_bastion_name" {
  type    = string
  default = "BastionSubnet"
}

# Subnet Address For Azure VPN Gateway
variable "GatewaySubnet" {
  type    = string
  default = "10.1.1.0/27"
}

# Subnet Address For Azure Firewall
variable "AzureFirewallSubnet" {
  type    = string
  default = "10.1.2.0/26"
}

# Subnet Address For Azure Bastion
variable "AzureBastionSubnet" {
  type    = string
  default = "10.1.3.0/27"
}

# Subnet Address For Shared Services
variable "SharedServicesSubnet" {
  type    = list(string)
  default = ["10.1.4.0/24"]
}


variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}