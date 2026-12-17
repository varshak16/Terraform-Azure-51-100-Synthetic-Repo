# CKV_AZURE_153/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# HTTP requests are redirected to HTTPS by the explicit https_only setting.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_linux_web_app_slot" "target" {
  name           = [for effective in ["synthetic-target"] : effective][0]
  app_service_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/sites/fixture"
  site_config {

  }
  https_only = [for effective in [true] : effective][0]
}
