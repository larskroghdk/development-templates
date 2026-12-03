mock_provider "azurerm" {}

variables {
  name     = "rg-example-template"
  location = "westeurope"
  tags = {
    environment = "test"
  }
}

run "creates_resource_group_from_inputs" {
  command = plan
  assert {
    condition     = azurerm_resource_group.this.name == "rg-example-template"
    error_message = "The resource group name does not match var.name."
  }
  assert {
    condition     = azurerm_resource_group.this.location == "westeurope"
    error_message = "The resource group location does not match var.location."
  }
  assert {
    condition     = azurerm_resource_group.this.tags == tomap({ environment = "test" })
    error_message = "The resource group tags do not match var.tags."
  }
}

run "exposes_name_and_id_outputs" {
  command = apply
  assert {
    condition     = output.name == "rg-example-template"
    error_message = "output.name does not match var.name."
  }
  assert {
    condition     = output.id == azurerm_resource_group.this.id
    error_message = "output.id does not match the resource group ID."
  }
}

run "rejects_name_ending_with_period" {
  command = plan
  variables {
    name = "rg-example-template."
  }
  expect_failures = [var.name]
}

run "rejects_name_with_spaces" {
  command = plan
  variables {
    name = "rg example template"
  }
  expect_failures = [var.name]
}

run "rejects_location_display_name" {
  command = plan
  variables {
    location = "West Europe"
  }
  expect_failures = [var.location]
}
