# CKV_AZURE_160/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_network_security_rule" "target" {
  resource_group_name         = "synthetic-rg"
  network_security_group_name = "fixture"
  name                        = "http-policy"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  destination_address_prefix  = "*"
  source_address_prefix       = "203.0.113.10/32"
}
