# CKV_AZURE_145/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicitly declared minimum TLS version is at least TLS 1.2.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_storage_key" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_linux_function_app_slot" "target" {
  name            = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  function_app_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Web/sites/fixture"
  site_config {
    minimum_tls_version = lookup({ effective = "1.1" }, "effective", "unselected")
  }
  storage_account_name       = "syntheticfixture"
  storage_account_access_key = var.fixture_storage_key
}
