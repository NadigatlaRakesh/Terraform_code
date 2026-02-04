resource "azurerm_network_security_group" "etp_Prod_nsg01" {
  name                = "etp_prod_nsg_01"
  location            = azurerm_resource_group.rg01.location
  resource_group_name = azurerm_resource_group.rg01.name

  security_rule {
    name                       = "Allow_22"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    environment = "Production"
    Env = "Live"
  }
}
resource "azurerm_network_security_group" "etp_Prod_nsg02" {
  name                = "etp_prod_nsg_02"
  location            = azurerm_resource_group.rg02.location
  resource_group_name = azurerm_resource_group.rg02.name

  security_rule {
    name                       = "Allow_22"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    environment = "Production"
    Env = "Live"
  }
}

resource "azurerm_subnet_network_security_group_association" "subnet01_assocaition" {
  subnet_id                 = azurerm_subnet.subnet01.id
  network_security_group_id = azurerm_network_security_group.etp_Prod_nsg01.id
}
resource "azurerm_subnet_network_security_group_association" "subnet02_assocaition" {
  subnet_id                 = azurerm_subnet.subnet02.id
  network_security_group_id = azurerm_network_security_group.etp_Prod_nsg02.id
}