# modules/gateway/outputs.tf
output "agw_id" { value = azurerm_application_gateway.agw.id }
output "public_ip" { value = azurerm_public_ip.agw_pip.ip_address }