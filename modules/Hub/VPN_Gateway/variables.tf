# Variables for VPN Gateways module

variable "vpn_gateway_name" {
  type    = string
  default = "vpn-gateway-hub"
}

variable "type_vpn" {
  type    = string
  default = "Vpn"
}

variable "vpn_type_RouteBased" {
  type    = string
  default = "RouteBased"
}

variable "active_active" {
  type    = bool
  default = false
}

variable "enable_bgp" {
  type    = bool
  default = false
}

variable "sku_basic" {
  type    = string
  default = "Basic"
}

variable "private_ip_address_allocation" {
  type    = string
  default = "Dynamic"
}

variable "vnet_id" {
  type = string
}

variable "GatewaySubnet" {
  type = string
  default = "10.1.1.0/27"
}


variable "rg-hub-spoke" {
  type    = string
  default = "rg-hub-spoke"

}


variable "location" {
  type    = string
  default = "North Europe"
}

variable "public_ip_static" {
  type    = string
  default = "Static"
}

variable "public_ip_standard" {
  type    = string
  default = "Standard"
}

variable "public_ip_name" {
  type    = string
  default = "pip-vpn-gateway"
}

variable "configuration_name" {
  type    = string
  default = "configuration"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}