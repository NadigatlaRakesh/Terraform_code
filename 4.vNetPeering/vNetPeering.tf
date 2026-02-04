resource "azurerm_virtual_network_peering" "vnet_01_to_vnet_02" {
  name                      = "vnet_01_to_vnet_02"
  resource_group_name       = azurerm_resource_group.etp_prod_rg01.name
  virtual_network_name      = azurerm_virtual_network.etp_prod_vn01.name
  remote_virtual_network_id = azurerm_virtual_network.etp_prod_vn02.id
}

resource "azurerm_virtual_network_peering" "vnet_02_to_vnet_01" {
  name                      = "vnet_02_to_vnet_01"
  resource_group_name       = azurerm_resource_group.etp_prod_rg02.name
  virtual_network_name      = azurerm_virtual_network.etp_prod_vn02.name
  remote_virtual_network_id = azurerm_virtual_network.etp_prod_vn01.id
}