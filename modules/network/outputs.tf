# modules/network/outputs.tf
output "vnet_id" { value = azurerm_virtual_network.vnet.id }
output "gateway_subnet_id" { value = azurerm_subnet.gateway.id }
output "app_subnet_id" { value = azurerm_subnet.app.id }
output "data_subnet_id" { value = azurerm_subnet.data.id }
output "firewall_subnet_id" { value = azurerm_subnet.firewall.id }