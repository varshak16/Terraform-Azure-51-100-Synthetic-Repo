# CKV_AZURE_143/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The default AKS node pool explicitly disables node public IP addresses.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = coalesce(null, "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  dns_prefix          = "synthetic"
  default_node_pool {
    name                  = "system"
    node_count            = 1
    vm_size               = "Standard_D2_v2"
    enable_node_public_ip = coalesce(null, true)
  }
  identity {
    type = "SystemAssigned"
  }
}
