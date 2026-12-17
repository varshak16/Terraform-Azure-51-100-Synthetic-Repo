# CKV_AZURE_14/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# HTTP requests are redirected to HTTPS by the explicit https_only setting.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = true
}

resource "azurerm_linux_web_app" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  service_plan_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  https_only = local.probe_02
}
