# Output for Log Analytic

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.log_analytics.id
}

# Output for Diagnostic Settings

output "diagnostic_settings_firewall_id" {
  value = azurerm_monitor_diagnostic_setting.firewall_logs.id
}

output "diagnostic_settings_vpn_gateway_id" {
  value = azurerm_monitor_diagnostic_setting.vpn_gateway_logs.id
}

output "diagnostic_settings_bastion_id" {
  value = azurerm_monitor_diagnostic_setting.bastion_logs.id
}