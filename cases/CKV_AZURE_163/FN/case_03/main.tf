# CKV_AZURE_163/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = try([][0], "Premium")
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = try([][0], "Free")
}
