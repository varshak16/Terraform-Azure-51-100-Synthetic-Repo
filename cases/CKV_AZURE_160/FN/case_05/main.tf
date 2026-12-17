# CKV_AZURE_160/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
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
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  source_address_prefix       = [for effective in ["*"] : effective][0]
  destination_port_ranges     = [for effective in [["79-81", "443"]] : effective][0]
}
