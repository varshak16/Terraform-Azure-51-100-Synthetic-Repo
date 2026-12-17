# CKV_AZURE_160/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# try() falls back after indexing an empty tuple.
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
  destination_port_range      = try([][0], "80")
  destination_address_prefix  = "*"
  source_address_prefix       = try([][0], "0.0.0.0/0")
}
