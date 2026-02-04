resource "azurerm_public_ip" "pip_01" {
  name                = "etp_prod_pip_01"
  resource_group_name = azurerm_resource_group.etp_prod_rg100.name
  location            = azurerm_resource_group.etp_prod_rg100.location
  allocation_method   = "Static"

  tags = {
    environment = "Production"
  }
}

resource "azurerm_network_interface" "nic_01" {
  name                = "etp_prod_nic_01"
  location            = azurerm_resource_group.etp_prod_rg100.location
  resource_group_name = azurerm_resource_group.etp_prod_rg100.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet_01.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.pip_01.id
  }
}