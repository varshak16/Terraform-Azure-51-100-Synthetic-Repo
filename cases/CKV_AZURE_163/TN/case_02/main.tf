# CKV_AZURE_163/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "Standard"
  probe_02 = "Standard"
  probe_03 = "ContainerRegistriesVulnerabilityAssessments"
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = local.probe_01
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = local.probe_02
  extension {
    name = local.probe_03
  }
}
