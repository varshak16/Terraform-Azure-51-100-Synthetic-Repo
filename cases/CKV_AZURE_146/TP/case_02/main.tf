# CKV_AZURE_146/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "off"
}

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = local.probe_01
}
