**Document Title** Specification of Diagnostics for

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• General API rework • TP Plug-in interface

SecurityAccess

• Initial release

APIs

• Introduction of SoftwareCluster in

• Additional UDS services like

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 723

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 155

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 155

writing from the publisher.

[etary UDS TransportLayer](#page-18-1) . . . . . . . . . . . 19

[TransportLayer](#page-19-0) . . . . . . . . . . . . . . . . . . 20

[UDS TransportLayer](#page-20-0) . . . . . . . . . . . . . . . 21

[7.1.2.2.2 UDS message reception on a proprietary UDS](#page-19-0)

[7.1.2.2.3 UDS message transmission on a proprietary](#page-20-0)

[7.1.3 Parallel Client Handling Variants](#page-21-0) . . . . . . . . . . . . . . . . 22 [7.1.3.1 Definition of a Diagnostic Protocol](#page-21-1) . . . . . . . . . . 22 [7.1.3.2 Identifying a Diagnostic Client](#page-22-0) . . . . . . . . . . . . . 23

[7.1.3.3 Refusing incoming Diagnostic request and Cancella-](#page-23-0)

[7.1.4.4 Manufacturer and Supplier Permission Checks and](#page-30-0)

— AUTOSAR CONFIDENTIAL —

[7.1.3.4 Pseudo Parallel Concept](#page-24-0) . . . . . . . . . . . . . . . . 25 [7.1.3.5 Fully Parallel Concept](#page-25-0) . . . . . . . . . . . . . . . . . 26 [7.1.3.6 Protocol Prioritization and Cancellation](#page-26-0) . . . . . . . . 27 [7.1.3.7 Configurability of Protocol Priorities](#page-27-0) . . . . . . . . . . 28 [7.1.4 Request Validation/Verification](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.1.4.1 UDS request format checks](#page-28-1) . . . . . . . . . . . . . . 29 [7.1.4.2 Supported service checks](#page-28-2) . . . . . . . . . . . . . . . 29 [7.1.4.3 Session and Security Checks](#page-29-0) . . . . . . . . . . . . . 30

[7.1.2.2.4 Channel Notifications](#page-20-1) . . . . . . . . . . . . . . 21

[tion of Active Protocol](#page-23-0) . . . . . . . . . . . . . . . . . 24

[Confirmation](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-7-3) 8

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-1) 11

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-12-1) 13

[7 Functional specification](#page-16-0) 17

[7.1 Diagnostic service management](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 Overview](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.2 UDS Transport Layer](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2.1 DoIP](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2.2 Support of proprietary UDS Transport Layer](#page-18-0) . . . . . 19 [7.1.2.2.1 Initialization, Starting and Stopping of a propri-](#page-18-1)

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known Limitations](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 AUTOSAR Diagnostic Extract Template \(DEXT\)](#page-7-1) . . . . . . . . . . . . . 8 [1.2 Software Cluster](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 155

[7.1.4.5 Condition checks](#page-30-1) . . . . . . . . . . . . . . . . . . . . 31 [7.1.5 Assemble positive or negative response](#page-31-0) . . . . . . . . . . . . 32 [7.1.5.1 Positive Response](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [7.1.5.2 Negative Response](#page-31-2) . . . . . . . . . . . . . . . . . . . 32 [7.1.5.3 Suppression of Response](#page-32-0) . . . . . . . . . . . . . . . 33 [7.1.5.4 No Processing and no Response](#page-32-1) . . . . . . . . . . . 33 [7.1.5.5 Sending busy Responses](#page-32-2) . . . . . . . . . . . . . . . 33 [7.1.6 UDS service processing](#page-32-3) . . . . . . . . . . . . . . . . . . . . . 33 [7.1.6.1 Supported UDS Services](#page-33-0) . . . . . . . . . . . . . . . 34 [7.1.6.2 Common service processing items](#page-33-1) . . . . . . . . . . 34 [7.1.6.3 Service 0x10 – DiagnosticSessionControl](#page-34-0) . . . . . . 35 [7.1.6.4 Service 0x11 – ECUReset](#page-34-1) . . . . . . . . . . . . . . . 35 [7.1.6.5 Service 0x14 – ClearDiagnosticInformation](#page-35-0) . . . . . 36

[7.1.6.5.1 Clearing user-defined fault memory](#page-37-0) . . . . . . 38

[7.1.6.6.1 SF 0x01 – reportNumberOfDTCByStatusMask](#page-38-1) 39 [7.1.6.6.2 SF 0x02 – reportDTCByStatusMask](#page-38-2) . . . . . . 39

[Number](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40

[Number](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40

[MaskRecord](#page-39-2) . . . . . . . . . . . . . . . . . . . 40

[tusMask](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41

[shotRecordByDTCNumber](#page-40-1) . . . . . . . . . . . 41

[DataRecordByDTCNumber](#page-40-2) . . . . . . . . . . 41

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[7.1.6.6 Service 0x19 – ReadDTCInformation](#page-38-0) . . . . . . . . . 39

[7.1.6.6.3 SF 0x04 – reportDTCSnapshotRecordByDTC-](#page-39-0)

[7.1.6.6.4 SF 0x06 – reportDTCExtDataRecordByDTC-](#page-39-1)

[7.1.6.6.5 SF 0x07 – reportNumberOfDTCBySeverity-](#page-39-2)

[7.1.6.6.7 SF 0x17 – reportUserDefMemoryDTCBySta-](#page-40-0)

[7.1.6.6.8 SF 0x18 – reportUserDefMemoryDTCSnap-](#page-40-1)

[7.1.6.6.9 SF 0x19 – reportUserDefMemoryDTCExt-](#page-40-2)

[7.1.6.7 Service 0x22 – ReadDataByIdentifier](#page-40-3) . . . . . . . . . 41

[7.1.6.8 Service 0x27 – SecurityAccess](#page-42-0) . . . . . . . . . . . . 43 [7.1.6.9 Service 0x28 – CommunicationControl](#page-43-0) . . . . . . . . 44 [7.1.6.10 Service 0x2E – WriteDataByIdentifier](#page-44-0) . . . . . . . . 45 [7.1.6.11 Service 0x31 – RoutineControl](#page-44-1) . . . . . . . . . . . . 45 [7.1.6.12 Service 0x34 – RequestDownload](#page-45-0) . . . . . . . . . . 46 [7.1.6.13 Service 0x35 – RequestUpload](#page-45-1) . . . . . . . . . . . . 46 [7.1.6.14 Service 0x36 – TransferData](#page-45-2) . . . . . . . . . . . . . 46 [7.1.6.15 Service 0x37 – RequestTransferExit](#page-46-0) . . . . . . . . . 47 [7.1.6.16 Service 0x3E – TesterPresent](#page-46-1) . . . . . . . . . . . . . 47 [7.1.6.17 Service 0x85 – ControlDTCSetting](#page-46-2) . . . . . . . . . . 47

[7.2 Event memory management](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.2.1 Diagnostic Events](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.2.1.1 Definition](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . 49

— AUTOSAR CONFIDENTIAL —

4 of 155

[7.1.6.6.6 SF 0x14 – reportDTCFaultDetectionCounter](#page-39-3) . 40

[7.1.6.7.1 Internal DataIdentifiers](#page-41-0) . . . . . . . . . . . . . 42 [7.1.6.7.2 External DataIdentifiers](#page-41-1) . . . . . . . . . . . . . 42

[trolDTCSettings](#page-56-1) . . . . . . . . . . . . . . . . . 57

[7.2.1.2 Monitors](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2.1.3 Reporting](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.2.1.4 Debouncing](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51

> [7.2.1.4.1 Debounce algorithm initialization](#page-51-0) . . . . . . . . 52 [7.2.1.4.2 Counter-based debouncing](#page-51-1) . . . . . . . . . . . 52 [7.2.1.4.3 Time-based debouncing](#page-53-0) . . . . . . . . . . . . 54 [7.2.1.4.4 Debounce algorithm reset](#page-55-0) . . . . . . . . . . . 56 [7.2.1.4.5 Dependencies to enable conditions](#page-56-0) . . . . . . 57

> [7.2.4.1.1 Format](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . 62 [7.2.4.1.2 Groups](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63

> [7.2.4.5.1 Triggering for data storage](#page-64-1) . . . . . . . . . . . 65 [7.2.4.5.2 Storage of snapshot record data](#page-64-2) . . . . . . . . 65 [7.2.4.5.3 Storage of extended data](#page-65-0) . . . . . . . . . . . . 66

> [7.2.4.6.1 Locking of the DTC clearing process by an client](#page-66-0) 67 [7.2.4.6.2 Application permission to clear a DTC](#page-66-1) . . . . . 67 [7.2.4.6.3 DTC clearing triggered by application](#page-68-0) . . . . . 69

> > Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[7.2.4.2 Destination](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [7.2.4.3 EnableConditions](#page-63-1) . . . . . . . . . . . . . . . . . . . . 64 [7.2.4.4 StorageConditions](#page-63-2) . . . . . . . . . . . . . . . . . . . 64 [7.2.4.5 DTC related data](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65

[7.2.4.6 Clearing DTCs](#page-65-1) . . . . . . . . . . . . . . . . . . . . . 66

[7.2.4.7 Aging](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[7.3 Required Configuration](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[8.1 Type definitions](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.1.1 Diagnostic service management](#page-71-2) . . . . . . . . . . . . . . . . 72 [8.1.1.1 DiagnosticSessionType](#page-71-3) . . . . . . . . . . . . . . . . 72 [8.1.1.2 SecurityLevelType](#page-71-4) . . . . . . . . . . . . . . . . . . . 72 [8.1.1.3 MetaInfoKeyType](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [8.1.1.4 MetaInfoType](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [8.1.1.5 UDSResponseCodeType](#page-75-1) . . . . . . . . . . . . . . . 76 [8.1.1.6 ConfirmationStatusType](#page-76-0) . . . . . . . . . . . . . . . . 77 [8.1.1.7 DiagnosticProtocolType](#page-77-0) . . . . . . . . . . . . . . . . 78 [8.1.1.8 DiagnosticProtocolStatusType](#page-77-1) . . . . . . . . . . . . . 78 [8.1.1.9 ActivityTypeStatusType](#page-78-0) . . . . . . . . . . . . . . . . . 79 [8.1.1.10 DiagnosticProtocolIdentifierType](#page-78-1) . . . . . . . . . . . 79

[8 API specification](#page-71-0) 72

— AUTOSAR CONFIDENTIAL —

5 of 155

[7.2.1.4.6 Dependencies to UDS service 0x85 Con-](#page-56-1)

[7.2.2 DTC Status processing](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58 [7.2.2.1 Status processing](#page-57-1) . . . . . . . . . . . . . . . . . . . 58 [7.2.2.2 Status change notifications](#page-58-0) . . . . . . . . . . . . . . 59 [7.2.2.3 Indicators](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.2.3 Operation Cycles Management](#page-60-0) . . . . . . . . . . . . . . . . . 61 [7.2.4 Event memory](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.2.4.1 DTC Introduction](#page-61-1) . . . . . . . . . . . . . . . . . . . . 62

[8.1.1.11 DiagnosticProtocolExtendedStatusType](#page-79-0) . . . . . . . 80 [8.1.1.12 ControlDtcStatusType](#page-79-1) . . . . . . . . . . . . . . . . . 80 [8.1.2 Event memory management](#page-79-2) . . . . . . . . . . . . . . . . . . 80 [8.1.2.1 MonitorActionType](#page-79-3) . . . . . . . . . . . . . . . . . . . 80 [8.1.2.2 InitMonitorReasonType](#page-80-0) . . . . . . . . . . . . . . . . . 81 [8.1.2.3 OperationCycleStateType](#page-81-0) . . . . . . . . . . . . . . . 82 [8.1.2.4 IndicatorStatusType](#page-81-1) . . . . . . . . . . . . . . . . . . 82 [8.1.2.5 ClearFailedReasonType](#page-81-2) . . . . . . . . . . . . . . . . 82 [8.1.2.6 EventStatusByteType](#page-82-0) . . . . . . . . . . . . . . . . . . 83 [8.1.2.7 UdsStatusByteType](#page-82-1) . . . . . . . . . . . . . . . . . . 83 [8.1.2.8 SnapshotDataInfoType](#page-83-0) . . . . . . . . . . . . . . . . . 84 [8.1.2.9 SnapshotRecordUpdatedType](#page-83-1) . . . . . . . . . . . . . 84 [8.1.2.10 DTCStatusChangedType](#page-84-0) . . . . . . . . . . . . . . . 85

[8.2 Service Interfaces](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.2.1 Diagnostic service management](#page-84-2) . . . . . . . . . . . . . . . . 85 [8.2.1.1 DiagnosticProtocol](#page-84-3) . . . . . . . . . . . . . . . . . . . 85 [8.2.1.2 GenericUDSService](#page-86-0) . . . . . . . . . . . . . . . . . . 87 [8.2.1.3 ServiceValidation](#page-87-0) . . . . . . . . . . . . . . . . . . . . 88 [8.2.1.4 DataIdentifier](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [8.2.1.5 RoutineService](#page-91-0) . . . . . . . . . . . . . . . . . . . . . 92 [8.2.1.6 SecurityAccess](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [8.2.2 Event memory management](#page-96-0) . . . . . . . . . . . . . . . . . . 97 [8.2.2.1 DiagnosticMonitor](#page-96-1) . . . . . . . . . . . . . . . . . . . 97 [8.2.2.2 DiagnosticEvent](#page-97-0) . . . . . . . . . . . . . . . . . . . . 98 [8.2.2.3 DTCInformation](#page-99-0) . . . . . . . . . . . . . . . . . . . . . 100 [8.2.2.4 ClearDTC](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.2.2.5 EnableCondition](#page-101-0) . . . . . . . . . . . . . . . . . . . . 102 [8.2.2.6 StorageCondition](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [8.2.2.7 OperationCycle](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [8.2.2.8 Indicator](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . 105 [8.2.2.9 DataElement](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . 106

[8.3 C++ API Interfaces](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [8.3.1 UDS Transportlayer C++ Interfaces](#page-105-2) . . . . . . . . . . . . . . 106 [8.3.1.1 Provided C++ Interfaces](#page-105-3) . . . . . . . . . . . . . . . . 106 [8.3.1.1.1 Common Types for the UDS Transportlayer](#page-105-4)

[9 Sequence diagrams](#page-112-0) 113

— AUTOSAR CONFIDENTIAL —

6 of 155

[9.1 Sequence Diagramms of UDS Transport Layer Interaction](#page-112-1) . . . . . . . 113 [9.1.1 Lifecycle](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [9.1.2 UDS Request Processing](#page-115-0) . . . . . . . . . . . . . . . . . . . . 117 [9.1.3 UDS Response Transmission](#page-117-0) . . . . . . . . . . . . . . . . . . 119

[C++ Interfaces](#page-105-4) . . . . . . . . . . . . . . . . . . 106

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[8.3.1.1.2 Class UdsMessage](#page-106-0) . . . . . . . . . . . . . . . 107 [8.3.1.1.3 UdsMessage pointer definitions](#page-108-0) . . . . . . . . 109 [8.3.1.1.4 Class UdsTransportProtocolMgr](#page-108-1) . . . . . . . . 109 [8.3.1.1.5 Class UdsTransportProtocolHandler](#page-110-0) . . . . . . 111

[9.1.4 Channel Reestablishment](#page-119-0) . . . . . . . . . . . . . . . . . . . . 121

[10 Configuration specification](#page-121-0) 122

[A Mentioned Class Tables](#page-121-1) 122

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

7 of 155

<span id="page-7-0"></span>**1 Introduction and functional overview**

<span id="page-7-1"></span>**1.1 AUTOSAR Diagnostic Extract Template (DEXT)**

AUTOSAR Adaptive Diagnostic Management (DM).

DEXT [\[2\]](#page-9-3) is the configuration input to the [DM](#page-7-4).

<span id="page-7-2"></span>**1.2 Software Cluster**

(e.g. DoIP on TCP/IP port 13400).

<span id="page-7-3"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[3,](#page-9-4) AUTOSAR glossary].

<span id="page-7-9"></span><span id="page-7-8"></span>AA AUTOSAR Adaptive Application AP AUTOSAR Adaptive Platform

<span id="page-7-7"></span>CP AUTOSAR Classic Platform

**Abbreviation / Acronym: Description:**

ment.

8 of 155

This specification describes the functionality, API and the configuration for the

The [DM](#page-7-4) is an [UDS](#page-8-0) diagnostic implementation according to ISO 14229-1[\[1\]](#page-9-2) for the Autosar Adaptive Platform. Unless stated otherwise in this document, the [DM](#page-7-4) implements the functionality as defined in the ISO 14229-1[\[1\]](#page-9-2). Derivations, limitation, OEM or supplier-specific behaviour according to ISO 14229-1[\[1\]](#page-9-2) are described in this docu-

The AUTOSAR adaptive platform is able to be extended with new software packages without re-flashing the entire ECU. The individual software packages are described by *SoftwareCluster*s. To support the current approaches of diagnostic management (like

DM is intended to support an own diagnostic server instance per installed *SoftwareCluster*. All diagnostic server instances share a single TransportLayer instance

The glossary below includes acronyms and abbreviations relevant to the [DM](#page-7-4) module

<span id="page-7-6"></span>Channel An abstraction of a network specific communication channel. In

<span id="page-7-10"></span>DEXT AUTOSAR Diagnostic Extract, describing diagnostic configura-

— AUTOSAR CONFIDENTIAL —

<span id="page-7-4"></span>tion of an ECU DM AUTOSAR Adaptive Diagnostic Management

<span id="page-7-5"></span>DTC Diagnostic Trouble Code according to ISO 14229-1[\[1\]](#page-9-2)

Src-IP, Src-Port, Target-IP, Target-Port.

CAN networks a Channel can be identified via CAN identifier. In Ethernet networks a Channel might be defined by the quadruple

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

software updates), each *SoftwareCluster* have its own DiagnosticAddresses.

uniquely defines one ore more data elements (parameters) that

sponse to indicate the tester that a certain failure has occurred

can are used in diagnostics to read, write or control data.

<span id="page-8-6"></span>DID Data Identified according to ISO 14229-1[\[1\]](#page-9-2). This 16 bit value

MetaInfo Meta-Information in the form of a key-value map, which is given

<span id="page-8-13"></span>NRC Negative Response Code used by UDS in the diagnostic re-

<span id="page-8-9"></span>SID Service Identifier, identifying a diagnostic service according to

<span id="page-8-3"></span>Dcm Diagnostic Communication Manager (Module of the AUTOSAR

<span id="page-8-4"></span>DoIP Diagnostics over Internet Protocol (Communication protocol of

<span id="page-8-17"></span>Aging Unlearning/deleting of a no longer failed event/DTC after a de-

<span id="page-8-1"></span>Diagnostic Protocol Diagnostic Protocol is an ISO-14229 term, describing the diag-

<span id="page-8-11"></span>and the diagnostic server DTC group Uniquely identifies a set of [DTCs](#page-7-5). A DTC group is mapped to

<span id="page-8-16"></span>and OEM/supplier-specific. Extended Data Records Contains statistical data for a DTC. Extended data records are

<span id="page-8-2"></span>Event Uniquely identifies a fault path of the system. An application mon-

<span id="page-8-15"></span>Event memory The DM stores information about events in the event memory.

<span id="page-8-12"></span>GroupOfAllDTCs Identifies a special DTC group that contains all DTCs. This DTC

<span id="page-8-10"></span>Internally, Externally Definition of the support type of a SID by the DM. Internally mean-

— AUTOSAR CONFIDENTIAL —

service processor is used.

event memories.

• Active Diagnostic Request. • Elevated Session Level. • Elevated Security Access.

<span id="page-8-5"></span>VIN Vehicle Identification Number according to ISO-3779

Classic Platform)

<span id="page-8-7"></span>Active Protocol A [Diagnostic Protocol](#page-8-1) that has at least one of:

from DM to external service processors.

and the diagnostic request was not processed.

UDS, such as 0x14 ClearDiagnosticInformation

automotive electronics according to ISO-13400[\[4\]](#page-9-5))

fined number of operation cycles from event memory.

nostic conversation between a distinguishable diagnostic client

the range of valid DTCs. By providing a group of DTCs it is expressed that a certain operation is requested on all DTCs of that group. The DTC group definition is provided by ISO 14229-1[\[1\]](#page-9-2)

There can be multiple event memories, each keeping information independently from each other. Examples of the event memory is the UDS primary event memory or the up to 256 user-defined

group is identified by the DTC value 0xFFFFFF in 14229-1[\[1\]](#page-9-2) and contains by default all DTCs of a fault memory. It is present by

s processing is done by DM itself, Externally means an external

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

assigned to DTCs and maintained and stored by the DM.

itors the system and reports events to the DM.

default in the DM and requires no configuration.

<span id="page-8-14"></span>FDC Fault Detection Counter according to 14229-1[\[1\]](#page-9-2)

<span id="page-8-8"></span>SA Source Address of a UDS request

<span id="page-8-0"></span>UDS Unified Diagnostic Services

**Abbreviation / Acronym: Description:**

**Terms: Description:**

9 of 155

monitoring the correct functionality of a certain system part. The result of such a function check is reported to the DM in form of

tion, from a start point to a defined end point inside the application

related data. It is typically used by OEMs for after sales purposes,

tain point of time during fault detection. It is used to gain environ-

vant to deploy software on a machine. This includes the definition of applications, i.e. their executables, application manifests, communication and diagnostics. In the context of diagnostics a SoftwareCluster can be addressed individually by its own set of

with subfunctions 0x17, 0x18 and 0x19. It behaves as the primary event memory but contains data independent from the primary fault memory. It is used to store information that are relevant for

different purposes such as warranty or development.

<span id="page-9-10"></span>Monitor A monitor is a piece of software running within an application,

<span id="page-9-11"></span>Operation cycle An operation cycle is the execution of monitor within an applica-

<span id="page-9-12"></span>Primary event memory The primary event memory is used to store events and event

<span id="page-9-14"></span>Snapshot Record Set of measurement values stored in the fault memory at a cer-

SoftwareCluster A SoftwareCluster groups all AUTOSAR artifacts which are rele-

<span id="page-9-7"></span>diagnostic addresses. UDS service A diagnostic service as defined in ISO 14229-1[\[1\]](#page-9-2).

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-13"></span><span id="page-9-9"></span>UDS status byte Status byte as defined in ISO 14229-1[\[1\]](#page-9-2), based on DTC level. User-defined event memory The user-defined event memory is used by the UDS service 0x19

<span id="page-9-2"></span>[1] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

<span id="page-9-5"></span>[4] Road vehicles – Diagnostic communication over Internet Protocol (DoIP)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

containing information to repair the vehicle.

mental data information for occurred faults.

an diagnostic [event](#page-8-2).

run.

**Terms: Description:**

<span id="page-9-0"></span>**3 Related documentation**

lease 2013-03) <http://www.iso.org>

<span id="page-9-4"></span>[3] Glossary

10 of 155

<span id="page-9-3"></span>[2] Diagnostic Extract Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<http://www.iso.org>

AUTOSAR\_TPS\_DiagnosticExtractTemplate

<span id="page-9-6"></span>[5] General Specification of Adaptive Platform

AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-9-8"></span>[6] Specification of Log and Trace for Adaptive Platform

<span id="page-10-4"></span>[8] Road vehicles – Diagnostics on Controller Area Networks (CAN) – Part2: Network

<span id="page-10-5"></span>[9] Road vehicles – Unified diagnostic services (UDS) – Part 5: Unified diagnostic

<span id="page-10-6"></span>[10] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2:

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-9-6) SWS Gen-

Thus, the specification SWS BSW General shall be considered as additional and re-

This chapter describes known limitation of the [DM](#page-7-4) in respect to general claimed goals of the module. The nature of constraints can be a general exclusion of a certain domain / functionality or it can be that the provided standard has not yet integrated this

• *Software Cluster*/*Diagnostic Server instances* are supported by [DM](#page-7-4) interfaces but

**–** 0x0004 Vehicle announcement message/vehicle identification response

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

— AUTOSAR CONFIDENTIAL —

• OBD ISO 15031 and WWH OBD ISO 27145 is not supported by the [DM](#page-7-4).

• The following *DoIP payload types* are not supported by the [DM](#page-7-4):

**–** 0x0002 Vehicle identification request message with EID

**–** 0x0003 Vehicle identification request message with VIN

**–** 0x0001 Vehicle identification request message

services on Internet Protocol implementation (UDSonIP)

Network and transport layer requirements and services

<span id="page-10-3"></span>[7] Requirements on Diagnostic AUTOSAR\_SRS\_Diagnostic

layer services

<http://www.iso.org>

<http://www.iso.org>

<span id="page-10-0"></span>**3.2 Related specification**

eral], which is also valid for [DM](#page-7-4).

<span id="page-10-2"></span>**4.1 Known Limitations**

<span id="page-10-1"></span>**4 Constraints and assumptions**

functionality and will do so in future releases.

• *DoIP edge node* is not supported by the [DM](#page-7-4).

are not specified in detail.

message

11 of 155

quired specification for [DM](#page-7-4).

**–** 0x0007 Alive check request

**–** 0x0008 Alive check response

**–** 0x4001 DoIP entity status request

**–** 0x4002 DoIP entity status response

**–** 0x24 ReadScalingDataByIdentifier

**–** 0x2A ReadDataByPeriodicIdentifier

**–** 0x2C DynamicallyDefineDataIdentifier

**–** 0x2F InputOutputControlByIdentifier

**–** 0x38 RequestFileTransfer

**–** 0x86 ResponseOnEvent

**–** 0x28 CommunicationControl

a [UDS service](#page-9-7) according to ISO 14229-1[\[1\]](#page-9-2).

[DM](#page-7-4) does not support the [UDS service](#page-9-7).

**–** 0x87 LinkControl

**–** 0x11 ECUReset

DTCNumber)

Mask)

12 of 155

SService:

**–** 0x3D WriteMemoryByAddress

**–** 0x83 AccessTimingParameter

**–** 0x84 SecuredDataTransmission

**–** 0x4003 Diagnostic power mode information request

• The following [UDS services](#page-9-7) are not implemented by the [DM](#page-7-4):

**–** 0x8002 Diagnostic message positive acknowledgement

**–** 0x8003 Diagnostic message negative acknowledgement

• The following [UDS services](#page-9-7) are only supported with the interface GenericUD-

• Sub-functions of [UDS services](#page-9-7) are implemented according to ISO 14229-1[\[1\]](#page-9-2). Unless this document is not saying otherwise, the [DM](#page-7-4) implements the behavior of

• The UDS mirror event memory is not supported by the [DM](#page-7-4). As a result of this, the

**–** 0x19 with subfunction 0x0F (reportMirrorMemoryDTCByStatusMask)

— AUTOSAR CONFIDENTIAL —

**–** 0x19 with subfunction 0x10 (reportMirrorMemoryDTCExtDataRecordBy-

**–** 0x19 with subfunction 0x11 (reportNumberOfMirrorMemoryDTCByStatus-

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• The OBD/WWH OBD is not supported by the [DM](#page-7-4). As a result of this, the [DM](#page-7-4) does

**–** 0x19 with subfunction 0x05 (reportDTCStoredDataByRecordNumber)

**–** 0x19 with subfunction 0x13 (reportEmissionsOBDDTCByStatusMask)

**–** 0x19 with subfunction 0x55 (reportWWHOBDDTCWithPermanentStatus)

**–** 0x19 with subfunction 0x42 (reportWWHOBDDTCByMaskRecord)

• Event Memory: Variant handling at runtime for events/DTCs is not supported.

• Event Memory: Event displacement is not supported. The [DM](#page-7-4) stores for each

• Event Memory: Interface to read the number of event memory entries is not

• Event Memory: Internal configuration parameters and [DM](#page-7-4) values as extended

[DM](#page-7-4) is a service and therefore uses ara::com to communicate with applications. The [DM](#page-7-4) uses ara::log ([\[6\]](#page-9-8), Log and Trace) for logging and tracing purposes. [DM](#page-7-4) may use

The following tables reference the requirements specified in [\[7\]](#page-10-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

ment this means that this requirement is not fulfilled by this document.

• Event Memory: User controlled warning indicator bit is not supported.

• Security Access: "Delay on boot" mechanism is not supported.

• Event Memory: Details for combined events are not specified.

**–** 0x19 with subfunction 0x12 (reportNumberOfEmissionsOBDDTCByStatus-

not support the [UDS service](#page-9-7).

Mask)

DTC related data.

data are not supported.

<span id="page-12-0"></span>**5 Dependencies to other modules**

ara::per (Persistency) to store non-volatile data.

<span id="page-12-1"></span>**6 Requirements Tracing**

supported.

13 of 155

[\[SWS\\_DM\\_00374\]](#page-40-6)

[\[SWS\\_DM\\_00341\]](#page-30-2)

[\[SWS\\_DM\\_CONSTR\\_00082\]](#page-62-3)

[\[SWS\\_DM\\_00368\]](#page-32-4) [\[SWS\\_DM\\_00369\]](#page-32-5)

[\[SWS\\_DM\\_00365\]](#page-32-6) [\[SWS\\_DM\\_00366\]](#page-32-7)

[\[SWS\\_DM\\_00055\]](#page-61-5) [\[SWS\\_DM\\_00056\]](#page-61-6) [\[SWS\\_DM\\_00057\]](#page-61-7) [\[SWS\\_DM\\_00083\]](#page-63-3)

[\[SWS\\_DM\\_00011\]](#page-21-2) [\[SWS\\_DM\\_00012\]](#page-22-1) [\[SWS\\_DM\\_00016\]](#page-21-3) [\[SWS\\_DM\\_00041\]](#page-24-1) [\[SWS\\_DM\\_00042\]](#page-24-2) [\[SWS\\_DM\\_00043\]](#page-24-3) [\[SWS\\_DM\\_00044\]](#page-25-1) [\[SWS\\_DM\\_00045\]](#page-25-2) [\[SWS\\_DM\\_00046\]](#page-22-2) [\[SWS\\_DM\\_00047\]](#page-22-3) [\[SWS\\_DM\\_00048\]](#page-26-1) [\[SWS\\_DM\\_00049\]](#page-23-1) [\[SWS\\_DM\\_00051\]](#page-26-2) [\[SWS\\_DM\\_00052\]](#page-26-3) [\[SWS\\_DM\\_00180\]](#page-27-1) [\[SWS\\_DM\\_00182\]](#page-27-2) [\[SWS\\_DM\\_00183\]](#page-27-3) [\[SWS\\_DM\\_00184\]](#page-27-4) [\[SWS\\_DM\\_00185\]](#page-27-5) [\[SWS\\_DM\\_00258\]](#page-25-3) [\[SWS\\_DM\\_00259\]](#page-25-4) [\[SWS\\_DM\\_00277\]](#page-23-2) [\[SWS\\_DM\\_00278\]](#page-23-3) [\[SWS\\_DM\\_00279\]](#page-23-4) [\[SWS\\_DM\\_00280\]](#page-24-4) [\[SWS\\_DM\\_00281\]](#page-24-5) [\[SWS\\_DM\\_00282\]](#page-24-6) [\[SWS\\_DM\\_00290\]](#page-23-5)

[\[SWS\\_DM\\_00042\]](#page-24-2) [\[SWS\\_DM\\_00049\]](#page-23-1) [\[SWS\\_DM\\_00051\]](#page-26-2) [\[SWS\\_DM\\_00052\]](#page-26-3) [\[SWS\\_DM\\_00180\]](#page-27-1) [\[SWS\\_DM\\_00182\]](#page-27-2) [\[SWS\\_DM\\_00183\]](#page-27-3) [\[SWS\\_DM\\_00184\]](#page-27-4) [\[SWS\\_DM\\_00185\]](#page-27-5) [\[SWS\\_DM\\_00277\]](#page-23-2) [\[SWS\\_DM\\_00278\]](#page-23-3) [\[SWS\\_DM\\_00279\]](#page-23-4) [\[SWS\\_DM\\_00280\]](#page-24-4) [\[SWS\\_DM\\_00281\]](#page-24-5) [\[SWS\\_DM\\_00282\]](#page-24-6) [\[SWS\\_DM\\_00290\]](#page-23-5)

[\[SWS\\_DM\\_00002\]](#page-60-1) [\[SWS\\_DM\\_00003\]](#page-60-2) [\[SWS\\_DM\\_00004\]](#page-60-3) [\[SWS\\_DM\\_00169\]](#page-60-4) [\[SWS\\_DM\\_00192\]](#page-60-5) [\[SWS\\_DM\\_00216\]](#page-57-7)

[\[SWS\\_DM\\_00005\]](#page-17-2)

[\[SWS\\_DM\\_00197\]](#page-43-1)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Requirement Description Satisfied by**

fulfill ISO 14229-1 and ISO

sending a negative response

to continue processing

diagnostic tool requests

preemption/abortion

UDS service processors.

according to ISO 14229-1

— AUTOSAR CONFIDENTIAL —

<span id="page-13-0"></span>**[SRS\_Diag\_04168]** Adding of user-defined transport layers

<span id="page-13-7"></span>**[SRS\_Diag\_04169]** Provide an interface for external

<span id="page-13-8"></span>**[SRS\_Diag\_04178]** Support operation cycles

14 of 155

memory defined by ISO 14229-1

parallel with assigned priorities

<span id="page-13-6"></span>**[SRS\_Diag\_04010]** Ensure interaction in order to

<span id="page-13-5"></span>**[SRS\_Diag\_04016]** Support "Busy handling" by

0x78

<span id="page-13-4"></span>**[SRS\_Diag\_04020]** Suppress responses to

<span id="page-13-9"></span>**[SRS\_Diag\_04150]** Support the primary fault

<span id="page-13-2"></span>**[SRS\_Diag\_04167]** Conversation

<span id="page-13-3"></span>**[SRS\_Diag\_04019]** Confirm transmitting if complete

<span id="page-13-1"></span>**[SRS\_Diag\_04166]** Several tester conversations in

15031-5

AUTOSAR AP Release 17-10

[\[SWS\\_DM\\_00058\]](#page-61-3) [\[SWS\\_DM\\_00060\]](#page-61-4) [\[SWS\\_DM\\_00061\]](#page-38-3) [\[SWS\\_DM\\_00062\]](#page-38-4) [\[SWS\\_DM\\_00063\]](#page-39-4) [\[SWS\\_DM\\_00064\]](#page-62-1) [\[SWS\\_DM\\_00065\]](#page-62-2) [\[SWS\\_DM\\_00213\]](#page-57-2) [\[SWS\\_DM\\_00214\]](#page-57-3) [\[SWS\\_DM\\_00215\]](#page-57-4) [\[SWS\\_DM\\_00217\]](#page-57-5) [\[SWS\\_DM\\_00218\]](#page-57-6) [\[SWS\\_DM\\_00223\]](#page-58-2) [\[SWS\\_DM\\_00237\]](#page-69-1) [\[SWS\\_DM\\_00238\]](#page-69-2) [\[SWS\\_DM\\_00239\]](#page-69-3) [\[SWS\\_DM\\_00240\]](#page-69-4) [\[SWS\\_DM\\_00241\]](#page-69-5) [\[SWS\\_DM\\_00242\]](#page-69-6) [\[SWS\\_DM\\_00243\]](#page-69-7) [\[SWS\\_DM\\_00244\]](#page-38-5) [\[SWS\\_DM\\_00245\]](#page-38-6) [\[SWS\\_DM\\_00246\]](#page-39-5) [\[SWS\\_DM\\_00247\]](#page-39-6) [\[SWS\\_DM\\_00370\]](#page-39-7) [\[SWS\\_DM\\_00371\]](#page-39-8) [\[SWS\\_DM\\_00372\]](#page-40-4) [\[SWS\\_DM\\_00373\]](#page-40-5)

**Requirement Description Satisfied by**

related to diagnostic fault memory of ISO 14229-1

<span id="page-14-2"></span>**[SRS\_Diag\_04179]** Provide interfaces for diagnostic monitors.

internally

<span id="page-14-6"></span>**[SRS\_Diag\_04183]** Notify interested parties about

<span id="page-14-3"></span>**[SRS\_Diag\_04185]** Notify applications about the

<span id="page-14-4"></span>**[SRS\_Diag\_04186]** Notify applications about the

cycle

<span id="page-14-7"></span>**[SRS\_Diag\_04192]** Provide the ability to handle

15 of 155

<span id="page-14-9"></span>**[SRS\_Diag\_04194]** ClearDTC shall be accessible for applications

event specific enable and storage conditions

event status changes

clearing of an event

<span id="page-14-8"></span>**[SRS\_Diag\_04184]** No description [\[SWS\\_DM\\_00273\]](#page-65-4)

start or restart of an operation

<span id="page-14-5"></span>**[SRS\_Diag\_04188]** No description [\[SWS\\_DM\\_00013\]](#page-50-4) [\[SWS\\_DM\\_00014\]](#page-51-2)

<span id="page-14-1"></span>**[SRS\_Diag\_04191]** No description [\[SWS\\_DM\\_00118\]](#page-66-6) [\[SWS\\_DM\\_00119\]](#page-66-7)

— AUTOSAR CONFIDENTIAL —

<span id="page-14-0"></span>**[SRS\_Diag\_04180]** Process all UDS Services

AUTOSAR AP Release 17-10

[\[SWS\\_DM\\_00007\]](#page-48-2) [\[SWS\\_DM\\_00008\]](#page-48-3) [\[SWS\\_DM\\_00166\]](#page-50-2) [\[SWS\\_DM\\_00168\]](#page-50-3)

[\[SWS\\_DM\\_00090\]](#page-35-1) [\[SWS\\_DM\\_00091\]](#page-35-2) [\[SWS\\_DM\\_00092\]](#page-35-3) [\[SWS\\_DM\\_00104\]](#page-33-2) [\[SWS\\_DM\\_00116\]](#page-65-2) [\[SWS\\_DM\\_00117\]](#page-65-3) [\[SWS\\_DM\\_00144\]](#page-66-2) [\[SWS\\_DM\\_00145\]](#page-66-3) [\[SWS\\_DM\\_00146\]](#page-66-4) [\[SWS\\_DM\\_00147\]](#page-66-5) [\[SWS\\_DM\\_00159\]](#page-36-0) [\[SWS\\_DM\\_00160\]](#page-36-1) [\[SWS\\_DM\\_00161\]](#page-36-2) [\[SWS\\_DM\\_00162\]](#page-36-3) [\[SWS\\_DM\\_00163\]](#page-36-4) [\[SWS\\_DM\\_00164\]](#page-37-1) [\[SWS\\_DM\\_00165\]](#page-48-4) [\[SWS\\_DM\\_00229\]](#page-46-3) [\[SWS\\_DM\\_00230\]](#page-46-4) [\[SWS\\_DM\\_00231\]](#page-46-5) [\[SWS\\_DM\\_00232\]](#page-46-6) [\[SWS\\_DM\\_00233\]](#page-47-1)

[\[SWS\\_DM\\_00219\]](#page-58-3) [\[SWS\\_DM\\_00220\]](#page-58-4)

[\[SWS\\_DM\\_00066\]](#page-49-1) [\[SWS\\_DM\\_00067\]](#page-49-2)

[\[SWS\\_DM\\_00066\]](#page-49-1) [\[SWS\\_DM\\_00068\]](#page-49-3)

[\[SWS\\_DM\\_00015\]](#page-53-1) [\[SWS\\_DM\\_00017\]](#page-51-3) [\[SWS\\_DM\\_00018\]](#page-51-4) [\[SWS\\_DM\\_00019\]](#page-51-5) [\[SWS\\_DM\\_00020\]](#page-52-0) [\[SWS\\_DM\\_00021\]](#page-52-1) [\[SWS\\_DM\\_00022\]](#page-52-2) [\[SWS\\_DM\\_00023\]](#page-52-3) [\[SWS\\_DM\\_00024\]](#page-51-6) [\[SWS\\_DM\\_00025\]](#page-52-4) [\[SWS\\_DM\\_00026\]](#page-55-1) [\[SWS\\_DM\\_00028\]](#page-53-2) [\[SWS\\_DM\\_00029\]](#page-52-5) [\[SWS\\_DM\\_00030\]](#page-54-0) [\[SWS\\_DM\\_00031\]](#page-54-1) [\[SWS\\_DM\\_00032\]](#page-54-2) [\[SWS\\_DM\\_00033\]](#page-54-3) [\[SWS\\_DM\\_00034\]](#page-54-4) [\[SWS\\_DM\\_00035\]](#page-54-5) [\[SWS\\_DM\\_00036\]](#page-54-6) [\[SWS\\_DM\\_00037\]](#page-56-2) [\[SWS\\_DM\\_00038\]](#page-55-2) [\[SWS\\_DM\\_00039\]](#page-56-3) [\[SWS\\_DM\\_00040\]](#page-55-3) [\[SWS\\_DM\\_00085\]](#page-51-7) [\[SWS\\_DM\\_00086\]](#page-51-8) [\[SWS\\_DM\\_00087\]](#page-56-4) [\[SWS\\_DM\\_00088\]](#page-56-5)

[\[SWS\\_DM\\_00120\]](#page-67-0) [\[SWS\\_DM\\_00121\]](#page-67-1) [\[SWS\\_DM\\_00122\]](#page-36-5) [\[SWS\\_DM\\_00123\]](#page-67-2) [\[SWS\\_DM\\_00124\]](#page-67-3) [\[SWS\\_DM\\_00125\]](#page-67-4)

[\[SWS\\_DM\\_00072\]](#page-63-4) [\[SWS\\_DM\\_00074\]](#page-63-5) [\[SWS\\_DM\\_00078\]](#page-63-6) [\[SWS\\_DM\\_00079\]](#page-63-7)

[\[SWS\\_DM\\_00260\]](#page-68-1) [\[SWS\\_DM\\_00261\]](#page-68-2) [\[SWS\\_DM\\_00262\]](#page-68-3) [\[SWS\\_DM\\_00263\]](#page-68-4) [\[SWS\\_DM\\_00264\]](#page-68-5) [\[SWS\\_DM\\_00265\]](#page-68-6) [\[SWS\\_DM\\_00266\]](#page-68-7) [\[SWS\\_DM\\_00267\]](#page-68-8)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00089\]](#page-50-5)

**Requirement Description Satisfied by**

diagnostic services defined in

<span id="page-15-2"></span>**[SRS\_Diag\_04196]** UDS Service handling for all

<span id="page-15-6"></span>**[SRS\_Diag\_04197]** Clearing the user defined fault memory

internally

Requests

<span id="page-15-7"></span>**[SRS\_Diag\_04204]** Provide the current status of

<span id="page-15-10"></span>**[SRS\_Diag\_04206]** Support of ExtendedData Records

16 of 155

<span id="page-15-0"></span>**[SRS\_Diag\_04209]** Pseudo parallel client interaction

<span id="page-15-8"></span>**[SRS\_Diag\_04211]** Persistent storage of DTC status

according to ISO

<span id="page-15-1"></span>**[SRS\_Diag\_04210]** Fully parallel client interaction [\[SWS\\_DM\\_00011\]](#page-21-2)

and environmental data

<span id="page-15-4"></span>**[SRS\_Diag\_04199]** Provide a configurable UDS

not

<span id="page-15-3"></span>**[SRS\_Diag\_04203]** Common checks on all

related to session and security management of ISO 14229

service execution mechanism at runtime to decide if a UDS request shall be processed or

supported UDS Services

each warning indicator.

<span id="page-15-9"></span>**[SRS\_Diag\_04205]** Support of SnapshotRecords [\[SWS\\_DM\\_00151\]](#page-64-3) [\[SWS\\_DM\\_00152\]](#page-64-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-15-5"></span>**[SRS\_Diag\_04198]** Process all UDS Services

ISO 14229-2

AUTOSAR AP Release 17-10

[\[SWS\\_DM\\_00104\]](#page-33-2) [\[SWS\\_DM\\_00126\]](#page-46-7) [\[SWS\\_DM\\_00127\]](#page-32-8) [\[SWS\\_DM\\_00128\]](#page-45-3) [\[SWS\\_DM\\_00129\]](#page-33-3) [\[SWS\\_DM\\_00130\]](#page-33-4) [\[SWS\\_DM\\_00131\]](#page-45-4) [\[SWS\\_DM\\_00134\]](#page-45-5) [\[SWS\\_DM\\_00136\]](#page-45-6) [\[SWS\\_DM\\_00137\]](#page-45-7) [\[SWS\\_DM\\_00138\]](#page-45-8) [\[SWS\\_DM\\_00139\]](#page-45-9) [\[SWS\\_DM\\_00140\]](#page-43-2) [\[SWS\\_DM\\_00141\]](#page-46-8) [\[SWS\\_DM\\_00142\]](#page-46-9) [\[SWS\\_DM\\_00143\]](#page-46-10) [\[SWS\\_DM\\_00170\]](#page-40-7) [\[SWS\\_DM\\_00172\]](#page-41-2) [\[SWS\\_DM\\_00173\]](#page-41-3) [\[SWS\\_DM\\_00174\]](#page-41-4) [\[SWS\\_DM\\_00175\]](#page-41-5) [\[SWS\\_DM\\_00176\]](#page-41-6) [\[SWS\\_DM\\_00177\]](#page-41-7) [\[SWS\\_DM\\_00178\]](#page-40-8) [\[SWS\\_DM\\_00179\]](#page-42-1) [\[SWS\\_DM\\_00186\]](#page-44-2) [\[SWS\\_DM\\_00188\]](#page-44-3) [\[SWS\\_DM\\_00189\]](#page-44-4) [\[SWS\\_DM\\_00190\]](#page-44-5) [\[SWS\\_DM\\_00191\]](#page-44-6) [\[SWS\\_DM\\_00198\]](#page-43-3) [\[SWS\\_DM\\_00199\]](#page-43-4) [\[SWS\\_DM\\_00201\]](#page-44-7) [\[SWS\\_DM\\_00202\]](#page-44-8) [\[SWS\\_DM\\_00203\]](#page-44-9) [\[SWS\\_DM\\_00210\]](#page-44-10) [\[SWS\\_DM\\_00211\]](#page-44-11) [\[SWS\\_DM\\_00212\]](#page-45-10) [\[SWS\\_DM\\_00234\]](#page-34-2) [\[SWS\\_DM\\_00235\]](#page-34-3) [\[SWS\\_DM\\_00236\]](#page-42-2) [\[SWS\\_DM\\_00249\]](#page-42-3) [\[SWS\\_DM\\_00268\]](#page-34-4) [\[SWS\\_DM\\_00269\]](#page-35-4) [\[SWS\\_DM\\_00274\]](#page-21-4) [\[SWS\\_DM\\_00360\]](#page-35-5) [\[SWS\\_DM\\_00361\]](#page-35-6) [\[SWS\\_DM\\_00362\]](#page-42-4) [\[SWS\\_DM\\_00363\]](#page-31-3) [\[SWS\\_DM\\_00363\]](#page-31-3) [\[SWS\\_DM\\_00364\]](#page-31-4) [\[SWS\\_DM\\_00367\]](#page-32-9)

[\[SWS\\_DM\\_00193\]](#page-37-2) [\[SWS\\_DM\\_00195\]](#page-37-3)

[\[SWS\\_DM\\_00104\]](#page-33-2) [\[SWS\\_DM\\_00226\]](#page-34-5) [\[SWS\\_DM\\_00227\]](#page-34-6) [\[SWS\\_DM\\_00228\]](#page-34-7) [\[SWS\\_DM\\_00248\]](#page-34-8) [\[SWS\\_DM\\_00250\]](#page-42-5)

[\[SWS\\_DM\\_00105\]](#page-30-3) [\[SWS\\_DM\\_00106\]](#page-30-4) [\[SWS\\_DM\\_00107\]](#page-30-5) [\[SWS\\_DM\\_00108\]](#page-30-6) [\[SWS\\_DM\\_00286\]](#page-31-5) [\[SWS\\_DM\\_00287\]](#page-31-6) [\[SWS\\_DM\\_00288\]](#page-31-7) [\[SWS\\_DM\\_00289\]](#page-31-8)

[\[SWS\\_DM\\_00098\]](#page-28-3) [\[SWS\\_DM\\_00099\]](#page-28-4) [\[SWS\\_DM\\_00100\]](#page-28-5) [\[SWS\\_DM\\_00101\]](#page-29-1) [\[SWS\\_DM\\_00102\]](#page-29-2) [\[SWS\\_DM\\_00103\]](#page-29-3) [\[SWS\\_DM\\_00111\]](#page-30-7) [\[SWS\\_DM\\_00112\]](#page-31-9)

[\[SWS\\_DM\\_00221\]](#page-58-5) [\[SWS\\_DM\\_00222\]](#page-58-6)

[\[SWS\\_DM\\_00154\]](#page-65-5) [\[SWS\\_DM\\_00155\]](#page-65-6)

[\[SWS\\_DM\\_00148\]](#page-64-6) [\[SWS\\_DM\\_00150\]](#page-64-7)

[\[SWS\\_DM\\_00208\]](#page-37-4)

[\[SWS\\_DM\\_00252\]](#page-43-5)

[\[SWS\\_DM\\_00224\]](#page-58-7)

[\[SWS\\_DM\\_00153\]](#page-64-5)

[\[SWS\\_DM\\_00156\]](#page-65-7)

[\[SWS\\_DM\\_00011\]](#page-21-2)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

The [DM](#page-7-4) implements the two main building blocks of diagnostics: event memory management and diagnostic service handling. Technically both are distinct things handled

The diagnostic service management response handling basically resembles the functionality of the [Dcm](#page-8-3) BSW module of the AUTOSAR Classic platform. I.e. it is responsible for processing/dispatching of diagnostic services according to ISO 14229-1[\[1\]](#page-9-2).

• Correlating the diagnostic request to an existing UDS session (if already exists)

• Checking whether the diagnostic request is allowed within current session and

• If diagnostic request is NOT allowed, generate negative UDS response and send

• If diagnostic request is allowed, depending on [DM](#page-7-4)'s configuration and request

**–** either process the service internally within diagnostic service handling func-

**–** or process the service internally within event memory management function

**–** or hand it over for processing to an (external to [DM](#page-7-4)) Adaptive Application

The figure below depicts those processing steps and functional blocks of [DM](#page-7-4)'s diagnos-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• Receiving UDS diagnostic request messages from the network layer

• Extracting transport layer independent UDS information from it.

<span id="page-16-0"></span>**7 Functional specification**

<span id="page-16-1"></span>**7.1 Diagnostic service management**

in independent chapters.

security settings

it to the network layer

tion block of [DM](#page-7-4)

block of [DM](#page-7-4)

tic service management part.

<span id="page-16-2"></span>**7.1.1 Overview**

That means:

type,

17 of 155

**Diagnostic Service Handling**

Ethernet

<span id="page-17-0"></span>**7.1.2 UDS Transport Layer**

<span id="page-17-1"></span>**7.1.2.1 DoIP**

*[\(SRS\\_Diag\\_04168\)](#page-13-0)*

with ISO-13400[\[4\]](#page-9-5).

18 of 155

different UDS Transport Layers beside [DoIP](#page-8-4).

[DataIdentifier](#page-128-0).[representsVin](#page-128-1) set to true. c*()*

DoIP UDS Transport Protocol

DoIP

**Figure 7.1: Architecture Diagnostic Service Handling**

Currently the Adaptive Platform only supports Ethernet-based network technologies, which mandates support of [DoIP](#page-8-4)[\[4\]](#page-9-5). It is very likely, that upcoming releases of the [DM](#page-7-4) will also support CAN, CAN-FD, FR, ... networks. This is rather an architectural hint, to prepare enhancements of the [DM](#page-7-4). For future releases the [DM](#page-7-4) will support various /

<span id="page-17-2"></span>**[SWS\_DM\_00005] DoIP Support** d [DM](#page-7-4) shall implement/provide an UDS Transport Layer implementation on Ethernet compliant with ISO-13400[\[4\]](#page-9-5), also called [DoIP](#page-8-4). c

**[SWS\_DM\_00205] Providing the [VIN](#page-8-5) in DoIP protocol messages** d If the [DM](#page-7-4) needs to know [VIN](#page-8-5) to be able to react or answer on any DoIP message, it shall obtain it by using the method [Read](#page-89-1) of the service interface DataIdentifier with [Diagnostic-](#page-128-0)

Due to [\[SWS\\_DM\\_CONSTR\\_00207\]](#page-70-1) there is always one unique [DID](#page-8-6) defined to query the [VIN](#page-8-5) and due to [\[SWS\\_DM\\_CONSTR\\_00206\]](#page-70-2) there is a defined format for the [VIN](#page-8-5) allowing the [DM](#page-7-4) to identify and interpret the [VIN](#page-8-5) data service in a matter to be compliant

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Diagnostic Session Handling/Security Checks

Request Dispatching

Internal Processing

AUTOSAR AP Release 17-10

Diagnostic Application Diagnostic Application Diagnostic Application

<span id="page-18-0"></span>**7.1.2.2 Support of proprietary UDS Transport Layer**

**Layer**

[DM](#page-7-4) in the following order:

ize (see [\[SWS\\_DM\\_00319\]](#page-111-0))

tocolMgr (see [\[SWS\\_DM\\_00306\]](#page-108-2)) provided by [DM](#page-7-4). c*()*

[\[SWS\\_DM\\_00322\]](#page-111-1))

[\[SWS\\_DM\\_00323\]](#page-111-2))

ize has returned. c*()*

19 of 155

tor.

c*()*

dler, which shall be provided by [DM](#page-7-4) according to [\[SWS\\_DM\\_00315\]](#page-110-1).

Since there exist OEM specific UDS Transport Layers, the [DM](#page-7-4) supports a standardized C++ API, where custom/OEM specific UDS Transport Layers can be connected. This API is formally described in [8.3.1.](#page-105-2) Each proprietary Uds Transport Protocol implementation subclasses the abstract class UdsTransportProtocolHan-

<span id="page-18-1"></span>**7.1.2.2.1 Initialization, Starting and Stopping of a proprietary UDS Transport-**

**[SWS\_DM\_00329] Lifecycle management of an Uds Transport Protocol implementation** d The lifecycle of an Uds Transport Protocol implementation, which respects the standardized API as described in [8.3.1,](#page-105-2) shall be managed by the

• Creation of Uds Transport Protocol implementation by calling its construc-

• Initializing of Uds Transport Protocol implementation by calling Initial-

• Starting of Uds Transport Protocol implementation by calling Start (see

• Stopping of Uds Transport Protocol implementation by calling Stop (see

<span id="page-18-2"></span>**[SWS\_DM\_00330] Construction of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the specific constructor of the Uds Transport Protocol implementation, where the argument handler\_id is unique among all by [DM](#page-7-4) instantiated Uds Transport Protocol implementations and the transport\_protocol\_mgr is set to the reference of the instance of UdsTransportPro-

**[SWS\_DM\_00331] Initialization of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the Initialize (see [\[SWS\\_DM\\_00319\]](#page-111-0)) method of the Uds Transport Protocol implementation during startup/initialization phase, before

**[SWS\_DM\_00332] Starting of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the Start (see [\[SWS\\_DM\\_00322\]](#page-111-1)) method of the Uds Transport Protocol implementation during startup/initialization phase, before reporting ApplicationState.kRunning to the execution management and after call to Initial-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

reporting ApplicationState.kRunning to the execution management. c*()*

**[SWS\_DM\_00333] Stopping of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the Stop (see [\[SWS\\_DM\\_00323\]](#page-111-2)) method of each Uds Transport Protocol implementation, it has started, if it is switching to state Application-

**[SWS\_DM\_00340] Waiting for Stop confirmation** d After having called Stop method of any Uds Transport Protocol implementation, it shall wait for the corresponding HandlerStopped (see [\[SWS\\_DM\\_00314\]](#page-110-2)) callback with the related handler\_id,

<span id="page-19-1"></span>**[SWS\_DM\_00342] Indication of UDS message reception** d Uds Transport Protocol implementation shall call IndicateMessage ([\[SWS\\_DM\\_00309\]](#page-109-0)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-18-2))), as soon as it has at

<span id="page-19-3"></span>**[SWS\_DM\_00347] Channel identification in Indication** d Uds Transport Protocol implementation shall determine a distinct identifier to identify the network specific channel over which the UDS request has been received, which can be later used to

**[SWS\_DM\_00343] Acceptance of UDS message reception** d If the DM does not generally refuse the indicated request according to [7.1.3.3,](#page-23-0) it shall return a UdsMessageP-

**[SWS\_DM\_00344] Refusal of UDS message reception** d If the DM does generally refuse the indicated request according to [7.1.3.3,](#page-23-0) it shall return a UdsMessagePtr,

<span id="page-19-2"></span>**[SWS\_DM\_00345] Forwarding of UDS message** d If the Uds Transport Protocol implementation has populated the payload of the returned UdsMessagePtr with the entire UDS request payload starting from SID, it shall call HandleMessage ([\[SWS\\_DM\\_00311\]](#page-109-1)) on its UdsTransportProtocolMgr reference

**[SWS\_DM\_00346] Aborting of UDS message** d If the Uds Transport Protocol implementation has already called IndicateMessage (see [\[SWS\\_DM\\_00342\]](#page-19-1)), but is not willing to call HandleMessage (maybe due to errors receiving the entire/remaining UDS request), it shall notify DM by calling NotifyMessage-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

which does not own a valid UdsMessage object, but a nullptr instead. c*()*

((see [\[SWS\\_DM\\_00330\]](#page-18-2)) with the returned UdsMessagePtr as argument. c*()*

<span id="page-19-0"></span>**7.1.2.2.2 UDS message reception on a proprietary UDS TransportLayer**

least the following information of an incoming UDS request available:

• Type of the UDS target address (physical or functional)

deliver the UDS response to the source of the UDS request. c*()*

• Size of the entire UDS message starting from SID

State.kTerminating. c*()*

before it finally terminates the process. c*()*

• UDS source address of the request.

• UDS target address of the request.

tr, which owns a valid UdsMessage object. c*()*

c*()*

20 of 155

Failure ([\[SWS\\_DM\\_00310\]](#page-109-2)) on its UdsTransportProtocolMgr reference ((see

<span id="page-20-2"></span>**[SWS\_DM\_00348] Transmission of UDS response message** d DM shall send a diagnostic response UDS message to the same Uds Transport Protocol implementation, where it has received the UDS request message (see [\[SWS\\_DM\\_00345\]](#page-19-2)) by calling the Transmit (see [\[SWS\\_DM\\_00327\]](#page-112-2)) method of the Uds Transport Pro-

**[SWS\_DM\_00349] Reuse channel identifier of Indication** d DM shall set the argument channel\_id in the Transmit call to the same value as in the Indication of the

**[SWS\_DM\_00350] Confirmation of UDS message transmission** d When the Uds Transport Protocol implementation has a final feedback of the network layer, whether the UDS message triggered for transmission (see [\[SWS\\_DM\\_00348\]](#page-20-2)) could be sent on the network or not, it shall notify DM by calling TransmitConfirmation ([\[SWS\\_DM\\_00312\]](#page-109-3)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-18-2)) setting the message argument to the message parameter of the

**[SWS\_DM\_00351] Confirmation Result** d When the the network layer was able to send the UDS response message to the network, the result argument in the TransmitConfirmation shall be set to kTransmitOk, otherwise to kTransmitFailed.

Each incoming UDS request message is assigned an exact Uds Transport Protocol implementation specific Channel. With the normal request/reply paradigm in diagnostics, the UDS response message is sent out at the same Channel, from which the UDS request has been received. Therefore the Channel identifier is given to the [DM](#page-7-4) in IndicateMessage (see [\[SWS\\_DM\\_00309\]](#page-109-0)) in the form of parameter global\_channel\_id. The [Channel](#page-7-6) part from this parameter is then used in the

There are use cases, where a diagnostic request might be answered deferred after the restart of the [DM](#page-7-4). The UDS service for ECU reset is a candidate for such a requirement.

**[SWS\_DM\_00356] Requesting Notification of a channel reestablishment** d The [DM](#page-7-4) shall call the NotifyReestablishment (see [\[SWS\\_DM\\_00326\]](#page-112-3)) method of a Uds Transport Protocol implementation, with the parameter channel\_id set to the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

identifier of the [Channel](#page-7-6), where it needs a re-establishment notification. c*()*

<span id="page-20-0"></span>**7.1.2.2.3 UDS message transmission on a proprietary UDS TransportLayer**

[\[SWS\\_DM\\_00330\]](#page-18-2)) with the returned UdsMessagePtr as argument. c*()*

corresponding UDS request message (see [\[SWS\\_DM\\_00347\]](#page-19-3)). c*()*

corresponding response in Transmit (see [\[SWS\\_DM\\_00327\]](#page-112-2)).

<span id="page-20-3"></span>The upcoming requirements shall cover this use case.

tocol implementation. c*()*

c*()*

21 of 155

Transmit call ([\[SWS\\_DM\\_00348\]](#page-20-2)). c*()*

<span id="page-20-1"></span>**7.1.2.2.4 Channel Notifications**

**[SWS\_DM\_00357] Validity/lifetime of a Notification Request** d A notification request registered at a Uds Transport Protocol implementation according to [\[SWS\\_DM\\_00356\]](#page-20-3) is valid only for the next call to Start until the following call to

**[SWS\_DM\_00358] Notification of a channel reestablishment** d Uds Transport Protocol implementation shall call ChannelReestablished on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-18-2)) setting the global\_channel\_id argument to the tuple consisting of its own handler\_id and the ChannelID it has received in NotifyReestablishment (see [\[SWS\\_DM\\_00356\]](#page-20-3)) once, in case it detects, that the underlying network [Channel](#page-7-6) represented by Chan-

**[SWS\_DM\_00359] Persistent Storage of Notification Request** d Uds Transport Protocol implementation shall store the notification request (see [\[SWS\\_DM\\_00356\]](#page-20-3))

There are generally various approaches for a server (which the [DM](#page-7-4) implements) how to handle parallel/concurrent client requests. The ISO 14229-1[\[1\]](#page-9-2) does not prescribe a certain approach, because different variants of parallelism also require different amount of resources available within an ECU. Since the ISO 14229-1 also needs to support ECUs which are low on resources, it allows for greater flexibility in terms of

**[SWS\_DM\_00011] Selectability of parallelism concept** d [DM](#page-7-4) shall allow, that it can be configured, whether [DM](#page-7-4) supports fully parallel client concept [\(7.1.3.5\)](#page-25-0) or pseudo parallel client concept [\(7.1.3.4\)](#page-24-0). c*[\(SRS\\_Diag\\_04166,](#page-13-1)*

**[SWS\_DM\_00016] Configurable number of supported parallel Diagnostic Clients** d [DM](#page-7-4) shall provide a configuration parameter, how many parallel Diagnostic Clients it shall support. This parameter is valid for both parallelism concepts. c

The parallelism in this context is based on the notion of a [Diagnostic Protocol](#page-8-1), which is a term introduced with ISO 14229-1[\[1\]](#page-9-2). A diagnostic protocol depicts a con-

**[SWS\_DM\_00274] Definition of an active diagnostic protocol** d The [DM](#page-7-4) shall con-

— AUTOSAR CONFIDENTIAL —

• if a diagnostic request of a distinct Diagnostic Client is executed within **default session**, the [diagnostic protocol](#page-8-1) is active from start of the diagnostic re-

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-21-4"></span>versation between a distinct diagnostic client and the diagnostic server.

sider a [diagnostic protocol](#page-8-1) as active in the following cases:

persistently, to be able to fulfill the notification even after a DM restart. c*()*

Stop of this Uds Transport Protocol implementation. c*()*

nelID is getting available again. c*()*

<span id="page-21-0"></span>**7.1.3 Parallel Client Handling Variants**

<span id="page-21-3"></span>*[SRS\\_Diag\\_04209,](#page-15-0) [SRS\\_Diag\\_04210\)](#page-15-1)*

<span id="page-21-1"></span>**7.1.3.1 Definition of a Diagnostic Protocol**

<span id="page-21-2"></span>supported parallelism.

*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

22 of 155

quest (reception at [DM](#page-7-4)) until [DM](#page-7-4) has sent out the final positive or negative re-

• if a Diagnostic Client has entered a **non-default session**, the [diagnostic](#page-8-1) [protocol](#page-8-1) is active from start of the non-default session until this non-default session has ended. I.e. in non-default session a [Diagnostic Protocol](#page-8-1) is

<span id="page-22-2"></span>**[SWS\_DM\_00046] Each [Diagnostic Protocol](#page-8-1) has own session resources** d [DM](#page-7-4) shall provide each [Active Protocol](#page-8-7) with its own and independently managed diag-

<span id="page-22-3"></span>**[SWS\_DM\_00047] Each [Diagnostic Protocol](#page-8-1) has own security-level resources** d [DM](#page-7-4) shall provide each [Active Protocol](#page-8-7) with its own- and independently-

For the [DM](#page-7-4) to identify to which [Diagnostic Protocol](#page-8-1) a diagnostic request belongs, it has to exactly identify and distinguish between requests of different clients. A diagnostic client has basically two address parts which together serve for its unique

• The UDS source address (SA) in the clients/testers request which represent a

• The technology/transport layer specific/dependent network endpoint source address, from which the request from the client originates. In Ethernet-based networks this typically is an IP-address/port number pair, while in CAN networks it is the CAN identifier of the CAN-TP message used by the client. In UDS on CAN (ISO ISO-15765-2[\[8\]](#page-10-4)) contrary to DoIP, the SA is not explicitly transmitted, but directly deduced from the CAN identifier of the CAN-TP message. That means on CAN we do not have two separate address parts, only the network endpoint

The side effect of this is that from the viewpoint of [DM](#page-7-4), which supports parallel Diagnostic Clients, it is a perfectly valid scenario that two Diagnostic Clients with the same UDS [SA](#page-8-8) can be active in parallel if they originate from different/distinguishable network

**[SWS\_DM\_00012] DoIP configurable source address identification** d The DoIP

• Variant A: Only the source IP-address is used to identify the Diagnostic Client.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• Variant B: Source IP-address and port number are together used to identify the

transport layer implementation shall support two configuration variants:

nostic session, which can be any valid UDS session type. c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

active also across several diagnostic requests/responses.

sponse.

c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

identification:

<span id="page-22-1"></span>endpoints.

23 of 155

Diagnostic Client.

managed security-level. c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

technology/transport layer independent part.

source address part is used for identification.

<span id="page-22-0"></span>**7.1.3.2 Identifying a Diagnostic Client**

Note: Variant A is useful for a setup with exactly one tester software instance on the network node, which uses an arbitrary local port number on connect to the [DM](#page-7-4). In case this tester software sends a first request to the [DM](#page-7-4) and then disconnects and reconnects to send the second request. During reconnect the tester software uses a different local port. In this case it is explicitly NOT intended that the port number is used to identify the Diagnostic Client, otherwise from the viewpoint of [DM](#page-7-4) the 1st and the 2nd request

Opposite to this, variant B is useful for a setup where different logical tester software instances are located at the same network node, just differentiated by different local port numbers. In this setup it is necessary to use also the port number to identify the

<span id="page-23-0"></span>**7.1.3.3 Refusing incoming Diagnostic request and Cancellation of Active Pro-**

In the upcoming sections there are repeated requirements for the [DM](#page-7-4) to refuse an incoming request or to cancel an [Active Protocol](#page-8-7). How [DM](#page-7-4) shall accomplish this

**[SWS\_DM\_00049] Refusal of second diagnostic request from different diagnostic client with BusyRepeatRequest** d If a diagnostic request is already running and a second request from another diagnostic client can not be processed and the configuration parameter [DiagnosticCommonProps](#page-124-0).[responseOnSecond-](#page-125-0)[DeclinedRequest](#page-125-0) is TRUE, the [DM](#page-7-4) shall accept the second request and a negative response with NRC 0x21 (BusyRepeatRequest) shall be issued for the second request.

<span id="page-23-5"></span>**[SWS\_DM\_00290] Refusal of second diagnostic request from different diagnostic client without response** d If a diagnostic request is already running and a second request from another diagnostic client can not be processed and the configuration parameter [DiagnosticCommonProps](#page-124-0).[responseOnSecondDeclinedRequest](#page-125-0) is FALSE, the [DM](#page-7-4) shall accept and ignore the second request without a response. c

**[SWS\_DM\_00277] Cancellation of Active Protocol in case of External Service Processing** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-7) according to [\[SWS\\_DM\\_00051\]](#page-26-2), in case a diagnostic request is currently processed on this protocol by a service processor external to [DM](#page-7-4), [DM](#page-7-4) shall notify this external service processor, that the processing for this service shall be canceled according to [\[SWS\\_DM\\_00042\]](#page-24-2).

<span id="page-23-3"></span>**[SWS\_DM\_00278] Cancellation of Active Protocol in case of Internal Processing** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-7) according to [\[SWS\\_DM\\_00051\]](#page-26-2), in case a diagnostic request is currently processed on this protocol internally within [DM](#page-7-4), [DM](#page-7-4) shall abort started activity as far as possible. c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

would be assigned to different Diagnostic Client instances.

c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

Diagnostic Client.

**tocol**

<span id="page-23-1"></span>is generally described here:

c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-23-2"></span>*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-23-4"></span>24 of 155

**[SWS\_DM\_00279] Cancellation of Active Protocol before Response Transmission** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-7) according to [\[SWS\\_DM\\_00051\]](#page-26-2), in case a diagnostic request is currently processed on this protocol and response transmission has not yet been started, [DM](#page-7-4) shall skip sending any response. c

**[SWS\_DM\_00280] Cancellation of Active Protocol during Response Transmission** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-7) according to [\[SWS\\_DM\\_00051\]](#page-26-2), in case a diagnostic request is currently processed on this protocol and diagnostic response transmission has already been started, [DM](#page-7-4) shall gracefully abort transmission to the network layer. (What gracefully means depends on the UDS transport protocol in use for the canceled protocol. In DoIP, which uses TCP it typically means a

<span id="page-24-5"></span>**[SWS\_DM\_00281] Cancellation of Active Protocol in Non-Default Session** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-7) according to [\[SWS\\_DM\\_00051\]](#page-26-2), in case the protocol is in non-default session state, [DM](#page-7-4) shall reset protocol to default-session state and update the field [Status](#page-85-0) in DiagnosticProtocol. c*[\(SRS\\_Diag\\_04167,](#page-13-2)*

<span id="page-24-6"></span>**[SWS\_DM\_00282] Handling of CurrentActiveProtocols** d The [DM](#page-7-4) shall remove a canceled diagnostic protocol from the field CurrentActiveProtocols of the ser-

<span id="page-24-2"></span>**[SWS\_DM\_00042] Canceling external service processors** d External service processors, which are connected via service interfaces, which are described in **??** shall be canceled by call to Cancel() if the corresponding service interface provides this method. [DM](#page-7-4) shall not wait for the return of the method (i.e. not wait for result of the ara::com::Future becoming available) as the Cancel() is only an asynchronous noti-

The characteristic of this parallelism concept is, that there is only a real parallelism as long as no Diagnostic Client switches to a non-default session. At the point in time one Diagnostic Client has switched to a non-default session, requests of other diagnostic clients (other [Diagnostic Protocol](#page-8-1)s) get rejected with the exception if the new request maps to a protocol, which has a higher priority than the current [Active Protocol](#page-8-7). This characteristic of the 'pseudo parallel concept' means, that the diagnostic session state is not an individual state per diagnostic client (protocol), but it becomes a **global state for the entire [DM](#page-7-4)** (and therefore typically the whole

<span id="page-24-1"></span>**[SWS\_DM\_00041] Behavior according to ISO Multiple client handling flow** d In 'pseudo parallel concept' the [DM](#page-7-4) shall follow the request handling flow of Figure J.2 in

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

vice interface DiagnosticStatus. c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

TCP-ABORT/TCP-CLOSE) c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-24-4"></span>*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

fication. c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-24-0"></span>**7.1.3.4 Pseudo Parallel Concept**

<span id="page-24-3"></span>ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

*[SRS\\_Diag\\_04166\)](#page-13-1)*

ECU).

25 of 155

**[SWS\_DM\_00043] Request refusal in case of no resources** d In 'pseudo parallel concept', if no [Diagnostic Protocol](#page-8-1) is available, because the maximal configured number of parallel [Active Protocol](#page-8-7)s is already reached and no cancellation according to [\[SWS\\_DM\\_00051\]](#page-26-2) applies, the [DM](#page-7-4) shall refuse newly incoming request ac-

<span id="page-25-1"></span>**[SWS\_DM\_00044] Request refusal in case of non-default session active** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-8-7), which has switched to a non-default session (and the entire [DM](#page-7-4) is therefore in non-default session), the [DM](#page-7-4) shall refuse newly incoming request from different client according to [\[SWS\\_DM\\_00049\]](#page-23-1) and [\[SWS\\_DM\\_00290\]](#page-23-5) except the new request belongs to a protocol with higher priority than the currently [Active Protocol](#page-8-7). c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-25-3"></span>**[SWS\_DM\_00258] Cancellation of [Active Protocol](#page-8-7) in non-default session** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-8-7), which has switched to a non-default session and the new request belongs to a protocol with higher priority than the currently [Active Protocol](#page-8-7), the [DM](#page-7-4) shall cancel the currently [Active Protocol](#page-8-7) according to [\[SWS\\_DM\\_00277\]](#page-23-2), [\[SWS\\_DM\\_00278\]](#page-23-3), [\[SWS\\_DM\\_00279\]](#page-23-4), [\[SWS\\_DM\\_00280\]](#page-24-4), [\[SWS\\_DM\\_00281\]](#page-24-5) and [\[SWS\\_DM\\_00282\]](#page-24-6)

<span id="page-25-4"></span>**[SWS\_DM\_00259] Completion of already [Active Protocol](#page-8-7)s in default session** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-8-7) in default session and another [Active Protocol](#page-8-7) switches to non-default session concurrently, the [Active Protocol](#page-8-7) in default session shall be regularly completed. c

Note: This means, that in this case also in 'pseudo parallel concept' there is a short timeframe until all [Active Protocol](#page-8-7)s in default session are completed, where the [DM](#page-7-4) at the same time has [Active Protocol](#page-8-7)s in default and non-default session.

<span id="page-25-2"></span>**[SWS\_DM\_00045] Ignore ISO same resource access check** d In 'pseudo parallel concept' the request handling flow of Figure J.2 in ISO 14229-1[\[1\]](#page-9-2) requires a final check, whether the request to be executed will access the same resource as an already

The [DM](#page-7-4) can not identify, whether there is effectively a resource conflict, when two requests get processed in parallel, because there is no deduction from UDS request identification (SID, subfunction, options) to accessed machine resources! It is the job of the service implementation to care for resource management via locking mechanisms. If the service implementation detects an unresolvable resource conflict, it is

The characteristic of this parallelism concept is, that it more reflects the classical clientserver architectures from the business IT, where a great extent of parallelism is provided by the server and where each client has its own conversational context with the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[Active Protocol](#page-8-7). This check shall be ignored by [DM](#page-7-4). c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

cording to [\[SWS\\_DM\\_00049\]](#page-23-1) and [\[SWS\\_DM\\_00290\]](#page-23-5). c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

and process the new request. c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

able to report a NRC 0x21 on its own.

<span id="page-25-0"></span>**7.1.3.5 Fully Parallel Concept**

26 of 155

server, totally shielded from other clients. The session context is also well known from web based technology, where it is naturally/common sense, that it is a separate state/ context individually for each client. This Fully Parallel Concept obviously requires more resources from the ECU (DM) acting as the server compared to the Pseudo Parallel Concept [7.1.3.4.](#page-24-0) This is an important reason, that the ISO did not require it from UD-S ISO 14229-1[\[1\]](#page-9-2) compliant ECUs as default implementation for handling of parallel clients. Previous ECUs (i.e. based on the [CP](#page-7-7)) were not always capable of providing this. [AP](#page-7-8) based ECUs are not resource-restricted in the same way, so the implementa-

A [DM](#page-7-4) configured for Fully Parallel Concept, allows, that it has at the same time N conversations ([Active Protocol](#page-8-7)s) with N different diagnostic clients, where each is in

**[SWS\_DM\_00048] Request refusal in case of no resources** d In 'fully parallel concept', if no [Diagnostic Protocol](#page-8-1) is available, because maximum configured number of parallel [Active Protocol](#page-8-7)s is already reached and no cancellation according to [\[SWS\\_DM\\_00051\]](#page-26-2) applies, the [DM](#page-7-4) shall refuse the request according to

This requirement is basically identical to [\[SWS\\_DM\\_00043\]](#page-24-3), but is intentionally repeat-

Both 'Parallel Client Handling Variants' depicted in [7.1.3.4](#page-24-0) and [7.1.3.5](#page-25-0) shall support the concept, that [Diagnostic Protocol](#page-8-1)s can be assigned a priority. If a new diagnostic request is received by the [DM](#page-7-4) and [DM](#page-7-4) discovers, that he has to assign a new protocol, but the number of allowed parallel [Active Protocol](#page-8-7)s (see [\[SWS\\_DM\\_00016\]](#page-21-3)) has already been reached, prioritization could take place. That means: If the priority of the new incoming request is higher than any of the existing [Active Protocol](#page-8-7)s, the [Active Protocol](#page-8-7) with the lowest priority will be cancelled and the new request pro-

**[SWS\_DM\_00051] Cancellation of [Active Protocol](#page-8-7) with lower priority** d If [DM](#page-7-4) detects, that he had to allocate a new protocol for an incoming request, but the configured maximum value of parallel [Active Protocol](#page-8-7)s has already been reached, [DM](#page-7-4) shall cancel the [Active Protocol](#page-8-7) with the lowest priority among the [Active](#page-8-7) [Protocol](#page-8-7)s in case its priority is lower than the newly to-be-created protocol. c

**[SWS\_DM\_00052] Selection between multiple cancellation candidates** d If multiple [Active Protocol](#page-8-7)s with the same priority exist according to [\[SWS\\_DM\\_00051\]](#page-26-2), [DM](#page-7-4) shall prefer to cancel (see [\[SWS\\_DM\\_00277\]](#page-23-2), [\[SWS\\_DM\\_00278\]](#page-23-3), [\[SWS\\_DM\\_00279\]](#page-23-4), [\[SWS\\_DM\\_00280\]](#page-24-4), [\[SWS\\_DM\\_00281\]](#page-24-5) and [\[SWS\\_DM\\_00282\]](#page-24-6)) an [Active Proto](#page-8-7)[col](#page-8-7), which is in default session over one in non-default session. c*[\(SRS\\_Diag\\_04167,](#page-13-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00049\]](#page-23-1) and [\[SWS\\_DM\\_00290\]](#page-23-5). c*[\(SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-26-0"></span>**7.1.3.6 Protocol Prioritization and Cancellation**

tion of Fully Parallel Concept is usually possible.

<span id="page-26-1"></span>a — maybe different — non-default session.

ed for the Fully Parallel Concept.

<span id="page-26-3"></span>*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-26-2"></span>cessed.

*[SRS\\_Diag\\_04166\)](#page-13-1)*

27 of 155

Rationale: This requirement is only applicable in case of the Fully Parallel Concept. The idea behind this requirement is, that it is typically more costly to recover a diagnostic client conversation, which fell out from a non-default session, than to cancel an [Active Protocol](#page-8-7) in default session, which comprises only one diagnostic request

<span id="page-27-1"></span>**[SWS\_DM\_00180] Provide Protocol Priority Configurability** d [DM](#page-7-4) shall assign the protocol a priority as defined in [DiagnosticProtocol](#page-138-0).[priority](#page-138-1). c

**[SWS\_DM\_00182] Identification of a protocol for Priority Assignment** d The identification of a diagnostic protocol to which a priority shall be assigned, shall be done

• Protocol Type according to DiagnosticProtocolType (see [8.1.1.7\)](#page-77-0)

• Network Endpoint Source Address of the client (format depends on Diagnos-

<span id="page-27-3"></span>**[SWS\_DM\_00183] Wildcards per attribute** d Each of the attributes in [\[SWS\\_DM\\_00182\]](#page-27-2) can be assigned a wildcard in the priority assignment. A wildcard means, it matches any value of the attribute (see [\[SWS\\_DM\\_00182\]](#page-27-2)). c

**[SWS\_DM\_00184] Protocol Match Search** d The protocol priority assignments shall be organized in an ordered list, which [DM](#page-7-4) shall search for a protocol match in ascending order. A Diagnostic Protocol to be started in the context of an incoming diagnostic request by [DM](#page-7-4) shall be assigned the priority attribute of the first row, that matches regarding the attributes in [\[SWS\\_DM\\_00182\]](#page-27-2). c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-27-5"></span>**[SWS\_DM\_00185] No Match** d If no entry in the list matches the Diagnostic Protocol to be started in the context of an incoming diagnostic request, the priority shall be set

— AUTOSAR CONFIDENTIAL —

**Protocol Type Network Source Endpoint**

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Priority**

to the lowest priority (255). c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

0x00F0 \* UDS\_ON\_IP 192.16.200.1:\* 3 \* \* UDS\_ON\_IP 192.16.200.1:\* 4 \* \* OBD\_ON\_CAN \* 0 0x00F0 \* UDS\_ON\_CAN \* 1 \* \* UDS\_ON\_CAN \* 2

anyway.

<span id="page-27-0"></span>**7.1.3.7 Configurability of Protocol Priorities**

• UDS Source Address (SA) of the client.

• UDS Target Address Type (TA\_Type, functional/physical)

<span id="page-27-2"></span>*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

based on the following attributes:

ticProtocolType)

c*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

<span id="page-27-4"></span>*[\(SRS\\_Diag\\_04167,](#page-13-2) [SRS\\_Diag\\_04166\)](#page-13-1)*

Example of a protocol priority list with wildcards:

**UDS Target Address Type**

**UDS Source Address (SA)**

28 of 155

**[SWS\_DM\_00096] Validation Steps and Order** d [DM](#page-7-4) shall execute the request validation, negative response code determination and processing according to ISO 14229-

ISO 14229-1[\[1\]](#page-9-2) describes a common processing for all requests in "Figure 5 – General server response behaviour". There are further optional [SID](#page-8-9) specific processing sequences. This document describes the [DM](#page-7-4) behavior for certain types of checks:

• **Server is busy?** Decision according to the chosen parallel client handling con-

• **manufacturer specific failure detected?** Decision by applying manufacturer

• **supplier-specific failure detected?** Decision by applying supplier-specific

**[SWS\_DM\_00097] Abort on failed verification step** d Whenever one of the verification steps fails, further processing of the request shall be aborted and a negative

The negative response code to be used will be defined in each step described in the

<span id="page-28-3"></span>**[SWS\_DM\_00098] UDS message checks** d [DM](#page-7-4) shall check, whether the diagnostic request is syntactically correct. I.e. whether it conforms to ISO 14229-1 message format specification. If it does not conform, the Verification shall be considered as failed and the negative response code shall be 0x13 (incorrectMessageLengthOrInvalidFormat) c

<span id="page-28-4"></span>**[SWS\_DM\_00099] Supported Service SID level checks** d [DM](#page-7-4) shall check, whether there is a configured internal or external service processor for the incoming diagnostic request. If there is no service processor on [SID](#page-8-9) level, the Verification shall be considered as failed and the negative response code shall be 0x11 (serviceNotSupported) c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• **SID supported in active session?** Decision according to [7.1.4.3](#page-29-0)

• **SID security check o.k.?** Decision according to [7.1.4.3](#page-29-0)

<span id="page-28-0"></span>**7.1.4 Request Validation/Verification**

specific checks according to [7.1.4.4](#page-30-0)

checks according to [7.1.4.4](#page-30-0)

<span id="page-28-1"></span>**7.1.4.1 UDS request format checks**

<span id="page-28-2"></span>**7.1.4.2 Supported service checks**

response shall be sent back. c*()*

following sections.

*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

<span id="page-28-5"></span>*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

29 of 155

• **SID supported?** Decision according to [7.1.4.2](#page-28-2)

cept (see [7.1.3\)](#page-21-0)

1[\[1\]](#page-9-2). c*()*

**[SWS\_DM\_00100] Supported Service subfunction level checks** d [DM](#page-7-4) shall check, whether there is a configured internal or external service processor for the incoming diagnostic request. If there exists a service processor on [SID](#page-8-9) level, but not for the subfunction of the request, the Verification shall be considered as failed and the negative

<span id="page-29-1"></span>**[SWS\_DM\_00101] Session Access SID level Permission** d [DM](#page-7-4) shall check, whether the service processor ([DiagnosticServiceInstance](#page-143-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPermission](#page-122-0).[diagnosticSession](#page-122-1). If [DiagnosticServiceInstance](#page-143-0) has no access permissions in the current Diagnostic

• or all other sub-functions also have no access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be

<span id="page-29-2"></span>**[SWS\_DM\_00102] Session Access subfunction level Permission** d [DM](#page-7-4) shall check, whether the service processor ([DiagnosticServiceInstance](#page-143-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPermission](#page-122-0).[diagnosticSes](#page-122-1)[sion](#page-122-1). If [DiagnosticServiceInstance](#page-143-0) has no access permissions in the current

• and at least one other sub-functions has access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be

**[SWS\_DM\_00103] Security Access level Permission** d [DM](#page-7-4) shall check, whether the service processor ([DiagnosticServiceInstance](#page-143-0)), which is assigned to handle the service has the permission to process the service in the current Security-Level according to its [DiagnosticAccessPermission](#page-122-0).[securityLevel](#page-122-2). If [DiagnosticSer](#page-143-0)[viceInstance](#page-143-0) has no access permissions in the current Security-Level, the Verification shall be considered as failed and the negative response code shall be 0x33

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-29-3"></span>0x7E (subFunctionNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

response code shall be 0x12 (subFunctionNotSupported) c*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

<span id="page-29-0"></span>**7.1.4.3 Session and Security Checks**

• either the [SID](#page-8-9) of the service has no subfunction

• the [SID](#page-8-9) of the service has subfunctions

(securityAccessDenied). c*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

0x7F (serviceNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

Session and:

nostic Session,

Diagnostic Session and:

nostic Session,

30 of 155

<span id="page-30-0"></span>**7.1.4.4 Manufacturer and Supplier Permission Checks and Confirmation**

service is accepted from manufacturer viewpoint. c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

shall be aborted in this case. c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

<span id="page-30-2"></span>be aborted in this case. c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

c*[\(SRS\\_Diag\\_04019\)](#page-13-3)*

<span id="page-30-7"></span>== 0).

31 of 155

<span id="page-30-1"></span>**7.1.4.5 Condition checks**

is accepted from supplier viewpoint. c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

turer and afterwards supplier notification list in the following cases:

[\[SWS\\_DM\\_00312\]](#page-109-3) about the final outcome of a transmit call

on suppressPosRspMsgIndicationBit in the request

<span id="page-30-3"></span>**[SWS\_DM\_00105] Configurable Manufacturer Permission Check Services** d [DM](#page-7-4) shall support a configurable ordered list of instances providing the service interface ServiceValidation (see [8.2.1.3\)](#page-87-0), which are called to check whether the current

<span id="page-30-4"></span>**[SWS\_DM\_00106] Signature of Manufacturer Permission Check Method** d [DM](#page-7-4) shall call the method Validate on service instances in ascending order of the configured manufacturer permission check service list. In case a call returned an Application-Error of type UDSServiceFailed, the Verification shall be considered as failed and the negative response code shall be equal to the value of the errorContext provided by UDSServiceFailed. Any further calls of service instances of the configured list

<span id="page-30-5"></span>**[SWS\_DM\_00107] Configurable Supplier Permission Check Services** d [DM](#page-7-4) shall support a configurable ordered list of instances providing the service interface ServiceValidation (see [8.2.1.3\)](#page-87-0), which are called to check whether the current service

<span id="page-30-6"></span>**[SWS\_DM\_00108] Signature of Supplier Permission Check Method** d [DM](#page-7-4) shall call the method Validate on service instances in ascending order of the supplier permission check service configured list. In case a call returned an ApplicationError of type UDSServiceFailed, the Verification shall be considered as failed and the negative response code shall be equal to the value of the errorContext provided by UDSServiceFailed. Any further calls of service instances of the configured list shall

**[SWS\_DM\_00341] Confirmation of service processing** d [DM](#page-7-4) shall call the method Confirmation on service instances in ascending order of the configured manufac-

• UDS Transportlayer notified DM with TransmitConfirmation

• Processing of diagnostic request finished and positive answer suppressed based

In some cases, diagnostic functionality shall only be executed if the vehicle is in a certain state. An example is the condition is that the vehicle is stopped (vehicle speed

**[SWS\_DM\_00111] Configurable environment condition checks** d The [DM](#page-7-4) shall perform an condition check when the ISO 14229-1[\[1\]](#page-9-2) mentions a service specific "Con[d](#page-7-4)ition check" in the defined NRC handling for a given diagnostic service. The [D-](#page-7-4)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[M](#page-7-4) shall send the NRC 0x22 (ConditionsNotCorrect) if the condition is not fulfilled. c

<span id="page-31-9"></span>**[SWS\_DM\_00112] Condition check definition** d The [DM](#page-7-4) shall execute a condition check according to [\[SWS\\_DM\\_00111\]](#page-30-7) by the presence of a [DiagnosticEnviron](#page-132-0)[mentalCondition](#page-132-0) referenced in the role [environmentalCondition](#page-122-3) by the pro-

<span id="page-31-5"></span>**[SWS\_DM\_00286] Configurable environmental condition check execution** d The [DM](#page-7-4) shall execute an environmental condition check before executing the requested service if defined. (see [DiagnosticEnvironmentalCondition](#page-132-0) element from DEXT).

<span id="page-31-6"></span>**[SWS\_DM\_00287] Configurable environmental condition check criteria** d The environmental condition check shall be done by evaluation of the configured [Diagnos-](#page-131-0)

The [DiagnosticEnvConditionFormula](#page-131-0) may reference a [DiagnosticDataEle](#page-127-0)[ment](#page-127-0) by a [DiagnosticEnvDataCondition](#page-131-1) with a logical operator given as [Diag-](#page-130-0)

**[SWS\_DM\_00288] Configurable environmental condition check evaluates to TRUE** d If the computation of the [DiagnosticEnvConditionFormula](#page-131-0) evaluated to

**[SWS\_DM\_00289] Configurable environmental condition check evaluates to FALSE** d The [DM](#page-7-4) shall send the NRC defined in [nrcValue](#page-131-2), if the computation of the [DiagnosticEnvConditionFormula](#page-131-0) evaluated to FALSE. If [nrcValue](#page-131-2) does not define a NRC, the [DM](#page-7-4) shall send NRC 0x22 (ConditionsNotCorrect). c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

<span id="page-31-3"></span>**[SWS\_DM\_00363] Positive response processing** d If an external service processor did not raise an ApplicationError, the [DM](#page-7-4) shall return a positive response. c

<span id="page-31-4"></span>**[SWS\_DM\_00364] Negative response processing** d If one of the external service processors raised an ApplicationError of type UDSServiceFailed, the [DM](#page-7-4) shall return a negative response with the value of the errorContext of the Applica-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

tionError. For details see ISO 14229-1[\[1\]](#page-9-2); chapter 10.2. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-31-8"></span>TRUE, the [DM](#page-7-4) shall execute the requested service. c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

cessed [DiagnosticServiceInstance](#page-143-0). c*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

[ticEnvConditionFormula](#page-131-0). c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

<span id="page-31-0"></span>**7.1.5 Assemble positive or negative response**

<span id="page-31-7"></span>[nosticEnvCompareCondition](#page-130-0).

<span id="page-31-1"></span>**7.1.5.1 Positive Response**

<span id="page-31-2"></span>**7.1.5.2 Negative Response**

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

32 of 155

*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

c*[\(SRS\\_Diag\\_04199\)](#page-15-4)*

<span id="page-32-6"></span>**[SWS\_DM\_00365] Suppression of response** d In the case that the "suppressPosRspMsgIndicationBit" is set in the request, the [DM](#page-7-4) shall suppress the positive response.

<span id="page-32-7"></span>**[SWS\_DM\_00366] Suppression of response for functional requests** d If one of the external service processors raised an ApplicationError of type UDSServiceFailed with one of the following values: ServiceNotSupported, SubfunctionNotSupported, RequestOutOfRange, SubFunctionNotSupportedInActiveSession and ServiceNotSupported and the request is functional addressed,

<span id="page-32-9"></span>**[SWS\_DM\_00367] No service processing** d If one of the external service processors raised an ApplicationError of type UDSServiceFailed and the value NoProcessingNoResponse, the [DM](#page-7-4) shall return no response and stop the service process-

<span id="page-32-4"></span>**[SWS\_DM\_00368] Sending busy responses** d If the [DM](#page-7-4) is able to perform a diagnostic service, but needs additional time to finish the task and prepare the response, then the [DM](#page-7-4) shall send a negative response with NRC 0x78 (Response pending) when reaching the response time ([p2ServerMax](#page-145-0)/[p2StarServerMax](#page-145-1)). c

**[SWS\_DM\_00369] Max. number of busy responses** d If the number of negative responses for a requested diagnostic request reaches the value defined in the configuration parameter [maxNumberOfRequestCorrectlyReceivedResponsePending](#page-125-1), the [DM](#page-7-4) module shall stop processing the active diagnostic request, inform the application with the method [Cancel](#page-85-1) of the interface DiagnosticProtocol and shall send

<span id="page-32-8"></span>**[SWS\_DM\_00127] Availability of diagnostic service processors** d The DM shal[l](#page-142-0) provide a service processor on SID level for all services by existence of a [Di-](#page-142-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

a negative response with NRC 0x10 (General reject). c*[\(SRS\\_Diag\\_04016\)](#page-13-5)*

This chapter describes the UDS service processing behavior of the DM.

the ApplicationError shall be suppressed. c*[\(SRS\\_Diag\\_04020\)](#page-13-4)*

<span id="page-32-0"></span>**7.1.5.3 Suppression of Response**

<span id="page-32-1"></span>**7.1.5.4 No Processing and no Response**

<span id="page-32-2"></span>**7.1.5.5 Sending busy Responses**

<span id="page-32-3"></span>**7.1.6 UDS service processing**

<span id="page-32-5"></span>*[\(SRS\\_Diag\\_04016\)](#page-13-5)*

33 of 155

ing without further notification. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

c*[\(SRS\\_Diag\\_04020\)](#page-13-4)*

[agnosticServiceClass](#page-142-0) referenced by a [DiagnosticServiceInstance](#page-143-0).[ser-](#page-143-1)

<span id="page-33-2"></span>**[SWS\_DM\_00104] Supported UDS Services** d DM shall support the following listed

Note: Support Type [Internally](#page-8-10) means, that the service with the given SID can be completely processed internally within DM module without relying on external functionality - typically in form of an [AA](#page-7-9). Support Type [Externally](#page-8-10) means, that the DM needs to call an external function, to be able to process the service with the given SID. The mixed support Type [Internally & Externally](#page-8-10) means, that for the service with the given SID partially calls to an external function have to be done, but it partially

This chapter contains rules for service processors, share among multiple services.

<span id="page-33-3"></span>dresses and data length information are mapped to a uint64 datatype.

Memory related UDS services (such as 0x34 RequestDownload) use the request parameter addressAndLengthFormatIdentifier to identify the number of bytes transmitted on the bus for memory address and size. Regardless of the wire representation of address and length information, within the DM and external service processors all ad-

**[SWS\_DM\_00129] Supported addressAndLengthFormatIdentifier** d The [DM](#page-7-4) shall support for each nibble of the addressAndLengthFormatIdentifier a value between 1

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

UDS services: c*[\(SRS\\_Diag\\_04196,](#page-15-2) [SRS\\_Diag\\_04180,](#page-14-0) [SRS\\_Diag\\_04198\)](#page-15-5)*

0x22 ReadDataByIdentifier Internally & Externally 0x27 SecurityAccess Internally & Externally

**SID Service Support Type** 0x10 DiagnosticSessionControl Internally 0x11 ECUReset Externally 0x14 ClearDiagnosticInformation Internally 0x19 ReadDTCInformation Internally

0x28 CommunicationControl Externally 0x2E WriteDataByIdentifier Externally 0x31 RoutineControl Externally 0x34 RequestDownload Externally 0x35 RequestUpload Externally 0x36 TransferData Externally 0x37 RequestTransferExit Externally 0x3E TesterPresent Internally 0x85 ControlDTCSetting Internally

[viceClass](#page-143-1). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-33-0"></span>**7.1.6.1 Supported UDS Services**

could be also handled internally.

<span id="page-33-4"></span>and 8. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

34 of 155

<span id="page-33-1"></span>**7.1.6.2 Common service processing items**

**[SWS\_DM\_00130] Not supported addressAndLengthFormatIdentifier** d The [D-](#page-7-4)[M](#page-7-4) shall send the negative response 0x31 (requestOutOfRange), if an addressAndLengthFormatIdentifier with a value outside the range between 1 and 8 is received. c

The UDS service DiagnosticSessionControl is used to enable different diagnostic ses-

**[SWS\_DM\_00226] Support of UDS service DiagnosticSessionControl** d The [DM](#page-7-4) shall provide the UDS service 0x10 DiagnosticSessionControl according to ISO 14229-

<span id="page-34-6"></span>**[SWS\_DM\_00227] Check for supported sessions** d If the Subfunction addressed by the DiagnosticSessionControl according to [\[SWS\\_DM\\_00226\]](#page-34-5) is not supported by the configuration, i.e., there is no [DiagnosticSession](#page-144-0) configured with [id](#page-144-1) matching the requested Subfunction value, the [DM](#page-7-4) shall return a NRC 0x12 (SubfunctionNotSupport-

In the context of parallel clients, a DiagnosticSessionControl may lead to negative responses even for supported Subfunctions with positive permission checks, for details

<span id="page-34-7"></span>**[SWS\_DM\_00228] Switch to requested Diagnostic Session** d On positive evaluation of a DiagnosticSessionControl request, the [DM](#page-7-4) shall switch the internal representation of Diagnostic Sessions to the [DiagnosticSession](#page-144-0) with [id](#page-144-1) matching the requested Subfunction value, and shall set new timing parameters according to the associated

<span id="page-34-8"></span>**[SWS\_DM\_00248] Notification about session change** d If [DM](#page-7-4) did successfully change the session for a protocol, it shall update the field CurrentActive-Protocols of provided service DiagnosticStatus (see **??**) accordingly. c

<span id="page-34-2"></span>**[SWS\_DM\_00234] Support of UDS service ECUReset** d The [DM](#page-7-4) shall provide the

<span id="page-34-3"></span>**[SWS\_DM\_00235] ECUReset service processing** d The [DM](#page-7-4) shall call the method [Service](#page-86-1) of the interface GenericUDSService to process an ECU-Reset. c

**[SWS\_DM\_00268] EcuReset positive response processing before reset** d If the external processor did NOT raise an ApplicationError, the [DM](#page-7-4) shall return a posi[t](#page-130-1)ive response before the actual reset, in case the parameter [DiagnosticEcuReset-](#page-130-1)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[UDS](#page-8-0) service 0x11 ECUReset according to ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

parameters [p2ServerMax](#page-145-0) and [p2StarServerMax](#page-145-1). c*[\(SRS\\_Diag\\_04198\)](#page-15-5)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-34-5"></span>sions in the server.

1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04198\)](#page-15-5)*

ed). c*[\(SRS\\_Diag\\_04198\)](#page-15-5)*

see Chapter [7.1.3.](#page-21-0)

*[\(SRS\\_Diag\\_04198\)](#page-15-5)*

<span id="page-34-4"></span>*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

35 of 155

<span id="page-34-1"></span>**7.1.6.4 Service 0x11 – ECUReset**

<span id="page-34-0"></span>**7.1.6.3 Service 0x10 – DiagnosticSessionControl**

[Class](#page-130-1).[respondToReset](#page-130-2) is present and set to [DiagnosticResponseToEcuRe-](#page-140-0)

<span id="page-35-5"></span>**[SWS\_DM\_00360] EcuReset positive response processing after reset** d If the external processor did NOT raise an ApplicationError, the [DM](#page-7-4) shall return a positive response after the actual reset if NotifyReestablishment method (see [\[SWS\\_DM\\_00326\]](#page-112-3)) is called, in case the parameter [DiagnosticEcuReset-](#page-130-1)[Class](#page-130-1).[respondToReset](#page-130-2) is present and set to [DiagnosticResponseToEcuRe-](#page-140-0)

Note: The information that the reset shall be transmitted after the NotifyReestablishment method (see [\[SWS\\_DM\\_00326\]](#page-112-3)) is called can be stored by a flag in non-volatile

<span id="page-35-6"></span>**[SWS\_DM\_00361] EcuReset application error processing** d If the external processor did raise an ApplicationError, the [DM](#page-7-4) shall return immediately a negative response with the given NRC code in ApplicationError. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-35-4"></span>**[SWS\_DM\_00269] Reaction on Unsupported Subfunction** d The [DM](#page-7-4) shall send a negative response 0x12 (SubfunctionNotSupported), if the requested subfunction value is neither in range of default subfunction values (requestType, see ISO 14229-1[\[1\]](#page-9-2)) nor in range of the configured [DiagnosticEcuReset](#page-129-0).[customSubFunctionNumber](#page-129-1)

<span id="page-35-1"></span>The UDS service ClearDiagnosticInformation is used to clear the ECUs fault memory.

**[SWS\_DM\_00090] Support of UDS service ClearDiagnosticInformation** d The D-M shall provide the UDS service 0x14 ClearDiagnosticInformation according to ISO

<span id="page-35-2"></span>**[SWS\_DM\_00091] Evaluation of ClearDiagnosticInformation parameters** d The D-M shall determine the [DTC group](#page-8-11) or single [DTC](#page-7-5) to clear from the 'groupOfDTC' pa-

<span id="page-35-3"></span>**[SWS\_DM\_00092] Parameter range check for groupOfDTC request parameter** d The DM shall reply with an NRC 0x31 (RequestOutOfRange) if the requested 'groupOfDTC' has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-62-1) or configured DTC by [DiagnosticTroubleCodeUds](#page-147-0).[udsDtc-](#page-147-1)

**[SWS\_DM\_00113] Positive response for UDS service 0x14** d If DM has cleared the

The DTC clearing behavior is described in detail in chapter [7.2.4.6.](#page-65-1) It consists of resetting the DTC status and deleting snapshot records and extended data records.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

requested 'groupOfDTC', the DM shall send a positive response. c*()*

[setEnum](#page-140-0).[respondBeforeReset](#page-140-1). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

[setEnum](#page-140-0).[respondAfterReset](#page-140-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

in the ECU. (see [7.1.4.2\)](#page-28-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

rameter the UDS request. c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

[Value](#page-147-1). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

36 of 155

<span id="page-35-0"></span>**7.1.6.5 Service 0x14 – ClearDiagnosticInformation**

memory.

**[SWS\_DM\_00114] Limitation to one simultaneous DTC clear operation** d If a DTC clear operation is already in progress, the [DM](#page-7-4) shall deny an UDS request 0x14 and

**[SWS\_DM\_00115] Memory error handling while clearing DTCs** d The DM shall return a negative response NRC 0x72 (generalProgrammingFailure) if it encounters a

The definition of a failure of the non-volatile memory is hardware and project specific. In general if the clear DTC operation could not delete the snapshot records, extended data records and if it could not reset the DTC status byte because the underlying storage system reported and error, a non-volatile memory error can be assumed.

<span id="page-36-5"></span>**[SWS\_DM\_00122] UDS response behavior on not allowed clear operations** d If a DTC clear operation is requested and the DTC clear operation shall clear a DTC with a forbidden clear allowance according to [\[SWS\\_DM\\_00118\]](#page-66-6), the DM shall send a

• it was requested to clear a single DTC and the DTC could not be cleared accord-

• it was requested to clear a DTC group and all the DTCs of the DTC group could

(This doesn't apply when one or more DTC are allowed to be cleared.)

<span id="page-36-0"></span>**[SWS\_DM\_00159] Allow only to clear [GroupOfAllDTCs](#page-8-12)** d If the configuration [DiagnosticCommonProps](#page-124-0).[clearDtcLimitation](#page-124-1) is set to [clearAllDtcs](#page-123-0), the DM shall only allow to clear all DTCs via the [GroupOfAllDTC](#page-8-12) as defined in [\[SWS\\_DM\\_00065\]](#page-62-2). In case a different value is given in groupOfDTC request parameter, the DM shall return a negative response 0x31 (RequestOutOfRange). c

**[SWS\_DM\_00160] Allow to clear single [DTCs](#page-7-5)** d If the configuration [Diagnostic-](#page-124-0)[CommonProps](#page-124-0).[clearDtcLimitation](#page-124-1) is set to [allSupportedDtcs](#page-123-1), the DM shall allow to clear single DTCs or DTCGroups. [\[SWS\\_DM\\_00092\]](#page-35-3) defines the possible and

**[SWS\_DM\_00161] Negative response on not supported GroupOfDTC parameter** d If the DM is requested to clear a DTC or groupOfDTC different to GroupOfAllDTCs and the DM shall only clear GroupOfAllDTCs according to [\[SWS\\_DM\\_00148\]](#page-64-6), the DM shall return a negative response 0x31 (RequestOutOfRange). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

<span id="page-36-3"></span>**[SWS\_DM\_00162] Point in time for positive response for ClearDTC** d The DM shall send a positive response for a ClearDiagnosticInformation service after all memory is cleared in the server. This is regardless how the DM memory is organized (splitted,

<span id="page-36-4"></span>**[SWS\_DM\_00163] Definition of a failed clear operation with event clear allowed [a](#page-135-0)nd event combination** d If it is requested to clear a single DTC and multiple [Diag-](#page-135-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

negative response 0x22 (conditionsNotCorrect) in the following situations:

send a negative response 0x22 (conditionsNotCorrect). c*()*

error in the non-volatile memory while clearing the DTCs. c*()*

not be cleared according to [\[SWS\\_DM\\_00118\]](#page-66-6)

ing to [\[SWS\\_DM\\_00118\]](#page-66-6)

<span id="page-36-2"></span>refused values. c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

volatile, non-volatile). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

<span id="page-36-1"></span>*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

37 of 155

[nosticEventToTroubleCodeUdsMapping](#page-135-0) referencing this [DiagnosticEvent-](#page-135-0)[ToTroubleCodeUdsMapping](#page-135-0).[troubleCodeUds](#page-135-1) the DM shall send a negative response 0x22 (conditionsNotCorrect) if one event forbids the clearance of the DTC ac-

<span id="page-37-1"></span>**[SWS\_DM\_00164] Definition of a failed clear operation with event clear allowed and clearing a group of DTCs** d If it is requested to clear a group of DTCs, the DM shall send a negative response 0x22 (conditionsNotCorrect) if all DTCs of that group of DTC forbid the clearance according to [\[SWS\\_DM\\_00163\]](#page-36-4) or [\[SWS\\_DM\\_00125\]](#page-67-4). c

According to [\[SWS\\_DM\\_00090\]](#page-35-1) the DM implements an ISO 14229-1[\[1\]](#page-9-2) compatible UDS service ClearDiagnosticInformation. This implies a limitation that only the primary fault memory can be cleared using this UDS service. To provide means to clear the user-defined fault memories, the DM prospectively implements an agreed proposal by ISO 14229-1 to allow clearance of used defined fault memories. The proposal can be found in the ISO 14229 document: "02\_ISO\_14229-1\_Comments-Summary\_2016-09- 13.docx". Until the next final release of ISO 14229-1[\[1\]](#page-9-2) containing this extension, the

DM will implement this proposed extension in the way described in this chapter.

The clearance of a user-defined fault memory has the same behavior as the clearing of the primary fault memory. All requirements that are provided to clear the primary fault memory also apply to a clear of a user-defined fault memory. So finally it is a pure

**[SWS\_DM\_00193] Support of a user-defined fault memory clear request** d If the D-M receives a an UDS service 0x14 ClearDiagnosticInformation with a length of 5 bytes, the DM shall interpret this request as a request to clear user-defined fault memory. c

**[SWS\_DM\_00194] Definition of the user-defined fault memory number for Clear-DiagnosticInformation** d If the DM receives an UDS request to clear user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-37-2), the DM shall get the number of user-defined

<span id="page-37-3"></span>**[SWS\_DM\_00195] Clearing a user-defined memory** d If the DM is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-37-2) and an [Diagnos](#page-137-0)[ticMemoryDestinationUserDefined](#page-137-0).[memoryId](#page-137-1) exists with the requested userdefined memory number according to [\[SWS\\_DM\\_00194\]](#page-37-5), the DM shall clear the re-

For details about the fault memory clearing process please also refer to chapter

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

fault memory to be cleared from the fifth byte in the request. c*()*

quested user-defined fault memory. c*[\(SRS\\_Diag\\_04197\)](#page-15-6)*

cording to [\[SWS\\_DM\\_00125\]](#page-67-4). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

<span id="page-37-0"></span>**7.1.6.5.1 Clearing user-defined fault memory**

*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

<span id="page-37-2"></span>extension.

<span id="page-37-4"></span>[7.2.4.6.](#page-65-1)

38 of 155

<span id="page-37-5"></span>*[\(SRS\\_Diag\\_04197\)](#page-15-6)*

**[SWS\_DM\_00208] Validation of the requested user-defined memory number** d If the DM is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-37-2) and no [DiagnosticMemoryDestinationUserDefined](#page-137-0).[mem](#page-137-1)[oryId](#page-137-1) exists with the requested user-defined memory number according to [\[SWS\\_DM\\_00194\]](#page-37-5), the DM shall return a NRC 0x31 (RequestOutOfRange). c

Some [UDS](#page-8-0) responses for the Service "0x19 – ReadDTCInformation" use the parameter "DTCFormatIdentifier" as part of the response PDU. The DM obtains the value used from the global configuration item [DiagnosticCommonProps](#page-124-0).[typeOfDtcSupport-](#page-126-0)

<span id="page-38-4"></span>**[SWS\_DM\_00062] Mapping between ISO 14229-1[\[1\]](#page-9-2) and Autosar Diagnostic Extract Template [\[2\]](#page-9-3) of the DTCFormatIdentifier** d If a positive response for service 0x19 with the ISO 14229-1[\[1\]](#page-9-2) parameter "DTCFormatIdentifier" is sent, the DM shall derive the value from [DiagnosticCommonProps](#page-124-0).[typeOfDtcSupported](#page-126-0) applying

<span id="page-38-5"></span>**[SWS\_DM\_00244] Support of UDS service ReadDTCInformation, Subfunction 0x01** d The [DM](#page-7-4) shall support Subfunction 0x01 (reportNumberOfDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-139-0) of [category](#page-148-0) 'RE-

<span id="page-38-3"></span>**[SWS\_DM\_00061] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCByStatusMask** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCByStatusMask, the D-M shall set the response PDU "DTCFormatIdentifier" according to the mapping of

<span id="page-38-6"></span>**[SWS\_DM\_00245] Support of UDS service ReadDTCInformation, Subfunction 0x02** d The [DM](#page-7-4) shall support Subfunction 0x02 (reportDTCByStatusMask) of the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[ed](#page-126-0). To provide the correct UDS values, the following mapping is used:

[typeOfDtcSupported](#page-126-0) "DTCFormatIdentifier"

<span id="page-38-1"></span>**7.1.6.6.1 SF 0x01 – reportNumberOfDTCByStatusMask**

PORT\_NUMBER\_OF\_DTC\_BY\_STATUS\_MASK'. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

*[\(SRS\\_Diag\\_04197\)](#page-15-6)*

<span id="page-38-0"></span>**7.1.6.6 Service 0x19 – ReadDTCInformation**

the following mapping rule: c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

iso11992\_4 0x03 iso14229\_1 0x01 saeJ2012\_da 0x00

[\[SWS\\_DM\\_00062\]](#page-38-4). c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

39 of 155

<span id="page-38-2"></span>**7.1.6.6.2 SF 0x02 – reportDTCByStatusMask**

UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-139-0) of [category](#page-148-0) 'RE-

<span id="page-39-5"></span>**[SWS\_DM\_00246] Support of UDS service ReadDTCInformation, Subfunction 0x04** d The [DM](#page-7-4) shall support Subfunction 0x04 (reportDTCSnapshotRecordBy-DTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInforma](#page-139-0)[tion](#page-139-0) of [category](#page-148-0) 'REPORT\_DTC\_SNAPSHOT\_RECORD\_BY\_DTC\_NUMBER'. c

<span id="page-39-7"></span>**[SWS\_DM\_00370] Support of UDS service ReadDTCInformation, Subfunction 0x06** d The [DM](#page-7-4) shall support Subfunction 0x06 (reportDTCExtDataRecordByDTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-139-0) of [category](#page-148-0) 'REPORT\_DTC\_EXT\_DATA\_RECORD\_BY\_DTC\_NUMBER'. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-39-6"></span>**[SWS\_DM\_00247] Support of UDS service ReadDTCInformation, Subfunction 0x07** d The [DM](#page-7-4) shall support Subfunction 0x07 (reportNumberOfDTCBySeverity-MaskRecord) of the UDS service 0x19 ReadDTCInformation according to ISO 14229- 1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-139-0) of [category](#page-148-0) 'REPORT\_NUMBER\_OF\_DTC\_BY\_SEVERITY\_MASK\_RECORD'. c

**[SWS\_DM\_00063] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord, the DM shall set the response PDU "DTCFormatIdentifier" according to the mapping of [\[SWS\\_DM\\_00062\]](#page-38-4). c

<span id="page-39-8"></span>**[SWS\_DM\_00371] Support of UDS service ReadDTCInformation, Subfunction 0x14** d The [DM](#page-7-4) shall support Subfunction 0x14 (reportDTCFaultDetectionCounter) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

PORT\_DTC\_BY\_STATUS\_MASK'. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-39-4"></span>*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

40 of 155

<span id="page-39-0"></span>**7.1.6.6.3 SF 0x04 – reportDTCSnapshotRecordByDTCNumber**

<span id="page-39-1"></span>**7.1.6.6.4 SF 0x06 – reportDTCExtDataRecordByDTCNumber**

<span id="page-39-2"></span>**7.1.6.6.5 SF 0x07 – reportNumberOfDTCBySeverityMaskRecord**

<span id="page-39-3"></span>**7.1.6.6.6 SF 0x14 – reportDTCFaultDetectionCounter**

the configuration contains a [DiagnosticReadDTCInformation](#page-139-0) of [category](#page-148-0) 'RE-

<span id="page-40-4"></span>**[SWS\_DM\_00372] Support of UDS service ReadDTCInformation, Subfunction 0x17** d The [DM](#page-7-4) shall support Subfunction 0x17 (reportUserDefMemory-DTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInforma](#page-139-0)[tion](#page-139-0) of [category](#page-148-0) 'REPORT\_USER\_DEF\_MEMORY\_DTC\_BY\_STATUS\_MASK'. c

<span id="page-40-1"></span>**7.1.6.6.8 SF 0x18 – reportUserDefMemoryDTCSnapshotRecordByDTCNumber**

<span id="page-40-5"></span>**[SWS\_DM\_00373] Support of UDS service ReadDTCInformation, Subfunction 0x18** d The [DM](#page-7-4) shall support Subfunction 0x18 (reportUserDefMemoryDTCSnapshotRecordByDTCNumber) of the UDS service 0x19 Read-DTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-139-0) of [category](#page-148-0) 'RE-PORT\_USER\_DEF\_MEMORY\_DTC\_SNAPSHOT\_RECORD\_BY\_DTC\_NUMBER'. c

<span id="page-40-2"></span>**7.1.6.6.9 SF 0x19 – reportUserDefMemoryDTCExtDataRecordByDTCNumber**

<span id="page-40-6"></span>**[SWS\_DM\_00374] Support of UDS service ReadDTCInformation, Subfunction 0x19** d The [DM](#page-7-4) shall support Subfunction 0x19 (reportUserDefMemoryDTCExtDataRecordByDTCNumber) of the UDS service 0x19 Read-DTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-139-0) of [category](#page-148-0) 'RE-PORT\_USER\_DEF\_MEMORY\_DTC\_EXT\_DATA\_RECORD\_BY\_DTC\_NUMBER'. c

<span id="page-40-7"></span>**[SWS\_DM\_00170] Realisation of UDS service 0x22 ReadDataByIdentifier** d The [DM](#page-7-4) shall implement the diagnostic service 0x22 ReadDataByIdentifier according to ISO

<span id="page-40-8"></span>**[SWS\_DM\_00178] Check requested number of DataIdentifiers** d On reception of the UDS Service ReadDataByIdentifier (0x22), if the number of the requested DataIdentifiers exceeds the configured maximum number of DataIdentifiers (refer to configuration

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

PORT\_DTC\_FAULT\_DETECTION\_COUNTER'. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-40-0"></span>**7.1.6.6.7 SF 0x17 – reportUserDefMemoryDTCByStatusMask**

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

41 of 155

<span id="page-40-3"></span>**7.1.6.7 Service 0x22 – ReadDataByIdentifier**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

parameter [maxDidToRead](#page-140-3)), the [DM](#page-7-4) shall return a negative response 0x13 (Incorrect

<span id="page-41-2"></span>**[SWS\_DM\_00172] Reaction on Unsupported DataIdentifier** d The [DM](#page-7-4) shall check, whether the DataIdentifier requested by the ReadDataByIdentifier is supported by an existing [DiagnosticReadDataByIdentifier](#page-139-1) in the role [dataIdentifier](#page-127-1) in the configuration. If the requested DataIdentifier is not supported by the configuration a negative response 0x31 (requestOutOfRange) shall be returned. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

Internal DataIdentfiers are predefined DataIdentifiers of the ISO 14229-1[\[1\]](#page-9-2) according to Table C.1, which can be fully provided by [DM](#page-7-4) without a call to external [AA](#page-7-9). They are

**[SWS\_DM\_00173] Classification as Internally implemented DID** d A DataIdentifier shall be classified as internally implemented, if it is explicitly listed in this section and there is no [DiagnosticServiceDataMapping](#page-143-2) or [DiagnosticServiceSwMap](#page-144-2)[ping](#page-144-2) referencing a [DiagnosticDataElement](#page-127-0), which is aggregated by a [Diagnos-](#page-138-2)

Rationale: If there is an explicit mapping in the form [DiagnosticServiceDataMap](#page-143-2)[ping](#page-143-2) or [DiagnosticServiceSwMapping](#page-144-2) to the [DiagnosticReadDataByIden-](#page-139-1)

**[SWS\_DM\_00174] Internally implemented DID ActiveDiagnosticSession-DataIdentifier** d The [DM](#page-7-4) shall implement the diagnostic service 0x22 ReadDataByIdentifier for DataIdentifier 0xF186 "ActiveDiagnosticSessionDataIdentifier" completely internally if classified "internal" according to [\[SWS\\_DM\\_00173\]](#page-41-3), by returning the current active session of the protocol on which the request has been received. c

External DataIdentfiers are DataIdentifiers, which are provided by functionality outside

<span id="page-41-5"></span>**[SWS\_DM\_00175] Classification as Externally implemented DID** d A DataIdentifier shall be classified as externally implemented, if there is a [DiagnosticSer](#page-143-2)[viceDataMapping](#page-143-2) or [DiagnosticServiceSwMapping](#page-144-2) referencing a [Diagnos](#page-127-0)[ticDataElement](#page-127-0), which is aggregated by a [DiagnosticParameter](#page-138-2) in the role

<span id="page-41-6"></span>**[SWS\_DM\_00176] External ReadDataByIdentifier processing** d The [DM](#page-7-4) shall call the method [Read](#page-89-1) of the interface DataIdentifier for every [dataIdentifier](#page-127-1) (see

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-41-4"></span>[tifier](#page-139-1), then the integration explicitly wants to have it implemented externally.

[ticParameter](#page-138-2) in the role [dataIdentifier](#page-127-1). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

message length or invalid format) c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-41-0"></span>**7.1.6.7.1 Internal DataIdentifiers**

<span id="page-41-3"></span>defined in this section.

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-41-1"></span>**7.1.6.7.2 External DataIdentifiers**

the [DM](#page-7-4) (typically in the form of an [AA](#page-7-9)).

[dataIdentifier](#page-127-1). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-41-7"></span>[8.2.1.4\)](#page-89-0). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

42 of 155

**[SWS\_DM\_00177] Negative Response processing** d If one of the external processors raised an ApplicationError of type UDSServiceFailed for a specific [dataIdentifier](#page-127-1), the [DM](#page-7-4) shall return a negative response with the value of the errorContext of the ApplicationError for the specific [dataIdentifier](#page-127-1). The negative response may be different for different [dataIdentifier](#page-127-1), for details see

<span id="page-42-1"></span>**[SWS\_DM\_00179] Positive Response processing** d If an external processors did not raise an ApplicationError, the [DM](#page-7-4) shall return a positive response for the specific [dataIdentifier](#page-127-1), even if one or more of the requested [dataIdentifier](#page-127-1) have raised an ApplicationError of type UDSServiceFailed. If none of the external processors did raise an ApplicationError of type UDSServiceFailed, the [DM](#page-7-4) shall return a positive response for all the [dataIdentifier](#page-127-1)s. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-42-2"></span>**[SWS\_DM\_00236] Realization of UDS service 0x27 SecurityAccess** d The [DM](#page-7-4) shall implement the diagnostic service 0x27 SecurityAccess according to ISO 14229-1[\[1\]](#page-9-2). c

**[SWS\_DM\_00249] Checking Supported Subfunction for RequestSeed** d The [DM](#page-7-4) shall call [GetSeed](#page-94-1) when the requested subfunction value (access type) is similar to the value of the instance of [DiagnosticSecurityAccess](#page-141-0) with [requestSeedId](#page-141-1). c

<span id="page-42-4"></span>**[SWS\_DM\_00362] Checking Supported Subfunction for CompareKey** d The [DM](#page-7-4) shall call [CompareKey](#page-94-2) when the requested subfunction value (access type) - 1 (to get the corresponding requestSeed) is similar to the value of instance of [DiagnosticSe-](#page-141-0)

**[SWS\_DM\_00363] Unsupported Subfunction** d If the requested subfunction value is not configured (no instances of [DiagnosticSecurityAccess](#page-141-0) with [request-](#page-141-1)[SeedId](#page-141-1), as well as the corresponding CompareKey values), a negative response 0x12 (SubfunctionNotSupported) shall be returned. (SubFunction not supported). c

<span id="page-42-5"></span>**[SWS\_DM\_00250] Notification about security-level change** d If [DM](#page-7-4) did successfully change the security-level for a protocol, it shall update the field CurrentActiveProtocols of provided service DiagnosticStatus (see **??**) accordingly. Whether a security level is applicable by the [DiagnosticSecurityAccess](#page-141-0) is defined by [se-](#page-141-2)

**[SWS\_DM\_00270] Counting of attempts to change security level** d The [DM](#page-7-4) module shall count the number of failed attempts to change a requested security level. The

**[SWS\_DM\_00271] Evaluate the number of failed security level change attempts** d The [DM](#page-7-4) shall compare the number of failed [DiagnosticSecurityLevel](#page-142-1) changes

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-42-6"></span>Counter shall be reset if the security level change has passed successfully. c*()*

[curityAccess](#page-141-0) with [requestSeedId](#page-141-1). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

ISO 14229-1[\[1\]](#page-9-2); chapter 10.2. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-42-0"></span>**7.1.6.8 Service 0x27 – SecurityAccess**

<span id="page-42-3"></span>*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

43 of 155

[curityLevel](#page-141-2). c*[\(SRS\\_Diag\\_04198\)](#page-15-5)*

with threshold value [numFailedSecurityAccess](#page-142-2) after each failed attempt.

(exceededNumberOfAttempts).

<span id="page-43-0"></span>**7.1.6.9 Service 0x28 – CommunicationControl**

ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

cation control service. c*[\(SRS\\_Diag\\_04169\)](#page-13-7)*

tionError. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

44 of 155

failed before. c*()*

<span id="page-43-6"></span>was sent out.

tExpired).

c*()*

If the number of failed attempts is below the threshold value [numFailedSecurity-](#page-142-2)[Access](#page-142-2) the [DM](#page-7-4) module shall send a negative response with [NRC](#page-8-13) 0x35 (InvalidKey). If the number of failed attempts reaches the threshold value [numFailedSecurity-](#page-142-2)[Access](#page-142-2) the [DM](#page-7-4) module shall start a delay timer configured with value [security-](#page-142-3)[DelayTime](#page-142-3) (see [\[SWS\\_DM\\_00272\]](#page-43-6)) and send a negative response with [NRC](#page-8-13) 0x36

In both cases a [DiagnosticSecurityLevel](#page-142-1) change must not be done if the attempt

The delay timer represents the required minimum time between security access attempts, after one time negative response with [NRC](#page-8-13) 0x36 (exceededNumberOfAttempts)

**[SWS\_DM\_00272] Expiration of the delay timer** d As long as the delay timer (see [\[SWS\\_DM\\_00271\]](#page-42-6)) configured with threshold value [securityDelayTime](#page-142-3) has not expired, all requests for [DiagnosticSecurityLevel](#page-142-1) change with subfunction value (access type) requestSeed shall be responded with [NRC](#page-8-13) 0x37 (requiredTimeDelayNo-

<span id="page-43-2"></span>**[SWS\_DM\_00140] Realisation of UDS service 0x28 CommunicationControl** d The [DM](#page-7-4) shall implement the diagnostic service 0x28 CommunicationControl according to

<span id="page-43-5"></span>**[SWS\_DM\_00252] Reaction on Unsupported Subfunction** d The [DM](#page-7-4) shall check, whether the Subfunction addressed by the CommunicationControl is supported by an existing [DiagnosticComControl](#page-124-2).[category](#page-148-0) in the configuration and allow further processing. If the Subfunction addressed by the CommunicationControl is not supported by an existing [DiagnosticComControl](#page-124-2).[category](#page-148-0) in the configuration a negative response 0x12 (SubfunctionNotSupported) shall be returned. c*[\(SRS\\_Diag\\_04203\)](#page-15-3)*

<span id="page-43-1"></span>**[SWS\_DM\_00197] Communication control service processing** d The DM shall call the method [Service](#page-86-1) of the interface GenericUDSService to process a communi-

<span id="page-43-3"></span>**[SWS\_DM\_00198] Negative Response processing** d If at least one of the external processors raised an ApplicationError of type UDSServiceFailed, the [DM](#page-7-4) shall return a negative response with the value of the errorContext of the Applica-

<span id="page-43-4"></span>**[SWS\_DM\_00199] Positive Response processing** d If none of the external processors did raise an ApplicationError, the [DM](#page-7-4) shall return a positive response. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-44-0"></span>**7.1.6.10 Service 0x2E – WriteDataByIdentifier**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

returned. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-44-6"></span>*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-44-8"></span>*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

45 of 155

<span id="page-44-1"></span>**7.1.6.11 Service 0x31 – RoutineControl**

<span id="page-44-11"></span>function startRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-44-2"></span>**[SWS\_DM\_00186] Realisation of UDS service 0x2E WriteDataByIdentifier** d The [DM](#page-7-4) shall implement the diagnostic service 0x2E WriteDataByIdentifier according to ISO

<span id="page-44-3"></span>**[SWS\_DM\_00188] Reaction on Unsupported DataIdentifier** d The [DM](#page-7-4) shall check, whether the DataIdentifier addressed by the WriteDataByIdentifier is supported by an existing [DiagnosticWriteDataByIdentifier](#page-148-1) in the role [dataIdentifier](#page-127-1) in the configuration. If the DataIdentifier addressed by the WriteDataByIdentifier is not supported in the configuration a negative response 0x31 (requestOutOfRange) shall be

<span id="page-44-4"></span>**[SWS\_DM\_00189] WriteDataByIdentifier processing** d The [DM](#page-7-4) shall call the method method [Write](#page-89-2) of the interface DataIdentifier (see [8.2.1.4\)](#page-89-0). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-44-5"></span>**[SWS\_DM\_00190] Negative Response processing** d If the external processor raised an ApplicationError of type UDSServiceFailed, the [DM](#page-7-4) shall return a negative response with the value of the errorContext of the ApplicationError. c

**[SWS\_DM\_00191] Positive Response processing** d If the external processor did NOT raise an ApplicationError, the [DM](#page-7-4) shall return a positive response. c

<span id="page-44-7"></span>**[SWS\_DM\_00201] Realisation of UDS service 0x31 RoutineControl** d The [DM](#page-7-4) shall implement the diagnostic service 0x31 RoutineControl according to ISO 14229-1[\[1\]](#page-9-2) for subFunctions startRoutine, stopRoutine and requestRoutineResults. c

**[SWS\_DM\_00202] Check for Supported RoutineIdentifier and Reaction** d The [DM](#page-7-4) shall check, whether the RoutineIdentifier addressed by the RoutineControl is supported by an existing [DiagnosticRoutine](#page-140-4) with a matching [id](#page-140-5) in the configuration. If the RoutineIdentifier addressed by the RoutineControl is not supported a negative response with NRC 0x31 (requestOutOfRange) shall be returned. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-44-9"></span>**[SWS\_DM\_00203] Check for Supported Subfunction and Reaction** d The [DM](#page-7-4) shall check, whether the Subfunction addressed by the RoutineControl is supported by checking the existence of the corresponding attributes [start](#page-141-3) or [stop](#page-141-4) or [requestRe](#page-140-6)[sult](#page-140-6) in the related [DiagnosticRoutine](#page-140-4) configuration. If the Subfunction addressed by the RoutineControl is not supported by the configuration a negative response NRC

<span id="page-44-10"></span>**[SWS\_DM\_00210] RoutineControl startRoutine processing** d The [DM](#page-7-4) shall call the method [Start](#page-91-1) of the interface RoutineService (see [8.2.1.5\)](#page-91-0) to process the sub-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0x12 (SubfunctionNotSupported) shall be returned. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

**[SWS\_DM\_00211] RoutineControl requestRoutineResults processing** d The [D-](#page-7-4)[M](#page-7-4) shall call the method [RequestResults](#page-92-0) of the interface RoutineService (see [8.2.1.5\)](#page-91-0) to process the subfunction requestRoutineResults. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-45-10"></span>**[SWS\_DM\_00212] RoutineControl stopRoutine processing** d The [DM](#page-7-4) shall call the method [Stop](#page-92-1) of the interface RoutineService (see [8.2.1.5\)](#page-91-0) to process the subfunc-

<span id="page-45-3"></span>**[SWS\_DM\_00128] Realisation of UDS service 0x34 RequestDownload** d The [D-](#page-7-4)[M](#page-7-4) shall implement the diagnostic service 0x34 RequestDownload according to ISO

<span id="page-45-4"></span>**[SWS\_DM\_00131] Request download service processing** d The DM shall call the method [Service](#page-86-1) of the interface GenericUDSService to process a request down-

<span id="page-45-5"></span>**[SWS\_DM\_00134] Realisation of UDS service 0x35 RequestUpload** d The [DM](#page-7-4) shall implement the diagnostic service 0x35 RequestUpload according to ISO 14229-1[\[1\]](#page-9-2). c

**[SWS\_DM\_00136] Request upload service processing** d The DM shall call the method [Service](#page-86-1) of the interface GenericUDSService to process a request upload

<span id="page-45-7"></span>**[SWS\_DM\_00137] Realisation of UDS service 0x36 TransferData** d The [DM](#page-7-4) shall implement the diagnostic service 0x36 TransferData according to ISO 14229-1[\[1\]](#page-9-2). c

**[SWS\_DM\_00138] Transfer data service processing** d The DM shall call the method [Service](#page-86-1) of the interface GenericUDSService to process a transfer data service. c

ISO 14229-1[\[1\]](#page-9-2) provides a service 0x36 specific NRC evaluation sequence. This sequence has checks that in rotating order needs to be done by the DM and by the service processor itself. Therefore before actually running the service processor, the service processor needs means to do a certain verification step. As the GenericUDSService has only one single method this is not possible for the GenericUDSService. As a result of this, the entire service specific NRC handling is inside the GenericUDSSer-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

tion stopRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

load service. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-45-6"></span>*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-45-8"></span>*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-45-9"></span>vice for service 0x36.

46 of 155

service. c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-45-1"></span>**7.1.6.13 Service 0x35 – RequestUpload**

<span id="page-45-2"></span>**7.1.6.14 Service 0x36 – TransferData**

<span id="page-45-0"></span>**7.1.6.12 Service 0x34 – RequestDownload**

**[SWS\_DM\_00139] Transfer data service validation** d The DM shall realize all service specific [NRC](#page-8-13) validation with the GenericUDSService of the service processors. c

<span id="page-46-8"></span>**[SWS\_DM\_00141] Realisation of UDS service 0x37 RequestTransferExit** d The [D-](#page-7-4)[M](#page-7-4) shall implement the diagnostic service 0x37 RequestTransferExit according to ISO

<span id="page-46-9"></span>**[SWS\_DM\_00142] Transfer data service processing** d The [DM](#page-7-4) shall call the method [Service](#page-86-1) of the interface GenericUDSService to process a transfer data service. c

**[SWS\_DM\_00143] Transfer data service validation** d The [DM](#page-7-4) shall realize all service specific [NRC](#page-8-13) validation with the GenericUDSService of the service processors. c

<span id="page-46-7"></span>**[SWS\_DM\_00126] Realisation of UDS service 0x3E TesterPresent** d The [DM](#page-7-4) shall internally implement the diagnostic service 0x3E TesterPresent according to ISO

The UDS service ControlDTCSetting is used by a client to stop or resume the updating

**[SWS\_DM\_00229] Support of UDS service ControlDTCSetting** d The [DM](#page-7-4) shall provide the UDS service 0x85 ControlDTCSetting according to ISO 14229-1[\[1\]](#page-9-2). c

<span id="page-46-4"></span>**[SWS\_DM\_00230] Check for supported subfunctions** d If the Subfunction addressed by the ControlDTCSetting according to [\[SWS\\_DM\\_00229\]](#page-46-3) is not supported by the configuration, i.e., there is no [DiagnosticControlDTCSetting](#page-127-2) configured with [dtcSettingParameter](#page-127-3) matching the requested Subfunction value, the [DM](#page-7-4) shall

<span id="page-46-5"></span>**[SWS\_DM\_00231] Invalid value for optional request parameter** d If the [DM](#page-7-4) receives a ControlDTCSetting request with DTCSettingControlOptionRecord != 0xFFFFFF, the

<span id="page-46-6"></span>**[SWS\_DM\_00232] Support of Subfunction 0x01 (ON)** d The [DM](#page-7-4) shall support ControlDTCSetting with subfunction 0x01 (ON). If the [DM](#page-7-4) receives a ControlDTCSetting

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

return a NRC 0x12 (SubfunctionNotSupported). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

[DM](#page-7-4) shall send a NRC 0x31 (RequestOutOfRange). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-46-10"></span>*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-46-0"></span>**7.1.6.15 Service 0x37 – RequestTransferExit**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-46-1"></span>**7.1.6.16 Service 0x3E – TesterPresent**

<span id="page-46-2"></span>**7.1.6.17 Service 0x85 – ControlDTCSetting**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-15-2)*

<span id="page-46-3"></span>of DTC status bits in the server.

*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

47 of 155

with Subfunction 0x01 (ON) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the [DM](#page-7-4) shall enable the storage of all [event](#page-8-2)s and UDS status byte

<span id="page-47-1"></span>**[SWS\_DM\_00233] Support of Subfunction 0x02 (OFF)** d The [DM](#page-7-4) shall support ControlDTCSetting with subfunction 0x02 (OFF). If the [DM](#page-7-4) receives a ControlDTCSetting with Subfunction 0x02 (OFF) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the [DM](#page-7-4) shall disable the storage of all [event](#page-8-2)s and [UDS status](#page-9-9)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

updates. c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

[byte](#page-9-9) updates. c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

48 of 155

<span id="page-47-0"></span>**7.2 Event memory management**

Diagnostic [events](#page-8-2) are used by applications to report the state of a monitored entity to the [DM](#page-7-4). An [event](#page-8-2) uniquely identifies the monitored entity in the system. The [DM](#page-7-4) receives event notifications from the applications and performs defined actions such as [DTC](#page-7-5) status changes or capturing and storage of extended data records or snapshot records. In other words, events are the input source for the event memory management

DM

**Figure 7.2: Example of diagnostic event usage**

<span id="page-48-2"></span>**[SWS\_DM\_00007] Uniqueness of diagnostic events** d An [event](#page-8-2) is unique within the system and the DM shall only support notifications for [events](#page-8-2) from one single source. The implies that only one application can report a certain [event](#page-8-2) and the event

<span id="page-48-3"></span>**[SWS\_DM\_00008] Diagnostic event processing interface** d The DM shall provide a service interface DiagnosticEvent per configured [event](#page-8-2). c*[\(SRS\\_Diag\\_04179\)](#page-14-2)*

**[SWS\_DM\_00165] Considering only events referencing an DTC** d The D-M shall consider configured events according to [\[SWS\\_DM\\_00008\]](#page-48-3) only if a [DiagnosticEventToTroubleCodeUdsMapping](#page-135-0) exists referencing the event and a [DiagnosticEventToTroubleCodeUdsMapping](#page-135-0).[troubleCodeUds](#page-135-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

reporting interface is explicitly not re-entrant. c*[\(SRS\\_Diag\\_04179\)](#page-14-2)*

<span id="page-48-4"></span>The available [events](#page-8-2) are derived from [DiagnosticEvent](#page-132-1).

Middleware

Diag\_Event1 Diag\_Event2 Diag\_Event3

Application Application

<span id="page-48-0"></span>**7.2.1 Diagnostic Events**

<span id="page-48-1"></span>**7.2.1.1 Definition**

unit of the [DM](#page-7-4).

*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

49 of 155

A diagnostic monitor is a routine running inside an [AA](#page-7-9) entity determining the proper functionality of a component. This monitoring function identifies a specific fault type (e.g. short-circuit to ground, missing signal , etc.) for a monitoring path. A monitoring path represents the physical system or a circuit, that is being monitored (e.g. sensor

In general diagnostic monitors are independent from the DM. Once the ECU is started and initialized they are permanently monitoring a part of the system and reporting the state to the DM. There are use cases where it might not be required to continue to monitor the system part and the monitor could stop it's task until a certain situation

**[SWS\_DM\_00066] Monitor initialization** d The [DM](#page-7-4) shall provide the [InitMoni](#page-96-2)[tor](#page-96-2) event of the DiagnosticEventNotification service interface to trigger the initialization of diagnostic [monitors](#page-9-10). The event shall be of type InitMonitor-ReasonType and shall indicate the reason of initialization. c*[\(SRS\\_Diag\\_04185,](#page-14-3)*

**[SWS\_DM\_00067] Monitor initialization for clearing reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-96-2) event with CLEAR value, in case the [DTC](#page-7-5) mapped to the diagnostic [event](#page-8-2) is cleared via the ClearDTC method of the ClearDTC service interface. c

<span id="page-49-3"></span>**[SWS\_DM\_00068] Monitor initialization for operation cycle restart reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-96-2) event with RESTART value, in case the [operation](#page-9-11) [cycle](#page-9-11) of the diagnostic [event](#page-8-2) is (re)started by setting the OperationCycleState

**[SWS\_DM\_00069] Monitor initialization for enable condition reenabling reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-96-2) event with REENABLED value, in case an enable condition mapped to the diagnostic [event](#page-8-2) is changed to fulfilled and this way

**[SWS\_DM\_00070] Monitor initialization for DTC setting reenabling reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-96-2) event with REENABLED value, in case DTC setting

**[SWS\_DM\_00071] Monitor initialization for storage condition reenabling reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-96-2) event with STORAGEREENABLED value, if:

• a FAILED or PASSED status was reported to the [event](#page-8-2) while its storage condi-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• a storage condition mapped to the diagnostic [event](#page-8-2) is changed to fulfilled

The detailed description of enable conditions can be found in [7.2.4.3](#page-63-1) chapter.

field of the OperationCycle service interface. c*[\(SRS\\_Diag\\_04186\)](#page-14-4)*

all related enable conditions of the event are fulfilled. c*()*

is reenabled via the UDS job ControlDTCSetting 0x85. c*()*

• all related storage conditions of the [event](#page-8-2) are fulfilled

input). Each monitoring path is associated with exactly one diagnostic event.

<span id="page-49-0"></span>**7.2.1.2 Monitors**

<span id="page-49-1"></span>arises.

<span id="page-49-2"></span>*[SRS\\_Diag\\_04186\)](#page-14-4)*

*[\(SRS\\_Diag\\_04185\)](#page-14-3)*

tions were disabled

c*()*

50 of 155

The detailed description of storage conditions can be found in [7.2.4.4](#page-63-2) chapter.

<span id="page-50-3"></span>means to ignore a certain reported event in some situations.

Diagnostic events are reported by applications via the method [MonitorAction](#page-96-3) of service interface DiagnosticMonitor. The reported event status is processed by the DM, during the processing the event and DTC status bytes are calculated and DTC related data can be captured and stored in the fault memory. The DM provides also

**[SWS\_DM\_00168] Availability of DiagnosticEvent service interfaces** d The [DM](#page-7-4) shall provide a service interface DiagnosticEvent per configured [DiagnosticEvent](#page-132-1). c

**[SWS\_DM\_00166] Trigger to process event status** d If [MonitorAction](#page-96-3) of service interface DiagnosticEvent is called, the DM shall process the reported diagnostic event

**[SWS\_DM\_00167] Ignoring reported events for not started operation cycles** d A new received [MonitorAction](#page-96-3) event of service interface DiagnosticEvent shall be discarded, if the referenced DiagnosticOperationCylce of this DiagnosticEvent (via

Debouncing of reported [events](#page-8-2) is the capability of the [DM](#page-7-4) to filter out undesirable

<span id="page-50-4"></span>**[SWS\_DM\_00013] Events without debouncing** d If an event is not referenced by any [DiagnosticEventToDebounceAlgorithmMapping](#page-133-0).[diagnosticEvent](#page-133-1), the DM

Monitors will report a EventStatusByteType of PREPASSED or PREFAILED for

**[SWS\_DM\_00089] Reporting PREPASSED or PREFAILED for events without assigned debouncing algorithm** d If [MonitorAction](#page-96-3) is called with PREPASSED or PREFAILED for an event without assigned deboucing algorith, the DM shall interpret a reported PREPASSED as PASSED and PREFAILED as FAILED. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[DiagnosticEventToOperationCycleMapping](#page-134-0)) is set to END. c*()*

noise reported by [monitors](#page-9-10). It can be configured on a per event basis.

shall not use a debounce algorithm for this event. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

There are two kind of different debounce algorithms implemented by the [DM](#page-7-4):

<span id="page-50-0"></span>**7.2.1.3 Reporting**

<span id="page-50-2"></span>*[\(SRS\\_Diag\\_04179\)](#page-14-2)*

status. c*[\(SRS\\_Diag\\_04179\)](#page-14-2)*

<span id="page-50-1"></span>**7.2.1.4 Debouncing**

51 of 155

• Counter-based debouncing

<span id="page-50-5"></span>events that are debounced by the [DM](#page-7-4).

• Time-based debouncing

<span id="page-51-0"></span>**7.2.1.4.1 Debounce algorithm initialization**

*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-51-8"></span>[\[SWS\\_DM\\_00015\]](#page-53-1).

DTCs. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

[event](#page-8-2). c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

memory. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

52 of 155

<span id="page-51-1"></span>**7.2.1.4.2 Counter-based debouncing**

configured thresholds of the internal debounce counter.

debounce counter by linear mapping. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

itor reports PREFAILED. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

counters for all DM supported debounce algorithms.

The [DM](#page-7-4) provides debounce algorithms that are based on internal counters. This chapter describes the general applicable requirements for initialization and resetting these

<span id="page-51-7"></span>**[SWS\_DM\_00085] Debounce counter values after startup** d Upon startup the D-M shall set the debounce counters for all events with activated debouncing to 0. c

For how to activate the debouncing for a certain event refer to [\[SWS\\_DM\\_00014\]](#page-51-2) and

**[SWS\_DM\_00086] Debounce counter value after clearing DTC** d If the DM executes a ClearDTC command, the DM shall set all debounce counters to 0 for all events that have a [DiagnosticEventToTroubleCodeUdsMapping](#page-135-0) to one of the cleared

Counter-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce counter is used. Passed or failed event states for events are calculated by evaluating

<span id="page-51-2"></span>**[SWS\_DM\_00014] Use of counter-based debouncing for events** d The existence of a [DiagnosticEventToDebounceAlgorithmMapping](#page-133-0) with an aggregated [DiagEventDebounceCounterBased](#page-121-2) by [DiagnosticDebounceAlgorithm-](#page-128-2)[Props](#page-128-2).[debounceAlgorithm](#page-128-3) shall activate a counter-based debouncing for this

<span id="page-51-4"></span>**[SWS\_DM\_00018] Internal debounce counter init and storage** d If [Diagnos](#page-128-2)[ticDebounceAlgorithmProps](#page-128-2).[debounceCounterStorage](#page-128-4) is set to false, the D-M shall initialize the event's internal debounce counter to '0' upon startup. If [Diagnos](#page-128-2)[ticDebounceAlgorithmProps](#page-128-2).[debounceCounterStorage](#page-128-4) is set to true, the DM shall initialize the event's internal debounce counter to the value stored in non-volatile

<span id="page-51-3"></span>**[SWS\_DM\_00017] Calculation of the FDC based on the internal debounce counter** d The [DM](#page-7-4) shall calculate the [FDC](#page-8-14) based on the value and range of the internal

<span id="page-51-5"></span>**[SWS\_DM\_00019] Internal debounce counter incrementation** d The [DM](#page-7-4) shall increment the event's internal debounce counter by the configured step-size value of [Di](#page-121-2)[agEventDebounceCounterBased](#page-121-2).[counterIncrementStepSize](#page-121-3), when the mon-

<span id="page-51-6"></span>**[SWS\_DM\_00024] Qualified failed event using counter-based debouncing** d If [t](#page-121-2)he internal debounce counter is greater or equal to [DiagEventDebounceCoun-](#page-121-2)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[terBased](#page-121-2).[counterFailedThreshold](#page-121-4) the [DM](#page-7-4) shall process the event as FAILED.

<span id="page-52-0"></span>**[SWS\_DM\_00020] Internal debounce counter decrementation** d The [DM](#page-7-4) shall decrement the event's internal debounce counter by the configured step-size value of [DiagEventDebounceCounterBased](#page-121-2).[counterDecrementStepSize](#page-121-5), when the

<span id="page-52-4"></span>**[SWS\_DM\_00025] Qualified passed event using counter-based debouncing** d If the internal debounce counter is less or equal to [DiagEventDebounceCounter-](#page-121-2)[Based](#page-121-2).[counterPassedThreshold](#page-121-6) the [DM](#page-7-4) shall process the event as PASSED. c

**[SWS\_DM\_00021] Direct failed qualification of counter-based events** d If the monitor reports FAILED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-121-2).[counterFailedThreshold](#page-121-4). c

**[SWS\_DM\_00029] Direct passed qualification of counter-based events** d If the monitor reports PASSED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-121-2).[counterPassedThreshold](#page-121-6). c

<span id="page-52-2"></span>**[SWS\_DM\_00022] Debounce counter jump up behavior** d If [DiagEventDe](#page-121-2)[bounceCounterBased](#page-121-2).[counterJumpUp](#page-121-7) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCoun](#page-121-2)[terBased](#page-121-2).[counterJumpUpValue](#page-121-8) if PREFAILED is reported for this event and the current debounce counter value is less than [DiagEventDebounceCounter-](#page-121-2)[Based](#page-121-2).[counterJumpUpValue](#page-121-8). After setting the internal debounce counter to [Di](#page-121-2)[agEventDebounceCounterBased](#page-121-2).[counterJumpUpValue](#page-121-8) the processing accord-

<span id="page-52-3"></span>**[SWS\_DM\_00023] Debounce counter jump down behavior** d If PREPASSED is reported for this event and the current debounce counter value is greater than [Di](#page-121-2)[agEventDebounceCounterBased](#page-121-2).[counterJumpDownValue](#page-121-9) and [counterJump-](#page-121-10)[Down](#page-121-10) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCounterBased](#page-121-2).[counterJumpDownValue](#page-121-9). After setting the internal debounce counter to [DiagEventDebounceCounterBased](#page-121-2).[counter-](#page-121-9)[JumpDownValue](#page-121-9) the processing according to [\[SWS\\_DM\\_00020\]](#page-52-0) shall be done. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

ing to [\[SWS\\_DM\\_00019\]](#page-51-5) shall be done. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-52-1"></span>*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-52-5"></span>*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

53 of 155

monitor reports PREPASSED. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

Failed

0

jump down value

step up

jump up value

<span id="page-53-0"></span>**7.2.1.4.3 Time-based debouncing**

<span id="page-53-1"></span>ing configured thresholds of the internal debounce counter.

jump down

step down

jump up

don't jump jump down

**Figure 7.3: Counter-based debouncing**

<span id="page-53-2"></span>**[SWS\_DM\_00028] Debounce counter persistency** d If [DiagnosticDebounceAl](#page-128-2)[gorithmProps](#page-128-2).[debounceCounterStorage](#page-128-4) is set to True, the [DM](#page-7-4) shall store the current value of the debounce counter in non-volatile memory. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

Time-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce timer value is used. Passed or failed event states for events are calculated by evaluat-

**[SWS\_DM\_00015] Use of timer based debouncing for events** d The existence [o](#page-122-4)f a [DiagnosticEventToDebounceAlgorithmMapping](#page-133-0) with an aggregated [Di-](#page-122-4)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

jump up

**Debounce Counter**

**Reports**

PREPASSED

PASSED

PREFAILED

FAILED

Passed

Failed

Passed

**Event status**

54 of 155

AUTOSAR AP Release 17-10

FDC min

FDC max

t

[agEventDebounceTimeBased](#page-122-4) by [DiagnosticDebounceAlgorithmProps](#page-128-2).[de](#page-128-3)[bounceAlgorithm](#page-128-3) shall activate a time-based debouncing for this [event](#page-8-2). c

Note: [DemDebounceCounterStorage](#page-54-7) is not supported for time-based debouncing.

<span id="page-54-0"></span>**[SWS\_DM\_00030] Calculation of the FDC based on the internal debounce timer** d The [DM](#page-7-4) shall calculate the [FDC](#page-8-14) based on the value and range of the internal debounce

The debounce counter is used to count upon a PREFAILED towards the qualified failed

<span id="page-54-1"></span>**[SWS\_DM\_00031] Point in time to start time-based event debouncing** d The [DM](#page-7-4) module shall start the debounce timer to qualify the reported event as failed when the

**[SWS\_DM\_00032] Restrictions on restarting a running event debounce timer for failed** d If the debounce timer of a specific event was already started to qualify the reported event as failed or the event is qualified as failed, the [DM](#page-7-4) shall not restart the

<span id="page-54-3"></span>**[SWS\_DM\_00033] Debounce timer behavior upon reported failed** d If the monitor reports FAILED, the [DM](#page-7-4) shall set the debounce timer value to [DiagEventDebounce-](#page-122-4)

**[SWS\_DM\_00034] Starting the debounce timer** d If the debounce timer to qualify the reported event as failed is not running for an event and PREFAILED is reported, the [DM](#page-7-4)

<span id="page-54-5"></span>**[SWS\_DM\_00035] Restrictions on restarting a running event debounce timer for passed** d If the debounce timer of a specific event was already started to qualify the reported event as passed or the event is qualified as passed, the [DM](#page-7-4) shall not restart

**[SWS\_DM\_00036] Debounce timer behavior upon reported passed** d If the monitor reports PASSED, the [DM](#page-7-4) shall set the debounce timer value to [DiagEventDebounce-](#page-122-4)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

debounce timer upon a further report of PREFAILED. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

module shall start the debounce timer for this event. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-54-6"></span>the debounce timer upon a further report of PREPASSED. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-54-4"></span>[TimeBased](#page-122-4).[timeFailedThreshold](#page-122-5). c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

[TimeBased](#page-122-4).[timePassedThreshold](#page-122-6). c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-54-7"></span>*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

55 of 155

timer by linear mapping. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

and upon a PREPASSED towards a qualified passed.

<span id="page-54-2"></span>monitor reports PREFAILED. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

Failed

0

t failed t passed t failed

t passed

**Figure 7.4: Timer based debouncing**

<span id="page-55-2"></span>**[SWS\_DM\_00038] Continuing a frozen debounce timer** d If a debounce timer is frozen and a new PREPASSED or PREFAILED is reported for this event, the [DM](#page-7-4) module shall continue running the debounce timer starting with the frozen value. c

In some situations the application might want to reset the debouncing or to freeze it. The [DM](#page-7-4) provides the interface ResetEventDebounceStatus to provide some means

**[SWS\_DM\_00040] Definition of debounce counter reset** d To reset the debounce counter of an event, the DM shall set the corresponding debounce counter to zero. For time-based debouncing the debounce timer shall be stopped as well. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

t failed t failed

Passed

Failed

Passed

*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-55-1"></span>*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

56 of 155

<span id="page-55-0"></span>**7.2.1.4.4 Debounce algorithm reset**

<span id="page-55-3"></span>of external control of the debounce counter.

**Event status**

**Debounce Time**

**Reports**

PREPASSED

PASSED

PREFAILED

FAILED

AUTOSAR AP Release 17-10

FDC min (-128)

FDC max (+127)

t

**[SWS\_DM\_00026] Application resetting the debounce counter** d If the interface ResetEventDebounceStatus is called with DebounceResetStatus set to RESET,

While resetting a timer based debounce counter, it is regardless if the timer is counting

**[SWS\_DM\_00037]** d If ResetEventDebounceStatus is called with FREEZE, the [DM](#page-7-4) shall freeze the related debounce timer for event with configured timer based debounc-

<span id="page-56-3"></span>**[SWS\_DM\_00039] Resetting the debounce counter upon starting or restarting an operation cycle** d If an operation cycle is started or restarted, the DM shall reset the debounce counter for all events referenced by [DiagnosticEventToOpera](#page-134-0)[tionCycleMapping](#page-134-0).[diagnosticEvent](#page-134-1) and referencing the started or restarted operation cycle by [DiagnosticEventToOperationCycleMapping](#page-134-0).[operationCy-](#page-134-2)

As described in chapter [7.2.4.3](#page-63-1) enable conditions are used to suppress the result of reported event status information. Enable conditions have also effect on the debouncing

**[SWS\_DM\_00087] Enable condition influence on debouncing behavior** d If an enable condition is not fulfilled for an event according to [\[SWS\\_DM\\_00074\]](#page-63-5) and the debounce algorithm referenced by that event has the [DiagnosticDebounceAlgo](#page-128-2)[rithmProps](#page-128-2).[debounceBehavior](#page-128-5) set to [freeze](#page-129-2), the DM shall freeze the according debounce counter or timer for the time the enabled condition is not fulfilled. This means

<span id="page-56-5"></span>**[SWS\_DM\_00088] ControlDTCSetting influence** d If [DiagnosticDebounceAlgo](#page-128-2)[rithmProps](#page-128-2).[debounceBehavior](#page-128-5) set to [freeze](#page-129-2), the [DM](#page-7-4) shall freeze the internal debounce timer when ControlDTCSetting is set to disabled for the related event. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

that the debounce counter remains unchanged. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-56-1"></span>**7.2.1.4.6 Dependencies to UDS service 0x85 ControlDTCSettings**

the [DM](#page-7-4) shall reset the debounce counter. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-56-2"></span>towards a failed or passed.

ing. c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

[cle](#page-134-2). c*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

<span id="page-56-4"></span>behavior of the [DM](#page-7-4).

*[\(SRS\\_Diag\\_04188\)](#page-14-5)*

57 of 155

<span id="page-56-0"></span>**7.2.1.4.5 Dependencies to enable conditions**

<span id="page-57-0"></span>**7.2.2 DTC Status processing**

<span id="page-57-2"></span>**[SWS\_DM\_00213] DTC status processing** d

The [DM](#page-7-4) shall process the UDS status byte harmonizing with the ISO 14229-1 standard.

ISO 14229-1 Annex D generally defines status byte handling and the corresponding triggerings for them. The following requirements map interfaces and configuration pa-

**[SWS\_DM\_00214] DTC status bit transitions triggered by test results** d The [DM](#page-7-4) shall process the UDS status byte triggered by the test results reported via the [MonitorAction](#page-96-3) of the corresponding DiagnosticEvent service interface. c

Note that if configured, PREPASSED or PREFAILED status reports reported via [Moni](#page-96-3)[torAction](#page-96-3) trigger debounce mechanisms (see [7.2.1.4\)](#page-50-1). These status reports do not have direct impact on the UDS status byte. If the status of an event gets fully qualified after debouncing (i.e. PASSED or FAILED), this information has the same impact on

**[SWS\_DM\_00215] Resetting the status of the DTC** d The [DM](#page-7-4) shall update the status of the UDS status byte by setting **only** the 'testFailed' bit to 0 if if the event [Moni-](#page-96-3)

Rationale: This is an AUTOSAR-specific additional reset condition for the 'testFailed'

**[SWS\_DM\_00216] DTC status bit transitions triggered by operation cycle changes** d The [DM](#page-7-4) shall process the UDS status byte triggered by operation cycle changes set in the OperationCycleState field of the corresponding Opera-

Note that Operation cycles are assigned to events by [DiagnosticEventToOper-](#page-134-0)

**[SWS\_DM\_00217] DTC status bit transitions triggered by ClearDiagnosticInformation UDS service** d The [DM](#page-7-4) shall process the UDS status byte triggered by the clearing of a DTC using the 0x14 ClearDiagnosticInformation UDS service. c

**[SWS\_DM\_00218] Confirmation** d The [DM](#page-7-4) shall confirm the status of the UDS status byte by setting the 'confirmedDTC' bit to 1 if the threshold determined by the corresponding [DiagnosticEvent](#page-132-1).[eventFailureCycleCounterThreshold](#page-132-2) con-

Note that the TripCounter is processed according to the ISO 14229-1 specification.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-57-3"></span>rameters of the [DM](#page-7-4) to generic UDS status bit transition descriptions.

<span id="page-57-4"></span>the status byte as it would have been reported via [MonitorAction](#page-96-3).

[torAction](#page-96-3) is set to RESET\_TESTFAILED. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

tionCycle service interface. c*[\(SRS\\_Diag\\_04178\)](#page-13-8)*

figuration parameter is reached. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-57-5"></span>[ationCycleMapping](#page-134-0) configuration items.

<span id="page-57-1"></span>**7.2.2.1 Status processing**

c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-57-6"></span>*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

58 of 155

<span id="page-57-7"></span>bit.

If aging is supported for an event, the status is handled according to

If there is an indicator mapped to the DTC, the 'warningIndicatorRequested' bit is han-

<span id="page-58-3"></span>**[SWS\_DM\_00219] Observability of the status byte** d The [DM](#page-7-4) shall provide the current status of [events](#page-8-2) and [DTCs](#page-7-5) for the [AA](#page-7-9) via the CurrentEventStatus field of the corresponding DiagnosticEventNotification service interface and via the CurrentDTCStatus field of the corresponding DTCInformation service interface.

The [DM](#page-7-4) shall inform the [AA](#page-7-9) about the status changes of [events](#page-8-2) and [DTCs](#page-7-5) via the CurrentEventStatus field and EventStatusChanged event of the corresponding DiagnosticEventNotification service interface and via the CurrentDTCStatus field and [DTCStatusChanged](#page-99-1) event of the corresponding DTCInformation service

<span id="page-58-5"></span>**[SWS\_DM\_00221] Handling indicator status** d The [DM](#page-7-4) shall handle the status of indicators assigned to [events](#page-8-2) by the [DiagnosticConnectedIndicator](#page-126-1) configuration

<span id="page-58-6"></span>**[SWS\_DM\_00222] Observability of indicator status** d The [DM](#page-7-4) shall provide the status of an indicator via the [IndicatorStatus](#page-104-1) field of the corresponding [IndicatorSta-](#page-104-1)

Note that the status of an indicator is determined by all the status information votes

<span id="page-58-2"></span>**[SWS\_DM\_00223] Handling of 'warningIndicatorRequested' bit** d The [DM](#page-7-4) shall process the 'warningIndicatorRequested' bit of [events](#page-8-2) and [DTCs](#page-7-5) in accordance with the status vote for the assigned indicator. The 'warningIndicatorRequested' bit shall be set in case the status gets confirmed and consequently the [events](#page-8-2) shall vote positively

**[SWS\_DM\_00224] Indicator healing** d The [DM](#page-7-4) shall process indicator healing based on the [DiagnosticIndicator](#page-136-0).[healingCycleCounterThreshold](#page-136-1) configuration parameter of the corrsponding indicator assigned to an event via [Diagnos](#page-126-1)[ticConnectedIndicator](#page-126-1).[indicator](#page-126-2). If the number of cycles ([Diagnostic-](#page-126-1)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-58-4"></span>**[SWS\_DM\_00220] Notification about the changes of the status byte** d

[\[SWS\\_DM\\_00243\]](#page-69-7).

c*[\(SRS\\_Diag\\_04183\)](#page-14-6)*

<span id="page-58-1"></span>**7.2.2.3 Indicators**

59 of 155

item. c*[\(SRS\\_Diag\\_04204\)](#page-15-7)*

[tus](#page-104-1) service interface. c*[\(SRS\\_Diag\\_04204\)](#page-15-7)*

for setting the indicator. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-58-7"></span>For confirmation check [\[SWS\\_DM\\_00218\]](#page-57-6).

provided by events assigned to the corrsponding indicator.

interface. c*[\(SRS\\_Diag\\_04183\)](#page-14-6)*

dled as described in [7.2.2.3.](#page-58-1)

<span id="page-58-0"></span>**7.2.2.2 Status change notifications**

[ConnectedIndicator](#page-126-1).[healingCycle](#page-126-3)) in which the status was reported but not failed reaches the threshold, the 'warningIndicatorRequested' bit shall be set to 0, and the event shall vote negatively for the activation of the indicator. c*[\(SRS\\_Diag\\_04204\)](#page-15-7)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

60 of 155

The [DM](#page-7-4) supports operation cycles according to ISO 14229-1[\[1\]](#page-9-2). Operation cycles have direct effect on the event memory behavior, such as calculation of event or DTC status.

Operation cycles are managed by the [AA](#page-7-9), the DM is notified about changes to operation

<span id="page-60-1"></span>**[SWS\_DM\_00002] Automatic starting of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-137-2).[cycleAutostart](#page-137-3) is set to true, the [DM](#page-7-4) shall set the respective operation cycle [State](#page-101-1) as started during the ECU startup and [DM](#page-7-4) is intiali-

A possible restart of the DM while the ECU is in operating mode, is not considered to

**[SWS\_DM\_00003] Automatic ending of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-137-2).[automaticEnd](#page-137-4) is set to true, the [DM](#page-7-4) shall stop the respective operation cycles [State](#page-101-1) while the ECU is shut down. c*[\(SRS\\_Diag\\_04178\)](#page-13-8)*

<span id="page-60-3"></span>**[SWS\_DM\_00004] Operation cycle persistency** d If the configuration of [Diagnos](#page-137-2)[ticOperationCycle](#page-137-2).[cycleStatusStorage](#page-137-5) is set to true, the [DM](#page-7-4) shall persist the

<span id="page-60-4"></span>**[SWS\_DM\_00169] Restart of operation cycles** d If the field [State](#page-101-1) of the service interface OperationCycle is set to START and [State](#page-101-1) was already set to START before, the DM shall restart the operation cycle and perform all steps triggered with a

<span id="page-60-5"></span>**[SWS\_DM\_00192] Operation cycles are only ended once** d If the field [State](#page-101-1) of the service interface OperationCycle is set to END and [State](#page-101-1) was already set to END before, the DM shall leave the OperationCycleState set to END and take no further

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

operation cycle [State](#page-101-1) over the ECU power cycle. c*[\(SRS\\_Diag\\_04178\)](#page-13-8)*

<span id="page-60-0"></span>**7.2.3 Operation Cycles Management**

Examples of typical operation cycles are:

• Accumulated operating time cycles

<span id="page-60-2"></span>trigger automatic restart of operation cycles.

started operation cycle. c*[\(SRS\\_Diag\\_04178\)](#page-13-8)*

actions. c*[\(SRS\\_Diag\\_04178\)](#page-13-8)*

61 of 155

cycle states using service interface OperationCycle.

• Power up/power down cycle

• Ignition on/off cycles

sation. c*[\(SRS\\_Diag\\_04178\)](#page-13-8)*

The [event memory](#page-8-15) is the database for faults detected by the system. It stores status information for [events](#page-8-2), [DTCs](#page-7-5) and DTC related data. The DM uses the event memory

<span id="page-61-6"></span>**[SWS\_DM\_00056] Availability of the primary event memory** d The [DM](#page-7-4) shall support the [primary event memory](#page-9-12) if a DTC exists having a [DiagnosticMemoryDesti](#page-137-6)[nationPrimary](#page-137-6) referenced by its [DiagnosticTroubleCodeProps](#page-146-0).[memoryDes-](#page-147-2)

<span id="page-61-7"></span>**[SWS\_DM\_00057] Availability of a user-defined event memory** d The [DM](#page-7-4) shall support the [user-defined event memory](#page-9-13) with the number [DiagnosticMemory-](#page-137-0)[DestinationUserDefined](#page-137-0).[memoryId](#page-137-1) if a DTC exists having a [DiagnosticMem](#page-137-0)[oryDestinationUserDefined](#page-137-0) with that user-defined number referenced by its [Di-](#page-146-0)

A diagnostic trouble code ([DTC](#page-7-5)) defines a unique identifier mapped to a diagnostic event. The [DTC](#page-7-5) is used by diagnostics to uniquely identify data within the event memory

**[SWS\_DM\_00060] Set of supported DTCs** d The existence of a [DiagnosticTrou-](#page-147-0)

Note: Due to DM restrictions the 'DiagnosticTroubleCodeObd' and 'DiagnosticTrouble-

**[SWS\_DM\_00058] DTC interpretation format** d The DM shall use one internal DTC format interpretation that is defined in [DiagnosticCommonProps](#page-124-0).[typeOfDtcSup-](#page-126-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[bleCodeUds](#page-147-0) indicates that the DM shall support this DTC. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-61-3"></span>The DTC itself is a 3 byte value, that has different interpretations.

[agnosticTroubleCodeProps](#page-146-0).[memoryDestination](#page-147-2). c*[\(SRS\\_Diag\\_04150\)](#page-13-9)*

**[SWS\_DM\_00055] Supported event memories** d The [DM](#page-7-4) shall support the

for an ISO 14229-1[\[1\]](#page-9-2) compliant handling of the fault memory.

<span id="page-61-5"></span>There can be multiple event memories handled by the DM.

• up to 256 [user-defined event memories](#page-9-13)

according to ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04150\)](#page-13-9)*

<span id="page-61-0"></span>**7.2.4 Event memory**

• [primary event memory](#page-9-12)

[tination](#page-147-2). c*[\(SRS\\_Diag\\_04150\)](#page-13-9)*

<span id="page-61-1"></span>**7.2.4.1 DTC Introduction**

CodeJ1939' are not supported.

[ported](#page-126-0). c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-61-2"></span>**7.2.4.1.1 Format**

62 of 155

<span id="page-61-4"></span>database.

**[SWS\_DM\_CONSTR\_00059] Restriction on supported DTC format** d The DM shall support the following literals from interpreted [DiagnosticCommonProps](#page-124-0).[type-](#page-126-0)

Further information about the format mapping is defined in [\[SWS\\_DM\\_00062\]](#page-38-4).

Besides the term [DTC](#page-7-5), diagnostics uses [DTC groups](#page-8-11) to address a range of single [DTCs](#page-7-5). A [DTC group](#page-8-11) is defined by using a dedicated [DTC](#page-7-5) value out of the range of

A definition of valid [DTC groups](#page-8-11) is provided by ISO 14229-1 [\[1\]](#page-9-2) - Annex D.1. The [DTC](#page-8-11) [group](#page-8-11) is used in diagnostic just as any other [DTC](#page-7-5) value, the [DM](#page-7-4) internally resolved the [DTC group](#page-8-11) and applies the requested operation to all [DTCs](#page-7-5) of that group. The most common [DTC group](#page-8-11) is the group of all DTCs, assigned to the DTC value 0xFFFFFF.

<span id="page-62-1"></span>**[SWS\_DM\_00064] Defintion of DTC groups** d The existence of a [Diagnostic-](#page-145-2)[TroubleCodeGroup](#page-145-2) shall define the existence of the [DTC group](#page-8-11) with the [DTC](#page-7-5) identifier [DiagnosticTroubleCodeGroup](#page-145-2).[groupNumber](#page-146-1) c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-62-2"></span>**[SWS\_DM\_00065] Always supported availability of the group of all DTCs** d The DM shall provide by default the [DTC group](#page-8-11) 'GroupOfAllDTCs' assigned to the DTC group identifier 0xFFFFFF. This is DTC group contains always all configured DTCs. c

**[SWS\_DM\_CONSTR\_00082] Restriction on the configuration of the DTC group GroupOfAllDTCs** d The Dm shall ignore any configuration of a [DiagnosticTrou-](#page-145-2)

A configuration of the DTC group 0xFFFFFF via [DiagnosticTroubleCode-](#page-145-2)[Group](#page-145-2).[groupNumber](#page-146-1) is not required. Within the [DM](#page-7-4) basically all services and diagnostic requests having a [DTC](#page-7-5) as input parameter accept also [DTC group](#page-8-11). As result of this, the operation is applied on all [DTCs](#page-7-5) of that [DTC group](#page-8-11). To provide the reader a clear understanding if the [DTC](#page-7-5) also can be a [DTC group](#page-8-11), it is explicitly mentioned in this specification. In case a [DTC group](#page-8-11) is also valid, the [DTC group](#page-8-11) definition of this

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[bleCodeGroup](#page-145-2).[groupNumber](#page-146-1) with a value of 0xFFFFFF. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

[OfDtcSupported](#page-126-0) (see also [\[SWS\\_DM\\_00058\]](#page-61-3))

The following literals are **not** supported by the DM:

valid [DTCs](#page-7-5) to identify the [group of DTCs](#page-8-11).

• iso11992\_4

• iso14229\_1

• iso15031\_6

<span id="page-62-0"></span>**7.2.4.1.2 Groups**

<span id="page-62-3"></span>*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

chapter applies.

63 of 155

c*()*

• saeJ1939\_73

• saeJ2012\_da

Each DTC is stored in one of the supported event memories according to [\[](#page-61-6)

**[SWS\_DM\_00083] Event memory destination of an DTC** d The existence of [Di](#page-146-0)[agnosticTroubleCodeProps](#page-146-0).[memoryDestination](#page-147-2) shall assign all DTCs referencing this [DiagnosticTroubleCodeProps](#page-146-0) to the [event memory](#page-8-15) referenced by [DiagnosticTroubleCodeProps](#page-146-0).[memoryDestination](#page-147-2). c*[\(SRS\\_Diag\\_04150\)](#page-13-9)*

**[SWS\_DM\_CONSTR\_00084] Each DTC shall be assigned to an event memory destination** d The [DM](#page-7-4) shall only support [DTCs](#page-7-5) with a configured [DiagnosticTrou-](#page-146-0)

<span id="page-63-4"></span>**[SWS\_DM\_00072] Availability of enable condition service interfaces** d The [DM](#page-7-4) shall provide a service interface EnableCondition per configured [DiagnosticEn-](#page-130-3)

[DiagnosticEnableCondition](#page-130-3)s are mapped to [DiagnosticEvent](#page-132-1)s by [Diag-](#page-134-3)

**[SWS\_DM\_00074] Unsatisfied enable conditions** d If any of the enable conditions mapped to the [event](#page-8-2) is not fulfilled, the [DM](#page-7-4) shall ignore [MonitorAction](#page-96-3) ara::com events. Otherwise (all of the enable conditions mapped to the [event](#page-8-2) are fulfilled) shall

In case the storage of event related data is triggered according to the [Diagnostic-](#page-124-0)[CommonProps](#page-124-0).[memoryEntryStorageTrigger](#page-125-2) configuration parameter, or in case the update of event related data is triggered according to the [DiagnosticFreeze-](#page-135-2)[Frame](#page-135-2).[trigger](#page-136-2) or [DiagnosticExtendedDataRecord](#page-135-3).[trigger](#page-135-4) configuration pa-

[DiagnosticStorageCondition](#page-145-3)s are mapped to [DiagnosticEvent](#page-132-1)s by [Diag-](#page-134-4)

**[SWS\_DM\_00078] Unsatisfied storage conditions** d If any of the storage conditions mapped to the [event](#page-8-2) is not fulfilled, the [DM](#page-7-4) shall ignore event data storage and

<span id="page-63-7"></span>**[SWS\_DM\_00079] Fulfilled storage conditions** d If all of the storage conditions mapped to the [event](#page-8-2) are fulfilled, the [DM](#page-7-4) shall allow the storage or respectively update

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

rameters, the [DM](#page-7-4) shall check all storage conditions assigned to the event.

<span id="page-63-6"></span>[nosticEventToStorageConditionGroupMapping](#page-134-4)s.

accept and process the [MonitorAction](#page-96-3) ara::com events. c*[\(SRS\\_Diag\\_04192\)](#page-14-7)*

<span id="page-63-0"></span>**7.2.4.2 Destination**

<span id="page-63-3"></span>[SWS\\_DM\\_00056\]](#page-61-6) and [\[SWS\\_DM\\_00057\]](#page-61-7).

[bleCodeProps](#page-146-0).[memoryDestination](#page-147-2). c*()*

[ableCondition](#page-130-3). c*[\(SRS\\_Diag\\_04192\)](#page-14-7)*

<span id="page-63-5"></span>[nosticEventToEnableConditionGroupMapping](#page-134-3)s.

<span id="page-63-1"></span>**7.2.4.3 EnableConditions**

<span id="page-63-2"></span>**7.2.4.4 StorageConditions**

updates. c*[\(SRS\\_Diag\\_04192\)](#page-14-7)*

64 of 155

of event related data. c*[\(SRS\\_Diag\\_04192\)](#page-14-7)*

<span id="page-64-6"></span>**[SWS\_DM\_00148] Persistent storage of event memory entries** d The [DM](#page-7-4) shall be

• snapshot data if configured (at least one corresponding [DiagnosticTrouble-](#page-146-0)

• extended data if configured (at least one corresponding [DiagnosticTrouble-](#page-146-0)[CodeProps](#page-146-0).[extendedDataRecord](#page-146-3) reference exisits in the configuration)

<span id="page-64-7"></span>**[SWS\_DM\_00150] Primary trigger for event memory entry storage** d Creating and storing memory entries (incl. collecting DTC-related data) shall be triggered according to the [DiagnosticCommonProps](#page-124-0).[memoryEntryStorageTrigger](#page-125-2) configu-

Note that for updating snapshot record and extended data information record specific

<span id="page-64-3"></span>**[SWS\_DM\_00151] Snapshot record numeration** d In case [DiagnosticCommon-](#page-124-0)[Props](#page-124-0).[typeOfFreezeFrameRecordNumeration](#page-126-4) is set to calculated, snapshot records shall be numbered consecutively starting with 1 in their chronological order. If the parameter is set to configured, configured record numbers shall be used based on the [DiagnosticFreezeFrame](#page-135-2).[recordNumber](#page-135-5) configuration parameters of the

<span id="page-64-4"></span>**[SWS\_DM\_00152] Number of snapshot records for a DTC** d In case [Diagnos](#page-124-0)[ticCommonProps](#page-124-0).[typeOfFreezeFrameRecordNumeration](#page-126-4) is set to calculated, the number of snapshot records the [DM](#page-7-4) is able to store for a [DTC](#page-7-5) shall be determined by the [DiagnosticTroubleCodeProps](#page-146-0).[maxNumberFreezeFrameRecord](#page-147-3)[s](#page-147-3) configuration parameter. In case [DiagnosticCommonProps](#page-124-0).[typeOfFreeze-](#page-126-4)[FrameRecordNumeration](#page-126-4) is set to configured, the number of snapshot records is determined by the number of [DiagnosticFreezeFrame](#page-135-2)s configured for a DTC. c

Note that different snapshot records represent different snapshots collected in different

<span id="page-64-5"></span>**[SWS\_DM\_00153] Triggering for snapshot record storage** d The data collection and the storage of the snapshot record shall be triggered by the [DiagnosticFreeze-](#page-135-2)[Frame](#page-135-2).[trigger](#page-136-2) configuration parameter. The data layout of snapshot records is de-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

configuration options are available. For details check the following sections.

able to persistently store the status of all [DTCs](#page-7-5) and its DTC related data:

[CodeProps](#page-146-0).[freezeFrame](#page-146-2) reference exisits in the configuration)

<span id="page-64-0"></span>**7.2.4.5 DTC related data**

c*[\(SRS\\_Diag\\_04211\)](#page-15-8)*

*[\(SRS\\_Diag\\_04205\)](#page-15-9)*

points in time.

65 of 155

<span id="page-64-1"></span>**7.2.4.5.1 Triggering for data storage**

ration parameter. c*[\(SRS\\_Diag\\_04211\)](#page-15-8)*

<span id="page-64-2"></span>**7.2.4.5.2 Storage of snapshot record data**

respective snapshot records. c*[\(SRS\\_Diag\\_04205\)](#page-15-9)*

fined by the [DiagnosticTroubleCodeProps](#page-146-0).[freezeFrameContent](#page-146-4) configuration class. Each referenced [DiagnosticDataIdentifier](#page-128-0) shall be captured in its order

<span id="page-65-4"></span>**[SWS\_DM\_00273] Notification event upon [snapshot record](#page-9-14) updates** d After the DM has captured and stored a new snapshot record or overwritten an existing snapshot record with new data, the DM shall update the ara::com field [SnapshotRecordUp-](#page-99-2)

<span id="page-65-5"></span>**[SWS\_DM\_00154] Number of extended data for a DTC** d The [DM](#page-7-4) shall store zero or one extended data for a [DTC](#page-7-5). Extended data consists of extended data records. If at least one [DiagnosticTroubleCodeProps](#page-146-0).[extendedDataRecord](#page-146-3) is configured for the corresponding DTC, the extended data shall be present in the event memory

Note that contrary to snapshot records, extended data records do not necessarily represent data collected in different points in time. Extended data consists of a configurable number of extended data records, which are all collected when the respective memory entry is created in the event memory. The update mechanism of extended

**[SWS\_DM\_00155] Extended data record numeration** d Extended data record numbers shall always be determined by the configuration. The [DiagnosticExtended-](#page-135-3)[DataRecord](#page-135-3).[recordNumber](#page-135-6) configuration parameter defines the record number for

<span id="page-65-7"></span>**[SWS\_DM\_00156] Triggering for extended data record storage and updates** d The data collection and storage of the extended data record shall be triggered by the [DiagnosticCommonProps](#page-124-0).[memoryEntryStorageTrigger](#page-125-2) trigger condition. Updating extended data records after being first stored, shall be configurable with the [DiagnosticExtendedDataRecord](#page-135-3).[update](#page-135-7) configuration parameter. The data layout of extended data record is defined by the order of [DiagnosticExtended-](#page-135-3)[DataRecord](#page-135-3).[recordElement](#page-135-8). Each [DiagnosticDataElement](#page-127-0) shall be captured

Clearing a [DTC](#page-7-5) or a [DTC group](#page-8-11) is the ability of the [DM](#page-7-4) to reset the DTC status byte

**[SWS\_DM\_00116] Clearing a [DTC group](#page-8-11)** d When the DM is about to clear a [DTC](#page-8-11) [group](#page-8-11) is shall apply the same clear operation process as for a single [DTC](#page-7-5) on all the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

in its order via the DataElement service interface. c*[\(SRS\\_Diag\\_04206\)](#page-15-10)*

<span id="page-65-2"></span>and deleting DTC assigned snapshot records and extended data records.

<span id="page-65-3"></span>[DTCs](#page-7-5) of the [DTC group](#page-8-11) which is cleared. c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

via the DataIdentifier service interface. c*[\(SRS\\_Diag\\_04205\)](#page-15-9)*

<span id="page-65-0"></span>**7.2.4.5.3 Storage of extended data**

entry. c*[\(SRS\\_Diag\\_04206\)](#page-15-10)*

<span id="page-65-6"></span>data records is configurable.

<span id="page-65-1"></span>**7.2.4.6 Clearing DTCs**

66 of 155

each extended data record. c*[\(SRS\\_Diag\\_04206\)](#page-15-10)*

[dated](#page-99-2) of the service interface DTCInformation. c*[\(SRS\\_Diag\\_04184\)](#page-14-8)*

**[SWS\_DM\_00117] Clearing a DTC** d When the [DM](#page-7-4) is about to clear a [DTC](#page-7-5) it shall reset the event and UDS status bytes and clear the [snapshot records](#page-9-14) and [extended](#page-8-16)

The [DM](#page-7-4) supports more than one diagnostic clients as described in chapter [7.1.3.](#page-21-0) All configured clients can simultaneously send a ClearDTC diagnostic request. This chap-

**[SWS\_DM\_00144] Parallel clearing DTCs in different [DiagnosticMemoryDesti](#page-136-3)[nation](#page-136-3)** d The DM shall support parallel clearing of DTCs if the target of the clear DTC operation is a different [DiagnosticMemoryDestination](#page-136-3). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

<span id="page-66-3"></span>**[SWS\_DM\_00145] Allow only one simultaneous clear DTC operation for one [Di](#page-136-3)[agnosticMemoryDestination](#page-136-3)** d If a diagnostic client is clearing the DTCs of a [Di](#page-136-3)[agnosticMemoryDestination](#page-136-3) the DM shall lock the clear DTC operation for all other clients requesting to clear the DTCs of the same [DiagnosticMemoryDesti-](#page-136-3)

<span id="page-66-4"></span>**[SWS\_DM\_00146] Unlock clear DTC operation for one [DiagnosticMemoryDes](#page-136-3)[tination](#page-136-3)** d After the DM has finished the clear DTC operation, it shall unlock the clear DTC operation for this [DiagnosticMemoryDestination](#page-136-3). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

<span id="page-66-5"></span>**[SWS\_DM\_00147] Behavior while trying to clear DTCs on a locked [Diagnos](#page-136-3)[ticMemoryDestination](#page-136-3)** d If the DM is requested to clear DTCs of a [Diagnos](#page-136-3)[ticMemoryDestination](#page-136-3) and the DM has locked this [DiagnosticMemoryDesti](#page-136-3)[nation](#page-136-3) for clearing DTCs according to [\[SWS\\_DM\\_00144\]](#page-66-2), the DM shall refuse the second clear DTC operation and shall return a NRC 0x22 (ConditionsNotCorrect). c

In certain situations it is desirable to avoid that a [DTC](#page-7-5) is cleared from the fault memory

**[SWS\_DM\_00118] Event specific configuration to allow clearing of a DTC** d For all events having the [DiagnosticEvent](#page-132-1).[eventClearAllowed](#page-132-3) set to [requiresCall](#page-133-2)[backExecution](#page-133-2) the [DM](#page-7-4) shall provide internal information if an [event](#page-8-2) can be cleared

<span id="page-66-7"></span>**[SWS\_DM\_00119] Init value for events with clear allowed information** d Upon startup, the [DM](#page-7-4) shall set all events having an event specific information to get cleared

Please note that the DM has a different semantics in interpretation of [Diagnos](#page-132-1)[ticEvent](#page-132-1).[eventClearAllowed](#page-132-3). While Autosar Diagnostic Extract Template [\[2\]](#page-9-3)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

according to [\[SWS\\_DM\\_00118\]](#page-66-6) to forbid the clearance. c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

<span id="page-66-6"></span>and an application can decide if a certain [DTC](#page-7-5) can be cleared or not.

[data records](#page-8-16) stored for this [DTC](#page-7-5). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

<span id="page-66-2"></span>ter describes the [DM](#page-7-4) behavior in this situations.

<span id="page-66-1"></span>**7.2.4.6.2 Application permission to clear a DTC**

[nation](#page-136-3). c*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

*[\(SRS\\_Diag\\_04180\)](#page-14-0)*

or not. c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

67 of 155

<span id="page-66-0"></span>**7.2.4.6.1 Locking of the DTC clearing process by an client**

mentions a callback from the diagnostic management to the application, the DM provides an interface for the application and it is up to the application to call the [DM](#page-7-4) to allow the clearance of such an event. As by default the clear operation is forbidden for an event, the applications need to ensure that they allow the clearance of an event before

**[SWS\_DM\_00120] Description of application interface to control the clear event behavior** d If the interface SetClearAllowed is called the [DM](#page-7-4) shall use the value of the parameter IsClearAllowed as the new clear allowed state. A value of "false" will

**[SWS\_DM\_00125] Linking between event clear allowed and clearing a DTC** d If one [DiagnosticEventToTroubleCodeUdsMapping](#page-135-0) exists with [DiagnosticEvent-](#page-135-0)[ToTroubleCodeUdsMapping](#page-135-0).[diagnosticEvent](#page-135-9) referencing an event with configured allowance to clear a [DTC](#page-7-5), the [DM](#page-7-4) shall allow the clear the [DTC](#page-7-5) referenced by [Di](#page-135-0)[agnosticEventToTroubleCodeUdsMapping](#page-135-0).[troubleCodeUds](#page-135-1) by evaluating the

<span id="page-67-2"></span>The effect of a forbidden clear DTC operation is described in the requirements below:

**[SWS\_DM\_00123] Block status byte clearing during a clear DTC operation** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrouble-](#page-135-0)[CodeUdsMapping](#page-135-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-67-0) and the event has [DiagnosticEven](#page-132-1)[t](#page-132-1).[clearEventBehavior](#page-132-4) set to [noStatusByteChange](#page-123-2), the DM shall not change

<span id="page-67-3"></span>**[SWS\_DM\_00124] Limited status byte clearing during a clear DTC operation** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrouble-](#page-135-0)[CodeUdsMapping](#page-135-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-67-0) and the event has [DiagnosticEven](#page-132-1)[t](#page-132-1).[clearEventBehavior](#page-132-4) set to [onlyThisCycleAndReadiness](#page-123-3), the DM shall set

<span id="page-67-1"></span>**[SWS\_DM\_00121] Forbidden clearing of snapshot records and extended data records** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrou](#page-135-0)[bleCodeUdsMapping](#page-135-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-67-0), the DM shall leave all snapshot records and

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

extended data records for this DTC unchanged. c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

<span id="page-67-4"></span>forbid, a value of "true" will allow a clear DTC operation. c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

<span id="page-67-0"></span>a diagnostic clear DTC command is executed.

state of clear allow information. c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

the event and DTC status byte. c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

the event and DTC status bytes:

to '0'. c*[\(SRS\\_Diag\\_04191\)](#page-14-1)*

68 of 155

• Bit 1 TestFailedThisOperationCycle

• Bit 5 TestFailedSinceLastClear

• Bit 4 TestNotCompletedSinceLastClear

• Bit 6 TestNotCompletedThisOperationCycle

<span id="page-68-0"></span>**7.2.4.6.3 DTC clearing triggered by application**

<span id="page-68-3"></span>instance of the ClearDTC interface. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

WRONG\_DTC for that method call. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

trigger the error MEMORY\_ERROR. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

WRONG\_DTCORIGIN. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

<span id="page-68-7"></span>error BUSY. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

69 of 155

DTC apply in either case. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

DTCOrigin. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

<span id="page-68-1"></span>the clearing process.

Besides the UDS request ClearDiagnosticInformation according to [7.1.6.5.1](#page-37-0) the DM supports the use case that the fault memory is cleared by an application call. One of the use cases is clearing of user-defined fault memory for diagnostic implementation without the ISO 14229-1[\[1\]](#page-9-2) extension as described in chapter [7.1.6.5.1.](#page-37-0) This could be realized using a dedicated diagnostic routine service, whose application is in charge of

**[SWS\_DM\_00260] Singleton interface ClearDTC** d The DM shall support one single

**[SWS\_DM\_00262] Common semantic behavior for clear triggered via diagnostics or application** d The clear DTC operation itself is semantically identical, independent if triggered via diagnostic service or application method call. All requirements for clear

<span id="page-68-2"></span>**[SWS\_DM\_00261] Usage of ClearDTC** d If the method [Clear](#page-100-1) of the interface ClearDTC is called, the DM shall clear the [DTC](#page-7-5) or [DTC group](#page-8-11) provided in the parameter DTC. The clear DTC shall clear the fault memory provided by the parameter

<span id="page-68-4"></span>**[SWS\_DM\_00263] ClearDTC call on invalid DTC or DTCgroup** d If the method [Clear](#page-100-1) of the interface ClearDTC is called and the parameter DTC has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-62-1) or configured DTC by [DiagnosticTroubleCodeUds](#page-147-0).[udsDtcValue](#page-147-1), the DM shall trigger the error

<span id="page-68-5"></span>**[SWS\_DM\_00264] ClearDTC call on invalid DTCOrigin** d If the method [Clear](#page-100-1) of the interface ClearDTC is called and the parameter DTCOrigin has no matching configured [DiagnosticMemoryDestination](#page-136-3) exists, the DM shall trigger the error

<span id="page-68-6"></span>**[SWS\_DM\_00265] ClearDTC called while another clear operation is in progress** d If the method [Clear](#page-100-1) of the interface ClearDTC is called and another clear DTC operation is currently in progress for the selected DTCOrigin, the DM shall trigger the

**[SWS\_DM\_00266] ClearDTC processing in case of memory errors** d If the method [Clear](#page-100-1) of the interface ClearDTC is called and the DM detects physical memory errors and thus cannot guarantee that the clear operation was done succesfully, the DM shall

<span id="page-68-8"></span>**[SWS\_DM\_00267] Possible failure of ClearDTC** d If the method [Clear](#page-100-1) of the interface ClearDTC is called and the clear operation fails due to the reasons according to

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00122\]](#page-36-5), the DM shall trigger the error FAILED. c*[\(SRS\\_Diag\\_04194\)](#page-14-9)*

<span id="page-69-1"></span>**[SWS\_DM\_00237] Aging** d The [DM](#page-7-4) shall only support [aging](#page-8-17) for events if the corresponding [DiagnosticEvent](#page-132-1).[agingAllowed](#page-132-5) configuration parameter is set. c

<span id="page-69-2"></span>**[SWS\_DM\_00238] Aging and healing** d If an indicator is configured for the corresponding event, the process of aging (counting of aging counter) shall be started only after the healing is completed ('warningIndicatorRequested' bit is set to 0). c

<span id="page-69-3"></span>**[SWS\_DM\_00239] Aging counter** d The [DM](#page-7-4) shall support an aging counter for each

Note that this counter shall be available as internal data element of extended data or

**[SWS\_DM\_00240] Processing the aging counter** d The [DM](#page-7-4) shall only allow processing the aging counter if the related DTC is stored in the event memory and the status

<span id="page-69-5"></span>**[SWS\_DM\_00241] Aging cycle and threshold** d If [aging](#page-8-17) is supported for an event, the aging counter shall be calculated based on the [DiagnosticAging](#page-123-4).[thresh](#page-123-5)[old](#page-123-5) and [DiagnosticAging](#page-123-4).[agingCycle](#page-123-6) configuration parameters referenced by the [DiagnosticTroubleCodeProps](#page-146-0).[aging](#page-146-5) configuration parameter of the DTC assigned to the event. The threshold defines the number of aging cycles in which the status was reported but not failed, this shall be calculated by the counter. After aging, the event memory entry shall be deleted (aged) from the event memory. c

**[SWS\_DM\_00242] Reoccurrence after aging** d The [DM](#page-7-4) shall handle the reoccurrence of unlearned events like new events, since they were previously deleted from the event

<span id="page-69-7"></span>**[SWS\_DM\_00243] Aging-related UDS status byte processing** d As a consequence of aging, the [DM](#page-7-4) shall set 'testFailedSinceLastClear' and 'confirmedDTC' status bits to

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-69-0"></span>**7.2.4.7 Aging**

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

<span id="page-69-4"></span>snapshot record.

<span id="page-69-6"></span>*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

0. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

70 of 155

event memory entry. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

is qualified as passed. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

memory by aging. c*[\(SRS\\_Diag\\_04010\)](#page-13-6)*

The Autosar Diagnostic Extract Template [\[2\]](#page-9-3) is used for the DM configuration. By design this format is made as exchange format between the tools in the diagnostic workflow, in different steps data is added. To accommodate the fact that data is incomplete and refined in a later step, the DEXT allows most of the elements to be optional and added at a later point in time. However at the point in time, when the Autosar Diagnostic Extract Template [\[2\]](#page-9-3) is used to configure the DM, a certain minimum content is required. In this chapter a loose list of Autosar Diagnostic Extract Template [\[2\]](#page-9-3) constraints is given. The mentioned elements need to be present so that the DM can be configured. Also the reaction on such missing elements is implementation specific, it is stated that the DM will not be able to behave as described in the document. A possible but not mandatory reaction is to refuse the DM generation at all and forcing the user to

**[SWS\_DM\_CONSTR\_00168] Required operation cycles for diagnostic events** d Each [DiagnosticEvent](#page-132-1) requires exactly one [DiagnosticEventToOpera](#page-134-0)[tionCycleMapping](#page-134-0) referencing the [diagnosticEvent](#page-134-1) and one [DiagnosticOp-](#page-137-2)

**[SWS\_DM\_CONSTR\_00206] Supported format for data identifier for VIN-DataIdentifier** d A [DiagnosticDataIdentifier](#page-128-0) with [representsVin](#page-128-1) set to true, requires that it aggregates only one [DiagnosticParameter](#page-138-2) which itself aggregates

<span id="page-70-1"></span>**[SWS\_DM\_CONSTR\_00207] Required VINDataIdentifier** d If DoIP is used as transport protocol according to [\[SWS\\_DM\\_00005\]](#page-17-2) exactly one [DiagnosticDataIdenti-](#page-128-0)

According to [\[SWS\\_DM\\_00005\]](#page-17-2) the DoIP transport layer is always implemented and [\[SWS\\_DM\\_CONSTR\\_00207\]](#page-70-1) always applies. For completeness it is to mention that implementations without DoIP the presence of VINDataIdentifier is recommended, but

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

a [DiagnosticDataElement](#page-127-0) having a 17 byte uint8 array as [baseType](#page-150-0). c*()*

[fier](#page-128-0) with [representsVin](#page-128-1) set to true shall exist in the configuration. c*()*

<span id="page-70-0"></span>**7.3 Required Configuration**

provide complete data.

<span id="page-70-2"></span>[erationCycle](#page-137-2). c*()*

not mandatory.

71 of 155

<span id="page-71-0"></span>**8 API specification**

This chapter lists all types provided by the [DM](#page-7-4).

<span id="page-71-2"></span>**8.1.1 Diagnostic service management**

*Name* DiagnosticSessionType

*Description* Represents valid values for Diagnostic Sessions

DIAGNOSTIC\_SESSION

configuration dependent 0x40 -

SAFETY\_SYSTEM\_ DIAGNOSTIC\_SESSION

*Description* Represents valid values for Security-Levels

— AUTOSAR CONFIDENTIAL —

PROGRAMMING\_

SESSION

EXTENDED\_

DEFAULT\_SESSION 0x01 UDS standardized default

0x7E

session

0x02 UDS standardized

0x03 UDS standardized

session

Value =

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0x04 UDS standardized safety

programming session

extended diagnostic

system diagnostic session

Symbol and Value can be deduced from [DEXT](#page-7-10) Symbol = short-name of [DiagnosticSession](#page-144-0)

[DiagnosticSession](#page-144-0).[id](#page-144-1)

<span id="page-71-3"></span>**8.1.1.1 DiagnosticSessionType**

*Derived from* Texttable, uint8

*Kind* Type

<span id="page-71-4"></span>**8.1.1.2 SecurityLevelType**

*Kind* Type

72 of 155

*Name* Security-Level Type

*Derived from* Texttable, uint8

*Range*

<span id="page-71-1"></span>**8.1 Type definitions**

SEC\_LEV\_LOCKED 0x00 No active unlocked

*Description* Represents the predefined/valid keys, which are available within the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

optional MetaInfo the DM provides in service processor calls.

0x01 - 0x21

SEC\_LEV\_

<span id="page-72-0"></span>**8.1.1.3 MetaInfoKeyType**

*Kind* Type

73 of 155

*Name* MetaInfoKeyType

*Derived from* Texttable, uint8

{DiagnosticSecurityLevel}

AUTOSAR AP Release 17-10

security-level (default)

requestSeed/sendKey (values: 0x01 - 0x42). Security-Level value corresponds to securityAccessType requestSeed value (0x01, 0x03, 0x05, .., 0x41)

Subfunctions

Variation:

Security-Level assigned to

{DiagnosticSecurityLevel} = short name of [Diagnos](#page-142-1)[ticSecurityLevel](#page-142-1)

SA 0x00 UDS Source Address from

TA 0x01 UDS Target Address to

REQUEST\_HANDLE 0x02 Key for the RequestHandle

REQUEST\_TYPE 0x03 Indicator whether request is

SUPP\_POS\_RESP 0x06 Key for the flag, whether

PROTOCOL\_ID 0x07 Key for the ID of the

— AUTOSAR CONFIDENTIAL —

74 of 155

AUTOSAR AP Release 17-10

request has been sent. The value in the MetaInf Map for this key, will be a stringified

which the diagnostic

form of UDS source address in hex. For example tester SA of decimal 240 will have the stringified value "F0"

which the diagnostic

form of UDS source address in hex. For

value "3B"

"FUNC".

"FLASE"

the protocol ID.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

request has been sent. The value in the MetaInf Map for this key, will be a stringified

example TA of decimal 59 will have the stringified

parameter of the current service request. The value in the MetaInf Map for this key, will be the stringified decimal representation of the RequestHandle.

functional or physical addressed. The value in the MetaInf Map for this key, will be either "PHYS" or

positive response shall be suppressed for current request. The value in the MetaInf Map for this key, will be the either "TRUE" or

[Diagnostic Protocol](#page-8-1) to which the current request is assigned. The value in the MetaInf Map for this key, will be the stringified decimal representation of

DOIP\_LOCAL\_IP 0x08 Key for the local IP address

DOIP\_LOCAL\_PORT 0x09 Key for the local port

— AUTOSAR CONFIDENTIAL —

75 of 155

AUTOSAR AP Release 17-10

on which the current request gets received in case of [DoIP](#page-8-4) is used as UDS transport layer (this might be of interest in case the ECU is multi-homed

and could receive diagnostic requests via [DoIP](#page-8-4) on different

RFC 4291)

number on which the current request gets

the port number.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

received in case of [DoIP](#page-8-4) is used as UDS transport layer. The value in the MetaInf Map for this key, will be the stringified decimal representation of

interfaces). The value in the MetaInf Map for this key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts separated with ":" according to section 2.2 of

DOIP\_REMOTE\_IP 0x0A Key for the remote IP

DOIP\_REMOTE\_PORT 0x0B Key for the remote port

*Derived from* Map<key=MetaInfoKeyType, value=variable-length-string> *Description* Meta-Inf map, which contains key-value pairs according to

*Description* Represents UDS Error Codes, which can be returned by the external

— AUTOSAR CONFIDENTIAL —

MetaInfoKeyType (see [8.1.1.3\)](#page-72-0)

<span id="page-75-0"></span>**8.1.1.4 MetaInfoType**

*Kind* Type

*Kind* Type

76 of 155

*Name* MetaInfoType

<span id="page-75-1"></span>**8.1.1.5 UDSResponseCodeType**

*Derived from* Texttable, uint8

*Name* UDSResponseCodeType

service processor.

AUTOSAR AP Release 17-10

address on which the current request gets

RFC 4291)

number on which the current request gets

the port number.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

received in case of [DoIP](#page-8-4) is used as UDS transport layer. The value in the MetaInf Map for this key, will be the stringified decimal representation of

received in case of [DoIP](#page-8-4) is used as UDS transport layer. The value in the MetaInf Map for this key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts separated with ":" according to section 2.2 of

0x13 According to ISO.

0x25 According to ISO.

0x26 According to ISO.

0x72 According to ISO.

0x78 According to ISO.

0x7E According to ISO.

0x7F According to ISO.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

further service processing and no response (silently ignore request message).

GeneralReject 0x10 According to ISO. ServiceNotSupported 0x11 According to ISO. SubfunctionNotSupported 0x12 According to ISO.

BusyRepeatRequest 0x21 According to ISO. ConditionsNotCorrect 0x22 According to ISO. RequestSequenceError 0x24 According to ISO.

RequestOutOfRange 0x31 According to ISO. SecurityAccessDenied 0x33 According to ISO. invalidKey 0x35 According to ISO. exceedNumberOfAttempts 0x36 According to ISO. requiredTimeDelayNotExpired0x37 According to ISO. uploadDownloadNotAccepted 0x70 According to ISO. transferDataSuspended 0x71 According to ISO.

wrongBlockSequenceCounter 0x73 According to ISO.

NoProcessingNoResponse 0xFF Deviating from ISO - no

IncorrectMessageLength

NoResponseFromSubnet

FailurePreventsExecutionOf

OrInvalidFormat

*Range*

Component

RequestedAction

GeneralProgramming

ResponsePending

InActiveSession

ServiceNotSupported InActiveSession

requestCorrectlyReceived

SubFunctionNotSupported

*Description* Type used in the method confirmed for the status of the service

— AUTOSAR CONFIDENTIAL —

Failure

<span id="page-76-0"></span>**8.1.1.6 ConfirmationStatusType**

*Derived from* Texttable, uint8

*Kind* Type

77 of 155

*Name* ConfirmationStatusType

processing

RES\_POS\_OK 0x00 Positive response has been

*Range*

*Range*

78 of 155

<span id="page-77-0"></span>**8.1.1.7 DiagnosticProtocolType**

*Derived from* Texttable, uint8

*Kind* Type

*Name* DiagnosticProtocolType

<span id="page-77-1"></span>**8.1.1.8 DiagnosticProtocolStatusType**

*Kind* Struct

*Name* DiagnosticProtocolStatusType

*Description* Represents the status of an Active Protocol

*Description* Represents the type of a Diagnostic Protocol.

RES\_POS\_NOT\_OK 0x01 Positive response has not

RES\_NEG\_NOT\_OK 0x03 Negative response has not

RES\_POS\_SUPPRESSED 0x04 Positive answer suppressed

UDS\_ON\_IP 0x05 Diagnostic Protocol

SUPPLIER\_PROTOCOL\_1 0xF0 Supplier-

SUPPLIER\_PROTOCOL\_15 0xFE Supplier-

— AUTOSAR CONFIDENTIAL —

... ... ...

RES\_NEG\_OK 0x02 Negative response has

AUTOSAR AP Release 17-10

sent out successfully

been sent out successfully

been sent out successfully

been sent out successfully

according to ISO

1

15

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

14229-1[\[1\]](#page-9-2), ISO14229-5 [\[9\]](#page-10-5) and ISO 13400-2 [\[10\]](#page-10-6)

specific/proprietary protocol

specific/proprietary protocol

*Name Type Description*

TypeStatus Type

Session Type

Level Type

PROTOCOL\_INACTIVE 0x00 Protocol is currently

PROTOCOL\_ACTIVE 0x01 Diagnostic Protocol is

*Name Type Description*

— AUTOSAR CONFIDENTIAL —

Protocol Type

TargetAddress uint16 TargetAddress TA of tester

SourceAddress uint16 SourceAddress [SA](#page-8-8) of tester

DiagnosticProtocolType Diagnostic

ActivityStatus Activity

Session Diagnostic

SecurityLevel Security

<span id="page-78-0"></span>**8.1.1.9 ActivityTypeStatusType**

*Derived from* Texttable, uint8

*Kind* Type

*Kind* Struct

*Range*

79 of 155

*Name* ActivityTypeStatusType

*Description* Type for ActivityType status

<span id="page-78-1"></span>**8.1.1.10 DiagnosticProtocolIdentifierType**

*Name* DiagnosticProtocolIdentifierType

*Description* Represents the status of an Active Protocol

AUTOSAR AP Release 17-10

ActivityStatus of this diagnostic protocol

Diagnostic Session, which this Active Diagnostic Protocol is currently in.

Security-Level in which this Active Diagnostic Protocol

is currently.

inactive

currently activ i.e. activly processing a diagnostic request or is in any non-default session

Diagnostic Protocol Type of

the Active Protocol.

currently active on this diagnostic protocol

currently active on this diagnostic protocol

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

service.

<span id="page-79-0"></span>**8.1.1.11 DiagnosticProtocolExtendedStatusType**

*Kind* Struct

<span id="page-79-1"></span>**8.1.1.12 ControlDtcStatusType**

*Derived from* Texttable, uint8

<span id="page-79-2"></span>**8.1.2 Event memory management**

*Name* MonitorActionType

error monitoring.

<span id="page-79-3"></span>**8.1.2.1 MonitorActionType**

*Kind* Type *Derived from* uint8

*Kind* Type

*Range*

80 of 155

*Name* ControlDtcStatusType

*Description* Type for ControlDTCStatus status

*Name* DiagnosticProtocolExtendedStatusType

*Description* Represents the extended status of an Active Diagnostic Protocol

CommunicationControlStatus Communication

ControlDtcStatus Control

*Name Type Description*

Dtc Status Type

Control Status Type

DTC\_SETTING\_ON 0x00 Updating of diagnostic

DTC\_SETTING\_OFF 0x01 Updating of diagnostic

*Description* Represents the status information reported by [AAs](#page-7-9) being relevant for

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 17-10

ControlDtcStatus, stauts id DTC reporting is switched of via ControlDtcSetting

CommunicationControlStatus.

trouble code status bits is under normal operating

trouble code status bits is

conditions

stopped

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

PASSED 0x00 Monitor reports qualified

*Range*

<span id="page-80-0"></span>**8.1.2.2 InitMonitorReasonType**

*Kind* Type *Derived from* uint8

*Range*

81 of 155

*Name* InitMonitorReasonType

reinitialization.

FAILED 0x01 Monitor reports qualified

PREPASSED 0x02 Monitor reports qualified

PREFAILED 0x03 Monitor reports qualified

FDC\_THRESHOLD\_REACHED0x04 Monitor triggers the storage

RESET\_TESTFAILED 0x05 Reset TestFailed Bit without

0x10- 0xFF

CLEAR 0x01 Event was cleared and all

REENABLED 0x03 Enable conditions or DTC

0x00 0x05- 0xFF

RESTART 0x02 Operation cycle of the

STORAGEREENABLED 0x04 Storage condition

— AUTOSAR CONFIDENTIAL —

FREEZE\_DEBOUNCING 0x06 TBD. RESET\_DEBOUNCING 0x07 TBD. PRESTORE 0x08 TBD. CLEAR\_PRESTORE 0x09 TBD.

*Description* Represents the information describing the reason of monitor

AUTOSAR AP Release 17-10

test result passed.

test result failed.

test result pre-passed.

test result pre-failed.

threshold).

readiness.

reserved

are reset.

reenabled.

reserved

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

of ExtendedDataRecords and FreezeFrames (if the triggering condition is connected to this

any other side effects like

internal values and states

event was (re-)started.

settings re-enabled.

cycle.

mode

mode

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

continuously on mode

reserved

START 0x00 Start/restart the operation

END 0x01 End the operation cycle.

0x02- 0xFF

OFF 0x00 Indicator off mode

CONTINUOUS 0x01 Indicator continuously on

BLINKING 0x02 Indicator blinking mode BLINK\_CONT 0x03 Indicator blinking or

SLOW\_FLASH 0x04 Indicator slow flashing

SHORT 0x07 Indicator short mode

FAST\_FLASH 0x05 Indicator fast flashing mode ON\_DEMAND 0x06 Indicator on-demand mode

<span id="page-81-0"></span>**8.1.2.3 OperationCycleStateType**

*Kind* Type *Derived from* uint8

<span id="page-81-1"></span>**8.1.2.4 IndicatorStatusType**

*Kind* Type *Derived from* uint8

*Name* IndicatorStatusType

<span id="page-81-2"></span>**8.1.2.5 ClearFailedReasonType**

*Kind* Type *Derived from* uint8

82 of 155

*Name* ClearFailedReasonType

DM-internally.

*Range*

*Range*

*Name* OperationCycleStateType

*Description* Represents the state information of operation cycles.

*Description* Represents different modes of abstract indicators handled

*Description* Represents the reason why processing a clear request failed.

— AUTOSAR CONFIDENTIAL —

FAILED 0x03 Failed to clear the DTC due

BUSY 0x05 DTC not cleared, as

*Range*

<span id="page-82-0"></span>**8.1.2.6 EventStatusByteType**

*Kind* Bitfield *Derived from* uint8 *Lower limit* 0x00 *Lower limit* 0xFF

<span id="page-82-1"></span>**8.1.2.7 UdsStatusByteType**

*Kind* Bitfield *Derived from* uint8 *Lower limit* 0x00 *Lower limit* 0xFF

83 of 155

*Name* UdsStatusByteType

*Name* EventStatusByteType

MEMORY\_ERROR 0x06 An error occurred during

WRONG\_DTCORIGIN 0x09 Wrong DTC origin

*Description* Represents the event status byte value. In this data-type each bit has an

*Description* Represents the UDS status byte value. In this data-type each bit has an

— AUTOSAR CONFIDENTIAL —

individual meaning. The bit is set to 1 when the condition holds. For example, if the 2nd bit (0x02) is set to 1, this means that the test failed this operation cycle. If the bit is set to 0, it has not yet failed this cycle.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

individual meaning. The bit is set to 1 when the condition holds. For example, if the 2nd bit (0x02) is set to 1, this means that the test failed this operation cycle. If the bit is set to 0, it has not yet failed this cycle.

bit TFTOC 0x02 bit1: TestFailedThisOp-

bit TNCTOC 0x40 bit6: TestNotComplet-

*Kind Name Mask Description* bit TF 0x01 bit0: TestFailed

WRONG\_DTC 0x08 DTC value does not exist in

AUTOSAR AP Release 17-10

another clearing process is in progress. The caller can

erasing a memory location

the current configuration

erationCycle

edThisOperationCycle

to any other reason

retry later

*Kind Name Mask Description* bit TF 0x01 bit0: TestFailed

*Elements*

<span id="page-83-0"></span>**8.1.2.8 SnapshotDataInfoType**

*Kind* Struct

*Name* SnapshotDataInfoType

<span id="page-83-1"></span>**8.1.2.9 SnapshotRecordUpdatedType**

*Kind* Struct

84 of 155

*Name* SnapshotRecordUpdatedType

*Description* Represents the contents of a snapshot data element with a

Data Variable

*Description* Represents the contents of a [snapshot record](#page-9-14).

— AUTOSAR CONFIDENTIAL —

*Name Type Description*

[snapshot record](#page-9-14).

bit TFTOC 0x02 bit1: TestFailedThisOp-

bit TFSLC 0x20 bit5: TestFailedSince-

bit TNCTOC 0x40 bit6: TestNotComplet-

bit WIR 0x80 bit7: WarningIndicator-

DataIdentifier uint16 Data identifier assigned to

size array of uint8

bit PDTC 0x04 bit2: PendingDTC bit CDTC 0x08 bit3: ConfirmedDTC bit TNCSLC 0x10 bit4: TestNotComplet-

AUTOSAR AP Release 17-10

erationCycle

LastClear

Requested

this snapshot data info element. This value of this [DID](#page-8-6) identifies the data and the content of the snapshot

Contains the snapshot data

data stored.

of the [DID](#page-8-6).

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

edSinceLastClear

edThisOperationCycle

[record](#page-9-14).

update.

status.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Name Type Description*

*Name Type Description*

DTCStatusOld UdsStatus

DTCStatusNew UdsStatus

This chapter lists all provided and required service interfaces of the [DM](#page-7-4).

*Kind* ProvidedPort *Interface* DiagnosticProtocol

**Table 8.1: Port - DiagnosticProtocol\_{SoftwareCluster}\_{DiagnosticProtocol}**

— AUTOSAR CONFIDENTIAL —

DTC uint32 Identifies the DTC number

ByteType

ByteType

SnapshotDataElements Variable

<span id="page-84-0"></span>**8.1.2.10 DTCStatusChangedType**

*Kind* Struct

<span id="page-84-1"></span>**8.2 Service Interfaces**

<span id="page-84-3"></span>**8.2.1.1 DiagnosticProtocol**

Port

Service Interface

85 of 155

<span id="page-84-2"></span>**8.2.1 Diagnostic service management**

*Name* DiagnosticProtocol\_{SoftwareCluster}\_{DiagnosticProtocol}

*Description* Provides information about diagnostic protocols. *Variation* For each SoftwareCluster get all DiagnosticProtocols.

*Name* DTCStatusChangedType

*Description* DTC update with old and new status.

SnapshotRecordNumber uint8 Identifies the snapshot

size array of Snapshot-DataInfoType

AUTOSAR AP Release 17-10

record number assigned to the [snapshot record](#page-9-14).

Contains the snapshot data identifiers and the snapshot data of the [snapshot](#page-9-14)

Contains the previous DTC status before the status

Contains the current DTC

**Table 8.2: Service Interfaces - DiagnosticProtocol**

*Description* Method to cancle the current diagnostic protocol. This includes current request execution and reset

**Table 8.3: Service Interface DiagnosticProtocol - Method: Cancel**

**Table 8.4: Service Interface DiagnosticProtocol - Field: ExtendedStatus**

<span id="page-85-0"></span>**Table 8.5: Service Interface DiagnosticProtocol - Field: Identifier**

*Description* Contains the current status (i.e. ActivityStatus, Session, SecurityLevel) of the diagnostic protocol.

**Table 8.6: Service Interface DiagnosticProtocol - Field: Status**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Description* Contains the identifier (i.e. DiagnosticProtocolType, TargetAddress, SourceAddress) of the

<span id="page-85-1"></span>of any protocol-specific states i.e. Session or Security.

*Description* Contains the current extended status (i.e. ControlDtcStatus) of the diagnostic protocol.

*Name* DiagnosticProtocol

*Name* Cancel

*Name* ExtendedStatus

*Init-Value* To be done: specify value

*Init-Value* To be done: specify value

*Type* DiagnosticProtocolStatusType

*Init-Value* To be done: specify value

*HasGetter* true *HasNotifier* true *HasSetter* false

*Name* Identifier

*HasGetter* true *HasNotifier* true *HasSetter* false

*Name* Status

*HasGetter* true *HasNotifier* true *HasSetter* false

86 of 155

*Type* DiagnosticProtocolExtendedStatusType

diagnostic protocol. *Type* DiagnosticProtocolIdentifierType

Method

Fields

<span id="page-86-0"></span>**8.2.1.2 GenericUDSService**

DID, RID,...).

*Name* GenericUDSService

<span id="page-86-1"></span>SID

*Type* uint8 *Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN responseData

*Variation* -

UDSService Failed

*Direction* OUT

requestData

metaInfo

*Name* Service

*Name* GenericUDSService\_{SoftwareCluster}\_{DiagnosticServiceSwMapping}

*Variation* For each DiagnosticServiceSwMapping within each SoftwareCluster .

*Kind* RequiredPort *Interface* GenericUDSService

*Description* Called for any request messsage of the mapped DiagnosticServiceSwMapping.

*Description* Diagnostic Request Service Identifier.

*Description* Diagnostic request data.

*Description* MetaInfo of the request.

*Description* Diagnostic response data.

*Type* DataArrayType

InfoKeyType.

*Type* DataArrayType

*Description* Generic handler for UDS services. Can be mapped to any single diagnsotic object (SID, Sub-Function,

**Table 8.7: Port - GenericUDSService\_{SoftwareCluster}\_{DiagnosticServiceSwMap-**

**Table 8.8: Service Interfaces - GenericUDSService**

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table 8.9: Service Interface GenericUDSService - Method: Service**

— AUTOSAR CONFIDENTIAL —

Port

**ping}**

Service Interface

*Possible Errors*

Method

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

87 of 155

<span id="page-87-0"></span>**8.2.1.3 ServiceValidation**

*Variation* For each SoftwareCluster.

*Name* ServiceValidation

*Name* Validate

*Description* Called for any request message. requestData

metaInfo

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

UDSService Failed

*Name* Confirmation

status

*Variation* -

*Direction* IN

*Type* DataArrayType

*Description* MetaInfo of the request.

InfoKeyType.

Service Interface

*Possible Errors*

Method

*Parameter*

*Parameter*

*Possible Application Errors*

*Parameter*

88 of 155

*Name* ServiceValidation\_{SoftwareCluster}\_{DiagnosticServiceSwMapping}

*Description* This service is the manufacturer/supplier notification handler.

*Kind* RequiredPort *Interface* ServiceValidation

**Table 8.10: Port - ServiceValidation\_{SoftwareCluster}\_{DiagnosticServiceSwMapping}**

**Table 8.11: Service Interfaces - ServiceValidation**

*Description* Diagnostic request message including SID.

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

**Table 8.12: Service Interface ServiceValidation - Method: Validate**

*Description* This method is called by DM on a configured manufacturer/supplier notification handler, when a diagnostic request has been finished, to notify the handler about the outcome.

— AUTOSAR CONFIDENTIAL —

*Description* status/outcome of the service processing.

*Type* ConfirmationStatusType

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

**Table 8.13: Service Interface ServiceValidation - Method: Confirmation**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

metaInfo

*Parameter*

89 of 155

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

InfoKeyType.

<span id="page-89-0"></span>**8.2.1.4 DataIdentifier**

Service Interface

*Name* Read

<span id="page-89-1"></span>metaInfo

*Variation* -

*Direction* IN

*Direction* OUT

UDSService Failed

*Possible Errors*

Method

*Parameter*

*Parameter*

*Possible Application Errors*

90 of 155

*Name* Write

*Name* DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}

*Variation* For each SoftwareCluster get all DataIdentifiers.

*Description* This is the default service interface for a DiagnosticDataIdentifier.

*Name* DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}

*Description* MetaInfo of the request.

dataRecord\_{DiagnosticDataElement}

InfoKeyType.

*Description* DataElement within response message.

Element}.shortname.

*Description* Called for WriteDataByIdentifer request for this DiagnosticDataIdentifier (if configured).

*Kind* RequiredPort *Interface* DataIdentifier\_{Software

**Table 8.14: Port - DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}**

*Variation* For each DiagnosticDataIdentifier get all DiagnosticDataIdentifier within each SoftwareCluster.

*Description* Called for ReadDataByIdentifer request for this DiagnosticDataIdentifier (if configured).

**Table 8.15: Service Interfaces - DataIdentifier**

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Type* DataType according to {DiagnosticDataElement}.swDataDefProps. *Variation* For each DiagnsoticDataIdentifier get all its DiagnosticParameters. The

<span id="page-89-2"></span>**Table 8.16: Service Interface DataIdentifier - Method: Read**

— AUTOSAR CONFIDENTIAL —

Port

AUTOSAR AP Release 17-10

Cluster}\_{DiagnosticDataIdentifier}

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Type* DataType according to {DiagnosticDataElement}.swDataDefProps. *Variation* For each DiagnsoticDataIdentifier get all its DiagnosticParameters. The

**Table 8.17: Service Interface DataIdentifier - Method: Write**

*Description* Method to cancle the current diagnostic protocol. This includes current request execution and reset

**Table 8.18: Service Interface DataIdentifier - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

metaInfo

*Parameter*

*Parameter*

*Possible Application Errors*

*Parameter*

91 of 155

*Name* Cancel

*Variation* -

*Direction* IN

*Direction* IN

UDSService Failed

metaInfo

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

dataRecord\_{DiagnosticDataElement}

InfoKeyType.

*Description* DataElement within the request message.

Element}.shortname.

of any protocol-specific states i.e. Session or Security.

InfoKeyType.

*Description* MetaInfo of the request.

<span id="page-91-0"></span>**8.2.1.5 RoutineService**

Service Interface

*Possible Errors*

Methods

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

92 of 155

*Name* Start

*Name* RoutineService\_{SoftwareCluster}\_{DiagnosticRoutine}

*Variation* For each SoftwareCluster get all DiagnosticRoutines.

*Name* RoutineService\_{SoftwareCluster}\_{DiagnosticRoutine}

*Description* Called for sub-function start of a routine. *Variation* Let Method Routine.getAttribut("start").

*Direction* IN

*Variation* -

*Direction* IN

*Direction* OUT

UDSService Failed

resp\_{DiagnosticDataElement}

metaInfo

<span id="page-91-1"></span>req\_{DiagnosticDataElement}

*Variation* For each Routine get all DiagnosticRoutine within each SoftwareCluster.

Element}.shortname.

Element}.shortname.

*Description* MetaInfo of the request.

InfoKeyType.

*Description* Requires application providing methods of configured signature.

*Kind* RequiredPort *Interface* RoutineService\_{Software

**Table 8.19: Port - RoutineService\_{SoftwareCluster}\_{DiagnosticRoutine}**

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Description* IN-Parameter of the start sub-function according to DiagnosticRoutine. *Type* DataType according to {DiagnosticDataElement}.swDataDefProps.

*Variation* For each Method get all DiagnosticDataElements below attribute "request". The Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

*Description* OUT-Parameter of the start sub-function according to DiagnosticRoutine. *Type* DataType according to {DiagnosticDataElement}.swDataDefProps.

**Table 8.21: Service Interface RoutineService - Method: Start**

— AUTOSAR CONFIDENTIAL —

*Variation* For each Method get all DiagnosticDataElements below attribute "response".

The Short-Name of this AttributeDataPrototype is Resp\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table 8.20: Service Interfaces - RoutineService**

Port

AUTOSAR AP Release 17-10

Cluster}\_{DiagnosticRoutine}

*Description* IN-Parameter of the stop sub-function according to DiagnosticRoutine. *Type* DataType according to {DiagnosticDataElement}.swDataDefProps.

Element}.shortname.

Element}.shortname.

Element}.shortname.

*Description* MetaInfo of the request.

InfoKeyType.

*Description* MetaInfo of the request.

InfoKeyType.

*Variation* For each Method get all DiagnosticDataElements below attribute "request". The Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

*Description* OUT-Parameter of the start sub-function according to DiagnosticRoutine. *Type* DataType according to {DiagnosticDataElement}.swDataDefProps.

**Table 8.22: Service Interface RoutineService - Method: Stop**

*Description* IN-Parameter of the stop sub-function according to DiagnosticRoutine. *Type* DataType according to {DiagnosticDataElement}.swDataDefProps.

*Variation* For each Method get all DiagnosticDataElements below attribute "request". The Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

— AUTOSAR CONFIDENTIAL —

*Variation* For each Method get all DiagnosticDataElements below attribute "response".

The Short-Name of this AttributeDataPrototype is Resp\_{DiagnosticData

<span id="page-92-0"></span>errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Name* Stop

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

*Parameter*

*Parameter*

93 of 155

*Description* Called for sub-function stop of a routine if configured.

<span id="page-92-1"></span>req\_{DiagnosticDataElement}

*Variation* Let Method Routine.getAttribut("stop").

*Direction* IN

*Variation* -

*Direction* IN

*Direction* OUT

*Description* Called for sub-function stop of a routine if configured. *Variation* Let Method Routine.getAttribut("requestResults"). req\_{DiagnosticDataElement}

*Direction* IN

*Variation* -

*Direction* IN

metaInfo

UDSService Failed

*Name* RequestResults

resp\_{DiagnosticDataElement}

metaInfo

*Description* OUT-Parameter of the start sub-function according to DiagnosticRoutine. *Type* DataType according to {DiagnosticDataElement}.swDataDefProps.

**Table 8.23: Service Interface RoutineService - Method: RequestResults**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Variation* For each Method get all DiagnosticDataElements below attribute "response".

The Short-Name of this AttributeDataPrototype is Resp\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

resp\_{DiagnosticDataElement}

*Direction* OUT

UDSService Failed

*Parameter*

*Possible Application Errors*

94 of 155

Element}.shortname.

<span id="page-94-0"></span>**8.2.1.6 SecurityAccess**

*Description* SecurityAccess.

*Name* SecurityAccess

*Name* GetSeed

<span id="page-94-1"></span>SecurityAccess)

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

UDSService Failed

<span id="page-94-2"></span>Access).

*Name* CompareKey

*Direction* OUT

*Description* provided seed *Type* DataArrayType

metaInfo

seed

securityAccessDataRecord

*Type* DataArrayType

*Description* MetaInfo of the request.

InfoKeyType.

Service Interface

*Possible Errors*

Methods

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

95 of 155

*Name* SecurityAccess\_{SoftwareCluster}\_{DiagnosticSecurityLevel}

*Variation* For each DiagnosticSecurityLevel within each SoftwareCluster .

*Kind* RequiredPort *Interface* ServiceValidation

**Table 8.24: Port - SecurityAccess\_{SoftwareCluster}\_{DiagnosticSecurityLevel}**

**Table 8.25: Service Interfaces - SecurityAccess**

*Description* Called for SecurityAccess (x027) with subfunction requestSeedId if configured (see Diagnostic

*Description* provided securityAccessDataRecord

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table 8.26: Service Interface SecurityAccess - Method: GetSeed**

*Description* Called for SecurityAccess (x027) with subfunction sendKey if configured (see DiagnosticSecurity

— AUTOSAR CONFIDENTIAL —

Port

*Type* MetaInfoType: Meta-Inf map, which contains key-value pairs according to Meta

**Table 8.27: Service Interface SecurityAccess - Method: CompareKey**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

key

metaInfo

*Parameter*

*Parameter*

*Possible Application Errors*

96 of 155

*Description* The key to be validated

*Description* MetaInfo of the request.

InfoKeyType.

*Type* DataArrayType

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

UDSService Failed

<span id="page-96-0"></span>**8.2.2 Event memory management**

*Name* DiagnosticMonitor\_{SoftwareCluster}\_{DiagnosticEvent}

*Kind* RequiredPort *Interface* DiagnosticMonitor *Description* Requires diagnostic monitor reporting results of diagnostic event monitoring. *Variation* For each SoftwareCluster get all DiagnosticEvents of associated DEXT.

**Table 8.28: Port - DiagnosticMonitor\_{SoftwareCluster}\_{DiagnosticEvent}**

**Table 8.29: Service Interfaces - DiagnosticMonitor**

*Description* Event-specific notification for monitors about clearing, operation cycle restart or enable/storage

**Table 8.30: Service Interface DiagnosticMonitor - Method: InitMonitor**

**Table 8.31: Service Interface DiagnosticMonitor - Event: MonitorAction**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Description* The reason for initiallizing the monitor.

*Type* InitMonitorReasonType

<span id="page-96-1"></span>**8.2.2.1 DiagnosticMonitor**

*Name* DiagnosticMonitor

*Name* InitMonitor

*Name* MonitorAction

*Type* MonitorActionType

<span id="page-96-2"></span>condition re-enabling.

*Variation* -

<span id="page-96-3"></span>*Direction* IN

*Description* Reports monitor status information of an event.

reason

Port

Service Interface

Method

Event

97 of 155

*Parameter*

<span id="page-97-0"></span>**8.2.2.2 DiagnosticEvent**

Service Interface

*Name* DiagnosticEvent

*Name* EventStatus

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* 0x40

*Type* EventStatusByteType

*Name* FaultDetectionCounter

*Name* GetDebouncingOfEvent

*Name* DiagnosticEvent\_{SoftwareCluster}\_{DiagnosticEvent}

*Description* Provides information on diagnostic event.

*Description* Contains the current status of the event.

faultDetectionCounter

*Type* sint8 *Variation* -

*Direction* OUT

*Description* Gets the debouncing status of an event. debouncingState

*Variation* -

*Direction* OUT

*Kind* ProvidedPort *Interface* DiagnosticEvent

**Table 8.32: Port - DiagnosticEvent\_{SoftwareCluster}\_{DiagnosticEvent}**

**Table 8.33: Service Interfaces - DiagnosticEvent**

**Table 8.34: Service Interface DiagnosticEvent - Field: EventStatus**

**Table 8.35: Service Interface DiagnosticEvent - Method: FaultDetectionCounter**

*Type* DebouncingStateType (similar to Dem\_DebouncingStateType

**Table 8.36: Service Interface DiagnosticEvent - Method: GetDebouncingOfEvent**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Variation* For each SoftwareCluster get all DiagnosticEvents of associated DEXT.

*Description* Returns the current value of fault detection counter of this event.

*Description* Current debouncing state

[SWS\_Dem\_01000])

*Description* Current FaultDetectionCounter value

Port

Field

Methods

*Parameter*

*Parameter*

98 of 155

*Name* GetDTCOfEvent

*Parameter*

*Parameter*

99 of 155

*Description* Returns the DTC related to the event. DTCFormat

*Variation* -

*Direction* IN

*Type* uint32 *Variation* -

*Direction* OUT

DTCOfEvent

*Description* Define DTC format for the return value.

*Description* DTC number in respective DTCFormatType

*Type* DTCFormatType (similar to Dem\_DTCFormatType [SWS\_Dem\_00933])

**Table 8.37: Service Interface DiagnosticEvent - Method: GetDTCOfEvent**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-99-0"></span>**8.2.2.3 DTCInformation**

Service Interface

Method

*Parameter*

*Parameter*

Events

100 of 155

*Name* DTCInformation

*Name* GetCurrentStatus

*Description* Determines the status of a DTC.

*Type* uint32 *Variation* -

*Direction* IN UDSStatusByte

*Variation* -

<span id="page-99-1"></span>*Direction* OUT

*Description* Notification about the change in the status of a DTC.

*Description* Notification about an update of a SnapshotRecord.

DTC

*Name* DTCStatusChanged

*Type* DTCStatusChangedType

*Name* SnapshotRecordUpdated

*Type* SnapshotRecordUpdatedType

*Name* DTCInformation\_{SoftwareCluster}\_{DiagnosticMemoryDestination}

*Description* Provides information on diagnostic event.

*Kind* ProvidedPort *Interface* DTCInformation

*Description* DTC whose status is requested.

*Description* Contains the status of the DTC.

*Type* UdsStatusByteType

*Variation* For each SoftwareCluster get all FaultMemories (DiagnosticMemoryDestinations) of associated DEXT. **Table 8.38: Port - DTCInformation\_{SoftwareCluster}\_{DiagnosticMemoryDestination}**

**Table 8.39: Service Interfaces - DTCInformation**

**Table 8.40: Service Interface DTCInformation - Method: GetCurrentStatus**

**Table 8.41: Service Interface DTCInformation - Event: DTCStatusChanged**

**Table 8.42: Service Interface DTCInformation - Event: SnapshotRecordUpdated**

— AUTOSAR CONFIDENTIAL —

<span id="page-99-2"></span>Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

<span id="page-100-0"></span>**8.2.2.4 ClearDTC**

Service Interface

*Possible Errors*

Method

*Parameter*

*Possible Application Errors*

101 of 155

*Name* ClearDTC

*Name* Clear

<span id="page-100-1"></span>DTC

*Name* ClearDTC\_{SoftwareCluster}\_{DiagnosticMemoryDestination}

*Description* Provides method for clearing fault memory entries.

*Description* Method for Clearing a DTC or a group of DTCs.

*Type* uint32 *Variation* -

*Direction* IN

ClearFailed Reason

*Description* DTC group to be cleared.

*Kind* ProvidedPort *Interface* ClearDTC

*Variation* For each SoftwareCluster get all FaultMemories (DiagnosticMemoryDestinations) of associated DEXT. **Table 8.43: Port - ClearDTC\_{SoftwareCluster}\_{DiagnosticMemoryDestination}**

1 errorContext of ClearFailedReason is of Type ClearFailedReasonType

errorContext of ClearFailedReason is of Type ClearFailedReasonType

**Table 8.44: Service Interfaces - ClearDTC**

**Table 8.45: Service Interface ClearDTC - Method: Clear**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

<span id="page-101-0"></span>**8.2.2.5 EnableCondition**

Service Interface

*Name* State

*Type* boolean *HasGetter* true *HasNotifier* false *HasSetter* true *Init-Value* 0

*Name* EnableCondition

*Name* EnableCondition\_{SoftwareCluster}\_{DiagnosticEnableCondition}

*Description* Provides functionality for handling of enable conditions.

*Description* Contains the current state of an enable condition.

*Kind* ProvidedPort *Interface* EnableCondition

*Variation* For each SoftwareCluster get all DiagnosticEnableCondition of associated DEXT.

**Table 8.46: Port - EnableCondition\_{SoftwareCluster}\_{DiagnosticEnableCondition}**

<span id="page-101-1"></span>**Table 8.47: Service Interfaces - EnableCondition**

**Table 8.48: Service Interface EnableCondition - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

102 of 155

<span id="page-102-0"></span>**8.2.2.6 StorageCondition**

*Name* StorageCondition\_{SoftwareCluster}\_{DiagnosticStorageCondition}

*Description* Provides functionality for handling of storage conditions.

*Description* Contains the current state of an storage condition.

*Kind* ProvidedPort *Interface* StorageCondition

*Variation* For each SoftwareCluster get all DiagnosticStorageCondition of associated DEXT.

**Table 8.49: Port - StorageCondition\_{SoftwareCluster}\_{DiagnosticStorageCondition}**

**Table 8.50: Service Interfaces - StorageCondition**

**Table 8.51: Service Interface StorageCondition - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

103 of 155

Service Interface

*Name* State

*Type* boolean *HasGetter* true *HasNotifier* false *HasSetter* true

*Init-Value* To be done: specify value

*Name* StorageCondition

<span id="page-103-0"></span>**8.2.2.7 OperationCycle**

Service Interface

*Name* State

*HasGetter* true *HasNotifier* true *HasSetter* true

*Name* OperationCycle

*Type* OperationCycleStateType

*Init-Value* To be done: specify value

*Name* OperationCycle\_{SoftwareCluster}\_{DiagnosticOperationCycle}

*Description* Provides functionality for handling of operation cycles.

*Description* Contains the current state of an operation cycle.

*Kind* ProvidedPort *Interface* OperationCycle

*Variation* For each SoftwareCluster get all DiagnosticOperationCycle of associated DEXT.

**Table 8.52: Port - OperationCycle\_{SoftwareCluster}\_{DiagnosticOperationCycle}**

**Table 8.53: Service Interfaces - OperationCycle**

**Table 8.54: Service Interface OperationCycle - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

104 of 155

<span id="page-104-0"></span>**8.2.2.8 Indicator**

Service Interface

*Name* Indicator

*Name* IndicatorStatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Type* IndicatorStatusType

*Init-Value* To be done: specify value

*Name* Indicator\_{SoftwareCluster}\_{DiagnosticIndicator}

*Description* Provides functionality for handling of indicators.

*Description* Contains the current state of an indicator.

*Kind* ProvidedPort *Interface* Indicator

*Variation* For each SoftwareCluster get all DiagnosticIndicator of associated DEXT.

**Table 8.55: Port - Indicator\_{SoftwareCluster}\_{DiagnosticIndicator}**

<span id="page-104-1"></span>**Table 8.56: Service Interfaces - Indicator**

**Table 8.57: Service Interface Indicator - Field: IndicatorStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

105 of 155

<span id="page-105-0"></span>**8.2.2.9 DataElement**

Service Interface

*Name* Read

<span id="page-105-1"></span>**8.3 C++ API Interfaces**

Method

*Parameter*

service.

*Name* DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}

*Name* DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}

*Description* Called for data aquisition of a DiagnosticDataElement. dataRecord\_{DiagnosticDataElement} *Description* OUT-Parameter.

*Variation* -

<span id="page-105-2"></span>**8.3.1 UDS Transportlayer C++ Interfaces**

<span id="page-105-3"></span>**8.3.1.1 Provided C++ Interfaces**

**[SWS\_DM\_00335] Header file** d

106 of 155

*Direction* OUT

*Kind* RequiredPort *Interface* DataElement\_{Software

*Description* This is the service interface for any DiagnosticDataElement which is not used within a DataIdentifier

*Variation* For each SoftwareCluster get all DiagnosticDataElement in case a diagnostic software mapping exits **Table 8.58: Port - DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}**

*Variation* For each DiagnosticDataElement within each SoftwareCluster (only if service mapping exits).

**Table 8.59: Service Interfaces - DataElement**

*Type* DataType according to {DiagnosticDataElement}.swDataDefProps.

**Table 8.60: Service Interface DataElement - Method: Read**

This chapter lists all provided and required C++ API interfaces of the [DM](#page-7-4).

<span id="page-105-4"></span>**8.3.1.1.1 Common Types for the UDS Transportlayer C++ Interfaces**

ProtocolTypes.hpp within namespace ara::diag::udstransport. c*()*

The [DM](#page-7-4) shall provide the definition of common types in ara/diag/UdsTransport-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

AUTOSAR AP Release 17-10

Cluster}\_{DiagnosticDataElement}

**[SWS\_DM\_00336] UdsTransportProtocolHandlerID** d The [DM](#page-7-4) shall provide the following definition for UdsTransportProtocolHandlerID, which serves as the iden-

**[SWS\_DM\_00337] ChannelID** d The [DM](#page-7-4) shall provide the following definition for ChannelID, which serves as the identifier of a logical (network) channel, over which UDS

**[SWS\_DM\_00338] ByteVector** d The [DM](#page-7-4) shall provide the following definition for

**[SWS\_DM\_00339] ByteVector vendor type** d The type, the [DM](#page-7-4) uses for ByteVector

The class UdsMessage represents an UDS message (request or response), which is exchanged between generic [DM](#page-7-4) and an Uds Transport Protocol implementation.

**[SWS\_DM\_00291] UdsMessage class** d The DM shall provide an UdsMessage class

**[SWS\_DM\_00292] UdsMessage non public constructors** d The constructors of

**[SWS\_DM\_00293] UdsMessage Address type** d UdsMessage shall provide a public

**[SWS\_DM\_00294] meta info map type** d UdsMessage shall provide a public typedef

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

tifier of an Uds Transport Protocol implementation.

messages can be sent/received.

using ChannelID = uint32\_t;

std::vector<uint8\_t>

<span id="page-106-0"></span>**8.3.1.1.2 Class UdsMessage**

in namespace ara::diag::udstransport.

UdsMessage class must not be public. c*()*

using Address = uint16\_t;

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

107 of 155

must behave like

class UdsMessage

typedef for adress type.

for the map of meta info.

using UdsTransportProtocolHandlerID = uint8\_t;

ByteVector, which serves as the type of UDS message payloads.

using ByteVector = ... // e.g. std::vector<uint8\_t>;

using MetaInfoMap = ... // f.i. std::map<std::string, std::string>;

**[SWS\_DM\_00295] meta info map vendor type** d The type, the [DM](#page-7-4) uses for MetaIn-

**[SWS\_DM\_00296] TargetAddressType Address type** d UdsMessage shall provide

**[SWS\_DM\_00297] GetSa method** d UdsMessage shall provide a public method to

**[SWS\_DM\_00298] GetTa method** d UdsMessage shall provide a public method to

**[SWS\_DM\_00299] GetTaType method** d UdsMessage shall provide a public method

**[SWS\_DM\_00300] GetPayload method readonly** d UdsMessage shall provide a pub-

**[SWS\_DM\_00301] GetPayload method** d UdsMessage shall provide a public method

**[SWS\_DM\_00302] AddMetaInfo method** d UdsMessage shall provide a public method to add additional meta info to the existing meta info of the UDS message. The

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

lic method to access the payload of the UDS message starting with the SID.

const udstransport::ByteVector& GetPayload() const;

to access the payload of the UDS message starting with the SID.

udstransport::ByteVector& GetPayload();

std::map<std::string, std::string>

enum class TargetAddressType : std::uint8\_t {

with regard to element access, iterators and capacity. c*()*

a public enum class TargetAddressType

kPhysical = 0, kFunctional = 1

access the source address of the UDS message.

access the target address of the UDS message.

to access the target address type of the UDS message.

TargetAddressType GetTaType() const;

Address GetSa() const;

Address GetTa() const;

c*()*

};

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

108 of 155

foMap must behave like

using UdsMessagePtr = ... // e.g. std::unique\_ptr<UdsMessage, std::function<void(UdsMessage\*)>>;

using UdsMessageConstPtr = ... // e.g. std::unique\_ptr<const UdsMessage, std::function<void(UdsMessage\*)>>;

meta info elements given in the parameter meta\_info shall be added to UdsMes-

**[SWS\_DM\_00303] UdsMessage Pointer** d [DM](#page-7-4) shall provide a pointer to UDS message

**[SWS\_DM\_00328] UdsMessage Pointer vendor type** d The type, the [DM](#page-7-4) uses for

**[SWS\_DM\_00304] Const UdsMessage Pointer** d [DM](#page-7-4) shall provide a pointer to constant UDS message type in namespace ara::diag::udstransport of the follow-

**[SWS\_DM\_00305] Const UdsMessage Pointer vendor type** d The type, the [DM](#page-7-4) uses

The class UdsTransportProtocolMgr represents the facade the generic [DM](#page-7-4) provides towards an Uds Transport Protocol implementation for UDS message exchange between the transport layer implementation and the transport layer implemen-

<span id="page-108-2"></span>**[SWS\_DM\_00306] UdsTransportProtocolMgr class** d The [DM](#page-7-4) shall provide an UdsTransportProtocolMgr class in namespace ara::diag::udstransport.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

type in namespace ara::diag::udstransport of the following form:

void AddMetaInfo(std::shared\_ptr<const MetaInfoMap> meta\_info);

sages internal meta info.

<span id="page-108-0"></span>**8.3.1.1.3 UdsMessage pointer definitions**

UdsMessagePtr must behave like

std::unique\_ptr<UdsMessage>

for UdsMessageConstPtr must behave like

std::unique\_ptr<const UdsMessage>

<span id="page-108-1"></span>**8.3.1.1.4 Class UdsTransportProtocolMgr**

tation independent part of the [DM](#page-7-4).

class UdsTransportProtocolMgr

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

109 of 155

ing form:

**[SWS\_DM\_00334] UdsTransportProtocolMgr may be an abstract class** d The [DM](#page-7-4) shall implement UdsTransportProtocolMgr. It shall be up to the implementation, whether UdsTransportProtocolMgr is an abstract class, which gets subclassed by

**[SWS\_DM\_00307] TransmissionResult type** d The UdsTransportProtocolMgr shall provide an public enumeration type for an UDS message transmission result.

**[SWS\_DM\_00308] Global Channel Identifier type** d The UdsTransportProto-

<span id="page-109-0"></span>**[SWS\_DM\_00309] IndicateMessage method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation

UdsMessage::Address source\_addr, UdsMessage::Address target\_addr,

GlobalChannelIdentifier global\_channel\_id, std::size\_t size, std::shared\_ptr<const UdsMessage::MetaInfoMap> meta\_info)

<span id="page-109-2"></span>**[SWS\_DM\_00310] NotifyMessageFailure method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall notify the generic [DM](#page-7-4), in case the UDS message indicated with Indi-

<span id="page-109-1"></span>**[SWS\_DM\_00311] HandleMessage method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall hand over the successfully received UDS message to the generic [DM](#page-7-4) for process-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

cateMessage (see [\[SWS\\_DM\\_00309\]](#page-109-0)) could not be successfully received.

virtual void HandleMessage(UdsMessagePtr message)

virtual void NotifyMessageFailure(UdsMessageConstPtr message)

using GlobalChannelIdentifier = std::tuple<UdsTransportProtocolHandlerID, ChannelID>;

[DM](#page-7-4) or whether UdsTransportProtocolMgr is a non-abstract class.

enum class TransmissionResult : std::uint8\_t {

colMgr shall provide an public typedef for a global channel identifier.

kTransmitOk = 0, kTransmitFailed = 1

can indicate the reception of an UDS message.

virtual UdsMessagePtr IndicateMessage(

UdsMessage::TargetAddressType type,

class UdsTransportProtocolMgr

c*()*

};

c*()*

c*()*

c*()*

c*()*

ing.

<span id="page-109-3"></span>c*()*

110 of 155

TransmissionResult result)

**[SWS\_DM\_00312] TransmitConfirmation method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall inform the generic [DM](#page-7-4) about the final outcome of a transmit call (see

<span id="page-110-4"></span>**[SWS\_DM\_00313] ChannelReestablished method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall inform the generic [DM](#page-7-4) about the re-establishment of a diagnostic connection since the last start of the Uds Transport Protocol implementation (see [\[SWS\\_DM\\_00322\]](#page-111-1)), in case the Uds Transport Protocol implementation

<span id="page-110-2"></span>**[SWS\_DM\_00314] HandlerStopped method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall inform the generic [DM](#page-7-4), that it has stopped. This is a callback of the Stop request (see [\[SWS\\_DM\\_00323\]](#page-111-2)) called at the Uds Transport Protocol implementation.

virtual void HandlerStopped(UdsTransportProtocolHandlerID handler\_id)

The abstract class UdsTransportProtocolHandler represents the interface an Uds Transport Protocol implementation has to provide. The generic [DM](#page-7-4) expects

**[SWS\_DM\_00315] UdsTransportProtocolHandler class** d The [DM](#page-7-4) shall provide an abstract UdsTransportProtocolHandler class in namespace

**[SWS\_DM\_00316] Header file** d The [DM](#page-7-4) shall provide the definition in ara/diag/Ud-

<span id="page-110-3"></span>**[SWS\_DM\_00320] UdsTransportProtocolHandler UdsTransportProtocolMgr member** d The UdsTransportProtocolHandler class shall provide a protected

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

virtual void ChannelReestablished(GlobalChannelIdentifier global\_channel\_id)

virtual void TransmitConfirmation(UdsMessageConstPtr message,

has been instructed before (see [\[SWS\\_DM\\_00326\]](#page-112-3)).

<span id="page-110-0"></span>**8.3.1.1.5 Class UdsTransportProtocolHandler**

<span id="page-110-1"></span>each Uds Transport Protocol to fulfill this API.

ara::diag::udstransport.

class UdsTransportProtocolHandler

sTransportProtocolHandler.hpp. c*()*

member of type UdsTransportProtocolMgr.

UdsTransportProtocolMgr& transportprotocol\_manager\_;

[\[SWS\\_DM\\_00327\]](#page-112-2)).

c*()*

c*()*

c*()*

c*()*

111 of 155

<span id="page-111-3"></span>**[SWS\_DM\_00324] UdsTransportProtocolHandler UdsTransportProtocolHandlerID member** d The UdsTransportProtocolHandler class shall provide a private

**[SWS\_DM\_00317] UdsTransportProtocolHandler constructor** d The UdsTransportProtocolHandler class shall provide a constructor with the following signature:

**[SWS\_DM\_00321] constructor member initialization** d The UdsTransport-ProtocolHandler constructor shall initialize its member transportprotocol\_manager\_ ([\[SWS\\_DM\\_00320\]](#page-110-3)) from its argument transport\_protocol\_mgr and its member handler\_id\_ ([\[SWS\\_DM\\_00320\]](#page-110-3)) from its argument handler\_id.

**[SWS\_DM\_00318] UdsTransportProtocolHandler destructor** d The UdsTransportProtocolHandler class shall provide a destructor with the following signature:

<span id="page-111-0"></span>**[SWS\_DM\_00319] Initialize method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Initialize, which is called by [DM](#page-7-4) to intialize the Uds

<span id="page-111-1"></span>**[SWS\_DM\_00322] Start method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Start, which is called by [DM](#page-7-4) to Start the Uds

<span id="page-111-2"></span>**[SWS\_DM\_00323] Stop method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Stop, which is called by [DM](#page-7-4) to Stop the Uds Trans-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Transport Protocol implementation, after it has been initialized.

port Protocol implementation, after it has been started.

member of type UdsTransportProtocolHandlerID.

virtual ~UdsTransportProtocolHandler();

Transport Protocol implementation.

virtual void Initialize() = 0;

virtual void Start() = 0;

virtual void Stop() = 0;

const UdsTransportProtocolHandlerID handler\_id\_;

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

112 of 155

AUTOSAR AP Release 17-10

explicit UdsTransportProtocolHandler(const UdsTransportProtocolHandlerID handler\_id, UdsTransportProtocolMgr& transport\_protocol\_mgr);

**[SWS\_DM\_00325] GetHandlerID method** d The UdsTransportProtocolHandler class shall provide a virtual method GetHandlerID, which returns the member han-

<span id="page-112-3"></span>**[SWS\_DM\_00326] NotifyReestablishment method** d The UdsTransportProtocolHandler class shall provide a pure virtual method NotifyReestablishment, which is called by [DM](#page-7-4) to trigger Uds Transport Protocol implementation, to notify [DM](#page-7-4) in case the channel with the given channel\_id is re-established after next call to Start (see [\[SWS\\_DM\\_00322\]](#page-111-1)) via call to ChannelReestablished (see

<span id="page-112-2"></span>**[SWS\_DM\_00327] Transmit method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Transmit, which is called by [DM](#page-7-4) to trigger Uds Transport Protocol implementation, to transmit an UDS message on the given

<span id="page-112-1"></span>**9.1 Sequence Diagramms of UDS Transport Layer Interaction**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

virtual void Transmit(UdsMessageConstPtr message, ChannelID channel\_id) = 0;

virtual UdsTransportProtocolHandlerID GetHandlerID() const

virtual bool NotifyReestablishment(ChannelID channel\_id) = 0;

dler\_id\_ ([\[SWS\\_DM\\_00324\]](#page-111-3))

<span id="page-112-0"></span>**9 Sequence diagrams**

[\[SWS\\_DM\\_00313\]](#page-110-4)).

c*()*

c*()*

c*()*

channel.

<ol> </ol>

113 of 155

<span id="page-113-0"></span>114 of 155

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Instance1: UdsTransportProtocolHandlerImpl

**UDS Request Processing**

Start()

Initialize()

UdsTransportProtocolHandler(UdsTransportProtocolHandlerID, UdsTransportProtocolMgr&)

~UdsTransportProtocolHandler()

**Figure 9.1: UDS Transport Lifecycle** 115 of 155

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Stop() HandlerStopped(UdsTransportProtocolHandlerID)

**9.1.1 Lifecycle**

[DM Startup]

[DM Run]

[DM Shutdown]

DM Instance: DM\_Generic

**seq Lifecycle Control of UdsTransportProtocol**

Implements UdsTransportProtocolMgr

**ref**

<span id="page-115-0"></span>116 of 155

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Implements UdsTransportProtocolMgr

Request: UdsMessage

:UdsMessagePtr

UdsMessage()

NotifyMessageFailure(UdsMessageConstPtr)

HandleMessage(UdsMessagePtr)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

:UdsMessagePtr(nullptr)

IndicateMessage(UdsMessage::Address, UdsMessage::Address, UdsMessage:: TargetAddressType, GlobalChannelIdentifier, std::size\_t, std::shared\_ptr<const

UdsMessage::MetaInfoMap>): UdsMessagePtr

**UDS Pos/Neg Response Transmission**

— AUTOSAR CONFIDENTIAL —

**Figure 9.2: UDS Transport Request Processing** 117 of 155

AddMetaInfo(std::shared\_ptr<const MetaInfoMap>)

Prepare/Create MetaInfo()

GetPayload(): udstransport::ByteVector&

Fill Payload From received UDS Request()

**9.1.2 UDS Request Processing**

Diagnostic Client/Tester

**alt**

**opt**

[UDS Request NOT Accepted by DM]

[UDS Request Accepted by DM]

[Processing UDS Request NOT OK]

Uds Transport Protocol specific Error()

Uds Transport Protocol specific Error()

UDS Request()

[Processing UDS Request OK]

**ref**

**alt**

Instance1: UdsTransportProtocolHandlerImpl AUTOSAR AP Release 17-10

DM Instance: DM\_Generic

<span id="page-117-0"></span>118 of 155

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Implements UdsTransportProtocolMgr

UdsMessage()

Response: UdsMessage

Transmit(UdsMessageConstPtr, ChannelID)

TransmitConfirmation(messagePtr, kTransmitFailed)

TransmitConfirmation(messagePtr, kTransmitOk)

**9.1.3 UDS Response Transmission**

UDS Response Tx()

:UdsTransportProtocolHandlerImpl

**alt Tx Result**

**Figure 9.3: UDS Response Transmission** 119 of 155

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[Tx accepted by network layer]

GetPayload(): udstransport::ByteVector&

GetTaType(): TargetAddressType

GetTa(): Address

GetSa(): Address

[Tx NOT accepted by network layer]

:Diagnostic Client/Tester

AUTOSAR AP Release 17-10

DM Instance: DM\_Generic

<span id="page-119-0"></span>120 of 155

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Instance1: UdsTransportProtocolHandlerImpl

> Instance2: UdsTransportProtocolHandlerImpl

Persist network/transport protocol specific info, which identifies this ChannelID()

> Channel with ChannelID becomes available()

**9.1.4 Channel Reestablishment**

**seq Channel Reestablishment beyond lifecycle**

**ref**

UdsTransportProtocolHandler(UdsTransportProtocolHandlerID, UdsTransportProtocolMgr&)

Initialize()

Start()

Implements UdsTransportProtocolMgr

**UDS Request Processing on a specific ChannelID**

UdsTransportProtocolHandler(UdsTransportProtocolHandlerID, UdsTransportProtocolMgr&)

Initialize()

Start()

ChannelReestablished(GlobalChannelIdentifier)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

HandlerStopped(UdsTransportProtocolHandlerID)

**Figure 9.4: UDS Transport Channel Reestablishment** 121 of 155

~UdsTransportProtocolHandler()

Stop()

NotifyReestablishment(ChannelID): bool

DM Instance: DM\_Generic

[DM Startup]

[DM Run]

[DM Shutdown]

[DM Next Startup]

[DM Next Run]

<span id="page-121-0"></span>**10 Configuration specification**

<span id="page-121-1"></span>**A Mentioned Class Tables**

Referrable

*Class* **DiagEventDebounceCounterBased**

DemDebounceCounterBased.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Template [\[2\]](#page-9-3).

counterBa sedFdcThr esholdStor ageValue

<span id="page-121-5"></span>counterDe crementSt epSize

<span id="page-121-4"></span>counterFail edThreshol

<span id="page-121-3"></span>counterIncr ementStep Size

<span id="page-121-10"></span>counterJu mpDown

<span id="page-121-9"></span>counterJu mpDownV alue

<span id="page-121-7"></span>counterJu mpUp

<span id="page-121-8"></span>counterJu mpUpValu

<span id="page-121-6"></span>counterPa ssedThres hold

122 of 155

e

d

In general, this chapter defines the configuration of the DM and the effects on the DM behaviour. The configuration is realized entirely using the Autosar Diagnostic Extract

*Note* This meta-class represents the ability to indicate that the counter-based debounce algorithm shall be used by the DEM for this diagnostic monitor.

*Base* ARObject, DiagEventDebounceAlgorithm, [Identifiable,](#page-148-2) MultilanguageReferrable,

This is related to set the ECUC choice container DemDebounceAlgorithmClass to

Integer 0..1 attr Threshold to allocate an event memory entry and

Integer 1 attr This value shall be taken to decrement the internal debounce counter.

Integer 1 attr This value shall be taken to increment the internal debounce counter.

Boolean 1 attr This value activates or deactivates the counter

Boolean 1 attr This value activates or deactivates the counter jump-up behavior.

Integer 1 attr This value represents the initial value of the

Integer 1 attr This value defines the event-specific limit that

**Table A.1: DiagEventDebounceCounterBased**

— AUTOSAR CONFIDENTIAL —

Integer 1 attr This value represents the initial value of the

jump-down behavior.

Integer 1 attr This value defines the event-specific limit that

<span id="page-121-2"></span>to capture the Freeze Frame.

indicates the "failed" counter status.

internal debounce counter if the counting direction changes from incrementing to decrementing.

internal debounce counter if the counting direction changes from decrementing to incrementing.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

indicates the "passed" counter status.

*Class* **DiagEventDebounceTimeBased**

DemDebounceTimeBase.

*Attribute Type Mul. Kind Note*

Referrable

*Class* **DiagnosticAccessPermission**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

DiagnosticAccessPermission.

checking for access rights.

*Attribute Type Mul. Kind Note*

[DiagnosticSessi](#page-144-0)

[DiagnosticEnvir](#page-132-0) [onmentalConditi](#page-132-0)

[DiagnosticSecur](#page-142-1)

[on](#page-144-0)

[on](#page-132-0)

[ityLevel](#page-142-1)

timeBased FdcThresh oldStorage Value

<span id="page-122-5"></span>timeFailed Threshold

<span id="page-122-6"></span>timePasse dThreshold

<span id="page-122-1"></span>diagnostic Session

<span id="page-122-3"></span>environme ntalConditi

<span id="page-122-2"></span>securityLe

123 of 155

on

vel

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* This meta-class represents the ability to indicate that the time-based pre-debounce algorithm shall be used by the Dem for this diagnostic monitor.

*Base* ARObject, DiagEventDebounceAlgorithm, [Identifiable,](#page-148-2) MultilanguageReferrable,

This is related to set the EcuC choice container DemDebounceAlgorithmClass to

TimeValue 0..1 attr Threshold to allocate an event memory entry and

TimeValue 1 attr This value represents the event-specific delay

TimeValue 1 attr This value represents the event-specific delay

**Table A.2: DiagEventDebounceTimeBased**

In other words, this meta-class acts as a mapping element between several

(otherwise unrelated) pieces of information that are put into context for the purpose of

\* ref This represents the associated DiagnosticSessions

\* ref This represents the associated

**Table A.3: DiagnosticAccessPermission**

— AUTOSAR CONFIDENTIAL —

0..1 ref This represents the environmental conditions

DiagnosticSecurityLevels

associated with the access permission.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Note* This represents the specification of whether a given service can be accessed according to the existence of meta-classes referenced by a particular

**Tags:** atp.recommendedPackage=DiagnosticAccessPermissions *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

MultilanguageReferrable, PackageableElement, Referrable

<span id="page-122-4"></span>to capture the Freeze Frame.

indicating the "failed" status.

<span id="page-122-0"></span>indicating the "passed" status.

*Class* **DiagnosticAging**

<span id="page-123-6"></span>agingCycle [DiagnosticOper](#page-137-2)

*Literal Description*

*Literal Description*

<span id="page-123-2"></span>noStatusByte Change

<span id="page-123-3"></span>onlyThis CycleAnd Readiness

124 of 155

<span id="page-123-1"></span>allSupported

Dtcs

[ationCycle](#page-137-2)

*Note* Defines the aging algorithm.

*Attribute Type Mul. Kind Note*

*Enumeration* **DiagnosticClearDtcLimitationEnum**

<span id="page-123-0"></span>**Tags:** atp.EnumerationValue=0 clearAllDtcs DEM\_ClearDtc API accepts ClearAllDTCs only.

**Tags:** atp.EnumerationValue=1

*Enumeration* **DiagnosticClearEventBehaviorEnum**

*Note* Possible behavior for clearing events.

*Note* Scope of the DEM\_ClearDTC Api.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticAging

<span id="page-123-4"></span>**Tags:** atp.recommendedPackage=DiagnosticAgings

MultilanguageReferrable, PackageableElement, Referrable

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

<span id="page-123-5"></span>threshold PositiveInteger 0..1 attr Number of aging cycles needed to unlearn/delete

**Table A.4: DiagnosticAging**

<span id="page-123-8"></span>**Table A.5: DiagnosticClearDtcLimitationEnum**

The OperationCycle and readiness bits of the event status byte are reset.

**Table A.6: DiagnosticClearEventBehaviorEnum**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

DEM\_ClearDtc API accepts all supported DTC values.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

The event status byte keeps unchanged.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

ShortLabel

the event.

0..1 ref This represents the applicable aging cycle.

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=agingCycle, variationPoint.

vh.latestBindingTime=preCompileTime

<span id="page-123-7"></span>**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

sub-function number if none of the standardized

processed every aging cycles or else only tested

If the attribute is set to TRUE: only tested aging cycle are considered for aging cycle counter.

If the attribute is set to FALSE: aging cycle counter

aging cycle are considered.

is processed every aging cycle.

1 attr Defines the scope of the DEM\_ClearDTC Api.

the context of the enclosing

aggregation is set to 0..\*.

— AUTOSAR CONFIDENTIAL —

\* aggr Defines the used debounce algorithms relevant in

DiagnosticCommonProps. Usually, there is a variety of debouncing algorithms to take into account and therefore the multiplicity of this

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DiagnosticComControl in the given context.

access shared attributes among all

<span id="page-124-0"></span>values of category shall be used.

1 ref This reference substantiates that abstract

concrete class.

PositiveInteger 0..1 attr This attribute shall be used to define a custom

**Table A.7: DiagnosticComControl**

*Note* This meta-class aggregates a number of common properties that are shared among

Boolean 1 attr Defines whether the aging cycle counter is

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

**Tags:** vh.latestBindingTime=codeGenerationTime

*Class* **DiagnosticComControl**

Referrable

DiagnosticCom ControlClass

comContro lClass

customSub FunctionN umber

*Base* ARObject

agingRequ iresTested Cycle

<span id="page-124-1"></span>clearDtcLi mitation

debounce AlgorithmP rops

125 of 155

<span id="page-124-2"></span>CommunicationControl

*Attribute Type Mul. Kind Note*

*Class* **atpVariation DiagnosticCommonProps**

a diagnostic extract.

[DiagnosticClear](#page-123-7) [DtcLimitationEn](#page-123-7)

[DiagnosticDebo](#page-128-2) [unceAlgorithmP](#page-128-2)

[um](#page-123-7)

[rops](#page-128-2)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::

*Note* This represents an instance of the "Communication Control" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticCommunicationControls *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-143-0) [ServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

belonging to a DID or RID which is applicable if the DiagnosticDataElement does not define the endianness via the swDataDefProps.baseType

environment data is done synchronously inside the report API function or whether the capturing shall be done asynchronously, i.e. after the report

0..1 attr This attribute determines whether the capturing of

API function already terminated.

1 attr This attribute defines, whether support for event

displacement strategy is followed.

response with response code 0x10

1 attr Describes the primary trigger to allocate an event

1 attr This attribute defines the consideration of the fault

of NRC 0x78 response apply.

entries in the fault memory.

response code 0x78

displacement is enabled or not, and which

(requestCorrectlyReceived-ResponsePending) allowed per request. DCM will send a negative

confirmation process for the occurrence counter.

reset or not while an event memory entry will be

diagnostic request that contains a service ID which is in the range from 0x40 to 0x7F or in the range from 0xC0 to 0xFF (Response IDs).

(ClientB) that can not be processed (e.g. due to

TRUE: when the second request (Client B) can not be processed, it shall be answered with

FALSE: when the second request (Client B) can not be processed, it shall not be responded.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

(generalReject), in case the limit value gets reached. Value 0xFF means that no limit number

ByteOrderEnum 1 attr Defines the default endianness of the data

attribute.

PositiveInteger 1 attr Mask for the supported DTC status bits by the Dem.

PositiveInteger 0..1 attr This attribute fixes the maximum number of event

memory entry.

Boolean 1 attr This attribute defines, whether the confirmed bit is

displaced.

Boolean 1 attr If set to FALSE the DCM will not respond to

Boolean 1 attr Defines the reaction upon a second request

— AUTOSAR CONFIDENTIAL —

priority assessment).

NRC21 BusyRepeatRequest.

PositiveInteger 1 attr Maximum number of negative responses with

defaultEndi anness

dtcStatusA vailabilityM

environme ntDataCap ture

eventDispl acementSt rategy

maxNumb erOfEvent Entries

<span id="page-125-1"></span>maxNumb erOfReque stCorrectly ReceivedR esponsePe nding

<span id="page-125-2"></span>memoryEn tryStorage Trigger

occurrence CounterPr ocessing

resetConfi rmedBitOn Overflow

responseO nAllReque stSids

<span id="page-125-0"></span>responseO nSecondD eclinedReq uest

126 of 155

DiagnosticData CaptureEnum

DiagnosticEvent DisplacementSt rategyEnum

DiagnosticMem oryEntryStorage TriggerEnum

DiagnosticOccu rrenceCounterP rocessingEnum

ask

This delay indicates the time at ECU boot power-on time where the Dcm remains in the default session and does not accept a security

"TestFailedSinceLastClear" status bits.

displacement mechanism shall be applied to the

permanent storage of the "TestFailed" status bits. true: storage activated false: storage deactivated

Dem\_DcmGetTranslationType and does not relate to/influence the supported Dem functionality.

frame record numbers for event-specific freeze

1 attr This attribute defines, whether the aging and

1 attr This attribute defines the format returned by

1 attr This attribute defines the type of assigning freeze

1 ref The deactivation of indicators per event is defined

switched off is defined here.

as healing of a diagnostic event. The operation cycle in which the warning indicator will be

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

TimeValue 1 attr Start delay timer on power on in seconds.

access.

Boolean 1 attr This parameter is used to activate/deactivate the

<span id="page-126-1"></span>frame records.

0..1 attr Behavior of the linked indicator.

1 ref Reference to the used indicator.

**Table A.9: DiagnosticConnectedIndicator**

— AUTOSAR CONFIDENTIAL —

**Table A.8: DiagnosticCommonProps**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent *Note* Description of indicators that are defined per DiagnosticEvent. *Base* ARObject, [Identifiable,](#page-148-2) MultilanguageReferrable, Referrable

securityDel ayTimeOn Boot

statusBitH andlingTes tFailedSinc eLastClear

statusBitSt orageTest Failed

<span id="page-126-0"></span>typeOfDtc Supported

<span id="page-126-4"></span>typeOfFree zeFrameR ecordNum eration

<span id="page-126-3"></span>healingCyc

127 of 155

le

DiagnosticStatu sBitHandlingTes tFailedSinceLas tClearEnum

DiagnosticType OfDtcSupported

DiagnosticType OfFreezeFrame RecordNumerati

*Class* **DiagnosticConnectedIndicator**

ectedIndicatorB ehaviorEnum

[DiagnosticOper](#page-137-2) [ationCycle](#page-137-2)

*Attribute Type Mul. Kind Note*

Enum

onEnum

behavior DiagnosticConn

<span id="page-126-2"></span>indicator [DiagnosticIndic](#page-136-0) [ator](#page-136-0)

reference in the role serviceClass for this specific

Thereby, the the reference represents the ability to

DiagnosticControlDTCSetting in the given context.

ISO 14229-1. The pre-defined values are 1 (ON)

1 ref This reference substantiates that abstract

access shared attributes among all

concrete class.

PositiveInteger 1 attr This represents the DTCSettingType defined by

<span id="page-127-4"></span>and 2 (OFF).

**Table A.10: DiagnosticControlDTCSetting**

*Note* This represents an abstract base class for all diagnostic services that access data by

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-143-0) [ServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

<span id="page-127-0"></span>**Table A.11: DiagnosticDataByIdentifier**

*Note* This meta-class represents the ability to describe a concrete piece of data to be taken

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

into account for diagnostic purposes.

*Attribute Type Mul. Kind Note*

ArraySizeSema nticsEnum

*Base* ARObject, [Identifiable,](#page-148-2) MultilanguageReferrable, Referrable

1 ref This represents the linked

the array size.

PositiveInteger 0..1 attr The existence of this attribute turns the data

DiagnosticDataIdentifier.

0..1 attr This attribute controls the meaning of the value of

many elements the array can take.

instance into an array of data. The attribute determines the size of the array in terms of how

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Class* **DiagnosticControlDTCSetting**

<span id="page-127-2"></span>Setting

Referrable

ass

DiagnosticContr olDTCSettingCl

dtcSetting Class

<span id="page-127-3"></span>dtcSetting Parameter

<span id="page-127-1"></span>dataIdentifi

arraySizeS emantics

maxNumb erOfEleme

nts

128 of 155

er

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticDataByIdentifier (abstract)**

*Attribute Type Mul. Kind Note*

Identifier

identifier.

Referrable

*Class* **DiagnosticDataElement**

DiagnosticAbstr actDataIdentifier

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ControlDTC

*Note* This represents an instance of the "Control DTC Setting" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticControlDtcSettings *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-143-0) [ServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

properties in order to support the definition of e.g. computation formulae and data constraints.

0..1 aggr This property allows to specify data definition

1..\* aggr This is the dataElement associated with the DiagnosticDataIdentifier.

vh.latestBindingTime=postBuild

DiagnosticDataIdentifier.

0..1 aggr This attribute represents the supported

<span id="page-128-2"></span>information associated with the DiagnosticDataIdentifier.

1 aggr This represents the actual debounce algorithm.

1 attr This attribute defines how the event debounce

event is disabled.

counter value is volatile

Boolean 0..1 attr Switch to store the debounce counter value

— AUTOSAR CONFIDENTIAL —

algorithm will behave, if a related enable condition is not fulfilled or ControlDTCSetting of the related

non-volatile or not. true: debounce counter value shall be stored non-volatile false: debounce

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=dataElement, variation

DiagnosticDataIdentifier represents the vehicle

<span id="page-128-0"></span>**Table A.12: DiagnosticDataElement**

*Note* This meta-class represents the ability to model a diagnostic data identifier (DID) that

DiagnosticCommonElement, [Identifiable,](#page-148-2) MultilanguageReferrable, Packageable

Point.shortLabel

Boolean 0..1 attr This attributes indicates whether the specific

**Table A.13: DiagnosticDataIdentifier**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncingAlgorithm

identification.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

is fully specified regarding the payload at configuration-time.

**Tags:** atp.recommendedPackage=DiagnosticDataIdentifiers *Base* ARElement, ARObject, CollectableElement, DiagnosticAbstractDataIdentifier,

didSize PositiveInteger 0..1 attr This attribute indicates the size of the

swDataDef Props

dataEleme

<span id="page-128-1"></span>represents

supportInfo Byte

<span id="page-128-3"></span>debounce Algorithm

<span id="page-128-5"></span>debounce Behavior

<span id="page-128-4"></span>debounce CounterSt orage

129 of 155

Vin

nt

[SwDataDefProp](#page-150-1)

*Class* **DiagnosticDataIdentifier**

Element, Referrable *Attribute Type Mul. Kind Note*

[DiagnosticPara](#page-138-2)

DiagnosticSupp ortInfoByte

*Base* ARObject, Referrable

[num](#page-129-3)

DiagEventDebo unceAlgorithm

[DiagnosticDebo](#page-129-3) [unceBehaviorE](#page-129-3)

*Class* **DiagnosticDebounceAlgorithmProps**

*Attribute Type Mul. Kind Note*

*Note* Defines properties for the debounce algorithm class.

[meter](#page-138-2)

[s](#page-150-1)

<span id="page-129-3"></span>**Table A.14: DiagnosticDebounceAlgorithmProps**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncing

<span id="page-129-2"></span>freeze The event debounce counter will be frozen with the current value and will not

continue with the next report of the event (i.e. SetEventStatus).

reset The event debounce counter will be reset to initial value if a related enable

change while a related enable condition is not fulfilled or ControlDTCSetting of the related event is disabled. After all related enable conditions are fulfilled and

ControlDTCSetting of the related event is enabled again, the event qualification will

condition is not fulfilled or ControlDTCSetting of the related event is disabled. The

qualification of the event will be restarted with the next valid event report.

<span id="page-129-0"></span>**Table A.15: DiagnosticDebounceBehaviorEnum**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-143-0) [ServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

**Table A.16: DiagnosticEcuReset**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute shall be used to define a custom

concrete class.

sub-function number if none of the standardized

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

values of category shall be used.

access shared attributes among all DiagnosticEcuReset in the given context.

1 ref This reference substantiates that abstract

*Note* This represents an instance of the "ECU Reset" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

*Enumeration* **DiagnosticDebounceBehaviorEnum**

*Note* Event debounce algorithm behavior options.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

Algorithm

*Literal Description*

*Class* **DiagnosticEcuReset**

Referrable

[DiagnosticEcuR](#page-130-1) [esetClass](#page-130-1)

<span id="page-129-1"></span>customSub FunctionN umber

ecuResetC lass

130 of 155

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEcuResetClass**

<span id="page-130-2"></span>respondTo Reset

compareTy

131 of 155

pe

diagnostic service.

[DiagnosticResp](#page-140-0) [onseToEcuRes](#page-140-0)

*Class* **DiagnosticEnableCondition**

Condition

*Note* Specification of an enable condition.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticEnvCompareCondition (abstract)**

*Base* ARObject, DiagnosticEnvConditionFormulaPart

*Attribute Type Mul. Kind Note*

DiagnosticCom pareTypeEnum

the comparison (==, !=, <, <=, ...) is specified in DiagnosticCompareCondition.compareType.

[etEnum](#page-140-0)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset *Note* This meta-class contains attributes shared by all instances of the "Ecu Reset"

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-142-0)

**Table A.17: DiagnosticEcuResetClass**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

<span id="page-130-0"></span>**Table A.18: DiagnosticEnableCondition**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* DiagnosticCompareConditions are atomic conditions. They are based on the idea of

**Table A.19: DiagnosticEnvCompareCondition**

— AUTOSAR CONFIDENTIAL —

a comparison at runtime of some variable data with something constant. The type of

comparison.

1 attr This attributes represents the concrete type of the

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Condition, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

[ServiceClass,](#page-142-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

<span id="page-130-3"></span>after the actual reset.

<span id="page-130-1"></span>0..1 attr This attribute defines whether the response to the

EcuReset service shall be transmitted before or

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

**Tags:** atp.recommendedPackage=DiagnosticConditions

that shall be returned if the condition fails.

(supported operators: and, or) of the condition

formula parts that can be combined by logical

1 attr This attribute represents the concrete operator

\* aggr This aggregation represents the collection of

1 aggr This attribute represents a fixed compare value

1 ref This reference represents the related diagnostic

data element.

taken to evaluate the compare condition.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* A DiagnosticEnvConditionFormula embodies the computation instruction that is to be evaluated at runtime to determine if the DiagnosticEnvironmentalCondition is

formalized in the attribute DiagnosticEnvConditionFormula.nrcValue.

<span id="page-131-2"></span>nrcValue PositiveInteger 0..1 attr This attribute represents the concrete NRC value

formula.

<span id="page-131-1"></span>operators.

**Table A.20: DiagnosticEnvConditionFormula**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* A DiagnosticEnvDataCondition is an atomic condition that compares the current value of the referenced DiagnosticDataElement with a constant value defined by the

**Table A.21: DiagnosticEnvDataCondition**

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, [DiagnosticEnvCompareCondition,](#page-130-0) DiagnosticEnvConditionFormulaPart

ValueSpecification. All compareTypes are supported.

currently present (i.e. the formula is evaluated to true) or not (otherwise). The formula itself consists of parts which are combined by the logical operations specified by

If a diagnostic functionality cannot be executed because an environmental condition fails then the diagnostic stack shall send a negative response code (NRC) back to the client. The value of the NRC is directly related to the specific formula and is therefore

*Class* **DiagnosticEnvConditionFormula**

DiagnosticEnvConditionFormula.op.

*Base* ARObject, DiagnosticEnvConditionFormulaPart

*Attribute Type Mul. Kind Note*

calOperatorEnu

DiagnosticEnvC onditionFormula

*Class* **DiagnosticEnvDataCondition**

ValueSpecificati

[DiagnosticData](#page-127-0) [Element](#page-127-0)

on

*Attribute Type Mul. Kind Note*

Condition

<span id="page-131-0"></span>Condition

op DiagnosticLogi

m

Part

part (ordered)

compareV alue

dataEleme

132 of 155

nt

<span id="page-132-0"></span>1 aggr This attribute represents the formula part of the DiagnosticEnvironmentalCondition.

\* aggr This aggregation contains a representation of ModeDeclarations in the context of a DiagnosticEnvironmentalCondition.

allowed for this DiagnosticEvent.

byte for the related event, which shall not be cleared according to the ClearEventAllowed

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

access to a "ClearEventAllowed" callback.

for the event based fault confirmation.

**Tags:** vh.latestBindingTime=postBuild

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 attr This attribute is used to distinguish between SWC

0..1 attr This attribute defines the resulting UDS status

vh.latestBindingTime=postBuild

0..1 attr This attribute defines whether the Dem has

**Stereotypes:** atpVariation

\* aggr Event specific description of Indicators.

*Class* **DiagnosticEnvironmentalCondition**

*Attribute Type Mul. Kind Note*

[onditionFormula](#page-131-0)

DiagnosticEnvM odeElement

Condition

formula [DiagnosticEnvC](#page-131-0)

*Class* **DiagnosticEvent**

modeElem

<span id="page-132-5"></span>agingAllow

<span id="page-132-4"></span>clearEvent Behavior

connectedI ndicator

<span id="page-132-3"></span>eventClear Allowed

<span id="page-132-2"></span>eventFailur eCycleCou nterThresh

old

133 of 155

ed

ent

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* The meta-class DignosticEnvironmentalCondition formalizes the idea of a condition

**Tags:** atp.recommendedPackage=DiagnosticEnvironmentalConditions *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

<span id="page-132-1"></span>**Table A.22: DiagnosticEnvironmentalCondition**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

Boolean 1 attr This represents the decision whether aging is

callback.

Point.shortLabel

PositiveInteger 0..1 attr This attribute defines the number of failure cycles

and BSW events.

— AUTOSAR CONFIDENTIAL —

MultilanguageReferrable, PackageableElement, Referrable

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

**Tags:** atp.recommendedPackage=DiagnosticEvents

MultilanguageReferrable, PackageableElement, Referrable

*Note* This element is used to configure DiagnosticEvents.

*Attribute Type Mul. Kind Note*

[DiagnosticClear](#page-123-8) [EventBehaviorE](#page-123-8)

[DiagnosticConn](#page-126-1) [ectedIndicator](#page-126-1)

[DiagnosticEvent](#page-133-3) [ClearAllowedEn](#page-133-3)

[num](#page-123-8)

[um](#page-133-3)

eventKind DiagnosticEvent

KindEnum

which is evaluated during runtime of the ECU by looking at "environmental" states (e.g. one such condition is that the vehicle is not driving, i.e. vehicle speed == 0).

FreezeFrames is supported by the assigned event

True: Prestorage of FreezeFrames is supported False: Prestorage of FreezeFrames is not

Boolean 1 attr This attribute describes whether the Prestorage of

or not.

<span id="page-133-3"></span>supported

In case the clearing of a Diagnostic Event has to be allowed or prohibited through the SWC interface CallbackClearEventAllowed, the SWC has to indicate this by

**Table A.23: DiagnosticEvent**

defining appropriate ServiceNeeds (i.e. DiagnosticEventNeeds).

**Table A.24: DiagnosticEventClearAllowedEnum**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

Mapping, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-132-1) 1 ref Reference to a DiagnosticEvent to which a

**Table A.25: DiagnosticEventToDebounceAlgorithmMapping**

— AUTOSAR CONFIDENTIAL —

<span id="page-133-0"></span>DiagnosticEvent.

1 ref Reference to a DebounceAlgorithm assigned to a

DebounceAlgorithm is assigned.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which Debounce Algorithm is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Enumeration* **DiagnosticEventClearAllowedEnum**

always The clearing is allowed unconditionally.

*Literal Description*

*Note* Denotes whether clearing of events is allowed.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

*Class* **DiagnosticEventToDebounceAlgorithmMapping**

*Attribute Type Mul. Kind Note*

[DiagnosticDebo](#page-128-2) [unceAlgorithmP](#page-128-2)

[rops](#page-128-2)

prestorage FreezeFra

<span id="page-133-2"></span>requires Callback Execution

debounce Algorithm

<span id="page-133-1"></span>diagnostic Event

134 of 155

me

<span id="page-134-3"></span>EnableConditionGroup is assigned.

1 ref Reference to an EnableConditionGroup assigned

<span id="page-134-0"></span>to a DiagnosticEvent.

*Class* **DiagnosticEventToEnableConditionGroupMapping**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEventToOperationCycleMapping**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

DiagnosticStora geConditionGro

up

*Class* **DiagnosticEventToStorageConditionGroupMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which StorageConditionGroup is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

[DiagnosticOper](#page-137-2) [ationCycle](#page-137-2)

DiagnosticEnabl eConditionGrou

p

diagnostic Event

enableCon ditionGrou

<span id="page-134-1"></span>diagnostic Event

<span id="page-134-2"></span>operationC ycle

diagnostic Event

storageCo nditionGro

up

135 of 155

p

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which EnableConditionGroup is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which OperationCycle is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.26: DiagnosticEventToEnableConditionGroupMapping**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.27: DiagnosticEventToOperationCycleMapping**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.28: DiagnosticEventToStorageConditionGroupMapping**

— AUTOSAR CONFIDENTIAL —

Mapping, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-132-1) 1 ref Reference to a DiagnosticEvent to which a

Mapping, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-132-1) 1 ref Reference to a DiagnosticEvent to which an

<span id="page-134-4"></span>DiagnosticEvent.

OperationCycle is assigned.

1 ref Reference to an OperationCycle assigned to a

StorageConditionGroup is assigned.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 ref Reference to a StorageConditionGroup assigned

to a DiagnosticEvent.

Mapping, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-132-1) 1 ref Reference to a DiagnosticEvent to which an

<span id="page-135-3"></span><span id="page-135-0"></span>Diagnostic Trouble Code is assigned.

1 ref Reference to an UDS Diagnostic Trouble Code assigned to a DiagnosticEvent.

\* aggr Defined DataElements in the extended record

1 attr This attribute specifies the primary trigger to allocate an event memory entry.

> record is captured. True: This extended data record is captured every time. False: This extended data record is only captured for new

*Class* **DiagnosticEventToTroubleCodeUdsMapping**

*Attribute Type Mul. Kind Note*

[DiagnosticTroub](#page-147-0) [leCodeUds](#page-147-0)

*Class* **DiagnosticExtendedDataRecord**

*Note* Description of an extended data record.

*Attribute Type Mul. Kind Note*

[DiagnosticPara](#page-138-2)

rdTriggerEnum

*Class* **DiagnosticFreezeFrame**

*Attribute Type Mul. Kind Note*

[meter](#page-138-2)

<span id="page-135-4"></span>trigger DiagnosticReco

<span id="page-135-9"></span>diagnostic Event

<span id="page-135-1"></span>troubleCod eUds

<span id="page-135-8"></span>recordEle ment

<span id="page-135-6"></span>recordNum

<span id="page-135-5"></span>recordNum

ber

136 of 155

ber

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Note* Defines which UDS Diagnostic Trouble Code is applicable for a DiagnosticEvent.

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.29: DiagnosticEventToTroubleCodeUdsMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticExtendedDataRecord

**Tags:** atp.recommendedPackage=DiagnosticExtendedDataRecords *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

<span id="page-135-7"></span>update Boolean 1 attr This attribute defines when an extended data

**Table A.30: DiagnosticExtendedDataRecord**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticFreezeFrame

**Tags:** atp.recommendedPackage=DiagnosticFreezeFrames

MultilanguageReferrable, PackageableElement, Referrable

*Note* This element describes combinations of DIDs for a non OBD relevant freeze frame.

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute defines a record number for a freeze frame record.

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

element.

PositiveInteger 1 attr This attribute specifies an unique identifier for an

extended data record.

<span id="page-135-2"></span>event memory entries.

MultilanguageReferrable, PackageableElement, Referrable

Mapping, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-132-1) 1 ref Reference to a DiagnosticEvent to which a UDS

freeze frame record is stored/updated. True: FreezeFrame record is captured every time. False: FreezeFrame record is only captured for new

1 attr This attribute defines the primary trigger to allocate an event memory entry.

event memory entries.

update Boolean 0..1 attr This attribute defines the approach when the

<span id="page-136-0"></span>**Table A.31: DiagnosticFreezeFrame**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

<span id="page-136-3"></span>**Table A.32: DiagnosticIndicator**

*Note* This abstract meta-class represents a possible memory destination for a diagnostic

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

**Table A.33: DiagnosticMemoryDestination**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

MultilanguageReferrable, PackageableElement, Referrable

PositiveInteger 1 attr This attribute defines the number of healing cycles

0..1 attr Defines the type of the indicator.

for the WarningIndicatorOffCriteria

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Stereotypes:** atpVariation

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticIndicator

**Tags:** atp.recommendedPackage=DiagnosticIndicators

MultilanguageReferrable, PackageableElement, Referrable

<span id="page-136-2"></span>trigger DiagnosticReco

*Class* **DiagnosticIndicator**

type DiagnosticIndic

event.

atorTypeEnum

<span id="page-136-1"></span>healingCyc leCounterT hreshold

137 of 155

*Note* Definition of an indicator.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticMemoryDestination (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

rdTriggerEnum

*Class* **DiagnosticMemoryDestinationPrimary**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticMemoryDestinationUserDefined**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

Referrable

Referrable

*Class* **DiagnosticOperationCycle**

scheduling.

<span id="page-137-4"></span>automaticE

<span id="page-137-3"></span>cycleAutos

<span id="page-137-5"></span>cycleStatu sStorage

138 of 155

type DiagnosticOper

Enum

ationCycleType

nd

tart

*Note* This represents a primary memory for a diagnostic event.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-136-3)

**Table A.34: DiagnosticMemoryDestinationPrimary**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-136-3)

<span id="page-137-1"></span>memoryId PositiveInteger 1 attr This represents the identifier of the user-defined

**Table A.35: DiagnosticMemoryDestinationUserDefined**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticOperationCycle *Note* Definition of an operation cycle that is the base of the event qualifying and for Dem

**Tags:** atp.recommendedPackage=DiagnosticOperationCycles

MultilanguageReferrable, PackageableElement, Referrable

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

Boolean 1 attr If set to true the driving cycle shall automatically

Boolean 1 attr This attribute defines if the operation cycles is

Boolean 1 attr Defines if the operation cycle state is available

stored volatile

**Table A.36: DiagnosticOperationCycle**

— AUTOSAR CONFIDENTIAL —

1 attr Operation cycles types for the Dem to be supported by cycle-state APIs.

end at either Dem\_Shutdown() or Dem\_Init().

automatically re-started during Dem\_PreInit.

true: the operation cycle state is stored

over the power cycle (stored non-volatile) or not.

non-volatile false: the operation cycle state is only

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Note* This represents a user-defined memory for a diagnostic event.

<span id="page-137-6"></span>[MemoryDestination,](#page-136-3) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

[MemoryDestination,](#page-136-3) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

<span id="page-137-2"></span><span id="page-137-0"></span>memory.

*Class* **DiagnosticParameter**

service.

[DiagnosticData](#page-127-0) [Element](#page-127-0)

meterSupportInf

*Attribute Type Mul. Kind Note*

DiagnosticConn

ection

*Attribute Type Mul. Kind Note*

*Base* ARObject

supportInfo DiagnosticPara

o

*Class* **DiagnosticProtocol**

dataEleme

diagnostic Connectio

protocolKin

139 of 155

d

n

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

bitOffset PositiveInteger 1 attr This represents the bitOffset of the

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticContribution *Note* This meta-class represents the ability to define a diagnostic protocol.

**Tags:** atp.recommendedPackage=DiagnosticProtocols

MultilanguageReferrable, PackageableElement, Referrable

<span id="page-138-1"></span>priority PositiveInteger 1 attr This represents the priority of the diagnostic

protocols.

priority:

NameToken 1 attr This identifies the applicable protocol.

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class represents the ability to describe information relevant for the

<span id="page-138-2"></span>execution of a specific diagnostic service, i.e. it can be taken to parameterize the

DiagnosticParameter

DiagnosticParameter

Point.shortLabel

of the PID.

<span id="page-138-0"></span>**Table A.37: DiagnosticParameter**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

1 aggr This represents the related dataElement of the

vh.latestBindingTime=postBuild

\* ref This represents the collection of applicable DiagnosticConnections for this

> **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=diagnosticConnection,

> protocol in comparison to other diagnostic

• 0 - Highest protocol priority • 255 - Lowest protocol priority

Lower numeric values represent higher protocol

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DiagnosticProtocol.

variationPoint.shortLabel vh.latestBindingTime=postBuild

0..1 aggr This attribute represents the ability to define which

bit of the support info byte is representing this part

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

0..1 ref This represents the service table applicable for the

<span id="page-139-0"></span>vh.latestBindingTime=postBuild

1 ref This reference substantiates that abstract

concrete class.

<span id="page-139-1"></span>context.

**Table A.39: DiagnosticReadDTCInformation**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This represents an instance of the "Read Data by Identifier" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-127-4)

[DataByIdentifier,](#page-127-4) [DiagnosticServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable,

concrete class.

context.

**Table A.40: DiagnosticReadDataByIdentifier**

— AUTOSAR CONFIDENTIAL —

1 ref This reference substantiates that abstract

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

DiagnosticReadDataByIdentifier in the given

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

access shared attributes among all

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

DiagnosticReadDTCInformation in the given

access shared attributes among all

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=serviceTable, variation

given diagnostic protocol.

Point.shortLabel

**Table A.38: DiagnosticProtocol**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ReadDTC

*Note* This represents an instance of the "Read DTC Information" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticReadDtcInformations *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-143-0) [ServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

serviceTab

readDTCIn formationC lass

DiagnosticServi

*Class* **DiagnosticReadDTCInformation**

*Attribute Type Mul. Kind Note*

Information

Referrable

Class

DiagnosticRead DTCInformation

*Class* **DiagnosticReadDataByIdentifier**

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

[DataByIdentifier](#page-140-7)

Identifier

readClass [DiagnosticRead](#page-140-7)

140 of 155

[Class](#page-140-7)

ceTable

le

*Class* **DiagnosticReadDataByIdentifierClass**

Identifier" diagnostic service.

*Attribute Type Mul. Kind Note*

*Enumeration* **DiagnosticResponseToEcuResetEnum**

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Attribute Type Mul. Kind Note*

DiagnosticRequ estRoutineResu

lts

Identifier

<span id="page-140-3"></span>maxDidTo Read

*Note*

<span id="page-140-2"></span>respondAfter Reset

<span id="page-140-1"></span>respond BeforeReset

<span id="page-140-6"></span>requestRe sult

141 of 155

*Literal Description*

*Class* **DiagnosticRoutine**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This meta-class contains attributes shared by all instances of the "Read Data by

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-142-0)

**Table A.41: DiagnosticReadDataByIdentifierClass**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

Answer to EcuReset service should come after the reset.

Answer to EcuReset service should come before the reset.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics *Note* This meta-class represents the ability to define a diagnostic routine.

**Tags:** atp.recommendedPackage=DiagnosticRoutines

MultilanguageReferrable, PackageableElement, Referrable

<span id="page-140-4"></span>**Table A.42: DiagnosticResponseToEcuResetEnum**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

<span id="page-140-5"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

— AUTOSAR CONFIDENTIAL —

workflow

**Stereotypes:** atpVariation

a running routine.

0..1 aggr This represents the ability to request the result of

[ServiceClass,](#page-142-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

PositiveInteger 1 attr This attribute represents the maximum number of

<span id="page-140-7"></span><span id="page-140-0"></span>allowed DIDs in a single instance of DiagnosticReadDataByIdentifier.

DiagnosticRoutine in the scope of diagnostic

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

contains a manufacturer-specific value (for the identification of record identifiers) that is reported

Other use cases for this attribute are mentioned in

The sendKey id can be computed by adding 1 to

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

DiagnosticSecurityAccess in the given context.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

access shared attributes among all

1 ref This reference identifies the applicable security level for the security access.

> **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=securityLevel

routineInfo PositiveInteger 0..1 attr This represents the routine info byte. The info byte

<span id="page-141-3"></span>start DiagnosticStart Routine

<span id="page-141-4"></span>stop DiagnosticStop Routine

*Class* **DiagnosticSecurityAccess**

Access

Referrable

DiagnosticSecur ityAccessClass

[DiagnosticSecur](#page-142-1)

[ityLevel](#page-142-1)

<span id="page-141-1"></span>requestSe edId

securityAc cessClass

<span id="page-141-2"></span>securityLe

142 of 155

vel

*Attribute Type Mul. Kind Note*

to the tester.

routine.

<span id="page-141-0"></span>**Table A.43: DiagnosticRoutine**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Security

*Note* This represents an instance of the "Security Access" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticSecurityAccesss

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-143-0) [ServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement,

PositiveInteger 1 attr This would be 0x01, 0x03, 0x05, ...

**Table A.44: DiagnosticSecurityAccess**

— AUTOSAR CONFIDENTIAL —

the requestSeedId

concrete class.

1 ref This reference substantiates that abstract

ISO 27145 and ISO 26021.

0..1 aggr This represents the ability to start a routine

0..1 aggr This represents the ability to stop a running

accesses after which the delay time is activated.

DiagnosticAccessPermissions that allow for the

validity of the accessPermission reference.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Class* **DiagnosticSecurityLevel**

accessDat aRecordSi

<span id="page-142-2"></span>numFailed SecurityAc cess

<span id="page-142-3"></span>securityDel ayTime

accessPer mission

accessPer missionVal idity

143 of 155

ze

<span id="page-142-1"></span>diagnostic purposes.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticServiceClass (abstract)**

*Attribute Type Mul. Kind Note*

[DiagnosticAcce](#page-122-0) [ssPermission](#page-122-0)

DiagnosticAcce ssPermissionVa lidityEnum

Service

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Note* This meta-class represents the ability to define a security level considered for

**Tags:** atp.recommendedPackage=DiagnosticSecurityLevels

MultilanguageReferrable, PackageableElement, Referrable

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

keySize PositiveInteger 1 attr This represents the size of the security key. Unit: byte.

PositiveInteger 0..1 attr This represents the size of the AccessDataRecord

PositiveInteger 1 attr This represents the number of failed security

TimeValue 1 attr This represents the delay time after a failed

seedSize PositiveInteger 1 attr This represents the size of the security seed. Unit: byte.

<span id="page-142-0"></span>**Table A.45: DiagnosticSecurityLevel**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Common

*Note* This meta-class provides the ability to define common properties that are shared among all instances of sub-classes of DiagnosticServiceInstance. *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

**Table A.46: DiagnosticServiceClass**

— AUTOSAR CONFIDENTIAL —

0..1 ref This represents the collection of

execution of the referencing DiagnosticServiceClass.

1 attr This attribute is responsible for clarifying the

MultilanguageReferrable, PackageableElement, Referrable

used in GetSeed. Unit:byte.

security access. Unit: second.

*Class* **DiagnosticServiceDataMapping**

SenderReceiverInterfaces.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticServiceInstance (abstract)**

*Attribute Type Mul. Kind Note*

[DiagnosticAcce](#page-122-0) [ssPermission](#page-122-0)

[DiagnosticServi](#page-142-0)

[ceClass](#page-142-0)

Service

[DiagnosticData](#page-127-0) [Element](#page-127-0)

diagnostic DataEleme

mappedAp DataEleme

mappedDa taElement

accessPer mission

<span id="page-143-1"></span>serviceCla

144 of 155

ss

nt

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

software-component. This kind of service mapping is applicable for the usage of

Mapping, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

DataPrototype 0..1 iref This represents the dataElement in the application

DataPrototype 0..1 iref This represents the dataElement in the application

0..1 ref This represents the collection of

execution of the referencing DiagnosticServiceInstance..

DiagnosticServiceInstance.

**Stereotypes:** atpAbstract

0..1 ref This represents the corresponding "class", i.e. this

**Table A.47: DiagnosticServiceDataMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Common

MultilanguageReferrable, PackageableElement, Referrable

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

**Table A.48: DiagnosticServiceInstance**

— AUTOSAR CONFIDENTIAL —

*Note* This represents a concrete instance of a diagnostic service.

**Tags:** atp.Status=draft

<span id="page-143-2"></span>1 ref This represents the applicable payload that

the role mappedDataElement.

is accessed for diagnostic purpose.

corresponds to the referenced DataPrototype in

software of an adaptive AUTOSAR application that

<span id="page-143-0"></span>software that is accessed for diagnostic purpose.

DiagnosticAccessPermissions that allow for the

meta-class provides properties that are shared among all instances of applicable sub-classes of

The subclasses that affected by this pattern implement references to the applicable "class"-role

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

that substantiate this abstract reference.

*Class* **DiagnosticServiceSwMapping**

Element, Referrable *Attribute Type Mul. Kind Note*

> [DiagnosticData](#page-127-0) [Element](#page-127-0)

BswServiceDep endencyIdent

SwcServiceDep

SwcServiceDep

SwcServiceDep

[DiagnosticServi](#page-143-0) [ceInstance](#page-143-0)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to define a diagnostic session.

**Tags:** atp.recommendedPackage=DiagnosticSessions

MultilanguageReferrable, PackageableElement, Referrable

endency

endency

endency

*Class* **DiagnosticSession**

diagnostic DataEleme

mappedBs wServiceD ependency

mappedFla tSwcServic eDepende ncy

mappedSw cServiceD ependency InExecutab

mappedSw cServiceD ependency InSystem

serviceInst ance

145 of 155

le

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

<span id="page-144-2"></span>software-component or a basic-software module. If the former is used then this kind

Mapping, DiagnosticSwMapping, [Identifiable,](#page-148-2) MultilanguageReferrable, Packageable

0..1 ref This represents a DiagnosticDataElement required

0..1 ref This is supposed to represent a reference to a

become the target of a reference.

0..1 ref This represents the ability to refer to an

0..1 iref This represents the ability to point into the

rootSoftwareComposition)

0..1 iref This represents the ability to point into the

of the rootSoftwareComposition)

0..1 ref This represents the service instance that needs to

**Tags:** atp.Status=draft

<span id="page-144-0"></span>**Table A.49: DiagnosticServiceSwMapping**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

<span id="page-144-1"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

— AUTOSAR CONFIDENTIAL —

workflow

component hiearchy.

to execute the respective diagnostic service in the

BswServiceDependency. the latter is not derived from Referrable and therefore this detour needs to be implemented to still let BswServiceDependency

AtomicSwComponentType that is available without the definition of how it will be emebdded into the

component hiearchy of an adaptive AUTOSAR model (under possible consideration of the

component hiearchy (under possible consideration

be considered in this diagnostics service mapping.

DiagnosticSession in the scope of diagnostic

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

context of the diagnostic service mapping,

of service mapping is applicable for the usage of ClientServerInterfaces.

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

whether this diagnostic session allows to jump to Bootloader (OEM Bootloader or System Supplier

If this diagnostic session doesn't allow to jump to

JumpToBootLoaderEnum.noBoot shall be chosen.

The AUTOSAR configuration standard is to use SI units, so this parameter is defined as a float value

The AUTOSAR configuration standard is to use SI units, so this parameter is defined as a float value

1 attr This attribute represents the ability to define

seconds (per Session Control).

seconds (per Session Control).

Bootloader).

TimeValue 1 attr This is the session value for P2ServerMax in

in seconds.

TimeValue 1 attr This is the session value for P2\*ServerMax in

<span id="page-145-3"></span>in seconds.

**Table A.50: DiagnosticSession**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

<span id="page-145-2"></span>**Table A.51: DiagnosticStorageCondition**

*Note* The diagnostic trouble code group defines the DTCs belonging together and thereby

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes

MultilanguageReferrable, PackageableElement, Referrable

Condition, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

**Tags:** atp.recommendedPackage=DiagnosticConditions

Bootloader the value

jumpToBo otLoader

<span id="page-145-0"></span>p2ServerM

<span id="page-145-1"></span>p2StarServ erMax

146 of 155

ax

DiagnosticJump ToBootLoaderE

*Class* **DiagnosticStorageCondition**

*Note* Specification of a storage condition.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticTroubleCodeGroup**

forming a group.

*Attribute Type Mul. Kind Note*

num

DiagnosticTroubleCodes defined by this

**Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=dtc, variationPoint.shortLabel

<span id="page-146-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

aging/unlearning of the event is allowed.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

an according event memory entry persistently to

true: immediate non-volatile storage triggering enabled false: immediate non-volatile storage

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

\* ref Define the links to a freeze frame class sampler.

0..1 attr This attribute determines the point in time, when the data actually is captured.

\* ref Defines the links to an extended data class

DiagnosticTroubleCodeGroup.

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

\* ref This represents the collection of

PositiveInteger 1 attr This represents the base number of the DTC group.

**Table A.52: DiagnosticTroubleCodeGroup**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode *Note* This element defines common Dtc properties that can be reused by different non

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodePropss *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-148-2)

<span id="page-146-5"></span>aging [DiagnosticAging](#page-123-4) 0..1 ref Reference to an aging algorithm in case that an

sampler.

Point.shortLabel

Point.shortLabel

Boolean 0..1 attr Switch to enable immediate storage triggering of

triggering disabled

NVRAM.

— AUTOSAR CONFIDENTIAL —

0..1 ref This represents the content of the a set of DiagnosticFreezeFrames.

MultilanguageReferrable, PackageableElement, Referrable

dtc DiagnosticTroub leCode

*Class* **DiagnosticTroubleCodeProps**

OBD-relevant DTCs.

*Attribute Type Mul. Kind Note*

EnvironmentCa ptureToReportin

[DiagnosticExten](#page-135-3) [dedDataRecord](#page-135-3)

[DiagnosticFreez](#page-135-2)

DiagnosticDataI dentifierSet

[eFrame](#page-135-2)

gEnum

<span id="page-146-1"></span>groupNum

environme ntCaptureT oReporting

<span id="page-146-3"></span>extendedD ataRecord

<span id="page-146-2"></span>freezeFra me

<span id="page-146-4"></span>freezeFra meContent

immediate NvDataSto rage

147 of 155

ber

freeze frame records, which can maximal be stored for this event. Therefore all these freeze frame records have the same freeze frame class.

\* ref The event destination assigns events to none, one

lower value means higher priority.

additional information concerning fault

0..1 attr Significance of the event, which indicates

<span id="page-147-0"></span>classification and resolution.

PositiveInteger 0..1 attr This attribute defines the number of according

priority PositiveInteger 1 attr Priority of the event, in view of full event buffer. A

**Table A.53: DiagnosticTroubleCodeProps**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

TroubleCode, [Identifiable,](#page-148-2) MultilanguageReferrable, PackageableElement, Referrable

Boolean 0..1 attr This attribute describes the affection of the event

by the Dem PTO handling.

Dem PTO handling.

0..1 attr DTC severity according to ISO 14229-1.

0..1 attr This attribute is used to identify (if applicable) the

NameToken 0..1 attr This attribute specifies the Event OBD Readiness

ECUs.

PositiveInteger 0..1 attr This attribute specifies a 1-byte value which

PositiveInteger 0..1 attr Unique Diagnostic Trouble Code value for UDS.

DTC.

**Table A.54: DiagnosticTroubleCodeUds**

— AUTOSAR CONFIDENTIAL —

True: the event is affected by the Dem PTO handling. False: the event is not affected by the

group for PID \$01 and PID \$41 computation. This attribute is only applicable for emission-related

identifies the corresponding basic vehicle / system function which reports the DTC. This parameter is necessary for the report of severity information.

corresponding severity class of an WWH-OBD

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0..1 ref Defined properties associated with the DemDTC.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes

*Note* This element is used to describe non OBD-relevant DTCs.

or multiple origins.

<span id="page-147-3"></span>maxNumb erFreezeFr ameRecor

<span id="page-147-2"></span>memoryDe stination

significanc

considerPt oStatus

eventObd Readiness Group

functionalU

<span id="page-147-1"></span>udsDtcVal

wwhObdDt cClass

148 of 155

nit

ue

dtcProps [DiagnosticTroub](#page-146-0)

severity DiagnosticUdsS

um

everityEnum

DiagnosticWwh ObdDtcClassEn

[leCodeProps](#page-146-0)

[DiagnosticMem](#page-136-3) [oryDestination](#page-136-3)

DiagnosticSignif icanceEnum

*Class* **DiagnosticTroubleCodeUds**

*Attribute Type Mul. Kind Note*

ds

e

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

applicability of constraints.

identifiable object.

DiagnosticWriteDataByIdentifier in the given

access shared attributes among all

*Class* **DiagnosticWriteDataByIdentifier**

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

DataByIdentifier

Identifier

writeClass DiagnosticWrite

Class

*Class* **Identifiable (abstract)**

desc MultiLanguage

149 of 155

aph

contain Identifiables.

OverviewParagr

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, Referrable

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This represents an instance of the "Write Data by Identifier" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-127-4)

[DataByIdentifier,](#page-127-4) [DiagnosticServiceInstance,](#page-143-0) [Identifiable,](#page-148-2) MultilanguageReferrable,

concrete class.

context.

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-148-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

— AUTOSAR CONFIDENTIAL —

<span id="page-148-2"></span>**Table A.55: DiagnosticWriteDataByIdentifier**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

<span id="page-148-1"></span>1 ref This reference substantiates that abstract

defining a model element (e.g. the ECU

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

**Table A.56: Identifiable**

— AUTOSAR CONFIDENTIAL —

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

annotation Annotation \* aggr Possibility to provide additional notes while

uuid String 0..1 attr The purpose of this attribute is to provide a

introductio

150 of 155

Documentation

Block

n

notes.

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

additionalN ativeType Qualifier

151 of 155

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

<span id="page-150-0"></span>baseType SwBaseType 0..1 ref Base type associated with the containing data

object.

— AUTOSAR CONFIDENTIAL —

• Code generation policy provided by swRecordLayout

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

<span id="page-150-1"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

semantics of this data object.

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

0..1 attr This property describes how a number is to be

**Tags:** xml.sequenceOffset=210

via a "typedef" to another ImplementationDatatype

to a base type directly

**Tags:** xml.sequenceOffset=215

0..1 aggr Optional value to express invalidity of the actual

**Tags:** xml.sequenceOffset=255

specifying the memory section itself.

**Tags:** xml.sequenceOffset=30

data element.

calibrating.

SwAddrMethod 0..1 ref Addressing method related to this data object. Via

stepSize Float 0..1 attr This attribute can be used to define a value which

— AUTOSAR CONFIDENTIAL —

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

and calibration system.

0..1 ref This association denotes the

rendered e.g. in documents or in a measurement

ImplementationDataType of a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly referring to a base type. Especially

• redefinition of an ImplementationDataType

SwPointerTargetProps), if it does not refer

• the data type of an array or record element within an ImplementationDataType, if it does not refer to a base type directly

• the data type of an SwServiceArg, if it does

CompuMethod 0..1 ref Computation method associated with the

dataConstr DataConstr 0..1 ref Data constraint for this data object.

compuMet hod

displayFor mat

implement ationDataT

invalidValu

swAddrMet

hod

152 of 155

e

ype

DisplayFormatS

Implementation DataType

ValueSpecificati

on

tring

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of

the referenced SwAddrMethod.

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

\* aggr Variables used for comparison in an MCD

0..1 aggr This specifies the properties of the axes in case of

a curve or map etc. This is mainly applicable to

**Tags:** xml.sequenceOffset=170; xml.type

be calculated from the value of another data

a host-variable for a bit variable. Only applicable

**Tags:** xml.sequenceOffset=220; xml.type

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0..1 aggr Describes how the value of the data object has to

object (by the MCD system).

0..1 attr Implementation policy for this data object.

**Tags:** xml.sequenceOffset=230

**Tags:** xml.sequenceOffset=200

0..1 aggr Contains a reference to a variable which serves as

0..1 attr Specifies the read or write access by MCD tools

0..1 aggr Description of the binary representation in case of

AlignmentType 0..1 attr The attribute describes the intended alignment of

a bit variable.

for this data object.

calibration parameters.

process.

Element=false

to bit objects.

Element=false

— AUTOSAR CONFIDENTIAL —

swAlignme

swBitRepr esentation

swCalibrati onAccess

swCalprm AxisSet

swCompari sonVariabl

swDataDe pendency

swHostVar iable

swImplPoli

153 of 155

cy

e

SwBitRepresent

SwCalibrationA ccessEnum

SwCalprmAxisS

SwVariableRefP

SwDataDepend

SwVariableRefP

SwImplPolicyEn

ation

et

roxy

ency

roxy

um

nt

requested quantization of data objects early on in

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present implicitly in the conversion

In the case of a development phase without a fixed conversion formula, a pre-specification can

The resolution is specified in the physical domain

method to be applied for interpolation. The keyword needs to be related to the interpolation

objects do not appear in the memory, their derivation is much more dependent on other

occur through swIntendedResolution.

according to the property "unit".

**Tags:** xml.sequenceOffset=240

routine which needs to be invoked.

objects and hence they shall have a

**Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

specify the real refresh timing.

**Tags:** xml.sequenceOffset=300

0..1 aggr This element specifies the frequency in which the

object involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by the MCD system.

So this attribute can be used in an early phase to express the desired refresh timing and later on to

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0..1 aggr Specifies that the containing data object is a pointer to another data object.

swDataDependency .

0..1 ref Record layout for this data object.

**Tags:** xml.sequenceOffset=250

Numerical 0..1 attr The purpose of this element is to describe the

formula).

Identifier 0..1 attr This is a keyword identifying the mathematical

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual

— AUTOSAR CONFIDENTIAL —

the design process.

swIntende dResolutio

swInterpol ationMetho

swPointerT argetProps

swRecordL ayout

swRefresh Timing

154 of 155

SwPointerTarge

SwRecordLayo

Multidimensiona

tProps

ut

lTime

d

n

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

0..1 ref The referenced ApplicationPrimitiveDataType

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

**Table A.57: SwDataDefProps**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

swTextPro

swValueBl ockSize

valueAxisD ataType

155 of 155

ApplicationPrimi tiveDataType

ps