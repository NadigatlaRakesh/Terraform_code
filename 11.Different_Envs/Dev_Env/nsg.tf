variable "nsg_01_name" {
  type = string
}

resource "azurerm_network_security_group" "nsg_01" {
  name                = var.nsg_01_name
  location            = azurerm_resource_group.etp_prod_rg100.location
  resource_group_name = azurerm_resource_group.etp_prod_rg100.name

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
  security_rule {
    name                       = "Allow_80"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = var.rg_100_tags
}

resource "azurerm_subnet_network_security_group_association" "nsg_assn_01" {
  subnet_id                 = azurerm_subnet.subnet_01.id
  network_security_group_id = azurerm_network_security_group.nsg_01.id
}