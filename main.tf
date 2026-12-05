resource "azurerm_resource_group" "main" {
  name     = "rg-${var.app_name}-${var.environment}"
  location =  var.location
}

module "monitor" {
  source              = "./modules/monitor"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  app_name            = var.app_name
  environment         = var.environment
}

module "network" {
  source              = "./modules/network"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  app_name            = var.app_name
  environment         = var.environment
}

module "app" {
  source              = "./modules/app"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  app_name            = var.app_name
  environment         = var.environment
  app_subnet_id       = module.network.app_subnet_id
  }

module "gateway" {
  source              = "./modules/gateway"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  app_name            = var.app_name
  environment         = var.environment
  gateway_subnet_id   = module.network.gateway_subnet_id
  backend_fqdn        = module.app.default_hostname
}