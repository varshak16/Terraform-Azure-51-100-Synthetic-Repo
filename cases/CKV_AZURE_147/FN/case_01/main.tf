# CKV_AZURE_147/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The resource explicitly requires TLS 1.2 rather than TLS 1.0 or 1.1.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

resource "azurerm_postgresql_server" "target" {
  name                             = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name              = "synthetic-rg"
  location                         = "eastus"
  sku_name                         = "GP_Gen5_2"
  version                          = "11"
  storage_mb                       = 5120
  administrator_login              = "fixtureadmin"
  administrator_login_password     = var.fixture_password
  ssl_enforcement_enabled          = true
  ssl_minimal_tls_version_enforced = merge({ effective = null }, { effective = "TLS1_0" }).effective
}
