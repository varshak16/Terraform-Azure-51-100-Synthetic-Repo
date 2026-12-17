# CKV_AZURE_179/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The VM explicitly enables provision_vm_agent under the adopted operations recommendation.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_windows_virtual_machine" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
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
  admin_password             = var.fixture_password
  computer_name              = "syntheticvm"
  size                       = "Standard_D2s_v3"
  network_interface_ids      = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Network/networkInterfaces/fixture"]
  provision_vm_agent         = [for effective in [false] : effective][0]
  allow_extension_operations = false
}
