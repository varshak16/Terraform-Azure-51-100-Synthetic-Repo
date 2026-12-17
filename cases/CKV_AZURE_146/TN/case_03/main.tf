# CKV_AZURE_146/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# The declared PostgreSQL log_retention parameter is on.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "on"
}

resource "azurerm_postgresql_configuration" "target" {
  name                = "log_retention"
  resource_group_name = "synthetic-rg"
  server_name         = "synthetic-server"
  value               = var.probe_01
}
