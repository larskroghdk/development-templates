# Ubuntu autoinstall

Unattended Ubuntu Server installation for Packer builds that boot the installer ISO, such as `vsphere-iso` or `hyperv-iso`. Azure builds start from a marketplace image and do not need it; see [../packer/linux](../packer/linux).

The file is a Packer template. Packer fills in `${username}` and `${ssh_public_key}` and serves the result to the installer over HTTP:

```hcl
http_content = {
  "/user-data" = templatefile("${path.root}/user-data.pkrtpl.yaml", {
    username       = var.ssh_username
    ssh_public_key = file(var.ssh_public_key_file)
  })
  "/meta-data" = ""
}

boot_command = [
  "<wait>e<down><down><down><end> autoinstall ds=nocloud-net\\;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/<F10>",
]
```

Point Packer's `ssh_private_key_file` at the matching private key.

- The build user can only sign in with the SSH key: its password is locked and SSH password authentication is off.
- The user has passwordless `sudo` so Packer provisioners can run unattended. cloud-init writes that rule to `/etc/sudoers.d/90-cloud-init-users`; delete the file, or the user, in the last provisioner if the image must not keep it.
- `boot_command` is an example; the keystrokes depend on the Ubuntu release, the firmware (BIOS or UEFI) and the hypervisor console.

## Validation

```sh
python3 tests/test_user_data.py
```

The test fills in `${username}` and `${ssh_public_key}` with Python's `string.Template`, which uses the same `${name}` syntax as Packer and fails on any other placeholder. It runs `cloud-init schema` on the result and checks that the key is installed, the password is locked and SSH password authentication is off. It needs `cloud-init` and PyYAML, which the cloud-init package installs. The schema covers the YAML and that `autoinstall` has a `version`; the installer validates the remaining autoinstall keys at install time, so test a change with a real build.
