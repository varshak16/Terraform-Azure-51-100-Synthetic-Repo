# CKV_AZURE_150/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The ML cluster can scale to zero under the adopted cost recommendation.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_machine_learning_compute_cluster" "target" {
  name                          = merge({ effective = null }, { effective = "synthetic-target" }).effective
  location                      = "eastus"
  machine_learning_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.MachineLearningServices/workspaces/fixture"
  vm_priority                   = "Dedicated"
  vm_size                       = "STANDARD_DS2_V2"
  scale_settings {
    min_node_count                       = merge({ effective = null }, { effective = 1 }).effective
    max_node_count                       = 10
    scale_down_nodes_after_idle_duration = "PT30M"
  }
}
