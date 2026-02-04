

resource "azurerm_resource_group" "etp_prod_rg01" {
  name     = "etp_prod_rg_01"
  location = "eastus"

  tags = {
    environment = "Production"
  }
}
resource "azurerm_resource_group" "etp_prod_rg02" {
  name     = "etp_prod_rg_02"
  location = "westus"

  tags = {
    environment = "Production"
  }
}