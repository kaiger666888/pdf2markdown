• Added error code DLT\_E\_ERROR to

DLT\_E\_NOT\_SUPPORTED to

• Added Message Tags specifications

• Added DltProtocolVersion Parameter

• Added Privacy flags and message tags

SWS\_Dlt\_00736

• Added error code

SWS\_Dlt\_91011

• Minor corrections

• Editorial changes

• Minor corrections

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

• Bugfixes and corrections

**Document Title** Specification of Diagnostic Log and Trace

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-10-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 351

• Added subcontainer and definition for parameter DltLogLevelThreshold and for

• Assigned new ID for Imported Types

• Changed Document Status from Final to

DltGeneralNvRAMSupport

because of duplicated ID

• Tracing to RS LogAndTrace

• Interaction DLT <> DEM removed

• Added APIs regarding Rx data path

• Dlt Protocol moved to PRS Dlt Protocol

SWS\_Dlt\_00515, SWS\_Dlt\_00516, SWS\_Dlt\_00332, SWS\_Dlt\_0028

• Editorial changes

• Minor corrections

• Editorial changes

specification

• Minor corrections

• Minor corrections

• Editorial changes

documentation

5

2 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

• Changed requirements

• Changed SWS\_Dlt\_00477

• Removed chapter(s) on change

• Introduced use of StbM

• Removed redundant items

• Major rework of the SWS Dlt

• Removed interaction with DCM

published

• No content changes

• Minor corrections and bugfixes

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Modeling of Services: introduction of formal descriptions of service interfaces

• Added Dlt control messages for getting values of modifiable parameters

• Modification and update of Dem and

• Added FIBEX example for non verbose

• Bug fixes and extension of Dlt control

• Update of communication with Dem

• Reworked according to the new

Dcm interfaces

transmission mode

message specification

• Update of interface to Dcm

4

Administration • Initial Release

3 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other modules](#page-15-0) 16

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-17-0) 18

[7.1 Dlt specification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Dlt commands](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Dlt interaction with software components](#page-18-0) . . . . . . . . . . . 19 [7.1.2.1 Registering ApplicationIDs and ContextIds to Dlt](#page-19-0) . . 20 [7.1.2.2 Unregistering ApplicationIDs and ContextIds to Dlt](#page-20-0) . 21

[7.1.2.3 Using port defined argument values for the definition](#page-20-1)

[7.1.3 VFB trace](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3.1 Interfaces provided by Dlt for VFB traces](#page-21-1) . . . . . . . 22 [7.1.3.2 Generating hook functions](#page-22-0) . . . . . . . . . . . . . . . 23 [7.1.4 Log messages from DEM](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [7.1.5 Log messages from DET](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.1.6 Recommendation for generation of Message IDs](#page-24-1) . . . . . . . 25 [7.1.7 Startup behavior](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.8 Persistent storage of configuration](#page-26-0) . . . . . . . . . . . . . . . 27 [7.1.9 Sending of Log and Trace Messages](#page-26-1) . . . . . . . . . . . . . 27 [7.1.9.1 Generating the timestamp](#page-29-0) . . . . . . . . . . . . . . . 30 [7.1.9.2 Message filtering](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [7.1.9.3 Select target LogChannel](#page-31-0) . . . . . . . . . . . . . . . 32

5 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[of SessionIds](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21

[4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Applicability to car domains](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 RTE](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 PDU Router](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 NvM](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 GPT](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.5 StbM](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.6 DET](#page-15-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.7 DEM](#page-15-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Term and definition](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related standards and norms](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3 Related specification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.1.9.4 Check message length](#page-32-0) . . . . . . . . . . . . . . . . . 33 [7.1.9.5 Apply LogChannel LogLevelThreshold](#page-32-1) . . . . . . . . 33 [7.1.9.6 Copying Dlt message to the LogChannel buffer](#page-32-2) . . . 33

[7.1.9.8 Sending messages from LogChannel Buffer](#page-34-0) . . . . . 35 [7.1.9.9 Create Dlt message header](#page-35-0) . . . . . . . . . . . . . . 36

[7.1.9.10 Removing messages from LogChannel buffer](#page-37-0) . . . . 38 [7.1.10 Receiving of Dlt commands](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [7.1.10.1 SetLogLevel](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.1.10.2 SetTraceStatus](#page-38-1) . . . . . . . . . . . . . . . . . . . . . 39 [7.1.10.3 GetLogInfo](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.1.10.4 GetDefaultLogLevel](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [7.1.10.5 StoreConfiguration](#page-39-1) . . . . . . . . . . . . . . . . . . . 40 [7.1.10.6 ResetToFactoryDefault](#page-39-2) . . . . . . . . . . . . . . . . . 40 [7.1.10.7 SetMessageFiltering](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [7.1.10.8 SetDefaultLogLevel](#page-40-1) . . . . . . . . . . . . . . . . . . . 41 [7.1.10.9 SetDefaultTraceStatus](#page-41-0) . . . . . . . . . . . . . . . . . 42 [7.1.10.10 GetDefaultTraceStatus](#page-41-1) . . . . . . . . . . . . . . . . . 42 [7.1.10.11 GetLogChannelNames](#page-41-2) . . . . . . . . . . . . . . . . . 42 [7.1.10.12 GetTraceStatus](#page-41-3) . . . . . . . . . . . . . . . . . . . . . 42 [7.1.10.13 SetLogChannelAssignment](#page-41-4) . . . . . . . . . . . . . . 42 [7.1.10.14 SetLogChannelThreshold](#page-42-0) . . . . . . . . . . . . . . . 43 [7.1.10.15 GetLogChannelThreshold](#page-42-1) . . . . . . . . . . . . . . . 43 [7.1.11 Sending of Dlt commands](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [7.1.11.1 BufferOverflowNotification](#page-43-1) . . . . . . . . . . . . . . . 44

[7.2 Error Classification](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.2.1 Development Errors](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [7.2.2 Runtime Errors](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.2.3 Production Errors](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.2.4 Extended Production Errors](#page-44-3) . . . . . . . . . . . . . . . . . . . 45

[8 API specification](#page-45-0) 46

6 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[8.1 Imported types](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2 Type definitions](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.1 Dlt\\_ConfigType](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.2 Dlt\\_MessageType](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.3 Dlt\\_MessageIDType](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.4 Dlt\\_MessageNetworkTraceInfoType](#page-47-0) . . . . . . . . . . . . . . 48 [8.3 Function definitions](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.1 Dlt\\_Init](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.2 Dlt\\_GetVersionInfo](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.3 Dlt\\_SendTraceMessage](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [8.3.4 Dlt\\_SendLogMessage](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51

[supported](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34

[7.1.9.9.1 Assembling the Dlt Header](#page-35-1) . . . . . . . . . . . 36 [7.1.9.9.2 Assembling the Dlt Extended Header](#page-36-0) . . . . . 37

[7.1.9.7 Apply the message attributes, if any are present and](#page-33-0)

[8.3.5 Dlt\\_RegisterContext](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.6 Dlt\\_UnregisterContext](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.7 Dlt\\_DetForwardErrorTrace](#page-52-1) . . . . . . . . . . . . . . . . . . . 53 [8.3.8 Dlt\\_SetLogLevel](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.9 Dlt\\_SetTraceStatus](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.10 Dlt\\_GetLogInfo](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.11 Dlt\\_GetDefaultLogLevel](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.3.12 Dlt\\_StoreConfiguration](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [8.3.13 Dlt\\_ResetToFactoryDefault](#page-56-1) . . . . . . . . . . . . . . . . . . . 57 [8.3.14 Dlt\\_SetMessageFiltering](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58 [8.3.15 Dlt\\_SetDefaultLogLevel](#page-58-0) . . . . . . . . . . . . . . . . . . . . . 59 [8.3.16 Dlt\\_SetDefaultTraceStatus](#page-58-1) . . . . . . . . . . . . . . . . . . . 59 [8.3.17 Dlt\\_GetDefaultTraceStatus](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [8.3.18 Dlt\\_GetLogChannelNames](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [8.3.19 Dlt\\_GetTraceStatus](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.20 Dlt\\_SetLogChannelAssignment](#page-61-0) . . . . . . . . . . . . . . . . 62 [8.3.21 Dlt\\_SetLogChannelThreshold](#page-61-1) . . . . . . . . . . . . . . . . . 62 [8.3.22 Dlt\\_GetLogChannelThreshold](#page-62-0) . . . . . . . . . . . . . . . . . 63 [8.3.23 Dlt\\_SendLogMessageWithAttributes](#page-63-0) . . . . . . . . . . . . . . 64 [8.3.24 Dlt\\_SendTraceMessageWithAttributes](#page-64-0) . . . . . . . . . . . . . 65 [8.4 Callback notifications](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.4.1 Dlt\\_RxIndication](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.4.2 Dlt\\_TriggerTransmit](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . 66 [8.4.3 Dlt\\_TxConfirmation](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.4.4 Dlt\\_TpTxConfirmation](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [8.4.5 Dlt\\_CopyTxData](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.4.6 Dlt\\_StartOfReception](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.7 Dlt\\_TpRxIndication](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.8 Dlt\\_CopyRxData](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.5 Scheduled functions](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.5.1 Dlt\\_TxFunction](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.6 Expected interfaces](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.6.1 Mandatory interfaces](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [8.6.2 Optional interfaces](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.6.3 Configurable interfaces](#page-72-2) . . . . . . . . . . . . . . . . . . . . . 73 [8.7 Service Interfaces](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.7.1 Client-Server-Interfaces](#page-73-1) . . . . . . . . . . . . . . . . . . . . . 74 [8.7.1.1 DltControlService](#page-73-2) . . . . . . . . . . . . . . . . . . . . 74 [8.7.1.2 InjectionCallback](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 [8.7.1.3 LogTraceSessionControl](#page-80-0) . . . . . . . . . . . . . . . . 81 [8.7.1.4 DltSwcMessageService](#page-82-0) . . . . . . . . . . . . . . . . 83 [8.7.2 Implementation Data Types](#page-86-0) . . . . . . . . . . . . . . . . . . . 87 [8.7.2.1 Dlt\\_ApplicationIDType](#page-86-1) . . . . . . . . . . . . . . . . . 87 [8.7.2.2 Dlt\\_ContextIDType](#page-86-2) . . . . . . . . . . . . . . . . . . . 87 [8.7.2.3 Dlt\\_SessionIDType](#page-86-3) . . . . . . . . . . . . . . . . . . . 87 [8.7.2.4 Dlt\\_LogInfoType](#page-87-0) . . . . . . . . . . . . . . . . . . . . 88

7 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[8.7.2.5 Dlt\\_ContextIdInfoType](#page-87-1) . . . . . . . . . . . . . . . . . 88 [8.7.2.6 Dlt\\_ApplicationIdInfoType](#page-88-0) . . . . . . . . . . . . . . . 89 [8.7.2.7 Dlt\\_MessageOptionsType](#page-89-0) . . . . . . . . . . . . . . . 90 [8.7.2.8 Dlt\\_MessageLogInfoType](#page-89-1) . . . . . . . . . . . . . . . 90 [8.7.2.9 Dlt\\_MessageLogLevelType](#page-90-0) . . . . . . . . . . . . . . 91 [8.7.2.10 Dlt\\_MessageTraceType](#page-90-1) . . . . . . . . . . . . . . . . 91 [8.7.2.11 Dlt\\_MessageArgumentCount](#page-91-0) . . . . . . . . . . . . . 92 [8.7.2.12 Dlt\\_MessageTraceInfoType](#page-91-1) . . . . . . . . . . . . . . 92 [8.7.2.13 Dlt\\_LogChannelNameInfoType](#page-92-0) . . . . . . . . . . . . 93 [8.7.2.14 Dlt\\_AssignmentOperation](#page-92-1) . . . . . . . . . . . . . . . 93 [8.7.2.15 Dlt\\_MessageAttributesType](#page-93-0) . . . . . . . . . . . . . . 94 [8.7.3 Ports](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.7.3.1 Dlt\\_ControlService](#page-93-2) . . . . . . . . . . . . . . . . . . . 94 [8.7.3.2 Dlt\\_InjectCallback\\_{SW-C}](#page-94-0) . . . . . . . . . . . . . . 95 [8.7.3.3 Dlt\\_SessionControlCallback\\_{SW-C}](#page-94-1) . . . . . . . . . 95 [8.7.3.4 Dlt\\_SwcMessageService\\_{SW-C}](#page-94-2) . . . . . . . . . . 95

[9 Sequence diagrams](#page-95-0) 96

[10 Configuration specification](#page-99-0) 100

[A Mentioned Class Tables](#page-138-0) 139

8 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[10.1 Containers and configuration parameters](#page-99-1) . . . . . . . . . . . . . . . . . 100 [10.1.1 Dlt](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [10.1.2 DltGeneral](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [10.1.3 DltSwc](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.1.4 DltSwcContext](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [10.1.5 DltConfigSet](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.1.6 DltProtocol](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [10.1.7 DltEcuId](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [10.1.8 DltEcuIdCalloutChoice](#page-118-0) . . . . . . . . . . . . . . . . . . . . . 119 [10.1.9 DltEcuIdValueChoice](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . 120 [10.1.10 DltLogLevelSetting](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . 120 [10.1.11 DltLogLevelThreshold](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . 122 [10.1.12 DltLogChannelAssignment](#page-123-0) . . . . . . . . . . . . . . . . . . . 124 [10.1.13 DltTraceStatusSetting](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . 125 [10.1.14 DltTraceStatusAssignment](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 [10.1.15 DltLogOutput](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.1.16 DltLogChannel](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [10.1.17 DltTxPdu](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.1.18 DltRxPdu](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [10.2 Published Information](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 138

[9.1 Dlt initialization](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [9.2 Overview of Dlt message transmission on one LogChannel](#page-96-0) . . . . . . 97 [9.3 SetLogLevelFilter](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [9.4 Buffer overflow indication](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 99

[B Change History](#page-140-0) 141

[R23-11](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [B.1.1 Added Specification Items in R23-11](#page-140-2) . . . . . . . . . . . . . . 141 [B.1.2 Changed Specification Items in R23-11](#page-145-0) . . . . . . . . . . . . 146 [B.1.3 Deleted Specification Items in R23-11](#page-145-1) . . . . . . . . . . . . . 146

[R24-11](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [B.2.1 Added Specification Items in R24-11](#page-146-1) . . . . . . . . . . . . . . 147 [B.2.2 Changed Specification Items in R24-11](#page-146-2) . . . . . . . . . . . . 147 [B.2.3 Deleted Specification Items in R24-11](#page-146-3) . . . . . . . . . . . . . 147

[B.1 Change History of this document according to AUTOSAR Release](#page-140-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-146-0)

9 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-9-0"></span>**1 Introduction and functional overview**

communication bus (via a logging tool) at every ECU startup.

Basic Software module Dlt.

visible outside the ECU.

trace information on the bus.

This specification describes the functionality and the configuration of the AUTOSAR

It receives log information from DET, DEM, SW-Cs, or trace information of the RTE. The Dlt module transmits this data via communication busses to make this information

For this purpose, the Dlt module defines the API to send and receive dedicated log/

In addition, the NvM module can be optionally used to store an updated filter setting of the Dlt module persistently. This enables the ECU to transmit log/trace information with the desired level without the need of an explicit setup request coming from the

The Dlt module is located on top of the PduR and below the RTE as shown in [1.1.](#page-9-1)

<span id="page-9-1"></span>**Figure 1.1: Location of the Dlt module**

**Please note:** The Dlt Message Format, available Commands, and Protocol (to com-

10 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

municate with an external logging and tracing tool) are defined in [\[1\]](#page-12-3).

describe a log and trace event in a software. The log and trace message consists of a header and payload.

message. The possible users are SW-Cs, RTE (for VFB

traces), DEM, or DET.

via the VFB.

changes or value changes.

ASCII characters (e.g., ABS0 or COMB).

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym Description APID Application ID CTID Context ID

STMS Timestamp

VERB Verbose VERS Version Number WEID With ECU ID WSID With Session ID WTMS With Timestamp

Term Description:

Log and trace message A log and trace message contains all data and options to

Dlt User A Dlt User represents the source of a generated Dlt

Log Message A Log Message contains debug information like state

Trace Message A Trace messages contains information, which has passed

5

11 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

ECU ID ECU ID is the name of an ECU, composed by four 8-bit

<span id="page-10-1"></span>**2.1 Term and definition**

UEH Use Extended Header

The glossary below includes acronyms, abbreviations and definitions relevant to the

Diagnostic Log and Trace module that are not included in [\[2\]](#page-12-4) or in [\[3\]](#page-12-5).

Dlt Diagnostic Log and Trace MCNT Message Counter

MSBF Most Significant Byte First MSBI Message Bus Info MSCI Message Control Info MSLI Message Log Info MSTP Message Type MSTI Message Trace Info NOAR Number of Arguments

messages. If an application / SW-C is instantiated several times, each instance gets a globally unique session ID with respect to the application / context ID. It is possible for an application / SWC to have several simultaneous log or trace

Since Session ID is not specified in AUTOSAR for SW-Cs, the port defined argument values shall be used for this

identifies the application / SW-C a log and trace message

The Application ID is composed by four 8-bit ASCII

Messages generated by an application / SW-C. The

• Each ApplicationID can own several Context IDs. • Context IDs are grouped by Application IDs.

the tuple "ApplicationID" and "ContextId". Four 8-bit ASCII characters compose the ContextId.

Message ID is statically fixed at development or

• Context IDs shall be unique within an Application ID. • The source of a log and trace message is identified using

is transported by the message itself. A Message ID identifies a kind of log or trace message uniquely. It can be used for identifying the source (in source code) of a message and it can be used for characterizing the payload of a message. A

trace messages provided by ECUs using the Dlt module.

sessions, if it has several ports opened to Dlt.

4

number.

session.

originates from.

following rules apply:

configuration time.

Log Message.

should be sent.

messages.

characters.

Session A session is a logical entity of source of log or trace

Session ID Session ID is the identification number of a log or trace

Application ID Application ID is an abbreviation of an application / SW-C. It

Context ID Context ID is a user defined identifier to group Log and Trace

Message ID Messaged ID is the ID to characterize the information, which

Log and trace level A log level defines a classification for the severity grade of a

Trace status The trace status provides information, if a trace message

Log Channel A physical Communication bus which is used to transmit Dlt

External client An external client is a tool to control, monitor, and store log /

12 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Term Description:

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-3"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_FO\_TR\_Glossary

<span id="page-12-5"></span>[3] Requirements on Log and Trace

Basic Reference Model <https://www.iso.org> ISO/IEC 7498-1:1994

<span id="page-12-8"></span>[6] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-12-9"></span>[7] Specification of PDU Router

<span id="page-12-11"></span>[9] Specification of GPT Driver

AUTOSAR\_FO\_RS\_LogAndTrace

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-12-13"></span>[11] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-12-12"></span>[10] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-12-14"></span>[12] Specification of Diagnostic Event Manager

<span id="page-12-2"></span>**3.2 Related standards and norms**

[\[4,](#page-12-6) ISO-7498-1]

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

13 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-12-10"></span>[8] Specification of NVRAM Manager

<span id="page-12-4"></span>[2] Glossary

AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-12-7"></span>[5] General Specification of Basic Software Modules

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-12-6"></span>[4] ISO 7498 – Information processing systems – Open Systems Interconnection –

AUTOSAR provides a General Specification on Basic Software [\[5\]](#page-12-7) which is also valid

14 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-13-0"></span>**3.3 Related specification**

for Dlt.

<span id="page-14-0"></span>**4 Constraints and assumptions**

<span id="page-14-2"></span>**4.2 Applicability to car domains**

This basic software module can be used for all car domains.

VFB Trace only supports the non-verbose mode. I.e., the Dlt module will send out the arguments in a raw format, simply doing a memory copy of the arguments to the trace

The Dlt data type model does NOT support arbitrarily nested complex data types, which AUTOSAR does. So there is no generic way to transform arguments given to the VFB

An ASAM Fibex description cannot be generated by the Dlt module as the in-memory representation might not be compliant to the SWCD data type description of the argu-

15 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Trace hook functions into Dlt data types needed for the verbose mode.

<span id="page-14-1"></span>**4.1 Limitations**

message.

ments.

<span id="page-15-0"></span>**5 Dependencies to other modules**

assignments, the NvM module[\[8\]](#page-12-10) can optionally be used.

The RTE [\[6\]](#page-12-8) (including the VFB and the BSW Scheduler) is used to interact with SW-Cs to generate Log and Trace messages and to call the Dlt module's Tx function cyclically.

In order to transmit Dlt messages on the communication bus, the Dlt module interacts

In order to load and store altered configurations like filter settings and/or Log Channel

In order to derive a time stamp, the GPT module[\[9\]](#page-12-11) can be used for this purpose.

In order to get a synchronized time value (Local Time Base derived from Global Time Base) in standard/extended format., the StbM module[\[10\]](#page-12-12) can be used for this purpose.

In order to be able to report default errors and to forward DET errors to the communication bus, the Dlt module has to interact with the DET module[\[11\]](#page-12-13). However, the

In order to be able to report development errors and to transmit DEM events on the communication bus, the Dlt module has to interact with the DEM module[\[12\]](#page-12-14) using a CDD and/or a SW-C. No standardized interaction between DEM and DLT is available.

16 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-15-1"></span>**5.1 RTE**

<span id="page-15-3"></span>**5.3 NvM**

<span id="page-15-4"></span>**5.4 GPT**

<span id="page-15-5"></span>**5.5 StbM**

<span id="page-15-6"></span>**5.6 DET**

<span id="page-15-7"></span>**5.7 DEM**

interaction with DET is optional.

<span id="page-15-2"></span>**5.2 PDU Router**

with the PDU Router[\[7\]](#page-12-9).

<span id="page-16-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-16-5"></span><span id="page-16-3"></span>**[RS\_LT\_00008]** [\[SWS\\_Dlt\\_00284\]](#page-22-1)

<span id="page-16-1"></span>**[RS\_LT\_00032]** [\[SWS\\_Dlt\\_00643\]](#page-17-3)

<span id="page-16-19"></span><span id="page-16-6"></span>**[RS\_LT\_00034]** [\[SWS\\_Dlt\\_00516\]](#page-67-2) **[RS\_LT\_00036]** [\[SWS\\_Dlt\\_00003\]](#page-25-1)

> able to initialize variables and hardware in a separate initialization

implemented by AUTOSAR Basic Software Modules shall be void

post-build configuration

function to read out the version information of a dedicated module

configuration structure as single

**Table 6.1: Requirements Tracing**

17 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-16-12"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-9"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-16-14"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-16-15"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-16-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-16-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-16-8"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

implementation

<span id="page-16-10"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-16-17"></span><span id="page-16-16"></span>**[RS\_LT\_00003]** [\[SWS\\_Dlt\\_00241\]](#page-50-1) [\[SWS\\_Dlt\\_00243\]](#page-49-1) **[RS\_LT\_00004]** [\[SWS\\_Dlt\\_00252\]](#page-53-1) [\[SWS\\_Dlt\\_00254\]](#page-54-2) **[RS\_LT\_00006]** [\[SWS\\_Dlt\\_00430\]](#page-24-2) [\[SWS\\_Dlt\\_00432\]](#page-52-2)

<span id="page-16-4"></span>**[RS\_LT\_00009]** [\[SWS\\_Dlt\\_00276\]](#page-22-2) [\[SWS\\_Dlt\\_00277\]](#page-22-3)

<span id="page-16-2"></span>**[RS\_LT\_00033]** [\[SWS\\_Dlt\\_00021\]](#page-20-2) [\[SWS\\_Dlt\\_00245\]](#page-51-1)

<span id="page-16-18"></span><span id="page-16-7"></span>**[RS\_LT\_00038]** [\[SWS\\_Dlt\\_00252\]](#page-53-1) [\[SWS\\_Dlt\\_00254\]](#page-54-2) **[RS\_LT\_00039]** [\[SWS\\_Dlt\\_00078\]](#page-26-2) [\[SWS\\_Dlt\\_00453\]](#page-48-1)

The following tables reference requirements specified in an upper tracing level context and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement, this means that this requirement is not fulfilled by this document.

[\[SWS\\_Dlt\\_00285\]](#page-22-4)

[\[SWS\\_Dlt\\_00769\]](#page-52-3)

[\[SWS\\_Dlt\\_00239\]](#page-47-3)

[\[SWS\\_Dlt\\_00239\]](#page-47-3)

[\[SWS\\_Dlt\\_00239\]](#page-47-3)

[\[SWS\\_Dlt\\_00271\]](#page-48-2)

[\[SWS\\_Dlt\\_00239\]](#page-47-3)

[\[SWS\\_Dlt\\_00239\]](#page-47-3)

[\[SWS\\_Dlt\\_00239\]](#page-47-3)

[\[SWS\\_Dlt\\_00239\]](#page-47-3) [\[SWS\\_Dlt\\_00437\]](#page-45-4)

SW-Cs

non-volatile

wildcards

wildcards

Channel(s)

output path

LogChannel

the DLT module

Channel

<span id="page-17-0"></span>**7 Functional specification**

The following chapters describe the AUTOSAR specific data and control paths the Dlt module needs for the interaction with SW-Cs, PduR, and an external client (logging

The Dlt Protocol specifies all sorts of Dlt Commands which are identified by unique Service IDs. The Dlt Commands are used to modify the behavior of the Dlt module at runtime, e.g., fetching information about the current Dlt configuration or altering filter

<span id="page-17-3"></span>**[SWS\_Dlt\_00643] Supported Service ID to Dlt Command Name mapping**

0x02 SetTraceStatus Enable/Disable Trace Messages 0x03 GetLogInfo Return the LogLevel for registered

0x04 GetDefaultLogLevel Return the Log Level for wildcards 0x05 StoreConfiguration Store the current configuration

0x06 ResetToFactoryDefault Set the configuration back to default 0x0A SetMessageFiltering Enable/Disable the Dlt filters 0x11 SetDefaultLogLevel Set the LogLevel for wildcards 0x12 SetDefaultTraceStatus Enable/Disable Trace Messages for

0x15 GetDefaultTraceStatus Get the current TraceLevel for

0x17 GetLogChannelNames Return the name(s) of the Log

0x1F GetTraceStatus Get the current trace status (on/off) 0x20 SetLogChannelAssignment Add/ Remove the given LogChannel as

0x21 SetLogChannelThreshold Set the filter threshold for the given Log

0x22 GetLogChannelThreshold Get the filter threshold for the given

0x23 BufferOverflowNotification Indication of a buffer overflow within

0x24 SyncTimeStamp Reports synchronized absolute time 0x13 GetSoftwareVersion Get the ECU software version

18 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Service ID Dlt Command Name Description 0x01 SetLogLevel Set the Log Level

<span id="page-17-1"></span>**7.1 Dlt specification**

<span id="page-17-2"></span>**7.1.1 Dlt commands**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-1)

tool).

settings.

d

**Note:** The layouts of the defined Dlt Commands, which can be received via Dlt Control

The Dlt module offers interfaces SW-Cs can use for sending Log and Trace Messages

Optionally, SW-Cs can provide a port for notifications on log level threshold and trace status changes, which are provided by the Dlt module separately for every tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1). These notifications can be used to avoid already the generation of Log and Trace Messages by the SW-Cs, instead of

Since the Dlt module supports multiple instances of SW-Cs, which use the same tuples of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1), an additional [DltSwcSessionId](#page-109-1)) parameter allows distinguishing log/trace messages from different instances of the

To separate those SW-Cs technically from each other and to avoid that SW-Cs have to use unique [DltSwcSessionId](#page-109-1))s in calls to [SendLogMessage](#page-83-0)/[SendTraceMessage](#page-84-0) (details, see next chapters), the Dlt module provides a dedicated [PPortPrototype](#page-138-1) per configured SW-C (see configuration parameter [DltSwcSessionId](#page-109-1)) where the

If a configured SW-C is marked as being interested in notifications on log level and trace state changes, the Dlt module also provides a corresponding [RPortPrototype](#page-138-2)

The information, which SW-C is responsible for which [DltSwcApplicationId](#page-112-0)[/](#page-112-1) [DltSwcContextId](#page-112-1) tuples, is configured for the SW-C and/or updated by the SW-C during runtime with a call to [Dlt\\_RegisterContext](#page-51-2) and [Dlt\\_UnregisterCon-](#page-52-4)

<span id="page-18-1"></span>**Figure 7.1: Interaction with SW-C (Port configuration)**

19 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

c

Messages, are defined in [\[1\]](#page-12-3).

as shown in [7.1.](#page-18-1)

same SW-C.

<span id="page-18-0"></span>**7.1.2 Dlt interaction with software components**

having them to be filtered out later on by the Dlt module.

SessionId is managed as a port-defined-argument.

to notify the respective SW-C.

[text](#page-52-4) respectively.

<span id="page-19-1"></span>**[SWS\_Dlt\_00644]** dThe Dlt module shall provide a [PPortPrototype](#page-138-1), [SwcMessage-](#page-94-3)[Service](#page-94-3), typed by interface [DltSwcMessageService](#page-82-1) for each configured SW-C

<span id="page-19-2"></span>**[SWS\_Dlt\_00645]** dThe [PPortPrototype](#page-138-1) [SwcMessageService](#page-94-3) typed by interface [DltSwcMessageService](#page-82-1) has [Dlt\\_SessionIDType](#page-86-4) as a port-defined argument.c

<span id="page-19-3"></span>**[SWS\_Dlt\_00646]** dThe Dlt module shall provide an [RPortPrototype](#page-138-2), [Session-](#page-94-4)[ControlCallback](#page-94-4), typed by interface [LogTraceSessionControl](#page-80-1), for each configured SW-C (see configuration container DltSwc), where the configuration parameter [DltSwcSupportLogLevelAndTraceStatusChangeNotification](#page-110-0) is set to

<span id="page-19-4"></span>**[SWS\_Dlt\_00647]** dThe [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) tuples for which the SW-C is responsible for and therefore needs to be notified in case of log level or trace state changes shall be deduced from configuration parameter [DltSwc-](#page-112-2)

The Dlt module is able to inform SW-Cs about a log level change. For this purpose, they have to register at the Dlt module, using a tuple of [DltSwcApplicationId](#page-112-0)[/](#page-112-1)

**Note:**Because the development of SWCs are part of this specification, the Dlt module

<span id="page-19-5"></span>**[SWS\_Dlt\_00765]** dThe Dlt module shall remember all tuples of [DltSwcApplica](#page-112-0)[tionId](#page-112-0)s and [DltSwcContextId](#page-112-1)s of the SW-Cs, which register to the Dlt module.c

<span id="page-19-6"></span>**[SWS\_Dlt\_00766]** dThe Dlt module shall manage a log level and a trace state for every

**Note:** In addition, a dynamic registration supports the possibility for the Dlt module to see which SW-C/runnable is active and which not. This is essential to know which

When a SW-C is calling the [Dlt\\_RegisterContext](#page-51-2) method of the [DltSwcMes](#page-82-1)[sageService](#page-82-1) interface, a port defined argument value is provided [sessionId](#page-51-3) to the

20 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-19-0"></span>**7.1.2.1 Registering ApplicationIDs and ContextIds to Dlt**

tuple of [DltSwcApplicationId](#page-112-0) and [DltSwcContextId](#page-112-1).c

SW-C to inform in case of a log level or trace status change.

(see [DltSwc](#page-109-2)).c

TRUE.c

[Context](#page-112-2) .c

Dlt module.

[DltSwcContextId](#page-112-1) at runtime.

has to collect this information at runtime.

The value of this port defined argument corresponds to [LogTraceSessionControl](#page-80-1) interface of the SW-C/runnable for providing information about the changing of a log

dThe Dlt module shall remember the relation between the registered tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1), and the port interface where this tuple

<span id="page-20-3"></span>**[SWS\_Dlt\_00768]** dIf the parameter [DltGeneralRegisterContextNotifica](#page-102-0)[tion](#page-102-0) is set to TRUE, every time [Dlt\\_RegisterContext](#page-51-2) is called, the Dlt module shall send the Dlt Control Message [Dlt\\_GetLogInfo](#page-54-3) containing the provided

In case a SW-C is going to be stopped, it should unregister itself. This information can be used to inform an external client (e.g. a logging device) about the current SW-C

<span id="page-20-4"></span>**[SWS\_Dlt\_00773]** dThe Dlt module shall delete all tuples of [DltSwcApplica](#page-112-0)[tionId](#page-112-0)s and [DltSwcContextId](#page-112-1)s of the SW-Cs which unregister to the Dlt module

**Note:** For these tuples, the Dlt module will not try to notify the corresponding SWC any

<span id="page-20-5"></span>**[SWS\_Dlt\_00774]** dIf the parameter [DltGeneralRegisterContextNotifica](#page-102-0)[tion](#page-102-0) is set to TRUE, every time [Dlt\\_UnregisterContext](#page-52-4) is called, the Dlt module shall send the Dlt Control Message [Dlt\\_GetLogInfo](#page-54-3) containing the provided [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) with parameter [status](#page-55-1) set to 5.c

<span id="page-20-1"></span>**7.1.2.3 Using port defined argument values for the definition of SessionIds**

For every function call of [Dlt\\_SendLogMessage](#page-50-2), [Dlt\\_SendTraceMessage](#page-49-2), [Dlt\\_-](#page-51-2) [RegisterContext](#page-51-2) and [Dlt\\_UnregisterContext](#page-52-4), a port defined argument value

21 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

level to the SW-C/runnable.

*Upstream requirements:* [RS\\_LT\\_00033](#page-16-2)

[DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1).c

from the list of registered applications.c

more about LogLevel changes.

needs to be provided.

<span id="page-20-0"></span>**7.1.2.2 Unregistering ApplicationIDs and ContextIds to Dlt**

<span id="page-20-2"></span>**[SWS\_Dlt\_00021]**

is registered.c

status.

<span id="page-21-2"></span>**[SWS\_Dlt\_00022]** dPort defined argument values shall be used by the Dlt module as

**Note:** A session is the part of a SW-C for which a log level monitor is responsible. For each log level monitor the same SessionId (port defined argument value) shall be

SessionID. The value shall start at 0x1000 (for BSW modules the module ID is taken).c

<span id="page-21-4"></span>**[SWS\_Dlt\_00332]** dEach port of a SW-C connected to the Dlt module shall have a unique SessionId as port defined argument. The range of SessionIds shall be contin-

The VFB trace is specified in the RTE. The meaning of VFB trace is an implicit (system inherent) forwarding of SW-C communication data (which flows over the RTE) to the Dlt module. Trace means in this case that no explicit call by the SW-C is made to forward this data to Dlt. This section describes the interaction of the RTE with the Dlt module

In case the Dlt module is used as a VFB trace client, the RTE has to be configured accordingly. This means that the RTE configuration parameter RteVfbTraceClientPrefix

The configuration, whether VFB tracing is enabled at all and which traceable events

From its configuration, the RTE generator then updates in Generation Phase the RTEs Basic Software Module Description with BswModuleEntries for each configured VFB trace hook function. Those BswModuleEntries exactly describe the expected function

• The rest of the expected signature is defined by the contained arguments.

The Dlt module has to provide the implementation for all BswModuleEntries, which are referenced by the attribute outgoingCallback of the BswModuleDescription of the RTE,

22 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

to record a VFB trace and the internal control of the trace data.

are supported/activated, is solely configured in the RTE module.

• The expected function name is defined by the [shortName](#page-139-0).

<span id="page-21-1"></span>**7.1.3.1 Interfaces provided by Dlt for VFB traces**

prototype the configured trace clients have to provide:

whose [shortName](#page-139-0) starts with "Rte\_Dlt".

has to be configured with value "Dlt".

<span id="page-21-3"></span>**[SWS\_Dlt\_00023]** dThe port defined argument value corresponds to the defined

SessionIds.c

used.

uous.c

<span id="page-21-0"></span>**7.1.3 VFB trace**

<span id="page-22-1"></span>**[SWS\_Dlt\_00284]**

<span id="page-22-2"></span>**[SWS\_Dlt\_00276]**

in the SWS RTE.c

<span id="page-22-4"></span>**[SWS\_Dlt\_00285]**

<span id="page-22-3"></span>**[SWS\_Dlt\_00277]**

provided.c

SWS.c

*Upstream requirements:* [RS\\_LT\\_00008](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00009](#page-16-4)

<span id="page-22-0"></span>**7.1.3.2 Generating hook functions**

*Upstream requirements:* [RS\\_LT\\_00009](#page-16-4)

called by the generated hook functions.c

*Upstream requirements:* [RS\\_LT\\_00009](#page-16-4)

called. This call shall be in non-verbose mode.c

dThe Dlt module shall be compliant to the VFB trace described in the AUTOSAR\_RTE\_

dThe Dlt module shall provide the possibility to trace all kinds of trace events described

<span id="page-22-5"></span>**[SWS\_Dlt\_00027]** dThe Dlt module shall provide the implementation of the hook functions for every configured event given by an BswModuleEntry, which owns a [short-](#page-139-0)[Name](#page-139-0) starting with "Rte\_Dlt" provided by the BswModuleDefinition of the RTE.c

<span id="page-22-8"></span>**[SWS\_Dlt\_00335]** dThe prototype of this hook function is to be taken from the Bsw

dBecause the interface [Dlt\\_SendTraceMessage](#page-49-2) is a SW-C interface, an internal function which is equivalent to [Dlt\\_SendTraceMessage](#page-49-2), shall be implemented to be

dIn the hook function the internal representation of [Dlt\\_SendTraceMessage](#page-49-2) shall be

<span id="page-22-6"></span>**[SWS\_Dlt\_00278]** dThe payload for this hook function call shall be filled with the arguments provided by the hook function. All data transported with the arguments shall be

<span id="page-22-9"></span>**[SWS\_Dlt\_00632]** dThe argument data shall be written in raw format to the payload.c

23 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-22-7"></span>**[SWS\_Dlt\_00279]** dEvery hook function shall get its own [DltSwcContextId](#page-112-1).

ModuleEntry of the BSWModuleDescription of the RTE.c

In some cases some events can be bundled to the same ContextId. This shall mostly

<span id="page-23-7"></span>**[SWS\_Dlt\_00484]** dThe Message Type (MSTP) entry in the generated trace message shall be set to [DLT\\_TYPE\\_APP\\_TRACE](#page-46-2), the Message Trace Info (MSTI) entry in this

<span id="page-23-1"></span>**[SWS\_Dlt\_00280]** dBecause non-verbose mode is used, a unique Message ID as defined in [\[SWS\\_Dlt\\_00031\]](#page-25-2) shall be used for each call to [Dlt\\_SendTraceMessage](#page-49-2).c

**Note:** The description for the Message ID-payload shall be generated and provided. This description can be generated from the SW-C description file, were the interface is

<span id="page-23-2"></span>**[SWS\_Dlt\_00281]** dIn each hook function the trace status of the ContextId shall be

Check the trace status of the ContextId before calling Dlt\_SendTraceMessage

<span id="page-23-3"></span>**[SWS\_Dlt\_00282]** dDlt shall use for every VFB trace hook function an own [DltSwc-](#page-112-1)[ContextId](#page-112-1) and thus handle for every VFB trace [DltSwcContextId](#page-112-1) a separate trace

<span id="page-23-4"></span>**[SWS\_Dlt\_00283]** dA separate function shall be implemented to modify the trace status of VFB trace hook functions. This function shall be harmonized with the SW-C

<span id="page-23-6"></span>**[SWS\_Dlt\_00377]** dThe ApplicationID, ContextId and Message ID of a Log Message

24 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

"vfb\_actual\_trace\_status\_contextXY" holds the trace status for a specific ContextId

be done if a very large number of signals are traced.c

case shall be set to [DLT\\_TRACE\\_VFB](#page-90-2).c

if (vfb\_actual\_trace\_status\_contextXY) { <internal\_Dlt\_SendTraceMessage>(...);

status. This can be done with a separate variable.c

sent for a DEM event shall have the following values:

[LogTraceSessionControl](#page-80-1) interface.c

<span id="page-23-0"></span>**7.1.4 Log messages from DEM**

ApplicationID = "DEM"

ContextId = "STD0"

described.

/\*

\*/

c

checked, such that:

<span id="page-23-5"></span>**[SWS\_Dlt\_00337]** dThe ApplicationID shall be "VFBT".c

MessageID = 0x00000001c

[DetForwardErrorTrace](#page-52-5).

<span id="page-24-2"></span>**[SWS\_Dlt\_00430]**

out capability of DET.c

ApplicationID = "DET"

LogLevel = "Error"c

sage.

MessageID = 0x00000002

ContextId = "STD"

<span id="page-24-0"></span>**7.1.5 Log messages from DET**

*Upstream requirements:* [RS\\_LT\\_00006](#page-16-5)

send by DET shall have the following values:

<span id="page-24-1"></span>**7.1.6 Recommendation for generation of Message IDs**

that is responsible for the uniqueness of the Message IDs.

so uniqueness for the ECU can be guaranteed.

SW-Cs and BSW modules can report errors to the DET module. Such errors can be forwarded to the Dlt module as messages with a suitable content using the [Dlt\\_-](#page-52-5)

**Note:** All parameters from the DET function Det\_ReportError are forwarded to the

dThe Dlt module shall provide the [Dlt\\_DetForwardErrorTrace](#page-52-5) function for the fan-

<span id="page-24-3"></span>**[SWS\_Dlt\_00376]** dThe ApplicationID, ContextId and MessageID of the Log Message

The payload of non-verbose messages contains the Message ID. The Message ID shall be unique for an ECU. The problem is that Message IDs are provided by a SW-C (the user of Dlt) and at the point in time when coding of the log and trace message calls are done there is no instance to guarantee the uniqueness of used Message IDs.

A possible solution is to map all Log Messages in a virtual memory segment and then use the memory address as Message ID. Another solution is to have an authoring tool

In addition, it could be possible to fix Message ID values during the post build process,

It is important to provide for every Message ID a description for the associated mes-

25 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Dlt function [Dlt\\_DetForwardErrorTrace](#page-52-5) by the DET fan-out capability.

<span id="page-25-2"></span>**[SWS\_Dlt\_00031]** dMessageIds used for DEM (0x00000001) and DET ( 0x00000002), and Trace Messages (0x00000003) are reserved and therefore not

The Dlt module specifies several configuration parameters, which can be reconfigured

This means, that those configuration parameters respectively data structures, which are based on them, have to be loaded into runtime variables during the startup of the

In addition, it might happen that SW-Cs and/or BSW modules are already generating log and trace data even though the Dlt module itself has not been initialized yet. For this scenario, the Dlt module offers the possibility to buffer even this data until the Dlt

dThe Dlt module shall be able to buffer data coming from calls to [Dlt\\_SendLogMes](#page-50-2)[sage](#page-50-2) and/or [Dlt\\_SendTraceMessage](#page-49-2) even if the Dlt module has not been initialized

<span id="page-25-4"></span>**[SWS\_Dlt\_00648]** dWhen the [Dlt\\_Init](#page-47-4) is called, the optional timer [DltGeneral-](#page-103-0)

<span id="page-25-5"></span>**[SWS\_Dlt\_00649]** dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is disabled, static

<span id="page-25-3"></span>**[SWS\_Dlt\_00005]** dAs soon as the Dlt module is initialized by [Dlt\\_Init](#page-47-4) and the optional timer [DltGeneralStartUpDelayTimer](#page-103-0) has expired, all the log and trace data, which has been buffered meanwhile, shall be processed according to

26 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

during runtime via API calls or via Dlt control messages.

The described functionalities result in the requirements below:

[StartUpDelayTimer](#page-103-0) shall be started if configured.c

Dlt module configuration shall be used for initialization.c

[\[SWS\\_Dlt\\_00651\]](#page-29-2), using the configured filter settings.c

usable for SW-Cs.c

Dlt module.

module is initialized.

<span id="page-25-1"></span>**[SWS\_Dlt\_00003]**

yet.c

*Upstream requirements:* [RS\\_LT\\_00036](#page-16-6)

<span id="page-25-0"></span>**7.1.7 Startup behavior**

<span id="page-26-0"></span>**7.1.8 Persistent storage of configuration**

NVRamManager module has been initialized.

uration persistently.c

the first startup of the ECU.

*Upstream requirements:* [RS\\_LT\\_00039](#page-16-7)

<span id="page-26-2"></span>**[SWS\_Dlt\_00078]**

figuration values, which are modifiable during runtime.

stored Dlt configuration shall be used as initial values.c

the Dlt Command [Dlt\\_StoreConfiguration](#page-56-2).c

<span id="page-26-1"></span>**7.1.9 Sending of Log and Trace Messages**

PDU Router is representing the sink.

communication bus:

that this configuration is recovered after an ECU reset or restart.

Dlt module has to verify the validity of the non-volatile blocks used.c

The Dlt module offers the possibility to store configuration data in the NVRamManager module. Therefore, it is recommended to call the [Dlt\\_Init](#page-47-4) function only after the

The persistency functionality of the Dlt module supports the non-volatile saving of con-

The idea is to allow to customize the logging configuration during runtime and to assure

<span id="page-26-5"></span>**[SWS\_Dlt\_00451]** dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, nonvolatile memory blocks shall be used by the Dlt module to store the current Dlt config-

<span id="page-26-4"></span>**[SWS\_Dlt\_00449]** dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, the

<span id="page-26-3"></span>**[SWS\_Dlt\_00350]** dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, the

**Note:** Initial values in this case are the initial values for the persistent stored values for

dStoring the current configuration to NvRAM shall only be done if the parameter [Dlt-](#page-101-0)[GeneralNvRAMSupport](#page-101-0) is enabled and the storing has been explicitly requested by

**Note:** To store the current configuration to NvRAM, the API NvM\_WriteBlock is used.

The Dlt data path describes the flow a Dlt Log and Trace Message takes from the source to the sink. The source can be either a SW-C or a BSW module, whereas the

Figure [7.2](#page-27-0) provides an overview of the separate steps to send a Dlt message on the

27 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-27-0"></span>**Figure 7.2: Example Tx Data Path**

Sending of Log and Trace messages is done with the dedicated functions [Dlt\\_Send-](#page-50-2)

Two additional functions exist that allow to give additional attributes to Log and Trace messages. These functions are named [Dlt\\_SendLogMessageWithAttributes](#page-63-1) and [Dlt\\_SendTraceMessageWithAttributes](#page-64-2) respectively. These two are pure supersets of the previously mentioned ones, which remain in the Standard for backwards-compatibility and convenience purposes, for the common case where no

Please note that throughout this document, whenever the functions [Dlt\\_Send-](#page-50-2)[LogMessage](#page-50-2) or [Dlt\\_SendTraceMessage](#page-49-2) are being mentioned, these need to be understood as a shorthand notation a for [Dlt\\_SendLogMessage](#page-50-2) or [Dlt\\_SendLogMes](#page-63-1)[sageWithAttributes](#page-63-1) and [Dlt\\_SendTraceMessage](#page-49-2) or [Dlt\\_SendTraceMes-](#page-64-2)

28 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[sageWithAttributes](#page-64-2) respectively, unless otherwise noted.

[LogMessage](#page-50-2) and [Dlt\\_SendTraceMessage](#page-49-2).

additional attributes are needed.

dCalling the function [Dlt\\_SendLogMessageWithAttributes](#page-63-1) with the parameter attributes set to NULL shall be equivalent to calling the function [Dlt\\_SendLogMes-](#page-50-2)

dCalling the function [Dlt\\_SendTraceMessageWithAttributes](#page-64-2) with the parameter attributes set to NULL shall be equivalent to calling the function [Dlt\\_SendTraceMes-](#page-49-2)

dIf the configuration parameter [DltProtocolVersion](#page-105-0) is set to 1, a call to [Dlt\\_SendLogMessageWithAttributes](#page-63-1) or [Dlt\\_SendTraceMessageWithAt](#page-64-2)[tributes](#page-64-2) where the attribute's argument is non-NULL, shall return with DLT\_E\_-

<span id="page-28-0"></span>**[SWS\_Dlt\_00650]** dThe following steps describe the logical order, in the context of

• Apply the current LogChannel threshold (see chapter *"Apply LogChannel*

• Copy Dlt message to LogChannel specific buffer (see chapter *"Copying Dlt mes-*

• Apply the message attributes, if any are present and supported (see chapter

**Note:** Because of optimizations in an implementation, the order might be changed. For instance, a typical optimization could be, that the Dlt header, which is created by Dlt module for each Dlt message, is NOT saved to the LogChannel specific buffer per Dlt message, but is created on-the-fly directly before sending the message to PduR.

29 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

calls to [Dlt\\_SendLogMessage](#page-50-2) or [Dlt\\_SendTraceMessage](#page-49-2):

• Filter message (see chapter *"Message filtering"*)

• Generate timestamp (see chapter *"Generating the timestamp"*)

• Check Message length (see chapter *"Check message length"*)

• Select target LogChannel(s) (see chapter *"Select target LogChannel"*)

*"Apply the message attributes, if any are present and supported"*)

<span id="page-28-3"></span>**[SWS\_Dlt\_00787]** *Status:* DRAFT

<span id="page-28-1"></span>**[SWS\_Dlt\_00782]** *Status:* DRAFT

<span id="page-28-2"></span>**[SWS\_Dlt\_00783]** *Status:* DRAFT

NOT\_SUPPORTED.c

*LogLevelThreshold"*)

c

*sage to the LogChannel buffer"*)

[sage](#page-50-2) with the remaining parameters.c

[sage](#page-49-2) with the remaining parameters.c

<span id="page-29-2"></span>**[SWS\_Dlt\_00651]** dThe following steps have to be taken deferred/decoupled from the

• Send Dlt message to PduR according to TrafficShaping settings (see chapter

• Create Dlt Header according to header settings (see chapter *"Create Dlt message*

• Remove the Dlt message from the LogChannel specific buffer (see chapter *"Re-*

Depending of the current configuration, a timestamp may be added to the Dlt message.

<span id="page-29-3"></span>**[SWS\_Dlt\_00652]** dOnly if the parameter [DltHeaderUseTimestamp](#page-116-0) is set to TRUE,

<span id="page-29-4"></span>**[SWS\_Dlt\_00653]** dIf the parameter [DltHeaderUseTimestamp](#page-116-0) is set to TRUE, but the Dlt module cannot fetch a timestamp for any reason, the timestamp shall be set to

<span id="page-29-5"></span>**[SWS\_Dlt\_00654]** dIf the parameter [DltHeaderUseTimestamp](#page-116-0) is set to TRUE and [DltGeneralGptChannelRef](#page-105-1) is configured, the Dlt module shall call the API Gpt\_GetTimeElapsed with the configured channel reference (see [DltGeneral-](#page-105-1)

<span id="page-29-6"></span>**[SWS\_Dlt\_00655]** dIf the parameter [DltHeaderUseTimestamp](#page-116-0) is set to TRUE and [DltGeneralStbMTimeBaseRef](#page-106-0) is configured, the Dlt module shall call the API StbM\_GetCurrentTime with the configured time base reference (see [DltGeneral-](#page-106-0)[StbMTimeBaseRef](#page-106-0)) to fetch the current synchronized time and calculate the elapsed

Message filtering means to accept or discard an incoming log or trace message based on the [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) tuple, which is assigned to that

30 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

context of calls to [Dlt\\_SendLogMessage](#page-50-2) or [Dlt\\_SendTraceMessage](#page-49-2):

*"Sending messages from LogChannel Buffer"*)

*moving messages from LogChannel buffer"*)

<span id="page-29-0"></span>**7.1.9.1 Generating the timestamp**

shall the Dlt module fetch a timestamp.c

[GptChannelRef](#page-105-1)) to fetch the elapsed time.c

*header"*)

0x00000000.c

time.c

message.

<span id="page-29-1"></span>**7.1.9.2 Message filtering**

c

Filtering differs slightly between Log Messages ([Dlt\\_SendLogMessage](#page-50-2)) and trace

<span id="page-30-0"></span>**[SWS\_Dlt\_00656]** dFor Dlt Log Messages, the highest LogLevel Threshold shall be

<span id="page-30-1"></span>**[SWS\_Dlt\_00657]** dFor Dlt Log Messages, the lowest LogLevel Threshold shall be

**Note:** The [Dlt\\_MessageLogLevelType](#page-90-5) defines all possible Log Message filter lev-

<span id="page-30-2"></span>**[SWS\_Dlt\_00658]** dFor Log Message filtering the Dlt internally manages LogLevel threshold to [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) tuple mappings (see con-

<span id="page-30-3"></span>**[SWS\_Dlt\_00659]** dFor trace message filtering the Dlt internally manages trace activation state to [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) tuple mappings (see con-

**Note:** The matching algorithm for finding the proper mapping element (containing a threshold log level value in the Log Message case respectively containing a trace activation state in the trace message case) is identical for Log Messages and trace mes-

<span id="page-30-4"></span>**[SWS\_Dlt\_00661]** dThe Dlt module shall find a matching mapping element (log level threshold respectively trace activation state) for the [DltSwcApplicationId](#page-112-0)[/](#page-112-1) [DltSwcContextId](#page-112-1) tuple contained in a [Dlt\\_SendLogMessage](#page-50-2) or [Dlt\\_Send-](#page-49-2)

• Check whether a mapping element exists, where [DltSwcApplicationId](#page-112-0)[/](#page-112-1) [DltSwcContextId](#page-112-1) tuple of mapping element equals to the [DltSwcApplica](#page-112-0)[tionId](#page-112-0)/[DltSwcContextId](#page-112-1) tuple of the log/trace message. If such a mapping

• In case no match has been found in step 1, check whether a mapping element exists, where the [DltSwcApplicationId](#page-112-0) equals the ApplicationID of the log/ trace message and the [DltSwcContextId](#page-112-1) of mapping element equals wildcard (value 0x00000000). If such a mapping element exists, the matching mapping

• In case no match has been found in step 1 and 2, the matching mapping element is the current DefaultLogLevelThreshold respectively the current Default

31 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[TraceMessage](#page-49-2) call. To do so, the following steps shall be performed:

element exists, the matching mapping element is found.

messages ([Dlt\\_SendTraceMessage](#page-49-2)).

figuration parameter [DltLogLevelThreshold](#page-121-1)).c

figuration parameter [DltTraceStatusAssignment](#page-125-1)).c

defined as [DLT\\_LOG\\_VERBOSE](#page-90-3)c

defined as [DLT\\_LOG\\_OFF](#page-90-4).c

element is found.

TraceStatus.

els.

sages.

<span id="page-31-2"></span>**[SWS\_Dlt\_00662]** dIn the [Dlt\\_SendLogMessage](#page-50-2) case, the found mapping element is a log level threshold. If the log level value of the Log Message is numerically higher than this log level threshold, the Log Message is not further processed and [E\\_OK](#page-82-2) is

<span id="page-31-3"></span>**[SWS\_Dlt\_00663]** dIn the [Dlt\\_SendTraceMessage](#page-49-2) case, the found mapping element is a trace activation state. If the value of the trace activation state is FALSE, the

In this step, the Dlt module identifies on which LogChannel(s) the log or trace message

<span id="page-31-4"></span>**[SWS\_Dlt\_00664]** dFor LogChannel selection the Dlt module manages LogChannel to [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) tuple mappings. (see configuration

**Note:** There can be several LogChannels configured for a given [DltSwcApplica](#page-112-0)[tionId](#page-112-0)/[DltSwcContextId](#page-112-1) tuple contained in a [Dlt\\_SendLogMessage](#page-50-2) or [Dlt\\_-](#page-49-2)

<span id="page-31-1"></span>**[SWS\_Dlt\_00665]** dTo find the matching LogChannels for the [DltSwcApplica](#page-112-0)[tionId](#page-112-0)/[DltSwcContextId](#page-112-1) tuple contained in a [Dlt\\_SendLogMessage](#page-50-2) or [Dlt\\_-](#page-49-2)

• From all mapping elements, where [DltSwcApplicationId](#page-112-0)/[DltSwcContex](#page-112-1)[tId](#page-112-1) tuple of mapping element equals to the [DltSwcApplicationId](#page-112-0)/[DltSwc-](#page-112-1)[ContextId](#page-112-1) tuple of the log/trace message, the LogChannel shall be added to

• From all mapping elements, where ApplicationID of mapping element equals to the ApplicationID of the log/trace message AND the ContextId of mapping element equals wildcard (value 0x00000000), the LogChannel shall be added to

• If the list of output LogChannels is still empty after step 1 and 2. The default Log Channel (see configuration parameter [DltDefaultLogChannelRef](#page-127-0)) shall be

32 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

message is not further processed and [E\\_OK](#page-82-2) is returned.c

parameter [DltLogChannelAssignmentSwcContextRef](#page-123-1)).c

[SendTraceMessage](#page-49-2) call, the Dlt module shall do the following steps:

<span id="page-31-0"></span>**7.1.9.3 Select target LogChannel**

c

returned.c

will be transmitted.

[SendTraceMessage](#page-49-2) call.

c

the list of output LogChannels.

the list of output LogChannels.

added to the list of output LogChannels.

<span id="page-32-3"></span>**[SWS\_Dlt\_00666]** dIf the Dlt message length including the required Dlt headers exceeds the configured value given by [DltLogChannelMaxMessageLength](#page-129-0) for all assigned LogChannels, discard this Dlt message and return [DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-82-3).c

**Note:** If the message is short enough for at least one assigned LogChannel, continue to process this message for all LogChannels where the message is short enough.

In this step, the Dlt module decides, individually for each identified log and trace chan-

<span id="page-32-4"></span>**[SWS\_Dlt\_00667]** dLog messages with a log level numerically higher than the configured value of LogChannel threshold for the identified LogChannel shall be discarded and [E\\_OK](#page-82-2) shall be returned. This shall be done on each LogChannel from the list of

<span id="page-32-5"></span>**[SWS\_Dlt\_00668]** dTrace messages shall be filtered out, when the config parameter [DltTraceStatus](#page-126-1) is FALSE for the identified LogChannel. That means they do not

In this step the Dlt module copies the Dlt message to all buffers of the LogChannels,

<span id="page-32-6"></span>**[SWS\_Dlt\_00669]** dThe Dlt module shall copy the log/trace message which has passed the message filters to all assigned target LogChannel buffers where the Dlt message length is not larger than [DltLogChannelMaxMessageLength](#page-129-0) of the re-

<span id="page-32-7"></span>**[SWS\_Dlt\_00670]** dIf there was not enough space to copy the complete message to any of the assigned LogChannel's buffer, [DLT\\_E\\_NO\\_BUFFER](#page-82-4) shall be returned and

In addition, check each assigned buffer whether it was already full before, i.e., check

33 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

output LogChannels for the Log Message, considering [\[SWS\\_Dlt\\_00665\]](#page-31-1).c

<span id="page-32-0"></span>**7.1.9.4 Check message length**

<span id="page-32-1"></span>**7.1.9.5 Apply LogChannel LogLevelThreshold**

nel, whether the current log or trace message may pass or not.

proceed to the next processing step and [E\\_OK](#page-82-2) is returned.c

<span id="page-32-2"></span>**7.1.9.6 Copying Dlt message to the LogChannel buffer**

which the Dlt message is assigned to.

the Dlt log and trace message shall be discarded.

Dlt internal flags to store a buffer overflow event:

• If the buffer overflow flag is currently not set for this buffer:

spective LogChannel.c

**–** Set the buffer overflow flag to indicate the occurrence of a buffer overflow

• Send Dlt Control Message(s) "BufferOverflowNotification" according to the con-

**Note:** The cyclically called [Dlt\\_TxFunction](#page-71-3) checks the status of the buffer overflow flag and the de-bounce time for sending buffer overflow notifications. This function also

<span id="page-33-1"></span>**[SWS\_Dlt\_00671]** dIf a new message has been copied successfully to the assigned LogChannel's buffer, the message counter shall be increased by 1. This message

**Note:** When the Dlt message is going to be transmitted, this message counter value

<span id="page-33-2"></span>**[SWS\_Dlt\_00672]** dIf a new message has been copied successfully to at least one

<span id="page-33-0"></span>**7.1.9.7 Apply the message attributes, if any are present and supported**

Optional attributes can be added to a message when using the APIs [Dlt\\_SendLogMessageWithAttributes](#page-63-1) or [Dlt\\_SendTraceMessageWithAt](#page-64-2)[tributes](#page-64-2), and if the configuration parameter [DltProtocolVersion](#page-105-0) is set to 2 or

The attributes are given as an additional function argument of type pointer to [Dlt\\_-](#page-93-3)

The [Dlt\\_MessageAttributesType](#page-93-3) structure has been designed to be extensible; any future extension of this structure will be provided as new fields, either with an in-band "invalid" state (e.g. a null pointer), or with a separate bool flag denoting the

Therefore, prior to calling a function defined in this standard which reads values from a [Dlt\\_MessageAttributesType](#page-93-3) structure (such as [Dlt\\_SendLogMessageWith-](#page-63-1)[Attributes](#page-63-1)), the application shall ensure that all members of the structure, including any additional non-standardized members, are initialized with default initialization.

34 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**–** The Dlt log and trace message shall be discarded

**–** The Dlt log and trace message shall be discarded

sets back the flag cyclically according to a buffer overflow notification.

counter value shall be stored for the Dlt message.c

LogChannel buffer, DLT\_OK shall be returned.c

will be written into the Message Counter Field (MCNT).

existence of a meaningful value for the subsequent field.

c

higher.

[MessageAttributesType](#page-93-3).

• If the buffer overflow flag for this buffer was already set for this buffer:

figuration. Please refer to chapter (*"BufferOverflowNotification"*)

This can be done, for instance, with:

int i;

}

....

[Dlt\\_MessageAttributesType](#page-93-3) attributes = { 0 };

const char\*\* tags = attributes->messageTags;

for (i = 0; tags && (tags[i] != NULL); ++i) {

<span id="page-34-0"></span>**7.1.9.8 Sending messages from LogChannel Buffer**

const char\* t = tags[i];

sages, to reduce blocking time.

is needed anyway.

Transmit is called.c

the next section.

An implementation might typically read this field with code such as:

The messageTags field of the [Dlt\\_MessageAttributesType](#page-93-3) type constitutes a pointer to an array of strings. This array has to be "terminated" with a null-pointer.

<span id="page-34-5"></span>**[SWS\_Dlt\_00780]** dThe sending of Dlt messages via the PduR API shall be decoupled

• Shortening runtime of calls from the SW-Cs/BSWs which trigger log/trace mes-

• In case traffic shaping functionality is enabled, the transmissions have to be pro-

• In case retry feature is enabled a decoupled BSW entity, which cares for retries,

<span id="page-34-1"></span>**[SWS\_Dlt\_00673]** dThe Dlt module shall transmit Dlt messages collected in the Log

<span id="page-34-2"></span>**[SWS\_Dlt\_00674]** dThe Dlt Message Header shall be assembled before PduR\_Dlt-

**Note:** For details regarding the assembling of the Dlt Message Header, please refer to

<span id="page-34-3"></span>**[SWS\_Dlt\_00675]** dThe Dlt module shall use the PduR\_DltTransmit function to

<span id="page-34-4"></span>**[SWS\_Dlt\_00677]** dThe Dlt module shall monitor a transmit counter for each Dlt message in a LogChannel specific buffer. Each time it calls PduR\_DltTransmit for a Dlt

35 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Channel specific buffer from the context of the [Dlt\\_TxFunction](#page-71-3) function.c

from the [Dlt\\_SendLogMessage](#page-50-2) and [Dlt\\_SendTraceMessage](#page-49-2) API call.c

**Note:** The decoupling is done because of the following reasons:

cessed by an asynchronous cyclic BSW entity anyway.

send the Dlt message with the configured [DltTxPduId](#page-134-1).c

message in the buffer, it shall increment the transmit counter.c

<span id="page-35-0"></span>**7.1.9.9 Create Dlt message header**

[Dlt\\_SendTraceMessageWithAttributes](#page-64-2).

to the rules defined by PRS\_Dlt\_01031.

<span id="page-35-1"></span>**7.1.9.9.1 Assembling the Dlt Header**

erwise, the UEH bit shall be set to 0.c

DIAN.c

TLEENDIAN.c

Otherwise, the TAGS field shall be omitted.c

<span id="page-35-3"></span>**[SWS\_Dlt\_00676]** dIf the parameter [DltProtocolVersion](#page-105-0) is set to 2 or higher, then the WTGS bit shall be set to TRUE if the value of the messageTags field of the Dlt\_MessageAttributesType value that has been passed to the API [Dlt\\_Send-](#page-63-1)[LogMessageWithAttributes](#page-63-1) or [Dlt\\_SendTraceMessageWithAttributes](#page-64-2) is a

<span id="page-35-2"></span>**[SWS\_Dlt\_00660]** dIf the parameter [DltProtocolVersion](#page-105-0) is set to 2 or higher, and the WTGS bit has been set to TRUE, then the TAGS field shall be written as follows:

1. The NOTG field shall be set to the number of non-NULL pointers contained in the array pointed to by the messageTags field of the [Dlt\\_MessageAttributesType](#page-93-3) value that has been passed to the API [Dlt\\_SendLogMessageWithAttributes](#page-63-1) or

2. The strings pointed to by the messageTags array entries shall be written according

<span id="page-35-4"></span>**[SWS\_Dlt\_00678]** dThe UEH bit shall be set to 1 if at least one of the parameters [DltUseVerboseMode](#page-116-1) or [DltUseExtHeaderInNonVerbMode](#page-116-2) is set to TRUE. Oth-

<span id="page-35-5"></span>**[SWS\_Dlt\_00679]** dThe MSBF bit shall be set to 1 if the current platform is BIGEN-

<span id="page-35-6"></span>**[SWS\_Dlt\_00680]** dThe MSBF bit shall be set to 0 if the current platform is LIT-

<span id="page-35-7"></span>**[SWS\_Dlt\_00681]** dThe WEID bit shall be set to 1 if the parameter [Dlt-](#page-115-0)

<span id="page-35-8"></span>**[SWS\_Dlt\_00682]** dThe WSID bit shall be set to 1 if the parameter [DltHeaderUs-](#page-115-1)

<span id="page-35-9"></span>**[SWS\_Dlt\_00683]** dThe WTMS bit shall be set to 1 if the parameter [DltHeaderUse-](#page-116-0)

36 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[HeaderUseEcuId](#page-115-0) is set to TRUE. Else, the WEID bit shall be set to 0.c

[eSessionID](#page-115-1) is set to TRUE. Else, the WSID bit shall be set to 0.c

[Timestamp](#page-116-0) is set to TRUE. Else, the WSID bit shall be set to 0.c

non-NULL pointer. Otherwise, the WTGS bit shall be set to FALSE.c

<span id="page-36-1"></span>**[SWS\_Dlt\_00684]** dThe VERS bits shall always be set to 001.c

when it is copied to the LogChannel's buffer.c

[DltHeaderUseTimestamp](#page-116-0) is set to TRUE.c

set to TRUE.c

shall be set to 0x00.c

<span id="page-36-2"></span>**[SWS\_Dlt\_00685]** dThe MCNT field shall be set to the stored value of this Dlt message

<span id="page-36-3"></span>**[SWS\_Dlt\_00686]** dThe optional ECU field shall only exist if [DltHeaderUseEcuId](#page-115-0) is

<span id="page-36-4"></span>**[SWS\_Dlt\_00687]** dThe optional ECU field shall be set to the value configured in [DltEcuIdValue](#page-119-2). If the configured ECU IDis shorter than 4 byte, the remaining bytes

<span id="page-36-5"></span>**[SWS\_Dlt\_00688]** dThe optional SEID field shall be set to the value configured via [DltSwcSessionId](#page-109-1) and shall only exist if [DltHeaderUseSessionID](#page-115-1) is set to TRUE.c

<span id="page-36-6"></span>**[SWS\_Dlt\_00689]** dThe optional TMSP field shall contain the derived timestamp if

<span id="page-36-7"></span>**[SWS\_Dlt\_00690]** dThe LEN field shall be set to the overall length of the finally assembled Dlt Data Message, which shall be the sum of the length of the Header, the length

<span id="page-36-9"></span>**[SWS\_Dlt\_00784]** dIf the parameter [DltProtocolVersion](#page-105-0) is set to 2 or higher, then the WPVL bit shall be set to the value of the [withPrivacyLevel](#page-93-4) field of the [Dlt\\_MessageAttributesType](#page-93-3) value that has been passed to the API [Dlt\\_SendLogMessageWithAttributes](#page-63-1) or [Dlt\\_SendTraceMessageWith-](#page-64-2)

<span id="page-36-10"></span>**[SWS\_Dlt\_00785]** dIf the parameter [DltProtocolVersion](#page-105-0) is set to 2 or higher, and the WPVL bit has been set to TRUE, then the PRLV field shall be set to the value of the [privacyLevel](#page-93-5) field of the [Dlt\\_MessageAttributesType](#page-93-3) value that has been passed to the API [Dlt\\_SendLogMessageWithAttributes](#page-63-1) or [Dlt\\_Send-](#page-64-2)

<span id="page-36-8"></span>**[SWS\_Dlt\_00691]** dIf the parameter [DltUseExtHeaderInNonVerbMode](#page-116-2) is set to

37 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

TRUE, the Dlt Extended Header has to be generated for Dlt Data Messages:c

[TraceMessageWithAttributes](#page-64-2). Otherwise, the PRLV field shall be omitted.c

of the optional Extended Header, and the length of the Payload.c

[Attributes](#page-64-2). Otherwise, the WPVL bit shall be set to FALSE.c

<span id="page-36-0"></span>**7.1.9.9.2 Assembling the Dlt Extended Header**

<span id="page-37-2"></span>**[SWS\_Dlt\_00692]** dThe VERB bit shall be set to '1 'if the parameter [DltUseVer-](#page-116-1)

<span id="page-37-3"></span>**[SWS\_Dlt\_00693]** dThe MSTP field shall be set to 0x0 if the Dlt message has to be

<span id="page-37-4"></span>**[SWS\_Dlt\_00694]** dThe MSTP field shall be set to 0x1 if the Dlt message has to be

<span id="page-37-5"></span>**[SWS\_Dlt\_00695]** dThe MTIN field shall be set accordingly to the Dlt\_MessageLogInfo

<span id="page-37-6"></span>**[SWS\_Dlt\_00696]** dThe MTIN field shall be set accordingly to the Dlt\_MessageTrace

<span id="page-37-7"></span>**[SWS\_Dlt\_00697]** dA Dlt message, for which PduR\_DltTransmit has been called,

• A negative TX confirmation for this [DltTxPduId](#page-134-1) has been received and the transmit counter of the Dlt message is greater than the configured [DltLogChan-](#page-130-0)

The Dlt module can receive Dlt commands via the Rx Data Path and/or via dedicated

<span id="page-37-8"></span>**[SWS\_Dlt\_00698]** dThe Dlt module shall ignore all received Dlt control messages via the Rx Data Path in case the parameter [DltGeneralRxDataPathSupport](#page-102-1) is set to

**Note:** In case the Rx Data Path is disabled, the Dlt client can be controlled via the

38 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

API calls (see [8\)](#page-45-0). These Dlt commands can be used to control the Dlt module.

shall be removed from the LogChannel specific buffer in the following cases:

• A positive TX confirmation for this TxPduId has been received, or

InfoType value, which has been passed by the API [Dlt\\_SendTraceMessage](#page-49-2).c

Typ value, which has been passed by the API [Dlt\\_SendLogMessage](#page-50-2).c

[boseMode](#page-116-1) is set to TRUE. Else, the VERB bit shall be set to 0.c

assembled due to the API call [Dlt\\_SendLogMessage](#page-50-2).c

assembled due to the API call [Dlt\\_SendTraceMessage](#page-49-2).c

<span id="page-37-0"></span>**7.1.9.10 Removing messages from LogChannel buffer**

• PduR\_DltTransmit has returned with E\_NOT\_OK,

[nelMaxNumOfRetries](#page-130-0).

<span id="page-37-1"></span>**7.1.10 Receiving of Dlt commands**

optional control APIs defined in [8.](#page-45-0)

c

FALSE.c

<span id="page-38-3"></span>**[SWS\_Dlt\_00699]** dIf [DltGeneralRxDataPathSupport](#page-102-1) is set to TRUE, the Dlt mod-

<span id="page-38-4"></span>**[SWS\_Dlt\_00700]** dIf a received Dlt command has been executed successfully, OK

<span id="page-38-5"></span>**[SWS\_Dlt\_00701]** dIf the Dlt command [Dlt\\_SetLogLevel](#page-53-2) is requested, the new Log Level shall be stored for the received tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcCon-](#page-112-1)

<span id="page-38-6"></span>**[SWS\_Dlt\_00702]** dIf the Dlt command [Dlt\\_SetLogLevel](#page-53-2) is requested, but the received tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) is unknown, the Dlt

<span id="page-38-7"></span>**[SWS\_Dlt\_00703]** dIf the Dlt command [Dlt\\_SetTraceStatus](#page-54-4) is requested, the new trace status shall be stored for the received tuple of [DltSwcApplicationId](#page-112-0)[/](#page-112-1)

<span id="page-38-8"></span>**[SWS\_Dlt\_00704]** dIf the Dlt command [Dlt\\_SetTraceStatus](#page-54-4) is requested, but the addressed tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) is unknown, the Dlt

<span id="page-38-9"></span>**[SWS\_Dlt\_00705]** dIf the Dlt command [Dlt\\_GetLogInfo](#page-54-3) is requested, the requested

<span id="page-38-10"></span>**[SWS\_Dlt\_00706]** dIf the Dlt command [Dlt\\_GetLogInfo](#page-54-3) is requested, but the addressed tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) is unknown, the Dlt

39 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

ule shall process received Dlt control messages.c

command shall be answered with [DLT\\_E\\_ERROR](#page-73-3).c

command shall be answered with [DLT\\_E\\_ERROR](#page-73-3).c

command shall be answered with [DLT\\_E\\_ERROR](#page-73-3).c

shall be returned.c

[textId](#page-112-1).c

<span id="page-38-0"></span>**7.1.10.1 SetLogLevel**

<span id="page-38-1"></span>**7.1.10.2 SetTraceStatus**

[DltSwcContextId](#page-112-1).c

<span id="page-38-2"></span>**7.1.10.3 GetLogInfo**

[logInfo](#page-87-2) shall be returned.c

<span id="page-39-3"></span>**[SWS\_Dlt\_00708]** dIf the Dlt command [Dlt\\_GetDefaultLogLevel](#page-55-2) is requested,

<span id="page-39-4"></span>**[SWS\_Dlt\_00709]** dIf the Dlt command [Dlt\\_StoreConfiguration](#page-56-2) is requested and the configuration parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, the fol-

• Call NvM\_WriteBlock to store the current configuration of the LogChannelAs-

**–** If NvM\_WriteBlock returned with E\_OK, the Dlt command [Dlt\\_Store-](#page-56-2)

**–** If NvM\_WriteBlock returned with something else than E\_OK, the Dlt command [Dlt\\_StoreConfiguration](#page-56-2) shall return with [DLT\\_E\\_ERROR](#page-73-3).

<span id="page-39-5"></span>**[SWS\_Dlt\_00710]** dIf the Dlt command [Dlt\\_StoreConfiguration](#page-56-2) is requested and the configuration parameter [DltGeneralNvRAMSupport](#page-101-0) is set to FALSE, the Dlt command [Dlt\\_StoreConfiguration](#page-56-2) shall return [DLT\\_E\\_NOT\\_SUPPORTED](#page-73-5).c

<span id="page-39-6"></span>**[SWS\_Dlt\_00711]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-56-3) is requested and if the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to FALSE, reset the following

40 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

runtime parameters to the values stored in the Dlt module's static configuration:

signment, LogChannelThreshold, and the LogLevelFilter.

[Configuration](#page-56-2) shall return with [E\\_OK](#page-73-4).

the current value of the parameter [DltDefaultLogLevel](#page-120-0) shall be returned.c

<span id="page-39-0"></span>**7.1.10.4 GetDefaultLogLevel**

<span id="page-39-1"></span>**7.1.10.5 StoreConfiguration**

lowing steps shall be performed:

<span id="page-39-2"></span>**7.1.10.6 ResetToFactoryDefault**

• [DltDefaultLogLevel](#page-120-0)

• [DltDefaultTraceStatus](#page-124-1)

• [DltLogChannelThreshold](#page-131-0)

• [DltDefaultLogChannelRef](#page-127-0)

• [DltThreshold](#page-122-0)

c

c

<span id="page-40-2"></span>**[SWS\_Dlt\_00712]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-56-3) is requested and if the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, delete the stored configuration of the NvM by calling NvM\_EraseNvBlock and reset the following run-

<span id="page-40-3"></span>**[SWS\_Dlt\_00713]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-56-3) is requested and if the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to FALSE, [E\\_OK](#page-73-4) shall be returned if the Dlt module reset the current configuration values to the default configura-

<span id="page-40-4"></span>**[SWS\_Dlt\_00714]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-56-3) is requested and the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, response with "ER-

• if the Dlt module could not reset the current configuration to the static default

<span id="page-40-6"></span>**[SWS\_Dlt\_00775]** dIf the Dlt command [Dlt\\_SetMessageFiltering](#page-57-1) is requested, all the Dlt filters shall be enabled/disabled as requested, and the Dlt command shall be

<span id="page-40-5"></span>**[SWS\_Dlt\_00715]** dIf the Dlt command [Dlt\\_SetDefaultLogLevel](#page-58-2) is requested, the parameter [DltDefaultLogLevel](#page-120-0) shall be updated to the received

41 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

• if the stored configuration of the NvM could not be deleted.

answered with [E\\_OK](#page-73-4). Disabled filters will allow all messages to pass.c

time parameters to the values stored in the Dlt module's static configuration:

• [DltDefaultLogLevel](#page-120-0)

• [DltDefaultTraceStatus](#page-124-1)

• [DltLogChannelThreshold](#page-131-0)

• [DltDefaultLogChannelRef](#page-127-0)

• [DltThreshold](#page-122-0)

tion successfully.c

configuration or

<span id="page-40-0"></span>**7.1.10.7 SetMessageFiltering**

<span id="page-40-1"></span>**7.1.10.8 SetDefaultLogLevel**

[newLogLevel](#page-90-5).c

c

ROR"

c

<span id="page-41-5"></span>**[SWS\_Dlt\_00716]** dIf the Dlt command [Dlt\\_SetDefaultTraceStatus](#page-58-3) is requested, the parameter [DltDefaultTraceStatus](#page-124-1) shall be updated to the received

<span id="page-41-6"></span>**[SWS\_Dlt\_00717]** dIf the Dlt command [Dlt\\_GetDefaultTraceStatus](#page-59-1) is requested, the current value of the parameter [DltDefaultTraceStatus](#page-124-1) shall be re-

<span id="page-41-7"></span>**[SWS\_Dlt\_00718]** dIf the Dlt command [Dlt\\_GetLogChannelNames](#page-60-2) is requested, the number of configured LogChannels and requested number of LogChannel names

<span id="page-41-8"></span>**[SWS\_Dlt\_00719]** dIf the Dlt Command [Dlt\\_GetTraceStatus](#page-60-3) is requested, the [DltLogTraceStatusFlag](#page-132-0) shall be returned for the received tuple of [DltSwcAp-](#page-112-0)

<span id="page-41-9"></span>**[SWS\_Dlt\_00720]** dIf the Dlt command [Dlt\\_SetLogChannelAssignment](#page-61-2) is requested with parameter [addRemoveOp](#page-77-0) set to [DLT\\_ASSIGN\\_ADD](#page-93-6), add the tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) to the LogChannel with the name provided by the parameter [logChannelName](#page-61-3). The Dlt command shall return [E\\_OK](#page-73-4) even

<span id="page-41-10"></span>**[SWS\_Dlt\_00721]** dIf the Dlt command [Dlt\\_SetLogChannelAssignment](#page-61-2) is requested with parameter [addRemoveOp](#page-77-0) set to [DLT\\_ASSIGN\\_REMOVE](#page-92-2), remove the tuple

42 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

if the tuple was already assigned to the requested LogChannel before.c

given by the parameter DltLogChannelName shall be returned.c

<span id="page-41-0"></span>**7.1.10.9 SetDefaultTraceStatus**

<span id="page-41-1"></span>**7.1.10.10 GetDefaultTraceStatus**

<span id="page-41-2"></span>**7.1.10.11 GetLogChannelNames**

<span id="page-41-3"></span>**7.1.10.12 GetTraceStatus**

[plicationId](#page-112-0)/[DltSwcContextId](#page-112-1).c

<span id="page-41-4"></span>**7.1.10.13 SetLogChannelAssignment**

[newTraceStatus](#page-58-4)c

turned.c

of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) from the LogChannel with the name provided by the parameter [logChannelName](#page-61-3). The Dlt command shall return [E\\_OK](#page-73-4)

**Note:** If a tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) is not assigned explicitly to any specific LogChannel (any more), the mandatory default LogChannel (see

<span id="page-42-2"></span>**[SWS\_Dlt\_00722]** dIf the Dlt command [Dlt\\_SetLogChannelAssignment](#page-61-2) is requested with an unknown tuple of [DltSwcApplicationId](#page-112-0)/[DltSwcContextId](#page-112-1) or

<span id="page-42-3"></span>**[SWS\_Dlt\_00723]** dIf the Dlt command [Dlt\\_SetLogChannelThreshold](#page-61-4) is requested, the [DltLogChannelThreshold](#page-131-0) of the addressed LogChannel shall be set

<span id="page-42-4"></span>**[SWS\_Dlt\_00724]** dIf the Dlt command [Dlt\\_SetLogChannelThreshold](#page-61-4) is requested and the [logChannelName](#page-61-6) and/or the [newThreshold](#page-61-5) is unknown, the Dlt

<span id="page-42-5"></span>**[SWS\_Dlt\_00725]** dIf the Dlt command [Dlt\\_GetLogChannelThreshold](#page-62-1) is requested, the [DltLogChannelThreshold](#page-131-0) of the addressed LogChannel shall be re-

<span id="page-42-6"></span>**[SWS\_Dlt\_00726]** dIf the Dlt command [Dlt\\_GetLogChannelThreshold](#page-62-1) is requested and the [logChannelName](#page-62-2) or the [logChannelThreshold](#page-62-3) is unknown, the

43 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

an unknown LogChannel name, the Dlt command shall return [DLT\\_E\\_ERROR](#page-73-3).c

even if the tuple was not assigned to the requested LogChannel before.c

[DltDefaultLogChannelRef](#page-127-0)) will be used for transmission.

to the value received by the parameter [newThreshold](#page-61-5)

<span id="page-42-0"></span>**7.1.10.14 SetLogChannelThreshold**

command shall return [DLT\\_E\\_ERROR](#page-73-3).c

<span id="page-42-1"></span>**7.1.10.15 GetLogChannelThreshold**

Dlt command shall return [DLT\\_E\\_ERROR](#page-73-3).c

c

turned.c

Typically, the Dlt module receives Dlt commands generated by a Dlt logging tool, which are answered by the Dlt module. Only two Dlt commands are triggered for sending by

• [Dlt\\_GetLogInfo](#page-54-3) (only in case one or more SW-Cs register/unregister them-

• BufferOverflowNotification ([PRS\_Dlt\_00769] in case of a buffer over-

The buffer overflow notification ([PRS\_Dlt\_00769]) is used to inform the Dlt Logging tool about the loss of Dlt messages. The amount of BufferOverflowNotifications on the bus can be limited/de-bounced by configuration. This notification contains a counter which indicates the amount of lost Dlt messages since the last Buffer-

<span id="page-43-3"></span>**[SWS\_Dlt\_00776]** dIf the Dlt module detects a buffer overflow, it shall send a Dlt command BufferOverflowNotification cyclically (see [DltLogChannelBuffer-](#page-128-1)

<span id="page-43-4"></span>**[SWS\_Dlt\_00777]** dThe parameter BufferOverflowNotification.overflow-Counter of the Dlt control message "BufferOverflowNotification" shall be set to the number of lost Dlt messages since the last transmission of the BufferOverflowNo-

Section "Error Handling" of the document [\[5\]](#page-12-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

44 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-43-0"></span>**7.1.11 Sending of Dlt commands**

<span id="page-43-1"></span>**7.1.11.1 BufferOverflowNotification**

[OverflowTimer](#page-128-1)) as long as the buffer is still full.c

OverflowNotification.

<span id="page-43-2"></span>**7.2 Error Classification**

the respective subsections below.

the Dlt module itself:

selves)

flow).

tification.c

BSW modules.

<span id="page-44-0"></span>**7.2.1 Development Errors**

<span id="page-44-1"></span>**7.2.2 Runtime Errors**

A deprecated parameter with a value different to 0

for a Dlt command has been received

<span id="page-44-2"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-44-3"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

c

c

<span id="page-44-4"></span>**[SWS\_Dlt\_00727] Definiton of development errors in module Dlt** d

<span id="page-44-5"></span>**[SWS\_Dlt\_00728] Definiton of runtime errors in module Dlt** d

*Type of error Related error code Error value* API service called with wrong parameter DLT\_E\_PARAM 0x01 Null pointer has been passed as an argument DLT\_E\_PARAM\_POINTER 0x02 Initialization failed DLT\_E\_INIT\_FAILED 0x03 Registration failed DLT\_E\_REGISTRATION 0x04

*Type of error Related error code Error value* Message could not be sent DLT\_E\_SKIPPED\_TRANSMISSION 0x05

45 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Multiple Control Requests at the same time DLT\_E\_MULTIPLE\_REQUESTS 0x07

DLT\_E\_DEPRECATED\_PARAMETER 0x06

<span id="page-45-0"></span>**8 API specification**

In this section all types imported from the following modules are listed:

<span id="page-45-6"></span>**[SWS\_Dlt\_91009] Definition of imported datatypes of module Dlt** d

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Gpt.h Gpt\_ValueType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

StbM.h StbM\_VirtualLocalTimeType

<span id="page-45-5"></span>5

46 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Gpt Gpt.h Gpt\_ChannelType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-45-4"></span>**[SWS\_Dlt\_00437] Definition of datatype Dlt\_ConfigType**

<span id="page-45-1"></span>**8.1 Imported types**

Comtype

StbM

c

d

<span id="page-45-2"></span>**8.2 Type definitions**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-16-8)

*Name* Dlt\_ConfigType *Kind* Structure

*Elements* implementation specific

<span id="page-45-3"></span>**8.2.1 Dlt\_ConfigType**

4

specific

<span id="page-46-2"></span>DLT\_TYPE\_LOG 0x00 A log message DLT\_TYPE\_APP\_TRACE 0x01 A trace message

DLT\_TYPE\_NW\_TRACE 0x02 A message forwarded from a communication

DLT\_TYPE\_CONTROL 0x03 A message for internal use/control sent

bus (like CAN, FlexRay)

between Dlt module and external client.

*Description* This is the type of the data structure containing the initialization data for Dlt.

<span id="page-46-3"></span>**[SWS\_Dlt\_00224] Definition of datatype Dlt\_MessageType** d

<span id="page-46-4"></span>**[SWS\_Dlt\_00228] Definition of datatype Dlt\_MessageIDType**

*Kind* Array *Element type* uint8

**Tags:** atp.Status=obsolete

*Description* Contains the unique MessageId for a message. This is only relevant in non-verbose mode.

47 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* This type describes the type of the message.

*Comment* The content of the initialization data structure is implementation

*Type* –

*Available via* Dlt.h

<span id="page-46-0"></span>**8.2.2 Dlt\_MessageType**

*Available via* Dlt.h

<span id="page-46-1"></span>**8.2.3 Dlt\_MessageIDType**

*Size* 4 Elements

*Available via* Dlt.h

*Name* Dlt\_MessageIDType (obsolete)

*Status:* OBSOLETE

*Name* Dlt\_MessageType *Kind* Enumeration

c

*Range*

c

d

c

<span id="page-47-0"></span>**8.2.4 Dlt\_MessageNetworkTraceInfoType**

*Name* Dlt\_MessageNetworkTraceInfoType

DLT\_NW\_TRACE\_ FLEXRAY

DLT\_NW\_TRACE\_ ETHERNET

*Description* This type describes transported type of a Dlt BUSMESSAGE.

This is a list of functions provided for upper layer modules.

<span id="page-47-3"></span>**[SWS\_Dlt\_00239] Definition of API function Dlt\_Init**

*Kind* Enumeration

*Available via* Dlt.h

<span id="page-47-2"></span>**8.3.1 Dlt\_Init**

<span id="page-47-1"></span>**8.3 Function definitions**

*Service Name* Dlt\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Dlt\_Init (

)

*Range*

c

d

<span id="page-47-5"></span>**[SWS\_Dlt\_00233] Definition of datatype Dlt\_MessageNetworkTraceInfoType** d

DLT\_NW\_TRACE\_IPC 0x01 Inter process communication

0x03 Flexray communication

0x05 Ethernet communication

DLT\_NW\_TRACE\_CAN 0x02 CAN communication

DLT\_NW\_TRACE\_MOST 0x04 MOST communication

DLT\_NW\_TRACE\_SOMEIP 0x06 SOME/IP communication

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-16-9) [SRS\\_BSW\\_00404,](#page-16-10) [SRS\\_BSW\\_00405,](#page-16-11) [SRS\\_BSW\\_-](#page-16-12)

5

48 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-47-4"></span>[const Dlt\\_ConfigType\\*](#page-45-5) config

*Parameters (in)* config Pointer to a DLT configuration structure

[00101,](#page-16-12) [SRS\\_BSW\\_00407,](#page-16-13) [SRS\\_BSW\\_00358,](#page-16-14) [SRS\\_BSW\\_00414](#page-16-8)

4 *Description* Dlt is using the NVRamManager and is to be initialized very late in the ECU startup phase. The Dlt\_Init() function should be called after the NVRamManager is initialized.

dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, the Dlt module shall use the API NvM\_ReadBlock of the NVRAM module for restoring the values from persistent storage for the variables required by [\[SWS\\_Dlt\\_00239\]](#page-47-3) in the [Dlt\\_Init](#page-47-4)

<span id="page-48-2"></span>**[SWS\_Dlt\_00271] Definition of API function Dlt\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

49 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Available via* Dlt.h

<span id="page-48-0"></span>**8.3.2 Dlt\_GetVersionInfo**

*Upstream requirements:* [RS\\_LT\\_00039](#page-16-7)

*Upstream requirements:* [SRS\\_BSW\\_00402](#page-16-15)

*Syntax* void Dlt\_GetVersionInfo (

*Description* Returns the version information of this module.

)

*Service Name* Dlt\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

*Available via* Dlt.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-48-1"></span>**[SWS\_Dlt\_00453]**

function.c

d

c

c

<span id="page-49-0"></span>**8.3.3 Dlt\_SendTraceMessage**

d

*Upstream requirements:* [RS\\_LT\\_00003](#page-16-16)

*Service Name* Dlt\_SendTraceMessage

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType Dlt\_SendTraceMessage (

<span id="page-49-1"></span>**[SWS\_Dlt\_00243] Definition of API function Dlt\_SendTraceMessage**

<span id="page-49-2"></span>[Dlt\\_SessionIDType](#page-86-4) sessionId,

*Return value* Std\_ReturnType E\_OK: The required operation succeeded.

components to trace parameters.

const uint8\* traceData, uint16 traceDataLength

[const Dlt\\_MessageTraceInfoType\\*](#page-91-2) traceInfo,

message.

sent.

traceDataLength Length of the data buffer traceData

unknown.

50 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* The service represents the interface to be used by basic software modules or by software

sessionId Number of the module (Module ID within BSW, Port defined argument value within SW-C) traceInfo Structure containing the relevant information for filtering the

traceData Buffer containing the parameters to be traced. The contents of

assigned LogChannels.

this pointer represents the payload of the Trace Message to be

DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all

DLT\_E\_NO\_BUFFER: Not enough buffer available, the Dlt message cannot be buffered for at least one LogChannel. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

<span id="page-50-0"></span>**8.3.4 Dlt\_SendLogMessage**

d

*Upstream requirements:* [RS\\_LT\\_00003](#page-16-16)

*Service Name* Dlt\_SendLogMessage

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType Dlt\_SendLogMessage (

<span id="page-50-1"></span>**[SWS\_Dlt\_00241] Definition of API function Dlt\_SendLogMessage**

<span id="page-50-2"></span>[Dlt\\_SessionIDType](#page-86-4) sessionId,

const uint8\* logData, uint16 logDataLength

[const Dlt\\_MessageLogInfoType\\*](#page-89-2) logInfo,

sessionId For SW-C this is not visible (Port defined argument value), for BSW-modules it is the module number

logInfo Structure containing the relevant information for filtering the

assigned LogChannels

any assigned LogChannel

logData Buffer containing the parameters to be logged. The contents of

this pointer represents the payload of the Log Message to be

DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at

message.

unknown.

51 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* The service represents the interface to be used by basic software modules or by software

sent.

logDataLength Length of the data buffer logData.

*Return value* Std\_ReturnType DLT\_OK: The required operation succeeded.

component to send Log Messages.

<span id="page-51-0"></span>**8.3.5 Dlt\_RegisterContext**

d

*Upstream requirements:* [RS\\_LT\\_00033](#page-16-2)

*Service Name* Dlt\_RegisterContext

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

<span id="page-51-1"></span>**[SWS\_Dlt\_00245] Definition of API function Dlt\_RegisterContext**

<span id="page-51-2"></span>[Dlt\\_SessionIDType](#page-86-4) sessionId, [Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId, const uint8\* appDescription,

const uint8\* contextDescription,

appId the ApplicationId contextId the ContextId

*Return value* Std\_ReturnType E\_OK: The required operation succeeded.

<span id="page-51-3"></span>sessionId number of the module (Module ID within BSW, Port defined argument value within SW-C)

appDescription Points to description string for the provided ApplicationId. At

contextDescLen The length of the description string (number of characters of

description string).

has already registered.

software component for a specific context. If a ContextId is being registered for an already registered ApplicationId then appDescription can be NULL and len\_appDescription zero.

unknown. *Description* The service has to be called when a software module wants to use services offered by DLT

52 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

maximum 255 characters are interpreted. appDescLen The length of the description for the ApplicationId string (number of characters of description string). contextDescription Points to description string for the provided context. At maximum 255 characters are interpreted.

DLT\_E\_CONTEXT\_ALREADY\_REG: The software module context

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

*Syntax* Std\_ReturnType Dlt\_RegisterContext (

uint8 appDescLen,

uint8 contextDescLen

<span id="page-52-0"></span>**8.3.6 Dlt\_UnregisterContext**

d

c

d

*Upstream requirements:* [RS\\_LT\\_00033](#page-16-2)

*Service Name* Dlt\_UnregisterContext

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

<span id="page-52-1"></span>**8.3.7 Dlt\_DetForwardErrorTrace**

*Upstream requirements:* [RS\\_LT\\_00006](#page-16-5)

*Service Name* Dlt\_DetForwardErrorTrace

)

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Syntax* void Dlt\_DetForwardErrorTrace (

<span id="page-52-5"></span>uint16 moduleId, uint8 instanceId, uint8 apiId, uint8 errorId

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

<span id="page-52-3"></span>**[SWS\_Dlt\_00769] Definition of API function Dlt\_UnregisterContext**

<span id="page-52-4"></span>[Dlt\\_SessionIDType](#page-86-4) sessionId, [Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId

appId the ApplicationId

contextId the ContextId

*Return value* Std\_ReturnType E\_OK: The required operation succeeded.

*Description* The service has to be called when a software module is going to be stopped.

<span id="page-52-2"></span>**[SWS\_Dlt\_00432] Definition of API function Dlt\_DetForwardErrorTrace**

5

53 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

sessionId number of the module (Module ID within BSW, Port defined argument value within SW-C)

has not registered before.

unknown.

DLT\_E\_CONTEXT\_NOT\_YET\_REG: The software module context

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

*Syntax* Std\_ReturnType Dlt\_UnregisterContext (

from 0. If the module is a single instance module it shall pass 0

4

instanceId The identifier of the index based instance of a module, starting

apiId ID of API service in which error is detected (defined in SWS of

errorId ID of detected development error (defined in SWS of calling

as the instanceId.

calling module)

module).

moduleId Module ID of calling module.

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt\_Det.h

<span id="page-53-0"></span>**8.3.8 Dlt\_SetLogLevel**

*Service Name* Dlt\_SetLogLevel

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Description* Service to forward error reports from Det to Dlt.

*Upstream requirements:* [RS\\_LT\\_00004,](#page-16-17) [RS\\_LT\\_00038](#page-16-18)

*Syntax* Std\_ReturnType Dlt\_SetLogLevel (

)

<span id="page-53-1"></span>**[SWS\_Dlt\_00252] Definition of API function Dlt\_SetLogLevel**

<span id="page-53-2"></span>[Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId, [Dlt\\_MessageLogLevelType](#page-90-5) newLogLevel

appId ID of the SW-C contextId ID of the context

*Return value* Std\_ReturnType E\_OK: No error occurred

newLogLevel new log level to set

*Description* This service is used to change the LogLevel for the given tuple of ApplicationID/ContextID.

54 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

E\_NOT\_OK: LogLevel could not be changed

*Parameters (in)*

c

d

c

E\_NOT\_OK: Trace status could not be changed

options Used to filter the response in respect to the ApplicationId, Context Id and Trace Status information

appId Representation of the ApplicationId

55 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

contextId Representation of the ContextId 5

<span id="page-54-0"></span>**8.3.9 Dlt\_SetTraceStatus**

*Service Name* Dlt\_SetTraceStatus

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

<span id="page-54-1"></span>**8.3.10 Dlt\_GetLogInfo**

*Service ID [hex]* 0x0a

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Dlt\_GetLogInfo

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

d

c

<span id="page-54-2"></span>**[SWS\_Dlt\_00254] Definition of API function Dlt\_SetTraceStatus**

<span id="page-54-4"></span>[Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId, boolean newTraceStatus

appId ID of the SW-C contextId ID of the context

newTraceStatus New trace status

*Description* The service Dlt\_SetTraceStatus sets the trace status for a specific tuple of ApplicationID and

*Upstream requirements:* [RS\\_LT\\_00004,](#page-16-17) [RS\\_LT\\_00038](#page-16-18)

*Syntax* Std\_ReturnType Dlt\_SetTraceStatus (

*Return value* Std\_ReturnType E\_OK: No error occurred

<span id="page-54-5"></span>**[SWS\_Dlt\_00732] Definition of API function Dlt\_GetLogInfo** d

[Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId,

[Dlt\\_LogInfoType\\*](#page-87-2) logInfo

ContextID.

*Syntax* Std\_ReturnType Dlt\_GetLogInfo (

)

<span id="page-54-3"></span>uint8 options,

uint8\* status,

4

*Description* Called to request information about registered ApplicationIds, their ContextIds and the

<span id="page-55-3"></span>**[SWS\_Dlt\_00733] Definition of API function Dlt\_GetDefaultLogLevel** d

<span id="page-55-2"></span>[Dlt\\_MessageLogLevelType\\*](#page-90-5) defaultLogLevel

*Description* Returns the Default Log Level currently used by the Dlt module. The returned Log Level might

<span id="page-55-4"></span>**[SWS\_Dlt\_00734]** dA call to [Dlt\\_GetDefaultLogLevel](#page-55-2) shall return with E\_OK if the Dlt module provided the current value of the parameter [DltDefaultLogLevel](#page-120-0).c

<span id="page-55-5"></span>**[SWS\_Dlt\_00735]** dA call to [Dlt\\_GetDefaultLogLevel](#page-55-2) shall return with E\_NOT\_- OK if the Dlt module cannot provide the current value of the parameter [DltDefault-](#page-120-0)

56 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-55-1"></span>logInfo Details about the returned Application IDs

E\_NOT\_OK: LogInfo could not be returned

E\_NOT\_OK: The default LogLevel could not be returned

*Parameters (inout)* None

*Available via* Dlt.h

*Service ID [hex]* 0x18

*Parameters (in)* None *Parameters (inout)* None

*Available via* Dlt.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-55-0"></span>**8.3.11 Dlt\_GetDefaultLogLevel**

*Service Name* Dlt\_GetDefaultLogLevel

)

c

c

[LogLevel](#page-120-0).c

*Parameters (out)* status –

*Return value* Std\_ReturnType E\_OK: No error occurred

corresponding log level.

*Syntax* Std\_ReturnType Dlt\_GetDefaultLogLevel (

*Parameters (out)* defaultLogLevel Returns the stored LogLevel setting

differ from the one which is stored non volatile.

*Return value* Std\_ReturnType E\_OK: No error occurred

E\_NOT\_OK: The configuration could not be stored DLT\_E\_NOT\_SUPPORTED: Service is not supported

DLT\_E\_ERROR

*Description* Copies the current Dlt configuration to NvRAM by calling NvM\_WriteBlock(). No return value

<span id="page-56-6"></span>**[SWS\_Dlt\_00737]** dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to FALSE, a call to [Dlt\\_StoreConfiguration](#page-56-2) shall return with DLT\_E\_NOT\_SUPPORTED.c

<span id="page-56-4"></span>**[SWS\_Dlt\_00729]** dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, a call to [Dlt\\_StoreConfiguration](#page-56-2) shall return with DLT\_E\_ERROR in case the call to

<span id="page-56-7"></span>**[SWS\_Dlt\_00738]** dIf the parameter [DltGeneralNvRAMSupport](#page-101-0) is set to TRUE, a call to [Dlt\\_StoreConfiguration](#page-56-2) shall return with E\_OK in case the call to NvM\_-

<span id="page-56-8"></span>**[SWS\_Dlt\_00739] Definition of API function Dlt\_ResetToFactoryDefault** d

<span id="page-56-3"></span>5

57 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Syntax* Std\_ReturnType Dlt\_ResetToFactoryDefault (

<span id="page-56-0"></span>**8.3.12 Dlt\_StoreConfiguration**

*Service Name* Dlt\_StoreConfiguration

*Service ID [hex]* 0x1a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-56-5"></span>**[SWS\_Dlt\_00736] Definition of API function Dlt\_StoreConfiguration** d

*Syntax* Std\_ReturnType Dlt\_StoreConfiguration (

*Return value* Std\_ReturnType E\_OK: No error occurred

expected from NvM\_WriteBlock()

<span id="page-56-2"></span>void )

NvM\_WriteBlock returned with E\_NOT\_OK.c

WriteBlock returned with E\_OK.c

<span id="page-56-1"></span>**8.3.13 Dlt\_ResetToFactoryDefault**

*Service Name* Dlt\_ResetToFactoryDefault

void )

E\_NOT\_OK: Configuration has not been reset

E\_NOT\_OK: Setting of message filtering failed

persistently stored default values. If the feature NvMRAM support is enabled, all stored Dlt

4

*Return value* Std\_ReturnType E\_OK: Configuration has been reset successfully

<span id="page-57-2"></span>**[SWS\_Dlt\_00770] Definition of API function Dlt\_SetMessageFiltering** d

*Parameters (in)* status TRUE: enable message filtering FALSE: disable message filtering

58 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* Switches on/off the message filtering functionality of the Dlt module. If disabled, all the

*Syntax* Std\_ReturnType Dlt\_SetMessageFiltering ( boolean status

*Return value* Std\_ReturnType E\_OK: No error occurred

messages will pass the filter.

*Description* The service Dlt\_ResetToFactoryDefault sets the LogLevel and TraceStatus back to the

values in the NvM are deleted. No return value expected from NvM

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-57-0"></span>**8.3.14 Dlt\_SetMessageFiltering**

*Service Name* Dlt\_SetMessageFiltering

<span id="page-57-1"></span>)

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: Default LogLevel could not be set

<span id="page-58-4"></span>E\_NOT\_OK: Default Trace Status could not be set

<span id="page-58-0"></span>**8.3.15 Dlt\_SetDefaultLogLevel**

*Service Name* Dlt\_SetDefaultLogLevel

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

<span id="page-58-1"></span>**8.3.16 Dlt\_SetDefaultTraceStatus**

*Service Name* Dlt\_SetDefaultTraceStatus

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-58-3"></span>)

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

<span id="page-58-5"></span>**[SWS\_Dlt\_00740] Definition of API function Dlt\_SetDefaultLogLevel** d

<span id="page-58-2"></span>[Dlt\\_MessageLogLevelType](#page-90-5) newLogLevel

*Description* Called to modify the pass through range for Log Messages for all not explicit set ContextIds.

<span id="page-58-6"></span>**[SWS\_Dlt\_00741]** dIf a call to [Dlt\\_SetDefaultLogLevel](#page-58-2) successfully sets the re-

<span id="page-58-7"></span>**[SWS\_Dlt\_00742]** dIf a call to [Dlt\\_SetDefaultLogLevel](#page-58-2) could not set the re-

<span id="page-58-8"></span>**[SWS\_Dlt\_00743] Definition of API function Dlt\_SetDefaultTraceStatus** d

*Syntax* Std\_ReturnType Dlt\_SetDefaultLogLevel (

*Parameters (in)* newLogLevel sets the new filter value

*Return value* Std\_ReturnType E\_OK: No error occurred

quested [DltDefaultLogLevel](#page-120-0), it shall return with E\_OKc

quested [DltDefaultLogLevel](#page-120-0), it shall return with E\_NOT\_OKc

*Syntax* Std\_ReturnType Dlt\_SetDefaultTraceStatus ( boolean newTraceStatus

*Return value* Std\_ReturnType E\_OK: No error occurred

*Parameters (in)* newTraceStatus enabling/disabling of Trace messages

*Description* Called to enable or disable trace messages for all not explicitly set ContextIds.

5

59 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

E\_NOT\_OK: Default Trace Status could not be returned

4

<span id="page-59-2"></span>**[SWS\_Dlt\_00744]** dIf a call to [Dlt\\_SetDefaultTraceStatus](#page-58-3) successfully sets the

<span id="page-59-3"></span>**[SWS\_Dlt\_00745]** dIf a call to [Dlt\\_SetDefaultTraceStatus](#page-58-3) could not set the re-

requested new [DltDefaultTraceStatus](#page-124-1), it shall return E\_OKc

quested [DltDefaultTraceStatus](#page-124-1), it shall return with E\_NOT\_OKc

*Syntax* Std\_ReturnType Dlt\_GetDefaultTraceStatus ( boolean\* traceStatus

*Parameters (out)* traceStatus current trace status (enabled/disabled)

<span id="page-59-5"></span>**[SWS\_Dlt\_00747]** dIf a call to [Dlt\\_GetDefaultTraceStatus](#page-59-1) could provide the cur-

<span id="page-59-6"></span>**[SWS\_Dlt\_00748]** dIf a call to [Dlt\\_GetDefaultTraceStatus](#page-59-1) could not provide the

60 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* Returns the current Trace Status of the addressed LogChannel.

*Return value* Std\_ReturnType E\_OK: No error occurred

rent [DltDefaultTraceStatus](#page-124-1), it shall return with E\_OKc

[DltDefaultTraceStatus](#page-124-1), it shall return with E\_NOT\_OKc

<span id="page-59-4"></span>**[SWS\_Dlt\_00746] Definition of API function Dlt\_GetDefaultTraceStatus** d

*Available via* Dlt.h

<span id="page-59-0"></span>**8.3.17 Dlt\_GetDefaultTraceStatus**

*Service Name* Dlt\_GetDefaultTraceStatus

*Service ID [hex]* 0x19

*Available via* Dlt.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-59-1"></span>)

c

Return it holds the number of configured LogChannels

E\_NOT\_OK: LogChannelNames could not be returned

E\_NOT\_OK: TraceStatus could not be returned

list is limited by MaxNumberOfChannels.

requested amount of LogChannelNames and updates numberOfLogChannels as the outgoing

<span id="page-60-0"></span>**8.3.18 Dlt\_GetLogChannelNames**

*Service Name* Dlt\_GetLogChannelNames

)

*Service ID [hex]* 0x17

*Parameters (in)* None

*Available via* Dlt.h

<span id="page-60-1"></span>**8.3.19 Dlt\_GetTraceStatus**

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Available via* Dlt.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Dlt\_GetTraceStatus

)

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Dlt\_GetLogChannelNames (

*Return value* Std\_ReturnType E\_OK: No error occurred

<span id="page-60-4"></span>**[SWS\_Dlt\_00749] Definition of API function Dlt\_GetLogChannelNames** d

[Dlt\\_LogChannelNameInfoType](#page-92-3) logChannelNames

*Parameters (inout)* numberOfLogChannels Contains the number of requested LogChannels names. On

*Parameters (out)* logChannelNames Returns a list of configured LogChannel names. The size of the

*Description* The caller provides the number of logChannelNames to be returned. The function returns the

information on how many LogChannels are actually configured.

<span id="page-60-2"></span>uint8\* numberOfLogChannels,

<span id="page-60-5"></span>**[SWS\_Dlt\_00750] Definition of API function Dlt\_GetTraceStatus** d

<span id="page-60-3"></span>[Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId,

contextId ContextId

*Description* Returns the current Trace Status for a given tuple ApplicationId/ContextId.

*Parameters (out)* traceStatus current Trace Status of the tuple ApplicationId/ContextId

61 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

boolean\* traceStatus

*Syntax* Std\_ReturnType Dlt\_GetTraceStatus (

*Parameters (in)* appId ApplicationId

*Return value* Std\_ReturnType E\_OK: No error occurred

<span id="page-61-0"></span>**8.3.20 Dlt\_SetLogChannelAssignment**

*Service Name* Dlt\_SetLogChannelAssignment

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-61-1"></span>**8.3.21 Dlt\_SetLogChannelThreshold**

*Service Name* Dlt\_SetLogChannelThreshold

)

*Reentrancy* Reentrant for different LogChannelNames

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Dlt\_SetLogChannelAssignment (

*Return value* Std\_ReturnType E\_OK: No error occurred

*Syntax* Std\_ReturnType Dlt\_SetLogChannelThreshold (

boolean newTraceStatus

<span id="page-61-2"></span>[Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId,

<span id="page-61-7"></span>**[SWS\_Dlt\_00751] Definition of API function Dlt\_SetLogChannelAssignment** d

[Dlt\\_LogChannelNameType](#page-92-4) logChannelName, [Dlt\\_AssignmentOperation](#page-92-5) addRemoveOp

contextId ID of the addressed context

appId ID of the addressed application / SW-C

logChannelName Name of the addressed LogChannel

*Description* Adds/removes the addressed tuple ApplicationId/ContextId to/from the addressed LogChannel.

<span id="page-61-8"></span>**[SWS\_Dlt\_00752] Definition of API function Dlt\_SetLogChannelThreshold** d

<span id="page-61-4"></span>[Dlt\\_LogChannelNameType](#page-92-4) logChannelName, [Dlt\\_MessageLogLevelType](#page-90-5) newThreshold,

<span id="page-61-6"></span>logChannelName Name of the addressed LogChannel

5

62 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

newTraceStatus TRUE: enable TraceMessages FALSE: disable TraceMessages

<span id="page-61-5"></span>newThreshold Threshold for LogMessages

addRemoveOp Operation to add/remove the addressed tuple ApplicationId/

<span id="page-61-3"></span>ContextId to/from the addressed LogChannel

E\_NOT\_OK: LogChannel assignment failed

E\_NOT\_OK: Setting of LogChannelThreshold failed

4

<span id="page-62-4"></span>**[SWS\_Dlt\_00753] Definition of API function Dlt\_GetLogChannelThreshold** d

<span id="page-62-1"></span>[Dlt\\_LogChannelNameType](#page-92-4) logChannelName, [Dlt\\_MessageLogLevelType\\*](#page-90-5) logChannelThreshold,

63 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-62-2"></span>traceStatus Current TraceStatus. TRUE: TraceMessages enabled. FALSE: TraceMessages disabled.

<span id="page-62-3"></span>E\_NOT\_OK: LogChannelThreshold could not be returned

*Return value* Std\_ReturnType E\_OK: No error occurred

*Syntax* Std\_ReturnType Dlt\_GetLogChannelThreshold (

boolean\* traceStatus

*Parameters (in)* logChannelName Addressed LogChannel name

*Parameters (out)* logChannelThreshold Current LogChannelThreshold

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Returns the filter threshold for the given LogChannel.

*Description* Sets the filter threshold for the given LogChannel.

*Available via* Dlt.h

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* Dlt.h

c

*Sync/Async* Synchronous

<span id="page-62-0"></span>**8.3.22 Dlt\_GetLogChannelThreshold**

*Service Name* Dlt\_GetLogChannelThreshold

)

*Reentrancy* Reentrant for different LogChannelNames

c

<span id="page-63-0"></span>**8.3.23 Dlt\_SendLogMessageWithAttributes**

*Service Name* Dlt\_SendLogMessageWithAttributes

)

*Service ID [hex]* 0x81

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Dlt\_SendLogMessageWithAttributes ( [Dlt\\_SessionIDType](#page-86-4) sessionId,

> const uint8\* logData, uint16 logDataLength,

d

<span id="page-63-2"></span>**[SWS\_Dlt\_91011] Definition of API function Dlt\_SendLogMessageWithAttributes**

<span id="page-63-1"></span>[const Dlt\\_MessageLogInfoType\\*](#page-89-2) logInfo,

[const Dlt\\_MessageAttributesType\\*](#page-93-3) attributes

message.

attributes Structure containing optional message attributes

assigned LogChannels

unknown.

*Description* The service represents the interface to be used by basic software modules or by software component to send Log Messages with attributes.

64 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

any assigned LogChannel

sent. logDataLength Length of the data buffer logData.

*Return value* Std\_ReturnType DLT\_OK: The required operation succeeded.

sessionId For SW-C this is not visible (Port defined argument value), for BSW-modules it is the module number

logInfo Structure containing the relevant information for filtering the

logData Buffer containing the parameters to be logged. The contents of

this pointer represents the payload of the Log Message to be

DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

DLT\_E\_NOT\_SUPPORTED: Operation/Command unsupported

DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at

<span id="page-64-0"></span>**8.3.24 Dlt\_SendTraceMessageWithAttributes**

*Service Name* Dlt\_SendTraceMessageWithAttributes

)

*Service ID [hex]* 0x82

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

<span id="page-64-1"></span>**8.4 Callback notifications**

This is a list of functions provided for other modules.

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

**tributes** d

*Parameters (in)*

<span id="page-64-3"></span>**[SWS\_Dlt\_91012] Definition of API function Dlt\_SendTraceMessageWithAt-**

<span id="page-64-2"></span>[const Dlt\\_MessageTraceInfoType\\*](#page-91-2) traceInfo,

[const Dlt\\_MessageAttributesType\\*](#page-93-3) attributes

message.

attributes Structure containing optional message attributes

assigned LogChannels

unknown.

*Description* The service represents the interface to be used by basic software modules or by software

65 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

components to trace parameters, with attributes.

any assigned LogChannel

sent. traceDataLength Length of the data buffer traceData.

*Return value* Std\_ReturnType DLT\_OK: The required operation succeeded.

sessionId For SW-C this is not visible (Port defined argument value), for BSW-modules it is the module number

traceInfo Structure containing the relevant information for filtering the

traceData Buffer containing the parameters to be traced. The contents of

this pointer represents the payload of the Trace Message to be

DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

DLT\_E\_NOT\_SUPPORTED: Operation/Command unsupported

DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at

*Syntax* Std\_ReturnType Dlt\_SendTraceMessageWithAttributes ( [Dlt\\_SessionIDType](#page-86-4) sessionId,

> const uint8\* traceData, uint16 traceDataLength,

<span id="page-65-0"></span>**8.4.1 Dlt\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

<span id="page-65-1"></span>**8.4.2 Dlt\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* Dlt\_TriggerTransmit

)

*Syntax* Std\_ReturnType Dlt\_TriggerTransmit (

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

c

*Sync/Async* Synchronous

*Service Name* Dlt\_RxIndication

*Syntax* void Dlt\_RxIndication (

)

<span id="page-65-2"></span>**[SWS\_Dlt\_00272] Definition of callback function Dlt\_RxIndication** d

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-65-3"></span>**[SWS\_Dlt\_00754] Definition of callback function Dlt\_TriggerTransmit** d

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. 5

66 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

data in SduLength.

number of copied bytes.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-66-2"></span>**[SWS\_Dlt\_00755]** dIf development error detection is enabled for this module, the module shall check all parameters for being valid. If the check fails, the function shall raise

<span id="page-66-1"></span>**[SWS\_Dlt\_00273] Definition of callback function Dlt\_TxConfirmation** d

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Available via* Dlt.h

a development error and return.c

*Service Name* Dlt\_TxConfirmation

*Syntax* void Dlt\_TxConfirmation (

)

<span id="page-66-0"></span>**8.4.3 Dlt\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

c

*Sync/Async* Synchronous

c

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

67 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

<span id="page-67-0"></span>**8.4.4 Dlt\_TpTxConfirmation**

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

<span id="page-67-1"></span>**8.4.5 Dlt\_CopyTxData**

*Upstream requirements:* [RS\\_LT\\_00034](#page-16-19)

*Syntax* BufReq\_ReturnType Dlt\_CopyTxData ( PduIdType id,

)

*Service Name* Dlt\_CopyTxData

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_TpTxConfirmation

*Syntax* void Dlt\_TpTxConfirmation (

)

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

<span id="page-67-3"></span>**[SWS\_Dlt\_00756] Definition of callback function Dlt\_TpTxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

whether the transmission was successful or not.

<span id="page-67-2"></span>**[SWS\_Dlt\_00516] Definition of callback function Dlt\_CopyTxData**

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

5

68 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR. retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

69 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Parameters (inout)* None

*Available via* Dlt.h

c

retransmit data after transmission problems.

<span id="page-69-0"></span>**8.4.6 Dlt\_StartOfReception**

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Available via* Dlt.h

<span id="page-69-1"></span>**8.4.7 Dlt\_TpRxIndication**

*Service Name* Dlt\_TpRxIndication

*Syntax* void Dlt\_TpRxIndication (

)

PduIdType id,

Std\_ReturnType result

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_StartOfReception

)

<span id="page-69-2"></span>**[SWS\_Dlt\_91006] Definition of callback function Dlt\_StartOfReception** d

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-69-3"></span>**[SWS\_Dlt\_91007] Definition of callback function Dlt\_TpRxIndication** d

5

70 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

*Syntax* BufReq\_ReturnType Dlt\_StartOfReception ( PduIdType id,

Length equal to 0.

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

4

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

<span id="page-70-1"></span>**[SWS\_Dlt\_91008] Definition of callback function Dlt\_CopyRxData** d

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

71 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

<span id="page-70-0"></span>**8.4.8 Dlt\_CopyRxData**

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* Dlt.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_CopyRxData

*Syntax* BufReq\_ReturnType Dlt\_CopyRxData ( PduIdType id,

)

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-71-0"></span>**8.5 Scheduled functions**

*Service Name* Dlt\_TxFunction

*Syntax* void Dlt\_TxFunction (

<span id="page-71-3"></span>void )

<span id="page-71-8"></span>**[SWS\_Dlt\_91005] Definition of scheduled function Dlt\_TxFunction** d

<span id="page-71-4"></span>**[SWS\_Dlt\_00758]** dIf the configuration parameter [DltGeneralTrafficShaping-](#page-103-1)[Support](#page-103-1) is set to TRUE, the Dlt messages shall be transmitted with the maximum bandwidth per LogChannel as configured using the parameter [DltLogChannel-](#page-131-1)

<span id="page-71-5"></span>**[SWS\_Dlt\_00759]** dIf the configuration parameter [DltGeneralTrafficShaping-](#page-103-1)[Support](#page-103-1) is set to FALSE, all buffered Dlt messages shall be transmitted at once.c

<span id="page-71-6"></span>**[SWS\_Dlt\_00760]** dThe [Dlt\\_TxFunction](#page-71-3) shall check the status of the flag, which

tion shall be sent only once, until the overflow flag is cleared again.

[flowTimer](#page-128-1), the buffer overflow flag shall be cleared.

This shall be done for every configured LogChannel separately.c

• If a buffer overflow occurred, the Dlt command BufferOverflowNotifica-

• After a time interval given by the parameter [DltLogChannelBufferOver-](#page-128-1)

<span id="page-71-7"></span>**[SWS\_Dlt\_00761]** dIf a Dlt message could not be sent, every time the [Dlt\\_TxFunc](#page-71-3)[tion](#page-71-3) is called, it shall retry to send this message one time. This shall be done for every message separately and taking care to not exceed the amount of retries given

72 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

In this section all external interfaces required from other modules are listed.

<span id="page-71-1"></span>**8.5.1 Dlt\_TxFunction**

*Service ID [hex]* 0x80 *Description* –

c

*Available via* SchM\_Dlt.h

[TrafficShapingBandwidth](#page-131-1).c

indicates that a BufferOverflow occurred:

by [DltLogChannelMaxNumOfRetries](#page-130-0).c

<span id="page-71-2"></span>**8.6 Expected interfaces**

This section defines all external interfaces, which are required to fulfill the core func-

<span id="page-72-3"></span>**[SWS\_Dlt\_00762] Definition of mandatory interfaces required by module Dlt** d

This section defines all external interfaces, which are required to fulfill an optional func-

<span id="page-72-4"></span>**[SWS\_Dlt\_00763] Definition of optional interfaces requested by module Dlt** d

Gpt\_EnableNotification Gpt.h Enables the interrupt notification for a channel

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

73 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

(relevant in normal mode).

corresponding RAM block.

corresponding NV block.

function call).

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

Det\_ReportError Det.h Service to report development errors.

PduR\_DltTransmit PduR\_Dlt.h Requests transmission of a PDU.

<span id="page-72-0"></span>**8.6.1 Mandatory interfaces**

The module relies on the following interfaces:

*API Function Header File Description*

The module relies on the following optional interfaces:

*API Function Header File Description*

Gpt\_StartTimer Gpt.h Starts a timer channel. NvM\_EraseNvBlock NvM.h Service to erase a NV block.

tionality of the module.

<span id="page-72-1"></span>**8.6.2 Optional interfaces**

<span id="page-72-2"></span>**8.6.3 Configurable interfaces**

This section defines all configurable external interfaces.

tionality of the module.

c

c

<span id="page-73-8"></span>**[SWS\_Dlt\_00259] Definition of configurable interface Dlt\_InjectCall\_<SESSION>**

serviceId the service ID for the injection (user defined)

data pointer to data puffer with data belonging to the injection (service ID). The contents of the data is user defined

function should depend on the service\_id also the interpretation of the user data. Both are

dataLength length of the data puffer provided

*Description* Callback is called by Dlt to inject a function call in the SW-C. The behaviour trigged by this

<span id="page-73-9"></span>**[SWS\_Dlt\_00772] Definition of ClientServerInterface DltControlService** d

0 E\_OK Operation successful

74 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

9 DLT\_E\_ERROR Operation/Command unsuccessful

<span id="page-73-3"></span>Operation/Command unsupported

<span id="page-73-6"></span>[Dlt\\_ApplicationIDType](#page-86-5) appId, [Dlt\\_ContextIDType](#page-86-6) contextId,

appId the Application ID contextId the Context ID

uint32 serviceId, uint32 dataLength, const uint8\* data

specific to the application.

7 DLT\_E\_NOT\_

<span id="page-73-7"></span><span id="page-73-5"></span><span id="page-73-4"></span>SUPPORTED

d

c

*Service Name* Dlt\_InjectCall\_<SESSION>

)

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

<span id="page-73-0"></span>**8.7 Service Interfaces**

<span id="page-73-2"></span>**8.7.1.1 DltControlService**

*Comment* – *IsService* true *Variation* –

*Possible Errors*

<span id="page-73-1"></span>**8.7.1 Client-Server-Interfaces**

*Name* DltControlService

*Parameters (in)*

*Syntax* void Dlt\_InjectCall\_<SESSION> (

*Operation* GetDefaultLogLevel

*Mapped to API* [Dlt\\_GetDefaultLogLevel](#page-55-2)

*Operation* GetDefaultTraceStatus

*Operation* GetLogChannelNames

*Mapped to API* [Dlt\\_GetLogChannelNames](#page-60-2)

*Mapped to API* [Dlt\\_GetDefaultTraceStatus](#page-59-1)

defaultLoglevel

*Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

traceStatus

*Type* boolean *Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

numberOfLogChannels *Type* uint8 *Direction* INOUT

*Variation* – logChannelNames

*Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

*Operation* GetLogChannelThreshold

*Parameters* logChannelName

*Mapped to API* [Dlt\\_GetLogChannelThreshold](#page-62-1)

*Type* [Dlt\\_MessageLogLevelType](#page-90-5)

*Comment* Returns the stored LogLevel setting

*Comment* current trace status (enabled/disabled)

*Comment* Contains the number of requested LogChannels names. On Return it holds

*Comment* Returns a list of configured LogChannel names. The size of the list is limited

the number of configured LogChannels

*Type* [Dlt\\_LogChannelNameInfoType](#page-92-3)

by MaxNumberOfChannels.

5

75 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Parameters*

*Parameters*

*Parameters*

4

*Comment* Current TraceStatus. TRUE: TraceMessages enabled. FALSE: TraceMessages

*Comment* Used to filter the response in respect to the ApplicationId, ContextId and Trace

*Type* [Dlt\\_LogChannelNameType](#page-92-4)

*Comment* Addressed LogChannel name

*Type* [Dlt\\_MessageLogLevelType](#page-90-5)

disabled.

Status information

*Comment* Representation of the ApplicationId

*Comment* Representation of the ContextId

*Comment* Details about the returned Application IDs 5

76 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Type* [Dlt\\_LogInfoType](#page-87-2)

*Comment* Current LogChannelThreshold

*Direction* IN

*Variation* – logChannelThreshold

*Direction* OUT

*Type* boolean *Direction* OUT

*Variation* – traceStatusPtr

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Type* uint8 *Direction* OUT *Comment* – *Variation* –

*Direction* OUT

contextId

status

logInfo

options

appId

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Parameters*

*Operation* GetLogInfo

*Mapped to API* [Dlt\\_GetLogInfo](#page-54-3)

4

*Comment* current Trace Status of the tuple ApplicationId/ContextId

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

*Direction* IN

*Variation* –

*Direction* IN *Comment* ContextId *Variation* – traceStatus

*Type* boolean *Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

[DLT\\_E\\_ERROR](#page-73-3)

newDefaultLogLevel

*Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

*Type* [Dlt\\_MessageLogLevelType](#page-90-5)

5

77 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* sets the new filter value

contextId

*Comment* ApplicationId

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Parameters*

*Operation* ResetToFactoryDefault

*Operation* SetDefaultLogLevel

*Mapped to API* [Dlt\\_SetDefaultLogLevel](#page-58-2)

*Operation* SetDefaultTraceStatus

*Mapped to API* [Dlt\\_SetDefaultTraceStatus](#page-58-3)

*Mapped to API* [Dlt\\_ResetToFactoryDefault](#page-56-3)

*Parameters*

*Operation* GetTraceStatus

*Mapped to API* [Dlt\\_GetTraceStatus](#page-60-3)

appId

4

*Comment* enabling/disabling of Trace messages

*Comment* ID of the addressed application / SW-C

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Comment* ID of the addressed context

*Type* [Dlt\\_LogChannelNameType](#page-92-4)

*Type* [Dlt\\_AssignmentOperation](#page-92-5)

*Type* [Dlt\\_LogChannelNameType](#page-92-4)

*Comment* Name of the addressed LogChannel

5

78 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* Name of the addressed LogChannel

the addressed LogChannel

*Comment* Operation to add/remove the addressed tuple ApplicationId/ContextId to/from

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Parameters*

*Parameters*

*Parameters*

newTraceStatus *Type* boolean *Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – logChannelName

*Direction* IN

<span id="page-77-0"></span>*Variation* – addRemoveOp

*Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

logChannelName

*Direction* IN

*Variation* –

newLogLevelThreshold

*Operation* SetLogChannelThreshold

*Mapped to API* [Dlt\\_SetLogChannelThreshold](#page-61-4)

contextId

*Operation* SetLogChannelAssignment

*Mapped to API* [Dlt\\_SetLogChannelAssignment](#page-61-2)

appId

4

*Comment* TRUE: enable TraceMessages FALSE: disable TraceMessages

*Comment* TRUE: enable message filtering FALSE: disable message filtering

79 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Type* [Dlt\\_MessageLogLevelType](#page-90-5)

*Comment* Threshold for LogMessages

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Comment* ID of the SW-C

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Comment* ID of the context

*Comment* new log level to set

*Type* [Dlt\\_MessageLogLevelType](#page-90-5)

*Direction* IN

*Variation* – newTraceStatus *Type* boolean *Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – newLogLevel

*Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

*Type* boolean *Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

contextId

appId

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Parameters*

*Operation* SetMessageFiltering

*Mapped to API* [Dlt\\_SetMessageFiltering](#page-57-1)

status

*Parameters*

*Operation* SetLogLevel

*Mapped to API* [Dlt\\_SetLogLevel](#page-53-2)

*Operation* SetTraceStatus

*Mapped to API* [Dlt\\_SetTraceStatus](#page-54-4)

appId

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – newTraceStatus *Type* boolean *Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-73-3)

[DLT\\_E\\_ERROR](#page-73-3)

contextId

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Comment* ID of the SW-C

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Comment* ID of the context

*Comment* New trace status

[DLT\\_E\\_NOT\\_SUPPORTED](#page-73-5)

<span id="page-79-4"></span>**[SWS\_Dlt\_00498] Definition of ClientServerInterface InjectionCallback** d

<span id="page-79-3"></span><span id="page-79-2"></span><span id="page-79-1"></span>1 E\_NOT\_OK Operation failed

80 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Possible Errors* 0 E\_OK Operation successful

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-73-4)

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-73-4)

<span id="page-79-0"></span>**8.7.1.2 InjectionCallback**

*Comment* – *IsService* true *Variation* –

*Name* InjectionCallback

c

*Operation* StoreConfiguration

*Mapped to API* [Dlt\\_StoreConfiguration](#page-56-2)

*Parameters*

*Operation* InjectCall *Comment* –

*Variation* –

*Parameters*

*Mapped to API* [Dlt\\_InjectCall\\_<SESSION>](#page-73-6)

appId

contextId

serviceId

data

*Possible Errors* [E\\_OK](#page-79-1)

*Comment* – *IsService* true *Variation* –

<span id="page-80-0"></span>**8.7.1.3 LogTraceSessionControl**

*Name* LogTraceSessionControl

c

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* –

*Type* uint32 *Direction* IN *Comment* – *Variation* – dataLength

*Type* uint32 *Direction* IN *Comment* – *Variation* –

*Type* uint8\* *Direction* IN *Comment* –

*Variation* –

<span id="page-80-3"></span>**[SWS\_Dlt\_00496] Definition of ClientServerInterface LogTraceSessionControl** d

<span id="page-80-2"></span><span id="page-80-1"></span>1 E\_NOT\_OK Operation failed

81 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Possible Errors* 0 E\_OK Operation successful

[E\\_NOT\\_OK](#page-79-2)

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Operation* LogLevelChangedNotification

appId

contextId

logLevel

*Operation* TraceStatusChangedNotification

appId

contextId

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* – newTraceStatus *Type* boolean *Direction* IN *Comment* –

*Variation* –

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Type* [Dlt\\_MessageLogLevelType](#page-90-5)

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Type* [Dlt\\_ContextIDType](#page-86-6)

82 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* – *Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-80-2)

*Possible Errors* [E\\_OK](#page-80-2)

*Comment* – *Mapped to API* – *Variation* –

*Parameters*

c

*Parameters*

<span id="page-82-1"></span>The message is too big for the internal Dlt buffer.

<span id="page-82-4"></span>The software module context has not registered

<span id="page-82-6"></span>The provided session id is unknown.

Operation/Command unsupported

before.

9 DLT\_E\_ERROR Operation/Command unsuccessful

<span id="page-82-5"></span>The software module context has already registered.

<span id="page-82-0"></span>**8.7.1.4 DltSwcMessageService**

*Name* DltSwcMessageService

*Operation* RegisterContext

*Mapped to API* [Dlt\\_RegisterContext](#page-51-2)

appId

contextId

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* – appDescription *Type* uint8[] *Direction* IN *Comment* – *Variation* – appDescLen

*Type* uint8 *Direction* IN *Comment* – *Variation* – contextDescription

*Type* uint8[]

5

83 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* –

*Variation* –

*Parameters*

*Comment* – *IsService* true *Variation* –

*Possible Errors*

<span id="page-82-9"></span>**[SWS\_Dlt\_00495] Definition of ClientServerInterface DltSwcMessageService** d

<span id="page-82-2"></span>0 E\_OK Operation successful

5 DLT\_E\_NO\_BUFFER Buffer overflow.

<span id="page-82-3"></span>2 DLT\_E\_MSG\_TOO\_ LARGE

3 DLT\_E\_CONTEXT\_ ALREADY\_REG

4 DLT\_E\_UNKNOWN\_ SESSION\_ID

7 DLT\_E\_NOT\_

6 DLT\_E\_CONTEXT\_NOT\_ YET\_REG

<span id="page-82-8"></span><span id="page-82-7"></span>SUPPORTED

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Type* [Dlt\\_ContextIDType](#page-86-6)

4

*Direction* IN *Comment* – *Variation* – contextDescLen *Type* uint8 *Direction* IN *Comment* – *Variation* –

<span id="page-83-0"></span>[DLT\\_E\\_CONTEXT\\_ALREADY\\_REG](#page-82-5) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-82-6)

*Type* [Dlt\\_MessageLogInfoType](#page-89-2)

*Possible Errors* [E\\_OK](#page-82-2)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-82-2)

*Comment* –

*Variation* –

*Parameters*

*Parameters*

*Operation* SendLogMessage

*Mapped to API* [Dlt\\_SendLogMessage](#page-50-2)

logInfo

logData

*Direction* IN *Comment* – *Variation* –

*Type* uint8[] *Direction* IN *Comment* – *Variation* – logDataLength

*Type* uint16 *Direction* IN *Comment* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-82-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-82-6)

*Type* [Dlt\\_MessageLogInfoType](#page-89-2)

5

84 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[DLT\\_E\\_NO\\_BUFFER](#page-82-4)

*Direction* IN *Comment* – *Variation* –

*Type* uint8[]

*Direction* IN

*Operation* SendLogMessageWithAttributes

*Mapped to API* [Dlt\\_SendLogMessageWithAttributes](#page-63-1)

logInfo

logData

*Variation* –

4

*Comment* – *Variation* – logDataLength

*Type* uint16 *Direction* IN *Comment* – *Variation* – attributes

*Direction* IN *Comment* – *Variation* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-82-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-82-6)

<span id="page-84-0"></span>[DLT\\_E\\_NO\\_BUFFER](#page-82-4) [DLT\\_E\\_NOT\\_SUPPORTED](#page-82-7)

*Possible Errors* [E\\_OK](#page-82-2)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-82-2)

*Comment* –

*Variation* –

*Parameters*

*Parameters*

*Operation* SendTraceMessage

*Mapped to API* [Dlt\\_SendTraceMessage](#page-49-2)

traceInfo

*Direction* IN *Comment* – *Variation* – traceData

*Type* uint8[] *Direction* IN *Comment* – *Variation* – traceDataLength *Type* uint16 *Direction* IN *Comment* –

*Variation* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-82-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-82-6)

*Type* [Dlt\\_MessageTraceInfoType](#page-91-2)

5

85 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[DLT\\_E\\_NO\\_BUFFER](#page-82-4)

*Operation* SendTraceMessageWithAttributes

*Mapped to API* [Dlt\\_SendTraceMessageWithAttributes](#page-64-2)

traceInfo

*Direction* IN

*Type* [Dlt\\_MessageAttributesType](#page-93-3)

*Type* [Dlt\\_MessageTraceInfoType](#page-91-2)

4

*Comment* – *Variation* – traceData

*Type* uint8[] *Direction* IN *Comment* – *Variation* – traceDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – attributes

*Direction* IN *Comment* – *Variation* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-82-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-82-6)

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Type* [Dlt\\_ContextIDType](#page-86-6)

[DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-82-6) [DLT\\_E\\_CONTEXT\\_NOT\\_YET\\_REG](#page-82-8)

86 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[DLT\\_E\\_NO\\_BUFFER](#page-82-4) [DLT\\_E\\_NOT\\_SUPPORTED](#page-82-7)

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-82-2)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-82-2)

*Parameters*

c

*Operation* UnregisterContext

*Mapped to API* [Dlt\\_UnregisterContext](#page-52-4)

appId

contextId

*Type* [Dlt\\_MessageAttributesType](#page-93-3)

<span id="page-86-8"></span>**[SWS\_Dlt\_00226] Definition of ImplementationDataType Dlt\_ApplicationIDType** d

*Range* 0x00000000-0xFFFFFFFF – –

*Range* 0x00000000-0xFFFFFFFF – –

*Description* This type describes the ContextId. 0x00000000 means the so-called wildcard.

*Description* This type describes the ApplicationId. 0x00000000 means the so-called wildcard.

<span id="page-86-9"></span>**[SWS\_Dlt\_00227] Definition of ImplementationDataType Dlt\_ContextIDType** d

<span id="page-86-7"></span>**[SWS\_Dlt\_00225] Definition of ImplementationDataType Dlt\_SessionIDType** d

87 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-86-0"></span>**8.7.2 Implementation Data Types**

<span id="page-86-1"></span>**8.7.2.1 Dlt\_ApplicationIDType**

<span id="page-86-5"></span>*Name* Dlt\_ApplicationIDType

*Kind* Type *Derived from* uint32

*Variation* –

c

c

c

*Available via* Rte\_Dlt\_Type.h

<span id="page-86-2"></span>**8.7.2.2 Dlt\_ContextIDType**

<span id="page-86-6"></span>*Name* Dlt\_ContextIDType

*Available via* Rte\_Dlt\_Type.h

<span id="page-86-3"></span>**8.7.2.3 Dlt\_SessionIDType**

<span id="page-86-4"></span>*Name* Dlt\_SessionIDType

*Available via* Rte\_Dlt\_Type.h

*Description* This type identifies the session.

*Kind* Type *Derived from* uint32

*Variation* –

*Kind* Type *Derived from* uint32

*Variation* –

<span id="page-87-0"></span>**8.7.2.4 Dlt\_LogInfoType**

*Name* Dlt\_LogInfoType *Kind* Structure

*Elements*

c

*Description* – *Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-87-1"></span>**8.7.2.5 Dlt\_ContextIdInfoType**

*Name* Dlt\_ContextIdInfoType

<span id="page-87-3"></span>contextId

logLevel

traceStatus

contextDescLen

contextDesc

*Size*

*Description* Context Information

*Variation* –

*Type* uint8 *Comment* 0: off 1: on

*Type* uint8

*Type* Array of uint8

*Comment* Context Description

*Kind* Structure

*Elements*

<span id="page-87-2"></span>appIdCount

appIdInfo

*Size*

*Type* uint16

*Comment* Number of AppIds

*Comment* Details of Application

*Type* [Dlt\\_ContextIDType](#page-86-6) *Comment* the ContextId

*Type* [Dlt\\_MessageLogLevelType](#page-90-5) *Comment* the log message filter level

*Comment* Length of Context Description

5

88 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-87-4"></span>**[SWS\_Dlt\_91002] Definition of ImplementationDataType Dlt\_LogInfoType** d

*Type* Array of [Dlt\\_ApplicationIdInfoType](#page-88-1)

<span id="page-87-5"></span>**[SWS\_Dlt\_91003] Definition of ImplementationDataType Dlt\_ContextIdInfoType** d

4

<span id="page-88-2"></span>**[SWS\_Dlt\_91004] Definition of ImplementationDataType Dlt\_ApplicationIdInfo**

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

*Comment* Length of contextInfoList

*Type* Array of [Dlt\\_ContextIdInfoType](#page-87-3)

*Comment* Length of Application Description

89 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* List of Context information

*Comment* Application ID

*Type* uint16

*Type* uint8

*Type* Array of uint8

*Comment* Application Description

*Available via* Rte\_Dlt\_Type.h

<span id="page-88-0"></span>**8.7.2.6 Dlt\_ApplicationIdInfoType**

*Name* Dlt\_ApplicationIdInfoType

<span id="page-88-1"></span>appId

contextIdCount

contextInfoList

appDescLen

appDesc

*Size*

*Description* Information about Applications

*Variation* –

c

*Available via* Rte\_Dlt\_Type.h

*Size*

*Kind* Structure

c

**Type** d

*Elements*

determines type of msg

(log,trace,...)

<span id="page-89-4"></span>**[SWS\_Dlt\_00229] Definition of ImplementationDataType Dlt\_MessageOptions**

*Range* verbose\_mode – Bit 0: If set Verbose mode is used

<span id="page-89-5"></span>**[SWS\_Dlt\_00236] Definition of ImplementationDataType Dlt\_MessageLogInfo**

*Type* [Dlt\\_MessageArgumentCount](#page-91-3)

*Type* [Dlt\\_MessageLogLevelType](#page-90-5)

*Type* [Dlt\\_MessageOptionsType](#page-89-3)

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

90 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-89-3"></span>message\_type – Bit 1-3 Dlt\_MessageTypeType:

<span id="page-89-0"></span>**8.7.2.7 Dlt\_MessageOptionsType**

*Name* Dlt\_MessageOptionsType

*Kind* Type *Derived from* uint8

*Description* Bitfield *Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-89-1"></span>**8.7.2.8 Dlt\_MessageLogInfoType**

*Name* Dlt\_MessageLogInfoType

<span id="page-89-2"></span>argCount

logLevel

options

contextId

appId

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Kind* Structure

*Description* – *Variation* –

c

*Available via* Rte\_Dlt\_Type.h

**Type** d

c

**Type** d

*Elements*

<span id="page-90-0"></span>**8.7.2.9 Dlt\_MessageLogLevelType**

*Name* Dlt\_MessageLogLevelType

*Description* This type describes the log level for each log message.

DLT\_TRACE\_FUNCTION\_

DLT\_TRACE\_FUNCTION\_

*Description* This type describes labels for trace messages.

*Kind* Type *Derived from* uint8

*Variation* –

c

d

*Range*

*Available via* Rte\_Dlt\_Type.h

<span id="page-90-1"></span>**8.7.2.10 Dlt\_MessageTraceType**

*Name* Dlt\_MessageTraceType

IN

OUT

*Kind* Type *Derived from* uint8

**Type** d

*Range*

<span id="page-90-7"></span>**[SWS\_Dlt\_00230] Definition of ImplementationDataType Dlt\_MessageLogLevel**

<span id="page-90-5"></span><span id="page-90-4"></span>DLT\_LOG\_OFF 0x00 Turn off logging DLT\_LOG\_FATAL 0x01 Fatal system error

DLT\_LOG\_ERROR 0x02 Errors occurring in a SW-C with

DLT\_LOG\_WARN 0x03 Log messages where a incorrect

DLT\_LOG\_DEBUG 0x05 Log messages, which are usable

<span id="page-90-3"></span>DLT\_LOG\_VERBOSE 0x06 Log messages with the highest

DLT\_TRACE\_VARIABLE 0x01 For tracing the value of a variable

DLT\_TRACE\_STATE 0x04 For tracing a state of a state

DLT\_TRACE\_VFB 0x05 For tracing RTE Events

5

91 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-90-6"></span>0x02 For tracing the calling of a function

function

machine

<span id="page-90-2"></span>0x03 For tracing the returning of a

<span id="page-90-8"></span>**[SWS\_Dlt\_00231] Definition of ImplementationDataType Dlt\_MessageTraceType**

DLT\_LOG\_INFO 0x04 Log messages providing

AUTOSAR CP R24-11

impact to correct functionality

behavior can not be ensured

only for debugging of a software

communicative level, here all possible states, information and everything else can be logged

information for better understanding of the internal behavior of a software

<span id="page-91-3"></span>4

<span id="page-91-4"></span>**[SWS\_Dlt\_00235] Definition of ImplementationDataType Dlt\_MessageArgument**

*Description* The implementation shall mask out the upper 8 bits of the value, and use only the lower 8 bits.

<span id="page-91-5"></span>**[SWS\_Dlt\_00237] Definition of ImplementationDataType Dlt\_MessageTraceInfo**

*Type* [Dlt\\_MessageTraceType](#page-90-6)

*Type* [Dlt\\_MessageOptionsType](#page-89-3)

*Type* [Dlt\\_ContextIDType](#page-86-6)

*Type* [Dlt\\_ApplicationIDType](#page-86-5)

5

92 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Variation* –

*Kind* Type *Derived from* uint16

*Variation* –

*Available via* Rte\_Dlt\_Type.h

c

**Count** d

c

**Type** d

*Elements*

*Available via* Rte\_Dlt\_Type.h

<span id="page-91-0"></span>**8.7.2.11 Dlt\_MessageArgumentCount**

*Name* Dlt\_MessageArgumentCount

<span id="page-91-1"></span>**8.7.2.12 Dlt\_MessageTraceInfoType**

*Name* Dlt\_MessageTraceInfoType

<span id="page-91-2"></span>traceInfo

options

contextId

appId

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Kind* Structure

*Description* – *Variation* –

<span id="page-92-3"></span>4

<span id="page-92-8"></span>**[SWS\_Dlt\_91013] Definition of ImplementationDataType Dlt\_LogChannelName**

<span id="page-92-6"></span>**[SWS\_Dlt\_00232] Definition of ImplementationDataType Dlt\_LogChannelName**

<span id="page-92-7"></span>**[SWS\_Dlt\_00730] Definition of ImplementationDataType Dlt\_AssignmentOpera-**

<span id="page-92-5"></span><span id="page-92-2"></span>5

93 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

assignment

*Range* DLT\_ASSIGN\_REMOVE 0x00 Removing a LogChannel

*Kind* Array *Element type* [Dlt\\_LogChannelNameType](#page-92-4)

*Available via* Rte\_Dlt\_Type.h

<span id="page-92-0"></span>**8.7.2.13 Dlt\_LogChannelNameInfoType**

*Name* Dlt\_LogChannelNameInfoType

<span id="page-92-4"></span>*Name* Dlt\_LogChannelNameType

<span id="page-92-1"></span>**8.7.2.14 Dlt\_AssignmentOperation**

*Name* Dlt\_AssignmentOperation

*Kind* Type *Derived from* uint8

*Size* MaxNumberOfChannels Elements

*Description* This type describes a list of LogChannel names.

*Kind* Array *Element type* uint8

*Description* This type describes the LogChannel name.

c

c

c

**tion** d

**Type** d

**InfoType** d

*Variation* –

*Available via* Rte\_Dlt\_Type.h

*Size* 4 Elements

*Available via* Rte\_Dlt\_Type.h

*Variation* –

<span id="page-93-6"></span>4

<span id="page-93-8"></span>**[SWS\_Dlt\_91010] Definition of ImplementationDataType Dlt\_MessageAttributes**

<span id="page-93-7"></span>**[SWS\_Dlt\_00499] Definition of Port ControlService provided by module Dlt** d

94 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* Through this port SW-Cs can control log settings and other configurationitems of DLT.

*Description* Adding or removing a LogChannel assignment for the given tuple of ApplicationId/ContextId.

*Variation* –

c

**Type** d

*Elements*

c

c

<span id="page-93-1"></span>**8.7.3 Ports**

*Available via* Rte\_Dlt\_Type.h

<span id="page-93-0"></span>**8.7.2.15 Dlt\_MessageAttributesType**

*Name* Dlt\_MessageAttributesType

<span id="page-93-4"></span><span id="page-93-3"></span>withPrivacyLevel

<span id="page-93-5"></span>privacyLevel

messageTags

*Type* boolean *Comment* –

*Type* uint8 *Comment* –

*Comment* –

*Kind* ProvidedPort *Interface* [DltControlService](#page-73-7)

*Type* const char\*

*Kind* Structure

*Description* – *Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-93-2"></span>**8.7.3.1 Dlt\_ControlService**

*Name* ControlService

*Variation* –

DLT\_ASSIGN\_ADD 0x01 Adding a LogChannel assignment

<span id="page-94-0"></span>**8.7.3.2 Dlt\_InjectCallback\_{SW-C}**

*Name* InjectCallback\_{SW-C}

*Kind* RequiredPort *Interface* [InjectionCallback](#page-79-3) *Description* Callback Port to registered Application, which processes Injection.

*Kind* RequiredPort *Interface* [LogTraceSessionControl](#page-80-1)

*Kind* ProvidedPort *Interface* [DltSwcMessageService](#page-82-1)

*Argument Value(s) Value* {ecuc(Dlt/DltSwc/DltSwcSessionId.value)}

*Description* Port used by Dlt to notify registered SW-C about LogLevel/TraceLevel Changes.

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

<span id="page-94-1"></span>**8.7.3.3 Dlt\_SessionControlCallback\_{SW-C}**

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

<span id="page-94-2"></span>**8.7.3.4 Dlt\_SwcMessageService\_{SW-C}**

<span id="page-94-3"></span>*Name* SwcMessageService\_{SW-C}

messages. *Port Defined Type* [Dlt\\_SessionIDType](#page-86-4)

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

<span id="page-94-4"></span>*Name* SessionControlCallback\_{SW-C}

**Dlt** d

c

c

c

**module Dlt** d

**module Dlt** d

<span id="page-94-5"></span>**[SWS\_Dlt\_00778] Definition of Port InjectCallback\_{SW-C} required by module**

<span id="page-94-6"></span>**[SWS\_Dlt\_00779] Definition of Port SessionControlCallback\_{SW-C} required by**

<span id="page-94-7"></span>**[SWS\_Dlt\_91001] Definition of Port SwcMessageService\_{SW-C} provided by**

95 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* Through this port SW-Cs can register/unregister their contexts and send out log and trace

«module» NvM

Gpt\_StartTimer(Channel, Value)

Load local configuration()

StartDelayTimer()

**Figure 9.1: Dlt initialization**

96 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

NvM\_ReadBlock(return, BlockId, NvM\_DstPtr)

Load configuration()

<span id="page-95-0"></span>**9 Sequence diagrams**

«module» Dlt

opt DltGeneralTimeStampSource == UPTIME

alt Dlt configuration

Dlt\_Init(config)

[DltGeneralNvRAMSupport == TRUE]

[DltGeneralNvRAMSupport == FALSE]

opt DltGeneralStartUpDelayTimer

<span id="page-95-1"></span>**9.1 Dlt initialization**

«module» EcuM

AUTOSAR CP R24-11

«module» Gpt

«module» Gpt

Check Message Length()

Add Message to LogChannelBuffer()

Apply current LogChannel threshold()

Increase Dlt Message Counter()

Compose Dlt Header()

PduR\_DltTransmit(PduId)

PduR\_DltTransmit(PduId)

Remove Message from Buffer()

Apply Message filtering()

Select target LogChannel()

Gpt\_GetPredefTimerValue(return, PredefTimer, TimeValuePtr)

<span id="page-96-0"></span>**9.2 Overview of Dlt message transmission on one LogChannel**

Dlt User «module»

alt Dlt User [Det]

[Rte]

[SWC]

SchM

Dlt\_DetForwardErrorTrace(moduleId, instanceId, apiId, errorId)

Dlt\_SendTraceMessage(return, sessionId, traceInfo, traceData, traceDataLength)

Dlt\_SendLogMessage(return, sessionId, logInfo, logData, logDataLength)

loop according to traffic shaping setting

opt retry

**Figure 9.2: Overview of Dlt message transmission on one LogChannel**

97 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Dlt\_TxFunction()

«module» Dlt

AUTOSAR CP R24-11

«module» PduR

«module» Dlt

> -

Store registered SWC()

Lookup registered SWC()

Update LogLevelFilter()

- 

**Figure 9.3: Set Log Level Filter**

98 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

 

--

PduR\_DltTransmit(PduId)

 

 

--

Dlt\_RxIndication(PduId)

<span id="page-97-0"></span>**9.3 SetLogLevelFilter**

opt LogLevelChange notification

LogLevelChangedNotification(appId, contextId)

Dlt\_RegisterContext(return, sessionId, appId, contextId, appDescription,

appDescLen, contextDescription, contextDescLen)

SWC

opt loop SWC registration

AUTOSAR CP R24-11

«module» PduR

«module» Dlt

 

Discard Message()

Start BufferOverflowTimer()

Set BufferOverflowFlag()

 

Try to add Message to LogChannelBuffer()

Apply LogChannel threshold()

Select target LogChannel()

CheckMessage length()

Apply Message filtering()

PduR\_DltTransmit(PduId)

MessageSent == TRUE()

Timer DltLogChannelBufferOverflowCheck(start)

If DltLogChannelBufferOverflowTimer expired: Reset BufferOverflowFlag AND Message Sent = FALSE()

SWC «module»

<span id="page-98-0"></span>**9.4 Buffer overflow indication**

loop

alt BufferOverflow Flag [BufferOverflowFlag == 1]

Dlt\_TxFunction()

alt OverFlow Message sent

[Buffer Overflow Message sent == FALSE]

[Buffer Overflow Message sent == TRUE]

**Figure 9.4: Buffer overflow indication**

99 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[BufferOverflowFlag == 0]

«module» Gpt

Dlt\_SendLogMessage(return, sessionId, logInfo, logData, logDataLength)

AUTOSAR CP R24-11

PduR

<span id="page-99-3"></span>enabled or disabled at pre-compile time to optimize resource

enabled or disabled at pre-compile time to optimize resource

<span id="page-99-0"></span>**10 Configuration specification**

Chapter [10.2](#page-137-0) specifies published information of the module Dlt.

<span id="page-99-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-45-0)

**[ECUC\_Dlt\_00800] Definition of EcucModuleDef Dlt** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Dlt (Log&Trace) module.

**Module Name** Dlt

**Post-Build Variant Support** true

Dlt.

<span id="page-99-2"></span>**10.1.1 Dlt**

**Included Containers**

c

Chapter [10.1](#page-99-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[DltConfigSet](#page-113-1) 1 This container lists all the global Dlt functionalities that can be

[DltGeneral](#page-100-1) 1 This container lists all the global Dlt functionalities that can be

[DltSwc](#page-109-2) 0..\* Contains necessary configuration parameters of the AUTOSAR

100 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

consumption.

consumption.

Dlt module to interact with SWCs.

DltGeneral: EcucParamConfContainerDef

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

<span id="page-100-1"></span>**Figure 10.1: Dlt**

**[ECUC\_Dlt\_00809] Definition of EcucParamConfContainerDef DltGeneral** d

**Parameter Name Multiplicity ECUC ID**

[DltGeneralDevErrorDetect](#page-101-1) 1 [\[ECUC\\_Dlt\\_00840\]](#page-101-2) [DltGeneralInjectionSupport](#page-101-3) 1 [\[ECUC\\_Dlt\\_00847\]](#page-101-4) [DltGeneralNvRAMSupport](#page-101-0) 1 [\[ECUC\\_Dlt\\_00915\]](#page-101-5) [DltGeneralRegisterContextNotification](#page-102-0) 1 [\[ECUC\\_Dlt\\_00846\]](#page-102-2) [DltGeneralRxDataPathSupport](#page-102-1) 1 [\[ECUC\\_Dlt\\_00848\]](#page-102-3) [DltGeneralStartUpDelayTimer](#page-103-0) 0..1 [\[ECUC\\_Dlt\\_00897\]](#page-103-2) [DltGeneralTimeStampSupport](#page-103-3) 1 [\[ECUC\\_Dlt\\_00850\]](#page-103-4) [DltGeneralTrafficShapingSupport](#page-103-1) 1 [\[ECUC\\_Dlt\\_00849\]](#page-103-5) [DltGeneralVersionInfoApi](#page-104-0) 0..1 [\[ECUC\\_Dlt\\_00844\]](#page-104-1) [DltMaxNumberOfChannels](#page-104-2) 1 [\[ECUC\\_Dlt\\_00918\]](#page-104-3) [DltProtocolVersion](#page-105-0) 0..1 [\[ECUC\\_Dlt\\_00917\]](#page-105-2) [DltGeneralGptChannelRef](#page-105-1) 0..1 [\[ECUC\\_Dlt\\_00905\]](#page-105-3) [DltGeneralNvRamRef](#page-106-1) 0..1 [\[ECUC\\_Dlt\\_00845\]](#page-106-2) [DltGeneralStbMTimeBaseRef](#page-106-0) 0..1 [\[ECUC\\_Dlt\\_00914\]](#page-106-3)

**Description** This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource consumption.

101 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

+container

+container

DltConfigSet: EcucParamConfContainerDef

Dlt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-100-0"></span>**10.1.2 DltGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** DltGeneral **Parent Container** [Dlt](#page-99-3)

<span id="page-101-2"></span>**[ECUC\_Dlt\_00840] Definition of EcucBooleanParamDef DltGeneralDevErrorDe-**

**Description** If the Default Error Tracer (Det) shall be used, this parameter shall be set to TRUE. Otherwise, it shall be set to FALSE.

**Link time** –

**Post-build time** –

<span id="page-101-4"></span>**[ECUC\_Dlt\_00847] Definition of EcucBooleanParamDef DltGeneralInjectionSup-**

<span id="page-101-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-101-5"></span>**[ECUC\_Dlt\_00915] Definition of EcucBooleanParamDef DltGeneralNvRAMSup-**

<span id="page-101-1"></span>**Pre-compile time** X All Variants

**tect** d

c

c

**port** d

**port** d

**Parameter Name** DltGeneralDevErrorDetect

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralInjectionSupport

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralNvRAMSupport

**Type** EcucBooleanParamDef

**Description** Enables or disables the Dlt NvRAM Support feature.

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-101-0"></span>5

102 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** Enables or disables the Dlt Injection feature.

**Parent Container** [DltGeneral](#page-100-1)

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-102-0"></span>4

<span id="page-102-2"></span>**[ECUC\_Dlt\_00846] Definition of EcucBooleanParamDef DltGeneralRegisterCon-**

**Description** If this parameter is set to TRUE, a Dlt Control Message is sent every time a SWC

**Link time** –

**Post-build time** –

**Description** Enables or disables the Rx Data Path to control the Dlt module.

Support = TRUE

<span id="page-102-3"></span>**[ECUC\_Dlt\_00848] Definition of EcucBooleanParamDef DltGeneralRxDataPath**

<span id="page-102-1"></span>**Pre-compile time** X All Variants

dependency: At least one RxPdu needs to be configured if DltGeneralRxDataPath

**Link time** –

**Post-build time** –

103 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X All Variants

registeres and/or de-registers at/from the Dlt Module. Else, this notification is not sent.

**Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralRxDataPathSupport

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DltGeneralRegisterContextNotification

c

c

c

**Support** d

**textNotification** d

<span id="page-103-2"></span>**[ECUC\_Dlt\_00897] Definition of EcucFloatParamDef DltGeneralStartUpDelay**

**Description** Configurable delay in s of starting the transmission of Log and Trace messages after

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-103-0"></span>the Dlt module has been initialized.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-103-4"></span>**[ECUC\_Dlt\_00850] Definition of EcucBooleanParamDef DltGeneralTimeStamp**

**Description** If a Time Stamp shall be added to the Dlt messages, this configuration parameter shall be set to TRUE. Otherwise, it shall be set to FALSE.

**Link time** –

**Post-build time** –

<span id="page-103-5"></span>**[ECUC\_Dlt\_00849] Definition of EcucBooleanParamDef DltGeneralTrafficShap-**

**Description** Enables or disables the TrafficShaping feature to limit the maximum bandwidth for Dlt

<span id="page-103-1"></span>5

104 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

messages. If enabled, the maximum bandwidth can be configured per LogChannel.

<span id="page-103-3"></span>**Pre-compile time** X All Variants

**Parameter Name** DltGeneralStartUpDelayTimer

**Parent Container** [DltGeneral](#page-100-1)

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Multiplicity** 1

**Value Configuration Class**

**ingSupport** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Parameter Name** DltGeneralTimeStampSupport

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralTrafficShapingSupport

**Type** EcucFloatParamDef **Range** [0.001 .. 10]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Support** d

**Timer** d

4

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling Version Info API support.

<span id="page-104-1"></span>**[ECUC\_Dlt\_00844] Definition of EcucBooleanParamDef DltGeneralVersionInfo**

<span id="page-104-0"></span>• True: version information API activated • False: version information API deactivated

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-104-3"></span>**[ECUC\_Dlt\_00918] Definition of EcucIntegerParamDef DltMaxNumberOfChan-**

**Description** Maximum number of log channels. This value is used to determine the size of arrays of

5

105 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-104-2"></span>log channel names in the DLT API.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Range** 1 .. 65535

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Parameter Name** DltMaxNumberOfChannels

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**nels** d

**Api** d

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralVersionInfoApi

**Type** EcucBooleanParamDef

4

**Link time** –

**Post-build time** –

<span id="page-105-2"></span>**[ECUC\_Dlt\_00917] Definition of EcucIntegerParamDef DltProtocolVersion** d

**Description** Selects the DLT protocol version to be used by Dlt module. Currently the versions 1

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-105-3"></span>**[ECUC\_Dlt\_00905] Definition of EcucReferenceDef DltGeneralGptChannelRef** d

**Description** If TimeStampSupport is used the Dlt module shall fetch the time from the Gpt module

resolution timestamp output in the Dlt message.

**Pre-compile time** X All Variants

PRS Dlt Protocol Specification.

**Link time** –

**Post-build time** –

5

106 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Type** Symbolic name reference to GptChannelConfiguration

<span id="page-105-1"></span>by calling Gpt\_GetTimeElapsed with the here referenced GptChannel. The tick duration can be deduced from the GptChannelTickFrequency parameter of the Gpt ChannelConfiguration container. This is necessary to calculate the microsecond

A GPT timer shall be used which starts with value 0 at ECU start-up according to the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-105-0"></span>and 2 are supported.

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Parameter Name** DltProtocolVersion **Parent Container** [DltGeneral](#page-100-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** DltGeneralGptChannelRef

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

<span id="page-106-2"></span>**[ECUC\_Dlt\_00845] Definition of EcucReferenceDef DltGeneralNvRamRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-106-3"></span>**[ECUC\_Dlt\_00914] Definition of EcucReferenceDef DltGeneralStbMTimeBaseRef**

**Description** If TimeStampSupport is used the Dlt module shall fetch the time from the StbM module

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

107 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-106-0"></span>by calling StbM\_GetCurrentTime with the here referenced StbMSynchronizedTime

**Description** If the Dlt module shall be able to store modified parameters during runtime persistently, this reference shall be set and shall point to the NvmBlock.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-106-1"></span>BaseRef is not configured.

**Type** Symbolic name reference to NvMBlockDescriptor

**Value Configuration Class**

c

c

d

**Scope / Dependency** scope: local

**Parameter Name** DltGeneralNvRamRef

**Parent Container** [DltGeneral](#page-100-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-100-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** DltGeneralStbMTimeBaseRef

Base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

dependency: DltGeneralTimeStampSupport is set to TRUE and DltGeneralStbMTime

dependency: DltGeneralTimeStampSupport is set to TRUE and DltGeneralGptChannel

4

108 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Ref is not configured

**Scope / Dependency** scope: local

c

DltGeneralInjectionSupport: EcucBooleanParamDef defaultValue = false

DltGeneralTrafficShapingSupport: EcucBooleanParamDef defaultValue = true

> DltGeneralVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +destination

+destination

+parameter

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

GptChannelId: EcucIntegerParamDef

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

min = 0 max = 65535 symbolicNameValue = true

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

min = 2 max = 65535

+parameter

DltGeneralDevErrorDetect: EcucBooleanParamDef

DltGeneralRegisterContextNotification: EcucBooleanParamDef defaultValue = false

DltGeneralRxDataPathSupport: EcucBooleanParamDef defaultValue = false

DltGeneralTimeStampSupport: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

DltGeneralStartUpDelayTimer: EcucFloatParamDef min = 0.001 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

DltGeneralNvRamRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DltGeneralNvRAMSupport: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

DltGeneralGptChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DltGeneralStbMTimeBaseRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> DltMaxNumberOfChannels: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 1

upperMultiplicity = 1 +parameter

**Figure 10.2: DltGeneral**

109 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

DltProtocolVersion: EcucIntegerParamDef min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+parameter

+reference

+reference

DltGeneral: EcucParamConfContainerDef

**[ECUC\_Dlt\_00856] Definition of EcucParamConfContainerDef DltSwc** d

<span id="page-109-2"></span>with SWCs.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DltSwcSessionId](#page-109-1) 1 [\[ECUC\\_Dlt\\_00852\]](#page-109-3)

[MaxSwcLogMessageLength](#page-110-2) 1 [\[ECUC\\_Dlt\\_00909\]](#page-110-3) [MaxSwcTraceMessageLength](#page-111-1) 1 [\[ECUC\\_Dlt\\_00910\]](#page-111-2)

[DltSwcContext](#page-112-2) 0..\* This container contains the configuration of ApplicationId /

<span id="page-109-3"></span>**[ECUC\_Dlt\_00852] Definition of EcucIntegerParamDef DltSwcSessionId** d

**Post-build time** –

110 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** An ECU wide unique ID to identify the port a SWC (instance) uses.

**Description** Contains necessary configuration parameters of the AUTOSAR Dlt module to interact

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

1 [\[ECUC\\_Dlt\\_00853\]](#page-110-1)

<span id="page-109-1"></span>ContextId pairs which are supported by this SWC.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-109-0"></span>**10.1.3 DltSwc**

**Container Name** DltSwc **Parent Container** [Dlt](#page-99-3)

**Post-Build Variant Multiplicity** true

[DltSwcSupportLogLevelAndTraceStatusChange](#page-110-0)

**Parameter Name** DltSwcSessionId

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [DltSwc](#page-109-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Notification](#page-110-0)

c

c

<span id="page-110-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-110-1"></span>**[ECUC\_Dlt\_00853] Definition of EcucBooleanParamDef DltSwcSupportLogLevel**

**Description** Flag indicating, whether Dlt has to provide a R-Port for the notification of the SWC about LogLevel or TraceStatus changes.

**Post-build time** –

<span id="page-110-3"></span>**[ECUC\_Dlt\_00909] Definition of EcucIntegerParamDef MaxSwcLogMessage**

**Description** Defines the maximum allowed length (uint16) for LogMessages. The upper limit for the

**Post-build time** –

111 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-110-2"></span>range of this parameter is currently defined by the range of the data type. The actual upper limit for the range of this parameter is identical to the maximum length of all configured Dlt log or trace messages, which is known when all log or trace messages

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** DltSwcSupportLogLevelAndTraceStatusChangeNotification

**AndTraceStatusChangeNotification** d

**Type** EcucBooleanParamDef

**Parameter Name** MaxSwcLogMessageLength

**Type** EcucIntegerParamDef

are configured.

**Parent Container** [DltSwc](#page-109-2)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Length** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltSwc](#page-109-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 8 .. 65535

**Scope / Dependency** scope: local

VARIANT-POST-BUILD

DltSwcApplicationId: EcucIntegerParamDef min = 0 max = 4294967295 DltSwcContextId: EcucIntegerParamDef min = 0 max = 4294967295

DltSwcSupportLogLevelAndTraceStatusChangeNotification: EcucBooleanParamDef

+parameter

+parameter

defaultValue = false

<span id="page-111-2"></span>**[ECUC\_Dlt\_00910] Definition of EcucIntegerParamDef MaxSwcTraceMessage**

**Description** Defines the maximum allowed length (uint16) for TraceMessages. The upper limit for

**Post-build time** –

DltSwcSessionId: EcucIntegerParamDef

+parameter

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MaxSwcLogMessageLength: EcucIntegerParamDef

MaxSwcTraceMessageLength: EcucIntegerParamDef

min = 8 max = 65535

+subContainer

+parameter

+parameter

+parameter

min = 8 max = 65535

**Figure 10.3: DltSwc**

**[ECUC\_Dlt\_00854] Definition of EcucParamConfContainerDef DltSwcContext** d

112 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

messages are configured.

<span id="page-111-1"></span>the range of this parameter is currently defined by the range of the data type. The actual upper limit for the range of this parameter is identical to the maximum length of all configured Dlt log or trace messages, which is known when all log or trace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Length** d

**Parameter Name** MaxSwcTraceMessageLength

**Type** EcucIntegerParamDef

**Parent Container** [DltSwc](#page-109-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

**Range** 8 .. 65535

**Scope / Dependency** scope: local

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-111-0"></span>**10.1.4 DltSwcContext**

**Container Name** DltSwcContext **Parent Container** [DltSwc](#page-109-2)

**Parameter Name** DltSwcApplicationId **Parent Container** [DltSwcContext](#page-112-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** DltSwcContextId **Parent Container** [DltSwcContext](#page-112-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Description** Abbreviation for the ContextId (4 characters)

**Value Configuration Class**

**Description** Abbreviation for the SWC (4 characters)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** This container contains the configuration of ApplicationId / ContextId pairs which are

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-112-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-112-2"></span>supported by this SWC.

**Parameter Name Multiplicity ECUC ID**

[DltSwcApplicationId](#page-112-0) 1 [\[ECUC\\_Dlt\\_00858\]](#page-112-3) [DltSwcContextId](#page-112-1) 1 [\[ECUC\\_Dlt\\_00859\]](#page-112-4)

<span id="page-112-3"></span>**[ECUC\_Dlt\_00858] Definition of EcucIntegerParamDef DltSwcApplicationId** d

<span id="page-112-4"></span>**[ECUC\_Dlt\_00859] Definition of EcucIntegerParamDef DltSwcContextId** d

<span id="page-112-1"></span>5

113 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

4

**[ECUC\_Dlt\_00842] Definition of EcucParamConfContainerDef DltConfigSet** d

**Description** This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource consumption.

**Value Configuration Class**

<span id="page-113-0"></span>**10.1.5 DltConfigSet**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

c

**Scope / Dependency** scope: local

**Container Name** DltConfigSet

**Container Name Multiplicity Scope / Dependency**

[DltLogLevelSetting](#page-120-1) 1 Contains settings for thresholds.

[DltTraceStatusSetting](#page-124-2) 1 Contains settings for trace status

[DltLogOutput](#page-126-2) 1 Contains settings for log/trace message output

[DltProtocol](#page-114-1) 1 Configuration parameters for handling the specific protocol

[DltRxPdu](#page-135-1) 0..\* Contains the Pdu IDs to be used for Dlt control messages

variants.

reception.

114 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Parent Container** [Dlt](#page-99-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-113-1"></span>**Post-build time** X VARIANT-POST-BUILD

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DltRxPduId: EcucIntegerParamDef

DltRxPduRef: EcucReferenceDef

+destination

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

DltRxPduUsesTp: EcucBooleanParamDef

+parameter

+parameter

+reference

DltProtocol: EcucParamConfContainerDef

DltLogLevelSetting: EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

DltTraceStatusSetting: EcucParamConfContainerDef

DltLogOutput: EcucParamConfContainerDef

DltRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-114-1"></span>**Figure 10.4: DltConfigSet**

**[ECUC\_Dlt\_00832] Definition of EcucParamConfContainerDef DltProtocol** d

**Description** Configuration parameters for handling the specific protocol variants.

[DltHeaderUseEcuId](#page-115-0) 1 [\[ECUC\\_Dlt\\_00811\]](#page-115-2) [DltHeaderUseSessionID](#page-115-1) 1 [\[ECUC\\_Dlt\\_00813\]](#page-115-3) [DltHeaderUseTimestamp](#page-116-0) 1 [\[ECUC\\_Dlt\\_00814\]](#page-116-3) [DltUseExtHeaderInNonVerbMode](#page-116-2) 1 [\[ECUC\\_Dlt\\_00812\]](#page-116-4) [DltUseVerboseMode](#page-116-1) 1 [\[ECUC\\_Dlt\\_00911\]](#page-116-5)

[DltEcuId](#page-117-1) 1 This is a choice container to choose between a EcuId value or a

115 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

callout to get the EcuId.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

DltConfigSet: EcucParamConfContainerDef

<span id="page-114-0"></span>**10.1.6 DltProtocol**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** DltProtocol **Parent Container** [DltConfigSet](#page-113-1)

<span id="page-115-2"></span>**[ECUC\_Dlt\_00811] Definition of EcucBooleanParamDef DltHeaderUseEcuId** d

**Description** Corresponds to field WEID (With ECU ID). If set ECU ID shall be placed in the header,

<span id="page-115-3"></span>**[ECUC\_Dlt\_00813] Definition of EcucBooleanParamDef DltHeaderUseSessionID**

**Description** Corresponds to field WSID (with Session ID). If set the Session ID shall be placed in the

116 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-115-0"></span>else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneralNv RAMSupport is not set, Link-Time or Post-Build configuration shall be used.

<span id="page-115-1"></span>header, else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneral NvRAMSupport is not set, Link-Time or Post-Build configuration shall be used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** DltHeaderUseEcuId

**Type** EcucBooleanParamDef

**Parameter Name** DltHeaderUseSessionID

**Type** EcucBooleanParamDef

**Parent Container** [DltProtocol](#page-114-1)

**Scope / Dependency** scope: ECU

**Parent Container** [DltProtocol](#page-114-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

d

c

<span id="page-116-3"></span>**[ECUC\_Dlt\_00814] Definition of EcucBooleanParamDef DltHeaderUseTimestamp**

**Description** Corresponds to field WTMS (With Timestamp). If set the timestamp shall be placed in

<span id="page-116-4"></span>**[ECUC\_Dlt\_00812] Definition of EcucBooleanParamDef DltUseExtHeaderInNon**

**Description** Non Verbose messages (opposed to verbose messages) do not need an extended

<span id="page-116-5"></span>**[ECUC\_Dlt\_00911] Definition of EcucBooleanParamDef DltUseVerboseMode** d

**Description** If this flag is set to TRUE, the payload shall be transmitted in verbose mode, else the payload shall be transmitted in none-verbose mode.

<span id="page-116-1"></span>5

117 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-116-0"></span>the header, else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneral NvRAMSupport is not set, Link-Time or Post-Build configuration shall be used.

<span id="page-116-2"></span>header. If this flag is set to true the extended header shall also be used for non verbose messages. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneralNv RAMSupport is not set, Link-Time or Post-Build configuration shall be used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Can only be true if DltGeneralTimeStampSupport is true.

**Parameter Name** DltHeaderUseTimestamp

**Type** EcucBooleanParamDef

**Parameter Name** DltUseExtHeaderInNonVerbMode

**Type** EcucBooleanParamDef

**Parent Container** [DltProtocol](#page-114-1)

**Scope / Dependency** scope: ECU

**Parent Container** [DltProtocol](#page-114-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** DltUseVerboseMode

**Parent Container** [DltProtocol](#page-114-1)

**Multiplicity** 1

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

d

c

c

**VerbMode** d

DltEcuIdValue: EcucStringParamDef

+parameter

DltEcuIdValueChoice: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 DltEcuIdCalloutChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

DltEcuIdCallout: EcucFunctionNameDef

+parameter

4

DltHeaderUseEcuId: EcucBooleanParamDef

DltHeaderUseSessionID: EcucBooleanParamDef

DltUseExtHeaderInNonVerbMode: EcucBooleanParamDef

> DltHeaderUseTimestamp: EcucBooleanParamDef

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

DltEcuId: EcucChoiceContainerDef

**Figure 10.5: DltProtocol**

**Description** This is a choice container to choose between a EcuId value or a callout to get the Ecu

118 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**[ECUC\_Dlt\_00860] Definition of EcucChoiceContainerDef DltEcuId** d

<span id="page-117-1"></span>Id.

DltUseVerboseMode: EcucBooleanParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

DltProtocol: EcucParamConfContainerDef

**Value Configuration Class**

<span id="page-117-0"></span>**10.1.7 DltEcuId**

**Choice Container Name** DltEcuId **Parent Container** [DltProtocol](#page-114-1)

c

**No Included Parameters**

<span id="page-118-0"></span>**10.1.8 DltEcuIdCalloutChoice**

**Parent Container** [DltEcuId](#page-117-1)

**Parameter Name** DltEcuIdCallout **Parent Container** [DltEcuIdCalloutChoice](#page-118-1)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-118-1"></span>**Container Name** DltEcuIdCalloutChoice

**Description** EcuId via user defined callout.

**Parameter Name Multiplicity ECUC ID**

<span id="page-118-2"></span>function.

[DltEcuIdCallout](#page-118-2) 1 [\[ECUC\\_Dlt\\_00862\]](#page-118-3)

<span id="page-118-3"></span>**[ECUC\_Dlt\_00862] Definition of EcucFunctionNameDef DltEcuIdCallout** d

**Link time** –

**Post-build time** –

119 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** If this choice is used the EcuId shall be fetched by calling the here configured callout

**Pre-compile time** X All Variants

**Container Name Multiplicity Scope / Dependency** [DltEcuIdCalloutChoice](#page-118-1) 0..1 EcuId via user defined callout. [DltEcuIdValueChoice](#page-119-3) 0..1 EcuId value configuration

**[ECUC\_Dlt\_00902] Definition of EcucParamConfContainerDef DltEcuIdCallout**

**Container Choices**

c

**Choice** d

**[ECUC\_Dlt\_00901] Definition of EcucParamConfContainerDef DltEcuIdValue**

<span id="page-119-0"></span>**10.1.9 DltEcuIdValueChoice**

**Parent Container** [DltEcuId](#page-117-1)

**Parameter Name** DltEcuIdValue **Parent Container** [DltEcuIdValueChoice](#page-119-3)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

<span id="page-119-1"></span>**10.1.10 DltLogLevelSetting**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**ting** d

<span id="page-119-3"></span>**Container Name** DltEcuIdValueChoice

**Description** EcuId value configuration

**Parameter Name Multiplicity ECUC ID**

[DltEcuIdValue](#page-119-2) 1 [\[ECUC\\_Dlt\\_00861\]](#page-119-4)

<span id="page-119-4"></span>**[ECUC\_Dlt\_00861] Definition of EcucStringParamDef DltEcuIdValue** d

**Description** If this choice is used the EcuId shall be taken from the configured string. This is the

**Pre-compile time** X All Variants

representation type this as character.

**Link time** –

**Post-build time** –

**[ECUC\_Dlt\_00863] Definition of EcucParamConfContainerDef DltLogLevelSet-**

120 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-119-2"></span>name of the ECU for use within the Dlt protocol. If you want to use a number

**Choice** d

<span id="page-120-1"></span>ContextId pairs and their assigned LogLevel threshold.

**Container Name** DltLogLevelSetting **Parent Container** [DltConfigSet](#page-113-1)

**Parameter Name** DltDefaultLogLevel **Parent Container** [DltLogLevelSetting](#page-120-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**Range**

c

**Description** Contains settings for thresholds.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DltDefaultLogLevel](#page-120-0) 1 [\[ECUC\\_Dlt\\_00864\]](#page-120-2)

[DltLogLevelThreshold](#page-121-1) 0..\* This container contains a preconfiguration of ApplicationId /

<span id="page-120-2"></span>**[ECUC\_Dlt\_00864] Definition of EcucEnumerationParamDef DltDefaultLogLevel**

**Description** This is the effective log level used in case no filter matches the given AppicationId and

DLT\_LOG\_DEBUG – DLT\_LOG\_ERROR – DLT\_LOG\_FATAL – DLT\_LOG\_INFO – DLT\_LOG\_OFF – DLT\_LOG\_VERBOSE –

DLT\_LOG\_WARN –

121 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-120-0"></span>ContextId. This can be seen as a fall-through filter definition with wildcard for AppicationId and ContextId, which will be used, when no other filter matches.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+literal

+literal

+literal

+literal

+literal

DLT\_LOG\_OFF: EcucEnumerationLiteralDef

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef

+literal +literal

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef

+literal +literal

DltLogLevelThresholdSwcContextRef: EcucReferenceDef

DltLogLevelSetting:

EcucParamConfContainerDef DltDefaultLogLevel:

+parameter

+subContainer

<span id="page-121-0"></span>**10.1.11 DltLogLevelThreshold**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Container Name** DltLogLevelThreshold **Parent Container** [DltLogLevelSetting](#page-120-1)

**Threshold** d

EcucEnumerationParamDef

DltLogLevelThreshold: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

**Figure 10.6: DltLogLevelSetting**

**[ECUC\_Dlt\_00865] Definition of EcucParamConfContainerDef DltLogLevel**

**Description** This container contains a preconfiguration of ApplicationId / ContextId pairs and their

122 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-121-1"></span>assigned LogLevel threshold.

**Parameter Name Multiplicity ECUC ID**

[DltThreshold](#page-122-0) 1 [\[ECUC\\_Dlt\\_00866\]](#page-122-1) [DltLogLevelThresholdSwcContextRef](#page-122-2) 1 [\[ECUC\\_Dlt\\_00894\]](#page-122-3)

AUTOSAR CP R24-11

DltThreshold: EcucEnumerationParamDef

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+destination

<span id="page-122-1"></span>**[ECUC\_Dlt\_00866] Definition of EcucEnumerationParamDef DltThreshold** d

<span id="page-122-0"></span>DLT\_LOG\_DEBUG – DLT\_LOG\_ERROR – DLT\_LOG\_FATAL – DLT\_LOG\_INFO – DLT\_LOG\_OFF – DLT\_LOG\_VERBOSE –

DLT\_LOG\_WARN –

<span id="page-122-3"></span>**[ECUC\_Dlt\_00894] Definition of EcucReferenceDef DltLogLevelThresholdSwc**

**Description** Reference to an ApplicationId/ContextId pair to which a LogLevel threshold is assigned.

123 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-122-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**No Included Containers**

**Parameter Name** DltThreshold

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** DltLogLevelThresholdSwcContextRef

**Parent Container** [DltLogLevelThreshold](#page-121-1)

**Type** Reference to [DltSwcContext](#page-112-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Value Configuration Class**

**ContextRef** d

**Parent Container** [DltLogLevelThreshold](#page-121-1) **Description** LogLevel Threshold

**Type** EcucEnumerationParamDef

c

**Range**

c

c

<span id="page-123-0"></span>**10.1.12 DltLogChannelAssignment**

**Parent Container** [DltLogOutput](#page-126-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**SwcContextRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

c

c

**Container Name** DltLogChannelAssignment

**signment** d

**[ECUC\_Dlt\_00887] Definition of EcucParamConfContainerDef DltLogChannelAs-**

**Description** This container contains a preconfiguration of ApplicationId / ContextId pairs and their

<span id="page-123-2"></span>**[ECUC\_Dlt\_00896] Definition of EcucReferenceDef DltLogChannelAssignment**

**Description** Reference to an ApplicationId/ContextId pair that is assigned to a DltLogChannel.

<span id="page-123-4"></span>**[ECUC\_Dlt\_00888] Definition of EcucReferenceDef DltLogChannelRef** d

**Description** Reference to a DltLogChannel that is assigned to an ApplicationId / ContextId pair. 5

124 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-123-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-123-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-123-5"></span>assigned log channel.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DltLogChannelAssignmentSwcContextRef

**Parent Container** [DltLogChannelAssignment](#page-123-5)

**Type** Reference to [DltSwcContext](#page-112-2)

**Parameter Name** DltLogChannelRef

**Parent Container** [DltLogChannelAssignment](#page-123-5)

[DltLogChannelAssignmentSwcContextRef](#page-123-1) 1 [\[ECUC\\_Dlt\\_00896\]](#page-123-2) [DltLogChannelRef](#page-123-3) 1 [\[ECUC\\_Dlt\\_00888\]](#page-123-4)

4

**[ECUC\_Dlt\_00869] Definition of EcucParamConfContainerDef DltTraceStatusSet-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-124-0"></span>**10.1.13 DltTraceStatusSetting**

**Container Name** DltTraceStatusSetting

**Parameter Name** DltDefaultTraceStatus **Parent Container** [DltTraceStatusSetting](#page-124-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Description** Contains settings for trace status

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DltDefaultTraceStatus](#page-124-1) 1 [\[ECUC\\_Dlt\\_00870\]](#page-124-3)

[DltTraceStatusAssignment](#page-125-1) 0..\* This container contains a preconfiguration of ApplicationId /

<span id="page-124-3"></span>**[ECUC\_Dlt\_00870] Definition of EcucBooleanParamDef DltDefaultTraceStatus** d

**Description** This is the effective trace status used in case no filter matches the given ApplicationId

5

125 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-124-2"></span>ContextId pairs and their assigned trace status.

<span id="page-124-1"></span>and ContextId. This can be seen as a fall-through filter definition with wildcard for ApplicationId and ContextId, which will be used, when no other filter matches.

**Parent Container** [DltConfigSet](#page-113-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Value Configuration Class**

**Scope / Dependency**

c

**ting** d

**Type** Reference to [DltLogChannel](#page-128-2)

DltTraceStatus: EcucBooleanParamDef

DltTraceStatusAssignmentSwcContextRef: EcucReferenceDef

DltSwcContext: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

4

DltDefaultTraceStatus: EcucBooleanParamDef

+parameter

+subContainer

DltTraceStatusAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.7: DltTraceStatusSetting**

**[ECUC\_Dlt\_00871] Definition of EcucParamConfContainerDef DltTraceStatusAs-**

**Description** This container contains a preconfiguration of ApplicationId / ContextId pairs and their

126 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-125-1"></span>assigned trace status.

**Parameter Name Multiplicity ECUC ID**

[DltTraceStatus](#page-126-1) 1 [\[ECUC\\_Dlt\\_00874\]](#page-126-3) [DltTraceStatusAssignmentSwcContextRef](#page-126-4) 1 [\[ECUC\\_Dlt\\_00895\]](#page-126-5)

**Scope / Dependency** scope: ECU

DltTraceStatusSetting: EcucParamConfContainerDef

<span id="page-125-0"></span>**10.1.14 DltTraceStatusAssignment**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** DltTraceStatusAssignment **Parent Container** [DltTraceStatusSetting](#page-124-2)

**signment** d

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

+parameter

+reference

<span id="page-126-3"></span>**[ECUC\_Dlt\_00874] Definition of EcucBooleanParamDef DltTraceStatus** d

<span id="page-126-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-126-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-126-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-126-5"></span>**[ECUC\_Dlt\_00895] Definition of EcucReferenceDef DltTraceStatusAssignment**

**Description** Reference to an ApplicationId/ContextId pair to which a DltTraceStatus is assigned.

**[ECUC\_Dlt\_00875] Definition of EcucParamConfContainerDef DltLogOutput** d

127 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** Trace status for the given ApplicationId/ContextId tuple.

**Parameter Name** DltTraceStatusAssignmentSwcContextRef

**Parent Container** [DltTraceStatusAssignment](#page-125-1)

**Type** Reference to [DltSwcContext](#page-112-2)

**Parameter Name** DltTraceStatus

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SwcContextRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-126-0"></span>**10.1.15 DltLogOutput**

**Configuration Parameters**

**Included Parameters**

**Container Name** DltLogOutput **Parent Container** [DltConfigSet](#page-113-1)

**Description** Contains settings for log/trace message output

**Parameter Name Multiplicity ECUC ID**

[DltDefaultLogChannelRef](#page-127-0) 1 [\[ECUC\\_Dlt\\_00889\]](#page-127-1)

**Scope / Dependency**

c

c

**Parent Container** [DltTraceStatusAssignment](#page-125-1)

**Type** EcucBooleanParamDef

DltLogChannel: EcucParamConfContainerDef

DltLogChannelAssignmentSwcContextRef: EcucReferenceDef

> DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

DltDefaultLogChannelRef: EcucReferenceDef

+destination

lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+reference

+reference

DltLogChannelRef: EcucReferenceDef

<span id="page-127-0"></span>ContextId pairs and their assigned log channel.

**Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DltDefaultLogChannelRef

**Type** Reference to [DltLogChannel](#page-128-2)

**Parent Container** [DltLogOutput](#page-126-2)

**Multiplicity** 1

**Post-Build Variant Value** true

DltLogOutput: EcucParamConfContainerDef

**Value Configuration Class**

**Scope / Dependency**

[DltLogChannel](#page-128-2) 1..\* Contains settings for log/trace message output

other match has been found.

[DltLogChannelAssignment](#page-123-5) 0..\* This container contains a preconfiguration of ApplicationId /

<span id="page-127-1"></span>**[ECUC\_Dlt\_00889] Definition of EcucReferenceDef DltDefaultLogChannelRef** d

**Description** Reference to the default log channel, which has to be used for a log/trace output, if no

DltLogChannelAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.8: DltLogOutput**

128 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

+subContainer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+subContainer

**[ECUC\_Dlt\_00876] Definition of EcucParamConfContainerDef DltLogChannel** d

<span id="page-128-0"></span>**10.1.16 DltLogChannel**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**flowTimer** d

c

c

<span id="page-128-2"></span>**Container Name** DltLogChannel **Parent Container** [DltLogOutput](#page-126-2)

**Description** Contains settings for log/trace message output

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DltLogChannelBufferOverflowTimer

overflow occurred.

**Parent Container** [DltLogChannel](#page-128-2)

**Type** EcucFloatParamDef

**Range** [0.001 .. 1]

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name Multiplicity ECUC ID**

[DltLogChannelBufferOverflowTimer](#page-128-1) 1 [\[ECUC\\_Dlt\\_00886\]](#page-128-3) [DltLogChannelBufferSize](#page-129-1) 1 [\[ECUC\\_Dlt\\_00881\]](#page-129-2) [DltLogChannelId](#page-129-3) 1 [\[ECUC\\_Dlt\\_00877\]](#page-129-4) [DltLogChannelMaxMessageLength](#page-129-0) 1 [\[ECUC\\_Dlt\\_00882\]](#page-129-5) [DltLogChannelMaxNumOfRetries](#page-130-0) 1 [\[ECUC\\_Dlt\\_00884\]](#page-130-1) [DltLogChannelSegmentationSupported](#page-130-2) 1 [\[ECUC\\_Dlt\\_00916\]](#page-130-3) [DltLogChannelThreshold](#page-131-0) 1 [\[ECUC\\_Dlt\\_00878\]](#page-131-2) [DltLogChannelTrafficShapingBandwidth](#page-131-1) 0..1 [\[ECUC\\_Dlt\\_00883\]](#page-131-3) [DltLogChannelTransmitCycle](#page-132-1) 1 [\[ECUC\\_Dlt\\_00885\]](#page-132-2) [DltLogTraceStatusFlag](#page-132-0) 1 [\[ECUC\\_Dlt\\_00879\]](#page-132-3)

[DltTxPdu](#page-134-2) 1 Contains the configuration parameters of the AUTOSAR Dlt

<span id="page-128-3"></span>**[ECUC\_Dlt\_00886] Definition of EcucFloatParamDef DltLogChannelBufferOver-**

**Description** Specifies the cycle time in seconds for resetting the buffer overflow flag in case a buffer

129 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-128-1"></span>module's Tx Pdus.

<span id="page-129-2"></span>**[ECUC\_Dlt\_00881] Definition of EcucIntegerParamDef DltLogChannelBufferSize**

<span id="page-129-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-129-3"></span>**Post-build time** –

<span id="page-129-4"></span>**[ECUC\_Dlt\_00877] Definition of EcucStringParamDef DltLogChannelId** d

**Description** This is the 4 ASCII character long name of the log channel as used in the Dlt control messages as parameter name Dlt\_interface

<span id="page-129-5"></span>**[ECUC\_Dlt\_00882] Definition of EcucIntegerParamDef DltLogChannelMaxMes-**

<span id="page-129-0"></span>5

130 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Buffer size in bytes for the LogChannel specific message buffer.

**Parameter Name** DltLogChannelBufferSize

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [DltLogChannel](#page-128-2)

**Scope / Dependency** scope: ECU

**Parameter Name** DltLogChannelId **Parent Container** [DltLogChannel](#page-128-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [DltLogChannel](#page-128-2)

**Range** 8 .. 65535

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** –

**Parameter Name** DltLogChannelMaxMessageLength

**Description** The maximum length of a Dlt log or trace message.

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**sageLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

d

c

c

<span id="page-130-0"></span>VARIANT-POST-BUILD

4

<span id="page-130-1"></span>**[ECUC\_Dlt\_00884] Definition of EcucIntegerParamDef DltLogChannelMaxNumOf**

<span id="page-130-3"></span>**[ECUC\_Dlt\_00916] Definition of EcucBooleanParamDef DltLogChannelSegmen-**

131 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** Segmentation will be used if a DLT message is larger than Pdu length.

**Post-build time** –

**Description** The maximum amount of retries for sending a Dlt log or trace message.

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-130-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [DltLogChannel](#page-128-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**tationSupported** d

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [DltLogChannel](#page-128-2)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** DltLogChannelMaxNumOfRetries

**Parameter Name** DltLogChannelSegmentationSupported

**Value Configuration Class**

c

c

c

**Retries** d

<span id="page-131-2"></span>**[ECUC\_Dlt\_00878] Definition of EcucEnumerationParamDef DltLogChannel**

<span id="page-131-0"></span>DLT\_LOG\_DEBUG – DLT\_LOG\_ERROR – DLT\_LOG\_FATAL – DLT\_LOG\_INFO – DLT\_LOG\_OFF – DLT\_LOG\_VERBOSE –

DLT\_LOG\_WARN –

<span id="page-131-3"></span>**[ECUC\_Dlt\_00883] Definition of EcucIntegerParamDef DltLogChannelTraffic**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-131-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE,

**Link time** X VARIANT-LINK-TIME

dependency: DltGeneralTrafficShapingSupport enabled

132 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Threshold** d

**Range**

c

c

**Parameter Name** DltLogChannelThreshold

**Type** EcucEnumerationParamDef

**Parent Container** [DltLogChannel](#page-128-2) **Description** LogLevel Threshold

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [DltLogChannel](#page-128-2)

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** DltLogChannelTrafficShapingBandwidth

**Description** Set the maximum possible bandwith in bit/s.

**Value Configuration Class**

**ShapingBandwidth** d

<span id="page-132-2"></span>**[ECUC\_Dlt\_00885] Definition of EcucFloatParamDef DltLogChannelTransmitCy-**

**Description** Specifies the cycle time in seconds of the transmit functionality of this log channel.

<span id="page-132-3"></span>**[ECUC\_Dlt\_00879] Definition of EcucBooleanParamDef DltLogTraceStatusFlag** d

133 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** Parameter to turn on/off tracing on this LogChannel completely.

<span id="page-132-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-132-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** DltLogChannelTransmitCycle

**Parent Container** [DltLogChannel](#page-128-2)

**Range** [0.001 .. 1]

**Scope / Dependency** scope: ECU

**Parameter Name** DltLogTraceStatusFlag **Parent Container** [DltLogChannel](#page-128-2)

**Type** EcucBooleanParamDef

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Value Configuration Class**

**cle** d

c

c

+literal

+literal

+literal

+literal

+literal

+literal

+literal

DltLogChannelBufferOverflowTimer: EcucFloatParamDef

DltLogChannelSegmentationSupported: EcucBooleanParamDef

min = 0.001 max = 1

DltLogChannelThreshold: EcucEnumerationParamDef

DltTxPduRef: EcucReferenceDef

+reference

+parameter

+parameter

**Figure 10.9: DltLogChannel**

134 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

DltTxPduUsesTp: EcucBooleanParamDef

+parameter

+parameter

DltTxPduId: EcucIntegerParamDef

+destination

DltLogChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DltLogChannelId: EcucStringParamDef

DltLogTraceStatusFlag: EcucBooleanParamDef

DltLogChannelBufferSize: EcucIntegerParamDef

DltLogChannelMaxMessageLength: EcucIntegerParamDef

DltTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DltLogChannelTrafficShapingBandwidth: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> DltLogChannelTransmitCycle: EcucFloatParamDef

min = 0.001 max = 1

DltLogChannelMaxNumOfRetries: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 0

+parameter

+parameter

+parameter

+subContainer

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

min = 8 max = 65535 AUTOSAR CP R24-11

DLT\_LOG\_OFF: EcucEnumerationLiteralDef

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**[ECUC\_Dlt\_00907] Definition of EcucParamConfContainerDef DltTxPdu** d

**Description** Contains the configuration parameters of the AUTOSAR Dlt module's Tx Pdus.

**Parameter Name Multiplicity ECUC ID**

[DltTxPduId](#page-134-1) 0..1 [\[ECUC\\_Dlt\\_00893\]](#page-134-3) [DltTxPduUsesTp](#page-135-2) 1 [\[ECUC\\_Dlt\\_00913\]](#page-135-3) [DltTxPduRef](#page-135-4) 1 [\[ECUC\\_Dlt\\_00892\]](#page-135-5)

<span id="page-134-3"></span>**[ECUC\_Dlt\_00893] Definition of EcucIntegerParamDef DltTxPduId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Description** The numerical value used as the ID of this I-PDU. This handle Id is used for the APIs

respectively confirm transmissions of I-PDUs.

<span id="page-134-1"></span>calls Dlt\_TxConfirmation, Dlt\_TriggerTransmit, Dlt\_TriggerIPDUSend or Dlt\_Trigger IPDUSendWithMetaData, Dlt\_CopyTxData and Dlt\_TpTxConfirmation to transmit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

135 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-134-0"></span>**10.1.17 DltTxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-134-2"></span>**Container Name** DltTxPdu **Parent Container** [DltLogChannel](#page-128-2)

**Parameter Name** DltTxPduId **Parent Container** [DltTxPdu](#page-134-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

<span id="page-135-3"></span>**[ECUC\_Dlt\_00913] Definition of EcucBooleanParamDef DltTxPduUsesTp** d

<span id="page-135-5"></span>**[ECUC\_Dlt\_00892] Definition of EcucReferenceDef DltTxPduRef** d

<span id="page-135-4"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**[ECUC\_Dlt\_00900] Definition of EcucParamConfContainerDef DltRxPdu** d

**Description** Contains the Pdu IDs to be used for Dlt control messages reception.

**Description** If set to TRUE, the PDU is transmitted using the TP API. If FALSE, the IF API is used.

<span id="page-135-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-135-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

136 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Parameter Name** DltTxPduUsesTp **Parent Container** [DltTxPdu](#page-134-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** DltTxPduRef **Parent Container** [DltTxPdu](#page-134-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** DltRxPdu **Parent Container** [DltConfigSet](#page-113-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-135-0"></span>**10.1.18 DltRxPdu**

**Value Configuration Class**

c

c

**Included Parameters**

**No Included Containers**

**Parameter Name** DltRxPduId **Parent Container** [DltRxPdu](#page-135-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DltRxPduUsesTp **Parent Container** [DltRxPdu](#page-135-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**Parameter Name Multiplicity ECUC ID**

[DltRxPduId](#page-136-0) 0..1 [\[ECUC\\_Dlt\\_00899\]](#page-136-1) [DltRxPduUsesTp](#page-136-2) 1 [\[ECUC\\_Dlt\\_00912\]](#page-136-3) [DltRxPduRef](#page-137-1) 1 [\[ECUC\\_Dlt\\_00898\]](#page-137-2)

<span id="page-136-1"></span>**[ECUC\_Dlt\_00899] Definition of EcucIntegerParamDef DltRxPduId** d

**Description** The numerical value used as the ID of this I-PDU. The DltRxPduId is required by the

Data to receive I-PDUs from the PduR.

<span id="page-136-3"></span>**[ECUC\_Dlt\_00912] Definition of EcucBooleanParamDef DltRxPduUsesTp** d

**Description** If set to TRUE, the PDU is received using the TP API. If FALSE, the IF API is used.

137 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-136-2"></span>withAuto = true

<span id="page-136-0"></span>API calls Dlt\_RxIndication, Dlt\_TpRxIndication, Dlt\_StartOfReception and Dlt\_CopyRx

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-137-2"></span>**[ECUC\_Dlt\_00898] Definition of EcucReferenceDef DltRxPduRef** d

<span id="page-137-1"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW

138 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Additional module-specific published parameters are listed below if applicable.

environment. It thus contains version and manufacturer information.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** DltRxPduRef **Parent Container** [DltRxPdu](#page-135-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-137-0"></span>**10.2 Published Information**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

c

<span id="page-138-0"></span>**A Mentioned Class Tables**

*Class* **PPortPrototype**

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

provided Interface

mayBe Unconnected

required Interface

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-138-2"></span>**Table A.1: PPortPrototype**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port requires.

<span id="page-138-3"></span>**Table A.2: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

Boolean 0..1 attr If set to true, this attribute indicates that the enclosing

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

5

139 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Stereotypes:** isOfType

RPortPrototype may be left unconnected and that this

aspect has explicitly been considered in the

software-component's design.

**Stereotypes:** isOfType

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *PortPrototype*, *[Referrable](#page-138-3)*

<span id="page-138-1"></span>*MultilanguageReferrable*, *PortPrototype*, *[Referrable](#page-138-3)*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

<span id="page-139-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.3: Referrable**

140 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Class Referrable* (abstract)

shortName Fragment

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These specification

<span id="page-140-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

<span id="page-140-0"></span>**B Change History**

**lease R23-11**

**Number Heading**

[\[SWS\\_Dlt\\_00003\]](#page-25-1) [\[SWS\\_Dlt\\_00005\]](#page-25-3) [\[SWS\\_Dlt\\_00021\]](#page-20-2) [\[SWS\\_Dlt\\_00022\]](#page-21-2) [\[SWS\\_Dlt\\_00023\]](#page-21-3) [\[SWS\\_Dlt\\_00027\]](#page-22-5) [\[SWS\\_Dlt\\_00031\]](#page-25-2) [\[SWS\\_Dlt\\_00078\]](#page-26-2)

items do not appear as hyperlinks in the document.

<span id="page-140-2"></span>**B.1.1 Added Specification Items in R23-11**

[\[SWS\\_Dlt\\_00224\]](#page-46-3) Definition of datatype Dlt\_MessageType

[\[SWS\\_Dlt\\_00228\]](#page-46-4) Definition of datatype Dlt\_MessageIDType

[\[SWS\\_Dlt\\_00239\]](#page-47-3) Definition of API function Dlt\_Init

[\[SWS\\_Dlt\\_00241\]](#page-50-1) Definition of API function Dlt\_SendLogMessage [\[SWS\\_Dlt\\_00243\]](#page-49-1) Definition of API function Dlt\_SendTraceMessage [\[SWS\\_Dlt\\_00245\]](#page-51-1) Definition of API function Dlt\_RegisterContext [\[SWS\\_Dlt\\_00252\]](#page-53-1) Definition of API function Dlt\_SetLogLevel [\[SWS\\_Dlt\\_00254\]](#page-54-2) Definition of API function Dlt\_SetTraceStatus

[\[SWS\\_Dlt\\_00225\]](#page-86-7) Definition of ImplementationDataType Dlt\_SessionIDType [\[SWS\\_Dlt\\_00226\]](#page-86-8) Definition of ImplementationDataType Dlt\_ApplicationIDType [\[SWS\\_Dlt\\_00227\]](#page-86-9) Definition of ImplementationDataType Dlt\_ContextIDType

[\[SWS\\_Dlt\\_00233\]](#page-47-5) Definition of datatype Dlt\_MessageNetworkTraceInfoType

[\[SWS\\_Dlt\\_00229\]](#page-89-4) Definition of ImplementationDataType Dlt\_MessageOptionsType [\[SWS\\_Dlt\\_00230\]](#page-90-7) Definition of ImplementationDataType Dlt\_MessageLogLevelType [\[SWS\\_Dlt\\_00231\]](#page-90-8) Definition of ImplementationDataType Dlt\_MessageTraceType [\[SWS\\_Dlt\\_00232\]](#page-92-6) Definition of ImplementationDataType Dlt\_LogChannelNameType

[\[SWS\\_Dlt\\_00235\]](#page-91-4) Definition of ImplementationDataType Dlt\_MessageArgumentCount [\[SWS\\_Dlt\\_00236\]](#page-89-5) Definition of ImplementationDataType Dlt\_MessageLogInfoType [\[SWS\\_Dlt\\_00237\]](#page-91-5) Definition of ImplementationDataType Dlt\_MessageTraceInfoType

5

141 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

4

[\[SWS\\_Dlt\\_00259\]](#page-73-8) Definition of configurable interface Dlt\_InjectCall\_<SESSION>

[\[SWS\\_Dlt\\_00271\]](#page-48-2) Definition of API function Dlt\_GetVersionInfo [\[SWS\\_Dlt\\_00272\]](#page-65-2) Definition of callback function Dlt\_RxIndication [\[SWS\\_Dlt\\_00273\]](#page-66-1) Definition of callback function Dlt\_TxConfirmation

[\[SWS\\_Dlt\\_00432\]](#page-52-2) Definition of API function Dlt\_DetForwardErrorTrace

[\[SWS\\_Dlt\\_00495\]](#page-82-9) Definition of ClientServerInterface DltSwcMessageService [\[SWS\\_Dlt\\_00496\]](#page-80-3) Definition of ClientServerInterface LogTraceSessionControl

[\[SWS\\_Dlt\\_00498\]](#page-79-4) Definition of ClientServerInterface InjectionCallback [\[SWS\\_Dlt\\_00499\]](#page-93-7) Definition of Port ControlService provided by module Dlt

[\[SWS\\_Dlt\\_00643\]](#page-17-3) Supported Service ID to Dlt Command Name mapping

5

142 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[\[SWS\\_Dlt\\_00516\]](#page-67-2) Definition of callback function Dlt\_CopyTxData

[\[SWS\\_Dlt\\_00437\]](#page-45-4) Definition of datatype Dlt\_ConfigType

**Number Heading**

[\[SWS\\_Dlt\\_00276\]](#page-22-2) [\[SWS\\_Dlt\\_00277\]](#page-22-3) [\[SWS\\_Dlt\\_00278\]](#page-22-6) [\[SWS\\_Dlt\\_00279\]](#page-22-7) [\[SWS\\_Dlt\\_00280\]](#page-23-1) [\[SWS\\_Dlt\\_00281\]](#page-23-2) [\[SWS\\_Dlt\\_00282\]](#page-23-3) [\[SWS\\_Dlt\\_00283\]](#page-23-4) [\[SWS\\_Dlt\\_00284\]](#page-22-1) [\[SWS\\_Dlt\\_00285\]](#page-22-4) [\[SWS\\_Dlt\\_00332\]](#page-21-4) [\[SWS\\_Dlt\\_00335\]](#page-22-8) [\[SWS\\_Dlt\\_00337\]](#page-23-5) [\[SWS\\_Dlt\\_00350\]](#page-26-3) [\[SWS\\_Dlt\\_00376\]](#page-24-3) [\[SWS\\_Dlt\\_00377\]](#page-23-6) [\[SWS\\_Dlt\\_00430\]](#page-24-2)

[\[SWS\\_Dlt\\_00449\]](#page-26-4) [\[SWS\\_Dlt\\_00451\]](#page-26-5) [\[SWS\\_Dlt\\_00453\]](#page-48-1) [\[SWS\\_Dlt\\_00484\]](#page-23-7)

[\[SWS\\_Dlt\\_00632\]](#page-22-9)

[\[SWS\\_Dlt\\_00644\]](#page-19-1) [\[SWS\\_Dlt\\_00645\]](#page-19-2) [\[SWS\\_Dlt\\_00646\]](#page-19-3) [\[SWS\\_Dlt\\_00647\]](#page-19-4) [\[SWS\\_Dlt\\_00648\]](#page-25-4)

4

5

143 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Number Heading**

[\[SWS\\_Dlt\\_00649\]](#page-25-5) [\[SWS\\_Dlt\\_00650\]](#page-28-0) [\[SWS\\_Dlt\\_00651\]](#page-29-2) [\[SWS\\_Dlt\\_00652\]](#page-29-3) [\[SWS\\_Dlt\\_00653\]](#page-29-4) [\[SWS\\_Dlt\\_00654\]](#page-29-5) [\[SWS\\_Dlt\\_00655\]](#page-29-6) [\[SWS\\_Dlt\\_00656\]](#page-30-0) [\[SWS\\_Dlt\\_00657\]](#page-30-1) [\[SWS\\_Dlt\\_00658\]](#page-30-2) [\[SWS\\_Dlt\\_00659\]](#page-30-3) [\[SWS\\_Dlt\\_00660\]](#page-35-2) [\[SWS\\_Dlt\\_00661\]](#page-30-4) [\[SWS\\_Dlt\\_00662\]](#page-31-2) [\[SWS\\_Dlt\\_00663\]](#page-31-3) [\[SWS\\_Dlt\\_00664\]](#page-31-4) [\[SWS\\_Dlt\\_00665\]](#page-31-1) [\[SWS\\_Dlt\\_00666\]](#page-32-3) [\[SWS\\_Dlt\\_00667\]](#page-32-4) [\[SWS\\_Dlt\\_00668\]](#page-32-5) [\[SWS\\_Dlt\\_00669\]](#page-32-6) [\[SWS\\_Dlt\\_00670\]](#page-32-7) [\[SWS\\_Dlt\\_00671\]](#page-33-1) [\[SWS\\_Dlt\\_00672\]](#page-33-2) [\[SWS\\_Dlt\\_00673\]](#page-34-1) [\[SWS\\_Dlt\\_00674\]](#page-34-2) [\[SWS\\_Dlt\\_00675\]](#page-34-3) [\[SWS\\_Dlt\\_00676\]](#page-35-3) [\[SWS\\_Dlt\\_00677\]](#page-34-4) [\[SWS\\_Dlt\\_00678\]](#page-35-4) [\[SWS\\_Dlt\\_00679\]](#page-35-5) [\[SWS\\_Dlt\\_00680\]](#page-35-6) [\[SWS\\_Dlt\\_00681\]](#page-35-7) [\[SWS\\_Dlt\\_00682\]](#page-35-8) [\[SWS\\_Dlt\\_00683\]](#page-35-9) [\[SWS\\_Dlt\\_00684\]](#page-36-1) [\[SWS\\_Dlt\\_00685\]](#page-36-2) [\[SWS\\_Dlt\\_00686\]](#page-36-3) [\[SWS\\_Dlt\\_00687\]](#page-36-4)

4

[\[SWS\\_Dlt\\_00727\]](#page-44-4) Definiton of development errors in module Dlt

5

144 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Number Heading**

[\[SWS\\_Dlt\\_00688\]](#page-36-5) [\[SWS\\_Dlt\\_00689\]](#page-36-6) [\[SWS\\_Dlt\\_00690\]](#page-36-7) [\[SWS\\_Dlt\\_00691\]](#page-36-8) [\[SWS\\_Dlt\\_00692\]](#page-37-2) [\[SWS\\_Dlt\\_00693\]](#page-37-3) [\[SWS\\_Dlt\\_00694\]](#page-37-4) [\[SWS\\_Dlt\\_00695\]](#page-37-5) [\[SWS\\_Dlt\\_00696\]](#page-37-6) [\[SWS\\_Dlt\\_00697\]](#page-37-7) [\[SWS\\_Dlt\\_00698\]](#page-37-8) [\[SWS\\_Dlt\\_00699\]](#page-38-3) [\[SWS\\_Dlt\\_00700\]](#page-38-4) [\[SWS\\_Dlt\\_00701\]](#page-38-5) [\[SWS\\_Dlt\\_00702\]](#page-38-6) [\[SWS\\_Dlt\\_00703\]](#page-38-7) [\[SWS\\_Dlt\\_00704\]](#page-38-8) [\[SWS\\_Dlt\\_00705\]](#page-38-9) [\[SWS\\_Dlt\\_00706\]](#page-38-10) [\[SWS\\_Dlt\\_00708\]](#page-39-3) [\[SWS\\_Dlt\\_00709\]](#page-39-4) [\[SWS\\_Dlt\\_00710\]](#page-39-5) [\[SWS\\_Dlt\\_00711\]](#page-39-6) [\[SWS\\_Dlt\\_00712\]](#page-40-2) [\[SWS\\_Dlt\\_00713\]](#page-40-3) [\[SWS\\_Dlt\\_00714\]](#page-40-4) [\[SWS\\_Dlt\\_00715\]](#page-40-5) [\[SWS\\_Dlt\\_00716\]](#page-41-5) [\[SWS\\_Dlt\\_00717\]](#page-41-6) [\[SWS\\_Dlt\\_00718\]](#page-41-7) [\[SWS\\_Dlt\\_00719\]](#page-41-8) [\[SWS\\_Dlt\\_00720\]](#page-41-9) [\[SWS\\_Dlt\\_00721\]](#page-41-10) [\[SWS\\_Dlt\\_00722\]](#page-42-2) [\[SWS\\_Dlt\\_00723\]](#page-42-3) [\[SWS\\_Dlt\\_00724\]](#page-42-4) [\[SWS\\_Dlt\\_00725\]](#page-42-5) [\[SWS\\_Dlt\\_00726\]](#page-42-6)

4

[\[SWS\\_Dlt\\_00730\]](#page-92-7) Definition of ImplementationDataType Dlt\_AssignmentOperation

**Number Heading**

[\[SWS\\_Dlt\\_00729\]](#page-56-4)

[\[SWS\\_Dlt\\_00734\]](#page-55-4) [\[SWS\\_Dlt\\_00735\]](#page-55-5)

[\[SWS\\_Dlt\\_00737\]](#page-56-6) [\[SWS\\_Dlt\\_00738\]](#page-56-7)

[\[SWS\\_Dlt\\_00741\]](#page-58-6) [\[SWS\\_Dlt\\_00742\]](#page-58-7)

[\[SWS\\_Dlt\\_00744\]](#page-59-2) [\[SWS\\_Dlt\\_00745\]](#page-59-3)

[\[SWS\\_Dlt\\_00747\]](#page-59-5) [\[SWS\\_Dlt\\_00748\]](#page-59-6)

[\[SWS\\_Dlt\\_00755\]](#page-66-2)

[\[SWS\\_Dlt\\_00758\]](#page-71-4) [\[SWS\\_Dlt\\_00759\]](#page-71-5) [\[SWS\\_Dlt\\_00760\]](#page-71-6) [\[SWS\\_Dlt\\_00761\]](#page-71-7)

[\[SWS\\_Dlt\\_00765\]](#page-19-5) [\[SWS\\_Dlt\\_00766\]](#page-19-6) [\[SWS\\_Dlt\\_00768\]](#page-20-3)

[\[SWS\\_Dlt\\_00728\]](#page-44-5) Definiton of runtime errors in module Dlt

[\[SWS\\_Dlt\\_00732\]](#page-54-5) Definition of API function Dlt\_GetLogInfo

[\[SWS\\_Dlt\\_00733\]](#page-55-3) Definition of API function Dlt\_GetDefaultLogLevel

[\[SWS\\_Dlt\\_00736\]](#page-56-5) Definition of API function Dlt\_StoreConfiguration

[\[SWS\\_Dlt\\_00739\]](#page-56-8) Definition of API function Dlt\_ResetToFactoryDefault [\[SWS\\_Dlt\\_00740\]](#page-58-5) Definition of API function Dlt\_SetDefaultLogLevel

[\[SWS\\_Dlt\\_00743\]](#page-58-8) Definition of API function Dlt\_SetDefaultTraceStatus

[\[SWS\\_Dlt\\_00746\]](#page-59-4) Definition of API function Dlt\_GetDefaultTraceStatus

[\[SWS\\_Dlt\\_00749\]](#page-60-4) Definition of API function Dlt\_GetLogChannelNames

[\[SWS\\_Dlt\\_00751\]](#page-61-7) Definition of API function Dlt\_SetLogChannelAssignment [\[SWS\\_Dlt\\_00752\]](#page-61-8) Definition of API function Dlt\_SetLogChannelThreshold [\[SWS\\_Dlt\\_00753\]](#page-62-4) Definition of API function Dlt\_GetLogChannelThreshold

[\[SWS\\_Dlt\\_00750\]](#page-60-5) Definition of API function Dlt\_GetTraceStatus

[\[SWS\\_Dlt\\_00754\]](#page-65-3) Definition of callback function Dlt\_TriggerTransmit

[\[SWS\\_Dlt\\_00756\]](#page-67-3) Definition of callback function Dlt\_TpTxConfirmation

[\[SWS\\_Dlt\\_00762\]](#page-72-3) Definition of mandatory interfaces in module Dlt [\[SWS\\_Dlt\\_00763\]](#page-72-4) Definition of optional interfaces in module Dlt

[\[SWS\\_Dlt\\_00769\]](#page-52-3) Definition of API function Dlt\_UnregisterContext [\[SWS\\_Dlt\\_00770\]](#page-57-2) Definition of API function Dlt\_SetMessageFiltering

5

145 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

4

[\[SWS\\_Dlt\\_00772\]](#page-73-9) Definition of ClientServerInterface DltControlService

[\[SWS\\_Dlt\\_00778\]](#page-94-5) Definition of Port InjectCallback\_{SW-C} required by module Dlt

[\[SWS\\_Dlt\\_00779\]](#page-94-6) Definition of Port SessionControlCallback\_{SW-C} required by module Dlt

[\[SWS\\_Dlt\\_91001\]](#page-94-7) Definition of Port SwcMessageService\_{SW-C} provided by module Dlt

[\[SWS\\_Dlt\\_91002\]](#page-87-4) Definition of ImplementationDataType Dlt\_LogInfoType

[\[SWS\\_Dlt\\_91005\]](#page-71-8) Definition of scheduled function Dlt\_TxFunction [\[SWS\\_Dlt\\_91006\]](#page-69-2) Definition of callback function Dlt\_StartOfReception [\[SWS\\_Dlt\\_91007\]](#page-69-3) Definition of callback function Dlt\_TpRxIndication [\[SWS\\_Dlt\\_91008\]](#page-70-1) Definition of callback function Dlt\_CopyRxData [\[SWS\\_Dlt\\_91009\]](#page-45-6) Definition of imported datatypes of module Dlt

<span id="page-145-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-145-1"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Dlt\\_91003\]](#page-87-5) Definition of ImplementationDataType Dlt\_ContextIdInfoType [\[SWS\\_Dlt\\_91004\]](#page-88-2) Definition of ImplementationDataType Dlt\_ApplicationIdInfoType

[\[SWS\\_Dlt\\_91010\]](#page-93-8) Definition of ImplementationDataType Dlt\_MessageAttributesType [\[SWS\\_Dlt\\_91011\]](#page-63-2) Definition of API function Dlt\_SendLogMessageWithAttributes [\[SWS\\_Dlt\\_91012\]](#page-64-3) Definition of API function Dlt\_SendTraceMessageWithAttributes

[\[SWS\\_Dlt\\_91013\]](#page-92-8) Definition of ImplementationDataType Dlt\_LogChannelNameInfoType

**Table B.1: Added Specification Items in R23-11**

146 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Number Heading**

[\[SWS\\_Dlt\\_00773\]](#page-20-4) [\[SWS\\_Dlt\\_00774\]](#page-20-5) [\[SWS\\_Dlt\\_00775\]](#page-40-6) [\[SWS\\_Dlt\\_00776\]](#page-43-3) [\[SWS\\_Dlt\\_00777\]](#page-43-4)

[\[SWS\\_Dlt\\_00780\]](#page-34-5) [\[SWS\\_Dlt\\_00782\]](#page-28-1) [\[SWS\\_Dlt\\_00783\]](#page-28-2) [\[SWS\\_Dlt\\_00784\]](#page-36-9) [\[SWS\\_Dlt\\_00785\]](#page-36-10) [\[SWS\\_Dlt\\_00787\]](#page-28-3)

none

none

<span id="page-146-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_Dlt\\_00229\]](#page-89-4) Definition of ImplementationDataType Dlt\_MessageOptionsType

[\[SWS\\_Dlt\\_00495\]](#page-82-9) Definition of ClientServerInterface DltSwcMessageService

[\[SWS\\_Dlt\\_00763\]](#page-72-4) Definition of optional interfaces requested by module Dlt [\[SWS\\_Dlt\\_00772\]](#page-73-9) Definition of ClientServerInterface DltControlService

[\[SWS\\_Dlt\\_91011\]](#page-63-2) Definition of API function Dlt\_SendLogMessageWithAttributes [\[SWS\\_Dlt\\_91012\]](#page-64-3) Definition of API function Dlt\_SendTraceMessageWithAttributes

**Table B.2: Changed Specification Items in R24-11**

147 of 147 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[\[SWS\\_Dlt\\_00736\]](#page-56-5) Definition of API function Dlt\_StoreConfiguration

[\[SWS\\_Dlt\\_91009\]](#page-45-6) Definition of imported datatypes of module Dlt

**lease R24-11**

**Number Heading**

[\[SWS\\_Dlt\\_00737\]](#page-56-6) [\[SWS\\_Dlt\\_00738\]](#page-56-7)

none

none

<span id="page-146-1"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-146-2"></span>**B.2.2 Changed Specification Items in R24-11**

<span id="page-146-3"></span>**B.2.3 Deleted Specification Items in R24-11**