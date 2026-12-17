# CKV_AZURE_163/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = length(["selected"]) == 1 ? "Premium" : "unselected"
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = length(["selected"]) == 1 ? "Standard" : "unselected"
  extension {
    name = length(["selected"]) == 1 ? "ContainerRegistriesVulnerabilityAssessments" : "unselected"
  }
}
