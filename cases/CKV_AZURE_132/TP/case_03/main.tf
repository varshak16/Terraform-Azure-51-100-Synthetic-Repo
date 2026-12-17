# CKV_AZURE_132/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit access_key_metadata_writes_enabled setting is false.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = bool
  default = true
}

resource "azurerm_cosmosdb_account" "target" {
  name                = var.probe_01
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
  access_key_metadata_writes_enabled = var.probe_02
}
