# Агрегаты, границы и инварианты

## Медицинский контекст (EHR)
- **Patient**: patientId, demographics, contacts.  
  Инварианты: уникальность patientId; неизменяемость ключевых идентификаторов.
- **Encounter**: encounterId, patientId, type, start/end, diagnoses[].  
  Инварианты: принадлежность к Patient; состояния lifecycle (Scheduled-InProgress-Closed).
- **Order**: orderId, encounterId, type (lab/imaging), status.  
  Инварианты: валидные статусы; связь с Encounter.
- **ClinicalNote/Diagnosis**: связаны с Encounter, версионирование.

## Диагностический контекст (Imaging/Lab)
- **ImagingStudy**: studyId, patientId, encounterId, modality, storageRef.  
  Инварианты: ссылочная целостность; неизменяемость «сырых» данных.
- **LabResult**: resultId, orderId, metrics, status.  
  Инварианты: валидные единицы измерений; подписанное состояние «Final».

## AI-контекст
- **ModelVersion**: modelId, version, metrics, registryUri.  
  Инварианты: только forward-promote; аудит следов.
- **InferenceJob**: jobId, studyId/orderId, outputRef, status.  
  Инварианты: идемпотентность по jobId; доступ по Consent.
- **FeatureView**: featureKey, schema, freshness.  
  Инварианты: SLA freshness; backfill правила.

## Клиент/KYC
- **Customer**: customerId, linkage(patientId), kycStatus.  
  Инварианты: KYC statuses (Pending/Approved/Rejected), неизменяемость связей.

## Финтех
- **Account**: accountId, customerId, balance, currency.  
  Инварианты: баланс не уходит в недопустимое состояние; event-sourced движения.
- **Transaction**: txId, accountId, amount, type, status.  
  Инварианты: идемпотентность по txId; двухфазная запись в event log.
- **CreditApplication**: appId, customerId, score, status.  
  Инварианты: валидные статусы; аудит.
- **CreditAgreement**: agreementId, schedule[], status.  
  Инварианты: согласованность графика; неизменяемость подписанного договора.

## Биллинг/Расчёты
- **Invoice**: invoiceId, subject(encounterId/agreementId), amount, dueDate, status.  
  Инварианты: сумма >= 0; конечный автомат по статусам: Issued-Paid/Overdue.

## Compliance/Consent
- **Consent**: consentId, scope, subject(patientId/customerId), status, policyRefs.  
  Инварианты: согласие необходимо для вычислений AI/аналитики; аудит trail.