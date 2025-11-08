terraform {
  required_version = ">= 1.5.0"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.122.0"
    }
  }
}

# Аутентификация провайдера:
# - через переменные окружения YC_TOKEN и YC_CLOUD_ID/YC_FOLDER_ID
# - или через профиль CLI: export YC_PROFILE=...
provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

module "vm" {
  source = "../../modules/vm"

  name                     = var.name
  hostname                 = var.hostname
  platform_id              = var.platform_id
  zone                     = var.zone

  cores                    = var.cores
  memory_gb                = var.memory_gb
  core_fraction            = var.core_fraction
  preemptible              = var.preemptible

  image_family             = var.image_family
  boot_disk_size_gb        = var.boot_disk_size_gb
  boot_disk_type           = var.boot_disk_type

  attach_disk_size_gb      = var.attach_disk_size_gb
  attach_disk_type         = var.attach_disk_type
  attach_disk_mode         = var.attach_disk_mode
  attach_disk_auto_delete  = var.attach_disk_auto_delete

  subnet_id                = var.subnet_id
  nat                      = var.nat

  ssh_user                 = var.ssh_user
  ssh_public_key           = var.ssh_public_key
  serial_port_enable       = var.serial_port_enable

  labels                   = var.labels
}
