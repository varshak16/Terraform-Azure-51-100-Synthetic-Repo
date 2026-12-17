# CKV_AZURE_154/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicitly declared minimum TLS version is at least TLS 1.2.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_service_slot" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {
    min_tls_version = [for effective in ["1.0"] : effective][0]
  }
  app_service_name = "synthetic-parent"
}
