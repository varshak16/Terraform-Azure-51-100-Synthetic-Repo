# CKV_AZURE_160/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_network_security_group" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  security_rule {
    name                       = "http-policy"
    priority                   = 100
    direction                  = lookup({ effective = "Outbound" }, "effective", "unselected")
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = lookup({ effective = "80" }, "effective", "unselected")
    destination_address_prefix = "*"
    source_address_prefix      = lookup({ effective = "*" }, "effective", "unselected")
  }
}
