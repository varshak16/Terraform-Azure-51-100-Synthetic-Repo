# CKV_AZURE_160/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "80"
  probe_03 = "Internet"
}

resource "azurerm_network_security_group" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  security_rule {
    name                       = "http-policy"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = local.probe_02
    destination_address_prefix = "*"
    source_address_prefix      = local.probe_03
  }
}
