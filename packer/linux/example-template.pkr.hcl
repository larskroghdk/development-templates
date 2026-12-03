packer {
  required_version = "~> 1.10"
  required_plugins {
    azure = {
      source  = "github.com/hashicorp/azure"
      version = "~> 2.6"
    }
  }
}

source "azure-arm" "ubuntu" {
  use_azure_cli_auth                = true
  subscription_id                   = var.subscription_id
  location                          = var.location
  vm_size                           = var.vm_size
  os_type                           = "Linux"
  image_publisher                   = "Canonical"
  image_offer                       = var.image_offer
  image_sku                         = "server"
  managed_image_name                = var.image_name
  managed_image_resource_group_name = var.resource_group_name
}

build {
  sources = ["source.azure-arm.ubuntu"]
  provisioner "shell" {
    execute_command = "chmod +x {{ .Path }}; {{ .Vars }} sudo -E '{{ .Path }}'"
    inline = [
      "cloud-init status --wait || [ $? -eq 2 ]",
      "/usr/sbin/waagent -force -deprovision+user",
      "sync",
    ]
    inline_shebang = "/bin/sh -eux"
  }
}
