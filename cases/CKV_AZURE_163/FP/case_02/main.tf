# CKV_AZURE_163/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = coalesce(null, "Standard")
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = coalesce(null, "Standard")
  extension {
    name = coalesce(null, "ContainerRegistriesVulnerabilityAssessments")
  }
}
