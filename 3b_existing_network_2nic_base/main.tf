# main-existing.tf

# Fetch Existing Resource Group

data "azurerm_resource_group" "existing" {
  name = var.rg_name
}

output "resource_group" {
  description = "Resource group name"
  value       = data.azurerm_resource_group.existing.name
}

