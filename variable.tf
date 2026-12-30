variable "environment" {
  description = "Environment name"
  type        = string
}

variable "app_service_plans" {
  description = "Map of App Service Plans configuration"

  type = map(object({
    name                = string
    resource_group_name = string
    location            = string

    os_type  = string
    sku_name = string

    worker_count             = optional(number)
    per_site_scaling_enabled = optional(bool, false)
    zone_balancing_enabled   = optional(bool, false)

    tags = optional(map(string), {})
  }))
}