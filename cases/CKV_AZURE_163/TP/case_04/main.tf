# CKV_AZURE_163/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = lookup({ effective = "Standard" }, "effective", "unselected")
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = lookup({ effective = "Free" }, "effective", "unselected")
}
