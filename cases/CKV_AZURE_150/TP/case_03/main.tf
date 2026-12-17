# CKV_AZURE_150/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The ML cluster can scale to zero under the adopted cost recommendation.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = number
  default = 3
}

resource "azurerm_machine_learning_compute_cluster" "target" {
  name                          = var.probe_01
  location                      = "eastus"
  machine_learning_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.MachineLearningServices/workspaces/fixture"
  vm_priority                   = "Dedicated"
  vm_size                       = "STANDARD_DS2_V2"
  scale_settings {
    min_node_count                       = var.probe_02
    max_node_count                       = 10
    scale_down_nodes_after_idle_duration = "PT30M"
  }
}
