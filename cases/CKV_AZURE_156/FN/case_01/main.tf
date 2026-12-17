# CKV_AZURE_156/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The declared SQL database auditing policy explicitly enables log monitoring.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_storage_key" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_mssql_database_extended_auditing_policy" "target" {
  database_id                = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Sql/servers/fixture/databases/fixture"
  enabled                    = true
  log_monitoring_enabled     = merge({ effective = true }, { effective = false }).effective
  storage_endpoint           = "https://syntheticfixture.blob.core.windows.net/"
  storage_account_access_key = var.fixture_storage_key
  retention_in_days          = 90
}
