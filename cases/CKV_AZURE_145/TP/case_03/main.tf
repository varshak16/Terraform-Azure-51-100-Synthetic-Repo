# CKV_AZURE_145/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicitly declared minimum TLS version is at least TLS 1.2.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_storage_key" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = string
  default = "1.0"
}

resource "azurerm_windows_function_app" "target" {
  name                = var.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  service_plan_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/serverfarms/fixture"
  site_config {
    minimum_tls_version = var.probe_02
  }
  storage_account_name       = "syntheticfixture"
  storage_account_access_key = var.fixture_storage_key
}
