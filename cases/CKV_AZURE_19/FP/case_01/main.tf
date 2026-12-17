# CKV_AZURE_19/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "VirtualMachines"
  tier          = merge({ effective = null }, { effective = "Standard" }).effective
}
