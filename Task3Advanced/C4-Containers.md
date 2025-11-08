@startuml
!includeurl https://raw.githubusercontent.com/plantuml-stdlib/C4-PlantUML/master/C4.puml
!includeurl https://raw.githubusercontent.com/plantuml-stdlib/C4-PlantUML/master/C4_Container.puml

' Акторы
Person(patient, "Пациент")
Person(clinician, "Оператор/Врач")
Person(analyst, "Бизнес-аналитик / Data Analyst")
Person(compliance, "Compliance/Безопасность")
Person(partner, "Партнёры (Фарма/Производители)")

System_Boundary(b20,"Платформа Будущее 2.0") {

  Container(api,"API Gateway","Kong/Nginx","Внешние/внутренние API, authn/authz")
  Container_Boundary(dom_med,"Домен: Медицинские данные") {
    Container(med_svc,"Сервисы медицины","Go/Java","EHR, визиты, инвентарь, персонал")
    Container(med_img,"PACS/Imaging API","Python/Go","Хранение/доступ к изображениям")
  }

  Container_Boundary(dom_fin,"Домен: Финтех") {
    Container(fin_svc,"Финтех-сервисы","Go/Java","Счета, платежи, кредиты")
    Container(fin_aml,"AML/KYC","Go/Python","Проверки, скоринг")
  }

  Container_Boundary(ai,"Домен: AI-сервисы") {
    Container(ai_svc,"AI модели","Python","Диагностика, сегментации, NLP")
    Container(ai_feat,"Feature Store","Python","Фичи и артефакты моделей")
  }

  Container_Boundary(data,"Платформа данных") {
    Container(kafka,"Kafka","Event Bus","События доменов, топики")
    Container(sr,"Schema Registry","Confluent SR","Контракты событий/Avro/JSON")
    Container(minio,"MinIO S3","Object Storage","Data Lake")
    Container(nessie,"Nessie","Catalog","Версионирование/branches/tags")
    Container(iceberg,"Apache Iceberg","Table layer","Табличные данные в S3")
    Container(airflow,"Apache Airflow","Orchestrator","ETL/ELT/джобы")
    Container(ch,"ClickHouse","Columnar DB","Оперативная аналитика/витрины")
    Container(datahub,"DataHub","Data Catalog","Линкейдж, глоссарий, владение")
  }

  Container_Boundary(self,"Self-service / BI") {
    Container(portal,"Портал самообслуживания","Dremio/BI","Data Products, SQL, Dashboards")
  }

  Container_Boundary(legacy,"Мосты совместимости (Legacy)") {
    Container(dwh,"SQL Server DWH","SQL Server 2008","Исторический слой/отчёты")
    Container(camel,"Apache Camel","ESB","Синхронные интеграции на миграции")
    Container(powerbi,"Power BI","BI","Временные отчёты поверх DWH")
  }
}

Rel(patient, api, "Мобильное/веб")
Rel(clinician, med_svc, "Рабочее место/клиентский интерфейс")
Rel(analyst, portal, "Self-service аналитика")
Rel(compliance, datahub, "Каталог, lineage, доступ")

Rel(api, fin_svc, "REST/gRPC")
Rel(api, med_svc, "REST/gRPC")
Rel(ai_svc, kafka, "публикует/читает события")
Rel(med_svc, kafka, "публикует события (визиты, диагнозы)")
Rel(fin_svc, kafka, "публикует события (транзакции)")
Rel(kafka, airflow, "триггеры DAG (CDC/ingest)")
Rel(airflow, iceberg, "загрузка/трансформации", "S3 + Iceberg")
Rel(iceberg, nessie, "метаданные/версии")
Rel(iceberg, minio, "данные в S3")
Rel(portal, ch, "SQL/BI")
Rel(portal, iceberg, "SQL/Lakehouse (через движок)")

Rel(datahub, airflow, "интеграция метаданных/DAG")
Rel(datahub, iceberg, "скан/метаданные таблиц")
Rel(datahub, ch, "скан схем/таблиц")

Rel(camel, dwh, "batch/sync")
Rel(camel, kafka, "мост событий", "outbox/CDC")
Rel(dwh, ch, "миграция витрин", "one-way → sunset DWH")

Rel(partner, api, "Интеграции из внешних контуров")

@enduml
