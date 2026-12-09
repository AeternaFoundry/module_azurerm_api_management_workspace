variable "api_management_workspaces" {
  description = <<EOT
Map of api_management_workspaces, attributes below
Required:
    - api_management_id
    - display_name
    - name
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_id = string
    display_name      = string
    name              = string
    description       = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspaces : (
        can(regex("^[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,78}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "The `name` must be between 1 and 80 characters long and can only include letters, numbers, and hyphens sign when preceded and followed by number or a letter."
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspaces : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspaces : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

