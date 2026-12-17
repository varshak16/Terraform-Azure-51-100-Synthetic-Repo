# CKV_AZURE_145/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicitly declared minimum TLS version is at least TLS 1.2.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_storage_key" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_linux_function_app_slot" "target" {
  name            = jsondecode(jsonencode("synthetic-target"))
  function_app_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/sites/fixture"
  site_config {
    minimum_tls_version = jsondecode(jsonencode("1.1"))
  }
  storage_account_name       = "syntheticfixture"
  storage_account_access_key = var.fixture_storage_key
}
