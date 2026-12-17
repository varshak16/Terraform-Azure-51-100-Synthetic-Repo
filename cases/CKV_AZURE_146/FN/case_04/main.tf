# CKV_AZURE_146/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = jsondecode(jsonencode("off"))
}
