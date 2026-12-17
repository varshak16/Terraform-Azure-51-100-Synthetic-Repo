# CKV_AZURE_143/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The default AKS node pool explicitly disables node public IP addresses.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  dns_prefix          = "synthetic"
  default_node_pool {
    name                   = "system"
    node_count             = 1
    vm_size                = "Standard_D2_v2"
    node_public_ip_enabled = [for effective in [false] : effective][0]
  }
  identity {
    type = "SystemAssigned"
  }
}
