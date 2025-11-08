@startuml
!includeurl https://raw.githubusercontent.com/plantuml-stdlib/C4-PlantUML/master/C4.puml
!includeurl https://raw.githubusercontent.com/plantuml-stdlib/C4-PlantUML/master/C4_Component.puml

' Внешние общие компоненты (референсы)
Component(kafka,"Kafka","Event Bus","")
Component(iceberg,"Iceberg","Tables","")
Component(ch,"ClickHouse","OLAP","")

Container_Boundary(med,"Домен: Медицина") {
  Component(med_ehr,"EHR Core","Go/Java","Пациенты, визиты, назначения")
  Component(med_ord,"Orders/Lab","Go","Направления, результаты")
  Component(med_pacs,"PACS Adapter","Python","Снимки/метаданные")
  Component(med_outbox,"Outbox/CDC","Debezium/Outbox","Публикация событий в Kafka")
}

Container_Boundary(fin,"Домен: Финтех") {
  Component(fin_acc,"Accounts","Java","Счета/балансы")
  Component(fin_pay,"Payments","Go","Платежи")
  Component(fin_loan,"Loans/Credit","Java","Заявки/скоры")
  Component(fin_outbox,"Outbox/CDC","Debezium/Outbox","События в Kafka")
}

Container_Boundary(ai,"Домен: AI") {
  Component(ai_train,"Training Pipelines","Python/Airflow","Обучение/валидация")
  Component(ai_serv,"Model Serving","Python/FastAPI","Онлайн-инференс")
  Component(ai_feat,"Feature Store","Feast","Фичи (online/offline)")
}

Container_Boundary(portal,"Self-service / BI") {
  Component(ssp,"Data Products Portal","Dremio/Custom","Публикация витрин, DQ статусы")
  Component(bi,"Dashboards","BI","Оперативная аналитика")
}

Container_Boundary(bridge,"Мосты миграции") {
  Component(dwh,"SQL Server DWH","Legacy","Batch отчёты, временно")
  Component(camel,"Apache Camel","Legacy ESB","Синхронные интеграции")
}

Rel(med_outbox, kafka, "publish")
Rel(fin_outbox, kafka, "publish")
Rel(kafka, ssp, "consume curated topics", "для витрин gold")
Rel(kafka, ai_serv, "features/events")
Rel(ai_train, iceberg, "read/write datasets")
Rel(ai_feat, iceberg, "offline store")
Rel(ai_serv, ai_feat, "online features")
Rel(ssp, iceberg, "manage/publish gold")
Rel(ssp, ch, "federated queries")
Rel(camel, dwh, "legacy path")
Rel(camel, kafka, "bridge to events")

@enduml
