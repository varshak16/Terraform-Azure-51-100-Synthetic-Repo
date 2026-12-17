# CKV_AZURE_14/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# HTTP requests are redirected to HTTPS by the explicit https_only setting.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_linux_web_app" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  service_plan_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  https_only = length(["selected"]) == 1 ? false : true
}
