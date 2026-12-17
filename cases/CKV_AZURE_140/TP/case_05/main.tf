# CKV_AZURE_140/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit local_authentication_disabled setting is true.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cosmosdb_account" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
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
  local_authentication_disabled = length(["selected"]) == 1 ? false : true
}
