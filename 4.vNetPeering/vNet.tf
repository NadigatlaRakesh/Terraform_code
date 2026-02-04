resource "azurerm_virtual_network" "etp_prod_vn01" {
  name                = "etp_prod_vn_01"
  location            = azurerm_resource_group.etp_prod_rg01.location
  resource_group_name = azurerm_resource_group.etp_prod_rg01.name
  address_space       = ["172.16.0.0/16"]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

  tags = {
    environment = "Production"
  }
}

resource "azurerm_subnet" "subnet_01" {
  name                 = "private_subnet01"
  resource_group_name  = azurerm_resource_group.etp_prod_rg01.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn01.name
  address_prefixes     = ["172.16.1.0/24"]
}
resource "azurerm_subnet" "subnet_02" {
  name                 = "public_subnet01"
  resource_group_name  = azurerm_resource_group.etp_prod_rg01.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn01.name
  address_prefixes     = ["172.16.2.0/24"]
}
resource "azurerm_subnet" "subnet_03" {
  name                 = "db_subnet01"
  resource_group_name  = azurerm_resource_group.etp_prod_rg01.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn01.name
  address_prefixes     = ["172.16.3.0/24"]
}
resource "azurerm_virtual_network" "etp_prod_vn02" {
  name                = "etp_prod_vn_02"
  location            = azurerm_resource_group.etp_prod_rg02.location
  resource_group_name = azurerm_resource_group.etp_prod_rg02.name
  address_space       = ["192.168.0.0/16"]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

  tags = {
    environment = "Production"
  }
}
resource "azurerm_subnet" "subnet_04" {
  name                 = "private_subnet01"
  resource_group_name  = azurerm_resource_group.etp_prod_rg02.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn02.name
  address_prefixes     = ["192.168.1.0/24"]
}
resource "azurerm_subnet" "subnet_05" {
  name                 = "public_subnet01"
  resource_group_name  = azurerm_resource_group.etp_prod_rg02.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn02.name
  address_prefixes     = ["192.168.2.0/24"]
}
resource "azurerm_subnet" "subnet_06" {
  name                 = "db_subnet01"
  resource_group_name  = azurerm_resource_group.etp_prod_rg02.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn02.name
  address_prefixes     = ["192.168.3.0/24"]
}