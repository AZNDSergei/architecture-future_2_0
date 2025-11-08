## Параметры модуля

| Параметр | Тип | Описание |
|---|---|---|
| `name` | string | Имя ВМ |
| `hostname` | string | FQDN (опционально) |
| `platform_id` | string | Платформа YC (по умолчанию `standard-v3`) |
| `zone` | string | Зона размещения |
| `cores` | number | Количество vCPU, по умолчанию 1 |
| `memory_gb` | number | RAM, ГБ, по умолчанию 2 |
| `core_fraction` | number | 5/20/50/100, по умолчанию 100 |
| `preemptible` | bool | Прерываемая ВМ |
| `image_family` | string | Семейство образов ОС (default `ubuntu-2004-lts`) |
| `boot_disk_size_gb` | number | Размер загрузочного диска, ГБ |
| `boot_disk_type` | string | Тип загрузочного диска (`network-hdd/ssd`) |
| `attach_disk_size_gb` | number | Размер доп. диска, ГБ |
| `attach_disk_type` | string | Тип доп. диска |
| `attach_disk_mode` | string | `READ_ONLY` / `READ_WRITE` |
| `attach_disk_auto_delete` | bool | Удалять диск при удалении ВМ |
| `subnet_id` | string | ID подсети |
| `nat` | bool | Публичный IP (NAT) |
| `ssh_user` | string | Пользователь для SSH-ключей (default `ubuntu`) |
| `ssh_public_key` | string | Публичный SSH-ключ |
| `serial_port_enable` | bool | Serial console (default `true`) |
| `labels` | map(string) | Метки |

## Выходные значения

- `instance_id`
- `instance_name`
- `boot_disk_id`
- `attached_disk_id`
- `internal_ip`
- `public_ip`
- `fqdn`
- `subnet_id`

## Требования

- Terraform >= 1.13.5
- Провайдер `yandex-cloud/yandex` >= 0.13 # у меня устанавливался v0.169.0
- Аутентификация:
  - `YC_TOKEN` и `YC_CLOUD_ID`/`YC_FOLDER_ID`
  - профиль CLI (`YC_PROFILE`).

## Запуск

Перейдите в нужное окружение, затем:

```bash
cd envs/dev       
terraform init
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

Примечания

- Образ ОС выбирается через image_family (данные yandex_compute_image).
- Дополнительный диск создаётся отдельным ресурсом yandex_compute_disk и подключается как secondary_disk.
