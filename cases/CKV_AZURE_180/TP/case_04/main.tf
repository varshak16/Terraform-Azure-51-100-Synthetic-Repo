# CKV_AZURE_180/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = lookup({ effective = "Dev(No SLA)_Standard_E2a_v4" }, "effective", "unselected")
    capacity = 1
  }
}
