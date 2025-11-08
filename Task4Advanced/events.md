# Каталог доменных событий

Формат контракта (минимальный):
- `eventName` (строка, версия в SR), `eventId` (UUID), `occurredAt` (UTC)
- `aggregateType`, `aggregateId`, `version`
- `payload` (минимальный набор полей), `sourceContext` (строка), `schemaVersion`

> Контракты публикуются в **Schema Registry** (Avro/JSON). Эволюция — backward-compatible.

| Событие | Источник (контекст) | Ключевая семантика | Минимальный payload |
|---|---|---|---|
| PatientRegistered.v1 | EHR | Создан мастер-пациент | patientId, demographicsHash |
| EncounterCreated.v1 | EHR | Создан визит пациента | encounterId, patientId, type, startTs |
| OrderPlaced.v1 | EHR | Создано направление | orderId, encounterId, kind(lab/img) |
| ImagingStudyStored.v1 | Imaging | Исследование сохранено | studyId, patientId, encounterId, storageRef |
| LabResultReady.v1 | Lab | Лаб.результат готов | resultId, orderId, status=Final |
| AiStudyAnalyzed.v1 | AI | Завершён инференс | jobId, studyId, modelId, outputRef, quality |
| CustomerKycApproved.v1 | KYC | KYC подтверждён | customerId, patientId? |
| AccountOpened.v1 | Accounts | Открыт счёт | accountId, customerId, currency |
| TransactionPosted.v1 | Accounts | Проведена транзакция | txId, accountId, amount, direction |
| CreditAgreementCreated.v1 | Loans | Создан кредитный договор | agreementId, customerId, principal, scheduleRef |
| InvoiceIssued.v1 | Billing | Выставлен счёт | invoiceId, subjectRef, amount, dueDate |
| PaymentCompleted.v1 | Payments | Оплата выполнена | paymentId, invoiceId, amount |
| ConsentUpdated.v1 | Consent | Изменено согласие/политика | consentId, subjectId, scope, status |

**Подписчики (примерно):**
- `EncounterCreated` → Billing, DIAG (префетч), BI
- `ImagingStudyStored` → AI Serving, BI
- `AiStudyAnalyzed` → EHR, BI
- `InvoiceIssued` → Payments, Accounts (движения)
- `PaymentCompleted` → Accounts (TransactionPosted), BI
- `ConsentUpdated` → AI Serving, BI, Data Platform (маскирование)

