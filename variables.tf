variable "servicebus_topic_authorization_rule_lookup" {
  description = <<EOT
Map of servicebus_topic_authorization_rule_lookup, attributes below
Required:
    - name
Optional:
    - namespace_name
    - queue_name
    - resource_group_name
    - topic_id
    - topic_name
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    namespace_name      = optional(string)
    queue_name          = optional(string)
    resource_group_name = optional(string)
    topic_id            = optional(string)
    topic_name          = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        can(regex("^[a-zA-Z0-9][-._a-zA-Z0-9]{0,48}([a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "The name can contain only letters, numbers, periods, hyphens and underscores. The name must start and end with a letter or number and be less the 50 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.topic_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.topic_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.namespace_name == null || ((can(regex("^[a-zA-Z][-a-zA-Z0-9]{4,48}[a-zA-Z0-9]$", v.namespace_name))) && (!can(regex("(-|-sb|-mgmt)$", v.namespace_name))))
      )
    ])
    error_message = "all of: can contain only letters, numbers, and hyphens. The namespace must start with a letter, and it must end with a letter or number and be between 6 and 50 characters long; cannot end with a hyphen, -sb, or -mgmt"
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.queue_name == null || (can(regex("^[a-zA-Z0-9][\\w-./~]{0,258}([a-zA-Z0-9])?$", v.queue_name)))
      )
    ])
    error_message = "The topic name can contain only letters, numbers, periods, hyphens, tildas, forward slashes and underscores. The namespace must start and end with a letter or number and be less then 260 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.resource_group_name == null || (length(v.resource_group_name) <= 90)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.resource_group_name == null || (!endswith(v.resource_group_name, "."))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.resource_group_name == null || (length(v.resource_group_name) != 0)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.resource_group_name == null || (can(regex("^[-\\w._()]+$", v.resource_group_name)))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_authorization_rule_lookup : (
        v.topic_name == null || (can(regex("^[a-zA-Z0-9]([-._~/a-zA-Z0-9]{0,258}[a-zA-Z0-9])?$", v.topic_name)))
      )
    ])
    error_message = "The topic name can contain only letters, numbers, periods, hyphens, tildas, forward slashes and underscores. The namespace must start with a letter or number, and it must end with a letter or number and be less then 260 characters long."
  }
}

