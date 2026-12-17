# CKV_AZURE_17/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The client-certificate flag is enabled for a workload requiring client certificates.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = false
}

resource "azurerm_linux_web_app" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  service_plan_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  client_certificate_enabled = local.probe_02
  client_certificate_mode    = "Required"
}
