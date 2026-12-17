# CKV_AZURE_160/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# No explicit NSG allow rule permits Internet TCP ingress to port 80.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_network_security_group" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  security_rule {
    name                       = "http-policy"
    priority                   = 100
    direction                  = jsondecode(jsonencode("Outbound"))
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = jsondecode(jsonencode("80"))
    destination_address_prefix = "*"
    source_address_prefix      = jsondecode(jsonencode("*"))
  }
}
