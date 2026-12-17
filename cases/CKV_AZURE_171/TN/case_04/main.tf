# CKV_AZURE_171/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The AKS cluster explicitly selects an automatic upgrade channel.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kubernetes_cluster" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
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
  automatic_upgrade_channel = lookup({ effective = "patch" }, "effective", "unselected")
}
