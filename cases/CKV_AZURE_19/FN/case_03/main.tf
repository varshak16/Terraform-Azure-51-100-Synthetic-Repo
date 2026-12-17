# CKV_AZURE_19/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "KeyVaults"
  tier          = try([][0], "Free")
}
