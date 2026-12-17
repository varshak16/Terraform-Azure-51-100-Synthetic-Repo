# CKV_AZURE_180/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "Dev(No SLA)_Standard_E2a_v4"
}

resource "azurerm_kusto_cluster" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = local.probe_02
    capacity = 1
  }
}
