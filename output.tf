output "app_service_plan_ids" {
  description = "App Service Plan IDs"

  value = {
    for key, plan in azurerm_service_plan.asp :
    key => plan.id
  }
}

output "app_service_plan_names" {
  description = "App Service Plan names"

  value = {
    for key, plan in azurerm_service_plan.asp :
    key => plan.name
  }
}

output "app_service_plan_sku" {
  description = "App Service Plan SKU"

  value = {
    for key, plan in azurerm_service_plan.asp :
    key => plan.sku_name
  }
}