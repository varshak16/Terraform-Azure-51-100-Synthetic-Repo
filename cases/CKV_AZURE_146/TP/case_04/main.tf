# CKV_AZURE_146/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = lookup({ effective = "off" }, "effective", "unselected")
}
