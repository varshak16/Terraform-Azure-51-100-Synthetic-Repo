# CKV_AZURE_172/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The configured AKS Key Vault CSI secrets provider enables automatic secret rotation.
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
  key_vault_secrets_provider {
    secret_rotation_enabled  = merge({ effective = false }, { effective = true }).effective
    secret_rotation_interval = "2m"
  }
}
