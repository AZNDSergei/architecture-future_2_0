@startuml

!includeurl https://raw.githubusercontent.com/plantuml-stdlib/C4-PlantUML/master/C4.puml
!includeurl https://raw.githubusercontent.com/plantuml-stdlib/C4-PlantUML/master/C4_Component.puml

Container_Boundary(data,"Data Platform") {
  Component(kafka_broker,"Kafka Brokers","Messaging","Topic-level isolation, DLQ")
  Component(kafka_sr,"Schema Registry","Contracts","Avro/JSON, эволюция схем")
  Component(minio,"MinIO Gateway","S3","Бакеты: raw/bronze, silver, gold, sandbox")
  Component(nessie,"Nessie Catalog","Catalog","Branches/tags, multi-table tx")
  Component(iceberg_tbl,"Iceberg Tables","Table layer","ACID, partitioning, V2 spec")
  Component(airflow,"Airflow Scheduler/Workers","Orchestrator","DAGs: ingest, cdc, quality, publish")
  Component(dq,"Data Quality Suite","Great Expectations/dbt tests","Checks, SLAs, alerts")
  Component(lineage,"DataHub Ingestion","Metadata","Lineage, ownership, glossary")
  Component(ch,"ClickHouse Cluster","OLAP","Материализованные представления, projections")
  Component(sec,"Security/IAM","OPA/Yandex IAM","ABAC, RLS/CLS, token flow")
  Component(gateway,"Lakehouse SQL Gateway","Dremio/Trino","SQL-доступ к Iceberg/CH")
}

Rel(kafka_broker, kafka_sr, "use schemas")
Rel(kafka_broker, airflow, "triggers (KafkaSensors)")
Rel(airflow, minio, "ingest raw → bronze")
Rel(airflow, iceberg_tbl, "upserts/merges (silver/gold)")
Rel(iceberg_tbl, nessie, "commit/branch/tag")
Rel(airflow, dq, "quality checks")
Rel(dq, lineage, "publish test results")
Rel(airflow, lineage, "emit metadata (DAGs, datasets)")
Rel(iceberg_tbl, lineage, "harvest schemas/lineage")
Rel(gateway, iceberg_tbl, "SQL")
Rel(gateway, ch, "SQL (federation)")
Rel(ch, lineage, "harvest schemas")
Rel(minio, lineage, "object scanners")

@enduml
