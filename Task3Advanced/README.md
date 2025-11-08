# Будущее 2.0 — целевая архитектура (3 года), C4 и риски

В этом наборе документов:
- **C4-модель** на уровне контейнеров и компонентов (target-state, горизонт 3 года).
- **Карта рисков** трансформации (архитектурные, организационные, технологические).
- **План управления рисками** с конкретными мерами (технические и управленческие).

## Технологии, принятые в целевом решении

- **Event-driven ядро**: Kafka (+ Schema Registry).
- **Data lakehouse**: MinIO S3 (объектное хранилище) + Apache Iceberg (табличный слой) + Nessie (каталог/версионирование).
- **Оркестрации/ETL/ELT**: Apache Airflow.
- **Data Mesh & каталог**: DataHub (+ бизнес-глоссарий, авто-линкейдж).
- **Аналитическая СУБД**: ClickHouse (оперативная аналитика, витрины).
- **Self-service**: Портал (Dremio/BI + data products).
- **Мосты совместимости** на миграции: SQL Server DWH, Apache Camel (поэтапный вывод из крит. пути).

## Файлы

[Контейнеры C4](C4-Containers.md)
[Контейнеры C4-DataPlatform](C4-Components-DataPlatform.md)
[Контейнеры C4-BusinessDomain](С4-Components-BusinessDomains.md)
[Карта миграции](Migration-map.md)
[Риск регистр](Risk-register.md)
[Риск план](Risk-plan.md)

