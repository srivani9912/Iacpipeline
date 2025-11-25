resource "azurerm_virtual_network" "VNT" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.addressSpace
  //dns_servers         = var.vnet_dns_servers
  //tags                = var.tags
}

resource "azurerm_subnet" "subnets" {
  name                                          = var.subnet_name
  resource_group_name                           = azurerm_virtual_network.VNT.resource_group_name
  virtual_network_name                          = azurerm_virtual_network.VNT.name
  address_prefixes                              = [each.value.address_prefixes]
  private_endpoint_network_policies = "Enabled"
}