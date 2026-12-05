output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "gateway_public_ip" {
  value = module.gateway.public_ip
}

output "web_app_name" {
  value = module.app.web_app_name
}

output "log_analytics_workspace_id" {
  value = module.monitor.workspace_id
}