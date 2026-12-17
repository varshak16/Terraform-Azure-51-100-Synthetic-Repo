# CKV_AZURE_150/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The ML cluster can scale to zero under the adopted cost recommendation.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = 0
}

resource "azurerm_machine_learning_compute_cluster" "target" {
  name                          = local.probe_01
  location                      = "eastus"
  machine_learning_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.MachineLearningServices/workspaces/fixture"
  vm_priority                   = "Dedicated"
  vm_size                       = "STANDARD_DS2_V2"
  scale_settings {
    min_node_count                       = local.probe_02
    max_node_count                       = 10
    scale_down_nodes_after_idle_duration = "PT30M"
  }
}
