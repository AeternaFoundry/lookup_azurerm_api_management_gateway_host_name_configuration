variable "api_management_gateway_host_name_configuration_lookup" {
  description = <<EOT
Map of api_management_gateway_host_name_configuration_lookup, attributes below
Required:
    - api_management_id
    - gateway_name
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    api_management_id = string
    gateway_name      = string
    name              = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_gateway_host_name_configuration_lookup : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.gateway_name))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

