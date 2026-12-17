# CKV_AZURE_14/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# HTTP requests are redirected to HTTPS by the explicit https_only setting.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_windows_web_app" "target" {
  name                = try([][0], "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  service_plan_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  https_only = try([][0], false)
}
