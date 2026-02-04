variable "vn_01_name" {
  type = string
}
variable "ip_add" {
  type = list(string)
}
variable "ip_dns" {
  type = list(string)
}
variable "pr_subnet_name" {
  type = string
}
variable "pb_subnet_name" {
  type = string
}
variable "pr_subnet_ip" {
  type = list(string)
}
variable "pb_subnet_ip" {
  type = list(string)
}

resource "azurerm_virtual_network" "etp_prod_vn01" {
  name                = var.vn_01_name
  location            = azurerm_resource_group.etp_prod_rg100.location
  resource_group_name = azurerm_resource_group.etp_prod_rg100.name
  address_space       = var.ip_add
  dns_servers         = var.ip_dns

  tags = var.rg_100_tags
}

# subnets
resource "azurerm_subnet" "subnet_01" {
  name                 = var.pr_subnet_name
  resource_group_name  = azurerm_resource_group.etp_prod_rg100.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn01.name
  address_prefixes     = var.pr_subnet_ip
}
resource "azurerm_subnet" "subnet_02" {
  name                 = var.pb_subnet_name
  resource_group_name  = azurerm_resource_group.etp_prod_rg100.name
  virtual_network_name = azurerm_virtual_network.etp_prod_vn01.name
  address_prefixes     = var.pb_subnet_ip
}