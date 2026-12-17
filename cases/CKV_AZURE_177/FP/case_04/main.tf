# CKV_AZURE_177/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The VM explicitly enables enable_automatic_updates under the adopted operations recommendation.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_windows_virtual_machine_scale_set" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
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
  admin_password = var.fixture_password
  sku            = "Standard_D2s_v3"
  instances      = 1
  network_interface {
    name    = "internal"
    primary = true
    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Network/virtualNetworks/fixture/subnets/workload"
    }
  }
  enable_automatic_updates = jsondecode(jsonencode(true))
  patch_mode               = "AutomaticByOS"
}
