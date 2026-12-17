# CKV_AZURE_162/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = bool
  default = true
}

resource "azurerm_spring_cloud_api_portal" "target" {
  name                          = var.probe_01
  spring_cloud_service_id       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.AppPlatform/Spring/fixture"
  instance_count                = 1
  public_network_access_enabled = var.probe_02
}
