# CKV_AZURE_19/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "Standard"
}

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "StorageAccounts"
  tier          = local.probe_01
}
