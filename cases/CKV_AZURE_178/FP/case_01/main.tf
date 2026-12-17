# CKV_AZURE_178/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The fixture's static-SSH-key policy requires an explicitly provisioned valid public key.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_linux_virtual_machine" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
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
  disable_password_authentication = true
  admin_ssh_key {
    username   = "fixtureadmin"
    public_key = merge({ effective = null }, { effective = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQD3Uzcp1zO9S0MFWDbD6dYtKwjNCZcOfBHyV6r0eDuZIG/qHTYhwNngeZeSqZCWOQ7lkWA9yNzCwr7ZMaYgBVAKNVCNGsXILiTO2xSoJoMUHjPSIhqorn2uN24TVFPicGIY96jEfub8FC54AdR1LaQSqvxSQn7Vuzc6/261a9qTcafU/nKRdjKxuonjNZdEL30G+kmZkisOVLrUSo10dOL1qp0E14Fj0v+khZh0lL6bphRprap4fvsGXiD13EbuAHwpqBaolih7KJV5raHI16NZ5+5mGvgMpAsGWhGmRpMrCnjXOo1PuC4oZNoL4t5iREWqt0cykpGMRdp08rvNq7V7 synthetic-fixture-only" }).effective
  }
  size                  = "Standard_D2s_v3"
  network_interface_ids = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Network/networkInterfaces/fixture"]
}
