



data "azurerm_virtual_machine" "source_vm" {
  name                = var.existingVM
  resource_group_name = var.resource_group_name
  location            = var.location
}


resource "azurerm_image" "example" {
  name                      = "TerraformPracticeImage"
  location                  = data.azurerm_virtual_machine.source_vm.location
  resource_group_name       = data.azurerm_virtual_machine.source_vm.resource_group_name
  source_virtual_machine_id = data.azurerm_virtual_machine.source_vm.id
}