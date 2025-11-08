cloud_id  = "yc-cloud-xxxxxxxxxxxxxxxxxxxx"
folder_id = "b1gxxxxxxxxxxxxxxxxxxx"
zone      = "ru-central1-a"

name          = "b20-dev-vm01"
hostname      = "b20-dev-vm01.internal"
platform_id   = "standard-v3"

cores         = 2
memory_gb     = 4
core_fraction = 20
preemptible   = true

image_family       = "ubuntu-2004-lts"
boot_disk_size_gb  = 20
boot_disk_type     = "network-ssd"

attach_disk_size_gb = 50
attach_disk_type    = "network-hdd"
attach_disk_mode    = "READ_WRITE"

subnet_id = "e2lxxxxxxxxxxxxxxxxxxxx"   # dev-подсеть
nat       = true

ssh_user        = "ubuntu"
ssh_public_key  = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQ... dev-key"

labels = {
  env   = "dev"
  app   = "b20"
  owner = "data-platform"
}
