# CKV_AZURE_160/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_network_security_rule" "target" {
  resource_group_name         = "synthetic-rg"
  network_security_group_name = "fixture"
  name                        = "http-policy"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = [for effective in ["Udp"] : effective][0]
  source_port_range           = "*"
  destination_port_range      = [for effective in ["80"] : effective][0]
  destination_address_prefix  = "*"
  source_address_prefix       = [for effective in ["*"] : effective][0]
}
