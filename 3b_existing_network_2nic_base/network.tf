# Fetch Existing Vnet

data "azurerm_virtual_network" "existing" {
  name                = var.vnet_name
  resource_group_name = data.azurerm_resource_group.existing.name
}

data "azurerm_subnet" "existing" {
  for_each            = toset(data.azurerm_virtual_network.existing.subnets)
  name                 = each.value
  virtual_network_name = "${data.azurerm_virtual_network.existing.name}"
  resource_group_name  = "${data.azurerm_virtual_network.existing.resource_group_name}"
}


output "subnet_ids" {
  value = { for k, s in data.azurerm_subnet.existing : k => s.id }
}
