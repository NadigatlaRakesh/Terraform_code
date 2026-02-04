

resource "azurerm_resource_group" "etp_prod_rg01" {
  name     = "etp_prod_rg_01"
  location = "eastus"

  tags = {
    environment = "Production"
  }
}