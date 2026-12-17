# CKV_AZURE_19/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicitly declared Defender resource type uses Standard under the adopted subscription policy.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "Free"
}

resource "azurerm_security_center_subscription_pricing" "target" {
  resource_type = "StorageAccounts"
  tier          = local.probe_01
}
