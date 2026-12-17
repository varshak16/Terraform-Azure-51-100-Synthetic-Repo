# CKV_AZURE_154/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicitly declared minimum TLS version is at least TLS 1.2.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_service_slot" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {
    min_tls_version = merge({ effective = null }, { effective = "1.0" }).effective
  }
  app_service_name = "synthetic-parent"
}
