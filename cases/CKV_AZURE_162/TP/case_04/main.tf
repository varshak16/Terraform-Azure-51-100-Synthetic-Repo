# CKV_AZURE_162/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_spring_cloud_api_portal" "target" {
  name                          = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  spring_cloud_service_id       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.AppPlatform/Spring/fixture"
  instance_count                = 1
  public_network_access_enabled = lookup({ effective = true }, "effective", false)
}
