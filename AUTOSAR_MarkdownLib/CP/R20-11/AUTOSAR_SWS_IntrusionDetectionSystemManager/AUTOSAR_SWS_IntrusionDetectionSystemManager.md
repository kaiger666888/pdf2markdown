Detection System Manager

**Document Title** Specification of Intrusion

**Document Change History**

1 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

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

[7.1 Overview](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Module Handling](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Initialization](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Timing Related Functionality](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [7.3 Reception and Buffering of Events](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [7.3.1 Reception of Events](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.1.1 Smart Sensors](#page-18-3) . . . . . . . . . . . . . . . . . . . . . 19 [7.3.2 Security Event Definition](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [7.3.3 Buffers](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 IdsM Internal SEvs](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Qualification of SEvs](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6 Filter Chain](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.1 Blocker Filters](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.1.1 Reporting Mode Filter](#page-25-1) . . . . . . . . . . . . . . . . . 26 [7.6.1.2 Block State Filter](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [7.6.2 Sampling Filters](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.6.2.1 Forward Every Nth](#page-27-1) . . . . . . . . . . . . . . . . . . . 28

[3.1 Related Specification](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Input Documents & Related Standards and Norms](#page-9-2) . . . . . . . . . . . 10

[4.1 Assumptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to Car Domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Interfaces to Modules](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Sensor Modules](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Error Handling Modules](#page-12-0) . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Diagnostic Access](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4 Persistence of Reporting Level](#page-12-2) . . . . . . . . . . . . . . . . . 13 [5.1.5 IdsR Sink](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.6 Dem / Sem Sink](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.7 BSW Scheduler](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 File Structure](#page-12-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2.1 Code File Structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2.2 Header File Structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

Manager

[7.6.3 Aggregation Filters](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.6.3.1 Event Aggregation Filter](#page-27-3) . . . . . . . . . . . . . . . . 28 [7.6.3.2 Event Threshold Filter](#page-29-0) . . . . . . . . . . . . . . . . . 30 [7.6.4 Rate Limitation Filters](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [7.6.4.1 Event Rate Limitation](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [7.6.4.2 Traffic Limitation](#page-31-1) . . . . . . . . . . . . . . . . . . . . 32

[7.7 Timestamp](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.8 Reporting and Persistence of SEVs](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.8.1 Structure Of QSEVs](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.8.2 Propagation of QSEvs: IdsR Sink](#page-34-0) . . . . . . . . . . . . . . . 35 [7.8.2.1 Authenticity of QSEvs: Signature](#page-35-0) . . . . . . . . . . . 36 [7.8.2.2 IDS Service Interface Options](#page-35-1) . . . . . . . . . . . . . 36 [7.8.2.3 Transmission Protocols](#page-36-0) . . . . . . . . . . . . . . . . . 37 [7.8.3 Storage of Events: Dem / Sem Sink](#page-37-0) . . . . . . . . . . . . . . 38 [7.9 Persistence in NvM of Configuration](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [7.10 Diagnostics for SEvs](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.10.1 Reconfiguration of SEvs](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40 [7.10.2 Reading of SEvs Reporting Mode](#page-39-1) . . . . . . . . . . . . . . . 40 [7.11 Error Classification](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.11.1 Development Errors](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . 41 [7.11.2 Runtime Errors](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.11.3 Transient Faults](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.11.4 Production Errors](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.11.5 Extended Production Errors](#page-40-5) . . . . . . . . . . . . . . . . . . . 41 [7.12 Error Detection and Notification](#page-40-6) . . . . . . . . . . . . . . . . . . . . . . 41 [7.12.1 Api Parameter Checking](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

[8 API specification](#page-43-0) 44

4 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[8.1 Imported Types](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2 Type Definitions](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.1 IdsM\\_ConfigType](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.2 IdsM\\_Filters\\_BlockStateType](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [8.2.3 IdsM\\_Filters\\_ReportingModeType](#page-44-1) . . . . . . . . . . . . . . . 45 [8.2.4 IdsM\\_TimestampType](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . 45 [8.3 Function Definitions](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.1 IdsM\\_Init](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.2 IdsM\\_GetVersionInfo](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.3 IdsM\\_MainFunction](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.4 IdsM\\_CopyTxData](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.5 IdsM\\_SetSecurityEvent](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [8.3.6 IdsM\\_SetSecurityEventWithContextData](#page-48-1) . . . . . . . . . . . 49 [8.3.7 IdsM\\_SetSecurityEventWithCount](#page-49-0) . . . . . . . . . . . . . . . 50 [8.3.8 IdsM\\_SetSecurityEventWithCountContextData](#page-49-1) . . . . . . . . 50 [8.3.9 IdsM\\_SetSecurityEventWithTimestampCount](#page-50-0) . . . . . . . . . 51 [8.3.10 IdsM\\_SetSecurityEventWithTimestampCountContextData](#page-50-1) . . 51 [8.4 Callback Notifications](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

Manager

[8.4.1 IdsM\\_BswM\\_StateChanged](#page-51-1) . . . . . . . . . . . . . . . . . . 52 [8.4.2 IdsM\\_TpTxConfirmation](#page-52-0) . . . . . . . . . . . . . . . . . . . . . 53 [8.4.3 IdsM\\_TxConfirmation](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . 53 [8.4.4 IdsM\\_Dcm\\_GetReportingMode\\_RequestResults](#page-53-0) . . . . . . . 54 [8.4.5 IdsM\\_Dcm\\_GetReportingMode\\_Start](#page-53-1) . . . . . . . . . . . . . 54 [8.4.6 IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-54-0) . . . . . . . . . . . . . 55 [8.5 Scheduled Functions](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.6 Expected Interfaces](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.6.1 Mandatory Interfaces](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . 56 [8.6.2 Optional Interfaces](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.7 Service Interfaces](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.7.1 Client-Server Interfaces](#page-56-1) . . . . . . . . . . . . . . . . . . . . . 57 [8.7.2 IdsM\\_IdsMService](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.7.3 IdsM\\_SmartSensorService](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [8.7.4 IdsM\\_CustomTimestamp](#page-59-0) . . . . . . . . . . . . . . . . . . . . 60 [8.7.5 Implementation Data Types](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [8.7.6 IdsM\\_ContextDataType](#page-60-1) . . . . . . . . . . . . . . . . . . . . . 61 [8.7.7 IdsM\\_SecurityEventIdType](#page-60-2) . . . . . . . . . . . . . . . . . . . 61 [8.7.8 Ports](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.7.8.1 Port IdsM\\_IdsMService](#page-61-1) . . . . . . . . . . . . . . . . 62 [8.7.8.2 Port IdsM\\_IdsMSmartSensorService](#page-61-2) . . . . . . . . . 62 [8.7.8.3 Port IdsM\\_CustomTimestamp](#page-61-3) . . . . . . . . . . . . . 62

[9 Sequence diagrams](#page-63-0) 64

[10 Configuration specification](#page-65-0) 66

5 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[9.1 Proposal for DEM / Sem Sequence Diagram](#page-63-1) . . . . . . . . . . . . . . . 64 [9.2 Timestamp Sequence Diagrams](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . 64

[10.1 Containers and configuration parameters](#page-65-1) . . . . . . . . . . . . . . . . . 66 [10.1.1 IdsM](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.1.2 IdsMGeneral](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.1.3 IdsMGlobalRateLimitationFilter](#page-73-0) . . . . . . . . . . . . . . . . . 74 [10.1.4 IdsMFilterEventRateLimitation](#page-74-0) . . . . . . . . . . . . . . . . . 75 [10.1.5 IdsMFilterTrafficLimitation](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [10.1.6 IdsMConfiguration](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.1.7 IdsMFilterChain](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [10.1.8 IdsMBlockStateFilter](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [10.1.9 IdsMBlockState](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.10 IdsMForwardEveryNthFilter](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [10.1.11 IdsMEventAggregationFilter](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [10.1.12 IdsMEventThresholdFilter](#page-87-0) . . . . . . . . . . . . . . . . . . . . 88 [10.1.13 IdsMEvent](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.1.14 IdsMReportingModeFilter](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [10.1.15 IdsMPdus](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.1.16 IdsMIfTxPdu](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.1.17 IdsMEventTpTxPdu](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . 98 [10.1.18 IdsMBufferConfiguration](#page-98-0) . . . . . . . . . . . . . . . . . . . . 99

Manager

[10.1.19 IdsMContextDataBuffer](#page-99-0) . . . . . . . . . . . . . . . . . . . . . 100 [10.1.20 IdsMEventBuffers](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . 101 [10.1.21 IdsMServiceInterfaceOptions](#page-101-0) . . . . . . . . . . . . . . . . . . 102 [10.2 Configuration Constraints](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.3 Published Information](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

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

AUTOSAR CP R20-11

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

rameter [IdsMDevErrorDetect](#page-66-1) is enabled.c*()*

rameter [IdsMDiagnosticSupport](#page-67-0) is enabled.c*()*

rameter [IdsMNvmBlockDescriptor](#page-71-0) is configured.c*()*

rameter [IdsMSinkDem](#page-91-0) is enabled.c*()*

parameter [IdsMSinkIdsR](#page-91-1) is enabled.c*()*

fined below.

Manager

[\[SWS\\_IdsM\\_01601\]](#page-37-3) [\[SWS\\_IdsM\\_01602\]](#page-37-4)

[\[SWS\\_IdsM\\_01001\]](#page-23-2) [\[SWS\\_IdsM\\_01003\]](#page-24-0) [\[SWS\\_IdsM\\_01004\]](#page-24-1) [\[SWS\\_IdsM\\_01005\]](#page-24-2)

[\[SWS\\_IdsM\\_01012\]](#page-25-2) [\[SWS\\_IdsM\\_01013\]](#page-25-3)

[\[SWS\\_IdsM\\_01032\]](#page-27-5)

[\[SWS\\_IdsM\\_01043\]](#page-28-1) [\[SWS\\_IdsM\\_01044\]](#page-28-2) [\[SWS\\_IdsM\\_01045\]](#page-28-3) [\[SWS\\_IdsM\\_01046\]](#page-28-4) [\[SWS\\_IdsM\\_01047\]](#page-28-5) [\[SWS\\_IdsM\\_01048\]](#page-28-6) [\[SWS\\_IdsM\\_01049\]](#page-28-7)

[\[SWS\\_IdsM\\_01062\]](#page-29-2)

[\[SWS\\_IdsM\\_01108\]](#page-33-2) [\[SWS\\_IdsM\\_01109\]](#page-33-3) [\[SWS\\_IdsM\\_01110\]](#page-33-4) [\[SWS\\_IdsM\\_01112\]](#page-33-5)

[\[SWS\\_IdsM\\_01203\]](#page-34-1)

[\[SWS\\_IdsM\\_01081\]](#page-31-3) [\[SWS\\_IdsM\\_01091\]](#page-31-4)

[\[SWS\\_IdsM\\_01002\]](#page-24-3)

<span id="page-14-0"></span>**6 Requirements Tracing**

this document.

The following tables reference the requirements specified in the IDS requirement specification [\[1\]](#page-9-3), the Specification of Intrusion Detection System Protocol [\[4,](#page-9-6) Specification of Intrusion Detection System Protocol] and BSW General system requirement specification [\[7\]](#page-9-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by

**Requirement Description Satisfied by**

<span id="page-14-1"></span>**[RS\_IDS\_00300]** Provide configurable filter chains

<span id="page-14-4"></span>**[RS\_IDS\_00310]** Configure reporting mode per

instance

<span id="page-14-12"></span>**[RS\_IDS\_00510]** The IdsM shall allow to transmit

<span id="page-14-3"></span>**[RS\_IDS\_00610]** Configuration of qualification

filters for SEv

QSEv to the IdsR

for qualifying SEv

<span id="page-14-14"></span>**[DRAFT]** No description [\[SWS\\_IdsM\\_01600\]](#page-37-2)

<span id="page-14-2"></span>**[RS\_IDS\_00301]** Provide multiple filter chains [\[SWS\\_IdsM\\_01001\]](#page-23-2)

<span id="page-14-6"></span><span id="page-14-5"></span>**[RS\_IDS\_00320]** Support machine state filter [\[SWS\\_IdsM\\_01023\]](#page-26-1) **[RS\_IDS\_00330]** Support sampling filter [\[SWS\\_IdsM\\_01031\]](#page-27-4)

<span id="page-14-7"></span>**[RS\_IDS\_00340]** Support Aggregation filter [\[SWS\\_IdsM\\_01041\]](#page-28-0)

<span id="page-14-8"></span>**[RS\_IDS\_00350]** Support Threshold filter [\[SWS\\_IdsM\\_01061\]](#page-29-1)

<span id="page-14-11"></span><span id="page-14-10"></span>**[RS\_IDS\_00502]** Event Timestamps [\[SWS\\_IdsM\\_01106\]](#page-32-1) **[RS\_IDS\_00503]** Timestamp Sources [\[SWS\\_IdsM\\_01107\]](#page-32-2)

<span id="page-14-13"></span>**[RS\_IDS\_00505]** Authenticity of QSEvs [\[SWS\\_IdsM\\_01204\]](#page-35-2)

<span id="page-14-9"></span>**[RS\_IDS\_00511]** Limit event rate and traffic [\[SWS\\_IdsM\\_01070\]](#page-31-2)

15 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Security Event Type and IdsM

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

using the [Dcm](#page-7-15) module. [7.10.1](#page-39-0)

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

The [IdsM](#page-7-2) module is initialized via [IdsM\\_Init](#page-45-3). Except for [IdsM\\_GetVersionInfo](#page-45-4) and [IdsM\\_Init](#page-45-3), the [API](#page-7-1) functions of the [IdsM](#page-7-2) module may only be called after the

**[SWS\_IdsM\_00202]** dA call to [IdsM\\_Init](#page-45-3) initializes all internal variables and sets the

**[SWS\_IdsM\_00203]** dIf development error reporting is enabled via [IdsMDevEr](#page-66-1)[rorDetect](#page-66-1), the [IdsM](#page-7-2) module shall call Det\_ReportError with the error code [IDSM\\_E\\_PARAM\\_UNINIT](#page-40-7) when any [API](#page-7-1) other than [IdsM\\_Init](#page-45-3) or [IdsM\\_GetVer-](#page-45-4)

**[SWS\_IdsM\_00204]** dWhen [IdsM\\_Init](#page-45-3) is called in initialized state, the [IdsM](#page-7-2) module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [IDSM\\_E\\_ALREADY\\_INITIALIZED](#page-40-8) if development error reporting is

18 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

MCAL

<span id="page-17-0"></span>**7.2.1 Initialization**

module has been properly initialized.

[IdsM](#page-7-2) module to the initialized state.c*()*

[sionInfo](#page-45-4) is called in uninitialized state.c*()*

enabled (see [IdsMDevErrorDetect](#page-66-1)).c*()*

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

[SetSecurityEventWithCountContextData](#page-49-3)c*()*

**Reception of SEvs with Counter and Timestamp**

**Reception of SEvs with Counter**

To be able to handle the [security event](#page-8-1)s and their [filter](#page-7-21)s asynchronously, the

If a [sensor](#page-8-2) reports a security event via the [IdsM](#page-7-2) services [IdsM\\_SetSecuri](#page-48-2)[tyEvent](#page-48-2) or [IdsM\\_SetSecurityEventWithContextData](#page-48-3), without and with [con](#page-7-22)[text data](#page-7-22) respectively, an event buffer from the IdsM event buffer pool is used and

If context data exists, a context data buffer with the adequate size will be used. If there are currently no context buffers available, the event is processed without context data.

The service [IdsM\\_SetSecurityEvent](#page-48-2) and [IdsM\\_SetSecurityEventWithCon-](#page-48-3)

**[SWS\_IdsM\_00300]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with the service [IdsM\\_-](#page-48-2)

**[SWS\_IdsM\_00301]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with the service [IdsM\\_-](#page-48-3) [SetSecurityEventWithContextData](#page-48-3) when the optional [context data](#page-7-22) is re-

Smart sensors provide additional information to the standard sensors. The smart sensors can be a [SW-C](#page-7-6) or a [CDD](#page-7-20) which previously records a timestamp and calculates a

**[SWS\_IdsM\_00401]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a counter calculated

**[SWS\_IdsM\_00402]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a counter calculated from a smart sensor, and additionally the [SEv](#page-7-4) context data, with the service [IdsM\\_-](#page-49-3)

19 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

from a smart sensor with the service [IdsM\\_SetSecurityEventWithCount](#page-49-2)c*()*

counter for a certain [SEv](#page-7-4) Type. The services in this section are available though:

[IdsM](#page-7-2) module is triggered cyclically via the [IdsM\\_MainFunction](#page-46-2).

processed asynchronously in the [IdsM\\_MainFunction](#page-46-2) function.

[textData](#page-48-3) can be used by any sensor, independently of its source.

[SetSecurityEvent](#page-48-2) when there no [context data](#page-7-22) is reported.c*()*

• Service interfaces for the SW-Cs. (Refer to: [7.8.2.2\)](#page-35-1).

<span id="page-18-1"></span>**7.3 Reception and Buffering of Events**

Manager

**[SWS\_IdsM\_00403]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a timestamp and a counter calculated from a smart sensor with the service [IdsM\\_SetSecurityEven-](#page-50-2)

**[SWS\_IdsM\_00404]** dThe [IdsM](#page-7-2) shall be able to receive [SEv](#page-7-4)s with a timestamp, a counter calculated from a smart sensor,and additionally the [SEv](#page-7-4) context data, with the

**[SWS\_IdsM\_00405]** dFor reporting a [SEv](#page-7-4)s with a timestamp but with no previously calculated counter, the services IdsM\_SetSecurityEventWithTimestampCount-ContextData and [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-2) can be used

**[SWS\_IdsM\_00501]** dThe functions [IdsM\\_SetSecurityEventWithContext-](#page-48-3)[Data](#page-48-3), [IdsM\\_SetSecurityEventWithCountContextData](#page-49-3) and IdsM\_SetSecurityEventWithTimestampCountContextData shall support a maximum length

**Note:** To avoid overloading of the network, a maximum of 1500 bytes for the context

There might be cases in which this limit is insufficient to transmit all the sensor's information, in that case it shall be evaluated that there are enough resources to avoid

**[SWS\_IdsM\_00502]** dThe functions calling [IdsM\\_SetSecurityEventWithCon](#page-48-3)[textData](#page-48-3), [IdsM\\_SetSecurityEventWithCountContextData](#page-49-3) and IdsM\_Set-SecurityEventWithTimestampCountContextData shall provide the context data pointer to a byte array where the context data is available.c*()* **Note:** The [IdsM](#page-7-2)

A Security Event or Security Event Instance [SEv](#page-7-4) defines the atomic unit, reported by a [sensor](#page-8-2), that can be handled by the [IdsM](#page-7-2) module. The [IdsM](#page-7-2) receives the notification of a sensor from [BSW](#page-7-5) or [CDD](#page-7-20) modules, or from [SW-C](#page-7-6)s via the [RTE](#page-7-19). The [IdsM](#page-7-2) module uses the EventId to manage the status of the [SEv](#page-7-4) of a system and performs the required actions for individual results, e.g., filtering, storing, reporting via the network. A Security Event Definition represents the type of event to be reported. The definition, found in the [SecXT](#page-7-23), includes a global unique identifier and the short-name of the

**[SWS\_IdsM\_00600]** dThe [IdsM](#page-7-2) module shall represent each [SEv](#page-7-4) instance by an [IdsMExternalEventId](#page-89-0), a [IdsMSensorInstanceId](#page-91-2), a [IdsMInternalEventId](#page-89-1), and the related EventName. These combination of parameters shall be unique per

20 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

IdsM instance represented by the ECU configuration.c*()*

shall not rely on knowledge of the internal structure of the optional context data.

data is recommended, especially when transmitting on CAN Bus.

service IdsM\_SetSecurityEventWithTimestampCountContextDatac*()*

[tWithTimestampCount](#page-50-2)c*()*

with the counter value equals 1.c*()*

of 1500 bytes for the context data.c*()*

flooding of the communication channels.

<span id="page-19-0"></span>**7.3.2 Security Event Definition**

reporting module.

**Context Data Details**

Manager

**[SWS\_IdsM\_00601]** dEach SEv shall have an [IdsMInternalEventId](#page-89-1). This parameter shall not be configured manually. The IdsM shall calculate the value of this parameter internally and shall publish the value in the parameter. This [ID](#page-7-24) is used for internal

**[SWS\_IdsM\_00602]** dSensors using the [IdsM](#page-7-2) API to report [SEv](#page-7-4)s shall not rely on the value of the parameter [IdsMInternalEventId](#page-89-1). Instead, they shall use the symbolic

**[SWS\_IdsM\_00603]** dEach [SEv](#page-7-4) shall have an external event ID [IdsMExter](#page-89-0)[nalEventId](#page-89-0), which is a global and unique ID per [Security Event Type](#page-8-3) repre-

**[SWS\_IdsM\_00604]** dA [IdsMExternalEventId](#page-89-0) with value 0xFFFF shall be consid-

All sensors use the symbolic name of their corresponding [IdsMEvent](#page-88-1) Container as identifier to report their [SEv](#page-7-4)s. When generating the dynamic code, the symbolic names are replaced by numbers (the calculated number is published as internal event ID). The generated symbolic name represents the tuple of an external event id and a sensor

**[SWS\_IdsM\_00605]** dEach [SEv](#page-7-4) shall have a sensor instance ID [IdsMSensorIn](#page-91-2)[stanceId](#page-91-2). This is the representation of the module number, in case there are many

**[SWS\_IdsM\_00606]** dThe combination of external event ID [IdsMExternalEventId](#page-89-0) and sensor instance ID [IdsMSensorInstanceId](#page-91-2) shall make the [SEv](#page-7-4)s uniquely identifiable within the configuration. This parameter tuple is represented by the *Symbolic*

**[SWS\_IdsM\_00607]** dSensors using the [IdsM](#page-7-2) services shall report a [SEv](#page-7-4) using the

The [IdsM](#page-7-2) is designed to handle the case where more than one [SEv](#page-7-4) shares the same [IdsMExternalEventId](#page-89-0) as long as the reporting modules have unique sensor in-

**[SWS\_IdsM\_00608]** dEach [SEv](#page-7-4) shall have a [IdsMSensorInstanceId](#page-91-2) configured. In case there are several instances of the same sensor reporting [SEv](#page-7-4)s with the same *Event Definition ID* in a ECU, the reporting entity shall be uniquely identified through the configuration parameter [IdsMSensorInstanceId](#page-91-2). In case there is only one instance of the module in the configuration, the value of the instance ID shall be, by default, set

21 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

symbolic constant (SymbolicNameValue) of the [IdsMEvent](#page-88-1) Container .c*()*

constant (SymbolicNameValue) of the corresponding [SEv](#page-7-4).c*()*

instance id. This ID is used for internal handling of the [SEv](#page-7-4)s.

instances of the same module reporting to the IdsM.c*()*

*Name Value* of the [IdsMEvent](#page-88-1) Container.c*()*

sented by the [ECU](#page-7-8) configuration, and it is defined in the [SecXT](#page-7-23).c*()*

handling of the [SEv](#page-7-4)s.c*()*

ered invalid.c*()*

stance Id.

to 0.c*()*

Manager

**[SWS\_IdsM\_00701]** dThe [IdsM](#page-7-2) shall have a configurable number of event buffers [IdsMNumberOfEventBuffers](#page-101-1), depending on the amount of configured IdsMEvents

*Number of Event Buffers = Number of Event Aggregation Filter instances + Upper*

**[SWS\_IdsM\_00702]** dUpon reception of a [SEv](#page-7-4), the [IdsM](#page-7-2) shall store the event in an [Event Buffer](#page-7-25) until it can be further processed. Event buffers shall be handled and

**[SWS\_IdsM\_00703]** dIn case no [Event Buffer](#page-7-25) is found. The [IdsM](#page-7-2) internal [SEv](#page-7-4) **'No Event Buffer Available'** shall be triggered, in case it has been configured.c*()* See IDSM\_INTERNAL\_EVENT\_NO\_EVENT\_BUFFER\_AVAILABLE

**[SWS\_IdsM\_00704]** dThe [IdsM](#page-7-2) shall have a configurable number of context data buffers [IdsMNumberOfContextDataBuffers](#page-100-1) with different configurable sizes [IdsMContextDataBufferSize](#page-100-2) in order to satisfy different sensor use cases.c*()*

**Rationale:** There can be significant differences in the size of the context data depending on the type of event being processed. These sizes have to be configured suitably

**[SWS\_IdsM\_00705]** dUpon reception of a [SEv](#page-7-4) with context data, the [IdsM](#page-7-2) shall store the context data in an [Context Data Buffer](#page-7-26) with the most adequate size available. A configured *Context Data Buffer Pool* shall be searched in order to find a buffer with the same size as the reported context data, or find the next larger buffer. These buffers shall be handled and filtered asynchronously in the [IdsM\\_MainFunction](#page-46-2) service.c*()*

**[SWS\_IdsM\_00706]** dOnce an appropriate [Context Data Buffer](#page-7-26) has been found,

**[SWS\_IdsM\_00707]** dIn case there is no appropriate [Context Data Buffer](#page-7-26) of the same size or larger than the context data, the event shall be processed as an event without context data. Thus no context data buffer shall be linked to the processed SEv.c

**[SWS\_IdsM\_00708]** dIn case no appropriate [Context Data Buffer](#page-7-26) is found. The [IdsM](#page-7-2) internal [SEv](#page-7-4) **'No Context Data Buffer Available'** shall be triggered, in case it has been configured.c*()* See

**[SWS\_IdsM\_00709]** dUpon reception of a [SEv](#page-7-4) with no context data, the IdsM shall not use any [Context Data Buffer](#page-7-26). Thus no context data buffer will be linked to the

22 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

it shall be linked to the corresponding Event Buffer for further processing.c*()*

IDSM\_INTERNAL\_EVENT\_NO\_CONTEXT\_DATA\_BUFFER\_AVAILABLE

A recommended number of buffers can be calculated as follows:

filtered asynchronously in the [IdsM\\_MainFunction](#page-46-2) service.c*()*

<span id="page-21-0"></span>**7.3.3 Buffers**

that are to be handled.c*()*

in [\[SWS\\_IdsM\\_91015\]](#page-22-1).

in [\[SWS\\_IdsM\\_91015\]](#page-22-1).

processed [SEv](#page-7-4).c*()*

*()*

*bound of parallel processed events*

to utilize the memory resources effectively.

Manager

Event Data Buffer Filled

A SEv cannot be handled because there are no more event buffers available to process the event.

The context data of an incoming event cannot be stored because there are no more context data buffers available.

The current traffic exceeds a configured traffic limitation. 48

Optional Context Data Buffer Linked

Context Data Buffer Pool

Size Status

Unused Unused In Use Unused Unused

<span id="page-22-2"></span>**Figure 7.4: Use of Event Buffers and Context Data Buffers**

Figure [7.4](#page-22-2) shows how event buffers and context buffers are used when security events are set via the IdsM [API](#page-7-1) as this chapter explains. Upon reception of a [SEv](#page-7-4), the event is stored in a buffer from the event buffer pool and its corresponding context data is stored in a buffered of the most adequate size from the context data buffer pool. These two buffers are linked and processed together asynchronously in the [IdsM\\_-](#page-46-2)

**[SWS\_IdsM\_00801]** dThe security events reported by [IdsM](#page-7-2) module are listed in

**[SWS\_IdsM\_00802]** dIn case the [IdsM](#page-7-2) Internal Events are configured, the [IdsM](#page-7-2) shall provide own buffers for each one of these [SEv](#page-7-4)s. These are dedicated buffers, inde-

Note: Having dedicated buffers allows the [IdsM](#page-7-2) to inform the sink about malfunctioning

23 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

pendent from the common [Event Buffer](#page-7-25)s used for normal [SEv](#page-7-4)s.c*()*

*Name Description ID*

The module [IdsM](#page-7-2) itself can also be used as a [Security Event](#page-8-1) sensor.

Event Buffer Pool

[MainFunction](#page-46-2) service.

[\[SWS\\_IdsM\\_91015\]](#page-22-1).c*()*

BUFFER\_AVAILABLE

DATA\_BUFFER\_AVAILABLE

LIMITATION\_EXCEEDED

c*()*

<span id="page-22-0"></span>**7.4 IdsM Internal SEvs**

IDSM\_INTERNAL\_EVENT\_NO\_EVENT\_

IDSM\_INTERNAL\_EVENT\_TRAFFIC\_

even if the [IdsM](#page-7-2) is overloaded.

IDSM\_INTERNAL\_EVENT\_NO\_CONTEXT\_

<span id="page-22-1"></span>**[SWS\_IdsM\_91015] Security events for IDSM** d

Manager

46

47

AUTOSAR CP R20-11

Collection of events to be processed asynchronously

**[SWS\_IdsM\_00803]** d[IdsM](#page-7-2) internal [SEv](#page-7-4)s shall not be filtered by [IdsM](#page-7-2) instance spe-

**[SWS\_IdsM\_00804]** d[IdsM](#page-7-2) internal [SEv](#page-7-4)s can be filtered by [IdsM](#page-7-2) SEvID specific fil-

Raw [Security Event](#page-8-1)s can be generated at a very high rate by the [BSW](#page-7-5). However, only a subset of these events might be of interest to the [OEM](#page-7-27). By preprocessing the raw SEv and dropping all events that do not match the filtering criteria, resource needs on

**[SWS\_IdsM\_00901]** dThe [IdsM](#page-7-2) shall store the [SEv](#page-7-4)s in the [Event Buffer](#page-7-25)s and process them asynchronously in the [IdsM\\_MainFunction](#page-46-2) service in order to identify

**[SWS\_IdsM\_00902]** dThe qualification of reported security events shall take place by evaluating the processed [SEv](#page-7-4) against a configurable sequence of filters, known as the

**[SWS\_IdsM\_00903]** dA [SEv](#page-7-4) shall contain the information of the [filter chain](#page-7-28) that

• Several events can be assigned to a filter chain. All assigned events share the same settings of a filter. However, each assigned event has its own variable part

**[SWS\_IdsM\_00904]** dEach filter shall reject a processed [SEv](#page-7-4) in case the filter criteria

**[SWS\_IdsM\_00905]** dOtherwise, if a filter does not drop a [SEv](#page-7-4), the filter shall forward

**[SWS\_IdsM\_00906]** dA filter shall be able to modify the [SEv](#page-7-4)s counter according to

<span id="page-23-2"></span>**[SWS\_IdsM\_01001] Filter chain selection** dWhen a [SEv](#page-7-4) is reported, the [IdsM](#page-7-2) shall

24 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

apply the filter chain that is mapped to it.c*[\(RS\\_IDS\\_00300,](#page-14-1) [RS\\_IDS\\_00301\)](#page-14-2)*

• A [SEv](#page-7-4) is able to have no filter chain associated to it.

the currently processed [SEv](#page-7-4) to the next filter in the chain.c*()*

their algorithm, if they are of type sampling or aggregation.c*()*

Filter chains are configured using the [SecXT](#page-7-23) model.

cific filters.c*()* See [7.5](#page-25-4) for filter categories.

the [ECU](#page-7-8)s and the network can be reduced.

ters.c*()* See [7.5](#page-25-4) for filter categories.

<span id="page-23-0"></span>**7.5 Qualification of SEvs**

is used to qualify it into a [QSEv](#page-7-7).c*()*

for the filter (e.g., counter).

are not met by dropping it.c*()*

<span id="page-23-1"></span>**7.6 Filter Chain**

them as [QSEv](#page-7-7)s.c*()*

[filter chain](#page-7-28).c*()*

Notes:

Manager

<span id="page-24-3"></span>**[SWS\_IdsM\_01002] Filter chain evaluation** d[IdsM](#page-7-2) shall evaluate the filter chain after

<span id="page-24-0"></span>**[SWS\_IdsM\_01003] Possible Filters** dEach filter chain may consist of the following

Note: Each filter can be activated by aggregating the respective Filter object at the

<span id="page-24-1"></span>**[SWS\_IdsM\_01004] Filter chain order** d[IdsM](#page-7-2) shall evaluate all activated filter in the order BlockState Filter, Forward-Every-nth Filter, Event Aggregation Filter, Event

<span id="page-24-2"></span>**[SWS\_IdsM\_01005] Dropping of SEvs** dIf the evaluation of one filter leads to dropping

After successful evaluation of the configured filter chain, the security event is defined

• **Instance Specific Filters**: filter globally all [SEv](#page-7-4)s that belong to a [IdsM](#page-7-2) Instance:

• **SEvID Specific Filters**: filter individually each SEv they are related to: *Reporting*

25 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Mode*, *Block State*, *Forward Every Nth*, *Aggregation* and *Threshold*

the [SEv](#page-7-4), [IdsM](#page-7-2) shall not evaluate any additional filter.c*[\(RS\\_IDS\\_00300\)](#page-14-1)*

Figure [7.5](#page-25-4) shows the filter classification and their processing order.

*Event Rate Limitation* and *Traffic Limitation*.

The filters that compose a filter chain are categorized in the following groups:

evaluating the reporting mode.c*[\(RS\\_IDS\\_00610\)](#page-14-3)*

SecurityFilterChain object in the model.

filters:

• BlockState Filter

• Forward Every nth Filter

• Event Aggregation Filter

• Event Threshold Filter

• Event Rate Limitation

Threshold Filter.c*[\(RS\\_IDS\\_00300\)](#page-14-1)*

• Traffic Limitation

c*[\(RS\\_IDS\\_00300\)](#page-14-1)*

as qualified ([QSEv](#page-7-7)).

• Blockers

• Sampling

• Aggregation

• Rate Limitation

Manager

…

Reporting Mode Block State Forward Every *n*-th Event Aggregation Event Threshold

Event Rate Limitation Traffic Limitation to sink

<span id="page-25-4"></span>**Figure 7.5: Filter categories and processing order**

The blocker filters drop processed [SEv](#page-7-4)s that do not match the filter criteria. These are

The reporting mode filter enables the possibility to decide the detail of information of a SEv that is forwarded, bypass the filter chain or turn off the processing of certain [SEv](#page-7-4).

**[SWS\_IdsM\_01010]** dThe [IdsM](#page-7-2) shall provide a **reporting mode** filter for each instance

**[SWS\_IdsM\_01011]** dThe reporting mode filter shall not part of a filter chain. It shall

<span id="page-25-2"></span>**[SWS\_IdsM\_01012] Reporting Mode** d[IdsM](#page-7-2) shall determine the default reporting mode of each reported [SEv](#page-7-4) from the [IdsMReportingModeFilter](#page-90-0).c*[\(RS\\_IDS\\_-](#page-14-4)*

<span id="page-25-3"></span>**[SWS\_IdsM\_01013] Reporting Mode Options** d[IdsM](#page-7-2) shall handle a reported [SEv](#page-7-4)

26 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

depending on its reporting mode according to Table [Table](#page-26-2) [7.1.](#page-26-2)c*[\(RS\\_IDS\\_00310\)](#page-14-4)*

of SEv ID. This Filter is mandatory for each configured [SEv](#page-7-4).c*()*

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

<span id="page-25-0"></span>**7.6.1 Blocker Filters**

*[00310\)](#page-14-4)*

Sem

filters specific to an instance of a [SEv](#page-7-4).

be directly linked to the respective [SEv](#page-7-4).c*()*

<span id="page-25-1"></span>**7.6.1.1 Reporting Mode Filter**

Manager

AUTOSAR CP R20-11

Event ID specific

instance specific

[IdsM](#page-7-2) shall shall discard the context data from further

processing, transmission, and storage.

transmission or persisting of the [QSEv](#page-7-7).

[IdsM](#page-7-2) shall keep the context data for potential

data without further applying of any filter chain.

[IdsM](#page-7-2) shall report or persist the [SEv](#page-7-4) with context data (if provided by the sensor) without further applying of

<span id="page-26-2"></span>*Reporting Mode Level Related Behavior*

DE-

TAILED\_BYPASSING\_FILTERS

*Features*: **Timestamp and Signature.**

[IdsM](#page-7-2) shall drop the [SEv](#page-7-4).c*[\(RS\\_IDS\\_00320\)](#page-14-5)*

chain, the filter forwards the [QSEv](#page-7-7) to the sink.c*()*

<span id="page-26-0"></span>**7.6.1.2 Block State Filter**

[StateFilter](#page-81-1).c*()*

OFF [IdsM](#page-7-2) shall discard the [SEv](#page-7-4) without further processing. BRIEF If the [SEv](#page-7-4) has been reported including context data,

DETAILED If the [SEv](#page-7-4) has been reported including context data,

BRIEF\_BYPASSING\_FILTERS [IdsM](#page-7-2) shall report or persist the [SEv](#page-7-4) without context

any filter chain.

**Table 7.1: Reporting Mode Filter Values**

Table [Table](#page-26-2) [7.1](#page-26-2) lists the possible values for the reporting mode filter [IdsMReport](#page-90-0)[ingModeFilter](#page-90-0). Depending on the literal chosen for the SEv the event will be filtered differently, and the context data will be dropped or passed to the next filter in the chain.

Note that the structure of the "Event Frame" is described in the Specification of Intrusion Detection System Protocol [\[4\]](#page-9-6). The reporting mode is independent of the *Configuration*

**[SWS\_IdsM\_01020]** dThe [IdsM](#page-7-2) shall provide a **block state** filter. See [IdsMBlock-](#page-81-1)

**[SWS\_IdsM\_01021]** dThe **block state** filter shall represent a list of states in which the

**[SWS\_IdsM\_01022]** dThe [IdsM](#page-7-2) shall be inform, by the [BswM](#page-7-14) module, about the current state with the callback service [IdsM\\_BswM\\_StateChanged](#page-51-2). This information shall be used when a block state filter is processed in the main function asynchronously.c*()*

<span id="page-26-1"></span>**[SWS\_IdsM\_01023] Block State Filter** dIf [IdsM](#page-7-2) evaluates the Block State Filter and the current block state equals one of the states referenced by [IdsMBlockState](#page-83-1), then

**[SWS\_IdsM\_01024]** dThe **block state** filter shall forward the [SEv](#page-7-4) to the next filter in the chain if the current state is not part of the list. In case this is the last filter in the

27 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

collection of the [SEv](#page-7-4)s shall be blocked (the [SEv](#page-7-4)s shall be dropped).c*()*

Manager

Note: The possible States that can be contained in the filter are described in [IdsM-](#page-83-1)[BlockState](#page-83-1). The [BswM](#page-7-14) reports the current [IdsM](#page-7-2) state with the service [IdsM\\_-](#page-51-2) [BswM\\_StateChanged](#page-51-2) using the symbolic name of the [IdsM](#page-7-2) Block State Identifier

The [BswM](#page-7-14) has knowledge of the [IdsM](#page-7-2) States available in the configuration by having a

The sampling filters forward only certain events out of all incoming security events.

<span id="page-27-4"></span>**[SWS\_IdsM\_01031] Sampling Filter** dIf [IdsM](#page-7-2) evaluates the sampling filter for a [SEv](#page-7-4), [IdsM](#page-7-2) shall drop all the [SEv](#page-7-4)s but every *nth*, where n is defined in [IdsMNthParam](#page-84-2)[eter](#page-84-2). Forwarding of [SEv](#page-7-4)s starts with the first received SEv. Then every *nth* SEv is

An implementation will typically maintain one counter that will be incremented when an [SEv](#page-7-4) of given type is evaluated by the sampling filter. If the counter equals n the [SEv](#page-7-4) is

<span id="page-27-5"></span>**[SWS\_IdsM\_01032] Sampling Filter Initialization** d[IdsM](#page-7-2) shall initialize the sampling filter for a [SEv](#page-7-4) so that the first received [SEv](#page-7-4) is forwarded.c*[\(RS\\_IDS\\_00330\)](#page-14-6)* Example: [IdsMNthParameter](#page-84-2) is set to 3 for a certain event type, then [SEv](#page-7-4)s 1, 4, 7, ... will be

**[SWS\_IdsM\_01033]** dThe forwarding of the [SEv](#page-7-4)s by the **Forward Every Nth filter** shall be done without modification of SEv data.c*()* e.g. Counter remains with the origi-

All [SEv](#page-7-4) of a given type occurring within a configured time interval are aggregated into one [SEv](#page-7-4) with an additional counter information attached that indicates how often the

28 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**[SWS\_IdsM\_01030]** dThe [IdsM](#page-7-2) shall provide **Forward Every Nth** filter.c*()*

forwarded by the [IdsM](#page-7-2) (1 describing the first [SEv](#page-7-4) reported after reset).

**[SWS\_IdsM\_01040]** dThe [IdsM](#page-7-2) shall provide an **aggregation** filter.c*()*

[IdsMBlockStateID](#page-84-1).

<span id="page-27-0"></span>**7.6.2 Sampling Filters**

<span id="page-27-1"></span>**7.6.2.1 Forward Every Nth**

forwarded.c*[\(RS\\_IDS\\_00330\)](#page-14-6)*

<span id="page-27-2"></span>**7.6.3 Aggregation Filters**

event occurred in the time interval.

<span id="page-27-3"></span>**7.6.3.1 Event Aggregation Filter**

nal value.

not dropped and the counter is reset to 0.

[ECUC](#page-7-29) Reference to [IdsMBlockState](#page-83-1).

These are filters specific to an instance of a SEv.

Manager

<span id="page-28-0"></span>**[SWS\_IdsM\_01041] Configuration of Event Aggregation Filter** dThe parameter [IdsMEventAggregationTimeInterval](#page-86-0) shall represent the duration of the interval

**[SWS\_IdsM\_01042]** dThe **aggregation** filter shall forward a [SEv](#page-7-4) with the sum of the [SEv](#page-7-4)'s counters processed in an interval. Considering the configuration for a specific

[tionTimeInterval](#page-86-0), the filter shall count the number of events of the same ID j

<span id="page-28-1"></span>**[SWS\_IdsM\_01043] No Event Forwarding During Interval** dThe aggregation filter shall not forward (i.e., to the next filter) any incoming [SEv](#page-7-4) during the aggregation inter-

At the end of each aggregation interval, the aggregation filter shall implement the fol-

<span id="page-28-2"></span>**[SWS\_IdsM\_01044] End of Interval: No Event** dIf no [SEv](#page-7-4) of the same event type has been received by the aggregation filter in the past aggregation interval, no action shall

<span id="page-28-3"></span>**[SWS\_IdsM\_01045] End of Interval: One or More Events** dIf one or more [SEv](#page-7-4) of the same event type have been received by the aggregation filter in the past aggregation interval, a [SEv](#page-7-4) shall be forwarded to the next filter in the chain.c*[\(RS\\_IDS\\_00340\)](#page-14-7)*

<span id="page-28-4"></span>**[SWS\_IdsM\_01046] End of Interval: Count** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain, the count parameter of the [SEv](#page-7-4) shall equal the sum of all count parameters of all [SEv](#page-7-4)s of given event type processed by the aggregation filter in the

<span id="page-28-5"></span>**[SWS\_IdsM\_01047] End of Interval: First Context Data** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain and if [IdsMContextDataSourceSelector](#page-86-1) equals IDSM\_FILTERS\_CTX\_USE\_FIRST, then the context data shall equal the first context data of an [SEv](#page-7-4) of given type that has been received at the aggregation filter in the past

<span id="page-28-6"></span>**[SWS\_IdsM\_01048] End of Interval: Last Context Data** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain and if [IdsMContextDataSourceSelector](#page-86-1) equals IDSM\_FILTERS\_CTX\_USE\_LAST, then the context data shall equal the last context data of an [SEv](#page-7-4) of given type that has been received at the aggregation filter in the past

<span id="page-28-7"></span>**[SWS\_IdsM\_01049] End of Interval: Timestamp** dIf the [SEv](#page-7-4) is forwarded to the next filter in the filter chain, the timestamp shall be taken from the same [SEv](#page-7-4) from which the context data comes from (configured in [IdsMContextDataSourceSelector](#page-86-1) ).c

**[SWS\_IdsM\_01050]** dThe time interval for each aggregation filter [IdsMEventAggre](#page-86-0)[gationTimeInterval](#page-86-0) shall be a multiple of the main function period [IdsMMain-](#page-68-0)

29 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

during which [SEv](#page-7-4)s of the given type shall be aggregated.c*[\(RS\\_IDS\\_00340\)](#page-14-7)*

[SEv](#page-7-4), of the aggregation filter's time interval with value l<sup>j</sup>

received during a single aggregation time interval ljc*()*

lowing logic for each [Security Event Type](#page-8-3):

val.c*[\(RS\\_IDS\\_00340\)](#page-14-7)*

be taken.c*[\(RS\\_IDS\\_00340\)](#page-14-7)*

past time interval.c*[\(RS\\_IDS\\_00340\)](#page-14-7)*

time interval.c*[\(RS\\_IDS\\_00340\)](#page-14-7)*

time interval.c*[\(RS\\_IDS\\_00340\)](#page-14-7)*

*[\(RS\\_IDS\\_00340\)](#page-14-7)*

[FunctionPeriod](#page-68-0).c*()*

Manager

AUTOSAR CP R20-11

for [IdsMEventAggrega-](#page-86-0)

**[SWS\_IdsM\_01051]** dThe counting of the time interval for the aggregation filter [IdsMEventAggregationTimeInterval](#page-86-0) shall start with the first call of the main

Figure [7.6](#page-29-3) shows an example of the behavior of the aggregation filter for EventId23,

OnEventAggregationTimer() OnEventAggregationTimer() OnEventAggregationTimer()

num\_timer\_calls 0 1 2 3

Tmin

**Figure 7.6: Example of aggregation filter**

<span id="page-29-1"></span>**[SWS\_IdsM\_01061] Event Dropping Below Threshold** dThe threshold filter shall drop an [SEv](#page-7-4) of given type if the sum of count parameters of all [SEv](#page-7-4)s of given type that were processed by the event threshold filter in the current threshold interval is smaller than the configured parameter [IdsMEventThresholdNumber](#page-87-1).c*[\(RS\\_IDS\\_00350\)](#page-14-8)*

<span id="page-29-2"></span>**[SWS\_IdsM\_01062] Event Forwarding Above Threshold** dThe threshold filter shall forward an [SEv](#page-7-4) of given type if the sum of count parameters of all [SEv](#page-7-4)s of given type that were processed by the event threshold filter in the current threshold interval is equal to or greater than the configured parameter [IdsMEventThresholdNumber](#page-87-1).c

30 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

num\_timer\_calls 1 2 3

num\_timer\_calls 1 2 3

Event({event\_id=23, count=1, context\_data ={0x42}})

Event({event\_id=23, count=1, context\_data={0x11}})

l <sup>23</sup> = 3

<span id="page-29-3"></span>t23

**[SWS\_IdsM\_01060]** dThe [IdsM](#page-7-2) shall provide a **threshold** filter.c*()*

function.c*()*

Incoming Events:

with *use last* context data source:

0

0

: Minimal interval (in units of �me)

<span id="page-29-0"></span>**7.6.3.2 Event Threshold Filter**

: Aggrega�on interval length of the event with the ID j (in mul�ples of ) : Aggrega�on interval length of the event with the ID j (in units of �me)

Event ID 23:

Outgoing Events:

*[\(RS\\_IDS\\_00350\)](#page-14-8)*

Tmin l j tj

Event({event\_id=23, count=1, context\_data ={0x47}})

Tmin

Manager

AUTOSAR CP R20-11

EndOfAggregationIntervalReached(23)

forward({event\_id=23, count=3, context\_data ={0x42}})

t

Considering the configuration for a specific SEv, of the threshold filter l<sup>j</sup>

the end of the interval l<sup>j</sup>

interval expires.c*()*

[tionPeriod](#page-68-0).c*()*

tion.c*()*

.

with time interval equals 2 and threshold number equals 3:

: Thresholding interval length of the event with the ID (in mul�ples of T )

sinks. These are filters specific to an [IdsM](#page-7-2) Instance.

thresholding interval 1 for event ID 47

Event({event\_id=47, count=1, context\_data ={0x11}})

Event({event\_id=47, count=1, context\_data ={0x23}})

Incoming Events:

p47 = 3 l <sup>47</sup> = 3

Outgoing Events:

Counter Resets:

pj l j

: Threshold for event ID

<span id="page-30-0"></span>**7.6.4 Rate Limitation Filters**

*j*

[IdsMEventThresholdTimeInterval](#page-88-2), and a threshold number p for [IdsMEvent-](#page-87-1)[ThresholdNumber](#page-87-1), the filter shall count the incoming [SEv](#page-7-4)s with the same ID j received during a single aggregation time interval l<sup>j</sup> and drops the first p − 1 events. All further incoming [SEv](#page-7-4)s (equal or greater than p) shall be immediately forwarded until

**[SWS\_IdsM\_01063]** dThe counter of the events shall reset every time the threshold

**[SWS\_IdsM\_01064]** dThe configured time interval for each threshold filter [IdsMEventThresholdTimeInterval](#page-88-2) shall be a multiple of the [IdsMMainFunc-](#page-68-0)

**[SWS\_IdsM\_01065]** dThe counting of the time interval for the threshold filter [IdsMEventThresholdTimeInterval](#page-88-2) shall start with the first call of the main func-

Figure [7.7](#page-30-1) shows an example of the behavior of the aggregation filter for EventId47,

Event({event\_id=47, count=1, context\_data ={0x42}})

0 1 2 3 4

0 1 2 3 4

**Figure 7.7: Example of threshold filter**

The rate limitation filters establish a maximum number of forwarded events in order to keep resources and avoid flooding of the system or network when reporting to the

31 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-30-1"></span>*j* min

Event({event\_id=47, count=1, context\_data ={0x33}})

Event({event\_id=47, count=1, context\_data ={0x55}})

OnThresholdTimer() OnThresholdTimer()

thresholding interval 2 for event ID 47

Manager

for

AUTOSAR CP R20-11

num\_timer\_calls

num\_timer\_calls

Event({event\_id=47, count=1, context\_data ={0xAA}})

forward(…) forward(…)

<span id="page-31-2"></span>**[SWS\_IdsM\_01070] Rate and Traffic Limitation** dBefore sending a [QSEv](#page-7-7) to the [IdsR](#page-7-11), [IdsM](#page-7-2) shall apply rate and traffic limitation that can lead to dropping the [QSEv](#page-7-7) from

**[SWS\_IdsM\_01080]** dThe [IdsM](#page-7-2) shall provide a **rate limitation** filter. This filter speci-

<span id="page-31-3"></span>**[SWS\_IdsM\_01081] Rate Limitation** d[IdsM](#page-7-2) shall drop an [QSEv](#page-7-7) from transmission, if its transmission would cause the number of [QSEv](#page-7-7)s transmitted in the current interval ( specified in [IdsMRateLimitationTimeInterval](#page-76-1)), to exceed the maximum number of transmission, configured in [IdsMRateLimitationMaximumEvents](#page-75-0).c*[\(RS\\_-](#page-14-9)*

**[SWS\_IdsM\_01082]** dThe time interval for the event rate limitation filter [IdsMRate-](#page-76-1)[LimitationTimeInterval](#page-76-1) shall be a multiple of the main function period [IdsM-](#page-68-0)

Note: This filter is not specific to a single SEv but it applies to all events handled by the

**[SWS\_IdsM\_01090]** dThe [IdsM](#page-7-2) shall provide a **traffic limitation** filter. This filter spec-

<span id="page-31-4"></span>**[SWS\_IdsM\_01091] Traffic Limitation** d[IdsM](#page-7-2) shall drop an [QSEv](#page-7-7) from transmission, if its transmission would cause the number of bytes transmitted in the current interval (specified in [IdsMTrafficLimitationTimeInterval](#page-77-0)), to exceed the maximum number of bytes, configured in [IdsMTrafficLimitationMaximumBytes](#page-77-1).c

**[SWS\_IdsM\_01092]** dThe time interval for the traffic limitation filter [IdsMTraffi](#page-77-0)[cLimitationTimeInterval](#page-77-0) shall be a multiple of the main function period [IdsM-](#page-68-0)

**[SWS\_IdsM\_01093]** dThe [IdsM](#page-7-2) shall reset the byte counter to 0 when the interval

**[SWS\_IdsM\_01094]** dIn case the number of bytes trying to be sent during a time period exceeds the maximum number of transmitted bytes [IdsMTrafficLimitationMaximumBytes](#page-77-1), The [IdsM](#page-7-2) shall trigger the internal SEv IDSM\_INTERNAL\_EVENT\_TRAFFIC\_LIMITATION\_EXCEEDED if configured.c*()*

32 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

fies a limit in number of [SEv](#page-7-4)s and an interval in milliseconds.c*()*

transmission to the [IdsR](#page-7-11).c*[\(RS\\_IDS\\_00511\)](#page-14-9)*

<span id="page-31-0"></span>**7.6.4.1 Event Rate Limitation**

[MainFunctionPeriod](#page-68-0).c*()*

<span id="page-31-1"></span>**7.6.4.2 Traffic Limitation**

[MainFunctionPeriod](#page-68-0).c*()*

ifies a limit in bytes and an interval in milliseconds.c*()*

[IdsMTrafficLimitationTimeInterval](#page-77-0) expires.c*()*

Please refer to [\[SWS\\_IdsM\\_91015\]](#page-22-1) for the internal security events.

current [IdsM](#page-7-2) instance.

*[\(RS\\_IDS\\_00511\)](#page-14-9)*

*[IDS\\_00511\)](#page-14-9)*

Manager

Timestamps are optional and can be provided to the [IdsM](#page-7-2) in different ways and it shall be globally configured for all the [QSEv](#page-7-7)s. The feature enables the ability to have a

The timestamp can be provided by a **smart sensor** or it shall be fetched from a chosen

The origin of the timestamp can be chosen between: the one recorded by the application (custom timestamp) or an internal AUTOSAR timer from the Synchronized Time-Base Manager ([StbM](#page-7-30)). Detailed timestamp information can be found in: Specification

**[SWS\_IdsM\_01100]** dThe [IdsM](#page-7-2) shall be able to add an additional **[IDS](#page-7-3) Message Timestamp** field to the [QSEv](#page-7-7). The timestamp feature is optional and shall be acti-

**[SWS\_IdsM\_01101]** dIn case the [SEv](#page-7-4)s do not contain the optional information of a timestamp (the sensor does not include it when it reports a SEv to the IdsM), the [IdsM](#page-7-2) shall request the timestamp information from the configured source in [IdsMTimes-](#page-69-0)

**[SWS\_IdsM\_01103]** dThe option **None** in [IdsMTimestampOption](#page-69-0) shall disable the

**[SWS\_IdsM\_01104]** dThe option **AUTOSAR** in [IdsMTimestampOption](#page-69-0) shall enable the timestamp feature and determines that the source of the timestamp is the AUTOSAR [StbM](#page-7-30) module by calling the function StbM\_GetCurrentTime.c*()* See [9.2](#page-63-3)

**[SWS\_IdsM\_01105]** dThe option **Custom** in [IdsMTimestampOption](#page-69-0) shall enable the timestamp feature and determines that the source of the timestamp is provided by

**[SWS\_IdsM\_01111]** dIf the option **Custom** in [IdsMTimestampOption](#page-69-0) is enabled, the [IdsM](#page-7-2) shall use the Client Server Interface [IdsM\\_CustomTimestamp](#page-59-1) with the operation [Get](#page-60-3), which the application shall implement, to request a timestamp from the [SW-C](#page-7-6) via the *Require Port CustomTimestamp*.c*()* See [9.3](#page-64-0) for the interaction of the

<span id="page-32-1"></span>**[SWS\_IdsM\_01106] Timestamps are optional** dIf the parameter [IdsMTimestam](#page-69-0)[pOption](#page-69-0) is equals **None**, the [IdsM](#page-7-2) shall not add a timestamp to a [QSEv](#page-7-7). The [IdsM](#page-7-2) shall ignore timestamps provided via the timestamp parameter of the event reporting

<span id="page-32-2"></span>**[SWS\_IdsM\_01107] Timestamps provided by the stack** dIf [IdsMTimestampOp](#page-69-0)[tion](#page-69-0) is set to "'AUTOSAR"' and the SEv is reported without a timestamp parameter,

33 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

for the interaction of the [IdsM](#page-7-2) with the [StbM](#page-7-30) as time stamp source.

The format of the timestamp to be added is specified in [\[4\]](#page-9-6).

vated and configured globally for all [QSEv](#page-7-7)s with [IdsMTimestampOption](#page-69-0).c*()*

<span id="page-32-0"></span>**7.7 Timestamp**

**timestamp origin**.

[tampOption](#page-69-0).c*()*

timestamp feature.c*()*

the application software.c*()*

interface.c*[\(RS\\_IDS\\_00502\)](#page-14-10)*

[IdsM](#page-7-2) with the [SW-C](#page-7-6) as timestamp source.

timestamp linked to a [SEv](#page-7-4).

of Intrusion Detection System Protocol [\[4\]](#page-9-6).

Manager

then [IdsM](#page-7-2) shall add a timestamp from the [StbM](#page-7-30) to the stored and transmitted [QSEv](#page-7-7)s.c

<span id="page-33-2"></span>**[SWS\_IdsM\_01108] Timestamp provided via event reporting interface** dIf the timestamp feature is enabled and the SEv is reported with a timestamp parameter via the services [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-2) or IdsM\_SetSecurityEventWithTimestampCountContextData, then [IdsM](#page-7-2) shall use this provided timestamp parameter for transmission or storage of the [QSEv](#page-7-7).c*[\(RS\\_IDS\\_00503\)](#page-14-11)*

<span id="page-33-5"></span>**[SWS\_IdsM\_01112] Timestamp not provided via event reporting interface** dIf the timestamp feature is enabled and the SEv is reported without a timestamp parameter via the services [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-2) or IdsM\_Set-SecurityEventWithTimestampCountContextData, then [IdsM](#page-7-2) shall set the *option bit for the time stamp* in protocol header to 0 before the transmission or storage of

<span id="page-33-3"></span>**[SWS\_IdsM\_01109] Timestamp provided via application software** dIf [IdsMTimes](#page-69-0)[tampOption](#page-69-0) is set to "'Custom"', and the [SEv](#page-7-4) is reported without a timestamp parameter, then [IdsM](#page-7-2) shall request a timestamp from the application via the [Timestamp-](#page-8-4)[Provider](#page-8-4) callback and add the received timestamp to the [QSEv](#page-7-7).c*[\(RS\\_IDS\\_00503\)](#page-14-11)*

<span id="page-33-4"></span>**[SWS\_IdsM\_01110] Truncation of timestamp parameter** dIf the [SEv](#page-7-4) is reported with a timestamp parameter, then [IdsM](#page-7-2) shall truncate this value by the 2 most-significant

Please note that while the [TimestampProvider](#page-8-4) [API](#page-7-1) is specified, the integration and

Once the filter chain has processed the incoming [SEv](#page-7-4)s, the resulting events from the

Only [QSEv](#page-7-7)s are further handled by the on-board IDS. These [QSEv](#page-7-7)s can be either persisted in memory, sent to another ECU, or both depending on the configuration. The

**[SWS\_IdsM\_01200]** dThe [QSEv](#page-7-7)s shall have a defined structure independent of the sink it is being sent to. The components of a [QSEv](#page-7-7) are listed in table [Table](#page-34-2) [7.2.](#page-34-2) For further details of the [IdsM](#page-7-2) Message structure refer to the [\[4,](#page-9-6) Specification of Intrusion

34 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

bits, i.e., only keep the 62 least-significant bits for further use.c*[\(RS\\_IDS\\_00503\)](#page-14-11)*

configuration of the [TimestampProvider](#page-8-4) remains stack-vendor specific.

<span id="page-33-0"></span>**7.8 Reporting and Persistence of SEVs**

processing [filter chain](#page-7-28) are considered [QSEv](#page-7-7)s.

destination of a [QSEv](#page-7-7) is called **data sink**.

<span id="page-33-1"></span>**7.8.1 Structure Of QSEVs**

Detection System Protocol].c*()*

*[\(RS\\_IDS\\_00503\)](#page-14-11)*

the [QSEv](#page-7-7).c*[\(RS\\_IDS\\_00503\)](#page-14-11)*

Manager

[IdsM](#page-7-2) Protocol specific fields described in the [\[4,](#page-9-6) Specification of

Specifies the [IdsM](#page-7-2) Instance where the event originated from. This [IdsM](#page-7-2) ID corresponds to the [ECU](#page-7-8) of origin, as each [ECU](#page-7-8) contains one

Identifies the sensor instance in case there are several instances of the

Specifies the type of event. Every [SEv](#page-7-4) type is identified with a unique

Note: Filters like Event Aggregation may combine several events into a single one. For more details see the aggregation filter chapter[:7.6.3.](#page-27-2)

event. When an event is created, the counter shall be set to 1.

[IDS](#page-7-3). This is an optional field depending on the configuration and

<span id="page-34-2"></span>*QSEv*

ID.

ID

*component*

Protocol Version and Header.

[IdsM](#page-7-2) Instance

Sensor Instance

Security Event Definition ID [SEv](#page-7-4) Definition ID

*[IDS\\_00510\)](#page-14-12)*

*Description*

ID.

Intrusion Detection System Protocol]

same sensor within an [ECU](#page-7-8).

*"Classic Platform* [IdsM](#page-7-2) *instance"* at most.

Count Represents the number of [IdsM](#page-7-2) calls which have led to the current

Timestamp Optional. Time of occurrence of a The [SEv](#page-7-4) recorded by a smart sensor

**Table 7.2: QSEv Structure**

**[SWS\_IdsM\_01201]** dThe configuration of a [SEv](#page-7-4) [IdsMEvent](#page-88-1) shall contain a list of

**[SWS\_IdsM\_01202]** dThe [IdsM](#page-7-2) shall provide the functionality for forwarding qualified

**Note:** The transmission of [QSEv](#page-7-7) to the backend (for use cases like off-board analysis) is supported by the [IdsM](#page-7-2) concept but performed by another component ([IdsR](#page-7-11)). Consult the [\[4,](#page-9-6) Specification of Intrusion Detection System Protocol] for the different

<span id="page-34-1"></span>**[SWS\_IdsM\_01203] QSEv transmission** dThe [IdsM](#page-7-2) shall be able to use the sink [IdsR](#page-7-11) for the configured events. The [IdsMSinkIdsR](#page-91-1) indicates that the corresponding [QSEv](#page-7-7) shall be sent via [PduR](#page-7-18) in a **[IDS](#page-7-3)** Message to the communication network.c*[\(RS\\_-](#page-14-12)*

35 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Context Data Contains additional binary data which semantics are opaque to the

Signature Optional. Contains the signature of the [SEv](#page-7-4), calculated over the

and forwarded to the [IdsM](#page-7-2) Module.

filtering of the corresponding [SEv](#page-7-4)s.

on-board security events [QSEv](#page-7-7)s to other ECUs via the [PduR](#page-7-18) module.c*()*

message formats available for the transport of the event frame.

complete [IdsM](#page-7-2) message.

**data sinks** which are used for the resulting [QSEv](#page-7-7).c*()*

<span id="page-34-0"></span>**7.8.2 Propagation of QSEvs: IdsR Sink**

Manager

<span id="page-35-0"></span>**7.8.2.1 Authenticity of QSEvs: Signature**

for the signature.

SignatureGenerate.c*()*

Detection System Protocol].

<span id="page-35-1"></span>**7.8.2.2 IDS Service Interface Options**

ture shall be immediately available.c*()*

[IdsM](#page-7-2) can optionally protect the authenticity of [QSEv](#page-7-7)s using cryptographic signatures generated by the CSM in conjunction with the crypto stack. It can be used to ensure authenticity as well as to prove integrity of signed messages from the [IdsM](#page-7-2) via all

<span id="page-35-2"></span>**[SWS\_IdsM\_01204] Signing QSEv** dThe [IdsM](#page-7-2) shall be able to attach a cryptographic signature, with the same data format, to each [QSEv](#page-7-7). The signature feature is optional and shall be activated or deactivated globally for all [QSEv](#page-7-7)s with the presence of a configured [Csm](#page-7-31) Job referenced by the [IdsMCsmJobReference](#page-70-0).c*[\(RS\\_IDS\\_00505\)](#page-14-13)*

**[SWS\_IdsM\_01205]** dThe IdsM's Csm Job [IdsMSignatureGenerateRe](#page-68-1)[sultLength](#page-68-1) shall define the length in bytes of the signature calculated by the

The IdsM's [Csm](#page-7-31) Job [IdsMCsmJobReference](#page-70-0) has two different types of signature processing: synchronous and asynchronous. This processing is configured in the Csm Job Primitive linked to the [Csm](#page-7-31) Job, and determines the internal handling of the [IdsM](#page-7-2)

**[SWS\_IdsM\_01206]** dIn order to generate a signature by a [Csm](#page-7-31) job [IdsMCsmJobRef](#page-70-0)[erence](#page-70-0), the signature generation shall be triggered by calling the [Csm](#page-7-31) function Csm\_-

**[SWS\_IdsM\_01207]** dIf the signature is generated by a synchronous [Csm](#page-7-31) job [IdsMC](#page-70-0)[smJobReference](#page-70-0), when the function Csm\_SignatureGenerate returns, the signa-

**[SWS\_IdsM\_01208]** dIf the signature is generated by an asynchronous [Csm](#page-7-31) job [IdsM-](#page-70-0)[CsmJobReference](#page-70-0), the IdsM shall be informed about the generation of the signature

Note that the callback function IdsM\_CsmNotification shall be configured in the Csm Module as a *Csm job primitive callback* for the [Csm](#page-7-31) Job configured for the [IdsM](#page-7-2).

Since the signature is used for all QSEvs, i.e. independent of their sink configurations, the signature shall be generated before the QSEv is distributed to its configured sinks.

Over which data the signature shall be computed and how the signature shall be included in the IDS Message Structure, is specified in [\[4,](#page-9-6) Specification of Intrusion

The sensors coming from a [SW-C](#page-7-6) or application have the option to transmit additional information to the [IdsM](#page-7-2). This option can be chosen individually per [SEv](#page-7-4) under the parameter [IdsMAdditionalParameterOption](#page-102-0). It is possible to choose between having no additional information, report a counter and report a counter with timestamp.

36 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

by Csm via the Csm notification callback function IdsM\_CsmNotification.c*()*

crypto services. It shall be configured when the signature feature is activated.c*()*

communication systems until reaching the Backend or [SOC](#page-7-12) (End2End-Security).

Manager

**[SWS\_IdsM\_01300]** dA [SEv](#page-7-4)s reported by a [SW-C](#page-7-6) shall define a maximum number of bytes for the transmission of the context data.[IdsMEventMaxContextDataSize](#page-103-2).c*()*

Note: a limitation for the number of bytes used between the [IdsM](#page-7-2) and the [RTE](#page-7-19) when forwarding context data of the corresponding security event, helps to avoid the waste of resources caused by the copying of data done by the [RTE](#page-7-19). With this limit, the size of data being copied can be tailored to the actual or similar amount of bytes that are

**[SWS\_IdsM\_01301] No additional Interface Option** dThe [SW-C](#page-7-6) Service Port Interface shall not provide additional information other than the optional [context data](#page-7-22) when the option **None** is configured in [IdsMAdditionalParameterOption](#page-102-0).c*()*

**[SWS\_IdsM\_01302] Additional Interface Option: Count** dThe [SW-C](#page-7-6) Service Port Interface shall be extended by the parameter count when the option **Count** is configured

**[SWS\_IdsM\_01303] Additional Interface Option: Count and timestamp** dThe [SW-C](#page-7-6) Service Port Interface shall be extended by the parameters count and timestamp when the option **CountTimestamp** is configured in [IdsMAdditionalParameterOption](#page-102-0).c

The [IdsM](#page-7-2) shall calculate the **total size of the data to be transmitted**, depending on the size of the underlying **"Bus-[PDU](#page-7-32) length"**, the [IDS](#page-7-3) Message will be sent in different protocol types: interface ([IF](#page-7-33)) or transport protocol ([TP](#page-7-34)). Note that the total size of the

**[SWS\_IdsM\_01400]** dThe [IdsM](#page-7-2) shall send its data via a interface [PDU](#page-7-32) ([IF](#page-7-33)-[PDU](#page-7-32)) if the complete [IDS](#page-7-3) Message with its additional [IDS](#page-7-3) *Message Signature*, if available, fits in

**[SWS\_IdsM\_01401]** dOtherwise, if the data does not fit in a single [IF](#page-7-33)-[PDU](#page-7-32) frame, it shall be send via transport protocol using [TP](#page-7-34)-[PDU](#page-7-32)s. Configured in: [IdsMTpTxPdu](#page-97-1).c*()*

The [IdsM](#page-7-2) does not receive data from the network, thus, it does not need the implementation of the reception services needed by the interface and transport protocols.

37 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

data to be transmitted includes all mandatory and optional fields :

being sent.

*()*

in [IdsMAdditionalParameterOption](#page-102-0).c*()*

<span id="page-36-0"></span>**7.8.2.3 Transmission Protocols**

**–** Timestamp (optional)

**–** Context Data (optional)

• [IdsM](#page-7-2) Message Signature (optional)

a single Bus-[PDU](#page-7-32). Configured in: [IdsMIfTxPdu](#page-95-1).c*()*

• [IDS](#page-7-3) Message

**Services for Reception**

**Services for Transmission**

Manager

**[SWS\_IdsM\_01498]** dAfter the [IdsM](#page-7-2) has processed the [SEv](#page-7-4)s, the resulting [QSEv](#page-7-7)s which have passed the filtering and have the [IdsMSinkIdsR](#page-91-1) configured, shall be

**[SWS\_IdsM\_01499]** d[IdsM](#page-7-2) shall not call PduR\_IdsMTransmit again before [IdsM\\_-](#page-52-2)

**[SWS\_IdsM\_01500]** dThe [IdsM](#page-7-2) shall receive the confirmation for the complete transmission of the IF upper layer Tx-Pdu by the [PduR](#page-7-18) Module with the service [IdsM\\_Tx-](#page-52-3)

When using the transport protocol ([TP](#page-7-34)) for transmission of a segmented PDU, the

**[SWS\_IdsM\_01501]** dThe [IdsM](#page-7-2) shall be able to transmit segmented [PDU](#page-7-32)s with the service [IdsM\\_CopyTxData](#page-46-3). The function shall be called several times, each call to this function shall transmit a segment of the Tx-[PDU](#page-7-32), until it has been completely sent.c

**[SWS\_IdsM\_01502]** dThe [IdsM](#page-7-2) shall receive the confirmation of the transmission of a segmented [PDU](#page-7-32) by the [PduR](#page-7-18) Module with the service [IdsM\\_TpTxConfirmation](#page-52-2).c*()*

<span id="page-37-2"></span>**[SWS\_IdsM\_01600]**{DRAFT} dThe [IdsM](#page-7-2) shall provide a functionality for persisting on-board [QSEv](#page-7-7)s, with their corresponding optional fields: context data and timestamp

<span id="page-37-3"></span>**[SWS\_IdsM\_01601]**{DRAFT} dThe [IdsM](#page-7-2) shall be able to use the sink [Dem](#page-7-10) / [Sem](#page-7-9) for the configured events. The [Sem](#page-7-9) [sink](#page-8-5) indicates that the corresponding [QSEv](#page-7-7) shall be

<span id="page-37-4"></span>**[SWS\_IdsM\_01602]**{DRAFT} dThe data stored in [Dem](#page-7-10) / [Sem](#page-7-9) is the complete **[IDS](#page-7-3) Mes-**

The value of the [SEv](#page-7-4)'s "Reporting Mode" [IdsMReportingModeFilter](#page-90-0) is initially configured by the integrator during integration phase. However, it is possible to modify

38 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[TpTxConfirmation](#page-52-2) or [IdsM\\_TxConfirmation](#page-52-3) have been called.c*()*

transmitted using the service PduR\_IdsMTransmit.c*()*

[Confirmation](#page-52-3).c*()*

*()*

following sequence shall be provided:

<span id="page-37-0"></span>**7.8.3 Storage of Events: Dem / Sem Sink**

stored in the [Dem](#page-7-10)'s user defined memory: [Sem](#page-7-9).c*[\(DRAFT\)](#page-14-14)*

**sage** with its mandatory and optional fields.c*[\(DRAFT\)](#page-14-14)*

<span id="page-37-1"></span>**7.9 Persistence in NvM of Configuration**

The DEM / Sem sink is not fully specified.

**–** Timestamp (optional)

**–** Signature (optional)

**–** Context Data (optional)

in [Dem](#page-7-10) / [Sem](#page-7-9).c*[\(DRAFT\)](#page-14-14)*

• [IDS](#page-7-3) Message

Manager

its value during run-time via diagnostic services. For this reason, it is useful to persist

**[SWS\_IdsM\_01700]** dThe [IdsM](#page-7-2) shall be able to persist the parameter "Reporting

**[SWS\_IdsM\_01701]** dThe write routine of the [NvM](#page-7-17) block NvM\_WriteBlock shall be triggered after the modification of a "Reporting Mode" value [IdsMReportingMode-](#page-90-0)[Filter](#page-90-0) has been successfully changed by the diagnostic services.c*()* The modification

**[SWS\_IdsM\_01702]** dIf the persistence in the [NvM](#page-7-17) block fails, the [IdsM](#page-7-2) shall roll back the [SEv](#page-7-4)'s "Reporting Mode" [IdsMReportingModeFilter](#page-90-0), to the value before the

**[SWS\_IdsM\_01703]** dThe [IdsM](#page-7-2) shall be able to read out the "Reporting Mode" [IdsM-](#page-90-0)[ReportingModeFilter](#page-90-0) persisted in the [NvM](#page-7-17) for the corresponding [SEv](#page-7-4)s handled by

**[SWS\_IdsM\_01704]** dIn case there are no [NvM](#page-7-17) values available for the "Reporting Mode" [IdsMReportingModeFilter](#page-90-0) of the [SEv](#page-7-4)s, the configured values provided in

**[SWS\_IdsM\_01705]** dThe [NvM](#page-7-17) block descriptor referenced by IdsMNvmBlockDe-

NvM\_ReadAll is activated with the [NvM](#page-7-17) option NvMSelectBlockForReadAll, and it checks if the RAM data is invalid (CRC) and restores the data from the [NvM](#page-7-17) or load

**[SWS\_IdsM\_01706]** dThe supported [NvM](#page-7-17) RAM block name shall be

**[SWS\_IdsM\_01707]** dThe supported [NvM](#page-7-17) ROM block name shall be

Notes: The NvM should be already initialize before the IdsM is initialized. The Rom block is a basic storage object that provides default data in case of an empty or dam-

**[SWS\_IdsM\_01800]** dThe diagnostic handling feature shall be optional. It shall be

The diagnostic handling feature includes: reconfiguration of [SEv](#page-7-4)s and reading of [SEv](#page-7-4)s'

39 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

aged NV block. It should be filled in with the default values of the configuration.

activated or deactivated with the parameter [IdsMDiagnosticSupport](#page-67-0).c*()*

scriptor, shall be a block processed during NvM\_ReadAll.c*()*

the modified value once it has been changed.

of a "Reporting Mode" value is described in [7.10.1.](#page-39-0)

Mode" of a [SEv](#page-7-4) in the NvM.c*()*

diagnostic modification.c*()*

the configuration tool shall be used.c*()*

the [IdsM](#page-7-2) instance.c*()*

default values.

parameters.

IdsM\_NvMRamBlockData.c*()*

IdsM\_NvMRomBlockData.c*()*

<span id="page-38-0"></span>**7.10 Diagnostics for SEvs**

Manager

**[SWS\_IdsM\_01900]** dThe "Reporting Mode" [IdsMReportingModeFilter](#page-90-0) of a [SEv](#page-7-4)

**[SWS\_IdsM\_01901]** dThe service [IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-54-1) called by the [Dcm](#page-7-15) module shall enable the [IdsM](#page-7-2) to modify the reporting mode [IdsMReport](#page-90-0)[ingModeFilter](#page-90-0) of a specific [SEv](#page-7-4). This service shall trigger the routine execution to modify the current reporting mode, and shall contain the new reporting mode value to

Note that immediately after modifying a reporting mode, the new mode will be persisted

**[SWS\_IdsM\_01902]** dIn case the reporting mode parameter in [IdsM\\_-](#page-54-1) [Dcm\\_SetReportingMode\\_Start](#page-54-1) is invalid, this [IdsM](#page-7-2) service shall return DCM\_E\_REQUESTOUTOFRANGE as its [Dcm](#page-7-15) negative response and the func-

**[SWS\_IdsM\_01903]** dIn case the *Security Event Definition Id* used for the call [IdsM\\_Dcm\\_SetReportingMode\\_Start](#page-54-1) is invalid, this [IdsM](#page-7-2) service shall return DCM\_E\_REQUESTOUTOFRANGE as its [Dcm](#page-7-15) negative response and the function

**[SWS\_IdsM\_01904]** dIn case the request to [NvM](#page-7-17) to persist the new reporting mode fails, this [IdsM](#page-7-2) service shall return DCM\_E\_GENERALPROGRAMMINGFAILURE as

**[SWS\_IdsM\_01905]** dIn case the request to [NvM](#page-7-17) to persist the new reporting mode fails, this [IdsM](#page-7-2) service shall roll back to the previously configured reporting mode.c*()*

**[SWS\_IdsM\_02000]** dThe "Reporting Mode" [IdsMReportingModeFilter](#page-90-0) of a [SEv](#page-7-4)

In order to read out the "Reporting mode of a specific [SEv](#page-7-4) the following diagnostic

**[SWS\_IdsM\_02001]** dThe service [IdsM\\_Dcm\\_GetReportingMode\\_Start](#page-54-2) called by the [Dcm](#page-7-15) module shall trigger the [IdsM](#page-7-2)'s routine execution to request the current report-

**[SWS\_IdsM\_02002]** dThe service [IdsM\\_Dcm\\_GetReportingMode\\_RequestRe](#page-53-2)[sults](#page-53-2) called by the [Dcm](#page-7-15) module shall allow the [IdsM](#page-7-2) to provide the routine results

40 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

and reporting mode for the requested security event via a result pointer.c*()*

its Dcm negative response and the function shall return E\_NOT\_OK.c*()*

shall be modifiable during run-time via the diagnostic services of the [Dcm](#page-7-15).c*()*

<span id="page-39-0"></span>**7.10.1 Reconfiguration of SEvs**

in [NvM](#page-7-17) if the feature is active [7.9.](#page-37-1)

tion shall return E\_NOT\_OK.c*()*

shall return E\_NOT\_OK.c*()*

sequence shall be followed:

ing mode of a specific [SEv](#page-7-4).c*()*

<span id="page-39-1"></span>**7.10.2 Reading of SEvs Reporting Mode**

shall be readable via the diagnostic services of the Dcm.c*()*

be set.c*()*

Manager

<span id="page-40-11"></span><span id="page-40-10"></span><span id="page-40-9"></span>IDSM\_E\_PARAM\_LENGTH 0x0C

<span id="page-40-7"></span>IDSM\_E\_UNINIT 0x0D

<span id="page-40-8"></span>IDSM\_E\_ALREADY\_INITIALIZED 0x0E

<span id="page-40-0"></span>**7.11 Error Classification**

*Type of error Related error code Error value* API function called with an invalid event identifier. IDSM\_E\_PARAM\_INVALID 0x0A API function called with a NULL pointer parameter. IDSM\_E\_PARAM\_POINTER 0x0B

<span id="page-40-1"></span>**7.11.1 Development Errors**

API function called with an invalid data size

<span id="page-40-2"></span>**7.11.2 Runtime Errors**

<span id="page-40-3"></span>**7.11.3 Transient Faults**

<span id="page-40-4"></span>**7.11.4 Production Errors**

<span id="page-40-5"></span>**7.11.5 Extended Production Errors**

API function called before IdsM has been fully

The service IdsM\_Init is called while the module is

The [IdsM](#page-7-2) module does not define runtime errors.

The [IdsM](#page-7-2) module does not define transient errors.

The [IdsM](#page-7-2) module does not define production errors.

<span id="page-40-6"></span>**7.12 Error Detection and Notification**

7.2 "Error Handling" in [\[3,](#page-9-5) SWS\_BSWGeneral].

The [IdsM](#page-7-2) module does not define extended production errors.

For details about error detection and notification of [BSW](#page-7-5) modules refer to the chapter

41 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**[SWS\_IdsM\_02003]** d

parameter.

initialized.

c*()*

already initialized.

Manager

The [IdsM](#page-7-2) module reports the development error [IDSM\\_E\\_PARAM\\_POINTER](#page-40-9) when a NULL\_PTR is not accepted as an argument to a service or callback function. The exact

**[SWS\_IdsM\_02101]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the [IdsM](#page-7-2) module shall check the parameter [securityEventId](#page-48-4) of the function [IdsM\\_SetSecurityEvent](#page-48-2) against the configured security events, and shall report the development error [IDSM\\_E\\_PARAM\\_INVALID](#page-40-10) when an unknown event ID is provided by the service call. An unknown event is an event that has not been configured

**[SWS\_IdsM\_02102]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the [IdsM](#page-7-2) module shall check the parameter [securityEventId](#page-48-5) of the function [IdsM\\_SetSecurityEventWithContextData](#page-48-3) against the configured security events, and shall report the development error [IDSM\\_E\\_PARAM\\_INVALID](#page-40-10) when an unknown event ID is provided by the service call. An unknown event is an event that

**[SWS\_IdsM\_02103]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the [IdsM](#page-7-2) module shall check the parameters [securityEventId](#page-49-4) and [count](#page-49-5) of the function [IdsM\\_SetSecurityEventWithCount](#page-49-2). The development error [IDSM\\_-](#page-40-10) [E\\_PARAM\\_INVALID](#page-40-10) shall be reported when an unknown event ID is provided by the

**[SWS\_IdsM\_02104]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the [IdsM](#page-7-2) module shall check the parameters [securityEventId](#page-49-6) and [count](#page-49-7) of the function [IdsM\\_SetSecurityEventWithCountContextData](#page-49-3). The development error [IDSM\\_E\\_PARAM\\_INVALID](#page-40-10) shall be reported when an unknown event ID is

**[SWS\_IdsM\_02105]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the [IdsM](#page-7-2) module shall check the parameters [securityEventId](#page-50-3) and [count](#page-50-4) of the function [IdsM\\_SetSecurityEventWithTimestampCount](#page-50-2). The development error [IDSM\\_E\\_PARAM\\_INVALID](#page-40-10) shall be reported when an unknown event ID is pro-

**[SWS\_IdsM\_02106]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the [IdsM](#page-7-2) module shall check the parameters securityEventId and count of the function IdsM\_SetSecurityEventWithTimestampCountContextData. The development error [IDSM\\_E\\_PARAM\\_INVALID](#page-40-10) shall be reported when an unknown

**[SWS\_IdsM\_02107]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the IdsM module shall check the parameter [contextDataSize](#page-48-6) of the function

42 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

event ID is provided by the service call or the passed count is equal to 0.c*()*

behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_00212].

<span id="page-41-0"></span>**7.12.1 Api Parameter Checking**

has not been configured in [IdsMEvent](#page-88-1).c*()*

service call or the passed count is equal to 0.c*()*

provided by the service call or the passed count is equal to 0.c*()*

vided by the service call or the passed count is equal to 0.c*()*

in [IdsMEvent](#page-88-1).c*()*

Manager

[IdsM\\_SetSecurityEventWithContextData](#page-48-3), and shall report the development error [IDSM\\_E\\_PARAM\\_LENGTH](#page-40-11) when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results

**[SWS\_IdsM\_02108]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the IdsM module shall check the parameter [contextDataSize](#page-49-8) of the function [IdsM\\_SetSecurityEventWithCountContextData](#page-49-3), and shall report the development error [IDSM\\_E\\_PARAM\\_LENGTH](#page-40-11) when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size

**[SWS\_IdsM\_02109]** dWith development error detection [IdsMDevErrorDetect](#page-66-1) enabled, the IdsM module shall check the parameter contextDataSize of the function IdsM\_SetSecurityEventWithTimestampCountContextData, and shall report the development error [IDSM\\_E\\_PARAM\\_LENGTH](#page-40-11) when the value of the parameter exceeds the maximum configured context data buffer size. The maximum context data buffer size results from the largest configured [IdsMContextDataBufferSize](#page-100-2).c*()*

43 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

from the largest configured [IdsMContextDataBufferSize](#page-100-2).c*()*

results from the largest configured [IdsMContextDataBufferSize](#page-100-2).c*()*

Notice that the [API](#page-7-1) is called with the symbolic name of the configured SEv.

Manager

<span id="page-43-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Rte\_Dcm\_Type.h Dcm\_OpStatusType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType

44 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

Dcm Rte\_Dcm\_Type.h Dcm\_NegativeResponseCodeType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

implementation specific *Type* –

*Description* Configuration data structure of IdsM module.

*Comment* –

<span id="page-43-1"></span>**8.1 Imported Types**

<span id="page-43-2"></span>**8.2 Type Definitions**

<span id="page-43-3"></span>**8.2.1 IdsM\_ConfigType**

*Kind* Structure

*Available via* IdsM.h

*Name* IdsM\_ConfigType

**[SWS\_IdsM\_91012]** d

*Elements*

c*()*

**[SWS\_IdsM\_91022]** d

ComStack\_Types

StbM

c*()*

Manager

<span id="page-44-0"></span>**8.2.2 IdsM\_Filters\_BlockStateType**

*Name* IdsM\_Filters\_BlockStateType

<span id="page-44-1"></span>**8.2.3 IdsM\_Filters\_ReportingModeType**

*Name* IdsM\_Filters\_ReportingModeType

BRIEF

DETAILED

FILTERS

INVALID

*Available via* IdsM\_Types.h

<span id="page-44-2"></span>**8.2.4 IdsM\_TimestampType**

**[SWS\_IdsM\_91014]** d

*Available via* IdsM\_Filters\_Types.h

*Range* 0..65535 – –

IDSM\_REPORTING\_MODE\_OFF 0x00 Off: Event is not reported

45 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

0x01 Brief: Event is reported without context data

0x03 Brief, bypassing filters: Event is

data

0xFF Invalid reporting mode

0x04 Detailed, bypassing filters: Event

context data

including context data

reported unfiltered without context

is reported unfiltered including

0x02 Detailed: Event is reported

*Description* Data type used for "Block State" filter values (bit masks)

IDSM\_REPORTING\_MODE\_

IDSM\_REPORTING\_MODE\_

IDSM\_REPORTING\_MODE\_ BRIEF\_BYPASSING\_FILTERS

IDSM\_REPORTING\_MODE\_ DETAILED\_BYPASSING\_

IDSM\_REPORTING\_MODE\_

*Description* Reporting modes used by the reporting mode filter

**[SWS\_IdsM\_91017]** d

*Kind* Type *Derived from* uint16

**[SWS\_IdsM\_91013]** d

*Kind* Type *Derived from* uint8

c*()*

*Range*

c*()*

Manager

*Name* IdsM\_TimestampType

*Description* Data type for IdsM timestamps

*Kind* Type *Derived from* uint64

c*()*

c*()*

*Available via* IdsM\_Types.h

<span id="page-45-0"></span>**8.3 Function Definitions**

<span id="page-45-1"></span>**8.3.1 IdsM\_Init**

**[SWS\_IdsM\_91001]** d

*Service Name* IdsM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

<span id="page-45-2"></span>**8.3.2 IdsM\_GetVersionInfo**

*Service Name* IdsM\_GetVersionInfo

*Syntax* void IdsM\_GetVersionInfo **(**

**)**

**[SWS\_IdsM\_91004]** d

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void IdsM\_Init **(**

**)**

initialized.

<span id="page-45-3"></span>const IdsM\_ConfigType**\*** configPtr

*Description* Service to initialize the module IdsM. It initializes all variables and sets the module state to

<span id="page-45-4"></span>const Std\_VersionInfoType**\*** versionInfo

5

46 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Parameters (in)* configPtr Component configuration structure

Manager

4

*Parameters (out)* versionInfo Pointer to where to store the version information. Parameter must not be NULL.

*Description* Returns version information, vendor ID and AUTOSAR module ID of the component.

*Description* This function is called periodically. It processes security events asynchronously which are

<span id="page-46-3"></span>5

47 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

queued during API function calls.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* IdsM.h

<span id="page-46-0"></span>**8.3.3 IdsM\_MainFunction**

<span id="page-46-2"></span>*Service Name* IdsM\_MainFunction

*Syntax* void IdsM\_MainFunction **(** void **)**

**[SWS\_IdsM\_91000]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

<span id="page-46-1"></span>**8.3.4 IdsM\_CopyTxData**

*Service Name* IdsM\_CopyTxData

**[SWS\_IdsM\_91010]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

c*()*

Manager

4

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

failed. *Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

48 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

*Syntax* BufReq\_ReturnType IdsM\_CopyTxData **(** PduIdType id,

**)**

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Available via* IdsM\_Cbk.h

c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

const PduInfoType**\*** info, const RetryInfoType**\*** retry, PduLengthType**\*** availableDataPtr Manager

<span id="page-48-0"></span>**8.3.5 IdsM\_SetSecurityEvent**

*Service Name* IdsM\_SetSecurityEvent

*Syntax* void IdsM\_SetSecurityEvent **(**

*Parameters (in)* securityEventId Security Event ID

<span id="page-48-1"></span>**8.3.6 IdsM\_SetSecurityEventWithContextData**

*Service Name* IdsM\_SetSecurityEventWithContextData

**)**

*Syntax* void IdsM\_SetSecurityEventWithContextData **(**

const uint8**\*** contextData, uint16 contextDataSize

<span id="page-48-5"></span>securityEventId Security Event ID

contextDataSize Size of context data

*Description* This API is the application interface to report security events with context data to the IdsM.

49 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-48-3"></span>IdsM\_SecurityEventIdType securityEventId,

contextData Pointer to optional context data. Use NULL\_PTR if no context

<span id="page-48-6"></span>data is available.

<span id="page-48-4"></span>**)**

<span id="page-48-2"></span>IdsM\_SecurityEventIdType securityEventId

*Description* This API is the application interface to report security events to the IdsM.

**[SWS\_IdsM\_91002]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

**[SWS\_IdsM\_91003]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Manager

<span id="page-49-0"></span>**8.3.7 IdsM\_SetSecurityEventWithCount**

*Service Name* IdsM\_SetSecurityEventWithCount

**)**

*Syntax* void IdsM\_SetSecurityEventWithCount **(**

uint16 count

*Parameters (in)* securityEventId Security event ID

value to the IdsM.

<span id="page-49-1"></span>**8.3.8 IdsM\_SetSecurityEventWithCountContextData**

*Service Name* IdsM\_SetSecurityEventWithCountContextData

**)**

uint16 count,

*Syntax* void IdsM\_SetSecurityEventWithCountContextData **(**

const uint8**\*** contextData, uint16 contextDataSize

<span id="page-49-6"></span>securityEventId Security event ID

contextDataSize Size of context data

<span id="page-49-2"></span>IdsM\_SecurityEventIdType securityEventId,

event.

*Description* This API is the application interface for Smart Sensors to report security events with a count

<span id="page-49-3"></span>IdsM\_SecurityEventIdType securityEventId,

event.

5

50 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-49-8"></span>data is available.

<span id="page-49-5"></span><span id="page-49-4"></span>count Count value which is used as the start value for the security

<span id="page-49-7"></span>count Count value which is used as the start value for the security

contextData Pointer to optional context data. Use NULL\_PTR if no context

**[SWS\_IdsM\_91018]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

**[SWS\_IdsM\_91019]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Manager

4

*Description* This API is the application interface for Smart Sensors to report security events with a count

<span id="page-50-2"></span>IdsM\_SecurityEventIdType securityEventId,

event.

5

51 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Description* This API is the application interface for Smart Sensors to report security events with a

timestamp and a count value to the IdsM.

<span id="page-50-1"></span>**8.3.10 IdsM\_SetSecurityEventWithTimestampCountContextData**

*Service Name* IdsM\_SetSecurityEventWithTimestampCountContextData

timestamp Timestamp used for time reference of the security event.

<span id="page-50-4"></span>count Count value which is used as the start value for the security

value and context data to the IdsM.

<span id="page-50-0"></span>**8.3.9 IdsM\_SetSecurityEventWithTimestampCount**

*Service Name* IdsM\_SetSecurityEventWithTimestampCount

**)**

uint16 count

*Syntax* void IdsM\_SetSecurityEventWithTimestampCount **(**

IdsM\_TimestampType timestamp,

<span id="page-50-3"></span>securityEventId Security event ID

*Return value* None

*Available via* IdsM.h

**[SWS\_IdsM\_91020]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

**[SWS\_IdsM\_91021]** d

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

Manager

4

event.

data is available.

timestamp Timestamp used for time reference of the security event. count Count value which is used as the start value for the security

contextData Pointer to optional context data. Use NULL\_PTR if no context

IdsM\_SecurityEventIdType securityEventId,

*Syntax* void IdsM\_SetSecurityEventWithTimestampCountContextData **(**

IdsM\_TimestampType timestamp,

securityEventId Security event ID

contextDataSize Size of context data

*Description* This API is the application interface for Smart Sensors to report security events with a timestamp, a count value and context data to the IdsM.

<span id="page-51-2"></span>IdsM\_Filters\_BlockStateType state

5

52 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

const uint8**\*** contextData, uint16 contextDataSize

uint16 count,

**)**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM.h

<span id="page-51-0"></span>**8.4 Callback Notifications**

<span id="page-51-1"></span>**8.4.1 IdsM\_BswM\_StateChanged**

*Service Name* IdsM\_BswM\_StateChanged

**)**

*Syntax* void IdsM\_BswM\_StateChanged **(**

*Parameters (in)* state Current ECU state

**[SWS\_IdsM\_91005]** d

*Service ID [hex]* 0x0F

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

This is a list of functions provided for other modules.

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Manager

4

*Description* This callback function is invoked by the BswM to indicate ECU state changes.

*Parameters (out)* None *Return value* None

c*()*

c*()*

*Available via* IdsM\_Cbk.h

<span id="page-52-0"></span>**8.4.2 IdsM\_TpTxConfirmation**

*Service Name* IdsM\_TpTxConfirmation

*Syntax* void IdsM\_TpTxConfirmation **(**

**)**

<span id="page-52-2"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

result Result of the transmission of the I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

5

53 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

whether the transmission was successful or not.

**[SWS\_IdsM\_91011]** d

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM\_Cbk.h

<span id="page-52-1"></span>**8.4.3 IdsM\_TxConfirmation**

*Service Name* IdsM\_TxConfirmation

*Syntax* void IdsM\_TxConfirmation **(**

**)**

<span id="page-52-3"></span>PduIdType TxPduId, Std\_ReturnType result

**[SWS\_IdsM\_91009]** d

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant

Manager

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

the PDU failed.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-53-0"></span>**8.4.4 IdsM\_Dcm\_GetReportingMode\_RequestResults**

*Service Name* IdsM\_Dcm\_GetReportingMode\_RequestResults

*Parameters (in)* OpStatus The operation status

*Return value* Std\_ReturnType E\_OK: The operation is finished

IdsM\_Dcm\_GetReportingMode\_Start().

**)**

*Syntax* Std\_ReturnType IdsM\_Dcm\_GetReportingMode\_RequestResults **(** Dcm\_OpStatusType OpStatus , uint8**\*** Out\_ReportingMode,

<span id="page-53-2"></span>Dcm\_NegativeResponseCodeType**\*** ErrorCode

*Parameters (out)* Out\_ReportingMode The reporting mode for the requested Security Event

ErrorCode Negative Response code, in case of an failure

*Description* This function is a request from DCM to the IdsM to read the routine results triggered by function

54 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

DCM\_E\_PENDING: The operation is not yet finished

set, otherwise the DCM sends NRC 0x22

E\_NOT\_OK The operation has failed. A concrete NRC shall be

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IdsM\_Cbk.h

**[SWS\_IdsM\_91007]** d

*Service ID [hex]* 0x0D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* IdsM\_Cbk.h

**[SWS\_IdsM\_91006]** d

<span id="page-53-1"></span>**8.4.5 IdsM\_Dcm\_GetReportingMode\_Start**

c*()*

c*()*

Manager

E\_NOT\_OK: The operation has failed. A concrete NRC shall be

*Service Name* IdsM\_Dcm\_GetReportingMode\_Start

**)**

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* IdsM\_Cbk.h

**[SWS\_IdsM\_91008]** d

*Service ID [hex]* 0x0E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (in)*

<span id="page-54-0"></span>**8.4.6 IdsM\_Dcm\_SetReportingMode\_Start**

*Service Name* IdsM\_Dcm\_SetReportingMode\_Start

**)**

*Parameters (in)*

c*()*

*Syntax* Std\_ReturnType IdsM\_Dcm\_GetReportingMode\_Start **(** uint16 In\_SecurityEventId, uint8 In\_SensorInstanceId, Dcm\_OpStatusType OpStatus,

<span id="page-54-2"></span>Dcm\_NegativeResponseCodeType**\*** ErrorCode

OpStatus The operation status

*Description* This function is a request from DCM to the IdsM to start the routine execution to request the current reporting mode of a specific Security Event ID.

*Parameters (out)* ErrorCode Negative Response code, in case of an failure

*Return value* Std\_ReturnType E\_OK: The operation is finished

*Syntax* Std\_ReturnType IdsM\_Dcm\_SetReportingMode\_Start **(** uint16 In\_SecurityEventId, uint8 In\_SensorInstanceId, uint8 In\_ReportingMode, Dcm\_OpStatusType OpStatus,

<span id="page-54-1"></span>Dcm\_NegativeResponseCodeType**\*** ErrorCode

OpStatus The operation status

In\_SecurityEventId External ID of the Security Event from whom the reporting mode

set, otherwise the DCM sends NRC 0x22

In\_SecurityEventId External ID of the Security Event from whom the reporting mode

shall be altered In\_SensorInstanceId ID of the sensor instance of the security event In\_ReportingMode Reporting Mode which shall be stored

5

55 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

DCM\_E\_PENDING: The operation is not yet finished

shall be returned In\_SensorInstanceId ID of the sensor instance of the security event Manager

DCM\_E\_PENDING The operation is not yet finished

set, otherwise the DCM sends NRC 0x22

E\_NOT\_OK The operation has failed. A concrete NRC shall be

4

*Parameters (out)* ErrorCode Negative Response code, in case of an failure

reporting mode of a specific Security Event ID.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*Description* This function is a request from DCM to the IdsM to start the routine execution to set the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

Note: This section defines all interfaces, which are required to fulfill the core function-

This section defines all interfaces, which are required to fulfill an optional functionality

56 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Return value* Std\_ReturnType E\_OK The operation is finished

*Parameters (inout)* None

*Available via* IdsM\_Cbk.h

<span id="page-55-0"></span>**8.5 Scheduled Functions**

<span id="page-55-1"></span>**8.6 Expected Interfaces**

<span id="page-55-2"></span>**8.6.1 Mandatory Interfaces**

ality of the module.

c*()*

**[SWS\_IdsM\_91023]** d

There are no mandatory interfaces.

<span id="page-55-3"></span>**8.6.2 Optional Interfaces**

of the module.

**[SWS\_IdsM\_91024]** d

c*()*

Manager

Global Time Base) in standard format.

return of the function call).

<span id="page-56-3"></span>Depending on the configuration of the event, thus on the number and type of parameters

({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTS IdsM/Ids MConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption ==

ParameterOption)} == None)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

ParameterOption)} == None)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

passed to the IdsM about the event, a different operation shall be used.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0xFFFE)

*Comment* This function shall report security events to the IdsM only with the SecurityEventId *Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

*Type* [IdsM \\_{EventName}\\_ContextDataType](#page-60-4)

5

57 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Options/IdsMEventMaxContextDataSize)} == 0)

Options/IdsMEventMaxContextDataSize)} > 0)

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

*API Function Header File Description*

c*()*

<span id="page-56-0"></span>**8.7 Service Interfaces**

<span id="page-56-2"></span>**8.7.2 IdsM\_IdsMService**

**[SWS\_IdsM\_91027]** d

*IsService* true

*Possible Errors* –

*Operation* SetSecurityEvent

<span id="page-56-1"></span>**8.7.1 Client-Server Interfaces**

*Name* IdsMService\_{EventName}

None

*Operation* SetSecurityEventWithContextData

contextData

*Comment* This function shall report a security event with context data

*Possible Errors* – – –

*Comment* Interface to report security events to the IdsM.

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

Manager

4

context data buffer>

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

<span id="page-57-1"></span>Depending on the configuration of the event, thus on the number and type of parameters

FFFE)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)} EXISTSIdsM/ IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditionalParameterOption !=

ParameterOption == Count)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

*Comment* Count value which is used as the start value for the security event, must be in

passed to the IdsM about the event, a different operation shall be used.

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* This function shall be used by smart sensors to report security events with a count value to the

58 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

Options/IdsMEventMaxContextDataSize == 0)

range of 1...65535

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0x

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

*Name* IdsMSmartSensorService\_{EventName}

None

IdsM.

count

*Type* uint16 *Direction* IN

*Variation* –

*Operation* SetSecurityEventWithCount

*Possible Errors* – – –

*Comment* Interface to report security events to the IdsM used by a smart sensor.

*Possible Errors* –

**[SWS\_IdsM\_91028]** d

*IsService* true

*Parameters*

*Possible Errors* –

<span id="page-57-0"></span>**8.7.3 IdsM\_SmartSensorService**

c*()*

Manager

*Operation* SetSecurityEventWithCountContextData

count

*Parameters*

*Possible Errors* –

*Possible Errors* –

*Parameters*

context data to the IdsM.

*Type* uint16 *Direction* IN

*Variation* – contextData

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

count value to the IdsM.

*Type* uint64 *Direction* IN

*Variation* –

*Variation* –

*Type* uint16 *Direction* IN

*Operation* SetSecurityEventWithTimestampCount

timestamp

count

*Comment* This function shall be used by smart sensors to report a security event with count value and

ParameterOption = Count)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterface

*Comment* Count value which is used as the start value for the security event, must be in

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

ParameterOption == CountTimestamp)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMService

*Comment* Timestamp used for time reference of the security event, must be in range of

*Comment* Count value which is used as the start value for the security event, must be in

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

Options/IdsMEventMaxContextDataSize > 0)

range of 1...65535

*Type* [IdsM \\_{EventName}\\_ContextDataType](#page-60-4)

context data buffer>.

*Comment* This function shall be used by smart sensors to report a security event with timestamp and

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

InterfaceOptions/IdsMEventMaxContextDataSize == 0)

0...(2ˆ62 - 1)

range of 1...65535

59 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Manager

*Operation* SetSecurityEventWithTimestampCountContextData

value and context data.

*Type* uint64 *Direction* IN

*Variation* –

*Variation* – contextData

*Direction* IN

contextDataSize *Type* uint16 *Direction* IN

*Variation* –

*Comment* Interface to request custom timestamps from the application.

*Variation* {ecuc(IdsM/IdsMGeneral/IdsMTimeStampOption)} == Custom *Possible Errors* 0 E\_OK Operation successful

<span id="page-59-3"></span><span id="page-59-2"></span><span id="page-59-1"></span>1 E\_NOT\_OK Operation failed

60 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Possible Errors* –

**[SWS\_IdsM\_91029]** d

*IsService* true

<span id="page-59-0"></span>**8.7.4 IdsM\_CustomTimestamp**

*Name* IdsM\_CustomTimestamp

c*()*

*Type* uint16 *Direction* IN

timestamp

*Parameters*

count

*Comment* This function shall be used by smart sensors to report a security event with timestamp, count

ParameterOption == CountTimestamp)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMService

*Comment* Timestamp used for time reference of the security event, must be in range of

*Comment* Count value which is used as the start value for the security event, must be in

*Comment* Pointer to optional context data. Use NULL\_PTR if no context data is available. *Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

*Comment* Size of context data, must be in range of 0...<Size of maximum configured

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

InterfaceOptions/IdsMEventMaxContextDataSize > 0)

0...(2ˆ62 - 1)

range of 1...65535

*Type* [IdsM \\_{EventName}\\_ContextDataType](#page-60-4)

context data buffer>.

Manager

*Operation* Get

*Variation* –

*Possible Errors* [E\\_OK](#page-59-2)

<span id="page-60-0"></span>**8.7.5 Implementation Data Types**

*Name* IdsM \_{EventName}\_ContextDataType

*Description* Data type for IdsM context data

*Range* 0..255 – –

*Range* 0..65535 – –

61 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Description* Data type used for local IdsM Security Event IDs

*Variation* EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

<span id="page-60-1"></span>**8.7.6 IdsM\_ContextDataType**

**[SWS\_IdsM\_91016]** d

*Kind* Type *Derived from* uint8

**[SWS\_IdsM\_91031]** d

*Kind* Type *Derived from* uint16

*Variation* –

*Available via* IdsM\_Types.h

*Available via* IdsM\_Types.h

<span id="page-60-2"></span>**8.7.7 IdsM\_SecurityEventIdType**

<span id="page-60-5"></span>*Name* IdsM\_SecurityEventIdType

*Parameters*

c*()*

c*()*

c*()*

*Comment* This function shall request custom timestamps from the application.

*Comment* Timestamp requested by the IdsM from a custom time source.

<span id="page-60-3"></span>timestamp

*Type* uint64 *Direction* OUT

*Variation* –

<span id="page-60-4"></span>[E\\_NOT\\_OK](#page-59-3)

Manager

<span id="page-61-0"></span>**8.7.8 Ports**

**[SWS\_IdsM\_91030]** d

*Description* –

**[SWS\_IdsM\_91025]** d

*Description* –

**[SWS\_IdsM\_91026]** d

*Description* –

*Argument Value(s) Value* –

<span id="page-61-3"></span>**8.7.8.3 Port IdsM\_CustomTimestamp**

*Name* IdsM\_CustomTimestamp

c*()*

c*()*

<span id="page-61-1"></span>**8.7.8.1 Port IdsM\_IdsMService**

*Name* IdsMService\_{EventName}

*Argument Value(s) Value* –

*Kind* ProvidedPort *Interface* [IdsMService\\_{EventName}](#page-56-3)

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0x

*Kind* ProvidedPort *Interface* [IdsMSmartSensorService\\_{EventName}](#page-57-1)

*Variation* ({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMExternalEventId)} is in range 0x8000 - 0x

FFFE)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)}

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

5

62 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

EXISTS)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

FFFE)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions)}

EventName = {ecuc(IdsM/IdsMConfiguration/IdsMEvent.SHORT-NAME)}

EXISTS)({ecuc(IdsM/IdsMConfiguration/IdsMEvent/IdsMServiceInterfaceOptions/IdsMAdditional

*Port Defined Type* [IdsM\\_SecurityEventIdType](#page-60-5)

<span id="page-61-2"></span>**8.7.8.2 Port IdsM\_IdsMSmartSensorService**

*Name* IdsMSmartSensorService\_{EventName}

*Port Defined Type* [IdsM\\_SecurityEventIdType](#page-60-5)

ParameterOption)} != None)

*Kind* RequiredPort *Interface* [IdsM\\_CustomTimestamp](#page-59-1)

ParameterOption)} = None)

Manager

4

63 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

*Variation* –

c*()*

Manager

DEM

<span id="page-63-0"></span>**9 Sequence diagrams**

*sink*.

<span id="page-63-1"></span>**9.1 Proposal for DEM / Sem Sequence Diagram**

SensorModule IdsM

<span id="page-63-2"></span>**9.2 Timestamp Sequence Diagrams**

IdsM\_SetSecurityEvent()

Sensor

<span id="page-63-3"></span>Sensor

IdsM\_SetSecurityEvent()

as timestamp source for the timestamp with AUTOSAR format.

Store SEv in input event queue

IdsM\_MainFunction() IdsM\_ProcessInputEventQueue()

Generate timestamp

Process all SEvs in input event queue. Provide all events with the determined timestamp.

**Figure 9.2: AUTOSAR Timestamp: The StbM is used as source for timestamp data**

Figure [9.3](#page-64-0) shows the sequence diagram for the interaction of the IdsM with the *SW-C*

64 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

IdsM

IdsM

as timestamp source for the timestamp with custom format.

Figure [9.1](#page-63-4) shows the sequence diagram for the interaction of the IdsM with the *Dem*

MainFunction

<span id="page-63-4"></span>**Figure 9.1: Dem sink for Single / Multipartition use case**

Figure [9.2](#page-63-3) shows the sequence diagram for the interaction of the IdsM with the *StbM*

Filtering happens here

CallbackReadData(EventId, BufferPtr)

CallbackEventSyncStorageProcessed()

Dem\_SetEventFailedWithSyncFreezeFrame(EventId)

StbM

BswDefaultTask

BswDefaultTask

to build AUTOSAR timestamp.

StbM

StbM\_GetCurrentTime() Request time information used

**ref**

Manager

SWC

SWC

App\_CustomTimestamp\_Get() Request custom timestamp

RTE

RTE

**Figure 9.3: Custom Timestamp: Timestamps are requested from the application**

65 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Sensor

IdsM\_SetSecurityEvent()

IdsM

Store SEv in input event queue

IdsM\_MainFunction() IdsM\_ProcessInputEventQueue() Rte\_Call\_CustomTimestamp\_Get()

Process all SEvs in input event queue. Provide all events with the determined timestamp.

<span id="page-64-0"></span>IdsM

Sensor

Manager

AUTOSAR CP R20-11

BswDefaultTask

BswDefaultTask

from application.

<span id="page-65-0"></span>**10 Configuration specification**

Chapter [10.2](#page-103-0) lists constraints on the configuration of the IdsM.

<span id="page-65-1"></span>**10.1 Containers and configuration parameters**

of the parameters described in chapter [7](#page-15-0) and chapter [8.](#page-43-0)

<span id="page-65-3"></span>false

**Container Name Multiplicity Scope / Dependency**

VARIANT-PRE-COMPILE

[IdsMConfiguration](#page-78-1) 1 Configuration parameters of the module IdsM.

[IdsMGeneral](#page-66-2) 1 General configuration parameters of IdsM.

**Tags:**

**Tags:**

66 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

atp.Status=draft

atp.Status=draft

**Module SWS Item** ECUC\_IdsM\_00001

**Module Name** IdsM

Chapter [10.3](#page-103-1) specifies published information of the module IdsM.

tainers.

IdsM.

<span id="page-65-2"></span>**10.1.1 IdsM**

**Support**

**Variants**

**Module Description Post-Build Variant**

**Supported Config**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into con-

Chapter [10.1](#page-65-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

Manager

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

**Figure 10.1: Intrusion Detection System Manager Overview**

**Description** This parameter enables/disables the Development Error Detection and

Development error detection is disabled.

**Pre-compile time** X All Variants

67 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

runtime and ROM needs.

Notification. true: Development error detection is enabled. false:

Note: In general, the development error detection is recommended

during pre-test phase. It is not recommended to enable the development error detection in production code due to increased

+container

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** General configuration parameters of IdsM.

<span id="page-66-1"></span>atp.Status=draft

**Name** IdsMDevErrorDetect [ECUC\_IdsM\_00005]

<span id="page-66-2"></span>**Tags:**

**Tags:**

false

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

atp.Status=draft

(from ECUCParameterDefinitions)

+module

<span id="page-66-0"></span>**10.1.2 IdsMGeneral**

**SWS Item** [ECUC\_IdsM\_00002]

**Container Name** IdsMGeneral

**Parent Container** [IdsMGeneral](#page-66-2)

**Parent Container** [IdsM](#page-65-3)

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

AUTOSARParameterDefinition: EcucDefinitionCollection

Manager

**Name** IdsMDiagnosticSupport [ECUC\_IdsM\_00010]

atp.Status=draft

**Tags:**

false

**Name** IdsMInstanceId [ECUC\_IdsM\_00007]

**Tags:**

false

**Type** EcucIntegerParamDef

instance per ECU.

atp.Status=draft

**Type** EcucBooleanParamDef

communication manager.

**Description** Enables or disables the Dcm APIs which are used to read and write

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** The unique identifier of the sending IdsM instance. This ID helps

**Pre-compile time** X All Variants

68 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

<span id="page-67-0"></span>certain values of the IdsM module through the diagnostic

true: Dcm APIs are enabled false: Dcm APIs are disabled

identifying the origin of a SEv, together with the SEv configuration parameters: ExternalEventId and the IdsMSensorInstanceId.

Note: There is only one IdsM (from the AUTOSAR Classic Platform)

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 1023

**Scope / Dependency** scope: local

Manager

**Name** IdsMMainFunctionPeriod [ECUC\_IdsM\_00004]

<span id="page-68-0"></span>float in seconds).

atp.Status=draft

**Tags:**

false

**Tags:**

false

false

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

atp.Status=draft

**Description** The period between successive calls to the IdsM main function (as

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** IdsMSignatureGenerateResultLength [ECUC\_IdsM\_00011]

IdsMSignatureSupport is enabled.

**Description** This parameter defines the length in bytes of the signature calculated

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

69 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

<span id="page-68-1"></span>by the crypto services. This parameter should be set when the

**Parent Container** [IdsMGeneral](#page-66-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF] **Default Value** 0.01

**Scope / Dependency** scope: ECU

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

Manager

**Name** IdsMSignatureSupport [ECUC\_IdsM\_00009]

atp.Status=draft

**Name** IdsMTimestampOption [ECUC\_IdsM\_00012]

atp.Status=draft

**Tags:**

Custom

None

false

**Type** EcucEnumerationParamDef

services.

**Tags:**

false

**Type** EcucBooleanParamDef

**Description** This parameter enables/disables the functionality of sending messages

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter enables/disables the functionality of having a

to the network with a signature of encryption calculated by the crypto

<span id="page-69-0"></span>timestamp field as part of a QSEv and if the origin of the timestamp is from the AUTOSAR stack or from the application (custom timestamp).

**Tags:**

**Tags:**

**Tags:**

**Pre-compile time** X All Variants

70 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

atp.Status=draft

atp.Status=draft

atp.Status=draft

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** AUTOSAR

**Scope / Dependency** scope: local

Manager

**Name** IdsMVersionInfoApi [ECUC\_IdsM\_00006]

atp.Status=draft

**Name** IdsMCsmJobReference [ECUC\_IdsM\_00015]

atp.Status=draft

**Tags:**

false

false

**Type** Reference to CsmJob

**Tags:**

false

**Type** EcucBooleanParamDef

**Description** This parameter enables/disables the function IdsM\_GetVersionInfo() to

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

71 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

<span id="page-70-0"></span>signatures when qualified security events must be signed.

**Link time** – **Post-build time** –

**Description** This parameter references the Csm job that is used to generate

get major, minor and patch version information of the module.

**Parent Container** [IdsMGeneral](#page-66-2)

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

Manager

<span id="page-71-0"></span>The supported NvM block names are: RAM: IdsM\_NvMRamBlockData

**Name** IdsMNvmBlockDescriptor [ECUC\_IdsM\_00013]

**Tags:**

**Type** Reference to NvMBlockDescriptor

false

false

atp.Status=draft

**Description** Choose a NvM block descriptor reference, that is used to load and store the non-volatile data of IdsM module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ROM: IdsM\_NvMRomBlockData

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** IdsMStbMSynchronizedTimeBaseReference [ECUC\_IdsM\_00014]

**Description** This parameter references the time source when the origin of the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

72 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

timestamp is AUTOSAR.

**Tags:**

false

false

atp.Status=draft

**Type** Reference to StbMSynchronizedTimeBase

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [IdsMGeneral](#page-66-2)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

Manager

IdsMInstanceId: EcucIntegerParamDef

IdsMDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMSignatureSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMSignatureGenerateResultLength: EcucIntegerParamDef

None: EcucEnumerationLiteralDef

AUTOSAR: EcucEnumerationLiteralDef

Custom: EcucEnumerationLiteralDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1 (from Nvm)

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from StbMSynchronizedTimeBase)

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

min = 0 max = 1023 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+literal

+literal

0..1 Global rate limitation filters for all SEvs.

**Tags:**

IdsMMainFunctionPeriod: EcucFloatParamDef

IdsMVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMGlobalRateLimitationFilters: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IdsMDiagnosticSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMTimestampOption: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter +literal

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

IdsMNvmBlockDescriptor: EcucReferenceDef

IdsMStbMSynchronizedTimeBaseReference: EcucReferenceDef

+reference +destination

IdsMCsmJobReference: EcucReferenceDef

**Figure 10.2: IdsM general configuration overview**

73 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

min = 0 max = INF defaultValue = 0.01 lowerMultiplicity = 1 upperMultiplicity = 1

atp.Status=draft

**Included Containers**

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

[IdsMGlobalRate](#page-73-1) [LimitationFilters](#page-73-1)

**Container Name Multiplicity Scope / Dependency**

+subContainer

+parameter

+parameter

+parameter

+reference

+reference

Manager

<span id="page-73-0"></span>**10.1.3 IdsMGlobalRateLimitationFilter**

**Parent Container** [IdsMGeneral](#page-66-2)

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[IdsMFilterEventRate](#page-74-1)

[Limitation](#page-74-1)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_IdsM\_00008]

**Container Name** IdsMGlobalRateLimitationFilters

<span id="page-73-1"></span>**Tags:**

false

**Container Name Multiplicity Scope / Dependency**

**Description** Global rate limitation filters for all SEvs.

atp.Status=draft

**Pre-compile time** X All Variants

0..1 For configurable time intervals of length

the SEvs until reaching the limit "IdsMRateLimitationMaximumEvents".

handled by the current IdsM instance.

regardless of its counter value.

**Tags:**

atp.Status=draft

74 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

"IdsMRateLimitationTimeInterval" this filter forwards all

The limit is measured in number of incoming SEvs.

Note: Each possible SEv counts as a single one,

Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs

**Link time** – **Post-build time** – Manager

[IdsMFilterTrafficLimitation](#page-76-2) 0..1 The traffic limitation filter forwards all the incoming SEvs

**Tags:**

IdsMGlobalRateLimitationFilters: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-74-0"></span>**10.1.4 IdsMFilterEventRateLimitation**

**SWS Item** [ECUC\_IdsM\_00053]

+subContainer

IdsMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

atp.Status=draft

IdsMFilterEventRateLimitation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterTrafficLimitation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: IdsM global rate limitation overview**

75 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

+subContainer

+subContainer

until reaching the limit

"IdsMTrafficLimitationMaximumBytes".

a configurable maximum number of bytes

"IdsMTrafficLimitationTimeInterval".

traffic limitation time interval is configurable in

all SEvs handled by the current IdsM instance.

The limit is measured in incoming amount of bytes.

This filter forwards SEvs only, if the accumulated sizes of all incoming SEvs in the current traffic limitation time interval up until the current SEv is smaller or equal than

"IdsMTrafficLimitationMaximumBytes". The length of the

This filter is not specific to a single SEv but it applies to

IdsMRateLimitationTimeInterval: EcucFloatParamDef

IdsMRateLimitationMaximumEvents: EcucIntegerParamDef

IdsMTrafficLimitationTimeInterval: EcucFloatParamDef

IdsMTrafficLimitationMaximumBytes: EcucIntegerParamDef

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

<span id="page-74-1"></span>+parameter

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 Manager

"IdsMRateLimitationTimeInterval" this filter forwards all the SEvs until

Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs handled by the current IdsM instance.

Note: Each possible SEv counts as a single one, regardless of its

reaching the limit "IdsMRateLimitationMaximumEvents".

The limit is measured in number of incoming SEvs.

**Pre-compile time** X All Variants

<span id="page-75-0"></span>**Link time** – **Post-build time** –

**Name** IdsMRateLimitationMaximumEvents [ECUC\_IdsM\_00055]

**Description** The maximum number of SEvs which are passed on by this filter in a single rate limitation time interval.

**Pre-compile time** X All Variants

76 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Container Name** IdsMFilterEventRateLimitation **Parent Container** [IdsMGlobalRateLimitationFilters](#page-73-1)

**Description** For configurable time intervals of length

counter value.

atp.Status=draft

**Tags:**

false

**Parent Container** [IdsMFilterEventRateLimitation](#page-74-1)

**Tags:**

false

**Type** EcucIntegerParamDef

atp.Status=draft

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

Manager

**Name** IdsMRateLimitationTimeInterval [ECUC\_IdsM\_00054]

**Description** Time interval length of the event rate limitation filter (as float in

**Pre-compile time** X All Variants

**Description** The traffic limitation filter forwards all the incoming SEvs until reaching the limit "IdsMTrafficLimitationMaximumBytes".

> limitation time interval is configurable in "IdsMTrafficLimitationTimeInterval".

handled by the current IdsM instance.

77 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-76-2"></span>The limit is measured in incoming amount of bytes.

This filter forwards SEvs only, if the accumulated sizes of all incoming SEvs in the current traffic limitation time interval up until the current SEv is smaller or equal than a configurable maximum number of bytes

"IdsMTrafficLimitationMaximumBytes". The length of the traffic

This filter is not specific to a single SEv but it applies to all SEvs

**Link time** – **Post-build time** –

Note: Shall be configured as a multiple of the IdsM main function

**Parent Container** [IdsMFilterEventRateLimitation](#page-74-1)

seconds).

period.

**Tags:**

false

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

<span id="page-76-0"></span>**10.1.5 IdsMFilterTrafficLimitation**

**SWS Item** [ECUC\_IdsM\_00056] **Container Name** IdsMFilterTrafficLimitation **Parent Container** [IdsMGlobalRateLimitationFilters](#page-73-1)

**Tags:**

false

atp.Status=draft

atp.Status=draft

<span id="page-76-1"></span>Manager

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** IdsMTrafficLimitationMaximumBytes [ECUC\_IdsM\_00058]

<span id="page-77-1"></span>traffic limitation time interval.

**Description** The maximum number of bytes to be sent out by the IdsM in a single

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

78 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

Note: Shall be configured as a multiple of the IdsM main function

<span id="page-77-0"></span>**Link time** – **Post-build time** –

**Name** IdsMTrafficLimitationTimeInterval [ECUC\_IdsM\_00057]

**Description** Length of the traffic limitation time interval (as float in seconds).

**Multiplicity**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [IdsMFilterTrafficLimitation](#page-76-2)

**Type** EcucFloatParamDef

period.

**Tags:**

false

atp.Status=draft

**Parent Container** [IdsMFilterTrafficLimitation](#page-76-2)

**Type** EcucIntegerParamDef

**Tags:**

false

atp.Status=draft

Manager

IdsMStateBlockFilter to suspend the collection of security events. The active state is reported by the

A filter receives a SEv, checks condition(s) and, e.g. forwards SEv immediately/later - drops SEv - stores SEv

Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM Instance) - Traffic

BswM via IdsM\_BswM\_StateChanged().

<span id="page-78-0"></span>**10.1.6 IdsMConfiguration**

**Parent Container** [IdsM](#page-65-3)

**Configuration Parameters**

**Included Containers**

**SWS Item** [ECUC\_IdsM\_00003] **Container Name** IdsMConfiguration

**Description** Configuration parameters of the module IdsM.

atp.Status=draft

[IdsMBlockState](#page-83-1) 0..16 Configuration of an IdsM blocking state used in the

**Tags:**

[IdsMBufferConfiguration](#page-98-1) 1 Configuration of the event buffers and context data

**Tags:**

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft [IdsMPdus](#page-94-2) 0..1 Configuration of the PDU references used to send the events data.

atp.Status=draft

79 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

atp.Status=draft

atp.Status=draft [IdsMEvent](#page-88-1) 1..65535 Configuration of the IdsM Event unit which is reported by

atp.Status=draft [IdsMFilterChain](#page-79-1) 0..\* A filter chain is a combination of filters that affects one or more SEvs.

- modifies SEv

buffers used by IdsM.

a sensor and its parameters.

Limitation (per IdsM Instance)

<span id="page-78-1"></span>**Tags:**

**Container Name Multiplicity Scope / Dependency**

Manager

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

IdsMPdus: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

**Figure 10.4: IdsM configuration overview**

**Description** A filter chain is a combination of filters that affects one or more SEvs.

**Pre-compile time** X All Variants

80 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

IdsM Instance)

atp.Status=draft

**Tags:**

false

IdsMBufferConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMBlockState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 16

<span id="page-79-1"></span>A filter receives a SEv, checks condition(s) and, e.g. - forwards SEv

Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM Instance) - Traffic Limitation (per

immediately/later - drops SEv - stores SEv - modifies SEv

IdsM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-79-0"></span>**10.1.7 IdsMFilterChain**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_IdsM\_00016] **Container Name** IdsMFilterChain **Parent Container** [IdsMConfiguration](#page-78-1)

Manager

**Included Containers**

[IdsMEventAggregation](#page-85-1)

[IdsMForwardEveryNth](#page-84-3)

[Filter](#page-84-3)

[Filter](#page-85-1)

**Container Name Multiplicity Scope / Dependency**

[IdsMBlockStateFilter](#page-81-1) 0..1 This state filter drops SEvs if the current State reported

atp.Status=draft

**Tags:**

**Tags:**

**Tags:**

**Tags:**

[IdsMEventThresholdFilter](#page-87-2) 0..1 During each time interval

atp.Status=draft

atp.Status=draft

atp.Status=draft

81 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

end of the time interval.

by the BswM is in this state filter list.

0..1 All received events of a certain event ID that are

interval are not forwarded immediately.

of "IdsMContextDataSourceSelector".

received by this filter during a single aggregation time

Instead, only the last or the first received SEv is stored in an aggregation buffer, depending on the configuration

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered SEv is

sent out and the aggregation buffer is cleared.

If there was no incoming SEv until the end of the aggregation time interval, no message will be sent.

"IdsMEventThresholdTimeInterval", the filter drops the first "IdsMEventThresholdNumber - 1" SEvs and forwards all other incoming SEvs immediately until the

0..1 Out of all incoming SEVs, drop all but every nth. Those will be forwarded without modification.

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

<span id="page-81-1"></span>+parameter

**Figure 10.5: IdsM filter chain overview**

82 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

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

<span id="page-81-0"></span>**10.1.8 IdsMBlockStateFilter**

**SWS Item** [ECUC\_IdsM\_00021] **Container Name** IdsMBlockStateFilter **Parent Container** [IdsMFilterChain](#page-79-1)

Manager

**Description** This state filter drops SEvs if the current State reported by the BswM is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

83 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Description** The collection of SEvs during this state will be suspended.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

in this state filter list.

atp.Status=draft

**Name** IdsMBlockStateReference [ECUC\_IdsM\_00051]

atp.Status=draft

**Tags:**

false

**Tags:**

**Type** Reference to IdsMBlockState

false

false

**Parent Container** [IdsMBlockStateFilter](#page-81-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1..16

**Scope / Dependency** scope: local

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

Manager

IdsMBlockStateID: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

<span id="page-83-1"></span>IdsMStateBlockFilter to suspend the collection of security events. The active state is reported by the BswM via IdsM\_BswM\_StateChanged().

**No Included Containers**

IdsMBlockStateFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

IdsMConfiguration: EcucParamConfContainerDef

IdsMBlockStateReference: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 16

**SWS Item** [ECUC\_IdsM\_00020] **Container Name** IdsMBlockState **Parent Container** [IdsMConfiguration](#page-78-1)

+reference

<span id="page-83-0"></span>**10.1.9 IdsMBlockState**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

IdsMBlockState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 16

**Figure 10.6: IdsM block state filter overview**

**Pre-compile time** X All Variants

84 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

+subContainer

**Description** Configuration of an IdsM blocking state used in the

**Tags:**

false

atp.Status=draft

+destination +parameter

Manager

**Name** IdsMBlockStateID [ECUC\_IdsM\_00052]

<span id="page-84-1"></span>**Tags:**

false

**Description** This value specifies the identifier of this block state.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Out of all incoming SEVs, drop all but every nth. Those will be forwarded without modification.

> **Link time** – **Post-build time** –

**Description** For each SEv ID for which this filter is configured, this parameter

85 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-84-2"></span>assigns the appropriate n. Only 1 from n SEvs will be forwarded.

**Pre-compile time** X All Variants

atp.Status=draft

**Parent Container** [IdsMBlockState](#page-83-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 2 .. 65535

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 15

**Scope / Dependency** scope: ECU

<span id="page-84-0"></span>**10.1.10 IdsMForwardEveryNthFilter**

**Parent Container** [IdsMFilterChain](#page-79-1)

**SWS Item** [ECUC\_IdsM\_00022] **Container Name** IdsMForwardEveryNthFilter

<span id="page-84-3"></span>**Tags:**

false

atp.Status=draft

**Name** IdsMNthParameter [ECUC\_IdsM\_00023]

atp.Status=draft

**Parent Container** [IdsMForwardEveryNthFilter](#page-84-3)

**Type** EcucIntegerParamDef

**Tags:**

Manager

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: local

<span id="page-85-0"></span>**10.1.11 IdsMEventAggregationFilter**

**Parent Container** [IdsMFilterChain](#page-79-1)

**SWS Item** [ECUC\_IdsM\_00024] **Container Name** IdsMEventAggregationFilter

immediately.

**Tags:**

false

atp.Status=draft

false

**Pre-compile time** X All Variants

**Description** All received events of a certain event ID that are received by this filter

"IdsMContextDataSourceSelector".

interval, no message will be sent.

**Link time** – **Post-build time** –

<span id="page-85-1"></span>during a single aggregation time interval are not forwarded

Instead, only the last or the first received SEv is stored in an aggregation buffer, depending on the configuration of

SEv is sent out and the aggregation buffer is cleared.

**Pre-compile time** X All Variants

86 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered

If there was no incoming SEv until the end of the aggregation time

**Link time** – **Post-build time** –

**Value**

**Class**

Manager

**Name** IdsMContextDataSourceSelector [ECUC\_IdsM\_00026]

SEv is used for resulting QSEv.

is used for resulting QSEv.

IDSM\_FILTERS\_CTX\_US

**Link time** – **Post-build time** –

**Name** IdsMEventAggregationTimeInterval [ECUC\_IdsM\_00025]

**Description** Length of the aggregation time interval (as float in seconds).

**Description** The resulting SEv from the aggregation filter contains the context data from one of the following two sources:

IDSM\_FILTERS\_CTX\_USE\_FIRST = ContextData of first received

**Tags:**

**Tags:**

Note: Shall be configured as a multiple of the IdsM main function

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

87 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

atp.Status=draft

<span id="page-86-0"></span>atp.Status=draft

IDSM\_FILTERS\_CTX\_USE\_LAST = ContextData of last received SEv

**Parent Container** [IdsMEventAggregationFilter](#page-85-1)

**Tags:**

E\_FIRST

E\_LAST

false

**Parent Container** [IdsMEventAggregationFilter](#page-85-1)

period.

**Tags:**

false

**Type** EcucFloatParamDef

atp.Status=draft

**Type** EcucEnumerationParamDef **Range** IDSM\_FILTERS\_CTX\_US

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Value**

**Class**

atp.Status=draft

<span id="page-86-1"></span>Manager

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 2 .. 65535

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

<span id="page-87-0"></span>**10.1.12 IdsMEventThresholdFilter**

**Parent Container** [IdsMFilterChain](#page-79-1)

**SWS Item** [ECUC\_IdsM\_00027] **Container Name** IdsMEventThresholdFilter

**Tags:**

false

**Parent Container** [IdsMEventThresholdFilter](#page-87-2)

**Type** EcucIntegerParamDef

**Tags:**

false

atp.Status=draft

**Description** During each time interval "IdsMEventThresholdTimeInterval", the filter

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter assigns the threshold 'p' for each SEv ID affected by

**Pre-compile time** X All Variants

88 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Name** IdsMEventThresholdNumber [ECUC\_IdsM\_00029]

than 'p' are forwarded.

atp.Status=draft

<span id="page-87-2"></span>drops the first "IdsMEventThresholdNumber - 1" SEvs and forwards all other incoming SEvs immediately until the end of the time interval.

<span id="page-87-1"></span>this threshold filter. All SEvs ' p-1' are dropped, SEvs equal or greater

Manager

**Name** IdsMEventThresholdTimeInterval [ECUC\_IdsM\_00028]

**Description** Length of the threshold time interval (as float in seconds).

Note: Shall be configured as a multiple of the IdsM main function

**Pre-compile time** X All Variants

**Description** Configuration of the IdsM Event unit which is reported by a sensor and

**Pre-compile time** X All Variants

89 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Parent Container** [IdsMEventThresholdFilter](#page-87-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-88-0"></span>**10.1.13 IdsMEvent**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IdsM\_00017]

<span id="page-88-1"></span>its parameters.

atp.Status=draft

**Tags:**

false

**Parent Container** [IdsMConfiguration](#page-78-1)

**Container Name** IdsMEvent

period.

**Tags:**

false

atp.Status=draft

<span id="page-88-2"></span>Manager

**Name** IdsMExternalEventId [ECUC\_IdsM\_00032]

**Tags:**

false

**Type** EcucIntegerParamDef

atp.Status=draft

**Name** IdsMInternalEventId [ECUC\_IdsM\_00033]

<span id="page-89-1"></span>module.

**Tags:**

false

atp.Status=draft

**Description** The external security event ID which is reported to the sink. There are

0xFFFF is considered an invalid ID

**Pre-compile time** X All Variants

This number is calculated internally and shall not be configured manually. This parameter is only available to publish the result of this calculation. Applications using IdsM APIs shall not rely on the value of this parameter. Instead, they shall use the symbolic name value.

**Link time** – **Post-build time** –

**Description** Consecutive number used internally as an identifier by the IdsM

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

90 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

<span id="page-89-0"></span>two different value ranges depending on the referencing module:

Standarized SEv ID is defined by the AUTOSAR specification. This ID is usually derived from the SecXT. Standard ID range: 0x0000 - 0x8000

Generic User Event ID is defined by the user. Used when a SW-C / Application references the SEv. Generic ID range: 0x8000 - 0xFFFE.

**Parent Container** [IdsMEvent](#page-88-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parent Container** [IdsMEvent](#page-88-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535 **Default Value** 65535

**Scope / Dependency** scope: ECU

Manager

**Name** IdsMReportingModeFilter [ECUC\_IdsM\_00036]

is either:

**Tags:**

ERS

DETAILED

FILTERS

OFF

false

**Type** EcucEnumerationParamDef

atp.Status=draft

BRIEF\_BYPASSING\_FILT

DETAILED\_BYPASSING\_

**Description** The reporting mode filter defines the level of detail of the reporting.

<span id="page-90-0"></span>Whether SEv should be dropped, forwarded with context data or forwarded without context data. The parameter determines if the SEv

- dropped (OFF) - sent without context data (BRIEF) - sent with context data (DETAILED) - sent without context data, ignoring the rest of the filter chain (BRIEF\_BYPASSING\_FILTERS) - sent with context data ignoring the rest of the filter chain (DETAILED\_BYPASSING\_FILTERS)

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Pre-compile time** X All Variants

91 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

**Parent Container** [IdsMEvent](#page-88-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Value**

**Class**

**Range** BRIEF

Manager

**Name** IdsMSensorInstanceId [ECUC\_IdsM\_00031]

atp.Status=draft

<span id="page-91-2"></span>IdsM.

**Tags:**

false

**Name** IdsMSinkDem [ECUC\_IdsM\_00035]

**Tags:**

false

**Name** IdsMSinkIdsR [ECUC\_IdsM\_00034]

<span id="page-91-1"></span>**Tags:**

false

**Type** EcucBooleanParamDef

**Description** The QSEv will be sent to the IDS Reporter.

atp.Status=draft

**Type** EcucBooleanParamDef

atp.Status=draft

**Type** EcucIntegerParamDef

**Description** The instance ID of the sensor which reports security events to the

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** The QSEv will be sent to the Dem Module into a Security Event

<span id="page-91-0"></span>Memory (Sem) to persist it on the local ECU.

**Pre-compile time** X All Variants

92 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

If there is only one instance of a sensor, the default ID is 0.

**Parent Container** [IdsMEvent](#page-88-1)

**Multiplicity** 1

**Default Value** 0

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [IdsMEvent](#page-88-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [IdsMEvent](#page-88-1)

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Default Value** false

Manager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0..1 Adittional configuration parameters of a SEv when the

sensor is a SW-C or application.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Tags:**

atp.Status=draft

93 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

**Name** IdsMFilterChainRef [ECUC\_IdsM\_00030]

**Description** Reference to a configured IdsM filter chain.

atp.Status=draft

**Tags:**

**Type** Reference to IdsMFilterChain

false

false

**Container Name Multiplicity Scope / Dependency**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [IdsMEvent](#page-88-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[IdsMServiceInterface](#page-101-2)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[Options](#page-101-2)

**Class**

Manager

IdsMSensorInstanceId: EcucIntegerParamDef

IdsMInternalEventId: EcucIntegerParamDef

IdsMEventMaxContextDataSize: EcucIntegerParamDef

OFF: EcucEnumerationLiteralDef

IdsMSinkDem: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

DETAILED: EcucEnumerationLiteralDef

DETAILED\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

> IdsMAdditionalParameterOption: EcucEnumerationParamDef defaultValue = None lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 1500 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

+parameter

+parameter

+parameter

+literal

+parameter

+parameter

**Figure 10.7: IdsM event overview**

94 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

IdsMExternalEventId: EcucIntegerParamDef

IdsMSinkIdsR: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

IdsMReportingModeFilter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMServiceInterfaceOptions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChainRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMFilterChain: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65534 lowerMultiplicity = 1 upperMultiplicity = 1

+destination

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+reference

+parameter

+parameter

+parameter

+subContainer

Manager

AUTOSAR CP R20-11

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

OFF: EcucEnumerationLiteralDef

BRIEF: EcucEnumerationLiteralDef

DETAILED: EcucEnumerationLiteralDef

BRIEF\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

<span id="page-94-2"></span>DETAILED\_BYPASSING\_FILTERS: EcucEnumerationLiteralDef

+literal

**Figure 10.8: IdsM reporting mode filter overview**

**Description** Configuration of the PDU references used to send the events data.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

95 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

+literal

+literal

+literal

+literal

<span id="page-94-0"></span>**10.1.14 IdsMReportingModeFilter**

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

+parameter

**SWS Item** [ECUC\_IdsM\_00018]

**Tags:**

false

atp.Status=draft

**Parent Container** [IdsMConfiguration](#page-78-1)

**Container Name** IdsMPdus

<span id="page-94-1"></span>**10.1.15 IdsMPdus**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMReportingModeFilter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

Manager

If the total size of the QSEv's data to be transmitted fits in a single frame of the underlying bus, the IF PDU is

If the total size of the QSEv's data to be transmitted is bigger than the size of a single frame of the underlying

> IdsMIfTxPduHandleId: EcucIntegerParamDef

IdsMIfTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMTpTxPduHandleId: EcucIntegerParamDef

IdsMTpTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+destination

min = 0 max = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

**Included Containers**

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMPdus: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-95-0"></span>**10.1.16 IdsMIfTxPdu**

+subContainer

**Container Name Multiplicity Scope / Dependency**

[IdsMIfTxPdu](#page-95-1) 0..1 IF PDU used to transmit a QSEv via the PduR to the IdsR.

used.

**Tags:**

**Tags:**

IdsMIfTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IdsMTpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**SWS Item** [ECUC\_IdsM\_00040]

+subContainer

atp.Status=draft [IdsMTpTxPdu](#page-97-1) 0..1 TP PDU used to transmit a QSEv via the PduR to the IdsR.

atp.Status=draft

+parameter

+reference

+reference

<span id="page-95-1"></span>**Figure 10.9: IdsM Pdus overview**

96 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

+parameter

bus, the TP PDU is used.

Manager

AUTOSAR CP R20-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

**Container Name** IdsMIfTxPdu **Parent Container** [IdsMPdus](#page-94-2)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 0 **Default Value** 0

**Scope / Dependency** scope: ECU

**Parent Container** [IdsMIfTxPdu](#page-95-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Parent Container** [IdsMIfTxPdu](#page-95-1)

**Multiplicity**

**Multiplicity**

**Description** IF PDU used to transmit a QSEv via the PduR to the IdsR.

**Link time** – **Post-build time** –

**Description** IdsM does not use this parameter, content will be ignored.

**Tags:**

false

atp.Status=draft

**Name** IdsMIfTxPduHandleId [ECUC\_IdsM\_00041]

atp.Status=draft

**Tags:**

false

**Name** IdsMIfTxPduRef [ECUC\_IdsM\_00042]

**Tags:**

false

atp.Status=draft

If the total size of the QSEv's data to be transmitted fits in a single

frame of the underlying bus, the IF PDU is used.

**Pre-compile time** X All Variants

The existence of this parameter is needed by PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Reference to the IF PDU used for transmission of the QSEvs.

97 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Manager

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** TP PDU used to transmit a QSEv via the PduR to the IdsR.

**Link time** – **Post-build time** –

**Description** IdsM does not use this parameter, content will be ignored.

**Pre-compile time** X All Variants

The existence of this parameter is needed by PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

98 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

<span id="page-97-1"></span>If the total size of the QSEv's data to be transmitted is bigger than the size of a single frame of the underlying bus, the TP PDU is used.

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 0 **Default Value** 0

**Scope / Dependency** scope: ECU

**Parent Container** [IdsMTpTxPdu](#page-97-1)

**Multiplicity**

**Multiplicity**

<span id="page-97-0"></span>**10.1.17 IdsMEventTpTxPdu**

**SWS Item** [ECUC\_IdsM\_00043]

**Tags:**

false

atp.Status=draft

**Name** IdsMTpTxPduHandleId [ECUC\_IdsM\_00044]

atp.Status=draft

**Tags:**

false

**Container Name** IdsMTpTxPdu **Parent Container** [IdsMPdus](#page-94-2)

**Scope / Dependency** scope: ECU

**Class**

Manager

**Name** IdsMTpTxPduRef [ECUC\_IdsM\_00045]

atp.Status=draft

**Tags:**

false

**Description** Reference to the TP PDU used for transmission of the QSEvs.

**Link time** – **Post-build time** –

**Description** Configuration of the event buffers and context data buffers used by

[IdsMContextDataBuffer](#page-99-1) 0..65535 Buffer that is reserved to store the context data of SEvs.

atp.Status=draft

atp.Status=draft

99 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

data.

**Tags:**

**Tags:**

Depending on the type of SEv that is processed, there can be significant differences in sizes of the context

**Pre-compile time** X All Variants

**Parent Container** [IdsMTpTxPdu](#page-97-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-98-0"></span>**10.1.18 IdsMBufferConfiguration**

**SWS Item** [ECUC\_IdsM\_00019] **Container Name** IdsMBufferConfiguration **Parent Container** [IdsMConfiguration](#page-78-1)

<span id="page-98-1"></span>IdsM.

**Tags:**

**Container Name Multiplicity Scope / Dependency**

atp.Status=draft

[IdsMEventBuffers](#page-100-3) 1 Buffers used to store the SEvs.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Value**

**Class**

Manager

IdsMContextDataBufferSize: EcucIntegerParamDef

IdsMNumberOfContextDataBuffers: EcucIntegerParamDef

IdsMNumberOfEventBuffers: EcucIntegerParamDef

min = 1 max = 1500 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

<span id="page-99-1"></span>Depending on the type of SEv that is processed, there can be

significant differences in sizes of the context data.

**Pre-compile time** X All Variants

100 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

IdsMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IdsMBufferConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-99-0"></span>**10.1.19 IdsMContextDataBuffer**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_IdsM\_00046] **Container Name** IdsMContextDataBuffer **Parent Container** [IdsMBufferConfiguration](#page-98-1)

**Tags:**

false

atp.Status=draft

+subContainer

IdsMContextDataBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

IdsMEventBuffers: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.10: IdsM buffer configuration overview**

**Description** Buffer that is reserved to store the context data of SEvs.

**Link time** – **Post-build time** –

+subContainer

+subContainer

Manager

**Name** IdsMContextDataBufferSize [ECUC\_IdsM\_00047]

**Description** Size of the context data buffer in bytes. It is recommended to configure

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** IdsMNumberOfContextDataBuffers [ECUC\_IdsM\_00048]

**Description** The number of buffers with the configured buffer size specified in

**Pre-compile time** X All Variants

101 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-100-3"></span>**Link time** – **Post-build time** –

<span id="page-100-2"></span>buffers with an appropriate size depending on the configured SEvs.

<span id="page-100-1"></span>IdsMContextDataBufferSize. It is recommended to configure an appropriate number of buffers depending on the configured SEvs.

**Parent Container** [IdsMContextDataBuffer](#page-99-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 1500

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-100-0"></span>**10.1.20 IdsMEventBuffers**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IdsM\_00049] **Container Name** IdsMEventBuffers **Parent Container** [IdsMBufferConfiguration](#page-98-1)

**Parent Container** [IdsMContextDataBuffer](#page-99-1)

**Type** EcucIntegerParamDef

**Tags:**

false

atp.Status=draft

**Tags:**

false

atp.Status=draft

Manager

**Description** Buffers used to store the SEvs.

**Parent Container** [IdsMEventBuffers](#page-100-3)

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

<span id="page-101-0"></span>**10.1.21 IdsMServiceInterfaceOptions**

**Parent Container** [IdsMEvent](#page-88-1)

**SWS Item** [ECUC\_IdsM\_00037]

**Container Name** IdsMServiceInterfaceOptions

**Tags:**

**Tags:**

<span id="page-101-1"></span>atp.Status=draft

**Name** IdsMNumberOfEventBuffers [ECUC\_IdsM\_00050]

**Description** The number of event buffers used to store the SEvs.

configured SEvs.

atp.Status=draft

**Tags:**

false

**Type** EcucIntegerParamDef

Upper bound of parallel processed SEvs.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Adittional configuration parameters of a SEv when the sensor is a

102 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

<span id="page-101-2"></span>SW-C or application.

atp.Status=draft

The suggested number of buffers can be calculated as follows:

IdsMNumberOfBuffers = Number of Aggregation Filter Instances +

Number of Aggregation Filter Instances = The number of configured SEvs that use a filter chain that contains an aggregation filter.

Upper bound of parallel processed SEvs = 10% of the number of

Manager

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** Count

**Default Value** [None](#page-102-1)

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Parent Container** [IdsMServiceInterfaceOptions](#page-101-2)

**Tags:**

<span id="page-102-1"></span>None

false

**Type** EcucEnumerationParamDef

atp.Status=draft

CountTimestamp

**Pre-compile time** X All Variants

**Description** In addition to the optional context data the Service Port Interface can

<span id="page-102-0"></span>be extended by the following parameters: - None: No extensions - Count: Additionally a count can be passed. This value is used as an

initialization counter for the corresponding SEv. - Count and Timestamp: Additionally to the count a timestamp can be passed.

IdsMTimeStampOption is configured to enable timestamps.

**Tags:**

**Tags:**

**Tags:**

**Pre-compile time** X All Variants

103 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

**Link time** – **Post-build time** –

atp.Status=draft

atp.Status=draft

atp.Status=draft

Note: The timestamp option depends on whether

**Link time** – **Post-build time** –

**Name** IdsMAdditionalParameterOption [ECUC\_IdsM\_00039]

**Multiplicity**

**Multiplicity**

Manager

**Name** IdsMEventMaxContextDataSize [ECUC\_IdsM\_00038]

**Description** Maximum number of bytes used by the IdsM and the RTE when

forwarding context data of the corresponding security event.

amount of bytes defined for transmission of the context data.

parameter is not necessary and will be ignored.

**Pre-compile time** X All Variants

**[SWS\_IdsM\_CONSTR\_00002]** dThis section lists configuration constraints for the [IdsM](#page-7-2) Module. Instances of the container [IdsMFilterChain](#page-79-1) always require to have at least one filter configured ([IdsMBlockStateFilter](#page-81-1), [IdsMForwardEveryNth-](#page-84-3)

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-9-5) SWS BSW General].

104 of 104 Document ID 977: AUTOSAR\_SWS\_IntrusionDetectionSystemManager

[Filter](#page-84-3), [IdsMEventAggregationFilter](#page-85-1), [IdsMEventThresholdFilter](#page-87-2)).

**Link time** – **Post-build time** –

This parameter is only used for SW-C use cases. This is the maximum

In case this is a Basic Software Module SEv, the configuration of this

**Parent Container** [IdsMServiceInterfaceOptions](#page-101-2)

**Tags:**

false

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value** 0

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

c*()*

**Range** 0 .. 1500

**Scope / Dependency** scope: local

<span id="page-103-0"></span>**10.2 Configuration Constraints**

<span id="page-103-1"></span>**10.3 Published Information**

atp.Status=draft

<span id="page-103-2"></span>Manager