# CKV_AZURE_147/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The resource explicitly requires TLS 1.2 rather than TLS 1.0 or 1.1.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

variable "fixture_password" {
  type        = string
  sensitive   = true
  description = "Unassigned synthetic fixture input; no cloud deployment is performed."
}

locals {
  probe_01 = "synthetic-target"
  probe_02 = "TLS1_1"
}

resource "azurerm_postgresql_server" "target" {
  name                             = local.probe_01
  resource_group_name              = "synthetic-rg"
  location                         = "eastus"
  sku_name                         = "GP_Gen5_2"
  version                          = "11"
  storage_mb                       = 5120
  administrator_login              = "fixtureadmin"
  administrator_login_password     = var.fixture_password
  ssl_enforcement_enabled          = true
  ssl_minimal_tls_version_enforced = local.probe_02
}
