# CKV_AZURE_132/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit access_key_metadata_writes_enabled setting is false.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cosmosdb_account" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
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
  access_key_metadata_writes_enabled = [for effective in [true] : effective][0]
}
