# CKV_AZURE_163/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# The declared subscription enables container-registry vulnerability assessment through Defender CSPM.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "Premium"
}

variable "probe_02" {
  type    = string
  default = "Standard"
}

variable "probe_03" {
  type    = string
  default = "ContainerRegistriesVulnerabilityAssessments"
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = var.probe_01
}

resource "azurerm_security_center_subscription_pricing" "defender" {
  resource_type = "CloudPosture"
  tier          = var.probe_02
  extension {
    name = var.probe_03
  }
}
