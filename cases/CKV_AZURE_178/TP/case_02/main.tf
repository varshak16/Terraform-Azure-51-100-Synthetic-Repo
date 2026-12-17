# CKV_AZURE_178/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The fixture's static-SSH-key policy requires an explicitly provisioned valid public key.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

locals {
  probe_01 = "synthetic-target"
  probe_02 = false
}

resource "azurerm_linux_virtual_machine_scale_set" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  admin_username      = "fixtureadmin"
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  disable_password_authentication = local.probe_02
  sku                             = "Standard_D2s_v3"
  instances                       = 1
  network_interface {
    name    = "internal"
    primary = true
    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Network/virtualNetworks/fixture/subnets/workload"
    }
  }
  admin_password = var.fixture_password
}
