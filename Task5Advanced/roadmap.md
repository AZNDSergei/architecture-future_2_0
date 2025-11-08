# Стратегический роадмап внедрения Data Mesh (36 мес.)

| Этап | Срок | Цель | Основные результаты | Ключевые роли | Связь с бизнес-целями |
|------|------|------|---------------------|----------------|------------------------|
| **1. Пилот** | 0–6 мес. | Проверить подход Data Mesh на 2 доменах (финансы и пациенты) | • Kafka + Airflow + MinIO + Iceberg в YC<br>• DPO назначены в домены<br>• Каталог Data Hub запущен | Data Product Owner, Data Engineer, BI-аналитик | Сокращение времени от данных до отчёта в 2 раза. |
| **2. Стандартизация и обучение** | 6–12 мес. | Установить паттерны и роли | • RACI по витринам и событиям<br>• Обучение команд по Kafka/Iceberg (10 чел)<br>• Утверждение SLO по витринам | DPO, Data Architect, Data Steward | Повышение качества данных и прозрачности. |
| **3. Масштабирование на домены** | 12–24 мес. | Расширить Data Mesh на AI и диагностику | • Feature Store и ML-витрины<br>• Новые Data Products в портале<br>• Метрики качества и SLA | Data Engineer, MLOps, DPO | Ускорение выхода новых AI-сервисов. |
| **4. Интеграция Self-Service BI** | 18–30 мес. | Дать бизнесу самостоятельный доступ к данным | • Dremio / BI портал<br>• Data Hub глоссарий + линейка KPI | BI-аналитик, DPO, Data Governance | Уменьшение нагрузки на аналитиков на 30 %. |
| **5. Поддержка и оптимизация** | 30–36 мес. | Устойчивое функционирование Data Mesh в масштабе | • FinOps + SLA/SLO контроль<br>• Мониторинг MQ/DAG<br>• Ретроспектива по ROI | FinOps Analyst, Data Ops Engineer | Стабильная платформа, TCO -40 %, NPS +20 пп. |

## Диаграмма (PlantUML)

```plantuml
@startuml
!theme plain
skinparam handwritten false
skinparam rectangle {
  BackgroundColor #f8f8f8
  BorderColor #888
  FontColor #333
}
title Data Mesh Roadmap – Будущее 2.0 (36 мес.)

rectangle "Этап 1:\nПилот\n(0–6 мес.)" as E1
rectangle "Этап 2:\nСтандартизация\n(6–12 мес.)" as E2
rectangle "Этап 3:\nМасштабирование\n(12–24 мес.)" as E3
rectangle "Этап 4:\nSelf-Service BI\n(18–30 мес.)" as E4
rectangle "Этап 5:\nПоддержка\n(30–36 мес.)" as E5

E1 -down-> E2
E2 -down-> E3
E3 -down-> E4
E4 -down-> E5

note right of E1
  • Kafka + Airflow + MinIO в YC
  • Назначены DPO
  • Data Hub каталог
end note

note right of E3
  • Подключены AI / Диагностика
  • Feature Store
  • SLA по витринам
end note

note right of E4
  • Dremio BI-портал
  • Глоссарий KPI
end note

note right of E5
  • FinOps / SLA
  • Непрерывное улучшение
end note
@enduml
```
