resource "azurerm_virtual_network" "etp_prod_vn01" {
  name                = var.vnet_01
  location            = data.azurerm_resource_group.etp_rg_100.location
  resource_group_name = data.azurerm_resource_group.etp_rg_100.name
  address_space       = var.vnet_01_ip_add
  dns_servers         = var.vnet_01_dns_servers_ips

  subnet {
    name             = var.private_sub
    address_prefixes = var.pr_subnet_add_pre
  }

  subnet {
    name             = var.public_sub
    address_prefixes = var.pb_subnet_add_pre
  }
  tags = {
    environment = "Production"
  }
}