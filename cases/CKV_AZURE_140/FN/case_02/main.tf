# CKV_AZURE_140/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit local_authentication_disabled setting is true.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cosmosdb_account" "target" {
  name                = coalesce(null, "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  offer_type          = "Standard"
  kind                = "GlobalDocumentDB"
  consistency_policy {
    consistency_level = "Session"
  }
  geo_location {
    location          = "eastus"
    failover_priority = 0
  }
  local_authentication_disabled = coalesce(null, false)
}
