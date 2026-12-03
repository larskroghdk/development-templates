# Packer Linux image template

Builds a generalized Ubuntu managed image in Azure.

```sh
az login
packer init .
packer build -var subscription_id=<subscription-id> -var resource_group_name=<resource-group> -var image_name=<image-name> .
```

The resource group must exist. Authentication uses the Azure CLI session. Packer creates a temporary SSH key pair for the build VM, so the template holds no credentials.

- Add configuration provisioners before the final `shell` provisioner. It waits for cloud-init to finish first boot, then runs `waagent -deprovision+user`, which removes the build user, SSH host keys and machine-specific state so the image can be reused.
- The final provisioner runs its script directly, so the `-e` in `inline_shebang` stops the build when a command fails and the image is not captured. `cloud-init status --wait` exits with 2 when first boot finished with recoverable errors, such as deprecated configuration keys in the marketplace image; the build accepts that and fails on any other non-zero code.
- `image_offer` selects the Ubuntu release, for example `ubuntu-24_04-lts`; the SKU is `server`.
- To publish to an Azure Compute Gallery instead of a managed image, replace the `managed_image_*` settings with a `shared_image_gallery_destination` block.

## Validation

```sh
packer init .
packer fmt -check .
bash tests/validate.sh
```

`tests/validate.sh` checks that the template validates and that an invalid `subscription_id` is rejected. Only a real build proves the provisioners.
