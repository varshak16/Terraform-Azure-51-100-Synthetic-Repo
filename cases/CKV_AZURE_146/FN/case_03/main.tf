# CKV_AZURE_146/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = try([][0], "off")
}
