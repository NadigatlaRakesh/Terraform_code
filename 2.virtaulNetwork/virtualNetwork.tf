
resource "azurerm_virtual_network" "etp_prod_vnet01" {
  name                = "etp_prod_vnet01"
  location            = azurerm_resource_group.rg01.location
  resource_group_name = azurerm_resource_group.rg01.name
  address_space       = ["172.16.0.0/16"]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

  subnet {
    name             = "private_subnet01"
    address_prefixes = ["172.16.1.0/24"]
  }

  subnet {
    name             = "public_subnet01"
    address_prefixes = ["172.16.2.0/24"]
  }

  tags = {
    environment = "Production"
  }
}