# CKV_AZURE_141/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit local_account_disabled setting is true.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = false
}

resource "azurerm_kubernetes_cluster" "target" {
  name                = local.probe_01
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
  local_account_disabled = local.probe_02
  azure_active_directory_role_based_access_control {
    managed   = true
    tenant_id = "11111111-1111-1111-1111-111111111111"
  }
}
