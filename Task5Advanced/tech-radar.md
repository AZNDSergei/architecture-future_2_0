# Расширенный технический радар — Будущее 2.0 (горизонт 3 года)

| Категория | Технология / паттерн | Назначение | Статус (Adopt / Trial / Assess / Hold) | Комментарий |
|------------|-----------------------|-------------|---------------------------------------|--------------|
| **Облако** | Yandex Cloud (Compute Cloud, VPC, Managed Kafka, Managed ClickHouse, Object Storage) | Базовая облачная инфраструктура | **Adopt** | Основная платформа развёртывания, сертифицированная под ФЗ-152. |
| **Инфраструктура как код** | Terraform + Jenkins CI/CD | IaC и автоматизация развёртываний | **Adopt** | Унифицированный пайплайн Terraform → S3 state → Yandex Cloud. |
| **Контейнеризация** | Docker Compose / Kubernetes (Yandex Managed K8s) | Изоляция и масштабирование сервисов | **Trial** | Поэтапный переход от Compose к K8s (миграция Data Hub и Airflow). |
| **Интеграции** | Apache Kafka (+ Schema Registry) | Event Bus для доменных событий | **Adopt** | Центр событийной платформы. |
| **Архитектура** | Event-Driven Architecture (EDA) | Асинхронное взаимодействие между доменами | **Adopt** | Слабая связность, DLQ, ретраи, реактивность. |
| **Архитектура** | Data Mesh | Ответственность доменов за витрины и события | **Trial** | Внедряется через роли DPO / Data Engineer / BI. |
| **Хранилище** | MinIO (Object Storage, S3-совместимое) | Data Lake (сырые/обработанные/золотые) | **Adopt** | Полная совместимость с Iceberg и Nessie. |
| **Каталог / версионирование** | Apache Iceberg + Project Nessie | Lakehouse таблицы и каталог | **Adopt** | ACID транзакции, branch-based релизы. |
| **Оркестрация ETL/ELT** | Apache Airflow | Управление DAG-ами, ingest и качество | **Adopt** | Стандартизованные шаблоны DAG и мониторинг. |
| **Каталог данных** | Data Hub | Metadata, lineage, глоссарий | **Adopt** | Централизованное управление метаданными. |
| **Хранилище аналитики** | ClickHouse (Yandex Managed CH) | Витрины gold, оперативная аналитика | **Adopt** | Высокая скорость запросов, TTL, проекции. |
| **Self-service BI** | Dremio / Power BI (через gateway) | Самообслуживание и data products | **Trial** | Тестирование Dremio в облаке, дальше масштабирование. |
| **AI/ML** | Python + FastAPI + Feast + Airflow ML-DAG | Inference/FeatureStore | **Trial** | Отдельный домен AI; интеграция через Kafka. |
| **Мониторинг** | Prometheus + Grafana + Loki | Observability стек | **Adopt** | Метрики, трейсинг, логирование. |
| **Безопасность** | IAM (Yandex Identity) + OPA / ABAC | Разграничение доступа, RLS/CLS | **Adopt** | Интеграция с Data Hub и Dremio. |
| **Регламенты и паттерны** | Bounded Contexts / DDD | Декомпозиция по доменам | **Adopt** | Определены границы и агрегаты в Task4. |
| **Регламенты и паттерны** | Self-Service Data Products | Ответственность доменов за витрины | **Trial** | Формируются SLO, метрики качества. |
| **Интеграции легаси** | Apache Camel (bridge) | Временный мост с DWH | **Hold** | Только на переходном периоде. |
| **Монолит DWH** | MS SQL Server 2008 | Историческое DWH (legacy) | **Hold** | Поэтапный отказ к 36 месяцу. |

