


resource "azurerm_resource_group" "rg01" {
  name = "etp_rg_prod_01"
  location = "eastus"
  provider = azurerm.spn2
  tags = {
    "Environment" = "Live"
  }
}

resource "azurerm_resource_group" "rg02" {
  name = "etp_rg_prod_02"
  location = "eastus"
  tags = {
    "Environment" = "Live"
  }
}