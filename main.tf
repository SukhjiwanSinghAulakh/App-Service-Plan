# Create App Service Plans
resource "azurerm_service_plan" "asp" {
  for_each = var.app_service_plans

  name = "${lower(var.environment)}-asp-${each.value.name}"

  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = each.value.location

  os_type  = each.value.os_type
  sku_name = each.value.sku_name

  worker_count = each.value.worker_count

  per_site_scaling_enabled = each.value.per_site_scaling_enabled
  zone_balancing_enabled   = each.value.zone_balancing_enabled

  tags = merge(
    each.value.tags,
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}