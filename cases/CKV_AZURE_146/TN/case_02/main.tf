# CKV_AZURE_146/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "on"
}

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = local.probe_01
}
