# CKV_AZURE_157/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit data_exfiltration_protection_enabled setting is true.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_synapse_workspace" "target" {
  name                                 = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name                  = "synthetic-rg"
  location                             = "eastus"
  storage_data_lake_gen2_filesystem_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Storage/storageAccounts/syntheticfixture/blobServices/default/containers/synapse"
  managed_virtual_network_enabled      = true
  identity {
    type = "SystemAssigned"
  }
  data_exfiltration_protection_enabled = merge({ effective = true }, { effective = false }).effective
}
