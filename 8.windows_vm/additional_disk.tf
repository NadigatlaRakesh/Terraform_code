# resource "azurerm_managed_disk" "vm01_add_disk" {
#   name                 = "vm_01_add_disk"
#   location             = azurerm_resource_group.etp_prod_rg01.location
#   resource_group_name  = azurerm_resource_group.etp_prod_rg01.name
#   storage_account_type = "Standard_LRS"
#   create_option        = "Empty"
#   disk_size_gb         = 10
# }

# resource "azurerm_virtual_machine_data_disk_attachment" "example" {
#   managed_disk_id    = azurerm_managed_disk.vm01_add_disk.id
#   virtual_machine_id = azurerm_virtual_machine.vm_01.id
#   lun                = "10"
#   caching            = "ReadWrite"
# }