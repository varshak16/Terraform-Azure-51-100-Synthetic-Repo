# CKV_AZURE_172/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The configured AKS Key Vault CSI secrets provider enables automatic secret rotation.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = bool
  default = false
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
  key_vault_secrets_provider {
    secret_rotation_enabled  = var.probe_02
    secret_rotation_interval = "2m"
  }
}
