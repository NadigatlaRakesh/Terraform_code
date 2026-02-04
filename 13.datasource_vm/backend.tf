terraform {
  backend "azurerm" {
      resource_group_name  = "etp_prod_rg_01"
      storage_account_name = "etpprod01234"
      container_name       = "etp-prod-state"
      
  }
}