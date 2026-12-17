# CKV_AZURE_146/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = merge({ effective = null }, { effective = "off" }).effective
}
