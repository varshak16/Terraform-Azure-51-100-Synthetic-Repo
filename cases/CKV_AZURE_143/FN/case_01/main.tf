# CKV_AZURE_143/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The default AKS node pool explicitly disables node public IP addresses.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  dns_prefix          = "synthetic"
  default_node_pool {
    name                  = "system"
    node_count            = 1
    vm_size               = "Standard_D2_v2"
    enable_node_public_ip = merge({ effective = false }, { effective = true }).effective
  }
  identity {
    type = "SystemAssigned"
  }
}
