# modules/gateway/main.tf
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "app_name" { type = string }
variable "environment" { type = string }
variable "gateway_subnet_id" { type = string }
variable "backend_fqdn" { type = string }

resource "azurerm_public_ip" "agw_pip" {
  name                = "pip-agw-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_web_application_firewall_policy" "waf" {
  name                = "wafp-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name

  policy_settings {
    enabled = true
    mode    = "Prevention"
  }

  managed_rules {
    managed_rule_set {
      type    = "OWASP"
      version = "3.2"
    }
  }
}

resource "azurerm_application_gateway" "agw" {
  name                = "agw-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  firewall_policy_id  = azurerm_web_application_firewall_policy.waf.id

  sku {
    name     = "WAF_v2"
    tier     = "WAF_v2"
    capacity = 1
  }

  gateway_ip_configuration {
    name      = "gw-ipconfig"
    subnet_id = var.gateway_subnet_id
  }

  frontend_port {
    name = "port-80"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "fe-ip"
    public_ip_address_id = azurerm_public_ip.agw_pip.id
  }

  backend_address_pool {
    name  = "be-pool"
    fqdns = [var.backend_fqdn]
  }

  probe {
    name                                      = "probe-app"
    protocol                                  = "Http"
    path                                      = "/"
    interval                                  = 30
    timeout                                   = 20
    unhealthy_threshold                       = 3
    pick_host_name_from_backend_http_settings = true
    match { status_code = ["200-399"] }
  }

  backend_http_settings {
    name                                = "be-http"
    cookie_based_affinity               = "Disabled"
    port                                = 80
    protocol                            = "Http"
    request_timeout                     = 30
    pick_host_name_from_backend_address = true
    probe_name                          = "probe-app"
  }

  http_listener {
    name                           = "listener-80"
    frontend_ip_configuration_name = "fe-ip"
    frontend_port_name             = "port-80"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "rule-app"
    rule_type                  = "Basic"
    http_listener_name         = "listener-80"
    backend_address_pool_name  = "be-pool"
    backend_http_settings_name = "be-http"
    priority                   = 100
  }
}