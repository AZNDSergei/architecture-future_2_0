terraform {
  required_version = ">= 1.13.5"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.13"
    }
  }
}

# Образ для загрузочного диска — через семейство образов (универсально)
data "yandex_compute_image" "os" {
  family = var.image_family
}

# Дополнительный подключаемый диск (secondary)
resource "yandex_compute_disk" "data" {
  name   = "${var.name}-data"
  type   = var.attach_disk_type
  size   = var.attach_disk_size_gb
  zone   = var.zone
  labels = var.labels
}

resource "yandex_compute_instance" "vm" {
  name        = var.name
  platform_id = var.platform_id
  zone        = var.zone
  hostname    = var.hostname != "" ? var.hostname : null
  labels      = var.labels

  resources {
    cores         = var.cores
    memory        = var.memory_gb
    core_fraction = var.core_fraction
  }

  scheduling_policy {
    preemptible = var.preemptible
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.os.id
      size     = var.boot_disk_size_gb
      type     = var.boot_disk_type
    }
    auto_delete = true
  }

  # Подключаем дополнительный диск
  secondary_disk {
    disk_id     = yandex_compute_disk.data.id
    auto_delete = var.attach_disk_auto_delete
    mode        = var.attach_disk_mode
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.nat
  }

  metadata = {
    ssh-keys           = "${var.ssh_user}:${var.ssh_public_key}"
    serial-port-enable = var.serial_port_enable ? 1 : 0
  }
}
