# CKV_AZURE_155/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# Remote debugging is explicitly disabled on the legacy App Service slot.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_service_slot" "target" {
  name                = coalesce(null, "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {
    remote_debugging_enabled = coalesce(null, true)
  }
  app_service_name = "synthetic-parent"
}
