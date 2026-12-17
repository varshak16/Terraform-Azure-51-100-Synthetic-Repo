# CKV_AZURE_146/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = merge({ effective = null }, { effective = "on" }).effective
}
