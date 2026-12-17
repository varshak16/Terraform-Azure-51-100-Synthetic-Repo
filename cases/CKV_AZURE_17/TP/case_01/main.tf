# CKV_AZURE_17/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The client-certificate flag is enabled for a workload requiring client certificates.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_service" "target" {
  name                = "synthetic-target"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  client_cert_enabled = false
}
