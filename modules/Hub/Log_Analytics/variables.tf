# Variables for Log Analytics module

variable "log_analytics_workspace_name" {
  type    = string
  default = "log-analytics-hub"
}

variable "log_analytics_sku" {
  type    = string
  default = "PerGB2018"
}

variable "log_analytics_retention_in_days" {
  type    = number
  default = 30
}

# Variables for Diagnostic settings 

variable "log_category_azfw_01" {
  type    = string
  default = "AzureFirewallApplicationRule"
}

variable "log_category_azfw_02" {
  type    = string
  default = "AzureFirewallNetworkRule"
}

variable "enabled" {
  type    = bool
  default = true
}

variable "metric_category_azfw" {
  type    = string
  default = "AllMetrics"
}

# variables for Diagnostic settings for Azure VPN Gateway

variable "vpn_gateway_logs_01" {
  type    = string
  default = "GatewayDiagnosticLog"
}


variable "vpn_gateway_logs_02" {
  type    = string
  default = "TunnelDiagnosticLog"
}


#  Variables for Diagnostic settings for Azure Bastion

variable "bastion_logs_01" {
  type    = string
  default = "AzureBastionAuditLogs"
}

variable "bastion_logs_02" {
  type    = string
  default = "AzureBastionConnectionLogs"
}



variable "firewall_id" {
  type = string
}

variable "vpn_gateway_id" {
  type = string
}

variable "bastion_id" {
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

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}