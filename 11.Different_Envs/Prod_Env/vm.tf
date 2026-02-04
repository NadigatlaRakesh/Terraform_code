variable "vm_01_name" {
  type = string
}

resource "azurerm_virtual_machine" "vm_01" {
  name                  = var.vm_01_name
  location              = azurerm_resource_group.etp_prod_rg100.location
  resource_group_name   = azurerm_resource_group.etp_prod_rg100.name
  network_interface_ids = [azurerm_network_interface.nic_01.id]
  vm_size               = "Standard_B1ms"

  # Uncomment this line to delete the OS disk automatically when deleting the VM
   delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
   delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = "etp"
    admin_password = "Password1234"
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = var.rg_100_tags
}