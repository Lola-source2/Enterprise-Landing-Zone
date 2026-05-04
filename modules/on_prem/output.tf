# Output On-Prem module

output "on_prem_vnet_id" {
  value = azurerm_virtual_network.on_prem_vnet.id
}

output "on_prem_subnet_id" {
  value = azurerm_subnet.subnet_on_prem.id
}
