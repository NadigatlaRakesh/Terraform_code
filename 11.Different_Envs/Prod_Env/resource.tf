variable "rg_100_name" {
  type = string
}
variable "rg_100_location" {
  type = string
}
variable "rg_100_tags" {
  type = map(string)
}
resource "azurerm_resource_group" "etp_prod_rg100" {
  name = var.rg_100_name
  location = var.rg_100_location
  tags = var.rg_100_tags
}