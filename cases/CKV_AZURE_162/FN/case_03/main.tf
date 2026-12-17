# CKV_AZURE_162/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_spring_cloud_api_portal" "target" {
  name                          = try([][0], "synthetic-target")
  spring_cloud_service_id       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.AppPlatform/Spring/fixture"
  instance_count                = 1
  public_network_access_enabled = try([][0], true)
}
