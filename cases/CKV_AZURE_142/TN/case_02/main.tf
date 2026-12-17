# CKV_AZURE_142/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit local_auth_enabled setting is false.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = false
}

resource "azurerm_machine_learning_compute_cluster" "target" {
  name                          = local.probe_01
  location                      = "eastus"
  machine_learning_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.MachineLearningServices/workspaces/fixture"
  vm_priority                   = "Dedicated"
  vm_size                       = "STANDARD_DS2_V2"
  scale_settings {
    min_node_count                       = 0
    max_node_count                       = 5
    scale_down_nodes_after_idle_duration = "PT30M"
  }
  local_auth_enabled = local.probe_02
}
