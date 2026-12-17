# CKV_AZURE_19/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "SqlServers"
  tier          = jsondecode(jsonencode("Standard"))
}
