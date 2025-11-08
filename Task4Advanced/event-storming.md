# Event Storming (целевой событийный ландшафт)

Ниже — «линейка» ключевых событий и подписчиков. Формально это не классический Event Storming canvas, но последовательность демонстрирует источники/потребители. События — доменные, версионируются, контракты в **Schema Registry**.

```plantuml
@startuml

autonumber
actor Patient
participant "EHR/Episode" as EHR
participant "Imaging/PACS" as PACS
participant "Lab" as LAB
participant "AI Serving" as AIS
participant "Customer/KYC" as KYC
participant "Accounts" as ACC
participant "Payments" as PAY
participant "Loans" as LOAN
participant "Billing" as BILL
participant "Consent" as CONS
participant "Portal/BI" as BI
participant "Kafka (Event Bus)" as BUS

Patient -> EHR: Команда: Зарегистрировать пациента
EHR -> BUS: Событие: PatientRegistered(v1)
BUS -> KYC: Подписка: старт KYC
BUS -> BI: Каталог обновлений/витрины

EHR -> BUS: Событие: EncounterCreated(v1)
BUS -> BILL: Подписка: создать черновик счёта
BUS -> PACS: Подписка: префетч контекст исследования

PACS -> BUS: Событие: ImagingStudyStored(v1)
BUS -> AIS: Подписка: запуск анализа AI
AIS -> BUS: Событие: AiStudyAnalyzed(v1)
BUS -> EHR: Подписка: обновить клиническую запись/заключение
BUS -> BI: Подписка: обновить витрину диагностики

LAB -> BUS: Событие: LabResultReady(v1)
BUS -> EHR: Подписка: приложить результат к визиту
BUS -> BI: Подписка: обновить витрину лаборатории

KYC -> BUS: Событие: CustomerKycApproved(v1)
BUS -> ACC: Подписка: разрешить открывать счета/кредиты

ACC -> BUS: Событие: AccountOpened(v1)
LOAN -> BUS: Событие: CreditAgreementCreated(v1)
BUS -> BILL: Подписка: выставить график платежей
BUS -> BI: Подписка: обновить витрину финансов

BILL -> BUS: Событие: InvoiceIssued(v1)
BUS -> PAY: Подписка: инициировать оплату (pull/push)
PAY -> BUS: Событие: PaymentCompleted(v1)
BUS -> ACC: Подписка: провести транзакцию (TransactionPosted)
ACC -> BUS: Событие: TransactionPosted(v1)
BUS -> BI: Подписка: обновить витрину платежей

CONS -> BUS: Событие: ConsentUpdated(v1)
BUS -> AIS: Подписка: применить политики доступа
BUS -> BI: Подписка: применить маскирование/фильтры

@enduml
