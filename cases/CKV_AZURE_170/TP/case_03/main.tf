# CKV_AZURE_170/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The workload requires an SLA-backed AKS tier: Standard or Premium.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = string
  default = "Free"
}

resource "azurerm_kubernetes_cluster" "target" {
  name                = var.probe_01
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
  sku_tier = var.probe_02
}
