# CKV_AZURE_155/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# Remote debugging is explicitly disabled on the legacy App Service slot.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_service_slot" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {
    remote_debugging_enabled = jsondecode(jsonencode(false))
  }
  app_service_name = "synthetic-parent"
}
