# CKV_AZURE_171/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# The AKS cluster explicitly selects an automatic upgrade channel.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = "synthetic-target"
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
  automatic_channel_upgrade = "patch"
}
