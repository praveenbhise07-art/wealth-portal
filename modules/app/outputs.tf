# modules/app/outputs.tf
output "web_app_id" { value = azurerm_linux_web_app.web.id }
output "web_app_name" { value = azurerm_linux_web_app.web.name }
output "default_hostname" { value = azurerm_linux_web_app.web.default_hostname }
output "app_principal_id" { value = azurerm_linux_web_app.web.identity[0].principal_id }