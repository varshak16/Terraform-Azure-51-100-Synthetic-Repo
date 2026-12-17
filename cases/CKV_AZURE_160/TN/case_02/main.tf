# CKV_AZURE_160/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "Deny"
  probe_03 = "80"
  probe_04 = "*"
}

resource "azurerm_network_security_group" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  security_rule {
    name                       = "http-policy"
    priority                   = 100
    direction                  = "Inbound"
    access                     = local.probe_02
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = local.probe_03
    destination_address_prefix = "*"
    source_address_prefix      = local.probe_04
  }
}
