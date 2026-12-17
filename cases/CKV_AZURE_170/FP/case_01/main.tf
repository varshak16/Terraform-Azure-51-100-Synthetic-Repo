# CKV_AZURE_170/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The workload requires an SLA-backed AKS tier: Standard or Premium.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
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
  sku_tier     = merge({ effective = null }, { effective = "Premium" }).effective
  support_plan = "AKSLongTermSupport"
}
