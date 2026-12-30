# Get existing Resource Groups
data "azurerm_resource_group" "rg" {
  for_each = var.app_service_plans

  name = each.value.resource_group_name
}
