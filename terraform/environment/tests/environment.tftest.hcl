mock_provider "azurerm" {}

variables {
  subscription_id = "00000000-0000-0000-0000-000000000000"
  workload        = "example"
  environment     = "dev"
  location        = "westeurope"
}

run "names_resource_group_after_workload_and_environment" {
  command = plan
  assert {
    condition     = output.resource_group_name == "rg-example-dev"
    error_message = "The resource group name must be rg-<workload>-<environment>."
  }
}

run "always_sets_environment_and_managed_by_tags" {
  command = plan
  variables {
    tags = {
      owner       = "example"
      environment = "prod"
    }
  }
  assert {
    condition = tomap(local.tags) == tomap({
      owner       = "example"
      environment = "dev"
      managed_by  = "terraform"
    })
    error_message = "The environment and managed_by tags must win over var.tags."
  }
}

run "rejects_unknown_environment" {
  command = plan
  variables {
    environment = "staging"
  }
  expect_failures = [var.environment]
}

run "rejects_invalid_workload" {
  command = plan
  variables {
    workload = "Example"
  }
  expect_failures = [var.workload]
}

run "rejects_invalid_subscription_id" {
  command = plan
  variables {
    subscription_id = "00000000-0000-0000-0000-00000000000A"
  }
  expect_failures = [var.subscription_id]
}
