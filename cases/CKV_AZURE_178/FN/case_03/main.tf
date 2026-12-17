# CKV_AZURE_178/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The fixture's static-SSH-key policy requires an explicitly provisioned valid public key.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_linux_virtual_machine" "target" {
  name                = try([][0], "synthetic-target")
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
  disable_password_authentication = try([][0], false)
  size                            = "Standard_D2s_v3"
  network_interface_ids           = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Network/networkInterfaces/fixture"]
  admin_password                  = var.fixture_password
}
