# CKV_AZURE_160/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_network_security_rule" "target" {
  resource_group_name         = "synthetic-rg"
  network_security_group_name = "fixture"
  name                        = "http-policy"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = length(["selected"]) == 1 ? "Udp" : "unselected"
  source_port_range           = "*"
  destination_port_range      = length(["selected"]) == 1 ? "80" : "unselected"
  destination_address_prefix  = "*"
  source_address_prefix       = length(["selected"]) == 1 ? "*" : "unselected"
}
