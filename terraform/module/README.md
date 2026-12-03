# Terraform module

Creates an Azure resource group. Replace `main.tf` with the resources the module manages.

```hcl
module "resource_group" {
  source   = "./terraform/module"
  name     = "rg-example"
  location = "westeurope"
  tags     = { environment = "dev" }
}
```

| Input | Type | Required | Description |
| --- | --- | --- | --- |
| `name` | `string` | yes | 1-90 letters, digits, `_`, `-`, `.`, `(`, `)`; must not end with `.` |
| `location` | `string` | yes | Region name such as `westeurope` |
| `tags` | `map(string)` | no | Tags to apply |

| Output | Description |
| --- | --- |
| `id` | Resource ID |
| `name` | Name |

## Validation

```sh
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
tflint
terraform test
```

The tests in `tests/` use `mock_provider`, so they need no Azure credentials. That requires Terraform 1.7 or later.

The module declares no `provider` block and commits no `.terraform.lock.hcl`; the calling configuration owns provider configuration and versions.
