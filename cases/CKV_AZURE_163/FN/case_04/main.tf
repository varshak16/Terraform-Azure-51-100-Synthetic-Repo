# CKV_AZURE_163/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = jsondecode(jsonencode("Standard"))
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = jsondecode(jsonencode("Free"))
}
