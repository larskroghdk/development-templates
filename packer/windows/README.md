# Packer Windows image template

Builds a generalized Windows Server managed image in Azure.

```sh
az login
packer init .
packer build -var subscription_id=<subscription-id> -var resource_group_name=<resource-group> -var image_name=<image-name> .
```

The resource group must exist. Authentication uses the Azure CLI session; no credentials are stored in the template.

- Add configuration provisioners before the final `powershell` provisioner. That one waits for the Azure agents, then generalizes the VM with Sysprep, as required for a reusable Azure image. Its `timeout` ends the build if an agent never starts or Sysprep never finishes, so a stuck build VM is not left running.
- `winrm_insecure = true` skips WinRM certificate validation. Packer creates a self-signed certificate for the temporary build VM and connects only to that VM, so there is no trusted certificate to validate against. The connection is still encrypted (`winrm_use_ssl = true`).
- To publish to an Azure Compute Gallery instead of a managed image, replace the `managed_image_*` settings with a `shared_image_gallery_destination` block.

## Validation

```sh
packer init .
packer fmt -check .
bash tests/validate.sh
```

`tests/validate.sh` checks that the template validates and that an invalid `subscription_id` is rejected. Only a real build proves the provisioners.
