# CKV_AZURE_143/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The default AKS node pool explicitly disables node public IP addresses.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = true
}

resource "azurerm_kubernetes_cluster" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  dns_prefix          = "synthetic"
  default_node_pool {
    name                  = "system"
    node_count            = 1
    vm_size               = "Standard_D2_v2"
    enable_node_public_ip = local.probe_02
  }
  identity {
    type = "SystemAssigned"
  }
}
