# CKV_AZURE_177/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The VM explicitly enables enable_automatic_updates under the adopted operations recommendation.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_windows_virtual_machine" "target" {
  name                = try([][0], "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  admin_username      = "fixtureadmin"
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
  admin_password           = var.fixture_password
  computer_name            = "syntheticvm"
  size                     = "Standard_D2s_v3"
  network_interface_ids    = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Network/networkInterfaces/fixture"]
  enable_automatic_updates = try([][0], true)
  patch_mode               = "AutomaticByOS"
}
