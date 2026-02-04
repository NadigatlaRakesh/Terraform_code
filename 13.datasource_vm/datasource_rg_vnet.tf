data "azurerm_subnet" "private_subnet" {
  name                 = "private_subnet_01"
  virtual_network_name = "etp_prod_vnet_01"
  resource_group_name  = "etp_prod_rg_01"
}
data "azurerm_resource_group" "resource_group" {
  name = "etp_prod_rg_01"
}