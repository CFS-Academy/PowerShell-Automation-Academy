terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

resource "azurerm_resource_group" "tux" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.tags
}

resource "azurerm_static_web_app" "tux" {
  name                = var.static_web_app_name
  resource_group_name = azurerm_resource_group.tux.name
  location            = azurerm_resource_group.tux.location
  sku_tier            = "Free"
  sku_size            = "Free"
  preview_environments_enabled = false
  tags                = local.tags
}

locals {
  tags = {
    project     = "PowerShell-Automation-Academy"
    environment = "pilot"
    owner       = "CFS-Academy"
    managed-by  = "terraform"
  }
}

output "hostname" {
  value = azurerm_static_web_app.tux.default_host_name
}
