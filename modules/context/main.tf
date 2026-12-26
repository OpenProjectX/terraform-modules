terraform {
  required_version = ">= 1.13.0, < 2.0.0"
}

variable "context" {
  type = object({
    application    = string
    component      = string
    environment    = string
    owner          = string
    cost_center    = string
    classification = string
  })
  validation {
    condition = alltrue([for value in [var.context.application, var.context.component, var.context.owner, var.context.cost_center] :
      can(regex("^[a-z][a-z0-9]*(-[a-z0-9]+)*$", value)) && length(value) <= 48
    ])
    error_message = "Use lower-case hyphenated identifiers of up to 48 characters."
  }
  validation {
    condition     = contains(["dev", "uat", "prod"], var.context.environment) && contains(["public", "internal", "confidential", "restricted"], var.context.classification)
    error_message = "Select an approved environment and data classification."
  }
}
locals {
  c   = var.context
  raw = "opx-${local.c.application}-${local.c.environment}-${local.c.component}"
}
output "name" {
  value = length(local.raw) <= 63 ? local.raw : "${substr(local.raw, 0, 50)}-${substr(sha256(local.raw), 0, 12)}"
}
output "tags" {
  value = {
    Organization       = "OpenProjectX"
    Application        = local.c.application
    Environment        = local.c.environment
    Owner              = local.c.owner
    CostCenter         = local.c.cost_center
    DataClassification = local.c.classification
    ManagedBy          = "opentofu"
  }
}
