• Introduction of Context Data Version

• Introduction of new Reporting API for

• Storage of Security Events remove draft

status and add description

transmission of QSEvs

• New Type Definition IdsM ExternalSecurityEventIdType

• Added SWS\_IdsM\_01034

• Use BswM transistion to start/stop

• Introduce Severity of Security Events

• Introduction of Qualified Event Buffer

• New Security Event no Qualified Event

• Security Events - Added additional

Security Events

Buffer available

context data

5

1 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Detection System Manager

**Document Title** Specification of Intrusion

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 977

Manager

• Added subcontainers for Timestamp and

• Additional Internal Security Events signals communication error

• clarification of Internal Security Event

• Replaced handdrawn sequence charts

4

2 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Signature

by generated

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

Manager

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Manager

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-16-0) 17

4 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[7.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Module Handling](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Initialization](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Timing Related Functionality](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [7.3 Reception and Buffering of Events](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Reception of Events](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1.1 Smart Sensors](#page-19-3) . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Security Event Definition](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.3.3 Buffers](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.4 Context Data Modifier](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [7.4 IdsM Internal SEvs](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5 Qualification of SEvs](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6 Filter Chain](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.1 Blocker Filters](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.6.1.1 Reporting Mode Filter](#page-33-1) . . . . . . . . . . . . . . . . . 34 [7.6.1.2 Block State Filter](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [7.6.2 Sampling Filters](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36

[3.1 Related Specification](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Input Documents & Related Standards and Norms](#page-10-2) . . . . . . . . . . . 11

[4.1 Assumptions](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to Car Domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Interfaces to Modules](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Sensor Modules](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Error Handling Modules](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [5.1.3 Diagnostic Access](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.4 Persistence of Reporting Level](#page-13-2) . . . . . . . . . . . . . . . . . 14 [5.1.5 IdsR Sink](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.6 Dem / Sem Sink](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.7 BSW Scheduler](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 File Structure](#page-13-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2.1 Code File Structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2.2 Header File Structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

Manager

[7.6.2.1 Forward Every Nth](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [7.6.3 Aggregation Filters](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.6.3.1 Event Aggregation Filter](#page-36-1) . . . . . . . . . . . . . . . . 37 [7.6.3.2 Event Threshold Filter](#page-38-0) . . . . . . . . . . . . . . . . . 39 [7.6.4 Rate Limitation Filters](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [7.6.4.1 Event Rate Limitation](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [7.6.4.2 Traffic Limitation](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

[7.7 Timestamp](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.8 Reporting and Persistence of SEVs](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.8.1 Structure Of QSEVs](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . 46 [7.8.2 Propagation of QSEvs: IdsR Sink](#page-46-0) . . . . . . . . . . . . . . . 47 [7.8.2.1 Authenticity of QSEvs: Signature](#page-47-0) . . . . . . . . . . . 48 [7.8.2.2 IDS Service Interface Options](#page-48-0) . . . . . . . . . . . . . 49 [7.8.2.3 Transmission Protocols](#page-49-0) . . . . . . . . . . . . . . . . . 50 [7.8.3 Storage of Events: Dem / Sem Sink](#page-50-0) . . . . . . . . . . . . . . 51 [7.9 Persistence in NvM of Configuration](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [7.10 Diagnostics for SEvs](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.10.1 Reconfiguration of SEvs](#page-53-1) . . . . . . . . . . . . . . . . . . . . . 54 [7.10.2 Reading of SEvs Reporting Mode](#page-54-0) . . . . . . . . . . . . . . . 55 [7.11 Error Classification](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.11.1 Development Errors](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . 55 [7.11.2 Runtime Errors](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.11.3 Production Errors](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.11.4 Extended Production Errors](#page-55-2) . . . . . . . . . . . . . . . . . . . 56 [7.12 Error Detection and Notification](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . 56 [7.12.1 Api Parameter Checking](#page-55-4) . . . . . . . . . . . . . . . . . . . . 56

[8 API specification](#page-59-0) 60

5 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[8.1 Imported Types](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2 Type Definitions](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2.1 IdsM\\_ConfigType](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2.2 IdsM\\_SecurityEventIdType](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [8.2.3 IdsM\\_Filters\\_BlockStateType](#page-60-1) . . . . . . . . . . . . . . . . . . 61 [8.2.4 IdsM\\_Filters\\_ReportingModeType](#page-61-0) . . . . . . . . . . . . . . . 62 [8.2.5 IdsM\\_TimestampType](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . 62 [8.2.6 IdsM\\_TimestampDataType](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [8.2.7 IdsM\\_ExternalSecurityEventIdType](#page-62-1) . . . . . . . . . . . . . . 63 [8.2.8 IdsM\\_SetTransmissionStateType](#page-62-2) . . . . . . . . . . . . . . . . 63 [8.3 Function Definitions](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.1 IdsM\\_Init](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.2 IdsM\\_GetVersionInfo](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.3 IdsM\\_CopyTxData](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.4 IdsM\\_ReportSecurityEvent](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [8.3.5 IdsM\\_SetSecurityEvent](#page-65-1) . . . . . . . . . . . . . . . . . . . . . 66 [8.3.6 IdsM\\_SetSecurityEventWithContextData](#page-66-0) . . . . . . . . . . . 67 [8.3.7 IdsM\\_SetSecurityEventWithCount](#page-67-0) . . . . . . . . . . . . . . . 68

Manager

[8.3.8 IdsM\\_SetSecurityEventWithCountContextData](#page-67-1) . . . . . . . . 68 [8.3.9 IdsM\\_SetSecurityEventWithTimestampCount](#page-68-0) . . . . . . . . . 69 [8.3.10 IdsM\\_SetSecurityEventWithTimestampCountContextData](#page-69-0) . . 70 [8.3.11 IdsMContextDataModifierCallout\\_Name](#page-70-0) . . . . . . . . . . . . 71 [8.4 Callback Notifications](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.4.1 IdsM\\_BswM\\_StateChanged](#page-71-0) . . . . . . . . . . . . . . . . . . 72 [8.4.2 IdsM\\_TpTxConfirmation](#page-71-1) . . . . . . . . . . . . . . . . . . . . . 72 [8.4.3 IdsM\\_TxConfirmation](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [8.4.4 IdsM\\_Dcm\\_GetReportingMode\\_RequestResults](#page-72-1) . . . . . . . 73 [8.4.5 IdsM\\_Dcm\\_GetReportingMode\\_Start](#page-73-0) . . . . . . . . . . . . . 74 [8.4.6 IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-74-0) . . . . . . . . . . . . . 75 [8.4.7 IdsM\\_DemReadQSEv](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [8.4.8 IdsM\\_CsmNotification](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . 77 [8.4.9 IdsM\\_SetTransmissionState](#page-76-1) . . . . . . . . . . . . . . . . . . 77 [8.5 Scheduled Functions](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5.1 IdsM\\_MainFunction](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . 78 [8.6 Expected Interfaces](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.6.1 Mandatory Interfaces](#page-77-3) . . . . . . . . . . . . . . . . . . . . . . 78 [8.6.2 Optional Interfaces](#page-77-4) . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.7 Service Interfaces](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.7.1 Client-Server Interfaces](#page-78-1) . . . . . . . . . . . . . . . . . . . . . 79 [8.7.1.1 IdsM\\_IdsMService](#page-78-2) . . . . . . . . . . . . . . . . . . . 79 [8.7.1.2 IdsM\\_IdsMService\(EventName\)](#page-79-0) . . . . . . . . . . . . 80 [8.7.1.3 IdsM\\_SmartSensorService](#page-84-0) . . . . . . . . . . . . . . 85 [8.7.1.4 IdsM\\_CustomTimestamp](#page-86-0) . . . . . . . . . . . . . . . 87 [8.7.1.5 IdsM\\_RequestCustomTimestamp](#page-87-0) . . . . . . . . . . . 88 [8.7.2 Implementation Data Types](#page-87-1) . . . . . . . . . . . . . . . . . . . 88 [8.7.3 IdsM\\_ContextDataType](#page-87-2) . . . . . . . . . . . . . . . . . . . . . 88 [8.7.4 IdsM\\_ContextDataPointerType](#page-88-0) . . . . . . . . . . . . . . . . . 89 [8.7.5 IdsM\\_TimestampPointerType](#page-88-1) . . . . . . . . . . . . . . . . . . 89 [8.7.6 Ports](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.7.6.1 Port IdsM\\_IdsMService](#page-89-1) . . . . . . . . . . . . . . . . 90 [8.7.6.2 Port IdsM\\_IdsMSmartSensorService](#page-89-2) . . . . . . . . . 90 [8.7.6.3 Port IdsM\\_CustomTimestamp](#page-90-0) . . . . . . . . . . . . . 91 [8.7.6.4 Port IdsM\\_RequestCustomTimestamp](#page-90-1) . . . . . . . . 91

[9 Sequence diagrams](#page-91-0) 92

[10 Configuration specification](#page-94-0) 95

6 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[9.1 Sequence diagram for storage of qualified security events in Dem](#page-91-1) . . . 92 [9.2 Timestamp Sequence Diagrams](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . 93

[10.1 Containers and configuration parameters](#page-94-1) . . . . . . . . . . . . . . . . . 95 [10.1.1 IdsM](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.1.2 IdsMGeneral](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.1.3 IdsMGlobalRateLimitationFilter](#page-102-0) . . . . . . . . . . . . . . . . . 103 [10.1.4 IdsMSecurityEventRefs](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [10.1.5 IdsMFilterEventRateLimitation](#page-107-0) . . . . . . . . . . . . . . . . . 108

Manager

[10.1.6 IdsMFilterTrafficLimitation](#page-108-0) . . . . . . . . . . . . . . . . . . . . 109 [10.1.7 IdsMTimestamp](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.1.8 IdsMSignature](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.1.9 IdsMConfiguration](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.1.10 IdsMFilterChain](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.1.11 IdsMBlockStateFilter](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . 119 [10.1.12 IdsMForwardEveryNthFilter](#page-119-0) . . . . . . . . . . . . . . . . . . . 120 [10.1.13 IdsMEventAggregationFilter](#page-120-0) . . . . . . . . . . . . . . . . . . . 121 [10.1.14 IdsMEventThresholdFilter](#page-122-0) . . . . . . . . . . . . . . . . . . . . 123 [10.1.15 IdsMPdus](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.1.16 IdsMIfTxPdu](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [10.1.17 IdsMEventTpTxPdu](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . 128 [10.1.18 IdsMBufferConfiguration](#page-128-0) . . . . . . . . . . . . . . . . . . . . 129 [10.1.19 IdsMContextDataBuffer](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [10.1.20 IdsMEventBuffers](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . 133 [10.1.21 IdsMQualifiedEventBuffers](#page-133-0) . . . . . . . . . . . . . . . . . . . 134 [10.1.22 IdsMEvent](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.1.23 IdsMReportingModeFilter](#page-141-0) . . . . . . . . . . . . . . . . . . . . 142 [10.1.24 IdsMServiceInterfaceOptions](#page-141-1) . . . . . . . . . . . . . . . . . . 142 [10.1.25 IdsMContextDataModifierOptions](#page-143-0) . . . . . . . . . . . . . . . 144 [10.1.26 IdsMBlockState](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . 145 [10.1.27 IdsMContextDataModification](#page-145-0) . . . . . . . . . . . . . . . . . . 146 [10.1.28 IdsMContextDataModifierCallout](#page-148-0) . . . . . . . . . . . . . . . . 149 [10.2 Configuration Constraints](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.3 Published Information](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 151

[A Change history of AUTOSAR traceable items](#page-151-0) 152

7 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[lease R24-11](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [A.1.1 Added Specification Items in R24-11](#page-151-2) . . . . . . . . . . . . . . 152 [A.1.2 Changed Specification Items in R24-11](#page-152-0) . . . . . . . . . . . . 153 [A.1.3 Deleted Specification Items in R24-11](#page-154-0) . . . . . . . . . . . . . 155 [A.1.4 Added Constraints in R24-11](#page-154-1) . . . . . . . . . . . . . . . . . . 155 [A.1.5 Changed Constraints in R24-11](#page-155-0) . . . . . . . . . . . . . . . . 156 [A.1.6 Deleted Constraints in R24-11](#page-155-1) . . . . . . . . . . . . . . . . . 156

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-151-1)

Manager

<span id="page-7-0"></span>**1 Introduction and functional overview**

The [IdsM](#page-8-2) is part of the AUTOSAR Intrusion Detection System (**[IDS](#page-8-3)**).

AUTOSAR is available in the [IDS](#page-8-3) requirement specification [\[1\]](#page-10-3).

**[IdsM](#page-8-2)**).

([SW-C](#page-8-6)).

warding.

in the backend.

performed at the backend.

This specification describes the functionality, [API](#page-8-1), and the configuration for the AUTOSAR Basic Software module **[Intrusion Detection System Manager](#page-9-0)** [\(](#page-8-2)

An overview and description of the elements of a distributed IDS according to

The software component [IdsM](#page-8-2) provides a standardized interface for receiving notifications of on-board security events [SEv](#page-8-4). The [SEv](#page-8-4)s can be reported by security sensors implemented in Basic Software Modules ([BSW](#page-8-5)) and application Software Components

Additionally, the [SEv](#page-8-4)s can be reported with optional [context data](#page-8-7) such as event type and suspicious data, which can be useful information for the security forensic

Besides collecting, the [IdsM](#page-8-2) has the capability of qualifying [SEv](#page-8-4)s according to configurable rules. The [IdsM](#page-8-2) filters and transforms reported [SEv](#page-8-4)s to qualified on-board security events (**[QSEv](#page-8-8)**). The [QSEv](#page-8-8) are further handled by the [IdsM](#page-8-2) for storage or for-

Depending on the overall security concept, [QSEv](#page-8-8) can be persisted locally on the [ECU](#page-8-9) via Security Event Memory (**[Sem](#page-8-10)**), propagated towards configured sinks, or both. The available sinks are the Diagnostic Event Manager (**[Dem](#page-8-11)**) module and the [IDS](#page-8-3) Reporter Module (**[IdsR](#page-8-12)**), which might pass the [QSEv](#page-8-8) data to a security operation center (**[SOC](#page-8-13)**)

8 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Manager

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-8-5"></span>BSW Basic Software

<span id="page-8-1"></span>API Application Programming Interface

<span id="page-8-30"></span><span id="page-8-16"></span><span id="page-8-11"></span>Dcm Diagnostic Communication Manager Dem Diagnostic Event Manager module Dem event Diagnostic Event Manager event

<span id="page-8-31"></span><span id="page-8-2"></span>IdsM Intrusion Detection System Manager IdsMAdditionalParameterOption This Option is OBSOLETE from R24-11 on IdsR Intrusion Detection System Reporter

<span id="page-8-27"></span>NVRAM Non-volatile random access memory OEM Original Equipment Manufacturer

<span id="page-8-29"></span><span id="page-8-13"></span>StbM Synchronized Time-Base Manager

the SEvs.

<span id="page-8-25"></span>Event Buffer Buffer to temporarily store the reported SEv IDS.

coming SEv.

<span id="page-8-26"></span>Context Data Buffer Buffer with variable sizes to fit to the needs of the context data of

<span id="page-8-7"></span>Context Data Relevant information to a SEv. It is optional data that provides a

<span id="page-8-22"></span>Filter A modifier of the security events which can drop or alter an in-

9 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

broader understanding of the security event (e.g. the corrupted data ). The content and encoding of the context data is externally

defined by the sensor and unknown to the IdsM module.

<span id="page-8-15"></span>BswM Basic Software Mode Manager

<span id="page-8-21"></span><span id="page-8-14"></span>CDD Complex Device Driver Classic Platform AUTOSAR Classic Platform Csm Crypto Service Manager

<span id="page-8-35"></span><span id="page-8-17"></span><span id="page-8-9"></span>DET Default Error Tracer ECU Electronic Control Unit ECUC ECU configuration

<span id="page-8-18"></span>MCU Microcontroller Unit NvM Non-volatile memory

<span id="page-8-32"></span>PDU Protocol Data Unit PDU ID PDU Identifier PduR PDU Router

<span id="page-8-20"></span><span id="page-8-19"></span><span id="page-8-8"></span>QSEv Qualified Security Event RTE Runtime Environment SecXT Security Extract

<span id="page-8-23"></span><span id="page-8-10"></span><span id="page-8-4"></span>Sem Security Event Memory SEv On-board Security Event SOC Security Operation Center

<span id="page-8-34"></span><span id="page-8-6"></span>SW-C Software Component TP Transport Protocol

**Terms: Description:**

<span id="page-8-3"></span>IDS Intrusion Detection System

<span id="page-8-28"></span><span id="page-8-24"></span>ID Identifier

<span id="page-8-33"></span><span id="page-8-12"></span>IF Interface

[\[2\]](#page-10-4).

The glossary below includes acronyms and abbreviations relevant to the Intrusion Detection System Manager module that are not included in the AUTOSAR\_TR\_Glossary

Manager

The states are used to suspend the collection of security events.

The Intrusion Detection System Manager handles security events

Number of qualified event buffers for qualified security events.

which are reported by BSW or SW-C to the IdsM. They are structured data originating from a sensor which serve as fundamental input and output data format for filters. These reported events to the IdsM that are indicative of an ongoing attack or are somehow suited to assess the security state of the vehicle. This means that events can occur during the normal operation without any

ID. Instances of security event types are called security events

can be a BSW Module, a proprietary CDD or an SW-C Applica-

by a sensor or the IdsM to be able to bring security events into

capable to deliver additional data to the QSEv, e.g. timestamp,

by a sensor or the IdsM to be able to bring security events into

used to further propagate the QSEvs to the SOC.

**Terms: Description:**

<span id="page-9-0"></span>Intrusion Detection System

<span id="page-9-8"></span>IdsM Number Of Qualified Event

Manager

Buffers

<span id="page-9-6"></span>Filter Chain One configured sequence of filters.

IdsM Qualified Event Buffers Buffer to store the qualified security Events.

<span id="page-9-12"></span>NULL Pointer Pointer to invalid memory address or object.

ongoing attack.

tion.

IdsM block state State reported by the BswM via IdsM\_BswM\_StateChanged.

reported by security sensors. IdsR The IdsR is an OEM specific adaptive application that can be

<span id="page-9-7"></span><span id="page-9-1"></span>Qualified Security Event (QSEv) Events that have passed their corresponding filter chain and are sent to the configured sink. Security Event (SEv) On-board Security Events are instances of security event types

<span id="page-9-5"></span>Security Event Type A security event type can be identified by its security event type

Sem Security event memory is a Dem Module user defined memory

<span id="page-9-2"></span>Sensor Reporting identity that informs the IdsM module about SEvs. It

<span id="page-9-11"></span>Signature Relevant information to a SEv. It is optional data that is provided

<span id="page-9-13"></span>Sink Destination of a QSEv. Depending on the configuration the QSEv

<span id="page-9-3"></span>Timestamp Relevant information to a SEv. It is optional data that is provided

10 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-9-10"></span>the order of occurence. Timestamp Provider Service or SW-Component which provides a TimeStamp. e.g. in

can be persisted, propagated or both.

<span id="page-9-4"></span>the order of occurence. Smart Sensor Reporting identity that informs the IdsM module about SEvs. It is

counter value.

CP Stbm.

and share the same security event type ID.

which is separated from the Dem's primary memory.

<span id="page-9-9"></span>IDS Message Message which is send by the IdsM with the IDS protocol.

Manager

<span id="page-10-0"></span>**3 Related documentation**

also valid for the Intrusion Detection Manager.

quired specification for the Intrusion Detection Manager.

protocol for the transmission of security events.

<span id="page-10-3"></span>[1] Requirements on Intrusion Detection System

AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

<span id="page-10-5"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_FO\_MOD\_GeneralDefinitions

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-10-9"></span>[7] General Requirements on Basic Software Modules

<span id="page-10-6"></span>[4] Specification of Intrusion Detection System Protocol AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

<span id="page-10-7"></span>[5] Standardized M1 Models used for the Definition of AUTOSAR

11 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-10-2"></span>**3.2 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-10-5), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

This document is part of the AUTOSAR IDS specification and covers aspects specific to [Classic Platform](#page-8-14) only. For other aspects of the IDS specification, please refer

• **AUTOSAR\_RS\_Intrusion Detection System [\[1\]](#page-10-3):** Specifies IDS system require-

• **AUTOSAR\_PRS\_IntrusionDetectionSystem [\[4\]](#page-10-6):** Specifies the communication

• **AUTOSAR\_MOD\_GeneralDefinitions [\[5\]](#page-10-7):** Standardized Security Events re-

• **AUTOSAR\_TPS\_SecurityExtractTemplate [\[6\]](#page-10-8):** Specifies the Security Extract.

<span id="page-10-1"></span>**3.1 Related Specification**

to the following documents:

ported by AUTOSAR BSW

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-8"></span>[6] Security Extract Template

AUTOSAR\_CP\_SWS\_BSWGeneral

ments.

<span id="page-10-4"></span>[2] Glossary

Manager

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-1"></span>**4.1 Assumptions**

happening.

may contain the same data.

<span id="page-11-2"></span>**4.2 Applicability to Car Domains**

**[SWS\_IdsM\_CONSTR\_00001]** dThe [Intrusion Detection System Manager](#page-9-0) has no knowledge of the meaning of the [context data](#page-8-7) reported within a [SEv](#page-8-4); thus, it can not determine independently if a system has being compromised or not. Identification and threat response is realized outside of the scope of [IdsM](#page-8-2), e.g., in a [SOC](#page-8-13).c

The following assumptions have been made in the design of the IdsM concept:

• **Precision of timestamps:** The timestamps of events received by the backend may be inaccurate to some degree. However, it shall be possible in most cases to extract the order of events from the events received by the backend. In some cases, this might not be possible, e.g., because of events occurring in parallel on

• **Uniqueness of QSEv:** Events do not need to be uniquely identifiable. Two events

• **Dropping of events:** It is acceptable that [SEv](#page-8-4)s are dropped depending on their

• **Semantics of events:** Security-related events are indicative of a potential ongoing attack or are somehow suited to assess the security state of the vehicle. Meaning that events can occur during the normal operation without any attack

The AUTOSAR Intrusion Detection System Manager is generic and provides flexible configuration. It is independent of the underlying communication system and can be applied to any automotive domain under limitations and assumptions provided above.

12 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

different ECUs or because of inherent tolerances in time synchronization.

reporting frequency and criticality, e.g., a general overload of the system.

Manager

*«EmbeddedInterface»* General Internal Submodules and APIs

*«EmbeddedInterface»* Sensor\_Interface

Obsolete

Dcm Sensor BswM

use use use

Replacement

IdsM\_SetSecurityEvent() IdsM\_SetSecurityEventWithContextData() IdsM\_SetSecurityEventWithCount() IdsM\_SetSecurityEventWithCountContextData() IdsM\_SetSecurityEventWithTimestampCount() IdsM\_SetSecurityEventWithTimestampCountContextData()

IdsM\_ReportSecurityEvent()

<span id="page-12-0"></span>**5 Dependencies to other modules**

**IdsM**

use

use use

use

use

use

additional information depending on the configuration.

• Notification of a [SEv](#page-8-4) with [context data](#page-8-7)

• Notification of a [SEv](#page-8-4) with a counter

Rte Rte\_Call\_CustomTimestamp\_Get() Obsolete Rte\_Call\_RequestCustomTimestamp\_Get() Replacement

Det Det\_ReportError()

PduR PduR\_IdsMTransmit()

Appl <IdsMContextDataModifierCallout\_Name>()

The AUTOSAR **[Intrusion Detection System Manager](#page-9-0)** includes header files of the modules [BswM](#page-8-15), [Dcm](#page-8-16), [DET](#page-8-17), [Dem](#page-8-11), [NvM](#page-8-18), [PduR](#page-8-19), and the [RTE](#page-8-20). Furthermore, it provides generic interfaces to Basic Software Modules and Software Components *(Sensors)* for

Figure [5.1](#page-12-3) shows the interfaces provided to and required from other modules in the

*«EmbeddedInterface»* Dcm\_Interface IdsM\_Dcm\_GetReportingMode\_Start() IdsM\_Dcm\_GetReportingMode\_RequestResults() IdsM\_Dcm\_SetReportingMode\_Start()

> *«EmbeddedInterface»* PduR\_Interface IdsM\_TxConfirmation() IdsM\_CopyTxData() IdsM\_TpTxConfirmation()

use

**Figure 5.1: IdsM's interfaces to other modules**

The [IdsM](#page-8-2) provides generic [IdsM](#page-8-2) interfaces that notify Security Events ([SEv](#page-8-4)s) with

**Smart Sensor API** Used by software components in cases in which it is necessary to transmit an event count and a timestamp. These additional parameters are already

13 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

calculated by a smart sensor. They are located either in a SW-C or a Cdd.

**Standard API** Used by the Basic Software Modules and by Software Components.

<span id="page-12-3"></span>*«EmbeddedInterface»* Dem\_Interface IdsM\_DemReadQSEv()

<span id="page-12-1"></span>**5.1 Interfaces to Modules**

StbM StbM\_GetCurrentTime()

reporting their [SEv](#page-8-4)s.

AUTOSAR [BSW](#page-8-5).

Dem Dem\_SetEventStatus()

<span id="page-12-2"></span>**5.1.1 Sensor Modules**

• Notification of a [SEv](#page-8-4)

Manager

*«EmbeddedInterface»* BswM\_Interface IdsM\_BswM\_StateChanged() IdsM\_SetTransmissionState()

*«EmbeddedInterface»* NvM\_Interface IdsM\_NvMRamBlockData IdsM\_NvMRomBlockData

NvM NvM\_WriteBlock() NvM\_GetErrorStatus()

Csm Csm\_SignatureGenerate()

*«EmbeddedInterface»* Csm\_Interface IdsM\_CsmNotification()

use

use

• Notification of a [SEv](#page-8-4) with a counter and [context data](#page-8-7)

• Notification of a [SEv](#page-8-4) with a timestamp, a counter and [context data](#page-8-7)

The [Dcm](#page-8-16) module is able to modify the configuration of the events' reporting level.

The [NvM](#page-8-18) module persists the configuration values of the events' reporting level.

The [PduR](#page-8-19) is used in case the events are configured to be sent to the [IdsR](#page-8-12) sink; The

The [Dem](#page-8-11) module is used in case the events are configured to be logged in the [Dem](#page-8-11) /

The [IdsM](#page-8-2) needs cyclic invocation of its main scheduling function in order to evaluate

14 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

• Notification of a [SEv](#page-8-4) with a timestamp and a counter

[IdsM](#page-8-2) reports development errors to the Default Error Tracer.

<span id="page-13-0"></span>**5.1.2 Error Handling Modules**

<span id="page-13-1"></span>**5.1.3 Diagnostic Access**

<span id="page-13-3"></span>**5.1.5 IdsR Sink**

<span id="page-13-4"></span>**5.1.6 Dem / Sem Sink**

<span id="page-13-5"></span>**5.1.7 BSW Scheduler**

<span id="page-13-6"></span>**5.2 File Structure**

and handle the reported [SEv](#page-8-4)s.

This section explains the file structure of the [IdsM](#page-8-2).

[Sem](#page-8-10) sink.

<span id="page-13-2"></span>**5.1.4 Persistence of Reporting Level**

sending of the events is bus independent.

Manager

For details, refer to the section 5.1.6 "Code file structure" in [\[3,](#page-10-5) SWS BSW General].

Besides the files defined in section 5.1.7 "Header file structure" in [\[3,](#page-10-5) SWS BSW General], the Intrusion Detection System Manager module needs to include the files de-

**[SWS\_IdsM\_00101]** dThe [IdsM](#page-8-2) module shall include the header file Det.h if the pa-

**[SWS\_IdsM\_00102]** dThe [IdsM](#page-8-2) module shall include the header file Dem.h if the pa-

**[SWS\_IdsM\_00103]** dThe [IdsM](#page-8-2) module shall include the header file Dcm.h if the pa-

**[SWS\_IdsM\_00104]** dThe [IdsM](#page-8-2) module shall include the header file NvM.h if the pa-

**[SWS\_IdsM\_00105]** dThe [IdsM](#page-8-2) module shall include the header file PduR.h if the

15 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-14-0"></span>**5.2.1 Code File Structure**

<span id="page-14-1"></span>**5.2.2 Header File Structure**

rameter [IdsMDevErrorDetect](#page-96-0) is enabled.c

rameter [IdsMDiagnosticSupport](#page-97-0) is enabled.c

rameter [IdsMNvmBlockDescriptor](#page-100-0) is configured.c

rameter [IdsMSinkDem](#page-138-0) is enabled.c

parameter [IdsMSinkIdsR](#page-138-1) is enabled.c

fined below.

Manager

[\[SWS\\_IdsM\\_00752\]](#page-26-2) [\[SWS\\_IdsM\\_00753\]](#page-26-3)

[\[SWS\\_IdsM\\_01001\]](#page-31-1) [\[SWS\\_IdsM\\_01003\]](#page-31-2) [\[SWS\\_IdsM\\_01004\]](#page-32-0) [\[SWS\\_IdsM\\_01005\]](#page-32-1)

[\[SWS\\_IdsM\\_00805\]](#page-29-1) [\[SWS\\_IdsM\\_01012\]](#page-33-2)

[\[SWS\\_IdsM\\_01044\]](#page-37-0) [\[SWS\\_IdsM\\_01045\]](#page-37-1) [\[SWS\\_IdsM\\_01046\]](#page-37-2) [\[SWS\\_IdsM\\_01047\]](#page-37-3) [\[SWS\\_IdsM\\_01048\]](#page-37-4) [\[SWS\\_IdsM\\_01049\]](#page-37-5)

[\[SWS\\_IdsM\\_01603\]](#page-51-0) [\[SWS\\_IdsM\\_01604\]](#page-51-1) [\[SWS\\_IdsM\\_01605\]](#page-51-2) [\[SWS\\_IdsM\\_01606\]](#page-51-3)

[\[SWS\\_IdsM\\_01109\]](#page-44-0) [\[SWS\\_IdsM\\_01110\]](#page-44-1)

[\[SWS\\_IdsM\\_01013\]](#page-34-1)

[\[SWS\\_IdsM\\_01607\]](#page-51-4)

[\[SWS\\_IdsM\\_01112\]](#page-43-2)

[\[SWS\\_IdsM\\_01203\]](#page-46-1)

[\[SWS\\_IdsM\\_01091\]](#page-41-2)

[\[SWS\\_IdsM\\_01002\]](#page-31-3)

<span id="page-15-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-15-5"></span>**[RS\_Ids\_00301]** Provide multiple filter chains [\[SWS\\_IdsM\\_01001\]](#page-31-1)

<span id="page-15-7"></span>**[RS\_Ids\_00320]** Support machine state filter [\[SWS\\_IdsM\\_01023\]](#page-35-2)

<span id="page-15-12"></span>**[RS\_Ids\_00502]** Event Timestamps [\[SWS\\_IdsM\\_01106\]](#page-42-0)

<span id="page-15-15"></span>**[RS\_Ids\_00505]** Authenticity of QSEvs [\[SWS\\_IdsM\\_01204\]](#page-47-1)

<span id="page-15-2"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_IdsM\\_91015\]](#page-28-1)

Security Event Type and IdsM

<span id="page-15-4"></span>**[RS\_Ids\_00300]** Provide configurable filter chains for qualifying SEv

instance

<span id="page-15-3"></span>**[RS\_Ids\_00310]** Configure reporting mode per

<span id="page-15-14"></span>**[RS\_Ids\_00510]** The IdsM shall allow to transmit

<span id="page-15-6"></span>**[RS\_Ids\_00610]** Configuration of qualification filters for SEv

QSEv to the IdsR

this document.

The following tables reference the requirements specified in the IDS requirement specification [\[1\]](#page-10-3), the Specification of Intrusion Detection System Protocol [\[4,](#page-10-6) Specification of Intrusion Detection System Protocol] and BSW General system requirement specification [\[7\]](#page-10-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by

<span id="page-15-1"></span>**[RS\_Ids\_00200]** Provide Interface for reporting SEv [\[SWS\\_IdsM\\_00750\]](#page-26-0) [\[SWS\\_IdsM\\_00751\]](#page-26-1)

<span id="page-15-9"></span><span id="page-15-8"></span>**[RS\_Ids\_00330]** Support sampling filter [\[SWS\\_IdsM\\_01031\]](#page-35-3) [\[SWS\\_IdsM\\_01032\]](#page-35-4) **[RS\_Ids\_00340]** Support Aggregation filter [\[SWS\\_IdsM\\_01041\]](#page-36-2) [\[SWS\\_IdsM\\_01043\]](#page-36-3)

<span id="page-15-16"></span><span id="page-15-10"></span>**[RS\_Ids\_00350]** Support Threshold filter [\[SWS\\_IdsM\\_01061\]](#page-39-0) [\[SWS\\_IdsM\\_01062\]](#page-39-1) **[RS\_Ids\_00400]** Persist QSEv records [\[SWS\\_IdsM\\_01600\]](#page-50-1) [\[SWS\\_IdsM\\_01601\]](#page-50-2)

<span id="page-15-13"></span>**[RS\_Ids\_00503]** Timestamp Sources [\[SWS\\_IdsM\\_01107\]](#page-43-0) [\[SWS\\_IdsM\\_01108\]](#page-43-1)

<span id="page-15-11"></span>**[RS\_Ids\_00511]** Limit event rate and traffic [\[SWS\\_IdsM\\_01070\]](#page-40-2) [\[SWS\\_IdsM\\_01081\]](#page-40-3)

**Table 6.1: Requirements Tracing**

16 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Manager

<span id="page-16-0"></span>**7 Functional specification**

The Intrusion Detection functionality consists of collecting possible security events,

This chapter specifies the functional behavior of the [IdsM](#page-8-2) for the Classic Platform.

Figure [7.1](#page-16-2) shows how the [IdsM](#page-8-2) is integrated in the AUTOSAR [BSW](#page-8-5) security stack:

**Microcontroller (µC)**

Crypto Services

Crypto Service

**Figure 7.1: AUTOSAR BSW architecture showing the IdsM module**

The collected On-board Security Event [SEv](#page-8-4)s are processed by a series of configured

It is possible to reconfigure specific event parameters and filter qualifiers via diagnostics

Optionally integrity and confidentiality of the [QSEv](#page-8-8) records can be enforced via crypto-

17 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

• Intrusion Detection System Reporter ([IdsR](#page-8-12)), using the [PduR](#page-8-19) for transmission of

rules called "Filter Chains" into [QSEv](#page-8-8)s, which can be sent to the following sinks:

• [Dem](#page-8-11) / [Sem](#page-8-10) Module, for local persistence of the [QSEv](#page-8-8) records.

Intrusion Detection System Manager

RTE

Application Layer

Crypto Drivers

<span id="page-16-2"></span>Manager Key Manager

The modules that act as sensors and report [SEv](#page-8-4)s towards the [IdsM](#page-8-2) are:

• AUTOSAR Basic Software Modules ([BSW](#page-8-5))

• Proprietary Complex Device Drivers ([CDD](#page-8-21))

• Application Software Components ([SW-C](#page-8-6))

the [QSEv](#page-8-8)s.

algorithms.

using the [Dcm](#page-8-16) module. [7.10.1](#page-53-1)

Crypto HW Abstr.

Crypto Services

handle them with filter rules and forward them towards configured sinks.

<span id="page-16-1"></span>**7.1 Overview**

Manager

SecOC PduR

CanDrv EthDrv

CanIf EthIf

Dcm

Figure [7.2](#page-17-1) shows the interaction with the modules mentioned above. The modules

RTE SYSTEM SERVICES CRYPTO SERVICES COMMUNICATION SERVICES

App

Csm

CryIf

<span id="page-17-1"></span>**Figure 7.2: Interaction of the IdsM with other stack modules**

The functionality of the [IdsM](#page-8-2) is divided into the following functional sub-modules:

• Read and Write specific parameters of events via diagnostics with Dcm

Figure [7.3](#page-18-1) shows the allocation in the stack of the functional sub-modules listed above,

18 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

• Persistence of specific parameter of events in NvM

these are described in detail throughout this chapter [7.](#page-16-0)

CRYPTO HARDWARE ABSTRACTION

CRYPTO DRIVERS COMMUNICATION DRIVERS

Microcontroller

HSM

IdsM

KeyM

Crypto ( HSM)

CanIf, LinIf, EthIf, KeyM and SecOC are illustrated as BSW sensor examples.

Dem

StbM

BswM

Nvm Sem

<span id="page-17-0"></span>**7.2 Module Handling**

• Reception of Events

• Buffering of Events

• [IdsM](#page-8-2) Internal SEvs

• Reporting of QSEvs

• Qualification of Events

MEMORY SERVICES

Manager

SW-C Application

Report SEv

Propagate QSEv to IdsR

COMMUNICATION DRIVERS

EthDrv (Sensor example) Report SEv

RTE CRYPTO SERVICES COMMUNICATION SERVICES

RTE

PduR

Dcm SecOC (Sensor example)

Report SEv

Qualify SEv

Buffer SEv

IdsM

Prepare QSEv for persistence

Prepare QSEv for transmission

> Prepare signature

CRYPTO HARDWARE ABSTRACTION

Csm

CryIf

Crypto ( HSM)

CRYPTO DRIVERS

<span id="page-18-1"></span>HSM

**Figure 7.3: Functional modules of the IdsM.**

The [IdsM](#page-8-2) module is initialized via [IdsM\\_Init](#page-63-3). Except for [IdsM\\_GetVersionInfo](#page-63-4) and [IdsM\\_Init](#page-63-3), the [API](#page-8-1) functions of the [IdsM](#page-8-2) module may only be called after the

**[SWS\_IdsM\_00202]** dA call to [IdsM\\_Init](#page-63-3) initializes all internal variables and sets the

**[SWS\_IdsM\_00203]** dIf development error reporting is enabled via [IdsMDevEr](#page-96-0)[rorDetect](#page-96-0), the [IdsM](#page-8-2) module shall call Det\_ReportError with the error code [IDSM\\_E\\_UNINIT](#page-54-3) when any [API](#page-8-1) other than [IdsM\\_Init](#page-63-3) or [IdsM\\_GetVersionInfo](#page-63-4) is called in [IdsM\\_Init](#page-63-3) or [IdsM\\_GetVersionInfo](#page-63-4) is called in uninitialized state.c

**[SWS\_IdsM\_00204]** dWhen [IdsM\\_Init](#page-63-3) is called in initialized state, the [IdsM](#page-8-2) module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [IDSM\\_E\\_ALREADY\\_INITIALIZED](#page-54-4) if development error reporting

19 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

MCAL

<span id="page-18-0"></span>**7.2.1 Initialization**

module has been properly initialized.

[IdsM](#page-8-2) module to the initialized state.c

is enabled (see [IdsMDevErrorDetect](#page-96-0)).c

MEMORY SERVICES

Nvm

Persist specific parameters of SEvs

Dem Sem

Persist QSEV

Access QSEv records Reconfigurate specific parameters of SEv

COMMUNICATION SERVICES

SYSTEM SERVICES

Manager

Microcontroller

<span id="page-19-0"></span>**7.2.2 Timing Related Functionality**

<span id="page-19-2"></span>**7.3.1 Reception of Events**

[text data](#page-8-7).

<span id="page-19-4"></span>**[SWS\_IdsM\_00300]** *Status:* OBSOLETE

<span id="page-19-5"></span>**[SWS\_IdsM\_00301]** *Status:* OBSOLETE

<span id="page-19-3"></span>**7.3.1.1 Smart Sensors**

• Direct C API call for the CDDs.

**Reception of SEvs with Counter**

To be able to handle the [security event](#page-9-1)s and their [filter](#page-8-22)s asynchronously, the

If a [sensor](#page-9-2) reports a security event via the [IdsM](#page-8-2) services [IdsM\\_SetSecuri](#page-65-2)[tyEvent](#page-65-2) or [IdsM\\_SetSecurityEventWithContextData](#page-66-1), without and with [con](#page-8-7)[text data](#page-8-7) respectively, an event buffer from the IdsM event buffer pool is used and

If [context data](#page-8-7) exists, a [context data](#page-8-7) buffer with the adequate size will be used. If there are currently no context buffers available, the event is processed without [con-](#page-8-7)

The service [IdsM\\_SetSecurityEvent](#page-65-2) and [IdsM\\_SetSecurityEventWithCon-](#page-66-1)

dThe [IdsM](#page-8-2) shall be able to receive [SEv](#page-8-4)s with the service [IdsM\\_SetSecurityEvent](#page-65-2)

dThe [IdsM](#page-8-2) shall be able to receive [SEv](#page-8-4)s with the service [IdsM\\_SetSecurityEven-](#page-66-1)

Smart sensors provide additional information to the standard sensors. The smart sensors can be a [SW-C](#page-8-6) or a [CDD](#page-8-21) which previously records a timestamp and calculates a

20 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

counter for a certain [SEv](#page-8-4) Type. The services in this section are available though:

[IdsM](#page-8-2) module is triggered cyclically via the [IdsM\\_MainFunction](#page-77-5).

processed asynchronously in the [IdsM\\_MainFunction](#page-77-5) function.

[textData](#page-66-1) can be used by any sensor, independently of its source.

[tWithContextData](#page-66-1) when the optional [context data](#page-8-7) is reported.c

• Service interfaces for the SW-Cs. (Refer to: [7.8.2.2\)](#page-48-0).

<span id="page-19-1"></span>**7.3 Reception and Buffering of Events**

when there no [context data](#page-8-7) is reported.c

Manager

dThe [IdsM](#page-8-2) shall be able to receive [SEv](#page-8-4)s with a counter calculated from a smart sensor

dThe [IdsM](#page-8-2) shall be able to receive [SEv](#page-8-4)s with a counter calculated from a smart sensor, and additionally the [SEv](#page-8-4) [context data](#page-8-7), with the service [IdsM\\_SetSecuri-](#page-67-3)

dThe [IdsM](#page-8-2) shall be able to receive [SEv](#page-8-4)s with a timestamp and a counter calculated from a smart sensor with the service [IdsM\\_SetSecurityEventWithTimestamp-](#page-68-1)

dThe [IdsM](#page-8-2) shall be able to receive [SEv](#page-8-4)s with a timestamp, a counter calculated from a smart sensor,and additionally the [SEv](#page-8-4) context data, with the service [IdsM\\_SetSe-](#page-69-1)

dFor reporting a [SEv](#page-8-4)s with a timestamp but with no previously calculated counter, the services [IdsM\\_SetSecurityEventWithTimestampCountContextData](#page-69-1) and [IdsM\\_SetSecurityEventWithTimestampCount](#page-68-1) can be used with the counter

<span id="page-20-0"></span>**[SWS\_IdsM\_00406] Reception of SEvs with optional parameters** dThe [IdsM](#page-8-2) shall be able to receive [SEv](#page-8-4)s with additional optional parameters such as [timestamp](#page-9-3), counter calculated from a [smart sensor](#page-9-4) and the versioned [SEv](#page-8-4) [context data](#page-8-7),

Note: For reporting [SEv](#page-8-4)s with [context data](#page-8-7), the [security sensor](#page-9-2) provides a [context data](#page-8-7) pointer to a byte array where the [context data](#page-8-7) is available, the corresponding size and version. The [IdsM](#page-8-2) shall not rely on knowledge of the internal structure of the [context data](#page-8-7). For reporting a [SEv](#page-8-4) with a [timestamp](#page-9-3) but with no previously calculated counter, the [security sensor](#page-9-2) provides the count value as 1.c

21 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

with the service [IdsM\\_SetSecurityEventWithCount](#page-67-2)c

<span id="page-20-1"></span>**[SWS\_IdsM\_00401]** *Status:* OBSOLETE

<span id="page-20-2"></span>**[SWS\_IdsM\_00402]** *Status:* OBSOLETE

<span id="page-20-3"></span>**[SWS\_IdsM\_00403]** *Status:* OBSOLETE

<span id="page-20-4"></span>**[SWS\_IdsM\_00404]** *Status:* OBSOLETE

<span id="page-20-5"></span>**[SWS\_IdsM\_00405]** *Status:* OBSOLETE

value equals 1.c

[Count](#page-68-1)c

[tyEventWithCountContextData](#page-67-3)c

**Reception of SEvs with Counter and Timestamp**

[curityEventWithTimestampCountContextData](#page-69-1)c

with the service [IdsM\\_ReportSecurityEvent](#page-65-3).

Manager

dThe functions [IdsM\\_SetSecurityEventWithContextData](#page-66-1), [IdsM\\_SetSecuri](#page-67-3)[tyEventWithCountContextData](#page-67-3) and [IdsM\\_SetSecurityEventWithTimes](#page-69-1)[tampCountContextData](#page-69-1) shall support a maximum length of 1500 bytes for the

**Note:** To avoid overloading of the network, a maximum of 1500 bytes for the [context](#page-8-7)

There might be cases in which this limit is insufficient to transmit all the [sensor](#page-9-2)'s information, in that case it shall be evaluated that there are enough resources to avoid

dThe functions calling [IdsM\\_SetSecurityEventWithContextData](#page-66-1), [IdsM\\_Set-](#page-67-3)[SecurityEventWithCountContextData](#page-67-3) and [IdsM\\_SetSecurityEventWith-](#page-69-1)[TimestampCountContextData](#page-69-1) shall provide the [context data](#page-8-7) pointer to a byte

**Note:** The [IdsM](#page-8-2) shall not rely on knowledge of the internal structure of the optional

<span id="page-21-1"></span>**[SWS\_IdsM\_00503] Max Length Context Data** d[IdsM](#page-8-2) shall support a maximum

**Note:** To avoid overloading of the network, a maximum of 1500 bytes for the [context](#page-8-7)

There might be cases in which this limit is insufficient to transmit all the [sensor](#page-9-2) information, in that case it shall be evaluated that there are enough resources to avoid

A Security Event or Security Event Instance [SEv](#page-8-4) defines the atomic unit, reported by a [sensor](#page-9-2), that can be handled by the [IdsM](#page-8-2) module. The [IdsM](#page-8-2) receives the notification of a sensor from [BSW](#page-8-5) or [CDD](#page-8-21) modules, or from [SW-C](#page-8-6)s via the [RTE](#page-8-20). The [IdsM](#page-8-2) module uses the EventId to manage the status of the [SEv](#page-8-4) of a system and performs the required actions for individual results, e.g., filtering, storing, reporting via the network.

22 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[data](#page-8-7) is recommended, especially when transmitting on CAN Bus.

[data](#page-8-7) is recommended, especially when transmitting on CAN Bus.

flooding of the communication channels.

array where the [context data](#page-8-7) is available.c

length of 1500 bytes for the [context data](#page-8-7).c

flooding of the communication channels.

<span id="page-21-0"></span>**7.3.2 Security Event Definition**

**Context Data Details**

<span id="page-21-2"></span>**[SWS\_IdsM\_00501]** *Status:* OBSOLETE

[context data](#page-8-7).c

<span id="page-21-3"></span>**[SWS\_IdsM\_00502]** *Status:* OBSOLETE

[context data](#page-8-7).

Manager

A Security Event Definition represents the type of event to be reported. The definition, found in the [SecXT](#page-8-23), includes a global unique identifier and the short-name of the

**[SWS\_IdsM\_00600]** dThe [IdsM](#page-8-2) module shall represent each [SEv](#page-8-4) instance by an [IdsMExternalEventId](#page-136-0), a [IdsMSensorInstanceId](#page-137-0), a [IdsMInternalEventId](#page-136-1), and the related EventName. These combination of parameters shall be unique per

**[SWS\_IdsM\_00601]** dEach SEv shall have an [IdsMInternalEventId](#page-136-1). This parameter shall not be configured manually. The IdsM shall calculate the value of this parameter internally and shall publish the value in the parameter. This [ID](#page-8-24) is used for

**[SWS\_IdsM\_00602]** dSensors using the [IdsM](#page-8-2) API to report [SEv](#page-8-4)s shall not rely on the value of the parameter [IdsMInternalEventId](#page-136-1). Instead, they shall use the symbolic

**[SWS\_IdsM\_00603]** dEach [SEv](#page-8-4) shall have an external event ID [IdsMExter](#page-136-0)[nalEventId](#page-136-0), which is a global and unique ID per [Security Event Type](#page-9-5) repre-

**[SWS\_IdsM\_00604]** dA [IdsMExternalEventId](#page-136-0) with value 0xFFFF shall be consid-

All sensors use the symbolic name of their corresponding [IdsMEvent](#page-134-1) Container as identifier to report their [SEv](#page-8-4)s. When generating the dynamic code, the symbolic names are replaced by numbers (the calculated number is published as internal event ID). The generated symbolic name represents the tuple of an external event id and a sensor

**[SWS\_IdsM\_00605]** dEach [SEv](#page-8-4) shall have a sensor instance ID [IdsMSensorIn](#page-137-0)[stanceId](#page-137-0). This is the representation of the module number, in case there are many

**[SWS\_IdsM\_00606]** dThe combination of external event ID [IdsMExternalEventId](#page-136-0) and sensor instance ID [IdsMSensorInstanceId](#page-137-0) shall make the [SEv](#page-8-4)s uniquely identifiable within the configuration. This parameter tuple is represented by the *Symbolic*

**[SWS\_IdsM\_00607]** dSensors using the [IdsM](#page-8-2) services shall report a [SEv](#page-8-4) using the

23 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

symbolic constant (SymbolicNameValue) of the [IdsMEvent](#page-134-1) Container .c

IdsM instance represented by the ECU configuration.c

constant (SymbolicNameValue) of the corresponding [SEv](#page-8-4).c

sented by the [ECU](#page-8-9) configuration, and it is defined in the [SecXT](#page-8-23).c

instance id. This ID is used for internal handling of the [SEv](#page-8-4)s.

instances of the same module reporting to the IdsM.c

*Name Value* of the [IdsMEvent](#page-134-1) Container.c

reporting module.

ered invalid.c

internal handling of the [SEv](#page-8-4)s.c

Manager

The [IdsM](#page-8-2) is designed to handle the case where more than one [SEv](#page-8-4) shares the same [IdsMExternalEventId](#page-136-0) as long as the reporting modules have unique sensor in-

**[SWS\_IdsM\_00608]** dEach [SEv](#page-8-4) shall have a [IdsMSensorInstanceId](#page-137-0) configured. In case there are several instances of the same sensor reporting [SEv](#page-8-4)s with the same *Event Definition ID* in a ECU, the reporting entity shall be uniquely identified through the configuration parameter [IdsMSensorInstanceId](#page-137-0). In case there is only one instance of the module in the configuration, the value of the instance ID shall be, by default, set

**[SWS\_IdsM\_00701]** dThe [IdsM](#page-8-2) shall have a configurable number of event buffers [IdsMNumberOfEventBuffers](#page-133-1), depending on the amount of configured IdsMEvents

*Number of Event Buffers = Number of Event Aggregation Filter instances + Upper*

**[SWS\_IdsM\_00702]** dUpon reception of a [SEv](#page-8-4), the [IdsM](#page-8-2) shall store the event in an [Event Buffer](#page-8-25) until it can be further processed. Event buffers shall be handled and

**[SWS\_IdsM\_00703]** dIn case no [Event Buffer](#page-8-25) is found. The [IdsM](#page-8-2) internal [SEv](#page-8-4) **'No**

**[SWS\_IdsM\_00704]** dThe [IdsM](#page-8-2) shall have a configurable number of context data buffers [IdsMNumberOfContextDataBuffers](#page-132-1) with different configurable sizes [IdsMContextDataBufferSize](#page-131-0) in order to satisfy different sensor use cases.c

**Rationale:** There can be significant differences in the size of the context data depending on the type of event being processed. These sizes have to be configured suitably

**[SWS\_IdsM\_00705]** dUpon reception of a [SEv](#page-8-4) with context data, the [IdsM](#page-8-2) shall store the context data in an [Context Data Buffer](#page-8-26) with the most adequate size available.

24 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Event Buffer Available'** shall be triggered, in case it has been configured.c

See SEV\_IDSM\_NO\_EVENT\_BUFFER\_AVAILABLE in [\[SWS\\_IdsM\\_91015\]](#page-28-1).

A recommended number of buffers can be calculated as follows:

filtered asynchronously in the [IdsM\\_MainFunction](#page-77-5) service.c

stance Id.

to 0.c

<span id="page-23-0"></span>**7.3.3 Buffers**

that are to be handled.c

*bound of parallel processed events*

to utilize the memory resources effectively.

Manager

A configured *Context Data Buffer Pool* shall be searched in order to find a buffer with the same size as the reported context data, or find the next larger buffer. These buffers shall be handled and filtered asynchronously in the [IdsM\\_MainFunction](#page-77-5) service.c

**[SWS\_IdsM\_00706]** dOnce an appropriate [Context Data Buffer](#page-8-26) has been found,

**[SWS\_IdsM\_00707]** dIn case there is no appropriate [Context Data Buffer](#page-8-26) of the same size or larger than the context data, the event shall be processed as an event without context data. Thus no context data buffer shall be linked to the processed

**[SWS\_IdsM\_00708]** dIn case no appropriate [Context Data Buffer](#page-8-26) is found. The [IdsM](#page-8-2) internal [SEv](#page-8-4) **'No Context Data Buffer Available'** shall be triggered, in case it

See SEV\_IDSM\_EVENT\_NO\_CONTEXT\_DATA\_BUFFER\_AVAILABLE in

**[SWS\_IdsM\_00709]** dUpon reception of a [SEv](#page-8-4) with no [Context Data](#page-8-7), the [IdsM](#page-8-2) shall not use any [Context Data Buffer](#page-8-26). Thus no [Context Data Buffer](#page-8-26) will be

<span id="page-24-0"></span>**[SWS\_IdsM\_00710] Reception SEv with higher priority** dWhere [IdsMEventDis](#page-129-0)[placementStrategy](#page-129-0) is [IDSM\\_BUFFER\\_DISPLACEMENT\\_SEVERITY\\_BASED](#page-129-1), when a new [SEv](#page-8-4) is received and no suitable [IdsMEventBuffers](#page-132-2) is found and the severity of the new [SEv](#page-8-4) is higher than the severity of at least one [SEv](#page-8-4) already in the buffer, [IdsM](#page-8-2)

Note: In case where multiple [events](#page-9-1) in the [IdsMEventBuffers](#page-132-2) have the same least

Example: Where the [IdsMEventBuffers](#page-132-2) is 5 and all the buffers are full, when a new [security event](#page-9-1) is reported, [IdsM](#page-8-2) shall drop the least severe [event](#page-9-1) amongst all

Rationale: Dropping a [security event](#page-9-1) is inevitable when all the [IdsMEventBuffers](#page-132-2) are full. In this case, dropping the least severe [event](#page-9-1) minimizes the values of the

<span id="page-24-1"></span>**[SWS\_IdsM\_00711] Reception SEv with lower priority** dWhere [IdsMEventDis](#page-129-0)[placementStrategy](#page-129-0) is [IDSM\\_BUFFER\\_DISPLACEMENT\\_SEVERITY\\_BASED](#page-129-1), when a new [SEv](#page-8-4) is received and no suitable [IdsMEventBuffers](#page-132-2) is found and the severity of the new [SEv](#page-8-4) is lower than or equal to the severity value of the least severe [SEv](#page-8-4)s already

25 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

shall replace the least severe [SEv](#page-8-4) already in the buffer with the new [SEv](#page-8-4).

severity, it is left to the implementer which [SEv](#page-8-4) to discard.

in the buffer, [IdsM](#page-8-2) shall drop the newly received [SEv](#page-8-4).c

it shall be linked to the corresponding Event Buffer for further processing.c

SEv.c

has been configured.c

[\[SWS\\_IdsM\\_91015\]](#page-28-1).

the 6 [events](#page-9-1).

security information lost.c

linked to the processed [SEv](#page-8-4).c

Manager

Event Data Buffer Filled

Optional Context Data Buffer Linked

<span id="page-25-2"></span>**[SWS\_IdsM\_00712] Configuration Drop Latest** dWhere [IdsMEventDisplace](#page-129-0)[mentStrategy](#page-129-0) is [IDSM\\_BUFFER\\_DISPLACEMENT\\_DROP\\_LATEST](#page-129-2), when a new [SEv](#page-8-4) is received and no suitable [IdsMEventBuffers](#page-132-2) is found, [IdsM](#page-8-2) shall drop the newly re-

> Unused Unused In Use Unused Unused

<span id="page-25-1"></span>**Figure 7.4: Use of Event Buffers and Context Data Buffers**

Figure [7.4](#page-25-1) shows how event buffers and context buffers are used when security events are set via the IdsM [API](#page-8-1) as this chapter explains. Upon reception of a [SEv](#page-8-4), the event is stored in a buffer from the event buffer pool and its corresponding context data is stored in a buffered of the most adequate size from the context data buffer pool. These two buffers are linked and processed together asynchronously in the [IdsM\\_-](#page-77-5)

An application shall be able to change the content of the originally reported context

If context data is to be modified, a combination of a [IdsMContextDataModifier-](#page-149-0)

The [IdsMContextDataModifierCallout](#page-149-0) function is used to modify the context data and the [contextDataSize](#page-70-2) is used to find a context data buffer of the adequate

26 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[Callout](#page-149-0) and a [IdsMContextDataModifierOptions](#page-143-1) can be configured.

Context Data Buffer Pool

Size Status

ceived [SEv](#page-8-4).c

Event Buffer Pool

[MainFunction](#page-77-5) service.

data of incoming [SEv](#page-8-4)s.

size.

<span id="page-25-0"></span>**7.3.4 Context Data Modifier**

Manager

AUTOSAR CP R24-11

Collection of events to be processed asynchronously

<span id="page-26-0"></span>**[SWS\_IdsM\_00750]**

<span id="page-26-1"></span>**[SWS\_IdsM\_00751]**

<span id="page-26-2"></span>**[SWS\_IdsM\_00752]**

trimmed.c

[data](#page-8-7).

c

[data](#page-8-7).c

*Upstream requirements:* [RS\\_Ids\\_00200](#page-15-1)

*Upstream requirements:* [RS\\_Ids\\_00200](#page-15-1)

the [SEv](#page-8-4)s linked to it.

affects all configured [SEv](#page-8-4)s.

*Upstream requirements:* [RS\\_Ids\\_00200](#page-15-1)

*Upstream requirements:* [RS\\_Ids\\_00200](#page-15-1)

ContextDataSizeModifier as M (positive value).

dIf the Context Data Modifier is configured, the IdsM shall call [ContextDataModi](#page-70-3)[fierCallout](#page-70-3) directly after the corresponding [SEv](#page-8-4) is reported, as long as the report-

dIf IdsM calls [ContextDataModifierCallout](#page-70-3), then it shall use the [context](#page-8-7) [data](#page-8-7) provided by the out parameter [modifiedContextData](#page-70-4) as the [SEv](#page-8-4)'s [context](#page-8-7)

• A specific modifier, [IdsMContextDataModifierCallout](#page-149-0), which affects only

• A global modifier, [IdsMGlobalContextDataModifierCalloutFct](#page-146-0), which

dIf [IdsMContextDataModifierCalloutFct](#page-149-1) is configured, [SEv](#page-8-4)s shall call the configured callout function for the referenced [SEv](#page-8-4)s. Otherwise, if [IdsMGlobalContext-](#page-146-0)[DataModifierCalloutFct](#page-146-0) is configured, [SEv](#page-8-4)s shall call the configured callout for

dFor both global and the event specific Context Data Modifiers, [IdsM](#page-8-2) shall support appending and trimming of [context data](#page-8-7). [IdsM](#page-8-2) shall use the sign of the configured ContextDataSizeModifier to determine if the [context data](#page-8-7) is to be appended to or

Below are some example scenarios to clarify the appending and trimming of [context](#page-8-7)

Scenario 1: The security event ID = X is reported by a [security sensor](#page-9-2) with N bytes of [context data](#page-8-7). The [event](#page-9-1) has a [modifiedContextData](#page-70-4)configured with

27 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

ing mode is [DETAILED](#page-137-1) or [DETAILED\\_BYPASSING\\_FILTERS](#page-137-2).

The [IdsM](#page-8-2) can configure two kinds of context data modifiers:

all [SEv](#page-8-4)s, except those with a specific modifier callout.c

<span id="page-26-3"></span>**[SWS\_IdsM\_00753] Append or trimming of Context Data**

Manager

**uint8\* const modifiedContextData (out)**

least N+M

**uint8\* const modifiedContext-Data (out)**

least N-M

N Buffer of size at

N Buffer of size at

**Reported Context Data Size Configured ContextDataSizeModifier**

Upon reception of this event, [IdsM](#page-8-2) calls the configured [IdsMContextDataModi-](#page-149-1)

Where (N + M) ∈ [0, 1500]. When the function returns, [IdsM](#page-8-2) is able to read [modi-](#page-70-5)

Scenario 2: The security event ID = Y is reported by a [security sensor](#page-9-2) with N bytes of [context data](#page-8-7). The [event](#page-9-1) has a Context Data modifier configured with

Upon reception of this event, [IdsM](#page-8-2) calls the configured [IdsMContextDataModi-](#page-149-1)

**uint16 contextData-Size (in)**

Where (N + M) ∈ [0, 1500]. When the function returns. [IdsM](#page-8-2) is able to read [modi-](#page-70-5)

28 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[fiedContextDataSize](#page-70-5) bytes of data from [modifiedContextData](#page-70-4).

**Reported Context Data Size Configured ContextDataSizeModifier**

[fiedContextDataSize](#page-70-5) bytes of data from [modifiedContextData](#page-70-4).

SEv ID = Y N -M

**uint16 contextDataSize (in)**

SEv ID = X N M

[fierCalloutFct](#page-149-1) with the following arguments:

**const uint8\* contextData (in)**

originally reported context data

[modifiedContextData](#page-70-4) as -M (negative value).

[fierCalloutFct](#page-149-1) with the following arguments:

**const uint8\* contextData (in)**

originally reported context data

X N bytes of

X N bytes of

**uint16 securityEventId (in)**

**uint16 securityEventId (in)**

Manager

**uint16\* const modifiedContext-DataSize (inout)**

in: N+M out: P where P <= (N+M)

> **uint16\* const modified-Context-DataSize (inout)**

in: N-M out: P where P <= (N-M)

<span id="page-28-0"></span>**7.4 IdsM Internal SEvs**

*Status:* DRAFT

SEV\_IDSM\_NO\_CONTEXT\_DATA\_BUFFER\_

SEV\_IDSM\_TRAFFIC\_LIMITATION\_

SEV\_IDSM\_NO\_QUALIFIED\_EVENT\_

should store a single [SEv](#page-8-4).c

See [7.5](#page-33-3) for filter categories.

See [7.5](#page-33-3) for filter categories.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-15-2)

[\[SWS\\_IdsM\\_91015\]](#page-28-1).c

d

c

AVAILABLE

EXCEEDED

cific filters.c

ters.c

BUFFER\_AVAILABLE

The module [IdsM](#page-8-2) itself can also be used as a [Security Event](#page-9-1) sensor.

<span id="page-28-1"></span>**[SWS\_IdsM\_91015] Security events for IDSM (CP)**

**[SWS\_IdsM\_00801]** dThe [security events](#page-9-1) reported by [IdsM](#page-8-2) module are listed in

*Name Description ID*

SEV\_IDSM\_COMMUNICATION\_ERROR An error occurred when sending a QSEv via PDU. 49

**[SWS\_IdsM\_00802]** dIn case the [IdsM](#page-8-2) Internal Events are configured, the [IdsM](#page-8-2) shall provide own buffers for each one of these [SEv](#page-8-4)s. These are dedicated buffers, independent from the common [Event Buffer](#page-8-25)s used for normal [SEv](#page-8-4)s. Each of these buffers

Note: Having dedicated buffers storing a single SEv each allows the [IdsM](#page-8-2) to inform

**[SWS\_IdsM\_00803]** d[IdsM](#page-8-2) internal [SEv](#page-8-4)s shall not be filtered by [IdsM](#page-8-2) instance spe-

**[SWS\_IdsM\_00804]** d[IdsM](#page-8-2) internal [SEv](#page-8-4)s can be filtered by [IdsM](#page-8-2) SEvID specific fil-

29 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

the sink about malfunctioning even if the [IdsM](#page-8-2) is overloaded.

event buffers available to process the event.

due to insufficient QSEv buffers available.

The context data of an incoming event cannot be stored because there are no more context data buffers available.

A security event raised when a QSEv has to be dropped

The current traffic exceeds a configured traffic limitation. 48

SEV\_IDSM\_NO\_EVENT\_BUFFER\_AVAILABLE A SEv cannot be handled because there are no more

Manager

46

47

87

<span id="page-29-1"></span>**[SWS\_IdsM\_00805] Security Event Reporting**

dIf security event reporting is enabled in [IdsM](#page-8-2) [IdsMEnableSecurityEventRe](#page-97-1)[porting](#page-97-1) equals TRUE. [IdsM](#page-8-2) shall monitor and raise the internal [Security Events](#page-9-1)

<span id="page-29-2"></span>**[SWS\_IdsM\_00806] PduR Transmit failed** dThe [IdsM](#page-8-2) internal [SEv](#page-8-4), [SEV\\_IDSM\\_-](#page-104-0) [COMMUNICATION\\_ERROR](#page-104-0) , shall be raised when transmission request over PduR\_- IdsMTransmit was not accepted, i.e, return value of PduR\_IdsMTransmit was

An example for this use case: The underlying bus in which the transmission was re-

<span id="page-29-3"></span>**[SWS\_IdsM\_00807] Negative transmission** dThe [IdsM](#page-8-2) internal [SEv](#page-8-4), [SEV\\_IDSM\\_-](#page-104-0) [COMMUNICATION\\_ERROR](#page-104-0), shall be raised when a negative transmission confirmation is delivered [IdsM](#page-8-2) over [IdsM\\_TxConfirmation](#page-72-2) or [IdsM\\_TpTxConfirmation](#page-71-2).c

Note: Forwarding the [SEV\\_IDSM\\_COMMUNICATION\\_ERROR](#page-104-0) to the SinkIdsR might lead

Raw [Security Event](#page-9-1)s can be generated at a very high rate by the [BSW](#page-8-5). However, only a subset of these events might be of interest to the [OEM](#page-8-27). By preprocessing the raw SEv and dropping all events that do not match the filtering criteria, resource needs on

**[SWS\_IdsM\_00901]** dThe [IdsM](#page-8-2) shall store the [SEv](#page-8-4)s in the [Event Buffer](#page-8-25)s and process them asynchronously in the [IdsM\\_MainFunction](#page-77-5) service in order to identify

**[SWS\_IdsM\_00902]** dThe qualification of reported security events shall take place by evaluating the processed [SEv](#page-8-4) against a configurable sequence of filters, known as the

**[SWS\_IdsM\_00903]** dA [SEv](#page-8-4) shall contain the information of the [filter chain](#page-9-6) that

30 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

• A [SEv](#page-8-4) is able to have no filter chain associated to it.

quested is unavailable and therefore the request was rejected.

to recursive communication errors being detected.

<span id="page-29-0"></span>**7.5 Qualification of SEvs**

them as [QSEv](#page-8-8)s.c

[filter chain](#page-9-6).c

Notes:

is used to qualify it into a [QSEv](#page-8-8).c

the [ECU](#page-8-9)s and the network can be reduced.

*Upstream requirements:* [RS\\_Ids\\_00310](#page-15-3)

defined in [\[SWS\\_IdsM\\_91015\]](#page-28-1).c

E\_NOT\_OK.c

Manager

• Several events can be assigned to a filter chain. All assigned events share the same settings of a filter. However, each assigned event has its own variable part

**[SWS\_IdsM\_00904]** dEach filter shall reject a processed [SEv](#page-8-4) in case the filter criteria

**[SWS\_IdsM\_00905]** dOtherwise, if a filter does not drop a [SEv](#page-8-4), the filter shall forward

**[SWS\_IdsM\_00906]** dA filter shall be able to modify the [SEv](#page-8-4)s counter according to

**[SWS\_IdsM\_00907]** dIf no filter in the configured filter chain dropped the [SEv](#page-8-4), it is considered a [qualified security event](#page-9-7) ([QSEv](#page-8-8)) and shall be stored in the Qualified

Note: The form in which the [QSEv](#page-8-8) is buffered in [IdsMQualifiedEventBuffers](#page-133-2) is up to the implementation, e.g. the [QSEv](#page-8-8) could be packed according to [\[SWS\\_IdsM\\_01200\]](#page-45-2) and

**[SWS\_IdsM\_00908]** d[IdsM](#page-8-2) shall have a configurable number of qualified event buffers

**[SWS\_IdsM\_00909]** dIn case no appropriate qualified event buffers are found, the [IdsM](#page-8-2) internal [SEv](#page-8-4) [SEV\\_IDSM\\_NO\\_QUALIFIED\\_EVENT\\_BUFFER\\_AVAILABLE](#page-106-0) shall

**[SWS\_IdsM\_00910]** dThe [QSEv](#page-8-8) in the qualified event buffer shall be forwarded to the

Note: Requirements in chapter [7.8](#page-45-0) of [SEv](#page-8-4)s shall be respected while forwarding to the

<span id="page-30-0"></span>**[SWS\_IdsM\_00911] Replace Last Severe QSEv** dWhere [IdsMEventDisplace](#page-129-0)[mentStrategy](#page-129-0) is [IDSM\\_BUFFER\\_DISPLACEMENT\\_SEVERITY\\_BASED](#page-129-1), when a new [QSEv](#page-8-8) is generated and no suitable [IdsMQualifiedEventBuffers](#page-133-2) is found and the severity of the new [QSEv](#page-8-8) is higher than the severity of at least one [QSEv](#page-8-8) already in the buffer, [IdsM](#page-8-2) shall replace the least severe [QSEv](#page-8-8) already in the buffer with the new [QSEv](#page-8-8).

Note: In case where multiple [events](#page-9-1) in the [IdsMQualifiedEventBuffers](#page-133-2) have the same

31 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

corresponding sink depending on the [IdsMEvent](#page-134-1) configuration.c

least severity, it is left to the implementer which [QSEv](#page-8-8) to discard.

for the filter (e.g. counter).

the currently processed [SEv](#page-8-4) to the next filter in the chain.c

their algorithm, if they are of type sampling or aggregation.c

Event Buffer [\(IdsMQualifiedEventBuffers\)](#page-133-2).c

buffered in [IdsMQualifiedEventBuffers.](#page-133-2)

([IdsMNumberOfQualifiedEventBuffers](#page-9-8)).c

be triggered in case it has been configured.c

sinks.

are not met by dropping it.c

Manager

Example: Where the [IdsMQualifiedEventBuffers](#page-133-2) is 5 and all the buffers are full, when a new [qualified security event](#page-9-7) is generated, [IdsM](#page-8-2) shall drop the least severe

Rationale: Dropping a [qualified security event](#page-9-7) is inevitable when all the [IdsM](#page-133-2) [QualifiedEventBuffers](#page-133-2) are full. In this case, dropping the least severe [event](#page-9-1) minimizes

Note: [IdsM](#page-8-2) internal [SEv](#page-8-4) [SEV\\_IDSM\\_NO\\_QUALIFIED\\_EVENT\\_BUFFER\\_AVAILABLE](#page-106-0)

<span id="page-31-4"></span>**[SWS\_IdsM\_00912] Drop lower sever QSEv** dWhere [IdsMEventDisplace](#page-129-0)[mentStrategy](#page-129-0) is [IDSM\\_BUFFER\\_DISPLACEMENT\\_SEVERITY\\_BASED](#page-129-1), when a new [QSEv](#page-8-8) is generated and no suitable [IdsMQualifiedEventBuffers](#page-133-2) is found and the severity of the new [QSEv](#page-8-8) is lower than or equal to the severity value of the least severe [QSEv](#page-8-8)

<span id="page-31-5"></span>**[SWS\_IdsM\_00913] Drop latest received SEv** dWhere [IdsMEventDisplace](#page-129-0)[mentStrategy](#page-129-0) is [IDSM\\_BUFFER\\_DISPLACEMENT\\_DROP\\_LATEST](#page-129-2), when a new [QSEv](#page-8-8) is generated and no suitable [IdsMQualifiedEventBuffers](#page-133-2) is found, [IdsM](#page-8-2) shall

dWhen a [SEv](#page-8-4) is reported, the [IdsM](#page-8-2) shall apply the filter chain that is mapped to it.c

32 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

d[IdsM](#page-8-2) shall evaluate the filter chain after evaluating the reporting mode.c

[event](#page-9-1) amongst all the 6 [events](#page-9-1).

drop the newly generated [QSEv](#page-8-8).c

Filter chains are configured using the [SecXT](#page-8-23) model.

*Upstream requirements:* [RS\\_Ids\\_00300,](#page-15-4) [RS\\_Ids\\_00301](#page-15-5)

dEach filter chain may consist of the following filters:

<span id="page-31-1"></span>**[SWS\_IdsM\_01001] Filter chain selection**

<span id="page-31-3"></span>**[SWS\_IdsM\_01002] Filter chain evaluation**

*Upstream requirements:* [RS\\_Ids\\_00610](#page-15-6)

<span id="page-31-2"></span>**[SWS\_IdsM\_01003] Possible Filters** *Upstream requirements:* [RS\\_Ids\\_00300](#page-15-4)

• BlockState Filter

• Forward Every nth Filter

• Event Aggregation Filter

<span id="page-31-0"></span>**7.6 Filter Chain**

the values of the security information lost.

could be set to a higher severity to prevent a snowball effect.c

already in the buffer, [IdsM](#page-8-2) shall drop the newly generated [QSEv](#page-8-8).c

Manager

Note: Each filter can be activated by aggregating the respective Filter object at the

d[IdsM](#page-8-2) shall evaluate all activated filter in the order BlockState Filter, Forward-Every-nth

dIf the evaluation of one filter leads to dropping the [SEv](#page-8-4), [IdsM](#page-8-2) shall not evaluate any

After successful evaluation of the configured filter chain, the security event is defined

• **Instance Specific Filters**: filter globally all [SEv](#page-8-4)s that belong to a [IdsM](#page-8-2) Instance:

• **SEvID Specific Filters**: filter individually each SEv they are related to: *Reporting*

33 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Mode*, *Block State*, *Forward Every Nth*, *Aggregation* and *Threshold*

The filters that compose a filter chain are categorized in the following groups:

Figure [7.5](#page-33-3) shows the filter classification and their processing order.

*Event Rate Limitation* and *Traffic Limitation*.

• Event Threshold Filter

• Event Rate Limitation

SecurityFilterChain object in the model.

<span id="page-32-0"></span>**[SWS\_IdsM\_01004] Filter chain order** *Upstream requirements:* [RS\\_Ids\\_00300](#page-15-4)

<span id="page-32-1"></span>**[SWS\_IdsM\_01005] Dropping of SEvs** *Upstream requirements:* [RS\\_Ids\\_00300](#page-15-4)

Filter, Event Aggregation Filter, Event Threshold Filter.c

• Traffic Limitation

additional filter.c

as qualified ([QSEv](#page-8-8)).

• Blockers

• Sampling

• Aggregation

• Rate Limitation

c

Manager

…

Reporting Mode Block State Forward Every *n*-th Event Aggregation Event Threshold

Event Rate Limitation Traffic Limitation to sink

<span id="page-33-3"></span>**Figure 7.5: Filter categories and processing order**

The blocker filters drop processed [SEv](#page-8-4)s that do not match the filter criteria. These are

The reporting mode filter enables the possibility to decide the detail of information of a SEv that is forwarded, bypass the filter chain or turn off the processing of certain [SEv](#page-8-4).

**[SWS\_IdsM\_01010]** dThe [IdsM](#page-8-2) shall provide a **reporting mode** filter for each in-

**[SWS\_IdsM\_01011]** dThe reporting mode filter shall not part of a filter chain. It shall

d[IdsM](#page-8-2) shall determine the default reporting mode of each reported [SEv](#page-8-4) from the

34 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

stance of SEv ID. This Filter is mandatory for each configured [SEv](#page-8-4).c

Note: A SEv does not have to be assigned to a filter chain.

Event ID *p* Event IDs *p+1 … q-1* Event ID *q*

Sensor

> Reporting Mode Block State Forward Every *n*-th Event Aggregation Event Threshold

Blockers

Sampling

Aggregation

Rate Limitation

IDS Manager

IdsR

<span id="page-33-0"></span>**7.6.1 Blocker Filters**

Sem

filters specific to an instance of a [SEv](#page-8-4).

be directly linked to the respective [SEv](#page-8-4).c

<span id="page-33-2"></span>**[SWS\_IdsM\_01012] Reporting Mode** *Upstream requirements:* [RS\\_Ids\\_00310](#page-15-3)

[IdsMReportingModeFilter](#page-137-3).c

<span id="page-33-1"></span>**7.6.1.1 Reporting Mode Filter**

Manager

AUTOSAR CP R24-11

Event ID specific

instance specific

[IdsM](#page-8-2) shall shall discard the context data from further

processing, transmission, and storage.

transmission or persisting of the [QSEv](#page-8-8).

[IdsM](#page-8-2) shall keep the context data for potential

data without further applying of any filter chain.

[IdsM](#page-8-2) shall report or persist the [SEv](#page-8-4) with context data (if provided by the sensor) without further applying of

<span id="page-34-1"></span>**[SWS\_IdsM\_01013] Reporting Mode Options**

*Reporting Mode Level Related Behavior*

OFF [IdsM](#page-8-2) shall discard the [SEv](#page-8-4) without further processing. BRIEF If the [SEv](#page-8-4) has been reported including context data,

DETAILED If the [SEv](#page-8-4) has been reported including context data,

BRIEF\_BYPASSING\_FILTERS [IdsM](#page-8-2) shall report or persist the [SEv](#page-8-4) without context

any filter chain.

IdsM shall handle a reported SEv depending on its reporting mode according to this table

Table in [\[SWS\\_IdsM\\_01013\]](#page-34-1) lists the possible values for the reporting mode filter [IdsMReportingModeFilter](#page-137-3). Depending on the literal chosen for the SEv the event will be filtered differently, and the context data will be dropped or passed to the next

Note that the structure of the "Event Frame" is described in the Specification of Intrusion Detection System Protocol [\[4\]](#page-10-6). The reporting mode is independent of the *Configuration*

**[SWS\_IdsM\_01020]** dThe [IdsM](#page-8-2) shall provide a **block state** filter. See [IdsMBlock-](#page-118-1)

**[SWS\_IdsM\_01021]** dThe **block state** filter shall represent a list of states in which the

**[SWS\_IdsM\_01022]** dThe [IdsM](#page-8-2) shall be informed, by the [BswM](#page-8-15) module, about the current state with the callback service [IdsM\\_BswM\\_StateChanged](#page-71-3). This information shall be used when a block state filter is processed in the main function asyn-

35 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

collection of the [SEv](#page-8-4)s shall be blocked (the [SEv](#page-8-4)s shall be dropped).c

*Upstream requirements:* [RS\\_Ids\\_00310](#page-15-3)

TAILED\_BYPASSING\_FILTERS

*Features*: **Timestamp and Signature.**

<span id="page-34-0"></span>**7.6.1.2 Block State Filter**

d

DE-

c

filter in the chain.

[StateFilter](#page-118-1).c

chronously.c

Manager

<span id="page-35-2"></span>**[SWS\_IdsM\_01023] Block State Filter** *Upstream requirements:* [RS\\_Ids\\_00320](#page-15-7)

chain, the filter forwards the [QSEv](#page-8-8) to the sink.c

[ECUC](#page-8-28) Reference to [IdsMBlockState](#page-144-1).

These are filters specific to an instance of a SEv.

first received SEv. Then every *nth* SEv is forwarded.c

<span id="page-35-4"></span>**[SWS\_IdsM\_01032] Sampling Filter Initialization**

[IdsMBlockStateID](#page-144-2).

<span id="page-35-0"></span>**7.6.2 Sampling Filters**

<span id="page-35-1"></span>**7.6.2.1 Forward Every Nth**

<span id="page-35-3"></span>**[SWS\_IdsM\_01031] Sampling Filter** *Upstream requirements:* [RS\\_Ids\\_00330](#page-15-8)

not dropped and the counter is reset to 0.

*Upstream requirements:* [RS\\_Ids\\_00330](#page-15-8)

forwarded.c

dIf [IdsM](#page-8-2) evaluates the Block State Filter and the current block state equals one of the

**[SWS\_IdsM\_01024]** dThe **block state** filter shall forward the [SEv](#page-8-4) to the next filter in the chain if the current state is not part of the list. In case this is the last filter in the

Note: The possible States that can be contained in the filter are described in [IdsM-](#page-144-1)[BlockState](#page-144-1). The [BswM](#page-8-15) reports the current [IdsM](#page-8-2) state with the service [IdsM\\_-](#page-71-3) [BswM\\_StateChanged](#page-71-3) using the symbolic name of the [IdsM](#page-8-2) Block State Identifier

The [BswM](#page-8-15) has knowledge of the [IdsM](#page-8-2) States available in the configuration by having a

The sampling filters forward only certain events out of all incoming security events.

dIf [IdsM](#page-8-2) evaluates the sampling filter for a [SEv](#page-8-4), [IdsM](#page-8-2) shall drop all the [SEv](#page-8-4)s but every *nth*, where n is defined in [IdsMNthParameter](#page-119-1). Forwarding of [SEv](#page-8-4)s starts with the

An implementation will typically maintain one counter that will be incremented when an [SEv](#page-8-4) of given type is evaluated by the sampling filter. If the counter equals n the [SEv](#page-8-4) is

d[IdsM](#page-8-2) shall initialize the sampling filter for a [SEv](#page-8-4) so that the first received [SEv](#page-8-4) is

36 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**[SWS\_IdsM\_01030]** dThe [IdsM](#page-8-2) shall provide **Forward Every Nth** filter.c

states referenced by [IdsMBlockState](#page-144-1), then [IdsM](#page-8-2) shall drop the [SEv](#page-8-4).c

Manager

Example: [IdsMNthParameter](#page-119-1) is set to 3 for a certain event type, then [SEv](#page-8-4)s 1, 4, 7,

**[SWS\_IdsM\_01033]** dThe forwarding of the [SEv](#page-8-4)s by the **Forward Every Nth filter**

**[SWS\_IdsM\_01034]** dIf the [IdsM](#page-8-2) receives a [SEv](#page-8-4) with a count greater than 1 via the functions [IdsM\\_SetSecurityEventWithCount](#page-67-2) or [IdsM\\_SetSecurityEven](#page-67-3)[tWithCountContextData](#page-67-3), the aggregated count value of the filter may be greater than the configured threshold n. In this case, the SEv shall be forwarded containing

All [SEv](#page-8-4) of a given type occurring within a configured time interval are aggregated into one [SEv](#page-8-4) with an additional counter information attached that indicates how often the

dThe parameter [IdsMEventAggregationTimeInterval](#page-121-0) shall represent the dura-

**[SWS\_IdsM\_01042]** dThe **aggregation** filter shall forward a [SEv](#page-8-4) with the sum of the [SEv](#page-8-4)'s counters processed in an interval. Considering the configuration for a specific

[tionTimeInterval](#page-121-0), the filter shall count the number of events of the same ID j

dThe aggregation filter shall not forward (i.e., to the next filter) any incoming [SEv](#page-8-4) during

37 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

tion of the interval during which [SEv](#page-8-4)s of the given type shall be aggregated.c

the aggregated count value that may exceed the configured threshold n.c

**[SWS\_IdsM\_01040]** dThe [IdsM](#page-8-2) shall provide an **aggregation** filter.c

<span id="page-36-2"></span>**[SWS\_IdsM\_01041] Configuration of Event Aggregation Filter**

[SEv](#page-8-4), of the aggregation filter's time interval with value l<sup>j</sup>

<span id="page-36-3"></span>**[SWS\_IdsM\_01043] No Event Forwarding During Interval**

received during a single aggregation time interval ljc

... will be forwarded by the [IdsM](#page-8-2) (1 describing the first [SEv](#page-8-4) reported after reset).

shall be done without modification of SEv data.c

e.g. Counter remains with the original value.

<span id="page-36-0"></span>**7.6.3 Aggregation Filters**

event occurred in the time interval.

<span id="page-36-1"></span>**7.6.3.1 Event Aggregation Filter**

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

the aggregation interval.c

Manager

AUTOSAR CP R24-11

for [IdsMEventAggrega-](#page-121-0)

At the end of each aggregation interval, the aggregation filter shall implement the fol-

dIf no [SEv](#page-8-4) of the same event type has been received by the aggregation filter in the

dIf one or more [SEv](#page-8-4) of the same event type have been received by the aggregation filter in the past aggregation interval, a [SEv](#page-8-4) shall be forwarded to the next filter in the

dIf the [SEv](#page-8-4) is forwarded to the next filter in the filter chain, the count parameter of the [SEv](#page-8-4) shall equal the sum of all count parameters of all [SEv](#page-8-4)s of given event type

dIf the [SEv](#page-8-4) is forwarded to the next filter in the filter chain and if [IdsMContextData-](#page-121-1)[SourceSelector](#page-121-1) equals IDSM\_FILTERS\_CTX\_USE\_FIRST, then the context data shall equal the first context data of an [SEv](#page-8-4) of given type that has been received at the

dIf the [SEv](#page-8-4) is forwarded to the next filter in the filter chain and if [IdsMContextData-](#page-121-1)[SourceSelector](#page-121-1) equals IDSM\_FILTERS\_CTX\_USE\_LAST, then the context data shall equal the last context data of an [SEv](#page-8-4) of given type that has been received at

dIf the [SEv](#page-8-4) is forwarded to the next filter in the filter chain, the timestamp shall be taken from the same [SEv](#page-8-4) from which the context data comes from (configured in

38 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

lowing logic for each [Security Event Type](#page-9-5):

<span id="page-37-0"></span>**[SWS\_IdsM\_01044] End of Interval: No Event**

past aggregation interval, no action shall be taken.c

<span id="page-37-1"></span>**[SWS\_IdsM\_01045] End of Interval: One or More Events**

processed by the aggregation filter in the past time interval.c

<span id="page-37-3"></span>**[SWS\_IdsM\_01047] End of Interval: First Context Data**

<span id="page-37-4"></span>**[SWS\_IdsM\_01048] End of Interval: Last Context Data**

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

*Upstream requirements:* [RS\\_Ids\\_00340](#page-15-9)

[IdsMContextDataSourceSelector](#page-121-1) ).c

aggregation filter in the past time interval.c

the aggregation filter in the past time interval.c

<span id="page-37-5"></span>**[SWS\_IdsM\_01049] End of Interval: Timestamp**

<span id="page-37-2"></span>**[SWS\_IdsM\_01046] End of Interval: Count**

chain.c

Manager

**[SWS\_IdsM\_01050]** dThe time interval for each aggregation filter [IdsMEventAggre](#page-121-0)[gationTimeInterval](#page-121-0) shall be a multiple of the main function period [IdsMMain-](#page-98-0)

**[SWS\_IdsM\_01051]** dThe counting of the time interval for the aggregation filter [IdsMEventAggregationTimeInterval](#page-121-0) shall start with the first call of the main

Figure [7.6](#page-38-1) shows an example of the behavior of the aggregation filter for EventId23,

OnEventAggregationTimer() OnEventAggregationTimer() OnEventAggregationTimer()

num\_timer\_calls 0 1 2 3

Tmin

**Figure 7.6: Example of aggregation filter**

39 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

num\_timer\_calls 1 2 3

num\_timer\_calls 1 2 3

EndOfAggregationIntervalReached(23)

forward({event\_id=23, count=3, context\_data ={0x42}})

t

Event({event\_id=23, count=1, context\_data ={0x42}})

Event({event\_id=23, count=1, context\_data={0x11}})

l <sup>23</sup> = 3

<span id="page-38-1"></span>t23

**[SWS\_IdsM\_01060]** dThe [IdsM](#page-8-2) shall provide a **threshold** filter.c

[FunctionPeriod](#page-98-0).c

with *use last* context data source:

0

Incoming Events:

0

: Minimal interval (in units of �me)

<span id="page-38-0"></span>**7.6.3.2 Event Threshold Filter**

: Aggrega�on interval length of the event with the ID j (in mul�ples of ) : Aggrega�on interval length of the event with the ID j (in units of �me)

Event ID 23:

Outgoing Events:

Tmin l j tj

Event({event\_id=23, count=1, context\_data ={0x47}})

Tmin

function.c

Manager

<span id="page-39-0"></span>**[SWS\_IdsM\_01061] Event Dropping Below Threshold**

<span id="page-39-1"></span>**[SWS\_IdsM\_01062] Event Forwarding Above Threshold**

dThe threshold filter shall drop an [SEv](#page-8-4) of given type if the sum of count parameters of all [SEv](#page-8-4)s of given type that were processed by the event threshold filter in the current threshold interval is smaller than the configured parameter [IdsMEventThreshold-](#page-123-0)

dThe threshold filter shall forward an [SEv](#page-8-4) of given type if the sum of count parameters of all [SEv](#page-8-4)s of given type that were processed by the event threshold filter in the current threshold interval is equal to or greater than the configured parameter [IdsMEvent-](#page-123-0)

Considering the configuration for a specific SEv, of the threshold filter l<sup>j</sup>

[IdsMEventThresholdTimeInterval](#page-123-1), and a threshold number p for [IdsMEvent-](#page-123-0)[ThresholdNumber](#page-123-0), the filter shall count the incoming [SEv](#page-8-4)s with the same ID j received during a single aggregation time interval l<sup>j</sup> and drops the first p − 1 events. All further incoming [SEv](#page-8-4)s (equal or greater than p) shall be immediately forwarded until

**[SWS\_IdsM\_01063]** dThe counter of the events shall reset every time the threshold

**[SWS\_IdsM\_01064]** dThe configured time interval for each threshold filter [IdsMEventThresholdTimeInterval](#page-123-1) shall be a multiple of the [IdsMMainFunc-](#page-98-0)

**[SWS\_IdsM\_01065]** dThe counting of the time interval for the threshold filter [IdsMEventThresholdTimeInterval](#page-123-1) shall start with the first call of the main func-

Figure [7.7](#page-40-4) shows an example of the behavior of the aggregation filter for EventId47,

40 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Upstream requirements:* [RS\\_Ids\\_00350](#page-15-10)

*Upstream requirements:* [RS\\_Ids\\_00350](#page-15-10)

.

with time interval equals 2 and threshold number equals 3:

[ThresholdNumber](#page-123-0).c

the end of the interval l<sup>j</sup>

interval expires.c

[tionPeriod](#page-98-0).c

tion.c

[Number](#page-123-0).c

Manager

for

Event({event\_id=47, count=1, context\_data ={0xAA}})

forward(…) forward(…)

Event({event\_id=47, count=1, context\_data ={0x23}})

Incoming Events:

p47 = 3 l <sup>47</sup> = 3

Outgoing Events:

Counter Resets:

pj l j

: Threshold for event ID

<span id="page-40-0"></span>**7.6.4 Rate Limitation Filters**

*j*

Event({event\_id=47, count=1, context\_data ={0x11}})

: Thresholding interval length of the event with the ID (in mul�ples of T )

sinks. These are filters specific to an [IdsM](#page-8-2) Instance.

can lead to dropping the [QSEv](#page-8-8) from transmission to the [IdsR](#page-8-12).c

fies a limit in number of [SEv](#page-8-4)s and an interval in milliseconds.c

<span id="page-40-2"></span>**[SWS\_IdsM\_01070] Rate and Traffic Limitation**

*Upstream requirements:* [RS\\_Ids\\_00511](#page-15-11)

<span id="page-40-1"></span>**7.6.4.1 Event Rate Limitation**

<span id="page-40-3"></span>**[SWS\_IdsM\_01081] Rate Limitation** *Upstream requirements:* [RS\\_Ids\\_00511](#page-15-11)

in [IdsMRateLimitationMaximumEvents](#page-107-1).c

thresholding interval 1 for event ID 47

Event({event\_id=47, count=1, context\_data ={0x42}})

0 1 2 3 4

0 1 2 3 4

**Figure 7.7: Example of threshold filter**

The rate limitation filters establish a maximum number of forwarded events in order to keep resources and avoid flooding of the system or network when reporting to the

dBefore sending a [QSEv](#page-8-8) to the [IdsR](#page-8-12), [IdsM](#page-8-2) shall apply rate and traffic limitation that

**[SWS\_IdsM\_01080]** dThe [IdsM](#page-8-2) shall provide a **rate limitation** filter. This filter speci-

d[IdsM](#page-8-2) shall drop a [QSEv](#page-8-8) from transmission, if its transmission would cause the number of [QSEv](#page-8-8)s transmitted in the current interval ( specified in [IdsMRateLimita](#page-108-1)[tionTimeInterval](#page-108-1)), to exceed the maximum number of transmission, configured

41 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-40-4"></span>*j* min

Event({event\_id=47, count=1, context\_data ={0x33}})

Event({event\_id=47, count=1, context\_data ={0x55}})

OnThresholdTimer() OnThresholdTimer()

thresholding interval 2 for event ID 47

Manager

AUTOSAR CP R24-11

num\_timer\_calls

num\_timer\_calls

**[SWS\_IdsM\_01082]** dThe time interval for the event rate limitation filter [IdsMRate-](#page-108-1)[LimitationTimeInterval](#page-108-1) shall be a multiple of the main function period [IdsM-](#page-98-0)

Note: This filter is not specific to a single SEv but it applies to all events handled by the

**[SWS\_IdsM\_01090]** dThe [IdsM](#page-8-2) shall provide a **traffic limitation** filter. This filter spec-

d[IdsM](#page-8-2) shall drop a [QSEv](#page-8-8) from transmission, if its transmission would cause the number of bytes transmitted in the current interval (specified in [IdsMTrafficLimitation-](#page-110-1)[TimeInterval](#page-110-1)), to exceed the maximum number of bytes, configured in [IdsMTraf-](#page-109-0)

**[SWS\_IdsM\_01092]** dThe time interval for the traffic limitation filter [IdsMTraffi](#page-110-1)[cLimitationTimeInterval](#page-110-1) shall be a multiple of the main function period [IdsM-](#page-98-0)

**[SWS\_IdsM\_01093]** dThe [IdsM](#page-8-2) shall reset the byte counter to 0 when the interval

**[SWS\_IdsM\_01094]** dIn case the number of bytes trying to be sent during a time period exceeds the maximum number of transmitted bytes [IdsM-](#page-109-0)[TrafficLimitationMaximumBytes](#page-109-0), The [IdsM](#page-8-2) shall trigger the internal SEv

Timestamps are optional and can be provided to the [IdsM](#page-8-2) in different ways and it shall be globally configured for all the [QSEv](#page-8-8)s. The feature enables the ability to have a

42 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

IDSM\_INTERNAL\_EVENT\_TRAFFIC\_LIMITATION\_EXCEEDED if configured.c

Please refer to [\[SWS\\_IdsM\\_91015\]](#page-28-1) for the internal security events.

[MainFunctionPeriod](#page-98-0).c

current [IdsM](#page-8-2) instance.

<span id="page-41-0"></span>**7.6.4.2 Traffic Limitation**

ifies a limit in bytes and an interval in milliseconds.c

[IdsMTrafficLimitationTimeInterval](#page-110-1) expires.c

<span id="page-41-2"></span>**[SWS\_IdsM\_01091] Traffic Limitation** *Upstream requirements:* [RS\\_Ids\\_00511](#page-15-11)

[ficLimitationMaximumBytes](#page-109-0).c

[MainFunctionPeriod](#page-98-0).c

<span id="page-41-1"></span>**7.7 Timestamp**

timestamp linked to a [SEv](#page-8-4).

Manager

The timestamp can be provided by a **smart sensor** or it shall be fetched from a chosen

The origin of the timestamp can be chosen between: the one recorded by the application (custom timestamp) or an internal AUTOSAR timer from the Synchronized Time-Base Manager ([StbM](#page-8-29)). Detailed timestamp information can be found in: Specification

**[SWS\_IdsM\_01100]** dThe [IdsM](#page-8-2) shall be able to add an additional **[IDS](#page-8-3) Message Timestamp** field to the [QSEv](#page-8-8). The timestamp feature is optional and shall be acti-

**[SWS\_IdsM\_01101]** dIn case the [SEv](#page-8-4)s do not contain the optional information of a timestamp (the sensor does not include it when it reports a SEv to the IdsM), the [IdsM](#page-8-2) shall request the timestamp information from the configured source in [IdsMTimes-](#page-111-0)

**[SWS\_IdsM\_01104]** dThe option **AUTOSAR** in [IdsMTimestampOption](#page-111-0) shall enable the timestamp feature and determines that the source of the timestamp is the

**[SWS\_IdsM\_01105]** dThe option **Custom** in [IdsMTimestampOption](#page-111-0) shall enable the timestamp feature and determines that the source of the timestamp is provided by

<span id="page-42-1"></span>**[SWS\_IdsM\_01111]** dIf the option **Custom** in [IdsMTimestampOption](#page-111-0) is enabled, the [IdsM](#page-8-2) shall use the Client Server Interface [IdsM\\_CustomTimestamp](#page-86-1) with the operation [Get](#page-86-2), which the application shall implement, to request a timestamp from the

dIf the parameter [IdsMTimestampSupport](#page-99-0) equals FALSE, the timestamp feature is disabled and [IdsM](#page-8-2) shall not add a timestamp to a [QSEv](#page-8-8). The [IdsM](#page-8-2) shall ignore timestamps provided via the timestamp parameter of the event reporting interface.c

43 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

vated and configured globally for all [QSEv](#page-8-8)s with [IdsMTimestampOption](#page-111-0).c

AUTOSAR [StbM](#page-8-29) module by calling the function StbM\_GetCurrentTime.c

See [9.2](#page-92-1) for the interaction of the [IdsM](#page-8-2) with the [StbM](#page-8-29) as time stamp source.

See [9.3](#page-93-0) for the interaction of the [IdsM](#page-8-2) with the [SW-C](#page-8-6) as timestamp source.

The format of the timestamp to be added is specified in [\[4\]](#page-10-6).

[SW-C](#page-8-6) via the *Require Port CustomTimestamp*.c

<span id="page-42-0"></span>**[SWS\_IdsM\_01106] Timestamps are optional**

*Upstream requirements:* [RS\\_Ids\\_00502](#page-15-12)

**timestamp origin**.

[tampOption](#page-111-0).c

the application software.c

of Intrusion Detection System Protocol [\[4\]](#page-10-6).

Manager

<span id="page-43-0"></span>**[SWS\_IdsM\_01107] Timestamps provided by the stack**

dIf [IdsMTimestampOption](#page-111-0) is set to "'AUTOSAR"' and the SEv is reported without a timestamp parameter, then [IdsM](#page-8-2) shall add a timestamp from the [StbM](#page-8-29) to the stored

dIf the timestamp feature is enabled and the SEv is reported with a timestamp parameter via the services [IdsM\\_SetSecurityEventWithTimestampCount](#page-68-1) or [IdsM\\_-](#page-69-1) [SetSecurityEventWithTimestampCountContextData](#page-69-1), then [IdsM](#page-8-2) shall use this

dIf the [timestamp](#page-9-3) feature is enabled and the [SEv](#page-8-4) is reported without a [timestamp](#page-9-3) parameter, then [IdsM](#page-8-2) shall set the option bit for the [timestamp](#page-9-3) in protocol header to

The below table summarizes the presence and the source of the timestamp in the IDS

Timestamp included in the IDS message

protocol header bit reset

protocol header bit reset

protocol header bit reset

IDS message contains the timestamp fetched from the configured IdsMTimestampOption. The timestamp source coded as "Custom" or "AUTOSAR" depending

IdsMTimestampOption.

on

5

44 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-43-1"></span>**[SWS\_IdsM\_01108] Timestamp provided via event reporting interface**

provided timestamp parameter for transmission or storage of the [QSEv](#page-8-8).c

<span id="page-43-2"></span>**[SWS\_IdsM\_01112] Timestamp not provided via event reporting interface.**

*Upstream requirements:* [RS\\_Ids\\_00503](#page-15-13)

*Upstream requirements:* [RS\\_Ids\\_00503](#page-15-13)

*Upstream requirements:* [RS\\_Ids\\_00503](#page-15-13)

0 before the transmission or storage of the [QSEv](#page-8-8).c

0 - The container IdsMTimestamp is not configured 1 - The container IdsMTimestamp is configured to use AR or custom timestamp

source

**IdsMTimestamp IdsMTimestamp-**

0 0 0 Not included,

0 0 1 (Default) Not included,

0 1 0 Not included,

0 1 1 Yes.

**Support**

0 - The parameter IdsMTimestampSupport is set to FALSE 1 - The parameter IdsMTimestampSupport is set to TRUE

and transmitted [QSEv](#page-8-8)s.c

message.

**Timestamp reported**

API

0 - Timestamp not provided by sensor over SEv reporting

1 - Timestamp provided over SEv reporting API

Manager

AUTOSAR CP R24-11

Requirement trace

[\[SWS\\_IdsM\\_01106\]](#page-42-0)

[\[SWS\\_IdsM\\_01112\]](#page-43-2)

[\[SWS\\_IdsM\\_01106\]](#page-42-0)

[\[SWS\\_IdsM\\_01111\]](#page-42-1)

Timestamp included in the IDS message

protocol header bit reset

IDS message contains the timestamp received over the SEv reporting interface. The timestamp source is coded as "Custom".

protocol header bit reset

4

[IDS message](#page-9-9) contains the [timestamp](#page-9-3) received over the [SEv](#page-8-4) reporting interface.

dIf [IdsMTimestampOption](#page-111-0) is set to "'Custom"', and the [SEv](#page-8-4) is reported without a timestamp parameter, then [IdsM](#page-8-2) shall request a timestamp from the application via the [TimestampProvider](#page-9-10) callback and add the received timestamp to the [QSEv](#page-8-8).c

dIf the [SEv](#page-8-4) is reported with a timestamp parameter, then [IdsM](#page-8-2) shall truncate this value by the 2 most-significant bits, i.e., only keep the 62 least-significant bits for further use.c

Please note that while the [TimestampProvider](#page-9-10) [API](#page-8-1) is specified, the integration and

It is possible that the report event function is called in an order that does not match with the timestamp provided, i.e., the later call contains an older timestamp. This means that the persisted and transmitted events may contain timestamps that are not necessarily

<span id="page-44-2"></span>**[SWS\_IdsM\_01113] Timestamp Support** dIf the parameter [IdsMTimestampSup](#page-99-0)[port](#page-99-0) equals TRUE, the timestamp feature is enabled. Note: It is not mandatory to

45 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

configure [IdsMTimestampOption](#page-111-0) when [IdsMTimestampSupport](#page-99-0) is TRUE.c

configuration of the [TimestampProvider](#page-9-10) remains stack-vendor specific.

**IdsMTimestamp IdsMTimestamp-**

1 0 0 Not included,

1 1 0 Not included,

<span id="page-44-1"></span>**[SWS\_IdsM\_01110] Truncation of timestamp parameter**

The timestamp source is coded as "Custom" [\[SWS\\_IdsM\\_01108\]](#page-43-1).

<span id="page-44-0"></span>**[SWS\_IdsM\_01109] Timestamp provided via application software**

1 0 1 Yes.

1 1 1 Yes.

0 - The container IdsMTimestamp is not configured 1 - The container IdsMTimestamp is configured to use AR or custom timestamp

source

*Upstream requirements:* [RS\\_Ids\\_00503](#page-15-13)

*Upstream requirements:* [RS\\_Ids\\_00503](#page-15-13)

ordered.

**Support**

0 - The parameter IdsMTimestampSupport is set to FALSE 1 - The parameter IdsMTimestampSupport is set to TRUE

**Timestamp reported**

API

0 - Timestamp not provided by sensor over SEv reporting

1 - Timestamp provided over SEv reporting API

Manager

AUTOSAR CP R24-11

Requirement trace

[\[SWS\\_IdsM\\_01106\]](#page-42-0)

[\[SWS\\_IdsM\\_01108\]](#page-43-1)

[\[SWS\\_IdsM\\_01106\]](#page-42-0)

<span id="page-45-0"></span>**7.8 Reporting and Persistence of SEVs**

processing [filter chain](#page-9-6) are considered [QSEv](#page-8-8)s.

*Description*

ID.

components of a QSEv are listed in this table

Intrusion Detection System Protocol].

Intrusion Detection System Protocol]

same sensor within an [ECU](#page-8-9).

*"Classic Platform* [IdsM](#page-8-2) *instance"* at most.

Count Represents the number of [IdsM](#page-8-2) calls which have led to the current

destination of a [QSEv](#page-8-8) is called **data sink**.

<span id="page-45-1"></span>**7.8.1 Structure Of QSEVs**

<span id="page-45-2"></span>**[SWS\_IdsM\_01200]** d

*QSEv*

ID.

ID

c

*component*

Protocol Version and Header.

[IdsM](#page-8-2) Instance

Sensor Instance

Security Event Definition ID [SEv](#page-8-4) Definition ID

Once the filter chain has processed the incoming [SEv](#page-8-4)s, the resulting [event](#page-9-1)s from the

Only [QSEv](#page-8-8)s are further handled by the on-board IDS. These [QSEv](#page-8-8)s can be either persisted in memory, sent to another ECU, or both depending on the configuration. The

[IdsM](#page-8-2) Protocol specific fields described in the [\[4,](#page-10-6) Specification of

Specifies the [IdsM](#page-8-2) Instance where the event originated from. This [IdsM](#page-8-2) ID corresponds to the [ECU](#page-8-9) of origin, as each [ECU](#page-8-9) contains one

Identifies the sensor instance in case there are several instances of the

Specifies the type of event. Every [SEv](#page-8-4) type is identified with a unique

Note: Filters like Event Aggregation may combine several [event](#page-9-1)s into

event. When an event is created, the counter shall be set to 1.

[IDS](#page-8-3). This is an optional field depending on the configuration and

a single one. For more details see the aggregation filter.

Timestamp Optional. Time of occurrence of a The [SEv](#page-8-4) recorded by a smart sensor

The QSEvs shall have a defined structure independent of the sink it is being sent to. The

For further details of the [IdsM](#page-8-2) Message structure refer to the [\[4,](#page-10-6) Specification of

46 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Context Data Contains additional binary data which semantics are opaque to the

Signature Optional. Contains the signature of the [SEv](#page-8-4), calculated over the

and forwarded to the [IdsM](#page-8-2) Module.

filtering of the corresponding [SEv](#page-8-4)s.

complete [IdsM](#page-8-2) message.

Manager

**[SWS\_IdsM\_01201]** dThe configuration of a [SEv](#page-8-4) [IdsMEvent](#page-134-1) shall contain a list of

d[IdsM](#page-8-2) shall use the IDS protocol version 1 to generate the [QSEv](#page-8-8) for [security](#page-9-1) [event](#page-9-1)s that were reported with [context data](#page-8-7) over the deprecated services [IdsM\\_SetSecurityEventWithContextData](#page-66-1), [IdsM\\_SetSecurityEventWith-](#page-69-1)[TimestampCountContextData](#page-69-1) and [IdsM\\_SetSecurityEventWithCountCon-](#page-67-3)

<span id="page-46-5"></span>**[SWS\_IdsM\_01213] New Reporting API** d[IdsM](#page-8-2) shall use the newest IDS protocol version to generate the [QSEv](#page-8-8) for [security event](#page-9-1)s that were reported with the service

**[SWS\_IdsM\_01202]** dThe [IdsM](#page-8-2) shall provide the functionality for forwarding qualified

**Note:** The transmission of [QSEv](#page-8-8) to the backend (for use cases like off-board analysis) is supported by the [IdsM](#page-8-2) concept but performed by another component ([IdsR](#page-8-12)). Consult the [\[4,](#page-10-6) Specification of Intrusion Detection System Protocol] for the different

dThe [IdsM](#page-8-2) shall be able to use the sink [IdsR](#page-8-12) for the configured [event](#page-9-1)s. The [IdsM-](#page-138-1)[SinkIdsR](#page-138-1) indicates that the corresponding [QSEv](#page-8-8) shall be sent via [PduR](#page-8-19) in a **[IDS](#page-8-3)**

<span id="page-46-2"></span>**[SWS\_IdsM\_01209] Enable/Disable QSEv Transmission** d[IdsM](#page-8-2) shall support enabling and disabling the forwarding of [qualified security event](#page-9-7)s to the sink

<span id="page-46-3"></span>**[SWS\_IdsM\_01210] Transmission State** dThe [IdsM](#page-8-2) shall be informed by the [BswM](#page-8-15) module about the transmission state with the callback service [IdsM\\_Transmission-](#page-76-2)[SetState](#page-76-2). This information shall be used when a QSEv is generated for transmis-

47 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[IdsR](#page-8-12) during run-time over the API [IdsM\\_TransmissionSetState](#page-76-2) .c

on-board security [event](#page-9-1)s [QSEv](#page-8-8)s to other ECUs via the [PduR](#page-8-19) module.c

message formats available for the transport of the event frame.

**data sinks** which are used for the resulting [QSEv](#page-8-8).c

<span id="page-46-4"></span>**[SWS\_IdsM\_01212] Deprecated Reporting API**

*Status:* DRAFT

[textData](#page-67-3).c

sion.c

[IdsM\\_ReportSecurityEvent](#page-65-3).c

<span id="page-46-0"></span>**7.8.2 Propagation of QSEvs: IdsR Sink**

<span id="page-46-1"></span>**[SWS\_IdsM\_01203] QSEv transmission**

Message to the communication network.c

*Upstream requirements:* [RS\\_Ids\\_00510](#page-15-14)

Manager

<span id="page-47-2"></span>**[SWS\_IdsM\_01211] Transmission ON** d[IdsM](#page-8-2) shall forward [QSEv](#page-8-8)s to the sink [IdsR](#page-8-12)

[IdsM](#page-8-2) can optionally protect the authenticity of [QSEv](#page-8-8)s using cryptographic signatures generated by the [Csm](#page-8-30) in conjunction with the crypto stack. It can be used to ensure authenticity as well as to prove integrity of signed messages from the [IdsM](#page-8-2) via all

dThe [IdsM](#page-8-2) shall be able to attach a cryptographic signature, with the same data format, to each [QSEv](#page-8-8). The signature feature is optional and shall be activated or deactivated globally for all [QSEv](#page-8-8)s with the presence of a configured [Csm](#page-8-30) Job referenced by the

**[SWS\_IdsM\_01205]** dThe IdsM's Csm Job [IdsMSignatureLength](#page-112-1) shall define the length in bytes of the signature calculated by the crypto services. It shall be configured

The IdsM's [Csm](#page-8-30) Job [IdsMCsmJobReference](#page-113-1) has two different types of signature processing: synchronous and asynchronous. This processing is configured in the Csm Job Primitive linked to the [Csm](#page-8-30) Job, and determines the internal handling of the [IdsM](#page-8-2)

**[SWS\_IdsM\_01206]** dIn order to generate a signature by a [Csm](#page-8-30) job [IdsMCsmJobRef](#page-113-1)[erence](#page-113-1), the signature generation shall be triggered by calling the [Csm](#page-8-30) function Csm\_-

**[SWS\_IdsM\_01207]** dIf the signature is generated by a synchronous [Csm](#page-8-30) job [IdsMC](#page-113-1)[smJobReference](#page-113-1), when the function Csm\_SignatureGenerate returns, the signa-

**[SWS\_IdsM\_01208]** dIf the signature is generated by an asynchronous [Csm](#page-8-30) job [IdsM-](#page-113-1)[CsmJobReference](#page-113-1), the IdsM shall be informed about the generation of the signature

Note that the callback function [IdsM\\_CsmNotification](#page-76-3) shall be configured in the Csm Module as a Csm job primitive callback for the Csm Job configured for the [IdsM](#page-8-2).

48 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

by [Csm](#page-8-30) via the Csm notification callback function [IdsM\\_CsmNotification](#page-76-3).c

communication systems until reaching the Backend or [SOC](#page-8-13) (End2End-Security).

only when the transmission is enabled [IDSM\\_TRANSMISSION\\_STATE\\_ON](#page-62-3).c

<span id="page-47-0"></span>**7.8.2.1 Authenticity of QSEvs: Signature**

<span id="page-47-1"></span>**[SWS\_IdsM\_01204] Signing QSEv** *Upstream requirements:* [RS\\_Ids\\_00505](#page-15-15)

when the signature feature is activated.c

[IdsMCsmJobReference](#page-113-1).c

for the signature.

SignatureGenerate.c

ture shall be immediately available.c

Manager

Since the [signature](#page-9-11) is used for all [QSEv](#page-8-8)s, i.e. independent of their sink configurations, the [signature](#page-9-11) shall be generated before the [QSEv](#page-8-8) is distributed to its config-

Over which data the signature shall be computed and how the signature shall be included in the IDS Message Structure, is specified in [\[4,](#page-10-6) Specification of Intrusion

The sensors coming from a [SW-C](#page-8-6) or application have the option to transmit additional information to the [IdsM](#page-8-2). This option can be chosen individually per [SEv](#page-8-4) under the parameter [IdsMAdditionalParameterOption](#page-8-31) . It is possible to choose between having no additional information, report a counter and report a counter with timestamp.

**[SWS\_IdsM\_01300]** dA [SEv](#page-8-4)s reported by a [SW-C](#page-8-6) shall define a maximum number of bytes for the transmission of the context data.[IdsMEventMaxContextDataSize](#page-142-0).c

Note: a limitation for the number of bytes used between the [IdsM](#page-8-2) and the [RTE](#page-8-20) when forwarding context data of the corresponding security event, helps to avoid the waste of resources caused by the copying of data done by the [RTE](#page-8-20). With this limit, the size of data being copied can be tailored to the actual or similar amount of bytes that are

dThe [SW-C](#page-8-6) Service Port Interface shall not provide additional information other than the optional [context data](#page-8-7) when the option **None** is configured in [IdsMAddition-](#page-8-31)

dThe [SW-C](#page-8-6) Service Port Interface shall be extended by the parameter count when the

dThe [SW-C](#page-8-6) Service Port Interface shall be extended by the parameters count and timestamp when the option **CountTimestamp** is configured in [IdsMAdditional-](#page-8-31)

49 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

option **Count** is configured in [IdsMAdditionalParameterOption](#page-8-31).c

<span id="page-48-3"></span>**[SWS\_IdsM\_01303] Additional Interface Option: Count and timestamp**

ured sinks.

being sent.

*Status:* OBSOLETE

*Status:* OBSOLETE

*Status:* OBSOLETE

[ParameterOption](#page-8-31).c

[alParameterOption](#page-8-31).c

Detection System Protocol].

<span id="page-48-0"></span>**7.8.2.2 IDS Service Interface Options**

<span id="page-48-1"></span>**[SWS\_IdsM\_01301] No additional Interface Option**

<span id="page-48-2"></span>**[SWS\_IdsM\_01302] Additional Interface Option: Count**

Manager

<span id="page-49-1"></span>**[SWS\_IdsM\_01304] NULL-Pointer valid for parameter for ContextData-Pointer** dFor an [IdsMExternalEventId](#page-136-0), when [IdsMEventMaxContextDataSize](#page-142-0) is zero and the [IdsMExternalEventId](#page-136-0) is in range 0x8000 - 0xFFFE, [IdsM](#page-8-2) shall offer a service interface for reporting the [security event](#page-9-1) with a possibility to provide [NULL\\_-](#page-9-12) [PTR](#page-9-12) to the [contextDataPtr](#page-80-0) argument as specified in [IdsMService\\_{EventName}.](#page-78-3)c

<span id="page-49-2"></span>**[SWS\_IdsM\_01305] NULL-Pointer valid for parameter for Timestamp-Pointer** dFor an [IdsMExternalEventId](#page-136-0), when [IdsMEventEnableTimestampReporting](#page-142-1) is False and the [IdsMExternalEventId](#page-136-0) is in range 0x8000 - 0xFFFE, [IdsM](#page-8-2) shall offer a service interface for reporting the [security event](#page-9-1) with a possibility to provide [NULL\\_PTR](#page-9-12) to the [timestampPtr](#page-80-1) argument as specified in [IdsMService\\_{Event](#page-78-3)

The [IdsM](#page-8-2) shall calculate the **total size of the data to be transmitted**, depending on the size of the underlying **"Bus-[PDU](#page-8-32) length"**, the [IDS](#page-8-3) Message will be sent in different protocol types: interface ([IF](#page-8-33)) or transport protocol ([TP](#page-8-34)). Note that the total size of the

**[SWS\_IdsM\_01400]** dThe [IdsM](#page-8-2) shall send its data via a interface [PDU](#page-8-32) ([IF](#page-8-33)-[PDU](#page-8-32)) if the complete [IDS](#page-8-3) Message with its additional [IDS](#page-8-3) *Message Signature*, if available, fits in

**[SWS\_IdsM\_01401]** dOtherwise, if the data does not fit in a single [IF](#page-8-33)-[PDU](#page-8-32) frame, it shall be send via transport protocol using [TP](#page-8-34)-[PDU](#page-8-32)s. Configured in: [IdsMTpTxPdu](#page-127-1).c

The [IdsM](#page-8-2) does not receive data from the network, thus, it does not need the implementation of the reception services needed by the interface and transport protocols.

**[SWS\_IdsM\_01498]** dAfter the [IdsM](#page-8-2) has processed the [SEv](#page-8-4)s, the resulting [QSEv](#page-8-8)s which have passed the filtering and have the [IdsMSinkIdsR](#page-138-1) configured, shall be

50 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

data to be transmitted includes all mandatory and optional fields :

[Name}.](#page-78-3)c

<span id="page-49-0"></span>**7.8.2.3 Transmission Protocols**

**–** Timestamp (optional)

**–** Context Data (optional)

• [IdsM](#page-8-2) Message Signature (optional)

a single Bus-[PDU](#page-8-32). Configured in: [IdsMIfTxPdu](#page-125-1).c

transmitted using the service PduR\_IdsMTransmit.c

• [IDS](#page-8-3) Message

**Services for Reception**

**Services for Transmission**

Manager

**[SWS\_IdsM\_01499]** d[IdsM](#page-8-2) shall not call PduR\_IdsMTransmit again before [IdsM\\_-](#page-71-2)

**[SWS\_IdsM\_01500]** dThe [IdsM](#page-8-2) shall receive the confirmation for the complete transmission of the IF upper layer Tx-Pdu by the [PduR](#page-8-19) Module with the service [IdsM\\_Tx-](#page-72-2)

When using the transport protocol ([TP](#page-8-34)) for transmission of a segmented PDU, the

**[SWS\_IdsM\_01501]** dThe [IdsM](#page-8-2) shall be able to transmit segmented [PDU](#page-8-32)s with the service [IdsM\\_CopyTxData](#page-64-1). The function shall be called several times, each call to this function shall transmit a segment of the Tx-[PDU](#page-8-32), until it has been completely sent.c

**[SWS\_IdsM\_01502]** dThe [IdsM](#page-8-2) shall receive the confirmation of the transmission of a segmented [PDU](#page-8-32) by the [PduR](#page-8-19) Module with the service [IdsM\\_TpTxConfirmation](#page-71-2).c

In order to use [Dem](#page-8-11) as a sink to [IdsM](#page-8-2), the user must provide sufficient configuration, namely, [IdsMDemEventReference](#page-139-0) and [IdsMSinkDem](#page-138-0). The [Dem event](#page-8-35) referenced over [IdsMDemEventReference](#page-139-0) is configured to have a callback to [IdsM\\_DemRead-](#page-75-1)[QSEv](#page-75-1) and sufficient freeze frame size to accept the [QSEv](#page-8-8) as specified in the [IDS mes](#page-9-9)[sage](#page-9-9). Upon qualification of a [security event](#page-9-1), [IdsM](#page-8-2) notifies a FAILED [event](#page-9-1) to [Dem](#page-8-11) by calling the Dem\_SetEventStatus and [Dem](#page-8-11) subsequently calls [IdsM](#page-8-2) over [IdsM\\_DemReadQSEv](#page-75-1) to fetch the [IDS message](#page-9-9). To conclude the storage of the [event](#page-9-1) in [Dem](#page-8-11), [IdsM](#page-8-2) calls Dem\_SetEventStatus again and reports the same event as PASSED. The FAILED report to [Dem](#page-8-11), the callback to [IdsM](#page-8-2) and the PASSED report to [Dem](#page-8-11) indicate the storage of a singular [qualified security event](#page-9-7). At most one

concurrent storage of [qualified security event](#page-9-7) in [Dem](#page-8-11) is supported.

sponding optional fields: [context data](#page-8-7) and [timestamp](#page-9-3) in [Dem](#page-8-11) / [Sem](#page-8-10).c

dThe [IdsM](#page-8-2) shall provide a functionality for persisting on-board [QSEv](#page-8-8)s, with their corre-

dThe [IdsM](#page-8-2) shall be able to use the sink [Dem](#page-8-11) / [Sem](#page-8-10) for the configured [event](#page-9-1)s. The [Sem](#page-8-10) [sink](#page-9-13) indicates that the corresponding [QSEv](#page-8-8) shall be stored in the [Dem](#page-8-11)'s user defined

51 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[TpTxConfirmation](#page-71-2) or [IdsM\\_TxConfirmation](#page-72-2) have been called.c

[Confirmation](#page-72-2).c

<span id="page-50-1"></span>**[SWS\_IdsM\_01600]**

<span id="page-50-2"></span>**[SWS\_IdsM\_01601]**

memory: [Sem](#page-8-10).c

*Upstream requirements:* [RS\\_Ids\\_00400](#page-15-16)

*Upstream requirements:* [RS\\_Ids\\_00400](#page-15-16)

following sequence shall be provided:

<span id="page-50-0"></span>**7.8.3 Storage of Events: Dem / Sem Sink**

Manager

<span id="page-51-0"></span>**[SWS\_IdsM\_01603] Dem Event referenced by IdsM Event**

d[IdsMEvent](#page-134-1) shall have a mapping to DemEventParameter via configuration parameter [IdsMDemEventReference](#page-139-0). Every [IdsMEvent](#page-134-1) that is intended to be sinked to the [Dem](#page-8-11) / [Sem](#page-8-10) shall have a valid [IdsMDemEventReference](#page-139-0) not necessarily unique.c

dIf [IdsMSinkDem](#page-138-0) for an [IdsMEvent](#page-134-1) is set to true, then [IdsM](#page-8-2) shall report to [Dem](#page-8-11) by calling API Dem\_SetEventStatus with arguments EventId as the DemEventId of the referenced DemEventParameter over [IdsMDemEventReference](#page-139-0) and EventStatus

dIdsM shall provide complete [IDS Message](#page-9-9) with its mandatory and optional fields as freeze frame data of the reported [Dem event](#page-8-35) via a callback function [IdsM\\_DemRead-](#page-75-1)

dIdsM shall call Dem\_SetEventStatus at most once before [IdsM\\_DemReadQSEv](#page-75-1) has been called by [Dem](#page-8-11) to fetch the freeze frame data. This is necessary for [Dem](#page-8-11) to

Note: Since the storage of the [qualified security event](#page-9-7)s in [Dem](#page-8-11) is asynchronous and can span over multiple main function cycles, the [IdsMQualifiedEvent](#page-133-2)

dOnce Dem has fetched the freeze frame data, [IdsM](#page-8-2) shall call Dem\_SetEventStatus

52 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[Buffers](#page-133-2) can be used to queue the subsequently [qualified event](#page-9-7)s.

Note: [IdsM](#page-8-2) shall use AR standardized symbolic name for the DemEventId.

<span id="page-51-2"></span>**[SWS\_IdsM\_01605] Dem Callback With Freeze Frame**

*Upstream requirements:* [RS\\_Ids\\_00400](#page-15-16)

*Upstream requirements:* [RS\\_Ids\\_00400](#page-15-16)

as DEM\_EVENT\_STATUS\_FAILED.c

*Upstream requirements:* [RS\\_Ids\\_00400](#page-15-16)

<span id="page-51-3"></span>**[SWS\_IdsM\_01606] API Call Sequence** *Upstream requirements:* [RS\\_Ids\\_00400](#page-15-16)

fetch the correct [QSEv](#page-8-8) as the freeze frame record.c

<span id="page-51-4"></span>**[SWS\_IdsM\_01607] Finish Call Sequence**

(Refer to: [9.1](#page-91-2) Sequence Diagram IdsM DEM.)

with EventStatus as DEM\_EVENT\_STATUS\_PASSED.c

*Upstream requirements:* [RS\\_Ids\\_00400](#page-15-16)

[QSEv](#page-75-1).c

<span id="page-51-1"></span>**[SWS\_IdsM\_01604] Dem API**

Manager

<span id="page-52-0"></span>**7.9 Persistence in NvM of Configuration**

the modified value once it has been changed.

Mode" of a [SEv](#page-8-4) in the NvM.c

diagnostic modification.c

the [IdsM](#page-8-2) instance.c

default values.

IdsM\_NvMRamBlockData.c

IdsM\_NvMRomBlockData.c

the configuration tool shall be used.c

The value of the [SEv](#page-8-4)'s "Reporting Mode" [IdsMReportingModeFilter](#page-137-3) is initially configured by the integrator during integration phase. However, it is possible to modify its value during run-time via diagnostic services. For this reason, it is useful to persist

**[SWS\_IdsM\_01700]** dThe [IdsM](#page-8-2) shall be able to persist the parameter "Reporting

**[SWS\_IdsM\_01701]** dThe write routine of the [NvM](#page-8-18) block NvM\_WriteBlock shall be triggered after the modification of a "Reporting Mode" value [IdsMReportingMode-](#page-137-3)

**[SWS\_IdsM\_01702]** dIf the persistence in the [NvM](#page-8-18) block fails, the [IdsM](#page-8-2) shall roll back the [SEv](#page-8-4)'s "Reporting Mode" [IdsMReportingModeFilter](#page-137-3), to the value before the

**[SWS\_IdsM\_01703]** dThe [IdsM](#page-8-2) shall be able to read out the "Reporting Mode" [IdsM-](#page-137-3)[ReportingModeFilter](#page-137-3) persisted in the [NvM](#page-8-18) for the corresponding [SEv](#page-8-4)s handled by

**[SWS\_IdsM\_01704]** dIn case there are no [NvM](#page-8-18) values available for the "Reporting Mode" [IdsMReportingModeFilter](#page-137-3) of the [SEv](#page-8-4)s, the configured values provided in

**[SWS\_IdsM\_01705]** dThe [NvM](#page-8-18) block descriptor referenced by [IdsMNvmBlockDe-](#page-100-0)

NvM\_ReadAll is activated with the [NvM](#page-8-18) option NvMSelectBlockForReadAll, and it checks if the RAM data is invalid (CRC) and restores the data from the [NvM](#page-8-18) or load

**[SWS\_IdsM\_01706]** dThe supported [NvM](#page-8-18) RAM block name shall be

**[SWS\_IdsM\_01707]** dThe supported [NvM](#page-8-18) ROM block name shall be

53 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[Filter](#page-137-3) has been successfully changed by the diagnostic services.c

The modification of a "Reporting Mode" value is described in [7.10.1.](#page-53-1)

[scriptor](#page-100-0), shall be a block processed during NvM\_ReadAll.c

Manager

Notes: The NvM should be already initialize before the IdsM is initialized. The Rom block is a basic storage object that provides default data in case of an empty or dam-

**[SWS\_IdsM\_01800]** dThe diagnostic handling feature shall be optional. It shall be

The diagnostic handling feature includes: reconfiguration of [SEv](#page-8-4)s and reading of [SEv](#page-8-4)s'

**[SWS\_IdsM\_01900]** dThe "Reporting Mode" [IdsMReportingModeFilter](#page-137-3) of a [SEv](#page-8-4)

**[SWS\_IdsM\_01901]** dThe service [IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-74-1) called by the [Dcm](#page-8-16) module shall enable the [IdsM](#page-8-2) to modify the reporting mode [IdsMReport](#page-137-3)[ingModeFilter](#page-137-3) of a specific [SEv](#page-8-4). This service shall trigger the routine execution to modify the current reporting mode, and shall contain the new reporting mode value to

Note that immediately after modifying a reporting mode, the new mode will be persisted

**[SWS\_IdsM\_01902]** dIn case the reporting mode parameter in [IdsM\\_-](#page-74-1) [Dcm\\_SetReportingMode\\_Start](#page-74-1) is invalid, this [IdsM](#page-8-2) service shall return DCM\_E\_REQUESTOUTOFRANGE as its [Dcm](#page-8-16) negative response and the func-

**[SWS\_IdsM\_01903]** dIn case the *Security Event Definition Id* used for the call [IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-74-1) is invalid, this [IdsM](#page-8-2) service shall return DCM\_E\_REQUESTOUTOFRANGE as its [Dcm](#page-8-16) negative response and the function

**[SWS\_IdsM\_01904]** dIn case the request to [NvM](#page-8-18) to persist the new reporting mode fails, this [IdsM](#page-8-2) service shall return DCM\_E\_GENERALPROGRAMMINGFAILURE as

54 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

its Dcm negative response and the function shall return E\_NOT\_OK.c

aged NV block. It should be filled in with the default values of the configuration.

activated or deactivated with the parameter [IdsMDiagnosticSupport](#page-97-0).c

shall be modifiable during run-time via the diagnostic services of the [Dcm](#page-8-16).c

<span id="page-53-0"></span>**7.10 Diagnostics for SEvs**

<span id="page-53-1"></span>**7.10.1 Reconfiguration of SEvs**

in [NvM](#page-8-18) if the feature is active [7.9.](#page-52-0)

tion shall return E\_NOT\_OK.c

shall return E\_NOT\_OK.c

parameters.

be set.c

Manager

**[SWS\_IdsM\_01905]** dIn case the request to [NvM](#page-8-18) to persist the new reporting mode fails, this [IdsM](#page-8-2) service shall roll back to the previously configured reporting mode.c

**[SWS\_IdsM\_02000]** dThe "Reporting Mode" [IdsMReportingModeFilter](#page-137-3) of a [SEv](#page-8-4)

In order to read out the "Reporting mode of a specific [SEv](#page-8-4) the following diagnostic

**[SWS\_IdsM\_02001]** dThe service [IdsM\\_Dcm\\_GetReportingMode\\_Start](#page-73-1) called by the [Dcm](#page-8-16) module shall trigger the [IdsM](#page-8-2)'s routine execution to request the current report-

**[SWS\_IdsM\_02002]** dThe service [IdsM\\_Dcm\\_GetReportingMode\\_RequestRe](#page-72-3)[sults](#page-72-3) called by the [Dcm](#page-8-16) module shall allow the [IdsM](#page-8-2) to provide the routine results

and reporting mode for the requested security event via a result pointer.c

**[SWS\_IdsM\_02003] Definiton of development errors in module IdsM** d

*Type of error Related error code Error value* API function called with an invalid event identifier. IDSM\_E\_PARAM\_INVALID 0x0A API function called with a NULL pointer parameter. IDSM\_E\_PARAM\_POINTER 0x0B

55 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-54-7"></span><span id="page-54-6"></span><span id="page-54-5"></span>IDSM\_E\_PARAM\_LENGTH 0x0C

<span id="page-54-3"></span>IDSM\_E\_UNINIT 0x0D

<span id="page-54-4"></span>IDSM\_E\_ALREADY\_INITIALIZED 0x0E

<span id="page-54-0"></span>**7.10.2 Reading of SEvs Reporting Mode**

sequence shall be followed:

ing mode of a specific [SEv](#page-8-4).c

<span id="page-54-1"></span>**7.11 Error Classification**

<span id="page-54-2"></span>**7.11.1 Development Errors**

API function called with an invalid data size

API function called before IdsM has been fully

The service IdsM\_Init is called while the module is

parameter.

initialized.

c

already initialized.

shall be readable via the diagnostic services of the Dcm.c

Manager

<span id="page-55-0"></span>**7.11.2 Runtime Errors**

<span id="page-55-1"></span>**7.11.3 Production Errors**

<span id="page-55-2"></span>**7.11.4 Extended Production Errors**

The [IdsM](#page-8-2) module does not define runtime errors.

The [IdsM](#page-8-2) module does not define production errors.

<span id="page-55-3"></span>**7.12 Error Detection and Notification**

7.2 "Error Handling" in [\[3,](#page-10-5) SWS\_BSWGeneral].

<span id="page-55-4"></span>**7.12.1 Api Parameter Checking**

<span id="page-55-5"></span>**[SWS\_IdsM\_02101]** *Status:* OBSOLETE

<span id="page-55-6"></span>**[SWS\_IdsM\_02102]** *Status:* OBSOLETE

in [IdsMEvent](#page-134-1).c

The [IdsM](#page-8-2) module does not define extended production errors.

For details about error detection and notification of [BSW](#page-8-5) modules refer to the chapter

The [IdsM](#page-8-2) module reports the development error [IDSM\\_E\\_PARAM\\_POINTER](#page-54-5) when a NULL\_PTR is not accepted as an argument to a service or callback function. The exact

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the parameter [securityEventId](#page-66-2) of the function [IdsM\\_SetSecu](#page-65-2)[rityEvent](#page-65-2) against the configured security events, and shall report the development error [IDSM\\_E\\_PARAM\\_INVALID](#page-54-6) when an unknown event ID is provided by the service call. An unknown event is an event that has not been configured in [IdsMEvent](#page-134-1).c

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the parameter [securityEventId](#page-66-3) of the function [IdsM\\_SetSecuri](#page-66-1)[tyEventWithContextData](#page-66-1) against the configured security events, and shall report the development error [IDSM\\_E\\_PARAM\\_INVALID](#page-54-6) when an unknown event ID is provided by the service call. An unknown event is an event that has not been configured

56 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_00212].

Manager

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the parameters [securityEventId](#page-67-4) and [count](#page-67-5) of the function [IdsM\\_-](#page-67-2) [SetSecurityEventWithCount](#page-67-2). The development error [IDSM\\_E\\_PARAM\\_INVALID](#page-54-6) shall be reported when an unknown event ID is provided by the service call or the

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the parameters [securityEventId](#page-67-6) and [count](#page-68-2) of the function [IdsM\\_-](#page-67-3) [SetSecurityEventWithCountContextData](#page-67-3). The development error [IDSM\\_E\\_-](#page-54-6) [PARAM\\_INVALID](#page-54-6) shall be reported when an unknown event ID is provided by the ser-

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the parameters [securityEventId](#page-68-3) and [count](#page-68-4) of the function [IdsM\\_SetSecurityEventWithTimestampCount](#page-68-1). The development error [IDSM\\_-](#page-54-6) [E\\_PARAM\\_INVALID](#page-54-6) shall be reported when an unknown event ID is provided by the

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the parameters [securityEventId](#page-69-2) and [count](#page-69-3) of the function [IdsM\\_-](#page-69-1) [SetSecurityEventWithTimestampCountContextData](#page-69-1). The development error [IDSM\\_E\\_PARAM\\_INVALID](#page-54-6) shall be reported when an unknown event ID is provided

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the IdsM module shall check the parameter [contextDataSize](#page-66-4) of the function [IdsM\\_SetSecu](#page-66-1)[rityEventWithContextData](#page-66-1), and shall report the development error [IDSM\\_E\\_-](#page-54-7) [PARAM\\_LENGTH](#page-54-7) when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results from the largest

57 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-56-0"></span>**[SWS\_IdsM\_02103]** *Status:* OBSOLETE

<span id="page-56-1"></span>**[SWS\_IdsM\_02104]** *Status:* OBSOLETE

<span id="page-56-2"></span>**[SWS\_IdsM\_02105]** *Status:* OBSOLETE

<span id="page-56-3"></span>**[SWS\_IdsM\_02106]** *Status:* OBSOLETE

<span id="page-56-4"></span>**[SWS\_IdsM\_02107]** *Status:* OBSOLETE

passed count is equal to 0.c

vice call or the passed count is equal to 0.c

service call or the passed count is equal to 0.c

by the service call or the passed count is equal to 0.c

configured [IdsMContextDataBufferSize](#page-131-0).c

Manager

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the IdsM module shall check the parameter [contextDataSize](#page-68-5) of the function [IdsM\\_SetSecuri](#page-67-3)[tyEventWithCountContextData](#page-67-3), and shall report the development error [IDSM\\_-](#page-54-7) [E\\_PARAM\\_LENGTH](#page-54-7) when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results from the largest

dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the IdsM module shall check the parameter [contextDataSize](#page-69-4) of the function [IdsM\\_SetSecuri](#page-69-1)[tyEventWithTimestampCountContextData](#page-69-1), and shall report the development error [IDSM\\_E\\_PARAM\\_LENGTH](#page-54-7) when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results from

<span id="page-57-0"></span>**[SWS\_IdsM\_02110] Unknown Event** dWith development error detection [IdsMDev-](#page-96-0)[ErrorDetect](#page-96-0) enabled, the IdsM module shall check the parameter [securityEven](#page-65-4)[tId](#page-65-4) of the function [IdsM\\_ReportSecurityEvent](#page-65-3) against the configured [security](#page-9-1) [event](#page-9-1)s, and shall report the development error [IDSM\\_E\\_PARAM\\_INVALID](#page-54-6) when an unknown event ID is provided by the service call. An unknown event is an event that

<span id="page-57-1"></span>**[SWS\_IdsM\_02111] Size Exceed** dWith development error detection [IdsMDevEr](#page-96-0)[rorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the parameter [contextDataSize](#page-65-5) of the function [IdsM\\_ReportSecurityEvent](#page-65-3), and shall report the development error [IDSM\\_E\\_PARAM\\_LENGTH](#page-54-7) when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results from

<span id="page-57-2"></span>**[SWS\_IdsM\_02112] Wrong Count** dWith development error detection [IdsMDevEr](#page-96-0)[rorDetect](#page-96-0) enabled, the [IdsM](#page-8-2) module shall check the count passed over the function [IdsM\\_ReportSecurityEvent](#page-65-3). The development error [IDSM\\_E\\_PARAM\\_INVALID](#page-54-6)

<span id="page-57-3"></span>**[SWS\_IdsM\_02113] Wrong Context Data Version** dWith development error detection [IdsMDevErrorDetect](#page-96-0) enabled, the IdsM module shall check the context data version passed over the function [IdsM\\_ReportSecurityEvent](#page-65-3). The development

58 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Notice that the [API](#page-8-1) is called with the symbolic name of the configured SEv.

<span id="page-57-4"></span>**[SWS\_IdsM\_02108]** *Status:* OBSOLETE

<span id="page-57-5"></span>**[SWS\_IdsM\_02109]** *Status:* OBSOLETE

configured [IdsMContextDataBufferSize](#page-131-0).c

has not been configured in IdsMEvent.cc

the largest configured [IdsMContextDataBufferSize](#page-131-0).c

the largest configured [IdsMContextDataBufferSize](#page-131-0).c

shall be reported when the passed count is equal to 0.c

Manager

error [IDSM\\_E\\_PARAM\\_INVALID](#page-54-6) shall be reported when the passed version is equal

59 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

to 0.c

Manager

<span id="page-59-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Csm Rte\_Csm\_Type.h Crypto\_ResultType

Std Std\_Types.h Std\_ReturnType

<span id="page-59-5"></span>**[SWS\_IdsM\_91022] Definition of imported datatypes of module IdsM** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Rte\_Dcm\_Type.h Dcm\_OpStatusType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

StbM.h StbM\_VirtualLocalTimeType

5

60 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Std\_Types.h Std\_VersionInfoType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

Dcm Rte\_Dcm\_Type.h Dcm\_NegativeResponseCodeType

**[SWS\_IdsM\_91012] Definition of datatype IdsM\_ConfigType** d

<span id="page-59-4"></span>implementation specific *Type* –

*Description* Configuration data structure of IdsM module.

*Comment* –

<span id="page-59-1"></span>**8.1 Imported Types**

Comtype

StbM

c

<span id="page-59-2"></span>**8.2 Type Definitions**

<span id="page-59-3"></span>**8.2.1 IdsM\_ConfigType**

*Name* IdsM\_ConfigType

*Kind* Structure

*Elements*

Manager

<span id="page-60-2"></span>4

**[SWS\_IdsM\_91031] Definition of ImplementationDataType IdsM\_SecurityEventId**

**[SWS\_IdsM\_91017] Definition of datatype IdsM\_Filters\_BlockStateType** d

61 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Range* 0..65535 – –

*Range* 0..65535 – –

*Description* Data type used for "Block State" filter values (bit masks)

*Description* Data type used for local IdsM Security Event IDs

*Available via* IdsM.h

*Kind* Type *Derived from* uint16

*Variation* –

*Kind* Type *Derived from* uint16

*Available via* IdsM\_Types.h

<span id="page-60-0"></span>**8.2.2 IdsM\_SecurityEventIdType**

*Name* IdsM\_SecurityEventIdType

<span id="page-60-1"></span>**8.2.3 IdsM\_Filters\_BlockStateType**

<span id="page-60-3"></span>*Name* IdsM\_Filters\_BlockStateType

*Available via* IdsM\_Filters\_Types.h

c

**Type** d

c

c

Manager

0x00 Off: Event is not reported

0x02 Detailed: Event is reported

0x01 Brief: Event is reported without

0x03 Brief, bypassing filters: Event is

0x04 Detailed, bypassing filters: Event

0xFF Invalid reporting mode

data

context data

context data

including context data

reported unfiltered without context

is reported unfiltered including

<span id="page-61-0"></span>**8.2.4 IdsM\_Filters\_ReportingModeType**

*Name* IdsM\_Filters\_ReportingModeType

IDSM\_REPORTING\_ MODE\_OFF

IDSM\_REPORTING\_ MODE\_BRIEF

IDSM\_REPORTING\_ MODE\_DETAILED

IDSM\_REPORTING\_ MODE\_BRIEF\_ BYPASSING\_FILTERS

IDSM\_REPORTING\_ MODE\_DETAILED\_ BYPASSING\_FILTERS

IDSM\_REPORTING\_ MODE\_INVALID

*Description* Reporting modes used by the reporting mode filter

<span id="page-61-3"></span>**[SWS\_IdsM\_91014] Definition of datatype IdsM\_TimestampType**

62 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Kind* Type *Derived from* uint8

*Available via* IdsM\_Types.h

<span id="page-61-1"></span>**8.2.5 IdsM\_TimestampType**

*Name* IdsM\_TimestampType (obsolete)

*Description* Data type for IdsM timestamps

<span id="page-61-2"></span>**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

*Kind* Type *Derived from* uint64

*Available via* IdsM\_Types.h

*Range*

c

d

c

**[SWS\_IdsM\_91013] Definition of datatype IdsM\_Filters\_ReportingModeType** d

Manager

<span id="page-62-7"></span>**[SWS\_IdsM\_91039] Definition of ImplementationDataType IdsM\_TimestampData**

**[SWS\_IdsM\_91032] Definition of datatype IdsM\_ExternalSecurityEventIdType** d

<span id="page-62-6"></span>**[SWS\_IdsM\_91035] Definition of datatype IdsM\_TransmissionStateType** d

<span id="page-62-5"></span>0x01 –

<span id="page-62-0"></span>**8.2.6 IdsM\_TimestampDataType**

<span id="page-62-4"></span>*Name* IdsM\_TimestampDataType

*Description* Data type for IdsM timestamps.

<span id="page-62-1"></span>**8.2.7 IdsM\_ExternalSecurityEventIdType**

*Name* IdsM\_ExternalSecurityEventIdType

<span id="page-62-2"></span>**8.2.8 IdsM\_SetTransmissionStateType**

*Name* IdsM\_TransmissionStateType

*Range* 0..65535 – –

*Description* Data type used for external IdsM security event IDs

IDSM\_TRANSMISSION\_

IDSM\_TRANSMISSION\_

*Range* 0x00 –

*Description* Data type used for transmission state in the API IdsM\_SetTransmissionState.

63 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

STATE\_OFF

<span id="page-62-3"></span>STATE\_ON

*Size* 8 Elements

*Available via* Rte\_IdsM\_Type.h

*Variation* –

*Kind* Type *Derived from* uint16

*Kind* Type *Derived from* uint8

*Available via* IdsM\_Types.h

*Available via* IdsM\_Types.h

*Kind* Array *Element type* uint8

**Type** d

c

c

c

Manager

<span id="page-63-0"></span>**8.3 Function Definitions**

*Service Name* IdsM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

<span id="page-63-2"></span>**8.3.2 IdsM\_GetVersionInfo**

*Service ID [hex]* 0x01

*Return value* None

*Available via* IdsM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* IdsM\_GetVersionInfo

*Syntax* void IdsM\_GetVersionInfo (

)

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void IdsM\_Init (

)

initialized.

**[SWS\_IdsM\_91001] Definition of API function IdsM\_Init** d

*Parameters (in)* configPtr Component configuration structure

<span id="page-63-3"></span>[const IdsM\\_ConfigType\\*](#page-59-4) configPtr

*Description* Service to initialize the module IdsM. It initializes all variables and sets the module state to

**[SWS\_IdsM\_91004] Definition of API function IdsM\_GetVersionInfo** d

<span id="page-63-4"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information. Parameter must not be NULL.

64 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Description* Returns version information, vendor ID and AUTOSAR module ID of the component.

<span id="page-63-1"></span>**8.3.1 IdsM\_Init**

Manager

<span id="page-64-0"></span>**8.3.3 IdsM\_CopyTxData**

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Available via* IdsM\_PduR.h

c

transmitted.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* IdsM\_CopyTxData

)

*Syntax* BufReq\_ReturnType IdsM\_CopyTxData ( PduIdType id,

<span id="page-64-2"></span>**[SWS\_IdsM\_91010] Definition of callback function IdsM\_CopyTxData** d

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

can be called several times and each call to this function copies the next part of the data to be

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to request transmit data of the TP IdsM-UpperLayerTxPdu. The function

65 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

<span id="page-64-1"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr Manager

<span id="page-65-0"></span>**8.3.4 IdsM\_ReportSecurityEvent**

*Service Name* IdsM\_ReportSecurityEvent

)

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

<span id="page-65-1"></span>**8.3.5 IdsM\_SetSecurityEvent**

*Service Name* IdsM\_SetSecurityEvent (obsolete) *Syntax* void IdsM\_SetSecurityEvent (

)

*Status:* OBSOLETE

*Service ID [hex]* 0x03

*Sync/Async* Synchronous

*Parameters (in)*

c

d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void IdsM\_ReportSecurityEvent (

uint16 count,

*Description* This API is the interface to report security events to the IdsM.

<span id="page-65-7"></span>**[SWS\_IdsM\_91002] Definition of API function IdsM\_SetSecurityEvent**

[IdsM\\_SecurityEventIdType](#page-60-2) securityEventId

<span id="page-65-2"></span>5

66 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-65-6"></span>**[SWS\_IdsM\_91038] Definition of API function IdsM\_ReportSecurityEvent** d

<span id="page-65-3"></span>[IdsM\\_SecurityEventIdType](#page-60-2) securityEventId,

[const IdsM\\_TimestampDataType\\*](#page-62-4) timestamp

<span id="page-65-4"></span>securityEventId Security Event ID. Symolic name of the configured SEvs. contextData Pointer to context data. Use NULL\_PTR if no context data is

special count, provide 1.

timestamp Pointer to timestamp used for time reference of the security

contextDataSize Size of context data. If no context data is available, provide 0. contextDataVersion Version of context data. If no context data is available, provide 1. count Number of occurrences of the security events since last report.

Permitted range [1, max(uint16)]. If sensor didn't maintain a

event. Use NULL\_PTR if no timestamp is available.

<span id="page-65-5"></span>available.

const uint8\* contextData, uint16 contextDataSize, uint16 contextDataVersion, Manager

<span id="page-66-2"></span>4

<span id="page-66-5"></span>**[SWS\_IdsM\_91003] Definition of API function IdsM\_SetSecurityEventWithCon-**

[IdsM\\_SecurityEventIdType](#page-60-2) securityEventId,

contextData Pointer to optional context data. Use NULL\_PTR if no context

<span id="page-66-4"></span><span id="page-66-1"></span>data is available.

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

c

**textData**

d

c

*Status:* OBSOLETE

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* securityEventId Security Event ID

<span id="page-66-0"></span>**8.3.6 IdsM\_SetSecurityEventWithContextData**

*Service Name* IdsM\_SetSecurityEventWithContextData (obsolete) *Syntax* void IdsM\_SetSecurityEventWithContextData (

**Tags:** atp.Status=obsolete

)

const uint8\* contextData, uint16 contextDataSize

<span id="page-66-3"></span>securityEventId Security Event ID

contextDataSize Size of context data

*Description* This API is the application interface to report security events with context data to the IdsM.

67 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=obsolete

*Description* This API is the application interface to report security events to the IdsM.

Manager

<span id="page-67-0"></span>**8.3.7 IdsM\_SetSecurityEventWithCount**

)

*Service Name* IdsM\_SetSecurityEventWithCount (obsolete) *Syntax* void IdsM\_SetSecurityEventWithCount (

uint16 count

*Parameters (in)* securityEventId Security event ID

value to the IdsM.

**Tags:** atp.Status=obsolete

<span id="page-67-1"></span>**8.3.8 IdsM\_SetSecurityEventWithCountContextData**

*Service Name* IdsM\_SetSecurityEventWithCountContextData (obsolete) *Syntax* void IdsM\_SetSecurityEventWithCountContextData (

> const uint8\* contextData, uint16 contextDataSize

uint16 count,

*Parameters (in)* securityEventId Security event ID

)

*Status:* OBSOLETE

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

d

**ContextData**

*Status:* OBSOLETE

*Service ID [hex]* 0x06

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-67-7"></span>**[SWS\_IdsM\_91018] Definition of API function IdsM\_SetSecurityEventWithCount**

[IdsM\\_SecurityEventIdType](#page-60-2) securityEventId,

<span id="page-67-2"></span>event.

*Description* This API is the application interface for Smart Sensors to report security events with a count

<span id="page-67-8"></span>**[SWS\_IdsM\_91019] Definition of API function IdsM\_SetSecurityEventWithCount**

[IdsM\\_SecurityEventIdType](#page-60-2) securityEventId,

<span id="page-67-6"></span><span id="page-67-3"></span>5

68 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-67-5"></span><span id="page-67-4"></span>count Count value which is used as the start value for the security

Manager

4

event.

*Description* This API is the application interface for Smart Sensors to report security events with a count

<span id="page-68-6"></span>**[SWS\_IdsM\_91020] Definition of API function IdsM\_SetSecurityEventWithTimes-**

[IdsM\\_SecurityEventIdType](#page-60-2) securityEventId,

<span id="page-68-1"></span>event.

69 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Description* This API is the application interface for Smart Sensors to report security events with a

timestamp and a count value to the IdsM.

**Tags:** atp.Status=obsolete

timestamp Timestamp used for time reference of the security event.

<span id="page-68-4"></span>count Count value which is used as the start value for the security

[IdsM\\_TimestampType](#page-61-2) timestamp,

<span id="page-68-3"></span>securityEventId Security event ID

contextDataSize Size of context data

value and context data to the IdsM.

**Tags:** atp.Status=obsolete

<span id="page-68-0"></span>**8.3.9 IdsM\_SetSecurityEventWithTimestampCount**

*Service Name* IdsM\_SetSecurityEventWithTimestampCount (obsolete) *Syntax* void IdsM\_SetSecurityEventWithTimestampCount (

uint16 count

)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

c

d

c

**tampCount**

*Parameters (in)*

*Status:* OBSOLETE

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant <span id="page-68-5"></span>data is available.

<span id="page-68-2"></span>count Count value which is used as the start value for the security

contextData Pointer to optional context data. Use NULL\_PTR if no context

Manager

<span id="page-69-0"></span>**8.3.10 IdsM\_SetSecurityEventWithTimestampCountContextData**

*Service Name* IdsM\_SetSecurityEventWithTimestampCountContextData (obsolete)

const uint8\* contextData, uint16 contextDataSize

uint16 count,

**Tags:** atp.Status=obsolete

)

*Syntax* void IdsM\_SetSecurityEventWithTimestampCountContextData (

[IdsM\\_TimestampType](#page-61-2) timestamp,

<span id="page-69-2"></span>securityEventId Security event ID

contextDataSize Size of context data

*Description* This API is the application interface for Smart Sensors to report security events with a timestamp, a count value and context data to the IdsM.

70 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[IdsM\\_SecurityEventIdType](#page-60-2) securityEventId,

event.

<span id="page-69-4"></span>data is available.

<span id="page-69-3"></span>timestamp Timestamp used for time reference of the security event. count Count value which is used as the start value for the security

contextData Pointer to optional context data. Use NULL\_PTR if no context

**tampCountContextData**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Status:* OBSOLETE

d

c

<span id="page-69-5"></span>**[SWS\_IdsM\_91021] Definition of API function IdsM\_SetSecurityEventWithTimes-**

<span id="page-69-1"></span>Manager

<span id="page-70-0"></span>**8.3.11 IdsMContextDataModifierCallout\_Name**

*Service Name* IdsM\_<ContextDataModifierCallout>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* None

*Available via* IdsM\_Externals.h

<span id="page-70-1"></span>**8.4 Callback Notifications**

This is a list of functions provided for other modules.

*Syntax* void IdsM\_<ContextDataModifierCallout> (

<span id="page-70-3"></span>uint16 securityEventId, const uint8\* contextData, uint16 contextDataSize,

uint16\* modifiedContextDataSize, uint8\* modifiedContextData

securityEventId Security event ID

**ifierCallout>** d

*Parameters (in)*

c

<span id="page-70-6"></span>**[SWS\_IdsM\_91033] Definition of configurable interface IdsM\_<ContextDataMod-**

contextData Pointer to original reported context data. NULL\_PTR if no context

<span id="page-70-4"></span>ContextDataBuffer by the application.

responsible to copy the resulting context data into the buffer "modifiedContextData". The size of the resulting context data must be returned using pointer "modifiedContextDataSize". The function name of this callout is configurable via ECUC\_IdsM\_00067 or ECUC\_IdsM\_00070.

<span id="page-70-5"></span>buffer pointed by modifiedContextDataBuffer. This is computed by adding the original reported contextDataSize and the configured ContextDataSizeModifier for the respective modifier callout. out: The actual size of the data that was copied into modified

application shall set the new context data in this buffer.

<span id="page-70-2"></span>data is available.

contextDataSize Size of original reported context data. *Parameters (inout)* modifiedContextDataSize in: The maximum size of data that is allowed to be written into the

*Parameters (out)* modifiedContextData Pointer to the output buffer for the modified context data. The

*Description* In this callout the application can modify the original context data of a SEv. The application is

71 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Manager

<span id="page-71-4"></span>**[SWS\_IdsM\_91005] Definition of callback function IdsM\_BswM\_StateChanged** d

<span id="page-71-3"></span>[IdsM\\_Filters\\_BlockStateType](#page-60-3) state

*Description* This callback function is invoked by the BswM to indicate ECU state changes.

<span id="page-71-5"></span>**[SWS\_IdsM\_91011] Definition of callback function IdsM\_TpTxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The function is called to confirm a successful transmission of the TP IdsM-UpperLayerTxPdu or

72 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

to report an error that occurred during transmission.

<span id="page-71-0"></span>**8.4.1 IdsM\_BswM\_StateChanged**

*Service Name* IdsM\_BswM\_StateChanged

)

*Service ID [hex]* 0x0F

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* IdsM\_BswM.h

<span id="page-71-1"></span>**8.4.2 IdsM\_TpTxConfirmation**

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* IdsM\_PduR.h

*Service Name* IdsM\_TpTxConfirmation

*Syntax* void IdsM\_TpTxConfirmation (

)

<span id="page-71-2"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

*Syntax* void IdsM\_BswM\_StateChanged (

*Parameters (in)* state Current ECU state

Manager

<span id="page-72-0"></span>**8.4.3 IdsM\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**Mode\_RequestResults** d

*Service ID [hex]* 0x0D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

c

*Sync/Async* Synchronous

*Available via* IdsM\_PduR.h

*Service Name* IdsM\_TxConfirmation

*Syntax* void IdsM\_TxConfirmation (

)

<span id="page-72-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

<span id="page-72-1"></span>**8.4.4 IdsM\_Dcm\_GetReportingMode\_RequestResults**

*Service Name* IdsM\_Dcm\_GetReportingMode\_RequestResults

*Parameters (in)* OpStatus The operation status

)

<span id="page-72-5"></span>**[SWS\_IdsM\_91009] Definition of callback function IdsM\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The function is called to confirm the complete transmission of the IF IdsM-UpperLayerTxPdu.

<span id="page-72-4"></span>**[SWS\_IdsM\_91007] Definition of callback function IdsM\_Dcm\_GetReporting**

*Syntax* Std\_ReturnType IdsM\_Dcm\_GetReportingMode\_RequestResults ( Dcm\_OpStatusType OpStatus , uint8\* Out\_ReportingMode,

<span id="page-72-3"></span>Dcm\_NegativeResponseCodeType\* ErrorCode

*Parameters (out)* Out\_ReportingMode The reporting mode for the requested Security Event

operation.

5

73 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

ErrorCode DCM\_POS\_RESP: When Return value is E\_OK for successful

ReportingMode\_Start is invoked.

DCM\_E\_REQUESTSEQUENCEERROR: When Return value is E\_NOT\_OK since Routine IdsM\_Dcm\_GetReportingMode\_ RequestResults is requested before Routine IdsM\_Dcm\_Get

Manager

DCM\_E\_PENDING: The operation is not yet finished

set, otherwise the DCM sends NRC 0x22

In\_SecurityEventId External ID of the Security Event from whom the reporting mode

DCM\_E\_REQUESTOUTOFRANGE: When Return value is E\_ NOT\_OK, since the Routine is invoked with following invalid

E\_NOT\_OK: The operation has failed. A concrete NRC shall be

- An invalid combination of External Event ID and Sensor

shall be returned In\_SensorInstanceId ID of the sensor instance of the security event

E\_NOT\_OK The operation has failed. A concrete NRC shall be

4

*Description* This function is a request from DCM to the IdsM to read the routine results triggered by function

<span id="page-73-2"></span>**[SWS\_IdsM\_91006] Definition of callback function IdsM\_Dcm\_GetReporting**

<span id="page-73-1"></span>Dcm\_NegativeResponseCodeType\* ErrorCode

OpStatus The operation status

*Return value* Std\_ReturnType E\_OK: The operation is finished

*Parameters (out)* ErrorCode DCM\_POS\_RESP: When Return value is E\_OK for successful operation.

*Description* This function is a request from DCM to the IdsM to start the routine execution to request the current reporting mode of a specific Security Event ID.

74 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

condition:

Instance ID.

- An invalid reporting mode.

set, otherwise the DCM sends NRC 0x22 DCM\_E\_PENDING: The operation is not yet finished

*Return value* Std\_ReturnType E\_OK: The operation is finished

*Available via* IdsM\_Dcm.h

<span id="page-73-0"></span>**8.4.5 IdsM\_Dcm\_GetReportingMode\_Start**

*Service Name* IdsM\_Dcm\_GetReportingMode\_Start

)

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* IdsM\_Dcm.h

c

**Mode\_Start** d

*Parameters (in)*

c

IdsM\_Dcm\_GetReportingMode\_Start().

*Syntax* Std\_ReturnType IdsM\_Dcm\_GetReportingMode\_Start ( uint16 In\_SecurityEventId, uint8 In\_SensorInstanceId, Dcm\_OpStatusType OpStatus,

Manager

<span id="page-74-0"></span>**8.4.6 IdsM\_Dcm\_SetReportingMode\_Start**

*Service Name* IdsM\_Dcm\_SetReportingMode\_Start

)

*Service ID [hex]* 0x0E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Syntax* Std\_ReturnType IdsM\_Dcm\_SetReportingMode\_Start ( uint16 In\_SecurityEventId, uint8 In\_SensorInstanceId, uint8 In\_ReportingMode, Dcm\_OpStatusType OpStatus,

**Mode\_Start** d

*Parameters (in)*

<span id="page-74-2"></span>**[SWS\_IdsM\_91008] Definition of callback function IdsM\_Dcm\_SetReporting**

<span id="page-74-1"></span>Dcm\_NegativeResponseCodeType\* ErrorCode

OpStatus The operation status

*Parameters (out)* ErrorCode DCM\_POS\_RESP: When Return value is E\_OK for successful operation.

condition:

Instance ID.

- An invalid reporting mode.

(OpStatus = DCM\_PENDING).

Persistence request is unsuccessful.

in the following scenarios:

started. 5

75 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

In\_SecurityEventId External ID of the Security Event from whom the reporting mode

DCM\_E\_REQUESTOUTOFRANGE: When Return value is E\_ NOT\_OK since the Routine is invoked with following invalid

- An invalid combination of External Event ID and Sensor

DCM\_E\_BUSYREPEATREQUEST: When Return value is E\_ NOT\_OK, since the Routine is requested to get the status of the previous persistence request for which the status is still Pending

DCM\_E\_GENERALPROGRAMMINGFAILURE: When Return value is E\_NOT\_OK, since the Routine is initiated and the

DCM\_E\_CONDITIONSNOTCORRECT: The Routine is invoked

1. Requested for Cancel (OpStatus = DCM\_CANCEL) when Persistency to Non-Volatile Memory is not configured.

2. Request for Cancel (OpStatus = DCM\_CANCEL) was not successful since writing into Non-Volatile Memory was already

shall be altered In\_SensorInstanceId ID of the sensor instance of the security event In\_ReportingMode Reporting Mode which shall be stored

Manager

DCM\_E\_PENDING The operation is not yet finished

set, otherwise the DCM sends NRC 0x22

E\_NOT\_OK The operation has failed. A concrete NRC shall be

4

*Description* This function is a request from DCM to the IdsM to start the routine execution to set the

reporting mode of a specific Security Event ID.

<span id="page-75-2"></span>**[SWS\_IdsM\_91037] Definition of API function IdsM\_DemReadQSEv** d

Dcm\_NegativeResponseCodeType\* ErrorCode

*Return value* Std\_ReturnType E\_OK The operation is finished

*Available via* IdsM\_Dcm.h

<span id="page-75-0"></span>**8.4.7 IdsM\_DemReadQSEv**

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IdsM\_Dem.h

*Service Name* IdsM\_DemReadQSEv

)

*Syntax* Std\_ReturnType IdsM\_DemReadQSEv (

<span id="page-75-1"></span>uint8\* DataBuffer, uint16 DataLength,

*Parameters (in)* DataLength size of the buffer pointed by DataBuffer

stored in the freeze frame records.

*Parameters (out)* DataBuffer the buffer into which IdsM shall copy the QSEv into ErrorCode unused (default E\_OK) *Return value* Std\_ReturnType E\_OK: IdsM was able to succesfully copy the QSEv into the

requested buffer

requested buffer

*Description* IdsM offers this callback function for Dem to fetch the qualified security event (QSEv) to be

76 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

E\_NOT\_OK: IdsM was unable to copy the QSEv into the

c

c

Manager

<span id="page-76-0"></span>**8.4.8 IdsM\_CsmNotification**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* IdsM\_Csm.h

<span id="page-76-1"></span>**8.4.9 IdsM\_SetTransmissionState**

*Service Name* IdsM\_TransmissionSetState

)

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* IdsM\_BswM.h

*Syntax* void IdsM\_TransmissionSetState (

(QSEvs).

c

c

*Service Name* IdsM\_CsmNotification

*Syntax* void IdsM\_CsmNotification (

)

<span id="page-76-3"></span>uint32 jobId,

Ref}/CsmCallbackFunc.

Crypto\_ResultType result

*Parameters (in)* jobId jobid of the operation that caused the callback

*Description* This API is used by Csm to notify IdsM that the asynchronous signature generation job is

<span id="page-76-5"></span>**[SWS\_IdsM\_91036] Definition of API function IdsM\_TransmissionSetState** d

*Description* This API is used by BswM to enable/disable the forwarding of the qualified security events

77 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-76-2"></span>[IdsM\\_TransmissionStateType](#page-62-5) state

*Parameters (in)* state desired transmission state of IdsM

result Contains the result of the cryptographic operation.

complete. The function name is configurable under CsmJob/CsmJobPrimitiveCallback

<span id="page-76-4"></span>**[SWS\_IdsM\_91034] Definition of callback function IdsM\_CsmNotification** d

Manager

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-77-6"></span>**[SWS\_IdsM\_91000] Definition of scheduled function IdsM\_MainFunction** d

*Description* This function is called periodically. It processes security events asynchronously which are

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_IdsM\_91023] Definition of mandatory interfaces required by module IdsM**

This section defines all interfaces, which are required to fulfill an optional functionality

78 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-77-5"></span>queued during API function calls.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-77-0"></span>**8.5 Scheduled Functions**

<span id="page-77-1"></span>**8.5.1 IdsM\_MainFunction**

*Service ID [hex]* 0x02

*Available via* IdsM.h

<span id="page-77-2"></span>**8.6 Expected Interfaces**

<span id="page-77-3"></span>**8.6.1 Mandatory Interfaces**

ality of the module.

There are no mandatory interfaces.

<span id="page-77-4"></span>**8.6.2 Optional Interfaces**

of the module.

c

d

c

*Service Name* IdsM\_MainFunction

*Syntax* void IdsM\_MainFunction ( void )

Manager

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

function call).

**[SWS\_IdsM\_91024] Definition of optional interfaces requested by module IdsM** d

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

<span id="page-78-4"></span>**[SWS\_IdsM\_91027] Definition of ClientServerInterface IdsMService\_{Event**

<span id="page-78-3"></span>Depending on the configuration of the event, thus on the number and type of parameters

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS IdsM/Ids MConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption ==

ParameterOption)} == None) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

passed to the IdsM about the event, a different operation shall be used.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall report security events to the IdsM only with the SecurityEventId

Options/IdsMEventMaxContextDataSize)} == 0)

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

79 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*API Function Header File Description*

c

**Name}**

d

<span id="page-78-0"></span>**8.7 Service Interfaces**

<span id="page-78-2"></span>**8.7.1.1 IdsM\_IdsMService**

*Status:* OBSOLETE

*IsService* true

*Possible Errors* –

*Operation* SetSecurityEvent

*Mapped to API* [IdsM\\_SetSecurityEvent](#page-65-2)

<span id="page-78-1"></span>**8.7.1 Client-Server Interfaces**

*Name* IdsMService\_{EventName} (obsolete)

None

*Possible Errors* – – –

*Comment* Interface to report security events to the IdsM.

**Tags:** atp.Status=obsolete

Manager

*Operation* SetSecurityEventWithContextData

*Mapped to API* [IdsM\\_SetSecurityEventWithContextData](#page-66-1)

contextData

*Parameters*

c

**Name}**

d

*Status:* DRAFT

*IsService* true

*Variation* –

*Possible Errors* –

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

<span id="page-79-0"></span>**8.7.1.2 IdsM\_IdsMService(EventName)**

*Name* IdsMService\_{EventName} (draft)

*Comment* Interface to report security events to the IdsM. **Tags:** atp.Status=draft

*Possible Errors* – – –

count.

*Operation* ReportSecurityEvent

*Mapped to API* [IdsM\\_ReportSecurityEvent](#page-65-3)

ContextDataSize)} == 0

TimestampReporting)} == False

*Comment* This function shall report a security event with context data

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

*Type* [IdsM\\_{EventName}\\_ContextDataType](#page-87-3)

context data buffer>

<span id="page-79-2"></span>**[SWS\_IdsM\_91047] Definition of ClientServerInterface IdsMService\_{Event**

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall report a security event with optional versioned context data, timestamp and

5

80 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

<span id="page-79-1"></span>({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventMax

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventEnable

Options/IdsMEventMaxContextDataSize)} > 0)

ParameterOption)} == None) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

Manager

4

*Comment* Application provides NULL\_PTR when no context data is available.

*Comment* Size of context data. If no context data is available, provide 0.

*Comment* Version of context data. If no context data is available, provide 1.

*Comment* Application provides NULL\_PTR when no timestamp is available.

<span id="page-80-3"></span>**[SWS\_IdsM\_91045] Definition of ClientServerInterface IdsMService\_{Event**

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

81 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

<span id="page-80-2"></span>({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventMax

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventEnable

*Comment* Number of occurrences of the security events since last report. Permitted

<span id="page-80-1"></span>range [1, max(uint16)]. If sensor didn't maintain a special count, provide 1.

*Type* [IdsM\\_ContextDataPointerType](#page-88-2)

<span id="page-80-0"></span>contextDataPtr

*Parameters*

*Direction* IN

*Variation* – contextDataSize *Type* uint16 *Direction* IN

*Variation* – contextDataVersion *Type* uint16 *Direction* IN

*Variation* –

*Variation* – timestampPtr

*Direction* IN

*Variation* –

*Name* IdsMService\_{EventName} (draft)

*Comment* Interface to report security events to the IdsM. **Tags:** atp.Status=draft

*Possible Errors* – – –

ContextDataSize)} == 0

TimestampReporting)} == True

*Possible Errors* –

c

d

**Name}**

*Status:* DRAFT

*IsService* true

*Type* [IdsM\\_TimestampPointerType](#page-88-3)

*Type* uint16 *Direction* IN

count

Manager

*Operation* ReportSecurityEvent

*Variation* –

*Possible Errors* –

c

d

**Name}**

*Status:* DRAFT

*IsService* true

*Parameters*

*Mapped to API* [IdsM\\_ReportSecurityEvent](#page-65-3)

count.

contextDataPtr

*Direction* IN

*Variation* – contextDataSize *Type* uint16 *Direction* IN

*Variation* – contextDataVersion *Type* uint16 *Direction* IN

*Variation* –

*Variation* – timestamp

*Direction* IN

*Variation* –

*Name* IdsMService\_{EventName} (draft)

*Comment* Interface to report security events to the IdsM. **Tags:** atp.Status=draft

*Type* [IdsM\\_TimestampDataType](#page-62-4)

*Type* uint16 *Direction* IN

count

*Comment* This function shall report a security event with optional versioned context data, timestamp and

*Comment* Application provides NULL\_PTR when no context data is available.

*Comment* Size of context data. If no context data is available, provide 0.

*Comment* Version of context data. If no context data is available, provide 1.

*Comment* Pointer to timestamp used for time reference of the security event.

<span id="page-81-1"></span>**[SWS\_IdsM\_91046] Definition of ClientServerInterface IdsMService\_{Event**

<span id="page-81-0"></span>5

82 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Comment* Number of occurrences of the security event since last report. Permitted range [1, max(uint16)]. If sensor didn't maintain a special count, provide 1.

*Type* [IdsM\\_ContextDataPointerType](#page-88-2)

Manager

4 *Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall report a security event with optional versioned context data, timestamp and

*Type* [IdsM\\_{EventName}\\_ContextDataType](#page-87-3)

*Comment* Pointer to optional context data descriptor.

*Comment* Size of context data. If no context data is available, provide 0.

*Comment* Version of context data. If no context data is available, provide 0.

*Comment* Application provides NULL\_PTR when no timestamp is available.

<span id="page-82-0"></span>**[SWS\_IdsM\_91044] Definition of ClientServerInterface IdsMService\_{Event**

83 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Comment* Number of occurrences of the security events since last report. Permitted

range [1, max(uint16)]. If sensor didn't maintain a special count, provide 1.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

ContextDataSize)} > 0

*Possible Errors* – – –

count.

contextData

*Direction* IN

*Variation* – contextDataSize *Type* uint16 *Direction* IN

*Variation* – contextDataVersion *Type* uint16 *Direction* IN

*Variation* –

*Variation* – timestampPtr

*Direction* IN

*Variation* –

*Type* [IdsM\\_TimestampPointerType](#page-88-3)

*Type* uint16 *Direction* IN

count

*Operation* ReportSecurityEvent

*Variation* –

*Possible Errors* –

c

d

**Name}**

*Status:* DRAFT

*Parameters*

*Mapped to API* [IdsM\\_ReportSecurityEvent](#page-65-3)

TimestampReporting)} == False

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventMax

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventEnable

Manager

*Name* IdsMService\_{EventName} (draft)

*IsService* true

*Variation* –

*Possible Errors* –

c

*Parameters*

*Comment* Interface to report security events to the IdsM. **Tags:** atp.Status=draft

ContextDataSize)} > 0

*Possible Errors* – – –

count.

contextData

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* – contextDataVersion *Type* uint16 *Direction* IN

*Variation* –

*Variation* – timestamp

*Direction* IN

*Variation* –

*Type* [IdsM\\_TimestampDataType](#page-62-4)

*Type* uint16 *Direction* IN

count

*Operation* ReportSecurityEvent

*Mapped to API* [IdsM\\_ReportSecurityEvent](#page-65-3)

TimestampReporting)} == True

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall report a security event with optional versioned context data, timestamp and

*Type* [IdsM\\_{EventName}\\_ContextDataType](#page-87-3)

*Comment* Pointer to optional context data descriptor.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

<span id="page-83-0"></span>({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventMax

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventEnable

*Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data. If no context data is available, provide 0.

*Comment* Version of context data. If no context data is available, provide 1.

*Comment* Number of occurrences of the security events since last report. Permitted

*Comment* Pointer to timestamp used for time reference of the security event.

84 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

range [1, max(uint16)]. If sensor didn't maintain a special count, provide 1.

Manager

<span id="page-84-2"></span>**[SWS\_IdsM\_91028] Definition of ClientServerInterface IdsMSmartSensorSer-**

<span id="page-84-1"></span>Depending on the configuration of the event, thus on the number and type of parameters

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS IdsM/Ids MConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption !=

ParameterOption == Count) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

*Comment* Count value which is used as the start value for the security event, must be in

ParameterOption = Count) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

*Comment* Count value which is used as the start value for the security event, must be in

passed to the IdsM about the event, a different operation shall be used.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall be used by smart sensors to report security events with a count value to the

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

Options/IdsMEventMaxContextDataSize == 0)

range of 1...65535

*Comment* This function shall be used by smart sensors to report a security event with count value and

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

Options/IdsMEventMaxContextDataSize > 0)

range of 1...65535

*Type* [IdsM\\_{EventName}\\_ContextDataType](#page-87-3)

5

85 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-84-0"></span>**8.7.1.3 IdsM\_SmartSensorService**

*Name* IdsMSmartSensorService\_{EventName} (obsolete)

**Tags:** atp.Status=obsolete

None

IdsM. *Mapped to API* [IdsM\\_SetSecurityEventWithCount](#page-67-2)

count

*Type* uint16 *Direction* IN

*Variation* –

context data to the IdsM. *Mapped to API* [IdsM\\_SetSecurityEventWithCountContextData](#page-67-3)

> *Type* uint16 *Direction* IN

*Variation* – contextData

*Operation* SetSecurityEventWithCountContextData

count

*Operation* SetSecurityEventWithCount

*Possible Errors* – – –

*Comment* Interface to report security events to the IdsM used by a smart sensor.

**vice\_{EventName}** *Status:* OBSOLETE

*IsService* true

*Parameters*

*Parameters*

*Possible Errors* –

d

Manager

4

context data buffer>.

*Comment* This function shall be used by smart sensors to report a security event with timestamp and

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

InterfaceOptions/IdsMEventMaxContextDataSize == 0)

0...(2ˆ62 - 1)

range of 1...65535

*Comment* This function shall be used by smart sensors to report a security event with timestamp, count

5

86 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

InterfaceOptions/IdsMEventMaxContextDataSize > 0)

0...(2ˆ62 - 1)

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

ParameterOption == CountTimestamp) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMService

*Comment* Timestamp used for time reference of the security event, must be in range of

*Comment* Count value which is used as the start value for the security event, must be in

ParameterOption == CountTimestamp) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMService

*Comment* Timestamp used for time reference of the security event, must be in range of

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

count value to the IdsM. *Mapped to API* [IdsM\\_SetSecurityEventWithTimestampCount](#page-68-1)

> *Type* uint64 *Direction* IN

*Variation* –

*Variation* –

*Operation* SetSecurityEventWithTimestampCountContextData

value and context data. *Mapped to API* [IdsM\\_SetSecurityEventWithTimestampCountContextData](#page-69-1)

> *Type* uint64 *Direction* IN

*Variation* –

*Type* uint16

*Direction* IN

timestamp

count

*Type* uint16 *Direction* IN

*Operation* SetSecurityEventWithTimestampCount

timestamp

count

*Possible Errors* –

*Possible Errors* –

*Parameters*

*Parameters*

Manager

4

range of 1...65535

*Type* [IdsM\\_{EventName}\\_ContextDataType](#page-87-3)

context data buffer>.

<span id="page-86-5"></span>**[SWS\_IdsM\_91029] Definition of ClientServerInterface IdsM\_CustomTimestamp**

*Variation* – contextData

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

*Possible Errors* –

*Status:* OBSOLETE

*IsService* true

*Operation* Get

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-86-3)

*Parameters*

<span id="page-86-0"></span>**8.7.1.4 IdsM\_CustomTimestamp**

*Name* IdsM\_CustomTimestamp (obsolete)

timestamp

*Type* uint64 *Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-86-4)

*Comment* Interface to request custom timestamps from the application. **Tags:** atp.Status=obsolete

*Possible Errors* 0 E\_OK Operation successful

*Comment* This function shall request custom timestamps from the application.

*Variation* {ecuc(IdsM/IdsMGeneral/IdsMTimestamp/IdsMTimestampOption)} == Custom

<span id="page-86-4"></span><span id="page-86-3"></span><span id="page-86-2"></span><span id="page-86-1"></span>1 E\_NOT\_OK Operation failed

*Comment* Timestamp requested by the IdsM from a custom time source.

87 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

c

d

*Comment* Count value which is used as the start value for the security event, must be in

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

Manager

c

**Timestamp** d

*IsService* true

*Operation* Get

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-87-4)

<span id="page-87-1"></span>**8.7.2 Implementation Data Types**

*Name* IdsM\_{EventName}\_ContextDataType

*Description* Data type for IdsM context data.

*Kind* Array *Element type* uint8

DataSize)} Elements

<span id="page-87-2"></span>**8.7.3 IdsM\_ContextDataType**

**ContextDataType** d

*Parameters*

c

<span id="page-87-0"></span>**8.7.1.5 IdsM\_RequestCustomTimestamp**

*Name* IdsM\_RequestCustomTimestamp

timestamp

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-87-5)

*Comment* Interface to request custom timestamps from the application.

*Possible Errors* 0 E\_OK Operation successful

*Comment* This function shall request custom timestamps from the application.

*Type* [IdsM\\_TimestampDataType](#page-62-4)

*Variation* {ecuc(IdsM/IdsMGeneral/IdsMTimestamp/IdsMTimestampOption)}== Custom

<span id="page-87-6"></span><span id="page-87-5"></span><span id="page-87-4"></span>1 E\_NOT\_OK Operation failed

*Comment* Timestamp requested by the IdsM from a custom time source.

<span id="page-87-8"></span>**[SWS\_IdsM\_91016] Definition of ImplementationDataType IdsM\_{EventName}\_**

*Size* {ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMEventMaxContext

<span id="page-87-3"></span>5

88 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-87-7"></span>**[SWS\_IdsM\_91042] Definition of ClientServerInterface IdsM\_RequestCustom**

Manager

<span id="page-88-2"></span>4

<span id="page-88-4"></span>**[SWS\_IdsM\_91040] Definition of ImplementationDataType IdsM\_ContextData**

<span id="page-88-5"></span>**[SWS\_IdsM\_91041] Definition of ImplementationDataType IdsM\_Timestamp**

89 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Available via* Rte\_IdsM\_Type.h

<span id="page-88-0"></span>**8.7.4 IdsM\_ContextDataPointerType**

*Name* IdsM\_ContextDataPointerType

*Description* Data type for IdsM context data.

<span id="page-88-1"></span>**8.7.5 IdsM\_TimestampPointerType**

<span id="page-88-3"></span>*Name* IdsM\_TimestampPointerType

*Description* Data type for IdsM Timestam Pointer.

c

c

c

**PointerType** d

**PointerType** d

*Kind* Pointer *Type* uint8\*

*Available via* Rte\_IdsM\_Type.h

*Variation* –

*Kind* Pointer *Type* uint8\*

*Available via* Rte\_IdsM\_Type.h

*Variation* –

Manager

[IdsMService\\_{EventName},](#page-81-0) [IdsMService\\_{EventName},](#page-80-2)

[IdsMService\\_{EventName}](#page-79-1)

<span id="page-89-4"></span>**[SWS\_IdsM\_91030] Definition of Port IdsMService\_{EventName} provided by**

*Kind* ProvidedPort *Interface* [IdsMService\\_{EventName},](#page-78-3) [IdsMService\\_{EventName},](#page-83-0)

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

<span id="page-89-3"></span>**[SWS\_IdsM\_91025] Definition of Port IdsMSmartSensorService\_{EventName}**

*Kind* ProvidedPort *Interface* [IdsMSmartSensorService\\_{EventName}](#page-84-1)

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

90 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS) ({ecuc(IdsM/ IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption)} !=

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions}} EXISTS EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

<span id="page-89-0"></span>**8.7.6 Ports**

**module IdsM** d

*Description* –

c

d

c

<span id="page-89-1"></span>**8.7.6.1 Port IdsM\_IdsMService**

*Name* IdsMService\_{EventName}

*Argument Value(s) Value* –

**provided by module IdsM**

*Status:* OBSOLETE

*Description* –

*Argument Value(s) Value* –

None)

*Port Defined Type* [IdsM\\_SecurityEventIdType](#page-60-2)

<span id="page-89-2"></span>**8.7.6.2 Port IdsM\_IdsMSmartSensorService**

*Name* IdsMSmartSensorService\_{EventName} (obsolete)

**Tags:** atp.Status=obsolete *Port Defined Type* [IdsM\\_SecurityEventIdType](#page-60-2) Manager

<span id="page-90-0"></span>**8.7.6.3 Port IdsM\_CustomTimestamp**

*Name* IdsM\_CustomTimestamp (obsolete)

*Kind* RequiredPort *Interface* [IdsM\\_CustomTimestamp](#page-86-1)

**Tags:** atp.Status=obsolete

<span id="page-90-1"></span>**8.7.6.4 Port IdsM\_RequestCustomTimestamp**

*Name* IdsM\_RequestCustomTimestamp

**ule IdsM**

d

c

c

*Status:* OBSOLETE

*Description* –

*Variation* –

**by module IdsM** d

*Description* – *Variation* –

<span id="page-90-3"></span>**[SWS\_IdsM\_91026] Definition of Port IdsM\_CustomTimestamp required by mod-**

<span id="page-90-2"></span>**[SWS\_IdsM\_91043] Definition of Port IdsM\_RequestCustomTimestamp required**

91 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Kind* RequiredPort *Interface* [IdsM\\_RequestCustomTimestamp](#page-87-6)

Manager

«module» Dem

<span id="page-91-1"></span>**9.1 Sequence diagram for storage of qualified security events in**

Figure [9.1](#page-91-2) shows the sequence diagram for the interaction of the IdsM with the *Dem*

Dem\_SetEventStatus(Dem\_EventIdType, DEM\_EVENT\_STATUS\_FAILED)

IdsM\_DemReadQSEv(uint8\* buffer, uint16 DataLength, Dcm\_NegativeResponseCodeType\* ErrorCode)

Dem\_SetEventStatus(Dem\_EventIdType, DEM\_EVENT\_STATUS\_PASSED)

<span id="page-91-2"></span>**Figure 9.1: Dem sink for Single / Multipartition use case**

92 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

IdsM\_MainFunction()

IdsM\_MainFunction()

<span id="page-91-0"></span>**9 Sequence diagrams**

«module» IdsM

 -

-

 

 -

 --

> - - -

-

- 

**Dem**

- 

*sink*.

Manager

AUTOSAR CP R24-11

Os\_Scheduler

Dem\_MainFunction()

«module» StbM

> -- -

 - 

 - 

<span id="page-92-0"></span>**9.2 Timestamp Sequence Diagrams**

IdsM\_SetSecurityEvent()

Sensor

as timestamp source for the timestamp with AUTOSAR format.

«module» IdsM

Figure [9.2](#page-92-1) shows the sequence diagram for the interaction of the IdsM with the *StbM*

StbM\_GetCurrentTime()

Process all SEvs in input event queue. Provide all events with the determined timestamp.()

IdsM\_ProcessInputEventQueue()

Generate timestamp()

<span id="page-92-1"></span>**Figure 9.2: AUTOSAR Timestamp: The StbM is used as source for timestamp data**

93 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Store SEv in input event queue()

IdsM\_MainFunction()

Manager

AUTOSAR CP R24-11

BswDefaultTask

«SW-C» SWC

> --

 - 

 

Figure [9.3](#page-93-0) shows the sequence diagram for the interaction of the IdsM with the *SW-C*

«module» Rte

IdsM\_MainFunction()

App\_CustomTimestamd\_Get()

as timestamp source for the timestamp with custom format.

IdsMProcessInputEventQueue()

Process all SEvs in input event queue. Provide all events with the determined timestamp.()

<span id="page-93-0"></span>**Figure 9.3: Custom Timestamp: Timestamps are requested from the application**

94 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Store SEv in input event queue()

Rte\_Call\_CustomTimestamp\_Get()

«module» IdsM

Sensor

IdsM\_SetSecurityEvent()

Manager

AUTOSAR CP R24-11

BswDefaultTask

<span id="page-94-0"></span>**10 Configuration specification**

Chapter [10.2](#page-150-0) lists constraints on the configuration of the IdsM.

<span id="page-94-1"></span>**10.1 Containers and configuration parameters**

of the parameters described in chapter [7](#page-16-0) and chapter [8.](#page-59-0)

**[ECUC\_IdsM\_00001] Definition of EcucModuleDef IdsM**

**Description** Configuration of the IdsM module.

**Container Name Multiplicity Scope / Dependency**

[IdsMConfiguration](#page-114-0) 1 Configuration parameters of the module IdsM.

[IdsMGeneral](#page-95-1) 1 General configuration parameters of IdsM.

<span id="page-94-3"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

95 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Supported Config Variants** VARIANT-PRE-COMPILE

Chapter [10.3](#page-150-1) specifies published information of the module IdsM.

tainers.

IdsM.

<span id="page-94-2"></span>**10.1.1 IdsM**

*Status:* DRAFT

**Included Containers**

**Module Name** IdsM

**Post-Build Variant Support** false

d

c

In general, this chapter defines configuration parameters and their clustering into con-

Chapter [10.1](#page-94-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

Manager

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

**Figure 10.1: Intrusion Detection System Manager Overview**

<span id="page-95-2"></span>**[ECUC\_IdsM\_00002] Definition of EcucParamConfContainerDef IdsMGeneral**

+container

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

(from ECUCParameterDefinitions)

+module

<span id="page-95-0"></span>**10.1.2 IdsMGeneral**

**Container Name** IdsMGeneral **Parent Container** [IdsM](#page-94-3)

**Description** General configuration parameters of IdsM.

<span id="page-95-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IdsMDevErrorDetect](#page-96-0) 1 [\[ECUC\\_IdsM\\_00005\]](#page-96-1) [IdsMDiagnosticSupport](#page-97-0) 1 [\[ECUC\\_IdsM\\_00010\]](#page-97-2) [IdsMEnableSecurityEventReporting](#page-97-1) 1 [\[ECUC\\_IdsM\\_00085\]](#page-97-3) [IdsMInstanceId](#page-98-1) 1 [\[ECUC\\_IdsM\\_00007\]](#page-98-2) [IdsMMainFunctionPeriod](#page-98-0) 1 [\[ECUC\\_IdsM\\_00004\]](#page-98-3) [IdsMSignatureSupport](#page-99-1) 1 [\[ECUC\\_IdsM\\_00009\]](#page-99-2) [IdsMTimestampSupport](#page-99-0) 1 [\[ECUC\\_IdsM\\_00084\]](#page-99-3) [IdsMVersionInfoApi](#page-100-1) 1 [\[ECUC\\_IdsM\\_00006\]](#page-100-2) [IdsMNvmBlockDescriptor](#page-100-0) 0..1 [\[ECUC\\_IdsM\\_00013\]](#page-100-3)

96 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

d

AUTOSARParameterDefinition: EcucDefinitionCollection

Manager

the security events that the IdsM module shall report to itself in case the corresponding security related event occurs.

**Included Containers**

*Status:* DRAFT

**Parameter Name** IdsMDevErrorDetect **Parent Container** [IdsMGeneral](#page-95-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

disabled.

**Tags:** atp.Status=draft

c

d

c

**Container Name Multiplicity Scope / Dependency**

[IdsMGlobalRateLimitationFilters](#page-102-1) 0..1 Global rate limitation filters for all SEvs.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the crypto service. **Tags:** atp.Status=draft

security events. **Tags:** atp.Status=draft

[IdsMSecurityEventRefs](#page-103-1) 0..1 Container for the references to IdsMEvent elements representing

[IdsMSignature](#page-112-2) 0..1 If this container exists all qualified security events are signed by

[IdsMTimestamp](#page-110-2) 0..1 If this container exists a timestamp field is added to all qualified

<span id="page-96-1"></span>**[ECUC\_IdsM\_00005] Definition of EcucBooleanParamDef IdsMDevErrorDetect**

**Description** This parameter enables/disables the Development Error Detection and Notification.

code due to increased runtime and ROM needs.

**Link time** –

**Post-build time** –

97 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-96-0"></span>true: Development error detection is enabled. false: Development error detection is

Note: In general, the development error detection is recommended during pre-test phase. It is not recommended to enable the development error detection in production

Manager

<span id="page-97-2"></span>**[ECUC\_IdsM\_00010] Definition of EcucBooleanParamDef IdsMDiagnosticSup-**

**Description** Enables or disables the Dcm APIs which are used to read and write certain values of

**Tags:** atp.Status=draft

<span id="page-97-0"></span>the IdsM module through the diagnostic communication manager. true: Dcm APIs are enabled false: Dcm APIs are disabled

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-97-3"></span>**[ECUC\_IdsM\_00085] Definition of EcucBooleanParamDef IdsMEnableSecurity**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

98 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**port**

d

c

d

c

*Status:* DRAFT

**Parameter Name** IdsMDiagnosticSupport

**Type** EcucBooleanParamDef

**Parameter Name** IdsMEnableSecurityEventReporting

**Description** Switches the reporting of internal security events.

<span id="page-97-1"></span>• true: reporting is enabled. • false: reporting is disabled. **Tags:** atp.Status=draft

**Parent Container** [IdsMGeneral](#page-95-1)

**Multiplicity** 1

**Value Configuration Class**

**EventReporting** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-95-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

Manager

<span id="page-98-2"></span>**[ECUC\_IdsM\_00007] Definition of EcucIntegerParamDef IdsMInstanceId**

MSensorInstanceId.

**Tags:** atp.Status=draft

**Description** The unique identifier of the sending IdsM instance. This ID helps identifying the origin

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_IdsM\_00004] Definition of EcucFloatParamDef IdsMMainFunctionPeriod**

**Description** The period between successive calls to the IdsM main function (as float in seconds).

**Link time** –

**Post-build time** –

99 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-98-0"></span>**Tags:** atp.Status=draft

<span id="page-98-1"></span>of a SEv, together with the SEv configuration parameters: ExternalEventId and the Ids

Note: There is only one IdsM (from the AUTOSAR Classic Platform) instance per ECU.

*Status:* DRAFT

**Parameter Name** IdsMInstanceId **Parent Container** [IdsMGeneral](#page-95-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IdsMMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [IdsMGeneral](#page-95-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 0.01 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

d

c

d

c

Manager

<span id="page-99-2"></span>**[ECUC\_IdsM\_00009] Definition of EcucBooleanParamDef IdsMSignatureSupport**

**Description** This parameter enables/disables the functionality of sending messages to the network

**Link time** –

**Post-build time** –

<span id="page-99-3"></span>**[ECUC\_IdsM\_00084] Definition of EcucBooleanParamDef IdsMTimestampSup-**

**Description** This parameter enables/disables the functionality of timestamping and accepting

**Link time** –

**Post-build time** –

100 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-99-0"></span>timestamps for reported SEvs. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-99-1"></span>with a signature of encryption calculated by the crypto services.

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** IdsMSignatureSupport

**Type** EcucBooleanParamDef

**Parameter Name** IdsMTimestampSupport

**Type** EcucBooleanParamDef

**Parent Container** [IdsMGeneral](#page-95-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-95-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

**port**

d

c

*Status:* DRAFT

Manager

<span id="page-100-2"></span>**[ECUC\_IdsM\_00006] Definition of EcucBooleanParamDef IdsMVersionInfoApi**

**Description** This parameter enables/disables the function IdsM\_GetVersionInfo() to get major, minor and patch version information of the module.

**Link time** –

**Post-build time** –

<span id="page-100-3"></span>**[ECUC\_IdsM\_00013] Definition of EcucReferenceDef IdsMNvmBlockDescriptor**

**Description** Choose a NvM block descriptor reference, that is used to load and store the non-volatile data of IdsM module.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

101 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

MRomBlockData **Tags:** atp.Status=draft

<span id="page-100-0"></span>The supported NvM block names are: RAM: IdsM\_NvMRamBlockData ROM: IdsM\_Nv

**Pre-compile time** X All Variants

<span id="page-100-1"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** IdsMVersionInfoApi **Parent Container** [IdsMGeneral](#page-95-1)

**Type** EcucBooleanParamDef

**Parameter Name** IdsMNvmBlockDescriptor

**Type** Reference to NvMBlockDescriptor

**Parent Container** [IdsMGeneral](#page-95-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

d

c

d

c

Manager

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

IdsMMainFunctionPeriod: EcucFloatParamDef

IdsMEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

> IdsMVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1

IdsMGlobalRateLimitationFilters: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMDiagnosticSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMSignature: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMNvmBlockDescriptor: EcucReferenceDef

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

IdsMTimestamp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 IdsMInstanceId: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

min = 0 max = 1023 lowerMultiplicity = 1 upperMultiplicity = 1

> IdsMSignatureSupport: EcucBooleanParamDef

> IdsMDevErrorDetect: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMSignatureLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

IdsMTimestampOption: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMCsmJobReference: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMStbmTimeBaseReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Figure 10.2: IdsM general configuration overview**

102 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

lowerMultiplicity = 1 upperMultiplicity = 1

IdsMTimestampSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0.01 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

+parameter

+subContainer

+subContainer

+reference

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

Manager

AUTOSAR CP R24-11

AUTOSAR: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

Custom: EcucEnumerationLiteralDef

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from StbMSynchronizedTimeBase)

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1 (from Nvm)

+destination

+destination

+literal

+literal

+destination

TimeInterval" this filter forwards all the SEvs until reaching the

Note: Each possible SEv counts as a single one, regardless of

reaching the limit "IdsMTrafficLimitationMaximumBytes". The limit is measured in incoming amount of bytes.

This filter forwards SEvs only, if the accumulated sizes of all incoming SEvs in the current traffic limitation time interval up until the current SEv is smaller or equal than a configurable maximum number of bytes "IdsMTrafficLimitationMaximum Bytes". The length of the traffic limitation time interval is configurable in "IdsMTrafficLimitationTimeInterval".

This filter is not specific to a single SEv but it applies to all SEvs

handled by the current IdsM instance.

**Tags:** atp.Status=draft

103 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

limit "IdsMRateLimitationMaximumEvents". The limit is measured in number of incoming SEvs. Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs handled by the current IdsM

<span id="page-102-0"></span>**10.1.3 IdsMGlobalRateLimitationFilter**

**Container Name** IdsMGlobalRateLimitationFilters

**Description** Global rate limitation filters for all SEvs.

**Container Name Multiplicity Scope / Dependency**

<span id="page-102-1"></span>**Tags:** atp.Status=draft

**Parent Container** [IdsMGeneral](#page-95-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**LimitationFilters** *Status:* DRAFT

d

c

**[ECUC\_IdsM\_00008] Definition of EcucParamConfContainerDef IdsMGlobalRate**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[IdsMFilterEventRateLimitation](#page-107-2) 0..1 For configurable time intervals of length "IdsMRateLimitation

instance.

[IdsMFilterTrafficLimitation](#page-109-1) 0..1 The traffic limitation filter forwards all the incoming SEvs until

its counter value. **Tags:** atp.Status=draft Manager

IdsMFilterEventRateLimitation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterTrafficLimitation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: IdsM global rate limitation overview**

**[ECUC\_IdsM\_00073] Definition of EcucParamConfContainerDef IdsMSecurity**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

104 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

+subContainer

+subContainer

IdsMGlobalRateLimitationFilters: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-103-0"></span>**10.1.4 IdsMSecurityEventRefs**

**Container Name** IdsMSecurityEventRefs

event occurs.

**Tags:** atp.Status=draft

**Parent Container** [IdsMGeneral](#page-95-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**EventRefs**

d

*Status:* DRAFT

+subContainer

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Manager

AUTOSAR CP R24-11

IdsMRateLimitationTimeInterval: EcucFloatParamDef

IdsMRateLimitationMaximumEvents: EcucIntegerParamDef

IdsMTrafficLimitationTimeInterval: EcucFloatParamDef

IdsMTrafficLimitationMaximumBytes: EcucIntegerParamDef

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-103-1"></span>that the IdsM module shall report to itself in case the corresponding security related

+parameter

+parameter

+parameter

0..1 [\[ECUC\\_IdsM\\_00075\]](#page-105-1)

0..1 [\[ECUC\\_IdsM\\_00081\]](#page-106-1)

**Included Parameters**

**No Included Containers**

**TION\_ERROR** *Status:* DRAFT

[E](#page-105-0)

[BLE](#page-106-0)

c

d

c

[SEV\\_IDSM\\_NO\\_CONTEXT\\_DATA\\_BUFFER\\_AVAILABL](#page-105-0)

[SEV\\_IDSM\\_NO\\_QUALIFIED\\_EVENT\\_BUFFER\\_AVAILA](#page-106-0)

**Parameter Name** SEV\_IDSM\_COMMUNICATION\_ERROR

**Type** Symbolic name reference to [IdsMEvent](#page-134-1)

**Description** An error occurred when sending a QSEv via PDU.

<span id="page-104-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IdsMSecurityEventRefs](#page-103-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name Multiplicity ECUC ID**

[SEV\\_IDSM\\_COMMUNICATION\\_ERROR](#page-104-0) 0..1 [\[ECUC\\_IdsM\\_00077\]](#page-104-1)

[SEV\\_IDSM\\_NO\\_EVENT\\_BUFFER\\_AVAILABLE](#page-105-2) 0..1 [\[ECUC\\_IdsM\\_00074\]](#page-105-3)

[SEV\\_IDSM\\_TRAFFIC\\_LIMITATION\\_EXCEEDED](#page-106-2) 0..1 [\[ECUC\\_IdsM\\_00076\]](#page-106-3)

<span id="page-104-1"></span>**[ECUC\_IdsM\_00077] Definition of EcucReferenceDef SEV\_IDSM\_COMMUNICA-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

105 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Manager

<span id="page-105-1"></span>**[ECUC\_IdsM\_00075] Definition of EcucReferenceDef SEV\_IDSM\_NO\_CONTEXT\_**

**Description** The context data of an incoming event cannot be stored because there are no more

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-105-3"></span>**[ECUC\_IdsM\_00074] Definition of EcucReferenceDef SEV\_IDSM\_NO\_EVENT\_**

**Description** A SEv cannot be handled because there are no more event buffers available to process

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

106 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_IDSM\_NO\_CONTEXT\_DATA\_BUFFER\_AVAILABLE

context data buffers available. **Tags:** atp.Status=draft

**DATA\_BUFFER\_AVAILABLE**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**BUFFER\_AVAILABLE**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Parent Container** [IdsMSecurityEventRefs](#page-103-1)

**Type** Symbolic name reference to [IdsMEvent](#page-134-1)

**Parameter Name** SEV\_IDSM\_NO\_EVENT\_BUFFER\_AVAILABLE

<span id="page-105-2"></span>the event.

**Type** Symbolic name reference to [IdsMEvent](#page-134-1)

**Tags:** atp.Status=draft

**Parent Container** [IdsMSecurityEventRefs](#page-103-1)

*Status:* DRAFT

d

c

d

c

<span id="page-105-0"></span>Manager

<span id="page-106-1"></span>**[ECUC\_IdsM\_00081] Definition of EcucReferenceDef SEV\_IDSM\_NO\_QUALI-**

**Description** A security event is raised when a QSEv has to be dropped due to insufficient QSEv

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-106-3"></span>**[ECUC\_IdsM\_00076] Definition of EcucReferenceDef SEV\_IDSM\_TRAFFIC\_LIMI-**

<span id="page-106-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

107 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_IDSM\_NO\_QUALIFIED\_EVENT\_BUFFER\_AVAILABLE

buffers available. **Tags:** atp.Status=draft

**Type** Symbolic name reference to [IdsMEvent](#page-134-1)

**Parameter Name** SEV\_IDSM\_TRAFFIC\_LIMITATION\_EXCEEDED

**Type** Symbolic name reference to [IdsMEvent](#page-134-1)

**Description** The current traffic exceeds a configured traffic limitation. **Tags:** atp.Status=draft

**Parent Container** [IdsMSecurityEventRefs](#page-103-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**FIED\_EVENT\_BUFFER\_AVAILABLE**

**Parent Container** [IdsMSecurityEventRefs](#page-103-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**TATION\_EXCEEDED**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

<span id="page-106-0"></span>Manager

<span id="page-107-0"></span>**10.1.5 IdsMFilterEventRateLimitation**

**Container Name** IdsMFilterEventRateLimitation **Parent Container** [IdsMGlobalRateLimitationFilters](#page-102-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**imumEvents**

*Status:* DRAFT

**Multiplicity** 1

**Range** 1 .. 65535

**Type** EcucIntegerParamDef

c

d

instance.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IdsMRateLimitationMaximumEvents **Parent Container** [IdsMFilterEventRateLimitation](#page-107-2)

[IdsMRateLimitationMaximumEvents](#page-107-1) 1 [\[ECUC\\_IdsM\\_00055\]](#page-107-3) [IdsMRateLimitationTimeInterval](#page-108-1) 1 [\[ECUC\\_IdsM\\_00054\]](#page-108-2)

**RateLimitation** *Status:* DRAFT

d

**[ECUC\_IdsM\_00053] Definition of EcucParamConfContainerDef IdsMFilterEvent**

**Description** For configurable time intervals of length "IdsMRateLimitationTimeInterval" this filter

The limit is measured in number of incoming SEvs.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-107-3"></span>**[ECUC\_IdsM\_00055] Definition of EcucIntegerParamDef IdsMRateLimitationMax-**

**Description** The maximum number of SEvs which are passed on by this filter in a single rate

<span id="page-107-1"></span>5

108 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

limitation time interval. **Tags:** atp.Status=draft

<span id="page-107-2"></span>forwards all the SEvs until reaching the limit "IdsMRateLimitationMaximumEvents".

Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs handled by the current IdsM

Note: Each possible SEv counts as a single one, regardless of its counter value.

Manager

4

<span id="page-108-2"></span>**[ECUC\_IdsM\_00054] Definition of EcucFloatParamDef IdsMRateLimitationTime**

<span id="page-108-1"></span>Note: Shall be configured as a multiple of the IdsM main function period.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Time interval length of the event rate limitation filter (as float in seconds).

**Link time** –

**Post-build time** –

**[ECUC\_IdsM\_00056] Definition of EcucParamConfContainerDef IdsMFilterTraffic**

109 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IdsMRateLimitationTimeInterval **Parent Container** [IdsMFilterEventRateLimitation](#page-107-2)

**Value Configuration Class**

c

d

c

d

**Limitation**

*Status:* DRAFT

**Interval**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-108-0"></span>**10.1.6 IdsMFilterTrafficLimitation**

**Type** EcucFloatParamDef

Manager

**Container Name** IdsMFilterTrafficLimitation **Parent Container** [IdsMGlobalRateLimitationFilters](#page-102-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**MaximumBytes** *Status:* DRAFT

c

d

c

Interval".

IdsM instance. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IdsMTrafficLimitationMaximumBytes

<span id="page-109-0"></span>time interval.

**Tags:** atp.Status=draft

**Parent Container** [IdsMFilterTrafficLimitation](#page-109-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

[IdsMTrafficLimitationMaximumBytes](#page-109-0) 1 [\[ECUC\\_IdsM\\_00058\]](#page-109-2) [IdsMTrafficLimitationTimeInterval](#page-110-1) 1 [\[ECUC\\_IdsM\\_00057\]](#page-110-3)

**Description** The traffic limitation filter forwards all the incoming SEvs until reaching the limit "Ids

The limit is measured in incoming amount of bytes.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-109-2"></span>**[ECUC\_IdsM\_00058] Definition of EcucIntegerParamDef IdsMTrafficLimitation**

**Description** The maximum number of bytes to be sent out by the IdsM in a single traffic limitation

**Link time** –

**Post-build time** –

110 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

This filter forwards SEvs only, if the accumulated sizes of all incoming SEvs in the current traffic limitation time interval up until the current SEv is smaller or equal than a configurable maximum number of bytes "IdsMTrafficLimitationMaximumBytes". The length of the traffic limitation time interval is configurable in "IdsMTrafficLimitationTime

This filter is not specific to a single SEv but it applies to all SEvs handled by the current

<span id="page-109-1"></span>MTrafficLimitationMaximumBytes".

Manager

<span id="page-110-3"></span>**[ECUC\_IdsM\_00057] Definition of EcucFloatParamDef IdsMTrafficLimitationTime**

<span id="page-110-1"></span>Note: Shall be configured as a multiple of the IdsM main function period.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_IdsM\_00060] Definition of EcucParamConfContainerDef IdsMTimestamp**

**Description** If this container exists a timestamp field is added to all qualified security events.

**Link time** –

**Post-build time** –

111 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-110-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IdsMTimestampOption](#page-111-0) 1 [\[ECUC\\_IdsM\\_00012\]](#page-111-1) [IdsMStbmTimeBaseReference](#page-111-2) 0..1 [\[ECUC\\_IdsM\\_00014\]](#page-111-3)

**Interval**

d

c

d

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

<span id="page-110-0"></span>**10.1.7 IdsMTimestamp**

*Status:* DRAFT

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** IdsMTimestamp **Parent Container** [IdsMGeneral](#page-95-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Type** EcucFloatParamDef

**Parameter Name** IdsMTrafficLimitationTimeInterval **Parent Container** [IdsMFilterTrafficLimitation](#page-109-1)

**Description** Length of the traffic limitation time interval (as float in seconds).

**Tags:** atp.Status=draft

Manager

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-111-1"></span>**[ECUC\_IdsM\_00012] Definition of EcucEnumerationParamDef IdsMTimestamp**

**Description** This parameter speciies if the origin of the timestamp is from the AUTOSAR stack or from the application (custom timestamp).

AUTOSAR –

Custom –

**Link time** –

**Post-build time** –

<span id="page-111-3"></span>**[ECUC\_IdsM\_00014] Definition of EcucReferenceDef IdsMStbmTimeBaseRefer-**

**Description** This parameter references the time source when the origin of the timestamp is

**Link time** –

**Post-build time** –

**Link time** –

5

112 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-111-0"></span>**Tags:** atp.Status=draft

c

d

**Option**

**Range**

c

d

**ence**

*Status:* DRAFT

*Status:* DRAFT

**Parameter Name** IdsMTimestampOption **Parent Container** [IdsMTimestamp](#page-110-2)

**Type** EcucEnumerationParamDef

**Parameter Name** IdsMStbmTimeBaseReference

<span id="page-111-2"></span>AUTOSAR.

**Type** Reference to StbMSynchronizedTimeBase

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [IdsMTimestamp](#page-110-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

Manager

4

**[ECUC\_IdsM\_00059] Definition of EcucParamConfContainerDef IdsMSignature**

**Description** If this container exists all qualified security events are signed by the crypto service.

**Link time** –

**Post-build time** –

<span id="page-112-3"></span>**[ECUC\_IdsM\_00011] Definition of EcucIntegerParamDef IdsMSignatureLength**

**Description** This parameter defines the length of the signature in bytes calculated by the crypto

5

113 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-112-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IdsMSignatureLength](#page-112-1) 1 [\[ECUC\\_IdsM\\_00011\]](#page-112-3) [IdsMCsmJobReference](#page-113-1) 1 [\[ECUC\\_IdsM\\_00015\]](#page-113-2)

**Post-build time** –

**Scope / Dependency** scope: local

**Container Name** IdsMSignature **Parent Container** [IdsMGeneral](#page-95-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** IdsMSignatureLength **Parent Container** [IdsMSignature](#page-112-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

<span id="page-112-1"></span>service.

**Tags:** atp.Status=draft

<span id="page-112-0"></span>**10.1.8 IdsMSignature**

*Status:* DRAFT

c

d

c

d

Manager

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-113-2"></span>**[ECUC\_IdsM\_00015] Definition of EcucReferenceDef IdsMCsmJobReference**

**Description** This parameter references the Csm job that is used to generate signatures when qualified security events must be signed.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_IdsM\_00003] Definition of EcucParamConfContainerDef IdsMConfigura-**

114 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-113-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**Parameter Name** IdsMCsmJobReference

**Type** Reference to CsmJob

**Parent Container** [IdsMSignature](#page-112-2)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-113-0"></span>**10.1.9 IdsMConfiguration**

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**tion**

d

*Status:* DRAFT

Manager

BlockFilter to suspend the collection of security events. The active state is reported by the BswM via IdsM\_BswM\_State

A filter receives a SEv, checks condition(s) and, e.g. - forwards SEv immediately/later - drops SEv - stores SEv - modifies SEv Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM Instance) - Traffic Limitation (per IdsM Instance)

**Container Name** IdsMConfiguration

**Description** Configuration parameters of the module IdsM.

**Container Name Multiplicity Scope / Dependency**

<span id="page-114-0"></span>**Tags:** atp.Status=draft

[IdsMBlockState](#page-144-1) 0..16 Configuration of an IdsM blocking state used in the IdsMState

[IdsMBufferConfiguration](#page-128-1) 1 Configuration of the event buffers and context data buffers used by IdsM.

[IdsMEvent](#page-134-1) 1..65535 Configuration of the IdsM Event unit which is reported by a

[IdsMFilterChain](#page-115-1) 0..\* A filter chain is a combination of filters that affects one or more SEvs.

[IdsMPdus](#page-124-1) 0..1 Configuration of the PDU references used to send the events data.

115 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[IdsMContextDataModification](#page-145-1) 0..1 Configuration of context data modifier callouts.

Changed().

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

sensor and its parameters.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Parent Container** [IdsM](#page-94-3)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

Manager

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

IdsMPdus: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMBufferConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

**Figure 10.4: IdsM configuration overview**

**[ECUC\_IdsM\_00016] Definition of EcucParamConfContainerDef IdsMFilterChain**

**Description** A filter chain is a combination of filters that affects one or more SEvs.

drops SEv - stores SEv - modifies SEv

Traffic Limitation (per IdsM Instance)

5

116 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

+subContainer

+subContainer

+subContainer

IdsMBlockState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 16

IdsMContextDataModification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-115-1"></span>A filter receives a SEv, checks condition(s) and, e.g. - forwards SEv immediately/later -

Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM Instance) -

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-115-0"></span>**10.1.10 IdsMFilterChain**

**Container Name** IdsMFilterChain **Parent Container** [IdsMConfiguration](#page-114-0)

**Post-Build Variant Multiplicity** false

*Status:* DRAFT

d

Manager

filter during a single aggregation time interval are not forwarded

Instead, only the last or the first received SEv is stored in an aggregation buffer, depending on the configuration of "Ids

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered SEv is sent out and the aggregation buffer

If there was no incoming SEv until the end of the aggregation

filter drops the first "IdsMEventThresholdNumber - 1" SEvs and forwards all other incoming SEvs immediately until the end of the

4

**Link time** –

**Post-build time** –

[IdsMBlockStateFilter](#page-118-1) 0..1 This state filter drops SEvs if the current State reported by the

[IdsMEventAggregationFilter](#page-120-1) 0..1 All received events of a certain event ID that are received by this

immediately.

is cleared.

[IdsMEventThresholdFilter](#page-122-1) 0..1 During each time interval "IdsMEventThresholdTimeInterval", the

[IdsMForwardEveryNthFilter](#page-119-2) 0..1 Out of all incoming SEVs, drop all but every nth. Those will be

117 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

time interval.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

forwarded without modification.

BswM is in this state filter list. **Tags:** atp.Status=draft

MContextDataSourceSelector".

time interval, no message will be sent.

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Pre-compile time** X All Variants

Manager

IdsMNthParameter: EcucIntegerParamDef

IdsMEventAggregationTimeInterval: EcucFloatParamDef

IdsMContextDataSourceSelector: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMEventThresholdTimeInterval: EcucFloatParamDef

IDSM\_FILTERS\_CTX\_USE\_LAST: EcucEnumerationLiteralDef

+literal

IDSM\_FILTERS\_CTX\_USE\_FIRST: EcucEnumerationLiteralDef

IdsMEventThresholdNumber: EcucIntegerParamDef

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+literal

min = 2 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.5: IdsM filter chain overview**

118 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

+parameter

min = 2 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> IdsMBlockStateFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IdsMForwardEveryNthFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IdsMEventAggregationFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IdsMEventThresholdFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

Manager

**[ECUC\_IdsM\_00021] Definition of EcucParamConfContainerDef IdsMBlockState**

**Description** This state filter drops SEvs if the current State reported by the BswM is in this state

**Link time** –

**Post-build time** –

<span id="page-118-3"></span>**[ECUC\_IdsM\_00051] Definition of EcucReferenceDef IdsMBlockStateReference**

<span id="page-118-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

119 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-118-0"></span>**10.1.11 IdsMBlockStateFilter**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Container Name** IdsMBlockStateFilter **Parent Container** [IdsMFilterChain](#page-115-1)

**Parameter Name** IdsMBlockStateReference **Parent Container** [IdsMBlockStateFilter](#page-118-1)

**Type** Reference to [IdsMBlockState](#page-144-1)

**Multiplicity** 1..16

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-118-1"></span>filter list.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** The collection of SEvs during this state will be suspended. **Tags:** atp.Status=draft

[IdsMBlockStateReference](#page-118-2) 1..16 [\[ECUC\\_IdsM\\_00051\]](#page-118-3)

**Filter**

d

c

d

c

*Status:* DRAFT

Manager

<span id="page-119-0"></span>**10.1.12 IdsMForwardEveryNthFilter**

**Container Name** IdsMForwardEveryNthFilter

<span id="page-119-2"></span>modification.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IdsMNthParameter](#page-119-1) 1 [\[ECUC\\_IdsM\\_00023\]](#page-119-3)

**Parent Container** [IdsMFilterChain](#page-115-1)

**Parameter Name** IdsMNthParameter **Parent Container** [IdsMForwardEveryNthFilter](#page-119-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 2 .. 65535

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**eryNthFilter**

d

c

d

c

*Status:* DRAFT

**[ECUC\_IdsM\_00022] Definition of EcucParamConfContainerDef IdsMForwardEv-**

**Description** Out of all incoming SEVs, drop all but every nth. Those will be forwarded without

**Link time** –

**Post-build time** –

<span id="page-119-3"></span>**[ECUC\_IdsM\_00023] Definition of EcucIntegerParamDef IdsMNthParameter**

**Description** For each SEv ID for which this filter is configured, this parameter assigns the

**Link time** –

**Post-build time** –

120 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

<span id="page-119-1"></span>appropriate n. Only 1 from n SEvs will be forwarded.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Manager

<span id="page-120-0"></span>**10.1.13 IdsMEventAggregationFilter**

**Container Name** IdsMEventAggregationFilter

cleared.

will be sent.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IdsMContextDataSourceSelector](#page-121-1) 1 [\[ECUC\\_IdsM\\_00026\]](#page-121-2) [IdsMEventAggregationTimeInterval](#page-121-0) 1 [\[ECUC\\_IdsM\\_00025\]](#page-121-3)

**Parent Container** [IdsMFilterChain](#page-115-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**gregationFilter** *Status:* DRAFT

d

**[ECUC\_IdsM\_00024] Definition of EcucParamConfContainerDef IdsMEventAg-**

**Description** All received events of a certain event ID that are received by this filter during a single aggregation time interval are not forwarded immediately.

<span id="page-120-1"></span>Instead, only the last or the first received SEv is stored in an aggregation buffer,

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered SEv is sent out and the aggregation buffer is

If there was no incoming SEv until the end of the aggregation time interval, no message

depending on the configuration of "IdsMContextDataSourceSelector".

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

121 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Manager

<span id="page-121-2"></span>**[ECUC\_IdsM\_00026] Definition of EcucEnumerationParamDef IdsMContextData**

**Description** The resulting SEv from the aggregation filter contains the context data from one of the

IDSM\_FILTERS\_CTX\_USE\_FIRST = ContextData of first received SEv is used for

IDSM\_FILTERS\_CTX\_USE\_LAST = ContextData of last received SEv is used for

–

–

<span id="page-121-0"></span>Note: Shall be configured as a multiple of the IdsM main function period.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

122 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-121-1"></span>following two sources:

IDSM\_FILTERS\_CTX\_USE\_

IDSM\_FILTERS\_CTX\_USE\_

**Link time** –

**Post-build time** –

<span id="page-121-3"></span>**[ECUC\_IdsM\_00025] Definition of EcucFloatParamDef IdsMEventAggregation**

resulting QSEv.

resulting QSEv. **Tags:** atp.Status=draft

FIRST

LAST

**Parameter Name** IdsMEventAggregationTimeInterval **Parent Container** [IdsMEventAggregationFilter](#page-120-1)

**Description** Length of the aggregation time interval (as float in seconds).

**Tags:** atp.Status=draft

**SourceSelector** *Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** IdsMContextDataSourceSelector **Parent Container** [IdsMEventAggregationFilter](#page-120-1)

**Type** EcucEnumerationParamDef

d

**Range**

c

d

**TimeInterval**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Type** EcucFloatParamDef

Manager

4

**[ECUC\_IdsM\_00027] Definition of EcucParamConfContainerDef IdsMEvent**

**Description** During each time interval "IdsMEventThresholdTimeInterval", the filter drops the first

immediately until the end of the time interval.

**Link time** –

**Post-build time** –

123 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IdsMEventThresholdNumber](#page-123-0) 1 [\[ECUC\\_IdsM\\_00029\]](#page-123-2) [IdsMEventThresholdTimeInterval](#page-123-1) 1 [\[ECUC\\_IdsM\\_00028\]](#page-123-3)

<span id="page-122-1"></span>"IdsMEventThresholdNumber - 1" SEvs and forwards all other incoming SEvs

**Scope / Dependency** scope: local

<span id="page-122-0"></span>**10.1.14 IdsMEventThresholdFilter**

**Container Name** IdsMEventThresholdFilter

**Parent Container** [IdsMFilterChain](#page-115-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

**ThresholdFilter** *Status:* DRAFT

Manager

<span id="page-123-2"></span>**[ECUC\_IdsM\_00029] Definition of EcucIntegerParamDef IdsMEventThreshold**

**Description** This parameter assigns the threshold 'p' for each SEv ID affected by this threshold

**Link time** –

**Post-build time** –

<span id="page-123-3"></span>**[ECUC\_IdsM\_00028] Definition of EcucFloatParamDef IdsMEventThresholdTime**

<span id="page-123-1"></span>Note: Shall be configured as a multiple of the IdsM main function period.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

124 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-123-0"></span>filter. All SEvs ' p-1' are dropped, SEvs equal or greater than 'p' are forwarded.

**Number**

d

c

d

c

**Interval**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 2 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** IdsMEventThresholdTimeInterval **Parent Container** [IdsMEventThresholdFilter](#page-122-1)

**Description** Length of the threshold time interval (as float in seconds).

**Tags:** atp.Status=draft

**Parameter Name** IdsMEventThresholdNumber **Parent Container** [IdsMEventThresholdFilter](#page-122-1)

**Type** EcucIntegerParamDef

Manager

If the total size of the QSEv's data to be transmitted fits in a single frame of the underlying bus, the IF PDU is used.

If the total size of the QSEv's data to be transmitted is bigger than the size of a single frame of the underlying bus, the TP PDU

**[ECUC\_IdsM\_00018] Definition of EcucParamConfContainerDef IdsMPdus**

<span id="page-124-1"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Configuration of the PDU references used to send the events data. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Link time** –

**Post-build time** –

[IdsMIfTxPdu](#page-125-1) 0..1 IF PDU used to transmit a QSEv via the PduR to the IdsR.

[IdsMTpTxPdu](#page-127-1) 0..1 TP PDU used to transmit a QSEv via the PduR to the IdsR.

is used.

125 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-124-0"></span>**10.1.15 IdsMPdus**

*Status:* DRAFT

**Container Name** IdsMPdus **Parent Container** [IdsMConfiguration](#page-114-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

d

c

Manager

+destination

+destination

IdsMIfTxPduHandleId: EcucIntegerParamDef

IdsMIfTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMTpTxPduHandleId: EcucIntegerParamDef

IdsMTpTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

<span id="page-125-1"></span>If the total size of the QSEv's data to be transmitted fits in a single frame of the

**Pre-compile time** X All Variants

+reference

**Figure 10.6: IdsM Pdus overview**

**[ECUC\_IdsM\_00040] Definition of EcucParamConfContainerDef IdsMIfTxPdu**

**Description** IF PDU used to transmit a QSEv via the PduR to the IdsR.

**Tags:** atp.Status=draft

underlying bus, the IF PDU is used.

**Link time** –

**Post-build time** –

126 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

+parameter

+reference

+parameter

min = 0 max = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMPdus: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-125-0"></span>**10.1.16 IdsMIfTxPdu**

**Container Name** IdsMIfTxPdu **Parent Container** [IdsMPdus](#page-124-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

*Status:* DRAFT

d

+subContainer

IdsMIfTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

IdsMTpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Manager

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** IdsMIfTxPduHandleId

**Parent Container** [IdsMIfTxPdu](#page-125-1)

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 0 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** IdsMIfTxPduRef **Parent Container** [IdsMIfTxPdu](#page-125-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

c

d

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Description** IdsM does not use this parameter, content will be ignored.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-126-3"></span>**[ECUC\_IdsM\_00042] Definition of EcucReferenceDef IdsMIfTxPduRef**

**Description** Reference to the IF PDU used for transmission of the QSEvs. **Tags:** atp.Status=draft

[IdsMIfTxPduHandleId](#page-126-0) 1 [\[ECUC\\_IdsM\\_00041\]](#page-126-1) [IdsMIfTxPduRef](#page-126-2) 1 [\[ECUC\\_IdsM\\_00042\]](#page-126-3)

<span id="page-126-1"></span>**[ECUC\_IdsM\_00041] Definition of EcucIntegerParamDef IdsMIfTxPduHandleId**

<span id="page-126-0"></span>The existence of this parameter is needed by PduR.

**Pre-compile time** X All Variants

<span id="page-126-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

127 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Manager

**[ECUC\_IdsM\_00043] Definition of EcucParamConfContainerDef IdsMTpTxPdu**

frame of the underlying bus, the TP PDU is used.

**Link time** –

**Post-build time** –

<span id="page-127-3"></span>**[ECUC\_IdsM\_00044] Definition of EcucIntegerParamDef IdsMTpTxPduHandleId**

<span id="page-127-2"></span>The existence of this parameter is needed by PduR.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-127-1"></span>If the total size of the QSEv's data to be transmitted is bigger than the size of a single

**Description** TP PDU used to transmit a QSEv via the PduR to the IdsR.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** IdsM does not use this parameter, content will be ignored.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

128 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[IdsMTpTxPduHandleId](#page-127-2) 1 [\[ECUC\\_IdsM\\_00044\]](#page-127-3) [IdsMTpTxPduRef](#page-128-2) 1 [\[ECUC\\_IdsM\\_00045\]](#page-128-3)

<span id="page-127-0"></span>**10.1.17 IdsMEventTpTxPdu**

**Container Name** IdsMTpTxPdu **Parent Container** [IdsMPdus](#page-124-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** IdsMTpTxPduHandleId

**Parent Container** [IdsMTpTxPdu](#page-127-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 0 **Default value** 0 **Post-Build Variant Value** false

c

d

*Status:* DRAFT

d

Manager

4

<span id="page-128-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-128-4"></span>**[ECUC\_IdsM\_00019] Definition of EcucParamConfContainerDef IdsMBufferCon-**

**Description** Configuration of the event buffers and context data buffers used by IdsM.

[IdsMEventDisplacementStrategy](#page-129-0) 1 [\[ECUC\\_IdsM\\_00083\]](#page-129-3)

129 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-128-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-128-3"></span>**[ECUC\_IdsM\_00045] Definition of EcucReferenceDef IdsMTpTxPduRef**

**Description** Reference to the TP PDU used for transmission of the QSEvs. **Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Parameter Name** IdsMTpTxPduRef **Parent Container** [IdsMTpTxPdu](#page-127-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-128-0"></span>**10.1.18 IdsMBufferConfiguration**

**Container Name** IdsMBufferConfiguration **Parent Container** [IdsMConfiguration](#page-114-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

c

d

c

d

**figuration**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

*Status:* DRAFT

Manager

Depending on the type of SEv that is processed, there can be

<span id="page-129-0"></span>If the buffer is full and a new event is generated/ received, IdsM discards the newly generated/

If the buffer is full and a new event is generated/ received, IdsM discards the least severe event in the buffer and replaces it with the newly generated/received event. The implementation

defines the behavior for tie breaking.

significant differences in sizes of the context data.

received event.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Included Containers**

**placementStrategy** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Range**

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IdsMEventDisplacementStrategy

**Parent Container** [IdsMBufferConfiguration](#page-128-1)

**Type** EcucEnumerationParamDef

[IdsMEventBuffers](#page-132-2) 1 Buffers used to store the SEvs.

[IdsMQualifiedEventBuffers](#page-133-2) 1 Buffers used to store the QSEvs.

[IdsMContextDataBuffer](#page-131-1) 0..65535 Buffer that is reserved to store the context data of SEvs.

<span id="page-129-3"></span>**[ECUC\_IdsM\_00083] Definition of EcucEnumerationParamDef IdsMEventDis-**

**Description** his parameter specifies the IdsM the displacement approach in the IdsMEventBuffer

**Pre-compile time** X All Variants

and IdsMQualifiedEventBuffers.

DISPLACEMENT\_SEVERITY\_

**Link time** –

**Post-build time** –

130 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

IDSM\_BUFFER\_ DISPLACEMENT\_DROP\_

IDSM\_BUFFER\_

<span id="page-129-2"></span>LATEST

<span id="page-129-1"></span>BASED

Manager

IdsMContextDataBufferSize: EcucIntegerParamDef

IdsMNumberOfContextDataBuffers: EcucIntegerParamDef

IdsMNumberOfEventBuffers: EcucIntegerParamDef

IdsMNumberOfQualifiedEventBuffers: EcucIntegerParamDef

IDSM\_BUFFER\_DISPLACEMENT\_DROP\_LATEST: EcucEnumerationLiteralDef

IDSM\_BUFFER\_DISPLACEMENT\_SEVERITY\_BASED: EcucEnumerationLiteralDef

min = 1 max = 1500 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

+parameter

+parameter

+parameter

+parameter

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMBufferConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

IdsMContextDataBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

IdsMEventBuffers: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMQualifiedEventBuffers: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMEventDisplacementStrategy: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: IdsM buffer configuration overview**

**[ECUC\_IdsM\_00046] Definition of EcucParamConfContainerDef IdsMContext**

131 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

+parameter

<span id="page-130-0"></span>**10.1.19 IdsMContextDataBuffer**

**DataBuffer**

d

*Status:* DRAFT

+subContainer

+subContainer

+subContainer

Manager

<span id="page-131-1"></span>Depending on the type of SEv that is processed, there can be significant differences in

**Pre-compile time** X All Variants

**Container Name** IdsMContextDataBuffer **Parent Container** [IdsMBufferConfiguration](#page-128-1)

**Parameter Name** IdsMContextDataBufferSize **Parent Container** [IdsMContextDataBuffer](#page-131-1)

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 1500 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

**Size**

d

c

**Description** Buffer that is reserved to store the context data of SEvs.

**Parameter Name Multiplicity ECUC ID**

[IdsMContextDataBufferSize](#page-131-0) 1 [\[ECUC\\_IdsM\\_00047\]](#page-131-2) [IdsMNumberOfContextDataBuffers](#page-132-1) 1 [\[ECUC\\_IdsM\\_00048\]](#page-132-3)

sizes of the context data. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

<span id="page-131-2"></span>**[ECUC\_IdsM\_00047] Definition of EcucIntegerParamDef IdsMContextDataBuffer**

**Description** Size of the context data buffer in bytes. It is recommended to configure buffers with an appropriate size depending on the configured SEvs.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

132 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-131-0"></span>**Tags:** atp.Status=draft

Manager

<span id="page-132-3"></span>**[ECUC\_IdsM\_00048] Definition of EcucIntegerParamDef IdsMNumberOfContext**

**Description** The number of buffers with the configured buffer size specified in IdsMContextData

**Pre-compile time** X All Variants

depending on the configured SEvs.

**Link time** –

**Post-build time** –

**[ECUC\_IdsM\_00049] Definition of EcucParamConfContainerDef IdsMEvent**

<span id="page-132-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IdsMNumberOfEventBuffers](#page-133-1) 1 [\[ECUC\\_IdsM\\_00050\]](#page-133-3)

133 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

<span id="page-132-1"></span>BufferSize. It is recommended to configure an appropriate number of buffers

**DataBuffers**

d

c

**Buffers**

d

c

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** IdsMNumberOfContextDataBuffers

**Parent Container** [IdsMContextDataBuffer](#page-131-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-132-0"></span>**10.1.20 IdsMEventBuffers**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Container Name** IdsMEventBuffers **Parent Container** [IdsMBufferConfiguration](#page-128-1) **Description** Buffers used to store the SEvs. Manager

<span id="page-133-3"></span>**[ECUC\_IdsM\_00050] Definition of EcucIntegerParamDef IdsMNumberOfEvent**

<span id="page-133-1"></span>The suggested number of buffers can be calculated as follows:

**Pre-compile time** X All Variants

IdsMNumberOfBuffers = Number of Aggregation Filter Instances + Upper bound of

Number of Aggregation Filter Instances = The number of configured SEvs that use a

Upper bound of parallel processed SEvs = 10% of the number of configured SEvs.

**Buffers**

d

c

*Status:* DRAFT

**Parameter Name** IdsMNumberOfEventBuffers

**Description** The number of event buffers used to store the SEvs.

parallel processed SEvs.

**Tags:** atp.Status=draft

filter chain that contains an aggregation filter.

**Link time** –

<span id="page-133-2"></span>**Post-build time** –

**[ECUC\_IdsM\_00078] Definition of EcucParamConfContainerDef IdsMQualified**

134 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Parent Container** [IdsMEventBuffers](#page-132-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**EventBuffers** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Range** 1 .. 65535

**Scope / Dependency** scope: local

<span id="page-133-0"></span>**10.1.21 IdsMQualifiedEventBuffers**

**Container Name** IdsMQualifiedEventBuffers **Parent Container** [IdsMBufferConfiguration](#page-128-1)

**Description** Buffers used to store the QSEvs.

**Parameter Name Multiplicity ECUC ID**

[IdsMNumberOfQualifiedEventBuffers](#page-134-2) 1 [\[ECUC\\_IdsM\\_00080\]](#page-134-3)

Manager

<span id="page-134-3"></span>**[ECUC\_IdsM\_00080] Definition of EcucIntegerParamDef IdsMNumberOfQualified**

<span id="page-134-2"></span>Depending on the rate at which QSEvs are generated and the rate at which the sinks can consume them successfully, the number of QSEv buffers can be determined, e.g.,

assuming the sink SinkIdsR has a worst-case TxConfirmation latency of "k" milliseconds, if for every "n" millisecond period where "n" is considerably larger than "k", at the maximum "m" QSEv can be generated, IdsM would need at least "m" Ids MNumberOfQualifiedEventBuffers to prevent dropping QSEvs. The window "n" can be chosen as any interval considerably larger than "k" and where the peak QSEv generation rate can be estimated. Therefore IdsMNumberOfQualifiedEventBuffers >=

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-134-4"></span>**[ECUC\_IdsM\_00017] Definition of EcucParamConfContainerDef IdsMEvent** d

**Description** Configuration of the IdsM Event unit which is reported by a sensor and its parameters.

135 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Link time** –

**Post-build time** –

<span id="page-134-1"></span>**Pre-compile time** X All Variants

**EventBuffers**

d

c

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-134-0"></span>**10.1.22 IdsMEvent**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Container Name** IdsMEvent **Parent Container** [IdsMConfiguration](#page-114-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parameter Name** IdsMNumberOfQualifiedEventBuffers

n/k.

**Description** The number of qualified event buffers used to store the SEvs.

**Tags:** atp.Status=draft

**Parent Container** [IdsMQualifiedEventBuffers](#page-133-2)

**Type** EcucIntegerParamDef

Manager

**Included Parameters**

**Included Containers**

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IdsMEventSeverity **Parent Container** [IdsMEvent](#page-134-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[IdsMEventSeverity](#page-135-0) 0..1 [\[ECUC\\_IdsM\\_00082\]](#page-135-1) [IdsMExternalEventId](#page-136-0) 1 [\[ECUC\\_IdsM\\_00032\]](#page-136-2) [IdsMInternalEventId](#page-136-1) 1 [\[ECUC\\_IdsM\\_00033\]](#page-136-3) [IdsMReportingModeFilter](#page-137-3) 1 [\[ECUC\\_IdsM\\_00036\]](#page-137-4) [IdsMSensorInstanceId](#page-137-0) 1 [\[ECUC\\_IdsM\\_00031\]](#page-137-5) [IdsMSinkDem](#page-138-0) 1 [\[ECUC\\_IdsM\\_00035\]](#page-138-2) [IdsMSinkIdsR](#page-138-1) 1 [\[ECUC\\_IdsM\\_00034\]](#page-138-3) [IdsMDemEventReference](#page-139-0) 0..1 [\[ECUC\\_IdsM\\_00086\]](#page-139-1) [IdsMFilterChainRef](#page-139-2) 0..1 [\[ECUC\\_IdsM\\_00030\]](#page-139-3)

[IdsMContextDataModifierOptions](#page-143-1) 0..1 Adittional configuration parameters of a SEv to be able to modify

[IdsMServiceInterfaceOptions](#page-141-2) 0..1 Adittional configuration parameters of a SEv when the sensor is

<span id="page-135-1"></span>**[ECUC\_IdsM\_00082] Definition of EcucIntegerParamDef IdsMEventSeverity** d

**Description** The severity level of a security event. The severity of the event is used for determining

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

and 255 as the highest severity.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

136 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

incoming context data.

a SW-C or application. **Tags:** atp.Status=draft

<span id="page-135-0"></span>the event to be dropped when buffers are full. Severity 0 is interpreted as the lowest

Manager

<span id="page-136-2"></span>**[ECUC\_IdsM\_00032] Definition of EcucIntegerParamDef IdsMExternalEventId**

**Description** The external security event ID which is reported to the sink.There are two different value ranges depending on the referencing module:

**Tags:** atp.Status=draft

from the SecXT. Standard ID range: 0x0000 - 0x8000

0x8000 - 0xFFFE. 0xFFFF is considered an invalid ID

**Pre-compile time** X All Variants

<span id="page-136-1"></span>This number is calculated internally and shall not be configured manually. This parameter is only available to publish the result of this calculation. Applications using IdsM APIs shall not rely on the value of this parameter. Instead, they shall use the

**Link time** –

**Post-build time** –

<span id="page-136-3"></span>**[ECUC\_IdsM\_00033] Definition of EcucIntegerParamDef IdsMInternalEventId**

**Description** Consecutive number used internally as an identifier by the IdsM module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

137 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

symbolic name value. **Tags:** atp.Status=draft

<span id="page-136-0"></span>Standarized SEv ID is defined by the AUTOSAR specification.This ID is usually derived

Generic User Event ID is defined by the user. Used when the SEv is not defined by the AUTOSAR specification, for example from a SW-C or a CDD. Generic ID range:

*Status:* DRAFT

**Parameter Name** IdsMExternalEventId

**Type** EcucIntegerParamDef

**Parent Container** [IdsMEvent](#page-134-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parameter Name** IdsMInternalEventId

**Parent Container** [IdsMEvent](#page-134-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535 **Default value** 65535 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

d

c

d

c

Manager

<span id="page-137-4"></span>**[ECUC\_IdsM\_00036] Definition of EcucEnumerationParamDef IdsMReporting**

**Description** The reporting mode filter defines the level of detail of the reporting. Whether SEv

parameter determines if the SEv is either:

(DETAILED\_BYPASSING\_FILTERS)

BRIEF –

BRIEF\_BYPASSING\_FILTERS –

<span id="page-137-1"></span>DETAILED –

OFF –

**Link time** –

**Post-build time** –

<span id="page-137-5"></span>**[ECUC\_IdsM\_00031] Definition of EcucIntegerParamDef IdsMSensorInstanceId**

<span id="page-137-0"></span>If there is only one instance of a sensor, the default ID is 0.

5

138 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Description** The instance ID of the sensor which reports security events to the IdsM.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

DETAILED\_BYPASSING\_

<span id="page-137-2"></span>FILTERS

**Tags:** atp.Status=draft

<span id="page-137-3"></span>should be dropped, forwarded with context data or forwarded without context data. The

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

- dropped (OFF) - sent without context data (BRIEF) - sent with context data (DETAILED) - sent without context data, ignoring the rest of the filter chain (BRIEF\_ BYPASSING\_FILTERS) - sent with context data ignoring the rest of the filter chain

–

**ModeFilter**

d

**Range**

c

d

*Status:* DRAFT

**Parameter Name** IdsMReportingModeFilter

**Type** EcucEnumerationParamDef

**Parent Container** [IdsMEvent](#page-134-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IdsMSensorInstanceId

**Type** EcucIntegerParamDef

**Parent Container** [IdsMEvent](#page-134-1)

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

Manager

4

**Link time** –

**Post-build time** –

<span id="page-138-2"></span>**[ECUC\_IdsM\_00035] Definition of EcucBooleanParamDef IdsMSinkDem**

**Description** The QSEv will be sent to the Dem Module into a Security Event Memory (Sem) to

**Link time** –

**Post-build time** –

<span id="page-138-3"></span>**[ECUC\_IdsM\_00034] Definition of EcucBooleanParamDef IdsMSinkIdsR**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

139 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-138-0"></span>persist it on the local ECU. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** IdsMSinkDem **Parent Container** [IdsMEvent](#page-134-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IdsMSinkIdsR **Parent Container** [IdsMEvent](#page-134-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Description** The QSEv will be sent to the IDS Reporter.

<span id="page-138-1"></span>**Tags:** atp.Status=draft

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

Manager

<span id="page-139-0"></span>4

<span id="page-139-1"></span>**[ECUC\_IdsM\_00086] Definition of EcucReferenceDef IdsMDemEventReference** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

140 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Description** Reference to DemEventParameter used for sinking QSEv into Dem.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-139-3"></span>**[ECUC\_IdsM\_00030] Definition of EcucReferenceDef IdsMFilterChainRef**

**Type** Symbolic name reference to DemEventParameter

**Scope / Dependency** scope: local

**Parent Container** [IdsMEvent](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** IdsMFilterChainRef **Parent Container** [IdsMEvent](#page-134-1)

**Type** Reference to [IdsMFilterChain](#page-115-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Reference to a configured IdsM filter chain.

<span id="page-139-2"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name** IdsMDemEventReference

c

c

d

c

Manager

IdsMSensorInstanceId: EcucIntegerParamDef

IdsMInternalEventId: EcucIntegerParamDef

OFF: EcucEnumerationLiteralDef

IdsMSinkDem: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

DETAILED: EcucEnumerationLiteralDef

DETAILED\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

+destination

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+parameter

+literal

+literal

+literal

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

IdsMExternalEventId: EcucIntegerParamDef

IdsMSinkIdsR: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMReportingModeFilter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMServiceInterfaceOptions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMDemEventReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.8: IdsM event overview**

141 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

IdsMEventSeverity: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

IdsMFilterChainRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65534 lowerMultiplicity = 1 upperMultiplicity = 1

+destination

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+reference

+parameter

+parameter

+subContainer

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1 (from Dem)

+literal

+literal

Manager

AUTOSAR CP R24-11

BRIEF: EcucEnumerationLiteralDef

BRIEF\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

OFF: EcucEnumerationLiteralDef

BRIEF: EcucEnumerationLiteralDef

DETAILED: EcucEnumerationLiteralDef

BRIEF\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

DETAILED\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

+literal

**Figure 10.9: IdsM reporting mode filter overview**

<span id="page-141-3"></span>**[ECUC\_IdsM\_00037] Definition of EcucParamConfContainerDef IdsMServiceIn-**

**Description** Adittional configuration parameters of a SEv when the sensor is a SW-C or application.

142 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-141-2"></span>**Tags:** atp.Status=draft

+literal

+literal

+literal

+literal

<span id="page-141-0"></span>**10.1.23 IdsMReportingModeFilter**

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

+parameter

<span id="page-141-1"></span>**10.1.24 IdsMServiceInterfaceOptions**

**Container Name** IdsMServiceInterfaceOptions

**Parent Container** [IdsMEvent](#page-134-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**terfaceOptions** *Status:* DRAFT

d

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMReportingModeFilter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

Manager

**Included Parameters**

**No Included Containers**

**TimestampReporting** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

d

**DataSize**

*Status:* DRAFT

**Multiplicity** 1

**Range** 0 .. 1500 **Default value** 0

**Type** EcucIntegerParamDef

**Parameter Name Multiplicity ECUC ID**

**Description** Enables/disables reporting of timestamps over C/S interfaces. • true: reporting is enabled. • false: reporting is disabled.

**Parameter Name** IdsMEventEnableTimestampReporting

**Parent Container** [IdsMServiceInterfaceOptions](#page-141-2)

**Type** EcucBooleanParamDef

**Parameter Name** IdsMEventMaxContextDataSize **Parent Container** [IdsMServiceInterfaceOptions](#page-141-2)

[IdsMEventEnableTimestampReporting](#page-142-1) 1 [\[ECUC\\_IdsM\\_00087\]](#page-142-2) [IdsMEventMaxContextDataSize](#page-142-0) 1 [\[ECUC\\_IdsM\\_00038\]](#page-142-3)

<span id="page-142-2"></span>**[ECUC\_IdsM\_00087] Definition of EcucBooleanParamDef IdsMEventEnable**

<span id="page-142-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-142-3"></span>**[ECUC\_IdsM\_00038] Definition of EcucIntegerParamDef IdsMEventMaxContext**

**Description** Maximum number of bytes used by the IdsM and the RTE when forwarding context data of the corresponding security event.

defined for transmission of the context data.

5

143 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

necessary and will be ignored. **Tags:** atp.Status=draft

<span id="page-142-0"></span>This parameter is only used for SW-C use cases. This is the maximum amount of bytes

In case this is a Basic Software Module SEv, the configuration of this parameter is not

Manager

4

**[ECUC\_IdsM\_00061] Definition of EcucParamConfContainerDef IdsMContext**

**Description** Adittional configuration parameters of a SEv to be able to modify incoming context data.

<span id="page-143-3"></span>**[ECUC\_IdsM\_00063] Definition of EcucReferenceDef IdsMContextDataModifier**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[IdsMContextDataModifierCalloutRef](#page-143-2) 1 [\[ECUC\\_IdsM\\_00063\]](#page-143-3)

**Description** Reference to event specific context data modifier callout function.

**Link time** –

**Post-build time** –

<span id="page-143-2"></span>5

144 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-143-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-143-0"></span>**10.1.25 IdsMContextDataModifierOptions**

**Container Name** IdsMContextDataModifierOptions

**Parameter Name** IdsMContextDataModifierCalloutRef **Parent Container** [IdsMContextDataModifierOptions](#page-143-1)

**Type** Reference to [IdsMContextDataModifierCallout](#page-149-0)

**Value Configuration Class**

**DataModifierOptions** d

**Parent Container** [IdsMEvent](#page-134-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**CalloutRef** d

c

c

Manager

4

**[ECUC\_IdsM\_00020] Definition of EcucParamConfContainerDef IdsMBlockState**

**Description** Configuration of an IdsM blocking state used in the IdsMStateBlockFilter to suspend

**Link time** –

**Post-build time** –

<span id="page-144-3"></span>**[ECUC\_IdsM\_00052] Definition of EcucIntegerParamDef IdsMBlockStateID**

**Pre-compile time** X All Variants

BswM\_StateChanged(). **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** This value specifies the identifier of this block state.

<span id="page-144-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

145 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[IdsMBlockStateID](#page-144-2) 1 [\[ECUC\\_IdsM\\_00052\]](#page-144-3)

<span id="page-144-1"></span>the collection of security events. The active state is reported by the BswM via IdsM\_

**Scope / Dependency** scope: local

**Container Name** IdsMBlockState **Parent Container** [IdsMConfiguration](#page-114-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** IdsMBlockStateID **Parent Container** [IdsMBlockState](#page-144-1)

**Multiplicity** 1

**Range** 0 .. 15

<span id="page-144-0"></span>**10.1.26 IdsMBlockState**

*Status:* DRAFT

c

d

c

d

Manager

IdsMBlockStateID: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

4

IdsMBlockState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 16

**Figure 10.10: IdsM block state configuration overview**

**[ECUC\_IdsM\_00064] Definition of EcucParamConfContainerDef IdsMContext**

<span id="page-145-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

146 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

+subContainer

+destination

**Link time** –

**Post-build time** –

IdsMConfiguration: EcucParamConfContainerDef

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

IdsMBlockStateFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IdsMBlockStateReference: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 16

<span id="page-145-0"></span>**10.1.27 IdsMContextDataModification**

**Container Name** IdsMContextDataModification

**Description** Configuration of context data modifier callouts.

**Parent Container** [IdsMConfiguration](#page-114-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+reference

**DataModification** d

**Value Configuration Class**

c

Manager

**Included Parameters**

**Included Containers**

**HeaderFileIncludes** d

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**DataModifierCalloutFct** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IdsMGlobalContextDataHeaderFileIncludes

<span id="page-146-1"></span>callouts.

**Parameter Name** IdsMGlobalContextDataModifierCalloutFct

**Parent Container** [IdsMContextDataModification](#page-145-1)

**Type** EcucFunctionNameDef

**Parent Container** [IdsMContextDataModification](#page-145-1)

**Type** EcucStringParamDef

[IdsMGlobalContextDataHeaderFileIncludes](#page-146-1) 0..\* [\[ECUC\\_IdsM\\_00072\]](#page-146-2) [IdsMGlobalContextDataModifierCalloutFct](#page-146-0) 0..1 [\[ECUC\\_IdsM\\_00070\]](#page-146-3) [IdsMGlobalContextDataSizeModifier](#page-147-0) 0..1 [\[ECUC\\_IdsM\\_00071\]](#page-147-1)

[IdsMContextDataModifierCallout](#page-149-0) 0..65535 Configuration of event specific context data modifier callouts.

<span id="page-146-2"></span>**[ECUC\_IdsM\_00072] Definition of EcucStringParamDef IdsMGlobalContextData**

**Description** List of optional header files which contains the prototypes of the context data modifier

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Global context data modifier callout function. This callout can be overruled by event-specific context data modifier callouts.

<span id="page-146-3"></span>**[ECUC\_IdsM\_00070] Definition of EcucFunctionNameDef IdsMGlobalContext**

<span id="page-146-0"></span>5

147 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

Manager

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-147-1"></span>**[ECUC\_IdsM\_00071] Definition of EcucIntegerParamDef IdsMGlobalContextData**

**Description** Global context data size modifier used in combination with global context data size

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

148 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-147-0"></span>modifier callout function.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef

**Range** -1499 .. 1499

**Scope / Dependency** scope: local

**Parameter Name** IdsMGlobalContextDataSizeModifier **Parent Container** [IdsMContextDataModification](#page-145-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SizeModifier** d

c

c

Manager

IdsMContextDataSizeModifier: EcucIntegerParamDef min = -1499 max = 1499 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

minLength = 0 lowerMultiplicity = 0 upperMultiplicity = \*

IdsMGlobalContextDataSizeModifier: EcucIntegerParamDef

IdsMGlobalContextDataHeaderFileIncludes: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

IdsMGlobalContextDataModifierCalloutFct: EcucFunctionNameDef

min = -1499 max = 1499 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

IdsMContextDataModifierCalloutFct: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMContextDataModification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMContextDataModifierCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

+subContainer

IdsMContextDataModifierOptions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.11: IdsM context data modification configuration overview**

**[ECUC\_IdsM\_00065] Definition of EcucParamConfContainerDef IdsMContext**

149 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

IdsMContextDataModifierCalloutRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+reference

+subContainer

<span id="page-148-0"></span>**10.1.28 IdsMContextDataModifierCallout**

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

**DataModifierCallout** d

+subContainer

Manager

**Container Name** IdsMContextDataModifierCallout **Parent Container** [IdsMContextDataModification](#page-145-1)

**Parameter Name** IdsMContextDataModifierCalloutFct **Parent Container** [IdsMContextDataModifierCallout](#page-149-0)

**Type** EcucFunctionNameDef

**Parameter Name** IdsMContextDataSizeModifier **Parent Container** [IdsMContextDataModifierCallout](#page-149-0)

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ifierCalloutFct** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Modifier** d

**Description** Configuration of event specific context data modifier callouts.

**Parameter Name Multiplicity ECUC ID**

[IdsMContextDataModifierCalloutFct](#page-149-1) 1 [\[ECUC\\_IdsM\\_00067\]](#page-149-2) [IdsMContextDataSizeModifier](#page-149-3) 1 [\[ECUC\\_IdsM\\_00066\]](#page-149-4)

<span id="page-149-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-149-2"></span>**[ECUC\_IdsM\_00067] Definition of EcucFunctionNameDef IdsMContextDataMod-**

**Description** Event specific context data modifier callout function. If the global context data modifier

**Link time** –

**Post-build time** –

<span id="page-149-4"></span>**[ECUC\_IdsM\_00066] Definition of EcucIntegerParamDef IdsMContextDataSize**

<span id="page-149-3"></span>5

150 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Description** Event specific context data size modifier used in combination with event specific context data size modifier callout function.

<span id="page-149-1"></span>callout is configured, it can be overruled by this event-specific callout.

**Pre-compile time** X All Variants

Manager

4

<span id="page-150-4"></span>**[SWS\_IdsM\_CONSTR\_00002] Minimum one filter must be configured** dInstances of the container [IdsMFilterChain](#page-115-1) always require to have at least one filter configured ([IdsMBlockStateFilter](#page-118-1), [IdsMForwardEveryNthFilter](#page-119-2), [IdsMEventAg-](#page-120-1)

<span id="page-150-2"></span>**[SWS\_IdsM\_CONSTR\_00003] References between IdsMEvent and DemEvent required** dInstances of the container [IdsMEvent](#page-134-1) shall require [IdsMDemEventRefer-](#page-139-0)

<span id="page-150-3"></span>**[SWS\_IdsM\_CONSTR\_00004] Maximum Context Data Size equal or less than largest Context Data Buffer** d[IdsMEventMaxContextDataSize](#page-142-0) of each [IdsMEvent](#page-134-1) shall be lesser than or equal to the largest [IdsMContextDataBuffer-](#page-131-0)

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-10-5) SWS BSW General].

151 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Range** -1499 .. 1499

**Scope / Dependency** scope: local

<span id="page-150-0"></span>**10.2 Configuration Constraints**

[ence](#page-139-0) when the [IdsMSinkDem](#page-138-0) is TRUE.c

<span id="page-150-1"></span>**10.3 Published Information**

This section lists configuration constraints for the [IdsM](#page-8-2) Module.

[gregationFilter](#page-120-1), [IdsMEventThresholdFilter](#page-122-1)).

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

c

c

[Size](#page-131-0).c

Manager

<span id="page-151-0"></span>**A Change history of AUTOSAR traceable items**

[\[ECUC\\_IdsM\\_00082\]](#page-135-1) Definition of EcucIntegerParamDef IdsMEventSeverity

[\[ECUC\\_IdsM\\_00084\]](#page-99-3) Definition of EcucBooleanParamDef IdsMTimestampSupport

[\[ECUC\\_IdsM\\_00086\]](#page-139-1) Definition of EcucReferenceDef IdsMDemEventReference

[\[SWS\\_IdsM\\_00406\]](#page-20-0) Reception of SEvs with optional parameters

links in the document.

**AUTOSAR Release R24-11**

<span id="page-151-2"></span>**A.1.1 Added Specification Items in R24-11**

[\[SWS\\_IdsM\\_00503\]](#page-21-1) Max Length Context Data

[\[SWS\\_IdsM\\_00712\]](#page-25-2) Configuration Drop Latest

[\[SWS\\_IdsM\\_00805\]](#page-29-1) Security Event Reporting [\[SWS\\_IdsM\\_00806\]](#page-29-2) PduR Transmit failed [\[SWS\\_IdsM\\_00807\]](#page-29-3) Negative transmission [\[SWS\\_IdsM\\_00911\]](#page-30-0) Replace Last Severe QSEv [\[SWS\\_IdsM\\_00912\]](#page-31-4) Drop lower sever QSEv [\[SWS\\_IdsM\\_00913\]](#page-31-5) Drop latest received SEv [\[SWS\\_IdsM\\_01113\]](#page-44-2) Timestamp Support

[\[SWS\\_IdsM\\_01210\]](#page-46-3) Transmission State [\[SWS\\_IdsM\\_01211\]](#page-47-2) Transmission ON

[\[SWS\\_IdsM\\_01213\]](#page-46-5) New Reporting API

[\[SWS\\_IdsM\\_01212\]](#page-46-4) Deprecated Reporting API

[\[SWS\\_IdsM\\_00710\]](#page-24-0) Reception SEv with higher priority [\[SWS\\_IdsM\\_00711\]](#page-24-1) Reception SEv with lower priority

[\[SWS\\_IdsM\\_00753\]](#page-26-3) Append or trimming of Context Data

[\[SWS\\_IdsM\\_01209\]](#page-46-2) Enable/Disable QSEv Transmission

[\[SWS\\_IdsM\\_01603\]](#page-51-0) Dem Event referenced by IdsM Event

[\[SWS\\_IdsM\\_01304\]](#page-49-1) NULL-Pointer valid for parameter for ContextData-Pointer [\[SWS\\_IdsM\\_01305\]](#page-49-2) NULL-Pointer valid for parameter for Timestamp-Pointer

5

152 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-151-1"></span>**A.1 Traceable item history of this document according to**

[\[ECUC\\_IdsM\\_00083\]](#page-129-3) Definition of EcucEnumerationParamDef IdsMEventDisplacementStrategy

[\[ECUC\\_IdsM\\_00085\]](#page-97-3) Definition of EcucBooleanParamDef IdsMEnableSecurityEventReporting

[\[ECUC\\_IdsM\\_00087\]](#page-142-2) Definition of EcucBooleanParamDef IdsMEventEnableTimestampReporting

Manager

4

**Number Heading** [\[SWS\\_IdsM\\_01604\]](#page-51-1) Dem API

[\[SWS\\_IdsM\\_01606\]](#page-51-3) API Call Sequence [\[SWS\\_IdsM\\_01607\]](#page-51-4) Finish Call Sequence

[\[SWS\\_IdsM\\_02110\]](#page-57-0) Unknown Event [\[SWS\\_IdsM\\_02111\]](#page-57-1) Size Exceed [\[SWS\\_IdsM\\_02112\]](#page-57-2) Wrong Count

[\[SWS\\_IdsM\\_01605\]](#page-51-2) Dem Callback With Freeze Frame

[\[SWS\\_IdsM\\_02113\]](#page-57-3) Wrong Context Data Version

<span id="page-152-0"></span>**A.1.2 Changed Specification Items in R24-11**

**Number Heading**

[\[SWS\\_IdsM\\_00300\]](#page-19-4) [\[SWS\\_IdsM\\_00301\]](#page-19-5) [\[SWS\\_IdsM\\_00401\]](#page-20-1) [\[SWS\\_IdsM\\_00402\]](#page-20-2) [\[SWS\\_IdsM\\_00403\]](#page-20-3)

[\[SWS\\_IdsM\\_91034\]](#page-76-4) Definition of callback function IdsM\_CsmNotification [\[SWS\\_IdsM\\_91035\]](#page-62-6) Definition of datatype IdsM\_TransmissionStateType [\[SWS\\_IdsM\\_91036\]](#page-76-5) Definition of API function IdsM\_TransmissionSetState

[\[SWS\\_IdsM\\_91037\]](#page-75-2) Definition of API function IdsM\_DemReadQSEv [\[SWS\\_IdsM\\_91038\]](#page-65-6) Definition of API function IdsM\_ReportSecurityEvent

[\[SWS\\_IdsM\\_91039\]](#page-62-7) Definition of ImplementationDataType IdsM\_TimestampDataType [\[SWS\\_IdsM\\_91040\]](#page-88-4) Definition of ImplementationDataType IdsM\_ContextDataPointerType [\[SWS\\_IdsM\\_91041\]](#page-88-5) Definition of ImplementationDataType IdsM\_TimestampPointerType [\[SWS\\_IdsM\\_91042\]](#page-87-7) Definition of ClientServerInterface IdsM\_RequestCustomTimestamp

[\[SWS\\_IdsM\\_91044\]](#page-82-0) Definition of ClientServerInterface IdsMService\_{EventName} [\[SWS\\_IdsM\\_91045\]](#page-80-3) Definition of ClientServerInterface IdsMService\_{EventName} [\[SWS\\_IdsM\\_91046\]](#page-81-1) Definition of ClientServerInterface IdsMService\_{EventName} [\[SWS\\_IdsM\\_91047\]](#page-79-2) Definition of ClientServerInterface IdsMService\_{EventName}

[\[ECUC\\_IdsM\\_00002\]](#page-95-2) Definition of EcucParamConfContainerDef IdsMGeneral [\[ECUC\\_IdsM\\_00017\]](#page-134-4) Definition of EcucParamConfContainerDef IdsMEvent

[\[ECUC\\_IdsM\\_00019\]](#page-128-4) Definition of EcucParamConfContainerDef IdsMBufferConfiguration [\[ECUC\\_IdsM\\_00037\]](#page-141-3) Definition of EcucParamConfContainerDef IdsMServiceInterfaceOptions

5

153 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[\[SWS\\_IdsM\\_91043\]](#page-90-2) Definition of Port IdsM\_RequestCustomTimestamp required by module IdsM

**Table A.1: Added Specification Items in R24-11**

Manager

4

**Number Heading**

[\[SWS\\_IdsM\\_01106\]](#page-42-0) Timestamps are optional

[\[SWS\\_IdsM\\_01301\]](#page-48-1) No additional Interface Option [\[SWS\\_IdsM\\_01302\]](#page-48-2) Additional Interface Option: Count

[\[SWS\\_IdsM\\_01112\]](#page-43-2) Timestamp not provided via event reporting interface.

[\[SWS\\_IdsM\\_01303\]](#page-48-3) Additional Interface Option: Count and timestamp

[\[SWS\\_IdsM\\_91000\]](#page-77-6) Definition of scheduled function IdsM\_MainFunction [\[SWS\\_IdsM\\_91002\]](#page-65-7) Definition of API function IdsM\_SetSecurityEvent

[\[SWS\\_IdsM\\_91009\]](#page-72-5) Definition of callback function IdsM\_TxConfirmation [\[SWS\\_IdsM\\_91010\]](#page-64-2) Definition of callback function IdsM\_CopyTxData

[\[SWS\\_IdsM\\_91011\]](#page-71-5) Definition of callback function IdsM\_TpTxConfirmation

[\[SWS\\_IdsM\\_91018\]](#page-67-7) Definition of API function IdsM\_SetSecurityEventWithCount

[\[SWS\\_IdsM\\_91014\]](#page-61-3) Definition of datatype IdsM\_TimestampType

ContextData

Results

[\[SWS\\_IdsM\\_91015\]](#page-28-1) Security events for IDSM (CP)

[\[SWS\\_IdsM\\_91003\]](#page-66-5) Definition of API function IdsM\_SetSecurityEventWithContextData

[\[SWS\\_IdsM\\_91006\]](#page-73-2) Definition of callback function IdsM\_Dcm\_GetReportingMode\_Start

[\[SWS\\_IdsM\\_91008\]](#page-74-2) Definition of callback function IdsM\_Dcm\_SetReportingMode\_Start

[\[SWS\\_IdsM\\_91016\]](#page-87-8) Definition of ImplementationDataType IdsM\_{EventName}\_ContextDataType

5

154 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[\[SWS\\_IdsM\\_91019\]](#page-67-8) Definition of API function IdsM\_SetSecurityEventWithCountContextData [\[SWS\\_IdsM\\_91020\]](#page-68-6) Definition of API function IdsM\_SetSecurityEventWithTimestampCount

Definition of callback function IdsM\_Dcm\_GetReportingMode\_Request

Definition of API function IdsM\_SetSecurityEventWithTimestampCount

[\[SWS\\_IdsM\\_91005\]](#page-71-4) Definition of callback function IdsM\_BswM\_StateChanged

[\[SWS\\_IdsM\\_00404\]](#page-20-4) [\[SWS\\_IdsM\\_00405\]](#page-20-5) [\[SWS\\_IdsM\\_00501\]](#page-21-2) [\[SWS\\_IdsM\\_00502\]](#page-21-3)

[\[SWS\\_IdsM\\_01600\]](#page-50-1) [\[SWS\\_IdsM\\_01601\]](#page-50-2) [\[SWS\\_IdsM\\_02101\]](#page-55-5) [\[SWS\\_IdsM\\_02102\]](#page-55-6) [\[SWS\\_IdsM\\_02103\]](#page-56-0) [\[SWS\\_IdsM\\_02104\]](#page-56-1) [\[SWS\\_IdsM\\_02105\]](#page-56-2) [\[SWS\\_IdsM\\_02106\]](#page-56-3) [\[SWS\\_IdsM\\_02107\]](#page-56-4) [\[SWS\\_IdsM\\_02108\]](#page-57-4) [\[SWS\\_IdsM\\_02109\]](#page-57-5)

[\[SWS\\_IdsM\\_91007\]](#page-72-4)

[\[SWS\\_IdsM\\_91021\]](#page-69-5)

Manager

4

[\[SWS\\_IdsM\\_91026\]](#page-90-3) Definition of Port IdsM\_CustomTimestamp required by module IdsM

[\[SWS\\_IdsM\\_91028\]](#page-84-2) Definition of ClientServerInterface IdsMSmartSensorService\_{EventName}

**Table A.2: Changed Specification Items in R24-11**

[ECUC\_IdsM\_00039] Definition of EcucEnumerationParamDef IdsMAdditionalParameterOption

**Table A.3: Deleted Specification Items in R24-11**

References between IdsMEvent and DemEvent required

Maximum Context Data Size equal or less than largest Context Data Buffer

**Table A.4: Added Constraints in R24-11**

155 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

[\[SWS\\_IdsM\\_91030\]](#page-89-4) Definition of Port IdsMService\_{EventName} provided by module IdsM [\[SWS\\_IdsM\\_91033\]](#page-70-6) Definition of configurable interface IdsM\_<ContextDataModifierCallout>

[\[SWS\\_IdsM\\_91027\]](#page-78-4) Definition of ClientServerInterface IdsMService\_{EventName}

[\[SWS\\_IdsM\\_91029\]](#page-86-5) Definition of ClientServerInterface IdsM\_CustomTimestamp

Definition of Port IdsMSmartSensorService\_{EventName} provided by

[\[SWS\\_IdsM\\_91022\]](#page-59-5) Definition of imported datatypes of module IdsM

module IdsM

<span id="page-154-0"></span>**A.1.3 Deleted Specification Items in R24-11**

**Number Heading**

**Number Heading**

<span id="page-154-1"></span>**A.1.4 Added Constraints in R24-11**

[SWS\_IdsM\_01103] [SWS\_IdsM\_01602]

**Number Heading**

[\[SWS\\_IdsM\\_-](#page-150-2) [CONSTR\\_-](#page-150-2) [00003\]](#page-150-2)

[\[SWS\\_IdsM\\_-](#page-150-3) [CONSTR\\_-](#page-150-3) [00004\]](#page-150-3)

[\[SWS\\_IdsM\\_91025\]](#page-89-3)

Manager

<span id="page-155-0"></span>**A.1.5 Changed Constraints in R24-11**

<span id="page-155-1"></span>**A.1.6 Deleted Constraints in R24-11**

Minimum one filter must be configured

**Table A.5: Changed Constraints in R24-11**

156 of 156 Document ID 977: AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

**Number Heading**

[\[SWS\\_IdsM\\_-](#page-150-4) [CONSTR\\_-](#page-150-4) [00002\]](#page-150-4)

none

Manager