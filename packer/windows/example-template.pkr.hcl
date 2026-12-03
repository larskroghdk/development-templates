packer {
  required_version = "~> 1.10"
  required_plugins {
    azure = {
      source  = "github.com/hashicorp/azure"
      version = "~> 2.6"
    }
  }
}

source "azure-arm" "windows" {
  use_azure_cli_auth                = true
  subscription_id                   = var.subscription_id
  location                          = var.location
  vm_size                           = var.vm_size
  os_type                           = "Windows"
  image_publisher                   = "MicrosoftWindowsServer"
  image_offer                       = "WindowsServer"
  image_sku                         = var.image_sku
  communicator                      = "winrm"
  winrm_use_ssl                     = true
  winrm_insecure                    = true
  winrm_timeout                     = "15m"
  winrm_username                    = "packer"
  managed_image_name                = var.image_name
  managed_image_resource_group_name = var.resource_group_name
}

build {
  sources = ["source.azure-arm.windows"]
  provisioner "powershell" {
    timeout = "30m"
    inline = [
      "ForEach ($service in 'RdAgent', 'WindowsAzureGuestAgent') {",
      "  While ((Get-Service -Name $service).Status -ne 'Running') { Start-Sleep -Seconds 5 }",
      "}",
      "& \"$env:SystemRoot\\System32\\Sysprep\\Sysprep.exe\" /oobe /generalize /quiet /quit /mode:vm",
      "$setupStatePath = 'HKLM:\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Setup\\State'",
      "$generalized = 'IMAGE_STATE_GENERALIZE_RESEAL_TO_OOBE'",
      "While ((Get-ItemProperty -Path $setupStatePath).ImageState -ne $generalized) {",
      "  Start-Sleep -Seconds 10",
      "}",
    ]
  }
}
