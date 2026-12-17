# CKV_AZURE_132/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit access_key_metadata_writes_enabled setting is false.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cosmosdb_account" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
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
  access_key_metadata_writes_enabled = lookup({ effective = true }, "effective", false)
}
