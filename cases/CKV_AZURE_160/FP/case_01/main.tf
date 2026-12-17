# CKV_AZURE_160/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# A later object overrides an earlier value through merge().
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
  destination_port_range      = merge({ effective = null }, { effective = "80" }).effective
  destination_address_prefix  = "*"
  source_address_prefix       = merge({ effective = null }, { effective = "203.0.113.10/32" }).effective
}
