# CKV_AZURE_161/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit https_only_enabled setting is true.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_spring_cloud_api_portal" "target" {
  name                    = try([][0], "synthetic-target")
  spring_cloud_service_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.AppPlatform/Spring/fixture"
  instance_count          = 1
  https_only_enabled      = try([][0], false)
}
