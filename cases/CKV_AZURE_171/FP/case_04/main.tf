# CKV_AZURE_171/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The AKS cluster explicitly selects an automatic upgrade channel.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  dns_prefix          = "synthetic"
  default_node_pool {
    name       = "system"
    node_count = 1
    vm_size    = "Standard_D2_v2"
  }
  identity {
    type = "SystemAssigned"
  }
  automatic_upgrade_channel = jsondecode(jsonencode("patch"))
}
