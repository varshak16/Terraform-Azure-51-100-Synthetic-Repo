# CKV_AZURE_19/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "VirtualMachines"
  tier          = "Standard"
}
