# CKV_AZURE_172/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The configured AKS Key Vault CSI secrets provider enables automatic secret rotation.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = try([][0], "synthetic-target")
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
    secret_rotation_enabled  = try([][0], true)
    secret_rotation_interval = "2m"
  }
}
