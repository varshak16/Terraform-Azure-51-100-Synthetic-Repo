# CKV_AZURE_19/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "Free"
}

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "KeyVaults"
  tier          = var.probe_01
}
