# modules/monitor/main.tf
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "app_name" { type = string }
variable "environment" { type = string }

resource "azurerm_log_analytics_workspace" "law" {
  name                = "law-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_application_insights" "appi" {
  name                = "appi-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.law.id
  application_type    = "web"
}