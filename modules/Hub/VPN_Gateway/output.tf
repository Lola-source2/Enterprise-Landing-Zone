# Output for VPN Gateway module

output "vpn_gateway_id" {
  value = azurerm_virtual_network_gateway.vpn_gateway.id
}

output "public_ip_vpn_gateway_id" {
  value = azurerm_public_ip.public_ip_vpn_gateway.id
}


