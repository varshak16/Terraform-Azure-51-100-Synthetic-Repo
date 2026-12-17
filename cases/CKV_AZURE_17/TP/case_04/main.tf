# CKV_AZURE_17/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The client-certificate flag is enabled for a workload requiring client certificates.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_service" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  app_service_plan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  client_cert_enabled = lookup({ effective = false }, "effective", true)
}
