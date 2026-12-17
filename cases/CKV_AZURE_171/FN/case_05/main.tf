# CKV_AZURE_171/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The AKS cluster explicitly selects an automatic upgrade channel.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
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
}
