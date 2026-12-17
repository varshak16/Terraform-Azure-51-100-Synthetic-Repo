# CKV_AZURE_162/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_spring_cloud_api_portal" "target" {
  name                          = merge({ effective = null }, { effective = "synthetic-target" }).effective
  spring_cloud_service_id       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.AppPlatform/Spring/fixture"
  instance_count                = 1
  public_network_access_enabled = merge({ effective = false }, { effective = true }).effective
}
