# CKV_AZURE_19/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "Containers"
  tier          = [for effective in ["Standard"] : effective][0]
}
