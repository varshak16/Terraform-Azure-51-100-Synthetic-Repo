# CKV_AZURE_163/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = merge({ effective = null }, { effective = "Premium" }).effective
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = merge({ effective = null }, { effective = "Standard" }).effective
  extension {
    name = merge({ effective = null }, { effective = "ContainerRegistriesVulnerabilityAssessments" }).effective
  }
}
