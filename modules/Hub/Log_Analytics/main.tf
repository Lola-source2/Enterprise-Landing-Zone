
data "azurerm_resource_group" "rg-hub-spoke" {
  name = var.rg-hub-spoke

}

# Log Analytics Workspace for Hub

resource "azurerm_log_analytics_workspace" "log_analytics" {
  name                = var.log_analytics_workspace_name
  location            = data.azurerm_resource_group.rg-hub-spoke.location
  resource_group_name = data.azurerm_resource_group.rg-hub-spoke.name
  sku                 = var.log_analytics_sku
  retention_in_days   = var.log_analytics_retention_in_days


}


# Diagnostic settings for Azure Firewall

resource "azurerm_monitor_diagnostic_setting" "firewall_logs" {
  name                       = "${var.firewall_id}-DiagnosticSettings"
  target_resource_id         = var.firewall_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_analytics.id

  log {
    category = var.log_category_azfw_01
    enabled  = var.enabled
  }

  log {
    category = var.log_category_azfw_02
    enabled  = var.enabled
  }

  metric {
    category = var.metric_category_azfw
    enabled  = var.enabled
  }

}

# Diagnostic settings for Azure VPN Gateway

resource "azurerm_monitor_diagnostic_setting" "vpn_gateway_logs" {
  name                       = "${var.vpn_gateway_id}-DiagnosticSettings"
  target_resource_id         = var.vpn_gateway_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_analytics.id

  log {
    category = var.vpn_gateway_logs_01
    enabled  = var.enabled
  }

  log {
    category = var.vpn_gateway_logs_02
    enabled  = var.enabled
  }

  metric {
    category = var.metric_category_azfw
    enabled  = var.enabled
  }

}


# Diagnostic settings for Azure Bastion

resource "azurerm_monitor_diagnostic_setting" "bastion_logs" {
  name                       = "${var.bastion_id}-DiagnosticSettings"
  target_resource_id         = var.bastion_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_analytics.id

  log {
    category = var.bastion_logs_01
    enabled  = var.enabled
  }

  log {
    category = var.bastion_logs_02
    enabled  = var.enabled
  }

  metric {
    category = var.metric_category_azfw
    enabled  = var.enabled
  }

}

