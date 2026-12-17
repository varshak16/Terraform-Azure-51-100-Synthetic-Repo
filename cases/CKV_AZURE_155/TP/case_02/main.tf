# CKV_AZURE_155/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# Remote debugging is explicitly disabled on the legacy App Service slot.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = true
}

resource "azurerm_app_service_slot" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {
    remote_debugging_enabled = local.probe_02
  }
  app_service_name = "synthetic-parent"
}
