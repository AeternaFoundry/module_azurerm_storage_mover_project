variable "storage_mover_projects" {
  description = <<EOT
Map of storage_mover_projects, attributes below
Required:
    - name
    - storage_mover_id
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name             = string
    storage_mover_id = string
    description      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_projects : (
        can(regex("^[0-9a-zA-Z][-_0-9a-zA-Z]{0,63}$", v.name))
      )
    ])
    error_message = "The name must be between 1 and 64 characters in length, begin with a letter or number, and may contain letters, numbers, dashes and underscore."
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_projects : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

