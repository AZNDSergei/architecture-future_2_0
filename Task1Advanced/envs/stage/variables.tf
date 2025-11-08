# Провайдер/проект
variable "cloud_id" {
  type = string
}

variable "folder_id" {
  type = string
}

variable "zone" {
  type = string
}

# VM / сеть
variable "name" {
  type = string
}

variable "hostname" {
  type    = string
  default = ""
}

variable "platform_id" {
  type    = string
  default = "standard-v3"
}

variable "cores" {
  type = number
}

variable "memory_gb" {
  type = number
}

variable "core_fraction" {
  type    = number
  default = 100
}

variable "preemptible" {
  type    = bool
  default = false
}

variable "image_family" {
  type    = string
  default = "ubuntu-2004-lts"
}

variable "boot_disk_size_gb" {
  type    = number
  default = 20
}

variable "boot_disk_type" {
  type    = string
  default = "network-ssd"
}

variable "attach_disk_size_gb" {
  type = number
}

variable "attach_disk_type" {
  type    = string
  default = "network-ssd"
}

variable "attach_disk_mode" {
  type    = string
  default = "READ_WRITE"
}

variable "attach_disk_auto_delete" {
  type    = bool
  default = true
}

variable "subnet_id" {
  type = string
}

variable "nat" {
  type    = bool
  default = false
}

variable "ssh_user" {
  type    = string
  default = "ubuntu"
}

variable "ssh_public_key" {
  type      = string
  sensitive = true
}

variable "serial_port_enable" {
  type    = bool
  default = true
}

variable "labels" {
  type    = map(string)
  default = {}
}