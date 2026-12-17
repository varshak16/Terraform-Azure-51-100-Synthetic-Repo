# CKV_AZURE_165/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = [for effective in ["Premium"] : effective][0]
}
