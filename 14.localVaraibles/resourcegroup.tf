
resource "azurerm_resource_group" "rg01" {
  name = "${local.rg_name}_${local.location}_${local.env}"
  location = local.location
  tags = local.common_tags
}

output "out_put" {
  value = azurerm_resource_group.rg01.name
}