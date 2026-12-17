# CKV_AZURE_19/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "KeyVaults"
  tier          = try([][0], "Standard")
}
