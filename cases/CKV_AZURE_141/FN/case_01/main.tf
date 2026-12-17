# CKV_AZURE_141/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit local_account_disabled setting is true.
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
  local_account_disabled = merge({ effective = true }, { effective = false }).effective
  azure_active_directory_role_based_access_control {
    managed   = true
    tenant_id = "11111111-1111-1111-1111-111111111111"
  }
}
