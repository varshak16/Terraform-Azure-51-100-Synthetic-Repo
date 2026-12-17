# CKV_AZURE_17/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The client-certificate flag is enabled for a workload requiring client certificates.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = bool
  default = false
}

resource "azurerm_windows_web_app" "target" {
  name                = var.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  service_plan_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {

  }
  client_certificate_enabled = var.probe_02
  client_certificate_mode    = "Required"
}
