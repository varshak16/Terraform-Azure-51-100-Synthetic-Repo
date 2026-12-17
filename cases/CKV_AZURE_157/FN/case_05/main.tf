# CKV_AZURE_157/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit data_exfiltration_protection_enabled setting is true.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_synapse_workspace" "target" {
  name                                 = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name                  = "synthetic-rg"
  location                             = "eastus"
  storage_data_lake_gen2_filesystem_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Storage/storageAccounts/syntheticfixture/blobServices/default/containers/synapse"
  managed_virtual_network_enabled      = true
  identity {
    type = "SystemAssigned"
  }
  data_exfiltration_protection_enabled = [for effective in [false] : effective][0]
}
