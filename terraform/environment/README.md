# Terraform environment

The root configuration that deploys a workload to one environment. It calls [../module](../module) and adds the provider, the state backend and per-environment values. Copy it once per workload; add an environment by adding a `.tfvars` and a `.backend.hcl` file under `environments/`.

Copy both `terraform/environment` and `terraform/module`, keeping them as sibling folders so `source = "../module"` resolves. Run the commands below from the copied `terraform/environment` folder. If you use an existing module instead, replace `source` in `main.tf` with its location; pin remote sources to a tag or commit.

```sh
az login
terraform init -backend-config=environments/dev.backend.hcl
terraform plan -var-file=environments/dev.tfvars -out=dev.tfplan
terraform apply dev.tfplan
```

- State is stored in an Azure Storage blob container. `use_azuread_auth` makes Terraform use your Entra ID identity instead of storage account keys, so the identity needs the Storage Blob Data Contributor role on the container. The storage account must exist before `terraform init`.
- The provider authenticates with the Azure CLI locally. In GitHub Actions, set `ARM_USE_OIDC=true`, `ARM_CLIENT_ID` and `ARM_TENANT_ID` and grant the job `id-token: write`; no client secret is needed.
- Commit `.terraform.lock.hcl` in the repository that deploys this configuration; it records the provider version and checksums that `terraform init` installed. This template repository ignores lock files so that CI tests the newest azurerm 5.x release.
- `*.tfplan` files can hold sensitive values in plain text. The root `.gitignore` excludes them; keep that rule in your repository, and store plans only in short-lived pipeline artifacts.
- `environments/*.tfvars` hold non-secret settings and are committed. Pass secrets as `TF_VAR_<name>` environment variables and mark those variables `sensitive`.
- The `environment` and `managed_by` tags are always applied and override tags with the same keys in `var.tags`.
- When the module lives in another repository, change `source` to a git URL pinned to a tag or commit, for example `git::https://github.com/<org>/<repo>.git//terraform/module?ref=v1.0.0`.

## Validation

```sh
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
tflint
terraform test
```

The tests use `mock_provider` and need neither Azure credentials nor the state backend.
