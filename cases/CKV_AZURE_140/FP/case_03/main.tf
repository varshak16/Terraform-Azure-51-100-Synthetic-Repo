# CKV_AZURE_140/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit local_authentication_disabled setting is true.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cosmosdb_account" "target" {
  name                = try([][0], "synthetic-target")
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
  local_authentication_disabled = try([][0], true)
}
