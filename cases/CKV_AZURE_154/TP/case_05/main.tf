# CKV_AZURE_154/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicitly declared minimum TLS version is at least TLS 1.2.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_service_slot" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {
    min_tls_version = length(["selected"]) == 1 ? "1.0" : "unselected"
  }
  app_service_name = "synthetic-parent"
}
