# CKV_AZURE_161/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit https_only_enabled setting is true.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_spring_cloud_api_portal" "target" {
  name                    = jsondecode(jsonencode("synthetic-target"))
  spring_cloud_service_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/synthetic-rg/providers/Microsoft.AppPlatform/Spring/fixture"
  instance_count          = 1
  https_only_enabled      = jsondecode(jsonencode(true))
}
