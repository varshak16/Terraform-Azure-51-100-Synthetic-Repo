# CKV_AZURE_153/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# HTTP requests are redirected to HTTPS by the explicit https_only setting.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_windows_web_app_slot" "target" {
  name           = try([][0], "synthetic-target")
  app_service_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/sites/fixture"
  site_config {

  }
  https_only = try([][0], false)
}
