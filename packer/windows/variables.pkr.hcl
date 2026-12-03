variable "subscription_id" {
  description = "Azure subscription that hosts the build VM and the resulting image."
  type        = string
  validation {
    condition     = can(regex("^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$", var.subscription_id))
    error_message = "The subscription_id must be a lowercase GUID."
  }
}

variable "location" {
  description = "Azure region of the build VM, for example westeurope."
  type        = string
  default     = "westeurope"
}

variable "resource_group_name" {
  description = "Existing resource group that receives the managed image."
  type        = string
}

variable "image_name" {
  description = "Name of the managed image to create."
  type        = string
}

variable "image_sku" {
  description = "Windows Server marketplace SKU to build from."
  type        = string
  default     = "2025-datacenter-azure-edition"
}

variable "vm_size" {
  description = "Size of the temporary build VM."
  type        = string
  default     = "Standard_D2s_v5"
}
