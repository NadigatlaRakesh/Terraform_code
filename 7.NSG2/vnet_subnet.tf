resource "azurerm_virtual_network" "vnet_01" {
  name                = "etp_prod_vnet_01"
  address_space       = ["172.16.0.0/16"]
  location            = azurerm_resource_group.rg01.location
  resource_group_name = azurerm_resource_group.rg01.name
}
resource "azurerm_virtual_network" "vnet_02" {
  name                = "etp_prod_vnet_02"
  address_space       = ["172.17.0.0/16"]
  location            = azurerm_resource_group.rg02.location
  resource_group_name = azurerm_resource_group.rg02.name
}

resource "azurerm_subnet" "subnet01" {
  name                 = "private_subnet_01"
  resource_group_name  = azurerm_resource_group.rg01.name
  virtual_network_name = azurerm_virtual_network.vnet_01.name
  address_prefixes     = ["172.16.1.0/24"]
}
resource "azurerm_subnet" "subnet02" {
  name                 = "public_subnet_01"
  resource_group_name  = azurerm_resource_group.rg01.name
  virtual_network_name = azurerm_virtual_network.vnet_01.name
  address_prefixes     = ["172.16.2.0/24"]
}
resource "azurerm_subnet" "subnet03" {
  name                 = "db_subnet_01"
  resource_group_name  = azurerm_resource_group.rg01.name
  virtual_network_name = azurerm_virtual_network.vnet_01.name
  address_prefixes     = ["172.16.3.0/24"]
}

resource "azurerm_subnet" "subnet04" {
  name                 = "private_subnet_01"
  resource_group_name  = azurerm_resource_group.rg02.name
  virtual_network_name = azurerm_virtual_network.vnet_02.name
  address_prefixes     = ["172.17.1.0/24"]
}
resource "azurerm_subnet" "subnet05" {
  name                 = "public_subnet_01"
  resource_group_name  = azurerm_resource_group.rg02.name
  virtual_network_name = azurerm_virtual_network.vnet_02.name
  address_prefixes     = ["172.17.2.0/24"]
}
resource "azurerm_subnet" "subnet06" {
  name                 = "db_subnet_01"
  resource_group_name  = azurerm_resource_group.rg02.name
  virtual_network_name = azurerm_virtual_network.vnet_02.name
  address_prefixes     = ["172.17.3.0/24"]
}