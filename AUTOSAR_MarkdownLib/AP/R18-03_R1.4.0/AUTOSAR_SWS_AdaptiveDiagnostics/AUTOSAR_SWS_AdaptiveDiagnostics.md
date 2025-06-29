• Chapter 7.1. Software Cluster added • Chapter 7.2. Diagnostic Service

Management, common parts for all

• Chapter 7.3. Event Management, several additions and rework • Chapter 8. API specification,

• Introduction of SoftwareCluster in

• Additional UDS services like

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

services separated

complete rework

• General API rework • TP Plug-in interface

SecurityAccess

• Initial release

APIs

— AUTOSAR CONFIDENTIAL —

**Document Title** Specification of Diagnostics for

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 723

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 172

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

2 of 172

writing from the publisher.

[etary UDS TransportLayer](#page-21-1) . . . . . . . . . . . 22

[TransportLayer](#page-22-0) . . . . . . . . . . . . . . . . . . 23

[UDS TransportLayer](#page-24-0) . . . . . . . . . . . . . . . 25

[7.2.2.2.2 UDS message reception on a proprietary UDS](#page-22-0)

[7.2.2.2.3 UDS message transmission on a proprietary](#page-24-0)

[7.2.2.3 Dispatching of UDS Requests](#page-25-0) . . . . . . . . . . . . . 26 [7.2.3 Parallel Client Handling Variants](#page-26-0) . . . . . . . . . . . . . . . . 27 [7.2.3.1 Definition of a Diagnostic Protocol](#page-26-1) . . . . . . . . . . 27 [7.2.3.2 Identifying a Diagnostic Client](#page-27-0) . . . . . . . . . . . . . 28

[7.2.3.4 Pseudo Parallel Concept](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.2.3.5 Fully Parallel Concept](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.2.3.6 Protocol Prioritization and Cancellation](#page-31-0) . . . . . . . . 32 [7.2.3.7 Configurability of Protocol Priorities](#page-31-1) . . . . . . . . . . 32 [7.2.4 Request Validation/Verification](#page-32-0) . . . . . . . . . . . . . . . . . 33 [7.2.4.1 UDS request format checks](#page-33-0) . . . . . . . . . . . . . . 34 [7.2.4.2 Supported service checks](#page-33-1) . . . . . . . . . . . . . . . 34 [7.2.4.3 Session and Security Checks](#page-33-2) . . . . . . . . . . . . . 34

[7.2.3.3 Refusing incoming Diagnostic request and Cancella-](#page-28-0)

— AUTOSAR CONFIDENTIAL —

[7.2.2.2.4 Channel Notifications](#page-24-1) . . . . . . . . . . . . . . 25

[tion of Active Protocol](#page-28-0) . . . . . . . . . . . . . . . . . 29

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-7-3) 8

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-1) 11

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-13-1) 14

[7 Functional specification](#page-18-0) 19

[7.1 Software Cluster](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Diagnostic service management](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Overview](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 UDS Transport Layer](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2.1 DoIP](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2.2 Support of proprietary UDS Transport Layer](#page-21-0) . . . . . 22 [7.2.2.2.1 Initialization, Starting and Stopping of a propri-](#page-21-1)

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known Limitations](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 AUTOSAR Diagnostic Extract Template \(DEXT\)](#page-7-1) . . . . . . . . . . . . . 8 [1.2 Software Cluster](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 172

[Confirmation](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35

[7.2.7.5.1 Clearing user-defined fault memory](#page-43-0) . . . . . . 44

[7.2.7.6.1 SF 0x01 – reportNumberOfDTCByStatusMask](#page-44-1) 45 [7.2.7.6.2 SF 0x02 – reportDTCByStatusMask](#page-44-2) . . . . . . 45

[Number](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46

[Number](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46

[MaskRecord](#page-45-2) . . . . . . . . . . . . . . . . . . . 46

[tusMask](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47

[shotRecordByDTCNumber](#page-46-1) . . . . . . . . . . . 47

[DataRecordByDTCNumber](#page-46-2) . . . . . . . . . . 47

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[7.2.7.6 Service 0x19 – ReadDTCInformation](#page-44-0) . . . . . . . . . 45

[7.2.7.6.3 SF 0x04 – reportDTCSnapshotRecordByDTC-](#page-45-0)

[7.2.7.6.4 SF 0x06 – reportDTCExtDataRecordByDTC-](#page-45-1)

[7.2.7.6.5 SF 0x07 – reportNumberOfDTCBySeverity-](#page-45-2)

[7.2.7.6.7 SF 0x17 – reportUserDefMemoryDTCBySta-](#page-46-0)

[7.2.7.6.8 SF 0x18 – reportUserDefMemoryDTCSnap-](#page-46-1)

[7.2.7.6.9 SF 0x19 – reportUserDefMemoryDTCExt-](#page-46-2)

[7.2.7.7 Service 0x22 – ReadDataByIdentifier](#page-46-3) . . . . . . . . . 47 [7.2.7.8 Service 0x27 – SecurityAccess](#page-47-0) . . . . . . . . . . . . 48 [7.2.7.9 Service 0x28 – CommunicationControl](#page-49-0) . . . . . . . . 50 [7.2.7.10 Service 0x2E – WriteDataByIdentifier](#page-49-1) . . . . . . . . 50 [7.2.7.11 Service 0x31 – RoutineControl](#page-50-0) . . . . . . . . . . . . 51 [7.2.7.12 Service 0x34 – RequestDownload](#page-51-0) . . . . . . . . . . 52 [7.2.7.13 Service 0x35 – RequestUpload](#page-51-1) . . . . . . . . . . . . 52 [7.2.7.14 Service 0x36 – TransferData](#page-51-2) . . . . . . . . . . . . . 52 [7.2.7.15 Service 0x37 – RequestTransferExit](#page-52-0) . . . . . . . . . 53 [7.2.7.16 Service 0x3E – TesterPresent](#page-52-1) . . . . . . . . . . . . . 53 [7.2.7.17 Service 0x85 – ControlDTCSetting](#page-52-2) . . . . . . . . . . 53

[7.3 Event memory management](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.3.1 Diagnostic Events](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55

— AUTOSAR CONFIDENTIAL —

4 of 172

[7.2.7.6.6 SF 0x14 – reportDTCFaultDetectionCounter](#page-45-3) . 46

[7.2.4.4 Manufacturer and Supplier Permission Checks and](#page-34-0)

[7.2.4.5 Condition checks](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [7.2.5 Assemble positive or negative response](#page-36-0) . . . . . . . . . . . . 37 [7.2.5.1 Positive Response](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.2.5.2 Negative Response](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [7.2.5.3 Suppression of Response](#page-36-3) . . . . . . . . . . . . . . . 37 [7.2.5.4 No Processing and no Response](#page-37-0) . . . . . . . . . . . 38 [7.2.5.5 Sending busy Responses](#page-37-1) . . . . . . . . . . . . . . . 38 [7.2.6 Keep track of active non-default sessions](#page-37-2) . . . . . . . . . . . 38 [7.2.7 UDS service processing](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [7.2.7.1 Supported UDS Services](#page-38-1) . . . . . . . . . . . . . . . 39 [7.2.7.2 Common service processing items](#page-39-0) . . . . . . . . . . 40 [7.2.7.3 Service 0x10 – DiagnosticSessionControl](#page-40-0) . . . . . . 41 [7.2.7.4 Service 0x11 – ECUReset](#page-40-1) . . . . . . . . . . . . . . . 41 [7.2.7.5 Service 0x14 – ClearDiagnosticInformation](#page-41-0) . . . . . 42

[trolDTCSettings](#page-63-0) . . . . . . . . . . . . . . . . . 64

[7.3.1.1 Definition](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.3.1.2 Monitors](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.3.1.3 Reporting](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.3.1.4 Debouncing](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . 57

> [7.3.1.4.1 Counter-based debouncing](#page-57-0) . . . . . . . . . . . 58 [7.3.1.4.2 Time-based debouncing](#page-59-0) . . . . . . . . . . . . 60 [7.3.1.4.3 Debounce algorithm reset](#page-61-0) . . . . . . . . . . . 62 [7.3.1.4.4 Dependencies to enable conditions](#page-62-0) . . . . . . 63

> [7.3.4.1.1 Format](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [7.3.4.1.2 Groups](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . 68

> [7.3.4.5.1 Triggering for data storage](#page-69-2) . . . . . . . . . . . 70 [7.3.4.5.2 Storage of snapshot record data](#page-69-3) . . . . . . . . 70 [7.3.4.5.3 Storage of extended data](#page-70-0) . . . . . . . . . . . . 71

> [7.3.4.6.1 Locking of the DTC clearing process by an client](#page-71-1) 72 [7.3.4.6.2 Application permission to clear a DTC](#page-72-0) . . . . . 73 [7.3.4.6.3 DTC clearing triggered by application](#page-73-0) . . . . . 74

> > Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[7.3.4.2 Destination](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [7.3.4.3 EnableConditions](#page-68-1) . . . . . . . . . . . . . . . . . . . . 69 [7.3.4.4 StorageConditions](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [7.3.4.5 DTC related data](#page-69-1) . . . . . . . . . . . . . . . . . . . . 70

[7.3.4.6 Clearing DTCs](#page-71-0) . . . . . . . . . . . . . . . . . . . . . 72

[7.3.4.7 Aging](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[7.4 Required Configuration](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.5 Diagnostic Data Management](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . 76 [7.5.1 Internal and External Diagnostic Data Elements](#page-76-0) . . . . . . . 77 [7.5.2 Reading and Writing Diagnostic Data Identifier](#page-78-0) . . . . . . . . 79 [7.5.2.1 Supported Diagnostic Mappings](#page-78-1) . . . . . . . . . . . 79 [7.5.2.2 Reading Diagnostic Data Identifier](#page-79-0) . . . . . . . . . . 80 [7.5.2.3 Writing Diagnostic Data Identifier](#page-80-0) . . . . . . . . . . . 81

[8 API specification](#page-81-0) 82

— AUTOSAR CONFIDENTIAL —

5 of 172

[8.1 Type definitions](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.1.1 Diagnostic service management](#page-81-2) . . . . . . . . . . . . . . . . 82 [8.1.1.1 DiagnosticConversationStatusType](#page-81-3) . . . . . . . . . . 82 [8.1.1.2 ActivityStatusType](#page-81-4) . . . . . . . . . . . . . . . . . . . 82 [8.1.1.3 DiagnosticSessionType](#page-81-5) . . . . . . . . . . . . . . . . 82 [8.1.1.4 DiagnosticSecurityLevelType](#page-81-6) . . . . . . . . . . . . . 82

[7.3.1.4.5 Dependencies to UDS service 0x85 Con-](#page-63-0)

[7.3.2 DTC Status processing](#page-63-1) . . . . . . . . . . . . . . . . . . . . . 64 [7.3.2.1 Status processing](#page-63-2) . . . . . . . . . . . . . . . . . . . 64 [7.3.2.2 Status change notifications](#page-64-0) . . . . . . . . . . . . . . 65 [7.3.2.3 Indicators](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.3.3 Operation Cycles Management](#page-65-0) . . . . . . . . . . . . . . . . . 66 [7.3.4 Event memory](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.3.4.1 DTC Introduction](#page-66-1) . . . . . . . . . . . . . . . . . . . . 67

[8.1.1.5 DiagnosticConversationIdentifierType](#page-82-0) . . . . . . . . . 83 [8.1.1.6 UdsAddressType](#page-82-1) . . . . . . . . . . . . . . . . . . . . 83 [8.1.1.7 ByteVectorType](#page-82-2) . . . . . . . . . . . . . . . . . . . . . 83 [8.1.1.8 MetaInfoKeyType](#page-82-3) . . . . . . . . . . . . . . . . . . . . 83 [8.1.1.9 MetaInfoType](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [8.1.1.10 MetaInfoValueType](#page-83-1) . . . . . . . . . . . . . . . . . . . 84 [8.1.1.11 KeyCompareResultType](#page-84-0) . . . . . . . . . . . . . . . . 85 [8.1.1.12 ControlDtcStatusType](#page-84-1) . . . . . . . . . . . . . . . . . 85 [8.1.1.13 CommunicationControlStatusType](#page-84-2) . . . . . . . . . . 85 [8.1.1.14 ConfirmationStatusType](#page-84-3) . . . . . . . . . . . . . . . . 85 [8.1.1.15 StateType](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.1.1.16 SIDType](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.1.1.17 ClearFailedReasonType](#page-85-2) . . . . . . . . . . . . . . . . 86 [8.1.1.18 UDSResponseCodeType](#page-85-3) . . . . . . . . . . . . . . . 86 [8.1.2 Event memory management](#page-86-0) . . . . . . . . . . . . . . . . . . 87 [8.1.2.1 MonitorActionType](#page-86-1) . . . . . . . . . . . . . . . . . . . 87 [8.1.2.2 DebouncingStateType](#page-87-0) . . . . . . . . . . . . . . . . . 88 [8.1.2.3 DTCFormatType](#page-87-1) . . . . . . . . . . . . . . . . . . . . 88 [8.1.2.4 DTCGroupType](#page-87-2) . . . . . . . . . . . . . . . . . . . . . 88 [8.1.2.5 DTCStatusChangedType](#page-88-0) . . . . . . . . . . . . . . . 89 [8.1.2.6 DTCType](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.1.2.7 UdsStatusByteType](#page-88-2) . . . . . . . . . . . . . . . . . . 89 [8.1.2.8 EventStatusByteType](#page-89-0) . . . . . . . . . . . . . . . . . . 90 [8.1.2.9 FaultDetectionCounterType](#page-89-1) . . . . . . . . . . . . . . 90 [8.1.2.10 IndicatorStatusTyp](#page-89-2) . . . . . . . . . . . . . . . . . . . 90 [8.1.2.11 InitMonitorReasonType](#page-90-0) . . . . . . . . . . . . . . . . . 91 [8.1.2.12 OperationCycleStateType](#page-90-1) . . . . . . . . . . . . . . . 91 [8.1.2.13 SnapshotDataRecordType](#page-90-2) . . . . . . . . . . . . . . . 91 [8.1.2.14 SnapshotRecordUpdatedType](#page-90-3) . . . . . . . . . . . . . 91 [8.1.3 Diagnostic Over IP](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.1.3.1 GIDstatusType](#page-91-1) . . . . . . . . . . . . . . . . . . . . . 92 [8.1.3.2 GIDType](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . . . 92

[8.2 Service Interfaces](#page-91-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.2.1 Diagnostic service management](#page-91-4) . . . . . . . . . . . . . . . . 92 [8.2.1.1 DiagnosticServer](#page-91-5) . . . . . . . . . . . . . . . . . . . . 92 [8.2.1.2 DiagnosticConversation](#page-92-0) . . . . . . . . . . . . . . . . 93 [8.2.1.3 GenericUDSService](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [8.2.1.4 ServiceValidation](#page-96-0) . . . . . . . . . . . . . . . . . . . . 97 [8.2.1.5 DataIdentifier](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . 99 [8.2.1.6 RoutineService](#page-100-0) . . . . . . . . . . . . . . . . . . . . . 101 [8.2.1.7 SecurityAccess](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [8.2.2 Event memory management](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [8.2.2.1 DiagnosticMonitor](#page-105-1) . . . . . . . . . . . . . . . . . . . 106 [8.2.2.2 DiagnosticEvent](#page-106-0) . . . . . . . . . . . . . . . . . . . . 107 [8.2.2.3 DTCInformation](#page-108-0) . . . . . . . . . . . . . . . . . . . . . 109 [8.2.2.4 DiagnosticEventMemory](#page-109-0) . . . . . . . . . . . . . . . . 110

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

6 of 172

[C++ Interfaces](#page-116-3) . . . . . . . . . . . . . . . . . . 117

[8.3.1.1.2 Class UdsMessage](#page-117-0) . . . . . . . . . . . . . . . 118 [8.3.1.1.3 UdsMessage pointer definitions](#page-118-0) . . . . . . . . 119 [8.3.1.1.4 Class UdsTransportProtocolMgr](#page-119-0) . . . . . . . . 120 [8.3.1.1.5 Class UdsTransportProtocolHandler](#page-121-0) . . . . . . 122

[8.2.2.5 EnableCondition](#page-110-0) . . . . . . . . . . . . . . . . . . . . 111 [8.2.2.6 StorageCondition](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [8.2.2.7 OperationCycle](#page-112-0) . . . . . . . . . . . . . . . . . . . . . 113 [8.2.2.8 Indicator](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.2.2.9 DataElement](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . 115 [8.2.3 DoIP protocol](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.2.3.1 DoIPGroupIdentification](#page-115-1) . . . . . . . . . . . . . . . . 116 [8.2.3.2 DoIPPowerModeInformation](#page-115-2) . . . . . . . . . . . . . . 116

[8.3 C++ API Interfaces](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.1 UDS Transportlayer C++ Interfaces](#page-116-1) . . . . . . . . . . . . . . 117 [8.3.1.1 Provided C++ Interfaces](#page-116-2) . . . . . . . . . . . . . . . . 117 [8.3.1.1.1 Common Types for the UDS Transportlayer](#page-116-3)

[9 Sequence diagrams](#page-124-0) 125

[10 Configuration specification](#page-128-0) 129

[A Mentioned Class Tables](#page-128-1) 129

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

7 of 172

[9.1 Sequence Diagramms of UDS Transport Layer Interaction](#page-124-1) . . . . . . . 125 [9.1.1 Lifecycle](#page-124-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [9.1.2 UDS Request Processing](#page-125-0) . . . . . . . . . . . . . . . . . . . . 126 [9.1.3 UDS Response Transmission](#page-126-0) . . . . . . . . . . . . . . . . . . 127 [9.1.4 Channel Reestablishment](#page-127-0) . . . . . . . . . . . . . . . . . . . . 128

<span id="page-7-0"></span>**1 Introduction and functional overview**

<span id="page-7-1"></span>**1.1 AUTOSAR Diagnostic Extract Template (DEXT)**

AUTOSAR Adaptive Diagnostic Management (DM).

ment.

[DM](#page-7-4).

8 of 172

<span id="page-7-2"></span>**1.2 Software Cluster**

(e.g. DoIP on TCP/IP port 13400).

<span id="page-7-3"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[3,](#page-10-4) AUTOSAR glossary].

<span id="page-7-9"></span><span id="page-7-8"></span>AA AUTOSAR Adaptive Application AP AUTOSAR Adaptive Platform

<span id="page-7-7"></span>CP AUTOSAR Classic Platform

**Abbreviation / Acronym: Description:**

This specification describes the functionality, API and the configuration for the

The [DM](#page-7-4) is an [UDS](#page-8-0) diagnostic implementation according to ISO 14229-1[\[1\]](#page-9-2) for the Autosar Adaptive Platform. Unless stated otherwise in this document, the [DM](#page-7-4) implements the functionality as defined in the ISO 14229-1[\[1\]](#page-9-2). Derivations, limitation, OEM or supplier-specific behaviour according to ISO 14229-1[\[1\]](#page-9-2) are described in this docu-

The AUTOSAR Diagnostic Extract Template (DEXT) [\[2\]](#page-10-3) is the configuration input to the

The AUTOSAR adaptive platform is able to be extended with new software packages without re-flashing the entire ECU. The individual software packages are described by *SoftwareCluster*s. To support the current approaches of diagnostic management (like

DM is intended to support an own diagnostic server instance per installed *SoftwareCluster*. All diagnostic server instances share a single TransportLayer instance

The glossary below includes acronyms and abbreviations relevant to the [DM](#page-7-4) module

<span id="page-7-6"></span>Channel An abstraction of a network specific communication channel. In

<span id="page-7-10"></span>DEXT AUTOSAR Diagnostic Extract[\[2\]](#page-10-3), describing diagnostic configu-

— AUTOSAR CONFIDENTIAL —

<span id="page-7-4"></span>ration of an ECU DM AUTOSAR Adaptive Diagnostic Management

<span id="page-7-5"></span>DTC Diagnostic Trouble Code according to ISO 14229-1[\[1\]](#page-9-2)

Src-IP, Src-Port, Target-IP, Target-Port.

CAN networks a Channel can be identified via CAN identifier. In Ethernet networks a Channel might be defined by the quadruple

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

software updates), each *SoftwareCluster* have its own DiagnosticAddresses.

uniquely defines one ore more data elements (parameters) that

sponse to indicate the tester that a certain failure has occurred

can are used in diagnostics to read, write or control data.

<span id="page-8-7"></span>DID Data Identified according to ISO 14229-1[\[1\]](#page-9-2). This 16 bit value

MetaInfo Meta-Information in the form of a key-value map, which is given

<span id="page-8-13"></span>NRC Negative Response Code used by UDS in the diagnostic re-

<span id="page-8-11"></span>SID Service Identifier, identifying a diagnostic service according to

<span id="page-8-4"></span>Dcm Diagnostic Communication Manager (Module of the AUTOSAR

<span id="page-8-5"></span>DoIP Diagnostics over Internet Protocol (Communication protocol of

<span id="page-8-16"></span>Aging Unlearning/deleting of a no longer failed event/DTC after a de-

Associated ServiceInterface Describes the association of a [ServiceInterface](#page-163-0) to a [Diag-](#page-154-0)

<span id="page-8-17"></span>DCM/DEM exclusive Classifies an [internal](#page-9-3) [DiagnosticDataElement](#page-135-0) to be de-

<span id="page-8-1"></span>[Memory](#page-9-4), called DEM-exclusive. Diagnostic Protocol Diagnostic Protocol is an ISO-14229 term, describing the diag-

<span id="page-8-3"></span>and the diagnostic server. Diagnostic Server DM is intended to support an own Diagnostic Server instance

<span id="page-8-12"></span>DTC group Uniquely identifies a set of [DTCs](#page-7-5). A DTC group is mapped to

<span id="page-8-15"></span>and OEM/supplier-specific. Extended Data Records Contains statistical data for a DTC. Extended data records are

<span id="page-8-2"></span>Event Uniquely identifies a fault path of the system. An application mon-

— AUTOSAR CONFIDENTIAL —

port 13400).

• Active Diagnostic Request. • Elevated Session Level. • Elevated Security Access.

from DM to external service processors.

and the diagnostic request was not processed.

UDS, such as 0x14 ClearDiagnosticInformation

automotive electronics according to ISO-13400[\[4\]](#page-10-5))

fined number of operation cycles from event memory.

[ServiceDependency](#page-170-0), see section [7.5.2.1.](#page-78-1)

[nosticServiceSwMapping](#page-154-0) by means of a referenced [Swc-](#page-170-0)

fined exclusively in the context of [Diagnostic Protocol](#page-8-1), called DCM-exclusive, or exclusively in the context of [Event](#page-9-4)

nostic conversation between a distinguishable diagnostic client

per installed *SoftwareCluster*. All Diagnostic Server instances share a single TransportLayer instance (e.g. DoIP on TCP/IP

the range of valid DTCs. By providing a group of DTCs it is expressed that a certain operation is requested on all DTCs of that group. The DTC group definition is provided by ISO 14229-1[\[1\]](#page-9-2)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

assigned to DTCs and maintained and stored by the DM.

itors the system and reports events to the DM.

<span id="page-8-14"></span>FDC Fault Detection Counter according to 14229-1[\[1\]](#page-9-2)

<span id="page-8-8"></span>PowerMode Vehicle basic status information retrieval of DoIP

<span id="page-8-6"></span>VIN Vehicle Identification Number according to ISO-3779

Classic Platform)

<span id="page-8-9"></span>Active Protocol A [Diagnostic Protocol](#page-8-1) that has at least one of:

<span id="page-8-10"></span>SA Source Address of a UDS request

<span id="page-8-0"></span>UDS Unified Diagnostic Services

**Terms: Description:**

9 of 172

**Abbreviation / Acronym: Description:**

There can be multiple event memories, each keeping information independently from each other. Examples of the event memory is the UDS primary event memory or the up to 256 user-defined

group is identified by the DTC value 0xFFFFFF in 14229-1[\[1\]](#page-9-2) and contains by default all DTCs of a fault memory. It is present by

ternally inside DM or by an external adaptive applications, see

means processing is done by DM itself, Externally means an ex-

monitoring the correct functionality of a certain system part. The result of such a function check is reported to the DM in form of

tion, from a start point to a defined end point inside the application

related data. It is typically used by OEMs for after sales purposes,

tain point of time during fault detection. It is used to gain environ-

vant to deploy software on a machine. This includes the definition of applications, i.e. their executables, application manifests, communication and diagnostics. In the context of diagnostics a SoftwareCluster can be addressed individually by its own set of

with subfunctions 0x17, 0x18 and 0x19. It behaves as the primary event memory but contains data independent from the primary fault memory. It is used to store information that are relevant for different purposes such as warranty or development.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

default in the DM and requires no configuration.

<span id="page-9-4"></span>Event memory The DM stores information about events in the event memory.

<span id="page-9-8"></span>GroupOfAllDTCs Identifies a special DTC group that contains all DTCs. This DTC

<span id="page-9-3"></span>Internal, External Classifies if a [DiagnosticDataElement](#page-135-0) is either managed in-

<span id="page-9-7"></span>[7.5.1](#page-76-0) for the precise definition. Internally, Externally Definition of the support type of a SID by the DM. Internally

<span id="page-9-10"></span>ternal service processor is used. Monitor A monitor is a piece of software running within an application,

<span id="page-9-11"></span>Operation cycle An operation cycle is the execution of monitor within an applica-

<span id="page-9-12"></span>Primary event memory The primary event memory is used to store events and event

<span id="page-9-14"></span>Snapshot Record Set of measurement values stored in the fault memory at a cer-

<span id="page-9-6"></span>SoftwareCluster A SoftwareCluster groups all AUTOSAR artifacts which are rele-

<span id="page-9-5"></span>diagnostic addresses. UDS service A diagnostic service as defined in ISO 14229-1[\[1\]](#page-9-2).

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-13"></span><span id="page-9-9"></span>UDS status byte Status byte as defined in ISO 14229-1[\[1\]](#page-9-2), based on DTC level. User-defined event memory The user-defined event memory is used by the UDS service 0x19

<span id="page-9-2"></span>[1] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

— AUTOSAR CONFIDENTIAL —

containing information to repair the vehicle.

mental data information for occurred faults.

an diagnostic [event](#page-8-2).

run.

event memories.

**Terms: Description:**

<span id="page-9-0"></span>**3 Related documentation**

lease 2013-03) <http://www.iso.org>

10 of 172

<span id="page-10-3"></span>[2] Diagnostic Extract Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

AUTOSAR\_SWS\_General

<span id="page-10-9"></span>[8] Requirements on Diagnostic AUTOSAR\_SRS\_Diagnostic

<span id="page-10-10"></span>[9] Specification of Manifest

<span id="page-10-0"></span>**3.2 Related specification**

eral], which is also valid for [DM](#page-7-4).

<span id="page-10-2"></span>**4.1 Known Limitations**

11 of 172

quired specification for [DM](#page-7-4).

layer services

<http://www.iso.org>

<span id="page-10-4"></span>[3] Glossary

AUTOSAR\_TPS\_DiagnosticExtractTemplate

<span id="page-10-6"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-10-8"></span>[7] Specification of Log and Trace for Adaptive Platform

adaptive platform [\[5,](#page-10-6) RS General], which is valid for for the [DM](#page-7-4).

<span id="page-10-1"></span>**4 Constraints and assumptions**

functionality and will do so in future releases.

<span id="page-10-7"></span>[6] General Specification of Adaptive Platform

AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-5"></span>[4] Road vehicles – Diagnostic communication over Internet Protocol (DoIP)

<span id="page-10-11"></span>[10] Road vehicles – Diagnostics on Controller Area Networks (CAN) – Part2: Network

AUTOSAR provides a specification of the general requirements that are specific for the

AUTOSAR provides a General Specification on Basic Software modules [\[6,](#page-10-7) SWS Gen-

Thus, the specification SWS BSW General shall be considered as additional and re-

This chapter describes known limitation of the [DM](#page-7-4) in respect to general claimed goals of the module. The nature of constraints can be a general exclusion of a certain domain / functionality or it can be that the provided standard has not yet integrated this

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• OBD ISO 15031 and WWH OBD ISO 27145 is not supported by the [DM](#page-7-4).

• *Software Cluster*/*Diagnostic Server instances* are supported by [DM](#page-7-4) interfaces but

**–** 0x0004 Vehicle announcement message/vehicle identification response

are not specified in detail.

message

**–** 0x0007 Alive check request

**–** 0x0008 Alive check response

**–** 0x23 ReadMemoryByAddress

**–** 0x24 ReadScalingDataByIdentifier

**–** 0x2A ReadDataByPeriodicIdentifier

**–** 0x2C DynamicallyDefineDataIdentifier

**–** 0x2F InputOutputControlByIdentifier

**–** 0x38 RequestFileTransfer

**–** 0x86 ResponseOnEvent

**–** 0x87 LinkControl

**–** 0x11 ECUReset

SService:

12 of 172

**–** 0x3D WriteMemoryByAddress

**–** 0x83 AccessTimingParameter

**–** 0x84 SecuredDataTransmission

**–** 0x4001 DoIP entity status request

**–** 0x4002 DoIP entity status response

• *DoIP edge node* is not supported by the [DM](#page-7-4).

• The following *DoIP payload types* are not supported by the [DM](#page-7-4):

**–** 0x0002 Vehicle identification request message with EID

**–** 0x0003 Vehicle identification request message with VIN

**–** 0x4003 Diagnostic power mode information request

• The following [UDS services](#page-9-5) are not implemented by the [DM](#page-7-4):

**–** 0x8002 Diagnostic message positive acknowledgement

**–** 0x8003 Diagnostic message negative acknowledgement

• The following [UDS services](#page-9-5) are only supported with the interface GenericUD-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**–** 0x0001 Vehicle identification request message

• Sub-functions of [UDS services](#page-9-5) are implemented according to ISO 14229-1[\[1\]](#page-9-2). Unless this document is not saying otherwise, the [DM](#page-7-4) implements the behavior of

• The UDS mirror event memory is not supported by the [DM](#page-7-4). As a result of this, the

**–** 0x19 with subfunction 0x0F (reportMirrorMemoryDTCByStatusMask)

**–** 0x19 with subfunction 0x10 (reportMirrorMemoryDTCExtDataRecordBy-

**–** 0x19 with subfunction 0x11 (reportNumberOfMirrorMemoryDTCByStatus-

**–** 0x19 with subfunction 0x12 (reportNumberOfEmissionsOBDDTCByStatus-

• The OBD/WWH OBD is not supported by the [DM](#page-7-4). As a result of this, the [DM](#page-7-4) does

**–** 0x19 with subfunction 0x05 (reportDTCStoredDataByRecordNumber)

**–** 0x19 with subfunction 0x13 (reportEmissionsOBDDTCByStatusMask)

**–** 0x19 with subfunction 0x55 (reportWWHOBDDTCWithPermanentStatus)

**–** 0x19 with subfunction 0x42 (reportWWHOBDDTCByMaskRecord)

• Event Memory: Variant handling at runtime for events/DTCs is not supported.

• Event Memory: Event displacement is not supported. The [DM](#page-7-4) stores for each

• Event Memory: Interface to read the number of event memory entries is not

• Event Memory: Internal configuration parameters and [DM](#page-7-4) values as extended

<span id="page-12-0"></span>**[SWS\_DM\_00001] SRS Diagnostics** d These items are currently not implemented. c*[\(SRS\\_Diag\\_04059,](#page-13-2) [SRS\\_Diag\\_04064,](#page-13-3) [SRS\\_Diag\\_04171,](#page-15-0) [SRS\\_Diag\\_04195,](#page-16-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• Event Memory: User controlled warning indicator bit is not supported.

• Security Access: "Delay on boot" mechanism is not supported.

• Event Memory: Details for combined events are not specified.

*[SRS\\_Diag\\_04200,](#page-17-0) [SRS\\_Diag\\_04202,](#page-17-1) [SRS\\_Diag\\_04218\)](#page-18-2)*

**–** 0x28 CommunicationControl

a [UDS service](#page-9-5) according to ISO 14229-1[\[1\]](#page-9-2).

[DM](#page-7-4) does not support the [UDS service](#page-9-5).

DTCNumber)

not support the [UDS service](#page-9-5).

Mask)

Mask)

DTC related data.

data are not supported.

supported.

13 of 172

<span id="page-13-0"></span>**5 Dependencies to other modules**

**Requirement Description Satisfied by**

sending a negative response

transmit diagnostic responses to

services for reading/writing data in an ECU in an extended and manufacturer specific diagnostic

for storage of the events, status information and environmental

information according to ISO

— AUTOSAR CONFIDENTIAL —

ara::per (Persistency) to store non-volatile data.

<span id="page-13-5"></span>**[SRS\_Diag\_04005]** Manage Security Access level handling

<span id="page-13-8"></span>**[SRS\_Diag\_04016]** Support "Busy handling" by

0x78

<span id="page-13-10"></span>**[SRS\_Diag\_04033]** Support the upload/download

session

parameters

<span id="page-13-3"></span>**[SRS\_Diag\_04064]** Provide configurable buffer sizes

data

<span id="page-13-9"></span>**[SRS\_Diag\_04067]** Provide the diagnostic status

14 of 172

14229-1

the application

diagnostic tool requests

<span id="page-13-6"></span>**[SRS\_Diag\_04019]** Provide confirmation after

<span id="page-13-7"></span>**[SRS\_Diag\_04020]** Suppress responses to

<span id="page-13-2"></span>**[SRS\_Diag\_04059]** Configuration of timing

<span id="page-13-1"></span>**6 Requirements Tracing**

[DM](#page-7-4) is a service and therefore uses ara::com to communicate with applications. The [DM](#page-7-4) uses ara::log ([\[7\]](#page-10-8), Log and Trace) for logging and tracing purposes. [DM](#page-7-4) may use

The following tables reference the requirements specified in [\[8\]](#page-10-9) and links to the fulfilling requirements by this document. Please note that the column "Satisfied by" being empty for a specific requirement means that the requirement is not fulfilled by this document.

<span id="page-13-4"></span>**[SRS\_Diag\_04006]** Manage session handling [\[SWS\\_DM\\_00046\]](#page-26-3) [\[SWS\\_DM\\_00380\]](#page-37-3)

AUTOSAR AP Release 18-03

[\[SWS\\_DM\\_00047\]](#page-26-2) [\[SWS\\_DM\\_00236\]](#page-47-1)

[\[SWS\\_DM\\_00381\]](#page-37-4) [\[SWS\\_DM\\_00382\]](#page-37-5) [\[SWS\\_DM\\_00383\]](#page-37-6) [\[SWS\\_DM\\_00410\]](#page-39-2)

[\[SWS\\_DM\\_00368\]](#page-37-7) [\[SWS\\_DM\\_00369\]](#page-37-8)

[\[SWS\\_DM\\_00268\]](#page-40-2) [\[SWS\\_DM\\_00341\]](#page-35-1)

[\[SWS\\_DM\\_00365\]](#page-36-4) [\[SWS\\_DM\\_00366\]](#page-36-5)

[\[SWS\\_DM\\_00128\]](#page-51-3) [\[SWS\\_DM\\_00136\]](#page-51-4) [\[SWS\\_DM\\_00138\]](#page-51-5) [\[SWS\\_DM\\_00139\]](#page-51-6) [\[SWS\\_DM\\_00142\]](#page-52-3) [\[SWS\\_DM\\_00143\]](#page-52-4)

[\[SWS\\_DM\\_00061\]](#page-44-3) [\[SWS\\_DM\\_00062\]](#page-44-4) [\[SWS\\_DM\\_00063\]](#page-45-4) [\[SWS\\_DM\\_00217\]](#page-64-2) [\[SWS\\_DM\\_00218\]](#page-64-3) [\[SWS\\_DM\\_00244\]](#page-44-5) [\[SWS\\_DM\\_00245\]](#page-44-6) [\[SWS\\_DM\\_00246\]](#page-45-5) [\[SWS\\_DM\\_00370\]](#page-45-6) [\[SWS\\_DM\\_00371\]](#page-45-7) [\[SWS\\_DM\\_00372\]](#page-46-4) [\[SWS\\_DM\\_00373\]](#page-46-5)

[\[SWS\\_DM\\_00411\]](#page-39-1)

[\[SWS\\_DM\\_00001\]](#page-12-0)

[\[SWS\\_DM\\_00001\]](#page-12-0)

[\[SWS\\_DM\\_00374\]](#page-46-6)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Requirement Description Satisfied by**

diagnostic configuration in

DTCSettingControlOption Record as part of UDS service ControlDTCSetting shall be limited to GroupOfDTC

diagnostic services according to the assigned diagnostic session

AndLengthFormatIdentifier

counter value non-volatile to over a power-down cycle

and trigger options for DTCSnapshotRecords and DTCExtendedDataRecords

<span id="page-14-9"></span>**[SRS\_Diag\_04133]** Aging for event memory entries [\[SWS\\_DM\\_00237\]](#page-74-1) [\[SWS\\_DM\\_00238\]](#page-74-2)

— AUTOSAR CONFIDENTIAL —

<span id="page-14-5"></span>**[SRS\_Diag\_04068]** Event specific debounce

<span id="page-14-3"></span>**[SRS\_Diag\_04097]** Decentralized and modular

<span id="page-14-4"></span>**[SRS\_Diag\_04115]** The optional parameter

<span id="page-14-0"></span>**[SRS\_Diag\_04119]** Handle the execution of

<span id="page-14-1"></span>**[SRS\_Diag\_04120]** Support a predefined Address

<span id="page-14-7"></span>**[SRS\_Diag\_04125]** Event debounce counter shall be configurable

<span id="page-14-8"></span>**[SRS\_Diag\_04127]** Configurable record numbers

15 of 172

<span id="page-14-6"></span>**[SRS\_Diag\_04124]** Store the current debounce

<span id="page-14-2"></span>**[SRS\_Diag\_04117]** Configurable behavior for DTC deletion

applications

algorithms

AUTOSAR AP Release 18-03

[\[SWS\\_DM\\_00013\]](#page-56-2) [\[SWS\\_DM\\_00014\]](#page-57-1) [\[SWS\\_DM\\_00015\]](#page-59-1) [\[SWS\\_DM\\_00026\]](#page-62-1) [\[SWS\\_DM\\_00030\]](#page-60-0) [\[SWS\\_DM\\_00031\]](#page-60-1) [\[SWS\\_DM\\_00032\]](#page-60-2) [\[SWS\\_DM\\_00033\]](#page-60-3) [\[SWS\\_DM\\_00034\]](#page-60-4) [\[SWS\\_DM\\_00035\]](#page-60-5) [\[SWS\\_DM\\_00036\]](#page-60-6) [\[SWS\\_DM\\_00037\]](#page-62-2) [\[SWS\\_DM\\_00038\]](#page-61-1) [\[SWS\\_DM\\_00039\]](#page-62-3) [\[SWS\\_DM\\_00040\]](#page-61-2) [\[SWS\\_DM\\_00085\]](#page-60-7) [\[SWS\\_DM\\_00086\]](#page-62-4) [\[SWS\\_DM\\_00089\]](#page-56-3)

[\[SWS\\_DM\\_00393\]](#page-77-0) [\[SWS\\_DM\\_00397\]](#page-77-1) [\[SWS\\_DM\\_00401\]](#page-79-1) [\[SWS\\_DM\\_00402\]](#page-79-2) [\[SWS\\_DM\\_00403\]](#page-79-3) [\[SWS\\_DM\\_00404\]](#page-79-4) [\[SWS\\_DM\\_00405\]](#page-80-1) [\[SWS\\_DM\\_00406\]](#page-80-2) [\[SWS\\_DM\\_00407\]](#page-80-3) [\[SWS\\_DM\\_00408\]](#page-47-2)

[\[SWS\\_DM\\_00065\]](#page-67-2) [\[SWS\\_DM\\_00091\]](#page-41-1) [\[SWS\\_DM\\_00092\]](#page-41-2) [\[SWS\\_DM\\_00116\]](#page-71-2) [\[SWS\\_DM\\_00117\]](#page-71-3) [\[SWS\\_DM\\_00118\]](#page-72-1) [\[SWS\\_DM\\_00119\]](#page-72-2) [\[SWS\\_DM\\_00120\]](#page-72-3) [\[SWS\\_DM\\_00121\]](#page-73-1) [\[SWS\\_DM\\_00122\]](#page-42-0) [\[SWS\\_DM\\_00123\]](#page-72-4) [\[SWS\\_DM\\_00124\]](#page-72-5) [\[SWS\\_DM\\_00125\]](#page-72-6) [\[SWS\\_DM\\_00144\]](#page-71-4) [\[SWS\\_DM\\_00145\]](#page-71-5) [\[SWS\\_DM\\_00146\]](#page-71-6) [\[SWS\\_DM\\_00147\]](#page-71-7) [\[SWS\\_DM\\_00159\]](#page-42-1)

[\[SWS\\_DM\\_00418\]](#page-50-1)

[\[SWS\\_DM\\_00231\]](#page-52-5)

[\[SWS\\_DM\\_00160\]](#page-42-2)

[\[SWS\\_DM\\_00046\]](#page-26-3)

[\[SWS\\_DM\\_00029\]](#page-58-3)

[\[SWS\\_DM\\_CONSTR\\_00082\]](#page-68-2)

[\[SWS\\_DM\\_00129\]](#page-39-3) [\[SWS\\_DM\\_00130\]](#page-39-4)

[\[SWS\\_DM\\_00018\]](#page-57-2) [\[SWS\\_DM\\_00028\]](#page-59-2)

[\[SWS\\_DM\\_00017\]](#page-57-3) [\[SWS\\_DM\\_00019\]](#page-57-4) [\[SWS\\_DM\\_00020\]](#page-57-5) [\[SWS\\_DM\\_00021\]](#page-58-0) [\[SWS\\_DM\\_00022\]](#page-58-1) [\[SWS\\_DM\\_00023\]](#page-58-2) [\[SWS\\_DM\\_00024\]](#page-57-6) [\[SWS\\_DM\\_00025\]](#page-57-7)

[\[SWS\\_DM\\_00153\]](#page-70-1) [\[SWS\\_DM\\_00156\]](#page-70-2)

[\[SWS\\_DM\\_00239\]](#page-74-3) [\[SWS\\_DM\\_00240\]](#page-74-4) [\[SWS\\_DM\\_00241\]](#page-74-5) [\[SWS\\_DM\\_00242\]](#page-74-6)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_CONSTR\\_00394\]](#page-77-2) [\[SWS\\_DM\\_CONSTR\\_00395\]](#page-77-3) [\[SWS\\_DM\\_CONSTR\\_00396\]](#page-77-4)

[\[SWS\\_DM\\_00243\]](#page-74-7)

[\[SWS\\_DM\\_00273\]](#page-70-3)

[\[SWS\\_DM\\_00215\]](#page-63-5)

[\[SWS\\_DM\\_00378\]](#page-63-7)

[\[SWS\\_DM\\_00185\]](#page-32-3)

[\[SWS\\_DM\\_00197\]](#page-49-2)

[\[SWS\\_DM\\_00001\]](#page-12-0)

[\[SWS\\_DM\\_00341\]](#page-35-1)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Requirement Description Satisfied by**

SinceLastClear"

data changes

"confirmedDTC" and "testFailed

applications about diagnostic

memory defined by ISO 14229-1

parallel with assigned priorities

preemption/abortion

<span id="page-15-8"></span>**[SRS\_Diag\_04151]** Event status handling [\[SWS\\_DM\\_00213\]](#page-63-3) [\[SWS\\_DM\\_00214\]](#page-63-4)

<span id="page-15-7"></span>**[SRS\_Diag\_04159]** Control of DTC storage [\[SWS\\_DM\\_00088\]](#page-63-6) [\[SWS\\_DM\\_00229\]](#page-52-6)

<span id="page-15-11"></span>**[SRS\_Diag\_04140]** Aging for UDS status bits

<span id="page-15-9"></span>**[SRS\_Diag\_04150]** Support the primary fault

<span id="page-15-10"></span>**[SRS\_Diag\_04148]** Provide capabilities to inform

<span id="page-15-5"></span>**[SRS\_Diag\_04157]** Reporting of DTCs and related data

<span id="page-15-2"></span>**[SRS\_Diag\_04166]** Several tester conversations in

<span id="page-15-1"></span>**[SRS\_Diag\_04168]** Adding of user-defined transport layers

<span id="page-15-6"></span>**[SRS\_Diag\_04169]** Provide an interface for external

<span id="page-15-0"></span>**[SRS\_Diag\_04171]** Synchronous and asynchronous

processors

the final response

<span id="page-15-4"></span>**[SRS\_Diag\_04172]** Inform external service

16 of 172

UDS service processors.

interaction with external service

processors about outcome of

— AUTOSAR CONFIDENTIAL —

<span id="page-15-3"></span>**[SRS\_Diag\_04167]** Conversation

AUTOSAR AP Release 18-03

[\[SWS\\_DM\\_00056\]](#page-66-2) [\[SWS\\_DM\\_00083\]](#page-68-3)

[\[SWS\\_DM\\_00061\]](#page-44-3) [\[SWS\\_DM\\_00062\]](#page-44-4) [\[SWS\\_DM\\_00063\]](#page-45-4) [\[SWS\\_DM\\_00217\]](#page-64-2) [\[SWS\\_DM\\_00218\]](#page-64-3) [\[SWS\\_DM\\_00244\]](#page-44-5) [\[SWS\\_DM\\_00245\]](#page-44-6) [\[SWS\\_DM\\_00246\]](#page-45-5) [\[SWS\\_DM\\_00247\]](#page-45-8) [\[SWS\\_DM\\_00370\]](#page-45-6) [\[SWS\\_DM\\_00371\]](#page-45-7) [\[SWS\\_DM\\_00372\]](#page-46-4) [\[SWS\\_DM\\_00373\]](#page-46-5) [\[SWS\\_DM\\_00374\]](#page-46-6)

[\[SWS\\_DM\\_00232\]](#page-52-7) [\[SWS\\_DM\\_00233\]](#page-53-0)

[\[SWS\\_DM\\_00011\]](#page-26-4) [\[SWS\\_DM\\_00016\]](#page-26-5) [\[SWS\\_DM\\_00051\]](#page-31-2) [\[SWS\\_DM\\_00052\]](#page-31-3) [\[SWS\\_DM\\_00180\]](#page-31-4) [\[SWS\\_DM\\_00182\]](#page-31-5) [\[SWS\\_DM\\_00183\]](#page-32-1) [\[SWS\\_DM\\_00184\]](#page-32-2)

[\[SWS\\_DM\\_00042\]](#page-29-1) [\[SWS\\_DM\\_00049\]](#page-28-1) [\[SWS\\_DM\\_00051\]](#page-31-2) [\[SWS\\_DM\\_00052\]](#page-31-3) [\[SWS\\_DM\\_00185\]](#page-32-3) [\[SWS\\_DM\\_00277\]](#page-28-2) [\[SWS\\_DM\\_00278\]](#page-28-3) [\[SWS\\_DM\\_00279\]](#page-28-4) [\[SWS\\_DM\\_00280\]](#page-28-5) [\[SWS\\_DM\\_00281\]](#page-28-6) [\[SWS\\_DM\\_00282\]](#page-29-2) [\[SWS\\_DM\\_00290\]](#page-28-7)

[\[SWS\\_DM\\_00329\]](#page-21-2) [\[SWS\\_DM\\_00330\]](#page-21-3) [\[SWS\\_DM\\_00331\]](#page-22-1) [\[SWS\\_DM\\_00332\]](#page-22-2) [\[SWS\\_DM\\_00333\]](#page-22-3) [\[SWS\\_DM\\_00340\]](#page-22-4) [\[SWS\\_DM\\_00342\]](#page-22-5) [\[SWS\\_DM\\_00345\]](#page-23-0) [\[SWS\\_DM\\_00346\]](#page-24-2) [\[SWS\\_DM\\_00347\]](#page-22-6) [\[SWS\\_DM\\_00348\]](#page-24-3) [\[SWS\\_DM\\_00349\]](#page-24-4) [\[SWS\\_DM\\_00350\]](#page-24-5) [\[SWS\\_DM\\_00351\]](#page-24-6) [\[SWS\\_DM\\_00356\]](#page-25-1) [\[SWS\\_DM\\_00357\]](#page-25-2) [\[SWS\\_DM\\_00358\]](#page-25-3) [\[SWS\\_DM\\_00359\]](#page-25-4) [\[SWS\\_DM\\_00385\]](#page-22-7) [\[SWS\\_DM\\_00386\]](#page-23-1) [\[SWS\\_DM\\_00387\]](#page-23-2) [\[SWS\\_DM\\_00388\]](#page-23-3) [\[SWS\\_DM\\_00389\]](#page-24-7) [\[SWS\\_DM\\_00392\]](#page-23-4)

[\[SWS\\_DM\\_CONSTR\\_00084\]](#page-68-4)

[\[SWS\\_DM\\_00216\]](#page-63-8)

[\[SWS\\_DM\\_00374\]](#page-46-6)

[\[SWS\\_DM\\_00071\]](#page-55-6)

[\[SWS\\_DM\\_00267\]](#page-74-9)

[\[SWS\\_DM\\_00001\]](#page-12-0)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_CONSTR\\_00168\]](#page-75-2)

**Requirement Description Satisfied by**

according to ISO 14229-1

related to diagnostic fault memory of ISO 14229-1

<span id="page-16-6"></span>**[SRS\_Diag\_04178]** Support operation cycles

<span id="page-16-2"></span>**[SRS\_Diag\_04180]** Process all UDS Services

<span id="page-16-3"></span>**[SRS\_Diag\_04179]** Provide interfaces for monitoring application.

internally

<span id="page-16-8"></span>**[SRS\_Diag\_04183]** Notify interested parties about

<span id="page-16-4"></span>**[SRS\_Diag\_04185]** Notify applications about the

<span id="page-16-5"></span>**[SRS\_Diag\_04186]** Notify applications about the

cycle

Records

<span id="page-16-10"></span>**[SRS\_Diag\_04190]** Usage of internal data elements

<span id="page-16-11"></span>**[SRS\_Diag\_04194]** ClearDTC shall be accessible for applications

<span id="page-16-0"></span>**[SRS\_Diag\_04195]** Chronological reporting order of

ISO 14229-2

<span id="page-16-1"></span>**[SRS\_Diag\_04196]** UDS Service handling for all

17 of 172

<span id="page-16-7"></span>**[SRS\_Diag\_04192]** Provide the ability to handle

<span id="page-16-9"></span>**[SRS\_Diag\_04189]** Support a fine grained

event status changes

clearing of an event

start or restart of an operation

configuration for Snapshot Records and ExtendedData

in SnapshotRecords and ExtendedDataRecords

the DTCs located in the configured event memory

diagnostic services defined in

— AUTOSAR CONFIDENTIAL —

event specific enable conditions

AUTOSAR AP Release 18-03

[\[SWS\\_DM\\_00002\]](#page-65-1) [\[SWS\\_DM\\_00003\]](#page-65-2) [\[SWS\\_DM\\_00004\]](#page-65-3) [\[SWS\\_DM\\_00167\]](#page-56-4) [\[SWS\\_DM\\_00169\]](#page-66-3) [\[SWS\\_DM\\_00192\]](#page-66-4)

[\[SWS\\_DM\\_00007\]](#page-54-3) [\[SWS\\_DM\\_00008\]](#page-54-4) [\[SWS\\_DM\\_00166\]](#page-56-5) [\[SWS\\_DM\\_00168\]](#page-56-6)

[\[SWS\\_DM\\_00062\]](#page-44-4) [\[SWS\\_DM\\_00090\]](#page-41-3) [\[SWS\\_DM\\_00091\]](#page-41-1) [\[SWS\\_DM\\_00092\]](#page-41-2) [\[SWS\\_DM\\_00104\]](#page-38-2) [\[SWS\\_DM\\_00115\]](#page-41-4) [\[SWS\\_DM\\_00161\]](#page-42-3) [\[SWS\\_DM\\_00162\]](#page-42-4) [\[SWS\\_DM\\_00163\]](#page-42-5) [\[SWS\\_DM\\_00164\]](#page-42-6) [\[SWS\\_DM\\_00165\]](#page-54-5) [\[SWS\\_DM\\_00217\]](#page-64-2) [\[SWS\\_DM\\_00218\]](#page-64-3) [\[SWS\\_DM\\_00229\]](#page-52-6) [\[SWS\\_DM\\_00232\]](#page-52-7) [\[SWS\\_DM\\_00233\]](#page-53-0) [\[SWS\\_DM\\_00244\]](#page-44-5) [\[SWS\\_DM\\_00245\]](#page-44-6) [\[SWS\\_DM\\_00246\]](#page-45-5) [\[SWS\\_DM\\_00247\]](#page-45-8) [\[SWS\\_DM\\_00370\]](#page-45-6) [\[SWS\\_DM\\_00371\]](#page-45-7) [\[SWS\\_DM\\_00372\]](#page-46-4) [\[SWS\\_DM\\_00373\]](#page-46-5)

[\[SWS\\_DM\\_00219\]](#page-64-4) [\[SWS\\_DM\\_00220\]](#page-64-5)

[\[SWS\\_DM\\_00066\]](#page-55-1) [\[SWS\\_DM\\_00067\]](#page-55-2)

[\[SWS\\_DM\\_00066\]](#page-55-1) [\[SWS\\_DM\\_00068\]](#page-55-3) [\[SWS\\_DM\\_00069\]](#page-55-4) [\[SWS\\_DM\\_00070\]](#page-55-5)

[\[SWS\\_DM\\_00151\]](#page-69-4) [\[SWS\\_DM\\_00155\]](#page-70-4)

[\[SWS\\_DM\\_00152\]](#page-70-5) [\[SWS\\_DM\\_00154\]](#page-70-6)

[\[SWS\\_DM\\_00074\]](#page-68-5) [\[SWS\\_DM\\_00087\]](#page-62-5) [\[SWS\\_DM\\_00377\]](#page-62-6) [\[SWS\\_DM\\_00379\]](#page-69-5)

[\[SWS\\_DM\\_00260\]](#page-73-2) [\[SWS\\_DM\\_00261\]](#page-73-3) [\[SWS\\_DM\\_00262\]](#page-73-4) [\[SWS\\_DM\\_00263\]](#page-73-5) [\[SWS\\_DM\\_00265\]](#page-73-6) [\[SWS\\_DM\\_00266\]](#page-74-8)

[\[SWS\\_DM\\_00090\]](#page-41-3) [\[SWS\\_DM\\_00096\]](#page-32-4) [\[SWS\\_DM\\_00097\]](#page-33-3) [\[SWS\\_DM\\_00104\]](#page-38-2) [\[SWS\\_DM\\_00113\]](#page-41-5) [\[SWS\\_DM\\_00114\]](#page-41-6) [\[SWS\\_DM\\_00126\]](#page-52-8) [\[SWS\\_DM\\_00127\]](#page-38-3) [\[SWS\\_DM\\_00128\]](#page-51-3) [\[SWS\\_DM\\_00131\]](#page-51-7) [\[SWS\\_DM\\_00134\]](#page-51-8) [\[SWS\\_DM\\_00137\]](#page-51-9) [\[SWS\\_DM\\_00140\]](#page-49-3) [\[SWS\\_DM\\_00141\]](#page-52-9) [\[SWS\\_DM\\_00161\]](#page-42-3) [\[SWS\\_DM\\_00162\]](#page-42-4) [\[SWS\\_DM\\_00170\]](#page-46-7) [\[SWS\\_DM\\_00177\]](#page-47-3) [\[SWS\\_DM\\_00186\]](#page-49-4) [\[SWS\\_DM\\_00198\]](#page-49-5) [\[SWS\\_DM\\_00199\]](#page-49-6) [\[SWS\\_DM\\_00201\]](#page-50-2) [\[SWS\\_DM\\_00210\]](#page-50-3) [\[SWS\\_DM\\_00211\]](#page-50-4)

**Requirement Description Satisfied by**

related to session and security management of ISO 14229

service execution mechanism at runtime to decide if a UDS request shall be processed or

<span id="page-17-0"></span>**[SRS\_Diag\_04200]** Support event combination [\[SWS\\_DM\\_00001\]](#page-12-0)

the error logging module/system

assign specific events to a customer specific DTC

supported UDS Services

each warning indicator.

diagnostic session and

and environmental data

diagnostic security level changes on each tester connection.

<span id="page-17-12"></span>**[SRS\_Diag\_04205]** Support of SnapshotRecords [\[SWS\\_DM\\_00151\]](#page-69-4) [\[SWS\\_DM\\_00152\]](#page-70-5)

<span id="page-17-3"></span>**[SRS\_Diag\_04210]** Fully parallel client interaction [\[SWS\\_DM\\_00011\]](#page-26-4) [\[SWS\\_DM\\_00048\]](#page-30-3)

— AUTOSAR CONFIDENTIAL —

<span id="page-17-8"></span>**[SRS\_Diag\_04197]** Clearing the user defined fault memory

internally

<span id="page-17-5"></span>**[SRS\_Diag\_04199]** Provide a configurable UDS

not

<span id="page-17-10"></span>**[SRS\_Diag\_04201]** Support a configuration to

<span id="page-17-4"></span>**[SRS\_Diag\_04203]** Common checks on all

<span id="page-17-1"></span>**[SRS\_Diag\_04202]** Report DTCs getting active to

Requests

<span id="page-17-9"></span>**[SRS\_Diag\_04204]** Provide the current status of

<span id="page-17-13"></span>**[SRS\_Diag\_04206]** Support of ExtendedData Records

<span id="page-17-7"></span>**[SRS\_Diag\_04208]** Inform the application about

<span id="page-17-2"></span>**[SRS\_Diag\_04209]** Pseudo parallel client interaction

<span id="page-17-11"></span>**[SRS\_Diag\_04211]** Persistent storage of DTC status

18 of 172

according to ISO

<span id="page-17-6"></span>**[SRS\_Diag\_04198]** Process all UDS Services

AUTOSAR AP Release 18-03

[\[SWS\\_DM\\_00212\]](#page-51-10) [\[SWS\\_DM\\_00227\]](#page-40-3) [\[SWS\\_DM\\_00234\]](#page-40-4) [\[SWS\\_DM\\_00235\]](#page-40-5) [\[SWS\\_DM\\_00236\]](#page-47-1) [\[SWS\\_DM\\_00269\]](#page-41-7) [\[SWS\\_DM\\_00274\]](#page-26-6) [\[SWS\\_DM\\_00360\]](#page-40-6) [\[SWS\\_DM\\_00361\]](#page-41-8) [\[SWS\\_DM\\_00363\]](#page-48-0) [\[SWS\\_DM\\_00364\]](#page-36-6) [\[SWS\\_DM\\_00367\]](#page-37-9) [\[SWS\\_DM\\_00376\]](#page-36-7) [\[SWS\\_DM\\_00419\]](#page-50-5)

[\[SWS\\_DM\\_00193\]](#page-43-1) [\[SWS\\_DM\\_00194\]](#page-43-2) [\[SWS\\_DM\\_00195\]](#page-43-3) [\[SWS\\_DM\\_00208\]](#page-43-4)

[\[SWS\\_DM\\_00104\]](#page-38-2) [\[SWS\\_DM\\_00226\]](#page-40-7)

[\[SWS\\_DM\\_00105\]](#page-34-1) [\[SWS\\_DM\\_00106\]](#page-34-2) [\[SWS\\_DM\\_00107\]](#page-34-3) [\[SWS\\_DM\\_00108\]](#page-34-4) [\[SWS\\_DM\\_00111\]](#page-35-2) [\[SWS\\_DM\\_00112\]](#page-35-3) [\[SWS\\_DM\\_00286\]](#page-35-4) [\[SWS\\_DM\\_00287\]](#page-35-5) [\[SWS\\_DM\\_00288\]](#page-35-6) [\[SWS\\_DM\\_00289\]](#page-36-8)

[\[SWS\\_DM\\_00096\]](#page-32-4) [\[SWS\\_DM\\_00098\]](#page-33-4) [\[SWS\\_DM\\_00099\]](#page-33-5) [\[SWS\\_DM\\_00100\]](#page-33-6) [\[SWS\\_DM\\_00101\]](#page-33-7) [\[SWS\\_DM\\_00102\]](#page-34-5) [\[SWS\\_DM\\_00103\]](#page-34-6) [\[SWS\\_DM\\_00202\]](#page-50-6) [\[SWS\\_DM\\_00203\]](#page-50-7) [\[SWS\\_DM\\_00230\]](#page-52-10) [\[SWS\\_DM\\_00231\]](#page-52-5) [\[SWS\\_DM\\_00249\]](#page-47-4) [\[SWS\\_DM\\_00252\]](#page-49-7) [\[SWS\\_DM\\_00362\]](#page-48-1) [\[SWS\\_DM\\_00409\]](#page-47-5) [\[SWS\\_DM\\_00412\]](#page-46-8) [\[SWS\\_DM\\_00413\]](#page-47-6) [\[SWS\\_DM\\_00414\]](#page-47-7) [\[SWS\\_DM\\_00415\]](#page-49-8) [\[SWS\\_DM\\_00416\]](#page-49-9)

[\[SWS\\_DM\\_00221\]](#page-64-6) [\[SWS\\_DM\\_00222\]](#page-64-7) [\[SWS\\_DM\\_00223\]](#page-65-4) [\[SWS\\_DM\\_00224\]](#page-65-5)

[\[SWS\\_DM\\_00154\]](#page-70-6) [\[SWS\\_DM\\_00155\]](#page-70-4)

[\[SWS\\_DM\\_00248\]](#page-40-9) [\[SWS\\_DM\\_00250\]](#page-48-2) [\[SWS\\_DM\\_00270\]](#page-48-3) [\[SWS\\_DM\\_00271\]](#page-48-4)

[\[SWS\\_DM\\_00011\]](#page-26-4) [\[SWS\\_DM\\_00041\]](#page-29-3) [\[SWS\\_DM\\_00043\]](#page-29-4) [\[SWS\\_DM\\_00044\]](#page-29-5) [\[SWS\\_DM\\_00045\]](#page-30-1) [\[SWS\\_DM\\_00258\]](#page-29-6)

[\[SWS\\_DM\\_00148\]](#page-69-6) [\[SWS\\_DM\\_00150\]](#page-69-7)

[\[SWS\\_DM\\_00228\]](#page-40-8)

[\[SWS\\_DM\\_00060\]](#page-66-5)

[\[SWS\\_DM\\_00001\]](#page-12-0)

[\[SWS\\_DM\\_00417\]](#page-50-8)

[\[SWS\\_DM\\_00153\]](#page-70-1)

[\[SWS\\_DM\\_00156\]](#page-70-2)

[\[SWS\\_DM\\_00272\]](#page-48-5)

[\[SWS\\_DM\\_00259\]](#page-30-2)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_CONSTR\\_00059\]](#page-67-3)

[\[SWS\\_DM\\_00420\]](#page-18-3)

[\[SWS\\_DM\\_00001\]](#page-12-0)

**Requirement Description Satisfied by**

memories defined by ISO

InputOutputControlByIDentifier.

<span id="page-18-10"></span><span id="page-18-9"></span><span id="page-18-7"></span><span id="page-18-5"></span>**[SRS\_Eth\_00081]** No description [\[SWS\\_DM\\_00012\]](#page-27-1) **[SRS\_Eth\_00083]** No description [\[SWS\\_DM\\_00005\]](#page-20-3) **[TPS\_DEXT\_01008]** No description [\[SWS\\_DM\\_00058\]](#page-67-4) **[TPS\_DEXT\_03014]** No description [\[SWS\\_DM\\_00064\]](#page-67-5)

<span id="page-18-6"></span>**[SRS\_Eth\_00026]** No description [\[SWS\\_DM\\_00205\]](#page-20-2) [\[SWS\\_DM\\_00434\]](#page-21-4)

The [DM](#page-7-4) implements the two main building blocks of diagnostics: event memory management and diagnostic service handling. Technically both are distinct things handled

The AUTOSAR adaptive platform is able to be extended with new software packages without re-flashing the entire ECU. The individual software packages are described by [SoftwareCluster](#page-9-6)s. To support the current approaches of diagnostic management (like software updates), each [SoftwareCluster](#page-164-0) has its own [diagnosticAd](#page-164-1)[dress](#page-164-1)s. For details on the semantics and precise configuration of [SoftwareClus-](#page-164-0)

[DM](#page-7-4) is intended to support an own [Diagnostic Server](#page-8-3) instance per installed [Soft](#page-164-0)[wareCluster](#page-164-0). All [Diagnostic Server](#page-8-3) instances share a single TransportLayer instance (e.g. DoIP on TCP/IP port 13400) and each [Diagnostic Server](#page-8-3) manages

**[SWS\_DM\_00420] Instantiation of Diagnostic Server** d [DM](#page-7-4) shall instantiate an independent [Diagnostic Server](#page-8-3) per configured [SoftwareCluster](#page-164-0) with dedicated

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-18-8"></span>**[SRS\_Diag\_04214]** Support the user defined fault

14229-1

<span id="page-18-4"></span>**[SRS\_Diag\_04216]** Support for multiple Diagnostic

<span id="page-18-2"></span>**[SRS\_Diag\_04218]** Support of UDS service 0x2F

<span id="page-18-0"></span>**7 Functional specification**

in independent chapters.

<span id="page-18-1"></span>**7.1 Software Cluster**

[ter](#page-164-0)s, see [\[9\]](#page-10-10).

<span id="page-18-3"></span>its own resources.

19 of 172

resources. c*[\(SRS\\_Diag\\_04216\)](#page-18-4)*

Server Instances

AUTOSAR AP Release 18-03

[\[SWS\\_DM\\_00055\]](#page-66-6) [\[SWS\\_DM\\_00057\]](#page-66-7)

[\[SWS\\_DM\\_00390\]](#page-25-5) [\[SWS\\_DM\\_00391\]](#page-25-6)

[\[SWS\\_DM\\_CONSTR\\_00206\]](#page-75-3) [\[SWS\\_DM\\_CONSTR\\_00207\]](#page-75-4)

<span id="page-19-0"></span>**7.2 Diagnostic service management**

The diagnostic service management response handling basically resembles the functionality of the [Dcm](#page-8-4) BSW module of the AUTOSAR Classic platform. I.e. it is responsible for processing/dispatching of diagnostic services according to ISO 14229-1[\[1\]](#page-9-2).

• Dispatching the request towards the [Diagnostic Server](#page-8-3) instances depending on target address and target address type (physical or functional) of received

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

<span id="page-19-1"></span>**7.2.1 Overview**

That means:

UDS request message

security settings

type,

20 of 172

it to the network layer

tion block of [DM](#page-7-4)

block of [DM](#page-7-4)

tic service management part.

Dispatching towards Diagnostic Server Instances

Transport Layer API

**Diagnostic Service Handling**

DoIP Custom TP

Diagnostic Session Handling/Security Checks

**Figure 7.1: Architecture Diagnostic Service Handling**

Currently the Adaptive Platform only supports Ethernet-based network technologies, which mandates support of [DoIP](#page-8-5)[\[4\]](#page-10-5). It is very likely, that upcoming releases of the [DM](#page-7-4) will also support CAN, CAN-FD, FR, ... networks. This is rather an architectural hint, to prepare enhancements of the [DM](#page-7-4). For future releases the [DM](#page-7-4) will support various /

<span id="page-20-3"></span>**[SWS\_DM\_00005] DoIP Support** d [DM](#page-7-4) shall implement/provide an UDS Transport Layer implementation on Ethernet compliant with ISO-13400[\[4\]](#page-10-5), also called [DoIP](#page-8-5). c

<span id="page-20-2"></span>**[SWS\_DM\_00205] Providing the [VIN](#page-8-6) in DoIP protocol messages** d If the [DM](#page-7-4) needs to know [VIN](#page-8-6) to be able to react or answer on any DoIP message, it shall obtain it by

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Request Dispatching

Software Cluster A

Diagnostic Application A.2

Internal Processing

Diagnostic Application A.1

Ethernet

<span id="page-20-0"></span>**7.2.2 UDS Transport Layer**

<span id="page-20-1"></span>**7.2.2.1 DoIP**

*[\(SRS\\_Eth\\_00083\)](#page-18-5)*

21 of 172

different UDS Transport Layers beside [DoIP](#page-8-5).

AUTOSAR AP Release 18-03

Software Cluster B

Diagnostic Application B.2

Diagnostic Session Handling/Security Checks

Request Dispatching

Internal Processing

Diagnostic Application B.1

using the method [Read](#page-98-1) of the service interface DataIdentifier with [Diagnostic-](#page-135-1)

Due to [\[SWS\\_DM\\_CONSTR\\_00207\]](#page-75-4) there is always one unique [DID](#page-8-7) defined to query the [VIN](#page-8-6) and due to [\[SWS\\_DM\\_CONSTR\\_00206\]](#page-75-3) there is a defined format for the [VIN](#page-8-6) allowing the [DM](#page-7-4) to identify and interpret the [VIN](#page-8-6) data service in a matter to be compliant

**[SWS\_DM\_00434] Providing the [PowerMode](#page-8-8) in DoIP protocol messages** d If the [DM](#page-7-4) needs to know the [PowerMode](#page-8-8) to be able to react or answer on any DoIP message, it shall obtain it by reading the value of the field [PowerMode](#page-115-3) of the service interface

Since there exist OEM specific UDS Transport Layers, the [DM](#page-7-4) supports a standardized C++ API, where custom/OEM specific UDS Transport Layers can be connected. This API is formally described in [8.3.1.](#page-116-1) Each proprietary Uds Transport Protocol implementation subclasses the abstract class UdsTransportProtocolHan-

<span id="page-21-1"></span>**7.2.2.2.1 Initialization, Starting and Stopping of a proprietary UDS Transport-**

<span id="page-21-2"></span>**[SWS\_DM\_00329] Lifecycle management of an Uds Transport Protocol implementation** d The lifecycle of an Uds Transport Protocol implementation, which respects the standardized API as described in [8.3.1,](#page-116-1) shall be managed by the

• Creation of Uds Transport Protocol implementation by calling its construc-

• Initializing of Uds Transport Protocol implementation by calling Initial-

• Starting of Uds Transport Protocol implementation by calling Start (see

• Stopping of Uds Transport Protocol implementation by calling Stop (see

<span id="page-21-3"></span>**[SWS\_DM\_00330] Construction of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the specific constructor of the Uds Transport Protocol implementation, where the argument handler\_id is unique among all by [DM](#page-7-4) instantiated Uds Transport Protocol implementations and the trans-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[DataIdentifier](#page-135-1).[representsVin](#page-136-0) set to true. c*[\(SRS\\_Eth\\_00026\)](#page-18-6)*

DoIPPowerModeInformation. c*[\(SRS\\_Eth\\_00026\)](#page-18-6)*

<span id="page-21-0"></span>**7.2.2.2 Support of proprietary UDS Transport Layer**

dler, which shall be provided by [DM](#page-7-4) according to [\[SWS\\_DM\\_00315\]](#page-121-1).

<span id="page-21-4"></span>with ISO-13400[\[4\]](#page-10-5).

**Layer**

[DM](#page-7-4) in the following order:

ize (see [\[SWS\\_DM\\_00319\]](#page-122-0))

[\[SWS\\_DM\\_00322\]](#page-122-1))

[\[SWS\\_DM\\_00323\]](#page-122-2))

c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

22 of 172

tor.

port\_protocol\_mgr is set to the reference of the instance of UdsTransportPro-

<span id="page-22-1"></span>**[SWS\_DM\_00331] Initialization of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the Initialize (see [\[SWS\\_DM\\_00319\]](#page-122-0)) method of the Uds Transport Protocol implementation during startup/initialization phase, before reporting ApplicationState.kRunning to the execution management. c

**[SWS\_DM\_00332] Starting of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the Start (see [\[SWS\\_DM\\_00322\]](#page-122-1)) method of the Uds Transport Protocol implementation during startup/initialization phase, before reporting ApplicationState.kRunning to the execution management and after call to Initial-

<span id="page-22-3"></span>**[SWS\_DM\_00333] Stopping of an Uds Transport Protocol implementation** d The [DM](#page-7-4) shall call the Stop (see [\[SWS\\_DM\\_00323\]](#page-122-2)) method of each Uds Transport Protocol implementation, it has started, if it is switching to state Application-

<span id="page-22-4"></span>**[SWS\_DM\_00340] Waiting for Stop confirmation** d After having called Stop method of any Uds Transport Protocol implementation, it shall wait for the corresponding HandlerStopped (see [\[SWS\\_DM\\_00314\]](#page-121-2)) callback with the related handler\_id,

<span id="page-22-5"></span>**[SWS\_DM\_00342] Indication of UDS message reception** d Uds Transport Protocol implementation shall call IndicateMessage ([\[SWS\\_DM\\_00309\]](#page-120-0)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-21-3))), as soon as it has at

<span id="page-22-6"></span>**[SWS\_DM\_00347] Channel identification in Indication** d Uds Transport Protocol implementation shall determine a distinct identifier to identify the network specific channel over which the UDS request has been received, which can be later used to deliver the UDS response to the source of the UDS request. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

<span id="page-22-7"></span>**[SWS\_DM\_00385] Acceptance of UDS message reception** d If the DM is able to process the indicated request, it shall return a std::pair with IndicationResult set to kIndicationOk and a UdsMessagePtr, which owns a valid UdsMessage

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-22-0"></span>**7.2.2.2.2 UDS message reception on a proprietary UDS TransportLayer**

least the following information of an incoming UDS request available:

• Type of the UDS target address (physical or functional)

• Size of the entire UDS message starting from SID

tocolMgr (see [\[SWS\\_DM\\_00306\]](#page-119-1)) provided by [DM](#page-7-4). c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

<span id="page-22-2"></span>*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

ize has returned. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

State.kTerminating. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

• UDS source address of the request.

• UDS target address of the request.

c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

23 of 172

before it finally terminates the process. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

object, with a capacity of so many bytes, the DM wants to process of the indicated

<span id="page-23-4"></span>**[SWS\_DM\_00392] Properties of returned UdsMessage** d If the DM accepted the UDS message reception, the returned UdsMessage owned by UdsMessagePtr shall return a ByteVector from GetPayload, which shall be empty (i.e. empty() returns true,

Note: In the normal case, where DM accepts the complete UDS request for processing, it will provide a std::pair with IndicationResult set to kIndicationOk and a UdsMessagePtr, which owns a valid UdsMessage object, with the capacity equal (or greater) to parameter Size indicated by Uds Transport Protocol implementation. There are use cases (typically for negative responses), where the DM does NOT need the entire UDS request message data to generate the UDS response and therefore might return a UdsMessagePtr, which owns a valid UdsMessage object, with a capacity smaller than the indicated parameter Size. E.g. this is useful e.g. in the case, where DM is busy and wants to ignore/reject a second parallel request. For declining a second request WITH sending a negative response according to [\[SWS\\_DM\\_00049\]](#page-28-1), the DM would return an UdsMessagePtr with only enough capacity to be able to

**[SWS\_DM\_00386] Ignoring UDS message reception because DM is busy** d If the DM is busy and not able to process the indicated UDS request, it shall return a std::pair with IndicationResult set to kIndicationBusy and a UdsMes-

Note: For declining/ignoring a second request without sending a negative response

<span id="page-23-2"></span>**[SWS\_DM\_00387] Ignoring UDS message reception because DM has no (memory) ressources** d If the DM is not able to process the indicated UDS request, because it has not enough (memory) resources to hold the indicated UDS request, it shall return a std::pair with IndicationResult set to kIndicationOverflow and a

Note: There might exist Uds Transport Protocol implementations, which make NO distinction between [\[SWS\\_DM\\_00386\]](#page-23-1) and [\[SWS\\_DM\\_00387\]](#page-23-2). I.e. regardless, whether the DM returns a kIndicationOverflow or kIndicationBusy, the behavior on transport layer level is the same. But for instance a CanTP Uds Transport Protocol implementation, would explicitly react on a kIndicationOverflow with

**[SWS\_DM\_00388] Filling provided UdsMessage** d If the DM returned kIndicationOK from the IndicateMessage, the Uds Transport Protocol implementation shall fill the UdsMessage owned by UdsMessagePtr from the received UDS request starting from SID up to either UdsMessage full capacity or up to the entire

<span id="page-23-0"></span>**[SWS\_DM\_00345] Forwarding of UDS message** d If the Uds Transport Protocol implementation has filled the payload of the returned UdsMessagePtr, it shall

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

received UDS request message, whatever happens first. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

UdsMessagePtr equal to UdsMessagePtr(nullptr). c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

sagePtr equal to UdsMessagePtr(nullptr). c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

according to [\[SWS\\_DM\\_00290\]](#page-28-7), the DM would choose this behavior.

<span id="page-23-3"></span>sending a FC.OFLW on CanTP level to the UDS request sender.

request. It shall be at least one byte. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

size() returns 0). c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

<span id="page-23-1"></span>construct a valid negative response.

24 of 172

call HandleMessage ([\[SWS\\_DM\\_00311\]](#page-120-1)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-21-3)) with the returned UdsMessagePtr as argument. c

**[SWS\_DM\_00389] Skipping Forwarding of UDS message** d If the DM returned a IndicationResult NOT equal to kIndicationOK from the IndicateMessage, the Uds Transport Protocol implementation shall NOT call HandleMessage. c

**[SWS\_DM\_00346] Aborting of UDS message** d If the Uds Transport Protocol implementation has already called IndicateMessage (see [\[SWS\\_DM\\_00342\]](#page-22-5)), but is not willing to call HandleMessage (maybe due to errors receiving the entire/remaining UDS request), it shall notify DM by calling NotifyMessageFailure ([\[SWS\\_DM\\_00310\]](#page-120-2)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-21-3)) with the returned UdsMessagePtr as argument. c

<span id="page-24-0"></span>**7.2.2.2.3 UDS message transmission on a proprietary UDS TransportLayer**

<span id="page-24-3"></span>**[SWS\_DM\_00348] Transmission of UDS response message** d DM shall send a diagnostic response UDS message to the same Uds Transport Protocol implementation, where it has received the UDS request message (see [\[SWS\\_DM\\_00345\]](#page-23-0)) by calling the Transmit (see [\[SWS\\_DM\\_00327\]](#page-123-0)) method of the Uds Transport Pro-

<span id="page-24-4"></span>**[SWS\_DM\_00349] Reuse channel identifier of Indication** d DM shall set the argument channel\_id in the Transmit call to the same value as in the Indication of the corresponding UDS request message (see [\[SWS\\_DM\\_00347\]](#page-22-6)). c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

<span id="page-24-5"></span>**[SWS\_DM\_00350] Confirmation of UDS message transmission** d When the Uds Transport Protocol implementation has a final feedback of the network layer, whether the UDS message triggered for transmission (see [\[SWS\\_DM\\_00348\]](#page-24-3)) could be sent on the network or not, it shall notify DM by calling TransmitConfirmation ([\[SWS\\_DM\\_00312\]](#page-120-3)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-21-3)) setting the message argument to the message parameter of the

**[SWS\_DM\_00351] Confirmation Result** d When the the network layer was able to send the UDS response message to the network, the result argument in the TransmitConfirmation shall be set to kTransmitOk, otherwise to kTransmitFailed.

Each incoming UDS request message is assigned an exact Uds Transport Protocol implementation specific Channel. With the normal request/reply paradigm

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-24-7"></span>*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

<span id="page-24-2"></span>*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

25 of 172

<span id="page-24-1"></span>**7.2.2.2.4 Channel Notifications**

tocol implementation. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

<span id="page-24-6"></span>Transmit call ([\[SWS\\_DM\\_00348\]](#page-24-3)). c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

in diagnostics, the UDS response message is sent out at the same Channel, from which the UDS request has been received. Therefore the Channel identifier is given to the [DM](#page-7-4) in IndicateMessage (see [\[SWS\\_DM\\_00309\]](#page-120-0)) in the form of parameter global\_channel\_id. The [Channel](#page-7-6) part from this parameter is then used in the

There are use cases, where a diagnostic request might be answered deferred after the restart of the [DM](#page-7-4). The UDS service for ECU reset is a candidate for such a requirement.

<span id="page-25-1"></span>**[SWS\_DM\_00356] Requesting Notification of a channel reestablishment** d The [DM](#page-7-4) shall call the NotifyReestablishment (see [\[SWS\\_DM\\_00326\]](#page-122-3)) method of a Uds Transport Protocol implementation, with the parameter channel\_id set to the identifier of the [Channel](#page-7-6), where it needs a re-establishment notification. c

<span id="page-25-2"></span>**[SWS\_DM\_00357] Validity/lifetime of a Notification Request** d A notification request registered at a Uds Transport Protocol implementation according to [\[SWS\\_DM\\_00356\]](#page-25-1) is valid only for the next call to Start until the following call to

<span id="page-25-3"></span>**[SWS\_DM\_00358] Notification of a channel reestablishment** d Uds Transport Protocol implementation shall call ChannelReestablished on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-21-3)) setting the global\_channel\_id argument to the tuple consisting of its own handler\_id and the ChannelID it has received in NotifyReestablishment (see [\[SWS\\_DM\\_00356\]](#page-25-1)) once, in case it detects, that the underlying network [Channel](#page-7-6) rep-

<span id="page-25-4"></span>**[SWS\_DM\_00359] Persistent Storage of Notification Request** d Uds Transport Protocol implementation shall store the notification request (see [\[SWS\\_DM\\_00356\]](#page-25-1)) persistently, to be able to fulfill the notification even after a DM restart. c

<span id="page-25-5"></span>**[SWS\_DM\_00390] Dispatching physical Request** d [DM](#page-7-4) shall dispatch each UDS physical request to the [Diagnostic Server](#page-8-3) instance responsible for the [Soft](#page-164-0)[wareCluster](#page-164-0) with [diagnosticAddress](#page-164-1) matching the TargetAddress of the received UDS request and [addressSemantics](#page-165-0) set to [physicalAddress](#page-165-1). c

<span id="page-25-6"></span>**[SWS\_DM\_00391] Dispatching functional Request** d [DM](#page-7-4) shall dispatch each UDS functional request to all [Diagnostic Server](#page-8-3) instances responsible for those [Soft](#page-164-0)[wareCluster](#page-164-0)s with a [diagnosticAddress](#page-164-1) matching the TargetAddress of the received UDS request and [addressSemantics](#page-165-0) set to [functionalAddress](#page-165-2). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Stop of this Uds Transport Protocol implementation. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

resented by ChannelID is getting available again. c*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

corresponding response in Transmit (see [\[SWS\\_DM\\_00327\]](#page-123-0)).

The upcoming requirements shall cover this use case.

*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

*[\(SRS\\_Diag\\_04168\)](#page-15-1)*

*[\(SRS\\_Diag\\_04216\)](#page-18-4)*

*[\(SRS\\_Diag\\_04216\)](#page-18-4)*

26 of 172

<span id="page-25-0"></span>**7.2.2.3 Dispatching of UDS Requests**

There are generally various approaches for a server (which the [DM](#page-7-4) implements) how to handle parallel/concurrent client requests. The ISO 14229-1[\[1\]](#page-9-2) does not prescribe a certain approach, because different variants of parallelism also require different amount of resources available within an ECU. Since the ISO 14229-1 also needs to support ECUs which are low on resources, it allows for greater flexibility in terms of

**[SWS\_DM\_00011] Selectability of parallelism concept** d [DM](#page-7-4) shall allow, that it can be configured, whether [DM](#page-7-4) supports fully parallel client concept [\(7.2.3.5\)](#page-30-0) or pseudo parallel client concept [\(7.2.3.4\)](#page-29-0). c*[\(SRS\\_Diag\\_04166,](#page-15-2)*

**[SWS\_DM\_00016] Configurable number of supported parallel Diagnostic Clients** d [DM](#page-7-4) shall provide a configuration parameter, how many parallel Diagnostic Clients it shall support. This parameter is valid for both parallelism concepts. c

The parallelism in this context is based on the notion of a [Diagnostic Protocol](#page-8-1), which is a term introduced with ISO 14229-1[\[1\]](#page-9-2). A diagnostic protocol depicts a con-

**[SWS\_DM\_00274] Definition of an active diagnostic protocol** d The [DM](#page-7-4) shall con-

• if a diagnostic request of a distinct Diagnostic Client is executed within **default session**, the [diagnostic protocol](#page-8-1) is active from start of the diagnostic request (reception at [DM](#page-7-4)) until [DM](#page-7-4) has sent out the final positive or negative re-

• if a Diagnostic Client has entered a **non-default session**, the [diagnostic](#page-8-1) [protocol](#page-8-1) is active from start of the non-default session until this non-default session has ended. I.e. in non-default session a [Diagnostic Protocol](#page-8-1) is

<span id="page-26-3"></span>**[SWS\_DM\_00046] Each [Diagnostic Protocol](#page-8-1) has own session resources** d [DM](#page-7-4) shall provide each [Active Protocol](#page-8-9) with its own and independently managed diagnostic session, which can be any valid UDS session type. c*[\(SRS\\_Diag\\_04119,](#page-14-0)*

<span id="page-26-2"></span>**[SWS\_DM\_00047] Each [Diagnostic Protocol](#page-8-1) has own security-level resources** d [DM](#page-7-4) shall provide each [Active Protocol](#page-8-9) with its own- and independently-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-26-6"></span>versation between a distinct diagnostic client and the diagnostic server.

sider a [diagnostic protocol](#page-8-1) as active in the following cases:

active also across several diagnostic requests/responses.

<span id="page-26-0"></span>**7.2.3 Parallel Client Handling Variants**

<span id="page-26-5"></span>*[SRS\\_Diag\\_04209,](#page-17-2) [SRS\\_Diag\\_04210\)](#page-17-3)*

<span id="page-26-1"></span>**7.2.3.1 Definition of a Diagnostic Protocol**

managed security-level. c*[\(SRS\\_Diag\\_04005\)](#page-13-5)*

<span id="page-26-4"></span>supported parallelism.

*[\(SRS\\_Diag\\_04166\)](#page-15-2)*

sponse.

c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

*[SRS\\_Diag\\_04006\)](#page-13-4)*

27 of 172

For the [DM](#page-7-4) to identify to which [Diagnostic Protocol](#page-8-1) a diagnostic request belongs, it has to exactly identify and distinguish between requests of different clients. A diagnostic client has basically two address parts which together serve for its unique

• The UDS source address (SA) in the clients/testers request which represent a

• The technology/transport layer specific/dependent network endpoint source address, from which the request from the client originates. In Ethernet-based networks this typically is an IP-address/port number pair, while in CAN networks it is the CAN identifier of the CAN-TP message used by the client. In UDS on CAN (ISO ISO-15765-2[\[10\]](#page-10-11)) contrary to DoIP, the SA is not explicitly transmitted, but directly deduced from the CAN identifier of the CAN-TP message. That means on CAN we do not have two separate address parts, only the network endpoint

The side effect of this is that from the viewpoint of [DM](#page-7-4), which supports parallel Diagnostic Clients, it is a perfectly valid scenario that two Diagnostic Clients with the same UDS [SA](#page-8-10) can be active in parallel if they originate from different/distinguishable network

**[SWS\_DM\_00012] DoIP configurable source address identification** d The DoIP

• Variant A: Only the source IP-address is used to identify the Diagnostic Client.

Note: Variant A is useful for a setup with exactly one tester software instance on the network node, which uses an arbitrary local port number on connect to the [DM](#page-7-4). In case this tester software sends a first request to the [DM](#page-7-4) and then disconnects and reconnects to send the second request. During reconnect the tester software uses a different local port. In this case it is explicitly NOT intended that the port number is used to identify the Diagnostic Client, otherwise from the viewpoint of [DM](#page-7-4) the 1st and the 2nd request

Opposite to this, variant B is useful for a setup where different logical tester software instances are located at the same network node, just differentiated by different local port numbers. In this setup it is necessary to use also the port number to identify the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• Variant B: Source IP-address and port number are together used to identify the

transport layer implementation shall support two configuration variants:

<span id="page-27-0"></span>**7.2.3.2 Identifying a Diagnostic Client**

technology/transport layer independent part.

source address part is used for identification.

would be assigned to different Diagnostic Client instances.

identification:

<span id="page-27-1"></span>endpoints.

Diagnostic Client.

c*[\(SRS\\_Eth\\_00081\)](#page-18-7)*

Diagnostic Client.

28 of 172

<span id="page-28-0"></span>**7.2.3.3 Refusing incoming Diagnostic request and Cancellation of Active Pro-**

In the upcoming sections there are repeated requirements for the [DM](#page-7-4) to refuse an incoming request or to cancel an [Active Protocol](#page-8-9). How [DM](#page-7-4) shall accomplish this

**[SWS\_DM\_00049] Refusal of second diagnostic request from different diagnostic client with BusyRepeatRequest** d If a diagnostic request is already running and a second request from another diagnostic client can not be processed and the configuration parameter [DiagnosticCommonProps](#page-132-0).[responseOnSecond-](#page-133-0)[DeclinedRequest](#page-133-0) is TRUE, the [DM](#page-7-4) shall accept the second request and a negative response with NRC 0x21 (BusyRepeatRequest) shall be issued for the second request.

<span id="page-28-7"></span>**[SWS\_DM\_00290] Refusal of second diagnostic request from different diagnostic client without response** d If a diagnostic request is already running and a second request from another diagnostic client can not be processed and the configuration parameter [DiagnosticCommonProps](#page-132-0).[responseOnSecondDeclinedRequest](#page-133-0) is FALSE, the [DM](#page-7-4) shall accept and ignore the second request without a response. c

**[SWS\_DM\_00277] Cancellation of Active Protocol in case of External Service Processing** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-9) according to [\[SWS\\_DM\\_00051\]](#page-31-2), in case a diagnostic request is currently processed on this protocol by a service processor external to [DM](#page-7-4), [DM](#page-7-4) shall notify this external service processor, that the processing for this service shall be canceled according to [\[SWS\\_DM\\_00042\]](#page-29-1).

<span id="page-28-3"></span>**[SWS\_DM\_00278] Cancellation of Active Protocol in case of Internal Processing** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-9) according to [\[SWS\\_DM\\_00051\]](#page-31-2), in case a diagnostic request is currently processed on this protocol internally within [DM](#page-7-4),

<span id="page-28-4"></span>**[SWS\_DM\_00279] Cancellation of Active Protocol before Response Transmission** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-9) according to [\[SWS\\_DM\\_00051\]](#page-31-2), in case a diagnostic request is currently processed on this protocol and response transmission has not yet been started, [DM](#page-7-4) shall skip sending any response. c

<span id="page-28-5"></span>**[SWS\_DM\_00280] Cancellation of Active Protocol at Response Transmission** d If [DM](#page-7-4) decides to cancel an [Active Protocol](#page-8-9) according to [\[SWS\\_DM\\_00051\]](#page-31-2), in case a diagnostic request is currently processed on this protocol and the transmit functionality of the UDS TransportLayer was already called, nothing has to be done by [DM](#page-7-4), i.e.

<span id="page-28-6"></span>**[SWS\_DM\_00281] Cancellation of active DiagnosticConversation in Non-Default Session** d If [DM](#page-7-4) decides to cancel a DiagnosticConversation with the activityStatus kActive according to [\[SWS\\_DM\\_00051\]](#page-31-2), in case the Diagnostic-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[DM](#page-7-4) shall abort started activity as far as possible. c*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

the response will be effectively sent out. c*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

**tocol**

<span id="page-28-1"></span>is generally described here:

c*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

<span id="page-28-2"></span>*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

c*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

29 of 172

Conversations diagnosticSession is set to non-default, the [DM](#page-7-4) shall reset the DiagnosticConversations diagnosticSession to default and update the field

<span id="page-29-2"></span>**[SWS\_DM\_00282] Handling of non-/active diagnostic conversations** d The [DM](#page-7-4) shall set the activityStatus of a canceled DiagnosticConversation in the

<span id="page-29-1"></span>**[SWS\_DM\_00042] Cancelling external service processors** d External service processors, which are connected via the service interfaces mentioned in [8.2,](#page-91-3) shall be canceled by a call to the corresponding [Cancel](#page-92-1) method if it is defined for the respective

The characteristic of this parallelism concept is, that there is only a real parallelism as long as no Diagnostic Client switches to a non-default session. At the point in time one Diagnostic Client has switched to a non-default session, requests of other diagnostic clients (other [Diagnostic Protocol](#page-8-1)s) get rejected with the exception if the new request maps to a protocol, which has a higher priority than the current [Active Protocol](#page-8-9). This characteristic of the 'pseudo parallel concept' means, that the diagnostic session state is not an individual state per diagnostic client (protocol), but it becomes a **global state for the entire [DM](#page-7-4)** (and therefore typically the whole

<span id="page-29-3"></span>**[SWS\_DM\_00041] Behavior according to ISO Multiple client handling flow** d In 'pseudo parallel concept' the [DM](#page-7-4) shall follow the request handling flow of Figure J.2 in

**[SWS\_DM\_00043] Request refusal in case of no resources** d In 'pseudo parallel concept', if no [Diagnostic Protocol](#page-8-1) is available, because the maximal configured number of parallel [Active Protocol](#page-8-9)s is already reached and no cancellation according to [\[SWS\\_DM\\_00051\]](#page-31-2) applies, the [DM](#page-7-4) shall refuse newly incoming request ac-

<span id="page-29-5"></span>**[SWS\_DM\_00044] Request refusal in case of non-default session active** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-8-9), which has switched to a non-default session (and the entire [DM](#page-7-4) is therefore in non-default session), the [DM](#page-7-4) shall refuse newly incoming request from different client according to [\[SWS\\_DM\\_00049\]](#page-28-1) and [\[SWS\\_DM\\_00290\]](#page-28-7) except the new request belongs to a protocol with higher priority than the currently [Active Protocol](#page-8-9). c*[\(SRS\\_Diag\\_04209\)](#page-17-2)*

<span id="page-29-6"></span>**[SWS\_DM\_00258] Cancellation of [Active Protocol](#page-8-9) in non-default session** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-8-9), which has switched to a non-default session and the new request belongs to a protocol with higher priority than the currently [Active Protocol](#page-8-9), the [DM](#page-7-4) shall cancel the currently [Active Protocol](#page-8-9) according to [\[SWS\\_DM\\_00277\]](#page-28-2), [\[SWS\\_DM\\_00278\]](#page-28-3),

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

cording to [\[SWS\\_DM\\_00049\]](#page-28-1) and [\[SWS\\_DM\\_00290\]](#page-28-7). c*[\(SRS\\_Diag\\_04209\)](#page-17-2)*

[Status](#page-93-0) of that DiagnosticConversation. c*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

[Status](#page-93-0) field to kInactive. c*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

interface. c*[\(SRS\\_Diag\\_04167\)](#page-15-3)*

ECU).

30 of 172

<span id="page-29-0"></span>**7.2.3.4 Pseudo Parallel Concept**

<span id="page-29-4"></span>ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04209\)](#page-17-2)*

[\[SWS\\_DM\\_00279\]](#page-28-4), [\[SWS\\_DM\\_00281\]](#page-28-6), and [\[SWS\\_DM\\_00282\]](#page-29-2) and process the new

<span id="page-30-2"></span>**[SWS\_DM\_00259] Completion of already [Active Protocol](#page-8-9)s in default session** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-8-9) in default session and another [Active Protocol](#page-8-9) switches to non-default session concurrently, the [Active Protocol](#page-8-9) in default session shall be regularly completed. c

Note: This means, that in this case also in 'pseudo parallel concept' there is a short timeframe until all [Active Protocol](#page-8-9)s in default session are completed, where the [DM](#page-7-4) at the same time has [Active Protocol](#page-8-9)s in default and non-default session.

<span id="page-30-1"></span>**[SWS\_DM\_00045] Ignore ISO same resource access check** d In 'pseudo parallel concept' the request handling flow of Figure J.2 in ISO 14229-1[\[1\]](#page-9-2) requires a final check, whether the request to be executed will access the same resource as an already

The [DM](#page-7-4) can not identify, whether there is effectively a resource conflict, when two requests get processed in parallel, because there is no deduction from UDS request identification (SID, subfunction, options) to accessed machine resources! It is the job of the service implementation to care for resource management via locking mechanisms. If the service implementation detects an unresolvable resource conflict, it is

The characteristic of this parallelism concept is, that it more reflects the classical clientserver architectures from the business IT, where a great extent of parallelism is provided by the server and where each client has its own conversational context with the server, totally shielded from other clients. The session context is also well known from web based technology, where it is naturally/common sense, that it is a separate state/context individually for each client. This Fully Parallel Concept obviously requires more resources from the ECU (DM) acting as the server compared to the Pseudo Parallel Concept [7.2.3.4.](#page-29-0) This is an important reason, that the ISO did not require it from UDS ISO 14229-1[\[1\]](#page-9-2) compliant ECUs as default implementation for handling of parallel clients. Previous ECUs (i.e. based on the [CP](#page-7-7)) were not always capable of providing this. [AP](#page-7-8) based ECUs are not resource-restricted in the same way, so the implementa-

A [DM](#page-7-4) configured for Fully Parallel Concept, allows, that it has at the same time N conversations ([Active Protocol](#page-8-9)s) with N different diagnostic clients, where each is in

<span id="page-30-3"></span>**[SWS\_DM\_00048] Request refusal in case of no resources** d In 'fully parallel concept', if no [Diagnostic Protocol](#page-8-1) is available, because maximum configured number of parallel [Active Protocol](#page-8-9)s is already reached and no cancellation ac-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[Active Protocol](#page-8-9). This check shall be ignored by [DM](#page-7-4). c*[\(SRS\\_Diag\\_04209\)](#page-17-2)*

request. c*[\(SRS\\_Diag\\_04209\)](#page-17-2)*

able to report a NRC 0x21 on its own.

tion of Fully Parallel Concept is usually possible.

a — maybe different — non-default session.

31 of 172

<span id="page-30-0"></span>**7.2.3.5 Fully Parallel Concept**

*[\(SRS\\_Diag\\_04209\)](#page-17-2)*

cording to [\[SWS\\_DM\\_00051\]](#page-31-2) applies, the [DM](#page-7-4) shall refuse the request according to

This requirement is basically identical to [\[SWS\\_DM\\_00043\]](#page-29-4), but is intentionally re-

Both 'Parallel Client Handling Variants' depicted in [7.2.3.4](#page-29-0) and [7.2.3.5](#page-30-0) shall support the concept, that [Diagnostic Protocol](#page-8-1)s can be assigned a priority. If a new diagnostic request is received by the [DM](#page-7-4) and [DM](#page-7-4) discovers, that he has to assign a new protocol, but the number of allowed parallel [Active Protocol](#page-8-9)s (see [\[SWS\\_DM\\_00016\]](#page-26-5)) has already been reached, prioritization could take place. That means: If the priority of the new incoming request is higher than any of the existing [Active Protocol](#page-8-9)s, the [Active Protocol](#page-8-9) with the lowest priority will be cancelled and the new request pro-

**[SWS\_DM\_00051] Cancellation of [Active Protocol](#page-8-9) with lower priority** d If [DM](#page-7-4) detects, that he had to allocate a new protocol for an incoming request, but the configured maximum value of parallel [Active Protocol](#page-8-9)s has already been reached, [DM](#page-7-4) shall cancel the [Active Protocol](#page-8-9) with the lowest priority among the [Active](#page-8-9) [Protocol](#page-8-9)s in case its priority is lower than the newly to-be-created protocol. c

**[SWS\_DM\_00052] Selection between multiple cancellation candidates** d If multiple [Active Protocol](#page-8-9)s with the same priority exist according to [\[SWS\\_DM\\_00051\]](#page-31-2), [DM](#page-7-4) shall prefer to cancel (see [\[SWS\\_DM\\_00277\]](#page-28-2), [\[SWS\\_DM\\_00278\]](#page-28-3), [\[SWS\\_DM\\_00279\]](#page-28-4), [\[SWS\\_DM\\_00281\]](#page-28-6), and [\[SWS\\_DM\\_00282\]](#page-29-2)) an [Active Protocol](#page-8-9), which is in default session over one in non-default session. c*[\(SRS\\_Diag\\_04167,](#page-15-3) [SRS\\_Diag\\_04166\)](#page-15-2)*

Rationale: This requirement is only applicable in case of the Fully Parallel Concept. The idea behind this requirement is, that it is typically more costly to recover a diagnostic client conversation, which fell out from a non-default session, than to cancel an [Active Protocol](#page-8-9) in default session, which comprises only one diagnostic request

<span id="page-31-4"></span>**[SWS\_DM\_00180] Provide Protocol Priority Configurability** d [DM](#page-7-4) shall assign the protocol a priority as defined in [DiagnosticProtocol](#page-147-0).[priority](#page-147-1). c

**[SWS\_DM\_00182] Identification of a protocol for Priority Assignment** d The identification of a diagnostic protocol to which a priority shall be assigned, shall be done

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00049\]](#page-28-1) and [\[SWS\\_DM\\_00290\]](#page-28-7). c*[\(SRS\\_Diag\\_04210\)](#page-17-3)*

peated for the Fully Parallel Concept.

<span id="page-31-3"></span>*[\(SRS\\_Diag\\_04167,](#page-15-3) [SRS\\_Diag\\_04166\)](#page-15-2)*

<span id="page-31-1"></span>**7.2.3.7 Configurability of Protocol Priorities**

• UDS Source Address (SA) of the client,

<span id="page-31-2"></span>cessed.

anyway.

32 of 172

<span id="page-31-5"></span>*[\(SRS\\_Diag\\_04166\)](#page-15-2)*

based on the following attributes:

<span id="page-31-0"></span>**7.2.3.6 Protocol Prioritization and Cancellation**

• Protocol Kind according to diagnosticProtocolKind,

regarding the attributes in [\[SWS\\_DM\\_00182\]](#page-31-5). c*[\(SRS\\_Diag\\_04166\)](#page-15-2)*

to the lowest priority (255). c*[\(SRS\\_Diag\\_04167,](#page-15-3) [SRS\\_Diag\\_04166\)](#page-15-2)*

0x00F0 \* UDS\_ON\_IP 192.16.200.1:\* 3 \* \* UDS\_ON\_IP 192.16.200.1:\* 4 \* \* OBD\_ON\_CAN \* 0 0x00F0 \* UDS\_ON\_CAN \* 1 \* \* UDS\_ON\_CAN \* 2

Example of a protocol priority list with wildcards:

**UDS Target Address Type**

<span id="page-32-0"></span>**7.2.4 Request Validation/Verification**

cept (see [7.2.3\)](#page-26-0)

33 of 172

1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196,](#page-16-1) [SRS\\_Diag\\_04203\)](#page-17-4)*

specific checks according to [7.2.4.4](#page-34-0)

• **SID supported?** Decision according to [7.2.4.2](#page-33-1)

ticProtocolKind).

c*[\(SRS\\_Diag\\_04166\)](#page-15-2)*

<span id="page-32-2"></span>*[\(SRS\\_Diag\\_04166\)](#page-15-2)*

**UDS Source Address (SA)**

• Network Endpoint Source Address of the client (format depends on diagnos-

<span id="page-32-1"></span>**[SWS\_DM\_00183] Wildcards per attribute** d Each of the attributes in [\[SWS\\_DM\\_00182\]](#page-31-5) can be assigned a wildcard in the priority assignment. A wildcard means, it matches any value of the attribute (see [\[SWS\\_DM\\_00182\]](#page-31-5)). c

**[SWS\_DM\_00184] Protocol Match Search** d The protocol priority assignments shall be organized in an ordered list, which [DM](#page-7-4) shall search for a protocol match in ascending order. A Diagnostic Protocol to be started in the context of an incoming diagnostic request by [DM](#page-7-4) shall be assigned the priority attribute of the first row, that matches

<span id="page-32-3"></span>**[SWS\_DM\_00185] No Match** d If no entry in the list matches the Diagnostic Protocol to be started in the context of an incoming diagnostic request, the priority shall be set

<span id="page-32-4"></span>**[SWS\_DM\_00096] Validation Steps and Order** d [DM](#page-7-4) shall execute the request validation, negative response code determination and processing according to ISO 14229-

ISO 14229-1[\[1\]](#page-9-2) describes a common processing for all requests in "Figure 5 – General server response behaviour". There are further optional [SID](#page-8-11) specific processing sequences. This document describes the [DM](#page-7-4) behavior for certain types of checks:

• **Server is busy?** Decision according to the chosen parallel client handling con-

• **manufacturer specific failure detected?** Decision by applying manufacturer

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• **SID supported in active session?** Decision according to [7.2.4.3](#page-33-2)

**Protocol Type Network Source Endpoint**

AUTOSAR AP Release 18-03

**Priority**

• **SID security check o.k.?** Decision according to [7.2.4.3](#page-33-2)

checks according to [7.2.4.4](#page-34-0)

<span id="page-33-0"></span>**7.2.4.1 UDS request format checks**

<span id="page-33-1"></span>**7.2.4.2 Supported service checks**

<span id="page-33-2"></span>**7.2.4.3 Session and Security Checks**

• either the [SID](#page-8-11) of the service has no subfunction

following sections.

*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

<span id="page-33-6"></span>*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

Session and:

34 of 172

response shall be sent back. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

• **supplier-specific failure detected?** Decision by applying supplier-specific

<span id="page-33-3"></span>**[SWS\_DM\_00097] Abort on failed verification step** d Whenever one of the verification steps fails, further processing of the request shall be aborted and a negative

The negative response code to be used will be defined in each step described in the

<span id="page-33-4"></span>**[SWS\_DM\_00098] UDS message checks** d [DM](#page-7-4) shall check, whether the diagnostic request is syntactically correct. I.e. whether it conforms to ISO 14229-1 message format specification. If it does not conform, the Verification shall be considered as failed and the negative response code shall be 0x13 (incorrectMessageLengthOrInvalidFormat) c

<span id="page-33-5"></span>**[SWS\_DM\_00099] Supported Service SID level checks** d [DM](#page-7-4) shall check, whether there is a configured internal or external service processor for the incoming diagnostic request. If there is no service processor on [SID](#page-8-11) level, the Verification shall be considered as failed and the negative response code shall be 0x11 (serviceNotSupported) c

**[SWS\_DM\_00100] Supported Service subfunction level checks** d [DM](#page-7-4) shall check, whether there is a configured internal or external service processor for the incoming diagnostic request. If there exists a service processor on [SID](#page-8-11) level, but not for the subfunction of the request, the Verification shall be considered as failed and the negative

<span id="page-33-7"></span>**[SWS\_DM\_00101] Session Access SID level Permission** d [DM](#page-7-4) shall check, whether the service processor ([DiagnosticServiceInstance](#page-153-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPermission](#page-130-0).[diagnosticSession](#page-130-1). If [DiagnosticServiceInstance](#page-153-0) has no access permissions in the current Diagnostic

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

response code shall be 0x12 (subFunctionNotSupported) c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

• or all other sub-functions also have no access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be

<span id="page-34-5"></span>**[SWS\_DM\_00102] Session Access subfunction level Permission** d [DM](#page-7-4) shall check, whether the service processor ([DiagnosticServiceInstance](#page-153-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPermission](#page-130-0).[diagnosticSes](#page-130-1)[sion](#page-130-1). If [DiagnosticServiceInstance](#page-153-0) has no access permissions in the current

• and at least one other sub-functions has access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be

<span id="page-34-6"></span>**[SWS\_DM\_00103] Security Access level Permission** d [DM](#page-7-4) shall check, whether the service processor ([DiagnosticServiceInstance](#page-153-0)), which is assigned to handle the service has the permission to process the service in the current Security-Level according to its [DiagnosticAccessPermission](#page-130-0).[securityLevel](#page-130-2). If [DiagnosticSer](#page-153-0)[viceInstance](#page-153-0) has no access permissions in the current Security-Level, the Verification shall be considered as failed and the negative response code shall be 0x33

<span id="page-34-0"></span>**7.2.4.4 Manufacturer and Supplier Permission Checks and Confirmation**

service is accepted from manufacturer viewpoint. c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

<span id="page-34-1"></span>**[SWS\_DM\_00105] Configurable Manufacturer Permission Check Services** d [DM](#page-7-4) shall support a configurable ordered list of instances providing the service interface ServiceValidation (see [8.2.1.4\)](#page-96-0), which are called to check whether the current

<span id="page-34-2"></span>**[SWS\_DM\_00106] Signature of Manufacturer Permission Check Method** d [DM](#page-7-4) shall call the method Validate on service instances in ascending order of the configured manufacturer permission check service list. In case a call returned an Application-Error of type UDSServiceFailed, the Verification shall be considered as failed and the negative response code shall be equal to the value of the errorContext provided by UDSServiceFailed. Any further calls of service instances of the configured list

<span id="page-34-3"></span>**[SWS\_DM\_00107] Configurable Supplier Permission Check Services** d [DM](#page-7-4) shall support a configurable ordered list of instances providing the service interface ServiceValidation (see [8.2.1.4\)](#page-96-0), which are called to check whether the current service

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0x7E (subFunctionNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

0x7F (serviceNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

nostic Session,

Diagnostic Session and:

nostic Session,

• the [SID](#page-8-11) of the service has subfunctions

(securityAccessDenied). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

shall be aborted in this case. c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

35 of 172

<span id="page-34-4"></span>is accepted from supplier viewpoint. c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

**[SWS\_DM\_00108] Signature of Supplier Permission Check Method** d [DM](#page-7-4) shall call the method Validate on service instances in ascending order of the supplier permission check service configured list. In case a call returned an ApplicationError of type UDSServiceFailed, the Verification shall be considered as failed and the negative response code shall be equal to the value of the errorContext provided by UDSServiceFailed. Any further calls of service instances of the configured list shall

**[SWS\_DM\_00341] Confirmation of service processing** d [DM](#page-7-4) shall call the method Confirmation on service instances in ascending order of the configured manufac-

• UDS Transportlayer notified DM with TransmitConfirmation

• Processing of diagnostic request finished and positive answer suppressed based

In some cases, diagnostic functionality shall only be executed if the vehicle is in a certain state. An example is the condition is that the vehicle is stopped (vehicle speed

**[SWS\_DM\_00111] Configurable environment condition checks** d The [DM](#page-7-4) shall perform a condition check when the ISO 14229-1[\[1\]](#page-9-2) mentions a service specific "Condition check" in the defined NRC handling for a given diagnostic service. The [DM](#page-7-4) shall send the configured NRC value (see [\[SWS\\_DM\\_00289\]](#page-36-8)) if the condition is not fulfilled. c

**[SWS\_DM\_00112] Condition check definition** d The [DM](#page-7-4) shall execute a condition check according to [\[SWS\\_DM\\_00111\]](#page-35-2) by the presence of a [DiagnosticEnviron](#page-140-0)[mentalCondition](#page-140-0) referenced in the role [environmentalCondition](#page-130-3) by the pro-

**[SWS\_DM\_00286] Configurable environmental condition check execution** d The [DM](#page-7-4) shall execute an environmental condition check before executing the requested service if defined. (see [DiagnosticEnvironmentalCondition](#page-140-0) element from DEXT

<span id="page-35-5"></span>**[SWS\_DM\_00287] Configurable environmental condition check criteria** d The environmental condition check shall be done by evaluation of the configured [Diagnos-](#page-139-0)

The [DiagnosticEnvConditionFormula](#page-139-0) may reference a [DiagnosticDataEle](#page-135-0)[ment](#page-135-0) by a [DiagnosticEnvDataCondition](#page-140-1) with a logical operator given as [Diag-](#page-139-1)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-35-4"></span>cessed [DiagnosticServiceInstance](#page-153-0). c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

[ticEnvConditionFormula](#page-139-0). c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

turer and afterwards supplier notification list in the following cases:

[\[SWS\\_DM\\_00312\]](#page-120-3) about the final outcome of a transmit call

on suppressPosRspMsgIndicationBit in the request

<span id="page-35-1"></span>be aborted in this case. c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

c*[\(SRS\\_Diag\\_04019,](#page-13-6) [SRS\\_Diag\\_04172\)](#page-15-4)*

<span id="page-35-0"></span>**7.2.4.5 Condition checks**

<span id="page-35-3"></span>*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

[\[2\]](#page-10-3)). c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

36 of 172

<span id="page-35-6"></span>[nosticEnvCompareCondition](#page-139-1).

<span id="page-35-2"></span>== 0).

**[SWS\_DM\_00288] Configurable environmental condition check evaluates to TRUE** d If the computation of the [DiagnosticEnvConditionFormula](#page-139-0) evaluated to

<span id="page-36-8"></span>**[SWS\_DM\_00289] Configurable environmental condition check evaluates to FALSE** d The [DM](#page-7-4) shall send the NRC defined in [nrcValue](#page-139-2), if the computation of the [DiagnosticEnvConditionFormula](#page-139-0) evaluated to FALSE. If [nrcValue](#page-139-2) does not define a NRC, the [DM](#page-7-4) shall send NRC 0x22 (ConditionsNotCorrect). c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

<span id="page-36-7"></span>**[SWS\_DM\_00376] Positive response processing** d If an external service processor did not raise an ApplicationError, the [DM](#page-7-4) shall return a positive response. c

<span id="page-36-6"></span>**[SWS\_DM\_00364] Negative response processing** d If one of the external service processors raised an ApplicationError of type UDSServiceFailed, the [DM](#page-7-4) shall return a negative response with the value of the errorContext of the Applica-

<span id="page-36-4"></span>**[SWS\_DM\_00365] Suppression of response** d In the case that the "suppressPosRspMsgIndicationBit" is set in the request, the [DM](#page-7-4) shall suppress the positive response.

<span id="page-36-5"></span>**[SWS\_DM\_00366] Suppression of response for functional requests** d If one of the external service processors raised an ApplicationError of type UDSService-

and the request is functional addressed, the ApplicationError shall be sup-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Failed with one of the following [UDSResponseCodeType](#page-85-4):

• kServiceNotSupportedInActiveSession or

• kSubFunctionNotSupportedInActiveSession

tionError. For details see ISO 14229-1[\[1\]](#page-9-2); chapter 10.2. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

TRUE, the [DM](#page-7-4) shall execute the requested service. c*[\(SRS\\_Diag\\_04199\)](#page-17-5)*

<span id="page-36-0"></span>**7.2.5 Assemble positive or negative response**

<span id="page-36-1"></span>**7.2.5.1 Positive Response**

<span id="page-36-2"></span>**7.2.5.2 Negative Response**

<span id="page-36-3"></span>**7.2.5.3 Suppression of Response**

• kServiceNotSupported,

• kRequestOutOfRange,

pressed. c*[\(SRS\\_Diag\\_04020\)](#page-13-7)*

37 of 172

• kSubfunctionNotSupported,

*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

c*[\(SRS\\_Diag\\_04020\)](#page-13-7)*

<span id="page-37-9"></span>**[SWS\_DM\_00367] No service processing** d If one of the external service processors raised an ApplicationError of type UDSServiceFailed and the value NoProcessingNoResponse, the [DM](#page-7-4) shall return no response and stop the service process-

<span id="page-37-7"></span>**[SWS\_DM\_00368] Sending busy responses** d If the [DM](#page-7-4) is able to perform a diagnostic service, but needs additional time to finish the task and prepare the response, then the [DM](#page-7-4) shall send a negative response with NRC 0x78 (Response pending) when reaching the response time ([p2ServerMax](#page-155-0)/[p2StarServerMax](#page-155-1)). c

<span id="page-37-8"></span>**[SWS\_DM\_00369] Max. number of busy responses** d If the number of negative responses for a requested diagnostic request reaches the value defined in the configuration parameter [maxNumberOfRequestCorrectlyReceivedResponsePending](#page-132-1), the [DM](#page-7-4) module shall stop processing the active diagnostic request and send a negative

<span id="page-37-3"></span>**[SWS\_DM\_00380] Support for S3 timer** d The [DM](#page-7-4) shall provide support for S3Server (session timeout) with a fixed value of 5 second. The timer handling shall be imple-

<span id="page-37-4"></span>**[SWS\_DM\_00381] Session timeout** d Whenever a non-default session is active and when the session timeout (S3Server) is reached without receiving any diagnostic request, the [DM](#page-7-4) shall reset to the default session state. [DM](#page-7-4) internal states for service processing

<span id="page-37-5"></span>**[SWS\_DM\_00382] Session timeout start** d The session timeout timer (S3server) shall

of the response ([\[SWS\\_DM\\_00312\]](#page-120-3)/TransmitConfirmation)

• Completion of any final response message or an error indication during sending

• Completion of the requested action in case no response message (positive and

• In case of an error during the reception of a multi-frame request message

Start of S3Server means reset the timer and start counting from the beginning. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

response with NRC 0x10 (General reject). c*[\(SRS\\_Diag\\_04016\)](#page-13-8)*

<span id="page-37-2"></span>**7.2.6 Keep track of active non-default sessions**

mented according to ISO 14229-1. c*[\(SRS\\_Diag\\_04006\)](#page-13-4)*

negative) is required / allowed.

shall be reset according to ISO 14229-1. c*[\(SRS\\_Diag\\_04006\)](#page-13-4)*

([\[SWS\\_DM\\_00310\]](#page-120-2)/ NotifyMessageFailure)

<span id="page-37-0"></span>**7.2.5.4 No Processing and no Response**

<span id="page-37-1"></span>**7.2.5.5 Sending busy Responses**

*[\(SRS\\_Diag\\_04016\)](#page-13-8)*

be started on

<span id="page-37-6"></span>*[\(SRS\\_Diag\\_04006\)](#page-13-4)*

38 of 172

ing without further notification. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

**[SWS\_DM\_00383] Session timeout stop** d The session timeout timer (S3Server) shall be stopped when the reception of an [UDS](#page-8-0) message was indicated

**[SWS\_DM\_00127] Availability of diagnostic service processors** d The DM shall provide a service processor on SID level for all services by existence of a [Di](#page-152-0)[agnosticServiceClass](#page-152-0) referenced by a [DiagnosticServiceInstance](#page-153-0).[ser-](#page-153-1)

<span id="page-38-2"></span>**[SWS\_DM\_00104] Supported UDS Services** d DM shall support the following listed

Note: Support Type [Internally](#page-9-7) means, that the service with the given SID can be completely processed internally within DM module without relying on external functionality - typically in form of an [AA](#page-7-9). Support Type [Externally](#page-9-7) means, that the DM needs to call an external function, to be able to process the service with the given SID. The mixed support Type Internally & Externally means, that for the service with the given SID partially calls to an external function have to be done, but it partially

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

UDS services: c*[\(SRS\\_Diag\\_04196,](#page-16-1) [SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04198\)](#page-17-6)*

0x22 ReadDataByIdentifier Internally & Externally 0x27 SecurityAccess Internally & Externally

**SID Service Support Type** 0x10 DiagnosticSessionControl Internally 0x11 ECUReset Externally 0x14 ClearDiagnosticInformation Internally 0x19 ReadDTCInformation Internally

0x28 CommunicationControl Externally 0x2E WriteDataByIdentifier Externally 0x31 RoutineControl Externally 0x34 RequestDownload Externally 0x35 RequestUpload Externally 0x36 TransferData Externally 0x37 RequestTransferExit Externally 0x3E TesterPresent Internally 0x85 ControlDTCSetting Internally

([\[SWS\\_DM\\_00309\]](#page-120-0)/IndicateMessage). c*[\(SRS\\_Diag\\_04006\)](#page-13-4)*

<span id="page-38-3"></span>This chapter describes the UDS service processing behavior of the DM.

<span id="page-38-0"></span>**7.2.7 UDS service processing**

[viceClass](#page-153-1). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-38-1"></span>**7.2.7.1 Supported UDS Services**

could be also handled internally.

39 of 172

<span id="page-39-0"></span>**7.2.7.2 Common service processing items**

[Session](#page-130-1) with [id](#page-155-3) matching the given session.

following holds:

[sion](#page-130-1),

c*[\(SRS\\_Diag\\_04006\)](#page-13-4)*

one of the following holds:

c*[\(SRS\\_Diag\\_04005\)](#page-13-5)*

and 8. c*[\(SRS\\_Diag\\_04120\)](#page-14-1)*

*[\(SRS\\_Diag\\_04120\)](#page-14-1)*

40 of 172

ticSecurityLevel,

<span id="page-39-2"></span>This chapter contains rules for service processors, share among multiple services.

**[SWS\_DM\_00410] Check session permission** d A UDS Service request shall be evaluated against session execution permission using the [DiagnosticAccessPer](#page-130-0)[mission](#page-130-0) referenced by the [DiagnosticServiceInstance](#page-153-0) associated to the given request. A session execution permission check is passed if and only if one of the

• there are no [DiagnosticSession](#page-155-2)s referenced in the role of [diagnosticSes-](#page-130-1)

• there exists one [DiagnosticSession](#page-155-2) referenced in the role of [diagnostic-](#page-130-1)

<span id="page-39-1"></span>**[SWS\_DM\_00411] Check security level permission** d A UDS Service request shall be evaluated against security level execution permission using the [DiagnosticAc](#page-130-0)[cessPermission](#page-130-0) referenced by the [DiagnosticServiceInstance](#page-153-0) associated to the given request. A security level execution permission check is passed if and only if

• there are no [DiagnosticSecurityLevel](#page-151-0)s referenced in the role of diagnos-

• there exists one [DiagnosticSecurityLevel](#page-151-0) referenced in the role of diag-

Memory related UDS services (such as 0x34 RequestDownload) use the request parameter addressAndLengthFormatIdentifier to identify the number of bytes transmitted on the bus for memory address and size. Regardless of the wire representation of address and length information, within the DM and external service processors all ad-

<span id="page-39-3"></span>**[SWS\_DM\_00129] Supported addressAndLengthFormatIdentifier** d The [DM](#page-7-4) shall support for each nibble of the addressAndLengthFormatIdentifier a value between 1

<span id="page-39-4"></span>**[SWS\_DM\_00130] Not supported addressAndLengthFormatIdentifier** d The [DM](#page-7-4) shall send the negative response 0x31 (requestOutOfRange), if an addressAndLength-FormatIdentifier with a value outside the range between 1 and 8 is received. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

nosticSecurityLevel with id matching the given security level.

dresses and data length information are mapped to a uint64 datatype.

<span id="page-40-0"></span>**7.2.7.3 Service 0x10 – DiagnosticSessionControl**

<span id="page-40-7"></span>sions in the server.

<span id="page-40-8"></span>see Chapter [7.2.3.](#page-26-0)

*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

41 of 172

1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04198\)](#page-17-6)*

ported). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

The UDS service DiagnosticSessionControl is used to enable different diagnostic ses-

**[SWS\_DM\_00226] Support of UDS service DiagnosticSessionControl** d The [DM](#page-7-4) shall provide the UDS service 0x10 DiagnosticSessionControl according to ISO 14229-

<span id="page-40-3"></span>**[SWS\_DM\_00227] Check for supported sessions** d If the Subfunction addressed by the DiagnosticSessionControl according to [\[SWS\\_DM\\_00226\]](#page-40-7) is not supported by the configuration, i.e., there is no [DiagnosticSession](#page-155-2) configured with [id](#page-155-3) matching the requested Subfunction value, the [DM](#page-7-4) shall return a NRC 0x12 (SubfunctionNotSup-

In the context of parallel clients, a DiagnosticSessionControl may lead to negative responses even for supported Subfunctions with positive permission checks, for details

**[SWS\_DM\_00228] Switch to requested Diagnostic Session** d On positive evaluation of a DiagnosticSessionControl request, the [DM](#page-7-4) shall switch the internal representation of Diagnostic Sessions to the [DiagnosticSession](#page-155-2) with [id](#page-155-3) matching the requested Subfunction value, and shall set new timing parameters according to the associated

<span id="page-40-9"></span>**[SWS\_DM\_00248] Notification about session change** d If [DM](#page-7-4) did successfully change the session of a conversation, it shall update the field activityStatus of provided service DiagnosticConversation (see [Service Interfaces - Diagnostic](#page-92-2)

<span id="page-40-4"></span>**[SWS\_DM\_00234] Support of UDS service ECUReset** d The [DM](#page-7-4) shall provide the

<span id="page-40-5"></span>**[SWS\_DM\_00235] ECUReset service processing** d The [DM](#page-7-4) shall call the method Service of the interface GenericUDSService to process an ECU-Reset. c

<span id="page-40-2"></span>**[SWS\_DM\_00268] EcuReset positive response processing before reset** d If the external processor did NOT raise an ApplicationError, the [DM](#page-7-4) shall return a positive response before the actual reset, in case the parameter [DiagnosticEcuReset-](#page-138-0)[Class](#page-138-0).[respondToReset](#page-138-1) is present and set to [DiagnosticResponseToEcuRe-](#page-149-0)

<span id="page-40-6"></span>**[SWS\_DM\_00360] EcuReset positive response processing after reset** d If the external processor did NOT raise an ApplicationError, the [DM](#page-7-4) shall return a positive response after the actual reset if NotifyReestablishment method [\(](#page-138-0)see [\[SWS\\_DM\\_00326\]](#page-122-3)) is called, in case the parameter [DiagnosticEcuReset-](#page-138-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[UDS](#page-8-0) service 0x11 ECUReset according to ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

parameters [p2ServerMax](#page-155-0) and [p2StarServerMax](#page-155-1). c*[\(SRS\\_Diag\\_04198\)](#page-17-6)*

[Conversation\)](#page-92-2) accordingly. c*[\(SRS\\_Diag\\_04208\)](#page-17-7)*

[setEnum](#page-149-0).[respondBeforeReset](#page-149-1). c*[\(SRS\\_Diag\\_04019\)](#page-13-6)*

<span id="page-40-1"></span>**7.2.7.4 Service 0x11 – ECUReset**

[Class](#page-138-0).[respondToReset](#page-138-1) is present and set to [DiagnosticResponseToEcuRe-](#page-149-0)

Note: The information that the reset shall be transmitted after the NotifyReestablishment method (see [\[SWS\\_DM\\_00326\]](#page-122-3)) is called can be stored by a flag in non-volatile

**[SWS\_DM\_00361] EcuReset application error processing** d If the external processor did raise an ApplicationError, the [DM](#page-7-4) shall return immediately a negative response with the given NRC code in ApplicationError. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-41-7"></span>**[SWS\_DM\_00269] Reaction on Unsupported Subfunction** d The [DM](#page-7-4) shall send a negative response 0x12 (SubfunctionNotSupported), if the requested subfunction value is neither in range of default subfunction values (requestType, see ISO 14229- 1[\[1\]](#page-9-2)) nor in range of the configured [DiagnosticEcuReset](#page-137-0).[customSubFunction-](#page-137-1)

<span id="page-41-3"></span>The UDS service ClearDiagnosticInformation is used to clear the ECUs fault memory.

**[SWS\_DM\_00090] Support of UDS service ClearDiagnosticInformation** d The DM shall provide the UDS service 0x14 ClearDiagnosticInformation according to ISO

<span id="page-41-1"></span>**[SWS\_DM\_00091] Evaluation of ClearDiagnosticInformation parameters** d The DM shall determine the [DTC group](#page-8-12) or single [DTC](#page-7-5) to clear from the 'groupOfDTC'

**[SWS\_DM\_00092] Parameter range check for groupOfDTC request parameter** d The DM shall reply with an NRC 0x31 (RequestOutOfRange) if the requested 'groupOfDTC' has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-67-5) or configured DTC by [DiagnosticTroubleCodeUds](#page-157-0).[udsDtc-](#page-158-0)

<span id="page-41-5"></span>**[SWS\_DM\_00113] Positive response for UDS service 0x14** d If DM has cleared the requested 'groupOfDTC', the DM shall send a positive response. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

The DTC clearing behavior is described in detail in chapter [7.3.4.6.](#page-71-0) It consists of resetting the DTC status and deleting snapshot records and extended data records.

<span id="page-41-6"></span>**[SWS\_DM\_00114] Limitation to one simultaneous DTC clear operation** d If a DTC clear operation is already in progress, the [DM](#page-7-4) shall deny an UDS request 0x14 and

<span id="page-41-4"></span>**[SWS\_DM\_00115] Memory error handling while clearing DTCs** d The DM shall return a negative response NRC 0x72 (generalProgrammingFailure) if it encounters a

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

send a negative response 0x22 (conditionsNotCorrect). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

error in the non-volatile memory while clearing the DTCs. c*[\(SRS\\_Diag\\_04180\)](#page-16-2)*

<span id="page-41-2"></span>parameter the UDS request. c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04117\)](#page-14-2)*

[setEnum](#page-149-0).[respondAfterReset](#page-149-2). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

[Number](#page-137-1) in the ECU. (see [7.2.4.2\)](#page-33-1). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-41-0"></span>**7.2.7.5 Service 0x14 – ClearDiagnosticInformation**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04196\)](#page-16-1)*

[Value](#page-158-0). c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-41-8"></span>memory.

42 of 172

The definition of a failure of the non-volatile memory is hardware and project specific. In general if the clear DTC operation could not delete the snapshot records, extended data records and if it could not reset the DTC status byte because the underlying storage system reported and error, a non-volatile memory error can be assumed.

<span id="page-42-0"></span>**[SWS\_DM\_00122] UDS response behavior on not allowed clear operations** d If a DTC clear operation is requested and the DTC clear operation shall clear a DTC with a forbidden clear allowance according to [\[SWS\\_DM\\_00118\]](#page-72-1), the DM shall send a

• it was requested to clear a single DTC and the DTC could not be cleared accord-

• it was requested to clear a DTC group and all the DTCs of the DTC group could

(This doesn't apply when one or more DTC are allowed to be cleared.)

<span id="page-42-1"></span>**[SWS\_DM\_00159] Allow only to clear [GroupOfAllDTCs](#page-9-8)** d If the configuration [DiagnosticCommonProps](#page-132-0).[clearDtcLimitation](#page-132-2) is set to [clearAllDtcs](#page-131-0), the DM shall only allow to clear all DTCs via the [GroupOfAllDTC](#page-9-8) as defined in [\[SWS\\_DM\\_00065\]](#page-67-2). In case a different value is given in groupOfDTC request parameter, the DM shall return a negative response 0x31 (RequestOutOfRange). c

<span id="page-42-2"></span>**[SWS\_DM\_00160] Allow to clear single [DTCs](#page-7-5)** d If the configuration [Diagnostic-](#page-132-0)[CommonProps](#page-132-0).[clearDtcLimitation](#page-132-2) is set to [allSupportedDtcs](#page-131-1), the DM shall allow to clear single DTCs or DTCGroups. [\[SWS\\_DM\\_00092\]](#page-41-2) defines the possible and

<span id="page-42-3"></span>**[SWS\_DM\_00161] Negative response on not supported GroupOfDTC parameter** d If the DM is requested to clear a DTC or groupOfDTC different to GroupOfAllDTCs and the DM shall only clear GroupOfAllDTCs according to [\[SWS\\_DM\\_00148\]](#page-69-6), the DM shall return a negative response 0x31 (RequestOutOfRange). c*[\(SRS\\_Diag\\_04180,](#page-16-2)*

<span id="page-42-4"></span>**[SWS\_DM\_00162] Point in time for positive response for ClearDTC** d The DM shall send a positive response for a ClearDiagnosticInformation service after all memory is cleared in the server. This is regardless how the DM memory is organized (splitted,

<span id="page-42-5"></span>**[SWS\_DM\_00163] Definition of a failed clear operation with event clear allowed and event combination** d If it is requested to clear a single DTC and multiple [Diag](#page-143-0)[nosticEventToTroubleCodeUdsMapping](#page-143-0) referencing this [DiagnosticEvent-](#page-143-0)[ToTroubleCodeUdsMapping](#page-143-0).[troubleCodeUds](#page-143-1) the DM shall send a negative response 0x22 (conditionsNotCorrect) if one event forbids the clearance of the DTC ac-

**[SWS\_DM\_00164] Definition of a failed clear operation with event clear allowed and clearing a group of DTCs** d If it is requested to clear a group of DTCs, the DM

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

volatile, non-volatile). c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-42-6"></span>cording to [\[SWS\\_DM\\_00125\]](#page-72-6). c*[\(SRS\\_Diag\\_04180\)](#page-16-2)*

negative response 0x22 (conditionsNotCorrect) in the following situations:

not be cleared according to [\[SWS\\_DM\\_00118\]](#page-72-1)

ing to [\[SWS\\_DM\\_00118\]](#page-72-1)

refused values. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

*[SRS\\_Diag\\_04196\)](#page-16-1)*

43 of 172

shall send a negative response 0x22 (conditionsNotCorrect) if all DTCs of that group of DTC forbid the clearance according to [\[SWS\\_DM\\_00163\]](#page-42-5) or [\[SWS\\_DM\\_00125\]](#page-72-6). c

According to [\[SWS\\_DM\\_00090\]](#page-41-3) the DM implements an ISO 14229-1[\[1\]](#page-9-2) compatible UDS service ClearDiagnosticInformation. This implies a limitation that only the primary fault memory can be cleared using this UDS service. To provide means to clear the user-defined fault memories, the DM prospectively implements an agreed proposal by ISO 14229-1 to allow clearance of used defined fault memories. The proposal can be found in the ISO 14229 document: "02\_ISO\_14229-1\_Comments-Summary\_2016-09- 13.docx". Until the next final release of ISO 14229-1[\[1\]](#page-9-2) containing this extension, the

DM will implement this proposed extension in the way described in this chapter.

The clearance of a user-defined fault memory has the same behavior as the clearing of the primary fault memory. All requirements that are provided to clear the primary fault memory also apply to a clear of a user-defined fault memory. So finally it is a pure

**[SWS\_DM\_00193] Support of a user-defined fault memory clear request** d If the DM receives a an UDS service 0x14 ClearDiagnosticInformation with a length of 5 bytes, the DM shall interpret this request as a request to clear user-defined fault mem-

<span id="page-43-2"></span>**[SWS\_DM\_00194] Definition of the user-defined fault memory number for Clear-DiagnosticInformation** d If the DM receives an UDS request to clear user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-43-1), the DM shall get the number of user-defined fault memory to be cleared from the fifth byte in the request. c*[\(SRS\\_Diag\\_04197\)](#page-17-8)*

<span id="page-43-3"></span>**[SWS\_DM\_00195] Clearing a user-defined memory** d If the DM is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-43-1) and an [Diagnos](#page-146-0)[ticMemoryDestinationUserDefined](#page-146-0).[memoryId](#page-146-1) exists with the requested userdefined memory number according to [\[SWS\\_DM\\_00194\]](#page-43-2), the DM shall clear the re-

For details about the fault memory clearing process please also refer to chapter

**[SWS\_DM\_00208] Validation of the requested user-defined memory number** d If the DM is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-43-1) and no [DiagnosticMemoryDestinationUserDefined](#page-146-0).[mem](#page-146-1)[oryId](#page-146-1) exists with the requested user-defined memory number according to [\[SWS\\_DM\\_00194\]](#page-43-2), the DM shall return a NRC 0x31 (RequestOutOfRange). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

quested user-defined fault memory. c*[\(SRS\\_Diag\\_04197\)](#page-17-8)*

*[\(SRS\\_Diag\\_04180\)](#page-16-2)*

<span id="page-43-1"></span>extension.

<span id="page-43-4"></span>[7.3.4.6.](#page-71-0)

44 of 172

*[\(SRS\\_Diag\\_04197\)](#page-17-8)*

ory. c*[\(SRS\\_Diag\\_04197\)](#page-17-8)*

<span id="page-43-0"></span>**7.2.7.5.1 Clearing user-defined fault memory**

<span id="page-44-0"></span>**7.2.7.6 Service 0x19 – ReadDTCInformation**

*[SRS\\_Diag\\_04067\)](#page-13-9)*

*[SRS\\_Diag\\_04067\)](#page-13-9)*

45 of 172

Some [UDS](#page-8-0) responses for the Service "0x19 – ReadDTCInformation" use the parameter "DTCFormatIdentifier" as part of the response PDU. The DM obtains the value used from the global configuration item [DiagnosticCommonProps](#page-132-0).[typeOfDtcSup-](#page-133-1)

**[SWS\_DM\_00062] Mapping between ISO 14229-1[\[1\]](#page-9-2) and Autosar Diagnostic Extract Template [\[2\]](#page-10-3) of the DTCFormatIdentifier** d If a positive response for service 0x19 with the ISO 14229-1[\[1\]](#page-9-2) parameter "DTCFormatIdentifier" is sent, the DM shall derive the value from [DiagnosticCommonProps](#page-132-0).[typeOfDtcSup](#page-133-1)[ported](#page-133-1) applying the following mapping rule: c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5)*

<span id="page-44-5"></span>**[SWS\_DM\_00244] Support of UDS service ReadDTCInformation, Subfunction 0x01** d The [DM](#page-7-4) shall support Subfunction 0x01 (reportNumberOfDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCIn](#page-148-0)[formation](#page-148-0) of [category](#page-161-0) 'REPORT\_NUMBER\_OF\_DTC\_BY\_STATUS\_MASK'. c

**[SWS\_DM\_00061] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCByStatusMask** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCByStatusMask, the DM shall set the response PDU "DTCFormatIdentifier" according to the mapping of

<span id="page-44-6"></span>**[SWS\_DM\_00245] Support of UDS service ReadDTCInformation, Subfunction 0x02** d The [DM](#page-7-4) shall support Subfunction 0x02 (reportDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-148-0) of [cate](#page-161-0)[gory](#page-161-0) 'REPORT\_DTC\_BY\_STATUS\_MASK'. c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-44-4"></span>[ported](#page-133-1). To provide the correct UDS values, the following mapping is used:

[typeOfDtcSupported](#page-133-1) "DTCFormatIdentifier"

<span id="page-44-1"></span>**7.2.7.6.1 SF 0x01 – reportNumberOfDTCByStatusMask**

<span id="page-44-3"></span>*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

[\[SWS\\_DM\\_00062\]](#page-44-4). c*[\(SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

<span id="page-44-2"></span>**7.2.7.6.2 SF 0x02 – reportDTCByStatusMask**

iso11992\_4 0x03 iso14229\_1 0x01 saeJ2012\_da 0x00

<span id="page-45-0"></span>**7.2.7.6.3 SF 0x04 – reportDTCSnapshotRecordByDTCNumber**

*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

<span id="page-45-4"></span>*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157\)](#page-15-5)*

*[\(SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

*[SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

46 of 172

<span id="page-45-3"></span>**7.2.7.6.6 SF 0x14 – reportDTCFaultDetectionCounter**

<span id="page-45-2"></span>**7.2.7.6.5 SF 0x07 – reportNumberOfDTCBySeverityMaskRecord**

<span id="page-45-1"></span>**7.2.7.6.4 SF 0x06 – reportDTCExtDataRecordByDTCNumber**

<span id="page-45-5"></span>**[SWS\_DM\_00246] Support of UDS service ReadDTCInformation, Subfunction 0x04** d The [DM](#page-7-4) shall support Subfunction 0x04 (reportDTCSnapshotRecordBy-DTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInforma](#page-148-0)[tion](#page-148-0) of [category](#page-161-0) 'REPORT\_DTC\_SNAPSHOT\_RECORD\_BY\_DTC\_NUMBER'. c

<span id="page-45-6"></span>**[SWS\_DM\_00370] Support of UDS service ReadDTCInformation, Subfunction 0x06** d The [DM](#page-7-4) shall support Subfunction 0x06 (reportDTCExtDataRecord-ByDTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInforma](#page-148-0)[tion](#page-148-0) of [category](#page-161-0) 'REPORT\_DTC\_EXT\_DATA\_RECORD\_BY\_DTC\_NUMBER'. c

<span id="page-45-8"></span>**[SWS\_DM\_00247] Support of UDS service ReadDTCInformation, Subfunction 0x07** d The [DM](#page-7-4) shall support Subfunction 0x07 (reportNumberOfDTCBySeverity-MaskRecord) of the UDS service 0x19 ReadDTCInformation according to ISO 14229- 1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-148-0) of [category](#page-161-0) 'REPORT\_NUMBER\_OF\_DTC\_BY\_SEVERITY\_MASK\_RECORD'. c

**[SWS\_DM\_00063] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord, the DM shall set the response PDU "DTCFormatIdentifier" according to the mapping of [\[SWS\\_DM\\_00062\]](#page-44-4). c

<span id="page-45-7"></span>**[SWS\_DM\_00371] Support of UDS service ReadDTCInformation, Subfunction 0x14** d The [DM](#page-7-4) shall support Subfunction 0x14 (reportDTCFaultDetection-Counter) of the UDS service 0x19 ReadDTCInformation according to ISO 14229- 1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-148-0) of [category](#page-161-0) 'REPORT\_DTC\_FAULT\_DETECTION\_COUNTER'. c*[\(SRS\\_Diag\\_04180,](#page-16-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-46-0"></span>**7.2.7.6.7 SF 0x17 – reportUserDefMemoryDTCByStatusMask**

*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

<span id="page-46-3"></span>**7.2.7.7 Service 0x22 – ReadDataByIdentifier**

<span id="page-46-7"></span>[DM](#page-7-4) via [DEXT](#page-7-10) parameters.

47 of 172

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-46-4"></span>**[SWS\_DM\_00372] Support of UDS service ReadDTCInformation, Subfunction 0x17** d The [DM](#page-7-4) shall support Subfunction 0x17 (reportUserDefMemory-DTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInforma](#page-148-0)[tion](#page-148-0) of [category](#page-161-0) 'REPORT\_USER\_DEF\_MEMORY\_DTC\_BY\_STATUS\_MASK'. c

<span id="page-46-1"></span>**7.2.7.6.8 SF 0x18 – reportUserDefMemoryDTCSnapshotRecordByDTCNumber**

<span id="page-46-5"></span>**[SWS\_DM\_00373] Support of UDS service ReadDTCInformation, Subfunction 0x18** d The [DM](#page-7-4) shall support Subfunction 0x18 (reportUserDefMemoryDTCSnapshotRecordByDTCNumber) of the UDS service 0x19 Read-DTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-148-0) of [category](#page-161-0) 'RE-PORT\_USER\_DEF\_MEMORY\_DTC\_SNAPSHOT\_RECORD\_BY\_DTC\_NUMBER'. c

<span id="page-46-2"></span>**7.2.7.6.9 SF 0x19 – reportUserDefMemoryDTCExtDataRecordByDTCNumber**

<span id="page-46-6"></span>**[SWS\_DM\_00374] Support of UDS service ReadDTCInformation, Subfunction 0x19** d The [DM](#page-7-4) shall support Subfunction 0x19 (reportUserDefMemoryDTCExtDataRecordByDTCNumber) of the UDS service 0x19 Read-DTCInformation according to ISO 14229-1[\[1\]](#page-9-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-148-0) of [category](#page-161-0) 'RE-PORT\_USER\_DEF\_MEMORY\_DTC\_EXT\_DATA\_RECORD\_BY\_DTC\_NUMBER'. c

The processing of a UDS Service ReadDataByIdentifier (0x22) is described in ISO 14229-1[\[1\]](#page-9-2), see in particular the evaluation sequence in Figure 15. On processing, the [DM](#page-7-4) needs to perform various checks. The following requirements determine the relation between the input data to be checked and the configuration provided to the

**[SWS\_DM\_00170] Realisation of UDS service 0x22 ReadDataByIdentifier** d The [DM](#page-7-4) shall implement the diagnostic service 0x22 ReadDataByIdentifier according to ISO

<span id="page-46-8"></span>**[SWS\_DM\_00412] Check requested number of DataIdentifiers** d On reception of the UDS Service ReadDataByIdentifier (0x22), the [DM](#page-7-4) shall check the number of

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

the requested DataIdentifiers against the configuration parameter [maxDidToRead](#page-149-3). c

**[SWS\_DM\_00409] Check supported DataIdentifier** d On reception of the UDS Service ReadDataByIdentifier (0x22), a requested DataIdentifier shall be considered as supported if and only if there exists a [DiagnosticDataIdentifier](#page-135-1) with [id](#page-129-0) matching the DataIdentifier and this [DiagnosticDataIdentifier](#page-135-1) is referenced by a [Di-](#page-148-1)

**[SWS\_DM\_00413] Check supported DataIdentifier in active session** d On reception of the UDS Service ReadDataByIdentifier (0x22), a requested DataIdentifier shall be considered as supported in active session if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00409\]](#page-47-5) and the active session passes the execution

<span id="page-47-7"></span>**[SWS\_DM\_00414] Check supported DataIdentifier on active security level** d On reception of the UDS Service ReadDataByIdentifier (0x22), a requested DataIdentifier shall be considered as supported on active security level if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00409\]](#page-47-5) and the active security level passes the

<span id="page-47-2"></span>**[SWS\_DM\_00408] Retrieving data for requested DataIdentifier** d On reception of the UDS Service ReadDataByIdentifier (0x22), the [DM](#page-7-4) shall retrieve the data for a DataIdentifier according to its configuration as described in [\[SWS\\_DM\\_00401\]](#page-79-1), [\[SWS\\_DM\\_00402\]](#page-79-2), [\[SWS\\_DM\\_00403\]](#page-79-3), [\[SWS\\_DM\\_00404\]](#page-79-4). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

<span id="page-47-3"></span>**[SWS\_DM\_00177] Reaction on ApplicationError** d On reception of the UDS Service ReadDataByIdentifier (0x22), if [DM](#page-7-4) requests data via an [AA](#page-7-9) and this [AA](#page-7-9) raises an ApplicationError typed as UDSServiceFailed, then [DM](#page-7-4) shall abort service processing and return a negative response with the value of the errorContext of type [UDSResponseCodeType](#page-85-4) associated to UDSServiceFailed. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

Note: If multiple DataIdentifer are requested within one ReadDataByIdentifier request, [\[SWS\\_DM\\_00177\]](#page-47-3) might result in a deviation from ISO 14229-1[\[1\]](#page-9-2) in case the [AA](#page-7-9) raises an ApplicationError of type UDSServiceFailed with errorContext set to NRC 0x31. According to ISO 14229-1[\[1\]](#page-9-2), chapter 10.2, a tester expects to receive NRC 0x31 only in case **none** of the requested DataIdentifier are supported. Handling of ApplicationErrors as described in [\[SWS\\_DM\\_00177\]](#page-47-3) might lead to NRC 0x31 on processing one of the requested DataIdentfier without checking the other requested

<span id="page-47-1"></span>**[SWS\_DM\_00236] Realization of UDS service 0x27 SecurityAccess** d The [DM](#page-7-4) shall implement the diagnostic service 0x27 SecurityAccess according to ISO 14229-1[\[1\]](#page-9-2). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

execution permission check as per [\[SWS\\_DM\\_00411\]](#page-39-1). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

<span id="page-47-6"></span>[agnosticReadDataByIdentifier](#page-148-1). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

permission check as per [\[SWS\\_DM\\_00410\]](#page-39-2). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

<span id="page-47-5"></span>*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

DataIdentifier.

48 of 172

<span id="page-47-0"></span>**7.2.7.8 Service 0x27 – SecurityAccess**

<span id="page-47-4"></span>*[\(SRS\\_Diag\\_04196,](#page-16-1) [SRS\\_Diag\\_04005\)](#page-13-5)*

**[SWS\_DM\_00249] Checking Supported Subfunction for RequestSeed** d The [DM](#page-7-4) shall call [GetSeed](#page-103-1) when the requested subfunction value (access type) is similar to the value of the instance of [DiagnosticSecurityAccess](#page-150-0) with [requestSeedId](#page-150-1). c

<span id="page-48-1"></span>**[SWS\_DM\_00362] Checking Supported Subfunction for CompareKey** d The [DM](#page-7-4) shall call [CompareKey](#page-103-2) when the requested subfunction value (access type) - 1 (to get the corresponding requestSeed) is similar to the value of instance of [DiagnosticSe-](#page-150-0)

<span id="page-48-0"></span>**[SWS\_DM\_00363] Unsupported Subfunction** d If the requested subfunction value is not configured (no instances of [DiagnosticSecurityAccess](#page-150-0) with [request-](#page-150-1)[SeedId](#page-150-1), as well as the corresponding CompareKey values), a negative response 0x12 (SubfunctionNotSupported) shall be returned. (SubFunction not supported). c

<span id="page-48-2"></span>**[SWS\_DM\_00250] Notification about security-level change** d If [DM](#page-7-4) did successfully change the security-level of a conversation, it shall update the diagnostic-Session of [Status](#page-93-0) field of provided service DiagnosticConversation (see [Ser](#page-92-2)[vice Interfaces - DiagnosticConversation\)](#page-92-2) accordingly. Whether a security level is applicable by the [DiagnosticSecurityAccess](#page-150-0) is defined by [securityLevel](#page-151-1). c

**[SWS\_DM\_00270] Counting of attempts to change security level** d The [DM](#page-7-4) module shall count the number of failed attempts to change a requested security level. The Counter shall be reset if the security level change has passed successfully. c

**[SWS\_DM\_00271] Evaluate the number of failed security level change attempts** d The [DM](#page-7-4) shall compare the number of failed [DiagnosticSecurityLevel](#page-151-0) changes

If the number of failed attempts is below the threshold value [numFailedSecurity-](#page-151-2)[Access](#page-151-2) the [DM](#page-7-4) module shall send a negative response with [NRC](#page-8-13) 0x35 (InvalidKey). If the number of failed attempts reaches the threshold value [numFailedSecurity-](#page-151-2)[Access](#page-151-2) the [DM](#page-7-4) module shall start a delay timer configured with value [security-](#page-151-3)[DelayTime](#page-151-3) (see [\[SWS\\_DM\\_00272\]](#page-48-5)) and send a negative response with [NRC](#page-8-13) 0x36

In both cases a [DiagnosticSecurityLevel](#page-151-0) change must not be done if the attempt

The delay timer represents the required minimum time between security access attempts, after one time negative response with [NRC](#page-8-13) 0x36 (exceededNumberOfAttempts)

**[SWS\_DM\_00272] Expiration of the delay timer** d As long as the delay timer (see [\[SWS\\_DM\\_00271\]](#page-48-4)) configured with threshold value [securityDelayTime](#page-151-3) has not expired, all requests for [DiagnosticSecurityLevel](#page-151-0) change with subfunction value (access type) requestSeed shall be responded with [NRC](#page-8-13) 0x37 (requiredTimeDelayNo-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

with threshold value [numFailedSecurityAccess](#page-151-2) after each failed attempt.

[curityAccess](#page-150-0) with [requestSeedId](#page-150-1). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-48-3"></span>*[\(SRS\\_Diag\\_04208\)](#page-17-7)*

<span id="page-48-4"></span>*[\(SRS\\_Diag\\_04208\)](#page-17-7)*

<span id="page-48-5"></span>was sent out.

49 of 172

(exceededNumberOfAttempts).

failed before. c*[\(SRS\\_Diag\\_04208\)](#page-17-7)*

tExpired).

c*[\(SRS\\_Diag\\_04208\)](#page-17-7)*

*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-49-4"></span>[DM](#page-7-4) via [DEXT](#page-7-10) parameters.

50 of 172

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-49-0"></span>**7.2.7.9 Service 0x28 – CommunicationControl**

ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

cation control service. c*[\(SRS\\_Diag\\_04169\)](#page-15-6)*

<span id="page-49-1"></span>**7.2.7.10 Service 0x2E – WriteDataByIdentifier**

<span id="page-49-9"></span>[agnosticWriteDataByIdentifier](#page-158-1). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

tionError. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-49-3"></span>**[SWS\_DM\_00140] Realisation of UDS service 0x28 CommunicationControl** d The [DM](#page-7-4) shall implement the diagnostic service 0x28 CommunicationControl according to

<span id="page-49-7"></span>**[SWS\_DM\_00252] Reaction on Unsupported Subfunction** d The [DM](#page-7-4) shall check, whether the Subfunction addressed by the CommunicationControl is supported by an existing [DiagnosticComControl](#page-131-2).[category](#page-161-0) in the configuration and allow further processing. If the Subfunction addressed by the CommunicationControl is not supported by an existing [DiagnosticComControl](#page-131-2).[category](#page-161-0) in the configuration a negative response 0x12 (SubfunctionNotSupported) shall be returned. c

<span id="page-49-2"></span>**[SWS\_DM\_00197] Communication control service processing** d The DM shall call the method Service of the interface GenericUDSService to process a communi-

<span id="page-49-5"></span>**[SWS\_DM\_00198] Negative Response processing** d If at least one of the external processors raised an ApplicationError of type UDSServiceFailed, the [DM](#page-7-4) shall return a negative response with the value of the errorContext of the Applica-

<span id="page-49-6"></span>**[SWS\_DM\_00199] Positive Response processing** d If none of the external processors did raise an ApplicationError, the [DM](#page-7-4) shall return a positive response. c

The processing of a UDS Service WriteDataByIdentifier (0x2E) is described in ISO 14229-1[\[1\]](#page-9-2), see in particular the evaluation sequence in Figure 21. On processing, the [DM](#page-7-4) needs to perform various checks. The following requirements determine the relation between the input data to be checked and the configuration provided to the

**[SWS\_DM\_00186] Realisation of UDS service 0x2E WriteDataByIdentifier** d The [DM](#page-7-4) shall implement the diagnostic service 0x2E WriteDataByIdentifier according to ISO

<span id="page-49-8"></span>**[SWS\_DM\_00415] Check supported DataIdentifier** d On reception of the UDS Service WriteDataByIdentifier (0x2E), a requested DataIdentifier shall be considered as supported if and only if there exists a [DiagnosticDataIdentifier](#page-135-1) with [id](#page-129-0) matching the DataIdentifier and this [DiagnosticDataIdentifier](#page-135-1) is referenced by a [Di-](#page-158-1)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**[SWS\_DM\_00416] Check supported DataIdentifier in active session** d On reception of the UDS Service WriteDataByIdentifier (0x2E), a requested DataIdentifier shall be considered as supported in active session if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00415\]](#page-49-8) and the active session passes the execution

<span id="page-50-8"></span>**[SWS\_DM\_00417] Check supported DataIdentifier on active security level** d On reception of the UDS Service WriteDataByIdentifier (0x2E), a requested DataIdentifier shall be considered as supported on active security level if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00415\]](#page-49-8) and the active security level passes the

<span id="page-50-1"></span>**[SWS\_DM\_00418] Writing data for requested DataIdentifier** d On reception of the UDS Service WriteDataByIdentifier (0x2E), the [DM](#page-7-4) shall write the data for a DataIdentifier according to its configuration as described in [\[SWS\\_DM\\_00405\]](#page-80-1),

<span id="page-50-5"></span>**[SWS\_DM\_00419] Reaction on ApplicationError** d On reception of the UDS Service WriteDataByIdentifier (0x2E), if [DM](#page-7-4) processes data via an [AA](#page-7-9) and this [AA](#page-7-9) raises an ApplicationError typed as UDSServiceFailed, then [DM](#page-7-4) shall abort service processing and return a negative response with the value of the errorContext of type [UDSResponseCodeType](#page-85-4) associated to UDSServiceFailed. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-50-2"></span>**[SWS\_DM\_00201] Realisation of UDS service 0x31 RoutineControl** d The [DM](#page-7-4) shall implement the diagnostic service 0x31 RoutineControl according to ISO 14229-1[\[1\]](#page-9-2) for subFunctions startRoutine, stopRoutine and requestRoutineResults. c

**[SWS\_DM\_00202] Check for Supported RoutineIdentifier and Reaction** d The [DM](#page-7-4) shall check, whether the RoutineIdentifier addressed by the RoutineControl is supported by an existing [DiagnosticRoutine](#page-149-4) with a matching [id](#page-149-5) in the configuration. If the RoutineIdentifier addressed by the RoutineControl is not supported a negative response with NRC 0x31 (requestOutOfRange) shall be returned. c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

<span id="page-50-7"></span>**[SWS\_DM\_00203] Check for Supported Subfunction and Reaction** d The [DM](#page-7-4) shall check, whether the Subfunction addressed by the RoutineControl is supported by checking the existence of the corresponding attributes [start](#page-150-2) or [stop](#page-150-3) or [requestRe](#page-149-6)[sult](#page-149-6) in the related [DiagnosticRoutine](#page-149-4) configuration. If the Subfunction addressed by the RoutineControl is not supported by the configuration a negative response NRC

<span id="page-50-3"></span>**[SWS\_DM\_00210] RoutineControl startRoutine processing** d The [DM](#page-7-4) shall call the method [Start](#page-100-1) of the interface RoutineService (see [8.2.1.6\)](#page-100-0) to process the sub-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0x12 (SubfunctionNotSupported) shall be returned. c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

execution permission check as per [\[SWS\\_DM\\_00411\]](#page-39-1). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

permission check as per [\[SWS\\_DM\\_00410\]](#page-39-2). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

[\[SWS\\_DM\\_00406\]](#page-80-2), [\[SWS\\_DM\\_00407\]](#page-80-3). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

<span id="page-50-0"></span>**7.2.7.11 Service 0x31 – RoutineControl**

<span id="page-50-4"></span>function startRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-50-6"></span>*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

51 of 172

**[SWS\_DM\_00211] RoutineControl requestRoutineResults processing** d The [DM](#page-7-4) shall call the method [RequestResults](#page-101-0) of the interface RoutineService (see [8.2.1.6\)](#page-100-0) to process the subfunction requestRoutineResults. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-51-10"></span>**[SWS\_DM\_00212] RoutineControl stopRoutine processing** d The [DM](#page-7-4) shall call the method [Stop](#page-101-1) of the interface RoutineService (see [8.2.1.6\)](#page-100-0) to process the subfunc-

<span id="page-51-3"></span>**[SWS\_DM\_00128] Realisation of UDS service 0x34 RequestDownload** d The [DM](#page-7-4) shall implement the diagnostic service 0x34 RequestDownload according to ISO

<span id="page-51-7"></span>**[SWS\_DM\_00131] Request download service processing** d The DM shall call the method Service of the interface GenericUDSService to process a request down-

<span id="page-51-8"></span>**[SWS\_DM\_00134] Realisation of UDS service 0x35 RequestUpload** d The [DM](#page-7-4) shall implement the diagnostic service 0x35 RequestUpload according to ISO 14229-1[\[1\]](#page-9-2). c

**[SWS\_DM\_00136] Request upload service processing** d The DM shall call the method Service of the interface GenericUDSService to process a request upload

<span id="page-51-9"></span>**[SWS\_DM\_00137] Realisation of UDS service 0x36 TransferData** d The [DM](#page-7-4) shall implement the diagnostic service 0x36 TransferData according to ISO 14229-1[\[1\]](#page-9-2). c

**[SWS\_DM\_00138] Transfer data service processing** d The DM shall call the method Service of the interface GenericUDSService to process a transfer data service. c

ISO 14229-1[\[1\]](#page-9-2) provides a service 0x36 specific NRC evaluation sequence. This sequence has checks that in rotating order needs to be done by the DM and by the service processor itself. Therefore before actually running the service processor, the service processor needs means to do a certain verification step. As the GenericUDSService has only one single method this is not possible for the GenericUDSService. As a result of this, the entire service specific NRC handling is inside the GenericUDSSer-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

tion stopRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

load service. c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-51-4"></span>*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-51-5"></span>*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

*[\(SRS\\_Diag\\_04033\)](#page-13-10)*

<span id="page-51-6"></span>vice for service 0x36.

52 of 172

service. c*[\(SRS\\_Diag\\_04033\)](#page-13-10)*

<span id="page-51-1"></span>**7.2.7.13 Service 0x35 – RequestUpload**

<span id="page-51-2"></span>**7.2.7.14 Service 0x36 – TransferData**

<span id="page-51-0"></span>**7.2.7.12 Service 0x34 – RequestDownload**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196,](#page-16-1) [SRS\\_Diag\\_04033\)](#page-13-10)*

**[SWS\_DM\_00139] Transfer data service validation** d The DM shall realize all service specific [NRC](#page-8-13) validation with the GenericUDSService of the service processors. c

<span id="page-52-9"></span>**[SWS\_DM\_00141] Realisation of UDS service 0x37 RequestTransferExit** d The [DM](#page-7-4) shall implement the diagnostic service 0x37 RequestTransferExit according to ISO

<span id="page-52-3"></span>**[SWS\_DM\_00142] Transfer data service processing** d The [DM](#page-7-4) shall call the method Service of the interface GenericUDSService to process a transfer data service. c

**[SWS\_DM\_00143] Transfer data service validation** d The [DM](#page-7-4) shall realize all service specific [NRC](#page-8-13) validation with the GenericUDSService of the service processors. c

<span id="page-52-8"></span>**[SWS\_DM\_00126] Realisation of UDS service 0x3E TesterPresent** d The [DM](#page-7-4) shall internally implement the diagnostic service 0x3E TesterPresent according to ISO

The UDS service ControlDTCSetting is used by a client to stop or resume the updating

**[SWS\_DM\_00229] Support of UDS service ControlDTCSetting** d The [DM](#page-7-4) shall provide the UDS service 0x85 ControlDTCSetting according to ISO 14229-1[\[1\]](#page-9-2). c

<span id="page-52-10"></span>**[SWS\_DM\_00230] Check for supported subfunctions** d If the Subfunction addressed by the ControlDTCSetting according to [\[SWS\\_DM\\_00229\]](#page-52-6) is not supported by the configuration, i.e., there is no [DiagnosticControlDTCSetting](#page-134-0) configured with [dtcSettingParameter](#page-134-1) matching the requested Subfunction value, the [DM](#page-7-4) shall

<span id="page-52-5"></span>**[SWS\_DM\_00231] Invalid value for optional request parameter** d If the [DM](#page-7-4) receives a ControlDTCSetting request with DTCSettingControlOptionRecord != 0xFFFFFF, the [DM](#page-7-4) shall send a NRC 0x31 (RequestOutOfRange). c*[\(SRS\\_Diag\\_04203,](#page-17-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

return a NRC 0x12 (SubfunctionNotSupported). c*[\(SRS\\_Diag\\_04203\)](#page-17-4)*

*[\(SRS\\_Diag\\_04033\)](#page-13-10)*

<span id="page-52-4"></span>*[\(SRS\\_Diag\\_04033\)](#page-13-10)*

*[\(SRS\\_Diag\\_04033\)](#page-13-10)*

<span id="page-52-0"></span>**7.2.7.15 Service 0x37 – RequestTransferExit**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-52-1"></span>**7.2.7.16 Service 0x3E – TesterPresent**

<span id="page-52-2"></span>**7.2.7.17 Service 0x85 – ControlDTCSetting**

14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04196\)](#page-16-1)*

<span id="page-52-6"></span>of DTC status bits in the server.

<span id="page-52-7"></span>*[SRS\\_Diag\\_04115\)](#page-14-4)*

53 of 172

*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04159\)](#page-15-7)*

**[SWS\_DM\_00232] Support of Subfunction 0x01 (ON)** d The [DM](#page-7-4) shall support ControlDTCSetting with subfunction 0x01 (ON). If the [DM](#page-7-4) receives a ControlDTCSetting with Subfunction 0x01 (ON) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the [DM](#page-7-4) shall enable the storage of all [event](#page-8-2)s and UDS status byte

<span id="page-53-0"></span>**[SWS\_DM\_00233] Support of Subfunction 0x02 (OFF)** d The [DM](#page-7-4) shall support ControlDTCSetting with subfunction 0x02 (OFF). If the [DM](#page-7-4) receives a ControlDTCSetting with Subfunction 0x02 (OFF) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the [DM](#page-7-4) shall disable the storage of all [event](#page-8-2)s and [UDS status](#page-9-9)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

updates. c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04159\)](#page-15-7)*

[byte](#page-9-9) updates. c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04159\)](#page-15-7)*

54 of 172

Diagnostic [events](#page-8-2) are used by applications to report the state of a monitored entity to the [DM](#page-7-4). An [event](#page-8-2) uniquely identifies the monitored entity in the system. The [DM](#page-7-4) receives event notifications from the applications and performs defined actions such as [DTC](#page-7-5) status changes or capturing and storage of extended data records or snapshot records. In other words, events are the input source for the event memory management

DM

**Figure 7.2: Example of diagnostic event usage**

<span id="page-54-3"></span>**[SWS\_DM\_00007] Uniqueness of diagnostic events** d An [event](#page-8-2) is unique within the system and the DM shall only support notifications for a certain [event](#page-8-2) from one single source. The implies that only one application can report a certain [event](#page-8-2) and

<span id="page-54-4"></span>**[SWS\_DM\_00008] Diagnostic event processing interface** d The DM shall provide a service interface DiagnosticEvent (see [Service Interfaces - DiagnosticEvent\)](#page-106-1) per

**[SWS\_DM\_00165] Considering only events referencing an DTC** d The DM shall consider configured events according to [\[SWS\\_DM\\_00008\]](#page-54-4) only if a [DiagnosticEventToTroubleCodeUdsMapping](#page-143-0) exists referencing the event

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

the event reporting interface is explicitly not re-entrant. c*[\(SRS\\_Diag\\_04179\)](#page-16-3)*

<span id="page-54-5"></span>The available [events](#page-8-2) are derived from [DiagnosticEvent](#page-140-2).

configured [event](#page-8-2). c*[\(SRS\\_Diag\\_04179\)](#page-16-3)*

55 of 172

Middleware

Diag\_Event1 Diag\_Event2 Diag\_Event3

Application Application

<span id="page-54-0"></span>**7.3 Event memory management**

<span id="page-54-1"></span>**7.3.1 Diagnostic Events**

<span id="page-54-2"></span>**7.3.1.1 Definition**

unit of the [DM](#page-7-4).

and a [DiagnosticEventToTroubleCodeUdsMapping](#page-143-0).[troubleCodeUds](#page-143-1). c

A diagnostic monitor is a routine running inside an [AA](#page-7-9) entity determining the proper functionality of a component. This monitoring function identifies a specific fault type (e.g. short-circuit to ground, missing signal, etc.) for a monitoring path. A monitoring path represents the physical system or a circuit, that is being monitored (e.g. sensor

In general diagnostic monitors are independent from the DM. Once the ECU is started and initialized they are permanently monitoring a part of the system and reporting the state to the DM. There are use cases where it might not be required to continue to monitor the system part and the monitor could stop it's task until a certain situation

**[SWS\_DM\_00066] Monitor initialization** d The [DM](#page-7-4) shall provide the [InitMonitor](#page-105-2) method of the DiagnosticMonitor service interface to trigger the initialization of diagnostic [monitors](#page-9-10). The event shall be of type [InitMonitorReasonType](#page-90-4) and

<span id="page-55-2"></span>**[SWS\_DM\_00067] Monitor initialization for clearing reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-105-2) event with CLEAR value, in case the [DTC](#page-7-5) mapped to the diagnostic [event](#page-8-2) is cleared via the ClearDTC method of the ClearDTC service interface. c

**[SWS\_DM\_00068] Monitor initialization for operation cycle restart reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-105-2) event with RESTART value, in case the [operation](#page-9-11) [cycle](#page-9-11) of the diagnostic [event](#page-8-2) is (re)started by setting the OperationCycleState

<span id="page-55-4"></span>**[SWS\_DM\_00069] Monitor initialization for enable condition reenabling reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-105-2) event with REENABLED value, in case an enable condition mapped to the diagnostic [event](#page-8-2) is changed to fulfilled and this way

**[SWS\_DM\_00070] Monitor initialization for [DTC](#page-7-5) setting re-enabling reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-105-2) event with REENABLED value, in case [DTC](#page-7-5) setting is re-enabled via the UDS service request ControlDTCSetting - 0x85 (see ISO 14229-

<span id="page-55-6"></span>**[SWS\_DM\_00071] Monitor initialization for storage condition reenabling reason** d The [DM](#page-7-4) shall publish the [InitMonitor](#page-105-2) event with STORAGEREENABLED value, if:

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• a storage condition mapped to the diagnostic [event](#page-8-2) is changed to fulfilled

field of the OperationCycle service interface. c*[\(SRS\\_Diag\\_04186\)](#page-16-5)*

all related enable conditions of the event are fulfilled. c*[\(SRS\\_Diag\\_04186\)](#page-16-5)*

<span id="page-55-5"></span>The detailed description of enable conditions can be found in [7.3.4.3](#page-68-1) chapter.

shall indicate the reason of initialization. c*[\(SRS\\_Diag\\_04185,](#page-16-4) [SRS\\_Diag\\_04186\)](#page-16-5)*

input). Each monitoring path is associated with exactly one diagnostic event.

*[\(SRS\\_Diag\\_04180\)](#page-16-2)*

<span id="page-55-0"></span>**7.3.1.2 Monitors**

<span id="page-55-1"></span>arises.

<span id="page-55-3"></span>*[\(SRS\\_Diag\\_04185\)](#page-16-4)*

1[\[1\]](#page-9-2)). c*[\(SRS\\_Diag\\_04186\)](#page-16-5)*

56 of 172

• all related storage conditions of the [event](#page-8-2) are fulfilled

means to ignore a certain reported event in some situations.

tions were disabled

event status. c*[\(SRS\\_Diag\\_04179\)](#page-16-3)*

• Counter-based debouncing

<span id="page-56-3"></span>events that are debounced by the [DM](#page-7-4).

• Time-based debouncing

c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

<span id="page-56-1"></span>**7.3.1.4 Debouncing**

57 of 172

c*[\(SRS\\_Diag\\_04186\)](#page-16-5)*

<span id="page-56-0"></span>**7.3.1.3 Reporting**

• a FAILED or PASSED status was reported to the [event](#page-8-2) while its storage condi-

Diagnostic events are reported by applications via the method [MonitorAction](#page-105-3) of service interface DiagnosticMonitor. The reported event status is processed by the DM, during the processing the event and DTC status bytes are calculated and DTC related data can be captured and stored in the fault memory. The DM provides also

<span id="page-56-6"></span>**[SWS\_DM\_00168] Availability of DiagnosticMonitor service interfaces** d The [DM](#page-7-4) shall provide a service interface DiagnosticMonitor (see [Service Interfaces -](#page-105-4)

<span id="page-56-5"></span>**[SWS\_DM\_00166] Trigger to process event status** d If [MonitorAction](#page-105-3) of service interface DiagnosticMonitor is called, the [DM](#page-7-4) shall process the reported diagnostic

<span id="page-56-4"></span>**[SWS\_DM\_00167] Ignoring reported events for not started operation cycles** d A new received [MonitorAction](#page-105-3) event of service interface DiagnosticMonitor shall be discarded, if the referenced [DiagnosticOperationCycle](#page-146-2) of this [Diag](#page-140-2)[nosticEvent](#page-140-2) (via [DiagnosticEventToOperationCycleMapping](#page-142-0)) is set to END.

Debouncing of reported [events](#page-8-2) is the capability of the [DM](#page-7-4) to filter out undesirable

<span id="page-56-2"></span>**[SWS\_DM\_00013] Events without debouncing** d If an event is not referenced by any [DiagnosticEventToDebounceAlgorithmMapping](#page-142-1).[diagnosticEvent](#page-142-2), the DM

Monitors will report a [EventStatusByteType](#page-89-3) of PREPASSED or PREFAILED for

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

noise reported by [monitors](#page-9-10). It can be configured on a per event basis.

shall not use a debounce algorithm for this event. c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

There are two kind of different debounce algorithms implemented by the [DM](#page-7-4):

[DiagnosticMonitor\)](#page-105-4) per configured [DiagnosticEvent](#page-140-2). c*[\(SRS\\_Diag\\_04179\)](#page-16-3)*

The detailed description of storage conditions can be found in [7.3.4.4](#page-69-0) chapter.

**[SWS\_DM\_00089] Reporting PREPASSED or PREFAILED for events without assigned debouncing algorithm** d If [MonitorAction](#page-105-3) is called with PREPASSED or PREFAILED for an event without assigned deboucing algorith, the DM shall interpret a reported PREPASSED as PASSED and PREFAILED as FAILED. c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

Counter-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce counter is used. Passed or failed event states for events are calculated by evaluating

<span id="page-57-1"></span>**[SWS\_DM\_00014] Use of counter-based debouncing for events** d A DiagnosticEvent shall be subject to counter-based debouncing if the DiagnosticEvent is referenced in the role [diagnosticEvent](#page-142-2) by a [DiagnosticEvent-](#page-142-1)[ToDebounceAlgorithmMapping](#page-142-1), where the referenced [debounceAlgorithm](#page-142-3) aggregates a [DiagEventDebounceCounterBased](#page-128-2) in the role [debounceAlgorithm](#page-142-3).

<span id="page-57-2"></span>**[SWS\_DM\_00018] Internal debounce counter init and storage** d If [Diagnos](#page-136-1)[ticDebounceAlgorithmProps](#page-136-1).[debounceCounterStorage](#page-136-2) is set to false, the DM shall initialize the event's internal debounce counter to '0' upon startup. If [Di](#page-136-1)[agnosticDebounceAlgorithmProps](#page-136-1).[debounceCounterStorage](#page-136-2) is set to true, the DM shall initialize the event's internal debounce counter to the value stored in non-

**[SWS\_DM\_00017] Calculation of the FDC based on the internal debounce counter** d The [DM](#page-7-4) shall calculate the [FDC](#page-8-14) based on the value and range of the internal

<span id="page-57-4"></span>**[SWS\_DM\_00019] Internal debounce counter incrementation** d The [DM](#page-7-4) shall increment the event's internal debounce counter by the configured step-size value of [Di](#page-128-2)[agEventDebounceCounterBased](#page-128-2).[counterIncrementStepSize](#page-128-3), when the mon-

<span id="page-57-6"></span>**[SWS\_DM\_00024] Qualified failed event using counter-based debouncing** d If the internal debounce counter is greater or equal to [DiagEventDebounceCoun](#page-128-2)[terBased](#page-128-2).[counterFailedThreshold](#page-128-4) the [DM](#page-7-4) shall process the event as FAILED.

<span id="page-57-5"></span>**[SWS\_DM\_00020] Internal debounce counter decrementation** d The [DM](#page-7-4) shall decrement the event's internal debounce counter by the configured step-size value of [DiagEventDebounceCounterBased](#page-128-2).[counterDecrementStepSize](#page-128-5), when the

<span id="page-57-7"></span>**[SWS\_DM\_00025] Qualified passed event using counter-based debouncing** d If [t](#page-128-2)he internal debounce counter is less or equal to [DiagEventDebounceCounter-](#page-128-2)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-57-0"></span>**7.3.1.4.1 Counter-based debouncing**

<span id="page-57-3"></span>volatile memory. c*[\(SRS\\_Diag\\_04124\)](#page-14-6)*

itor reports PREFAILED. c*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

monitor reports PREPASSED. c*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

c*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

58 of 172

configured thresholds of the internal debounce counter.

debounce counter by linear mapping. c*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

[Based](#page-128-2).[counterPassedThreshold](#page-129-1) the [DM](#page-7-4) shall process the event as PASSED. c

**[SWS\_DM\_00021] Direct failed qualification of counter-based events** d If the monitor reports FAILED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-128-2).[counterFailedThreshold](#page-128-4). c

<span id="page-58-3"></span>**[SWS\_DM\_00029] Direct passed qualification of counter-based events** d If the monitor reports PASSED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-128-2).[counterPassedThreshold](#page-129-1). c

**[SWS\_DM\_00022] Debounce counter jump up behavior** d If [DiagEventDe](#page-128-2)[bounceCounterBased](#page-128-2).[counterJumpUp](#page-129-2) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCoun](#page-128-2)[terBased](#page-128-2).[counterJumpUpValue](#page-129-3) if PREFAILED is reported for this event and the current debounce counter value is less than [DiagEventDebounceCounter-](#page-128-2)[Based](#page-128-2).[counterJumpUpValue](#page-129-3). After setting the internal debounce counter to [Di](#page-128-2)[agEventDebounceCounterBased](#page-128-2).[counterJumpUpValue](#page-129-3) the processing accord-

<span id="page-58-2"></span>**[SWS\_DM\_00023] Debounce counter jump down behavior** d If PREPASSED is reported for this event and the current debounce counter value is greater than [Di](#page-128-2)[agEventDebounceCounterBased](#page-128-2).[counterJumpDownValue](#page-129-4) and [counterJump-](#page-128-6)[Down](#page-128-6) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCounterBased](#page-128-2).[counterJumpDownValue](#page-129-4). After setting the internal debounce counter to [DiagEventDebounceCounterBased](#page-128-2).[counter-](#page-129-4)[JumpDownValue](#page-129-4) the processing according to [\[SWS\\_DM\\_00020\]](#page-57-5) shall be done. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

ing to [\[SWS\\_DM\\_00019\]](#page-57-4) shall be done. c*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

<span id="page-58-0"></span>*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

<span id="page-58-1"></span>*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

*[\(SRS\\_Diag\\_04125\)](#page-14-7)*

59 of 172

Failed

0

jump down value

step up

jump up value

<span id="page-59-0"></span>**7.3.1.4.2 Time-based debouncing**

<span id="page-59-1"></span>ing configured thresholds of the internal debounce counter.

jump down

step down

jump up

don't jump jump down

**Figure 7.3: Counter-based debouncing**

<span id="page-59-2"></span>**[SWS\_DM\_00028] Debounce counter persistency** d If [DiagnosticDebounceAl](#page-136-1)[gorithmProps](#page-136-1).[debounceCounterStorage](#page-136-2) is set to True, the [DM](#page-7-4) shall store the current value of the debounce counter in non-volatile memory. c*[\(SRS\\_Diag\\_04124\)](#page-14-6)*

Time-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce timer value is used. Passed or failed event states for events are calculated by evaluat-

**[SWS\_DM\_00015] Use of timer based debouncing for events** d The existence [o](#page-129-5)f a [DiagnosticEventToDebounceAlgorithmMapping](#page-142-1) with an aggregated [Di-](#page-129-5)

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

60 of 172

AUTOSAR AP Release 18-03

FDC min

FDC max

t

[agEventDebounceTimeBased](#page-129-5) by [DiagnosticDebounceAlgorithmProps](#page-136-1).[de](#page-136-3)[bounceAlgorithm](#page-136-3) shall activate a time-based debouncing for this [event](#page-8-2). c

**[SWS\_DM\_00085] Internal debounce counter init** d The DM shall initialize the

<span id="page-60-8"></span><span id="page-60-0"></span>Note: [DemDebounceCounterStorage](#page-60-8) is not supported for time-based debouncing.

**[SWS\_DM\_00030] Calculation of the FDC based on the internal debounce timer** d The [DM](#page-7-4) shall calculate the [FDC](#page-8-14) based on the value and range of the internal debounce

The debounce counter is used to count upon a PREFAILED towards the qualified failed

**[SWS\_DM\_00031] Starting time-based event debouncing for failed** d The [DM](#page-7-4) module shall start the debounce timer when a PREFAILED was reported by a DiagnosticMonitor to qualify the reported event as FAILED only when the following condi-

• The debounce timer for the event is not already counting towards FAILED.

<span id="page-60-2"></span>**[SWS\_DM\_00032] Restrictions on restarting a running event debounce timer for failed** d If the debounce timer of a specific event is already counting towards FAILED, the [DM](#page-7-4) shall not restart the debounce timer upon a further report of PREFAILED. c

**[SWS\_DM\_00033] Debounce timer behavior upon reported failed** d If the monitor reports FAILED, the [DM](#page-7-4) shall set the debounce timer value to [DiagEventDebounce-](#page-129-5)

<span id="page-60-4"></span>**[SWS\_DM\_00034] Starting time-based event debouncing for passed** d The [DM](#page-7-4) module shall start the debounce timer when a PREPASSED was reported by a DiagnosticMonitor to qualify the reported event as PASSED only when the following

• The debounce timer for the event is not already counting towards PASSED.

<span id="page-60-5"></span>**[SWS\_DM\_00035] Restrictions on restarting a running event debounce timer for passed** d If the debounce timer of a specific event is already counting towards PASSED, the [DM](#page-7-4) shall not restart the debounce timer upon a further report of PREPASSED. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

event's internal debounce counter to '0' upon startup. c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

<span id="page-60-7"></span>*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

tions are met:

c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

<span id="page-60-3"></span>*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

conditions are met:

c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

<span id="page-60-6"></span>*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

61 of 172

timer by linear mapping. c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

<span id="page-60-1"></span>and upon a PREPASSED towards a qualified passed.

• The event is not already qualified as FAILED.

[TimeBased](#page-129-5).[timeFailedThreshold](#page-129-6). c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

• The event is not already qualified as PASSED.

**[SWS\_DM\_00036] Debounce timer behavior upon reported passed** d If the monitor reports PASSED, the [DM](#page-7-4) shall set the debounce timer value to [DiagEventDebounce-](#page-129-5)

t passed

**Figure 7.4: Timer based debouncing**

<span id="page-61-1"></span>**[SWS\_DM\_00038] Continuing a frozen debounce timer** d If a debounce timer is frozen and a new PREPASSED or PREFAILED is reported for this event, the [DM](#page-7-4) module shall continue running the debounce timer starting with the frozen value. c

In some situations the application might want to reset the debouncing or to freeze it. The [DM](#page-7-4) provides the [MonitorAction](#page-105-3)s of service interface DiagnosticMonitor RESET\_DEBOUNCING and FREEZE\_DEBOUNCING to provide some means of

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

t failed t failed

[TimeBased](#page-129-5).[timePassedThreshold](#page-129-7). c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

t failed t passed t failed

Failed

0

Passed

Failed

Passed

*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

62 of 172

<span id="page-61-0"></span>**7.3.1.4.3 Debounce algorithm reset**

<span id="page-61-2"></span>external control of the debounce counter.

**Event status**

**Debounce Time**

**Reports**

PREPASSED

PASSED

PREFAILED

FAILED

AUTOSAR AP Release 18-03

FDC min (-128)

FDC max (+127)

t

**[SWS\_DM\_00040] Definition of debounce counter reset** d To reset the debounce counter of an event, the DM shall set the corresponding debounce counter to zero. For time-based debouncing the debounce timer shall be stopped as well. c

<span id="page-62-1"></span>**[SWS\_DM\_00026] Application resetting the debounce counter** d If [Mon](#page-105-3)[itorAction](#page-105-3) of service interface DiagnosticMonitor is called with RE-SET\_DEBOUNCING, the [DM](#page-7-4) shall reset the debounce counter. c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

While resetting a timer based debounce counter, it is regardless if the timer is counting

**[SWS\_DM\_00037] Debounce time freeze request** d If [MonitorAction](#page-105-3) of service interface DiagnosticMonitor is called with FREEZE\_DEBOUNCING, the [DM](#page-7-4) shall freeze the related debounce timer for event with configured timer based debouncing. c

**[SWS\_DM\_00039] Resetting the debounce counter upon starting or restarting an operation cycle** d If an operation cycle is started or restarted, the DM shall reset the debounce counter for all events referenced by [DiagnosticEventToOpera](#page-142-0)[tionCycleMapping](#page-142-0).[diagnosticEvent](#page-142-4) and referencing the started or restarted operation cycle by [DiagnosticEventToOperationCycleMapping](#page-142-0).[operationCy-](#page-142-5)

<span id="page-62-4"></span>**[SWS\_DM\_00086] Resetting the debounce counter after clearing DTC** d If the DM executes a ClearDTC command, the DM shall reset the debounce counter for all events that have a [DiagnosticEventToTroubleCodeUdsMapping](#page-143-0) to one of the cleared

As described in chapter [7.3.4.3](#page-68-1) enable conditions are used to suppress the result of reported event status information. Enable conditions have also effect on the debouncing

**[SWS\_DM\_00087] Enable condition influence on debouncing behavior (freeze)** d If an enable condition is not fulfilled for an event according to [\[SWS\\_DM\\_00074\]](#page-68-5) and the debounce algorithm referenced by that event has the [DiagnosticDebounceAl](#page-136-1)[gorithmProps](#page-136-1).[debounceBehavior](#page-136-4) set to [freeze](#page-137-2), the DM shall freeze the according debounce counter or timer for the time the enabled condition is not fulfilled. This

<span id="page-62-6"></span>**[SWS\_DM\_00377] Enable condition influence on debouncing behavior (reset)** d If an enable condition is not fulfilled for an event according to [\[SWS\\_DM\\_00074\]](#page-68-5) and the debounce algorithm referenced by that event has the [DiagnosticDebounceAl](#page-136-1)[gorithmProps](#page-136-1).[debounceBehavior](#page-136-4) set to [reset](#page-137-3), the DM shall reset the according debounce counter or timer and freeze it for the time the enabled condition is not fulfilled.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

means that the debounce counter remains unchanged. c*[\(SRS\\_Diag\\_04192\)](#page-16-7)*

*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

<span id="page-62-3"></span>*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

<span id="page-62-2"></span>towards a failed or passed.

[cle](#page-142-5). c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

DTCs. c*[\(SRS\\_Diag\\_04068\)](#page-14-5)*

<span id="page-62-5"></span>behavior of the [DM](#page-7-4).

c*[\(SRS\\_Diag\\_04192\)](#page-16-7)*

63 of 172

<span id="page-62-0"></span>**7.3.1.4.4 Dependencies to enable conditions**

<span id="page-63-0"></span>**7.3.1.4.5 Dependencies to UDS service 0x85 ControlDTCSettings**

time the ControlDTCSetting is set to disabled. c*[\(SRS\\_Diag\\_04159\)](#page-15-7)*

rameters of the [DM](#page-7-4) to generic UDS status bit transition descriptions.

<span id="page-63-5"></span>the status byte as it would have been reported via [MonitorAction](#page-105-3).

[torAction](#page-105-3) is set to RESET\_TESTFAILED. c*[\(SRS\\_Diag\\_04151\)](#page-15-8)*

<span id="page-63-7"></span>unchanged. c*[\(SRS\\_Diag\\_04159\)](#page-15-7)*

<span id="page-63-1"></span>**7.3.2 DTC Status processing**

<span id="page-63-3"></span>**[SWS\_DM\_00213] DTC status processing** d

<span id="page-63-2"></span>**7.3.2.1 Status processing**

dard. c*[\(SRS\\_Diag\\_04151\)](#page-15-8)*

*[\(SRS\\_Diag\\_04151\)](#page-15-8)*

<span id="page-63-8"></span>bit.

64 of 172

<span id="page-63-6"></span>**[SWS\_DM\_00088] ControlDTCSetting influence (freeze)** d If ControlDTCSetting is set to disabled for an event and the debounce algorithm referenced by that event has the [DiagnosticDebounceAlgorithmProps](#page-136-1).[debounceBehavior](#page-136-4) set to [freeze](#page-137-2), the DM shall freeze the according debounce counter or timer for the time the ControlDTCSetting is set to disabled. This means that the debounce counter remains

**[SWS\_DM\_00378] ControlDTCSetting influence (reset)** d If ControlDTCSetting is set to disabled for an event and the debounce algorithm referenced by that event has the [DiagnosticDebounceAlgorithmProps](#page-136-1).[debounceBehavior](#page-136-4) set to [re](#page-137-3)[set](#page-137-3), the DM shall reset the according debounce counter or timer and freeze it for the

The [DM](#page-7-4) shall process the UDS status byte harmonizing with the ISO 14229-1[\[1\]](#page-9-2) stan-

ISO 14229-1 Annex D generally defines status byte handling and the corresponding triggerings for them. The following requirements map interfaces and configuration pa-

<span id="page-63-4"></span>**[SWS\_DM\_00214] DTC status bit transitions triggered by test results** d The [DM](#page-7-4) shall process the UDS status byte triggered by the test results reported via the [MonitorAction](#page-105-3) of the corresponding DiagnosticEvent service interface. c

Note that if configured, PREPASSED or PREFAILED status reports reported via [Moni](#page-105-3)[torAction](#page-105-3) trigger debounce mechanisms (see [7.3.1.4\)](#page-56-1). These status reports do not have direct impact on the UDS status byte. If the status of an event gets fully qualified after debouncing (i.e. PASSED or FAILED), this information has the same impact on

**[SWS\_DM\_00215] Resetting the status of the DTC** d The [DM](#page-7-4) shall update the status of the UDS status byte by setting **only** the 'testFailed' bit to 0 if if the event [Moni-](#page-105-3)

Rationale: This is an AUTOSAR-specific additional reset condition for the 'testFailed'

**[SWS\_DM\_00216] DTC status bit transitions triggered by operation cycle changes** d The [DM](#page-7-4) shall process the UDS status byte triggered by operation cy-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

cle changes set in the OperationCycleState field of the corresponding Opera-

Note that Operation cycles are assigned to events by [DiagnosticEventToOper-](#page-142-0)

<span id="page-64-2"></span>**[SWS\_DM\_00217] DTC status bit transitions triggered by ClearDiagnosticInformation UDS service** d The [DM](#page-7-4) shall process the UDS status byte triggered by the clearing of a DTC using the 0x14 ClearDiagnosticInformation UDS service. c

<span id="page-64-3"></span>**[SWS\_DM\_00218] Confirmation** d The [DM](#page-7-4) shall confirm the status of the UDS status byte by setting the 'confirmedDTC' bit to 1 if the threshold determined by the corresponding [DiagnosticEvent](#page-140-2).[eventFailureCycleCounterThresh](#page-141-0)[old](#page-141-0) configuration parameter is reached. c*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5)*

Note that the TripCounter is processed according to the ISO 14229-1 specification.

If aging is supported for an event, the status is handled according to

If there is an indicator mapped to the DTC, the 'warningIndicatorRequested' bit is han-

<span id="page-64-4"></span>**[SWS\_DM\_00219] Observability of the status byte** d The [DM](#page-7-4) shall provide the current status of [events](#page-8-2) and [DTCs](#page-7-5) for the [AA](#page-7-9) via the [EventStatus](#page-106-2) field of the corresponding DiagnosticEvent service interface and via the [GetCurrentStatus](#page-108-1) method of the

<span id="page-64-5"></span>**[SWS\_DM\_00220] Notification about the changes of the status byte** d The [DM](#page-7-4) shall inform the [AA](#page-7-9) about the status changes of [events](#page-8-2) and [DTCs](#page-7-5) via the [EventStatus](#page-106-2) field of the corresponding DiagnosticEvent service interface and via the [GetCur](#page-108-1)[rentStatus](#page-108-1) method and [DTCStatusChanged](#page-108-2) event of the corresponding DTCIn-

<span id="page-64-6"></span>**[SWS\_DM\_00221] Handling indicator status** d The [DM](#page-7-4) shall handle the status of indicators assigned to [events](#page-8-2) by the [DiagnosticConnectedIndicator](#page-134-2) configuration

<span id="page-64-7"></span>**[SWS\_DM\_00222] Observability of indicator status** d The [DM](#page-7-4) shall provide the status of an indicator via the [IndicatorStatus](#page-113-1) field of the corresponding [IndicatorSta-](#page-113-1)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

corresponding DTCInformation service interface. c*[\(SRS\\_Diag\\_04183\)](#page-16-8)*

tionCycle service interface. c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

*[\(SRS\\_Diag\\_04180,](#page-16-2) [SRS\\_Diag\\_04157,](#page-15-5) [SRS\\_Diag\\_04067\)](#page-13-9)*

[ationCycleMapping](#page-142-0) configuration items.

*[SRS\\_Diag\\_04067\)](#page-13-9)*

[\[SWS\\_DM\\_00243\]](#page-74-7).

<span id="page-64-1"></span>**7.3.2.3 Indicators**

65 of 172

item. c*[\(SRS\\_Diag\\_04204\)](#page-17-9)*

dled as described in [7.3.2.3.](#page-64-1)

<span id="page-64-0"></span>**7.3.2.2 Status change notifications**

formation service interface. c*[\(SRS\\_Diag\\_04183\)](#page-16-8)*

[tus](#page-113-1) service interface. c*[\(SRS\\_Diag\\_04204\)](#page-17-9)*

Note that the status of an indicator is determined by all the status information votes

**[SWS\_DM\_00223] Handling of 'warningIndicatorRequested' bit** d The [DM](#page-7-4) shall process the 'warningIndicatorRequested' bit of [events](#page-8-2) and [DTCs](#page-7-5) in accordance with the status vote for the assigned indicator. The 'warningIndicatorRequested' bit shall be set in case the status gets confirmed and consequently the [events](#page-8-2) shall vote positively

**[SWS\_DM\_00224] Indicator healing** d The [DM](#page-7-4) shall process indicator healing based on the [DiagnosticIndicator](#page-144-0).[healingCycleCounterThreshold](#page-144-1) configuration parameter of the corrsponding indicator assigned to an event via [Diagnos](#page-134-2)[ticConnectedIndicator](#page-134-2).[indicator](#page-134-3). If the number of cycles ([Diagnostic-](#page-134-2)[ConnectedIndicator](#page-134-2).[healingCycle](#page-134-4)) in which the status was reported but not failed reaches the threshold, the 'warningIndicatorRequested' bit shall be set to 0, and the event shall vote negatively for the activation of the indicator. c*[\(SRS\\_Diag\\_04204\)](#page-17-9)*

The [DM](#page-7-4) supports operation cycles according to ISO 14229-1[\[1\]](#page-9-2). Operation cycles have direct effect on the event memory behavior, such as calculation of event or DTC status.

Operation cycles are managed by the [AA](#page-7-9), the DM is notified about changes to operation

**[SWS\_DM\_00002] Automatic starting of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-146-2).[cycleAutostart](#page-146-3) is set to true, the [DM](#page-7-4) shall set the respective State of type [OperationCycleStateType](#page-90-5) to kStart during the ECU

A possible restart of the DM while the ECU is in operating mode, is not considered to

**[SWS\_DM\_00003] Automatic ending of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-146-2).[automaticEnd](#page-146-4) is set to true, the [DM](#page-7-4) shall set the respective State of type [OperationCycleStateType](#page-90-5) to kStop while the ECU is shut

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-65-4"></span>provided by events assigned to the corrsponding indicator.

for setting the indicator. c*[\(SRS\\_Diag\\_04204\)](#page-17-9)*

<span id="page-65-5"></span>For confirmation check [\[SWS\\_DM\\_00218\]](#page-64-3).

<span id="page-65-0"></span>**7.3.3 Operation Cycles Management**

Examples of typical operation cycles are:

• Accumulated operating time cycles

<span id="page-65-1"></span>cycle states using service interface OperationCycle.

startup and [DM](#page-7-4) is initializing. c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

<span id="page-65-2"></span>trigger automatic restart of operation cycles.

• Power up/power down cycle

• Ignition on/off cycles

<span id="page-65-3"></span>down. c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

66 of 172

**[SWS\_DM\_00004] Operation cycle persistency** d If the configuration of [Diagnos](#page-146-2)[ticOperationCycle](#page-146-2).[cycleStatusStorage](#page-146-5) is set to true, the [DM](#page-7-4) shall persist the

<span id="page-66-3"></span>**[SWS\_DM\_00169] Restart of operation cycles** d If the field [State](#page-110-1) of the service interface OperationCycle is set to START and [State](#page-110-1) was already set to START before, the DM shall restart the operation cycle and perform all steps triggered with a

**[SWS\_DM\_00192] Operation cycles are only ended once** d If the field [State](#page-110-1) of the service interface OperationCycle is set to END and [State](#page-110-1) was already set to END before, the DM shall leave the OperationCycleState set to END and take no further

The [event memory](#page-9-4) is the database for faults detected by the system. It stores status information for [events](#page-8-2), [DTCs](#page-7-5) and DTC related data. The DM uses the event memory

<span id="page-66-2"></span>**[SWS\_DM\_00056] Availability of the primary event memory** d The [DM](#page-7-4) shall support the [primary event memory](#page-9-12) if a DTC exists having a [DiagnosticMemoryDesti](#page-145-0)[nationPrimary](#page-145-0) referenced by its [DiagnosticTroubleCodeProps](#page-156-0).[memoryDes-](#page-157-1)

<span id="page-66-7"></span>**[SWS\_DM\_00057] Availability of a user-defined event memory** d The [DM](#page-7-4) shall support the [user-defined event memory](#page-9-13) with the number [DiagnosticMemory-](#page-146-0)[DestinationUserDefined](#page-146-0).[memoryId](#page-146-1) if a DTC exists having a [DiagnosticMem](#page-146-0)[oryDestinationUserDefined](#page-146-0) with that user-defined number referenced by its [Di-](#page-156-0)

A diagnostic trouble code ([DTC](#page-7-5)) defines a unique identifier mapped to a diagnostic event. The [DTC](#page-7-5) is used by diagnostics to uniquely identify data within the event memory

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[agnosticTroubleCodeProps](#page-156-0).[memoryDestination](#page-157-1). c*[\(SRS\\_Diag\\_04214\)](#page-18-8)*

<span id="page-66-6"></span>**[SWS\_DM\_00055] Supported event memories** d The [DM](#page-7-4) shall support the

for an ISO 14229-1[\[1\]](#page-9-2) compliant handling of the fault memory.

There can be multiple event memories handled by the DM.

• up to 256 [user-defined event memories](#page-9-13)

according to ISO 14229-1[\[1\]](#page-9-2). c*[\(SRS\\_Diag\\_04214\)](#page-18-8)*

operation cycle [State](#page-110-1) over the ECU power cycle. c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

<span id="page-66-4"></span>started operation cycle. c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

actions. c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

• [primary event memory](#page-9-12)

[tination](#page-157-1). c*[\(SRS\\_Diag\\_04150\)](#page-15-9)*

<span id="page-66-1"></span>**7.3.4.1 DTC Introduction**

<span id="page-66-5"></span>database.

67 of 172

<span id="page-66-0"></span>**7.3.4 Event memory**

**[SWS\_DM\_00060] Set of supported DTCs** d The existence of a [DiagnosticTrou-](#page-157-0)

Note: Due to DM restrictions the 'DiagnosticTroubleCodeObd' and 'DiagnosticTrouble-

**[SWS\_DM\_00058] DTC interpretation format** d The DM shall use one internal DTC format interpretation that is defined in [DiagnosticCommonProps](#page-132-0).[typeOfDtcSup-](#page-133-1)

<span id="page-67-3"></span>**[SWS\_DM\_CONSTR\_00059] Restriction on supported DTC format** d The DM shall support the following literals from interpreted [DiagnosticCommonProps](#page-132-0).[type-](#page-133-1)

Further information about the format mapping is defined in [\[SWS\\_DM\\_00062\]](#page-44-4).

Besides the term [DTC](#page-7-5), diagnostics uses [DTC groups](#page-8-12) to address a range of single [DTCs](#page-7-5). A [DTC group](#page-8-12) is defined by using a dedicated [DTC](#page-7-5) value out of the range of

A definition of valid [DTC groups](#page-8-12) is provided by ISO 14229-1 [\[1\]](#page-9-2) - Annex D.1. The [DTC](#page-8-12) [group](#page-8-12) is used in diagnostic just as any other [DTC](#page-7-5) value, the [DM](#page-7-4) internally resolved the [DTC group](#page-8-12) and applies the requested operation to all [DTCs](#page-7-5) of that group. The most common [DTC group](#page-8-12) is the group of all DTCs, assigned to the DTC value 0xFFFFFF.

<span id="page-67-5"></span>**[SWS\_DM\_00064] Definition of DTC groups** d The existence of a [Diagnostic-](#page-156-1)[TroubleCodeGroup](#page-156-1) shall define the existence of the [DTC group](#page-8-12) with the [DTC](#page-7-5) iden-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-67-2"></span>tifier [DiagnosticTroubleCodeGroup](#page-156-1).[groupNumber](#page-156-2) c*[\(TPS\\_DEXT\\_03014\)](#page-18-10)*

[bleCodeUds](#page-157-0) indicates that the DM shall support this DTC. c*[\(SRS\\_Diag\\_04201\)](#page-17-10)*

<span id="page-67-4"></span>The DTC itself is a 3 byte value, that has different interpretations.

CodeJ1939' are not supported.

[ported](#page-133-1). c*[\(TPS\\_DEXT\\_01008\)](#page-18-9)*

[OfDtcSupported](#page-133-1) (see also [\[SWS\\_DM\\_00058\]](#page-67-4))

The following literals are **not** supported by the DM:

valid [DTCs](#page-7-5) to identify the [group of DTCs](#page-8-12).

<span id="page-67-0"></span>**7.3.4.1.1 Format**

• iso11992\_4

• iso14229\_1

• iso15031\_6

c*[\(SRS\\_Diag\\_04201\)](#page-17-10)*

<span id="page-67-1"></span>**7.3.4.1.2 Groups**

68 of 172

• saeJ1939\_73

• saeJ2012\_da

**[SWS\_DM\_00065] Always supported availability of the group of all DTCs** d The DM shall provide by default the [DTC group](#page-8-12) 'GroupOfAllDTCs' assigned to the DTC group identifier 0xFFFFFF. This is DTC group contains always all configured DTCs. c

**[SWS\_DM\_CONSTR\_00082] Restriction on the configuration of the DTC group GroupOfAllDTCs** d The Dm shall ignore any configuration of a [DiagnosticTrou-](#page-156-1)

A configuration of the DTC group 0xFFFFFF via [DiagnosticTroubleCode-](#page-156-1)[Group](#page-156-1).[groupNumber](#page-156-2) is not required. Within the [DM](#page-7-4) basically all services and diagnostic requests having a [DTC](#page-7-5) as input parameter accept also [DTC group](#page-8-12). As result of this, the operation is applied on all [DTCs](#page-7-5) of that [DTC group](#page-8-12). To provide the reader a clear understanding if the [DTC](#page-7-5) also can be a [DTC group](#page-8-12), it is explicitly mentioned in this specification. In case a [DTC group](#page-8-12) is also valid, the [DTC group](#page-8-12) definition of this

Each DTC is stored in one of the supported event memories according to

**[SWS\_DM\_00083] Event memory destination of an DTC** d The existence of [Di](#page-156-0)[agnosticTroubleCodeProps](#page-156-0).[memoryDestination](#page-157-1) shall assign all DTCs referencing this [DiagnosticTroubleCodeProps](#page-156-0) to the [event memory](#page-9-4) referenced by [DiagnosticTroubleCodeProps](#page-156-0).[memoryDestination](#page-157-1). c*[\(SRS\\_Diag\\_04150\)](#page-15-9)*

<span id="page-68-4"></span>**[SWS\_DM\_CONSTR\_00084] Each DTC shall be assigned to an event memory destination** d The [DM](#page-7-4) shall only support [DTCs](#page-7-5) with a configured [DiagnosticTrou-](#page-156-0)

[DiagnosticEnableCondition](#page-138-2)s are mapped to [DiagnosticEvent](#page-140-2)s by [Diag-](#page-142-6)

**[SWS\_DM\_00074] Handling of enable conditions** d If any of the enable conditions mapped to the [event](#page-8-2) are not fulfilled by a set EnableCondition.State field, the [DM](#page-7-4) shall ignore [MonitorAction](#page-105-3) ara::com events. Otherwise (all of the enable conditions mapped to the [event](#page-8-2) are fulfilled) shall accept and process the [MonitorAction](#page-105-3)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[bleCodeProps](#page-156-0).[memoryDestination](#page-157-1). c*[\(SRS\\_Diag\\_04150\)](#page-15-9)*

<span id="page-68-5"></span>[nosticEventToEnableConditionGroupMapping](#page-142-6)s.

[bleCodeGroup](#page-156-1).[groupNumber](#page-156-2) with a value of 0xFFFFFF. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-68-2"></span>*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

chapter applies.

<span id="page-68-0"></span>**7.3.4.2 Destination**

<span id="page-68-1"></span>**7.3.4.3 EnableConditions**

69 of 172

ara::com events. c*[\(SRS\\_Diag\\_04192\)](#page-16-7)*

<span id="page-68-3"></span>[\[SWS\\_DM\\_00056\]](#page-66-2) and [\[SWS\\_DM\\_00057\]](#page-66-7).

In case the storage of event related data is triggered according to the [Diagnostic-](#page-132-0)[CommonProps](#page-132-0).[memoryEntryStorageTrigger](#page-133-2) configuration parameter, or in case the update of event related data is triggered according to the [DiagnosticFreeze-](#page-144-2)[Frame](#page-144-2).[trigger](#page-144-3) or [DiagnosticExtendedDataRecord](#page-143-2).[trigger](#page-143-3) configuration pa-

[DiagnosticStorageCondition](#page-155-4)s are mapped to [DiagnosticEvent](#page-140-2)s by [Diag-](#page-143-4)

**[SWS\_DM\_00379] Handling of storage conditions** d If any of the storage conditions mapped to the [event](#page-8-2) are not fulfilled by a set StorageCondition.State field, the [DM](#page-7-4) shall ignore [MonitorAction](#page-105-3) ara::com events. Otherwise (all of the storage conditions mapped to the [event](#page-8-2) are fulfilled) shall accept and process the [MonitorAction](#page-105-3)

<span id="page-69-6"></span>**[SWS\_DM\_00148] Persistent storage of event memory entries** d The [DM](#page-7-4) shall be

• snapshot data if configured (at least one corresponding [DiagnosticTrouble-](#page-156-0)

• extended data if configured (at least one corresponding [DiagnosticTrouble-](#page-156-0)[CodeProps](#page-156-0).[extendedDataRecord](#page-156-4) reference exists in the configuration)

<span id="page-69-7"></span>**[SWS\_DM\_00150] Primary trigger for event memory entry storage** d Creating and storing memory entries (incl. collecting DTC-related data) shall be triggered according to the [DiagnosticCommonProps](#page-132-0).[memoryEntryStorageTrigger](#page-133-2) configu-

Note that for updating snapshot record and extended data information record specific

<span id="page-69-4"></span>**[SWS\_DM\_00151] Snapshot record numeration** d In case [DiagnosticCommon-](#page-132-0)[Props](#page-132-0).[typeOfFreezeFrameRecordNumeration](#page-133-3) is set to calculated, snapshot records shall be numbered consecutively starting with 1 in their chronological order.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

configuration options are available. For details check the following sections.

able to persistently store the status of all [DTCs](#page-7-5) and its DTC related data:

[CodeProps](#page-156-0).[freezeFrame](#page-156-3) reference exists in the configuration)

rameters, the [DM](#page-7-4) shall check all storage conditions assigned to the event.

<span id="page-69-5"></span>[nosticEventToStorageConditionGroupMapping](#page-143-4)s.

<span id="page-69-0"></span>**7.3.4.4 StorageConditions**

ara::com events. c*[\(SRS\\_Diag\\_04192\)](#page-16-7)*

<span id="page-69-2"></span>**7.3.4.5.1 Triggering for data storage**

ration parameter. c*[\(SRS\\_Diag\\_04211\)](#page-17-11)*

<span id="page-69-3"></span>**7.3.4.5.2 Storage of snapshot record data**

<span id="page-69-1"></span>**7.3.4.5 DTC related data**

c*[\(SRS\\_Diag\\_04211\)](#page-17-11)*

70 of 172

If the parameter is set to configured, configured record numbers shall be used based on the [DiagnosticFreezeFrame](#page-144-2).[recordNumber](#page-144-4) configuration parameters of the

<span id="page-70-5"></span>**[SWS\_DM\_00152] Number of snapshot records for a DTC** d In case [Diagnostic-](#page-132-0)[CommonProps](#page-132-0).[typeOfFreezeFrameRecordNumeration](#page-133-3) is set to calculated, the number of snapshot records the [DM](#page-7-4) is able to store for a [DTC](#page-7-5) shall be determined by the [DiagnosticTroubleCodeProps](#page-156-0).[maxNumberFreezeFrameRecords](#page-157-2) configuration parameter. In case [DiagnosticCommonProps](#page-132-0).[typeOfFreezeFrameRe](#page-133-3)[cordNumeration](#page-133-3) is set to configured, the number of snapshot records is determined by the number of [DiagnosticFreezeFrame](#page-144-2)s configured for a DTC. c

Note that different snapshot records represent different snapshots collected in different

<span id="page-70-1"></span>**[SWS\_DM\_00153] Triggering for snapshot record storage** d The data collection and the storage of the snapshot record shall be triggered by the [DiagnosticFreeze-](#page-144-2)[Frame](#page-144-2).[trigger](#page-144-3) configuration parameter. The data layout of snapshot records is defined by the [DiagnosticTroubleCodeProps](#page-156-0).[freezeFrameContent](#page-157-3) configuration class. Each referenced [DiagnosticDataIdentifier](#page-135-1) shall be captured in its order via the DataIdentifier service interface. c*[\(SRS\\_Diag\\_04205,](#page-17-12) [SRS\\_Diag\\_04127\)](#page-14-8)*

<span id="page-70-3"></span>**[SWS\_DM\_00273] Notification event upon [snapshot record](#page-9-14) updates** d After the DM has captured and stored a new snapshot record or overwritten an existing snapshot record with new data, the DM shall update the ara::com field [SnapshotRecordUp-](#page-108-3)

<span id="page-70-6"></span>**[SWS\_DM\_00154] Number of extended data for a DTC** d The [DM](#page-7-4) shall store zero or one extended data for a [DTC](#page-7-5). Extended data consists of extended data records. If at least one [DiagnosticTroubleCodeProps](#page-156-0).[extendedDataRecord](#page-156-4) is configured for the corresponding DTC, the extended data shall be present in the event memory

Note that contrary to snapshot records, extended data records do not necessarily represent data collected in different points in time. Extended data consists of a configurable number of extended data records, which are all collected when the respective memory entry is created in the event memory. The update mechanism of extended

**[SWS\_DM\_00155] Extended data record numeration** d Extended data record numbers shall always be determined by the configuration. The [DiagnosticExtended-](#page-143-2)[DataRecord](#page-143-2).[recordNumber](#page-143-5) configuration parameter defines the record number for

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-70-2"></span>each extended data record. c*[\(SRS\\_Diag\\_04206,](#page-17-13) [SRS\\_Diag\\_04189\)](#page-16-9)*

[dated](#page-108-3) of the service interface DTCInformation. c*[\(SRS\\_Diag\\_04148\)](#page-15-10)*

respective snapshot records. c*[\(SRS\\_Diag\\_04205,](#page-17-12) [SRS\\_Diag\\_04189\)](#page-16-9)*

*[\(SRS\\_Diag\\_04205,](#page-17-12) [SRS\\_Diag\\_04190\)](#page-16-10)*

<span id="page-70-0"></span>**7.3.4.5.3 Storage of extended data**

<span id="page-70-4"></span>data records is configurable.

71 of 172

entry. c*[\(SRS\\_Diag\\_04206,](#page-17-13) [SRS\\_Diag\\_04190\)](#page-16-10)*

points in time.

**[SWS\_DM\_00156] Triggering for extended data record storage and updates** d The data collection and storage of the extended data record shall be triggered by the [DiagnosticCommonProps](#page-132-0).[memoryEntryStorageTrigger](#page-133-2) trigger condition. Updating extended data records after being first stored, shall be configurable with the [DiagnosticExtendedDataRecord](#page-143-2).[update](#page-144-5) configuration parameter. The data layout of extended data record is defined by the order of [DiagnosticEx](#page-143-2)[tendedDataRecord](#page-143-2).[recordElement](#page-143-6). Each [DiagnosticDataElement](#page-135-0) shall be captured in its order via the DataElement service interface. c*[\(SRS\\_Diag\\_04206,](#page-17-13)*

Clearing a [DTC](#page-7-5) or a [DTC group](#page-8-12) is the ability of the [DM](#page-7-4) to reset the DTC status byte

**[SWS\_DM\_00116] Clearing a [DTC group](#page-8-12)** d When the DM is about to clear a [DTC](#page-8-12) [group](#page-8-12) is shall apply the same clear operation process as for a single [DTC](#page-7-5) on all the

<span id="page-71-3"></span>**[SWS\_DM\_00117] Clearing a DTC** d When the [DM](#page-7-4) is about to clear a [DTC](#page-7-5) it shall reset the event and UDS status bytes and clear the [snapshot records](#page-9-14) and [extended](#page-8-15)

The [DM](#page-7-4) supports more than one diagnostic clients as described in chapter [7.2.3.](#page-26-0) All configured clients can simultaneously send a ClearDTC diagnostic request. This chap-

**[SWS\_DM\_00144] Parallel clearing DTCs in different [DiagnosticMemoryDesti](#page-145-1)[nation](#page-145-1)** d The DM shall support parallel clearing of DTCs if the target of the clear DTC operation is a different [DiagnosticMemoryDestination](#page-145-1). c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-71-5"></span>**[SWS\_DM\_00145] Allow only one simultaneous clear DTC operation for one [Di](#page-145-1)[agnosticMemoryDestination](#page-145-1)** d If a diagnostic client is clearing the DTCs of a [Di](#page-145-1)[agnosticMemoryDestination](#page-145-1) the DM shall lock the clear DTC operation for all other clients requesting to clear the DTCs of the same [DiagnosticMemoryDesti-](#page-145-1)

<span id="page-71-6"></span>**[SWS\_DM\_00146] Unlock clear DTC operation for one [DiagnosticMemoryDes](#page-145-1)[tination](#page-145-1)** d After the DM has finished the clear DTC operation, it shall unlock the clear DTC operation for this [DiagnosticMemoryDestination](#page-145-1). c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-71-7"></span>**[SWS\_DM\_00147] Behavior while trying to clear DTCs on a locked [Diagnos](#page-145-1)[ticMemoryDestination](#page-145-1)** d If the DM is requested to clear DTCs of a [Diagnos](#page-145-1)[ticMemoryDestination](#page-145-1) and the DM has locked this [DiagnosticMemoryDesti](#page-145-1)[nation](#page-145-1) for clearing DTCs according to [\[SWS\\_DM\\_00144\]](#page-71-4), the DM shall refuse the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-71-2"></span>and deleting DTC assigned snapshot records and extended data records.

[DTCs](#page-7-5) of the [DTC group](#page-8-12) which is cleared. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-71-1"></span>**7.3.4.6.1 Locking of the DTC clearing process by an client**

[data records](#page-8-15) stored for this [DTC](#page-7-5). c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-71-4"></span>ter describes the [DM](#page-7-4) behavior in this situations.

[nation](#page-145-1). c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

72 of 172

*[SRS\\_Diag\\_04127\)](#page-14-8)*

<span id="page-71-0"></span>**7.3.4.6 Clearing DTCs**

second clear DTC operation and shall return a NRC 0x22 (ConditionsNotCorrect). c

In certain situations it is desirable to avoid that a [DTC](#page-7-5) is cleared from the fault memory

**[SWS\_DM\_00118] Event specific configuration to allow clearing of a DTC** d For all events having the [DiagnosticEvent](#page-140-2).[eventClearAllowed](#page-141-1) set to [requiresCall](#page-141-2)[backExecution](#page-141-2) the [DM](#page-7-4) shall provide internal information if an [event](#page-8-2) can be cleared

<span id="page-72-2"></span>**[SWS\_DM\_00119] Init value for events with clear allowed information** d Upon startup, the [DM](#page-7-4) shall set all events having an event specific information to get cleared

Please note that the DM has a different semantics in interpretation of [Diagnos](#page-140-2)[ticEvent](#page-140-2).[eventClearAllowed](#page-141-1). While Autosar Diagnostic Extract Template [\[2\]](#page-10-3) mentions a callback from the diagnostic management to the application, the DM provides an interface for the application and it is up to the application to call the [DM](#page-7-4) to allow the clearance of such an event. As by default the clear operation is forbidden for an event, the applications need to ensure that they allow the clearance of an event before

**[SWS\_DM\_00120] Description of application interface to control the clear event behavior** d If the interface SetClearAllowed is called the [DM](#page-7-4) shall use the value of the parameter IsClearAllowed as the new clear allowed state. A value of "false" will

**[SWS\_DM\_00125] Linking between event clear allowed and clearing a DTC** d If one [DiagnosticEventToTroubleCodeUdsMapping](#page-143-0) exists with [DiagnosticEvent-](#page-143-0)[ToTroubleCodeUdsMapping](#page-143-0).[diagnosticEvent](#page-143-7) referencing an event with configured allowance to clear a [DTC](#page-7-5), the [DM](#page-7-4) shall allow the clear the [DTC](#page-7-5) referenced by [Di](#page-143-0)[agnosticEventToTroubleCodeUdsMapping](#page-143-0).[troubleCodeUds](#page-143-1) by evaluating the

<span id="page-72-4"></span>The effect of a forbidden clear DTC operation is described in the requirements below:

**[SWS\_DM\_00123] Block status byte clearing during a clear DTC operation** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrou](#page-143-0)[bleCodeUdsMapping](#page-143-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-72-3) and the event has [Diagnos](#page-140-2)[ticEvent](#page-140-2).[clearEventBehavior](#page-140-3) set to [noStatusByteChange](#page-131-3), the DM shall not

<span id="page-72-5"></span>**[SWS\_DM\_00124] Limited status byte clearing during a clear DTC operation** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrou](#page-143-0)[bleCodeUdsMapping](#page-143-0) exists with a mapping from this DTC to an event with

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-72-6"></span>forbid, a value of "true" will allow a clear DTC operation. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

according to [\[SWS\\_DM\\_00118\]](#page-72-1) to forbid the clearance. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-72-1"></span>and an application can decide if a certain [DTC](#page-7-5) can be cleared or not.

*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

or not. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

<span id="page-72-0"></span>**7.3.4.6.2 Application permission to clear a DTC**

<span id="page-72-3"></span>a diagnostic clear DTC command is executed.

state of clear allow information. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

change the event and DTC status byte. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

73 of 172

a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-72-3) and the event has [Diagnos](#page-140-2)[ticEvent](#page-140-2).[clearEventBehavior](#page-140-3) set to [onlyThisCycleAndReadiness](#page-131-4), the DM

<span id="page-73-1"></span>**[SWS\_DM\_00121] Forbidden clearing of snapshot records and extended data records** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrou](#page-143-0)[bleCodeUdsMapping](#page-143-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-72-3), the DM shall leave all snapshot records and

Besides the UDS request ClearDiagnosticInformation according to [7.2.7.5.1](#page-43-0) the DM supports the use case that the fault memory is cleared by an application call. One of the use cases is clearing of user-defined fault memory for diagnostic implementation without the ISO 14229-1[\[1\]](#page-9-2) extension as described in chapter [7.2.7.5.1.](#page-43-0) This could be realized using a dedicated diagnostic routine service, whose application is in charge of

<span id="page-73-2"></span>**[SWS\_DM\_00260] instances of interface ClearDTC** d The DM shall offer for every configured [DiagnosticMemoryDestination](#page-145-1) a specific instance of the ClearDTC

**[SWS\_DM\_00262] Common semantic behavior for ClearDTC triggered via diagnostics or application** d The clear DTC operation itself is semantically identical, independent if triggered via diagnostic service or application method call. All requirements

<span id="page-73-3"></span>**[SWS\_DM\_00261] Usage of ClearDTC Interface** d If the method [Clear](#page-109-1) of the interface ClearDTC is called, the DM shall clear the [DTC](#page-7-5) or [DTC group](#page-8-12) provided in the parameter DTC. The clear DTC shall clear the fault memory associated to the instance

<span id="page-73-5"></span>**[SWS\_DM\_00263] ClearDTC call on invalid DTC or DTCgroup** d If the method [Clear](#page-109-1) of the interface ClearDTC is called and the parameter DTC has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-67-5) or configured DTC by [DiagnosticTroubleCodeUds](#page-157-0).[udsDtcValue](#page-158-0), the DM shall trigger the error

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

extended data records for this DTC unchanged. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

shall set the event and DTC status bytes:

• Bit 5 TestFailedSinceLastClear

to '0'. c*[\(SRS\\_Diag\\_04117\)](#page-14-2)*

the clearing process.

74 of 172

<span id="page-73-4"></span>interface. c*[\(SRS\\_Diag\\_04194\)](#page-16-11)*

• Bit 1 TestFailedThisOperationCycle

• Bit 4 TestNotCompletedSinceLastClear

• Bit 6 TestNotCompletedThisOperationCycle

<span id="page-73-0"></span>**7.3.4.6.3 DTC clearing triggered by application**

for clear DTC apply in either case. c*[\(SRS\\_Diag\\_04194\)](#page-16-11)*

of the clearDTC interface only. c*[\(SRS\\_Diag\\_04194\)](#page-16-11)*

<span id="page-73-6"></span>WRONG\_DTC for that method call. c*[\(SRS\\_Diag\\_04194\)](#page-16-11)*

**[SWS\_DM\_00265] ClearDTC called while another clear operation is in progress** d If the method [Clear](#page-109-1) of the interface ClearDTC is called and another clear DTC operation is currently in progress, the DM shall trigger the error BUSY. c*[\(SRS\\_Diag\\_04194\)](#page-16-11)*

<span id="page-74-8"></span>**[SWS\_DM\_00266] ClearDTC processing in case of memory errors** d If the method [Clear](#page-109-1) of the interface ClearDTC is called and the DM detects physical memory errors and thus cannot guarantee that the clear operation was done succesfully, the DM shall

**[SWS\_DM\_00267] Possible failure of ClearDTC** d If the method [Clear](#page-109-1) of the interface ClearDTC is called and the clear operation fails due to the reasons according to

<span id="page-74-1"></span>**[SWS\_DM\_00237] Aging** d The [DM](#page-7-4) shall only support [aging](#page-8-16) for events if the corresponding [DiagnosticEvent](#page-140-2).[agingAllowed](#page-140-4) configuration parameter is set. c

**[SWS\_DM\_00238] Aging and healing** d If an indicator is configured for the corresponding event, the process of aging (counting of aging counter) shall be started only after the healing is completed ('warningIndicatorRequested' bit is set to 0). c

<span id="page-74-3"></span>**[SWS\_DM\_00239] Aging counter** d The [DM](#page-7-4) shall support an aging counter for each

Note that this counter shall be available as internal data element of extended data or

**[SWS\_DM\_00240] Processing the aging counter** d The [DM](#page-7-4) shall only allow processing the aging counter if the related DTC is stored in the event memory and the status

<span id="page-74-5"></span>**[SWS\_DM\_00241] Aging cycle and threshold** d If [aging](#page-8-16) is supported for an event, the aging counter shall be calculated based on the [DiagnosticAging](#page-130-4).[thresh](#page-130-5)[old](#page-130-5) and [DiagnosticAging](#page-130-4).[agingCycle](#page-130-6) configuration parameters referenced by the [DiagnosticTroubleCodeProps](#page-156-0).[aging](#page-156-5) configuration parameter of the DTC assigned to the event. The threshold defines the number of aging cycles in which the status was reported but not failed, this shall be calculated by the counter. After aging, the event memory entry shall be deleted (aged) from the event memory. c

**[SWS\_DM\_00242] Reoccurrence after aging** d The [DM](#page-7-4) shall handle the reoccurrence of unlearned events like new events, since they were previously deleted from the event

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00122\]](#page-42-0), the DM shall trigger the error FAILED. c*[\(SRS\\_Diag\\_04194\)](#page-16-11)*

<span id="page-74-9"></span>trigger the error MEMORY\_ERROR. c*[\(SRS\\_Diag\\_04194\)](#page-16-11)*

<span id="page-74-0"></span>**7.3.4.7 Aging**

<span id="page-74-2"></span>*[\(SRS\\_Diag\\_04133\)](#page-14-9)*

*[\(SRS\\_Diag\\_04133\)](#page-14-9)*

<span id="page-74-4"></span>snapshot record.

<span id="page-74-6"></span>*[\(SRS\\_Diag\\_04133\)](#page-14-9)*

75 of 172

event memory entry. c*[\(SRS\\_Diag\\_04133\)](#page-14-9)*

is qualified as passed. c*[\(SRS\\_Diag\\_04133\)](#page-14-9)*

<span id="page-74-7"></span>memory by aging. c*[\(SRS\\_Diag\\_04133\)](#page-14-9)*

**[SWS\_DM\_00243] Aging-related UDS status byte processing** d As a consequence of aging, the [DM](#page-7-4) shall set 'testFailedSinceLastClear' and 'confirmedDTC' status bits to

The Autosar Diagnostic Extract Template (DEXT) [\[2\]](#page-10-3) is used for the DM configuration. By design this format is made as exchange format between the tools in the diagnostic workflow, in different steps data is added. To accommodate the fact that data is incomplete and refined in a later step, the DEXT [\[2\]](#page-10-3) allows most of the elements to be optional and added at a later point in time. However at the point in time, when the DEXT [\[2\]](#page-10-3) is used to configure the DM, a certain minimum content is required. In this chapter a loose list of DEXT [\[2\]](#page-10-3) constraints is given. The mentioned elements need to be present so that the DM can be configured. Also the reaction on such missing elements is implementation specific, it is stated that the DM will not be able to behave as described in the document. A possible but not mandatory reaction is to refuse the

**[SWS\_DM\_CONSTR\_00168] Required operation cycles for diagnostic events** d Each [DiagnosticEvent](#page-140-2) requires exactly one [DiagnosticEventToOpera](#page-142-0)[tionCycleMapping](#page-142-0) referencing the [diagnosticEvent](#page-142-4) and one [DiagnosticOp-](#page-146-2)

<span id="page-75-3"></span>**[SWS\_DM\_CONSTR\_00206] Supported format for data identifier for VIN-DataIdentifier** d A [DiagnosticDataIdentifier](#page-135-1) with [representsVin](#page-136-0) set to true, requires that it aggregates only one [DiagnosticParameter](#page-146-6) which itself aggregates a [DiagnosticDataElement](#page-135-0) having a 17 byte uint8 array as [baseType](#page-167-0). c

**[SWS\_DM\_CONSTR\_00207] Required VINDataIdentifier** d If DoIP is used as transport protocol according to [\[SWS\\_DM\\_00005\]](#page-20-3) exactly one [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1) with [representsVin](#page-136-0) set to true shall exist in the configuration. c

According to [\[SWS\\_DM\\_00005\]](#page-20-3) the DoIP transport layer is always implemented and [\[SWS\\_DM\\_CONSTR\\_00207\]](#page-75-4) always applies. For completeness it is to mention that implementations without DoIP the presence of VINDataIdentifier is recommended, but

In various situations, the [DM](#page-7-4) facilitates reading or writing of particular diagnostic data. One needs to distinguish between internal and external diagnostic data. By definition, internal data is managed by the [DM](#page-7-4) itself, and external data is managed by external applications. In the latter case, communication between [DM](#page-7-4) and the external applica-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-75-2"></span>DM generation at all and forcing the user to provide complete data.

0. c*[\(SRS\\_Diag\\_04140\)](#page-15-11)*

<span id="page-75-0"></span>**7.4 Required Configuration**

[erationCycle](#page-146-2). c*[\(SRS\\_Diag\\_04178\)](#page-16-6)*

<span id="page-75-1"></span>**7.5 Diagnostic Data Management**

<span id="page-75-4"></span>*[\(SRS\\_Eth\\_00026\)](#page-18-6)*

*[\(SRS\\_Eth\\_00026\)](#page-18-6)*

not mandatory.

76 of 172

tion takes place via Service Interfaces. There are several Service Interfaces defined

The purpose of this chapter is to describe the supported use-cases for handling diag-

Recall that a [DiagnosticDataIdentifier](#page-135-1) is composed of [DiagnosticParame](#page-146-6)[ter](#page-146-6)s each of which aggregates a single [DiagnosticDataElement](#page-135-0). In different use cases, it is required to manage diagnostic data either on the level of [Diagnostic-](#page-135-1)

A [DiagnosticDataElement](#page-135-0) is called [internal](#page-9-3) if there exists a [DiagnosticDem-](#page-137-4)[ProvidedDataMapping](#page-137-4) referencing this [DiagnosticDataElement](#page-135-0), otherwise it is

Table [7.1](#page-76-1) gives a list of the supported [internal](#page-9-3) [DiagnosticDataElement](#page-135-0)s, where

**Data Provider** refers to the NameToken defined in the role of [dataProvider](#page-137-5) of the

**Context** defines the exclusive context in which this [DiagnosticDataElement](#page-135-0) is de-

<span id="page-76-1"></span>**Data Provider Content Format Context**

DEM\_CURRENT\_FDC Fault Detection Counter of contextual [DTC](#page-7-5) 1 byte DEM

[DTC](#page-7-5)– Cycles since first failed

[DTC](#page-7-5) – Cycles since last failed

[DTC](#page-7-5) – Failed cycles

Up-counting aging counter of contextual [DTC](#page-7-5), starting at 1 when aging starts

Operation Cycle Counter of contextual

Operation Cycle Counter of contextual

Fault Detection Counter maximum value during current operation cycle of contex-

Fault Detection Counter maximum value

since last clear of contextual [DTC](#page-7-5)

DEM\_OCCCTR Occurrence counter of contextual [DTC](#page-7-5) 1 byte DEM

— AUTOSAR CONFIDENTIAL —

[DataIdentifier](#page-135-1) or on the fine granular level of [DiagnosticDataElement](#page-135-0)s.

nostic data and the way how to configure each use-case within the [DEXT](#page-7-10).

<span id="page-76-0"></span>**7.5.1 Internal and External Diagnostic Data Elements**

associated [DiagnosticDemProvidedDataMapping](#page-137-4),

DEM\_AGINGCTR\_DOWNCNT Down-counting aging counter of contextual [DTC](#page-7-5)

DEM\_AGINGCTR\_UPCNT Up-counting aging counter of contextual [DTC](#page-7-5)

DEM\_FAILED\_CYCLES Operation Cycle Counter of contextual

tual [DTC](#page-7-5)

DEM\_OVFLIND Overflow indication of contextual [DTC](#page-7-5) (0 =

False, 1 = True)

**Format** describes the data format of the [DiagnosticDataElement](#page-135-0).

called an [external](#page-9-3) [DiagnosticDataElement](#page-135-0).

**Content** describes the actual content of the data,

fined (if applicable).

DEM\_AGINGCTR\_UPCNT\_

DEM\_CYCLES\_SINCE\_LAST\_

DEM\_MAX\_FDC\_DURING\_

DEM\_MAX\_FDC\_SINCE\_

CURRENT\_CYCLE

LAST\_CLEAR

77 of 172

DEM\_CYCLES\_SINCE\_

FIRST\_ACTIVE

FIRST\_FAILED

FAILED

concerning diagnostic data.

AUTOSAR AP Release 18-03

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DEM\_SIGNIFICANCE Event significance of contextual [DTC](#page-7-5) (re-

DCM\_SESSION Current session of contextual [Diagnos-](#page-8-1)

DCM\_SECURITY\_LEVEL Current security level of contextual [Di-](#page-8-1)

[DataElement](#page-135-0). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

<span id="page-77-3"></span>context.

78 of 172

[tic Protocol](#page-8-1)

internally managed data value as defined in Table [7.1.](#page-76-1) c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

fer to DemDTCSignificance) (0 = OC-

CURRENCE, 1 = FAULT)

[agnostic Protocol](#page-8-1)

**Table 7.1: Supported [internal](#page-9-3) [DiagnosticDataElement](#page-135-0)s**

<span id="page-77-0"></span>**[SWS\_DM\_00393] Retrieving data for [internal](#page-9-3) [DiagnosticDataElement](#page-135-0)s** d If [DM](#page-7-4) requires to provide or store data configured as [internal](#page-9-3) [DiagnosticDataEle](#page-135-0)[ment](#page-135-0) which is supported by [DM](#page-7-4) according to Table [7.1,](#page-76-1) then [DM](#page-7-4) shall use the respective

<span id="page-77-2"></span>**[SWS\_DM\_CONSTR\_00394] [Internal](#page-9-3) [DiagnosticDataElement](#page-135-0)s are readonly** d A [DiagnosticDataIdentifier](#page-135-1) referenced by a [DiagnosticWrite-](#page-158-1)[DataByIdentifier](#page-158-1) service shall not contain any [internal](#page-9-3) [Diagnostic-](#page-135-0)

An [internal](#page-9-3) [DiagnosticDataElement](#page-135-0) is called [DCM-exclusive](#page-8-17) resp. [DEM](#page-8-17)[exclusive](#page-8-17) if the context of the name token described in Table [7.1](#page-76-1) is set accordingly. The implicit restriction of such [DiagnosticDataElement](#page-135-0)s to the context in which they are defined is made explicit in the following requirements. These requirements are formulated in a way that Table [7.1](#page-76-1) might in future be extended by [internal](#page-9-3) [Di](#page-135-0)[agnosticDataElement](#page-135-0)s not restricted to exclusive use within a DCM resp. DEM

**[SWS\_DM\_CONSTR\_00395] Restriction on [DEM-exclusive](#page-8-17) [Diagnostic-](#page-135-0)[DataElement](#page-135-0)s** d A [DiagnosticParameter](#page-146-6) containing a [DEM-exclusive](#page-8-17) [inter](#page-9-3)[nal](#page-9-3) [DiagnosticDataElement](#page-135-0) shall not be contained in a [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1) referenced by a [DiagnosticReadDataByIdentifier](#page-148-1), nor shall it be contained in a realization of [DiagnosticRoutineSubfunction](#page-150-4). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

<span id="page-77-4"></span>**[SWS\_DM\_CONSTR\_00396] Restriction on [DCM-exclusive](#page-8-17) [Diagnostic-](#page-135-0)[DataElement](#page-135-0)s** d A [DiagnosticParameter](#page-146-6) containing a [DCM-exclusive](#page-8-17) [inter](#page-9-3)[nal](#page-9-3) [DiagnosticDataElement](#page-135-0) shall not be contained in a [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1) referenced by a [DiagnosticDataIdentifierSet](#page-136-5) which is referenced by some [DiagnosticTroubleCodeProps](#page-156-0) in the role of [freezeFrameContent](#page-157-3), nor shall it be contained in a [DiagnosticExtendedDataRecord](#page-143-2). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

Note: The notion of [internal](#page-9-3) and [external](#page-9-3) is exclusively defined for [Diagnos-](#page-135-0)

<span id="page-77-1"></span>**[SWS\_DM\_00397] Retrieving data for [external](#page-9-3) [DiagnosticDataElement](#page-135-0)s** d If [DM](#page-7-4) is required to read data configured as [external](#page-9-3) [DiagnosticDataElement](#page-135-0), then [DM](#page-7-4) shall utilize the associated [RPortPrototype](#page-162-0) typed by the DataElement Service Interface as specified in section [8.2.2.9](#page-114-0) and call its [Read](#page-98-1) method. c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[ticDataElement](#page-135-0)s and does not apply to [DiagnosticDataIdentifier](#page-135-1).

DEM\_PRIORITY Priority of the contextual [DTC](#page-7-5) 1 byte DEM

AUTOSAR AP Release 18-03

1 byte DEM

1 byte DCM

1 byte DCM

Note: In general, there are multiple instances of DataElement Service Interface available in the running system. Which instance to choose for the given request to read an [external](#page-9-3) [DiagnosticDataElement](#page-135-0) is part of system integration. Support for this

The [DM](#page-7-4) supports multiple ways to read or write diagnostic data defined as [Diagnos-](#page-135-1)

• reading each [DiagnosticDataElement](#page-135-0) contained in the [Diagnostic-](#page-135-1)

• reading or writing the [DiagnosticDataIdentifier](#page-135-1) as a whole via the

• reading or writing the [DiagnosticDataIdentifier](#page-135-1) as a whole via the

integration is provided by [DiagnosticMapping](#page-145-2)s described in section [7.5.2.1.](#page-78-1)

[DataIdentifier](#page-135-1) independently as described in section [7.5.1,](#page-76-0)

DataIdentifier service interface as specified in section [8.2.1.5,](#page-98-0)

GenericUDSService service interface as specified in section [8.2.1.3.](#page-94-0)

The method to choose between these ways of data handling is by configuration of [DiagnosticMapping](#page-145-2)s refering to the [DiagnosticDataIdentifier](#page-135-1). This chapter describes the supported [DiagnosticMapping](#page-145-2)s and provides requirements on reading and writing [DiagnosticDataIdentifier](#page-135-1) reflecting the short description above.

There are three types of [DiagnosticMapping](#page-145-2)s related to [DiagnosticDataEle-](#page-135-0)

[DiagnosticDataElement](#page-135-0) or [DiagnosticServiceIn](#page-153-0)[stance](#page-153-0) with (if applicable) reference to [Diagnostic-](#page-135-1)

**Table 7.2: Diagnostic Mappings**

The [DiagnosticDemProvidedDataMapping](#page-137-4) is used to distinguish between [in](#page-9-3)[ternal](#page-9-3) and [external](#page-9-3) [DiagnosticDataElement](#page-135-0) as described in section [7.5.1.](#page-76-0)

The [DiagnosticServiceDataMapping](#page-152-1) is currently not supported as input for the

— AUTOSAR CONFIDENTIAL —

[DiagnosticDataElement](#page-135-0) [DM](#page-7-4) internal data provider

[SwcServiceDependency](#page-170-0)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[DiagnosticDataElement](#page-135-0) [DataPrototype](#page-128-7)

**[DiagnosticMapping](#page-145-2) diagnostics endpoint target endpoint**

[DataIdentifier](#page-135-1)

<span id="page-78-0"></span>**7.5.2 Reading and Writing Diagnostic Data Identifier**

<span id="page-78-1"></span>**7.5.2.1 Supported Diagnostic Mappings**

[ment](#page-135-0)s and [DiagnosticDataIdentifier](#page-135-1):

[DiagnosticDemProvided-](#page-137-4)

[DiagnosticServiceSwMap-](#page-154-0)

[DiagnosticService-](#page-152-1)

[DataMapping](#page-137-4)

[DataMapping](#page-152-1)

configuration of [DM](#page-7-4).

79 of 172

[ping](#page-154-0)

[ticDataIdentifier](#page-135-1):

Concerning the [DiagnosticServiceSwMapping](#page-154-0), the [DM](#page-7-4) configuration supports two kinds of mappings related to [DiagnosticDataElement](#page-135-0) and [Diagnostic-](#page-135-1)

[DiagnosticServiceSwMapping](#page-154-0) maps a [DiagnosticDataElement](#page-135-0) in the role of [diagnosticDataElement](#page-154-1) to a [SwcServiceDependency](#page-170-0) in the role of

[DiagnosticServiceSwMapping](#page-154-0) maps a [DiagnosticDataByIdentifier](#page-135-2) in the role of [serviceInstance](#page-154-3) (with reference to a [DiagnosticAbstract-](#page-129-8)[DataIdentifier](#page-129-8) in the role of [dataIdentifier](#page-135-3)) to a [SwcServiceDepen-](#page-170-0)

[dency](#page-170-0) in the role of [mappedSwcServiceDependencyInExecutable](#page-154-2).

For the second kind of mapping, [DiagnosticDataByIdentifier](#page-135-2) is realized either by a [DiagnosticReadDataByIdentifier](#page-148-1) or by a [DiagnosticWriteDataByI](#page-158-1)[dentifier](#page-158-1), each with reference to an explicitly given [DiagnosticDataIdenti-](#page-135-1)

Details regarding the modeling of diagnostic mappings can be found in the TPS Mani-

<span id="page-79-1"></span>**[SWS\_DM\_00401] Reading Diagnostic Data Identifier on Data Element level** d If [DM](#page-7-4) is required to read data configured as [DiagnosticDataIdentifier](#page-135-1) and at least on of the [DiagnosticDataElement](#page-135-0)s aggregated in this [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1) is referenced by some [DiagnosticMapping](#page-145-2), then [DM](#page-7-4) shall retrieve the data by reading data from each [DiagnosticDataElement](#page-135-0) separately according to

**[SWS\_DM\_00402] Reading Diagnostic Data Identifier by DataIdentifier interface** d If [DM](#page-7-4) is required to read data configured as [DiagnosticDataIdentifier](#page-135-1) which is referenced by a [DiagnosticReadDataByIdentifier](#page-148-1) service and this service is referenced by a [DiagnosticServiceSwMapping](#page-154-0) of [category](#page-161-0) DATA\_IDENTI-FIER, then [DM](#page-7-4) shall use the DataIdentifier interface associated to the [Diag](#page-135-1)[nosticDataIdentifier](#page-135-1) as defined in section [8.2.1.5](#page-98-0) for reading the data. c

**[SWS\_DM\_00403] Reading Diagnostic Data Identifier by GenericUDSService interface** d If [DM](#page-7-4) is required to read data configured as [DiagnosticDataIdentifier](#page-135-1) which is referenced by a [DiagnosticReadDataByIdentifier](#page-148-1) service and this service is referenced by a [DiagnosticServiceSwMapping](#page-154-0) of [category](#page-161-0) GENERIC\_ UDS\_SERVICE, then [DM](#page-7-4) shall use the instance of the GenericUDSService interface referenced by the [DiagnosticServiceSwMapping](#page-154-0) and call its Service method with SID set to 0x22 and requestData set to the [id](#page-129-0) of the [DiagnosticDataIden-](#page-135-1)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[DataIdentifier](#page-135-1):

[fier](#page-135-1).

fest Specification [\[9\]](#page-10-10).

<span id="page-79-3"></span>*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

80 of 172

<span id="page-79-4"></span>[tifier](#page-135-1). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

**Mapping for [DiagnosticDataElement](#page-135-0)s:**

**Mapping for [DiagnosticDataIdentifier](#page-135-1):**

<span id="page-79-0"></span>**7.5.2.2 Reading Diagnostic Data Identifier**

<span id="page-79-2"></span>[\[SWS\\_DM\\_00393\]](#page-77-0) and [\[SWS\\_DM\\_00397\]](#page-77-1). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

[mappedSwcServiceDependencyInExecutable](#page-154-2).

**[SWS\_DM\_00404] Default Service Interface for reading [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1)** d If [DM](#page-7-4) is required to read data configured as [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1) and none of the requirements [\[SWS\\_DM\\_00401\]](#page-79-1), [\[SWS\\_DM\\_00402\]](#page-79-2), [\[SWS\\_DM\\_00403\]](#page-79-3) applies, then [DM](#page-7-4) shall utilize the associated [RPortPrototype](#page-162-0) typed by the DataIdentifier Service Interface as specified in section [8.2.1.5](#page-98-0) and

Note: The default configuration as described in [\[SWS\\_DM\\_00404\]](#page-79-4) assumes that there is a single instance of [PPortPrototype](#page-162-1) defined in the system matching the [RPort-](#page-162-0)[Prototype](#page-162-0) associated to the requested [DiagnosticDataIdentifier](#page-135-1) as defined in section [8.2.1.5.](#page-98-0) In this case, it is part of integration step to link these two ports.

<span id="page-80-1"></span>**[SWS\_DM\_00405] Writing Diagnostic Data Identifier by DataIdentifier interface** d If [DM](#page-7-4) is required to write data configured as [DiagnosticDataIdentifier](#page-135-1) which is referenced by a [DiagnosticWriteDataByIdentifier](#page-158-1) service and this service is referenced by a [DiagnosticServiceSwMapping](#page-154-0) of [category](#page-161-0) DATA\_IDEN-TIFIER, then [DM](#page-7-4) shall use the DataIdentifier interface associated to the [Di](#page-135-1)[agnosticDataIdentifier](#page-135-1) as defined in section [8.2.1.5](#page-98-0) for writing the data. c

**[SWS\_DM\_00406] Writing Diagnostic Data Identifier by GenericUDSService interface** d If [DM](#page-7-4) is required to writing data configured as [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1) which is referenced by a [DiagnosticWriteDataByIdentifier](#page-158-1) service and this service is referenced by a [DiagnosticServiceSwMapping](#page-154-0) of [category](#page-161-0) GENERIC\_UDS\_SERVICE, then [DM](#page-7-4) shall use the instance of the GenericUDSService interface referenced by the [DiagnosticServiceSwMapping](#page-154-0) and call its Service method with SID set to 0x2E and requestData set to the [id](#page-129-0) of this [Diag](#page-135-1)[nosticDataIdentifier](#page-135-1) followed by the data to be written to this [Diagnostic-](#page-135-1)

<span id="page-80-3"></span>**[SWS\_DM\_00407] Default Service Interface for writing [DiagnosticDataIden](#page-135-1)[tifier](#page-135-1)** d If [DM](#page-7-4) is required to write data configured as [DiagnosticDataIdenti](#page-135-1)[fier](#page-135-1) and none of the requirements [\[SWS\\_DM\\_00405\]](#page-80-1), [\[SWS\\_DM\\_00406\]](#page-80-2) applies, then [DM](#page-7-4) shall utilize the associated [RPortPrototype](#page-162-0) typed by the DataIdentifier Service Interface as specified in section [8.2.1.5](#page-98-0) and call its [Write](#page-98-2) method. c

Note: The default configuration as described in [\[SWS\\_DM\\_00407\]](#page-80-3) assumes that there is a single instance of [PPortPrototype](#page-162-1) defined in the system matching the [RPort-](#page-162-0)[Prototype](#page-162-0) associated to the requested [DiagnosticDataIdentifier](#page-135-1) as defined in section [8.2.1.5.](#page-98-0) In this case, it is part of integration step to link these two ports.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

call its [Read](#page-98-1) method. c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

<span id="page-80-0"></span>**7.5.2.3 Writing Diagnostic Data Identifier**

[DataIdentifier](#page-135-1). c*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

<span id="page-80-2"></span>*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

*[\(SRS\\_Diag\\_04097\)](#page-14-3)*

81 of 172

<span id="page-81-0"></span>**8 API specification**

This chapter lists all types provided by the [DM](#page-7-4).

<span id="page-81-3"></span>**8.1.1.1 DiagnosticConversationStatusType**

*Name* DiagnosticConversationStatusType

*Subelements* activityStatus [ActivityStatusType](#page-81-7)

*Description* Represents the status of an active conversation.

<span id="page-81-10"></span>diagnosticSession [DiagnosticSessionType](#page-81-8)

<span id="page-81-7"></span>diagnosticSecurityLevel [DiagnosticSecurityLevelType](#page-81-9)

**Table 8.1: Implementation Data Type - DiagnosticConversationStatusType**

kActive 0x00 Currently active; i.e. request is curretnly processed or non-default session is active.

<span id="page-81-8"></span>**Table 8.2: Implementation Data Type - ActivityStatusType**

**Table 8.3: Implementation Data Type - DiagnosticSessionType**

— AUTOSAR CONFIDENTIAL —

<span id="page-81-9"></span>Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-81-2"></span>**8.1.1 Diagnostic service management**

*Kind* STRUCTURE

*Derived from* -

<span id="page-81-4"></span>**8.1.1.2 ActivityStatusType**

*Kind* TYPE *Derived from* uint8

*Name* ActivityStatusType

*Description* Type used in TBD

<span id="page-81-5"></span>**8.1.1.3 DiagnosticSessionType**

*Kind* STRING *Derived from* -

*Kind* STRING

82 of 172

*Name* DiagnosticSessionType

<span id="page-81-6"></span>**8.1.1.4 DiagnosticSecurityLevelType**

*Name* DiagnosticSecurityLevelType

*Description* Represents the Diagnostic Session.

*Range / Symbol Limit Description*

kInactive 0x01 Currently not active

<span id="page-81-1"></span>**8.1 Type definitions**

*Derived from* -

*Derived from* -

<span id="page-82-1"></span>**8.1.1.6 UdsAddressType**

*Kind* TYPE *Derived from* uint16

<span id="page-82-2"></span>**8.1.1.7 ByteVectorType**

*Derived from* -

<span id="page-82-3"></span>**8.1.1.8 MetaInfoKeyType**

83 of 172

*Name* UdsAddressType

*Name* ByteVectorType *Kind* VECTOR *Subelements* byte uint8

*Description* DataArrayType

*Name* MetaInfoKeyType

*Range / Symbol Limit Description*

*Kind* STRING *Derived from* -

*Description* Represents the Diagnostic Security Level.

<span id="page-82-0"></span>**8.1.1.5 DiagnosticConversationIdentifierType**

*Name* DiagnosticConversationIdentifierType

*Kind* STRUCTURE

*Subelements* diagnosticProtocolKind

**Table 8.4: Implementation Data Type - DiagnosticSecurityLevelType**

**Table 8.5: Implementation Data Type - DiagnosticConversationIdentifierType**

<span id="page-82-6"></span><span id="page-82-4"></span>**Table 8.6: Implementation Data Type - UdsAddressType**

**Table 8.7: Implementation Data Type - ByteVectorType**

*Description* Represents the predefined/valid keys, which are available within the optional MetaInfo the

kSA 0x00 UDS Source Address from which the diagnostic request has been sent.

— AUTOSAR CONFIDENTIAL —

have the stringified value "F0"

The value in the MetaInf Map for this key, will be a stringified form of UDS source address in hex. For example tester SA of decimal 240 will

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-82-5"></span>DM provides in service processor calls.

<span id="page-82-7"></span>targetAddress [UdsAddressType](#page-82-4) sourceAddress [UdsAddressType](#page-82-4)

*Description* Characterizes an ongoing Diagnostic Conversation.

*Description* Represents the UDS Address as defined in ISO-14229-1.

The value in the MetaInf Map for this key, will be a stringified form of UDS source address in hex. For example TA of decimal 59 will have the

The value in the MetaInf Map for this key, will be the stringified decimal

value in the MetaInf Map for this key, will be either "PHYS" or "FUNC"

current request. The value in the MetaInf Map for this key, will be the

in case of DoIP is used as UDS transport layer (this might be of interest in case the ECU is multi-homed and could receive diagnostic requests via DoIP on different interfaces). The value in the MetaInf Map for this

received in case of DoIP is used as UDS transport layer. The value in

received in case of DoIP is used as UDS transport layer. The value in the MetaInf Map for this key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts

received in case of DoIP is used as UDS transport layer. The value in

<span id="page-83-2"></span>Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts separated with

the MetaInf Map for this key, will be the stringified decimal

separated with ":" according to section 2.2 of RFC 4291)

the MetaInf Map for this key, will be the stringified decimal

kTA 0x01 UDS Target Address to which the diagnostic request has been sent.

kRequestType 0x03 Indicator whether request is functional or physical addressed. The

kSuppPosResponse 0x06 Key for the flag, whether positive response shall be suppressed for

kProtocolId 0x07 The identifier which can be used to call FindService(PROTOCOL\_ID) to

kDoIPLocalIP 0x08 Key for the local IP address on which the current request gets received

kDoIPLocalPort 0x09 Key for the local port number on which the current request gets

kDoIPRemoteIP 0x0A Key for the remote IP address on which the current request gets

kDoIPRemotePort 0x0B Key for the remote port number on which the current request gets

<span id="page-83-3"></span>metaInfoValue [MetaInfoValueType](#page-83-2)

*Description* Meta-Inf map, which contains key-value pairs of MetaInfoKeyType, MetaInfoValueType. **Table 8.9: Implementation Data Type - MetaInfoType**

— AUTOSAR CONFIDENTIAL —

<span id="page-83-0"></span>**8.1.1.9 MetaInfoType**

*Derived from* -

<span id="page-83-1"></span>**8.1.1.10 MetaInfoValueType**

*Kind* STRING *Derived from* -

84 of 172

*Name* MetaInfoValueType

*Name* MetaInfoType *Kind* ASSOCIATIVE\_MAP

*Subelements* metaInfoKey [MetaInfoKeyType](#page-82-5)

**Table 8.8: Implementation Data Type - MetaInfoKeyType**

stringified value "3B" kRequestHandle 0x02 Key for the RequestHandle parameter of the current service request.

either "TRUE" or "FLASE"

representation of the RequestHandle.

find the DiagnosticConversation ServiceInstance.

":" according to section 2.2 of RFC 4291

representation of the port number.

representation of the port number.

<span id="page-84-6"></span>**Table 8.10: Implementation Data Type - MetaInfoValueType**

**Table 8.11: Implementation Data Type - KeyCompareResultType**

kDTCSettingOn 0x00 Updating of diagnostic trouble code status bits is under normal

kDTCSettingOff 0x01 Updating of diagnostic trouble code status bits is stopped

<span id="page-84-4"></span>operating conditions

**Table 8.12: Implementation Data Type - ControlDtcStatusType**

**Table 8.13: Implementation Data Type - CommunicationControlStatusType**

*Description* Type used in the method confirmed for the status of the service processing

— AUTOSAR CONFIDENTIAL —

<span id="page-84-5"></span>Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

kResPosOk 0x00 Positive response has been sent out successfully kResPosNotOk 0x01 Positive response has not been sent out successfully kResNegOk 0x02 Negative response has been sent out successfull

*Description*

*Description*

<span id="page-84-0"></span>**8.1.1.11 KeyCompareResultType**

*Kind* TYPE *Derived from* uint8

<span id="page-84-1"></span>**8.1.1.12 ControlDtcStatusType**

*Kind* TYPE *Derived from* uint8

*Kind* TYPE *Derived from* uint8

*Kind* TYPE *Derived from* uint8

85 of 172

<span id="page-84-3"></span>**8.1.1.14 ConfirmationStatusType**

*Name* ConfirmationStatusType

*Range / Symbol Limit Description*

*Name* ControlDtcStatusType

*Description* Type for ControlDTCStatus status *Range / Symbol Limit Description*

<span id="page-84-2"></span>**8.1.1.13 CommunicationControlStatusType**

*Name* CommunicationControlStatusType

*Description* CommunicationControlStatusType

*Name* KeyCompareResultType

*Range / Symbol Limit Description* kKeyValid 0x00 Key is valid kKeyInvalid 0x01 Key is invalid

kResNegNotOk 0x03 Negative response has not been sent out successfully

**Table 8.14: Implementation Data Type - ConfirmationStatusType**

<span id="page-85-6"></span>**Table 8.15: Implementation Data Type - StateType**

<span id="page-85-5"></span>**Table 8.16: Implementation Data Type - SIDType**

kBusy 0x01 DTC not cleared, as another clearing process is in progress. The caller can retry later

**Table 8.17: Implementation Data Type - ClearFailedReasonType**

— AUTOSAR CONFIDENTIAL —

<span id="page-85-4"></span>Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

kResPosSuppressed 0x04 Positive answer suppressed

<span id="page-85-0"></span>**8.1.1.15 StateType**

<span id="page-85-1"></span>**8.1.1.16 SIDType**

*Name* StateType *Kind* TYPE *Derived from* boolean *Description* boolean

*Name* SIDType *Kind* TYPE *Derived from* uint8 *Description* SIDType

<span id="page-85-2"></span>**8.1.1.17 ClearFailedReasonType**

*Kind* TYPE *Derived from* uint8

*Name* ClearFailedReasonType

*Description* ClearFailedReasonType

<span id="page-85-3"></span>**8.1.1.18 UDSResponseCodeType**

*Kind* TYPE *Derived from* uint8

86 of 172

*Name* UDSResponseCodeType

*Description* UDSResponseCodeType *Range / Symbol Limit Description* kGeneralReject 0x10 According to ISO kServiceNotSupported 0x11 According to ISO kSubfunctionNotSupported 0x12 According to ISO

*Range / Symbol Limit Description*

kFailed 0x00 Failed to clear the DTC due to any other reason

kMemoryError 0x02 An error occurred during erasing a memory location kWrongDtc 0x03 DTC value does not exist in the current configuration

0x13 According to ISO

0x25 According to ISO

0x26 According to ISO

0x37 According to ISO

0x78 According to ISO

0x7E According to ISO

0x7F According to ISO

kNoProcessingNoResponse 0xFF Deviating from ISO - no further service processing and no response

*Description* Represents the status information reported by AAs being relevant for error monitoring.

kFdcThresholdReached 0x04 Monitor triggers the storage of ExtendedDataRecords and Freeze

kResetTestFailed 0x05 Reset TestFailed Bit without any other side effects like readiness

— AUTOSAR CONFIDENTIAL —

Frames (if the triggering condition is connected to this threshold).

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

kPassed 0x00 Monitor reports qualified test result passed. kFailed 0x01 Monitor reports qualified test result failed

kFreezeDebouncing 0x06 Freeze the internal debounce counter/timer. kResetDebouncing 0x07 Reset the internal debounce counter/timer. kPrestore 0x08 Capture and prestores the freeze frame data.

kPrepassed 0x02 Monitor reports unqualified test result pre-passed. kPrefailed 0x03 Monitor reports unqualified test result pre-failed.

**Table 8.18: Implementation Data Type - UDSResponseCodeType**

<span id="page-86-2"></span>(silently ignore request message).

kBusyRepeatRequest 0x21 According to ISO kConditionsNotCorrect 0x22 According to ISO kRequestSequenceError 0x24 According to ISO

kRequestOutOfRange 0x31 According to ISO kSecurityAccessDenied 0x33 According to ISO kInvalidKey 0x35 According to ISO kExceedNumberOfAttempts 0x36 According to ISO

kUploadDownloadNotAccepted 0x70 According to ISO kTransferDataSuspended 0x71 According to ISO kGeneralProgrammingFailure 0x72 According to ISO kWrongBlockSequenceCounter 0x73 According to ISO

kIncorrectMessageLengthOr

kNoResponseFromSubnet

kFailurePreventsExecutionOf

kRequiredTimeDelayNot

kRequestCorrectlyReceived ResponsePending

kSubFunctionNotSupportedIn

kServiceNotSupportedInActive

<span id="page-86-0"></span>**8.1.2 Event memory management**

*Name* MonitorActionType

*Range / Symbol Limit Description*

<span id="page-86-1"></span>**8.1.2.1 MonitorActionType**

*Kind* TYPE *Derived from* uint8

ActiveSession

Session

87 of 172

InvalidFormat

Component

Expired

RequestedAction

<span id="page-87-3"></span>FDC < 127)

FDC < 127)

127)

127)

FDC < 0)

FDC < 0)

-128 or FDC = 127)

-128 or FDC = 127)

storage conditions fulfilled)

<span id="page-87-4"></span>storage conditions fulfilled)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Debouncing complete && enable conditions /

Debouncing complete && enable conditions /

kClearPrestore 0x09 Clears a prestored freeze frame.

*Name Limit Mask State Description*

<span id="page-87-0"></span>**8.1.2.2 DebouncingStateType**

*Kind* TYPE *Derived from* uint8

<span id="page-87-1"></span>**8.1.2.3 DTCFormatType**

*Kind* TYPE *Derived from* uint8

kDTCFormatOBD 0 kDTCFormatUDS 1 kDTCFormatJ1939 2

<span id="page-87-2"></span>**8.1.2.4 DTCGroupType**

88 of 172

*Name* DTCFormatType

*Description* DTCFormatType

*Range / Symbol Limit Description*

*Name* DebouncingStateType

*Description* DebouncingStateType

**Table 8.19: Implementation Data Type - MonitorActionType**

kTemporarilyDefective 0 0x01 FALSE Bit 0: Temporarily Defective (corresponds to 0 <

kTemporarilyDefective 1 0x01 TRUE Bit 0: Temporarily Defective (corresponds to 0 <

kFinallyDefective 0 0x02 FALSE Bit 1: finally Defective (corresponds to FDC =

kFinallyDefective 2 0x02 TRUE Bit 1: finally Defective (corresponds to FDC =

kTemporarilyHealed 0 0x04 FALSE Bit 2: temporarily healed (corresponds to -128 <

kTemporarilyHealed 4 0x04 TRUE Bit 2: temporarily healed (corresponds to -128 <

kTestComplete 0 0x08 FALSE Bit 3: Test complete (corresponds to FDC =

kTestComplete 8 0x08 TRUE Bit 3: Test complete (corresponds to FDC =

kDTRUpdate 0 0x10 FALSE Bit 4: DTR Update (= Test complete &&

kDTRUpdate 16 0x10 TRUE Bit 4: DTR Update (= Test complete &&

**Table 8.20: Implementation Data Type - DebouncingStateType**

**Table 8.21: Implementation Data Type - DTCFormatType**

— AUTOSAR CONFIDENTIAL —

<span id="page-88-6"></span>**Table 8.22: Implementation Data Type - DTCGroupType**

**Table 8.23: Implementation Data Type - DTCStatusChangedType**

<span id="page-88-4"></span><span id="page-88-3"></span>**Table 8.24: Implementation Data Type - DTCType**

<span id="page-88-5"></span>udsStatusByteOld [UdsStatusByteType](#page-88-4) udsStatusByteNew [UdsStatusByteType](#page-88-4)

*Name* DTCGroupType

<span id="page-88-0"></span>**8.1.2.5 DTCStatusChangedType**

*Kind* STRUCTURE *Subelements* DTC [DTCType](#page-88-3)

*Derived from* -

*Name* DTCType *Kind* TYPE *Derived from* uint32 *Description* uint32

<span id="page-88-2"></span>**8.1.2.7 UdsStatusByteType**

*Kind* TYPE *Derived from* uint8

89 of 172

*Name* UdsStatusByteType

*Description* UdsStatusByteType

*Name Limit Mask State Description* kUDSStatusTF 0 0x01 FALSE bit 0: TestFailed kUDSStatusTF 1 0x01 TRUE bit 0: TestFailed

kUDSStatusPDTC 0 0x04 FALSE bit 2: PendingDTC kUDSStatusPDTC 4 0x04 TRUE bit 2: PendingDTC kUDSStatusCDTC 0 0x08 FALSE bit 3: ConfirmedDTC kUDSStatusCDTC 8 0x08 TRUE bit 3: ConfirmedDTC

kUDSStatusTFTOC 0 0x02 FALSE bit 1: TestFailedThisOperationCycle kUDSStatusTFTOC 2 0x02 TRUE bit 1: TestFailedThisOperationCycle

kUDSStatusTNCSLC 0 0x10 FALSE bit 4: TestNotCompletedSinceLastClear kUDSStatusTNCSLC 16 0x10 TRUE bit 4: TestNotCompletedSinceLastClear

kUDSStatusTNCTOC 0 0x40 FALSE bit 6: TestNotCompletedThisOperationCycle

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

kUDSStatusTFSLC 0 0x20 FALSE bit 5: TestFailedSinceLastClear kUDSStatusTFSLC 32 0x20 TRUE bit 5: TestFailedSinceLastClear

<span id="page-88-1"></span>**8.1.2.6 DTCType**

*Name* DTCStatusChangedType

*Description* DTCStatusChangedType

*Kind* TYPE *Derived from* uint32 *Description* uint32

kUDSStatusTNCTOC 64 0x40 TRUE bit 6: TestNotCompletedThisOperationCycle

<span id="page-89-3"></span>**Table 8.25: Implementation Data Type - UdsStatusByteType**

kUDSStatusWIR 0 0x80 FALSE bit 7: WarningIndicatorRequested kUDSStatusWIR 128 0x80 TRUE bit 7: WarningIndicatorRequested

kUDSStatusTFTOC 0 0x02 FALSE bit 1: TestFailedThisOperationCycle kUDSStatusTFTOC 2 0x02 TRUE bit 1: TestFailedThisOperationCycle

kUDSStatusTNCTOC 0 0x40 FALSE bit 6: TestNotCompletedThisOperationCycle kUDSStatusTNCTOC 64 0x40 TRUE bit 6: TestNotCompletedThisOperationCycle **Table 8.26: Implementation Data Type - EventStatusByteType**

<span id="page-89-5"></span><span id="page-89-4"></span>**Table 8.27: Implementation Data Type - FaultDetectionCounterType**

**Table 8.28: Implementation Data Type - IndicatorStatusType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-89-0"></span>**8.1.2.8 EventStatusByteType**

*Kind* TYPE *Derived from* uint8

*Name* EventStatusByteType

*Description* EventStatusByteType

<span id="page-89-1"></span>**8.1.2.9 FaultDetectionCounterType**

*Kind* TYPE *Derived from* sint8 *Description* sint8

<span id="page-89-2"></span>**8.1.2.10 IndicatorStatusTyp**

*Kind* TYPE *Derived from* uint8

90 of 172

*Name* IndicatorStatusType

*Description* IndicatorStatusType

*Range / Symbol Limit Description* kOff 0x00 Indicator off mode

kContinous 0x01 Indicator continuously on mode

kSlowFlash 0x04 Indicator slow flashing mode kFastFlash 0x05 Indicator fast flashing mode kOnDemand 0x06 Indicator on-demand mode kShort 0x07 Indicator short mode

kBlinkingAndContinous 0x03 Indicator blinking or continuously on mode

kBlinking 0x02 Indicator blinking mode

*Name* FaultDetectionCounterType

*Name Limit Mask State Description* kUDSStatusTF 0 0x01 FALSE bit 0: TestFailed kUDSStatusTF 1 0x01 TRUE bit 0: TestFailed

<span id="page-90-0"></span>**8.1.2.11 InitMonitorReasonType**

*Kind* TYPE *Derived from* uint8

*Name* InitMonitorReasonType

*Description* InitMonitorReasonType

<span id="page-90-1"></span>**8.1.2.12 OperationCycleStateType**

<span id="page-90-2"></span>**8.1.2.13 SnapshotDataRecordType**

*Kind* STRUCTURE

*Derived from* -

*Derived from* -

91 of 172

*Name* SnapshotDataRecordType

<span id="page-90-3"></span>**8.1.2.14 SnapshotRecordUpdatedType**

*Kind* STRUCTURE *Subelements* DTC [DTCType](#page-88-3)

*Name* SnapshotRecordUpdatedType

*Subelements* snapshotRecordNumber uint8

*Kind* TYPE *Derived from* uint8

*Name* OperationCycleStateType

*Range / Symbol Limit Description*

*Range / Symbol Limit Description*

kClear 0x00 Event was cleared and all internal values and states are reset.

<span id="page-90-5"></span><span id="page-90-4"></span>**Table 8.29: Implementation Data Type - InitMonitorReasonType**

**Table 8.30: Implementation Data Type - OperationCycleStateType**

<span id="page-90-6"></span>snapshotDataElements [ByteVectorType](#page-82-6)

*Description* Type containing a snapshot record number and its data of the snapshot record

**Table 8.31: Implementation Data Type - SnapshotDataRecordType**

<span id="page-90-7"></span>snapshotDataRecord [SnapshotDataRecordType](#page-90-6)

*Description* Contains the content of the updated snapshot record and the corresponding DTC number. **Table 8.32: Implementation Data Type - SnapshotRecordUpdatedType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

kRestart 0x01 Operation cycle of the event was (re-)started kReenabled 0x02 Enable conditions or DTC settings re-enabled.

kStorageReenabled 0x03 Storage condition reenabled.

*Description* Represents the state information of operation cycles.

kStart 0x00 Start/restart the operation cycle.

kEnd 0x01 End the operation cycle

<span id="page-91-0"></span>**8.1.3 Diagnostic Over IP**

*Name* GIDstatusType *Kind* STRUCTURE *Subelements* GID [GIDType](#page-91-6)

> <span id="page-91-7"></span>furtherActionReq uint8 syncStatus uint8

*Description* Type used in the method confirmed for the status of the service processing

This chapter lists all provided and required service interfaces of the [DM](#page-7-4).

*Kind* ProvidedPort *Interface* DiagnosticServer

**Table 8.35: Port - DiagnosticServer\_{SoftwareCluster}**

**Table 8.36: Service Interfaces - DiagnosticServer**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table 8.33: Implementation Data Type - GIDstatusType**

<span id="page-91-6"></span>**Table 8.34: Implementation Data Type - GIDType**

<span id="page-91-1"></span>**8.1.3.1 GIDstatusType**

*Derived from* -

*Name* GIDType *Kind* ARRAY *Derived from* -

<span id="page-91-3"></span>**8.2 Service Interfaces**

<span id="page-91-5"></span>**8.2.1.1 DiagnosticServer**

<span id="page-91-4"></span>**8.2.1 Diagnostic service management**

*Name* DiagnosticServer\_{SoftwareCluster}

*Variation* For each SoftwareCluster.

*Name* DiagnosticServer

Service Interface

Method

92 of 172

*Description* Provides information about the ControlDTCStatus

<span id="page-91-2"></span>**8.1.3.2 GIDType**

*Description*

Port

**Table 8.37: Service Interface DiagnosticServer - Method: EnableControlDTC**

**Table 8.38: Service Interface DiagnosticServer - Field: ControlDTCStatus**

**Table 8.39: Port - DiagnosticConversation\_{SoftwareCluster}\_{Number}**

**Table 8.40: Service Interfaces - DiagnosticConversation**

*Description* Method to cancel the current diagnostic conversation. This includes current request execution and

**Table 8.41: Service Interface DiagnosticConversation - Method: Cancel**

*Description* Contains the identifier (i.e. DiagnosticProtocolKind, TargetAddress, SourceAddress) of the diagnostic

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-92-1"></span>reset of any conversation-specific states i.e. Session or Security.

*Kind* ProvidedPort *Interface* DiagnosticConversation

*Name* EnableControlDTC

*Name* ControlDTCStatus

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* ENABLED

*Type* [ControlDtcStatusType](#page-84-4)

<span id="page-92-0"></span>**8.2.1.2 DiagnosticConversation**

<span id="page-92-2"></span>*Name* DiagnosticConversation

Fields

Port

Service Interface

*Name* Cancel

*Name* Identifier

*HasGetter* true

conversation.

*Type* [DiagnosticConversationIdentifierType](#page-82-7)

Method

Fields

93 of 172

*Description* Enforce restoring DTC setting.

*Description* Contains the current status of the ControlDTCStatus

*Name* DiagnosticConversation\_{SoftwareCluster}\_{Number}

*Variation* For each DiagnosticConversation within each SoftwareCluster.

*Description* Provides information about diagnostic protocols.

**Table 8.42: Service Interface DiagnosticConversation - Field: Identifier**

**Table 8.43: Service Interface DiagnosticConversation - Field: Status**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Description* Contains the current status (i.e. ActivityStatus, Session, SecurityLevel) of the diagnostic

*HasNotifier* true *HasSetter* false

*Name* Status

*HasGetter* true *HasNotifier* true *HasSetter* false

94 of 172

*Init-Value* To be done: specify value

<span id="page-93-0"></span>conversation.

*Init-Value* To be done: specify value

*Type* [DiagnosticConversationStatusType](#page-81-10)

<span id="page-94-0"></span>**8.2.1.3 GenericUDSService**

DID, RID,...).

*Name* GenericUDSService

*Name* HandleMessage

SID

*Type* [SIDType](#page-85-5)

*Description* Diagnostic request data. *Type* [ByteVectorType](#page-82-6)

*Description* MetaInfo of the request.

*Description* Diagnostic response data. *Type* [ByteVectorType](#page-82-6)

*Type* [MetaInfoType](#page-83-3)

*Variation* -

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

*Name* GenericUDSService\_{SoftwareCluster}\_{DiagnosticServiceSwMapping}

*Variation* For each DiagnosticServiceSwMapping within each SoftwareCluster .

*Kind* RequiredPort *Interface* GenericUDSService

*Description* Called for any request messsage of the mapped DiagnosticServiceSwMapping.

*Description* Diagnostic Request Service Identifier.

*Description* Generic handler for UDS services. Can be mapped to any single diagnostic object (SID, Sub-Function,

**Table 8.44: Port - GenericUDSService\_{SoftwareCluster}\_{DiagnosticServiceSwMap-**

**Table 8.45: Service Interfaces - GenericUDSService**

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table 8.46: Service Interface GenericUDSService - Method: HandleMessage**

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

95 of 172

*Name* Cancel

*Parameter*

96 of 172

*Description* Called if the current conversation is canceled.

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

**Table 8.47: Service Interface GenericUDSService - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Type* [MetaInfoType](#page-83-3)

metaInfo

<span id="page-96-0"></span>**8.2.1.4 ServiceValidation**

*Name* ServiceValidation\_{SoftwareCluster}\_{DiagnosticServiceSwMapping}

*Variation* For each DiagnosticServiceSwMapping within each SoftwareCluster.

*Description* This service is the manufacturer/supplier notification handler.

*Kind* RequiredPort *Interface* ServiceValidation

**Table 8.48: Port - ServiceValidation\_{SoftwareCluster}\_{DiagnosticServiceSwMapping}**

**Table 8.49: Service Interfaces - ServiceValidation**

**Table 8.50: Service Interface ServiceValidation - Method: Validate**

*Description* This method is called by DM on a configured manufacturer/supplier notification handler, when a diagnostic request has been finished, to notify the handler about the outcome.

— AUTOSAR CONFIDENTIAL —

*Description* status/outcome of the service processing.

*Type* [ConfirmationStatusType](#page-84-5)

*Description* Diagnostic request message including SID.

*Type* [ByteVectorType](#page-82-6)

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Service Interface

*Possible Errors*

Method

*Parameter*

*Parameter*

*Possible Application Errors*

*Parameter*

97 of 172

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

metaInfo

*Parameter*

98 of 172

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

**Table 8.51: Service Interface ServiceValidation - Method: Confirmation**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Type* [MetaInfoType](#page-83-3)

<span id="page-98-0"></span>**8.2.1.5 DataIdentifier**

Service Interface

*Name* Read

<span id="page-98-1"></span>metaInfo

*Type*

*Variation* -

*Direction* IN

*Direction* OUT

UDSService Failed

<span id="page-98-2"></span>metaInfo

*Variation* -

*Direction* IN

*Possible Errors*

Method

*Parameter*

*Parameter*

*Possible Application Errors*

*Parameter*

99 of 172

*Name* Write

*Name* DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}

*Variation* For each SoftwareCluster get all DataIdentifiers.

*Description* This is the default service interface for a DiagnosticDataIdentifier.

*Name* DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

dataRecord\_{DiagnosticDataElement}

*Kind* RequiredPort *Interface* DataIdentifier\_{Software

**Table 8.52: Port - DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}**

*Variation* For each DiagnosticDataIdentifier get all DiagnosticDataIdentifier within each SoftwareCluster.

*Description* Called for ReadDataByIdentifer request for this DiagnosticDataIdentifier (if configured).

*Description* DataElement within response message.

Element}.shortname.

*Description* Called for WriteDataByIdentifer request for this DiagnosticDataIdentifier (if configured).

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

**Table 8.53: Service Interfaces - DataIdentifier**

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Variation* For each DiagnosticDataIdentifier get all its DiagnosticParameters. The

**Table 8.54: Service Interface DataIdentifier - Method: Read**

— AUTOSAR CONFIDENTIAL —

Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

AUTOSAR AP Release 18-03

Cluster}\_{DiagnosticDataIdentifier}

dataRecord\_{DiagnosticDataElement}

*Type*

*Direction* IN

*Description* Called if the current conversation is canceled.

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

UDSService Failed

metaInfo

*Parameter*

*Possible Application Errors*

*Parameter*

100 of 172

*Name* Cancel

*Description* DataElement within the request message.

Element}.shortname.

*Variation* For each DiagnosticDataIdentifier get all its DiagnosticParameters. The

**Table 8.55: Service Interface DataIdentifier - Method: Write**

**Table 8.56: Service Interface DataIdentifier - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

<span id="page-100-0"></span>**8.2.1.6 RoutineService**

Service Interface

*Possible Errors*

Methods

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

101 of 172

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

*Type*

metaInfo

*Type*

<span id="page-100-1"></span>req\_{DiagnosticDataElement}

*Variation* For each Routine get all DiagnosticRoutine within each SoftwareCluster.

Element}.shortname.

Element}.shortname.

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

resp\_{DiagnosticDataElement}

*Description* Requires application providing methods of configured signature.

*Kind* RequiredPort *Interface* RoutineService\_{Software

**Table 8.57: Port - RoutineService\_{SoftwareCluster}\_{DiagnosticRoutine}**

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

*Description* IN-Parameter of the start sub-function according to DiagnosticRoutine.

*Description* OUT-Parameter of the start sub-function according to DiagnosticRoutine.

**Table 8.59: Service Interface RoutineService - Method: Start**

— AUTOSAR CONFIDENTIAL —

*Variation* For each Method get all DiagnosticDataElements below attribute "response".

The Short-Name of this AttributeDataPrototype is Resp\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Variation* For each Method get all DiagnosticDataElements below attribute "request". The Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

**Table 8.58: Service Interfaces - RoutineService**

Port

AUTOSAR AP Release 18-03

Cluster}\_{DiagnosticRoutine}

*Description* IN-Parameter of the stop sub-function according to DiagnosticRoutine.

*Description* OUT-Parameter of the start sub-function according to DiagnosticRoutine.

**Table 8.60: Service Interface RoutineService - Method: Stop**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Description* IN-Parameter of the requestResults sub-function according to Diagnostic

*Variation* For each Method get all DiagnosticDataElements below attribute "request". The Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

*Variation* For each Method get all DiagnosticDataElements below attribute "response".

The Short-Name of this AttributeDataPrototype is Resp\_{DiagnosticData

<span id="page-101-0"></span>errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Element}.shortname.

Element}.shortname.

*Description* Called for sub-function requestRoutineResults of a routine if configured.

Routine.

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

Element}.shortname.

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

resp\_{DiagnosticDataElement}

*Variation* For each Method get all DiagnosticDataElements below attribute "request". The Short-Name of this AttributeDataPrototype is Req\_{DiagnosticData

*Name* Stop

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

*Parameter*

*Parameter*

102 of 172

*Description* Called for sub-function stop of a routine if configured.

<span id="page-101-1"></span>req\_{DiagnosticDataElement}

*Type* uint8

*Direction* IN

*Variation* -

*Direction* IN

*Direction* OUT

*Variation* Let Method Routine.getAttribut("requestResults"). req\_{DiagnosticDataElement}

*Direction* IN

*Variation* -

*Direction* IN

UDSService Failed

metaInfo

*Type*

*Name* RequestResults

*Type*

metaInfo

*Variation* Let Method Routine.getAttribut("stop").

*Description* OUT-Parameter of the requestRoutineResults sub-function according to

**Table 8.61: Service Interface RoutineService - Method: RequestResults**

**Table 8.62: Service Interface RoutineService - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Variation* For each Method get all DiagnosticDataElements below attribute "response".

The Short-Name of this AttributeDataPrototype is Resp\_{DiagnosticData

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

resp\_{DiagnosticDataElement}

*Direction* OUT

*Description* Called if the current conversation is canceled.

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

UDSService Failed

metaInfo

*Type*

*Parameter*

*Possible Application Errors*

*Parameter*

103 of 172

*Name* Cancel

DiagnosticRoutine.

Element}.shortname.

<span id="page-103-0"></span>**8.2.1.7 SecurityAccess**

*Description* SecurityAccess.

*Name* SecurityAccess

*Name* GetSeed

<span id="page-103-1"></span>SecurityAccess)

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

UDSService Failed

<span id="page-103-2"></span>Access).

*Name* CompareKey

*Direction* OUT

metaInfo

seed

securityAccessDataRecord

*Type* [ByteVectorType](#page-82-6)

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

*Description* provided seed *Type* [ByteVectorType](#page-82-6)

Service Interface

*Possible Errors*

Methods

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

104 of 172

*Name* SecurityAccess\_{SoftwareCluster}\_{DiagnosticSecurityLevel}

*Variation* For each DiagnosticSecurityLevel within each SoftwareCluster .

*Kind* RequiredPort *Interface* ServiceValidation

**Table 8.63: Port - SecurityAccess\_{SoftwareCluster}\_{DiagnosticSecurityLevel}**

**Table 8.64: Service Interfaces - SecurityAccess**

*Description* Called for SecurityAccess (x027) with subfunction requestSeedId if configured (see Diagnostic

*Description* provided securityAccessDataRecord

1 errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table 8.65: Service Interface SecurityAccess - Method: GetSeed**

*Description* Called for SecurityAccess (x027) with subfunction sendKey if configured (see DiagnosticSecurity

— AUTOSAR CONFIDENTIAL —

Port

errorContext of UDSServiceFailed is of Type UDSResponseCodeType.

**Table 8.66: Service Interface SecurityAccess - Method: CompareKey**

**Table 8.67: Service Interface SecurityAccess - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

key

metaInfo

result

*Parameter*

*Parameter*

*Parameter*

*Possible Application Errors*

*Parameter*

105 of 172

*Name* Cancel

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

UDSService Failed

metaInfo

*Direction* OUT

*Description* Called if the current conversation is canceled.

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

*Description* The key to be validated *Type* [ByteVectorType](#page-82-6)

*Description* MetaInfo of the request.

*Description* Result of the key validation. *Type* [KeyCompareResultType](#page-84-6)

*Type* [MetaInfoType](#page-83-3)

<span id="page-105-0"></span>**8.2.2 Event memory management**

*Name* DiagnosticMonitor\_{SoftwareCluster}\_{DiagnosticEvent}

*Kind* RequiredPort *Interface* DiagnosticMonitor *Description* Requires diagnostic monitor reporting results of diagnostic event monitoring. *Variation* For each SoftwareCluster get all DiagnosticEvents of associated DEXT.

**Table 8.68: Port - DiagnosticMonitor\_{SoftwareCluster}\_{DiagnosticEvent}**

**Table 8.69: Service Interfaces - DiagnosticMonitor**

*Description* Event-specific notification for monitors about clearing, operation cycle restart or enable/storage

**Table 8.70: Service Interface DiagnosticMonitor - Method: InitMonitor**

*Description* Contains either the last (un-)qulified test result of the diagnostic monitor or commands to control the

**Table 8.71: Service Interface DiagnosticMonitor - Event: MonitorAction**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Description* The reason for initiallizing the monitor.

*Type* [InitMonitorReasonType](#page-90-4)

<span id="page-105-1"></span>**8.2.2.1 DiagnosticMonitor**

<span id="page-105-4"></span>*Name* DiagnosticMonitor

*Name* InitMonitor

*Name* MonitorAction

*Type* [MonitorActionType](#page-86-2)

<span id="page-105-2"></span>condition re-enabling.

*Variation* -

*Direction* IN

<span id="page-105-3"></span>debouncing or to force a prestorage.

reason

Port

Service Interface

Method

Event

106 of 172

*Parameter*

<span id="page-106-0"></span>**8.2.2.2 DiagnosticEvent**

Service Interface

<span id="page-106-1"></span>*Name* DiagnosticEvent

*Name* EventStatus

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* 0x40

*Name* DiagnosticEvent\_{SoftwareCluster}\_{DiagnosticEvent}

*Description* Provides information on diagnostic event.

*Description* Contains the current status of the event.

faultDetectionCounter

*Variation* -

*Description* Gets the debouncing status of an event. debouncingState

*Variation* -

*Direction* OUT

*Direction* OUT

*Type* [EventStatusByteType](#page-89-3)

*Name* FaultDetectionCounter

*Name* GetDebouncingOfEvent

*Kind* ProvidedPort *Interface* DiagnosticEvent

**Table 8.72: Port - DiagnosticEvent\_{SoftwareCluster}\_{DiagnosticEvent}**

<span id="page-106-2"></span>**Table 8.73: Service Interfaces - DiagnosticEvent**

**Table 8.74: Service Interface DiagnosticEvent - Field: EventStatus**

**Table 8.75: Service Interface DiagnosticEvent - Method: FaultDetectionCounter**

**Table 8.76: Service Interface DiagnosticEvent - Method: GetDebouncingOfEvent**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Variation* For each SoftwareCluster get all DiagnosticEvents of associated DEXT.

*Description* Returns the current value of fault detection counter of this event.

*Description* Current debouncing state *Type* [DebouncingStateType](#page-87-3)

*Description* Current FaultDetectionCounter value *Type* [FaultDetectionCounterType](#page-89-4)

Port

Field

Methods

*Parameter*

*Parameter*

107 of 172

*Name* GetDTCOfEvent

*Parameter*

*Parameter*

108 of 172

*Description* Returns the DTC related to the event. DTCFormat

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Type* [DTCType](#page-88-3)

DTCOfEvent

*Description* Define DTC format for the return value.

*Description* DTC number in respective DTCFormatType

**Table 8.77: Service Interface DiagnosticEvent - Method: GetDTCOfEvent**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Type* [DTCFormatType](#page-87-4)

<span id="page-108-0"></span>**8.2.2.3 DTCInformation**

Service Interface

Method

*Parameter*

*Parameter*

Events

109 of 172

*Name* DTCInformation

*Name* GetCurrentStatus

*Description* Determines the status of a DTC.

*Type* [DTCType](#page-88-3)

*Variation* -

*Direction* IN UDSStatusByte

*Variation* -

<span id="page-108-2"></span>*Direction* OUT

*Description* Notification about the change in the status of a DTC.

*Description* Notification about an update of a SnapshotRecord.

<span id="page-108-1"></span>DTC

*Name* DTCStatusChanged

*Type* [DTCStatusChangedType](#page-88-5)

*Name* SnapshotRecordUpdated

*Type* [SnapshotRecordUpdatedType](#page-90-7)

*Name* DTCInformation\_{SoftwareCluster}\_{DiagnosticMemoryDestination}

*Description* Provides information on diagnostic event.

*Kind* ProvidedPort *Interface* DTCInformation

*Description* DTC whose status is requested.

*Description* Contains the status of the DTC.

*Type* [UdsStatusByteType](#page-88-4)

*Variation* For each SoftwareCluster get all FaultMemories (DiagnosticMemoryDestinations) of associated DEXT. **Table 8.78: Port - DTCInformation\_{SoftwareCluster}\_{DiagnosticMemoryDestination}**

**Table 8.79: Service Interfaces - DTCInformation**

**Table 8.80: Service Interface DTCInformation - Method: GetCurrentStatus**

**Table 8.81: Service Interface DTCInformation - Event: DTCStatusChanged**

**Table 8.82: Service Interface DTCInformation - Event: SnapshotRecordUpdated**

— AUTOSAR CONFIDENTIAL —

<span id="page-108-3"></span>Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

<span id="page-109-0"></span>**8.2.2.4 DiagnosticEventMemory**

*Name* DiagnosticEventMemory

*Name* NumberOfStoredEventEntries

*Type* uint32 *HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* 0

*Name* Clear

<span id="page-109-1"></span>DTC

*Description* Numbner of currently stored fault memory entries.

*Description* Method for Clearing a DTC or a group of DTCs.

*Variation* -

*Direction* IN

ClearFailed Reason

*Description* DTC group to be cleared.

*Type* [DTCGroupType](#page-88-6)

*Description* Provides access to the fault memories.

*Name* DiagnosticEventMemory\_{SoftwareCluster}\_{DiagnosticMemoryDestination}

*Kind* ProvidedPort *Interface* DiagnosticEventMemory

*Variation* For each SoftwareCluster get all FaultMemories (DiagnosticMemoryDestinations) of associated DEXT. **Table 8.83: Port - DiagnosticEventMemory\_{SoftwareCluster}\_{DiagnosticMemoryDes-**

1 errorContext of ClearFailedReason is of Type ClearFailedReasonType

**Table 8.84: Service Interfaces - DiagnosticEventMemory**

**Table 8.85: Service Interface DiagnosticEventMemory - Field: NumberOfStoredEvent**

**Table 8.86: Service Interface DiagnosticEventMemory - Method: Clear**

— AUTOSAR CONFIDENTIAL —

errorContext of ClearFailedReason is of Type ClearFailedReasonType

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

**tination}**

Service Interface

*Possible Errors*

Field

**Entries**

Method

*Parameter*

*Possible Application Errors*

110 of 172

<span id="page-110-0"></span>**8.2.2.5 EnableCondition**

Service Interface

*Name* State

*HasGetter* true *HasNotifier* false *HasSetter* true *Init-Value* 0

*Type* [StateType](#page-85-6)

*Name* EnableCondition

*Name* EnableCondition\_{SoftwareCluster}\_{DiagnosticEnableCondition}

*Description* Provides functionality for handling of enable conditions.

*Description* Contains the current state of an enable condition.

*Kind* ProvidedPort *Interface* EnableCondition

*Variation* For each SoftwareCluster get all DiagnosticEnableCondition of associated DEXT.

**Table 8.87: Port - EnableCondition\_{SoftwareCluster}\_{DiagnosticEnableCondition}**

<span id="page-110-1"></span>**Table 8.88: Service Interfaces - EnableCondition**

**Table 8.89: Service Interface EnableCondition - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

111 of 172

<span id="page-111-0"></span>**8.2.2.6 StorageCondition**

*Name* StorageCondition\_{SoftwareCluster}\_{DiagnosticStorageCondition}

*Description* Provides functionality for handling of storage conditions.

*Description* Contains the current state of an storage condition.

*Kind* ProvidedPort *Interface* StorageCondition

*Variation* For each SoftwareCluster get all DiagnosticStorageCondition of associated DEXT.

**Table 8.90: Port - StorageCondition\_{SoftwareCluster}\_{DiagnosticStorageCondition}**

**Table 8.91: Service Interfaces - StorageCondition**

**Table 8.92: Service Interface StorageCondition - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

112 of 172

Service Interface

*Name* State

*HasGetter* true *HasNotifier* false *HasSetter* true

*Type* [StateType](#page-85-6)

*Init-Value* To be done: specify value

*Name* StorageCondition

<span id="page-112-0"></span>**8.2.2.7 OperationCycle**

Service Interface

*Name* State

*HasGetter* true *HasNotifier* true *HasSetter* true

*Name* OperationCycle

*Name* OperationCycle\_{SoftwareCluster}\_{DiagnosticOperationCycle}

*Description* Provides functionality for handling of operation cycles.

*Description* Contains the current state of an operation cycle.

*Type* [OperationCycleStateType](#page-90-5)

*Init-Value* To be done: specify value

*Kind* ProvidedPort *Interface* OperationCycle

*Variation* For each SoftwareCluster get all DiagnosticOperationCycle of associated DEXT.

**Table 8.93: Port - OperationCycle\_{SoftwareCluster}\_{DiagnosticOperationCycle}**

**Table 8.94: Service Interfaces - OperationCycle**

**Table 8.95: Service Interface OperationCycle - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

113 of 172

<span id="page-113-0"></span>**8.2.2.8 Indicator**

Service Interface

*Name* Indicator

*Name* IndicatorStatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Type* [IndicatorStatusType](#page-89-5)

*Init-Value* To be done: specify value

*Name* Indicator\_{SoftwareCluster}\_{DiagnosticIndicator}

*Description* Provides functionality for handling of indicators.

*Description* Contains the current state of an indicator.

*Kind* ProvidedPort *Interface* Indicator

*Variation* For each SoftwareCluster get all DiagnosticIndicator of associated DEXT.

**Table 8.96: Port - Indicator\_{SoftwareCluster}\_{DiagnosticIndicator}**

<span id="page-113-1"></span>**Table 8.97: Service Interfaces - Indicator**

**Table 8.98: Service Interface Indicator - Field: IndicatorStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

Field

114 of 172

<span id="page-114-0"></span>**8.2.2.9 DataElement**

Service Interface

*Name* Read

*Name* Cancel

metaInfo

*Type*

metaInfo

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Description* Called if the current conversation is canceled.

*Variation* -

*Direction* IN

*Description* MetaInfo of the request.

*Type* [MetaInfoType](#page-83-3)

Method

*Parameter*

*Parameter*

*Parameter*

115 of 172

service.

*Name* DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}

*Name* DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}

*Description* Called for data aquisition of a DiagnosticDataElement.

*Type* [MetaInfoType](#page-83-3)

dataRecord\_{DiagnosticDataElement} *Description* OUT-Parameter.

*Description* MetaInfo of the request.

*Kind* RequiredPort *Interface* DataElement\_{Software

*Description* This is the service interface for any DiagnosticDataElement which is not used within a DataIdentifier

*Variation* For each SoftwareCluster get all DiagnosticDataElement in case a diagnostic software mapping exits **Table 8.99: Port - DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}**

*Variation* For each DiagnosticDataElement within each SoftwareCluster (only if service mapping exits).

**Table 8.100: Service Interfaces - DataElement**

**Table 8.101: Service Interface DataElement - Method: Read**

**Table 8.102: Service Interface DataElement - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Port

AUTOSAR AP Release 18-03

Cluster}\_{DiagnosticDataElement}

<span id="page-115-0"></span>**8.2.3 DoIP protocol**

Service Interface

Port

Field

Port

Field

116 of 172

Service Interface

<span id="page-115-1"></span>**8.2.3.1 DoIPGroupIdentification**

*Name* DoIPGroupIdentification

*Description* DoIPGroupIdentification

*Name* DoIPGroupIdentification

*Description* Contains the current GID state for the DoIP protocol.

*Name* GIDstatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Type* [GIDstatusType](#page-91-7)

*Init-Value* To be done: specify value

<span id="page-115-2"></span>**8.2.3.2 DoIPPowerModeInformation**

*Name* DoIPPowerModeInformation

*Description* DoIPPowerModeInformation

*Name* DoIPPowerModeInformation

*Name* PowerMode

*Kind* RequiredPort *Interface* DoIPGroupIdentification

**Table 8.103: Port - DoIPGroupIdentification**

**Table 8.104: Service Interfaces - DoIPGroupIdentification**

**Table 8.105: Service Interface DoIPGroupIdentification - Field: GIDstatus**

*Kind* RequiredPort *Interface* DoIPPowerModeInformation

**Table 8.106: Port - DoIPPowerModeInformation**

**Table 8.107: Service Interfaces - DoIPPowerModeInformation**

<span id="page-115-3"></span>— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Description* Contains the current power state for the DoIP protocol.

**Table 8.108: Service Interface DoIPPowerModeInformation - Field: PowerMode**

This chapter lists all provided and required C++ API interfaces of the [DM](#page-7-4).

<span id="page-116-3"></span>**8.3.1.1.1 Common Types for the UDS Transportlayer C++ Interfaces**

ProtocolTypes.h within namespace ara::diag::udstransport. c*()*

tifier of an Uds Transport Protocol implementation.

using UdsTransportProtocolHandlerID = uint8\_t;

ByteVector, which serves as the type of UDS message payloads.

using ByteVector = ... // e.g. std::vector<uint8\_t>;

The [DM](#page-7-4) shall provide the definition of common types in ara/diag/UdsTransport-

**[SWS\_DM\_00336] UdsTransportProtocolHandlerID** d The [DM](#page-7-4) shall provide the following definition for UdsTransportProtocolHandlerID, which serves as the iden-

**[SWS\_DM\_00337] ChannelID** d The [DM](#page-7-4) shall provide the following definition for ChannelID, which serves as the identifier of a logical (network) channel, over which UDS

**[SWS\_DM\_00338] ByteVector** d The [DM](#page-7-4) shall provide the following definition for

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Type* uint8 *HasGetter* true *HasNotifier* true *HasSetter* false

*Init-Value* To be done: specify value

<span id="page-116-0"></span>**8.3 C++ API Interfaces**

<span id="page-116-1"></span>**8.3.1 UDS Transportlayer C++ Interfaces**

<span id="page-116-2"></span>**8.3.1.1 Provided C++ Interfaces**

**[SWS\_DM\_00335] Header file** d

messages can be sent/received.

using ChannelID = uint32\_t;

c*()*

c*()*

c*()*

117 of 172

**[SWS\_DM\_00339] ByteVector vendor type** d The type, the [DM](#page-7-4) uses for ByteVector

The class UdsMessage represents an UDS message (request or response), which is exchanged between generic [DM](#page-7-4) and an Uds Transport Protocol implementation.

**[SWS\_DM\_00291] UdsMessage class** d The DM shall provide an UdsMessage class

**[SWS\_DM\_00293] UdsMessage Address type** d UdsMessage shall provide a public

**[SWS\_DM\_00294] meta info map type** d UdsMessage shall provide a public typedef

using MetaInfoMap = ... // f.i. std::map<std::string, std::string>;

**[SWS\_DM\_00295] meta info map vendor type** d The type, the [DM](#page-7-4) uses for MetaIn-

**[SWS\_DM\_00296] TargetAddressType Address type** d UdsMessage shall provide

**[SWS\_DM\_00297] GetSa method** d UdsMessage shall provide a public method to

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

must behave like

class UdsMessage

typedef for adress type.

for the map of meta info.

foMap must behave like

c*()*

c*()*

c*()*

c*()*

};

c*()*

c*()*

118 of 172

std::vector<uint8\_t>

<span id="page-117-0"></span>**8.3.1.1.2 Class UdsMessage**

in namespace ara::diag::udstransport.

using Address = uint16\_t;

std::map<std::string, std::string>

a public enum class TargetAddressType

kPhysical = 0, kFunctional = 1

access the source address of the UDS message.

Address GetSa() const;

with regard to element access, iterators and capacity. c*()*

enum class TargetAddressType : std::uint8\_t {

**[SWS\_DM\_00298] GetTa method** d UdsMessage shall provide a public method to

**[SWS\_DM\_00299] GetTaType method** d UdsMessage shall provide a public method

**[SWS\_DM\_00300] GetPayload method readonly** d UdsMessage shall provide a pub-

**[SWS\_DM\_00301] GetPayload method** d UdsMessage shall provide a public method

**[SWS\_DM\_00302] AddMetaInfo method** d UdsMessage shall provide a public method to add additional meta info to the existing meta info of the UDS message. The meta info elements given in the parameter meta\_info shall be added to UdsMes-

void AddMetaInfo(std::shared\_ptr<const MetaInfoMap> meta\_info);

**[SWS\_DM\_00303] UdsMessage Pointer** d [DM](#page-7-4) shall provide a pointer to UDS message

**[SWS\_DM\_00328] UdsMessage Pointer vendor type** d The type, the [DM](#page-7-4) uses for

— AUTOSAR CONFIDENTIAL —

using UdsMessagePtr = ... // e.g. std::unique\_ptr<UdsMessage, std::function<void(UdsMessage\*)>>;

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

type in namespace ara::diag::udstransport of the following form:

lic method to access the payload of the UDS message starting with the SID.

const udstransport::ByteVector& GetPayload() const;

to access the payload of the UDS message starting with the SID.

udstransport::ByteVector& GetPayload();

<span id="page-118-0"></span>**8.3.1.1.3 UdsMessage pointer definitions**

UdsMessagePtr must behave like

std::unique\_ptr<UdsMessage>

access the target address of the UDS message.

to access the target address type of the UDS message.

TargetAddressType GetTaType() const;

Address GetTa() const;

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

119 of 172

sages internal meta info.

**[SWS\_DM\_00304] Const UdsMessage Pointer** d [DM](#page-7-4) shall provide a pointer to constant UDS message type in namespace ara::diag::udstransport of the follow-

**[SWS\_DM\_00305] Const UdsMessage Pointer vendor type** d The type, the [DM](#page-7-4) uses

The class UdsTransportProtocolMgr represents the facade the generic [DM](#page-7-4) provides towards an Uds Transport Protocol implementation for UDS message exchange between the transport layer implementation and the transport layer implemen-

**[SWS\_DM\_00306] UdsTransportProtocolMgr class** d The [DM](#page-7-4) shall provide an UdsTransportProtocolMgr class in namespace ara::diag::udstransport.

**[SWS\_DM\_00334] UdsTransportProtocolMgr may be an abstract class** d The [DM](#page-7-4) shall implement UdsTransportProtocolMgr. It shall be up to the implementation, whether UdsTransportProtocolMgr is an abstract class, which gets subclassed by

**[SWS\_DM\_00307] TransmissionResult type** d The UdsTransportProtocolMgr shall provide an public enumeration type for an UDS message transmission result.

**[SWS\_DM\_00384] IndicationResult type** d The UdsTransportProtocolMgr shall

kIndicationOk = 0, kIndicationBusy = 1, kIndicationOverflow = 2

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

provide an public enumeration type for an UDS message indication result.

[DM](#page-7-4) or whether UdsTransportProtocolMgr is a non-abstract class.

enum class TransmissionResult : std::uint8\_t {

enum class IndicationResult : std::uint8\_t {

kTransmitOk = 0, kTransmitFailed = 1

for UdsMessageConstPtr must behave like

std::unique\_ptr<const UdsMessage>

<span id="page-119-0"></span>**8.3.1.1.4 Class UdsTransportProtocolMgr**

<span id="page-119-1"></span>tation independent part of the [DM](#page-7-4).

class UdsTransportProtocolMgr

class UdsTransportProtocolMgr

ing form:

c*()*

c*()*

c*()*

c*()*

};

};

120 of 172

c*()*

AUTOSAR AP Release 18-03

using UdsMessageConstPtr = ... // e.g. std::unique\_ptr<const UdsMessage, std::function<void(UdsMessage\*)>>;

using GlobalChannelIdentifier = std::tuple<UdsTransportProtocolHandlerID, ChannelID>;

**[SWS\_DM\_00308] Global Channel Identifier type** d The UdsTransportProto-

<span id="page-120-0"></span>**[SWS\_DM\_00309] IndicateMessage method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation

virtual std::pair<IndicationResult, UdsMessagePtr> IndicateMessage(

GlobalChannelIdentifier global\_channel\_id, std::size\_t size, std::shared\_ptr<const UdsMessage::MetaInfoMap> meta\_info)

<span id="page-120-2"></span>**[SWS\_DM\_00310] NotifyMessageFailure method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall notify the generic [DM](#page-7-4), in case the UDS message indicated with Indi-

<span id="page-120-1"></span>**[SWS\_DM\_00311] HandleMessage method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall hand over the successfully received UDS message to the generic [DM](#page-7-4) for process-

**[SWS\_DM\_00312] TransmitConfirmation method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall inform the generic [DM](#page-7-4) about the final outcome of a transmit call (see

<span id="page-120-4"></span>**[SWS\_DM\_00313] ChannelReestablished method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall inform the generic [DM](#page-7-4) about the re-establishment of a diagnostic connection since the last start of the Uds Transport Protocol implementation

— AUTOSAR CONFIDENTIAL —

TransmissionResult result)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

virtual void TransmitConfirmation(UdsMessageConstPtr message,

cateMessage (see [\[SWS\\_DM\\_00309\]](#page-120-0)) could not be successfully received.

virtual void HandleMessage(UdsMessagePtr message)

virtual void NotifyMessageFailure(UdsMessageConstPtr message)

UdsMessage::Address source\_addr, UdsMessage::Address target\_addr,

colMgr shall provide an public typedef for a global channel identifier.

can indicate the reception of an UDS message.

UdsMessage::TargetAddressType type,

c*()*

c*()*

c*()*

c*()*

ing.

<span id="page-120-3"></span>c*()*

c*()*

121 of 172

[\[SWS\\_DM\\_00327\]](#page-123-0)).

(see [\[SWS\\_DM\\_00322\]](#page-122-1)), in case the Uds Transport Protocol implementation

<span id="page-121-2"></span>**[SWS\_DM\_00314] HandlerStopped method** d The UdsTransportProtocolMgr shall provide a public method, where a Uds Transport Protocol implementation shall inform the generic [DM](#page-7-4), that it has stopped. This is a callback of the Stop request (see [\[SWS\\_DM\\_00323\]](#page-122-2)) called at the Uds Transport Protocol implementation.

virtual void HandlerStopped(UdsTransportProtocolHandlerID handler\_id)

The abstract class UdsTransportProtocolHandler represents the interface an Uds Transport Protocol implementation has to provide. The generic [DM](#page-7-4) expects

**[SWS\_DM\_00315] UdsTransportProtocolHandler class** d The [DM](#page-7-4) shall provide an abstract UdsTransportProtocolHandler class in namespace

**[SWS\_DM\_00316] Header file** d The [DM](#page-7-4) shall provide the definition in ara/diag/Ud-

<span id="page-121-3"></span>**[SWS\_DM\_00320] UdsTransportProtocolHandler UdsTransportProtocolMgr member** d The UdsTransportProtocolHandler class shall provide a protected

<span id="page-121-4"></span>**[SWS\_DM\_00324] UdsTransportProtocolHandler UdsTransportProtocolHandlerID member** d The UdsTransportProtocolHandler class shall provide a private

**[SWS\_DM\_00317] UdsTransportProtocolHandler constructor** d The UdsTransportProtocolHandler class shall provide a constructor with the following signature:

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

virtual void ChannelReestablished(GlobalChannelIdentifier global\_channel\_id)

has been instructed before (see [\[SWS\\_DM\\_00326\]](#page-122-3)).

<span id="page-121-0"></span>**8.3.1.1.5 Class UdsTransportProtocolHandler**

<span id="page-121-1"></span>each Uds Transport Protocol to fulfill this API.

ara::diag::udstransport.

class UdsTransportProtocolHandler

sTransportProtocolHandler.h. c*()*

member of type UdsTransportProtocolMgr.

member of type UdsTransportProtocolHandlerID.

UdsTransportProtocolMgr& transportprotocol\_manager\_;

const UdsTransportProtocolHandlerID handler\_id\_;

c*()*

c*()*

c*()*

c*()*

c*()*

122 of 172

**[SWS\_DM\_00321] constructor member initialization** d The UdsTransport-ProtocolHandler constructor shall initialize its member transportprotocol\_manager\_ ([\[SWS\\_DM\\_00320\]](#page-121-3)) from its argument transport\_protocol\_mgr and its member handler\_id\_ ([\[SWS\\_DM\\_00320\]](#page-121-3)) from its argument handler\_id.

**[SWS\_DM\_00318] UdsTransportProtocolHandler destructor** d The UdsTransportProtocolHandler class shall provide a destructor with the following signature:

<span id="page-122-0"></span>**[SWS\_DM\_00319] Initialize method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Initialize, which is called by [DM](#page-7-4) to intialize the Uds

<span id="page-122-1"></span>**[SWS\_DM\_00322] Start method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Start, which is called by [DM](#page-7-4) to Start the Uds

<span id="page-122-2"></span>**[SWS\_DM\_00323] Stop method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Stop, which is called by [DM](#page-7-4) to Stop the Uds Trans-

**[SWS\_DM\_00325] GetHandlerID method** d The UdsTransportProtocolHandler class shall provide a virtual method GetHandlerID, which returns the member han-

<span id="page-122-3"></span>**[SWS\_DM\_00326] NotifyReestablishment method** d The UdsTransportProtocolHandler class shall provide a pure virtual method NotifyReestablishment, which is called by [DM](#page-7-4) to trigger Uds Transport Protocol implementation, to notify [DM](#page-7-4) in case the channel with the given channel\_id is re-established after next

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

virtual UdsTransportProtocolHandlerID GetHandlerID() const

Transport Protocol implementation, after it has been initialized.

port Protocol implementation, after it has been started.

transport\_protocol\_mgr);

virtual ~UdsTransportProtocolHandler();

Transport Protocol implementation.

virtual void Initialize() = 0;

virtual void Start() = 0;

virtual void Stop() = 0;

dler\_id\_ ([\[SWS\\_DM\\_00324\]](#page-121-4))

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

c*()*

123 of 172

AUTOSAR AP Release 18-03

explicit UdsTransportProtocolHandler(const UdsTransportProtocolHandlerID handler\_id, UdsTransportProtocolMgr&

call to Start (see [\[SWS\\_DM\\_00322\]](#page-122-1)) via call to ChannelReestablished (see

<span id="page-123-0"></span>**[SWS\_DM\_00327] Transmit method** d The UdsTransportProtocolHandler class shall provide a pure virtual method Transmit, which is called by [DM](#page-7-4) to trigger Uds Transport Protocol implementation, to transmit an UDS message on the given

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

virtual void Transmit(UdsMessageConstPtr message, ChannelID channel\_id) = 0;

virtual bool NotifyReestablishment(ChannelID channel\_id) = 0;

[\[SWS\\_DM\\_00313\]](#page-120-4)).

c*()*

c*()*

channel.

124 of 172

<span id="page-124-0"></span>**9 Sequence diagrams**

<span id="page-124-2"></span>**9.1.1 Lifecycle**

125 of 172

<span id="page-124-1"></span>**9.1 Sequence Diagramms of UDS Transport Layer Interaction**

**Figure 9.1: UDS Transport Life cycle**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Implements UdsTransportProtocolMgr

Request: UdsMessage

:std::pair(kIndicationBusy,UdsMessagePtr(nullptr)) || std::pair (kIndicationOverflow,UdsMessagePtr(nullptr))

IndicateMessage(UdsMessage::Address, UdsMessage::Address, UdsMessage:: TargetAddressType, GlobalChannelIdentifier, std::size\_t, std::shared\_ptr<const UdsMessage::

MetaInfoMap>): std::pair<IndicationResultType, UdsMessagePtr>

:std::pair(kIndicationOK, UdsMessagePtr)

NotifyMessageFailure(UdsMessageConstPtr)

HandleMessage(UdsMessagePtr)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Discard Bytes from UDS Request, which do not fit into provided message()

UdsMessage()

**UDS Pos/Neg Response Transmission**

**Figure 9.2: UDS Transport Request Processing**

— AUTOSAR CONFIDENTIAL —

AddMetaInfo(std::shared\_ptr<const MetaInfoMap>)

Prepare/Create MetaInfo()

Fill Payload From received UDS Request()

GetPayload(): udstransport::ByteVector&

<span id="page-125-0"></span>**9.1.2 UDS Request Processing**

UDS Request()

Uds Transport Protocol specific Error()

Diagnostic Client/Tester

**alt**

**opt**

[UDS Request NOT Accepted by DM]

[UDS Request Accepted by DM]

[Processing UDS Request NOT OK]

Uds Transport Protocol specific Error()

[Processing UDS Request OK]

**ref**

126 of 172

**alt**

Instance1: UdsTransportProtocolHandlerImpl AUTOSAR AP Release 18-03

DM Instance: DM\_Generic

Implements UdsTransportProtocolMgr

UdsMessage()

Response: UdsMessage

Transmit(UdsMessageConstPtr, ChannelID)

TransmitConfirmation(messagePtr, kTransmitFailed)

TransmitConfirmation(messagePtr, kTransmitOk)

<span id="page-126-0"></span>**9.1.3 UDS Response Transmission**

UDS Response Tx()

:UdsTransportProtocolHandlerImpl

**alt Tx Result**

[Tx accepted by network layer]

GetPayload(): udstransport::ByteVector&

GetTaType(): TargetAddressType

GetTa(): Address

GetSa(): Address

[Tx NOT accepted by network layer]

**Figure 9.3: UDS Response Transmission**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

:Diagnostic Client/Tester

127 of 172

AUTOSAR AP Release 18-03

DM Instance: DM\_Generic

Instance1: UdsTransportProtocolHandlerImpl

<span id="page-127-0"></span>**9.1.4 Channel Reestablishment**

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

**Figure 9.4: UDS Transport Channel Reestablishment**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

HandlerStopped(UdsTransportProtocolHandlerID)

~UdsTransportProtocolHandler()

Stop()

NotifyReestablishment(ChannelID): bool

DM Instance: DM\_Generic

[DM Startup]

[DM Run]

[DM Shutdown]

[DM Next Startup]

[DM Next Run]

128 of 172

AUTOSAR AP Release 18-03

Instance2: UdsTransportProtocolHandlerImpl

Persist network/transport protocol specific info, which identifies this ChannelID()

> Channel with ChannelID becomes available()

0..1 aggr This property allows to specify data definition

<span id="page-128-2"></span>properties which apply on data prototype level.

<span id="page-128-0"></span>**10 Configuration specification**

<span id="page-128-1"></span>**A Mentioned Class Tables**

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

*Class* **DiagEventDebounceCounterBased**

DemDebounceCounterBased.

*Attribute Type Mul. Kind Note*

*Class DataPrototype* **(abstract)**

<span id="page-128-7"></span>*Referrable*

*Referrable*

[ps](#page-166-0)

[SwDataDefPro](#page-166-0)

Template [\[2\]](#page-10-3).

swDataDef Props

counterBas edFdcThres holdStorage Value

<span id="page-128-5"></span>counterDec rementStep

<span id="page-128-4"></span>counterFail edThreshol

<span id="page-128-3"></span>counterIncr ementStep Size

<span id="page-128-6"></span>counterJum pDown

129 of 172

Size

d

In general, this chapter defines the configuration of the DM and the effects on the DM behaviour. The configuration is realized entirely using the Autosar Diagnostic Extract

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

**Table A.1: DataPrototype**

*Note* This meta-class represents the ability to indicate that the counter-based debounce algorithm shall be used by the DEM for this diagnostic monitor.

*Base ARObject*, *DiagEventDebounceAlgorithm*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*,

This is related to set the ECUC choice container DemDebounceAlgorithmClass to

Integer 0..1 attr Threshold to allocate an event memory entry and

Integer 1 attr This value shall be taken to decrement the internal debounce counter.

Integer 1 attr This value shall be taken to increment the internal debounce counter.

Boolean 1 attr This value activates or deactivates the counter

— AUTOSAR CONFIDENTIAL —

jump-down behavior.

Integer 1 attr This value defines the event-specific limit that

to capture the Freeze Frame.

indicates the "failed" counter status.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*,

*Subclasses ApplicationCompositeElementDataPrototype*, *AutosarDataPrototype*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

internal debounce counter if the counting direction changes from incrementing to decrementing.

internal debounce counter if the counting direction changes from decrementing to incrementing.

<span id="page-129-5"></span>indicates the "passed" counter status.

Integer 1 attr This value represents the initial value of the

Boolean 1 attr This value activates or deactivates the counter jump-up behavior.

Integer 1 attr This value represents the initial value of the

Integer 1 attr This value defines the event-specific limit that

This is related to set the EcuC choice container DemDebounceAlgorithmClass to

TimeValue 0..1 attr Threshold to allocate an event memory entry and

TimeValue 1 attr This value represents the event-specific delay

TimeValue 1 attr This value represents the event-specific delay

**Table A.3: DiagEventDebounceTimeBased**

*Note* This meta-class represents an abstract base class for the modeling of a diagnostic

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-129-0"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

**Table A.4: DiagnosticAbstractDataIdentifier**

— AUTOSAR CONFIDENTIAL —

diagnostic workflow

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

to capture the Freeze Frame.

indicating the "failed" status.

<span id="page-129-8"></span>indicating the "passed" status.

DiagnosticAbstractDataIdentifier in the scope of

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table A.2: DiagEventDebounceCounterBased**

*Note* This meta-class represents the ability to indicate that the time-based pre-debounce algorithm shall be used by the Dem for this diagnostic monitor.

*Base ARObject*, *DiagEventDebounceAlgorithm*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*,

*Attribute Type Mul. Kind Note*

*Class* **DiagEventDebounceTimeBased**

*Referrable*

DemDebounceTimeBase.

*Attribute Type Mul. Kind Note*

*Class DiagnosticAbstractDataIdentifier* **(abstract)**

data identifier (DID).

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

*Subclasses* [DiagnosticDataIdentifier,](#page-135-1) DiagnosticDynamicDataIdentifier

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

<span id="page-129-4"></span>counterJum pDownValu

<span id="page-129-2"></span>counterJum

<span id="page-129-3"></span>counterJum pUpValue

<span id="page-129-1"></span>counterPas sedThresho

timeBasedF dcThreshol dStorageVa

<span id="page-129-6"></span>timeFailedT hreshold

<span id="page-129-7"></span>timePassed Threshold

130 of 172

lue

e

pUp

ld

*Class* **DiagnosticAccessPermission**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

<span id="page-130-0"></span>DiagnosticAccessPermission.

checking for access rights.

*Attribute Type Mul. Kind Note*

[DiagnosticSes](#page-155-2)

[DiagnosticEnv](#page-140-0) [ironmentalCon](#page-140-0)

[DiagnosticSec](#page-151-0) [urityLevel](#page-151-0)

*Note* Defines the aging algorithm.

[rationCycle](#page-146-2)

*Attribute Type Mul. Kind Note*

*Enumeration* **DiagnosticClearDtcLimitationEnum**

*Note* Scope of the DEM\_ClearDTC Api.

[sion](#page-155-2)

[dition](#page-140-0)

*Class* **DiagnosticAging**

<span id="page-130-6"></span>agingCycle [DiagnosticOpe](#page-146-2)

*Literal Description*

131 of 172

<span id="page-130-1"></span>diagnosticS ession

<span id="page-130-3"></span>environmen talCondition

<span id="page-130-2"></span>securityLev

el

*Note* This represents the specification of whether a given service can be accessed according to the existence of meta-classes referenced by a particular

**Tags:** atp.recommendedPackage=DiagnosticAccessPermissions *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-130-4"></span>**Table A.5: DiagnosticAccessPermission**

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-130-5"></span>threshold PositiveInteger 0..1 attr Number of aging cycles needed to unlearn/delete

**Table A.6: DiagnosticAging**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

ShortLabel

the event.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticAging

**Tags:** atp.recommendedPackage=DiagnosticAgings

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

In other words, this meta-class acts as a mapping element between several

(otherwise unrelated) pieces of information that are put into context for the purpose of

\* ref This represents the associated DiagnosticSessions

\* ref This represents the associated

0..1 ref This represents the environmental conditions

DiagnosticSecurityLevels

0..1 ref This represents the applicable aging cycle.

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=agingCycle, variationPoint.

vh.latestBindingTime=preCompileTime

<span id="page-130-7"></span>**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

associated with the access permission.

DEM\_ClearDtc API accepts all supported DTC values.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::

*Note* This represents an instance of the "Communication Control" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticCommunicationControls *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-153-0)*

*[ServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

concrete class.

PositiveInteger 0..1 attr This attribute shall be used to define a custom

**Table A.9: DiagnosticComControl**

— AUTOSAR CONFIDENTIAL —

1 ref This reference substantiates that abstract

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

sub-function number if none of the standardized

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DiagnosticComControl in the given context.

access shared attributes among all

values of category shall be used.

The event status byte keeps unchanged.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-131-5"></span>**Table A.7: DiagnosticClearDtcLimitationEnum**

The OperationCycle and readiness bits of the event status byte are reset.

<span id="page-131-2"></span>**Table A.8: DiagnosticClearEventBehaviorEnum**

<span id="page-131-0"></span>**Tags:** atp.EnumerationValue=0 clearAllDtcs DEM\_ClearDtc API accepts ClearAllDTCs only.

**Tags:** atp.EnumerationValue=1

*Enumeration* **DiagnosticClearEventBehaviorEnum**

*Note* Possible behavior for clearing events.

*Literal Description*

*Class* **DiagnosticComControl**

*Referrable*

DiagnosticCom ControlClass

CommunicationControl

*Attribute Type Mul. Kind Note*

<span id="page-131-3"></span>noStatusByte Change

<span id="page-131-4"></span>onlyThis CycleAnd Readiness

comControl Class

customSub FunctionNu mber

132 of 172

<span id="page-131-1"></span>allSupported

Dtcs

<span id="page-132-0"></span>processed every aging cycles or else only tested

If the attribute is set to TRUE: only tested aging cycle are considered for aging cycle counter.

If the attribute is set to FALSE: aging cycle counter

*Class* **atpVariation DiagnosticCommonProps**

a diagnostic extract.

*Attribute Type Mul. Kind Note*

[DiagnosticClea](#page-130-7) [rDtcLimitationE](#page-130-7)

[DiagnosticDeb](#page-136-1) [ounceAlgorith](#page-136-1) [mProps](#page-136-1)

ByteOrderEnu

DiagnosticData CaptureEnum

DiagnosticEve ntDisplacemen tStrategyEnum

[num](#page-130-7)

m

*Base ARObject*

agingRequir esTestedCy

<span id="page-132-2"></span>clearDtcLim itation

debounceAl gorithmProp

defaultEndi anness

dtcStatusAv ailabilityMas

environmen tDataCaptur

eventDispla cementStrat

maxNumber OfEventEntr

<span id="page-132-1"></span>maxNumbe rOfRequest CorrectlyRe ceivedResp onsePendin

s

k

e

egy

ies

g

133 of 172

cle

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

**Tags:** vh.latestBindingTime=codeGenerationTime

*Note* This meta-class aggregates a number of common properties that are shared among

Boolean 1 attr Defines whether the aging cycle counter is

aging cycle are considered.

is processed every aging cycle.

1 attr Defines the scope of the DEM\_ClearDTC Api.

the context of the enclosing

aggregation is set to 0..\*.

attribute.

PositiveInteger 1 attr Mask for the supported DTC status bits by the Dem.

PositiveInteger 0..1 attr This attribute fixes the maximum number of event

response code 0x78

PositiveInteger 1 attr Maximum number of negative responses with

— AUTOSAR CONFIDENTIAL —

1 attr Defines the default endianness of the data

0..1 attr This attribute determines whether the capturing of

API function already terminated.

1 attr This attribute defines, whether support for event

displacement strategy is followed.

response with response code 0x10

of NRC 0x78 response apply.

entries in the fault memory.

displacement is enabled or not, and which

(requestCorrectlyReceived-ResponsePending) allowed per request. DCM will send a negative

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

(generalReject), in case the limit value gets reached. Value 0xFF means that no limit number

\* aggr Defines the used debounce algorithms relevant in

DiagnosticCommonProps. Usually, there is a variety of debouncing algorithms to take into account and therefore the multiplicity of this

belonging to a DID or RID which is applicable if the DiagnosticDataElement does not define the endianness via the swDataDefProps.baseType

environment data is done synchronously inside the report API function or whether the capturing shall be done asynchronously, i.e. after the report

1 attr Describes the primary trigger to allocate an event

1 attr This attribute defines the consideration of the fault

confirmation process for the occurrence counter.

reset or not while an event memory entry will be

diagnostic request that contains a service ID which is in the range from 0x40 to 0x7F or in the range from 0xC0 to 0xFF (Response IDs).

(ClientB) that can not be processed (e.g. due to

TRUE: when the second request (Client B) can not be processed, it shall be answered with

FALSE: when the second request (Client B) can not be processed, it shall not be responded.

displacement mechanism shall be applied to the

permanent storage of the "TestFailed" status bits. true: storage activated false: storage deactivated

Dem\_DcmGetTranslationType and does not relate to/influence the supported Dem functionality.

frame record numbers for event-specific freeze

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

This delay indicates the time at ECU boot power-on time where the Dcm remains in the default session and does not accept a security

"TestFailedSinceLastClear" status bits.

memory entry.

Boolean 1 attr This attribute defines, whether the confirmed bit is

displaced.

Boolean 1 attr If set to FALSE the DCM will not respond to

Boolean 1 attr Defines the reaction upon a second request

TimeValue 1 attr Start delay timer on power on in seconds.

access.

Boolean 1 attr This parameter is used to activate/deactivate the

frame records.

**Table A.10: DiagnosticCommonProps**

— AUTOSAR CONFIDENTIAL —

priority assessment).

NRC21 BusyRepeatRequest.

1 attr This attribute defines, whether the aging and

1 attr This attribute defines the format returned by

1 attr This attribute defines the type of assigning freeze

*Attribute Type Mul. Kind Note*

DiagnosticMe moryEntryStor ageTriggerEnu

DiagnosticOcc urrenceCounte rProcessingEn

DiagnosticStat usBitHandling TestFailedSinc eLastClearEnu

DiagnosticTyp eOfDtcSupport edEnum

DiagnosticTyp eOfFreezeFra meRecordNum erationEnum

m

m

um

<span id="page-133-2"></span>memoryEntr yStorageTri gger

occurrence CounterPro cessing

resetConfir medBitOnO verflow

responseOn AllRequest Sids

<span id="page-133-0"></span>responseOn SecondDecl inedReques

securityDel ayTimeOnB

statusBitHa ndlingTestF ailedSinceL astClear

statusBitSto rageTestFai

<span id="page-133-1"></span>typeOfDtcS upported

<span id="page-133-3"></span>typeOfFree zeFrameRe cordNumer ation

134 of 172

led

oot

t

*Class* **DiagnosticConnectedIndicator**

nectedIndicato rBehaviorEnu

[DiagnosticOpe](#page-146-2) [rationCycle](#page-146-2)

*Class* **DiagnosticControlDTCSetting**

Setting

*Referrable*

Class

DiagnosticCon trolDTCSetting

*Attribute Type Mul. Kind Note*

behavior DiagnosticCon

m

<span id="page-134-3"></span>indicator [DiagnosticIndic](#page-144-0) [ator](#page-144-0)

<span id="page-134-4"></span>healingCycl

dtcSettingCl

<span id="page-134-1"></span>dtcSettingP arameter

135 of 172

ass

e

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent *Note* Description of indicators that are defined per DiagnosticEvent. *Base ARObject*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *Referrable*

<span id="page-134-2"></span>0..1 attr Behavior of the linked indicator.

1 ref Reference to the used indicator.

**Table A.11: DiagnosticConnectedIndicator**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ControlDTC

*Note* This represents an instance of the "Control DTC Setting" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticControlDtcSettings *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-153-0)*

*[ServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

concrete class.

PositiveInteger 1 attr This represents the DTCSettingType defined by

and 2 (OFF).

**Table A.12: DiagnosticControlDTCSetting**

— AUTOSAR CONFIDENTIAL —

1 ref The deactivation of indicators per event is defined

<span id="page-134-0"></span>switched off is defined here.

1 ref This reference substantiates that abstract

access shared attributes among all

reference in the role serviceClass for this specific

Thereby, the the reference represents the ability to

DiagnosticControlDTCSetting in the given context.

ISO 14229-1. The pre-defined values are 1 (ON)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

as healing of a diagnostic event. The operation cycle in which the warning indicator will be

*Class DiagnosticDataByIdentifier* **(abstract)**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

ArraySizeSem anticsEnum

[SwDataDefPro](#page-166-0)

*Class* **DiagnosticDataIdentifier**

*Element*, *Referrable Attribute Type Mul. Kind Note*

[ps](#page-166-0)

<span id="page-135-2"></span>Identifier

identifier.

*Referrable*

*Class* **DiagnosticDataElement**

[er](#page-129-8)

[DiagnosticAbst](#page-129-8) [ractDataIdentifi](#page-129-8)

<span id="page-135-3"></span>dataIdentifie

arraySizeSe mantics

maxNumber OfElements

swDataDef Props

136 of 172

r

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Subclasses* [DiagnosticReadDataByIdentifier,](#page-148-1) [DiagnosticWriteDataByIdentifier](#page-158-1)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

into account for diagnostic purposes.

*Base ARObject*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *Referrable*

*Note* This represents an abstract base class for all diagnostic services that access data by

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-153-0)*

<span id="page-135-0"></span>**Table A.13: DiagnosticDataByIdentifier**

*Note* This meta-class represents the ability to describe a concrete piece of data to be taken

<span id="page-135-1"></span>**Table A.14: DiagnosticDataElement**

*Note* This meta-class represents the ability to model a diagnostic data identifier (DID) that

— AUTOSAR CONFIDENTIAL —

*DiagnosticCommonElement*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *Packageable*

is fully specified regarding the payload at configuration-time.

**Tags:** atp.recommendedPackage=DiagnosticDataIdentifiers *Base ARElement*, *ARObject*, *CollectableElement*, *[DiagnosticAbstractDataIdentifier](#page-129-8)*,

the array size.

PositiveInteger 0..1 attr The existence of this attribute turns the data

*[ServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

1 ref This represents the linked

DiagnosticDataIdentifier.

0..1 attr This attribute controls the meaning of the value of

many elements the array can take.

0..1 aggr This property allows to specify data definition

instance into an array of data. The attribute determines the size of the array in terms of how

properties in order to support the definition of e.g. computation formulae and data constraints.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1..\* aggr This is the dataElement associated with the DiagnosticDataIdentifier.

vh.latestBindingTime=postBuild

DiagnosticDataIdentifier.

0..1 aggr This attribute represents the supported

<span id="page-136-5"></span>information associated with the DiagnosticDataIdentifier.

<span id="page-136-1"></span>\* ref Reference to an orderd list of Data Identifiers.

1 aggr This represents the actual debounce algorithm.

1 attr This attribute defines how the event debounce

event is disabled.

counter value is volatile

Boolean 0..1 attr Switch to store the debounce counter value

**Table A.17: DiagnosticDebounceAlgorithmProps**

— AUTOSAR CONFIDENTIAL —

algorithm will behave, if a related enable condition is not fulfilled or ControlDTCSetting of the related

non-volatile or not. true: debounce counter value shall be stored non-volatile false: debounce

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Point.shortLabel

Boolean 0..1 attr This attributes indicates whether the specific

**Table A.15: DiagnosticDataIdentifier**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode *Note* This represents the ability to define a list of DiagnosticDataIdentifiers that can be

**Tags:** atp.recommendedPackage=DiagnosticDataIdentifierSets *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

**Table A.16: DiagnosticDataIdentifierSet**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncingAlgorithm

identification.

didSize PositiveInteger 0..1 attr This attribute indicates the size of the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=dataElement, variation

DiagnosticDataIdentifier represents the vehicle

*Attribute Type Mul. Kind Note*

[DiagnosticPara](#page-146-6)

DiagnosticSup portInfoByte

*Class* **DiagnosticDataIdentifierSet**

reused in different contexts.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticDebounceAlgorithmProps**

*Attribute Type Mul. Kind Note*

*Note* Defines properties for the debounce algorithm class.

[DiagnosticData](#page-135-1) [Identifier](#page-135-1)

*Base ARObject*, *Referrable*

m

[Enum](#page-137-6)

DiagEventDeb ounceAlgorith

[DiagnosticDeb](#page-137-6) [ounceBehavior](#page-137-6)

[meter](#page-146-6)

dataElemen

<span id="page-136-0"></span>representsV

supportInfo Byte

dataIdentifie r (ordered)

<span id="page-136-3"></span>debounceAl gorithm

<span id="page-136-4"></span>debounceB ehavior

<span id="page-136-2"></span>debounceC ounterStora

ge

137 of 172

t

in

*Enumeration* **DiagnosticDebounceBehaviorEnum**

*Note* Event debounce algorithm behavior options.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

DiagnsoticDataElement in the Dem.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping *Note* This represents the ability to define the nature of a data access for a

*Class* **DiagnosticDemProvidedDataMapping**

*Attribute Type Mul. Kind Note*

[DiagnosticData](#page-135-0) [Element](#page-135-0)

*Class* **DiagnosticEcuReset**

*Referrable*

*Attribute Type Mul. Kind Note*

dataElemen

<span id="page-137-5"></span>dataProvide

<span id="page-137-1"></span>customSub FunctionNu mber

138 of 172

t

r

<span id="page-137-6"></span>Algorithm

*Literal Description*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncing

<span id="page-137-2"></span>freeze The event debounce counter will be frozen with the current value and will not

continue with the next report of the event (i.e. SetEventStatus).

<span id="page-137-3"></span>reset The event debounce counter will be reset to initial value if a related enable

change while a related enable condition is not fulfilled or ControlDTCSetting of the related event is disabled. After all related enable conditions are fulfilled and

ControlDTCSetting of the related event is enabled again, the event qualification will

condition is not fulfilled or ControlDTCSetting of the related event is disabled. The

qualification of the event will be restarted with the next valid event report.

**Table A.18: DiagnosticDebounceBehaviorEnum**

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

<span id="page-137-0"></span>**Table A.19: DiagnosticDemProvidedDataMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-153-0)*

— AUTOSAR CONFIDENTIAL —

*[ServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

PositiveInteger 0..1 attr This attribute shall be used to define a custom

*Note* This represents an instance of the "ECU Reset" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

*[Mapping](#page-145-2)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

NameToken 1 attr This represents the ability to further specify the

access within the Dem.

0..1 ref This represents the DiagnosticDataElement for

<span id="page-137-4"></span>which the access is further qualified by the DiagnosticDemProvidedDataMapping.

sub-function number if none of the standardized

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

values of category shall be used.

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

access shared attributes among all DiagnosticEcuReset in the given context.

0..1 attr This attribute defines whether the response to the

<span id="page-138-2"></span>after the actual reset.

EcuReset service shall be transmitted before or

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 ref This reference substantiates that abstract

concrete class.

<span id="page-138-0"></span>**Table A.20: DiagnosticEcuReset**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset *Note* This meta-class contains attributes shared by all instances of the "Ecu Reset"

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-152-0) [ServiceClass](#page-152-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.21: DiagnosticEcuResetClass**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *Diagnostic*

**Table A.22: DiagnosticEnableCondition**

— AUTOSAR CONFIDENTIAL —

*Condition*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

**Tags:** atp.recommendedPackage=DiagnosticConditions

*Attribute Type Mul. Kind Note*

[DiagnosticEcu](#page-138-0) [ResetClass](#page-138-0)

*Class* **DiagnosticEcuResetClass**

*Referrable*

[DiagnosticRes](#page-149-0) [ponseToEcuR](#page-149-0) [esetEnum](#page-149-0)

*Class* **DiagnosticEnableCondition**

*Note* Specification of an enable condition.

*Attribute Type Mul. Kind Note* – – – – –

diagnostic service.

*Attribute Type Mul. Kind Note*

ecuResetCl

<span id="page-138-1"></span>respondTo Reset

139 of 172

ass

1 attr This attributes represents the concrete type of the

that shall be returned if the condition fails.

(supported operators: and, or) of the condition

formula parts that can be combined by logical

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 attr This attribute represents the concrete operator

\* aggr This aggregation represents the collection of

*Class DiagnosticEnvCompareCondition* **(abstract)**

*Base ARObject*, *DiagnosticEnvConditionFormulaPart*

DiagnosticEnvConditionFormula.op.

*Base ARObject*, *DiagnosticEnvConditionFormulaPart*

*Attribute Type Mul. Kind Note*

calOperatorEn

DiagnosticEnv ConditionForm

*Attribute Type Mul. Kind Note*

DiagnosticCom pareTypeEnu

*Class* **DiagnosticEnvConditionFormula**

Condition

op DiagnosticLogi

part (ordered)

140 of 172

um

ulaPart

m

the comparison (==, !=, <, <=, ...) is specified in DiagnosticCompareCondition.compareType.

*Subclasses* [DiagnosticEnvDataCondition,](#page-140-1) DiagnosticEnvModeCondition

Condition

compareTy

pe

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* DiagnosticCompareConditions are atomic conditions. They are based on the idea of

a comparison at runtime of some variable data with something constant. The type of

<span id="page-139-1"></span><span id="page-139-0"></span>comparison.

currently present (i.e. the formula is evaluated to true) or not (otherwise). The formula itself consists of parts which are combined by the logical operations specified by

If a diagnostic functionality cannot be executed because an environmental condition fails then the diagnostic stack shall send a negative response code (NRC) back to the client. The value of the NRC is directly related to the specific formula and is therefore

**Table A.23: DiagnosticEnvCompareCondition**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* A DiagnosticEnvConditionFormula embodies the computation instruction that is to be evaluated at runtime to determine if the DiagnosticEnvironmentalCondition is

formalized in the attribute DiagnosticEnvConditionFormula.nrcValue.

<span id="page-139-2"></span>nrcValue PositiveInteger 0..1 attr This attribute represents the concrete NRC value

formula.

operators.

**Table A.24: DiagnosticEnvConditionFormula**

— AUTOSAR CONFIDENTIAL —

<span id="page-140-1"></span>1 aggr This attribute represents a fixed compare value

1 ref This reference represents the related diagnostic

1 aggr This attribute represents the formula part of the DiagnosticEnvironmentalCondition.

\* aggr This aggregation contains a representation of ModeDeclarations in the context of a DiagnosticEnvironmentalCondition.

allowed for this DiagnosticEvent.

byte for the related event, which shall not be cleared according to the ClearEventAllowed

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0..1 attr This attribute defines the resulting UDS status

taken to evaluate the compare condition.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* A DiagnosticEnvDataCondition is an atomic condition that compares the current value

*Base ARObject*, *[DiagnosticEnvCompareCondition](#page-139-1)*, *DiagnosticEnvConditionFormulaPart*

**Table A.25: DiagnosticEnvDataCondition**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* The meta-class DignosticEnvironmentalCondition formalizes the idea of a condition

**Tags:** atp.recommendedPackage=DiagnosticEnvironmentalConditions

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-140-2"></span>**Table A.26: DiagnosticEnvironmentalCondition**

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

Boolean 1 attr This represents the decision whether aging is

callback.

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

**Tags:** atp.recommendedPackage=DiagnosticEvents

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Note* This element is used to configure DiagnosticEvents.

*Attribute Type Mul. Kind Note*

[DiagnosticClea](#page-131-5) [rEventBehavio](#page-131-5)

[rEnum](#page-131-5)

ValueSpecification. All compareTypes are supported.

of the referenced DiagnosticDataElement with a constant value defined by the

<span id="page-140-0"></span>data element.

which is evaluated during runtime of the ECU by looking at "environmental" states (e.g. one such condition is that the vehicle is not driving, i.e. vehicle speed == 0).

*Class* **DiagnosticEnvDataCondition**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEnvironmentalCondition**

*Attribute Type Mul. Kind Note*

[ConditionForm](#page-139-0)

DiagnosticEnv ModeElement

ValueSpecifica

[DiagnosticData](#page-135-0) [Element](#page-135-0)

Condition

formula [DiagnosticEnv](#page-139-0)

modeEleme

<span id="page-140-4"></span>agingAllowe

<span id="page-140-3"></span>clearEventB ehavior

141 of 172

d

nt

[ula](#page-139-0)

*Class* **DiagnosticEvent**

tion

Condition

compareVal

dataElemen

ue

t

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

access to a "ClearEventAllowed" callback.

for the event based fault confirmation.

**Tags:** vh.latestBindingTime=postBuild

FreezeFrames is supported by the assigned event

True: Prestorage of FreezeFrames is supported False: Prestorage of FreezeFrames is not

<span id="page-141-3"></span>PASSED will reset the indication of a failed test in the current operation cycle. If the attribute is set to false then reporting PASSED will be ignored and not lead to a reset of the indication of a failed test.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 attr This attribute is used to distinguish between SWC

vh.latestBindingTime=postBuild

0..1 attr This attribute defines whether the Dem has

**Stereotypes:** atpVariation

\* aggr Event specific description of Indicators.

Point.shortLabel

PositiveInteger 0..1 attr This attribute defines the number of failure cycles

and BSW events.

Boolean 1 attr This attribute describes whether the Prestorage of

or not.

supported

In case the clearing of a Diagnostic Event has to be allowed or prohibited through the SWC interface CallbackClearEventAllowed, the SWC has to indicate this by

Boolean 0..1 attr If the attribute is set to true then reporting

**Table A.27: DiagnosticEvent**

defining appropriate ServiceNeeds (i.e. DiagnosticEventNeeds).

**Table A.28: DiagnosticEventClearAllowedEnum**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

*Attribute Type Mul. Kind Note*

[DiagnosticCon](#page-134-2) [nectedIndicato](#page-134-2)

[DiagnosticEve](#page-141-3) [ntClearAllowed](#page-141-3)

ntKindEnum

*Enumeration* **DiagnosticEventClearAllowedEnum**

always The clearing is allowed unconditionally.

*Note* Denotes whether clearing of events is allowed.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

[Enum](#page-141-3)

eventKind DiagnosticEve

*Literal Description*

[r](#page-134-2)

connectedIn dicator

<span id="page-141-1"></span>eventClear Allowed

<span id="page-141-0"></span>eventFailur eCycleCoun terThreshol

prestorageF reezeFrame

recoverable InSameOpe rationCycle

<span id="page-141-2"></span>requires Callback Execution

142 of 172

d

1 ref Reference to a DebounceAlgorithm assigned to a

1 ref Reference to a DiagnosticEvent to which a DebounceAlgorithm is assigned.

1 ref Reference to a DiagnosticEvent to which an EnableConditionGroup is assigned.

<span id="page-142-0"></span>to a DiagnosticEvent.

1 ref Reference to an EnableConditionGroup assigned

*Class* **DiagnosticEventToDebounceAlgorithmMapping**

*Class* **DiagnosticEventToEnableConditionGroupMapping**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEventToOperationCycleMapping**

*Attribute Type Mul. Kind Note*

[DiagnosticEve](#page-140-2)

[DiagnosticOpe](#page-146-2) [rationCycle](#page-146-2)

[nt](#page-140-2)

[DiagnosticEve](#page-140-2)

DiagnosticEna bleConditionGr

[nt](#page-140-2)

oup

[DiagnosticDeb](#page-136-1) [ounceAlgorith](#page-136-1) [mProps](#page-136-1)

[DiagnosticEve](#page-140-2)

[nt](#page-140-2)

<span id="page-142-3"></span>debounceAl gorithm

<span id="page-142-2"></span>diagnosticE

diagnosticE

enableCond itionGroup

<span id="page-142-4"></span>diagnosticE

<span id="page-142-5"></span>operationCy

vent

cle

143 of 172

vent

vent

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which Debounce Algorithm is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which EnableConditionGroup is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which OperationCycle is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

**Table A.29: DiagnosticEventToDebounceAlgorithmMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

**Table A.30: DiagnosticEventToEnableConditionGroupMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

**Table A.31: DiagnosticEventToOperationCycleMapping**

— AUTOSAR CONFIDENTIAL —

*[Mapping](#page-145-2)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

DiagnosticEvent.

1 ref Reference to a DiagnosticEvent to which an OperationCycle is assigned.

1 ref Reference to an OperationCycle assigned to a

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*[Mapping](#page-145-2)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*[Mapping](#page-145-2)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-142-6"></span><span id="page-142-1"></span>DiagnosticEvent.

*Class* **DiagnosticEventToStorageConditionGroupMapping**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEventToTroubleCodeUdsMapping**

*Attribute Type Mul. Kind Note*

[DiagnosticEve](#page-140-2)

[DiagnosticTrou](#page-157-0) [bleCodeUds](#page-157-0)

*Class* **DiagnosticExtendedDataRecord**

*Note* Description of an extended data record.

*Attribute Type Mul. Kind Note*

[DiagnosticPara](#page-146-6)

ordTriggerEnu

[meter](#page-146-6)

<span id="page-143-3"></span>trigger DiagnosticRec

m

[nt](#page-140-2)

[DiagnosticEve](#page-140-2)

DiagnosticStor ageConditionG

[nt](#page-140-2)

roup

diagnosticE

storageCon ditionGroup

<span id="page-143-7"></span>diagnosticE

<span id="page-143-1"></span>troubleCode

<span id="page-143-6"></span>recordElem

<span id="page-143-5"></span>recordNum

144 of 172

ent

ber

vent

Uds

vent

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which StorageConditionGroup is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Note* Defines which UDS Diagnostic Trouble Code is applicable for a DiagnosticEvent.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

**Table A.33: DiagnosticEventToTroubleCodeUdsMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticExtendedDataRecord

**Tags:** atp.recommendedPackage=DiagnosticExtendedDataRecords

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

— AUTOSAR CONFIDENTIAL —

element.

PositiveInteger 1 attr This attribute specifies an unique identifier for an

extended data record.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*[Mapping](#page-145-2)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

**Table A.32: DiagnosticEventToStorageConditionGroupMapping**

*[Mapping](#page-145-2)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

1 ref Reference to a DiagnosticEvent to which a

<span id="page-143-0"></span>to a DiagnosticEvent.

<span id="page-143-4"></span>StorageConditionGroup is assigned.

1 ref Reference to a StorageConditionGroup assigned

1 ref Reference to a DiagnosticEvent to which a UDS Diagnostic Trouble Code is assigned.

<span id="page-143-2"></span>1 ref Reference to an UDS Diagnostic Trouble Code assigned to a DiagnosticEvent.

\* aggr Defined DataElements in the extended record

1 attr This attribute specifies the primary trigger to allocate an event memory entry.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

record is captured. True: This extended data record is captured every time. False: This extended data record is only captured for new

<span id="page-144-2"></span>event memory entries.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticFreezeFrame**

<span id="page-144-4"></span>recordNum

<span id="page-144-1"></span>healingCycl eCounterTh reshold

145 of 172

<span id="page-144-3"></span>trigger DiagnosticRec

m

*Class* **DiagnosticIndicator**

type DiagnosticIndic

atorTypeEnum

*Note* Definition of an indicator.

*Attribute Type Mul. Kind Note*

ordTriggerEnu

ber

<span id="page-144-5"></span>update Boolean 1 attr This attribute defines when an extended data

**Table A.34: DiagnosticExtendedDataRecord**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticFreezeFrame

**Tags:** atp.recommendedPackage=DiagnosticFreezeFrames *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

update Boolean 0..1 attr This attribute defines the approach when the

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticIndicator

**Tags:** atp.recommendedPackage=DiagnosticIndicators *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

<span id="page-144-0"></span>**Table A.35: DiagnosticFreezeFrame**

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

**Table A.36: DiagnosticIndicator**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 1 attr This attribute defines the number of healing cycles

0..1 attr Defines the type of the indicator.

for the WarningIndicatorOffCriteria

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Stereotypes:** atpVariation

*Note* This element describes combinations of DIDs for a non OBD relevant freeze frame.

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

PositiveInteger 0..1 attr This attribute defines a record number for a freeze frame record.

**Stereotypes:** atpVariation

1 attr This attribute defines the primary trigger to allocate an event memory entry.

event memory entries.

**Tags:** vh.latestBindingTime=preCompileTime

freeze frame record is stored/updated. True: FreezeFrame record is captured every time. False: FreezeFrame record is only captured for new

*Class DiagnosticMapping* **(abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Class DiagnosticMemoryDestination* **(abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticMemoryDestinationPrimary**

*Attribute Type Mul. Kind Note* – – – – –

*Referrable*

146 of 172

event.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Subclasses* [DiagnosticDemProvidedDataMapping,](#page-137-4) [DiagnosticEventToDebounceAlgorithm](#page-142-1)

*Mapping*, DiagnosticTroubleCodeUdsToTroubleCodeObdMapping

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Subclasses* DiagnosticMemoryDestinationMirror, [DiagnosticMemoryDestinationPrimary,](#page-145-0)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-1)*

**Table A.39: DiagnosticMemoryDestinationPrimary**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*[MemoryDestination](#page-145-1)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

[DiagnosticMemoryDestinationUserDefined](#page-146-0)

*Note* This represents a primary memory for a diagnostic event.

<span id="page-145-1"></span>**Table A.37: DiagnosticMapping**

*Note* This abstract meta-class represents a possible memory destination for a diagnostic

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-145-0"></span>**Table A.38: DiagnosticMemoryDestination**

<span id="page-145-2"></span>*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

[Mapping,](#page-142-1) [DiagnosticEventToEnableConditionGroupMapping,](#page-142-6) [DiagnosticEventTo](#page-142-0) [OperationCycleMapping,](#page-142-0) [DiagnosticEventToStorageConditionGroupMapping,](#page-143-4) [DiagnosticEventToTroubleCodeUdsMapping,](#page-143-0) DiagnosticFimAliasEventGroup Mapping, DiagnosticFimAliasEventMapping, DiagnosticInhibitSourceEventMapping, DiagnosticJ1939SpnMapping, [DiagnosticServiceDataMapping,](#page-152-1) *DiagnosticSw*

*Note* Abstract element for different kinds of diagnostic mappings.

*Class* **DiagnosticMemoryDestinationUserDefined**

*Referrable*

*Class* **DiagnosticOperationCycle**

scheduling.

<span id="page-146-4"></span>automaticE

<span id="page-146-3"></span>cycleAutost

<span id="page-146-5"></span>cycleStatus Storage

type DiagnosticOpe

rationCycleTyp

eEnum

*Class* **DiagnosticParameter**

service.

*Attribute Type Mul. Kind Note*

*Base ARObject*

147 of 172

nd

art

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-1)*

<span id="page-146-1"></span>memoryId PositiveInteger 1 attr This represents the identifier of the user-defined

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticOperationCycle *Note* Definition of an operation cycle that is the base of the event qualifying and for Dem

**Tags:** atp.recommendedPackage=DiagnosticOperationCycles *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-146-6"></span>**Table A.41: DiagnosticOperationCycle**

— AUTOSAR CONFIDENTIAL —

execution of a specific diagnostic service, i.e. it can be taken to parameterize the

DiagnosticParameter

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

bitOffset PositiveInteger 1 attr This represents the bitOffset of the

*Note* This meta-class represents the ability to describe information relevant for the

Boolean 1 attr If set to true the driving cycle shall automatically

Boolean 1 attr This attribute defines if the operation cycles is

Boolean 1 attr Defines if the operation cycle state is available

non-volatile

stored volatile

1 attr Operation cycles types for the Dem.

end at either Dem\_Shutdown() or Dem\_Init().

automatically re-started during Dem\_PreInit.

over the power cycle (stored non-volatile) or not. • true: the operation cycle state is stored

• false: the operation cycle state is only

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Table A.40: DiagnosticMemoryDestinationUserDefined**

*[MemoryDestination](#page-145-1)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

<span id="page-146-2"></span><span id="page-146-0"></span>memory.

*Note* This represents a user-defined memory for a diagnostic event.

1 aggr This represents the related dataElement of the

vh.latestBindingTime=postBuild

\* ref This represents the collection of applicable DiagnosticConnections for this

> **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=diagnosticConnection,

> protocol in comparison to other diagnostic

• 0 - Highest protocol priority • 255 - Lowest protocol priority

or not the ECU should send a NRC 0x78 (response pending) before transitioning to the bootloader (in this case the attribute shall be set to "true") or if the transition shall be initiated without sending NRC 0x78 (in this case the attribute shall

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Lower numeric values represent higher protocol

DiagnosticProtocol.

variationPoint.shortLabel vh.latestBindingTime=postBuild

0..1 aggr This attribute represents the ability to define which

bit of the support info byte is representing this part

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

DiagnosticParameter

Point.shortLabel

of the PID.

<span id="page-147-0"></span>**Table A.42: DiagnosticParameter**

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-147-1"></span>priority PositiveInteger 1 attr This represents the priority of the diagnostic

protocols.

priority:

NameToken 1 attr This identifies the applicable protocol.

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr The purpose of this attribute is to define whether

be set to "false").

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticContribution *Note* This meta-class represents the ability to define a diagnostic protocol.

**Tags:** atp.recommendedPackage=DiagnosticProtocols *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Attribute Type Mul. Kind Note*

[DiagnosticData](#page-135-0) [Element](#page-135-0)

meterSupportI

*Attribute Type Mul. Kind Note*

DiagnosticCon

nection

supportInfo DiagnosticPara

nfo

*Class* **DiagnosticProtocol**

dataElemen

diagnosticC onnection

protocolKin

sendRespP endOnTran sToBoot

148 of 172

d

t

0..1 ref This represents the service table applicable for the

<span id="page-148-0"></span>vh.latestBindingTime=postBuild

1 ref This reference substantiates that abstract

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

DiagnosticReadDTCInformation in the given

access shared attributes among all

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=serviceTable, variation

given diagnostic protocol.

Point.shortLabel

**Table A.43: DiagnosticProtocol**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ReadDTC

**Tags:** atp.recommendedPackage=DiagnosticReadDtcInformations *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-153-0)*

*[ServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

concrete class.

<span id="page-148-1"></span>context.

**Table A.44: DiagnosticReadDTCInformation**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This represents an instance of the "Read Data by Identifier" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-135-2)*

*[DataByIdentifier](#page-135-2)*, *[DiagnosticServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*,

concrete class.

context.

**Table A.45: DiagnosticReadDataByIdentifier**

— AUTOSAR CONFIDENTIAL —

1 ref This reference substantiates that abstract

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DiagnosticReadDataByIdentifier in the given

access shared attributes among all

*Note* This represents an instance of the "Read DTC Information" diagnostic service.

*Attribute Type Mul. Kind Note*

DiagnosticServ iceTable

*Class* **DiagnosticReadDTCInformation**

Information

*Referrable*

DiagnosticRea dDTCInformati onClass

*Class* **DiagnosticReadDataByIdentifier**

*PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

[dDataByIdentifi](#page-149-7)

[erClass](#page-149-7)

Identifier

readClass [DiagnosticRea](#page-149-7)

149 of 172

*Attribute Type Mul. Kind Note*

serviceTabl

readDTCInf ormationCla

ss

e

*Class* **DiagnosticReadDataByIdentifierClass**

Identifier" diagnostic service.

*Attribute Type Mul. Kind Note*

*Enumeration* **DiagnosticResponseToEcuResetEnum**

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Attribute Type Mul. Kind Note*

DiagnosticReq uestRoutineRe

sults

Identifier

*Referrable*

<span id="page-149-3"></span>maxDidToR

ead

*Note*

<span id="page-149-2"></span>respondAfter Reset

<span id="page-149-1"></span>respond BeforeReset

<span id="page-149-6"></span>requestRes

150 of 172

ult

*Literal Description*

*Class* **DiagnosticRoutine**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This meta-class contains attributes shared by all instances of the "Read Data by

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-152-0) [ServiceClass](#page-152-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.46: DiagnosticReadDataByIdentifierClass**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

Answer to EcuReset service should come after the reset.

Answer to EcuReset service should come before the reset.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics *Note* This meta-class represents the ability to define a diagnostic routine.

**Tags:** atp.recommendedPackage=DiagnosticRoutines *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

<span id="page-149-4"></span>**Table A.47: DiagnosticResponseToEcuResetEnum**

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

workflow

**Stereotypes:** atpVariation

a running routine.

0..1 aggr This represents the ability to request the result of

<span id="page-149-5"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

— AUTOSAR CONFIDENTIAL —

PositiveInteger 1 attr This attribute represents the maximum number of

<span id="page-149-7"></span><span id="page-149-0"></span>allowed DIDs in a single instance of DiagnosticReadDataByIdentifier.

DiagnosticRoutine in the scope of diagnostic

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

contains a manufacturer-specific value (for the identification of record identifiers) that is reported

Other use cases for this attribute are mentioned in

*Attribute Type Mul. Kind Note*

*Class DiagnosticRoutineSubfunction* **(abstract)**

*Attribute Type Mul. Kind Note*

[DiagnosticAcc](#page-130-0) [essPermission](#page-130-0)

*Class* **DiagnosticSecurityAccess**

Access

*Referrable*

DiagnosticSec urityAccessCla

ss

*Attribute Type Mul. Kind Note*

<span id="page-150-2"></span>start DiagnosticStart

<span id="page-150-3"></span>stop DiagnosticStop

accessPer mission

<span id="page-150-1"></span>requestSee

securityAcc essClass

151 of 172

dId

Routine

Routine

routineInfo PositiveInteger 0..1 attr This represents the routine info byte. The info byte

to the tester.

<span id="page-150-4"></span>routine.

**Table A.48: DiagnosticRoutine**

*Subclasses* DiagnosticRequestRoutineResults, DiagnosticStartRoutine, DiagnosticStopRoutine

**Table A.49: DiagnosticRoutineSubfunction**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Security

**Tags:** atp.recommendedPackage=DiagnosticSecurityAccesss

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-153-0)*

PositiveInteger 1 attr This would be 0x01, 0x03, 0x05, ...

— AUTOSAR CONFIDENTIAL —

*[ServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

the requestSeedId

concrete class.

1 ref This reference substantiates that abstract

*Note* This represents an instance of the "Security Access" diagnostic service.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics *Note* This meta-class acts as an abstract base class to routine subfunctions.

*Base ARObject*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *Referrable*

ISO 27145 and ISO 26021.

0..1 aggr This represents the ability to start a routine

0..1 aggr This represents the ability to stop a running

<span id="page-150-0"></span>0..1 ref This reference represents the access permission of the owning routine subfunction.

The sendKey id can be computed by adding 1 to

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

DiagnosticSecurityAccess in the given context.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

access shared attributes among all

1 ref This reference identifies the applicable security level for the security access.

> **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=securityLevel

<span id="page-151-0"></span>**Table A.50: DiagnosticSecurityAccess**

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

keySize PositiveInteger 1 attr This represents the size of the security key. Unit: byte.

seedSize PositiveInteger 1 attr This represents the size of the security seed. Unit: byte.

**Table A.51: DiagnosticSecurityLevel**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This represents the size of the AccessDataRecord

PositiveInteger 1 attr This represents the number of failed security

TimeValue 1 attr This represents the delay time after a failed

used in GetSeed. Unit:byte.

security access. Unit: second.

accesses after which the delay time is activated.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Note* This meta-class represents the ability to define a security level considered for

**Tags:** atp.recommendedPackage=DiagnosticSecurityLevels *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

[DiagnosticSec](#page-151-0) [urityLevel](#page-151-0)

*Class* **DiagnosticSecurityLevel**

diagnostic purposes.

*Attribute Type Mul. Kind Note*

<span id="page-151-1"></span>securityLev

accessData RecordSize

<span id="page-151-2"></span>numFailedS ecurityAcce

<span id="page-151-3"></span>securityDel ayTime

152 of 172

ss

el

*Class DiagnosticServiceClass* **(abstract)**

*Attribute Type Mul. Kind Note*

[DiagnosticAcc](#page-130-0) [essPermission](#page-130-0)

DiagnosticAcc essPermission ValidityEnum

*Class* **DiagnosticServiceDataMapping**

software-component.

*Attribute Type Mul. Kind Note*

[DiagnosticData](#page-135-0) [Element](#page-135-0)

accessPer mission

accessPer missionVali

diagnosticD ataElement

153 of 172

dity

<span id="page-152-0"></span>Service

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Common

*Note* This meta-class provides the ability to define common properties that are shared among all instances of sub-classes of DiagnosticServiceInstance.

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses* DiagnosticClearDiagnosticInformationClass, DiagnosticClearResetEmissionRelated

> InfoClass, DiagnosticComControlClass, DiagnosticControlDTCSettingClass, DiagnosticCustomServiceClass, DiagnosticDataTransferClass, Diagnostic DynamicallyDefineDataIdentifierClass, [DiagnosticEcuResetClass,](#page-138-0) DiagnosticIo ControlClass, DiagnosticReadDTCInformationClass, [DiagnosticReadDataByIdentifier](#page-149-7) [Class,](#page-149-7) DiagnosticReadDataByPeriodicIDClass, DiagnosticReadMemoryByAddress Class, DiagnosticRequestControlOfOnBoardDeviceClass, DiagnosticRequestCurrent

> PowertrainDataClass, DiagnosticRequestDownloadClass, DiagnosticRequest EmissionRelatedDTCClass, DiagnosticRequestEmissionRelatedDTCPermanent StatusClass, DiagnosticRequestFileTransferClass, DiagnosticRequestOnBoard MonitoringTestResultsClass, DiagnosticRequestPowertrainFreezeFrameDataClass, DiagnosticRequestUploadClass, DiagnosticRequestVehicleInfoClass, Diagnostic ResponseOnEventClass, DiagnosticRoutineControlClass, DiagnosticSecurityAccess Class, DiagnosticSessionControlClass, DiagnosticTransferExitClass, DiagnosticWrite

> > 0..1 ref This represents the collection of

This kind of service mapping is applicable for the usage of SenderReceiverInterfaces

*[Mapping](#page-145-2)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

1 ref This represents the applicable payload that

usage on the adaptive platform) mappedApDataElement.

corresponds to the referenced DataPrototype in the role mappedDataElement or (in case of a

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

resp. event/notifier semantics in ServiceInterfaces on the adaptive platform.

execution of the referencing DiagnosticServiceClass.

1 attr This attribute is responsible for clarifying the

DiagnosticAccessPermissions that allow for the

<span id="page-152-1"></span>validity of the accessPermission reference.

DataByIdentifierClass, DiagnosticWriteMemoryByAddressClass

**Table A.52: DiagnosticServiceClass**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

software of an adaptive AUTOSAR application that

software that is accessed for diagnostic purpose. This role is applicable on the classic platform.

is required because the mapping could be different for different Processes referring to a

<span id="page-153-0"></span>**Tags:** atp.Splitkey=process; atp.Status=draft

DiagnosticAccessPermissions that allow for the

meta-class provides properties that are shared among all instances of applicable sub-classes of

The subclasses that affected by this pattern implement references to the applicable "class"-role

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

that substantiate this abstract reference.

is accessed for diagnostic purpose.

[DataPrototype](#page-128-7) 0..1 iref This represents the dataElement in the application

[DataPrototype](#page-128-7) 0..1 iref This represents the dataElement in the application

specific Executable.

**Stereotypes:** atpSplitable

process ProcessDesign 0..1 ref Reference to the representation of a Process that

**Table A.53: DiagnosticServiceDataMapping**

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses* DiagnosticClearDiagnosticInformation, DiagnosticClearResetEmissionRelatedInfo,

> [DiagnosticComControl,](#page-131-2) [DiagnosticControlDTCSetting,](#page-134-0) *[DiagnosticDataByIdentifier](#page-135-2)*, DiagnosticDynamicallyDefineDataIdentifier, [DiagnosticEcuReset,](#page-137-0) DiagnosticIO Control, *DiagnosticMemoryByAddress*, [DiagnosticReadDTCInformation,](#page-148-0) Diagnostic ReadDataByPeriodicID, DiagnosticRequestControlOfOnBoardDevice, Diagnostic RequestCurrentPowertrainData, DiagnosticRequestEmissionRelatedDTC, Diagnostic RequestEmissionRelatedDTCPermanentStatus, DiagnosticRequestFileTransfer, DiagnosticRequestOnBoardMonitoringTestResults, DiagnosticRequestPowertrain FreezeFrameData, DiagnosticRequestVehicleInfo, DiagnosticResponseOnEvent, DiagnosticRoutineControl, [DiagnosticSecurityAccess,](#page-150-0) DiagnosticSessionControl

> > 0..1 ref This represents the collection of

execution of the referencing DiagnosticServiceInstance..

DiagnosticServiceInstance.

**Stereotypes:** atpAbstract

**Table A.54: DiagnosticServiceInstance**

— AUTOSAR CONFIDENTIAL —

0..1 ref This represents the corresponding "class", i.e. this

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Common

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Note* This represents a concrete instance of a diagnostic service.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class DiagnosticServiceInstance* **(abstract)**

*Attribute Type Mul. Kind Note*

[DiagnosticAcc](#page-130-0) [essPermission](#page-130-0)

[DiagnosticServ](#page-152-0) [iceClass](#page-152-0)

Service

mappedAp DataEleme

mappedDat aElement

accessPer mission

<span id="page-153-1"></span>serviceClas

154 of 172

s

nt

*Class* **DiagnosticServiceSwMapping**

*Element*, *Referrable Attribute Type Mul. Kind Note*

> [DiagnosticData](#page-135-0) [Element](#page-135-0)

BswServiceDe pendencyIdent

[SwcServiceDe](#page-170-0) [pendency](#page-170-0)

[SwcServiceDe](#page-170-0) [pendency](#page-170-0)

[SwcServiceDe](#page-170-0) [pendency](#page-170-0)

[DiagnosticServ](#page-153-0) [iceInstance](#page-153-0)

platform.

<span id="page-154-1"></span>diagnosticD ataElement

mappedBs wServiceDe pendency

mappedFlat SwcService Dependenc

<span id="page-154-2"></span>mappedSw cServiceDe pendencyIn Executable

mappedSw cServiceDe pendencyIn System

<span id="page-154-3"></span>serviceInsta

nce

155 of 172

y

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

<span id="page-154-0"></span>software-component or a basic-software module.

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-145-2)*

If the former is used then this kind of service mapping is applicable for the usage of ClientServerInterfaces resp. method semantics of ServiceInterface on the adaptive

*[Mapping](#page-145-2)*, *DiagnosticSwMapping*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *Packageable*

0..1 ref This represents a DiagnosticDataElement required

0..1 ref This is supposed to represent a reference to a

become the target of a reference.

0..1 ref This represents the ability to refer to an

0..1 iref This represents the ability to point into the

rootSoftwareComposition)

0..1 iref This represents the ability to point into the

of the rootSoftwareComposition)

**Tags:** atp.Status=draft

specific Executable.

**Stereotypes:** atpSplitable

0..1 ref This represents the service instance that needs to

process ProcessDesign 0..1 ref Reference to the representation of a Process that

**Table A.55: DiagnosticServiceSwMapping**

— AUTOSAR CONFIDENTIAL —

component hiearchy.

to execute the respective diagnostic service in the

BswServiceDependency. the latter is not derived from Referrable and therefore this detour needs to be implemented to still let BswServiceDependency

AtomicSwComponentType that is available without the definition of how it will be emebdded into the

component hiearchy of an adaptive AUTOSAR model (under possible consideration of the

component hiearchy (under possible consideration

is required because the mapping could be different for different Processes referring to a

**Tags:** atp.Splitkey=process; atp.Status=draft

be considered in this diagnostics service mapping.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

context of the diagnostic service mapping,

DiagnosticSession in the scope of diagnostic

whether this diagnostic session allows to jump to Bootloader (OEM Bootloader or System Supplier

If this diagnostic session doesn't allow to jump to

JumpToBootLoaderEnum.noBoot shall be chosen.

The AUTOSAR configuration standard is to use SI units, so this parameter is defined as a float value

The AUTOSAR configuration standard is to use SI units, so this parameter is defined as a float value

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 attr This attribute represents the ability to define

seconds (per Session Control).

seconds (per Session Control).

*Class* **DiagnosticSession**

jumpToBoot Loader

<span id="page-155-0"></span>p2ServerMa

<span id="page-155-1"></span>p2StarServ erMax

156 of 172

x

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Attribute Type Mul. Kind Note*

DiagnosticJum pToBootLoade

*Class* **DiagnosticStorageCondition**

*Note* Specification of a storage condition.

*Attribute Type Mul. Kind Note* – – – – –

rEnum

*Note* This meta-class represents the ability to define a diagnostic session.

**Tags:** atp.recommendedPackage=DiagnosticSessions *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

<span id="page-155-2"></span>*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

workflow

Bootloader).

TimeValue 1 attr This is the session value for P2ServerMax in

in seconds.

TimeValue 1 attr This is the session value for P2\*ServerMax in

<span id="page-155-4"></span>in seconds.

**Table A.56: DiagnosticSession**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *Diagnostic*

**Table A.57: DiagnosticStorageCondition**

— AUTOSAR CONFIDENTIAL —

*Condition*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

**Tags:** atp.recommendedPackage=DiagnosticConditions

Bootloader the value

<span id="page-155-3"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

DiagnosticTroubleCodes defined by this

**Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=dtc, variationPoint.shortLabel

<span id="page-156-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

DiagnosticTroubleCodeGroup.

vh.latestBindingTime=postBuild

0..1 ref Reference to an aging algorithm in case that an

0..1 attr This attribute determines the point in time, when the data actually is captured.

\* ref Defines the links to an extended data class

aging/unlearning of the event is allowed.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

\* ref Define the links to a freeze frame class sampler.

**Stereotypes:** atpVariation

*Class* **DiagnosticTroubleCodeGroup**

forming a group.

dtc DiagnosticTrou

<span id="page-156-2"></span>groupNumb

er

bleCode

*Class* **DiagnosticTroubleCodeProps**

OBD-relevant DTCs.

*Attribute Type Mul. Kind Note*

EnvironmentC aptureToRepor tingEnum

[DiagnosticExte](#page-143-2) [ndedDataReco](#page-143-2)

[DiagnosticFree](#page-144-2) [zeFrame](#page-144-2)

<span id="page-156-5"></span>aging [DiagnosticAgin](#page-130-4) [g](#page-130-4)

[rd](#page-143-2)

environmen tCaptureTo Reporting

<span id="page-156-4"></span>extendedDa taRecord

<span id="page-156-3"></span>freezeFram

157 of 172

e

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

*Note* The diagnostic trouble code group defines the DTCs belonging together and thereby

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-156-1"></span>\* ref This represents the collection of

PositiveInteger 1 attr This represents the base number of the DTC group.

**Table A.58: DiagnosticTroubleCodeGroup**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode *Note* This element defines common Dtc properties that can be reused by different non

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*,

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodePropss

*[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

sampler.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

an according event memory entry persistently to

true: immediate non-volatile storage triggering enabled false: immediate non-volatile storage

freeze frame records, which can maximal be stored for this event. Therefore all these freeze frame records have the same freeze frame class.

\* ref The event destination assigns events to none, one

lower value means higher priority.

additional information concerning fault

0..1 attr Significance of the event, which indicates

<span id="page-157-0"></span>classification and resolution.

0..1 ref This represents the content of the a set of DiagnosticFreezeFrames.

Boolean 0..1 attr Switch to enable immediate storage triggering of

triggering disabled

or multiple origins.

PositiveInteger 0..1 attr This attribute defines the number of according

priority PositiveInteger 1 attr Priority of the event, in view of full event buffer. A

**Table A.59: DiagnosticTroubleCodeProps**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *Diagnostic*

*TroubleCode*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

Boolean 0..1 attr This attribute describes the affection of the event

Dem PTO handling.

0..1 attr DTC severity according to ISO 14229-1.

NameToken 0..1 attr This attribute specifies the Event OBD Readiness

ECUs.

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute specifies a 1-byte value which

by the Dem PTO handling.

True: the event is affected by the Dem PTO handling. False: the event is not affected by the

group for PID \$01 and PID \$41 computation. This attribute is only applicable for emission-related

identifies the corresponding basic vehicle / system function which reports the DTC. This parameter is necessary for the report of severity information.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0..1 ref Defined properties associated with the DemDTC.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes

*Note* This element is used to describe non OBD-relevant DTCs.

NVRAM.

*Attribute Type Mul. Kind Note*

[DiagnosticData](#page-136-5) [IdentifierSet](#page-136-5)

[DiagnosticMe](#page-145-1) [moryDestinatio](#page-145-1)

ificanceEnum

*Class* **DiagnosticTroubleCodeUds**

*Attribute Type Mul. Kind Note*

[n](#page-145-1)

significance DiagnosticSign

dtcProps [DiagnosticTrou](#page-156-0)

severity DiagnosticUds

[bleCodeProps](#page-156-0)

SeverityEnum

<span id="page-157-3"></span>freezeFram eContent

immediateN vDataStora

<span id="page-157-2"></span>maxNumber FreezeFram eRecords

<span id="page-157-1"></span>memoryDes tination

considerPto Status

eventObdR eadinessGr

functionalU

158 of 172

oup

nit

ge

corresponding severity class of an WWH-OBD

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DiagnosticWriteDataByIdentifier in the given

access shared attributes among all

0..1 attr This attribute is used to identify (if applicable) the

PositiveInteger 0..1 attr Unique Diagnostic Trouble Code value for UDS.

<span id="page-158-1"></span>DTC.

**Table A.60: DiagnosticTroubleCodeUds**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This represents an instance of the "Write Data by Identifier" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Diagnostic](#page-135-2)*

*[DataByIdentifier](#page-135-2)*, *[DiagnosticServiceInstance](#page-153-0)*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*,

concrete class.

context.

**Table A.61: DiagnosticWriteDataByIdentifier**

— AUTOSAR CONFIDENTIAL —

1 ref This reference substantiates that abstract

*Attribute Type Mul. Kind Note*

DiagnosticWw hObdDtcClass

*Class* **DiagnosticWriteDataByIdentifier**

*PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

eDataByIdentifi

erClass

Enum

Identifier

writeClass DiagnosticWrit

159 of 172

<span id="page-158-0"></span>udsDtcValu

wwhObdDtc Class

e

160 of 172

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Attribute Type Mul. Kind Note*

contain Identifiables.

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

*Subclasses* ARPackage, *AbstractEvent*, *AbstractServiceInstance*, Action, *ActionItem*, ActionList,

*CollectableElement*, *CommConnectorPort*, *CommunicationConnector*,

*CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CppImplementationDataTypeElement, CryptoJob, CryptoKeySlot, CryptoNeedToCryptoJobMapping, CryptoPrimitive, Data PrototypeGroup, DataTransformation, DeadlineSupervision, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, [DiagnosticConnectedIndicator,](#page-134-2) [DiagnosticData](#page-135-0) [Element,](#page-135-0) DiagnosticFunctionInhibitSource, *[DiagnosticRoutineSubfunction](#page-150-4)*, DoIpLogic Address, E2EProfileConfiguration, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEvent ProtectionProps, EndToEndProtection, EventMapping, ExclusiveArea, *Executable Entity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMap Condition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FM FeatureSelection, FieldMapping, FireAndForgetMapping, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *Global TimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPv6ExtHeaderFilterList, ISignalToIPdu Mapping, ISignalTriggering, *IdentCaption*, ImplementationDataTypeElement, InterfaceMapping, InternalTriggeringPoint, J1939SharedAddressCluster, J1939Tp Node, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Local Supervision, LogicalExpression, LogicalSupervision, MacMulticastGroup, McData Instance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, NvBlock Descriptor, *PackageableElement*, ParameterAccess, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, PersistencyFileProxy, PersistencyKeyValuePair, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction,

PresharedKeyIdentity, ProcessToMachineMapping, Processor, ProcessorCore, Psk IdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, *RestAbstract Endpoint*, RestElementDef, RestResourceDef, RootSwComponentPrototype, Root SwCompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, Rpt ExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, Rule, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJob Requirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCall Point*, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInstanceToSignal Mapping, *ServiceInterfaceElementMapping*, ServiceInterfaceElementSecureCom Config, ServiceInterfaceMapping, *ServiceMethodDeployment*, *ServiceNeeds*, Signal BasedFieldToISignalTriggeringMapping, SocketAddress, SomeipEventGroup, Someip

ProvidedEventGroup, *SpecElementReference*, *StackUsage*, StartupConfig,

— AUTOSAR CONFIDENTIAL —

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mul. Kind Note*

161 of 172

StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, [SwcServiceDependency,](#page-170-0) SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsJobMapping, TlsJobRequirement, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, TransformationPropsToService InterfaceElementMapping, TransformationTechnology, Trigger, VariableAccess,

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, AliveSupervision, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, Arbitration, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildAction Environment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, Checkpoint Transition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code,

<span id="page-160-0"></span>borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

*Class Identifiable* **(abstract)**

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

defining a model element (e.g. the ECU

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

applicability of constraints.

identifiable object.

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-161-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

OverviewPara

desc MultiLanguage

introduction Documentation Block

162 of 172

graph

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

**Stereotypes:** isOfType

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-162-1"></span>**Table A.62: Identifiable**

*Prototype*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PortPrototype*, *Referrable*

PortInterface 1 tref The interface that this port provides.

<span id="page-162-0"></span>**Table A.63: PPortPrototype**

*Prototype*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PortPrototype*, *Referrable*

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *Atp*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *Atp*

*Note* Component port providing a certain port interface.

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

*Attribute Type Mul. Kind Note*

*Class* **PPortPrototype**

*Class* **RPortPrototype**

providedInt erface

163 of 172

uuid String 0..1 attr The purpose of this attribute is to provide a

depends on another port providing the specified

PortInterface 1 tref The interface that this port requires, i.e. the port

**Stereotypes:** isOfType

interface.

<span id="page-163-0"></span>**Table A.64: RPortPrototype**

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

field Field \* aggr This represents the collection of fields defined in

*CollectableElement*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *PackageableElement*,

\* aggr This represents the collection of events defined in the context of a ServiceInterface.

the context of a ServiceInterface.

\* aggr This represents the collection of methods defined in the context of a ServiceInterface.

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

optional elements within the scope of the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=optionalElement, variation

Point.shortLabel; atp.Status=draft

\* aggr This represents the collection of ApplicationErrors defined in the context of the enclosing

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr This aggregation represents the collectionof

enclosing ServiceInterface.

ServiceInterface.

**Table A.65: ServiceInterface**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This represents the ability to define a PortInterface that consists of a heterogeneous

collection of methods, events and fields.

*PortInterface*, *Referrable Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

requiredInte rface

*Class* **ServiceInterface**

event VariableDataPr ototype

method ClientServerO

optionalEle ment

possibleErr

164 of 172

or

peration

ServiceInterfac eSubElement

ApplicationErro

r

*Class* **SoftwareCluster**

containedA RElement

containedFi bexElement

containedP ackageEle ment

containedPr ocess

<span id="page-164-1"></span>diagnosticA ddress

165 of 172

dependsOn SoftwareCluste

design SoftwareCluste

rDesign

[ress](#page-165-3)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareCluster

*PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

UploadablePac kageElement

rDependency

[SoftwareCluste](#page-165-3) [rDiagnosticAdd](#page-165-3)

*Note* This meta-class represents the ability to define an uploadable software-package, i.e.

**Tags:** atp.Status=draft; atp.recommendedPackage=SoftwareClusters *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*,

<span id="page-164-0"></span>the SoftwareCluster shall contain all software and configuration for a given purpose.

ARElement \* ref This reference represents the collection of model

SoftwareCluster.

FibexElement \* ref This allows for referencing FibexElements that

SoftwareCluster.

Process \* ref This reference represent the processes contained

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

\* aggr This aggregation can be taken to identify a

**Stereotypes:** atpSplitable

enclosing SoftwareCluster.

\* aggr This aggregation represents the collection of

**Stereotypes:** atpSplitable

diagnostic addresses that apply for the

**Tags:** atp.Splitkey=diagnosticAddress; atp.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

SoftwareCluster.

Status=draft

— AUTOSAR CONFIDENTIAL —

\* ref This reference represents the identification of all

**Stereotypes:** atpSplitable

elements that cannot derive from

the completeness of the definition of the

need to be considered in the context of a

\* ref This reference identifies model elements that are required to complete the manifest content.

in the enclosing SoftwareCluster.

UploadablePackageElement and that contribute to

**Tags:** atp.Splitkey=shortName; atp.Status=draft

**Tags:** atp.Splitkey=shortName; atp.Status=draft

dependency for the enclosing SoftwareCluster.

**Tags:** atp.Splitkey=dependsOn; atp.Status=draft

SoftwareClusterDesigns applicable for the

diagnostic extract applicable to the referencing

sub-SoftwareClusters of an "umbrella"

**Tags:** atp.Splitkey=subSoftwareCluster; atp.

information for the enclosing SoftwareCluster. The format of the version as well as how to tell a lower from a higher version is not prescribed by the

0..1 ref This reference represents the definition of the

SoftwareCluster

SoftwareCluster.

Status=draft

version String 1 attr This attribute can be used to describe a version

**Table A.66: SoftwareCluster**

*Note* This meta-class represents the ability to define a diagnostic address in an abstract

form. Sub-classes are supposed to clarify how the diagnostic address shall be defined according to the applicable addressing scheme (DoIP vs. CAN TP vs. ...).

<span id="page-165-4"></span>address.

**Table A.67: SoftwareClusterDiagnosticAddress**

*Note* This meta-class defines a list of semantics for the interpretation of diagnostic

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

\* ref This reference is used to identify the

**Stereotypes:** atpSplitable

<span id="page-165-3"></span>AUTOSAR standard.

1 attr This attribute clarifies whether the address value

shall be interpreted as a physical or a functional

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Attribute Type Mul. Kind Note*

*Class SoftwareClusterDiagnosticAddress* **(abstract)**

**Tags:** atp.Status=draft

*Subclasses* SoftwareClusterDoipDiagnosticAddress *Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

[SoftwareCluste](#page-165-4) [rDiagnosticAdd](#page-165-4) [ressSemantics](#page-165-4)

[Enum](#page-165-4)

*Literal Description*

*Base ARObject*

<span id="page-165-0"></span>addressSe mantics

<span id="page-165-2"></span>functional Address

<span id="page-165-1"></span>physical Address

166 of 172

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareCluster

*Enumeration* **SoftwareClusterDiagnosticAddressSemanticsEnum** *Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareCluster

addresses in the context of a SoftwareCluster.

This address represents a functional address.

This address represents a physical address.

DiagnosticCont ributionSet

[SoftwareCluste](#page-164-0)

[r](#page-164-0)

diagnosticE xtract

subSoftwar eCluster

**Table A.68: SoftwareClusterDiagnosticAddressSemanticsEnum**

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

— AUTOSAR CONFIDENTIAL —

• Code generation policy provided by swRecordLayout

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

<span id="page-166-0"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base ARObject*

additionalN ativeTypeQ ualifier

167 of 172

**Tags:** xml.sequenceOffset=50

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

0..1 ref Addressing method related to this data object. Via

specifying the memory section itself.

**Tags:** xml.sequenceOffset=30

data element.

calibrating.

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

*Attribute Type Mul. Kind Note*

DisplayFormat

AbstractImple mentationData

String

Type

invalidValue ValueSpecifica tion

d

SwAddrMetho

swAddrMet

hod

168 of 172

compuMeth

displayForm

implementat ionDataTyp

od

at

e

<span id="page-167-0"></span>baseType SwBaseType 0..1 ref Base type associated with the containing data

dataConstr DataConstr 0..1 ref Data constraint for this data object.

object.

CompuMethod 0..1 ref Computation method associated with the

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

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Tags:** xml.sequenceOffset=220; xml.type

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

*Attribute Type Mul. Kind Note*

SwBitReprese

SwCalibration AccessEnum

SwCalprmAxis

SwVariableRef

SwDataDepen

SwVariableRef

SwImplPolicyE

Set

Proxy

dency

Proxy

num

ntation

swAlignmen

swBitRepre sentation

swCalibratio nAccess

swCalprmA xisSet

swCompari sonVariable

swDataDep endency

swHostVari able

swImplPolic

169 of 172

y

t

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

*Attribute Type Mul. Kind Note*

swIntended Resolution

swInterpolat ionMethod

swPointerT argetProps

swRecordL ayout

swRefreshT iming

170 of 172

SwPointerTarg etProps

SwRecordLayo

Multidimension

ut

alTime

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

\* aggr Defines the role of an associated data object of

\* aggr Defines the role of an associated port of the same

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=assignedPort, variation

vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Tags:** vh.latestBindingTime=preCompileTime

the same component.

**Stereotypes:** atpVariation

0..1 ref The referenced ApplicationPrimitiveDataType

SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

<span id="page-170-0"></span>**Table A.69: SwDataDefProps**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Service

*Note* Specialization of ServiceDependency in the context of an SwcInternalBehavior. It

atomic software component to a given ServiceNeeds element. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-160-0)*, *MultilanguageReferrable*, *Referrable*, *ServiceDependency*

allows to associate ports, port groups and (in special cases) data defined for an

component.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

*Attribute Type Mul. Kind Note*

ApplicationPri mitiveDataTyp

*Class* **SwcServiceDependency**

Mapping

*Attribute Type Mul. Kind Note*

RoleBasedDat aAssignment

RoleBasedPort Assignment

e

swTextProp

swValueBlo ckSize

valueAxisD ataType

assignedDa

assignedPo

171 of 172

ta

rt

s

the ServiceNeeeds and a PortGroup, for example to request a communication mode which applies for communication via these ports. The referred PortGroup shall be local to this atomic SWC, but via the links between the PortGroups, a tool can evaluate this information such that all the ports linked via this port group on the same ECU can be

PortGroup 0..1 ref This reference specifies an association between

found.

ServiceNeeds 1 aggr The associated ServiceNeeds.

**Table A.70: SwcServiceDependency**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Attribute Type Mul. Kind Note*

represented PortGroup

serviceNee

172 of 172

ds