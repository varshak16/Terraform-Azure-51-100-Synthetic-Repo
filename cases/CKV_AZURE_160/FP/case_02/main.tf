# CKV_AZURE_160/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_network_security_group" "target" {
  name                = coalesce(null, "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  security_rule {
    name                       = "http-policy"
    priority                   = 100
    direction                  = "Inbound"
    access                     = coalesce(null, "Deny")
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = coalesce(null, "80")
    destination_address_prefix = "*"
    source_address_prefix      = coalesce(null, "*")
  }
}
