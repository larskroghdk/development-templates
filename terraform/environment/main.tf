locals {
  tags = merge(var.tags, {
    environment = var.environment
    managed_by  = "terraform"
  })
}

module "resource_group" {
  source   = "../module"
  name     = "rg-${var.workload}-${var.environment}"
  location = var.location
  tags     = local.tags
}
