# CKV_AZURE_157/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit data_exfiltration_protection_enabled setting is true.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = false
}

resource "azurerm_synapse_workspace" "target" {
  name                                 = local.probe_01
  resource_group_name                  = "synthetic-rg"
  location                             = "eastus"
  storage_data_lake_gen2_filesystem_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.Storage/storageAccounts/syntheticfixture/blobServices/default/containers/synapse"
  managed_virtual_network_enabled      = true
  identity {
    type = "SystemAssigned"
  }
  data_exfiltration_protection_enabled = local.probe_02
}
