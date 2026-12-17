# CKV_AZURE_177/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# The VM explicitly enables enable_automatic_updates under the adopted operations recommendation.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = bool
  default = true
}

resource "azurerm_windows_virtual_machine" "target" {
  name                = var.probe_01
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
  enable_automatic_updates = var.probe_02
  patch_mode               = "AutomaticByOS"
}
