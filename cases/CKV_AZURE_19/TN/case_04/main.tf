# CKV_AZURE_19/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "SqlServers"
  tier          = lookup({ effective = "Standard" }, "effective", "unselected")
}
