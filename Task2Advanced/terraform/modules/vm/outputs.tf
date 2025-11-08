output "instance_id" {
  value       = yandex_compute_instance.vm.id
  description = "ID созданной ВМ"
}

output "instance_name" {
  value       = yandex_compute_instance.vm.name
  description = "Имя ВМ"
}

output "boot_disk_id" {
  value       = yandex_compute_instance.vm.boot_disk.0.disk_id
  description = "ID загрузочного диска"
}

output "attached_disk_id" {
  value       = yandex_compute_disk.data.id
  description = "ID подключаемого диска"
}

output "internal_ip" {
  value       = yandex_compute_instance.vm.network_interface.0.ip_address
  description = "Внутренний IP"
}

output "public_ip" {
  value       = try(yandex_compute_instance.vm.network_interface.0.nat_ip_address, null)
  description = "Публичный IP (если nat=true)"
}

output "fqdn" {
  value       = yandex_compute_instance.vm.fqdn
  description = "FQDN ВМ"
}

output "subnet_id" {
  value       = yandex_compute_instance.vm.network_interface.0.subnet_id
  description = "ID подсети"
}
