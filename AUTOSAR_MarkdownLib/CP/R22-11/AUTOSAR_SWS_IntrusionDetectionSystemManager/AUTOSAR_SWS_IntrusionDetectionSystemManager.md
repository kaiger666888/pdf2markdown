• Security Events - Added additional

• Added subcontainers for Timestamp

• Additional Internal Security Events signals communication error

• Replaced handdrawn sequence

charts by generated

• clarification of Internal Security Event

• Added SWS\_IdsM\_01034

context data

and Signature

• Initial release

Detection System Manager

**Document Title** Specification of Intrusion

**Document Change History**

1 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 977

Manager

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Manager

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-15-0) 16

3 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[7.1 Overview](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Module Handling](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Initialization](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Timing Related Functionality](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [7.3 Reception and Buffering of Events](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [7.3.1 Reception of Events](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.1.1 Smart Sensors](#page-18-3) . . . . . . . . . . . . . . . . . . . . . 19 [7.3.2 Security Event Definition](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [7.3.3 Buffers](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.4 Context Data Modifier](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [7.4 IdsM Internal SEvs](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5 Qualification of SEvs](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6 Filter Chain](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.1 Blocker Filters](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.6.1.1 Reporting Mode Filter](#page-26-1) . . . . . . . . . . . . . . . . . 27 [7.6.1.2 Block State Filter](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [7.6.2 Sampling Filters](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28

[3.1 Related Specification](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Input Documents & Related Standards and Norms](#page-9-2) . . . . . . . . . . . 10

[4.1 Assumptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to Car Domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Interfaces to Modules](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Sensor Modules](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Error Handling Modules](#page-12-0) . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Diagnostic Access](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4 Persistence of Reporting Level](#page-12-2) . . . . . . . . . . . . . . . . . 13 [5.1.5 IdsR Sink](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.6 Dem / Sem Sink](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.7 BSW Scheduler](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 File Structure](#page-12-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2.1 Code File Structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2.2 Header File Structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

Manager

[7.6.2.1 Forward Every Nth](#page-27-2) . . . . . . . . . . . . . . . . . . . 28 [7.6.3 Aggregation Filters](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6.3.1 Event Aggregation Filter](#page-28-1) . . . . . . . . . . . . . . . . 29 [7.6.3.2 Event Threshold Filter](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.6.4 Rate Limitation Filters](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.4.1 Event Rate Limitation](#page-31-1) . . . . . . . . . . . . . . . . . . 32 [7.6.4.2 Traffic Limitation](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33

[7.7 Timestamp](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.8 Reporting and Persistence of SEVs](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [7.8.1 Structure Of QSEVs](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [7.8.2 Propagation of QSEvs: IdsR Sink](#page-35-0) . . . . . . . . . . . . . . . 36 [7.8.2.1 Authenticity of QSEvs: Signature](#page-35-1) . . . . . . . . . . . 36 [7.8.2.2 IDS Service Interface Options](#page-36-0) . . . . . . . . . . . . . 37 [7.8.2.3 Transmission Protocols](#page-37-0) . . . . . . . . . . . . . . . . . 38 [7.8.3 Storage of Events: Dem / Sem Sink](#page-38-0) . . . . . . . . . . . . . . 39 [7.9 Persistence in NvM of Configuration](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [7.10 Diagnostics for SEvs](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.10.1 Reconfiguration of SEvs](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40 [7.10.2 Reading of SEvs Reporting Mode](#page-40-0) . . . . . . . . . . . . . . . 41 [7.11 Error Classification](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.1 Development Errors](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.2 Runtime Errors](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.3 Transient Faults](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.4 Production Errors](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.5 Extended Production Errors](#page-41-5) . . . . . . . . . . . . . . . . . . . 42 [7.12 Error Detection and Notification](#page-41-6) . . . . . . . . . . . . . . . . . . . . . . 42 [7.12.1 Api Parameter Checking](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43

[8 API specification](#page-44-0) 45

4 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[8.1 Imported Types](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2 Type Definitions](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.1 IdsM\\_ConfigType](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.2 IdsM\\_Filters\\_BlockStateType](#page-45-0) . . . . . . . . . . . . . . . . . . 46 [8.2.3 IdsM\\_Filters\\_ReportingModeType](#page-45-1) . . . . . . . . . . . . . . . 46 [8.2.4 IdsM\\_TimestampType](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3 Function Definitions](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.1 IdsM\\_Init](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.2 IdsM\\_GetVersionInfo](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.3 IdsM\\_MainFunction](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.4 IdsM\\_CopyTxData](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.5 IdsM\\_SetSecurityEvent](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [8.3.6 IdsM\\_SetSecurityEventWithContextData](#page-49-0) . . . . . . . . . . . 50 [8.3.7 IdsM\\_SetSecurityEventWithCount](#page-49-1) . . . . . . . . . . . . . . . 50 [8.3.8 IdsM\\_SetSecurityEventWithCountContextData](#page-50-0) . . . . . . . . 51 [8.3.9 IdsM\\_SetSecurityEventWithTimestampCount](#page-50-1) . . . . . . . . . 51 [8.3.10 IdsM\\_SetSecurityEventWithTimestampCountContextData](#page-51-0) . . 52

Manager

[8.3.11 IdsMContextDataModifierCallout\\_Name](#page-52-0) . . . . . . . . . . . . 53 [8.4 Callback Notifications](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.4.1 IdsM\\_BswM\\_StateChanged](#page-52-2) . . . . . . . . . . . . . . . . . . 53 [8.4.2 IdsM\\_TpTxConfirmation](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [8.4.3 IdsM\\_TxConfirmation](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . 54 [8.4.4 IdsM\\_Dcm\\_GetReportingMode\\_RequestResults](#page-54-0) . . . . . . . 55 [8.4.5 IdsM\\_Dcm\\_GetReportingMode\\_Start](#page-55-0) . . . . . . . . . . . . . 56 [8.4.6 IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-55-1) . . . . . . . . . . . . . 56 [8.5 Scheduled Functions](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.6 Expected Interfaces](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.6.1 Mandatory Interfaces](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . 57 [8.6.2 Optional Interfaces](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.7 Service Interfaces](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.7.1 Client-Server Interfaces](#page-57-1) . . . . . . . . . . . . . . . . . . . . . 58 [8.7.2 IdsM\\_IdsMService](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.7.3 IdsM\\_SmartSensorService](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [8.7.4 IdsM\\_CustomTimestamp](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [8.7.5 Implementation Data Types](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [8.7.6 IdsM\\_ContextDataType](#page-61-1) . . . . . . . . . . . . . . . . . . . . . 62 [8.7.7 IdsM\\_SecurityEventIdType](#page-61-2) . . . . . . . . . . . . . . . . . . . 62 [8.7.8 Ports](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.7.8.1 Port IdsM\\_IdsMService](#page-62-1) . . . . . . . . . . . . . . . . 63 [8.7.8.2 Port IdsM\\_IdsMSmartSensorService](#page-62-2) . . . . . . . . . 63 [8.7.8.3 Port IdsM\\_CustomTimestamp](#page-62-3) . . . . . . . . . . . . . 63

[9 Sequence diagrams](#page-63-0) 64

[10 Configuration specification](#page-66-0) 67

5 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[9.1 Proposal for DEM / Sem Sequence Diagram](#page-63-1) . . . . . . . . . . . . . . . 64 [9.2 Timestamp Sequence Diagrams](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65

[10.1 Containers and configuration parameters](#page-66-1) . . . . . . . . . . . . . . . . . 67 [10.1.1 IdsM](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.1.2 IdsMGeneral](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.1.3 IdsMGlobalRateLimitationFilter](#page-71-0) . . . . . . . . . . . . . . . . . 72 [10.1.4 IdsMFilterEventRateLimitation](#page-72-0) . . . . . . . . . . . . . . . . . 73 [10.1.5 IdsMFilterTrafficLimitation](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [10.1.6 IdsMTimestamp](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.1.7 IdsMSignature](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.1.8 IdsMConfiguration](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.1.9 IdsMFilterChain](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.1.10 IdsMBlockStateFilter](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [10.1.11 IdsMForwardEveryNthFilter](#page-81-1) . . . . . . . . . . . . . . . . . . . 82 [10.1.12 IdsMEventAggregationFilter](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [10.1.13 IdsMEventThresholdFilter](#page-83-0) . . . . . . . . . . . . . . . . . . . . 84 [10.1.14 IdsMPdus](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [10.1.15 IdsMIfTxPdu](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.1.16 IdsMEventTpTxPdu](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88

Manager

[10.1.17 IdsMBufferConfiguration](#page-88-0) . . . . . . . . . . . . . . . . . . . . 89 [10.1.18 IdsMContextDataBuffer](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [10.1.19 IdsMEventBuffers](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.1.20 IdsMEvent](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.1.21 IdsMReportingModeFilter](#page-95-0) . . . . . . . . . . . . . . . . . . . . 96 [10.1.22 IdsMServiceInterfaceOptions](#page-95-1) . . . . . . . . . . . . . . . . . . 96 [10.1.23 IdsMContextDataModifierOptions](#page-97-0) . . . . . . . . . . . . . . . 98 [10.1.24 IdsMBlockState](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . 98 [10.1.25 IdsMContextDataModification](#page-98-0) . . . . . . . . . . . . . . . . . . 99 [10.1.26 IdsMContextDataModifierCallout](#page-102-0) . . . . . . . . . . . . . . . . 103 [10.2 Configuration Constraints](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.3 Published Information](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

6 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Manager

<span id="page-6-0"></span>**1 Introduction and functional overview**

The [IdsM](#page-7-2) is part of the AUTOSAR Intrusion Detection System (**[IDS](#page-7-3)**).

AUTOSAR is available in the [IDS](#page-7-3) requirement specification [\[1\]](#page-9-3).

**[IdsM](#page-7-2)**).

([SW-C](#page-7-6)).

warding.

in the backend.

formed at the backend.

This specification describes the functionality, [API](#page-7-1), and the configuration for the AUTOSAR Basic Software module **[Intrusion Detection System Manager](#page-8-0)** [\(](#page-7-2)

An overview and description of the elements of a distributed IDS according to

The software component [IdsM](#page-7-2) provides a standardized interface for receiving notifications of on-board security events [SEv](#page-7-4). The [SEv](#page-7-4)s can be reported by security sensors implemented in Basic Software Modules ([BSW](#page-7-5)) and application Software Components

Additionally, the [SEv](#page-7-4)s can be reported with optional context data such as event type and suspicious data, which can be useful information for the security forensic per-

Besides collecting, the [IdsM](#page-7-2) has the capability of qualifying [SEv](#page-7-4)s according to configurable rules. The [IdsM](#page-7-2) filters and transforms reported [SEv](#page-7-4)s to qualified on-board security events (**[QSEv](#page-7-7)**). The [QSEv](#page-7-7) are further handled by the [IdsM](#page-7-2) for storage or for-

Depending on the overall security concept, [QSEv](#page-7-7) can be persisted locally on the [ECU](#page-7-8) via Security Event Memory (**[Sem](#page-7-9)**), propagated towards configured sinks, or both. The available sinks are the Diagnostic Event Manager (**[Dem](#page-7-10)**) module and the [IDS](#page-7-3) Reporter Module (**[IdsR](#page-7-11)**), which might pass the [QSEv](#page-7-7) data to a security operation center (**[SOC](#page-7-12)**)

7 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Manager

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

<span id="page-7-1"></span>API Application Programming Interface

<span id="page-7-31"></span><span id="page-7-15"></span><span id="page-7-10"></span>Dcm Diagnostic Communication Manager Dem Diagnostic Event Manager module

<span id="page-7-11"></span><span id="page-7-2"></span>IdsM Intrusion Detection System Manager IdsR Intrusion Detection System Reporter

<span id="page-7-27"></span>NVRAM Non-volatile random access memory OEM Original Equipment Manufacturer

<span id="page-7-30"></span>StbM Synchronized Time-Base Manager

the SEvs.

<span id="page-7-25"></span>Event Buffer Buffer to temporarily store the reported SEv IDS.

coming SEv.

<span id="page-7-28"></span>Filter Chain One configured sequence of filters.

<span id="page-7-26"></span>Context Data Buffer Buffer with variable sizes to fit to the needs of the context data of

<span id="page-7-22"></span>Context Data Relevant information to a SEv. It is optional data that provides a

<span id="page-7-21"></span>Filter A modifier of the security events which can drop or alter an in-

8 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

broader understanding of the security event (e.g. the corrupted data ). The content and encoding of the context data is externally

defined by the sensor and unknown to the IdsM module.

<span id="page-7-14"></span>BswM Basic Software Mode Manager

<span id="page-7-20"></span><span id="page-7-13"></span>CDD Complex Device Driver Classic Platform AUTOSAR Classic Platform Csm Crypto Service Manager

<span id="page-7-16"></span><span id="page-7-8"></span>DET Default Error Tracer ECU Electronic Control Unit ECUC ECU configuration

<span id="page-7-17"></span>MCU Microcontroller Unit NvM Non-volatile memory

<span id="page-7-32"></span>PDU Protocol Data Unit PDU ID PDU Identifier PduR PDU Router

<span id="page-7-19"></span><span id="page-7-18"></span><span id="page-7-7"></span>QSEv Qualified Security Event RTE Runtime Environment SecXT Security Extract

<span id="page-7-23"></span><span id="page-7-9"></span><span id="page-7-4"></span>Sem Security Event Memory SEv On-board Security Event

<span id="page-7-12"></span><span id="page-7-6"></span>SW-C Software Component SOC Security Operation Center

<span id="page-7-34"></span>TP Transport Protocol

**Terms: Description:**

<span id="page-7-3"></span>IDS Intrusion Detection System

<span id="page-7-29"></span><span id="page-7-24"></span>ID Identifier

<span id="page-7-33"></span>IF Interface

**Abbreviation / Acronym: Description:**

<span id="page-7-5"></span>BSW Basic Software

[\[2\]](#page-9-4).

The glossary below includes acronyms and abbreviations relevant to the Intrusion Detection System Manager module that are not included in the AUTOSAR\_TR\_Glossary

Manager

The states are used to suspend the collection of security events.

The Intrusion Detection System Manager handles security events

which are reported by BSW or SW-C to the IdsM. They are structured data originating from a sensor which serve as fundamental input and output data format for filters. These reported events to the IdsM that are indicative of an ongoing attack or are somehow suited to assess the security state of the vehicle. This means that events can occur during the normal operation without any

ID. Instances of security event types are called security events

can be a BSW Module, a proprietary CDD or an SW-C Applica-

used to further propagate the QSEvs to the SOC.

**Terms: Description:**

<span id="page-8-0"></span>Intrusion Detection System

Manager

IdsM block state State reported by the BswM via IdsM\_BswM\_StateChanged.

reported by security sensors. IdsR The IdsR is an OEM specific adaptive application that can be

<span id="page-8-1"></span>Qualified Security Event (QSEv) Events that have passed their corresponding filter chain and are sent to the configured sink. Security Event (SEv) On-board Security Events are instances of security event types

<span id="page-8-3"></span>Security Event Type A security event type can be identified by its security event type

Sem Security event memory is a Dem Module user defined memory

<span id="page-8-2"></span>Sensor Reporting identity that informs the IdsM module about SEvs. It

<span id="page-8-5"></span>Sink Destination of a QSEv. Depending on the configuration the QSEv

<span id="page-8-4"></span>Timestamp Provider Service or SW-Component which provides a TimeStamp. e.g. in

9 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

can be persisted, propagated or both.

and share the same security event type ID.

which is separated from the Dem's primary memory.

ongoing attack.

tion.

CP Stbm.

Manager

<span id="page-9-0"></span>**3 Related documentation**

also valid for the Intrusion Detection Manager.

quired specification for the Intrusion Detection Manager.

protocol for the transmission of security events.

<span id="page-9-3"></span>[1] Requirements on Intrusion Detection System AUTOSAR\_RS\_IntrusionDetectionSystem

<span id="page-9-5"></span>[3] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] Specification of Intrusion Detection System Protocol AUTOSAR\_PRS\_IntrusionDetectionSystem

<span id="page-9-7"></span>[5] Standardized M1 Models used for the Definition of AUTOSAR

10 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-9-2"></span>**3.2 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-9-5), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

This document is part of the AUTOSAR IDS specification and covers aspects specific to [Classic Platform](#page-7-13) only. For other aspects of the IDS specification, please refer

• **AUTOSAR\_RS\_Intrusion Detection System [\[1\]](#page-9-3):** Specifies IDS system require-

• **AUTOSAR\_PRS\_IntrusionDetectionSystem [\[4\]](#page-9-6):** Specifies the communication

• **AUTOSAR\_MOD\_GeneralDefinitions [\[5\]](#page-9-7):** Standardized Security Events re-

• **AUTOSAR\_TPS\_SecurityExtractTemplate [\[6\]](#page-9-8):** Specifies the Security Extract.

<span id="page-9-1"></span>**3.1 Related Specification**

to the following documents:

ported by AUTOSAR BSW

AUTOSAR\_TR\_Glossary

<span id="page-9-8"></span>[6] Security Extract Template

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-9-9"></span>[7] General Requirements on Basic Software Modules

ments.

<span id="page-9-4"></span>[2] Glossary

Manager

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-1"></span>**4.1 Assumptions**

happening.

may contain the same data.

<span id="page-10-2"></span>**4.2 Applicability to Car Domains**

**[SWS\_IdsM\_CONSTR\_00001]** dThe Intrusion Detection Manager has no knowledge of the meaning of the *Context Data* reported within a SEv; thus, it can not determine independently if a system has being compromised or not. Identification and threat

The following assumptions have been made in the design of the IdsM concept:

• **Precision of timestamps:** The timestamps of events received by the backend may be inaccurate to some degree. However, it shall be possible in most cases to extract the order of events from the events received by the backend. In some cases, this might not be possible, e.g., because of events occurring in parallel on

• **Uniqueness of QSEv:** Events do not need to be uniquely identifiable. Two events

• **Dropping of events:** It is acceptable that SEvs are dropped depending on their

• **Semantics of events:** Security-related events are indicative of a potential ongoing attack or are somehow suited to assess the security state of the vehicle. Meaning that events can occur during the normal operation without any attack

The AUTOSAR Intrusion Detection System Manager is generic and provides flexible configuration. It is independent of the underlying communication system and can be applied to any automotive domain under limitations and assumptions provided above.

11 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

different ECUs or because of inherent tolerances in time synchronization.

reporting frequency and criticality, e.g., a general overload of the system.

response is realized outside of the scope of IdsM, e.g., in a SOC.c*()*

Manager

<span id="page-11-0"></span>**5 Dependencies to other modules**

*«EmbeddedInterface»* Dcm\_Interface IdsM\_Dcm\_GetReportingMode\_Start() IdsM\_Dcm\_GetReportingMode\_RequestResults() IdsM\_Dcm\_SetReportingMode\_Start()

> *«EmbeddedInterface»* PduR\_Interface IdsM\_TxConfirmation() IdsM\_CopyTxData() IdsM\_TpTxConfirmation()

use

additional information depending on the configuration.

• Notification of a [SEv](#page-7-4) with context data

• Notification of a [SEv](#page-7-4) with a counter

The AUTOSAR **[Intrusion Detection System Manager](#page-8-0)** includes header files of the modules [BswM](#page-7-14), [Dcm](#page-7-15), [DET](#page-7-16), [Dem](#page-7-10), [NvM](#page-7-17), [PduR](#page-7-18), and the [RTE](#page-7-19). Furthermore, it provides generic interfaces to Basic Software Modules and Software Components *(Sensors)* for

Figure [5.1](#page-11-3) shows the interfaces provided to and required from other modules in the

<span id="page-11-3"></span>**Figure 5.1: IdsM's interfaces to other modules**

The [IdsM](#page-7-2) provides generic [IdsM](#page-7-2) interfaces that notify Security Events ([SEv](#page-7-4)s) with

**Smart Sensor API** Used by software components in cases in which it is necessary to transmit an event count and a timestamp. These additional parameters are already

12 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

calculated by a smart sensor. They are located either in a SW-C or a Cdd.

**Standard API** Used by the Basic Software Modules and by Software Components.

*«EmbeddedInterface»* General Internal Submodules and APIs

*«EmbeddedInterface»* Sensor\_Interface

Dcm Sensor BswM

use use use

IdsM\_SetSecurityEvent() IdsM\_SetSecurityEventWithContextData() IdsM\_SetSecurityEventWithCount() IdsM\_SetSecurityEventWithCountContextData() IdsM\_SetSecurityEventWithTimestampCount() IdsM\_SetSecurityEventWithTimestampCountContextData()

<span id="page-11-1"></span>**5.1 Interfaces to Modules**

**IdsM**

use

use use

use

use

<span id="page-11-2"></span>**5.1.1 Sensor Modules**

• Notification of a [SEv](#page-7-4)

Rte Rte\_Call\_CustomTimestamp\_Get()

reporting their [SEv](#page-7-4)s.

AUTOSAR [BSW](#page-7-5).

StbM StbM\_GetCurrentTime()

> Det Det\_ReportError()

> > PduR PduR\_IdsMTransmit()

Manager

AUTOSAR CP R22-11

*«EmbeddedInterface»* BswM\_Interface IdsM\_BswM\_StateChanged()

*«EmbeddedInterface»* NvM\_Interface IdsM\_NvMRamBlockData IdsM\_NvMRomBlockData

NvM NvM\_WriteBlock() NvM\_GetErrorStatus()

Csm Csm\_SignatureGenerate()

*«EmbeddedInterface»* Csm\_Interface IdsM\_CsmNotification()

use

use

• Notification of a [SEv](#page-7-4) with a counter and context data

• Notification of a [SEv](#page-7-4) with a timestamp and a counter

[IdsM](#page-7-2) reports development errors to the Default Error Tracer.

<span id="page-12-0"></span>**5.1.2 Error Handling Modules**

<span id="page-12-1"></span>**5.1.3 Diagnostic Access**

<span id="page-12-3"></span>**5.1.5 IdsR Sink**

<span id="page-12-4"></span>**5.1.6 Dem / Sem Sink**

<span id="page-12-5"></span>**5.1.7 BSW Scheduler**

<span id="page-12-6"></span>**5.2 File Structure**

and handle the reported [SEv](#page-7-4)s.

This section explains the file structure of the [IdsM](#page-7-2).

[Sem](#page-7-9) sink.

<span id="page-12-2"></span>**5.1.4 Persistence of Reporting Level**

sending of the events is bus independent.

• Notification of a [SEv](#page-7-4) with a timestamp, a counter and context data

The [Dcm](#page-7-15) module is able to modify the configuration of the events' reporting level.

The [NvM](#page-7-17) module persists the configuration values of the events' reporting level.

The [PduR](#page-7-18) is used in case the events are configured to be sent to the [IdsR](#page-7-11) sink; The

The [Dem](#page-7-10) module is used in case the events are configured to be logged in the [Dem](#page-7-10) /

The [IdsM](#page-7-2) needs cyclic invocation of its main scheduling function in order to evaluate

13 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Manager

For details, refer to the section 5.1.6 "Code file structure" in [\[3,](#page-9-5) SWS BSW General].

Besides the files defined in section 5.1.7 "Header file structure" in [\[3,](#page-9-5) SWS BSW General], the Intrusion Detection System Manager module needs to include the files de-

**[SWS\_IdsM\_00101]** dThe [IdsM](#page-7-2) module shall include the header file Det.h if the pa-

**[SWS\_IdsM\_00102]** dThe [IdsM](#page-7-2) module shall include the header file Dem.h if the pa-

**[SWS\_IdsM\_00103]** dThe [IdsM](#page-7-2) module shall include the header file Dcm.h if the pa-

**[SWS\_IdsM\_00104]** dThe [IdsM](#page-7-2) module shall include the header file NvM.h if the pa-

**[SWS\_IdsM\_00105]** dThe [IdsM](#page-7-2) module shall include the header file PduR.h if the

14 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-13-0"></span>**5.2.1 Code File Structure**

<span id="page-13-1"></span>**5.2.2 Header File Structure**

rameter [IdsMDevErrorDetect](#page-67-1) is enabled.c*()*

rameter [IdsMDiagnosticSupport](#page-67-2) is enabled.c*()*

rameter [IdsMNvmBlockDescriptor](#page-69-0) is configured.c*()*

rameter [IdsMSinkDem](#page-92-0) is enabled.c*()*

parameter [IdsMSinkIdsR](#page-93-0) is enabled.c*()*

fined below.

Manager

[\[SWS\\_IdsM\\_00750\]](#page-22-1) [\[SWS\\_IdsM\\_00751\]](#page-22-2) [\[SWS\\_IdsM\\_00752\]](#page-23-2)

[\[SWS\\_IdsM\\_01001\]](#page-24-1) [\[SWS\\_IdsM\\_01003\]](#page-24-2) [\[SWS\\_IdsM\\_01004\]](#page-25-0) [\[SWS\\_IdsM\\_01005\]](#page-25-1)

[\[SWS\\_IdsM\\_01012\]](#page-26-2) [\[SWS\\_IdsM\\_01013\]](#page-26-3)

[\[SWS\\_IdsM\\_01032\]](#page-28-2)

[\[SWS\\_IdsM\\_01043\]](#page-28-4) [\[SWS\\_IdsM\\_01044\]](#page-28-5) [\[SWS\\_IdsM\\_01045\]](#page-29-0) [\[SWS\\_IdsM\\_01046\]](#page-29-1) [\[SWS\\_IdsM\\_01047\]](#page-29-2) [\[SWS\\_IdsM\\_01048\]](#page-29-3) [\[SWS\\_IdsM\\_01049\]](#page-29-4)

[\[SWS\\_IdsM\\_01062\]](#page-30-2)

[\[SWS\\_IdsM\\_01601\]](#page-38-3) [\[SWS\\_IdsM\\_01602\]](#page-38-4)

[\[SWS\\_IdsM\\_01108\]](#page-33-2) [\[SWS\\_IdsM\\_01109\]](#page-34-2) [\[SWS\\_IdsM\\_01110\]](#page-34-3) [\[SWS\\_IdsM\\_01112\]](#page-34-4)

[\[SWS\\_IdsM\\_01203\]](#page-35-2)

[\[SWS\\_IdsM\\_01081\]](#page-32-2) [\[SWS\\_IdsM\\_01091\]](#page-32-3)

[\[SWS\\_IdsM\\_01002\]](#page-24-3)

<span id="page-14-0"></span>**6 Requirements Tracing**

this document.

The following tables reference the requirements specified in the IDS requirement specification [\[1\]](#page-9-3), the Specification of Intrusion Detection System Protocol [\[4,](#page-9-6) Specification of Intrusion Detection System Protocol] and BSW General system requirement specification [\[7\]](#page-9-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by

**Requirement Description Satisfied by**

<span id="page-14-4"></span>**[RS\_Ids\_00301]** Provide multiple filter chains [\[SWS\\_IdsM\\_01001\]](#page-24-1)

<span id="page-14-8"></span><span id="page-14-7"></span>**[RS\_Ids\_00320]** Support machine state filter [\[SWS\\_IdsM\\_01023\]](#page-27-3) **[RS\_Ids\_00330]** Support sampling filter [\[SWS\\_IdsM\\_01031\]](#page-27-4)

<span id="page-14-9"></span>**[RS\_Ids\_00340]** Support Aggregation filter [\[SWS\\_IdsM\\_01041\]](#page-28-3)

<span id="page-14-10"></span>**[RS\_Ids\_00350]** Support Threshold filter [\[SWS\\_IdsM\\_01061\]](#page-30-1)

<span id="page-14-16"></span>**[RS\_Ids\_00400]** Persist QSEv records [\[SWS\\_IdsM\\_01600\]](#page-38-2)

<span id="page-14-13"></span><span id="page-14-12"></span>**[RS\_Ids\_00502]** Event Timestamps [\[SWS\\_IdsM\\_01106\]](#page-33-0) **[RS\_Ids\_00503]** Timestamp Sources [\[SWS\\_IdsM\\_01107\]](#page-33-1)

<span id="page-14-15"></span>**[RS\_Ids\_00505]** Authenticity of QSEvs [\[SWS\\_IdsM\\_01204\]](#page-36-1)

<span id="page-14-11"></span>**[RS\_Ids\_00511]** Limit event rate and traffic [\[SWS\\_IdsM\\_01070\]](#page-31-2)

<span id="page-14-2"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_IdsM\\_91015\]](#page-23-3)

15 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-14-14"></span>**[RS\_Ids\_00510]** The IdsM shall allow to transmit

<span id="page-14-5"></span>**[RS\_Ids\_00610]** Configuration of qualification

filters for SEv

QSEv to the IdsR

Security Event Type and IdsM

<span id="page-14-1"></span>**[RS\_Ids\_00200]** Provide Interface for reporting SEv

<span id="page-14-3"></span>**[RS\_Ids\_00300]** Provide configurable filter chains

<span id="page-14-6"></span>**[RS\_Ids\_00310]** Configure reporting mode per

instance

for qualifying SEv

Manager

<span id="page-15-0"></span>**7 Functional specification**

The Intrusion Detection functionality consists of collecting possible security events,

This chapter specifies the functional behavior of the [IdsM](#page-7-2) for the Classic Platform.

Figure [7.1](#page-15-2) shows how the [IdsM](#page-7-2) is integrated in the AUTOSAR [BSW](#page-7-5) security stack:

**Microcontroller (µC)**

Crypto Services

Crypto Service

**Figure 7.1: AUTOSAR BSW architecture showing the IdsM module**

The collected On-board Security Event [SEv](#page-7-4)s are processed by a series of configured

It is possible to reconfigure specific event parameters and filter qualifiers via diagnostics

Optionally integrity and confidentiality of the [QSEv](#page-7-7) records can be enforced via crypto-

16 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

• Intrusion Detection System Reporter ([IdsR](#page-7-11)), using the [PduR](#page-7-18) for transmission of

rules called "Filter Chains" into [QSEv](#page-7-7)s, which can be sent to the following sinks:

• [Dem](#page-7-10) / [Sem](#page-7-9) Module, for local persistence of the [QSEv](#page-7-7) records.

Intrusion Detection System Manager

RTE

Application Layer

Crypto Drivers

<span id="page-15-2"></span>Manager Key Manager

The modules that act as sensors and report [SEv](#page-7-4)s towards the [IdsM](#page-7-2) are:

• AUTOSAR Basic Software Modules ([BSW](#page-7-5))

• Proprietary Complex Device Drivers ([CDD](#page-7-20))

• Application Software Components ([SW-C](#page-7-6))

the [QSEv](#page-7-7)s.

algorithms.

using the [Dcm](#page-7-15) module. [7.10.1](#page-39-1)

Crypto HW Abstr.

Crypto Services

handle them with filter rules and forward them towards configured sinks.

<span id="page-15-1"></span>**7.1 Overview**

Manager

SecOC PduR

CanDrv EthDrv

CanIf EthIf

Dcm

Figure [7.2](#page-16-1) shows the interaction with the modules mentioned above. The modules

RTE SYSTEM SERVICES CRYPTO SERVICES COMMUNICATION SERVICES

App

Csm

CryIf

<span id="page-16-1"></span>**Figure 7.2: Interaction of the IdsM with other stack modules**

The functionality of the [IdsM](#page-7-2) is divided into the following functional sub-modules:

• Read and Write specific parameters of events via diagnostics with Dcm

Figure [7.3](#page-17-1) shows the allocation in the stack of the functional sub-modules listed above,

17 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

• Persistence of specific parameter of events in NvM

these are described in detail throughout this chapter [7.](#page-15-0)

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

<span id="page-16-0"></span>**7.2 Module Handling**

• Reception of Events

• Buffering of Events

• [IdsM](#page-7-2) Internal SEvs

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

<span id="page-17-1"></span>HSM

**Figure 7.3: Functional modules of the IdsM.**

The [IdsM](#page-7-2) module is initialized via [IdsM\\_Init](#page-46-3). Except for [IdsM\\_GetVersionInfo](#page-46-4) and [IdsM\\_Init](#page-46-3), the [API](#page-7-1) functions of the [IdsM](#page-7-2) module may only be called after the

**[SWS\_IdsM\_00202]** dA call to [IdsM\\_Init](#page-46-3) initializes all internal variables and sets the

**[SWS\_IdsM\_00203]** dIf development error reporting is enabled via [IdsMDevEr](#page-67-1)[rorDetect](#page-67-1), the [IdsM](#page-7-2) module shall call Det\_ReportError with the error code IDSM\_E\_PARAM\_UNINIT when any [API](#page-7-1) other than [IdsM\\_Init](#page-46-3) or [IdsM\\_GetVer-](#page-46-4)

**[SWS\_IdsM\_00204]** dWhen [IdsM\\_Init](#page-46-3) is called in initialized state, the [IdsM](#page-7-2) module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code IDSM\_E\_ALREADY\_INITIALIZED if development error reporting is

18 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

MCAL

<span id="page-17-0"></span>**7.2.1 Initialization**

module has been properly initialized.

[IdsM](#page-7-2) module to the initialized state.c*()*

[sionInfo](#page-46-4) is called in uninitialized state.c*()*

enabled (see [IdsMDevErrorDetect](#page-67-1)).c*()*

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

<span id="page-18-0"></span>**7.2.2 Timing Related Functionality**

<span id="page-18-2"></span>**7.3.1 Reception of Events**

ported.c*()*

<span id="page-18-3"></span>**7.3.1.1 Smart Sensors**

• Direct C API call for the CDDs.

[SetSecurityEventWithCountContextData](#page-50-2)c*()*

**Reception of SEvs with Counter and Timestamp**

**Reception of SEvs with Counter**

To be able to handle the [security event](#page-8-1)s and their [filter](#page-7-21)s asynchronously, the

If a [sensor](#page-8-2) reports a security event via the [IdsM](#page-7-2) services [IdsM\\_SetSecuri](#page-48-1)[tyEvent](#page-48-1) or [IdsM\\_SetSecurityEventWithContextData](#page-49-2), without and with [con](#page-7-22)[text data](#page-7-22) respectively, an event buffer from the IdsM event buffer pool is used and

If context data exists, a context data buffer with the adequate size will be used. If there are currently no context buffers available, the event is processed without context data.

The service [IdsM\\_SetSecurityEvent](#page-48-1) and [IdsM\\_SetSecurityEventWithCon-](#page-49-2)

**[SWS\_IdsM\_00300]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with the service [IdsM\\_-](#page-48-1)

**[SWS\_IdsM\_00301]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with the service [IdsM\\_-](#page-49-2) [SetSecurityEventWithContextData](#page-49-2) when the optional [context data](#page-7-22) is re-

Smart sensors provide additional information to the standard sensors. The smart sensors can be a [SW-C](#page-7-6) or a [CDD](#page-7-20) which previously records a timestamp and calculates a

**[SWS\_IdsM\_00401]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a counter calculated

**[SWS\_IdsM\_00402]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a counter calculated from a smart sensor, and additionally the [SEv](#page-7-4) context data, with the service [IdsM\\_-](#page-50-2)

19 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

from a smart sensor with the service [IdsM\\_SetSecurityEventWithCount](#page-49-3)c*()*

counter for a certain [SEv](#page-7-4) Type. The services in this section are available though:

[IdsM](#page-7-2) module is triggered cyclically via the [IdsM\\_MainFunction](#page-47-2).

processed asynchronously in the [IdsM\\_MainFunction](#page-47-2) function.

[textData](#page-49-2) can be used by any sensor, independently of its source.

[SetSecurityEvent](#page-48-1) when there no [context data](#page-7-22) is reported.c*()*

• Service interfaces for the SW-Cs. (Refer to: [7.8.2.2\)](#page-36-0).

<span id="page-18-1"></span>**7.3 Reception and Buffering of Events**

Manager

**[SWS\_IdsM\_00403]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a timestamp and a counter calculated from a smart sensor with the service [IdsM\\_SetSecurityEven-](#page-50-3)

**[SWS\_IdsM\_00404]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a timestamp, a counter calculated from a smart sensor,and additionally the [SEv](#page-7-4) context data, with the

**[SWS\_IdsM\_00405]** dFor reporting a [SEv](#page-7-4)s with a timestamp but with no previously calculated counter, the services IdsM\_SetSecurityEventWithTimestampCount-ContextData and [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-3) can be used

**[SWS\_IdsM\_00501]** dThe functions [IdsM\\_SetSecurityEventWithContext-](#page-49-2)[Data](#page-49-2), [IdsM\\_SetSecurityEventWithCountContextData](#page-50-2) and IdsM\_SetSecurityEventWithTimestampCountContextData shall support a maximum length

**Note:** To avoid overloading of the network, a maximum of 1500 bytes for the context

There might be cases in which this limit is insufficient to transmit all the sensor's information, in that case it shall be evaluated that there are enough resources to avoid

**[SWS\_IdsM\_00502]** dThe functions calling [IdsM\\_SetSecurityEventWithCon](#page-49-2)[textData](#page-49-2), [IdsM\\_SetSecurityEventWithCountContextData](#page-50-2) and IdsM\_Set-SecurityEventWithTimestampCountContextData shall provide the context data pointer to a byte array where the context data is available.c*()* **Note:** The [IdsM](#page-7-2)

A Security Event or Security Event Instance [SEv](#page-7-4) defines the atomic unit, reported by a [sensor](#page-8-2), that can be handled by the [IdsM](#page-7-2) module. The [IdsM](#page-7-2) receives the notification of a sensor from [BSW](#page-7-5) or [CDD](#page-7-20) modules, or from [SW-C](#page-7-6)s via the [RTE](#page-7-19). The [IdsM](#page-7-2) module uses the EventId to manage the status of the [SEv](#page-7-4) of a system and performs the required actions for individual results, e.g., filtering, storing, reporting via the network. A Security Event Definition represents the type of event to be reported. The definition, found in the [SecXT](#page-7-23), includes a global unique identifier and the short-name of the

**[SWS\_IdsM\_00600]** dThe [IdsM](#page-7-2) module shall represent each [SEv](#page-7-4) instance by an [IdsMExternalEventId](#page-91-0), a [IdsMSensorInstanceId](#page-92-1), a [IdsMInternalEventId](#page-91-1), and the related EventName. These combination of parameters shall be unique per

20 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

IdsM instance represented by the ECU configuration.c*()*

shall not rely on knowledge of the internal structure of the optional context data.

data is recommended, especially when transmitting on CAN Bus.

service IdsM\_SetSecurityEventWithTimestampCountContextDatac*()*

[tWithTimestampCount](#page-50-3)c*()*

with the counter value equals 1.c*()*

of 1500 bytes for the context data.c*()*

flooding of the communication channels.

<span id="page-19-0"></span>**7.3.2 Security Event Definition**

reporting module.

**Context Data Details**

Manager

**[SWS\_IdsM\_00601]** dEach SEv shall have an [IdsMInternalEventId](#page-91-1). This parameter shall not be configured manually. The IdsM shall calculate the value of this parameter internally and shall publish the value in the parameter. This [ID](#page-7-24) is used for internal

**[SWS\_IdsM\_00602]** dSensors using the [IdsM](#page-7-2) API to report [SEv](#page-7-4)s shall not rely on the value of the parameter [IdsMInternalEventId](#page-91-1). Instead, they shall use the symbolic

**[SWS\_IdsM\_00603]** dEach [SEv](#page-7-4) shall have an external event ID [IdsMExter](#page-91-0)[nalEventId](#page-91-0), which is a global and unique ID per [Security Event Type](#page-8-3) repre-

**[SWS\_IdsM\_00604]** dA [IdsMExternalEventId](#page-91-0) with value 0xFFFF shall be consid-

All sensors use the symbolic name of their corresponding [IdsMEvent](#page-90-2) Container as identifier to report their [SEv](#page-7-4)s. When generating the dynamic code, the symbolic names are replaced by numbers (the calculated number is published as internal event ID). The generated symbolic name represents the tuple of an external event id and a sensor

**[SWS\_IdsM\_00605]** dEach [SEv](#page-7-4) shall have a sensor instance ID [IdsMSensorIn](#page-92-1)[stanceId](#page-92-1). This is the representation of the module number, in case there are many

**[SWS\_IdsM\_00606]** dThe combination of external event ID [IdsMExternalEventId](#page-91-0) and sensor instance ID [IdsMSensorInstanceId](#page-92-1) shall make the [SEv](#page-7-4)s uniquely identifiable within the configuration. This parameter tuple is represented by the *Symbolic*

**[SWS\_IdsM\_00607]** dSensors using the [IdsM](#page-7-2) services shall report a [SEv](#page-7-4) using the

The [IdsM](#page-7-2) is designed to handle the case where more than one [SEv](#page-7-4) shares the same [IdsMExternalEventId](#page-91-0) as long as the reporting modules have unique sensor in-

**[SWS\_IdsM\_00608]** dEach [SEv](#page-7-4) shall have a [IdsMSensorInstanceId](#page-92-1) configured. In case there are several instances of the same sensor reporting [SEv](#page-7-4)s with the same *Event Definition ID* in a ECU, the reporting entity shall be uniquely identified through the configuration parameter [IdsMSensorInstanceId](#page-92-1). In case there is only one instance of the module in the configuration, the value of the instance ID shall be, by default, set

21 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

symbolic constant (SymbolicNameValue) of the [IdsMEvent](#page-90-2) Container .c*()*

constant (SymbolicNameValue) of the corresponding [SEv](#page-7-4).c*()*

instance id. This ID is used for internal handling of the [SEv](#page-7-4)s.

instances of the same module reporting to the IdsM.c*()*

*Name Value* of the [IdsMEvent](#page-90-2) Container.c*()*

sented by the [ECU](#page-7-8) configuration, and it is defined in the [SecXT](#page-7-23).c*()*

handling of the [SEv](#page-7-4)s.c*()*

ered invalid.c*()*

stance Id.

to 0.c*()*

Manager

**[SWS\_IdsM\_00701]** dThe [IdsM](#page-7-2) shall have a configurable number of event buffers [IdsMNumberOfEventBuffers](#page-90-3), depending on the amount of configured IdsMEvents

*Number of Event Buffers = Number of Event Aggregation Filter instances + Upper*

**[SWS\_IdsM\_00702]** dUpon reception of a [SEv](#page-7-4), the [IdsM](#page-7-2) shall store the event in an [Event Buffer](#page-7-25) until it can be further processed. Event buffers shall be handled and

**[SWS\_IdsM\_00703]** dIn case no [Event Buffer](#page-7-25) is found. The [IdsM](#page-7-2) internal [SEv](#page-7-4) **'No Event Buffer Available'** shall be triggered, in case it has been configured.c*()* See IDSM\_INTERNAL\_EVENT\_NO\_EVENT\_BUFFER\_AVAILABLE

**[SWS\_IdsM\_00704]** dThe [IdsM](#page-7-2) shall have a configurable number of context data buffers [IdsMNumberOfContextDataBuffers](#page-89-1) with different configurable sizes [IdsMContextDataBufferSize](#page-89-2) in order to satisfy different sensor use cases.c*()*

**Rationale:** There can be significant differences in the size of the context data depending on the type of event being processed. These sizes have to be configured suitably

**[SWS\_IdsM\_00705]** dUpon reception of a [SEv](#page-7-4) with context data, the [IdsM](#page-7-2) shall store the context data in an [Context Data Buffer](#page-7-26) with the most adequate size available. A configured *Context Data Buffer Pool* shall be searched in order to find a buffer with the same size as the reported context data, or find the next larger buffer. These buffers shall be handled and filtered asynchronously in the [IdsM\\_MainFunction](#page-47-2) service.c*()*

**[SWS\_IdsM\_00706]** dOnce an appropriate [Context Data Buffer](#page-7-26) has been found,

**[SWS\_IdsM\_00707]** dIn case there is no appropriate [Context Data Buffer](#page-7-26) of the same size or larger than the context data, the event shall be processed as an event without context data. Thus no context data buffer shall be linked to the processed SEv.c

**[SWS\_IdsM\_00708]** dIn case no appropriate [Context Data Buffer](#page-7-26) is found. The [IdsM](#page-7-2) internal [SEv](#page-7-4) **'No Context Data Buffer Available'** shall be triggered, in case it has been configured.c*()* See

**[SWS\_IdsM\_00709]** dUpon reception of a [SEv](#page-7-4) with no context data, the IdsM shall not use any [Context Data Buffer](#page-7-26). Thus no context data buffer will be linked to the

22 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

it shall be linked to the corresponding Event Buffer for further processing.c*()*

IDSM\_INTERNAL\_EVENT\_NO\_CONTEXT\_DATA\_BUFFER\_AVAILABLE

A recommended number of buffers can be calculated as follows:

filtered asynchronously in the [IdsM\\_MainFunction](#page-47-2) service.c*()*

<span id="page-21-0"></span>**7.3.3 Buffers**

that are to be handled.c*()*

in [\[SWS\\_IdsM\\_91015\]](#page-23-3).

in [\[SWS\\_IdsM\\_91015\]](#page-23-3).

processed [SEv](#page-7-4).c*()*

*()*

*bound of parallel processed events*

to utilize the memory resources effectively.

Manager

Event Data Buffer Filled

Optional Context Data Buffer Linked

Context Data Buffer Pool

Size Status

Unused Unused In Use Unused Unused

<span id="page-22-3"></span>**Figure 7.4: Use of Event Buffers and Context Data Buffers**

Figure [7.4](#page-22-3) shows how event buffers and context buffers are used when security events are set via the IdsM [API](#page-7-1) as this chapter explains. Upon reception of a [SEv](#page-7-4), the event is stored in a buffer from the event buffer pool and its corresponding context data is stored in a buffered of the most adequate size from the context data buffer pool. These two buffers are linked and processed together asynchronously in the [IdsM\\_-](#page-47-2)

An application shall be able to change the content of the originally reported context

If context data is to be modified, a combination of a Context Data Modifier Callout

The **'Context Data Modifier Callout'** function is used to modify the context data and the **'Context Data Size Modifier'** is used to find a context data buffer of the adequate

<span id="page-22-1"></span>**[SWS\_IdsM\_00750]** dIf the Context Data Modifier is configured, the IdsM shall call [IdsM\\_ContextDataModifierCallout\\_Name](#page-52-3) directly after the corresponding [SEv](#page-7-4) is reported, as long as the reporting mode is DETAILED or DE-

<span id="page-22-2"></span>**[SWS\_IdsM\_00751]** dIf IdsM calls [IdsM\\_ContextDataModifierCallout\\_Name](#page-52-3), then it shall use the context data provided by the out parameter modifiedContextData

• A specific modifier, [IdsMContextDataModifierCallout](#page-102-2), which affects only

23 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

function and a Context Data Size Modifier can be configured.

The [IdsM](#page-7-2) can configure two kinds of context data modifiers:

TAILED\_BYPASSING\_FILTERS.c*[\(RS\\_Ids\\_00200\)](#page-14-1)*

as the [SEv](#page-7-4)'s context data.c*[\(RS\\_Ids\\_00200\)](#page-14-1)*

the [SEv](#page-7-4)s linked to it.

Event Buffer Pool

[MainFunction](#page-47-2) service.

data of incoming [SEv](#page-7-4)s.

size.

<span id="page-22-0"></span>**7.3.4 Context Data Modifier**

Manager

AUTOSAR CP R22-11

Collection of events to be processed asynchronously

• A global modifier, [IdsMGlobalContextDataModifierCalloutFct](#page-99-0), which

<span id="page-23-2"></span>**[SWS\_IdsM\_00752]** dIf [IdsMContextDataModifierCalloutFct](#page-102-3) is configured, [SEv](#page-7-4)s shall call the configured callout function for the referenced [SEv](#page-7-4)s. Otherwise, if [IdsMGlobalContextDataModifierCalloutFct](#page-99-0) is configured, [SEv](#page-7-4)s shall call the configured callout for all [SEv](#page-7-4)s, except those with a specific modifier callout.c*[\(RS\\_-](#page-14-1)*

**[SWS\_IdsM\_00801]** dThe security events reported by [IdsM](#page-7-2) module are listed

**[SWS\_IdsM\_00802]** dIn case the [IdsM](#page-7-2) Internal Events are configured, the [IdsM](#page-7-2) shall provide own buffers for each one of these [SEv](#page-7-4)s. These are dedicated buffers, independent from the common [Event Buffer](#page-7-25)s used for normal [SEv](#page-7-4)s. Each of these buffers

Note: Having dedicated buffers storing a single SEv each allows the [IdsM](#page-7-2) to inform

**[SWS\_IdsM\_00803]** d[IdsM](#page-7-2) internal [SEv](#page-7-4)s shall not be filtered by [IdsM](#page-7-2) instance spe-

**[SWS\_IdsM\_00804]** d[IdsM](#page-7-2) internal [SEv](#page-7-4)s can be filtered by [IdsM](#page-7-2) SEvID specific fil-

Raw [Security Event](#page-8-1)s can be generated at a very high rate by the [BSW](#page-7-5). However, only a subset of these events might be of interest to the [OEM](#page-7-27). By preprocessing the raw

24 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

the sink about malfunctioning even if the [IdsM](#page-7-2) is overloaded.

A SEv cannot be handled because there are no more event buffers available to process the event.

The context data of an incoming event cannot be stored because there are no more context data buffers available.

The current traffic exceeds a configured traffic limitation. 48

An error occurred when sending a QSEv via PDU. 49

*Name Description ID*

The module [IdsM](#page-7-2) itself can also be used as a [Security Event](#page-8-1) sensor.

affects all configured [SEv](#page-7-4)s.

<span id="page-23-0"></span>**7.4 IdsM Internal SEvs**

<span id="page-23-3"></span>**[SWS\_IdsM\_91015] Security events for IDSM** d

in [\[SWS\\_IdsM\\_91015\]](#page-23-3).c*()*

IDSM\_INTERNAL\_EVENT\_NO\_EVENT\_

IDSM\_INTERNAL\_EVENT\_TRAFFIC\_

should store a single SEv.c*()*

cific filters.c*()* See [7.5](#page-25-2) for filter categories.

ters.c*()* See [7.5](#page-25-2) for filter categories.

<span id="page-23-1"></span>**7.5 Qualification of SEvs**

IDSM\_INTERNAL\_EVENT\_NO\_CONTEXT\_

IDSM\_INTERNAL\_EVENT\_COMMUNICATION\_

BUFFER\_AVAILABLE

DATA\_BUFFER\_AVAILABLE

LIMITATION\_EXCEEDED

c*[\(RS\\_Ids\\_00810\)](#page-14-2)*

ERROR

*[Ids\\_00200\)](#page-14-1)*

Manager

46

47

SEv and dropping all events that do not match the filtering criteria, resource needs on

**[SWS\_IdsM\_00901]** dThe [IdsM](#page-7-2) shall store the [SEv](#page-7-4)s in the [Event Buffer](#page-7-25)s and process them asynchronously in the [IdsM\\_MainFunction](#page-47-2) service in order to identify

**[SWS\_IdsM\_00902]** dThe qualification of reported security events shall take place by evaluating the processed [SEv](#page-7-4) against a configurable sequence of filters, known as the

**[SWS\_IdsM\_00903]** dA [SEv](#page-7-4) shall contain the information of the [filter chain](#page-7-28) that

• Several events can be assigned to a filter chain. All assigned events share the same settings of a filter. However, each assigned event has its own variable part

**[SWS\_IdsM\_00904]** dEach filter shall reject a processed [SEv](#page-7-4) in case the filter criteria

**[SWS\_IdsM\_00905]** dOtherwise, if a filter does not drop a [SEv](#page-7-4), the filter shall forward

**[SWS\_IdsM\_00906]** dA filter shall be able to modify the [SEv](#page-7-4)s counter according to

<span id="page-24-1"></span>**[SWS\_IdsM\_01001] Filter chain selection** dWhen a [SEv](#page-7-4) is reported, the [IdsM](#page-7-2) shall

<span id="page-24-3"></span>**[SWS\_IdsM\_01002] Filter chain evaluation** d[IdsM](#page-7-2) shall evaluate the filter chain after

<span id="page-24-2"></span>**[SWS\_IdsM\_01003] Possible Filters** dEach filter chain may consist of the following

25 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

apply the filter chain that is mapped to it.c*[\(RS\\_Ids\\_00300,](#page-14-3) [RS\\_Ids\\_00301\)](#page-14-4)*

• A [SEv](#page-7-4) is able to have no filter chain associated to it.

the currently processed [SEv](#page-7-4) to the next filter in the chain.c*()*

their algorithm, if they are of type sampling or aggregation.c*()*

Filter chains are configured using the [SecXT](#page-7-23) model.

evaluating the reporting mode.c*[\(RS\\_Ids\\_00610\)](#page-14-5)*

the [ECU](#page-7-8)s and the network can be reduced.

them as [QSEv](#page-7-7)s.c*()*

[filter chain](#page-7-28).c*()*

Notes:

is used to qualify it into a [QSEv](#page-7-7).c*()*

for the filter (e.g., counter).

are not met by dropping it.c*()*

<span id="page-24-0"></span>**7.6 Filter Chain**

• BlockState Filter

• Forward Every nth Filter

• Event Aggregation Filter

• Event Threshold Filter

filters:

Manager

Note: Each filter can be activated by aggregating the respective Filter object at the

<span id="page-25-0"></span>**[SWS\_IdsM\_01004] Filter chain order** d[IdsM](#page-7-2) shall evaluate all activated filter in the order BlockState Filter, Forward-Every-nth Filter, Event Aggregation Filter, Event

<span id="page-25-1"></span>**[SWS\_IdsM\_01005] Dropping of SEvs** dIf the evaluation of one filter leads to dropping

After successful evaluation of the configured filter chain, the security event is defined

• **Instance Specific Filters**: filter globally all [SEv](#page-7-4)s that belong to a [IdsM](#page-7-2) Instance:

• **SEvID Specific Filters**: filter individually each SEv they are related to: *Reporting*

Event ID *p* Event IDs *p+1 … q-1* Event ID *q*

Event Rate Limitation Traffic Limitation to sink

<span id="page-25-2"></span>**Figure 7.5: Filter categories and processing order**

26 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

…

Reporting Mode Block State Forward Every *n*-th Event Aggregation Event Threshold

Event ID specific

instance specific

*Mode*, *Block State*, *Forward Every Nth*, *Aggregation* and *Threshold*

the [SEv](#page-7-4), [IdsM](#page-7-2) shall not evaluate any additional filter.c*[\(RS\\_Ids\\_00300\)](#page-14-3)*

Figure [7.5](#page-25-2) shows the filter classification and their processing order.

Reporting Mode Block State Forward Every *n*-th Event Aggregation Event Threshold

*Event Rate Limitation* and *Traffic Limitation*.

Blockers

Sampling

Aggregation

Rate Limitation

The filters that compose a filter chain are categorized in the following groups:

• Event Rate Limitation

SecurityFilterChain object in the model.

Threshold Filter.c*[\(RS\\_Ids\\_00300\)](#page-14-3)*

• Traffic Limitation

c*[\(RS\\_Ids\\_00300\)](#page-14-3)*

as qualified ([QSEv](#page-7-7)).

• Blockers

• Sampling

• Aggregation

• Rate Limitation

Sensor

IDS Manager

IdsR

Sem

Manager

The blocker filters drop processed [SEv](#page-7-4)s that do not match the filter criteria. These are

The reporting mode filter enables the possibility to decide the detail of information of a SEv that is forwarded, bypass the filter chain or turn off the processing of certain [SEv](#page-7-4).

**[SWS\_IdsM\_01010]** dThe [IdsM](#page-7-2) shall provide a **reporting mode** filter for each instance

**[SWS\_IdsM\_01011]** dThe reporting mode filter shall not part of a filter chain. It shall

<span id="page-26-2"></span>**[SWS\_IdsM\_01012] Reporting Mode** d[IdsM](#page-7-2) shall determine the default reporting mode of each reported [SEv](#page-7-4) from the [IdsMReportingModeFilter](#page-91-2).c*[\(RS\\_Ids\\_00310\)](#page-14-6)*

<span id="page-26-3"></span>**[SWS\_IdsM\_01013] Reporting Mode Options** d[IdsM](#page-7-2) shall handle a reported [SEv](#page-7-4)

OFF [IdsM](#page-7-2) shall discard the [SEv](#page-7-4) without further processing. BRIEF If the [SEv](#page-7-4) has been reported including context data,

DETAILED If the [SEv](#page-7-4) has been reported including context data,

BRIEF\_BYPASSING\_FILTERS [IdsM](#page-7-2) shall report or persist the [SEv](#page-7-4) without context

any filter chain.

**Table 7.1: Reporting Mode Filter Values**

Table [Table](#page-26-4) [7.1](#page-26-4) lists the possible values for the reporting mode filter [IdsMReport](#page-91-2)[ingModeFilter](#page-91-2). Depending on the literal chosen for the SEv the event will be filtered differently, and the context data will be dropped or passed to the next filter in the chain.

Note that the structure of the "Event Frame" is described in the Specification of Intrusion Detection System Protocol [\[4\]](#page-9-6). The reporting mode is independent of the *Configuration*

27 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[IdsM](#page-7-2) shall shall discard the context data from further

processing, transmission, and storage.

transmission or persisting of the [QSEv](#page-7-7).

[IdsM](#page-7-2) shall keep the context data for potential

data without further applying of any filter chain.

[IdsM](#page-7-2) shall report or persist the [SEv](#page-7-4) with context data (if provided by the sensor) without further applying of

depending on its reporting mode according to Table [Table](#page-26-4) [7.1.](#page-26-4)c*[\(RS\\_Ids\\_00310\)](#page-14-6)*

of SEv ID. This Filter is mandatory for each configured [SEv](#page-7-4).c*()*

Note: A SEv does not have to be assigned to a filter chain.

<span id="page-26-4"></span>*Reporting Mode Level Related Behavior*

<span id="page-26-0"></span>**7.6.1 Blocker Filters**

DE-

TAILED\_BYPASSING\_FILTERS

*Features*: **Timestamp and Signature.**

filters specific to an instance of a [SEv](#page-7-4).

be directly linked to the respective [SEv](#page-7-4).c*()*

<span id="page-26-1"></span>**7.6.1.1 Reporting Mode Filter**

Manager

**[SWS\_IdsM\_01020]** dThe [IdsM](#page-7-2) shall provide a **block state** filter. See [IdsMBlock-](#page-81-2)

**[SWS\_IdsM\_01021]** dThe **block state** filter shall represent a list of states in which the

**[SWS\_IdsM\_01022]** dThe [IdsM](#page-7-2) shall be informed, by the [BswM](#page-7-14) module, about the current state with the callback service [IdsM\\_BswM\\_StateChanged](#page-52-4). This information shall be used when a block state filter is processed in the main function asyn-

<span id="page-27-3"></span>**[SWS\_IdsM\_01023] Block State Filter** dIf [IdsM](#page-7-2) evaluates the Block State Filter and the current block state equals one of the states referenced by [IdsMBlockState](#page-97-2), then

**[SWS\_IdsM\_01024]** dThe **block state** filter shall forward the [SEv](#page-7-4) to the next filter in the chain if the current state is not part of the list. In case this is the last filter in the

Note: The possible States that can be contained in the filter are described in [IdsM-](#page-97-2)[BlockState](#page-97-2). The [BswM](#page-7-14) reports the current [IdsM](#page-7-2) state with the service [IdsM\\_-](#page-52-4) [BswM\\_StateChanged](#page-52-4) using the symbolic name of the [IdsM](#page-7-2) Block State Identifier

The [BswM](#page-7-14) has knowledge of the [IdsM](#page-7-2) States available in the configuration by having a

The sampling filters forward only certain events out of all incoming security events.

<span id="page-27-4"></span>**[SWS\_IdsM\_01031] Sampling Filter** dIf [IdsM](#page-7-2) evaluates the sampling filter for a [SEv](#page-7-4), [IdsM](#page-7-2) shall drop all the [SEv](#page-7-4)s but every *nth*, where n is defined in [IdsMNthParam](#page-82-1)[eter](#page-82-1). Forwarding of [SEv](#page-7-4)s starts with the first received SEv. Then every *nth* SEv is

An implementation will typically maintain one counter that will be incremented when an [SEv](#page-7-4) of given type is evaluated by the sampling filter. If the counter equals n the [SEv](#page-7-4) is

28 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**[SWS\_IdsM\_01030]** dThe [IdsM](#page-7-2) shall provide **Forward Every Nth** filter.c*()*

collection of the [SEv](#page-7-4)s shall be blocked (the [SEv](#page-7-4)s shall be dropped).c*()*

<span id="page-27-0"></span>**7.6.1.2 Block State Filter**

[IdsM](#page-7-2) shall drop the [SEv](#page-7-4).c*[\(RS\\_Ids\\_00320\)](#page-14-7)*

[ECUC](#page-7-29) Reference to [IdsMBlockState](#page-97-2).

chain, the filter forwards the [QSEv](#page-7-7) to the sink.c*()*

These are filters specific to an instance of a SEv.

[StateFilter](#page-81-2).c*()*

chronously.c*()*

[IdsMBlockStateID](#page-97-3).

<span id="page-27-1"></span>**7.6.2 Sampling Filters**

<span id="page-27-2"></span>**7.6.2.1 Forward Every Nth**

forwarded.c*[\(RS\\_Ids\\_00330\)](#page-14-8)*

not dropped and the counter is reset to 0.

Manager

<span id="page-28-2"></span>**[SWS\_IdsM\_01032] Sampling Filter Initialization** d[IdsM](#page-7-2) shall initialize the sampling filter for a [SEv](#page-7-4) so that the first received [SEv](#page-7-4) is forwarded.c*[\(RS\\_Ids\\_00330\)](#page-14-8)* Example: [IdsMNthParameter](#page-82-1) is set to 3 for a certain event type, then [SEv](#page-7-4)s 1, 4, 7, ... will be

**[SWS\_IdsM\_01033]** dThe forwarding of the [SEv](#page-7-4)s by the **Forward Every Nth filter** shall be done without modification of SEv data.c*()* e.g. Counter remains with the origi-

**[SWS\_IdsM\_01034]** dIf the [IdsM](#page-7-2) receives a [SEv](#page-7-4) with a count greater than 1 via the functions [IdsM\\_SetSecurityEventWithCount](#page-49-3) or [IdsM\\_SetSecurityEven](#page-50-2)[tWithCountContextData](#page-50-2), the aggregated count value of the filter may be greater than the configured threshold n. In this case, the SEv shall be forwarded containing

All [SEv](#page-7-4) of a given type occurring within a configured time interval are aggregated into one [SEv](#page-7-4) with an additional counter information attached that indicates how often the

<span id="page-28-3"></span>**[SWS\_IdsM\_01041] Configuration of Event Aggregation Filter** dThe parameter [IdsMEventAggregationTimeInterval](#page-83-1) shall represent the duration of the interval

**[SWS\_IdsM\_01042]** dThe **aggregation** filter shall forward a [SEv](#page-7-4) with the sum of the [SEv](#page-7-4)'s counters processed in an interval. Considering the configuration for a specific

[tionTimeInterval](#page-83-1), the filter shall count the number of events of the same ID j

<span id="page-28-4"></span>**[SWS\_IdsM\_01043] No Event Forwarding During Interval** dThe aggregation filter shall not forward (i.e., to the next filter) any incoming [SEv](#page-7-4) during the aggregation inter-

At the end of each aggregation interval, the aggregation filter shall implement the fol-

<span id="page-28-5"></span>**[SWS\_IdsM\_01044] End of Interval: No Event** dIf no [SEv](#page-7-4) of the same event type has been received by the aggregation filter in the past aggregation interval, no action shall

29 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

forwarded by the [IdsM](#page-7-2) (1 describing the first [SEv](#page-7-4) reported after reset).

the aggregated count value that may exceed the configured threshold n.c*()*

**[SWS\_IdsM\_01040]** dThe [IdsM](#page-7-2) shall provide an **aggregation** filter.c*()*

[SEv](#page-7-4), of the aggregation filter's time interval with value l<sup>j</sup>

received during a single aggregation time interval ljc*()*

lowing logic for each [Security Event Type](#page-8-3):

during which [SEv](#page-7-4)s of the given type shall be aggregated.c*[\(RS\\_Ids\\_00340\)](#page-14-9)*

nal value.

<span id="page-28-0"></span>**7.6.3 Aggregation Filters**

event occurred in the time interval.

<span id="page-28-1"></span>**7.6.3.1 Event Aggregation Filter**

val.c*[\(RS\\_Ids\\_00340\)](#page-14-9)*

be taken.c*[\(RS\\_Ids\\_00340\)](#page-14-9)*

Manager

AUTOSAR CP R22-11

for [IdsMEventAggrega-](#page-83-1)

<span id="page-29-0"></span>**[SWS\_IdsM\_01045] End of Interval: One or More Events** dIf one or more [SEv](#page-7-4) of the same event type have been received by the aggregation filter in the past aggregation

<span id="page-29-1"></span>**[SWS\_IdsM\_01046] End of Interval: Count** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain, the count parameter of the [SEv](#page-7-4) shall equal the sum of all count parameters of all [SEv](#page-7-4)s of given event type processed by the aggregation filter in the

<span id="page-29-2"></span>**[SWS\_IdsM\_01047] End of Interval: First Context Data** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain and if [IdsMContextDataSourceSelector](#page-82-2) equals IDSM\_FILTERS\_CTX\_USE\_FIRST, then the context data shall equal the first context data of an [SEv](#page-7-4) of given type that has been received at the aggregation filter in the past

<span id="page-29-3"></span>**[SWS\_IdsM\_01048] End of Interval: Last Context Data** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain and if [IdsMContextDataSourceSelector](#page-82-2) equals IDSM\_FILTERS\_CTX\_USE\_LAST, then the context data shall equal the last context data of an [SEv](#page-7-4) of given type that has been received at the aggregation filter in the past

<span id="page-29-4"></span>**[SWS\_IdsM\_01049] End of Interval: Timestamp** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain, the timestamp shall be taken from the same [SEv](#page-7-4) from which the context data comes from (configured in [IdsMContextDataSourceSelector](#page-82-2) ).c

**[SWS\_IdsM\_01050]** dThe time interval for each aggregation filter [IdsMEventAggre](#page-83-1)[gationTimeInterval](#page-83-1) shall be a multiple of the main function period [IdsMMain-](#page-68-0)

**[SWS\_IdsM\_01051]** dThe counting of the time interval for the aggregation filter [IdsMEventAggregationTimeInterval](#page-83-1) shall start with the first call of the main

Figure [7.6](#page-30-3) shows an example of the behavior of the aggregation filter for EventId23,

30 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

interval, a [SEv](#page-7-4) shall be forwarded to the next filter in the chain.c*[\(RS\\_Ids\\_00340\)](#page-14-9)*

past time interval.c*[\(RS\\_Ids\\_00340\)](#page-14-9)*

time interval.c*[\(RS\\_Ids\\_00340\)](#page-14-9)*

time interval.c*[\(RS\\_Ids\\_00340\)](#page-14-9)*

*[\(RS\\_Ids\\_00340\)](#page-14-9)*

function.c*()*

[FunctionPeriod](#page-68-0).c*()*

with *use last* context data source:

Manager

num\_timer\_calls 1 2 3

num\_timer\_calls 1 2 3

Event({event\_id=23, count=1, context\_data ={0x42}})

Event({event\_id=23, count=1, context\_data ={0x47}})

Tmin

0

Incoming Events:

0

: Minimal interval (in units of �me)

<span id="page-30-0"></span>**7.6.3.2 Event Threshold Filter**

: Aggrega�on interval length of the event with the ID j (in mul�ples of ) : Aggrega�on interval length of the event with the ID j (in units of �me)

Event ID 23:

Outgoing Events:

*[\(RS\\_Ids\\_00350\)](#page-14-10)*

the end of the interval l<sup>j</sup>

.

Tmin l j tj

Event({event\_id=23, count=1, context\_data={0x11}})

l <sup>23</sup> = 3

<span id="page-30-3"></span>t23

**[SWS\_IdsM\_01060]** dThe [IdsM](#page-7-2) shall provide a **threshold** filter.c*()*

OnEventAggregationTimer() OnEventAggregationTimer() OnEventAggregationTimer()

num\_timer\_calls 0 1 2 3

Tmin

**Figure 7.6: Example of aggregation filter**

<span id="page-30-1"></span>**[SWS\_IdsM\_01061] Event Dropping Below Threshold** dThe threshold filter shall drop an [SEv](#page-7-4) of given type if the sum of count parameters of all [SEv](#page-7-4)s of given type that were processed by the event threshold filter in the current threshold interval is smaller than the configured parameter [IdsMEventThresholdNumber](#page-84-0).c*[\(RS\\_Ids\\_00350\)](#page-14-10)*

<span id="page-30-2"></span>**[SWS\_IdsM\_01062] Event Forwarding Above Threshold** dThe threshold filter shall forward an [SEv](#page-7-4) of given type if the sum of count parameters of all [SEv](#page-7-4)s of given type that were processed by the event threshold filter in the current threshold interval is equal to or greater than the configured parameter [IdsMEventThresholdNumber](#page-84-0).c

Considering the configuration for a specific SEv, of the threshold filter l<sup>j</sup>

[IdsMEventThresholdTimeInterval](#page-84-1), and a threshold number p for [IdsMEvent-](#page-84-0)[ThresholdNumber](#page-84-0), the filter shall count the incoming [SEv](#page-7-4)s with the same ID j received during a single aggregation time interval l<sup>j</sup> and drops the first p − 1 events. All further incoming [SEv](#page-7-4)s (equal or greater than p) shall be immediately forwarded until

31 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Manager

for

AUTOSAR CP R22-11

EndOfAggregationIntervalReached(23)

forward({event\_id=23, count=3, context\_data ={0x42}})

t

**[SWS\_IdsM\_01063]** dThe counter of the events shall reset every time the threshold

**[SWS\_IdsM\_01064]** dThe configured time interval for each threshold filter [IdsMEventThresholdTimeInterval](#page-84-1) shall be a multiple of the [IdsMMainFunc-](#page-68-0)

**[SWS\_IdsM\_01065]** dThe counting of the time interval for the threshold filter [IdsMEventThresholdTimeInterval](#page-84-1) shall start with the first call of the main func-

Figure [7.7](#page-31-3) shows an example of the behavior of the aggregation filter for EventId47,

Event({event\_id=47, count=1, context\_data ={0x42}})

0 1 2 3 4

0 1 2 3 4

**Figure 7.7: Example of threshold filter**

The rate limitation filters establish a maximum number of forwarded events in order to keep resources and avoid flooding of the system or network when reporting to the

<span id="page-31-2"></span>**[SWS\_IdsM\_01070] Rate and Traffic Limitation** dBefore sending a [QSEv](#page-7-7) to the [IdsR](#page-7-11), [IdsM](#page-7-2) shall apply rate and traffic limitation that can lead to dropping the [QSEv](#page-7-7)

**[SWS\_IdsM\_01080]** dThe [IdsM](#page-7-2) shall provide a **rate limitation** filter. This filter speci-

32 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-31-3"></span>*j* min

Event({event\_id=47, count=1, context\_data ={0x33}})

Event({event\_id=47, count=1, context\_data ={0x55}})

OnThresholdTimer() OnThresholdTimer()

thresholding interval 2 for event ID 47

with time interval equals 2 and threshold number equals 3:

: Thresholding interval length of the event with the ID (in mul�ples of T )

sinks. These are filters specific to an [IdsM](#page-7-2) Instance.

fies a limit in number of [SEv](#page-7-4)s and an interval in milliseconds.c*()*

from transmission to the [IdsR](#page-7-11).c*[\(RS\\_Ids\\_00511\)](#page-14-11)*

thresholding interval 1 for event ID 47

Event({event\_id=47, count=1, context\_data ={0x11}})

Event({event\_id=47, count=1, context\_data ={0x23}})

Incoming Events:

p47 = 3 l <sup>47</sup> = 3

Outgoing Events:

Counter Resets:

pj l j

: Threshold for event ID

<span id="page-31-0"></span>**7.6.4 Rate Limitation Filters**

<span id="page-31-1"></span>**7.6.4.1 Event Rate Limitation**

*j*

interval expires.c*()*

[tionPeriod](#page-68-0).c*()*

tion.c*()*

Manager

AUTOSAR CP R22-11

num\_timer\_calls

num\_timer\_calls

Event({event\_id=47, count=1, context\_data ={0xAA}})

forward(…) forward(…)

<span id="page-32-2"></span>**[SWS\_IdsM\_01081] Rate Limitation** d[IdsM](#page-7-2) shall drop an [QSEv](#page-7-7) from transmission, if its transmission would cause the number of [QSEv](#page-7-7)s transmitted in the current interval ( specified in [IdsMRateLimitationTimeInterval](#page-73-1)), to exceed the maximum number of transmission, configured in [IdsMRateLimitationMaximumEvents](#page-73-2).c*[\(RS\\_-](#page-14-11)*

**[SWS\_IdsM\_01082]** dThe time interval for the event rate limitation filter [IdsMRate-](#page-73-1)[LimitationTimeInterval](#page-73-1) shall be a multiple of the main function period [IdsM-](#page-68-0)

Note: This filter is not specific to a single SEv but it applies to all events handled by the

**[SWS\_IdsM\_01090]** dThe [IdsM](#page-7-2) shall provide a **traffic limitation** filter. This filter spec-

<span id="page-32-3"></span>**[SWS\_IdsM\_01091] Traffic Limitation** d[IdsM](#page-7-2) shall drop an [QSEv](#page-7-7) from transmission, if its transmission would cause the number of bytes transmitted in the current interval (specified in [IdsMTrafficLimitationTimeInterval](#page-74-0)), to exceed the maximum number of bytes, configured in [IdsMTrafficLimitationMaximumBytes](#page-74-1).c

**[SWS\_IdsM\_01092]** dThe time interval for the traffic limitation filter [IdsMTraffi](#page-74-0)[cLimitationTimeInterval](#page-74-0) shall be a multiple of the main function period [IdsM-](#page-68-0)

**[SWS\_IdsM\_01093]** dThe [IdsM](#page-7-2) shall reset the byte counter to 0 when the interval

**[SWS\_IdsM\_01094]** dIn case the number of bytes trying to be sent during a time period exceeds the maximum number of transmitted bytes [IdsMTrafficLimitationMaximumBytes](#page-74-1), The [IdsM](#page-7-2) shall trigger the internal SEv IDSM\_INTERNAL\_EVENT\_TRAFFIC\_LIMITATION\_EXCEEDED if configured.c*()*

Timestamps are optional and can be provided to the [IdsM](#page-7-2) in different ways and it shall be globally configured for all the [QSEv](#page-7-7)s. The feature enables the ability to have a

The timestamp can be provided by a **smart sensor** or it shall be fetched from a chosen

33 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*[Ids\\_00511\)](#page-14-11)*

[MainFunctionPeriod](#page-68-0).c*()*

<span id="page-32-0"></span>**7.6.4.2 Traffic Limitation**

[MainFunctionPeriod](#page-68-0).c*()*

<span id="page-32-1"></span>**7.7 Timestamp**

**timestamp origin**.

timestamp linked to a [SEv](#page-7-4).

ifies a limit in bytes and an interval in milliseconds.c*()*

[IdsMTrafficLimitationTimeInterval](#page-74-0) expires.c*()*

Please refer to [\[SWS\\_IdsM\\_91015\]](#page-23-3) for the internal security events.

current [IdsM](#page-7-2) instance.

*[\(RS\\_Ids\\_00511\)](#page-14-11)*

Manager

The origin of the timestamp can be chosen between: the one recorded by the application (custom timestamp) or an internal AUTOSAR timer from the Synchronized Time-Base Manager ([StbM](#page-7-30)). Detailed timestamp information can be found in: Specification

**[SWS\_IdsM\_01100]** dThe [IdsM](#page-7-2) shall be able to add an additional **[IDS](#page-7-3) Message Timestamp** field to the [QSEv](#page-7-7). The timestamp feature is optional and shall be acti-

**[SWS\_IdsM\_01101]** dIn case the [SEv](#page-7-4)s do not contain the optional information of a timestamp (the sensor does not include it when it reports a SEv to the IdsM), the [IdsM](#page-7-2) shall request the timestamp information from the configured source in IdsMTimes-

**[SWS\_IdsM\_01103]** dThe option **None** in IdsMTimestampOption shall disable the

**[SWS\_IdsM\_01104]** dThe option **AUTOSAR** in IdsMTimestampOption shall enable the timestamp feature and determines that the source of the timestamp is the AUTOSAR [StbM](#page-7-30) module by calling the function StbM\_GetCurrentTime.c*()* See [9.2](#page-64-1)

**[SWS\_IdsM\_01105]** dThe option **Custom** in IdsMTimestampOption shall enable the timestamp feature and determines that the source of the timestamp is provided by

**[SWS\_IdsM\_01111]** dIf the option **Custom** in IdsMTimestampOption is enabled, the [IdsM](#page-7-2) shall use the Client Server Interface [IdsM\\_CustomTimestamp](#page-60-1) with the operation [Get](#page-60-2), which the application shall implement, to request a timestamp from the [SW-C](#page-7-6) via the *Require Port CustomTimestamp*.c*()* See [9.3](#page-65-0) for the interaction of the

<span id="page-33-0"></span>**[SWS\_IdsM\_01106] Timestamps are optional** dIf the parameter IdsMTimestampOption equals **None**, the [IdsM](#page-7-2) shall not add a timestamp to a [QSEv](#page-7-7). The [IdsM](#page-7-2) shall ignore timestamps provided via the timestamp parameter of the event reporting

<span id="page-33-1"></span>**[SWS\_IdsM\_01107] Timestamps provided by the stack** dIf IdsMTimestampOption is set to "'AUTOSAR"' and the SEv is reported without a timestamp parameter, then [IdsM](#page-7-2) shall add a timestamp from the [StbM](#page-7-30) to the stored and transmitted [QSEv](#page-7-7)s.c

<span id="page-33-2"></span>**[SWS\_IdsM\_01108] Timestamp provided via event reporting interface** dIf the timestamp feature is enabled and the SEv is reported with a timestamp parameter via the services [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-3) or IdsM\_SetSecurityEventWithTimestampCountContextData, then [IdsM](#page-7-2) shall use this provided timestamp parameter for transmission or storage of the [QSEv](#page-7-7).c*[\(RS\\_Ids\\_00503\)](#page-14-13)*

34 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

for the interaction of the [IdsM](#page-7-2) with the [StbM](#page-7-30) as time stamp source.

The format of the timestamp to be added is specified in [\[4\]](#page-9-6).

vated and configured globally for all [QSEv](#page-7-7)s with IdsMTimestampOption.c*()*

of Intrusion Detection System Protocol [\[4\]](#page-9-6).

tampOption.c*()*

timestamp feature.c*()*

the application software.c*()*

interface.c*[\(RS\\_Ids\\_00502\)](#page-14-12)*

*[\(RS\\_Ids\\_00503\)](#page-14-13)*

[IdsM](#page-7-2) with the [SW-C](#page-7-6) as timestamp source.

Manager

<span id="page-34-4"></span>**[SWS\_IdsM\_01112] Timestamp not provided via event reporting interface** dIf the timestamp feature is enabled and the SEv is reported without a timestamp parameter via the services [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-3) or IdsM\_Set-SecurityEventWithTimestampCountContextData, then [IdsM](#page-7-2) shall set the *option bit for the time stamp* in protocol header to 0 before the transmission or storage of

<span id="page-34-2"></span>**[SWS\_IdsM\_01109] Timestamp provided via application software** dIf IdsMTimestampOption is set to "'Custom"', and the [SEv](#page-7-4) is reported without a timestamp parameter, then [IdsM](#page-7-2) shall request a timestamp from the application via the [Timestamp-](#page-8-4)[Provider](#page-8-4) callback and add the received timestamp to the [QSEv](#page-7-7).c*[\(RS\\_Ids\\_00503\)](#page-14-13)*

<span id="page-34-3"></span>**[SWS\_IdsM\_01110] Truncation of timestamp parameter** dIf the [SEv](#page-7-4) is reported with a timestamp parameter, then [IdsM](#page-7-2) shall truncate this value by the 2 most-significant

Please note that while the [TimestampProvider](#page-8-4) [API](#page-7-1) is specified, the integration and

Once the filter chain has processed the incoming [SEv](#page-7-4)s, the resulting events from the

Only [QSEv](#page-7-7)s are further handled by the on-board IDS. These [QSEv](#page-7-7)s can be either persisted in memory, sent to another ECU, or both depending on the configuration. The

**[SWS\_IdsM\_01200]** dThe [QSEv](#page-7-7)s shall have a defined structure independent of the sink it is being sent to. The components of a [QSEv](#page-7-7) are listed in table [Table](#page-34-5) [7.2.](#page-34-5) For further details of the [IdsM](#page-7-2) Message structure refer to the [\[4,](#page-9-6) Specification of Intrusion

Intrusion Detection System Protocol]

same sensor within an [ECU](#page-7-8).

*"Classic Platform* [IdsM](#page-7-2) *instance"* at most.

5

35 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[IdsM](#page-7-2) Protocol specific fields described in the [\[4,](#page-9-6) Specification of

Specifies the [IdsM](#page-7-2) Instance where the event originated from. This [IdsM](#page-7-2) ID corresponds to the [ECU](#page-7-8) of origin, as each [ECU](#page-7-8) contains one

Identifies the sensor instance in case there are several instances of the

bits, i.e., only keep the 62 least-significant bits for further use.c*[\(RS\\_Ids\\_00503\)](#page-14-13)*

configuration of the [TimestampProvider](#page-8-4) remains stack-vendor specific.

<span id="page-34-0"></span>**7.8 Reporting and Persistence of SEVs**

processing [filter chain](#page-7-28) are considered [QSEv](#page-7-7)s.

*Description*

destination of a [QSEv](#page-7-7) is called **data sink**.

<span id="page-34-1"></span>**7.8.1 Structure Of QSEVs**

Detection System Protocol].c*()*

<span id="page-34-5"></span>*QSEv*

ID.

ID

*component*

Protocol Version and Header.

[IdsM](#page-7-2) Instance

Sensor Instance

the [QSEv](#page-7-7).c*[\(RS\\_Ids\\_00503\)](#page-14-13)*

Manager

4

Count Represents the number of [IdsM](#page-7-2) calls which have led to the current

Timestamp Optional. Time of occurrence of a The [SEv](#page-7-4) recorded by a smart sensor

**Table 7.2: QSEv Structure**

**[SWS\_IdsM\_01201]** dThe configuration of a [SEv](#page-7-4) [IdsMEvent](#page-90-2) shall contain a list of

**[SWS\_IdsM\_01202]** dThe [IdsM](#page-7-2) shall provide the functionality for forwarding qualified

**Note:** The transmission of [QSEv](#page-7-7) to the backend (for use cases like off-board analysis) is supported by the [IdsM](#page-7-2) concept but performed by another component ([IdsR](#page-7-11)). Consult the [\[4,](#page-9-6) Specification of Intrusion Detection System Protocol] for the different

<span id="page-35-2"></span>**[SWS\_IdsM\_01203] QSEv transmission** dThe [IdsM](#page-7-2) shall be able to use the sink [IdsR](#page-7-11) for the configured events. The [IdsMSinkIdsR](#page-93-0) indicates that the corresponding [QSEv](#page-7-7) shall be sent via [PduR](#page-7-18) in a **[IDS](#page-7-3)** Message to the communication network.c*[\(RS\\_-](#page-14-14)*

[IdsM](#page-7-2) can optionally protect the authenticity of [QSEv](#page-7-7)s using cryptographic signatures generated by the CSM in conjunction with the crypto stack. It can be used to ensure authenticity as well as to prove integrity of signed messages from the [IdsM](#page-7-2) via all

36 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

communication systems until reaching the Backend or [SOC](#page-7-12) (End2End-Security).

Context Data Contains additional binary data which semantics are opaque to the

Signature Optional. Contains the signature of the [SEv](#page-7-4), calculated over the

and forwarded to the [IdsM](#page-7-2) Module.

filtering of the corresponding [SEv](#page-7-4)s.

on-board security events [QSEv](#page-7-7)s to other ECUs via the [PduR](#page-7-18) module.c*()*

message formats available for the transport of the event frame.

complete [IdsM](#page-7-2) message.

**data sinks** which are used for the resulting [QSEv](#page-7-7).c*()*

<span id="page-35-0"></span>**7.8.2 Propagation of QSEvs: IdsR Sink**

<span id="page-35-1"></span>**7.8.2.1 Authenticity of QSEvs: Signature**

Specifies the type of event. Every [SEv](#page-7-4) type is identified with a unique

Note: Filters like Event Aggregation may combine several events into a single one. For more details see the aggregation filter chapter[:7.6.3.](#page-28-0)

event. When an event is created, the counter shall be set to 1.

[IDS](#page-7-3). This is an optional field depending on the configuration and

Security Event Definition ID [SEv](#page-7-4) Definition ID

*[Ids\\_00510\)](#page-14-14)*

ID.

Manager

<span id="page-36-1"></span>**[SWS\_IdsM\_01204] Signing QSEv** dThe [IdsM](#page-7-2) shall be able to attach a cryptographic signature, with the same data format, to each [QSEv](#page-7-7). The signature feature is optional and shall be activated or deactivated globally for all [QSEv](#page-7-7)s with the presence of a configured [Csm](#page-7-31) Job referenced by the IdsMCsmJobReference.c*[\(RS\\_Ids\\_00505\)](#page-14-15)*

**[SWS\_IdsM\_01205]** dThe IdsM's Csm Job IdsMSignatureGenerateResultLength shall define the length in bytes of the signature calculated by the

The IdsM's [Csm](#page-7-31) Job IdsMCsmJobReference has two different types of signature processing: synchronous and asynchronous. This processing is configured in the Csm Job Primitive linked to the [Csm](#page-7-31) Job, and determines the internal handling of the [IdsM](#page-7-2)

**[SWS\_IdsM\_01206]** dIn order to generate a signature by a [Csm](#page-7-31) job IdsMCsmJobReference, the signature generation shall be triggered by calling the [Csm](#page-7-31) function Csm\_-

**[SWS\_IdsM\_01207]** dIf the signature is generated by a synchronous [Csm](#page-7-31) job IdsMCsmJobReference, when the function Csm\_SignatureGenerate returns, the signa-

**[SWS\_IdsM\_01208]** dIf the signature is generated by an asynchronous [Csm](#page-7-31) job IdsM-CsmJobReference, the IdsM shall be informed about the generation of the signature

Note that the callback function IdsM\_CsmNotification shall be configured in the Csm Module as a *Csm job primitive callback* for the [Csm](#page-7-31) Job configured for the [IdsM](#page-7-2).

Since the signature is used for all QSEvs, i.e. independent of their sink configurations, the signature shall be generated before the QSEv is distributed to its configured sinks.

Over which data the signature shall be computed and how the signature shall be included in the IDS Message Structure, is specified in [\[4,](#page-9-6) Specification of Intrusion

The sensors coming from a [SW-C](#page-7-6) or application have the option to transmit additional information to the [IdsM](#page-7-2). This option can be chosen individually per [SEv](#page-7-4) under the parameter [IdsMAdditionalParameterOption](#page-95-2). It is possible to choose between having no additional information, report a counter and report a counter with timestamp.

**[SWS\_IdsM\_01300]** dA [SEv](#page-7-4)s reported by a [SW-C](#page-7-6) shall define a maximum number of bytes for the transmission of the context data.[IdsMEventMaxContextDataSize](#page-96-0).c*()*

Note: a limitation for the number of bytes used between the [IdsM](#page-7-2) and the [RTE](#page-7-19) when forwarding context data of the corresponding security event, helps to avoid the waste of resources caused by the copying of data done by the [RTE](#page-7-19). With this limit, the size

37 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

by Csm via the Csm notification callback function IdsM\_CsmNotification.c*()*

crypto services. It shall be configured when the signature feature is activated.c*()*

for the signature.

SignatureGenerate.c*()*

Detection System Protocol].

<span id="page-36-0"></span>**7.8.2.2 IDS Service Interface Options**

ture shall be immediately available.c*()*

Manager

of data being copied can be tailored to the actual or similar amount of bytes that are

**[SWS\_IdsM\_01301] No additional Interface Option** dThe [SW-C](#page-7-6) Service Port Interface shall not provide additional information other than the optional [context data](#page-7-22) when the option **None** is configured in [IdsMAdditionalParameterOption](#page-95-2).c*()*

**[SWS\_IdsM\_01302] Additional Interface Option: Count** dThe [SW-C](#page-7-6) Service Port Interface shall be extended by the parameter count when the option **Count** is configured

**[SWS\_IdsM\_01303] Additional Interface Option: Count and timestamp** dThe [SW-C](#page-7-6) Service Port Interface shall be extended by the parameters count and timestamp when the option **CountTimestamp** is configured in [IdsMAdditionalParameterOption](#page-95-2).c

The [IdsM](#page-7-2) shall calculate the **total size of the data to be transmitted**, depending on the size of the underlying **"Bus-[PDU](#page-7-32) length"**, the [IDS](#page-7-3) Message will be sent in different protocol types: interface ([IF](#page-7-33)) or transport protocol ([TP](#page-7-34)). Note that the total size of the

**[SWS\_IdsM\_01400]** dThe [IdsM](#page-7-2) shall send its data via a interface [PDU](#page-7-32) ([IF](#page-7-33)-[PDU](#page-7-32)) if the complete [IDS](#page-7-3) Message with its additional [IDS](#page-7-3) *Message Signature*, if available, fits in

**[SWS\_IdsM\_01401]** dOtherwise, if the data does not fit in a single [IF](#page-7-33)-[PDU](#page-7-32) frame, it shall be send via transport protocol using [TP](#page-7-34)-[PDU](#page-7-32)s. Configured in: [IdsMTpTxPdu](#page-87-1).c*()*

The [IdsM](#page-7-2) does not receive data from the network, thus, it does not need the implementation of the reception services needed by the interface and transport protocols.

**[SWS\_IdsM\_01498]** dAfter the [IdsM](#page-7-2) has processed the [SEv](#page-7-4)s, the resulting [QSEv](#page-7-7)s which have passed the filtering and have the [IdsMSinkIdsR](#page-93-0) configured, shall be

**[SWS\_IdsM\_01499]** d[IdsM](#page-7-2) shall not call PduR\_IdsMTransmit again before [IdsM\\_-](#page-53-2)

38 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[TpTxConfirmation](#page-53-2) or [IdsM\\_TxConfirmation](#page-53-3) have been called.c*()*

data to be transmitted includes all mandatory and optional fields :

being sent.

*()*

in [IdsMAdditionalParameterOption](#page-95-2).c*()*

<span id="page-37-0"></span>**7.8.2.3 Transmission Protocols**

**–** Timestamp (optional)

**–** Context Data (optional)

• [IdsM](#page-7-2) Message Signature (optional)

a single Bus-[PDU](#page-7-32). Configured in: [IdsMIfTxPdu](#page-86-1).c*()*

transmitted using the service PduR\_IdsMTransmit.c*()*

• [IDS](#page-7-3) Message

**Services for Reception**

**Services for Transmission**

Manager

**[SWS\_IdsM\_01500]** dThe [IdsM](#page-7-2) shall receive the confirmation for the complete transmission of the IF upper layer Tx-Pdu by the [PduR](#page-7-18) Module with the service [IdsM\\_Tx-](#page-53-3)

When using the transport protocol ([TP](#page-7-34)) for transmission of a segmented PDU, the

**[SWS\_IdsM\_01501]** dThe [IdsM](#page-7-2) shall be able to transmit segmented [PDU](#page-7-32)s with the service [IdsM\\_CopyTxData](#page-47-3). The function shall be called several times, each call to this function shall transmit a segment of the Tx-[PDU](#page-7-32), until it has been completely sent.c

**[SWS\_IdsM\_01502]** dThe [IdsM](#page-7-2) shall receive the confirmation of the transmission of a segmented [PDU](#page-7-32) by the [PduR](#page-7-18) Module with the service [IdsM\\_TpTxConfirmation](#page-53-2).c*()*

<span id="page-38-2"></span>**[SWS\_IdsM\_01600]**{DRAFT} dThe [IdsM](#page-7-2) shall provide a functionality for persisting onboard [QSEv](#page-7-7)s, with their corresponding optional fields: context data and timestamp in

<span id="page-38-3"></span>**[SWS\_IdsM\_01601]**{DRAFT} dThe [IdsM](#page-7-2) shall be able to use the sink [Dem](#page-7-10) / [Sem](#page-7-9) for the configured events. The [Sem](#page-7-9) [sink](#page-8-5) indicates that the corresponding [QSEv](#page-7-7) shall be

<span id="page-38-4"></span>**[SWS\_IdsM\_01602]**{DRAFT} dThe data stored in [Dem](#page-7-10) / [Sem](#page-7-9) is the complete **[IDS](#page-7-3) Mes-**

The value of the [SEv](#page-7-4)'s "Reporting Mode" [IdsMReportingModeFilter](#page-91-2) is initially configured by the integrator during integration phase. However, it is possible to modify its value during run-time via diagnostic services. For this reason, it is useful to persist

**[SWS\_IdsM\_01700]** dThe [IdsM](#page-7-2) shall be able to persist the parameter "Reporting

39 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

stored in the [Dem](#page-7-10)'s user defined memory: [Sem](#page-7-9).c*[\(RS\\_Ids\\_00400\)](#page-14-16)*

**sage** with its mandatory and optional fields.c*[\(RS\\_Ids\\_00400\)](#page-14-16)*

[Confirmation](#page-53-3).c*()*

*()*

following sequence shall be provided:

<span id="page-38-0"></span>**7.8.3 Storage of Events: Dem / Sem Sink**

The DEM / Sem sink is not fully specified.

**–** Timestamp (optional)

**–** Signature (optional)

**–** Context Data (optional)

<span id="page-38-1"></span>**7.9 Persistence in NvM of Configuration**

the modified value once it has been changed.

Mode" of a [SEv](#page-7-4) in the NvM.c*()*

[Dem](#page-7-10) / [Sem](#page-7-9).c*[\(RS\\_Ids\\_00400\)](#page-14-16)*

• [IDS](#page-7-3) Message

Manager

**[SWS\_IdsM\_01701]** dThe write routine of the [NvM](#page-7-17) block NvM\_WriteBlock shall be triggered after the modification of a "Reporting Mode" value [IdsMReportingMode-](#page-91-2)[Filter](#page-91-2) has been successfully changed by the diagnostic services.c*()* The modification

**[SWS\_IdsM\_01702]** dIf the persistence in the [NvM](#page-7-17) block fails, the [IdsM](#page-7-2) shall roll back the [SEv](#page-7-4)'s "Reporting Mode" [IdsMReportingModeFilter](#page-91-2), to the value before the

**[SWS\_IdsM\_01703]** dThe [IdsM](#page-7-2) shall be able to read out the "Reporting Mode" [IdsM-](#page-91-2)[ReportingModeFilter](#page-91-2) persisted in the [NvM](#page-7-17) for the corresponding [SEv](#page-7-4)s handled by

**[SWS\_IdsM\_01704]** dIn case there are no [NvM](#page-7-17) values available for the "Reporting Mode" [IdsMReportingModeFilter](#page-91-2) of the [SEv](#page-7-4)s, the configured values provided in

**[SWS\_IdsM\_01705]** dThe [NvM](#page-7-17) block descriptor referenced by IdsMNvmBlockDe-

NvM\_ReadAll is activated with the [NvM](#page-7-17) option NvMSelectBlockForReadAll, and it checks if the RAM data is invalid (CRC) and restores the data from the [NvM](#page-7-17) or load

**[SWS\_IdsM\_01706]** dThe supported [NvM](#page-7-17) RAM block name shall be

**[SWS\_IdsM\_01707]** dThe supported [NvM](#page-7-17) ROM block name shall be

Notes: The NvM should be already initialize before the IdsM is initialized. The Rom block is a basic storage object that provides default data in case of an empty or dam-

**[SWS\_IdsM\_01800]** dThe diagnostic handling feature shall be optional. It shall be

The diagnostic handling feature includes: reconfiguration of [SEv](#page-7-4)s and reading of [SEv](#page-7-4)s'

**[SWS\_IdsM\_01900]** dThe "Reporting Mode" [IdsMReportingModeFilter](#page-91-2) of a [SEv](#page-7-4)

40 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

aged NV block. It should be filled in with the default values of the configuration.

activated or deactivated with the parameter [IdsMDiagnosticSupport](#page-67-2).c*()*

shall be modifiable during run-time via the diagnostic services of the [Dcm](#page-7-15).c*()*

scriptor, shall be a block processed during NvM\_ReadAll.c*()*

of a "Reporting Mode" value is described in [7.10.1.](#page-39-1)

diagnostic modification.c*()*

the configuration tool shall be used.c*()*

the [IdsM](#page-7-2) instance.c*()*

default values.

parameters.

IdsM\_NvMRamBlockData.c*()*

IdsM\_NvMRomBlockData.c*()*

<span id="page-39-0"></span>**7.10 Diagnostics for SEvs**

<span id="page-39-1"></span>**7.10.1 Reconfiguration of SEvs**

Manager

**[SWS\_IdsM\_01901]** dThe service [IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-55-2) called by the [Dcm](#page-7-15) module shall enable the [IdsM](#page-7-2) to modify the reporting mode [IdsMReport](#page-91-2)[ingModeFilter](#page-91-2) of a specific [SEv](#page-7-4). This service shall trigger the routine execution to modify the current reporting mode, and shall contain the new reporting mode value to

Note that immediately after modifying a reporting mode, the new mode will be persisted

**[SWS\_IdsM\_01902]** dIn case the reporting mode parameter in [IdsM\\_-](#page-55-2) [Dcm\\_SetReportingMode\\_Start](#page-55-2) is invalid, this [IdsM](#page-7-2) service shall return DCM\_E\_REQUESTOUTOFRANGE as its [Dcm](#page-7-15) negative response and the func-

**[SWS\_IdsM\_01903]** dIn case the *Security Event Definition Id* used for the call [IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-55-2) is invalid, this [IdsM](#page-7-2) service shall return DCM\_E\_REQUESTOUTOFRANGE as its [Dcm](#page-7-15) negative response and the function

**[SWS\_IdsM\_01904]** dIn case the request to [NvM](#page-7-17) to persist the new reporting mode fails, this [IdsM](#page-7-2) service shall return DCM\_E\_GENERALPROGRAMMINGFAILURE as

**[SWS\_IdsM\_01905]** dIn case the request to [NvM](#page-7-17) to persist the new reporting mode fails, this [IdsM](#page-7-2) service shall roll back to the previously configured reporting mode.c*()*

**[SWS\_IdsM\_02000]** dThe "Reporting Mode" [IdsMReportingModeFilter](#page-91-2) of a [SEv](#page-7-4)

In order to read out the "Reporting mode of a specific [SEv](#page-7-4) the following diagnostic

**[SWS\_IdsM\_02001]** dThe service [IdsM\\_Dcm\\_GetReportingMode\\_Start](#page-55-3) called by the [Dcm](#page-7-15) module shall trigger the [IdsM](#page-7-2)'s routine execution to request the current report-

**[SWS\_IdsM\_02002]** dThe service [IdsM\\_Dcm\\_GetReportingMode\\_RequestRe](#page-54-1)[sults](#page-54-1) called by the [Dcm](#page-7-15) module shall allow the [IdsM](#page-7-2) to provide the routine results

41 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

and reporting mode for the requested security event via a result pointer.c*()*

its Dcm negative response and the function shall return E\_NOT\_OK.c*()*

be set.c*()*

in [NvM](#page-7-17) if the feature is active [7.9.](#page-38-1)

tion shall return E\_NOT\_OK.c*()*

shall return E\_NOT\_OK.c*()*

sequence shall be followed:

ing mode of a specific [SEv](#page-7-4).c*()*

<span id="page-40-0"></span>**7.10.2 Reading of SEvs Reporting Mode**

shall be readable via the diagnostic services of the Dcm.c*()*

Manager

IDSM\_E\_PARAM\_LENGTH 0x0C

IDSM\_E\_UNINIT 0x0D

IDSM\_E\_ALREADY\_INITIALIZED 0x0E

<span id="page-41-0"></span>**7.11 Error Classification**

*Type of error Related error code Error value* API function called with an invalid event identifier. IDSM\_E\_PARAM\_INVALID 0x0A API function called with a NULL pointer parameter. IDSM\_E\_PARAM\_POINTER 0x0B

<span id="page-41-1"></span>**7.11.1 Development Errors**

API function called with an invalid data size

<span id="page-41-2"></span>**7.11.2 Runtime Errors**

<span id="page-41-3"></span>**7.11.3 Transient Faults**

<span id="page-41-4"></span>**7.11.4 Production Errors**

<span id="page-41-5"></span>**7.11.5 Extended Production Errors**

API function called before IdsM has been fully

The service IdsM\_Init is called while the module is

The [IdsM](#page-7-2) module does not define runtime errors.

The [IdsM](#page-7-2) module does not define transient errors.

The [IdsM](#page-7-2) module does not define production errors.

<span id="page-41-6"></span>**7.12 Error Detection and Notification**

7.2 "Error Handling" in [\[3,](#page-9-5) SWS\_BSWGeneral].

The [IdsM](#page-7-2) module does not define extended production errors.

For details about error detection and notification of [BSW](#page-7-5) modules refer to the chapter

42 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**[SWS\_IdsM\_02003]** d

parameter.

initialized.

c*()*

already initialized.

Manager

The [IdsM](#page-7-2) module reports the development error IDSM\_E\_PARAM\_POINTER when a NULL\_PTR is not accepted as an argument to a service or callback function. The exact

**[SWS\_IdsM\_02101]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the [IdsM](#page-7-2) module shall check the parameter [securityEventId](#page-48-2) of the function [IdsM\\_SetSecurityEvent](#page-48-1) against the configured security events, and shall report the development error IDSM\_E\_PARAM\_INVALID when an unknown event ID is provided by the service call. An unknown event is an event that has not been configured

**[SWS\_IdsM\_02102]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the [IdsM](#page-7-2) module shall check the parameter [securityEventId](#page-49-4) of the function [IdsM\\_SetSecurityEventWithContextData](#page-49-2) against the configured security events, and shall report the development error IDSM\_E\_PARAM\_INVALID when an unknown event ID is provided by the service call. An unknown event is an event that

**[SWS\_IdsM\_02103]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the [IdsM](#page-7-2) module shall check the parameters [securityEventId](#page-49-5) and [count](#page-49-6) of the function [IdsM\\_SetSecurityEventWithCount](#page-49-3). The development error IDSM\_- E\_PARAM\_INVALID shall be reported when an unknown event ID is provided by the

**[SWS\_IdsM\_02104]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the [IdsM](#page-7-2) module shall check the parameters [securityEventId](#page-50-4) and [count](#page-50-5) of the function [IdsM\\_SetSecurityEventWithCountContextData](#page-50-2). The development error IDSM\_E\_PARAM\_INVALID shall be reported when an unknown event ID is

**[SWS\_IdsM\_02105]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the [IdsM](#page-7-2) module shall check the parameters [securityEventId](#page-50-6) and [count](#page-50-7) of the function [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-3). The development error IDSM\_E\_PARAM\_INVALID shall be reported when an unknown event ID is pro-

**[SWS\_IdsM\_02106]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the [IdsM](#page-7-2) module shall check the parameters securityEventId and count of the function IdsM\_SetSecurityEventWithTimestampCountContextData. The development error IDSM\_E\_PARAM\_INVALID shall be reported when an unknown

**[SWS\_IdsM\_02107]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the IdsM module shall check the parameter [contextDataSize](#page-49-7) of the function

43 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

event ID is provided by the service call or the passed count is equal to 0.c*()*

behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_00212].

<span id="page-42-0"></span>**7.12.1 Api Parameter Checking**

has not been configured in [IdsMEvent](#page-90-2).c*()*

service call or the passed count is equal to 0.c*()*

provided by the service call or the passed count is equal to 0.c*()*

vided by the service call or the passed count is equal to 0.c*()*

in [IdsMEvent](#page-90-2).c*()*

Manager

[IdsM\\_SetSecurityEventWithContextData](#page-49-2), and shall report the development error IDSM\_E\_PARAM\_LENGTH when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results

**[SWS\_IdsM\_02108]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the IdsM module shall check the parameter [contextDataSize](#page-50-8) of the function [IdsM\\_SetSecurityEventWithCountContextData](#page-50-2), and shall report the development error IDSM\_E\_PARAM\_LENGTH when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size

**[SWS\_IdsM\_02109]** dWith development error detection [IdsMDevErrorDetect](#page-67-1) enabled, the IdsM module shall check the parameter contextDataSize of the function IdsM\_SetSecurityEventWithTimestampCountContextData, and shall report the development error IDSM\_E\_PARAM\_LENGTH when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results from the largest configured [IdsMContextDataBufferSize](#page-89-2).c*()*

44 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

from the largest configured [IdsMContextDataBufferSize](#page-89-2).c*()*

results from the largest configured [IdsMContextDataBufferSize](#page-89-2).c*()*

Notice that the [API](#page-7-1) is called with the symbolic name of the configured SEv.

Manager

<span id="page-44-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Rte\_Dcm\_Type.h Dcm\_OpStatusType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

StbM.h StbM\_VirtualLocalTimeType

45 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Std\_Types.h Std\_VersionInfoType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

Dcm Rte\_Dcm\_Type.h Dcm\_NegativeResponseCodeType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-44-4"></span>implementation specific *Type* –

*Description* Configuration data structure of IdsM module.

*Comment* –

<span id="page-44-1"></span>**8.1 Imported Types**

**[SWS\_IdsM\_91022]** d

ComStack\_Types

StbM

c*()*

<span id="page-44-2"></span>**8.2 Type Definitions**

<span id="page-44-3"></span>**8.2.1 IdsM\_ConfigType**

*Kind* Structure

*Available via* IdsM.h

*Name* IdsM\_ConfigType

**[SWS\_IdsM\_91012]** d

*Elements*

c*()*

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

<span id="page-45-0"></span>**8.2.2 IdsM\_Filters\_BlockStateType**

<span id="page-45-4"></span>*Name* IdsM\_Filters\_BlockStateType

<span id="page-45-1"></span>**8.2.3 IdsM\_Filters\_ReportingModeType**

*Name* IdsM\_Filters\_ReportingModeType

IDSM\_REPORTING\_ MODE\_OFF

IDSM\_REPORTING\_ MODE\_BRIEF

IDSM\_REPORTING\_ MODE\_DETAILED

IDSM\_REPORTING\_ MODE\_BRIEF\_ BYPASSING\_FILTERS

IDSM\_REPORTING\_ MODE\_DETAILED\_ BYPASSING\_FILTERS

IDSM\_REPORTING\_ MODE\_INVALID

*Description* Reporting modes used by the reporting mode filter

<span id="page-45-3"></span>5

46 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Available via* IdsM\_Filters\_Types.h

*Range* 0..65535 – –

*Description* Data type used for "Block State" filter values (bit masks)

**[SWS\_IdsM\_91017]** d

*Kind* Type *Derived from* uint16

**[SWS\_IdsM\_91013]** d

*Kind* Type *Derived from* uint8

*Available via* IdsM\_Types.h

<span id="page-45-2"></span>**8.2.4 IdsM\_TimestampType**

*Name* IdsM\_TimestampType

**[SWS\_IdsM\_91014]** d

*Kind* Type *Derived from* uint64

c*()*

*Range*

c*()*

Manager

4

<span id="page-46-3"></span>[const IdsM\\_ConfigType\\*](#page-44-4) configPtr

*Description* Service to initialize the module IdsM. It initializes all variables and sets the module state to

<span id="page-46-4"></span>const Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information. Parameter must not be NULL.

47 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Description* Returns version information, vendor ID and AUTOSAR module ID of the component.

*Parameters (in)* configPtr Component configuration structure

*Description* Data type for IdsM timestamps

*Available via* IdsM\_Types.h

<span id="page-46-0"></span>**8.3 Function Definitions**

<span id="page-46-1"></span>**8.3.1 IdsM\_Init**

**[SWS\_IdsM\_91001]** d

*Service Name* IdsM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

<span id="page-46-2"></span>**8.3.2 IdsM\_GetVersionInfo**

*Service Name* IdsM\_GetVersionInfo

*Syntax* void IdsM\_GetVersionInfo (

)

**[SWS\_IdsM\_91004]** d

*Service ID [hex]* 0x01

*Return value* None

*Available via* IdsM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void IdsM\_Init (

)

initialized.

c*()*

c*()*

Manager

c*()*

c*()*

<span id="page-47-0"></span>**8.3.3 IdsM\_MainFunction**

*Service Name* IdsM\_MainFunction

*Syntax* void IdsM\_MainFunction ( void )

*Description* This function is called periodically. It processes security events asynchronously which are

<span id="page-47-2"></span>queued during API function calls.

**[SWS\_IdsM\_91000]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

<span id="page-47-1"></span>**8.3.4 IdsM\_CopyTxData**

*Service Name* IdsM\_CopyTxData

)

*Syntax* BufReq\_ReturnType IdsM\_CopyTxData ( PduIdType id,

> <span id="page-47-3"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

5

48 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

**[SWS\_IdsM\_91010]** d

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Manager

4

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

failed. *Description* This function is called to request transmit data of the TP IdsM-UpperLayerTxPdu. The function

<span id="page-48-1"></span>[IdsM\\_SecurityEventIdType](#page-61-3) securityEventId

49 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Description* This API is the application interface to report security events to the IdsM.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

*Parameters (inout)* None

*Available via* IdsM\_Cbk.h

<span id="page-48-0"></span>**8.3.5 IdsM\_SetSecurityEvent**

*Service Name* IdsM\_SetSecurityEvent

*Syntax* void IdsM\_SetSecurityEvent (

*Parameters (in)* securityEventId Security Event ID

<span id="page-48-2"></span>)

**[SWS\_IdsM\_91002]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

c*()*

transmitted.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

can be called several times and each call to this function copies the next part of the data to be

to determine the size of the following CFs.

retransmit data after transmission problems.

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

Manager

<span id="page-49-0"></span>**8.3.6 IdsM\_SetSecurityEventWithContextData**

*Service Name* IdsM\_SetSecurityEventWithContextData

)

<span id="page-49-1"></span>**8.3.7 IdsM\_SetSecurityEventWithCount**

*Service Name* IdsM\_SetSecurityEventWithCount

)

*Syntax* void IdsM\_SetSecurityEventWithCount (

uint16 count

*Parameters (in)* securityEventId Security event ID

value to the IdsM.

*Syntax* void IdsM\_SetSecurityEventWithContextData (

const uint8\* contextData, uint16 contextDataSize

<span id="page-49-4"></span>securityEventId Security Event ID

contextDataSize Size of context data

*Description* This API is the application interface to report security events with context data to the IdsM.

<span id="page-49-3"></span>[IdsM\\_SecurityEventIdType](#page-61-3) securityEventId,

event.

*Description* This API is the application interface for Smart Sensors to report security events with a count

50 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-49-6"></span><span id="page-49-5"></span>count Count value which is used as the start value for the security

<span id="page-49-2"></span>[IdsM\\_SecurityEventIdType](#page-61-3) securityEventId,

contextData Pointer to optional context data. Use NULL\_PTR if no context

<span id="page-49-7"></span>data is available.

**[SWS\_IdsM\_91003]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

**[SWS\_IdsM\_91018]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Manager

<span id="page-50-0"></span>**8.3.8 IdsM\_SetSecurityEventWithCountContextData**

*Service Name* IdsM\_SetSecurityEventWithCountContextData

)

uint16 count,

*Syntax* void IdsM\_SetSecurityEventWithCountContextData (

const uint8\* contextData, uint16 contextDataSize

<span id="page-50-4"></span>securityEventId Security event ID

contextDataSize Size of context data

value and context data to the IdsM.

<span id="page-50-1"></span>**8.3.9 IdsM\_SetSecurityEventWithTimestampCount**

*Service Name* IdsM\_SetSecurityEventWithTimestampCount

)

uint16 count

*Syntax* void IdsM\_SetSecurityEventWithTimestampCount (

[IdsM\\_TimestampType](#page-45-3) timestamp,

<span id="page-50-6"></span>securityEventId Security event ID

[IdsM\\_SecurityEventIdType](#page-61-3) securityEventId,

<span id="page-50-2"></span>event.

*Description* This API is the application interface for Smart Sensors to report security events with a count

<span id="page-50-3"></span>[IdsM\\_SecurityEventIdType](#page-61-3) securityEventId,

event.

5

51 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

timestamp Timestamp used for time reference of the security event.

<span id="page-50-7"></span>count Count value which is used as the start value for the security

<span id="page-50-8"></span>data is available.

<span id="page-50-5"></span>count Count value which is used as the start value for the security

contextData Pointer to optional context data. Use NULL\_PTR if no context

**[SWS\_IdsM\_91019]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

**[SWS\_IdsM\_91020]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Manager

<span id="page-51-1"></span>4

*Description* This API is the application interface for Smart Sensors to report security events with a

timestamp and a count value to the IdsM.

<span id="page-51-0"></span>**8.3.10 IdsM\_SetSecurityEventWithTimestampCountContextData**

*Syntax* void IdsM\_SetSecurityEventWithTimestampCountContextData (

[IdsM\\_TimestampType](#page-45-3) timestamp,

securityEventId Security event ID

contextDataSize Size of context data

*Description* This API is the application interface for Smart Sensors to report security events with a timestamp, a count value and context data to the IdsM.

52 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

const uint8\* contextData, uint16 contextDataSize

[IdsM\\_SecurityEventIdType](#page-61-3) securityEventId,

event.

data is available.

timestamp Timestamp used for time reference of the security event. count Count value which is used as the start value for the security

contextData Pointer to optional context data. Use NULL\_PTR if no context

*Service Name* IdsM\_SetSecurityEventWithTimestampCountContextData

uint16 count,

)

*Available via* IdsM.h

**[SWS\_IdsM\_91021]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

Manager

<span id="page-52-0"></span>**8.3.11 IdsMContextDataModifierCallout\_Name**

*Service Name* IdsM\_ContextDataModifierCallout\_Name

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* None

<span id="page-52-1"></span>**8.4 Callback Notifications**

<span id="page-52-2"></span>**8.4.1 IdsM\_BswM\_StateChanged**

*Service Name* IdsM\_BswM\_StateChanged

)

*Syntax* void IdsM\_BswM\_StateChanged (

*Parameters (in)* state Current ECU state

**[SWS\_IdsM\_91005]** d

*Service ID [hex]* 0x0F

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void IdsM\_ContextDataModifierCallout\_Name ( uint16 securityEventId,

DataSize". @NOWIKI!

This is a list of functions provided for other modules.

uint16 contextDataSize,

const uint16\* modifiedContextData

securityEventId Security event ID

<span id="page-52-3"></span>[const IdsM \\_{EventName}\\_ContextDataType\\*](#page-61-4) contextData,

data is available.

Data is described.

contextDataSize Size of original reported context data. *Parameters (inout)* modifiedContextDataSize in: As input parameter, the maximum size of the modifiedContex

*Parameters (out)* modifiedContextData Pointer to the output buffer for the modified context data. The

*Description* @WIKI! In this callout the application can modify the original context data of a SEv. The

<span id="page-52-4"></span>[IdsM\\_Filters\\_BlockStateType](#page-45-4) state

5

53 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[const IdsM \\_{EventName}\\_ContextDataType\\*](#page-61-4) modifiedContextDataSize,

contextData Pointer to original reported context data. NULL\_PTR if no context

data shall be set by the application.

application is responsible to copy the resulting context data into the buffer "modifiedContext Data". The size of the resulting context data must be returned using pointer "modifiedContext

out: Once the function is called the actual new size of the context

application shall set the new context data in this buffer.

**[SWS\_IdsM\_91033]** d

*Parameters (in)*

*Available via*

c*()*

Manager

4

*Description* This callback function is invoked by the BswM to indicate ECU state changes.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

c*()*

*Available via* IdsM\_Cbk.h

<span id="page-53-0"></span>**8.4.2 IdsM\_TpTxConfirmation**

*Service Name* IdsM\_TpTxConfirmation

*Syntax* void IdsM\_TpTxConfirmation (

)

<span id="page-53-2"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The function is called to confirm a successful transmission of the TP IdsM-UpperLayerTxPdu or

5

54 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

to report an error that occurred during transmission.

**[SWS\_IdsM\_91011]** d

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM\_Cbk.h

<span id="page-53-1"></span>**8.4.3 IdsM\_TxConfirmation**

*Service Name* IdsM\_TxConfirmation

*Syntax* void IdsM\_TxConfirmation (

)

<span id="page-53-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

**[SWS\_IdsM\_91009]** d

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant

Manager

4

*Description* The function is called to confirm the complete transmission of the IF IdsM-UpperLayerTxPdu.

<span id="page-54-0"></span>**8.4.4 IdsM\_Dcm\_GetReportingMode\_RequestResults**

*Service Name* IdsM\_Dcm\_GetReportingMode\_RequestResults

*Parameters (in)* OpStatus The operation status

*Return value* Std\_ReturnType E\_OK: The operation is finished

IdsM\_Dcm\_GetReportingMode\_Start().

)

*Syntax* Std\_ReturnType IdsM\_Dcm\_GetReportingMode\_RequestResults ( Dcm\_OpStatusType OpStatus , uint8\* Out\_ReportingMode,

<span id="page-54-1"></span>Dcm\_NegativeResponseCodeType\* ErrorCode

*Parameters (out)* Out\_ReportingMode The reporting mode for the requested Security Event

ErrorCode Negative Response code, in case of an failure

*Description* This function is a request from DCM to the IdsM to read the routine results triggered by function

55 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

DCM\_E\_PENDING: The operation is not yet finished

set, otherwise the DCM sends NRC 0x22

E\_NOT\_OK The operation has failed. A concrete NRC shall be

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**[SWS\_IdsM\_91007]** d

*Service ID [hex]* 0x0D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* IdsM\_Cbk.h

c*()*

c*()*

*Available via* IdsM\_Cbk.h

the PDU failed.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

Manager

<span id="page-55-0"></span>**8.4.5 IdsM\_Dcm\_GetReportingMode\_Start**

*Service Name* IdsM\_Dcm\_GetReportingMode\_Start

)

*Syntax* Std\_ReturnType IdsM\_Dcm\_GetReportingMode\_Start ( uint16 In\_SecurityEventId, uint8 In\_SensorInstanceId, Dcm\_OpStatusType OpStatus,

<span id="page-55-3"></span>Dcm\_NegativeResponseCodeType\* ErrorCode

OpStatus The operation status

*Description* This function is a request from DCM to the IdsM to start the routine execution to request the current reporting mode of a specific Security Event ID.

<span id="page-55-2"></span>Dcm\_NegativeResponseCodeType\* ErrorCode

OpStatus The operation status

*Parameters (out)* ErrorCode Negative Response code, in case of an failure

*Return value* Std\_ReturnType E\_OK: The operation is finished

*Syntax* Std\_ReturnType IdsM\_Dcm\_SetReportingMode\_Start ( uint16 In\_SecurityEventId, uint8 In\_SensorInstanceId, uint8 In\_ReportingMode, Dcm\_OpStatusType OpStatus,

In\_SecurityEventId External ID of the Security Event from whom the reporting mode

set, otherwise the DCM sends NRC 0x22

In\_SecurityEventId External ID of the Security Event from whom the reporting mode

shall be altered In\_SensorInstanceId ID of the sensor instance of the security event In\_ReportingMode Reporting Mode which shall be stored

5

56 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

DCM\_E\_PENDING: The operation is not yet finished

E\_NOT\_OK: The operation has failed. A concrete NRC shall be

shall be returned In\_SensorInstanceId ID of the sensor instance of the security event

**[SWS\_IdsM\_91006]** d

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* IdsM\_Cbk.h

**[SWS\_IdsM\_91008]** d

*Service ID [hex]* 0x0E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (in)*

<span id="page-55-1"></span>**8.4.6 IdsM\_Dcm\_SetReportingMode\_Start**

*Service Name* IdsM\_Dcm\_SetReportingMode\_Start

)

*Parameters (in)*

c*()*

Manager

DCM\_E\_PENDING The operation is not yet finished

set, otherwise the DCM sends NRC 0x22

E\_NOT\_OK The operation has failed. A concrete NRC shall be

4

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

Note: This section defines all interfaces, which are required to fulfill the core function-

This section defines all interfaces, which are required to fulfill an optional functionality

57 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Description* This function is a request from DCM to the IdsM to start the routine execution to set the

*Parameters (out)* ErrorCode Negative Response code, in case of an failure

reporting mode of a specific Security Event ID.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*Return value* Std\_ReturnType E\_OK The operation is finished

*Available via* IdsM\_Cbk.h

<span id="page-56-0"></span>**8.5 Scheduled Functions**

<span id="page-56-1"></span>**8.6 Expected Interfaces**

<span id="page-56-2"></span>**8.6.1 Mandatory Interfaces**

ality of the module.

c*()*

**[SWS\_IdsM\_91023]** d

There are no mandatory interfaces.

<span id="page-56-3"></span>**8.6.2 Optional Interfaces**

of the module.

c*()*

Manager

Global Time Base) in standard format.

return of the function call).

<span id="page-57-3"></span>Depending on the configuration of the event, thus on the number and type of parameters

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS IdsM/Ids MConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption ==

ParameterOption)} == None) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

ParameterOption)} == None) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

passed to the IdsM about the event, a different operation shall be used.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall report security events to the IdsM only with the SecurityEventId

Options/IdsMEventMaxContextDataSize)} == 0)

Options/IdsMEventMaxContextDataSize)} > 0)

*Comment* This function shall report a security event with context data

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

*Type* [IdsM \\_{EventName}\\_ContextDataType](#page-61-4)

5

58 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

**[SWS\_IdsM\_91024]** d

<span id="page-57-0"></span>**8.7 Service Interfaces**

<span id="page-57-2"></span>**8.7.2 IdsM\_IdsMService**

**[SWS\_IdsM\_91027]** d

*IsService* true

*Possible Errors* –

*Parameters*

*Operation* SetSecurityEvent

*Mapped to API* [IdsM\\_SetSecurityEvent](#page-48-1)

<span id="page-57-1"></span>**8.7.1 Client-Server Interfaces**

*Name* IdsMService\_{EventName}

None

*Operation* SetSecurityEventWithContextData

*Mapped to API* [IdsM\\_SetSecurityEventWithContextData](#page-49-2)

contextData

*Direction* IN

*Possible Errors* – – –

*Comment* Interface to report security events to the IdsM.

c*()*

*API Function Header File Description*

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

Manager

4

context data buffer>

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

*Name* IdsMSmartSensorService\_{EventName}

None

IdsM. *Mapped to API* [IdsM\\_SetSecurityEventWithCount](#page-49-3)

count

*Type* uint16 *Direction* IN

*Variation* –

context data to the IdsM. *Mapped to API* [IdsM\\_SetSecurityEventWithCountContextData](#page-50-2)

*Operation* SetSecurityEventWithCountContextData

*Operation* SetSecurityEventWithCount

*Possible Errors* – – –

*Comment* Interface to report security events to the IdsM used by a smart sensor.

*Possible Errors* –

**[SWS\_IdsM\_91028]** d

*IsService* true

*Parameters*

*Possible Errors* –

<span id="page-58-0"></span>**8.7.3 IdsM\_SmartSensorService**

c*()*

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

<span id="page-58-1"></span>Depending on the configuration of the event, thus on the number and type of parameters

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS IdsM/Ids MConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption !=

ParameterOption == Count) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

*Comment* Count value which is used as the start value for the security event, must be in

passed to the IdsM about the event, a different operation shall be used.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall be used by smart sensors to report security events with a count value to the

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

Options/IdsMEventMaxContextDataSize == 0)

range of 1...65535

*Comment* This function shall be used by smart sensors to report a security event with count value and

5

59 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Manager

4

ParameterOption = Count) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

*Comment* Count value which is used as the start value for the security event, must be in

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

ParameterOption == CountTimestamp) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMService

*Comment* Timestamp used for time reference of the security event, must be in range of

*Comment* Count value which is used as the start value for the security event, must be in

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

Options/IdsMEventMaxContextDataSize > 0)

range of 1...65535

*Type* [IdsM \\_{EventName}\\_ContextDataType](#page-61-4)

context data buffer>.

*Comment* This function shall be used by smart sensors to report a security event with timestamp and

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

InterfaceOptions/IdsMEventMaxContextDataSize == 0)

0...(2ˆ62 - 1)

range of 1...65535

*Comment* This function shall be used by smart sensors to report a security event with timestamp, count

5

60 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

count

*Parameters*

*Possible Errors* –

*Possible Errors* –

*Parameters*

*Type* uint16 *Direction* IN

*Variation* – contextData

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

count value to the IdsM. *Mapped to API* [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-3)

> *Type* uint64 *Direction* IN

*Variation* –

*Variation* –

*Operation* SetSecurityEventWithTimestampCountContextData

value and context data. *Mapped to API* [IdsM\\_SetSecurityEventWithTimestampCountContextData](#page-51-1)

*Type* uint16 *Direction* IN

*Operation* SetSecurityEventWithTimestampCount

timestamp

count

Manager

4

ParameterOption == CountTimestamp) ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMService

*Comment* Timestamp used for time reference of the security event, must be in range of

*Comment* Count value which is used as the start value for the security event, must be in

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

InterfaceOptions/IdsMEventMaxContextDataSize > 0)

0...(2ˆ62 - 1)

range of 1...65535

*Type* [IdsM \\_{EventName}\\_ContextDataType](#page-61-4)

context data buffer>.

timestamp

*Parameters*

count

*Type* uint64 *Direction* IN

*Variation* –

*Variation* – contextData

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

*Comment* Interface to request custom timestamps from the application.

*Possible Errors* 0 E\_OK Operation successful

*Comment* This function shall request custom timestamps from the application.

*Variation* {ecuc(IdsM/IdsMGeneral/IdsMTimestamp/IdsMTimestampOption)} == Custom

<span id="page-60-4"></span><span id="page-60-3"></span><span id="page-60-2"></span><span id="page-60-1"></span>1 E\_NOT\_OK Operation failed

5

61 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Possible Errors* –

**[SWS\_IdsM\_91029]** d

*IsService* true

*Operation* Get

*Mapped to API* – *Variation* –

*Parameters* timestamp

<span id="page-60-0"></span>**8.7.4 IdsM\_CustomTimestamp**

*Name* IdsM\_CustomTimestamp

c*()*

*Type* uint16 *Direction* IN

Manager

4

*Comment* Timestamp requested by the IdsM from a custom time source.

*Type* uint64 *Direction* OUT

*Variation* –

<span id="page-61-4"></span>[E\\_NOT\\_OK](#page-60-4)

*Possible Errors* [E\\_OK](#page-60-3)

<span id="page-61-0"></span>**8.7.5 Implementation Data Types**

*Name* IdsM \_{EventName}\_ContextDataType

*Description* Data type for IdsM context data

*Range* 0..255 – –

*Range* 0..65535 – –

62 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Description* Data type used for local IdsM Security Event IDs

*Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

<span id="page-61-1"></span>**8.7.6 IdsM\_ContextDataType**

**[SWS\_IdsM\_91016]** d

*Kind* Type *Derived from* uint8

**[SWS\_IdsM\_91031]** d

*Kind* Type *Derived from* uint16

*Variation* –

*Available via* IdsM\_Types.h

*Available via* IdsM\_Types.h

<span id="page-61-2"></span>**8.7.7 IdsM\_SecurityEventIdType**

<span id="page-61-3"></span>*Name* IdsM\_SecurityEventIdType

c*()*

c*()*

c*()*

Manager

<span id="page-62-0"></span>**8.7.8 Ports**

**[SWS\_IdsM\_91030]** d

*Description* –

**[SWS\_IdsM\_91025]** d

*Description* –

**[SWS\_IdsM\_91026]** d

*Description* – *Variation* –

*Argument Value(s) Value* –

None)

<span id="page-62-3"></span>**8.7.8.3 Port IdsM\_CustomTimestamp**

*Name* IdsM\_CustomTimestamp

c*()*

c*()*

c*()*

<span id="page-62-1"></span>**8.7.8.1 Port IdsM\_IdsMService**

*Name* IdsMService\_{EventName}

*Argument Value(s) Value* –

None)

<span id="page-62-2"></span>**8.7.8.2 Port IdsM\_IdsMSmartSensorService**

*Name* IdsMSmartSensorService\_{EventName}

*Port Defined Type* [IdsM\\_SecurityEventIdType](#page-61-3)

*Kind* ProvidedPort *Interface* [IdsMService\\_{EventName}](#page-57-3)

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Kind* ProvidedPort *Interface* [IdsMSmartSensorService\\_{EventName}](#page-58-1)

*Kind* RequiredPort *Interface* [IdsM\\_CustomTimestamp](#page-60-1)

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

63 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS) ({ecuc(IdsM/ IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption)} =

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS) ({ecuc(IdsM/ IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption)} !=

*Port Defined Type* [IdsM\\_SecurityEventIdType](#page-61-3)

Manager

<span id="page-63-0"></span>**9 Sequence diagrams**

*sink*.

<span id="page-63-1"></span>**9.1 Proposal for DEM / Sem Sequence Diagram**

IdsM\_SetSecurityEvent()

Figure [9.1](#page-63-2) shows the sequence diagram for the interaction of the IdsM with the *Dem*

SensorModule «module»

- -

<span id="page-63-2"></span>**Figure 9.1: Dem sink for Single / Multipartition use case**

64 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

MainFunction

 
- --

CallbackReadData(EventId, BufferPtr)

Dem\_SetEventFailedWithSyncFreezeFrame(EventId)

CallbackEventSyncStorageProcessed()

«module» IdsM

Manager

AUTOSAR CP R22-11

Dem

«module» StbM

> -- -

 - 

 - 

<span id="page-64-0"></span>**9.2 Timestamp Sequence Diagrams**

IdsM\_SetSecurityEvent()

Sensor

as timestamp source for the timestamp with AUTOSAR format.

«module» IdsM

Figure [9.2](#page-64-1) shows the sequence diagram for the interaction of the IdsM with the *StbM*

Generate timestamp()

<span id="page-64-1"></span>**Figure 9.2: AUTOSAR Timestamp: The StbM is used as source for timestamp data**

65 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

IdsM\_ProcessInputEventQueue()

StbM\_GetCurrentTime()

Store SEv in input event queue()

Process all SEvs in input event queue. Provide all events with the determined timestamp.()

IdsM\_MainFunction()

Manager

AUTOSAR CP R22-11

BswDefaultTask

«SW-C» SWC

> --

 - 

 

Figure [9.3](#page-65-0) shows the sequence diagram for the interaction of the IdsM with the *SW-C*

«module» Rte

IdsM\_MainFunction()

App\_CustomTimestamd\_Get()

as timestamp source for the timestamp with custom format.

Store SEv in input event queue()

IdsMProcessInputEventQueue()

Process all SEvs in input event queue. Provide all events with the determined timestamp.()

<span id="page-65-0"></span>**Figure 9.3: Custom Timestamp: Timestamps are requested from the application**

66 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Rte\_Call\_CustomTimestamp\_Get()

«module» IdsM

Sensor

IdsM\_SetSecurityEvent()

Manager

AUTOSAR CP R22-11

BswDefaultTask

<span id="page-66-0"></span>**10 Configuration specification**

Chapter [10.2](#page-102-1) lists constraints on the configuration of the IdsM.

<span id="page-66-1"></span>**10.1 Containers and configuration parameters**

of the parameters described in chapter [7](#page-15-0) and chapter [8.](#page-44-0)

**SWS Item [ECUC\_IdsM\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

(from ECUCParameterDefinitions)

+module

AUTOSARParameterDefinition: EcucDefinitionCollection

[IdsMConfiguration](#page-77-1) 1 Configuration parameters of the module IdsM.

[IdsMGeneral](#page-67-3) 1 General configuration parameters of IdsM.

<span id="page-66-3"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

+container

**Figure 10.1: Intrusion Detection System Manager Overview**

67 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

+container

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Module Name** IdsM **Description** – **Post-Build Variant Support** false

Chapter [10.3](#page-103-0) specifies published information of the module IdsM.

tainers.

IdsM.

<span id="page-66-2"></span>**10.1.1 IdsM**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into con-

Chapter [10.1](#page-66-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

Manager

<span id="page-67-0"></span>**10.1.2 IdsMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-67-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00007] Parameter Name** IdsMInstanceId **Parent Container** [IdsMGeneral](#page-67-3)

**SWS Item [ECUC\_IdsM\_00010] Parameter Name** IdsMDiagnosticSupport

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_IdsM\_00002]**

**SWS Item [ECUC\_IdsM\_00005] Parameter Name** IdsMDevErrorDetect **Parent Container** [IdsMGeneral](#page-67-3)

**Type** EcucBooleanParamDef

**Description** General configuration parameters of IdsM.

disabled.

<span id="page-67-3"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** This parameter enables/disables the Development Error Detection and Notification.

code due to increased runtime and ROM needs.

**Link time** –

**Post-build time** –

**Description** Enables or disables the Dcm APIs which are used to read and write certain values of

<span id="page-67-2"></span>the IdsM module through the diagnostic communication manager. true: Dcm APIs are enabled false: Dcm APIs are disabled

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

68 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-67-1"></span>true: Development error detection is enabled. false: Development error detection is

Note: In general, the development error detection is recommended during pre-test phase. It is not recommended to enable the development error detection in production

**Container Name** IdsMGeneral **Parent Container** [IdsM](#page-66-3)

Manager

of a SEv, together with the SEv configuration parameters: ExternalEventId and the Ids

Note: There is only one IdsM (from the AUTOSAR Classic Platform) instance per ECU.

4 **Description** The unique identifier of the sending IdsM instance. This ID helps identifying the origin

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The period between successive calls to the IdsM main function (as float in seconds).

**Link time** –

**Post-build time** –

**Description** This parameter enables/disables the functionality of sending messages to the network

**Link time** –

**Post-build time** –

69 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

with a signature of encryption calculated by the crypto services.

**Pre-compile time** X All Variants

MSensorInstanceId.

**Tags:** atp.Status=draft

<span id="page-68-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-67-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 0.01 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [IdsMGeneral](#page-67-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00009] Parameter Name** IdsMSignatureSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IdsM\_00004] Parameter Name** IdsMMainFunctionPeriod

**Type** EcucFloatParamDef

**Type** EcucIntegerParamDef

Manager

**SWS Item [ECUC\_IdsM\_00006] Parameter Name** IdsMVersionInfoApi **Parent Container** [IdsMGeneral](#page-67-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-67-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_IdsM\_00013] Parameter Name** IdsMNvmBlockDescriptor

**Type** Reference to NvMBlockDescriptor

**Container Name Multiplicity Scope / Dependency**

[IdsMGlobalRateLimitationFilters](#page-71-1) 0..1 Global rate limitation filters for all SEvs.

**Value Configuration Class**

**Description** This parameter enables/disables the function IdsM\_GetVersionInfo() to get major, minor and patch version information of the module.

**Link time** –

<span id="page-69-0"></span>**Post-build time** –

**Description** Choose a NvM block descriptor reference, that is used to load and store the non-volatile data of IdsM module.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[IdsMSignature](#page-76-1) 0..1 If this container exists all qualified security events are signed by

[IdsMTimestamp](#page-75-1) 0..1 If this container exists a timestamp field is added to all qualified

70 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

MRomBlockData **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

the crypto service. **Tags:** atp.Status=draft

security events. **Tags:** atp.Status=draft

The supported NvM block names are: RAM: IdsM\_NvMRamBlockData ROM: IdsM\_Nv

**Tags:** atp.Status=draft

Manager

IdsMInstanceId: EcucIntegerParamDef

IdsMDevErrorDetect: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

> IdsMSignatureSupport: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMSignatureLength: EcucIntegerParamDef

IdsMCsmJobReference: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

IdsMTimestampOption: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMStbmTimeBaseReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

min = 0 max = 1023 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+reference

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

IdsMMainFunctionPeriod: EcucFloatParamDef

IdsMVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMGlobalRateLimitationFilters: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IdsMDiagnosticSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMSignature: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMNvmBlockDescriptor: EcucReferenceDef

+reference

**Figure 10.2: IdsM general configuration overview**

71 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+subContainer

IdsMTimestamp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0.01 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+parameter

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

Manager

AUTOSAR CP R22-11

AUTOSAR: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

Custom: EcucEnumerationLiteralDef

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from StbMSynchronizedTimeBase)

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1 (from Nvm)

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

72 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

limit "IdsMRateLimitationMaximumEvents". The limit is measured in number of incoming SEvs. Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs handled by the current IdsM

<span id="page-71-0"></span>**10.1.3 IdsMGlobalRateLimitationFilter**

**SWS Item [ECUC\_IdsM\_00008]**

**Parent Container** [IdsMGeneral](#page-67-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Container Name** IdsMGlobalRateLimitationFilters

**Description** Global rate limitation filters for all SEvs.

**Container Name Multiplicity Scope / Dependency**

<span id="page-71-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[IdsMFilterEventRateLimitation](#page-72-1) 0..1 For configurable time intervals of length "IdsMRateLimitation

instance.

[IdsMFilterTrafficLimitation](#page-73-3) 0..1 The traffic limitation filter forwards all the incoming SEvs until

its counter value. **Tags:** atp.Status=draft Manager

IdsMFilterEventRateLimitation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterTrafficLimitation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: IdsM global rate limitation overview**

**Description** For configurable time intervals of length "IdsMRateLimitationTimeInterval" this filter

The limit is measured in number of incoming SEvs.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

73 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

+subContainer

instance.

**Tags:** atp.Status=draft

<span id="page-72-0"></span>**10.1.4 IdsMFilterEventRateLimitation**

**SWS Item [ECUC\_IdsM\_00053] Container Name** IdsMFilterEventRateLimitation **Parent Container** [IdsMGlobalRateLimitationFilters](#page-71-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

IdsMGlobalRateLimitationFilters: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Manager

AUTOSAR CP R22-11

IdsMRateLimitationTimeInterval: EcucFloatParamDef

IdsMRateLimitationMaximumEvents: EcucIntegerParamDef

IdsMTrafficLimitationTimeInterval: EcucFloatParamDef

IdsMTrafficLimitationMaximumBytes: EcucIntegerParamDef

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

<span id="page-72-1"></span>forwards all the SEvs until reaching the limit "IdsMRateLimitationMaximumEvents".

Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs handled by the current IdsM

Note: Each possible SEv counts as a single one, regardless of its counter value.

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item [ECUC\_IdsM\_00055]**

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-73-0"></span>**10.1.5 IdsMFilterTrafficLimitation**

**SWS Item [ECUC\_IdsM\_00056] Container Name** IdsMFilterTrafficLimitation **Parent Container** [IdsMGlobalRateLimitationFilters](#page-71-1)

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00054]**

**Type** EcucFloatParamDef

**Parameter Name** IdsMRateLimitationTimeInterval **Parent Container** [IdsMFilterEventRateLimitation](#page-72-1)

**Parameter Name** IdsMRateLimitationMaximumEvents **Parent Container** [IdsMFilterEventRateLimitation](#page-72-1)

**Description** The maximum number of SEvs which are passed on by this filter in a single rate

**Link time** –

**Post-build time** –

**Description** Time interval length of the event rate limitation filter (as float in seconds).

**Link time** –

**Post-build time** –

<span id="page-73-3"></span>5

74 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-73-1"></span>Note: Shall be configured as a multiple of the IdsM main function period.

<span id="page-73-2"></span>limitation time interval. **Tags:** atp.Status=draft Manager

4 **Description** The traffic limitation filter forwards all the incoming SEvs until reaching the limit "Ids

The limit is measured in incoming amount of bytes.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The maximum number of bytes to be sent out by the IdsM in a single traffic limitation

**Link time** –

**Post-build time** –

**Description** Length of the traffic limitation time interval (as float in seconds).

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

75 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-74-0"></span>Note: Shall be configured as a multiple of the IdsM main function period.

This filter forwards SEvs only, if the accumulated sizes of all incoming SEvs in the current traffic limitation time interval up until the current SEv is smaller or equal than a configurable maximum number of bytes "IdsMTrafficLimitationMaximumBytes". The length of the traffic limitation time interval is configurable in "IdsMTrafficLimitationTime

This filter is not specific to a single SEv but it applies to all SEvs handled by the current

MTrafficLimitationMaximumBytes".

Interval".

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_IdsM\_00058]**

**Type** EcucIntegerParamDef

**Parent Container** [IdsMFilterTrafficLimitation](#page-73-3)

**Parameter Name** IdsMTrafficLimitationMaximumBytes

<span id="page-74-1"></span>time interval.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00057]**

**Type** EcucFloatParamDef

**Parameter Name** IdsMTrafficLimitationTimeInterval **Parent Container** [IdsMFilterTrafficLimitation](#page-73-3)

**Configuration Parameters**

IdsM instance. **Tags:** atp.Status=draft Manager

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-75-0"></span>**10.1.6 IdsMTimestamp**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00014]**

**Parent Container** [IdsMTimestamp](#page-75-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** IdsMStbmTimeBaseReference

AUTOSAR.

**Type** Reference to StbMSynchronizedTimeBase

**Tags:** atp.Status=draft

**Value Configuration Class**

**Range**

**Configuration Parameters**

**SWS Item [ECUC\_IdsM\_00060] Container Name** IdsMTimestamp **Parent Container** [IdsMGeneral](#page-67-3)

**SWS Item [ECUC\_IdsM\_00012] Parameter Name** IdsMTimestampOption **Parent Container** [IdsMTimestamp](#page-75-1)

**Type** EcucEnumerationParamDef

**Description** If this container exists a timestamp field is added to all qualified security events.

**Link time** –

**Post-build time** –

**Description** This parameter speciies if the origin of the timestamp is from the AUTOSAR stack or from the application (custom timestamp).

AUTOSAR –

Custom –

**Link time** –

**Post-build time** –

**Description** This parameter references the time source when the origin of the timestamp is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

76 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-75-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Manager

4

**Description** If this container exists all qualified security events are signed by the crypto service.

**Link time** –

**Post-build time** –

**Description** This parameter defines the length of the signature in bytes calculated by the crypto

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter references the Csm job that is used to generate signatures when qualified security events must be signed.

5

77 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-76-1"></span>**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00059] Container Name** IdsMSignature **Parent Container** [IdsMGeneral](#page-67-3)

**SWS Item [ECUC\_IdsM\_00011] Parameter Name** IdsMSignatureLength **Parent Container** [IdsMSignature](#page-76-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

service.

**Tags:** atp.Status=draft

**No Included Containers**

<span id="page-76-0"></span>**10.1.7 IdsMSignature**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMSignature](#page-76-1)

**Multiplicity** 1

**SWS Item [ECUC\_IdsM\_00015] Parameter Name** IdsMCsmJobReference

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

Manager

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to CsmJob

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00003] Container Name** IdsMConfiguration

**Description** Configuration parameters of the module IdsM.

**Container Name Multiplicity Scope / Dependency**

<span id="page-77-1"></span>**Tags:** atp.Status=draft

[IdsMBlockState](#page-97-2) 0..16 Configuration of an IdsM blocking state used in the IdsMState

[IdsMBufferConfiguration](#page-88-1) 1 Configuration of the event buffers and context data buffers used by IdsM.

[IdsMEvent](#page-90-2) 1..65535 Configuration of the IdsM Event unit which is reported by a

[IdsMFilterChain](#page-78-1) 0..\* A filter chain is a combination of filters that affects one or more SEvs.

5

78 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[IdsMContextDataModification](#page-98-1) 0..1 Configuration of context data modifier callouts.

Changed().

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

sensor and its parameters. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

BlockFilter to suspend the collection of security events. The active state is reported by the BswM via IdsM\_BswM\_State

A filter receives a SEv, checks condition(s) and, e.g. - forwards SEv immediately/later - drops SEv - stores SEv - modifies SEv Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM Instance) - Traffic Limitation (per IdsM Instance)

<span id="page-77-0"></span>**10.1.8 IdsMConfiguration**

**Parent Container** [IdsM](#page-66-3)

**Configuration Parameters**

**Included Containers**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

Manager

4

[IdsMPdus](#page-85-1) 0..1 Configuration of the PDU references used to send the events data.

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

**Figure 10.4: IdsM configuration overview**

<span id="page-78-1"></span>5

79 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

IdsMPdus: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMBufferConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMBlockState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 16

IdsMContextDataModification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name Multiplicity Scope / Dependency**

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

**Included Containers**

<span id="page-78-0"></span>**10.1.9 IdsMFilterChain**

**SWS Item [ECUC\_IdsM\_00016] Container Name** IdsMFilterChain **Parent Container** [IdsMConfiguration](#page-77-1)

Manager

A filter receives a SEv, checks condition(s) and, e.g. - forwards SEv immediately/later -

Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM Instance) -

4

**Pre-compile time** X All Variants

BswM is in this state filter list. **Tags:** atp.Status=draft

MContextDataSourceSelector".

time interval, no message will be sent.

filter during a single aggregation time interval are not forwarded

Instead, only the last or the first received SEv is stored in an aggregation buffer, depending on the configuration of "Ids

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered SEv is sent out and the aggregation buffer

If there was no incoming SEv until the end of the aggregation

filter drops the first "IdsMEventThresholdNumber - 1" SEvs and forwards all other incoming SEvs immediately until the end of the

**Description** A filter chain is a combination of filters that affects one or more SEvs.

drops SEv - stores SEv - modifies SEv

Traffic Limitation (per IdsM Instance)

**Link time** –

**Post-build time** –

[IdsMBlockStateFilter](#page-81-2) 0..1 This state filter drops SEvs if the current State reported by the

[IdsMEventAggregationFilter](#page-82-3) 0..1 All received events of a certain event ID that are received by this

immediately.

is cleared.

[IdsMEventThresholdFilter](#page-83-2) 0..1 During each time interval "IdsMEventThresholdTimeInterval", the

[IdsMForwardEveryNthFilter](#page-81-3) 0..1 Out of all incoming SEVs, drop all but every nth. Those will be

80 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

time interval.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

forwarded without modification.

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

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

min = 2 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

**Figure 10.5: IdsM filter chain overview**

81 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> IdsMBlockStateFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

IdsMForwardEveryNthFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +parameter

IdsMEventAggregationFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMEventThresholdFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

Manager

<span id="page-81-0"></span>**10.1.10 IdsMBlockStateFilter**

**Post-Build Variant Multiplicity** false

**Multiplicity** 1..16

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-81-1"></span>**10.1.11 IdsMForwardEveryNthFilter**

**Parent Container** [IdsMFilterChain](#page-78-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_IdsM\_00022] Container Name** IdsMForwardEveryNthFilter

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IdsM\_00021] Container Name** IdsMBlockStateFilter **Parent Container** [IdsMFilterChain](#page-78-1)

**SWS Item [ECUC\_IdsM\_00051] Parameter Name** IdsMBlockStateReference **Parent Container** [IdsMBlockStateFilter](#page-81-2)

**Type** Reference to [IdsMBlockState](#page-97-2)

<span id="page-81-2"></span>filter list.

**Tags:** atp.Status=draft

**Description** The collection of SEvs during this state will be suspended. **Tags:** atp.Status=draft

**Description** This state filter drops SEvs if the current State reported by the BswM is in this state

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Out of all incoming SEVs, drop all but every nth. Those will be forwarded without

**Link time** –

**Post-build time** –

5

82 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

<span id="page-81-3"></span>modification.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Manager

<span id="page-82-1"></span>4

appropriate n. Only 1 from n SEvs will be forwarded.

**Pre-compile time** X All Variants

**Description** For each SEv ID for which this filter is configured, this parameter assigns the

**Link time** –

**Post-build time** –

**Description** All received events of a certain event ID that are received by this filter during a single aggregation time interval are not forwarded immediately.

<span id="page-82-3"></span>Instead, only the last or the first received SEv is stored in an aggregation buffer,

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered SEv is sent out and the aggregation buffer is

If there was no incoming SEv until the end of the aggregation time interval, no message

depending on the configuration of "IdsMContextDataSourceSelector".

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-82-2"></span>5

83 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 2 .. 65535

**Scope / Dependency** scope: local

<span id="page-82-0"></span>**10.1.12 IdsMEventAggregationFilter**

**SWS Item [ECUC\_IdsM\_00024] Container Name** IdsMEventAggregationFilter

cleared.

will be sent.

**Tags:** atp.Status=draft

**Parent Container** [IdsMFilterChain](#page-78-1)

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_IdsM\_00026]**

**Parameter Name** IdsMContextDataSourceSelector **Parent Container** [IdsMEventAggregationFilter](#page-82-3)

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IdsM\_00023] Parameter Name** IdsMNthParameter **Parent Container** [IdsMForwardEveryNthFilter](#page-81-3)

**Type** EcucIntegerParamDef

Manager

4 **Description** The resulting SEv from the aggregation filter contains the context data from one of the

IDSM\_FILTERS\_CTX\_USE\_FIRST = ContextData of first received SEv is used for

IDSM\_FILTERS\_CTX\_USE\_LAST = ContextData of last received SEv is used for

–

–

Note: Shall be configured as a multiple of the IdsM main function period.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-83-2"></span>5

84 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

<span id="page-83-1"></span>**Tags:** atp.Status=draft

following two sources:

IDSM\_FILTERS\_CTX\_USE\_

IDSM\_FILTERS\_CTX\_USE\_

**Description** Length of the aggregation time interval (as float in seconds).

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

resulting QSEv.

resulting QSEv. **Tags:** atp.Status=draft

FIRST

LAST

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-83-0"></span>**10.1.13 IdsMEventThresholdFilter**

**Parent Container** [IdsMFilterChain](#page-78-1)

**SWS Item [ECUC\_IdsM\_00027] Container Name** IdsMEventThresholdFilter

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00025]**

**Type** EcucFloatParamDef

**Parameter Name** IdsMEventAggregationTimeInterval **Parent Container** [IdsMEventAggregationFilter](#page-82-3)

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

Manager

4 **Description** During each time interval "IdsMEventThresholdTimeInterval", the filter drops the first

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

85 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-84-1"></span>Note: Shall be configured as a multiple of the IdsM main function period.

immediately until the end of the time interval.

**Link time** –

**Post-build time** –

**Description** This parameter assigns the threshold 'p' for each SEv ID affected by this threshold

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Length of the threshold time interval (as float in seconds).

**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_IdsM\_00029] Parameter Name** IdsMEventThresholdNumber **Parent Container** [IdsMEventThresholdFilter](#page-83-2)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 2 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00028]**

**Type** EcucFloatParamDef

**Parameter Name** IdsMEventThresholdTimeInterval **Parent Container** [IdsMEventThresholdFilter](#page-83-2)

**Configuration Parameters**

"IdsMEventThresholdNumber - 1" SEvs and forwards all other incoming SEvs

<span id="page-84-0"></span>filter. All SEvs ' p-1' are dropped, SEvs equal or greater than 'p' are forwarded.

Manager

If the total size of the QSEv's data to be transmitted fits in a single frame of the underlying bus, the IF PDU is used.

If the total size of the QSEv's data to be transmitted is bigger than the size of a single frame of the underlying bus, the TP PDU

> IdsMIfTxPduHandleId: EcucIntegerParamDef

IdsMIfTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMTpTxPduHandleId: EcucIntegerParamDef

IdsMTpTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+destination

min = 0 max = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

<span id="page-85-0"></span>**10.1.14 IdsMPdus**

**SWS Item [ECUC\_IdsM\_00018]**

**Description** Configuration of the PDU references used to send the events data. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

IdsMIfTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMTpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**Link time** –

**Post-build time** –

[IdsMIfTxPdu](#page-86-1) 0..1 IF PDU used to transmit a QSEv via the PduR to the IdsR.

[IdsMTpTxPdu](#page-87-1) 0..1 TP PDU used to transmit a QSEv via the PduR to the IdsR.

is used.

+parameter

+reference

+reference

**Figure 10.6: IdsM Pdus overview**

86 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

+parameter

<span id="page-85-1"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Container Name** IdsMPdus **Parent Container** [IdsMConfiguration](#page-77-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMPdus: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

Manager

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

<span id="page-86-1"></span>If the total size of the QSEv's data to be transmitted fits in a single frame of the

**Pre-compile time** X All Variants

The existence of this parameter is needed by PduR.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-86-0"></span>**10.1.15 IdsMIfTxPdu**

**SWS Item [ECUC\_IdsM\_00040]**

**SWS Item [ECUC\_IdsM\_00041] Parameter Name** IdsMIfTxPduHandleId

**Parent Container** [IdsMIfTxPdu](#page-86-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 0 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**SWS Item [ECUC\_IdsM\_00042] Parameter Name** IdsMIfTxPduRef **Parent Container** [IdsMIfTxPdu](#page-86-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Description** IF PDU used to transmit a QSEv via the PduR to the IdsR.

**Tags:** atp.Status=draft

**Description** IdsM does not use this parameter, content will be ignored.

**Tags:** atp.Status=draft

**Description** Reference to the IF PDU used for transmission of the QSEvs. **Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

87 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

underlying bus, the IF PDU is used.

**Link time** –

**Post-build time** –

**Container Name** IdsMIfTxPdu **Parent Container** [IdsMPdus](#page-85-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

Manager

<span id="page-87-1"></span>If the total size of the QSEv's data to be transmitted is bigger than the size of a single

<span id="page-87-0"></span>**10.1.16 IdsMEventTpTxPdu**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IdsM\_00043] Container Name** IdsMTpTxPdu **Parent Container** [IdsMPdus](#page-85-1)

**SWS Item [ECUC\_IdsM\_00044] Parameter Name** IdsMTpTxPduHandleId

**Parent Container** [IdsMTpTxPdu](#page-87-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 0 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**SWS Item [ECUC\_IdsM\_00045] Parameter Name** IdsMTpTxPduRef **Parent Container** [IdsMTpTxPdu](#page-87-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Description** TP PDU used to transmit a QSEv via the PduR to the IdsR.

**Tags:** atp.Status=draft

**Description** IdsM does not use this parameter, content will be ignored.

**Tags:** atp.Status=draft

**Description** Reference to the TP PDU used for transmission of the QSEvs. **Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

88 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

frame of the underlying bus, the TP PDU is used.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

The existence of this parameter is needed by PduR.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Manager

Depending on the type of SEv that is processed, there can be

IdsMContextDataBufferSize: EcucIntegerParamDef

IdsMNumberOfContextDataBuffers: EcucIntegerParamDef

IdsMNumberOfEventBuffers: EcucIntegerParamDef

min = 1 max = 1500 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

significant differences in sizes of the context data.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-88-0"></span>**10.1.17 IdsMBufferConfiguration**

**Configuration Parameters**

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMBufferConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

**Included Containers**

**SWS Item [ECUC\_IdsM\_00019] Container Name** IdsMBufferConfiguration **Parent Container** [IdsMConfiguration](#page-77-1)

**Description** Configuration of the event buffers and context data buffers used by IdsM.

[IdsMContextDataBuffer](#page-89-3) 0..65535 Buffer that is reserved to store the context data of SEvs.

IdsMContextDataBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

IdsMEventBuffers: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: IdsM buffer configuration overview**

89 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-88-1"></span>**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

[IdsMEventBuffers](#page-90-4) 1 Buffers used to store the SEvs.

+subContainer

+subContainer

Manager

<span id="page-89-3"></span>Depending on the type of SEv that is processed, there can be significant differences in

**Pre-compile time** X All Variants

<span id="page-89-0"></span>**10.1.18 IdsMContextDataBuffer**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 1500 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00048]**

**Parent Container** [IdsMContextDataBuffer](#page-89-3)

**Type** EcucIntegerParamDef

**Parameter Name** IdsMNumberOfContextDataBuffers

**Configuration Parameters**

**SWS Item [ECUC\_IdsM\_00046] Container Name** IdsMContextDataBuffer **Parent Container** [IdsMBufferConfiguration](#page-88-1)

**SWS Item [ECUC\_IdsM\_00047] Parameter Name** IdsMContextDataBufferSize **Parent Container** [IdsMContextDataBuffer](#page-89-3)

**Type** EcucIntegerParamDef

**Description** Buffer that is reserved to store the context data of SEvs.

sizes of the context data. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

<span id="page-89-2"></span>**Post-build time** –

**Description** Size of the context data buffer in bytes. It is recommended to configure buffers with an appropriate size depending on the configured SEvs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-89-1"></span>BufferSize. It is recommended to configure an appropriate number of buffers

**Link time** –

**Post-build time** –

**Description** The number of buffers with the configured buffer size specified in IdsMContextData

depending on the configured SEvs.

**Link time** –

**Post-build time** –

90 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

Manager

<span id="page-90-0"></span>**10.1.19 IdsMEventBuffers**

**Configuration Parameters**

**SWS Item [ECUC\_IdsM\_00049] Container Name** IdsMEventBuffers **Parent Container** [IdsMBufferConfiguration](#page-88-1) **Description** Buffers used to store the SEvs.

**SWS Item [ECUC\_IdsM\_00050] Parameter Name** IdsMNumberOfEventBuffers

**Type** EcucIntegerParamDef

**Parent Container** [IdsMEventBuffers](#page-90-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

<span id="page-90-1"></span>**10.1.20 IdsMEvent**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00017]**

**Container Name** IdsMEvent **Parent Container** [IdsMConfiguration](#page-77-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-90-4"></span>**Tags:** atp.Status=draft

**Description** The number of event buffers used to store the SEvs.

parallel processed SEvs.

**Tags:** atp.Status=draft

filter chain that contains an aggregation filter.

**Link time** –

**Post-build time** –

**Description** Configuration of the IdsM Event unit which is reported by a sensor and its parameters.

91 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-90-2"></span>**Tags:** atp.Status=draft

<span id="page-90-3"></span>The suggested number of buffers can be calculated as follows:

**Pre-compile time** X All Variants

IdsMNumberOfBuffers = Number of Aggregation Filter Instances + Upper bound of

Number of Aggregation Filter Instances = The number of configured SEvs that use a

Upper bound of parallel processed SEvs = 10% of the number of configured SEvs.

Manager

**SWS Item [ECUC\_IdsM\_00032] Parameter Name** IdsMExternalEventId

**Type** EcucIntegerParamDef

**Description** The external security event ID which is reported to the sink. There are two different value ranges depending on the referencing module:

0xFFFF is considered an invalid ID

**Link time** –

**Post-build time** –

**Description** Consecutive number used internally as an identifier by the IdsM module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-91-2"></span>5

92 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

symbolic name value. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-91-0"></span>Standarized SEv ID is defined by the AUTOSAR specification. This ID is usually

Generic User Event ID is defined by the user. Used when a SW-C / Application

<span id="page-91-1"></span>This number is calculated internally and shall not be configured manually. This parameter is only available to publish the result of this calculation. Applications using IdsM APIs shall not rely on the value of this parameter. Instead, they shall use the

derived from the SecXT. Standard ID range: 0x0000 - 0x8000

references the SEv. Generic ID range: 0x8000 - 0xFFFE.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [IdsMEvent](#page-90-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parent Container** [IdsMEvent](#page-90-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535 **Default value** 65535 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [IdsMEvent](#page-90-2)

**SWS Item [ECUC\_IdsM\_00036] Parameter Name** IdsMReportingModeFilter

**SWS Item [ECUC\_IdsM\_00033] Parameter Name** IdsMInternalEventId

Manager

should be dropped, forwarded with context data or forwarded without context data. The

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

- dropped (OFF) - sent without context data (BRIEF) - sent with context data (DETAILED) - sent without context data, ignoring the rest of the filter chain (BRIEF\_ BYPASSING\_FILTERS) - sent with context data ignoring the rest of the filter chain

–

4 **Description** The reporting mode filter defines the level of detail of the reporting. Whether SEv

parameter determines if the SEv is either:

(DETAILED\_BYPASSING\_FILTERS)

BRIEF –

BRIEF\_BYPASSING\_FILTERS –

DETAILED –

OFF –

**Link time** –

**Post-build time** –

**Description** The instance ID of the sensor which reports security events to the IdsM.

**Link time** –

**Post-build time** –

<span id="page-92-0"></span>5

93 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-92-1"></span>If there is only one instance of a sensor, the default ID is 0.

**Pre-compile time** X All Variants

DETAILED\_BYPASSING\_

FILTERS

**Tags:** atp.Status=draft

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMEvent](#page-90-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00035] Parameter Name** IdsMSinkDem **Parent Container** [IdsMEvent](#page-90-2)

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_IdsM\_00031] Parameter Name** IdsMSensorInstanceId

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

Manager

4 **Description** The QSEv will be sent to the Dem Module into a Security Event Memory (Sem) to

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

94 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

persist it on the local ECU. **Tags:** atp.Status=draft

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IdsM\_00030] Parameter Name** IdsMFilterChainRef **Parent Container** [IdsMEvent](#page-90-2)

**Type** Reference to [IdsMFilterChain](#page-78-1)

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00034] Parameter Name** IdsMSinkIdsR **Parent Container** [IdsMEvent](#page-90-2)

**Type** EcucBooleanParamDef

**Description** The QSEv will be sent to the IDS Reporter.

**Description** Reference to a configured IdsM filter chain.

**Tags:** atp.Status=draft

<span id="page-93-0"></span>**Tags:** atp.Status=draft

**Type** EcucBooleanParamDef

Manager

**Included Containers**

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name Multiplicity Scope / Dependency**

+subContainer

+reference

+parameter

+parameter

+parameter

+subContainer

IdsMExternalEventId: EcucIntegerParamDef

IdsMSinkIdsR: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMReportingModeFilter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMServiceInterfaceOptions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChainRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65534 lowerMultiplicity = 1 upperMultiplicity = 1

+destination

[IdsMContextDataModifierOptions](#page-97-4) 0..1 Adittional configuration parameters of a SEv to be able to modify

[IdsMServiceInterfaceOptions](#page-95-3) 0..1 Adittional configuration parameters of a SEv when the sensor is

incoming context data.

a SW-C or application. **Tags:** atp.Status=draft

> IdsMSensorInstanceId: EcucIntegerParamDef

IdsMInternalEventId: EcucIntegerParamDef

IdsMEventMaxContextDataSize: EcucIntegerParamDef

OFF: EcucEnumerationLiteralDef

IdsMSinkDem: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

DETAILED: EcucEnumerationLiteralDef

DETAILED\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

> IdsMAdditionalParameterOption: EcucEnumerationParamDef defaultValue = None lowerMultiplicity = 1 upperMultiplicity = 1

None: EcucEnumerationLiteralDef

BRIEF: EcucEnumerationLiteralDef

BRIEF\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

Count: EcucEnumerationLiteralDef

CountTimestamp: EcucEnumerationLiteralDef

min = 0 max = 1500 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

+parameter

+parameter

+parameter

+literal

+parameter

+parameter

**Figure 10.8: IdsM event overview**

95 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true Manager

OFF: EcucEnumerationLiteralDef

BRIEF: EcucEnumerationLiteralDef

DETAILED: EcucEnumerationLiteralDef

BRIEF\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

DETAILED\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

+literal

**Figure 10.9: IdsM reporting mode filter overview**

**Description** Adittional configuration parameters of a SEv when the sensor is a SW-C or application.

<span id="page-95-2"></span>5

96 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-95-3"></span>**Tags:** atp.Status=draft

+literal

+literal

+literal

+literal

<span id="page-95-0"></span>**10.1.21 IdsMReportingModeFilter**

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

+parameter

<span id="page-95-1"></span>**10.1.22 IdsMServiceInterfaceOptions**

**SWS Item [ECUC\_IdsM\_00037] Container Name** IdsMServiceInterfaceOptions

**SWS Item [ECUC\_IdsM\_00039]**

**Parameter Name** IdsMAdditionalParameterOption **Parent Container** [IdsMServiceInterfaceOptions](#page-95-3)

**Parent Container** [IdsMEvent](#page-90-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMReportingModeFilter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

Manager

4 **Description** In addition to the optional context data the Service Port Interface can be extended by

> to enable timestamps. **Tags:** atp.Status=draft

Count –

CountTimestamp –

<span id="page-96-1"></span>None –

**Link time** –

**Post-build time** –

**Description** Maximum number of bytes used by the IdsM and the RTE when forwarding context data of the corresponding security event.

defined for transmission of the context data.

**Link time** –

**Post-build time** –

97 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

necessary and will be ignored. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** [None](#page-96-1) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 1500 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00038]**

**Type** EcucIntegerParamDef

**Parameter Name** IdsMEventMaxContextDataSize **Parent Container** [IdsMServiceInterfaceOptions](#page-95-3)

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

the following parameters: - None: No extensions - Count: Additionally a count can be passed. This value is used as an initialization counter for the corresponding SEv. - Count and Timestamp: Additionally to the count a timestamp can be passed.

Note: The timestamp option depends on whether IdsMTimeStampOption is configured

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-96-0"></span>**Tags:** atp.Status=draft

This parameter is only used for SW-C use cases. This is the maximum amount of bytes

In case this is a Basic Software Module SEv, the configuration of this parameter is not

Manager

<span id="page-97-0"></span>**10.1.23 IdsMContextDataModifierOptions**

**Container Name** IdsMContextDataModifierOptions

**Description** Adittional configuration parameters of a SEv to be able to modify incoming context data.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Configuration of an IdsM blocking state used in the IdsMStateBlockFilter to suspend

**Link time** –

**Post-build time** –

<span id="page-97-3"></span>5

98 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

BswM\_StateChanged(). **Tags:** atp.Status=draft

<span id="page-97-2"></span>the collection of security events. The active state is reported by the BswM via IdsM\_

**Description** Reference to event specific context data modifier callout function.

<span id="page-97-4"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_IdsM\_00061]**

**SWS Item [ECUC\_IdsM\_00063]**

**Parameter Name** IdsMContextDataModifierCalloutRef **Parent Container** [IdsMContextDataModifierOptions](#page-97-4)

**Type** Reference to [IdsMContextDataModifierCallout](#page-102-2)

**Parent Container** [IdsMEvent](#page-90-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00020] Container Name** IdsMBlockState **Parent Container** [IdsMConfiguration](#page-77-1)

**SWS Item [ECUC\_IdsM\_00052] Parameter Name** IdsMBlockStateID **Parent Container** [IdsMBlockState](#page-97-2)

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

<span id="page-97-1"></span>**10.1.24 IdsMBlockState**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

Manager

IdsMBlockStateID: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

4

**Pre-compile time** X All Variants

**Description** This value specifies the identifier of this block state.

IdsMConfiguration: EcucParamConfContainerDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

IdsMBlockStateFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IdsMBlockStateReference: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 16

<span id="page-98-0"></span>**10.1.25 IdsMContextDataModification**

**SWS Item [ECUC\_IdsM\_00064] Container Name** IdsMContextDataModification

**Description** Configuration of context data modifier callouts.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-98-1"></span>5

99 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Parent Container** [IdsMConfiguration](#page-77-1)

**Post-Build Variant Multiplicity** false

+reference

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

IdsMBlockState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 16

**Figure 10.10: IdsM block state configuration overview**

+subContainer

+destination +parameter

Manager

4

**Description** List of optional header files which contains the prototypes of the context data modifier

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-99-0"></span>**Post-build time** –

**Description** Global context data modifier callout function. This callout can be overruled by event-specific context data modifier callouts.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Global context data size modifier used in combination with global context data size

5

100 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

modifier callout function.

**Post-build time** –

**Configuration Parameters**

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_IdsM\_00071]**

**Type** EcucIntegerParamDef

**Parameter Name** IdsMGlobalContextDataSizeModifier **Parent Container** [IdsMContextDataModification](#page-98-1)

**Value Configuration Class**

**SWS Item [ECUC\_IdsM\_00070]**

**Type** EcucFunctionNameDef

**Parent Container** [IdsMContextDataModification](#page-98-1)

**Parameter Name** IdsMGlobalContextDataModifierCalloutFct

**Value Configuration Class**

**SWS Item [ECUC\_IdsM\_00072]**

**Type** EcucStringParamDef

**Parent Container** [IdsMContextDataModification](#page-98-1)

**Parameter Name** IdsMGlobalContextDataHeaderFileIncludes

callouts.

Manager

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[IdsMContextDataModifierCallout](#page-102-2) 0..65535 Configuration of event specific context data modifier callouts.

101 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** -1499 .. 1499

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

Manager

+parameter

+parameter

+parameter

+parameter

IdsMContextDataSizeModifier: EcucIntegerParamDef min = -1499 max = 1499 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

minLength = 0 lowerMultiplicity = 0 upperMultiplicity = \*

IdsMGlobalContextDataSizeModifier: EcucIntegerParamDef

IdsMGlobalContextDataHeaderFileIncludes: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

IdsMGlobalContextDataModifierCalloutFct: EcucFunctionNameDef

min = -1499 max = 1499 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

IdsMContextDataModifierCalloutFct: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMContextDataModification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +parameter

IdsMContextDataModifierCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

IdsMContextDataModifierOptions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.11: IdsM context data modification configuration overview**

102 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

IdsMContextDataModifierCalloutRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+subContainer

+reference

+subContainer

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

Manager

<span id="page-102-0"></span>**10.1.26 IdsMContextDataModifierCallout**

**Container Name** IdsMContextDataModifierCallout **Parent Container** [IdsMContextDataModification](#page-98-1)

**Description** Configuration of event specific context data modifier callouts.

<span id="page-102-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Event specific context data size modifier used in combination with event specific context data size modifier callout function.

**Link time** –

**Post-build time** –

**[SWS\_IdsM\_CONSTR\_00002]** dThis section lists configuration constraints for the [IdsM](#page-7-2) Module. Instances of the container [IdsMFilterChain](#page-78-1) always require to have

103 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Description** Event specific context data modifier callout function. If the global context data modifier

<span id="page-102-3"></span>callout is configured, it can be overruled by this event-specific callout.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_IdsM\_00065]**

**SWS Item [ECUC\_IdsM\_00067]**

**Type** EcucFunctionNameDef

**Parameter Name** IdsMContextDataModifierCalloutFct **Parent Container** [IdsMContextDataModifierCallout](#page-102-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IdsM\_00066] Parameter Name** IdsMContextDataSizeModifier **Parent Container** [IdsMContextDataModifierCallout](#page-102-2)

**Type** EcucIntegerParamDef

**Range** -1499 .. 1499

**Scope / Dependency** scope: local

<span id="page-102-1"></span>**10.2 Configuration Constraints**

**Value Configuration Class**

**Configuration Parameters**

Manager

at least one filter configured ([IdsMBlockStateFilter](#page-81-2), [IdsMForwardEveryNth-](#page-81-3)

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-9-5) SWS BSW General].

104 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[Filter](#page-81-3), [IdsMEventAggregationFilter](#page-82-3), [IdsMEventThresholdFilter](#page-83-2)).

c*()*

<span id="page-103-0"></span>**10.3 Published Information**

Manager