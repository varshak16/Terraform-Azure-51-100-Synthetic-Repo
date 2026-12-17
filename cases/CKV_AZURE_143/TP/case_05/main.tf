# CKV_AZURE_143/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The default AKS node pool explicitly disables node public IP addresses.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  dns_prefix          = "synthetic"
  default_node_pool {
    name                   = "system"
    node_count             = 1
    vm_size                = "Standard_D2_v2"
    node_public_ip_enabled = length(["selected"]) == 1 ? true : false
  }
  identity {
    type = "SystemAssigned"
  }
}
