# modules/app/main.tf
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "app_name" { type = string }
variable "environment" { type = string }
variable "app_subnet_id" { type = string }


resource "azurerm_service_plan" "plan" {
  name                = "asp-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "F1"
}

resource "azurerm_linux_web_app" "web" {
  name                      = "app-${var.app_name}-${var.environment}"
  location                  = var.location
  resource_group_name       = var.resource_group_name
  service_plan_id           = azurerm_service_plan.plan.id
  virtual_network_subnet_id = var.app_subnet_id
  https_only                = true

  identity {
    type = "SystemAssigned"
  }
  

  site_config {
    always_on = true

    application_stack {
      node_version = "20-lts"
    }

    ip_restriction {
      name       = "AllowGatewaySubnet"
      ip_address = "10.0.1.0/24"
      action     = "Allow"
      priority   = 100
    }
  }
}

resource "azurerm_linux_web_app_slot" "staging" {
  name                      = "staging"
  app_service_id            = azurerm_linux_web_app.web.id
  virtual_network_subnet_id = var.app_subnet_id
  https_only                = true

  identity {
    type = "SystemAssigned"
  }
  

  site_config {
    always_on = true

    application_stack {
      node_version = "20-lts"
    }
  }
}