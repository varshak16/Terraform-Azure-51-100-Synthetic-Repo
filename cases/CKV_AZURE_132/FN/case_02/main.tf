# CKV_AZURE_132/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit access_key_metadata_writes_enabled setting is false.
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
  access_key_metadata_writes_enabled = coalesce(null, true)
}
