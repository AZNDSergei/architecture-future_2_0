cloud_id  = "yc-cloud-sdubovic"
folder_id = "b1gsdubovic"
zone      = "ru-central1-c"

name          = "b20-prod-vm01"
hostname      = "b20-prod-vm01.internal"

cores         = 8
memory_gb     = 32
core_fraction = 100
preemptible   = false

image_family       = "ubuntu-2204-lts"
boot_disk_size_gb  = 80
boot_disk_type     = "network-ssd"

attach_disk_size_gb = 500
attach_disk_type    = "network-ssd"
attach_disk_mode    = "READ_WRITE"

subnet_id = "e2l-sdubovic"   # prod-подсеть
nat       = false

ssh_user        = "ubuntu"
ssh_public_key  = "ssh-rsa-prod-key"

labels = {
  env   = "prod"
  app   = "b20"
  owner = "data-platform"
}
