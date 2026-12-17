# CKV_AZURE_17/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The client-certificate flag is enabled for a workload requiring client certificates.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_windows_web_app" "target" {
  name                = try([][0], "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  service_plan_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  client_certificate_enabled = try([][0], false)
  client_certificate_mode    = "Required"
}
