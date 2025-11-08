cloud_id  = "yc-cloud-xxxxxxxxxxxxxxxxxxxx"
folder_id = "b1gxxxxxxxxxxxxxxxxxxx"
zone      = "ru-central1-b"

name          = "b20-stage-vm01"
hostname      = "b20-stage-vm01.internal"

cores         = 4
memory_gb     = 8
core_fraction = 50
preemptible   = false

image_family       = "ubuntu-2204-lts"
boot_disk_size_gb  = 40
boot_disk_type     = "network-ssd"

attach_disk_size_gb = 100
attach_disk_type    = "network-ssd"
attach_disk_mode    = "READ_WRITE"

subnet_id = "e2l-yyyyyyyyyyyyyyyyyyy"   # stage-подсеть
nat       = false

ssh_user        = "ubuntu"
ssh_public_key  = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQ... stage-key"

labels = {
  env   = "stage"
  app   = "b20"
  owner = "data-platform"
}
