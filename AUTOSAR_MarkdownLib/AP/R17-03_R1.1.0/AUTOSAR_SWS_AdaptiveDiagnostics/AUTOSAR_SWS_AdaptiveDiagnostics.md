**Document Title** Specification of Diagnostics for

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 723

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 121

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

2 of 121

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-6-1) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-1) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-13-0) 14

[7.1 Diagnostic service management](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Overview](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.2 UDS Transport Layer](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2.1 DoIP](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.3 Parallel Client Handling Variants](#page-15-1) . . . . . . . . . . . . . . . . 16 [7.1.3.1 Definition of a Diagnostic Protocol](#page-15-2) . . . . . . . . . . 16 [7.1.3.2 Identifying a Diagnostic Client](#page-16-0) . . . . . . . . . . . . . 17

[7.1.3.3 Refusing incoming Diagnostic request and Cancella-](#page-17-0)

[7.1.3.4 Pseudo Parallel Concept](#page-18-0) . . . . . . . . . . . . . . . . 19 [7.1.3.5 Fully Parallel Concept](#page-19-0) . . . . . . . . . . . . . . . . . 20 [7.1.3.6 Protocol Prioritization and Cancellation](#page-20-0) . . . . . . . . 21 [7.1.3.7 Configurability of Protocol Priorities](#page-20-1) . . . . . . . . . . 21 [7.1.4 Request Validation/Verification](#page-21-0) . . . . . . . . . . . . . . . . . 22 [7.1.4.1 UDS request format checks](#page-22-0) . . . . . . . . . . . . . . 23 [7.1.4.2 Supported service checks](#page-22-1) . . . . . . . . . . . . . . . 23 [7.1.4.3 Session and Security Checks](#page-23-0) . . . . . . . . . . . . . 24 [7.1.4.4 Manufacturer and Supplier Permission Checks](#page-23-1) . . . 24 [7.1.4.5 Condition checks](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.1.5 UDS service processing](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25 [7.1.5.1 Supported UDS Services](#page-25-0) . . . . . . . . . . . . . . . 26 [7.1.5.2 Common service processing items](#page-25-1) . . . . . . . . . . 26 [7.1.5.3 Service 0x10 – DiagnosticSessionControl](#page-26-0) . . . . . . 27 [7.1.5.4 Service 0x11 – ECUReset](#page-26-1) . . . . . . . . . . . . . . . 27 [7.1.5.5 Service 0x14 – ClearDiagnosticInformation](#page-27-0) . . . . . 28

[tion of Active Protocol](#page-17-0) . . . . . . . . . . . . . . . . . 18

[7.1.5.5.1 Clearing user-defined fault memory](#page-29-0) . . . . . . 30

[7.1.5.6.1 SF 0x01 – reportNumberOfDTCByStatusMask](#page-30-0) 31 [7.1.5.6.2 SF 0x02 – reportDTCByStatusMask](#page-30-1) . . . . . . 31

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[7.1.5.6 Service 0x19 – ReadDTCInformation](#page-29-1) . . . . . . . . . 30

— AUTOSAR CONFIDENTIAL —

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Known Limitations](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 121

[Number](#page-30-2) . . . . . . . . . . . . . . . . . . . . . 31

[MaskRecord](#page-31-0) . . . . . . . . . . . . . . . . . . . 32

[7.1.5.6.3 SF 0x04 – reportDTCSnapshotRecordByDTC-](#page-30-2)

[7.1.5.6.4 SF 0x07 – reportNumberOfDTCBySeverity-](#page-31-0)

[7.1.5.7.1 Internal DataIdentifiers](#page-31-2) . . . . . . . . . . . . . 32 [7.1.5.7.2 External DataIdentifiers](#page-32-0) . . . . . . . . . . . . . 33

[7.2.1.4.1 Debounce algorithm initialization](#page-41-0) . . . . . . . . 42 [7.2.1.4.2 Counter-based debouncing](#page-41-1) . . . . . . . . . . . 42 [7.2.1.4.3 Time-based debouncing](#page-43-0) . . . . . . . . . . . . 44 [7.2.1.4.4 Debounce algorithm reset](#page-45-0) . . . . . . . . . . . 46 [7.2.1.4.5 Dependencies to enable conditions](#page-46-0) . . . . . . 47

[7.2.4.1.1 Format](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . 52 [7.2.4.1.2 Groups](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . 53

[7.2.4.4.1 Triggering for data storage](#page-54-1) . . . . . . . . . . . 55 [7.2.4.4.2 Storage of snapshot record data](#page-55-0) . . . . . . . . 56 [7.2.4.4.3 Storage of extended data](#page-55-1) . . . . . . . . . . . . 56 [7.2.4.4.4 Environmental data configuration](#page-56-0) . . . . . . . 57

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[7.2.4.2 Destination](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.2.4.3 Conditions](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.2.4.4 DTC related data](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55

— AUTOSAR CONFIDENTIAL —

4 of 121

[trolDTCSettings](#page-46-1) . . . . . . . . . . . . . . . . . 47

[7.2.1.4.6 Dependencies to UDS service 0x85 Con-](#page-46-1)

[7.2.2 DTC Status processing](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [7.2.2.1 Status processing](#page-47-1) . . . . . . . . . . . . . . . . . . . 48 [7.2.2.2 Status change notifications](#page-48-0) . . . . . . . . . . . . . . 49 [7.2.2.3 Indicators](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.2.3 Operation Cycles Management](#page-50-0) . . . . . . . . . . . . . . . . . 51 [7.2.4 Event memory](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.2.4.1 DTC Introduction](#page-51-1) . . . . . . . . . . . . . . . . . . . . 52

[7.1.5.7 Service 0x22 – ReadDataByIdentifier](#page-31-1) . . . . . . . . . 32

[7.1.5.8 Service 0x27 – SecurityAccess](#page-32-1) . . . . . . . . . . . . 33 [7.1.5.9 Service 0x28 – CommunicationControl](#page-33-0) . . . . . . . . 34 [7.1.5.10 Service 0x2E – WriteDataByIdentifier](#page-34-0) . . . . . . . . 35 [7.1.5.11 Service 0x31 – RoutineControl](#page-35-0) . . . . . . . . . . . . 36 [7.1.5.12 Service 0x34 – RequestDownload](#page-35-1) . . . . . . . . . . 36 [7.1.5.13 Service 0x35 – RequestUpload](#page-36-0) . . . . . . . . . . . . 37 [7.1.5.14 Service 0x36 – TransferData](#page-36-1) . . . . . . . . . . . . . 37 [7.1.5.15 Service 0x37 – RequestTransferExit](#page-36-2) . . . . . . . . . 37 [7.1.5.16 Service 0x3E – TesterPresent](#page-37-0) . . . . . . . . . . . . . 38 [7.1.5.17 Service 0x85 – ControlDTCSetting](#page-37-1) . . . . . . . . . . 38

[7.2 Event memory management](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.2.1 Diagnostic Events](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.1.1 Definition](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.1.2 Monitors](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2.1.3 Reporting](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.1.4 Debouncing](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . 41

[7.2.4.5 Clearing DTCs](#page-56-1) . . . . . . . . . . . . . . . . . . . . . 57

[7.2.4.6 Aging](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60

[7.3 Required Configuration](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[8.1 Type definitions](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.1.1 Diagnostic service management](#page-61-3) . . . . . . . . . . . . . . . . 62 [8.1.1.1 DiagnosticSessionType](#page-61-4) . . . . . . . . . . . . . . . . 62 [8.1.1.2 SecurityLevelType](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [8.1.1.3 MetaInfoKeyType](#page-62-1) . . . . . . . . . . . . . . . . . . . . 63 [8.1.1.4 MetaInfoType](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [8.1.1.5 UDSResponseCodeType](#page-66-1) . . . . . . . . . . . . . . . 67 [8.1.1.6 ConfirmationStatusType](#page-67-0) . . . . . . . . . . . . . . . . 68 [8.1.1.7 ProtocolType](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . 68 [8.1.1.8 ProtocolStatusType](#page-68-0) . . . . . . . . . . . . . . . . . . . 69 [8.1.2 Event memory management](#page-68-1) . . . . . . . . . . . . . . . . . . 69 [8.1.2.1 EventStatusType](#page-68-2) . . . . . . . . . . . . . . . . . . . . 69 [8.1.2.2 InitMonitorReasonType](#page-69-0) . . . . . . . . . . . . . . . . . 70 [8.1.2.3 DebounceResetStatusType](#page-69-1) . . . . . . . . . . . . . . 70 [8.1.2.4 OperationCycleStateType](#page-70-0) . . . . . . . . . . . . . . . 71 [8.1.2.5 DTCOriginType](#page-70-1) . . . . . . . . . . . . . . . . . . . . . 71 [8.1.2.6 IndicatorStatusType](#page-70-2) . . . . . . . . . . . . . . . . . . 71 [8.1.2.7 ClearFailedReasonType](#page-71-0) . . . . . . . . . . . . . . . . 72 [8.1.2.8 UdsStatusByteType](#page-71-1) . . . . . . . . . . . . . . . . . . 72 [8.1.2.9 UdsStatusByteChangedType](#page-72-0) . . . . . . . . . . . . . 73 [8.1.2.10 SnapshotDataInfoType](#page-72-1) . . . . . . . . . . . . . . . . . 73 [8.1.2.11 SnapshotDataRecordType](#page-73-0) . . . . . . . . . . . . . . . 74

[8.2 Service Interfaces](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.2.1 Diagnostic service management](#page-73-2) . . . . . . . . . . . . . . . . 74 [8.2.1.1 Provided Service Interfaces](#page-73-3) . . . . . . . . . . . . . . 74

> [8.2.1.1.1 DiagnosticStatus](#page-73-4) . . . . . . . . . . . . . . . . . 74 [8.2.1.1.1.1 Fields](#page-73-5) . . . . . . . . . . . . . . . . . . . 74 [8.2.1.1.1.2 Methods](#page-74-0) . . . . . . . . . . . . . . . . . 75

> [8.2.1.2.1 GenericUDSService](#page-74-2) . . . . . . . . . . . . . . . 75 [8.2.1.2.1.1 Methods](#page-74-3) . . . . . . . . . . . . . . . . . 75 [8.2.1.2.2 RoutineService](#page-75-0) . . . . . . . . . . . . . . . . . 76 [8.2.1.2.2.1 Methods](#page-75-1) . . . . . . . . . . . . . . . . . 76 [8.2.1.2.3 ServiceValidation](#page-79-0) . . . . . . . . . . . . . . . . 80 [8.2.1.2.3.1 Methods](#page-79-1) . . . . . . . . . . . . . . . . . 80 [8.2.1.2.4 DataService](#page-81-0) . . . . . . . . . . . . . . . . . . . 82 [8.2.1.2.4.1 Methods](#page-81-1) . . . . . . . . . . . . . . . . . 82

> > Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[8.2.1.2 Required Service Interfaces](#page-74-1) . . . . . . . . . . . . . . 75

[8.2.2 Event memory management](#page-83-0) . . . . . . . . . . . . . . . . . . 84

— AUTOSAR CONFIDENTIAL —

5 of 121

[8 API specification](#page-61-1) 62

[7.2.4.5.1 Locking of the DTC clearing process by an client](#page-56-2) 57 [7.2.4.5.2 Application permission to clear a DTC](#page-57-0) . . . . . 58 [7.2.4.5.3 DTC clearing triggered by application](#page-58-0) . . . . . 59

[8.2.2.1 DiagnosticEvent](#page-83-1) . . . . . . . . . . . . . . . . . . . . 84

[8.2.2.2 DiagnosticEventNotification](#page-84-0) . . . . . . . . . . . . . . 85

[8.2.2.3 IndicatorStatus](#page-84-3) . . . . . . . . . . . . . . . . . . . . . 85

[8.2.2.4 OperationCycle](#page-85-1) . . . . . . . . . . . . . . . . . . . . . 86

[8.2.2.5 ClearDTC](#page-85-3) . . . . . . . . . . . . . . . . . . . . . . . . 86

[8.2.2.6 DTCInformation](#page-86-0) . . . . . . . . . . . . . . . . . . . . . 87

[8.2.2.7 DiagnosticCondition](#page-86-3) . . . . . . . . . . . . . . . . . . 87

[9 Sequence diagrams](#page-87-0) 88

[10 Configuration specification](#page-87-1) 88

[A Mentioned Class Tables](#page-87-2) 88

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

6 of 121

[8.2.2.1.1 Methods](#page-83-2) . . . . . . . . . . . . . . . . . . . . . 84

[8.2.2.2.1 Fields](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . 85 [8.2.2.2.2 Events](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . 85

[8.2.2.3.1 Fields](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86

[8.2.2.4.1 Fields](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . 86

[8.2.2.5.1 Methods](#page-85-4) . . . . . . . . . . . . . . . . . . . . . 86

[8.2.2.6.1 Fields](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . 87 [8.2.2.6.2 Events](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . 87

[8.2.2.7.1 Methods](#page-86-4) . . . . . . . . . . . . . . . . . . . . . 87

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Adaptive Diagnostic Management (DM).

<span id="page-6-1"></span>**2 Acronyms and Abbreviations**

<span id="page-6-11"></span>AA Autosar Adaptive Application

**Abbreviation / Acronym: Description:**

ment.

7 of 121

This specification describes the functionality, API and the configuration for the

The [DM](#page-6-2) is an [UDS](#page-6-3) diagnostic implementation according to ISO 14229-1[\[1\]](#page-7-2) for the Autosar Adaptive Platform. Unless stated otherwise in this document, the [DM](#page-6-2) implements the functionality as defined in the ISO 14229-1[\[1\]](#page-7-2). Derivations, limitation, OEM or supplier-specific behaviour according to ISO 14229-1[\[1\]](#page-7-2) are described in this docu-

The glossary below includes acronyms and abbreviations relevant to the <MOD-

<span id="page-6-15"></span>DEXT AUTOSAR Diagnostic Extract, describing diagnostic configura-

<span id="page-6-7"></span>DID Data Identified according to ISO 14229-1[\[1\]](#page-7-2). This 16 bit value

<span id="page-6-16"></span>MetaInfo Meta-Information in the form of a key-value map, which is given

<span id="page-6-12"></span>NRC Negative Response Code used by UDS in the diagnostic re-

<span id="page-6-10"></span>SID Service Identifier, identifying a diagnostic service according to

<span id="page-6-8"></span>Active Protocol See [7.1.3.1](#page-15-2) for a definition of an Active Protocol, which is based

<span id="page-6-14"></span>Aging Unlearning/deleting of a no longer failed event/DTC after a de-

<span id="page-6-4"></span>Diagnostic Protocol Diagnostic Protocol is an ISO-14229 term, describing the diag-

— AUTOSAR CONFIDENTIAL —

and the diagnostic server

from DM to external service processors.

and the diagnostic request was not processed.

UDS, such as 0x14 ClearDiagnosticInformation

on the definition of a [Diagnostic Protocol](#page-6-4).

fined number of operation cycles from event memory.

nostic conversation between a distinguishable diagnostic client

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

uniquely defines one ore more data elements (parameters) that

sponse to indicate the tester that a certain failure has occurred

can are used in diagnostics to read, write or control data.

ULE\_NAME> module that are not included in the [\[2,](#page-7-3) AUTOSAR glossary].

tion of an ECU

<span id="page-6-13"></span>FDC Fault Detection Counter according to 14229-1[\[1\]](#page-7-2)

<span id="page-6-6"></span>VIN Vehicle identification number according to ISO-3779

<span id="page-6-5"></span>DTC Diagnostic Trouble Code as defined in ISO 14229-1[\[1\]](#page-7-2)

<span id="page-6-2"></span>DM Autosar Adaptive Diagnostic Management

<span id="page-6-9"></span>SA Source Address of a UDS request

<span id="page-6-3"></span>UDS Unified Diagnostic Services

**Terms: Description:**

the range of valid DTCs. By providing a group of DTCs it is expressed that a certain operation is requested on all DTCs of that group. The DTC group definition is provided by ISO 14229-1[\[1\]](#page-7-2)

There can be multiple event memories, each keeping information independently from each other. Examples of the event memory is the UDS primary event memory or the up to 256 user-defined

group is identified by the DTC value 0xFFFFFF in 14229-1[\[1\]](#page-7-2) and contains by default all DTCs of a fault memory. It is present by

monitoring the correct functionality of certain system part. The result of such a function check is reported to the DM in form of

related data. It is typically used by OEMs for after sales purposes,

tain point of time during fault detection. It is used to gain environ-

with subfunctions 0x17, 0x18 and 0x19. It behaves as the primary event memory but contains data independent from the primary fault memory. It is used to store information that are relevant for different purposes such as warranty or development.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

assigned to DTCs and maintained and stored with the DM.

monitors the system and reports events to the DM.

default in the DM and requires no configuration.

containing information to repair the vehicle.

mental data information for occurred faults.

<span id="page-7-7"></span>DTC group Uniquely identifies an set of [DTCs](#page-6-5). A DTC group is mapped into

<span id="page-7-15"></span>and OEM/supplier-specific. Extended Data Records Contains statistical data for a DTC. Extended data records are

<span id="page-7-4"></span>Event Uniquely identifies an fault path of the system. An application

<span id="page-7-11"></span>Event memory The DM stores information about events in the event memory.

<span id="page-7-8"></span>GroupOfAllDTCs Identifies a special DTC group that contains all DTCs. This DTC

<span id="page-7-10"></span>Monitor A monitor is a piece of software running within an application,

<span id="page-7-12"></span>Primary event memory The primary event memory is used to store events and event

<span id="page-7-14"></span>Snapshot Record Set of measurement values stored in the fault memory at a cer-

<span id="page-7-13"></span><span id="page-7-9"></span>UDS status byte Status byte as defined in ISO 14229-1[\[1\]](#page-7-2), based on DTC level. User-defined event memory The user-defined event memory is used by the UDS service 0x19

<span id="page-7-2"></span>[1] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

— AUTOSAR CONFIDENTIAL —

an diagnostic [event](#page-7-4).

<span id="page-7-6"></span>UDS service A diagnostic service as defined in ISO 14229-1[\[1\]](#page-7-2).

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

event memories.

**Terms: Description:**

<span id="page-7-0"></span>**3 Related documentation**

lease 2013-03) <http://www.iso.org>

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

<span id="page-7-5"></span>[3] General Specification of Basic Software Modules

<span id="page-7-3"></span>[2] Glossary

8 of 121

<span id="page-8-3"></span>[4] Road vehicles – Diagnostic communication over Internet Protocol (DoIP)

<span id="page-8-4"></span>[5] Road vehicles – Diagnostics on Controller Area Networks (CAN) – Part2: Network

<span id="page-8-6"></span>[7] Road vehicles – Unified diagnostic services (UDS) – Part 5: Unified diagnostic

<span id="page-8-7"></span>[8] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2:

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-7-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

This chapter describes known limitation of the [DM](#page-6-2) in respect to general claimed goals of the module. The nature of constraints can be a general exclusion of a certain domain / functionality or it can be that the provided standard has not yet integrated this

**–** 0x0004 Vehicle announcement message/vehicle identification response

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

— AUTOSAR CONFIDENTIAL —

<http://www.iso.org>

<http://www.iso.org>

<http://www.iso.org>

<span id="page-8-0"></span>**3.2 Related specification**

<span id="page-8-2"></span>**4.1 Known Limitations**

message

9 of 121

<span id="page-8-5"></span>[6] Diagnostic Extract Template

AUTOSAR\_TPS\_DiagnosticExtractTemplate

General], which is also valid for <MODULE\_NAME>.

<span id="page-8-1"></span>**4 Constraints and assumptions**

quired specification for <MODULE\_NAME>.

functionality and will do so in future releases.

**–** 0x0007 Alive check request

• *DoIP edge node* is not supported by the [DM](#page-6-2)

• The following *DoIP payload types* are not supported by the [DM](#page-6-2)

**–** 0x0002 Vehicle identification request message with EID

**–** 0x0003 Vehicle identification request message with VIN

**–** 0x0001 Vehicle identification request message

services on Internet Protocol implementation (UDSonIP)

Network and transport layer requirements and services

layer services

**–** 0x0008 Alive check response

**–** 0x4001 DoIP entity status request

**–** 0x4002 DoIP entity status response

**–** 0x24 ReadScalingDataByIdentifier

**–** 0x2A ReadDataByPeriodicIdentifier

**–** 0x2C DynamicallyDefineDataIdentifier

**–** 0x2F InputOutputControlByIdentifier

**–** 0x3D WriteMemoryByAddress

**–** 0x83 AccessTimingParameter

**–** 0x86 ResponseOnEvent

**–** 0x87 LinkControl

DTCNumber)

Mask)

10 of 121

**–** 0x84 SecuredDataTransmission

a [UDS service](#page-7-6) according to ISO 14229-1[\[1\]](#page-7-2).

[DM](#page-6-2) does not support the [UDS service](#page-7-6).

<span id="page-9-0"></span>**5 Dependencies to other modules**

The DM uses middleware via ara:com to communicate with applications.

**–** 0x4003 Diagnostic power mode information request

• The following [UDS services](#page-7-6) are not implemented by the [DM](#page-6-2):

**–** 0x8002 Diagnostic message positive acknowledgement

**–** 0x8003 Diagnostic message negative acknowledgement

• Sub-functions of [UDS services](#page-7-6) are implemented according to ISO 14229-1[\[1\]](#page-7-2). Unless this document is not saying otherwise, the [DM](#page-6-2) implements the behavior of

• The UDS mirror event memory is not supported by the [DM](#page-6-2). As a result of this, the

**–** 0x19 with subfunction 0x0F (reportMirrorMemoryDTCByStatusMask)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**–** 0x19 with subfunction 0x10 (reportMirrorMemoryDTCExtDataRecordBy-

**–** 0x19 with subfunction 0x11 (reportNumberOfMirrorMemoryDTCByStatus-

The following tables reference the requirements specified in [**?**, ] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

module shall ensure interaction in order to fulfill ISO 14229-1

shall support clearing recorded

shall support several tester conversations in parallel with

shall support conversation preemption/abortion

shall support adding of user-defined transport layers

shall provide an interface for external UDS service

shall support operation cycles according to ISO 14229-1

shall provide interfaces for diagnostic monitors.

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

and ISO 15031-5

failure information

assigned priorities

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-4"></span>**[SRS\_Diag\_04010]** The DEM module and DCM

<span id="page-10-8"></span>**[SRS\_Diag\_04150]** The Diagnostic Management

<span id="page-10-2"></span>**[SRS\_Diag\_04166]** The Diagnostic Management

<span id="page-10-3"></span>**[SRS\_Diag\_04167]** The Diagnostic Management

<span id="page-10-1"></span>**[SRS\_Diag\_04168]** The Diagnostic Management

<span id="page-10-5"></span>**[SRS\_Diag\_04169]** The Diagnostic Management

<span id="page-10-7"></span>**[SRS\_Diag\_04178]** The Diagnostic Management

<span id="page-10-6"></span>**[SRS\_Diag\_04179]** The Diagnostic Management

11 of 121

processors.

AUTOSAR AP Release 17-03

[\[SWS\\_DM\\_00058\]](#page-51-3) [\[SWS\\_DM\\_00060\]](#page-51-4) [\[SWS\\_DM\\_00061\]](#page-30-3) [\[SWS\\_DM\\_00062\]](#page-29-2) [\[SWS\\_DM\\_00063\]](#page-31-3) [\[SWS\\_DM\\_00064\]](#page-52-1) [\[SWS\\_DM\\_00065\]](#page-52-2) [\[SWS\\_DM\\_00213\]](#page-47-2) [\[SWS\\_DM\\_00214\]](#page-47-3) [\[SWS\\_DM\\_00215\]](#page-47-4) [\[SWS\\_DM\\_00217\]](#page-47-5) [\[SWS\\_DM\\_00218\]](#page-47-6) [\[SWS\\_DM\\_00223\]](#page-48-2) [\[SWS\\_DM\\_00237\]](#page-59-1) [\[SWS\\_DM\\_00238\]](#page-59-2) [\[SWS\\_DM\\_00239\]](#page-59-3) [\[SWS\\_DM\\_00240\]](#page-59-4) [\[SWS\\_DM\\_00241\]](#page-59-5) [\[SWS\\_DM\\_00242\]](#page-60-0) [\[SWS\\_DM\\_00243\]](#page-60-1) [\[SWS\\_DM\\_00244\]](#page-30-4) [\[SWS\\_DM\\_00245\]](#page-30-5) [\[SWS\\_DM\\_00246\]](#page-30-6) [\[SWS\\_DM\\_00247\]](#page-31-4)

[\[SWS\\_DM\\_CONSTR\\_00082\]](#page-52-3)

[\[SWS\\_DM\\_00055\]](#page-51-5) [\[SWS\\_DM\\_00056\]](#page-51-6) [\[SWS\\_DM\\_00057\]](#page-51-7) [\[SWS\\_DM\\_00083\]](#page-53-2)

[\[SWS\\_DM\\_00011\]](#page-15-3) [\[SWS\\_DM\\_00012\]](#page-16-1) [\[SWS\\_DM\\_00016\]](#page-15-4) [\[SWS\\_DM\\_00041\]](#page-18-1) [\[SWS\\_DM\\_00042\]](#page-18-2) [\[SWS\\_DM\\_00043\]](#page-18-3) [\[SWS\\_DM\\_00044\]](#page-18-4) [\[SWS\\_DM\\_00045\]](#page-19-1) [\[SWS\\_DM\\_00046\]](#page-16-2) [\[SWS\\_DM\\_00047\]](#page-16-3) [\[SWS\\_DM\\_00048\]](#page-19-2) [\[SWS\\_DM\\_00049\]](#page-17-1) [\[SWS\\_DM\\_00051\]](#page-20-2) [\[SWS\\_DM\\_00052\]](#page-20-3) [\[SWS\\_DM\\_00053\]](#page-17-2) [\[SWS\\_DM\\_00180\]](#page-20-4) [\[SWS\\_DM\\_00182\]](#page-20-5) [\[SWS\\_DM\\_00183\]](#page-21-1) [\[SWS\\_DM\\_00184\]](#page-21-2) [\[SWS\\_DM\\_00185\]](#page-21-3) [\[SWS\\_DM\\_00258\]](#page-18-5) [\[SWS\\_DM\\_00259\]](#page-19-3)

[\[SWS\\_DM\\_00042\]](#page-18-2) [\[SWS\\_DM\\_00049\]](#page-17-1) [\[SWS\\_DM\\_00051\]](#page-20-2) [\[SWS\\_DM\\_00052\]](#page-20-3) [\[SWS\\_DM\\_00053\]](#page-17-2) [\[SWS\\_DM\\_00180\]](#page-20-4) [\[SWS\\_DM\\_00182\]](#page-20-5) [\[SWS\\_DM\\_00183\]](#page-21-1) [\[SWS\\_DM\\_00184\]](#page-21-2) [\[SWS\\_DM\\_00185\]](#page-21-3)

[\[SWS\\_DM\\_00001\]](#page-50-1) [\[SWS\\_DM\\_00002\]](#page-50-2) [\[SWS\\_DM\\_00003\]](#page-50-3) [\[SWS\\_DM\\_00004\]](#page-50-4) [\[SWS\\_DM\\_00169\]](#page-50-5) [\[SWS\\_DM\\_00192\]](#page-50-6)

[\[SWS\\_DM\\_00007\]](#page-38-2) [\[SWS\\_DM\\_00008\]](#page-38-3) [\[SWS\\_DM\\_00166\]](#page-40-2) [\[SWS\\_DM\\_00168\]](#page-40-3)

[\[SWS\\_DM\\_00005\]](#page-15-5)

[\[SWS\\_DM\\_00197\]](#page-34-1)

[\[SWS\\_DM\\_00216\]](#page-47-7)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Requirement Description Satisfied by**

shall process all UDS Services related to diagnostic fault memory of ISO 14229-1

shall notify interested parties about event status changes via

shall notify interested parties about event related data

changes via <middleware/RTE>

shall notify interested parties via <middleware/RTE> about the

shall notify interested parties via <middleware/RTE> about the start or restart of an operation

<middleware/RTE>

clearing of an event

shall provide debounce

shall support a fine grained configuration of event related data (define SnapshotRecord and ExtendedDataRecords)

<span id="page-11-1"></span>**[SRS\_Diag\_04191]** Control of event handling [\[SWS\\_DM\\_00118\]](#page-57-2) [\[SWS\\_DM\\_00119\]](#page-57-3)

— AUTOSAR CONFIDENTIAL —

<span id="page-11-0"></span>**[SRS\_Diag\_04180]** The Diagnostic Management

internally

<span id="page-11-5"></span>**[SRS\_Diag\_04183]** The Diagnostic Management

<span id="page-11-6"></span>**[SRS\_Diag\_04184]** The Diagnostic Management

<span id="page-11-2"></span>**[SRS\_Diag\_04185]** The Diagnostic Management

<span id="page-11-3"></span>**[SRS\_Diag\_04186]** The Diagnostic Management

cycle

<span id="page-11-4"></span>**[SRS\_Diag\_04188]** The Diagnostic Management

<span id="page-11-7"></span>**[SRS\_Diag\_04189]** The Diagnostic Management

12 of 121

algorithms

AUTOSAR AP Release 17-03

[\[SWS\\_DM\\_00090\]](#page-27-1) [\[SWS\\_DM\\_00091\]](#page-27-2) [\[SWS\\_DM\\_00092\]](#page-27-3) [\[SWS\\_DM\\_00104\]](#page-25-2) [\[SWS\\_DM\\_00116\]](#page-56-3) [\[SWS\\_DM\\_00117\]](#page-56-4) [\[SWS\\_DM\\_00144\]](#page-56-5) [\[SWS\\_DM\\_00145\]](#page-56-6) [\[SWS\\_DM\\_00146\]](#page-56-7) [\[SWS\\_DM\\_00147\]](#page-57-1) [\[SWS\\_DM\\_00159\]](#page-28-0) [\[SWS\\_DM\\_00160\]](#page-28-1) [\[SWS\\_DM\\_00161\]](#page-28-2) [\[SWS\\_DM\\_00162\]](#page-28-3) [\[SWS\\_DM\\_00163\]](#page-28-4) [\[SWS\\_DM\\_00164\]](#page-28-5) [\[SWS\\_DM\\_00165\]](#page-38-4) [\[SWS\\_DM\\_00229\]](#page-37-3) [\[SWS\\_DM\\_00230\]](#page-37-4) [\[SWS\\_DM\\_00231\]](#page-37-5) [\[SWS\\_DM\\_00232\]](#page-37-6) [\[SWS\\_DM\\_00233\]](#page-37-7)

[\[SWS\\_DM\\_00219\]](#page-48-3) [\[SWS\\_DM\\_00220\]](#page-48-4)

[\[SWS\\_DM\\_00066\]](#page-39-1) [\[SWS\\_DM\\_00067\]](#page-39-2)

[\[SWS\\_DM\\_00066\]](#page-39-1) [\[SWS\\_DM\\_00068\]](#page-39-3)

[\[SWS\\_DM\\_00013\]](#page-40-4) [\[SWS\\_DM\\_00014\]](#page-41-2) [\[SWS\\_DM\\_00015\]](#page-43-1) [\[SWS\\_DM\\_00017\]](#page-41-3) [\[SWS\\_DM\\_00018\]](#page-41-4) [\[SWS\\_DM\\_00019\]](#page-41-5) [\[SWS\\_DM\\_00020\]](#page-42-0) [\[SWS\\_DM\\_00021\]](#page-42-1) [\[SWS\\_DM\\_00022\]](#page-42-2) [\[SWS\\_DM\\_00023\]](#page-42-3) [\[SWS\\_DM\\_00024\]](#page-41-6) [\[SWS\\_DM\\_00025\]](#page-42-4) [\[SWS\\_DM\\_00026\]](#page-46-2) [\[SWS\\_DM\\_00028\]](#page-43-2) [\[SWS\\_DM\\_00029\]](#page-42-5) [\[SWS\\_DM\\_00030\]](#page-43-3) [\[SWS\\_DM\\_00031\]](#page-44-0) [\[SWS\\_DM\\_00032\]](#page-44-1) [\[SWS\\_DM\\_00033\]](#page-44-2) [\[SWS\\_DM\\_00034\]](#page-44-3) [\[SWS\\_DM\\_00035\]](#page-44-4) [\[SWS\\_DM\\_00036\]](#page-44-5) [\[SWS\\_DM\\_00037\]](#page-46-3) [\[SWS\\_DM\\_00038\]](#page-45-1) [\[SWS\\_DM\\_00039\]](#page-46-4) [\[SWS\\_DM\\_00040\]](#page-45-2) [\[SWS\\_DM\\_00085\]](#page-41-7) [\[SWS\\_DM\\_00086\]](#page-41-8) [\[SWS\\_DM\\_00087\]](#page-46-5) [\[SWS\\_DM\\_00088\]](#page-46-6)

[\[SWS\\_DM\\_00120\]](#page-57-4) [\[SWS\\_DM\\_00121\]](#page-58-1) [\[SWS\\_DM\\_00122\]](#page-28-6) [\[SWS\\_DM\\_00123\]](#page-57-5) [\[SWS\\_DM\\_00124\]](#page-58-2) [\[SWS\\_DM\\_00125\]](#page-57-6)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00273\]](#page-55-2)

[\[SWS\\_DM\\_00089\]](#page-40-5)

[\[SWS\\_DM\\_00157\]](#page-56-8)

**Requirement Description Satisfied by**

event specific enable and storage conditions

via <middleware/RTE>

shall implement UDS Service handling for all diagnostic services defined in ISO 14229-2

shall provide the ability to handle

<span id="page-12-5"></span>**[SRS\_Diag\_04192]** The Diagnostic Management

<span id="page-12-6"></span>**[SRS\_Diag\_04194]** ClearDTC shall be accessible

<span id="page-12-0"></span>**[SRS\_Diag\_04196]** The Diagnostic Management

<span id="page-12-4"></span>**[SRS\_Diag\_04197]** The Diagnostic Management

<span id="page-12-3"></span>**[SRS\_Diag\_04198]** The Diagnostic Management

internally

<span id="page-12-2"></span>**[SRS\_Diag\_04199]** The Diagnostic Management

not

13 of 121

<span id="page-12-1"></span>**[SRS\_Diag\_04203]** The Diagnostic Management

shall allow to clear the user

shall process all UDS Services related to session and security management of ISO 14229

shall support a configurable

shall implement the common checks on all supported UDS

— AUTOSAR CONFIDENTIAL —

<application/SWCs> can control during runtime, whether a UDS request shall be processed or

define fault memory

mechanism, where

Services Requests

AUTOSAR AP Release 17-03

[\[SWS\\_DM\\_00072\]](#page-53-3) [\[SWS\\_DM\\_00073\]](#page-53-4) [\[SWS\\_DM\\_00074\]](#page-53-5) [\[SWS\\_DM\\_00075\]](#page-53-6) [\[SWS\\_DM\\_00076\]](#page-53-7) [\[SWS\\_DM\\_00077\]](#page-53-8) [\[SWS\\_DM\\_00078\]](#page-54-2) [\[SWS\\_DM\\_00079\]](#page-54-3)

[\[SWS\\_DM\\_00260\]](#page-58-3) [\[SWS\\_DM\\_00261\]](#page-58-4) [\[SWS\\_DM\\_00262\]](#page-58-5) [\[SWS\\_DM\\_00263\]](#page-58-6) [\[SWS\\_DM\\_00264\]](#page-59-6) [\[SWS\\_DM\\_00265\]](#page-59-7) [\[SWS\\_DM\\_00266\]](#page-59-8) [\[SWS\\_DM\\_00267\]](#page-59-9)

[\[SWS\\_DM\\_00104\]](#page-25-2) [\[SWS\\_DM\\_00126\]](#page-37-8) [\[SWS\\_DM\\_00127\]](#page-24-2) [\[SWS\\_DM\\_00128\]](#page-35-2) [\[SWS\\_DM\\_00129\]](#page-25-3) [\[SWS\\_DM\\_00130\]](#page-25-4) [\[SWS\\_DM\\_00131\]](#page-35-3) [\[SWS\\_DM\\_00134\]](#page-36-3) [\[SWS\\_DM\\_00136\]](#page-36-4) [\[SWS\\_DM\\_00137\]](#page-36-5) [\[SWS\\_DM\\_00138\]](#page-36-6) [\[SWS\\_DM\\_00139\]](#page-36-7) [\[SWS\\_DM\\_00140\]](#page-33-1) [\[SWS\\_DM\\_00141\]](#page-36-8) [\[SWS\\_DM\\_00142\]](#page-36-9) [\[SWS\\_DM\\_00143\]](#page-36-10) [\[SWS\\_DM\\_00170\]](#page-31-5) [\[SWS\\_DM\\_00171\]](#page-31-6) [\[SWS\\_DM\\_00172\]](#page-31-7) [\[SWS\\_DM\\_00173\]](#page-31-8) [\[SWS\\_DM\\_00174\]](#page-32-2) [\[SWS\\_DM\\_00175\]](#page-32-3) [\[SWS\\_DM\\_00176\]](#page-32-4) [\[SWS\\_DM\\_00177\]](#page-32-5) [\[SWS\\_DM\\_00178\]](#page-31-9) [\[SWS\\_DM\\_00179\]](#page-32-6) [\[SWS\\_DM\\_00186\]](#page-34-2) [\[SWS\\_DM\\_00187\]](#page-34-3) [\[SWS\\_DM\\_00188\]](#page-34-4) [\[SWS\\_DM\\_00189\]](#page-34-5) [\[SWS\\_DM\\_00190\]](#page-34-6) [\[SWS\\_DM\\_00191\]](#page-34-7) [\[SWS\\_DM\\_00198\]](#page-34-8) [\[SWS\\_DM\\_00199\]](#page-34-9) [\[SWS\\_DM\\_00201\]](#page-35-4) [\[SWS\\_DM\\_00202\]](#page-35-5) [\[SWS\\_DM\\_00203\]](#page-35-6) [\[SWS\\_DM\\_00204\]](#page-35-7) [\[SWS\\_DM\\_00210\]](#page-35-8) [\[SWS\\_DM\\_00211\]](#page-35-9) [\[SWS\\_DM\\_00212\]](#page-35-10) [\[SWS\\_DM\\_00234\]](#page-26-2) [\[SWS\\_DM\\_00235\]](#page-26-3) [\[SWS\\_DM\\_00236\]](#page-32-7) [\[SWS\\_DM\\_00249\]](#page-32-8) [\[SWS\\_DM\\_00269\]](#page-26-4)

[\[SWS\\_DM\\_00274\]](#page-15-6)

[\[SWS\\_DM\\_00208\]](#page-29-5)

[\[SWS\\_DM\\_00193\]](#page-29-3) [\[SWS\\_DM\\_00195\]](#page-29-4)

[\[SWS\\_DM\\_00104\]](#page-25-2) [\[SWS\\_DM\\_00226\]](#page-26-5) [\[SWS\\_DM\\_00227\]](#page-26-6) [\[SWS\\_DM\\_00228\]](#page-26-7) [\[SWS\\_DM\\_00248\]](#page-26-8) [\[SWS\\_DM\\_00250\]](#page-33-2)

[\[SWS\\_DM\\_00105\]](#page-23-2) [\[SWS\\_DM\\_00106\]](#page-23-3) [\[SWS\\_DM\\_00107\]](#page-24-3) [\[SWS\\_DM\\_00108\]](#page-24-4)

[\[SWS\\_DM\\_00098\]](#page-22-2) [\[SWS\\_DM\\_00099\]](#page-22-3) [\[SWS\\_DM\\_00100\]](#page-22-4) [\[SWS\\_DM\\_00101\]](#page-23-4) [\[SWS\\_DM\\_00102\]](#page-23-5) [\[SWS\\_DM\\_00103\]](#page-23-6) [\[SWS\\_DM\\_00111\]](#page-24-5) [\[SWS\\_DM\\_00112\]](#page-24-6) [\[SWS\\_DM\\_00251\]](#page-33-3) [\[SWS\\_DM\\_00252\]](#page-34-10)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00224\]](#page-48-7)

[\[SWS\\_DM\\_00153\]](#page-55-5)

[\[SWS\\_DM\\_00156\]](#page-55-8)

[\[SWS\\_DM\\_00011\]](#page-15-3)

[\[SWS\\_DM\\_00011\]](#page-15-3)

[\[SWS\\_DM\\_00150\]](#page-54-6)

**Requirement Description Satisfied by**

<middleware/RTE>

shall provide the current status of each warning indicator via

shall support SnapshotRecords

shall support ExtendedData

shall support pseudo parallel client interaction according to

shall support fully parallel client

The [DM](#page-6-2) implements the two main building blocks of diagnostics: event memory management and diagnostic service handling. Technically both are distinct things handled

The diagnostic service management response handling basically resembles the functionality of the Dcm BSW module of the AUTOSAR Classic platform. I.e. it is responsible for processing/dispatching of diagnostic services according to ISO 14229-1[\[1\]](#page-7-2).

• Correlating the diagnostic request to an existing UDS session (if already exists)

• Checking whether the diagnostic request is allowed within current session and

• If diagnostic request is NOT allowed, generate negative UDS response and send

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

— AUTOSAR CONFIDENTIAL —

• Receiving UDS diagnostic request messages from the network layer

• Extracting transport layer independent UDS information from it.

shall support the persistent storage of DTC status and environmental data

<span id="page-13-5"></span>**[SRS\_Diag\_04204]** The Diagnostic Management

<span id="page-13-7"></span>**[SRS\_Diag\_04205]** The Diagnostic Management

<span id="page-13-8"></span>**[SRS\_Diag\_04206]** The Diagnostic Management

<span id="page-13-3"></span>**[SRS\_Diag\_04209]** The Diagnostic Management

ISO

<span id="page-13-4"></span>**[SRS\_Diag\_04210]** The Diagnostic Management

<span id="page-13-6"></span>**[SRS\_Diag\_04211]** The Diagnostic Management

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 Diagnostic service management**

in independent chapters.

security settings

it to the network layer

<span id="page-13-2"></span>**7.1.1 Overview**

That means:

14 of 121

interaction

Records

AUTOSAR AP Release 17-03

[\[SWS\\_DM\\_00221\]](#page-48-5) [\[SWS\\_DM\\_00222\]](#page-48-6)

[\[SWS\\_DM\\_00151\]](#page-55-3) [\[SWS\\_DM\\_00152\]](#page-55-4)

[\[SWS\\_DM\\_00154\]](#page-55-6) [\[SWS\\_DM\\_00155\]](#page-55-7)

[\[SWS\\_DM\\_00148\]](#page-54-4) [\[SWS\\_DM\\_00149\]](#page-54-5)

• If diagnostic request is allowed, depending on [DM](#page-6-2)'s configuration and request

**–** either process the service internally within diagnostic service handling func-

**–** or process the service internally within event memory management function

**–** or hand it over for processing to an (external to DM) Adaptive Application

The figure below depicts those processing steps and functional blocks of [DM](#page-6-2)'s diagnos-

DoIP UDS Transport Protocol

DoIP

**Figure 7.1: Architecture Diagnostic Service Handling**

Currently the Adaptive Platform only supports Ethernet-based network technologies, which mandates support of DoIP[\[4\]](#page-8-3). It is very likely, that upcoming releases of the [DM](#page-6-2) will also support CAN, CAN-FD, FR, ... networks. This is rather an architectural hint, to prepare enhancements of the [DM](#page-6-2). For future releases the [DM](#page-6-2) will support various /

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Diagnostic Session Handling/Security Checks

Request Dispatching

Internal Processing

type,

tion block of [DM](#page-6-2)

block of [DM](#page-6-2)

tic service management part.

Ethernet

<span id="page-14-0"></span>**7.1.2 UDS Transport Layer**

15 of 121

different UDS Transport Layers beside DoIP.

**Diagnostic Service Handling**

AUTOSAR AP Release 17-03

Diagnostic Application Diagnostic Application Diagnostic Application

<span id="page-15-5"></span>**[SWS\_DM\_00005] DoIP Support** d [DM](#page-6-2) shall implement/provide an UDS Transport Layer implementation on Ethernet compliant with ISO-13400[\[4\]](#page-8-3), also called DoIP. c

**[SWS\_DM\_00205] Providing the [VIN](#page-6-6) in DoIP protocol messages** d If the [DM](#page-6-2) needs to know [VIN](#page-6-6) for to react or answer on any DoIP message. To obtain the [VIN](#page-6-6), the [DM](#page-6-2) shall use the method Read of the service interface DataService with [Diagnostic-](#page-94-0)

Due to [\[SWS\\_DM\\_CONSTR\\_00207\]](#page-61-5) there is always one unique [DID](#page-6-7) defined to query the [VIN](#page-6-6) and due to [\[SWS\\_DM\\_CONSTR\\_00206\]](#page-61-6) there is a defined format for the [VIN](#page-6-6) allowing the [DM](#page-6-2) to identify and interpret the [VIN](#page-6-6) data service in a matter to be compliant

There are generally various approaches for a server (which the [DM](#page-6-2) implements) how to handle parallel/concurrent client requests. The ISO 14229-1[\[1\]](#page-7-2) does not prescribe a certain approach, because different variants of parallelism also require different amount of resources available within an ECU. Since the ISO 14229-1 also needs to support ECUs which are low on resources, it allows for greater flexibility in terms of

**[SWS\_DM\_00011] Selectability of parallelism concept** d [DM](#page-6-2) shall allow, that it can be configured, whether [DM](#page-6-2) supports fully parallel client concept [\(7.1.3.5\)](#page-19-0) or pseudo parallel client concept [\(7.1.3.4\)](#page-18-0). c*[\(SRS\\_Diag\\_04166,](#page-10-2)*

**[SWS\_DM\_00016] Configurable number of supported parallel Diagnostic Clients** d [DM](#page-6-2) shall provide a configuration parameter, how many parallel Diagnostic Clients it shall support. This parameter is valid for both parallelism concepts. c

The parallelism in this context is based on the notion of a [Diagnostic Protocol](#page-6-4), which is a term introduced with ISO 14229-1[\[1\]](#page-7-2). A diagnostic protocol depicts a con-

**[SWS\_DM\_00274] Definition of an active diagnostic protocol** d The DM shall con-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• if a diagnostic request of a distinct Diagnostic Client is executed within **default session**, the [diagnostic protocol](#page-6-4) is active from start of the diagnostic re-

<span id="page-15-6"></span>versation between a distinct diagnostic client and the diagnostic server.

sider a [diagnostic protocol](#page-6-4) as active in the following cases:

[DataIdentifier](#page-94-0).[representsVin](#page-94-1) set to true. c*()*

<span id="page-15-1"></span>**7.1.3 Parallel Client Handling Variants**

<span id="page-15-4"></span>*[SRS\\_Diag\\_04209,](#page-13-3) [SRS\\_Diag\\_04210\)](#page-13-4)*

<span id="page-15-2"></span>**7.1.3.1 Definition of a Diagnostic Protocol**

<span id="page-15-0"></span>**7.1.2.1 DoIP**

*[\(SRS\\_Diag\\_04168\)](#page-10-1)*

with ISO-13400[\[4\]](#page-8-3).

<span id="page-15-3"></span>supported parallelism.

*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

16 of 121

quest (reception at DM) until [DM](#page-6-2) has sent out the final positive or negative re-

• if a Diagnostic Client has entered a **non-default session**, the [diagnostic](#page-6-4) [protocol](#page-6-4) is active from start of the non-default session until this non-default session has ended. I.e. in non-default session a [Diagnostic Protocol](#page-6-4) is

<span id="page-16-2"></span>**[SWS\_DM\_00046] Each [Diagnostic Protocol](#page-6-4) has own session resources** d DM shall provide each [Active Protocol](#page-6-8) with its own and independently managed diagnostic session, which can be any valid UDS session type. c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-16-3"></span>**[SWS\_DM\_00047] Each [Diagnostic Protocol](#page-6-4) has own security-level resources** d DM shall provide each [Active Protocol](#page-6-8) with its own- and independently-

For the [DM](#page-6-2) to identify to which [Diagnostic Protocol](#page-6-4) a diagnostic request belongs, it has to exactly identify and distinguish between requests of different clients. A diagnostic client has basically two address parts which together serve for its unique

• The UDS source address (SA) in the clients/testers request which represent a

• The technology/transport layer specific/dependent network endpoint source address, from which the request from the client originates. In Ethernet-based networks this typically is an IP-address/port number pair, while in CAN networks it is the CAN identifier of the CAN-TP message used by the client. In UDS on CAN (ISO ISO-15765-2[\[5\]](#page-8-4)) contrary to DoIP, the SA is not explicitly transmitted, but directly deduced from the CAN identifier of the CAN-TP message. That means on CAN we do not have two separate address parts, only the network endpoint

The side effect of this is that from the viewpoint of [DM](#page-6-2), which supports parallel Diagnostic Clients, it is a perfectly valid scenario that two Diagnostic Clients with the same UDS [SA](#page-6-9) can be active in parallel if they originate from different/distinguishable network

**[SWS\_DM\_00012] DoIP configurable source address identification** d The DoIP

• Variant A: Only the source IP-address is used to identify the Diagnostic Client.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• Variant B: Source IP-address and port number are together used to identify the

transport layer implementation shall support two configuration variants:

active also across several diagnostic requests/responses.

sponse.

c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

identification:

<span id="page-16-1"></span>endpoints.

17 of 121

Diagnostic Client.

managed security-level. c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

technology/transport layer independent part.

source address part is used for identification.

<span id="page-16-0"></span>**7.1.3.2 Identifying a Diagnostic Client**

Note: Variant A is useful for a setup with exactly one tester software instance on the network node, which uses an arbitrary local port number on connect to the [DM](#page-6-2). In case this tester software sends a first request to the [DM](#page-6-2) and then disconnects and reconnects to send the second request. During reconnect the tester software uses a different local port. In this case it is explicitly NOT intended that the port number is used to identify the Diagnostic Client, otherwise from the viewpoint of [DM](#page-6-2) the 1st and the 2nd request

Opposite to this, variant B is useful for a setup where different logical tester software instances are located at the same network node, just differentiated by different local port numbers. In this setup it is necessary to use also the port number to identify the

<span id="page-17-0"></span>**7.1.3.3 Refusing incoming Diagnostic request and Cancellation of Active Pro-**

In the upcoming sections there are repeated requirements for the DM to refuse an incoming request or to cancel an [Active Protocol](#page-6-8). How DM shall accomplish this

**[SWS\_DM\_00049] Refusal of Diagnostic Request** d Depending on a global configu-

In both cases, the diagnostic will not be further processed. c*[\(SRS\\_Diag\\_04167,](#page-10-3)*

**[SWS\_DM\_00053] Cancellation of Active Protocol** d If DM decides to cancel an

ing for this service shall be canceled according to [\[SWS\\_DM\\_00042\]](#page-18-2).

transmission has not yet been started: Skip sending of any response.

• in case a diagnostic request is currently processed on this protocol by a service processor external to DM: notify this external service processor, that the process-

• in case a diagnostic request is currently processed on this protocol internally

• in case a diagnostic request is currently processed on this protocol and response

• in case a diagnostic request is currently processed on this protocol and diagnostic response transmission has already been started: Gracefully abort transmission to the network layer. (What gracefully means depends on the UDS transport

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• either by sending back a negative response with NRC 0x21 (busyRepeatRe-

ration switch, the DM shall realize the refusal of a diagnostic request

[Active Protocol](#page-6-8) according to [\[SWS\\_DM\\_00051\]](#page-20-2), it shall:

within DM: Abort started activity as far as possible.

would be assigned to different Diagnostic Client instances.

c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

Diagnostic Client.

quest)

<span id="page-17-2"></span>*[SRS\\_Diag\\_04166\)](#page-10-2)*

18 of 121

**tocol**

<span id="page-17-1"></span>is generally described here:

• or by sending no response at all

protocol in use for the canceled protocol. In DoIP, which uses TCP it typically

• in case the protocol is in non-default session state: reset protocol to defaultsession state thereby notifying any registered session change notification re-

The DM shall remove a canceled diagnostic procotol from the field CurrentActiveProtocols of the service interface DiagnosticStatus. c*[\(SRS\\_Diag\\_04167,](#page-10-3)*

<span id="page-18-2"></span>**[SWS\_DM\_00042] Cancelling external service processors** d External service processors, which are connected via service interfaces, which are described in [8.2.1.2](#page-74-1) shall be canceled by call to Cancel() if the corresponding service interface provides this method. [DM](#page-6-2) shall not wait for the return of the method (i.e. not wait for result of the ara::com::Future becoming available) as the Cancel() is only an asynchronous

The characteristic of this parallelism concept is, that there is only a real parallelism as long as no Diagnostic Client switches to a non-default session. At the point in time one Diagnostic Client has switched to a non-default session, requests of other diagnostic clients (other [Diagnostic Protocol](#page-6-4)s) get rejected with the exception if the new request maps to a protocol, which has a higher priority than the current [Active Protocol](#page-6-8). This characteristic of the 'pseudo parallel concept' means, that the diagnostic session state is not an individual state per diagnostic client (protocol), but it becomes a **global state for the entire DM** (and therefore typically the whole

**[SWS\_DM\_00041] Behavior according to ISO Multiple client handling flow** d In 'pseudo parallel concept' the [DM](#page-6-2) shall follow the request handling flow of Figure J.2 in

<span id="page-18-3"></span>**[SWS\_DM\_00043] Request refusal in case of no resources** d In 'pseudo parallel concept', if no [Diagnostic Protocol](#page-6-4) is available, because the maximal configured number of parallel [Active Protocol](#page-6-8)s is already reached and no cancellation according to [\[SWS\\_DM\\_00051\]](#page-20-2) applies, the DM shall refuse newly incoming request

**[SWS\_DM\_00044] Request refusal in case of non-default session active** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-6-8), which has switched to a non-default session (and the entire DM is therefore in non-default session), the DM shall refuse newly incoming request from different client according to [\[SWS\\_DM\\_00049\]](#page-17-1) except the new request belongs to a protocol with higher priority

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

means a TCP-ABORT/TCP-CLOSE)

notification. c*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-18-0"></span>**7.1.3.4 Pseudo Parallel Concept**

ISO 14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-18-4"></span>according to [\[SWS\\_DM\\_00049\]](#page-17-1). c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-18-5"></span>than the currently [Active Protocol](#page-6-8). c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

ceivers.

*[SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-18-1"></span>ECU).

19 of 121

**[SWS\_DM\_00258] Cancellation of [Active Protocol](#page-6-8) in non-default session** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-6-8), which has switched to a non-default session and the new request belongs to a protocol with higher priority than the currently [Active Protocol](#page-6-8), the DM shall cancel the currently [Ac](#page-6-8)[tive Protocol](#page-6-8) according to [\[SWS\\_DM\\_00053\]](#page-17-2) and process the new request. c

<span id="page-19-3"></span>**[SWS\_DM\_00259] Completion of already [Active Protocol](#page-6-8)s in default session** d In 'pseudo parallel concept', if there is currently an [Active Protocol](#page-6-8) in default session and another [Active Protocol](#page-6-8) switches to non-default session concurrently, the [Active Protocol](#page-6-8) in default session shall be regularly completed. c

Note: This means, that in this case also in 'pseudo parallel concept' there is a short timeframe until all [Active Protocol](#page-6-8)s in default session are completed, where the [DM](#page-6-2) at the same time has [Active Protocol](#page-6-8)s in default and non-default session.

<span id="page-19-1"></span>**[SWS\_DM\_00045] Ignore ISO same resource access check** d In 'pseudo parallel concept' the request handling flow of Figure J.2 in ISO 14229-1[\[1\]](#page-7-2) requires a final check, whether the request to be executed will access the same resource as an already

The DM can not identify, whether there is effectively a resource conflict, when two requests get processed in parallel, because there is no deduction from UDS request identification (SID, subfunction, options) to accessed machine resources! It is the job of the service implementation to care for resource management via locking mechanisms. If the service implementation detects an unresolvable resource conflict, it is able to

The characteristic of this parallelism concept is, that it more reflects the classical clientserver architectures from the business IT, where a great extent of parallelism is provided by the server and where each client has its own conversational context with the server, totally shielded from other clients. The session context is also well known from web based technology, where it is naturally/common sense, that it is a separate state/ context individually for each client. This Fully Parallel Concept obviously requires more resources from the ECU (DM) acting as the server compared to the Pseudo Parallel Concept [7.1.3.4.](#page-18-0) This is an important reason, that the ISO did not require it from UDS ISO 14229-1[\[1\]](#page-7-2) compliant ECUs as default implementation for handling of parallel clients. Previous ECUs (i.e. based on the CP) were not always capable of providing this. AP based ECUs are not resource-restricted in the same way, so the implementa-

A [DM](#page-6-2) configured for Fully Parallel Concept, allows, that it has at the same time N conversations ([Active Protocol](#page-6-8)s) with N different diagnostic clients, where each is in

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[Active Protocol](#page-6-8). This check shall be ignored by DM. c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

report a NRC 0x21 on its own.

<span id="page-19-0"></span>**7.1.3.5 Fully Parallel Concept**

tion of Fully Parallel Concept is usually possible.

<span id="page-19-2"></span>a — maybe different — non-default session.

20 of 121

**[SWS\_DM\_00048] Request refusal in case of no resources** d In 'fully parallel concept', if no [Diagnostic Protocol](#page-6-4) is available, because maximum configured number of parallel [Active Protocol](#page-6-8)s is already reached and no cancellation according to [\[SWS\\_DM\\_00051\]](#page-20-2) applies, the DM shall refuse the request according to

This requirement is basically identical to [\[SWS\\_DM\\_00043\]](#page-18-3), but is intentionally re-

Both 'Parallel Client Handling Variants' depicted in [7.1.3.4](#page-18-0) and [7.1.3.5](#page-19-0) shall support the concept, that [Diagnostic Protocol](#page-6-4)s can be assigned a priority. If a new diagnostic request is received by the DM and DM discovers, that he has to assign a new protocol, but the number of allowed parallel [Active Protocol](#page-6-8)s (see [\[SWS\\_DM\\_00016\]](#page-15-4)) has already been reached, prioritization could take place. That means: If the priority of the new incoming request is higher than any of the existing [Active Protocol](#page-6-8)s, the [Active Protocol](#page-6-8) with the lowest priority will be cancelled and the new request

<span id="page-20-2"></span>**[SWS\_DM\_00051] Cancellation of [Active Protocol](#page-6-8) with lower priority** d If DM detects, that he had to allocate a new protocol for an incoming request, but the configured maximum value of parallel [Active Protocol](#page-6-8)s has already been reached, DM shall cancel the [Active Protocol](#page-6-8) with the lowest priority among the [Active](#page-6-8) [Protocol](#page-6-8)s in case its priority is lower than the newly to-be-created protocol. c

<span id="page-20-3"></span>**[SWS\_DM\_00052] Selection between multiple cancellation candidates** d If multiple [Active Protocol](#page-6-8)s with the same priority exist according to [\[SWS\\_DM\\_00051\]](#page-20-2), DM shall prefer to cancel (see [\[SWS\\_DM\\_00053\]](#page-17-2)) an [Active Protocol](#page-6-8), which is in default session over one in non-default session. c*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

Rationale: This requirement is only applicable in case of the Fully Parallel Concept. The idea behind this requirement is, that it is typically more costly to recover a diagnostic client conversation, which fell out from a non-default session, than to cancel an [Active Protocol](#page-6-8) in default session, which comprises only one diagnostic request

<span id="page-20-4"></span>**[SWS\_DM\_00180] Provide Protocol Priority Configurability** d DM shall assign the protocol a priority as defined in [DiagnosticProtocol](#page-103-0).[priority](#page-103-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00049\]](#page-17-1). c*[\(SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-20-0"></span>**7.1.3.6 Protocol Prioritization and Cancellation**

peated for the Fully Parallel Concept.

*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-20-1"></span>**7.1.3.7 Configurability of Protocol Priorities**

<span id="page-20-5"></span>*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

processed.

anyway.

21 of 121

**[SWS\_DM\_00182] Identification of a protocol for Priority Assignment** d The identification of a diagnostic protocol to which a priority shall be assigned, shall be done

• Network Endpoint Source Address of the client (format depends on Proto-

<span id="page-21-1"></span>**[SWS\_DM\_00183] Wildcards per attribute** d Each of the attributes in [\[SWS\\_DM\\_00182\]](#page-20-5) can be assigned a wildcard in the priority assignment. A wildcard means, it matches any value of the attribute (see [\[SWS\\_DM\\_00182\]](#page-20-5)). c

<span id="page-21-2"></span>**[SWS\_DM\_00184] Protocol Match Search** d The protocol priority assignments shall be organized in an ordered list, which DM shall search for a protocol match in ascending order. A Diagnostic Protocol to be started in the context of an incoming diagnostic request by DM shall be assigned the priority attribute of the first row, that matches regarding the attributes in [\[SWS\\_DM\\_00182\]](#page-20-5). c*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

<span id="page-21-3"></span>**[SWS\_DM\_00185] No Match** d If no entry in the list matches the Diagnostic Protocol to be started in the context of an incoming diagnostic request, the priority shall be set

**[SWS\_DM\_00096] Validation Steps and Order** d DM shall execute the request validation, negative response code determination and processing according to ISO 14229-

ISO 14229-1[\[1\]](#page-7-2) describes a common processing for all requests in "Figure 5 – General server response behaviour". There are further optional [SID](#page-6-10) specific processing sequences. This document describes the [DM](#page-6-2) behavior for certain types of checks:

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**Protocol Type Network Source Endpoint**

to the lowest priority (255). c*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

0x00F0 \* UDS\_ON\_IP 192.16.200.1:\* 3 \* \* UDS\_ON\_IP 192.16.200.1:\* 4 \* \* OBD\_ON\_CAN \* 0 0x00F0 \* UDS\_ON\_CAN \* 1 \* \* UDS\_ON\_CAN \* 2

based on the following attributes:

colType)

**UDS Source Address (SA)**

1[\[1\]](#page-7-2). c*()*

22 of 121

• UDS Source Address (SA) of the client.

c*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

*[\(SRS\\_Diag\\_04167,](#page-10-3) [SRS\\_Diag\\_04166\)](#page-10-2)*

Example of a protocol priority list with wildcards:

**UDS Target Address Type**

<span id="page-21-0"></span>**7.1.4 Request Validation/Verification**

• UDS Target Address Type (TA\_Type, functional/physical)

• Protocol Type according to ProtocolType (see [8.1.1.7\)](#page-67-1)

AUTOSAR AP Release 17-03

**Priority**

• **Server is busy?** Decision according to the chosen parallel client handling con-

• **manufacturer specific failure detected?** Decision by applying manufacturer

• **supplier-specific failure detected?** Decision by applying supplier-specific

**[SWS\_DM\_00097] Abort on failed verification step** d Whenever one of the verification steps fails, further processing of the request shall be aborted and a negative

The negative response code to be used will be defined in each step described in the

<span id="page-22-2"></span>**[SWS\_DM\_00098] UDS message checks** d DM shall check, whether the diagnostic request is syntactically correct. I.e. whether it conforms to ISO 14229-1 message format specification. If it does not conform, the Verification shall be considered as failed and the negative response code shall be 0x13 (incorrectMessageLengthOrInvalidFor-

<span id="page-22-3"></span>**[SWS\_DM\_00099] Supported Service SID level checks** d DM shall check, whether there is a configured internal or external service processor for the incoming diagnostic request. If there is no service processor on [SID](#page-6-10) level, the Verification shall be considered as failed and the negative response code shall be 0x11 (serviceNotSupported) c

**[SWS\_DM\_00100] Supported Service subfunction level checks** d DM shall check, whether there is a configured internal or external service processor for the incoming diagnostic request. If there exists a service processor on [SID](#page-6-10) level, but not for the subfunction of the request, the Verification shall be considered as failed and the negative

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

response code shall be 0x12 (subFunctionNotSupported) c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

• **SID supported in active session?** Decision according to [7.1.4.3](#page-23-0)

• **SID security check o.k.?** Decision according to [7.1.4.3](#page-23-0)

cept (see [7.1.3\)](#page-15-1)

specific checks according to [7.1.4.4](#page-23-1)

checks according to [7.1.4.4](#page-23-1)

<span id="page-22-0"></span>**7.1.4.1 UDS request format checks**

<span id="page-22-1"></span>**7.1.4.2 Supported service checks**

response shall be sent back. c*()*

following sections.

mat) c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

<span id="page-22-4"></span>*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

23 of 121

• **SID supported?** Decision according to [7.1.4.2](#page-22-1)

<span id="page-23-4"></span>**[SWS\_DM\_00101] Session Access SID level Permission** d DM shall check, whether the service processor ([DiagnosticServiceInstance](#page-108-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPermission](#page-88-0).[diagnosticSession](#page-88-1). If [DiagnosticServiceInstance](#page-108-0) has no access permissions in the current Diagnostic

• or all other sub-functions also have no access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be

<span id="page-23-5"></span>**[SWS\_DM\_00102] Session Access subfunction level Permission** d DM shall check, whether the service processor ([DiagnosticServiceInstance](#page-108-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPermission](#page-88-0).[diagnosticSes](#page-88-1)[sion](#page-88-1). If [DiagnosticServiceInstance](#page-108-0) has no access permissions in the current

• and at least one other sub-functions has access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be

**[SWS\_DM\_00103] Security Access level Permission** d DM shall check, whether the service processor ([DiagnosticServiceInstance](#page-108-0)), which is assigned to handle the service has the permission to process the service in the current Security-Level according to its [DiagnosticAccessPermission](#page-88-0).[securityLevel](#page-89-0). If [DiagnosticSer](#page-108-0)[viceInstance](#page-108-0) has no access permissions in the current Security-Level, the Verification shall be considered as failed and the negative response code shall be 0x33

<span id="page-23-2"></span>**[SWS\_DM\_00105] Configurable Manufacturer Permission Check Services** d DM shall support a configurable ordered list of instances providing the service interface ServiceValidation (see [8.2.1.2.3\)](#page-79-0), which are called to check whether the current

**[SWS\_DM\_00106] Signature of Manufacturer Permission Check Method** d DM shall call the method Validate on service instances in ascending order of the con-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-23-6"></span>0x7E (subFunctionNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

<span id="page-23-0"></span>**7.1.4.3 Session and Security Checks**

• either the [SID](#page-6-10) of the service has no subfunction

• the [SID](#page-6-10) of the service has subfunctions

(securityAccessDenied). c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

<span id="page-23-1"></span>**7.1.4.4 Manufacturer and Supplier Permission Checks**

<span id="page-23-3"></span>service is accepted from manufacturer viewpoint. c*[\(SRS\\_Diag\\_04199\)](#page-12-2)*

0x7F (serviceNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

Session and:

nostic Session,

Diagnostic Session and:

nostic Session,

24 of 121

figured manufacturer permission check service list. In case a call returned a value FALSE in the OUT-parameter accept, the Verification shall be considered as failed and the negative response code shall be equal to the OUT-parameter negResponseCode. Any further calls of service instances of the configured list shall be aborted in

<span id="page-24-3"></span>**[SWS\_DM\_00107] Configurable Supplier Permission Check Services** d DM shall support a configurable ordered list of instances providing the service interface ServiceValidation (see [8.2.1.2.3\)](#page-79-0), which are called to check whether the current ser-

**[SWS\_DM\_00108] Signature of Supplier Permission Check Method** d DM shall call the method Validate on service instances in ascending order of the supplier permission check service configured list. In case a call returned a value FALSE in the OUT-parameter accept, the Verification shall be considered as failed and the negative response code shall be equal to the OUT-parameter negResponseCode. Any further calls of service instances of the configured list shall be aborted in this case. c

In some cases, diagnostic functionality shall only be executed if the vehicle is in a certain state. An example is the condition is that the vehicle is stopped (vehicle speed

<span id="page-24-5"></span>**[SWS\_DM\_00111] Configurable environment condition checks** d The DM shall perform an condition check when the ISO 14229-1[\[1\]](#page-7-2) mentions a service specific "Condition check" in the defined NRC handling for a given diagnostic service. The DM shall send the NRC 0x22 (ConditionsNotCorrect) if the condition is not fulfilled. c

**[SWS\_DM\_00112] Condition check definition** d The DM shall execute a condition check according to [\[SWS\\_DM\\_00111\]](#page-24-5) by the presence of a [DiagnosticEnviron](#page-97-0)[mentalCondition](#page-97-0) referenced in the role [environmentalCondition](#page-88-2) by the pro-

**[SWS\_DM\_00127] Availability of diagnostic service processors** d The DM shall provide a service processor on SID level for all services by existence of a [Di](#page-107-0)[agnosticServiceClass](#page-107-0) referenced by a [DiagnosticServiceInstance](#page-108-0).[ser-](#page-108-1)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

cessed [DiagnosticServiceInstance](#page-108-0). c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

<span id="page-24-2"></span>This chapter describes the UDS service processing behavior of the DM.

<span id="page-24-4"></span>vice is accepted from supplier viewpoint. c*[\(SRS\\_Diag\\_04199\)](#page-12-2)*

this case. c*[\(SRS\\_Diag\\_04199\)](#page-12-2)*

*[\(SRS\\_Diag\\_04199\)](#page-12-2)*

<span id="page-24-6"></span>*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

<span id="page-24-1"></span>**7.1.5 UDS service processing**

[viceClass](#page-108-1). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

== 0).

25 of 121

<span id="page-24-0"></span>**7.1.4.5 Condition checks**

<span id="page-25-2"></span>**[SWS\_DM\_00104] Supported UDS Services** d DM shall support the following listed

Note: Support Type Internally means, that the service with the given SID can be completely processed internally within DM module without relying on external functionality - typically in form of an [AA](#page-6-11). Support Type Callout means, that the DM needs to do a callout to functionality external to DM, to be able to process the service with the given SID. The mixed support Type Internally & Callout means, that for the service with the given SID partially callouts have to be done, but it partially could be

This chapter contains rules for service processors, share among multiple services.

<span id="page-25-3"></span>dresses and data length information are mapped to a uint64 datatype.

Memory related UDS services (such as 0x34 RequestDownload) use the request parameter addressAndLengthFormatIdentifier to identify the number of bytes transmitted on the bus for memory address and size. Regardless of the wire representation of address and length information, within the DM and external service processors all ad-

**[SWS\_DM\_00129] Supported addressAndLengthFormatIdentifier** d The [DM](#page-6-2) shall support for each nibble of the addressAndLengthFormatIdentifier a value between 1

<span id="page-25-4"></span>**[SWS\_DM\_00130] Not supported addressAndLengthFormatIdentifier** d The [DM](#page-6-2) shall send the negative response 0x31 (requestOutOfRange), if an addressAndLength-FormatIdentifier with a value outside the range between 1 and 8 is received. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

UDS services: c*[\(SRS\\_Diag\\_04196,](#page-12-0) [SRS\\_Diag\\_04180,](#page-11-0) [SRS\\_Diag\\_04198\)](#page-12-3)*

0x22 ReadDataByIdentifier Internally & Externally 0x27 SecurityAccess Internally & Externally

**SID Service Support Type** 0x10 DiagnosticSessionControl Internally 0x11 ECUReset Externally 0x14 ClearDiagnosticInformation Internally 0x19 ReadDTCInformation Internally

0x28 CommunicationControl Externally 0x2E WriteDataByIdentifier Externally 0x31 RoutineControl Externally 0x34 RequestDownload Externally 0x35 RequestUpload Externally 0x36 TransferData Externally 0x37 RequestTransferExit Externally 0x3E TesterPresent Internally 0x85 ControlDTCSetting Internally

<span id="page-25-0"></span>**7.1.5.1 Supported UDS Services**

also handled internally.

and 8. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

26 of 121

<span id="page-25-1"></span>**7.1.5.2 Common service processing items**

<span id="page-26-0"></span>**7.1.5.3 Service 0x10 – DiagnosticSessionControl**

<span id="page-26-5"></span>sions in the server.

<span id="page-26-7"></span>see Chapter [7.1.3.](#page-15-1)

*[\(SRS\\_Diag\\_04198\)](#page-12-3)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

27 of 121

<span id="page-26-1"></span>**7.1.5.4 Service 0x11 – ECUReset**

mit its response before the actual reset. c*()*

<span id="page-26-4"></span>press its response before resetting. c*()*

1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04198\)](#page-12-3)*

ported). c*[\(SRS\\_Diag\\_04198\)](#page-12-3)*

The UDS service DiagnosticSessionControl is used to enable different diagnostic ses-

**[SWS\_DM\_00226] Support of UDS service DiagnosticSessionControl** d The [DM](#page-6-2) shall provide the UDS service 0x10 DiagnosticSessionControl according to ISO 14229-

<span id="page-26-6"></span>**[SWS\_DM\_00227] Check for supported sessions** d If the Subfunction addressed by the DiagnosticSessionControl according to [\[SWS\\_DM\\_00226\]](#page-26-5) is not supported by the configuration, i.e., there is no [DiagnosticSession](#page-109-0) configured with [id](#page-109-1) matching the requested Subfunction value, the [DM](#page-6-2) shall return a NRC 0x12 (SubfunctionNotSup-

In the context of parallel clients, a DiagnosticSessionControl may lead to negative responses even for supported Subfunctions with positive permission checks, for details

**[SWS\_DM\_00228] Switch to requested Diagnostic Session** d On positive evaluation of a DiagnosticSessionControl request, the [DM](#page-6-2) shall switch the internal representation of Diagnostic Sessions to the [DiagnosticSession](#page-109-0) with [id](#page-109-1) matching the requested Subfunction value, and shall set new timing parameters according to the associated

<span id="page-26-8"></span>**[SWS\_DM\_00248] Notification about session change** d If [DM](#page-6-2) did successfully change the session for a protocol, it shall update the field CurrentActiveProtocols of provided service DiagnosticStatus (see [8.2.1.1.1.1\)](#page-73-5) accordingly. c

<span id="page-26-2"></span>**[SWS\_DM\_00234] Support of UDS service ECUReset** d The [DM](#page-6-2) shall provide the

<span id="page-26-3"></span>**[SWS\_DM\_00235] ECUReset service processing** d The [DM](#page-6-2) shall call the method Service of the interface GenericUDSService to process an ECU-Reset. c

**[SWS\_DM\_00268] Response processing before the actual reset** d In case the parameter [DiagnosticEcuResetClass](#page-96-0).[respondToReset](#page-96-1) is present and set to [Di](#page-105-0)[agnosticResponseToEcuResetEnum](#page-105-0).[respondBeforeReset](#page-105-1), the [DM](#page-6-2) shall trans-

**[SWS\_DM\_CONSTR\_00275] Response processing after the actual reset** d In case the parameter [DiagnosticEcuResetClass](#page-96-0).[respondToReset](#page-96-1) is present and set to [DiagnosticResponseToEcuResetEnum](#page-105-0).[respondAfterReset](#page-105-2), the [DM](#page-6-2) shall sup-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[UDS](#page-6-3) service 0x11 ECUReset according to ISO 14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

parameters [p2ServerMax](#page-110-0) and [p2StarServerMax](#page-110-1). c*[\(SRS\\_Diag\\_04198\)](#page-12-3)*

**[SWS\_DM\_00269] Checking Supported Subfunction** d The [DM](#page-6-2) shall check, if the requested subfunction value (requestType, see Table [7.1\)](#page-27-4) is configured in the ECU (see [DiagnosticEcuReset](#page-95-0).[customSubFunctionNumber](#page-95-1)). If the requested subfunction value is not configured, a negative response 0x12 (SubfunctionNotSupported)

**Table 7.1: subfunction values for UDS service ECUReset**

<span id="page-27-1"></span>The UDS service ClearDiagnosticInformation is used to clear the ECUs fault memory.

**[SWS\_DM\_00090] Support of UDS service ClearDiagnosticInformation** d The DM shall provide the UDS service 0x14 ClearDiagnosticInformation according to ISO

<span id="page-27-2"></span>**[SWS\_DM\_00091] Evaluation of ClearDiagnosticInformation parameters** d The DM shall determine the [DTC group](#page-7-7) or single [DTC](#page-6-5) to clear from the 'groupOfDTC'

**[SWS\_DM\_00092] Parameter range check for groupOfDTC request parameter** d The DM shall reply with an NRC 0x31 (RequestOutOfRange) if the requested 'groupOfDTC' has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-52-1) or configured DTC by [DiagnosticTroubleCodeUds](#page-112-0).[udsDtc-](#page-113-0)

**[SWS\_DM\_00113] Positive response for UDS service 0x14** d If DM has cleared the

The DTC clearing behavior is described in detail in chapter [7.2.4.5.](#page-56-1) It consists of resetting the DTC status and deleting snapshot records and extended data records.

**[SWS\_DM\_00114] Limitation to one simultaneous DTC clear operation** d If a DTC clear operation is already in progress, the [DM](#page-6-2) shall deny an UDS request 0x14 and

**[SWS\_DM\_00115] Memory error handling while clearing DTCs** d The DM shall return a negative response NRC 0x72 (generalProgrammingFailure) if it encounters a

The definition of a failure of the non-volatile memory is hardware and project specific. In general if the clear DTC operation could not delete the snapshot records, extended

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

requested 'groupOfDTC', the DM shall send a positive response. c*()*

send a negative response 0x22 (conditionsNotCorrect). c*()*

error in the non-volatile memory while clearing the DTCs. c*()*

<span id="page-27-4"></span>shall be returned. (see [7.1.4.2\)](#page-22-1). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

**numeric value requestType** 0x01 hardReset 0x02 keyOffOnReset 0x03 softReset

<span id="page-27-0"></span>**7.1.5.5 Service 0x14 – ClearDiagnosticInformation**

<span id="page-27-3"></span>parameter the UDS request. c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

[Value](#page-113-0). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

28 of 121

0x04 enableRapidPowerShutDown 0x05 disableRapidPowerShutDown

data records and if it could not reset the DTC status byte because the underlying storage system reported and error, a non-volatile memory error can be assumed.

<span id="page-28-6"></span>**[SWS\_DM\_00122] UDS response behavior on not allowed clear operations** d If a DTC clear operation is requested and the DTC clear operation shall clear a DTC with a forbidden clear allowance according to [\[SWS\\_DM\\_00118\]](#page-57-2), the DM shall send a

• it was requested to clear a single DTC and the DTC could not be cleared accord-

• it was requested to clear a DTC group and all the DTCs of the DTC group could

(This doesn't apply when one or more DTC are allowed to be cleared.)

<span id="page-28-0"></span>**[SWS\_DM\_00159] Allow only to clear [GroupOfAllDTCs](#page-7-8)** d If the configuration [DiagnosticCommonProps](#page-90-0).[clearDtcLimitation](#page-90-1) is set to [clearAllDtcs](#page-89-1), the DM shall only allow to clear all DTCs via the [GroupOfAllDTC](#page-7-8) as defined in [\[SWS\\_DM\\_00065\]](#page-52-2). In case a different value is given in groupOfDTC request parameter, the DM shall return a negative response 0x31 (RequestOutOfRange). c

<span id="page-28-1"></span>**[SWS\_DM\_00160] Allow to clear single [DTCs](#page-6-5)** d If the configuration [Diagnostic-](#page-90-0)[CommonProps](#page-90-0).[clearDtcLimitation](#page-90-1) is set to [allSupportedDtcs](#page-89-2), the DM shall allow to clear single DTCs or DTCGroups. [\[SWS\\_DM\\_00092\]](#page-27-3) defines the possible and

<span id="page-28-2"></span>**[SWS\_DM\_00161] Negative response on not supported GroupOfDTC parameter** d If the DM is requested to clear a DTC or groupOfDTC different to GroupOfAllDTCs and the DM shall only clear GroupOfAllDTCs according to [\[SWS\\_DM\\_00148\]](#page-54-4), the DM shall return a negative response 0x31 (RequestOutOfRange). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-28-3"></span>**[SWS\_DM\_00162] Point in time for positive response for ClearDTC** d The DM shall send a positive response for a ClearDiagnosticInformation service after all memory is cleared in the server. This is regardless how the DM memory is organized (splitted,

**[SWS\_DM\_00163] Definition of a failed clear operation with event clear allowed and event combination** d If it is requested to clear a single DTC and multiple [Diag](#page-100-0)[nosticEventToTroubleCodeUdsMapping](#page-100-0) referencing this [DiagnosticEvent-](#page-100-0)[ToTroubleCodeUdsMapping](#page-100-0).[troubleCodeUds](#page-100-1) the DM shall send a negative response 0x22 (conditionsNotCorrect) if one event forbids the clearance of the DTC ac-

**[SWS\_DM\_00164] Definition of a failed clear operation with event clear allowed and clearing a group of DTCs** d If it is requested to clear a group of DTCs, the DM shall send a negative response 0x22 (conditionsNotCorrect) if all DTCs of that group of DTC forbid the clearance according to [\[SWS\\_DM\\_00163\]](#page-28-4) or [\[SWS\\_DM\\_00125\]](#page-57-6). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

negative response 0x22 (conditionsNotCorrect) in the following situations:

not be cleared according to [\[SWS\\_DM\\_00118\]](#page-57-2)

ing to [\[SWS\\_DM\\_00118\]](#page-57-2)

refused values. c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-28-4"></span>volatile, non-volatile). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-28-5"></span>cording to [\[SWS\\_DM\\_00125\]](#page-57-6). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

29 of 121

<span id="page-29-0"></span>**7.1.5.5.1 Clearing user-defined fault memory**

<span id="page-29-3"></span>extension.

<span id="page-29-5"></span>[7.2.4.5.](#page-56-1)

30 of 121

*[\(SRS\\_Diag\\_04197\)](#page-12-4)*

ory. c*[\(SRS\\_Diag\\_04197\)](#page-12-4)*

According to [\[SWS\\_DM\\_00090\]](#page-27-1) the DM implements an ISO 14229-1[\[1\]](#page-7-2) compatible UDS service ClearDiagnosticInformation. This implies a limitation that only the primary fault memory can be cleared using this UDS service. To provide means to clear the user-defined fault memories, the DM prospectively implements an agreed proposal by ISO 14229-1 to allow clearance of used defined fault memories. The proposal can be found in the ISO 14229 document: "02\_ISO\_14229-1\_Comments-Summary\_2016-09- 13.docx". Until the next final release of ISO 14229-1[\[1\]](#page-7-2) containing this extension, the

DM will implement this proposed extension in the way described in this chapter.

The clearance of a user-defined fault memory has the same behavior as the clearing of the primary fault memory. All requirements that are provided to clear the primary fault memory also apply to a clear of a user-defined fault memory. So finally it is a pure

**[SWS\_DM\_00193] Support of a user-defined fault memory clear request** d If the DM receives a an UDS service 0x14 ClearDiagnosticInformation with a length of 5 bytes, the DM shall interpret this request as a request to clear user-defined fault mem-

<span id="page-29-6"></span>**[SWS\_DM\_00194] Definition of the user-defined fault memory number for Clear-DiagnosticInformation** d If the DM receives an UDS request to clear user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-29-3), the DM shall get the number of user-defined

<span id="page-29-4"></span>**[SWS\_DM\_00195] Clearing a user-defined memory** d If the DM is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-29-3) and an [Diagnos](#page-102-0)[ticMemoryDestinationUserDefined](#page-102-0).[memoryId](#page-102-1) exists with the requested userdefined memory number according to [\[SWS\\_DM\\_00194\]](#page-29-6), the DM shall clear the re-

For details about the fault memory clearing process please also refer to chapter

**[SWS\_DM\_00208] Validation of the requested user-defined memory number** d If the DM is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-29-3) and no [DiagnosticMemoryDestinationUserDefined](#page-102-0).[mem](#page-102-1)[oryId](#page-102-1) exists with the requested user-defined memory number according to [\[SWS\\_DM\\_00194\]](#page-29-6), the DM shall return a NRC 0x31 (RequestOutOfRange). c

Some [UDS](#page-6-3) responses for the Service "0x19 – ReadDTCInformation" use the parameter "DTCFormatIdentifier" as part of the response PDU. The DM obtains the value used from the global configuration item [DiagnosticCommonProps](#page-90-0).[typeOfDtcSup-](#page-92-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-29-2"></span>[ported](#page-92-0). To provide the correct UDS values, the following mapping is used:

fault memory to be cleared from the fifth byte in the request. c*()*

quested user-defined fault memory. c*[\(SRS\\_Diag\\_04197\)](#page-12-4)*

<span id="page-29-1"></span>**7.1.5.6 Service 0x19 – ReadDTCInformation**

**[SWS\_DM\_00062] Mapping between ISO 14229-1[\[1\]](#page-7-2) and Autosar Diagnostic Extract Template [\[6\]](#page-8-5) of the DTCFormatIdentifier** d If a positive response for service 0x19 with the ISO 14229-1[\[1\]](#page-7-2) parameter "DTCFormatIdentifier" is sent, the DM shall derive the value from [DiagnosticCommonProps](#page-90-0).[typeOfDtcSupported](#page-92-0) applying

<span id="page-30-4"></span>**[SWS\_DM\_00244] Support of UDS service ReadDTCInformation, Subfunction 0x01** d The [DM](#page-6-2) shall support Subfunction 0x01 (reportNumberOfDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-7-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-104-0) of [category](#page-114-0) 'RE-

<span id="page-30-3"></span>**[SWS\_DM\_00061] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCByStatusMask** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCByStatusMask, the DM shall set the response PDU "DTCFormatIdentifier" according to the mapping of

<span id="page-30-5"></span>**[SWS\_DM\_00245] Support of UDS service ReadDTCInformation, Subfunction 0x02** d The [DM](#page-6-2) shall support Subfunction 0x02 (reportDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-7-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-104-0) of [category](#page-114-0) 'RE-

<span id="page-30-6"></span>**[SWS\_DM\_00246] Support of UDS service ReadDTCInformation, Subfunction 0x04** d The [DM](#page-6-2) shall support Subfunction 0x04 (reportDTCSnapshotRecordBy-DTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-7-2), provided the configuration contains a [DiagnosticReadDTCInforma](#page-104-0)[tion](#page-104-0) of [category](#page-114-0) 'REPORT\_DTC\_SNAPSHOT\_RECORD\_BY\_DTC\_NUMBER'. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

the following mapping rule: c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

iso11992\_4 0x03 iso14229\_1 0x01 saeJ2012\_da 0x00

[\[SWS\\_DM\\_00062\]](#page-29-2). c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

31 of 121

<span id="page-30-1"></span>**7.1.5.6.2 SF 0x02 – reportDTCByStatusMask**

PORT\_DTC\_BY\_STATUS\_MASK'. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-30-2"></span>**7.1.5.6.3 SF 0x04 – reportDTCSnapshotRecordByDTCNumber**

[typeOfDtcSupported](#page-92-0) "DTCFormatIdentifier"

<span id="page-30-0"></span>**7.1.5.6.1 SF 0x01 – reportNumberOfDTCByStatusMask**

PORT\_NUMBER\_OF\_DTC\_BY\_STATUS\_MASK'. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-31-0"></span>**7.1.5.6.4 SF 0x07 – reportNumberOfDTCBySeverityMaskRecord**

<span id="page-31-3"></span>*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-31-1"></span>**7.1.5.7 Service 0x22 – ReadDataByIdentifier**

message length or invalid format) c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

configuration. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-31-2"></span>**7.1.5.7.1 Internal DataIdentifiers**

<span id="page-31-8"></span>defined in this section.

32 of 121

<span id="page-31-4"></span>**[SWS\_DM\_00247] Support of UDS service ReadDTCInformation, Subfunction 0x07** d The [DM](#page-6-2) shall support Subfunction 0x07 (reportNumberOfDTCBySeverity-MaskRecord) of the UDS service 0x19 ReadDTCInformation according to ISO 14229- 1[\[1\]](#page-7-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-104-0) of [category](#page-114-0) 'REPORT\_NUMBER\_OF\_DTC\_BY\_SEVERITY\_MASK\_RECORD'. c

**[SWS\_DM\_00063] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord, the DM shall set the response PDU "DTCFormatIdentifier" according to the mapping of [\[SWS\\_DM\\_00062\]](#page-29-2). c

<span id="page-31-5"></span>**[SWS\_DM\_00170] Realisation of UDS service 0x22 ReadDataByIdentifier** d The [DM](#page-6-2) shall implement the diagnostic service 0x22 ReadDataByIdentifier according to ISO

<span id="page-31-9"></span>**[SWS\_DM\_00178] Check requested number of DataIdentifiers** d On reception of the UDS Service ReadDataByIdentifier (0x22), if the number of the requested DataIdentifiers exceeds the configured maximum number of DataIdentifiers (refer to configuration parameter [maxDidToRead](#page-105-3)), the [DM](#page-6-2) shall return a negative response 0x13 (Incorrect

<span id="page-31-6"></span>**[SWS\_DM\_00171] Check for Supported DataIdentifier** d The [DM](#page-6-2) shall check, whether the DataIdentifier requested by the ReadDataByIdentifier is supported by an existing [DiagnosticReadDataByIdentifier](#page-104-1) in the role [dataIdentifier](#page-94-2) in the

<span id="page-31-7"></span>**[SWS\_DM\_00172] Reaction on Unsupported DataIdentifier** d If the DataIdentifier requested by the ReadDataByIdentifier is not supported by the configuration a negative

Internal DataIdentfiers are predefined DataIdentifiers of the ISO 14229-1[\[1\]](#page-7-2) according to Table C.1, which can be fully provided by [DM](#page-6-2) without a call to external [AA](#page-6-11). They are

**[SWS\_DM\_00173] Classification as Internally implemented DID** d A DataIdentifier shall be classified as internally implemented, if it is explicitly listed in this section and [t](#page-109-2)here is no [DiagnosticServiceDataMapping](#page-108-2) or [DiagnosticServiceSwMap-](#page-109-2)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

response 0x31 (requestOutOfRange) shall be returned. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

[ping](#page-109-2) referencing a [DiagnosticDataElement](#page-94-3), which is aggregated by a [Diagnos-](#page-103-2)

Rationale: If there is an explicit mapping in the form [DiagnosticServiceDataMap](#page-108-2)[ping](#page-108-2) or [DiagnosticServiceSwMapping](#page-109-2) to the [DiagnosticReadDataByIden-](#page-104-1)

<span id="page-32-2"></span>**[SWS\_DM\_00174] Internally implemented DID ActiveDiagnosticSession-DataIdentifier** d The [DM](#page-6-2) shall implement the diagnostic service 0x22 ReadDataByIdentifier for DataIdentifier 0xF186 "ActiveDiagnosticSessionDataIdentifier" completely internally if classified "internal" according to [\[SWS\\_DM\\_00173\]](#page-31-8), by returning the current active session of the protocol on which the request has been received. c

External DataIdentfiers are DataIdentifiers, which are provided by functionality outside

**[SWS\_DM\_00175] Classification as Externally implemented DID** d A DataIdentifier shall be classified as externally implemented, if there is a [DiagnosticSer](#page-108-2)[viceDataMapping](#page-108-2) or [DiagnosticServiceSwMapping](#page-109-2) referencing a [Diagnos](#page-94-3)[ticDataElement](#page-94-3), which is aggregated by a [DiagnosticParameter](#page-103-2) in the role

<span id="page-32-4"></span>**[SWS\_DM\_00176] External ReadDataByIdentifier processing** d The [DM](#page-6-2) shall call the method method Read of the interface DataService (see [8.2.1.2.4\)](#page-81-0). c

**[SWS\_DM\_00177] Negative Response processing** d If at least one of the external processors raised an ApplicationError of type UDSServiceFailed, the [DM](#page-6-2) shall return a negative response with the value of the errorContext of the Applica-

<span id="page-32-6"></span>**[SWS\_DM\_00179] Positive Response processing** d If none of the external processors did raise an ApplicationError, the [DM](#page-6-2) shall return a positive response. c

<span id="page-32-7"></span>**[SWS\_DM\_00236] Realization of UDS service 0x27 SecurityAccess** d The [DM](#page-6-2) shall implement the diagnostic service 0x27 SecurityAccess according to ISO 14229-1[\[1\]](#page-7-2). c

<span id="page-32-8"></span>**[SWS\_DM\_00249] Checking Supported Subfunction** d The [DM](#page-6-2) shall check whether [t](#page-106-0)he requested subfunction value (access type) is configured in the ECU (see [Diag-](#page-106-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[tifier](#page-104-1), then the integration explicitly wants to have it implemented externally.

[ticParameter](#page-103-2) in the role [dataIdentifier](#page-94-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-32-5"></span>*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

33 of 121

<span id="page-32-0"></span>**7.1.5.7.2 External DataIdentifiers**

<span id="page-32-3"></span>the [DM](#page-6-2) (typically in the form of an [AA](#page-6-11)).

[dataIdentifier](#page-94-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

tionError. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-32-1"></span>**7.1.5.8 Service 0x27 – SecurityAccess**

[nosticSecurityAccess](#page-106-0)). If the subfunction value (access type) is a requestSeed, then the value is considered to be configured, if there is an instance of [Diagnos](#page-106-0)[ticSecurityAccess](#page-106-0) with [requestSeedId](#page-106-1) with exactly this value. If the subfunction value (access type) is a sendKey, then the value is considered to be configured, if there is an instance of [DiagnosticSecurityAccess](#page-106-0) with [requestSeedId](#page-106-1) with

If the requested subfunction value is not configured, a negative response 0x12 (SubfunctionNotSupported) shall be returned. (SubFunction not supported). c

<span id="page-33-2"></span>**[SWS\_DM\_00250] Notification about security-level change** d If [DM](#page-6-2) did successfully change the security-level for a protocol, it shall update the field CurrentActive-Protocols of provided service DiagnosticStatus (see [8.2.1.1.1.1\)](#page-73-5) accordingly. Whether a security level is applicable by the [DiagnosticSecurityAccess](#page-106-0) is de-

**[SWS\_DM\_00270] Attempt to change security level fails and is below [num-](#page-107-1)[FailedSecurityAccess](#page-107-1)** d If the key comparison algorithm fails and if the number of failed attempts to enter the requested security level is less than the value configured for the [numFailedSecurityAccess](#page-107-1) parameter of the requested security level, the [DM](#page-6-2) module shall increment the the number of failed attempts and send a negative response with [NRC](#page-6-12) 0x35 (InvalidKey) and shall not change the [DM](#page-6-2) internal security level.

**[SWS\_DM\_00271] Attempt to change security level fails and is greater or equal than [numFailedSecurityAccess](#page-107-1)** d If the key comparison algorithm fails and if the number of failed attempts to enter the requested security level is greater than or equal to the value configured for the [numFailedSecurityAccess](#page-107-1) parameter of the requested security level, the [DM](#page-6-2) module shall start the [securityDelayTime](#page-107-2) (see [\[SWS\\_DM\\_00272\]](#page-33-4)) with the value configured in [securityDelayTime](#page-107-2) for the [Diag](#page-107-3)[nosticSecurityLevel](#page-107-3) which was requested in the failed request and send a negative response with NRC 0x36 (exceededNumberOfAttempts) and shall not change the

<span id="page-33-4"></span>**[SWS\_DM\_00272] Minimum time of security delay not expired** d While the [se](#page-107-2)[curityDelayTime](#page-107-2) is not yet elapsed, the [DM](#page-6-2) module shall send a negative response with NRC 0x37 (requiredTimeDelayNotExpired) on a SecurityAccess (0x27)

<span id="page-33-1"></span>**[SWS\_DM\_00140] Realisation of UDS service 0x28 CommunicationControl** d The [DM](#page-6-2) shall implement the diagnostic service 0x28 CommunicationControl according to

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

"requestSeed"-subfunction request for that Security Level. c*()*

<span id="page-33-0"></span>**7.1.5.9 Service 0x28 – CommunicationControl**

<span id="page-33-3"></span>ISO 14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

this value - 1 (corresponding requestSeed).

fined by [securityLevel](#page-106-2). c*[\(SRS\\_Diag\\_04198\)](#page-12-3)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

[DM](#page-6-2) internal security level. c*()*

c*()*

34 of 121

**[SWS\_DM\_00251] Check for Supported Subfunction** d The [DM](#page-6-2) shall check, whether the Subfunction addressed by the CommunicationControl is supported by an existing [DiagnosticComControl](#page-90-2).[category](#page-114-0) in the configuration and allow further process-

<span id="page-34-10"></span>**[SWS\_DM\_00252] Reaction on Unsupported Subfunction** d If the Subfunction addressed by the CommunicationControl is not supported by an existing [Diagnostic-](#page-90-2)[ComControl](#page-90-2).[category](#page-114-0) in the configuration a negative response 0x12 (Subfunction-

<span id="page-34-1"></span>**[SWS\_DM\_00197] Communication control service processing** d The DM shall call the method Service of the interface GenericUDSService to process a communi-

<span id="page-34-8"></span>**[SWS\_DM\_00198] Negative Response processing** d If at least one of the external processors raised an ApplicationError of type UDSServiceFailed, the [DM](#page-6-2) shall return a negative response with the value of the errorContext of the Applica-

<span id="page-34-9"></span>**[SWS\_DM\_00199] Positive Response processing** d If none of the external processors did raise an ApplicationError, the [DM](#page-6-2) shall return a positive response. c

<span id="page-34-2"></span>**[SWS\_DM\_00186] Realisation of UDS service 0x2E WriteDataByIdentifier** d The [DM](#page-6-2) shall implement the diagnostic service 0x2E WriteDataByIdentifier according to ISO

<span id="page-34-3"></span>**[SWS\_DM\_00187] Check for Supported DataIdentifier** d The [DM](#page-6-2) shall check, whether the DataIdentifier addressed by the WriteDataByIdentifier is supported by an existing [DiagnosticWriteDataByIdentifier](#page-113-1) in the role [dataIdentifier](#page-94-2) in the

<span id="page-34-4"></span>**[SWS\_DM\_00188] Reaction on Unsupported DataIdentifier** d If the DataIdentifier addressed by the WriteDataByIdentifier is not supported by the configuration a negative response 0x31 (requestOutOfRange) shall be returned. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-34-5"></span>**[SWS\_DM\_00189] WriteDataByIdentifier processing** d The [DM](#page-6-2) shall call the method method Write of the interface DataService (see [8.2.1.2.4\)](#page-81-0). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-34-6"></span>**[SWS\_DM\_00190] Negative Response processing** d If the external processor raised an ApplicationError of type UDSServiceFailed, the [DM](#page-6-2) shall return a negative response with the value of the errorContext of the ApplicationError. c

**[SWS\_DM\_00191] Positive Response processing** d If the external processor did NOT raise an ApplicationError, the [DM](#page-6-2) shall return a positive response. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

ing. c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

NotSupported) shall be returned. c*[\(SRS\\_Diag\\_04203\)](#page-12-1)*

cation control service. c*[\(SRS\\_Diag\\_04169\)](#page-10-5)*

<span id="page-34-0"></span>**7.1.5.10 Service 0x2E – WriteDataByIdentifier**

tionError. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

configuration. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-34-7"></span>*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

35 of 121

<span id="page-35-4"></span>**[SWS\_DM\_00201] Realisation of UDS service 0x31 RoutineControl** d The [DM](#page-6-2) shall implement the diagnostic service 0x31 RoutineControl according to ISO 14229-1[\[1\]](#page-7-2) for subFunctions startRoutine, stopRoutine and requestRoutineResults. c

**[SWS\_DM\_00202] Check for Supported RoutineIdentifier** d The [DM](#page-6-2) shall check, whether the RoutineIdentifier addressed by the RoutineControl is supported by an existing [DiagnosticRoutine](#page-105-4) with a matching [id](#page-105-5) in the configuration. c

**[SWS\_DM\_00203] Check for Supported Subfunction** d The [DM](#page-6-2) shall check, whether the Subfunction addressed by the RoutineControl is supported by checking the existence of the corresponding attributes [start](#page-106-3) or [stop](#page-106-4) or [requestResult](#page-105-6) in the related [DiagnosticRoutine](#page-105-4) configuration (see [\[SWS\\_DM\\_00202\]](#page-35-5)) c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-35-7"></span>**[SWS\_DM\_00204] Reaction on Unsupported Subfunction** d If the Subfunction addressed by the RoutineControl is not supported by the configuration a negative re-

<span id="page-35-8"></span>**[SWS\_DM\_00210] RoutineControl startRoutine processing** d The [DM](#page-6-2) shall call the method Start of the interface RoutineService (see [8.2.1.2.2\)](#page-75-0) to process the sub-

<span id="page-35-9"></span>**[SWS\_DM\_00211] RoutineControl requestRoutineResults processing** d The [DM](#page-6-2) shall call the method RequestResults of the interface RoutineService (see [8.2.1.2.2\)](#page-75-0) to process the subfunction requestRoutineResults. c

**[SWS\_DM\_00212] RoutineControl stopRoutine processing** d The [DM](#page-6-2) shall call the method Stop of the interface RoutineService (see [8.2.1.2.2\)](#page-75-0) to process the sub-

<span id="page-35-2"></span>**[SWS\_DM\_00128] Realisation of UDS service 0x34 RequestDownload** d The [DM](#page-6-2) shall implement the diagnostic service 0x34 RequestDownload according to ISO

**[SWS\_DM\_00131] Request download service processing** d The DM shall call the method Service of the interface GenericUDSService to process a request down-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

sponse 0x12 (SubfunctionNotSupported) shall be returned. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-35-0"></span>**7.1.5.11 Service 0x31 – RoutineControl**

function startRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

function stopRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-35-1"></span>**7.1.5.12 Service 0x34 – RequestDownload**

<span id="page-35-3"></span>14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

load service. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

36 of 121

<span id="page-35-5"></span>*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-35-6"></span>*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-35-10"></span>*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-36-3"></span>**[SWS\_DM\_00134] Realisation of UDS service 0x35 RequestUpload** d The [DM](#page-6-2) shall implement the diagnostic service 0x35 RequestUpload according to ISO 14229-1[\[1\]](#page-7-2). c

<span id="page-36-4"></span>**[SWS\_DM\_00136] Request download service processing** d The DM shall call the method Service of the interface GenericUDSService to process a request upload

<span id="page-36-5"></span>**[SWS\_DM\_00137] Realisation of UDS service 0x36 TransferData** d The [DM](#page-6-2) shall implement the diagnostic service 0x36 TransferData according to ISO 14229-1[\[1\]](#page-7-2). c

<span id="page-36-6"></span>**[SWS\_DM\_00138] Transfer data service processing** d The DM shall call the method Service of the interface GenericUDSService to process a transfer data service. c

ISO 14229-1[\[1\]](#page-7-2) provides a service 0x36 specific NRC evaluation sequence. This sequence has checks that in rotating order needs to be done by the DM and by the service processor itself. Therefore before actually running the service processor, the service processor needs means to do a certain verification step. As the GenericUDSService has only one single method this is not possible for the GenericUDSService. As a result of this, the entire service specific NRC handling is inside the GenericUDSSer-

**[SWS\_DM\_00139] Transfer data service validation** d The DM shall realize all service specific [NRC](#page-6-12) validation with the GenericUDSService of the service processors. c

<span id="page-36-8"></span>**[SWS\_DM\_00141] Realisation of UDS service 0x37 RequestTransferExit** d The [DM](#page-6-2) shall implement the diagnostic service 0x37 RequestTransferExit according to ISO

<span id="page-36-9"></span>**[SWS\_DM\_00142] Transfer data service processing** d The [DM](#page-6-2) shall call the method Service of the interface GenericUDSService to process a transfer data service. c

**[SWS\_DM\_00143] Transfer data service validation** d The [DM](#page-6-2) shall realize all service specific [NRC](#page-6-12) validation with the GenericUDSService of the service processors. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-36-0"></span>**7.1.5.13 Service 0x35 – RequestUpload**

<span id="page-36-1"></span>**7.1.5.14 Service 0x36 – TransferData**

<span id="page-36-2"></span>**7.1.5.15 Service 0x37 – RequestTransferExit**

14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-36-7"></span>vice for service 0x36.

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-36-10"></span>*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

37 of 121

service. c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-37-8"></span>**[SWS\_DM\_00126] Realisation of UDS service 0x3E TesterPresent** d The [DM](#page-6-2) shall internally implement the diagnostic service 0x3E TesterPresent according to ISO

The UDS service ControlDTCSetting is used by a client to stop or resume the updating

**[SWS\_DM\_00229] Support of UDS service ControlDTCSetting** d The [DM](#page-6-2) shall provide the UDS service 0x85 ControlDTCSetting according to ISO 14229-1[\[1\]](#page-7-2). c

**[SWS\_DM\_00230] Check for supported subfunctions** d If the Subfunction addressed by the ControlDTCSetting according to [\[SWS\\_DM\\_00229\]](#page-37-3) is not supported by the configuration, i.e., there is no [DiagnosticControlDTCSetting](#page-93-0) configured with [dtcSettingParameter](#page-93-1) matching the requested Subfunction value, the [DM](#page-6-2) shall

<span id="page-37-5"></span>**[SWS\_DM\_00231] Invalid value for optional request parameter** d If the [DM](#page-6-2) receives a ControlDTCSetting request with DTCSettingControlOptionRecord != 0xFFFFFF, the

<span id="page-37-6"></span>**[SWS\_DM\_00232] Support of Subfunction 0x01 (ON)** d The [DM](#page-6-2) shall support ControlDTCSetting with subfunction 0x01 (ON). If the [DM](#page-6-2) receives a ControlDTCSetting with Subfunction 0x01 (ON) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the [DM](#page-6-2) shall enable the storage of all [event](#page-7-4)s and UDS status byte

<span id="page-37-7"></span>**[SWS\_DM\_00233] Support of Subfunction 0x02 (OFF)** d The [DM](#page-6-2) shall support ControlDTCSetting with subfunction 0x02 (OFF). If the [DM](#page-6-2) receives a ControlDTCSetting with Subfunction 0x02 (OFF) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the [DM](#page-6-2) shall disable the storage of all [event](#page-7-4)s and [UDS status](#page-7-9)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

return a NRC 0x12 (SubfunctionNotSupported). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

[DM](#page-6-2) shall send a NRC 0x31 (RequestOutOfRange). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-37-0"></span>**7.1.5.16 Service 0x3E – TesterPresent**

<span id="page-37-1"></span>**7.1.5.17 Service 0x85 – ControlDTCSetting**

14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04196\)](#page-12-0)*

<span id="page-37-3"></span>of DTC status bits in the server.

updates. c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

[byte](#page-7-9) updates. c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

38 of 121

<span id="page-37-2"></span>**7.2 Event memory management**

<span id="page-37-4"></span>*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

Diagnostic [events](#page-7-4) are used by applications to report the state of a monitored entity to the [DM](#page-6-2). An [event](#page-7-4) uniquely identifies the monitored entity in the system. The [DM](#page-6-2) receives event notifications from the applications and performs defined actions such as [DTC](#page-6-5) status changes or capturing and storage of extended data records or snapshot records. In other words, events are the input source for the event memory management

DM

**Figure 7.2: Example of diagnostic event usage**

<span id="page-38-2"></span>**[SWS\_DM\_00007] Uniqueness of diagnostic events** d An [event](#page-7-4) is unique within the system and the DM shall only support notifications for [events](#page-7-4) from one single source. The implies that only one application can report a certain [event](#page-7-4) and the event

<span id="page-38-3"></span>**[SWS\_DM\_00008] Diagnostic event processing interface** d The DM shall provide a service interface DiagnosticEvent per configured [event](#page-7-4). c*[\(SRS\\_Diag\\_04179\)](#page-10-6)*

**[SWS\_DM\_00165] Considering only events referencing an DTC** d The DM shall consider configured events according to [\[SWS\\_DM\\_00008\]](#page-38-3) only if a [DiagnosticEventToTroubleCodeUdsMapping](#page-100-0) exists referencing the event and a [DiagnosticEventToTroubleCodeUdsMapping](#page-100-0).[troubleCodeUds](#page-100-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

reporting interface is explicitly not re-entrant. c*[\(SRS\\_Diag\\_04179\)](#page-10-6)*

<span id="page-38-4"></span>The available [events](#page-7-4) are derived from [DiagnosticEvent](#page-97-1).

Middleware

Diag\_Event1 Diag\_Event2 Diag\_Event3

Application Application

<span id="page-38-0"></span>**7.2.1 Diagnostic Events**

<span id="page-38-1"></span>**7.2.1.1 Definition**

unit of the [DM](#page-6-2).

*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

39 of 121

A diagnostic monitor is a routine running inside an [AA](#page-6-11) entity determining the proper functionality of a component. This monitoring function identifies a specific fault type (e.g. short-circuit to ground, missing signal , etc.) for a monitoring path. A monitoring path represents the physical system or a circuit, that is being monitored (e.g. sensor

In general diagnostic monitors are independent from the DM. Once the ECU is started and initialized they are permanently monitoring a part of the system and reporting the state to the DM. There are use cases where it might not be required to continue to monitor the system part and the monitor could stop it's task until a certain situation

**[SWS\_DM\_00066] Monitor initialization** d The [DM](#page-6-2) shall provide the InitMonitor event of the DiagnosticEventNotification service interface to trigger the initialization of diagnostic [monitors](#page-7-10). The event shall be of type InitMonitor-ReasonType and shall indicate the reason of initialization. c*[\(SRS\\_Diag\\_04185,](#page-11-2)*

**[SWS\_DM\_00067] Monitor initialization for clearing reason** d The [DM](#page-6-2) shall publish the InitMonitor event with CLEAR value, in case the [DTC](#page-6-5) mapped to the diagnostic [event](#page-7-4) is cleared via the ClearDTC method of the ClearDTC service interface. c

<span id="page-39-3"></span>**[SWS\_DM\_00068] Monitor initialization for operation cycle restart reason** d The [DM](#page-6-2) shall publish the InitMonitor event with RESTART value, in case the operation cycle of the diagnostic [event](#page-7-4) is (re)started by setting the OperationCycleState

**[SWS\_DM\_00069] Monitor initialization for enable condition reenabling reason** d The [DM](#page-6-2) shall publish the InitMonitor event with REENABLED value, in case an enable condition mapped to the diagnostic [event](#page-7-4) is changed to fulfilled and this way

**[SWS\_DM\_00070] Monitor initialization for DTC setting reenabling reason** d The [DM](#page-6-2) shall publish the InitMonitor event with REENABLED value, in case DTC setting

**[SWS\_DM\_00071] Monitor initialization for storage condition reenabling reason** d The [DM](#page-6-2) shall publish the InitMonitor event with STORAGEREENABLED value, if:

• a FAILED or PASSED status was reported to the [event](#page-7-4) while its storage condi-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

• a storage condition mapped to the diagnostic [event](#page-7-4) is changed to fulfilled

The detailed description of enable conditions can be found in [7.2.4.3](#page-53-1) chapter.

field of the OperationCycle service interface. c*[\(SRS\\_Diag\\_04186\)](#page-11-3)*

all related enable conditions of the event are fulfilled. c*()*

is reenabled via the UDS job ControlDTCSetting 0x85. c*()*

• all related storage conditions of the [event](#page-7-4) are fulfilled

input). Each monitoring path is associated with exactly one diagnostic event.

<span id="page-39-0"></span>**7.2.1.2 Monitors**

<span id="page-39-1"></span>arises.

<span id="page-39-2"></span>*[SRS\\_Diag\\_04186\)](#page-11-3)*

*[\(SRS\\_Diag\\_04185\)](#page-11-2)*

tions were disabled

c*()*

40 of 121

The detailed description of storage conditions can be found in [7.2.4.3](#page-53-1) chapter.

Diagnostic events are reported by applications via the method SetEventStatus of service interface DiagnosticEvent. The reported event status is processed by the DM, during the processing the event and DTC status bytes are calculated and DTC related data can be captured and stored in the fault memory. The DM provides also means to

**[SWS\_DM\_00168] Availability of DiagnosticEvent service interfaces** d The [DM](#page-6-2) shall provide a service interface DiagnosticEvent per configured [DiagnosticEvent](#page-97-1). c

**[SWS\_DM\_00166] Trigger to process event status** d If SetEventStatus of service interface DiagnosticEvent is called, the DM shall process the reported diagnostic event

**[SWS\_DM\_00167] Ignoring reported events for not started operation cycles** d If SetEventStatus of service interface DiagnosticEvent is called for an event and the [DiagnosticEventToOperationCycleMapping](#page-99-0) references and DiagnosticOperationCylce having the field OperationCycleState assigned to this event according to [\[SWS\\_DM\\_00001\]](#page-50-1) set to END, the DM shall ignore the SetEventStatus call. c*()*

Debouncing of reported [events](#page-7-4) is the capability of the [DM](#page-6-2) to filter out undesirable

<span id="page-40-4"></span>**[SWS\_DM\_00013] Events without debouncing** d If an event is not referenced by any [DiagnosticEventToDebounceAlgorithmMapping](#page-98-0).[diagnosticEvent](#page-98-1), the DM

Monitors will report a EventStatusType of PREPASSED or PREFAILED for events

**[SWS\_DM\_00089] Reporting PREPASSED or PREFAILED for events without assigned debouncing algorithm** d If SetEventStatus is called with PREPASSED or PREFAILED for an event without assigned deboucing algorith, the DM shall interpret a reported PREPASSED as PASSED and PREFAILED as FAILED. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

noise reported by [monitors](#page-7-10). It can be configured on a per event basis.

shall not use a debounce algorithm for this event. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

There are two kind of different debounce algorithms implemented by the [DM](#page-6-2):

<span id="page-40-0"></span>**7.2.1.3 Reporting**

<span id="page-40-2"></span>*[\(SRS\\_Diag\\_04179\)](#page-10-6)*

status. c*[\(SRS\\_Diag\\_04179\)](#page-10-6)*

<span id="page-40-1"></span>**7.2.1.4 Debouncing**

• Counter-based debouncing

• Time-based debouncing

<span id="page-40-5"></span>that are debounced by the [DM](#page-6-2).

41 of 121

<span id="page-40-3"></span>ignore a certain reported event in some situations.

<span id="page-41-0"></span>**7.2.1.4.1 Debounce algorithm initialization**

*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-41-8"></span>[\[SWS\\_DM\\_00015\]](#page-43-1).

DTCs. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-41-1"></span>**7.2.1.4.2 Counter-based debouncing**

this [event](#page-7-4). c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

volatile memory. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

itor reports PREFAILED. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

42 of 121

configured thresholds of the internal debounce counter.

debounce counter by linear mapping. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

counters for all DM supported debounce algorithms.

The [DM](#page-6-2) provides debounce algorithms that are based on internal counters. This chapter describes the general applicable requirements for initialization and resetting these

<span id="page-41-7"></span>**[SWS\_DM\_00085] Debounce counter values after startup** d Upon startup the DM shall set the debounce counters for all events with activated debouncing to 0. c

For how to activate the debouncing for a certain event refer to [\[SWS\\_DM\\_00014\]](#page-41-2) and

**[SWS\_DM\_00086] Debounce counter value after clearing DTC** d If the DM executes a ClearDTC command, the DM shall set all debounce counters to 0 for all events that have a [DiagnosticEventToTroubleCodeUdsMapping](#page-100-0) to one of the cleared

Counter-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce counter is used. Passed or failed event states for events are calculated by evaluating

<span id="page-41-2"></span>**[SWS\_DM\_00014] Use of counter-based debouncing for events** d The existence of a [DiagnosticEventToDebounceAlgorithmMapping](#page-98-0) with an aggregated [DiagEventDebounceCounterBased](#page-87-3) by [DiagnosticDebounceAlgo](#page-95-2)[rithmProps](#page-95-2).[debounceAlgorithm](#page-95-3) shall activate a counter-based debouncing for

<span id="page-41-4"></span>**[SWS\_DM\_00018] Internal debounce counter init and storage** d If [Diagnos](#page-95-2)[ticDebounceAlgorithmProps](#page-95-2).[debounceCounterStorage](#page-95-4) is set to false, the DM shall initialize the event's internal debounce counter to '0' upon startup. If [Di](#page-95-2)[agnosticDebounceAlgorithmProps](#page-95-2).[debounceCounterStorage](#page-95-4) is set to true, the DM shall initialize the event's internal debounce counter to the value stored in non-

<span id="page-41-3"></span>**[SWS\_DM\_00017] Calculation of the FDC based on the internal debounce counter** d The [DM](#page-6-2) shall calculate the [FDC](#page-6-13) based on the value and range of the internal

<span id="page-41-5"></span>**[SWS\_DM\_00019] Internal debounce counter incrementation** d The [DM](#page-6-2) shall increment the event's internal debounce counter by the configured step-size valule of [Di](#page-87-3)[agEventDebounceCounterBased](#page-87-3).[counterIncrementStepSize](#page-87-4), when the mon-

<span id="page-41-6"></span>**[SWS\_DM\_00024] Qualified failed event using counter-based debouncing** d If [t](#page-87-3)he internal debounce counter is greater or equal to [DiagEventDebounceCoun-](#page-87-3)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[terBased](#page-87-3).[counterFailedThreshold](#page-87-5) the [DM](#page-6-2) shall process the event as FAILED.

<span id="page-42-0"></span>**[SWS\_DM\_00020] Internal debounce counter decrementation** d The [DM](#page-6-2) shall decrement the event's internal debounce counter by the configured step-size valule of [DiagEventDebounceCounterBased](#page-87-3).[counterDecrementStepSize](#page-87-6), when the

<span id="page-42-4"></span>**[SWS\_DM\_00025] Qualified passed event using counter-based debouncing** d If the internal debounce counter is less or equal to [DiagEventDebounceCounter-](#page-87-3)[Based](#page-87-3).[counterPassedThreshold](#page-88-3) the [DM](#page-6-2) shall process the event as PASSED. c

**[SWS\_DM\_00021] Direct failed qualification of counter-based events** d If the monitor reports FAILED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-87-3).[counterFailedThreshold](#page-87-5). c

**[SWS\_DM\_00029] Direct passed qualification of counter-based events** d If the monitor reports PASSED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-87-3).[counterPassedThreshold](#page-88-3). c

<span id="page-42-2"></span>**[SWS\_DM\_00022] Debounce counter jump up behavior** d If [DiagEventDe](#page-87-3)[bounceCounterBased](#page-87-3).[counterJumpUp](#page-87-7) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCoun](#page-87-3)[terBased](#page-87-3).[counterJumpUpValue](#page-88-4) if PREFAILED is reported for this event and the current debounce counter value is less than [DiagEventDebounceCounter-](#page-87-3)[Based](#page-87-3).[counterJumpUpValue](#page-88-4). After setting the internal debounce counter to [Di](#page-87-3)[agEventDebounceCounterBased](#page-87-3).[counterJumpUpValue](#page-88-4) the processing accord-

<span id="page-42-3"></span>**[SWS\_DM\_00023] Debounce counter jump down behavior** d If PREPASSED is reported for this event and the current debounce counter value is greater than [DiagEventDebounceCounterBasedDiagEventDebounceCounterBased](#page-87-3) and [counterJumpDown](#page-87-8) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCounterBased](#page-87-3).[counterJumpDown-](#page-87-9)[Value](#page-87-9) if .[counterJumpDownValue](#page-87-9). After setting the internal debounce counter to [DiagEventDebounceCounterBased](#page-87-3).[counterJumpDownValue](#page-87-9) the processing

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

ing to [\[SWS\\_DM\\_00019\]](#page-41-5) shall be done. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

according to [\[SWS\\_DM\\_00020\]](#page-42-0) shall be done. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-42-1"></span>*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-42-5"></span>*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

43 of 121

monitor reports PREPASSED. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

Failed

0

jump down value

step up

jump up value

FDC max jump down PASSED

**Figure 7.3: Counter-based debouncing**

<span id="page-43-2"></span>**[SWS\_DM\_00028] Debounce counter persistency** d If [DiagnosticDebounceAl](#page-95-2)[gorithmProps](#page-95-2).[debounceCounterStorage](#page-95-4) is set to True, the [DM](#page-6-2) shall store the current value of the debounce counter in non-volatile memory. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

Time-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce timer value is used. Passed or failed event states for events are calculated by evaluat-

**[SWS\_DM\_00015] Use of timer based debouncing for events** d The existence of a [DiagnosticEventToDebounceAlgorithmMapping](#page-98-0) with an aggregated [Di](#page-88-5)[agEventDebounceTimeBased](#page-88-5) by [DiagnosticDebounceAlgorithmProps](#page-95-2).[de](#page-95-3)[bounceAlgorithm](#page-95-3) shall activate a time-based debouncing for this [event](#page-7-4). c

<span id="page-43-3"></span>Note: DemDebounceCounterStorage is not supported for time-based debouncing.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

don't jump jump down jump up

jump up

step down

**Fault Detection Counter**

**Reports**

PREPASSED

PREFAILED

FAILED

Passed

Failed

Passed

<span id="page-43-0"></span>**7.2.1.4.3 Time-based debouncing**

*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

44 of 121

<span id="page-43-1"></span>ing configured thresholds of the internal debounce counter.

**Event status** AUTOSAR AP Release 17-03

t

FDC min

**[SWS\_DM\_00030] Calculation of the FDC based on the internal debounce counter** d The [DM](#page-6-2) shall calculate the [FDC](#page-6-13) based on the value and range of the internal

The debounce counter is used to count upon a PREFAILED towards the qualified failed

**[SWS\_DM\_00031] Point in time to start time-based event debouncing** d The [DM](#page-6-2) module shall start the debounce timer to qualify the reported event as failed when the

<span id="page-44-1"></span>**[SWS\_DM\_00032] Restrictions on restarting a running event debounce timer for failed** d If the debounce timer of a specific event was already started to qualify the reported event as failed or the event is qualified as failed, the [DM](#page-6-2) shall not restart the

<span id="page-44-2"></span>**[SWS\_DM\_00033] Debounce timer behavior upon reported failed** d If the monitor reports FAILED, the [DM](#page-6-2) shall set the debounce timer value to [DiagEventDebounce-](#page-88-5)

<span id="page-44-3"></span>**[SWS\_DM\_00034] Starting the debounce timer** d If the debounce timer to qualify the reported event as failed is not running for an event and PREFAILED is reported, the [DM](#page-6-2)

**[SWS\_DM\_00035] Restrictions on restarting a running event debounce timer for passed** d If the debounce timer of a specific event was already started to qualify the reported event as passed or the event is qualified as passed, the [DM](#page-6-2) shall not restart

<span id="page-44-5"></span>**[SWS\_DM\_00036] Debounce timer behavior upon reported passed** d If the monitor reports PASSED, the [DM](#page-6-2) shall set the debounce timer value to [DiagEventDebounce-](#page-88-5)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

debounce timer upon a further report of PREFAILED. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-44-4"></span>module shall start the debounce timer for this event. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

the debounce timer upon a further report of PREPASSED. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

[TimeBased](#page-88-5).[timeFailedThreshold](#page-88-6). c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

[TimeBased](#page-88-5).[timePassedThreshold](#page-88-7). c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

45 of 121

debounce timer by linear mapping. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-44-0"></span>and upon a PREPASSED towards a qualified passed.

monitor reports PREFAILED. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

FDC max (+127) PASSED

t passed

**Figure 7.4: Timer based debouncing**

<span id="page-45-1"></span>**[SWS\_DM\_00038] Continuing a frozen debounce timer** d If a debounce timer is frozen and a new PREPASSED or PREFAILED is reported for this event, the [DM](#page-6-2) module shall continue running the debounce timer starting with the frozen value. c

In some situations the application might want to reset the debouncing or to freeze it. The [DM](#page-6-2) provides the interface ResetEventDebounceStatus to provide some means

**[SWS\_DM\_00040] Definition of debounce counter reset** d To reset the debounce counter of an event, the DM shall set the corresponding debounce counter to

— AUTOSAR CONFIDENTIAL —

t failed t failed

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Failed

0

t failed t passed t failed

**Fault Detection Counter**

**Reports**

PREPASSED

PREFAILED

FAILED

**Event status**

Passed

Failed

Passed

*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

46 of 121

<span id="page-45-0"></span>**7.2.1.4.4 Debounce algorithm reset**

<span id="page-45-2"></span>of external control of the debounce counter.

AUTOSAR AP Release 17-03

FDC min (-128)

t

zero. For time-based debouncing the debounce timer shall be stopped as well. c

**[SWS\_DM\_00026] Application resetting the debounce counter** d If the interface ResetEventDebounceStatus is called with DebounceResetStatus set to RESET,

While resetting a timer based debounce counter, it is regardless if the timer is counting

**[SWS\_DM\_00037]** d If ResetEventDebounceStatus is called with FREEZE, the [DM](#page-6-2) shall freeze the related debounce timer for event with configured timer based debounc-

<span id="page-46-4"></span>**[SWS\_DM\_00039] Resetting the debounce counter upon starting or restarting an operation cycle** d If an operation cycle is started or restarted, the DM shall reset the debounce counter for all events referenced by [DiagnosticEventToOpera](#page-99-0)[tionCycleMapping](#page-99-0).[diagnosticEvent](#page-99-1) and referencing the started or restarted operation cycle by [DiagnosticEventToOperationCycleMapping](#page-99-0).[operationCy-](#page-99-2)

As described in chapter [7.2.4.3](#page-53-1) enable conditions are used to suppress the result of reported event status information. Enable conditions have also effect on the debouncing

**[SWS\_DM\_00087] Enable condition influence on debouncing behavior** d If an enable condition is not fulfilled for an event according to [\[SWS\\_DM\\_00074\]](#page-53-5) and the debounce algorithm referenced by that event has the [DiagnosticDebounceAlgo](#page-95-2)[rithmProps](#page-95-2).[debounceBehavior](#page-95-5) set to [freeze](#page-95-6), the DM shall freeze the according debounce counter or timer for the time the enabled condition is not fulfilled. This means

<span id="page-46-6"></span>**[SWS\_DM\_00088] ControlDTCSetting influence** d If [DiagnosticDebounceAlgo](#page-95-2)[rithmProps](#page-95-2).[debounceBehavior](#page-95-5) set to freeze, the [DM](#page-6-2) shall freeze the internal debounce timer when ControlDTCSetting is set to disabled for the related event. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

that the debounce counter remains unchanged. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-46-1"></span>**7.2.1.4.6 Dependencies to UDS service 0x85 ControlDTCSettings**

the [DM](#page-6-2) shall reset the debounce counter. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-46-2"></span>*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-46-3"></span>towards a failed or passed.

ing. c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

[cle](#page-99-2). c*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

<span id="page-46-5"></span>behavior of the [DM](#page-6-2).

*[\(SRS\\_Diag\\_04188\)](#page-11-4)*

47 of 121

<span id="page-46-0"></span>**7.2.1.4.5 Dependencies to enable conditions**

<span id="page-47-0"></span>**7.2.2 DTC Status processing**

<span id="page-47-2"></span>**[SWS\_DM\_00213] DTC status processing** d

The [DM](#page-6-2) shall process the UDS status byte harmonizing with the ISO 14229-1 standard.

ISO 14229-1 Annex D generally defines status byte handling and the corresponding triggerings for them. The following requirements map interfaces and configuration pa-

**[SWS\_DM\_00214] DTC status bit transitions triggered by test results** d The [DM](#page-6-2) shall process the UDS status byte triggered by the test results reported via the SetEventStatus operation of the corresponding DiagnosticEvent service inter-

Note that if configured, PREPASSED or PREFAILED status reports reported via SetEventStatus trigger debounce mechanisms (see [7.2.1.4\)](#page-40-1). These status reports do not have direct impact on the UDS status byte. If the status of an event gets fully qualified after debouncing (i.e. PASSED or FAILED), this information has the same impact on the status byte as it would have been reported via SetEventStatus oper-

**[SWS\_DM\_00215] Resetting the status of the DTC** d The [DM](#page-6-2) shall reset the status of the UDS status byte by setting the 'testFailed' bit to 0 if it is triggered by the call of ResetEventStatus method of the corresponding DiagnosticEvent service inter-

Rationale: This is an AUTOSAR-specific additional reset condition for the 'testFailed'

**[SWS\_DM\_00216] DTC status bit transitions triggered by operation cycle changes** d The [DM](#page-6-2) shall process the UDS status byte triggered by operation cycle changes set in the OperationCycleState field of the corresponding Opera-

Note that Operation cycles are assigned to events by [DiagnosticEventToOper-](#page-99-0)

**[SWS\_DM\_00217] DTC status bit transitions triggered by ClearDiagnosticInformation UDS service** d The [DM](#page-6-2) shall process the UDS status byte triggered by the clearing of a DTC using the 0x14 ClearDiagnosticInformation UDS service. c

<span id="page-47-6"></span>**[SWS\_DM\_00218] Confirmation** d The [DM](#page-6-2) shall confirm the status of the UDS status byte by setting the 'confirmedDTC' bit to 1 if the threshold determined by the corresponding [DiagnosticEvent](#page-97-1).[eventFailureCycleCounterThreshold](#page-98-2) con-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-47-3"></span>rameters of the [DM](#page-6-2) to generic UDS status bit transition descriptions.

<span id="page-47-1"></span>**7.2.2.1 Status processing**

c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

face. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

face. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

48 of 121

tionCycle service interface. c*[\(SRS\\_Diag\\_04178\)](#page-10-7)*

figuration parameter is reached. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-47-5"></span>[ationCycleMapping](#page-99-0) configuration items.

<span id="page-47-4"></span>ation.

<span id="page-47-7"></span>bit.

Note that the TripCounter is processed according to the ISO 14229-1 specification.

[\[SWS\\_DM\\_00243\]](#page-60-1).

c*[\(SRS\\_Diag\\_04183\)](#page-11-5)*

<span id="page-48-1"></span>**7.2.2.3 Indicators**

49 of 121

item. c*[\(SRS\\_Diag\\_04204\)](#page-13-5)*

tus service interface. c*[\(SRS\\_Diag\\_04204\)](#page-13-5)*

for setting the indicator. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-48-7"></span>For confirmation check [\[SWS\\_DM\\_00218\]](#page-47-6).

<span id="page-48-2"></span>provided by events assigned to the corrsponding indicator.

interface. c*[\(SRS\\_Diag\\_04183\)](#page-11-5)*

dled as described in [7.2.2.3.](#page-48-1)

<span id="page-48-0"></span>**7.2.2.2 Status change notifications**

If aging is supported for an event, the status is handled according to

If there is an indicator mapped to the DTC, the 'warningIndicatorRequested' bit is han-

<span id="page-48-3"></span>**[SWS\_DM\_00219] Observability of the status byte** d The [DM](#page-6-2) shall provide the current status of [events](#page-7-4) and [DTCs](#page-6-5) for the [AA](#page-6-11) via the CurrentEventStatus field of the corresponding DiagnosticEventNotification service interface and via the CurrentDTCStatus field of the corresponding DTCInformation service interface.

The [DM](#page-6-2) shall inform the [AA](#page-6-11) about the status changes of [events](#page-7-4) and [DTCs](#page-6-5) via the CurrentEventStatus field and EventStatusChanged event of the corresponding DiagnosticEventNotification service interface and via the CurrentDTCStatus field and DTCStatusChanged event of the corresponding DTCInformation service

<span id="page-48-5"></span>**[SWS\_DM\_00221] Handling indicator status** d The [DM](#page-6-2) shall handle the status of indicators assigned to [events](#page-7-4) by the [DiagnosticConnectedIndicator](#page-93-2) configuration

<span id="page-48-6"></span>**[SWS\_DM\_00222] Observability of indicator status** d The [DM](#page-6-2) shall provide the status of an indicator via the IndicatorStatus field of the corresponding IndicatorSta-

Note that the status of an indicator is determined by all the status information votes

**[SWS\_DM\_00223] Handling of 'warningIndicatorRequested' bit** d The [DM](#page-6-2) shall process the 'warningIndicatorRequested' bit of [events](#page-7-4) and [DTCs](#page-6-5) in accordance with the status vote for the assigned indicator. The 'warningIndicatorRequested' bit shall be set in case the status gets confirmed and consequently the [events](#page-7-4) shall vote positively

**[SWS\_DM\_00224] Indicator healing** d The [DM](#page-6-2) shall process indicator healing based on the [DiagnosticIndicator](#page-101-0).[healingCycleCounterThreshold](#page-101-1) config[u](#page-93-2)ration parameter of the corrsponding indicator assigned to an event via [Diagnos-](#page-93-2)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-48-4"></span>**[SWS\_DM\_00220] Notification about the changes of the status byte** d

[ticConnectedIndicator](#page-93-2).[indicator](#page-93-3). If the number of cycles ([Diagnostic-](#page-93-2)[ConnectedIndicator](#page-93-2).[healingCycle](#page-93-4)) in which the status was reported but not failed reaches the threshold, the 'warningIndicatorRequested' bit shall be set to 0, and the event shall vote negatively for the activation of the indicator. c*[\(SRS\\_Diag\\_04204\)](#page-13-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

50 of 121

The [DM](#page-6-2) supports operation cycles according to ISO 14229-1[\[1\]](#page-7-2). Operation cycles have direct effect on the event memory behavior, such as calculation of event or DTC status.

Operation cycles are managed by the [AA](#page-6-11), the DM is notified about changes to operation

<span id="page-50-1"></span>**[SWS\_DM\_00001] Availability of operation cycle service interfaces** d The [DM](#page-6-2) shall provide a service interface OperationCycle per configured [DiagnosticOpera-](#page-102-2)

**[SWS\_DM\_00002] Automatic starting of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-102-2).[cycleAutostart](#page-102-3) is set to true, the [DM](#page-6-2) shall set the respective operation cycle as started during the ECU startup and [DM](#page-6-2) is intialisation. c

A possible restart of the DM while the ECU is in operating mode, is not considered to

**[SWS\_DM\_00003] Automatic ending of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-102-2).[automaticEnd](#page-102-4) is set to true, the [DM](#page-6-2) shall stop the

<span id="page-50-4"></span>**[SWS\_DM\_00004] Operation cycle persistency** d If the configuration of [Diagnos](#page-102-2)[ticOperationCycle](#page-102-2).[cycleStatusStorage](#page-102-5) is set to true, the [DM](#page-6-2) shall persist the

<span id="page-50-5"></span>**[SWS\_DM\_00169] Restart of operation cycles** d If the field OperationCycleState of the service interface OperationCycle is set to START and the state of this OperationCycleState was already set to START before, the DM shall restart the operation cycle and

<span id="page-50-6"></span>**[SWS\_DM\_00192] Operation cycles are only ended once** d If the field OperationCycleState of the service interface OperationCycle is set to END and the state of this OperationCycleState was already set to END before, the DM shall leave the Opera-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

respective operation cycles while the ECU is shut down. c*[\(SRS\\_Diag\\_04178\)](#page-10-7)*

perform all steps triggered with a started operation cycle. c*[\(SRS\\_Diag\\_04178\)](#page-10-7)*

tionCycleState set to END and take no further actions. c*[\(SRS\\_Diag\\_04178\)](#page-10-7)*

operation cycle state over the ECU power cycle. c*[\(SRS\\_Diag\\_04178\)](#page-10-7)*

<span id="page-50-2"></span>The available operation cycles are derived from [DiagnosticOperationCycle](#page-102-2).

<span id="page-50-0"></span>**7.2.3 Operation Cycles Management**

Examples of typical operation cycles are:

• Accumulated operating time cycles

<span id="page-50-3"></span>trigger automatic restart of operation cycles.

cycle states using service interface OperationCycle.

• Power up/power down cycle

[tionCycle](#page-102-2). c*[\(SRS\\_Diag\\_04178\)](#page-10-7)*

*[\(SRS\\_Diag\\_04178\)](#page-10-7)*

51 of 121

• Ignition on/off cycles

The [event memory](#page-7-11) is the database for faults detected by the system. It stores status information for [events](#page-7-4), [DTCs](#page-6-5) and DTC related data. The DM uses the event memory

<span id="page-51-6"></span>**[SWS\_DM\_00056] Availability of the primary event memory** d The [DM](#page-6-2) shall support the [primary event memory](#page-7-12) if a DTC exists having a [DiagnosticMemoryDesti](#page-102-6)[nationPrimary](#page-102-6) referenced by its [DiagnosticTroubleCodeProps](#page-111-0).[memoryDes-](#page-112-1)

<span id="page-51-7"></span>**[SWS\_DM\_00057] Availability of a user-defined event memory** d The [DM](#page-6-2) shall support the [user-defined event memory](#page-7-13) with the number [DiagnosticMemory-](#page-102-0)[DestinationUserDefined](#page-102-0).[memoryId](#page-102-1) if a DTC exists having a [DiagnosticMem](#page-102-0)[oryDestinationUserDefined](#page-102-0) with that user-defined number referenced by its [Di-](#page-111-0)

A diagnostic trouble code ([DTC](#page-6-5)) defines a unique identifier mapped to a diagnostic event. The [DTC](#page-6-5) is used by diagnostics to uniquely identify data within the event memory

**[SWS\_DM\_00060] Set of supported DTCs** d The existence of a [DiagnosticTrou-](#page-112-0)

Note: Due to DM restrictions the 'DiagnosticTroubleCodeObd' and 'DiagnosticTrouble-

**[SWS\_DM\_00058] DTC interpretation format** d The DM shall use one internal DTC format interpretation that is defined in [DiagnosticCommonProps](#page-90-0).[typeOfDtcSup-](#page-92-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[bleCodeUds](#page-112-0) indicates that the DM shall support this DTC. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-51-3"></span>The DTC itself is a 3 byte value, that has different interpretations.

[agnosticTroubleCodeProps](#page-111-0).[memoryDestination](#page-112-1). c*[\(SRS\\_Diag\\_04150\)](#page-10-8)*

**[SWS\_DM\_00055] Supported event memories** d The [DM](#page-6-2) shall support the

for an ISO 14229-1[\[1\]](#page-7-2) compliant handling of the fault memory.

<span id="page-51-5"></span>There can be multiple event memories handled by the DM.

• up to 256 [user-defined event memories](#page-7-13)

according to ISO 14229-1[\[1\]](#page-7-2). c*[\(SRS\\_Diag\\_04150\)](#page-10-8)*

<span id="page-51-0"></span>**7.2.4 Event memory**

• [primary event memory](#page-7-12)

[tination](#page-112-1). c*[\(SRS\\_Diag\\_04150\)](#page-10-8)*

<span id="page-51-1"></span>**7.2.4.1 DTC Introduction**

CodeJ1939' are not supported.

[ported](#page-92-0). c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-51-2"></span>**7.2.4.1.1 Format**

52 of 121

<span id="page-51-4"></span>database.

**[SWS\_DM\_CONSTR\_00059] Restriction on supported DTC format** d The DM shall support the following literals from interpreted [DiagnosticCommonProps](#page-90-0).[type-](#page-92-0)

Further information about the format mapping is defined in [\[SWS\\_DM\\_00062\]](#page-29-2).

Besides the term [DTC](#page-6-5), diagnostics uses [DTC groups](#page-7-7) to address a range of single [DTCs](#page-6-5). A [DTC group](#page-7-7) is defined by using a dedicated [DTC](#page-6-5) value out of the range of

A definition of valid [DTC groups](#page-7-7) is provided by ISO 14229-1 [\[1\]](#page-7-2) - Annex D.1. The [DTC](#page-7-7) [group](#page-7-7) is used in diagnostic just as any other [DTC](#page-6-5) value, the [DM](#page-6-2) internally resolved the [DTC group](#page-7-7) and applies the requested operation to all [DTCs](#page-6-5) of that group. The most common [DTC group](#page-7-7) is the group of all DTCs, assigned to the DTC value 0xFFFFFF.

<span id="page-52-1"></span>**[SWS\_DM\_00064] Defintion of DTC groups** d The existence of a [Diagnostic-](#page-111-1)[TroubleCodeGroup](#page-111-1) shall define the existence of the [DTC group](#page-7-7) with the [DTC](#page-6-5) iden-

<span id="page-52-2"></span>**[SWS\_DM\_00065] Always supported availability of the group of all DTCs** d The DM shall provide by default the [DTC group](#page-7-7) 'GroupOfAllDTCs' assigned to the DTC group identifier 0xFFFFFF. This is DTC group contains always all configured DTCs. c

**[SWS\_DM\_CONSTR\_00082] Restriction on the configuration of the DTC group GroupOfAllDTCs** d The Dm shall ignore any configuration of a [DiagnosticTrou-](#page-111-1)

A configuration of the DTC group 0xFFFFFF via [DiagnosticTroubleCode-](#page-111-1)[Group](#page-111-1).[groupNumber](#page-111-2) is not required. Within the [DM](#page-6-2) basically all services and diagnostic requests having a [DTC](#page-6-5) as input parameter accept also [DTC group](#page-7-7). As result of this, the operation is applied on all [DTCs](#page-6-5) of that [DTC group](#page-7-7). To provide the reader a clear understanding if the [DTC](#page-6-5) also can be a [DTC group](#page-7-7), it is explicitly mentioned in this specification. In case a [DTC group](#page-7-7) is also valid, the [DTC group](#page-7-7) definition of this

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[bleCodeGroup](#page-111-1).[groupNumber](#page-111-2) with a value of 0xFFFFFF. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

tifier [DiagnosticTroubleCodeGroup](#page-111-1).[groupNumber](#page-111-2) c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

[OfDtcSupported](#page-92-0) (see also [\[SWS\\_DM\\_00058\]](#page-51-3))

The following literals are **not** supported by the DM:

valid [DTCs](#page-6-5) to identify the [group of DTCs](#page-7-7).

• iso11992\_4

• iso14229\_1

• iso15031\_6

<span id="page-52-0"></span>**7.2.4.1.2 Groups**

<span id="page-52-3"></span>*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

chapter applies.

53 of 121

c*()*

• saeJ1939\_73

• saeJ2012\_da

Each DTC is stored in one of the supported event memories according to [\[](#page-51-6)

**[SWS\_DM\_00083] Event memory destination of an DTC** d The existence of [Di](#page-111-0)[agnosticTroubleCodeProps](#page-111-0).[memoryDestination](#page-112-1) shall assign all DTCs referencing this [DiagnosticTroubleCodeProps](#page-111-0) to the [event memory](#page-7-11) referenced by [DiagnosticTroubleCodeProps](#page-111-0).[memoryDestination](#page-112-1). c*[\(SRS\\_Diag\\_04150\)](#page-10-8)*

**[SWS\_DM\_CONSTR\_00084] Each DTC shall be assigned to an event memory destination** d The [DM](#page-6-2) shall only support [DTCs](#page-6-5) with a configured [DiagnosticTrou-](#page-111-0)

<span id="page-53-3"></span>**[SWS\_DM\_00072] Availability of diagnostic condition service interfaces** d The [DM](#page-6-2) shall provide a service interface DiagnosticCondition per configured [Diagnos-](#page-92-1)

[DiagnosticCondition](#page-92-1)s are configured in the role [DiagnosticEnableCondi](#page-96-2)[tionGroup](#page-96-2).[enableCondition](#page-97-2) or [DiagnosticStorageConditionGroup](#page-110-2).[stor-](#page-111-3)

**[SWS\_DM\_00073] Checking enable conditions after status reports** d In case the status of an [event](#page-7-4) is reported via the SetEventStatus method of the corresponding DiagnosticEvent service interface, the [DM](#page-6-2) shall check all enable conditions as-

[DiagnosticEnableCondition](#page-96-3)s are mapped to [DiagnosticEvent](#page-97-1)s by [Diag-](#page-99-3)

**[SWS\_DM\_00074] Unsatisfied enable conditions** d If any of the enable conditions mapped to the [event](#page-7-4) is not fulfilled, the [DM](#page-6-2) shall ignore SetEventStatus calls of the

<span id="page-53-6"></span>**[SWS\_DM\_00075] Fulfilled enable conditions** d If all of the enable conditions mapped to the [event](#page-7-4) are fulfilled, the [DM](#page-6-2) shall accept and process the SetEventStatus calls of the corresponding DiagnosticEvent service interface.

**[SWS\_DM\_00076] Checking storage conditions in case the storage of eventrelated data is triggered** d In case the storage of event related data is triggered according to the [DiagnosticCommonProps](#page-90-0).[memoryEntryStorageTrigger](#page-91-0) configuration parameter, the [DM](#page-6-2) shall check all storage conditions assigned to the event. c

[DiagnosticStorageCondition](#page-110-3)s are mapped to [DiagnosticEvent](#page-97-1)s by [Diag-](#page-99-4)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

corresponding DiagnosticEvent service interface. c*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

<span id="page-53-0"></span>**7.2.4.2 Destination**

<span id="page-53-1"></span>**7.2.4.3 Conditions**

<span id="page-53-4"></span>[ageCondition](#page-111-3).

<span id="page-53-7"></span>c*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

54 of 121

<span id="page-53-2"></span>[SWS\\_DM\\_00056\]](#page-51-6) and [\[SWS\\_DM\\_00057\]](#page-51-7).

[bleCodeProps](#page-111-0).[memoryDestination](#page-112-1). c*()*

[ticCondition](#page-92-1). c*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

signed to the event. c*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

<span id="page-53-5"></span>[nosticEventToEnableConditionGroupMapping](#page-99-3)s.

<span id="page-53-8"></span>[nosticEventToStorageConditionGroupMapping](#page-99-4)s.

**[SWS\_DM\_00077] Checking storage conditions in case the update of eventrelated data is triggered** d In case the update of event related data is triggered according to the [DiagnosticFreezeFrame](#page-100-2).[trigger](#page-101-2) or [DiagnosticExtended-](#page-100-3)[DataRecord](#page-100-3).[trigger](#page-100-4) configuration parameters, the [DM](#page-6-2) shall check all storage con-

<span id="page-54-2"></span>**[SWS\_DM\_00078] Unsatisfied storage conditions** d If any of the storage conditions mapped to the [event](#page-7-4) is not fulfilled, the [DM](#page-6-2) shall ignore event data storage and up-

<span id="page-54-3"></span>**[SWS\_DM\_00079] Fulfilled storage conditions** d If all of the storage conditions mapped to the [event](#page-7-4) are fulfilled, the [DM](#page-6-2) shall allow the storage or respectively update

<span id="page-54-4"></span>**[SWS\_DM\_00148] Persistent storage of event memory entries** d The [DM](#page-6-2) shall be able to persistently store [DTCs](#page-6-5) and DTC related data (corresponding environmental or

<span id="page-54-5"></span>**[SWS\_DM\_00149] DTC related data** d Memory entries shall be created with the fol-

• snapshot data if configured (at least one corresponding [DiagnosticTrouble-](#page-111-0)

• extended data if configured (at least one corresponding [DiagnosticTrouble-](#page-111-0)[CodeProps](#page-111-0).[extendedDataRecord](#page-112-3) reference exisits in the configuration)

<span id="page-54-6"></span>**[SWS\_DM\_00150] Primary trigger for event memory entry storage** d Creating and storing memory entries (incl. collecting DTC-related data) shall be triggered according to the [DiagnosticCommonProps](#page-90-0).[memoryEntryStorageTrigger](#page-91-0) configu-

Note that for updating snapshot record and extended data information record specific

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

configuration options are available. For details check the following sections.

[CodeProps](#page-111-0).[freezeFrame](#page-112-2) reference exisits in the configuration)

DM-internal data) into event memory entries. c*[\(SRS\\_Diag\\_04211\)](#page-13-6)*

ditions assigned to the event. c*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

of event related data. c*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

• optional administrative information.

<span id="page-54-1"></span>**7.2.4.4.1 Triggering for data storage**

ration parameter. c*[\(SRS\\_Diag\\_04211\)](#page-13-6)*

dates. c*[\(SRS\\_Diag\\_04192\)](#page-12-5)*

<span id="page-54-0"></span>**7.2.4.4 DTC related data**

• status of the DTC

c*[\(SRS\\_Diag\\_04211\)](#page-13-6)*

55 of 121

lowing content:

<span id="page-55-0"></span>**7.2.4.4.2 Storage of snapshot record data**

<span id="page-55-4"></span>respective snapshot records. c*[\(SRS\\_Diag\\_04205\)](#page-13-7)*

figuration parameter. c*[\(SRS\\_Diag\\_04205\)](#page-13-7)*

<span id="page-55-1"></span>**7.2.4.4.3 Storage of extended data**

entry. c*[\(SRS\\_Diag\\_04206\)](#page-13-8)*

<span id="page-55-7"></span>data records is configurable.

56 of 121

<span id="page-55-8"></span>each extended data record. c*[\(SRS\\_Diag\\_04206\)](#page-13-8)*

service interface DTCInformation. c*[\(SRS\\_Diag\\_04184\)](#page-11-6)*

*[\(SRS\\_Diag\\_04205\)](#page-13-7)*

<span id="page-55-5"></span>points in time.

<span id="page-55-3"></span>**[SWS\_DM\_00151] Snapshot record numeration** d In case [DiagnosticCommon-](#page-90-0)[Props](#page-90-0).[typeOfFreezeFrameRecordNumeration](#page-92-2) is set to calculated, snapshot records shall be numbered consecutively starting with 1 in their chronological order. If the parameter is set to configured, configured record numbers shall be used based on the [DiagnosticFreezeFrame](#page-100-2).[recordNumber](#page-100-5) configuration parameters of the

**[SWS\_DM\_00152] Number of snapshot records for a DTC** d In case [Diagnostic-](#page-90-0)[CommonProps](#page-90-0).[typeOfFreezeFrameRecordNumeration](#page-92-2) is set to calculated, the number of snapshot records the [DM](#page-6-2) is able to store for a [DTC](#page-6-5) shall be determined by the [DiagnosticTroubleCodeProps](#page-111-0).[maxNumberFreezeFrameRecords](#page-112-4) configuration parameter. In case [DiagnosticCommonProps](#page-90-0).[typeOfFreezeFrameRe](#page-92-2)[cordNumeration](#page-92-2) is set to configured, the number of snapshot records is determined by the number of [DiagnosticFreezeFrame](#page-100-2)s configured for a DTC. c

Note that different snapshot records represent different snapshots collected in different

**[SWS\_DM\_00153] Triggering for snapshot record storage** d The storage of the snapshot record shall be triggered by the [DiagnosticFreezeFrame](#page-100-2).[trigger](#page-101-2) con-

<span id="page-55-2"></span>**[SWS\_DM\_00273] Notification event upon [snapshot record](#page-7-14) updates** d After the DM has captured and stored a new snapshot record or overwritten an existing snapshot record with new data, the DM shall trigger the event SnapshotRecordChanged of the

<span id="page-55-6"></span>**[SWS\_DM\_00154] Number of extended data for a DTC** d The [DM](#page-6-2) shall store zero or one extended data for a [DTC](#page-6-5). Extended data consists of extended data records. If at least one [DiagnosticTroubleCodeProps](#page-111-0).[extendedDataRecord](#page-112-3) is configured for the corresponding DTC, the extended data shall be present in the event memory

Note that contrary to snapshot records, extended data records do not necessarily represent data collected in different points in time. Extended data consists of a configurable number of extended data records, which are all collected when the respective memory entry is created in the event memory. The update mechanism of extended

**[SWS\_DM\_00155] Extended data record numeration** d Extended data record numbers shall always be determined by the configuration. The [DiagnosticExtended-](#page-100-3)[DataRecord](#page-100-3).[recordNumber](#page-100-6) configuration parameter defines the record number for

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

**[SWS\_DM\_00156] Triggering for extended data record storage and updates** d When creating a new event memory entry, the [DM](#page-6-2) shall collect data for all configured extended data records and store them according to the [DiagnosticCommon-](#page-90-0)[Props](#page-90-0).[memoryEntryStorageTrigger](#page-91-0) trigger condition. Updating extended data records after being first stored, shall be configurable with the [DiagnosticExtended-](#page-100-3)[DataRecord](#page-100-3).[update](#page-100-7) configuration parameter. The DM shall support different update triggerings according to the [DiagnosticExtendedDataRecord](#page-100-3).[trigger](#page-100-4) configu-

<span id="page-56-8"></span>**[SWS\_DM\_00157] Snapshot record record data layout** d The data layout of snapshot records shall be configurable with the [DiagnosticTroubleCode-](#page-111-0)

Clearing a [DTC](#page-6-5) or a [DTC group](#page-7-7) is the ability of the [DM](#page-6-2) to reset the DTC status byte

**[SWS\_DM\_00116] Clearing a [DTC group](#page-7-7)** d When the DM is about to clear a [DTC](#page-7-7) [group](#page-7-7) is shall apply the same clear operation process as for a single [DTC](#page-6-5) on all the

<span id="page-56-4"></span>**[SWS\_DM\_00117] Clearing a DTC** d When the [DM](#page-6-2) is about to clear a [DTC](#page-6-5) it shall reset the event and UDS status bytes and clear the [snapshot records](#page-7-14) and [extended](#page-7-15)

The [DM](#page-6-2) supports more than one diagnostic clients as described in chapter [7.1.3.](#page-15-1) All configured clients can simultaneously send a ClearDTC diagnostic request. This chap-

**[SWS\_DM\_00144] Parallel clearing DTCs in different [DiagnosticMemoryDesti](#page-101-3)[nation](#page-101-3)** d The DM shall support parallel clearing of DTCs if the target of the clear DTC operation is a different [DiagnosticMemoryDestination](#page-101-3). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-56-6"></span>**[SWS\_DM\_00145] Allow only one simultaneous clear DTC operation for one [Di](#page-101-3)[agnosticMemoryDestination](#page-101-3)** d If a diagnostic client is clearing the DTCs of a [Di](#page-101-3)[agnosticMemoryDestination](#page-101-3) the DM shall lock the clear DTC operation for all other clients requesting to clear the DTCs of the same [DiagnosticMemoryDesti-](#page-101-3)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[Props](#page-111-0).[freezeFrameContent](#page-112-5) configuration class. c*[\(SRS\\_Diag\\_04189\)](#page-11-7)*

<span id="page-56-3"></span>and deleting DTC assigned snapshot records and extended data records.

[DTCs](#page-6-5) of the [DTC group](#page-7-7) which is cleared. c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-56-2"></span>**7.2.4.5.1 Locking of the DTC clearing process by an client**

[data records](#page-7-15) stored for this [DTC](#page-6-5). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-56-5"></span>ter describes the [DM](#page-6-2) behavior in this situations.

<span id="page-56-7"></span>[nation](#page-101-3). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

57 of 121

ration parameter. c*[\(SRS\\_Diag\\_04206\)](#page-13-8)*

<span id="page-56-1"></span>**7.2.4.5 Clearing DTCs**

<span id="page-56-0"></span>**7.2.4.4.4 Environmental data configuration**

**[SWS\_DM\_00146] Unlock clear DTC operation for one [DiagnosticMemoryDes](#page-101-3)[tination](#page-101-3)** d After the DM has finished the clear DTC operation, it shall unlock the clear DTC operation for this [DiagnosticMemoryDestination](#page-101-3). c*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

<span id="page-57-1"></span>**[SWS\_DM\_00147] Behavior while trying to clear DTCs on a locked [Diagnos](#page-101-3)[ticMemoryDestination](#page-101-3)** d If the DM is requested to clear DTCs of a [Diagnos](#page-101-3)[ticMemoryDestination](#page-101-3) and the DM has locked this [DiagnosticMemoryDesti](#page-101-3)[nation](#page-101-3) for clearing DTCs according to [\[SWS\\_DM\\_00144\]](#page-56-5), the DM shall refuse the second clear DTC operation and shall return a NRC 0x22 (ConditionsNotCorrect). c

In certain situations it is desirable to avoid that a [DTC](#page-6-5) is cleared from the fault memory

**[SWS\_DM\_00118] Event specific configuration to allow clearing of a DTC** d For all events having the [DiagnosticEvent](#page-97-1).[eventClearAllowed](#page-98-3) set to [requiresCall](#page-98-4)[backExecution](#page-98-4) the [DM](#page-6-2) shall provide internal information if an [event](#page-7-4) can be cleared

<span id="page-57-3"></span>**[SWS\_DM\_00119] Init value for events with clear allowed information** d Upon startup, the [DM](#page-6-2) shall set all events having an event specific information to get cleared

Please note that the DM has a different semantics in interpretation of [Diagnos](#page-97-1)[ticEvent](#page-97-1).[eventClearAllowed](#page-98-3). While Autosar Diagnostic Extract Template [\[6\]](#page-8-5) mentions a callback from the diagnostic management to the application, the DM provides an interface for the application and it is up to the application to call the [DM](#page-6-2) to allow the clearance of such an event. As by default the clear operation is forbidden for an event, the applications need to ensure that they allow the clearance of an event before

**[SWS\_DM\_00120] Description of application interface to control the clear event behavior** d If the interface SetClearAllowed is called the [DM](#page-6-2) shall use the value of the parameter IsClearAllowed as the new clear allowed state. A value of "false" will

**[SWS\_DM\_00125] Linking between event clear allowed and clearing a DTC** d If one [DiagnosticEventToTroubleCodeUdsMapping](#page-100-0) exists with [DiagnosticEvent-](#page-100-0)[ToTroubleCodeUdsMapping](#page-100-0).[diagnosticEvent](#page-100-8) referencing an event with configured allowance to clear a [DTC](#page-6-5), the [DM](#page-6-2) shall allow the clear the [DTC](#page-6-5) referenced by [Di](#page-100-0)[agnosticEventToTroubleCodeUdsMapping](#page-100-0).[troubleCodeUds](#page-100-1) by evaluating the

<span id="page-57-5"></span>The effect of a forbidden clear DTC operation is described in the requirements below:

**[SWS\_DM\_00123] Block status byte clearing during a clear DTC operation** [d](#page-100-0) If the DM is requested to clear a DTC and an [DiagnosticEventToTrou-](#page-100-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-57-6"></span>forbid, a value of "true" will allow a clear DTC operation. c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

according to [\[SWS\\_DM\\_00118\]](#page-57-2) to forbid the clearance. c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

<span id="page-57-2"></span>and an application can decide if a certain [DTC](#page-6-5) can be cleared or not.

*[\(SRS\\_Diag\\_04180\)](#page-11-0)*

or not. c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

58 of 121

<span id="page-57-0"></span>**7.2.4.5.2 Application permission to clear a DTC**

<span id="page-57-4"></span>a diagnostic clear DTC command is executed.

state of clear allow information. c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

[bleCodeUdsMapping](#page-100-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-57-4) and the event has [Diagnos](#page-97-1)[ticEvent](#page-97-1).[clearEventBehavior](#page-97-3) set to [noStatusByteChange](#page-89-3), the DM shall not

<span id="page-58-2"></span>**[SWS\_DM\_00124] Limited status byte clearing during a clear DTC operation** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrou](#page-100-0)[bleCodeUdsMapping](#page-100-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-57-4) and the event has [Diagnos](#page-97-1)[ticEvent](#page-97-1).[clearEventBehavior](#page-97-3) set to [onlyThisCycleAndReadiness](#page-90-3), the DM

**[SWS\_DM\_00121] Forbidden clearing of snapshot records and extended data records** d If the DM is requested to clear a DTC and an [DiagnosticEventToTrou](#page-100-0)[bleCodeUdsMapping](#page-100-0) exists with a mapping from this DTC to an event with a forbidden clear according to [\[SWS\\_DM\\_00120\]](#page-57-4), the DM shall leave all snapshot records and

Besides the UDS request ClearDiagnosticInformation according to [7.1.5.5.1](#page-29-0) the DM supports the use case that the fault memory is cleared by an application call. One of the use cases is clearing of user-defined fault memory for diagnostic implementation without the ISO 14229-1[\[1\]](#page-7-2) extension as described in chapter [7.1.5.5.1.](#page-29-0) This could be realized using a dedicated diagnostic routine service, whose application is in charge of

**[SWS\_DM\_00260] Singleton interface ClearDTC** d The DM shall support one single

**[SWS\_DM\_00262] Common semantic behavior for clear triggered via diagnostics or application** d The clear DTC operation itself is semantically identical, independent if triggered via diagnostic service or application method call. All requirements for clear

<span id="page-58-4"></span>**[SWS\_DM\_00261] Usage of ClearDTC** d If the method Clear of the interface ClearDTC is called, the DM shall clear the [DTC](#page-6-5) or [DTC group](#page-7-7) provided in the parameter DTC. The clear DTC shall clear the fault memory provided by the parameter

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

extended data records for this DTC unchanged. c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

change the event and DTC status byte. c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

shall set the event and DTC status bytes:

• Bit 5 TestFailedSinceLastClear

<span id="page-58-1"></span>to '0'. c*[\(SRS\\_Diag\\_04191\)](#page-11-1)*

<span id="page-58-3"></span>the clearing process.

59 of 121

• Bit 1 TestFailedThisOperationCycle

• Bit 4 TestNotCompletedSinceLastClear

• Bit 6 TestNotCompletedThisOperationCycle

<span id="page-58-0"></span>**7.2.4.5.3 DTC clearing triggered by application**

<span id="page-58-5"></span>instance of the ClearDTC interface. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

DTC apply in either case. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

<span id="page-58-6"></span>DTCOrigin. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

**[SWS\_DM\_00263] ClearDTC call on invalid DTC or DTCgroup** d If the method Clear of the interface ClearDTC is called and the parameter DTC has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-52-1) or configured DTC by [DiagnosticTroubleCodeUds](#page-112-0).[udsDtcValue](#page-113-0), the DM shall trigger the error

<span id="page-59-6"></span>**[SWS\_DM\_00264] ClearDTC call on invalid DTCOrigin** d If the method Clear of the interface ClearDTC is called and the parameter DTCOrigin has no matching configured [DiagnosticMemoryDestination](#page-101-3) exists, the DM shall trigger the error

**[SWS\_DM\_00265] ClearDTC called while another clear operation is in progress** d If the method Clear of the interface ClearDTC is called and another clear DTC operation is currently in progress for the selected DTCOrigin, the DM shall trigger the

<span id="page-59-8"></span>**[SWS\_DM\_00266] ClearDTC processing in case of memory errors** d If the method Clear of the interface ClearDTC is called and the DM detects physical memory errors and thus cannot guarantee that the clear operation was done succesfully, the DM shall

<span id="page-59-9"></span>**[SWS\_DM\_00267] Possible failure of ClearDTC** d If the method Clear of the interface ClearDTC is called and the clear operation fails due to the reasons according to

<span id="page-59-1"></span>**[SWS\_DM\_00237] Aging** d The [DM](#page-6-2) shall only support [aging](#page-6-14) for events if the corresponding [DiagnosticEvent](#page-97-1).[agingAllowed](#page-97-4) configuration parameter is set. c

**[SWS\_DM\_00238] Aging and healing** d If an indicator is configured for the corresponding event, the process of aging (counting of aging counter) shall be started only after the healing is completed ('warningIndicatorRequested' bit is set to 0). c

**[SWS\_DM\_00239] Aging counter** d The [DM](#page-6-2) shall support an aging counter for each

Note that this counter shall be available as internal data element of extended data or

**[SWS\_DM\_00240] Processing the aging counter** d The [DM](#page-6-2) shall only allow processing the aging counter if the related DTC is stored in the event memory and the status

<span id="page-59-5"></span>**[SWS\_DM\_00241] Aging cycle and threshold** d If [aging](#page-6-14) is supported for an event, the aging counter shall be calculated based on the [DiagnosticAging](#page-89-4).[thresh](#page-89-5)[old](#page-89-5) and [DiagnosticAging](#page-89-4).[agingCycle](#page-89-6) configuration parameters referenced by

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

[\[SWS\\_DM\\_00122\]](#page-28-6), the DM shall trigger the error FAILED. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

WRONG\_DTC for that method call. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

trigger the error MEMORY\_ERROR. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

<span id="page-59-7"></span>WRONG\_DTCORIGIN. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

error BUSY. c*[\(SRS\\_Diag\\_04194\)](#page-12-6)*

<span id="page-59-0"></span>**7.2.4.6 Aging**

<span id="page-59-2"></span>*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-59-3"></span>*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

<span id="page-59-4"></span>snapshot record.

60 of 121

event memory entry. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

is qualified as passed. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

the [DiagnosticTroubleCodeProps](#page-111-0).[aging](#page-111-4) configuration parameter of the DTC assigned to the event. The threshold defines the number of aging cycles in which the status was reported but not failed, this shall be calculated by the counter. After aging, the event memory entry shall be deleted (aged) from the event memory. c

**[SWS\_DM\_00242] Reoccurrence after aging** d The [DM](#page-6-2) shall handle the reoccurrence of unlearned events like new events, since they were previously deleted from the event

<span id="page-60-1"></span>**[SWS\_DM\_00243] Aging-related UDS status byte processing** d As a consequence of aging, the [DM](#page-6-2) shall set 'testFailedSinceLastClear' and 'confirmedDTC' status bits to

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-60-0"></span>*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

0. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

61 of 121

memory by aging. c*[\(SRS\\_Diag\\_04010\)](#page-10-4)*

The Autosar Diagnostic Extract Template [\[6\]](#page-8-5) is used for the DM configuration. By design this format is made as exchange format between the tools in the diagnostic workflow, in different steps data is added. To accommodate the fact that data is incomplete and refined in a later step, the DEXT allows most of the elements to be optional and added at a later point in time. However at the point in time, when the Autosar Diagnostic Extract Template [\[6\]](#page-8-5) is used to configure the DM, a certain minimum content is required. In this chapter a loose list of Autosar Diagnostic Extract Template [\[6\]](#page-8-5) constraints is given. The mentioned elements need to be present so that the DM can be configured. Also the reaction on such missing elements is implementation specific, it is stated that the DM will not be able to behave as described in the document. A possible but not mandatory reaction is to refuse the DM generation at all and forcing the user to

**[SWS\_DM\_CONSTR\_00168] Required operation cycles for diagnostic events** d Each [DiagnosticEvent](#page-97-1) requires exactly one [DiagnosticEventToOpera](#page-99-0)[tionCycleMapping](#page-99-0) referencing the [diagnosticEvent](#page-99-1) and one [DiagnosticOp-](#page-102-2)

**[SWS\_DM\_CONSTR\_00206] Supported format for data identifier for VIN-DataIdentifier** d A [DiagnosticDataIdentifier](#page-94-0) with [representsVin](#page-94-1) set to true, requires that it aggregates only one [DiagnosticParameter](#page-103-2) which itself aggregates

<span id="page-61-5"></span>**[SWS\_DM\_CONSTR\_00207] Required VINDataIdentifier** d If DoIP is used as transport protocol according to [\[SWS\\_DM\\_00005\]](#page-15-5) exactly one [DiagnosticDataIdenti-](#page-94-0)

According to [\[SWS\\_DM\\_00005\]](#page-15-5) the DoIP transport layer is always implemented and [\[SWS\\_DM\\_CONSTR\\_00207\]](#page-61-5) always applies. For completeness it is to mention that implementations without DoIP the presence of VINDataIdentifier is recommended, but

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

a [DiagnosticDataElement](#page-94-3) having a 17 byte uint8 array as [baseType](#page-116-0). c*()*

[fier](#page-94-0) with [representsVin](#page-94-1) set to true shall exist in the configuration. c*()*

<span id="page-61-0"></span>**7.3 Required Configuration**

provide complete data.

<span id="page-61-6"></span>[erationCycle](#page-102-2). c*()*

not mandatory.

62 of 121

<span id="page-61-1"></span>**8 API specification**

This chapter lists all types provided by the [DM](#page-6-2).

<span id="page-61-3"></span>**8.1.1 Diagnostic service management**

<span id="page-61-4"></span>**8.1.1.1 DiagnosticSessionType**

<span id="page-61-2"></span>**8.1 Type definitions**

session

programming session

extended diagnostic

system diagnostic session

Symbol and Value can be deduced from [DEXT](#page-6-15) Symbol = short-name of [DiagnosticSession](#page-109-0)

[DiagnosticSession](#page-109-0).[id](#page-109-1)

securityAccessType 0x01

securityAccessType 0x03 -

{DiagnosticDataElement} = short name of [Diagnos](#page-107-3)[ticSecurityLevel](#page-107-3)

requestSeed

Variation:

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Security-Level for

0x42 requestSeed.

0x02 UDS standardized

0x03 UDS standardized

session

Value =

0x04 UDS standardized safety

DEFAULT\_SESSION 0x01 UDS standardized default

0x7E

SEC\_LEV\_LOCKED 0x00 Security-Level for

— AUTOSAR CONFIDENTIAL —

0x01 - 0x20

*Name* DiagnosticSessionType

*Description* Represents valid values for Diagnostic Sessions

DIAGNOSTIC\_SESSION

configuration dependent 0x40 -

SAFETY\_SYSTEM\_ DIAGNOSTIC\_SESSION

*Description* Represents valid values for Security-Levels

{DiagnosticSecurityLevel}

SEC\_LEV\_

PROGRAMMING\_

SESSION

EXTENDED\_

*Derived from* Texttable, uint8

*Kind* Type

<span id="page-62-0"></span>**8.1.1.2 SecurityLevelType**

*Kind* Type

<span id="page-62-1"></span>**8.1.1.3 MetaInfoKeyType**

*Kind* Type

63 of 121

*Name* MetaInfoKeyType

*Derived from* Texttable, uint8

*Name* Security-Level Type

*Derived from* Texttable, uint8

*Range*

*Description* Represents the predefined/valid keys, which are available within the

optional MetaInfo the DM provides in service processor calls.

SA 0x00 UDS Source Address from

TA 0x01 UDS Target Address to

REQUEST\_TYPE 0x02 Indicator whether request is

SESSION 0x03 Key for current session in

— AUTOSAR CONFIDENTIAL —

64 of 121

AUTOSAR AP Release 17-03

which the diagnostic

form of UDS source address in hex. For example tester SA of decimal 240 will have the stringified value "F0"

which the diagnostic

form of UDS source address in hex. For

functional or physical addressed. The value in the MetaInf Map for this key, will be either "PHYS" or

which this diagnostic request gets dispatched. The value in the MetaInf Map for this key, will be a stringified form of the id used for the session (see [DiagnosticSession](#page-109-0)) in hex. For example the default session is

standardized by the ISO with decimal value of 1. So in case the request is currently executed within default session, the value of will have the stringified

value "3B"

"FUNC".

value "1"

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

request has been sent. The value in the MetaInf Map for this key, will be a stringified

example TA of decimal 59 will have the stringified

request has been sent. The value in the MetaInf Map for this key, will be a stringified

SECURITY\_LEVEL 0x04 Key for current

SUPP\_POS\_RESP 0x05 Key for the flag, whether

PROTOCOL\_ID 0x06 Key for the ID of the

— AUTOSAR CONFIDENTIAL —

65 of 121

AUTOSAR AP Release 17-03

security-level in which this diagnostic request gets dispatched. The value in the MetaInf Map for this key, will be the short-name used for the security-level (see [DiagnosticSecu](#page-107-3)[rityLevel](#page-107-3)). If there is NO security-level assigned to the current request, the value is an empty string.

positive response shall be suppressed for current request. The value in the MetaInf Map for this key, will be the either "TRUE" or

[Diagnostic Protocol](#page-6-4) to which the current request is assigned. The value in the MetaInf Map for this key, will be the stringified decimal representation of

"FLASE"

the protocol ID.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DOIP\_LOCAL\_IP 0x07 Key for the local IP address

DOIP\_LOCAL\_PORT 0x08 Key for the local port

— AUTOSAR CONFIDENTIAL —

66 of 121

AUTOSAR AP Release 17-03

on which the current request gets received in case of DoIP is used as UDS transport layer (this might be of interest in case the ECU is multi-homed

and could receive diagnostic requests via DoIP on different

RFC 4291)

number on which the current request gets

the port number.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

received in case of DoIP is used as UDS transport layer. The value in the MetaInf Map for this key, will be the stringified decimal representation of

interfaces). The value in the MetaInf Map for this key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts separated with ":" according to section 2.2 of

DOIP\_REMOTE\_IP 0x09 Key for the remote IP

DOIP\_REMOTE\_PORT 0x0A Key for the remote port

*Derived from* Map<key=MetaInfoKeyType, value=variable-length-string> *Description* Meta-Inf map, which contains key-value pairs according to

*Description* Represents UDS Error Codes, which can be returned by the external

— AUTOSAR CONFIDENTIAL —

MetaInfoKeyType (see [8.1.1.3\)](#page-62-1)

<span id="page-66-0"></span>**8.1.1.4 MetaInfoType**

*Kind* Type

*Kind* Type

67 of 121

*Name* MetaInfoType

<span id="page-66-1"></span>**8.1.1.5 UDSResponseCodeType**

*Derived from* Texttable, uint8

*Name* UDSResponseCodeType

service processor.

*Range*

AUTOSAR AP Release 17-03

address on which the current request gets

RFC 4291)

number on which the current request gets

the port number.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

received in case of DoIP is used as UDS transport layer. The value in the MetaInf Map for this key, will be the stringified decimal representation of

received in case of DoIP is used as UDS transport layer. The value in the MetaInf Map for this key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts separated with ":" according to section 2.2 of

0x13 According to ISO.

0x25 According to ISO.

0x26 According to ISO.

0x72 According to ISO.

0x7E According to ISO.

0x7F According to ISO.

sent out successfully

been sent out successfully

been sent out successfully

been sent out successfully

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

GeneralReject 0x10 According to ISO. ServiceNotSupported 0x11 According to ISO. SubfunctionNotSupported 0x12 According to ISO.

BusyRepeatRequest 0x21 According to ISO. ConditionsNotCorrect 0x22 According to ISO. RequestSequenceError 0x24 According to ISO.

RequestOutOfRange 0x31 According to ISO. SecurityAccessDenied 0x33 According to ISO.

*Description* Represents UDS Error Codes, which can be returned by the external

— AUTOSAR CONFIDENTIAL —

RES\_POS\_OK 0x00 Positive response has been

RES\_POS\_NOT\_OK 0x01 Positive response has not

RES\_NEG\_NOT\_OK 0x03 Negative response has not

RES\_NEG\_OK 0x02 Negative response has

IncorrectMessageLength

NoResponseFromSubnet

FailurePreventsExecutionOf

OrInvalidFormat

*Range*

Component

Failure

<span id="page-67-0"></span>**8.1.1.6 ConfirmationStatusType**

*Derived from* Texttable, uint8

*Kind* Type

<span id="page-67-1"></span>**8.1.1.7 ProtocolType**

*Kind* Type

*Name* ProtocolType

*Derived from* Texttable, uint8

*Range*

68 of 121

*Name* UDSResponseCodeType

RequestedAction

InActiveSession

GeneralProgramming

ServiceNotSupported InActiveSession

service processor.

SubFunctionNotSupported

1

15

UDS\_ON\_IP 0x05 Protocol according to ISO

SUPPLIER\_PROTOCOL\_1 0xF0 Supplier-

SUPPLIER\_PROTOCOL\_15 0xFE Supplier-

*Name Type Description*

ProtocolType Protocol

Session Diagnostic

SecurityLevel Security

*Description* Represents the status information reported by [AAs](#page-6-11) being relevant for

— AUTOSAR CONFIDENTIAL —

ProtocolID uint8 Identifier assigned by DM

Type

Session Type

Level Type

SourceAddress uint16 SourceAddress [SA](#page-6-9) of tester

... ... ...

*Description* Represents the type of a Diagnostic Protocol.

*Description* Represents the status of an Active Protocol

*Range*

<span id="page-68-0"></span>**8.1.1.8 ProtocolStatusType**

*Kind* Struct

*Members*

*Name* ProtocolStatusType

<span id="page-68-1"></span>**8.1.2 Event memory management**

*Name* EventStatusType

error monitoring.

<span id="page-68-2"></span>**8.1.2.1 EventStatusType**

*Kind* Type *Derived from* uint8

69 of 121

AUTOSAR AP Release 17-03

14229-1[\[1\]](#page-7-2), ISO14229-5 [\[7\]](#page-8-6)

specific/proprietary protocol

specific/proprietary protocol

for this protocol. Needed for APIs to preempt/control

Diagnostic Session, which this Active Protocol is

Security-Level in which this Active Protocol is currently.

currently active on this

Type of the protocol

a protocol.

currently in.

protocol

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

and ISO 13400-2 [\[8\]](#page-8-7)

PASSED 0x00 Monitor reports qualified

*Range*

<span id="page-69-0"></span>**8.1.2.2 InitMonitorReasonType**

*Kind* Type *Derived from* uint8

*Range*

*Name* InitMonitorReasonType

<span id="page-69-1"></span>**8.1.2.3 DebounceResetStatusType**

*Kind* Type *Derived from* uint8

70 of 121

*Name* DebounceResetStatusType

reinitialization.

FAILED 0x01 Monitor reports qualified

PREPASSED 0x02 Monitor reports qualified

PREFAILED 0x03 Monitor reports qualified

0x05- 0xFF

CLEAR 0x01 Event was cleared and all

REENABLED 0x03 Enable conditions or DTC

0x00 0x05- 0xFF

RESTART 0x02 Operation cycle of the

STORAGEREENABLED 0x04 Storage condition

*Description* Represents the information describing the reason of monitor

*Description* Represents possible control options performed on an internal

— AUTOSAR CONFIDENTIAL —

debounce counter/timer.

FDCTHRESHOLDREACHED 0x04 Monitor triggers the storage

AUTOSAR AP Release 17-03

test result passed.

test result failed.

test result pre-passed.

test result pre-failed.

threshold).

reserved

are reset.

reenabled.

reserved

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

of ExtendedDataRecords and FreezeFrames (if the triggering condition is connected to this

internal values and states

event was (re-)started.

settings re-enabled.

reserved

cycle.

reserved

the primary memory

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

Event information located in the user-defined memory

FREEZE 0x00 Freeze the internal

*Range*

*Range*

*Range*

71 of 121

<span id="page-70-0"></span>**8.1.2.4 OperationCycleStateType**

*Kind* Type *Derived from* uint8

<span id="page-70-1"></span>**8.1.2.5 DTCOriginType**

*Kind* Type *Derived from* uint16

<span id="page-70-2"></span>**8.1.2.6 IndicatorStatusType**

*Kind* Type *Derived from* uint8

*Name* IndicatorStatusType

DM-internally.

*Name* DTCOriginType

*Name* OperationCycleStateType

*Description* Represents the state information of operation cycles.

*Description* Represents different memory locations used for storing DTCs and

USERDEFINED<Name> 0x0100-

*Description* Represents different modes of abstract indicators handled

— AUTOSAR CONFIDENTIAL —

related environmental data.

RESET 0x01 Reset the internal

0x02- 0xFF

START 0x00 Start/restart the operation

END 0x01 End the operation cycle.

0x02- 0xFF

PRIMARY 0x0001 Event information located in

0x01FF

AUTOSAR AP Release 17-03

debounce counter/timer.

debounce counter/timer.

mode

mode

OFF 0x00 Indicator off mode

*Range*

<span id="page-71-0"></span>**8.1.2.7 ClearFailedReasonType**

*Kind* Type *Derived from* uint8

<span id="page-71-1"></span>**8.1.2.8 UdsStatusByteType**

*Kind* Bitfield *Derived from* uint8 *Lower limit* 0x00 *Lower limit* 0xFF

72 of 121

*Name* UdsStatusByteType

*Range*

*Name* ClearFailedReasonType

CONTINUOUS 0x01 Indicator continuously on

BLINKING 0x02 Indicator blinking mode BLINK\_CONT 0x03 Indicator blinking or

SLOW\_FLASH 0x04 Indicator slow flashing

SHORT 0x07 Indicator short mode

*Description* Represents the reason why processing a clear request failed.

FAST\_FLASH 0x05 Indicator fast flashing mode ON\_DEMAND 0x06 Indicator on-demand mode

FAILED 0x03 Failed to clear the DTC due

BUSY 0x05 DTC not cleared, as

MEMORY\_ERROR 0x06 An error occurred during

WRONG\_DTCORIGIN 0x09 Wrong DTC origin

individual meaning. The bit is set to 1 when the condition holds. For example, if the 2nd bit (0x02) is set to 1, this means that the test failed this operation cycle. If the bit is set to 0, it has not yet failed this cycle.

*Description* Represents the UDS status byte value. In this data-type each bit has an

— AUTOSAR CONFIDENTIAL —

WRONG\_DTC 0x08 DTC value does not exist in

AUTOSAR AP Release 17-03

continuously on mode

to any other reason

retry later

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

another clearing process is in progress. The caller can

erasing a memory location

the current configuration

*Kind Name Mask Description* bit TF 0x01 bit0: TestFailed

*Elements*

<span id="page-72-0"></span>**8.1.2.9 UdsStatusByteChangedType**

<span id="page-72-1"></span>**8.1.2.10 SnapshotDataInfoType**

*Kind* Struct

*Name* SnapshotDataInfoType

*Kind* Struct

*Members*

73 of 121

*Name* UdsStatusByteChangedType

status byte transitions.

bit TFTOC 0x02 bit1: TestFailedThisOp-

bit TFSLC 0x20 bit5: TestFailedSince-

bit TNCTOC 0x40 bit6: TestNotComplet-

bit WIR 0x80 bit7: WarningIndicator-

*Description* This data structure contains the relevant information in case of UDS

*Description* Represents the contents of a snapshot data element with a

— AUTOSAR CONFIDENTIAL —

[snapshot record](#page-7-14).

*Name Type Description*

UdsStatusByteOld UdsStatusByteType Status byte value

UdsStatusByteNew UdsStatusByteType Status byte value after

bit PDTC 0x04 bit2: PendingDTC bit CDTC 0x08 bit3: ConfirmedDTC bit TNCSLC 0x10 bit4: TestNotComplet-

AUTOSAR AP Release 17-03

erationCycle

LastClear

Requested

edSinceLastClear

edThisOperationCycle

before the status

the status change

change

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Name Type Description*

*Name Type Description*

SnapshotRecordNumber uint8 Identifies the snapshot

size array of Snapshot-DataInfoType

Data Variable

*Description* Represents the contents of a [snapshot record](#page-7-14).

SnapshotDataElements Variable

This chapter lists all provided and required service interfaces of the [DM](#page-6-2).

<span id="page-73-0"></span>**8.1.2.11 SnapshotDataRecordType**

*Kind* Struct

<span id="page-73-1"></span>**8.2 Service Interfaces**

<span id="page-73-4"></span>**8.2.1.1.1 DiagnosticStatus**

<span id="page-73-5"></span>**8.2.1.1.1.1 Fields**

74 of 121

<span id="page-73-2"></span>**8.2.1 Diagnostic service management**

*Name* CurrentActiveProtocols

*Description* Contains all currently [Active Protocol](#page-6-8)s

— AUTOSAR CONFIDENTIAL —

<span id="page-73-3"></span>**8.2.1.1 Provided Service Interfaces**

*Name* SnapshotDataRecordType

DataIdentifier uint16 Data identifier assigned to

size array of uint8

AUTOSAR AP Release 17-03

this snapshot data info element. This value of this [DID](#page-6-7) identifies the data and the content of the snapshot

Contains the snapshot data

record number assigned to the [snapshot record](#page-7-14).

Contains the snapshot data identifiers and the snapshot data of the [snapshot](#page-7-14)

[record](#page-7-14).

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

data stored.

of the [DID](#page-6-7).

*Description* ID of an [Active](#page-6-8)

*Type* uint8

*Direction* IN

**[SWS\_DM\_00054] Generic UDS Service Interface** d The service interface **GenericUDSService** is expected by the DM in case an external diagnostic service processor

Fully generic here means, that the DM hands over the entire UDS payload after the SI entirely as a byte array to the service processor as one IN-param and expects to get

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

has been configured, which provides the fully generic UDS SID. c*()*

back the entire response data as one OUT-param.

*Description* generic service processing method

*Type* Array of ProtocolStatusType

*HasGetter* yes *HasSetter* no *HasNotifier* yes

*Name* CancelProtocol

*Parameters* ProtocolID

*Description* Cancel an Active Protocol

<span id="page-74-1"></span>**8.2.1.2 Required Service Interfaces**

<span id="page-74-2"></span>**8.2.1.2.1 GenericUDSService**

<span id="page-74-3"></span>**8.2.1.2.1.1 Methods**

75 of 121

*Name* Service

<span id="page-74-0"></span>**8.2.1.1.1.2 Methods**

AUTOSAR AP Release 17-03

[Protocol](#page-6-8), which shall be cancelled. Current Active Protocols can be discovered by field CurrentActivePro-

tocols (see [8.2.1.1.1.1\)](#page-73-5)

*Description* Service Identifier of the

*Description* complete UDS request

*Type* variable size array of uint8

*Type* variable size array of uint8

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

UDSResponseCodeType (see [8.1.1.5\)](#page-66-1)

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

request

[8.1.1.4\)](#page-66-0)

*Description* complete UDS response

per ISO).

request

[8.1.1.4\)](#page-66-0)

*Type* uint8

*Direction* IN

*Direction* IN

*Direction* OUT

*Direction* IN

*Direction* IN

UDSServiceFailed errorContext of UDSServiceFailed is of Type

implementation, that the result will not be used by the DM anymore,

*Description* Cancel execution of diagnostic service. It is a sign to the service

**[SWS\_DM\_00081] Routine Service Interface** d The service interface **RoutineService** is expected by the DM in case an external diagnostic service processor has been configured, which provides the implementation for a certain UDS Routine Identifier.

— AUTOSAR CONFIDENTIAL —

because the protocol has been cancelled.

SID

*Parameters*

*Possible ApplicationErrors*

*Name* Cancel

<span id="page-75-0"></span>**8.2.1.2.2 RoutineService**

<span id="page-75-1"></span>**8.2.1.2.2.1 Methods**

76 of 121

requestData

responseData

metaInfo

metaInfo

(see [DiagnosticRoutine](#page-105-4) element from [DEXT](#page-6-15)). c*()*

UDS request

after the SID.

AUTOSAR AP Release 17-03

data directly starting

data (data-parameter as

*Description* IN-Parameter of the start

to

*Type* DataType according to

*Variation* {DiagnosticDataElement}

ment}

*Description* OUT-Parameter of the

*Type* DataType according to

*Variation* {DiagnosticDataElement}

ment}

request

[8.1.1.4\)](#page-66-0)

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

UDSResponseCodeType (see [8.1.1.5\)](#page-66-1)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Direction* IN

*Direction* OUT

*Direction* IN

UDSServiceFailed errorContext of UDSServiceFailed is of Type

*Description* Called for sub-function request results of a routine if configured (see

— AUTOSAR CONFIDENTIAL —

[DiagnosticRoutine](#page-105-4))

*Name* Start

*Parameters*

*Description* Called for sub-function start of a routine if configured (see

[DiagnosticRoutine](#page-105-4))

Req\_{Diagnostic-DataElement}

Resp\_{Diagnostic-DataElement}

metaInfo

*Name* RequestResults

*Possible ApplicationErrors*

77 of 121

AUTOSAR AP Release 17-03

sub-function according

[DiagnosticRoutine](#page-105-4)

= {DiagnosticRoutine/start/request/dataEle-

start sub-function according to

[DiagnosticRoutine](#page-105-4)

= {DiagnosticRoutine/start/response/dataEle-

{DiagnosticDataElement}.swDataDefProps

{DiagnosticDataElement}.swDataDefProps

*Description* OUT-Parameter of the

Resp\_{Diagnostic-DataElement}

metaInfo

*Parameters*

*Possible ApplicationErrors*

78 of 121

*Name* Stop

to

*Type* DataType according to

*Variation* {DiagnosticDataElement}

request

[8.1.1.4\)](#page-66-0)

*Direction* OUT

*Direction* IN

UDSServiceFailed errorContext of UDSServiceFailed is of Type

*Description* Called for sub-function stop of a routine if configured (see

— AUTOSAR CONFIDENTIAL —

[DiagnosticRoutine](#page-105-4))

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

UDSResponseCodeType (see [8.1.1.5\)](#page-66-1)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

dataElement}

AUTOSAR AP Release 17-03

sub-function according

[DiagnosticRoutine](#page-105-4)

= {DiagnosticRoutine/requestResult/response/-

{DiagnosticDataElement}.swDataDefProps

request result

*Description* IN-Parameter of the stop

to

Req\_{Diagnostic-DataElement}

*Parameters*

Resp\_{Diagnostic-DataElement}

metaInfo

cancelled.

metaInfo

*Possible ApplicationErrors*

79 of 121

*Name* Cancel

*Type* DataType according to

*Variation* {DiagnosticDataElement}

*Description* OUT-Parameter of the

*Type* DataType according to

*Variation* {DiagnosticDataElement}

request

[8.1.1.4\)](#page-66-0)

*Direction* IN

*Direction* OUT

*Direction* IN

UDSServiceFailed errorContext of UDSServiceFailed is of Type

cancellation). It is a sign to the service implementation, that the result will not be used by the DM anymore, because the protocol has been

*Direction* IN

*Description* Cancel execution of diagnostic service (caused by protocol

— AUTOSAR CONFIDENTIAL —

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

UDSResponseCodeType (see [8.1.1.5\)](#page-66-1)

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

request

[8.1.1.4\)](#page-66-0)

AUTOSAR AP Release 17-03

sub-function according

[DiagnosticRoutine](#page-105-4)

{DiagnosticDataElement}.swDataDefProps

= {DiagnosticRoutine/stop/request/ dataElement}

stop sub-function according to

[DiagnosticRoutine](#page-105-4)

{DiagnosticDataElement}.swDataDefProps

= {DiagnosticRoutine/stop/response/-

dataElement}

**[SWS\_DM\_00093] Service Validation Interface** d The following service interface **ServiceValidation** is expected by the DM from configured manufacturer/supplier notifica-

*Description* This method is called by DM on a configured manufacturer/supplier

ckeck whether processing shall proceed or not.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

notification handler, when a diagnostic request has been received, to

<span id="page-79-0"></span>**8.2.1.2.3 ServiceValidation**

tion handlers. c*()*

80 of 121

<span id="page-79-1"></span>**8.2.1.2.3.1 Methods**

*Name* Validate

*Description* DM internal technical

requestHandle

*Parameters*

request

metaInfo

accept

*Name* Confirmation

81 of 121

negResponseCode

AUTOSAR AP Release 17-03

key, which identifies the request. This is needed to allow the implementer

of the method to unambiguously match request and following confirmation, which belong together. I.e. the upcoming confirmation, which belongs to this request has to be called with the same value of

this parameter.

*Description* full UDS request starting with SID. *Type* variable-length-array of uint8

request

[8.1.1.4\)](#page-66-0)

request is

accepted. *Type* UDSResponseCodeType

(see [8.1.1.5\)](#page-66-1)

allowed/accepted (TRUE) or not (FALSE)

response code, in case the request is not

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

*Description* Flag, whether this

*Description* UDS specific negative

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Type* uint16

*Direction* IN

*Direction* IN

*Direction* IN

*Type* boolean

*Direction* OUT

*Direction* OUT

notification handler, when a diagnostic request has been finished, to

*Description* This method is called by DM on a configured manufacturer/supplier

— AUTOSAR CONFIDENTIAL —

notify the handler about the outcome.

*Description* DM internal technical

*Description* status/outcome of the

*Type* ConfirmationStatusType

request

[8.1.1.4\)](#page-66-0)

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

(see [8.1.1.6\)](#page-67-0)

*Type* uint16

*Direction* IN

*Direction* IN

*Direction* IN

**[SWS\_DM\_00094] Data Services Interface** d The following service interface **DataService** is expected by the DM in case an external diagnostic service processor has been configured, which provides the implementation for a certain DataIdentifier (see [Diag-](#page-93-5)

*Description* Called for RDBI (0x22) of a DataIdentifier if configured (see

[DiagnosticDataByIdentifier](#page-93-5) respectively [DiagnosticReadDataByIdentifier](#page-104-1)).

— AUTOSAR CONFIDENTIAL —

requestHandle

*Parameters*

status

metaInfo

[nosticDataByIdentifier](#page-93-5) element from [DEXT](#page-6-15)) c*()*

<span id="page-81-0"></span>**8.2.1.2.4 DataService**

<span id="page-81-1"></span>**8.2.1.2.4.1 Methods**

82 of 121

*Name* Read

AUTOSAR AP Release 17-03

key, which identifies the request. This is needed to allow the implementer

of the method to unambiguously match request and following confirmation, which belong together.

service processing.

*Description* [MetaInfo](#page-6-16) of the

metaInfo

DataRecord\_{Diagnos-

*Description* Called for WDBI (0x2E) of a DataIdentifier if configured (see

[DiagnosticDataByIdentifier](#page-93-5) respectively [DiagnosticWriteDataByIdentifier](#page-113-1)).

ticDataElement}

*Parameters*

*Possible ApplicationErrors*

*Parameters*

*Possible ApplicationErrors*

83 of 121

*Name* Cancel

*Name* Write

metaInfo

DataRecord\_{Diagnos-

ticDataElement}

*Type* MetaInfoType (see

*Description* DataRecord

*Direction* IN

*Direction* OUT

*Direction* IN

*Direction* IN

UDSServiceFailed errorContext of UDSServiceFailed is of Type

— AUTOSAR CONFIDENTIAL —

UDSServiceFailed errorContext of UDSServiceFailed is of Type

request

[8.1.1.4\)](#page-66-0)

*Type* DataType according to

*Variation* {DiagnosticDataElement}

UDSResponseCodeType (see [8.1.1.5\)](#page-66-1)

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

*Description* DataRecord

request

[8.1.1.4\)](#page-66-0)

*Type* DataType according to

*Variation* {DiagnosticDataElement}

UDSResponseCodeType (see [8.1.1.5\)](#page-66-1)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

corresponding to the

{DiagnosticDataElement}.swDataDefProps

fier/dataElement/ dataElement}

= {DiagnosticDataIdenti-

DataIdentifier

AUTOSAR AP Release 17-03

corresponding to the

{DiagnosticDataElement}.swDataDefProps

fier/dataElement/ dataElement}

= {DiagnosticDataIdenti-

DataIdentifier

*Description* [MetaInfo](#page-6-16) of the

*Type* MetaInfoType (see

request

[8.1.1.4\)](#page-66-0)

*Description* Status of the event to be set *Type* EventStatusType

*Description* Determines whether the

Dem-internal debounce counter/ timer shall be

frozen or reset

*Type* DebounceResetStatusType

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

cancellation). It is a sign to the service implementation, that the result will not be used by the DM anymore, because the protocol has been

*Direction* IN

*Direction* IN

*Direction* IN

*Description* Cancel execution of diagnostic service (caused by protocol

This service interface is created based on the classic DiagnosticMonitor and Diagnos-

ticInfo interfaces. This SI shall be instantiated per configured diagnostic event.

*Description* Freezes or resets the Dem-internal debounce counter/ timer.

— AUTOSAR CONFIDENTIAL —

*Description* Reports monitor status information of an event.

cancelled.

metaInfo

<span id="page-83-0"></span>**8.2.2 Event memory management**

*Name* SetEventStatus

*Name* ResetEventStatus

*Description* Resets the event failed status.

*Name* ResetEventDebounceStatus

*Description* Returns the DTC related to the event

*Parameters* DebounceResetStatus

*Name* GetDTCOfEvent

*Parameters* EventStatus

<span id="page-83-1"></span>**8.2.2.1 DiagnosticEvent**

<span id="page-83-2"></span>**8.2.2.1.1 Methods**

*Parameters* -

84 of 121

*Type* uint32

*Type* boolean

*Direction* IN

This service interface encapsulates event-specific notifications. It is instantiated per

*Description* Event-specific notification about diagnostic event status changes.

*Description* Event-specific notification for monitors about clearing, operation

This service interface provides the status of an indicator. It is instantiated per config-

— AUTOSAR CONFIDENTIAL —

cycle restart or enable/storage condition reenabling

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Direction* OUT

*Parameters* DTCOfEvent

*Name* SetClearAllowed

*Parameters* IsClearAllowed

<span id="page-84-0"></span>**8.2.2.2 DiagnosticEventNotification**

*Name* CurrentEventStatus

*Type* UdsStatusByteType

*Name* EventStatusChanged

*Type* InitMonitorReasonType

*Name* InitMonitor

<span id="page-84-3"></span>**8.2.2.3 IndicatorStatus**

ured indicator.

85 of 121

*Type* UdsStatusByteChangedType

*Description* Contains the current status of an event.

configured diagnostic event.

*HasGetter* yes *HasSetter* no *HasNotifier* yes

<span id="page-84-1"></span>**8.2.2.2.1 Fields**

<span id="page-84-2"></span>**8.2.2.2.2 Events**

*Description* Sets the clear allowance flag for the event

*Description* DTC related to the event

*Description* Sets whether clearing

AUTOSAR AP Release 17-03

the event is allowed

*Description* DTC/DTC group to be cleared

*Description* Origin from which the

*Type* DTCOriginType

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

DTC is to be cleared

*Type* uint32

*Direction* IN

*Direction* IN

— AUTOSAR CONFIDENTIAL —

<span id="page-85-0"></span>**8.2.2.3.1 Fields**

*Name* IndicatorStatus

*HasGetter* yes *HasSetter* no *HasNotifier* yes

<span id="page-85-1"></span>**8.2.2.4 OperationCycle**

*HasGetter* yes *HasSetter* yes *HasNotifier* yes

cycle.

<span id="page-85-2"></span>**8.2.2.4.1 Fields**

<span id="page-85-3"></span>**8.2.2.5 ClearDTC**

<span id="page-85-4"></span>**8.2.2.5.1 Methods**

*Parameters*

86 of 121

*Name* Clear

*Type* IndicatorStatusType

*Name* OperationCycleState

*Type* OperationCycleStateType

*Description* Clears a DTC or a group of DTCs.

DTCOrigin

DTC

*Description* Contains the state of an operation cycle.

This service interface enables clearing a DTC or a group of DTCs.

*Description* Contains the status of an indicator.

This service interface provides the capability to set or get the state of an operation cycle or get informed about its state changes. It is instantiated per configured operation

ClearFailedReasonType (see [8.1.2.7\)](#page-71-0)

ClearFailed errorContext of ClearFailed is of type

This service interface provides information about DTC status and data and their

*Description* Notification about snapshot record status changes. The event is

This service interface enables getting a storage or enable condition. It is instantiated

— AUTOSAR CONFIDENTIAL —

triggered, whenever a [snapshot record](#page-7-14) is captured and initially stored or an existing [snapshot record](#page-7-14) is overwritten with new

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Possible ApplicationErrors*

<span id="page-86-1"></span>**8.2.2.6.1 Fields**

<span id="page-86-2"></span>**8.2.2.6.2 Events**

<span id="page-86-0"></span>**8.2.2.6 DTCInformation**

*HasGetter* yes *HasSetter* no *HasNotifier* yes

changes. It is instantiated per configured DTC.

*Name* CurrentDTCStatus

*Type* UdsStatusByteType

*Name* DTCStatusChanged

*Description* Contains the status of the DTC.

*Description* Notification about DTC status changes

data value.

*Type* UdsStatusByteChangedType

*Name* SnapshotRecordChanged

*Type* SnapshotDataRecordType

<span id="page-86-3"></span>**8.2.2.7 DiagnosticCondition**

<span id="page-86-4"></span>**8.2.2.7.1 Methods**

87 of 121

on a per configured condition basis.

*Name* SetCondition

*Description* Sets the condition state.

*Type* boolean

*Direction* IN

In general, this chapter defines the configuration of the DM and the effects on the DM behaviour. The configuration is realized entirely using the Autosar Diagnostic Extract

*Note* This meta-class represents the ability to indicate that the counter-based debounce algorithm shall be used by the DEM for this diagnostic monitor.

*Base* ARObject, DiagEventDebounceAlgorithm, [Identifiable,](#page-113-2) MultilanguageReferrable,

This is related to set the ECUC choice container DemDebounceAlgorithmClass to

Integer 0..1 attr Threshold to allocate an event memory entry and

Integer 1 attr This value shall be taken to decrement the internal debounce counter.

Integer 1 attr This value shall be taken to increment the internal debounce counter.

Boolean 1 attr This value activates or deactivates the counter

Boolean 1 attr This value activates or deactivates the counter jump-up behavior.

— AUTOSAR CONFIDENTIAL —

Integer 1 attr This value represents the initial value of the

jump-down behavior.

Integer 1 attr This value defines the event-specific limit that

<span id="page-87-3"></span>to capture the Freeze Frame.

indicates the "failed" counter status.

internal debounce counter if the counting direction changes from incrementing to decrementing.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Parameters* ConditionFulfilled

<span id="page-87-0"></span>**9 Sequence diagrams**

Template [\[6\]](#page-8-5).

counterBa sedFdcThr esholdStor ageValue

<span id="page-87-6"></span>counterDe crementSt epSize

<span id="page-87-5"></span>counterFail edThreshol

<span id="page-87-4"></span>counterIncr ementStep Size

<span id="page-87-8"></span>counterJu mpDown

<span id="page-87-9"></span>counterJu mpDownV alue

<span id="page-87-7"></span>counterJu mpUp

88 of 121

d

<span id="page-87-1"></span>**10 Configuration specification**

<span id="page-87-2"></span>**A Mentioned Class Tables**

Referrable

*Class* **DiagEventDebounceCounterBased**

DemDebounceCounterBased.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Description* Determines whether the

AUTOSAR AP Release 17-03

condition is fulfilled

internal debounce counter if the counting direction changes from decrementing to incrementing.

<span id="page-88-5"></span>indicates the "passed" counter status.

Integer 1 attr This value represents the initial value of the

Integer 1 attr This value defines the event-specific limit that

This is related to set the EcuC choice container DemDebounceAlgorithmClass to

TimeValue 0..1 attr Threshold to allocate an event memory entry and

TimeValue 1 attr This value represents the event-specific delay

TimeValue 1 attr This value represents the event-specific delay

**Table A.2: DiagEventDebounceTimeBased**

In other words, this meta-class acts as a mapping element between several

(otherwise unrelated) pieces of information that are put into context for the purpose of

\* ref This represents the associated DiagnosticSessions

0..1 ref This represents the environmental conditions

associated with the access permission.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Note* This represents the specification of whether a given service can be accessed according to the existence of meta-classes referenced by a particular

**Tags:** atp.recommendedPackage=DiagnosticAccessPermissions *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

— AUTOSAR CONFIDENTIAL —

MultilanguageReferrable, PackageableElement, Referrable

to capture the Freeze Frame.

indicating the "failed" status.

<span id="page-88-0"></span>indicating the "passed" status.

**Table A.1: DiagEventDebounceCounterBased**

*Note* This meta-class represents the ability to indicate that the time-based pre-debounce algorithm shall be used by the Dem for this diagnostic monitor.

*Base* ARObject, DiagEventDebounceAlgorithm, [Identifiable,](#page-113-2) MultilanguageReferrable,

*Attribute Type Mul. Kind Note*

*Class* **DiagEventDebounceTimeBased**

DemDebounceTimeBase.

*Attribute Type Mul. Kind Note*

Referrable

*Class* **DiagnosticAccessPermission**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

DiagnosticAccessPermission.

checking for access rights.

*Attribute Type Mul. Kind Note*

[DiagnosticSessi](#page-109-0)

[DiagnosticEnvir](#page-97-0) [onmentalConditi](#page-97-0)

[on](#page-109-0)

[on](#page-97-0)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

<span id="page-88-4"></span>counterJu mpUpValu

<span id="page-88-3"></span>counterPa ssedThres hold

timeBased FdcThresh oldStorage Value

<span id="page-88-6"></span>timeFailed Threshold

<span id="page-88-7"></span>timePasse dThreshold

<span id="page-88-1"></span>diagnostic Session

<span id="page-88-2"></span>environme ntalConditi

on

89 of 121

e

\* ref This represents the associated

<span id="page-89-4"></span>**Table A.3: DiagnosticAccessPermission**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

<span id="page-89-5"></span>threshold PositiveInteger 0..1 attr Number of aging cycles needed to unlearn/delete

**Table A.4: DiagnosticAging**

**Table A.5: DiagnosticClearDtcLimitationEnum**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

DEM\_ClearDtc API accepts all supported DTC values.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

The event status byte keeps unchanged.

**Tags:** atp.EnumerationValue=0

ShortLabel

the event.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticAging

**Tags:** atp.recommendedPackage=DiagnosticAgings

MultilanguageReferrable, PackageableElement, Referrable

DiagnosticSecurityLevels

0..1 ref This represents the applicable aging cycle.

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=agingCycle, variationPoint.

vh.latestBindingTime=preCompileTime

<span id="page-89-7"></span>**Tags:** vh.latestBindingTime=preCompileTime

<span id="page-89-8"></span>Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Enumeration* **DiagnosticClearDtcLimitationEnum**

<span id="page-89-1"></span>**Tags:** atp.EnumerationValue=0 clearAllDtcs DEM\_ClearDtc API accepts ClearAllDTCs only.

**Tags:** atp.EnumerationValue=1

*Enumeration* **DiagnosticClearEventBehaviorEnum**

*Note* Possible behavior for clearing events.

*Note* Scope of the DEM\_ClearDTC Api.

[DiagnosticSecur](#page-107-3)

*Note* Defines the aging algorithm.

[ityLevel](#page-107-3)

*Class* **DiagnosticAging**

<span id="page-89-6"></span>agingCycle [DiagnosticOper](#page-102-2)

*Literal Description*

*Literal Description*

<span id="page-89-3"></span>noStatusByte Change

90 of 121

<span id="page-89-2"></span>allSupported

Dtcs

[ationCycle](#page-102-2)

<span id="page-89-0"></span>securityLe

vel

The OperationCycle and readiness bits of the event status byte are reset.

<span id="page-90-2"></span>**Table A.6: DiagnosticClearEventBehaviorEnum**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::

*Note* This represents an instance of the "Communication Control" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticCommunicationControls *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-108-0) [ServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

1 ref This reference substantiates that abstract

concrete class.

PositiveInteger 0..1 attr This attribute shall be used to define a custom

**Table A.7: DiagnosticComControl**

*Note* This meta-class aggregates a number of common properties that are shared among

Boolean 1 attr Defines whether the aging cycle counter is

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

**Tags:** vh.latestBindingTime=codeGenerationTime

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

sub-function number if none of the standardized

processed every aging cycles or else only tested

If the attribute is set to TRUE: only tested aging cycle are considered for aging cycle counter.

If the attribute is set to FALSE: aging cycle counter

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

aging cycle are considered.

is processed every aging cycle.

1 attr Defines the scope of the DEM\_ClearDTC Api.

DiagnosticComControl in the given context.

access shared attributes among all

<span id="page-90-0"></span>values of category shall be used.

**Tags:** atp.EnumerationValue=1

*Class* **DiagnosticComControl**

Referrable

DiagnosticCom ControlClass

CommunicationControl

*Attribute Type Mul. Kind Note*

*Class* **atpVariation DiagnosticCommonProps**

a diagnostic extract.

[DiagnosticClear](#page-89-7) [DtcLimitationEn](#page-89-7)

[um](#page-89-7)

*Attribute Type Mul. Kind Note*

<span id="page-90-3"></span>onlyThis CycleAnd Readiness

comContro lClass

customSub FunctionN umber

*Base* ARObject

agingRequ iresTested Cycle

<span id="page-90-1"></span>clearDtcLi mitation

91 of 121

DiagnosticCommonProps. Usually, there is a variety of debouncing algorithms to take into account and therefore the multiplicity of this

belonging to a DID or RID which is applicable if the DiagnosticDataElement does not define the endianness via the swDataDefProps.baseType

environment data is done synchronously inside the report API function or whether the capturing shall be done asynchronously, i.e. after the report

\* aggr Defines the used debounce algorithms relevant in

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

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

(generalReject), in case the limit value gets reached. Value 0xFF means that no limit number

the context of the enclosing

aggregation is set to 0..\*.

ByteOrderEnum 1 attr Defines the default endianness of the data

attribute.

PositiveInteger 1 attr Mask for the supported DTC status bits by the Dem.

PositiveInteger 0..1 attr This attribute fixes the maximum number of event

memory entry.

Boolean 1 attr This attribute defines, whether the confirmed bit is

displaced.

Boolean 1 attr If set to FALSE the DCM will not respond to

— AUTOSAR CONFIDENTIAL —

PositiveInteger 1 attr Maximum number of negative responses with

*Attribute Type Mul. Kind Note*

[DiagnosticDebo](#page-95-2) [unceAlgorithmP](#page-95-2)

DiagnosticData CaptureEnum

DiagnosticEvent DisplacementSt rategyEnum

DiagnosticMem oryEntryStorage TriggerEnum

DiagnosticOccu rrenceCounterP rocessingEnum

[rops](#page-95-2)

debounce AlgorithmP rops

defaultEndi anness

dtcStatusA vailabilityM

environme ntDataCap ture

eventDispl acementSt rategy

maxNumb erOfEvent Entries

maxNumb erOfReque stCorrectly ReceivedR esponsePe nding

<span id="page-91-0"></span>memoryEn tryStorage Trigger

occurrence CounterPr ocessing

resetConfi rmedBitOn Overflow

responseO nAllReque stSids

92 of 121

ask

(ClientB) that can not be processed (e.g. due to

TRUE: when the second request (Client B) can not be processed, it shall be answered with

FALSE: when the second request (Client B) can not be processed, it shall not be responded.

displacement mechanism shall be applied to the

permanent storage of the "TestFailed" status bits. true: storage activated false: storage deactivated

Dem\_DcmGetTranslationType and does not relate to/influence the supported Dem functionality.

frame record numbers for event-specific freeze

This delay indicates the time at ECU boot power-on time where the Dcm remains in the default session and does not accept a security

"TestFailedSinceLastClear" status bits.

Boolean 1 attr Defines the reaction upon a second request

TimeValue 1 attr Start delay timer on power on in seconds.

access.

Boolean 1 attr This parameter is used to activate/deactivate the

frame records.

the first time).

event disabled

<span id="page-92-1"></span>**Table A.8: DiagnosticCommonProps**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

initValue Boolean 1 attr Defines the initial status for enable or disable of

**Table A.9: DiagnosticCondition**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

MultilanguageReferrable, PackageableElement, Referrable

*Note* Abstract element for StorageConditions and EnableConditions.

priority assessment).

NRC21 BusyRepeatRequest.

1 attr This attribute defines, whether the aging and

1 attr This attribute defines the format returned by

1 attr This attribute defines the type of assigning freeze

acceptance/storage of event reports of a diagnostic event. The value is the initialization after power up (before this condition is reported

true: acceptance/storage of a diagnostic event enabled false: acceptance/storage of a diagnostic

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Attribute Type Mul. Kind Note*

DiagnosticStatu sBitHandlingTes tFailedSinceLas tClearEnum

DiagnosticType OfDtcSupported

DiagnosticType OfFreezeFrame RecordNumerati

*Class* **DiagnosticCondition (abstract)**

*Attribute Type Mul. Kind Note*

Enum

onEnum

responseO nSecondD eclinedReq uest

securityDel ayTimeOn Boot

statusBitH andlingTes tFailedSinc eLastClear

statusBitSt orageTest Failed

<span id="page-92-0"></span>typeOfDtc Supported

<span id="page-92-2"></span>typeOfFree zeFrameR ecordNum eration

93 of 121

*Class* **DiagnosticConnectedIndicator**

ectedIndicatorB ehaviorEnum

[DiagnosticOper](#page-102-2) [ationCycle](#page-102-2)

*Class* **DiagnosticControlDTCSetting**

Setting

Referrable

ass

DiagnosticContr olDTCSettingCl

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticDataByIdentifier (abstract)**

*Attribute Type Mul. Kind Note*

Identifier

identifier.

Referrable

behavior DiagnosticConn

<span id="page-93-3"></span>indicator [DiagnosticIndic](#page-101-0) [ator](#page-101-0)

<span id="page-93-4"></span>healingCyc

dtcSetting Class

<span id="page-93-1"></span>dtcSetting Parameter

94 of 121

le

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent *Note* Description of indicators that are defined per DiagnosticEvent. *Base* ARObject, [Identifiable,](#page-113-2) MultilanguageReferrable, Referrable

<span id="page-93-2"></span>0..1 attr Behavior of the linked indicator.

<span id="page-93-0"></span>1 ref Reference to the used indicator.

**Table A.10: DiagnosticConnectedIndicator**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ControlDTC

*Note* This represents an instance of the "Control DTC Setting" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticControlDtcSettings *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-108-0) [ServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

1 ref The deactivation of indicators per event is defined

switched off is defined here.

1 ref This reference substantiates that abstract

access shared attributes among all

concrete class.

PositiveInteger 1 attr This represents the DTCSettingType defined by

<span id="page-93-5"></span>and 2 (OFF).

**Table A.11: DiagnosticControlDTCSetting**

*Note* This represents an abstract base class for all diagnostic services that access data by

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-108-0) [ServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

reference in the role serviceClass for this specific

Thereby, the the reference represents the ability to

DiagnosticControlDTCSetting in the given context.

ISO 14229-1. The pre-defined values are 1 (ON)

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

as healing of a diagnostic event. The operation cycle in which the warning indicator will be

1 ref This represents the linked

the array size.

PositiveInteger 0..1 attr The existence of this attribute turns the data

<span id="page-94-3"></span>**Table A.12: DiagnosticDataByIdentifier**

*Note* This meta-class represents the ability to describe a concrete piece of data to be taken

<span id="page-94-0"></span>**Table A.13: DiagnosticDataElement**

*Note* This meta-class represents the ability to model a diagnostic data identifier (DID) that

DiagnosticCommonElement, [Identifiable,](#page-113-2) MultilanguageReferrable, Packageable

Point.shortLabel

Boolean 0..1 attr This attributes indicates whether the specific

**Table A.14: DiagnosticDataIdentifier**

— AUTOSAR CONFIDENTIAL —

identification.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

is fully specified regarding the payload at configuration-time.

**Tags:** atp.recommendedPackage=DiagnosticDataIdentifiers *Base* ARElement, ARObject, CollectableElement, DiagnosticAbstractDataIdentifier,

didSize PositiveInteger 0..1 attr This attribute indicates the size of the

into account for diagnostic purposes.

*Attribute Type Mul. Kind Note*

ArraySizeSema nticsEnum

[SwDataDefProp](#page-116-1)

*Class* **DiagnosticDataIdentifier**

Element, Referrable *Attribute Type Mul. Kind Note*

[DiagnosticPara](#page-103-2)

DiagnosticSupp ortInfoByte

[meter](#page-103-2)

[s](#page-116-1)

*Base* ARObject, [Identifiable,](#page-113-2) MultilanguageReferrable, Referrable

DiagnosticDataIdentifier.

0..1 attr This attribute controls the meaning of the value of

many elements the array can take.

0..1 aggr This property allows to specify data definition

1..\* aggr This is the dataElement associated with the DiagnosticDataIdentifier.

vh.latestBindingTime=postBuild

DiagnosticDataIdentifier.

0..1 aggr This attribute represents the supported

information associated with the DiagnosticDataIdentifier.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=dataElement, variation

DiagnosticDataIdentifier represents the vehicle

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

instance into an array of data. The attribute determines the size of the array in terms of how

properties in order to support the definition of e.g. computation formulae and data constraints.

*Attribute Type Mul. Kind Note*

DiagnosticAbstr actDataIdentifier

*Class* **DiagnosticDataElement**

<span id="page-94-2"></span>dataIdentifi

arraySizeS emantics

maxNumb erOfEleme

swDataDef Props

dataEleme

<span id="page-94-1"></span>represents

supportInfo Byte

95 of 121

Vin

nt

nts

er

<span id="page-95-2"></span>1 aggr This represents the actual debounce algorithm.

1 attr This attribute defines how the event debounce

event is disabled.

change while a related enable condition is not fulfilled or ControlDTCSetting of the related event is disabled. After all related enable conditions are fulfilled and

ControlDTCSetting of the related event is enabled again, the event qualification will

condition is not fulfilled or ControlDTCSetting of the related event is disabled. The

qualification of the event will be restarted with the next valid event report.

<span id="page-95-0"></span>**Table A.16: DiagnosticDebounceBehaviorEnum**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-108-0) [ServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute shall be used to define a custom

sub-function number if none of the standardized

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

values of category shall be used.

*Note* This represents an instance of the "ECU Reset" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

<span id="page-95-7"></span>counter value is volatile

Boolean 0..1 attr Switch to store the debounce counter value

**Table A.15: DiagnosticDebounceAlgorithmProps**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncing

<span id="page-95-6"></span>freeze The event debounce counter will be frozen with the current value and will not

continue with the next report of the event (i.e. SetEventStatus).

reset The event debounce counter will be reset to initial value if a related enable

algorithm will behave, if a related enable condition is not fulfilled or ControlDTCSetting of the related

non-volatile or not. true: debounce counter value shall be stored non-volatile false: debounce

*Class* **DiagnosticDebounceAlgorithmProps**

*Attribute Type Mul. Kind Note*

*Enumeration* **DiagnosticDebounceBehaviorEnum**

*Note* Event debounce algorithm behavior options.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

Algorithm

*Literal Description*

*Class* **DiagnosticEcuReset**

Referrable

<span id="page-95-1"></span>customSub FunctionN umber

96 of 121

*Attribute Type Mul. Kind Note*

*Base* ARObject, Referrable

[num](#page-95-7)

DiagEventDebo unceAlgorithm

[DiagnosticDebo](#page-95-7) [unceBehaviorE](#page-95-7)

<span id="page-95-3"></span>debounce Algorithm

<span id="page-95-5"></span>debounce Behavior

<span id="page-95-4"></span>debounce CounterSt orage

*Note* Defines properties for the debounce algorithm class.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncingAlgorithm

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

access shared attributes among all DiagnosticEcuReset in the given context.

0..1 attr This attribute defines whether the response to the

EcuReset service shall be transmitted before or

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 ref This reference substantiates that abstract

concrete class.

<span id="page-96-0"></span>**Table A.17: DiagnosticEcuReset**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset *Note* This meta-class contains attributes shared by all instances of the "Ecu Reset"

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-107-0)

**Table A.18: DiagnosticEcuResetClass**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-92-1)

<span id="page-96-2"></span>**Table A.19: DiagnosticEnableCondition**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticConditionGroup *Note* Enable condition group which includes one or several enable conditions.

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic ConditionGroup, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=DiagnosticConditions

[Condition,](#page-92-1) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

[ServiceClass,](#page-107-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

<span id="page-96-3"></span>after the actual reset.

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

**Tags:** atp.recommendedPackage=DiagnosticConditions

*Attribute Type Mul. Kind Note*

[DiagnosticEcuR](#page-96-0) [esetClass](#page-96-0)

*Class* **DiagnosticEcuResetClass**

diagnostic service.

[DiagnosticResp](#page-105-0) [onseToEcuRes](#page-105-0)

*Class* **DiagnosticEnableCondition**

*Note* Specification of an enable condition.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticEnableConditionGroup**

*Attribute Type Mul. Kind Note*

Referrable

97 of 121

[etEnum](#page-105-0)

*Attribute Type Mul. Kind Note*

ecuResetC lass

<span id="page-96-1"></span>respondTo Reset

1..\* ref Reference to enableConditions that are part of the

<span id="page-97-0"></span>vh.latestBindingTime=postBuild

1 aggr This attribute represents the formula part of the DiagnosticEnvironmentalCondition.

\* aggr This aggregation contains a representation of ModeDeclarations in the context of a DiagnosticEnvironmentalCondition.

allowed for this DiagnosticEvent.

byte for the related event, which shall not be cleared according to the ClearEventAllowed

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0..1 attr This attribute defines the resulting UDS status

vh.latestBindingTime=postBuild

\* aggr Event specific description of Indicators.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=enableCondition, variation

EnableConditionGroup.

Point.shortLabel

**Table A.20: DiagnosticEnableConditionGroup**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Environmental

*Note* The meta-class DignosticEnvironmentalCondition formalizes the idea of a condition

**Tags:** atp.recommendedPackage=DiagnosticEnvironmentalConditions *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

<span id="page-97-1"></span>**Table A.21: DiagnosticEnvironmentalCondition**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

Boolean 1 attr This represents the decision whether aging is

callback.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

MultilanguageReferrable, PackageableElement, Referrable

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

**Tags:** atp.recommendedPackage=DiagnosticEvents

MultilanguageReferrable, PackageableElement, Referrable

*Note* This element is used to configure DiagnosticEvents.

*Attribute Type Mul. Kind Note*

[DiagnosticClear](#page-89-8) [EventBehaviorE](#page-89-8)

[DiagnosticConn](#page-93-2) [ectedIndicator](#page-93-2)

[num](#page-89-8)

which is evaluated during runtime of the ECU by looking at "environmental" states (e.g. one such condition is that the vehicle is not driving, i.e. vehicle speed == 0).

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEnvironmentalCondition**

*Attribute Type Mul. Kind Note*

onditionFormula

DiagnosticEnvM odeElement

Condition

formula DiagnosticEnvC

*Class* **DiagnosticEvent**

modeElem

<span id="page-97-4"></span>agingAllow

<span id="page-97-3"></span>clearEvent Behavior

connectedI ndicator

98 of 121

ed

ent

[DiagnosticEnabl](#page-96-3) [eCondition](#page-96-3)

<span id="page-97-2"></span>enableCon dition

access to a "ClearEventAllowed" callback.

for the event based fault confirmation.

**Tags:** vh.latestBindingTime=postBuild

FreezeFrames is supported by the assigned event

True: Prestorage of FreezeFrames is supported False: Prestorage of FreezeFrames is not

1 attr This attribute is used to distinguish between SWC

0..1 attr This attribute defines whether the Dem has

**Stereotypes:** atpVariation

PositiveInteger 0..1 attr This attribute defines the number of failure cycles

and BSW events.

Boolean 1 attr This attribute describes whether the Prestorage of

or not.

<span id="page-98-5"></span>supported

In case the clearing of a Diagnostic Event has to be allowed or prohibited through the SWC interface CallbackClearEventAllowed, the SWC has to indicate this by

**Table A.22: DiagnosticEvent**

defining appropriate ServiceNeeds (i.e. DiagnosticEventNeeds).

**Table A.23: DiagnosticEventClearAllowedEnum**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

Mapping, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-97-1) 1 ref Reference to a DiagnosticEvent to which a

**Table A.24: DiagnosticEventToDebounceAlgorithmMapping**

— AUTOSAR CONFIDENTIAL —

<span id="page-98-0"></span>DiagnosticEvent.

1 ref Reference to a DebounceAlgorithm assigned to a

DebounceAlgorithm is assigned.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which Debounce Algorithm is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Attribute Type Mul. Kind Note*

*Enumeration* **DiagnosticEventClearAllowedEnum**

always The clearing is allowed unconditionally.

*Note* Denotes whether clearing of events is allowed.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

*Class* **DiagnosticEventToDebounceAlgorithmMapping**

*Attribute Type Mul. Kind Note*

[DiagnosticDebo](#page-95-2) [unceAlgorithmP](#page-95-2)

[rops](#page-95-2)

[DiagnosticEvent](#page-98-5) [ClearAllowedEn](#page-98-5)

[um](#page-98-5)

eventKind DiagnosticEvent

*Literal Description*

KindEnum

<span id="page-98-3"></span>eventClear Allowed

<span id="page-98-2"></span>eventFailur eCycleCou nterThresh

prestorage FreezeFra

<span id="page-98-4"></span>requires Callback Execution

debounce Algorithm

<span id="page-98-1"></span>diagnostic Event

99 of 121

old

me

<span id="page-99-3"></span>EnableConditionGroup is assigned.

1 ref Reference to an EnableConditionGroup assigned

<span id="page-99-0"></span>to a DiagnosticEvent.

*Class* **DiagnosticEventToEnableConditionGroupMapping**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEventToOperationCycleMapping**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[DiagnosticStora](#page-110-2) [geConditionGro](#page-110-2)

[up](#page-110-2)

*Class* **DiagnosticEventToStorageConditionGroupMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which StorageConditionGroup is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

[DiagnosticOper](#page-102-2) [ationCycle](#page-102-2)

[DiagnosticEnabl](#page-96-2) [eConditionGrou](#page-96-2)

[p](#page-96-2)

diagnostic Event

enableCon ditionGrou

<span id="page-99-1"></span>diagnostic Event

<span id="page-99-2"></span>operationC ycle

diagnostic Event

storageCo nditionGro

up

100 of 121

p

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which EnableConditionGroup is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which OperationCycle is applicable for a DiagnosticEvent.

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.25: DiagnosticEventToEnableConditionGroupMapping**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.26: DiagnosticEventToOperationCycleMapping**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.27: DiagnosticEventToStorageConditionGroupMapping**

— AUTOSAR CONFIDENTIAL —

Mapping, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-97-1) 1 ref Reference to a DiagnosticEvent to which a

Mapping, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-97-1) 1 ref Reference to a DiagnosticEvent to which an

<span id="page-99-4"></span>DiagnosticEvent.

OperationCycle is assigned.

1 ref Reference to an OperationCycle assigned to a

StorageConditionGroup is assigned.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 ref Reference to a StorageConditionGroup assigned

to a DiagnosticEvent.

Mapping, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-97-1) 1 ref Reference to a DiagnosticEvent to which an

<span id="page-100-3"></span><span id="page-100-0"></span>Diagnostic Trouble Code is assigned.

1 ref Reference to an UDS Diagnostic Trouble Code assigned to a DiagnosticEvent.

\* aggr Defined DataElements in the extended record

1 attr This attribute specifies the primary trigger to allocate an event memory entry.

> record is captured. True: This extended data record is captured every time. False: This extended data record is only captured for new

*Class* **DiagnosticEventToTroubleCodeUdsMapping**

*Attribute Type Mul. Kind Note*

[DiagnosticTroub](#page-112-0) [leCodeUds](#page-112-0)

*Class* **DiagnosticExtendedDataRecord**

*Note* Description of an extended data record.

*Attribute Type Mul. Kind Note*

[DiagnosticPara](#page-103-2)

rdTriggerEnum

*Class* **DiagnosticFreezeFrame**

*Attribute Type Mul. Kind Note*

[meter](#page-103-2)

<span id="page-100-4"></span>trigger DiagnosticReco

<span id="page-100-8"></span>diagnostic Event

<span id="page-100-1"></span>troubleCod eUds

recordEle ment

<span id="page-100-6"></span>recordNum

<span id="page-100-5"></span>recordNum

ber

101 of 121

ber

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Note* Defines which UDS Diagnostic Trouble Code is applicable for a DiagnosticEvent.

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table A.28: DiagnosticEventToTroubleCodeUdsMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticExtendedDataRecord

**Tags:** atp.recommendedPackage=DiagnosticExtendedDataRecords *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

<span id="page-100-7"></span>update Boolean 1 attr This attribute defines when an extended data

**Table A.29: DiagnosticExtendedDataRecord**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticFreezeFrame

**Tags:** atp.recommendedPackage=DiagnosticFreezeFrames

MultilanguageReferrable, PackageableElement, Referrable

*Note* This element describes combinations of DIDs for a non OBD relevant freeze frame.

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute defines a record number for a freeze frame record.

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

element.

PositiveInteger 1 attr This attribute specifies an unique identifier for an

extended data record.

<span id="page-100-2"></span>event memory entries.

MultilanguageReferrable, PackageableElement, Referrable

Mapping, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

[DiagnosticEvent](#page-97-1) 1 ref Reference to a DiagnosticEvent to which a UDS

freeze frame record is stored/updated. True: FreezeFrame record is captured every time. False: FreezeFrame record is only captured for new

1 attr This attribute defines the primary trigger to allocate an event memory entry.

event memory entries.

update Boolean 0..1 attr This attribute defines the approach when the

<span id="page-101-0"></span>**Table A.30: DiagnosticFreezeFrame**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

<span id="page-101-3"></span>**Table A.31: DiagnosticIndicator**

*Note* This abstract meta-class represents a possible memory destination for a diagnostic

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

**Table A.32: DiagnosticMemoryDestination**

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

*Attribute Type Mul. Kind Note*

rdTriggerEnum

<span id="page-101-2"></span>trigger DiagnosticReco

*Class* **DiagnosticIndicator**

type DiagnosticIndic

event.

atorTypeEnum

<span id="page-101-1"></span>healingCyc leCounterT hreshold

102 of 121

*Note* Definition of an indicator.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticMemoryDestination (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticMemoryDestinationPrimary**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticMemoryDestinationUserDefined**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

Referrable

Referrable

*Class* **DiagnosticOperationCycle**

scheduling.

<span id="page-102-4"></span>automaticE

<span id="page-102-3"></span>cycleAutos

<span id="page-102-5"></span>cycleStatu sStorage

103 of 121

type DiagnosticOper

Enum

ationCycleType

nd

tart

*Note* This represents a primary memory for a diagnostic event.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-101-3)

**Table A.33: DiagnosticMemoryDestinationPrimary**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-101-3)

<span id="page-102-1"></span>memoryId PositiveInteger 1 attr This represents the identifier of the user-defined

**Table A.34: DiagnosticMemoryDestinationUserDefined**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticOperationCycle *Note* Definition of an operation cycle that is the base of the event qualifying and for Dem

**Tags:** atp.recommendedPackage=DiagnosticOperationCycles

MultilanguageReferrable, PackageableElement, Referrable

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

Boolean 1 attr If set to true the driving cycle shall automatically

Boolean 1 attr This attribute defines if the operation cycles is

Boolean 1 attr Defines if the operation cycle state is available

stored volatile

**Table A.35: DiagnosticOperationCycle**

— AUTOSAR CONFIDENTIAL —

1 attr Operation cycles types for the Dem to be supported by cycle-state APIs.

end at either Dem\_Shutdown() or Dem\_Init().

automatically re-started during Dem\_PreInit.

true: the operation cycle state is stored

over the power cycle (stored non-volatile) or not.

non-volatile false: the operation cycle state is only

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Note* This represents a user-defined memory for a diagnostic event.

<span id="page-102-6"></span>[MemoryDestination,](#page-101-3) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

[MemoryDestination,](#page-101-3) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

<span id="page-102-2"></span><span id="page-102-0"></span>memory.

*Class* **DiagnosticParameter**

service.

[DiagnosticData](#page-94-3) [Element](#page-94-3)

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

104 of 121

d

n

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

bitOffset PositiveInteger 1 attr This represents the bitOffset of the

0..1 aggr

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticContribution *Note* This meta-class represents the ability to define a diagnostic protocol.

**Tags:** atp.recommendedPackage=DiagnosticProtocols

MultilanguageReferrable, PackageableElement, Referrable

<span id="page-103-1"></span>priority PositiveInteger 1 attr This represents the priority of the diagnostic

protocols.

priority:

NameToken 1 attr This identifies the applicable protocol.

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class represents the ability to describe information relevant for the

<span id="page-103-2"></span>execution of a specific diagnostic service, i.e. it can be taken to parameterize the

DiagnosticParameter

DiagnosticParameter

Point.shortLabel

<span id="page-103-0"></span>**Table A.36: DiagnosticParameter**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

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

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

0..1 ref This represents the service table applicable for the

<span id="page-104-0"></span>vh.latestBindingTime=postBuild

1 ref This reference substantiates that abstract

concrete class.

<span id="page-104-1"></span>context.

**Table A.38: DiagnosticReadDTCInformation**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This represents an instance of the "Read Data by Identifier" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-93-5)

[DataByIdentifier,](#page-93-5) [DiagnosticServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable,

concrete class.

context.

**Table A.39: DiagnosticReadDataByIdentifier**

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

**Table A.37: DiagnosticProtocol**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ReadDTC

*Note* This represents an instance of the "Read DTC Information" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticReadDtcInformations *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-108-0) [ServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

*Attribute Type Mul. Kind Note*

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

[DataByIdentifier](#page-105-7)

Identifier

readClass [DiagnosticRead](#page-105-7)

105 of 121

[Class](#page-105-7)

ceTable

serviceTab

readDTCIn formationC lass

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

<span id="page-105-3"></span>maxDidTo Read

*Note*

<span id="page-105-2"></span>respondAfter Reset

<span id="page-105-1"></span>respond BeforeReset

<span id="page-105-6"></span>requestRe sult

106 of 121

*Literal Description*

*Class* **DiagnosticRoutine**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This meta-class contains attributes shared by all instances of the "Read Data by

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-107-0)

**Table A.40: DiagnosticReadDataByIdentifierClass**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

Answer to EcuReset service should come after the reset.

Answer to EcuReset service should come before the reset.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics *Note* This meta-class represents the ability to define a diagnostic routine.

**Tags:** atp.recommendedPackage=DiagnosticRoutines

MultilanguageReferrable, PackageableElement, Referrable

<span id="page-105-4"></span>**Table A.41: DiagnosticResponseToEcuResetEnum**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

<span id="page-105-5"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

— AUTOSAR CONFIDENTIAL —

workflow

**Stereotypes:** atpVariation

a running routine.

0..1 aggr This represents the ability to request the result of

[ServiceClass,](#page-107-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

PositiveInteger 1 attr This attribute represents the maximum number of

<span id="page-105-7"></span><span id="page-105-0"></span>allowed DIDs in a single instance of DiagnosticReadDataByIdentifier.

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

*Attribute Type Mul. Kind Note*

<span id="page-106-3"></span>start DiagnosticStart Routine

<span id="page-106-4"></span>stop DiagnosticStop Routine

*Class* **DiagnosticSecurityAccess**

Access

Referrable

DiagnosticSecur ityAccessClass

[DiagnosticSecur](#page-107-3)

[ityLevel](#page-107-3)

<span id="page-106-1"></span>requestSe edId

securityAc cessClass

<span id="page-106-2"></span>securityLe

107 of 121

vel

*Attribute Type Mul. Kind Note*

routineInfo PositiveInteger 0..1 attr This represents the routine info byte. The info byte

to the tester.

routine.

<span id="page-106-0"></span>**Table A.42: DiagnosticRoutine**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Security

*Note* This represents an instance of the "Security Access" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticSecurityAccesss

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-108-0) [ServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

PositiveInteger 1 attr This would be 0x01, 0x03, 0x05, ...

**Table A.43: DiagnosticSecurityAccess**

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

<span id="page-107-1"></span>numFailed SecurityAc cess

<span id="page-107-2"></span>securityDel ayTime

accessPer mission

accessPer missionVal idity

108 of 121

ze

<span id="page-107-3"></span>diagnostic purposes.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticServiceClass (abstract)**

*Attribute Type Mul. Kind Note*

[DiagnosticAcce](#page-88-0) [ssPermission](#page-88-0)

DiagnosticAcce ssPermissionVa lidityEnum

Service

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Note* This meta-class represents the ability to define a security level considered for

**Tags:** atp.recommendedPackage=DiagnosticSecurityLevels

MultilanguageReferrable, PackageableElement, Referrable

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

keySize PositiveInteger 1 attr This represents the size of the security key. Unit: byte.

PositiveInteger 0..1 attr This represents the size of the AccessDataRecord

PositiveInteger 1 attr This represents the number of failed security

TimeValue 1 attr This represents the delay time after a failed

seedSize PositiveInteger 1 attr This represents the size of the security seed. Unit: byte.

<span id="page-107-0"></span>**Table A.44: DiagnosticSecurityLevel**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Common

*Note* This meta-class provides the ability to define common properties that are shared among all instances of sub-classes of DiagnosticServiceInstance. *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

**Table A.45: DiagnosticServiceClass**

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

[DiagnosticAcce](#page-88-0) [ssPermission](#page-88-0)

[DiagnosticServi](#page-107-0)

[ceClass](#page-107-0)

Service

[DiagnosticData](#page-94-3) [Element](#page-94-3)

diagnostic DataEleme

mappedAp DataEleme

mappedDa taElement

accessPer mission

<span id="page-108-1"></span>serviceCla

109 of 121

ss

nt

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

software-component. This kind of service mapping is applicable for the usage of

Mapping, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

DataPrototype 0..1 iref This represents the dataElement in the application

DataPrototype 0..1 iref This represents the dataElement in the application

0..1 ref This represents the collection of

execution of the referencing DiagnosticServiceInstance..

DiagnosticServiceInstance.

**Stereotypes:** atpAbstract

0..1 ref This represents the corresponding "class", i.e. this

**Table A.46: DiagnosticServiceDataMapping**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Common

MultilanguageReferrable, PackageableElement, Referrable

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

**Table A.47: DiagnosticServiceInstance**

— AUTOSAR CONFIDENTIAL —

*Note* This represents a concrete instance of a diagnostic service.

**Tags:** atp.Status=draft

<span id="page-108-2"></span>1 ref This represents the applicable payload that

the role mappedDataElement.

is accessed for diagnostic purpose.

corresponds to the referenced DataPrototype in

software of an adaptive AUTOSAR application that

<span id="page-108-0"></span>software that is accessed for diagnostic purpose.

DiagnosticAccessPermissions that allow for the

meta-class provides properties that are shared among all instances of applicable sub-classes of

The subclasses that affected by this pattern implement references to the applicable "class"-role

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

that substantiate this abstract reference.

*Class* **DiagnosticServiceSwMapping**

Element, Referrable *Attribute Type Mul. Kind Note*

> [DiagnosticData](#page-94-3) [Element](#page-94-3)

BswServiceDep endencyIdent

SwcServiceDep

SwcServiceDep

SwcServiceDep

[DiagnosticServi](#page-108-0) [ceInstance](#page-108-0)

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

110 of 121

le

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

<span id="page-109-2"></span>software-component or a basic-software module. If the former is used then this kind

Mapping, DiagnosticSwMapping, [Identifiable,](#page-113-2) MultilanguageReferrable, Packageable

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

<span id="page-109-0"></span>**Table A.48: DiagnosticServiceSwMapping**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

<span id="page-109-1"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

— AUTOSAR CONFIDENTIAL —

workflow

component hiearchy.

to execute the respective diagnostic service in the

BswServiceDependency. the latter is not derived from Referrable and therefore this detour needs to be implemented to still let BswServiceDependency

AtomicSwComponentType that is available without the definition of how it will be emebdded into the

component hiearchy of an adaptive AUTOSAR model (under possible consideration of the

component hiearchy (under possible consideration

be considered in this diagnostics service mapping,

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

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

1 attr This attribute represents the ability to define

seconds (per Session Control).

seconds (per Session Control).

Bootloader).

TimeValue 1 attr This is the session value for P2ServerMax in

in seconds.

TimeValue 1 attr This is the session value for P2\*ServerMax in

<span id="page-110-3"></span>in seconds.

**Table A.49: DiagnosticSession**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-92-1)

<span id="page-110-2"></span>**Table A.50: DiagnosticStorageCondition**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticConditionGroup *Note* Storage condition group which includes one or several storage conditions.

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic ConditionGroup, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement,

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=DiagnosticConditions

[Condition,](#page-92-1) [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

**Tags:** atp.recommendedPackage=DiagnosticConditions

Bootloader the value

*Attribute Type Mul. Kind Note*

DiagnosticJump ToBootLoaderE

*Class* **DiagnosticStorageCondition**

*Note* Specification of a storage condition.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticStorageConditionGroup**

*Attribute Type Mul. Kind Note*

Referrable

111 of 121

num

jumpToBo otLoader

<span id="page-110-0"></span>p2ServerM

<span id="page-110-1"></span>p2StarServ erMax

ax

1..\* ref Reference to storageConditions that are part of the StorageConditionGroup.

<span id="page-111-1"></span>vh.latestBindingTime=postBuild

Point.shortLabel

\* ref This represents the collection of

PositiveInteger 1 attr This represents the base number of the DTC group.

**Table A.52: DiagnosticTroubleCodeGroup**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode *Note* This element defines common Dtc properties that can be reused by different non

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodePropss *Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

<span id="page-111-4"></span>aging [DiagnosticAging](#page-89-4) 0..1 ref Reference to an aging algorithm in case that an

— AUTOSAR CONFIDENTIAL —

MultilanguageReferrable, PackageableElement, Referrable

**Table A.51: DiagnosticStorageConditionGroup**

*Note* The diagnostic trouble code group defines the DTCs belonging together and thereby

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-113-2)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes

MultilanguageReferrable, PackageableElement, Referrable

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=storageCondition, variation

DiagnosticTroubleCodes defined by this

**Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=dtc, variationPoint.shortLabel

<span id="page-111-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

aging/unlearning of the event is allowed.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

0..1 attr This attribute determines the point in time, when the data actually is captured.

DiagnosticTroubleCodeGroup.

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

*Attribute Type Mul. Kind Note*

[DiagnosticStora](#page-110-3) [geCondition](#page-110-3)

*Class* **DiagnosticTroubleCodeGroup**

forming a group.

*Class* **DiagnosticTroubleCodeProps**

OBD-relevant DTCs.

*Attribute Type Mul. Kind Note*

EnvironmentCa ptureToReportin

gEnum

dtc DiagnosticTroub leCode

<span id="page-111-2"></span>groupNum

environme ntCaptureT oReporting

112 of 121

ber

*Attribute Type Mul. Kind Note*

<span id="page-111-3"></span>storageCo ndition

\* ref Defines the links to an extended data class

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

an according event memory entry persistently to

true: immediate non-volatile storage triggering enabled false: immediate non-volatile storage

freeze frame records, which can maximal be stored for this event. Therefore all these freeze frame records have the same freeze frame class.

\* ref The event destination assigns events to none, one

lower value means higher priority.

additional information concerning fault

0..1 attr Significance of the event, which indicates

<span id="page-112-0"></span>classification and resolution.

\* ref Define the links to a freeze frame class sampler.

sampler.

Point.shortLabel

Point.shortLabel

Boolean 0..1 attr Switch to enable immediate storage triggering of

triggering disabled

or multiple origins.

NVRAM.

PositiveInteger 0..1 attr This attribute defines the number of according

priority PositiveInteger 1 attr Priority of the event, in view of full event buffer. A

**Table A.53: DiagnosticTroubleCodeProps**

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

— AUTOSAR CONFIDENTIAL —

TroubleCode, [Identifiable,](#page-113-2) MultilanguageReferrable, PackageableElement, Referrable

Boolean 0..1 attr This attribute describes the affection of the event

by the Dem PTO handling.

Dem PTO handling.

True: the event is affected by the Dem PTO handling. False: the event is not affected by the

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes

*Note* This element is used to describe non OBD-relevant DTCs.

0..1 ref This represents the content of the a set of DiagnosticFreezeFrames.

*Attribute Type Mul. Kind Note*

[DiagnosticExten](#page-100-3) [dedDataRecord](#page-100-3)

[DiagnosticFreez](#page-100-2)

DiagnosticDataI dentifierSet

[DiagnosticMem](#page-101-3) [oryDestination](#page-101-3)

DiagnosticSignif icanceEnum

*Class* **DiagnosticTroubleCodeUds**

*Attribute Type Mul. Kind Note*

[eFrame](#page-100-2)

<span id="page-112-3"></span>extendedD ataRecord

<span id="page-112-2"></span>freezeFra me

<span id="page-112-5"></span>freezeFra meContent

immediate NvDataSto rage

<span id="page-112-4"></span>maxNumb erFreezeFr ameRecor

<span id="page-112-1"></span>memoryDe stination

significanc

considerPt oStatus

113 of 121

ds

e

group for PID \$01 and PID \$41 computation. This attribute is only applicable for emission-related

identifies the corresponding basic vehicle / system function which reports the DTC. This parameter is necessary for the report of severity information.

corresponding severity class of an WWH-OBD

reference in the role serviceClass for this specific

Thereby, the reference represents the ability to

DiagnosticWriteDataByIdentifier in the given

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

access shared attributes among all

0..1 ref Defined properties associated with the DemDTC.

NameToken 0..1 attr This attribute specifies the Event OBD Readiness

0..1 attr DTC severity according to ISO 14229-1.

0..1 attr This attribute is used to identify (if applicable) the

ECUs.

PositiveInteger 0..1 attr This attribute specifies a 1-byte value which

PositiveInteger 0..1 attr Unique Diagnostic Trouble Code value for UDS.

<span id="page-113-1"></span>DTC.

**Table A.54: DiagnosticTroubleCodeUds**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataBy

*Note* This represents an instance of the "Write Data by Identifier" diagnostic service.

**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Base* ARElement, ARObject, CollectableElement, DiagnosticCommonElement, [Diagnostic](#page-93-5)

[DataByIdentifier,](#page-93-5) [DiagnosticServiceInstance,](#page-108-0) [Identifiable,](#page-113-2) MultilanguageReferrable,

concrete class.

context.

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

<span id="page-113-2"></span>**Table A.55: DiagnosticWriteDataByIdentifier**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

— AUTOSAR CONFIDENTIAL —

1 ref This reference substantiates that abstract

*Attribute Type Mul. Kind Note*

dtcProps [DiagnosticTroub](#page-111-0)

severity DiagnosticUdsS

um

Identifier

writeClass DiagnosticWrite

Class

*Class* **Identifiable (abstract)**

114 of 121

contain Identifiables.

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, Referrable

everityEnum

DiagnosticWwh ObdDtcClassEn

*Class* **DiagnosticWriteDataByIdentifier**

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

DataByIdentifier

eventObd Readiness Group

functionalU

<span id="page-113-0"></span>udsDtcVal

wwhObdDt cClass

nit

ue

[leCodeProps](#page-111-0)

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

<span id="page-114-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

OverviewParagr

Documentation

Block

desc MultiLanguage

introductio

115 of 121

n

aph

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

**Table A.56: Identifiable**

— AUTOSAR CONFIDENTIAL —

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

*Attribute Type Mul. Kind Note*

116 of 121

uuid String 0..1 attr The purpose of this attribute is to provide a

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

additionalN ativeType Qualifier

117 of 121

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

<span id="page-116-0"></span>baseType SwBaseType 0..1 ref Base type associated with the containing data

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

<span id="page-116-1"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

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

*Attribute Type Mul. Kind Note*

DisplayFormatS

Implementation DataType

ValueSpecificati

on

tring

compuMet hod

displayFor mat

implement ationDataT

invalidValu

swAddrMet

hod

118 of 121

e

ype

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

*Attribute Type Mul. Kind Note*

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

swAlignme

swBitRepr esentation

swCalibrati onAccess

swCalprm AxisSet

swCompari sonVariabl

swDataDe pendency

swHostVar iable

swImplPoli

119 of 121

cy

e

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

*Attribute Type Mul. Kind Note*

swIntende dResolutio

swInterpol ationMetho

swPointerT argetProps

swRecordL ayout

swRefresh Timing

120 of 121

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

Document ID 723: AUTOSAR\_SWS\_AdaptiveDiagnostics

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

0..1 ref The referenced ApplicationPrimitiveDataType

SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

**Table A.57: SwDataDefProps**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

*Attribute Type Mul. Kind Note*

ApplicationPrimi tiveDataType

swTextPro

swValueBl ockSize

valueAxisD ataType

121 of 121

ps