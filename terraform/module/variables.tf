variable "name" {
  description = "Name of the resource group."
  type        = string
  validation {
    condition     = can(regex("^[-a-zA-Z0-9_.()]{0,89}[-a-zA-Z0-9_()]$", var.name))
    error_message = "name must be 1-90 letters, digits, underscores, hyphens, periods or parentheses, and must not end with a period."
  }
}

variable "location" {
  description = "Azure region of the resource group, for example westeurope."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9]+$", var.location))
    error_message = "location must be a region name in lowercase without spaces, for example westeurope."
  }
}

variable "tags" {
  description = "Tags to apply to the resource group."
  type        = map(string)
  default     = {}
}
