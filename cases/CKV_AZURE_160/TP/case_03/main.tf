# CKV_AZURE_160/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "80"
}

variable "probe_02" {
  type    = string
  default = "0.0.0.0/0"
}

resource "azurerm_network_security_rule" "target" {
  resource_group_name         = "synthetic-rg"
  network_security_group_name = "fixture"
  name                        = "http-policy"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = var.probe_01
  destination_address_prefix  = "*"
  source_address_prefix       = var.probe_02
}
