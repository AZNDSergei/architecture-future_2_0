variable "name" {
  description = "Имя ВМ (уникально в пределах проекта/зоны)"
  type        = string
}

variable "hostname" {
  description = "Опциональный FQDN хоста"
  type        = string
  default     = ""
}

variable "platform_id" {
  description = "Платформа YC (например, standard-v3)"
  type        = string
  default     = "standard-v3"
}

variable "zone" {
  description = "Зона размещения (ru-central1-a/b/c)"
  type        = string
}

# Ресурсы
variable "cores" {
  description = "Количество vCPU"
  type        = number
  default = 1
}

variable "memory_gb" {
  description = "Объем RAM, ГБ"
  type        = number
  default = 2
}

variable "core_fraction" {
  description = "Доля vCPU (5, 20, 50, 100)"
  type        = number
  default     = 100
}

variable "preemptible" {
  description = "Прерываемая ВМ"
  type        = bool
  default     = false
}

# Диски
variable "image_family" {
  description = "Семейство образов ОС (например, ubuntu-2004-lts)"
  type        = string
  default     = "ubuntu-2004-lts"
}

variable "boot_disk_size_gb" {
  description = "Размер загрузочного диска, ГБ"
  type        = number
  default     = 20
}

variable "boot_disk_type" {
  description = "Тип загрузочного диска (network-hdd / network-ssd / network-ssd-nonreplicated)"
  type        = string
  default     = "network-ssd"
}

variable "attach_disk_size_gb" {
  description = "Размер подключаемого диска, ГБ"
  type        = number
}

variable "attach_disk_type" {
  description = "Тип подключаемого диска"
  type        = string
  default     = "network-ssd"
}

variable "attach_disk_mode" {
  description = "Режим подключения диска (READ_ONLY / READ_WRITE)"
  type        = string
  default     = "READ_WRITE"
}

variable "attach_disk_auto_delete" {
  description = "Удалять ли дополнительный диск вместе с ВМ"
  type        = bool
  default     = true
}

# Сеть
variable "subnet_id" {
  description = "ID подсети для сетевого интерфейса"
  type        = string
}

variable "nat" {
  description = "Выдавать ли публичный IP (NAT)"
  type        = bool
  default     = false
}

# SSH доступ
variable "ssh_user" {
  description = "Пользователь ОС для ssh-keys (например, ubuntu)"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ (строка ~/.ssh/id_rsa.pub)"
  type        = string
  sensitive   = true
}

variable "serial_port_enable" {
  description = "Включить serial console"
  type        = bool
  default     = true
}

# Метки
variable "labels" {
  description = "Произвольные метки ресурса"
  type        = map(string)
  default     = {}
}
