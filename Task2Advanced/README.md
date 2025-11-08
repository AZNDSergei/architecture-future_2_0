## Инструменты
- Использовал Jenkins для построение pipeline
- Minio в качестве S3 хранилища

## Пояснения по безопасности:
- Секреты S3 хранятся в Jenkins Credentials, не коммитятся.
- State только в S3/MinIO, -reconfigure исключает локальный state.
- Lockable Resources исключают гонки в одном окружении (при MinIO без DynamoDB).
- План архивируется как артефакт (аудит), apply — только после ручного подтверждения, если APPROVE_APPLY=false.
- terraform init использует -backend-config=.backend/backend.hcl.
- Есть ручной approval перед apply (или флаг APPROVE_APPLY=true).

# Task2Advanced — Terraform + Jenkins + S3 backend (MinIO)

## Сервисы
- Jenkins (CI/CD)
- MinIO (S3-совместимый storage для terraform state)

### Старт локально
```bash
cd Task2Advanced/docker
cp .env.example .env
docker compose up -d
```

## Настройка Jenkins

1. Установите плагины: Pipeline, Credentials, Lockable Resources.
2. В Credentials создайте:
- Secret text: ID S3_ACCESS_KEY — MinIO access key
- Secret text: ID S3_SECRET_KEY — MinIO secret key
3.Создайте pipeline-job из Jenkinsfile.

## Пайплайн
Параметры:
1. ENV — окружение (dev/stage/prod)
2. APPROVE_APPLY — если true, то apply без ручного input
3. S3-параметры — endpoint/region/bucket/prefix

1. Validate - Init (c backend S3) - Plan (артефакты: plan.tfplan, plan.txt) - Approval - Apply.
2. Состояние Terraform хранится в s3://$S3_BUCKET/$S3_PREFIX/$ENV/terraform.tfstate.