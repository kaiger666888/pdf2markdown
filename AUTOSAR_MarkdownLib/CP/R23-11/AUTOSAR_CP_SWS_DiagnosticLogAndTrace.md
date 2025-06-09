• Added Message Tags specifications

• Added DltProtocolVersion Parameter

• Added Privacy flags and message tags

• Added subcontainer and definition for parameter DltLogLevelThreshold and for

• Assigned new ID for Imported Types

• Changed Document Status from Final to

• Minor corrections

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

• Minor corrections

published

5

1 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

• No content changes

• Bugfixes and corrections

DltGeneralNvRAMSupport

because of duplicated ID

• Tracing to RS LogAndTrace

• Interaction DLT <> DEM removed

• Minor corrections and bugfixes

**Document Title** Specification of Diagnostic Log and Trace

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-10-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 351

• Added APIs regarding Rx data path

• Dlt Protocol moved to PRS Dlt Protocol

SWS\_Dlt\_00515, SWS\_Dlt\_00516, SWS\_Dlt\_00332, SWS\_Dlt\_0028

• Introduced use of StbM

• Removed redundant items

• Major rework of the SWS Dlt

• Removed interaction with DCM

• Editorial changes

specification

• Minor corrections

• Minor corrections

• Editorial changes

documentation

Dcm interfaces

transmission mode

message specification

• Update of interface to Dcm

• Changed requirements

• Changed SWS\_Dlt\_00477

• Removed chapter(s) on change

• Reworked according to the new

• Modeling of Services: introduction of formal descriptions of service interfaces

• Added Dlt control messages for getting values of modifiable parameters

• Modification and update of Dem and

• Added FIBEX example for non verbose

• Bug fixes and extension of Dlt control

• Update of communication with Dem

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration • Initial Release

2 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

[7.1 Dlt specification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Dlt commands](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Dlt interaction with software components](#page-18-0) . . . . . . . . . . . 19 [7.1.2.1 Registering ApplicationIDs and ContextIds to Dlt](#page-19-0) . . 20 [7.1.2.2 Unregistering ApplicationIDs and ContextIds to Dlt](#page-20-0) . 21

[7.1.2.3 Using port defined argument values for the definition](#page-20-1)

[7.1.3 VFB trace](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3.1 Interfaces provided by Dlt for VFB traces](#page-21-1) . . . . . . . 22 [7.1.3.2 Generating hook functions](#page-21-2) . . . . . . . . . . . . . . . 22 [7.1.4 Log messages from DEM](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [7.1.5 Log messages from DET](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [7.1.6 Recommendation for generation of Message IDs](#page-23-2) . . . . . . . 24 [7.1.7 Startup behavior](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.8 Persistent storage of configuration](#page-24-1) . . . . . . . . . . . . . . . 25 [7.1.9 Sending of Log and Trace Messages](#page-25-0) . . . . . . . . . . . . . 26 [7.1.9.1 Generating the timestamp](#page-28-0) . . . . . . . . . . . . . . . 29 [7.1.9.2 Message filtering](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [7.1.9.3 Select target LogChannel](#page-29-0) . . . . . . . . . . . . . . . 30

4 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[of SessionIds](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 RTE](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2 PDU Router](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 NvM](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.4 GPT](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.5 StbM](#page-14-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.6 DET](#page-14-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.7 DEM](#page-14-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Term and definition](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related standards and norms](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Related specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.1.9.4 Check message length](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.1.9.5 Apply LogChannel LogLevelThreshold](#page-30-1) . . . . . . . . 31 [7.1.9.6 Copying Dlt message to the LogChannel buffer](#page-31-0) . . . 32

[7.1.9.8 Sending messages from LogChannel Buffer](#page-32-0) . . . . . 33 [7.1.9.9 Create Dlt message header](#page-33-0) . . . . . . . . . . . . . . 34

[7.1.9.10 Removing messages from LogChannel buffer](#page-35-0) . . . . 36 [7.1.10 Receiving of Dlt commands](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [7.1.10.1 SetLogLevel](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.10.2 SetTraceStatus](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [7.1.10.3 GetLogInfo](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.10.4 GetDefaultLogLevel](#page-36-2) . . . . . . . . . . . . . . . . . . 37 [7.1.10.5 StoreConfiguration](#page-36-3) . . . . . . . . . . . . . . . . . . . 37 [7.1.10.6 ResetToFactoryDefault](#page-37-0) . . . . . . . . . . . . . . . . . 38 [7.1.10.7 SetMessageFiltering](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [7.1.10.8 SetDefaultLogLevel](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [7.1.10.9 SetDefaultTraceStatus](#page-38-2) . . . . . . . . . . . . . . . . . 39 [7.1.10.10 GetDefaultTraceStatus](#page-38-3) . . . . . . . . . . . . . . . . . 39 [7.1.10.11 GetLogChannelNames](#page-38-4) . . . . . . . . . . . . . . . . . 39 [7.1.10.12 GetTraceStatus](#page-38-5) . . . . . . . . . . . . . . . . . . . . . 39 [7.1.10.13 SetLogChannelAssignment](#page-39-0) . . . . . . . . . . . . . . 40 [7.1.10.14 SetLogChannelThreshold](#page-39-1) . . . . . . . . . . . . . . . 40 [7.1.10.15 GetLogChannelThreshold](#page-39-2) . . . . . . . . . . . . . . . 40 [7.1.11 Sending of Dlt commands](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [7.1.11.1 BufferOverflowNotification](#page-40-1) . . . . . . . . . . . . . . . 41

[7.2 Error Classification](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.1 Development Errors](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.2 Runtime Errors](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.3 Transient Faults](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.4 Production Errors](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.5 Extended Production Errors](#page-41-3) . . . . . . . . . . . . . . . . . . . 42

[8 API specification](#page-42-0) 43

5 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[8.1 Imported types](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2 Type definitions](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.1 Dlt\\_ConfigType](#page-42-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.2 Dlt\\_MessageType](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.3 Dlt\\_MessageIDType](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.4 Dlt\\_MessageNetworkTraceInfoType](#page-43-2) . . . . . . . . . . . . . . 44 [8.3 Function definitions](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.1 Dlt\\_Init](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.2 Dlt\\_GetVersionInfo](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.3 Dlt\\_SendTraceMessage](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46

[supported](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32

[7.1.9.9.1 Assembling the Dlt Header](#page-33-1) . . . . . . . . . . . 34 [7.1.9.9.2 Assembling the Dlt Extended Header](#page-34-0) . . . . . 35

[7.1.9.7 Apply the message attributes, if any are present and](#page-31-1)

[8.3.4 Dlt\\_SendLogMessage](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.5 Dlt\\_RegisterContext](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.6 Dlt\\_UnregisterContext](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.7 Dlt\\_DetForwardErrorTrace](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [8.3.8 Dlt\\_SetLogLevel](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.9 Dlt\\_SetTraceStatus](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.10 Dlt\\_GetLogInfo](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.11 Dlt\\_GetDefaultLogLevel](#page-50-1) . . . . . . . . . . . . . . . . . . . . . 51 [8.3.12 Dlt\\_StoreConfiguration](#page-51-0) . . . . . . . . . . . . . . . . . . . . . 52 [8.3.13 Dlt\\_ResetToFactoryDefault](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [8.3.14 Dlt\\_SetMessageFiltering](#page-52-1) . . . . . . . . . . . . . . . . . . . . 53 [8.3.15 Dlt\\_SetDefaultLogLevel](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [8.3.16 Dlt\\_SetDefaultTraceStatus](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [8.3.17 Dlt\\_GetDefaultTraceStatus](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [8.3.18 Dlt\\_GetLogChannelNames](#page-54-1) . . . . . . . . . . . . . . . . . . . 55 [8.3.19 Dlt\\_GetTraceStatus](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.20 Dlt\\_SetLogChannelAssignment](#page-55-1) . . . . . . . . . . . . . . . . 56 [8.3.21 Dlt\\_SetLogChannelThreshold](#page-56-0) . . . . . . . . . . . . . . . . . 57 [8.3.22 Dlt\\_GetLogChannelThreshold](#page-57-0) . . . . . . . . . . . . . . . . . 58 [8.3.23 Dlt\\_SendLogMessageWithAttributes](#page-57-1) . . . . . . . . . . . . . . 58 [8.3.24 Dlt\\_SendTraceMessageWithAttributes](#page-58-0) . . . . . . . . . . . . . 59 [8.4 Callback notifications](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.4.1 Dlt\\_RxIndication](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.4.2 Dlt\\_TriggerTransmit](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.4.3 Dlt\\_TxConfirmation](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [8.4.4 Dlt\\_TpTxConfirmation](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [8.4.5 Dlt\\_CopyTxData](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.4.6 Dlt\\_StartOfReception](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [8.4.7 Dlt\\_TpRxIndication](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [8.4.8 Dlt\\_CopyRxData](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.5 Scheduled functions](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.5.1 Dlt\\_TxFunction](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.6 Expected interfaces](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.6.1 Mandatory interfaces](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . 66 [8.6.2 Optional interfaces](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.6.3 Configurable interfaces](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [8.7 Service Interfaces](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.7.1 Client-Server-Interfaces](#page-67-1) . . . . . . . . . . . . . . . . . . . . . 68 [8.7.1.1 DltControlService](#page-67-2) . . . . . . . . . . . . . . . . . . . . 68 [8.7.1.2 InjectionCallback](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [8.7.1.3 LogTraceSessionControl](#page-74-0) . . . . . . . . . . . . . . . . 75 [8.7.1.4 DltSwcMessageService](#page-75-0) . . . . . . . . . . . . . . . . 76 [8.7.2 Implementation Data Types](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [8.7.2.1 Dlt\\_ApplicationIDType](#page-79-1) . . . . . . . . . . . . . . . . . 80 [8.7.2.2 Dlt\\_ContextIDType](#page-79-2) . . . . . . . . . . . . . . . . . . . 80 [8.7.2.3 Dlt\\_SessionIDType](#page-80-0) . . . . . . . . . . . . . . . . . . . 81

6 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[8.7.2.4 Dlt\\_LogInfoType](#page-80-1) . . . . . . . . . . . . . . . . . . . . 81 [8.7.2.5 Dlt\\_ContextIdInfoType](#page-80-2) . . . . . . . . . . . . . . . . . 81 [8.7.2.6 Dlt\\_ApplicationIdInfoType](#page-81-0) . . . . . . . . . . . . . . . 82 [8.7.2.7 Dlt\\_MessageOptionsType](#page-82-0) . . . . . . . . . . . . . . . 83 [8.7.2.8 Dlt\\_MessageLogInfoType](#page-82-1) . . . . . . . . . . . . . . . 83 [8.7.2.9 Dlt\\_MessageLogLevelType](#page-83-0) . . . . . . . . . . . . . . 84 [8.7.2.10 Dlt\\_MessageTraceType](#page-83-1) . . . . . . . . . . . . . . . . 84 [8.7.2.11 Dlt\\_MessageArgumentCount](#page-84-0) . . . . . . . . . . . . . 85 [8.7.2.12 Dlt\\_MessageTraceInfoType](#page-84-1) . . . . . . . . . . . . . . 85 [8.7.2.13 Dlt\\_LogChannelNameInfoType](#page-85-0) . . . . . . . . . . . . 86 [8.7.2.14 Dlt\\_AssignmentOperation](#page-85-1) . . . . . . . . . . . . . . . 86 [8.7.2.15 Dlt\\_MessageAttributesType](#page-86-0) . . . . . . . . . . . . . . 87 [8.7.3 Ports](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.7.3.1 Dlt\\_ControlService](#page-86-2) . . . . . . . . . . . . . . . . . . . 87 [8.7.3.2 Dlt\\_InjectCallback\\_{SW-C}](#page-86-3) . . . . . . . . . . . . . . 87 [8.7.3.3 Dlt\\_SessionControlCallback\\_{SW-C}](#page-87-0) . . . . . . . . . 88 [8.7.3.4 Dlt\\_SwcMessageService\\_{SW-C}](#page-87-1) . . . . . . . . . . 88

[9 Sequence diagrams](#page-88-0) 89

[10 Configuration specification](#page-92-0) 93

[A Mentioned Class Tables](#page-122-0) 123

7 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[10.1 Containers and configuration parameters](#page-92-1) . . . . . . . . . . . . . . . . . 93 [10.1.1 Dlt](#page-92-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.1.2 DltGeneral](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.1.3 DltSwc](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [10.1.4 DltSwcContext](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.1.5 DltConfigSet](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.1.6 DltProtocol](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.1.7 DltEcuId](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.1.8 DltEcuIdCalloutChoice](#page-106-1) . . . . . . . . . . . . . . . . . . . . . 107 [10.1.9 DltEcuIdValueChoice](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [10.1.10 DltLogLevelSetting](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . 108 [10.1.11 DltLogLevelThreshold](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . 110 [10.1.12 DltLogChannelAssignment](#page-110-0) . . . . . . . . . . . . . . . . . . . 111 [10.1.13 DltTraceStatusSetting](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . 111 [10.1.14 DltTraceStatusAssignment](#page-111-0) . . . . . . . . . . . . . . . . . . . 112 [10.1.15 DltLogOutput](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.1.16 DltLogChannel](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.1.17 DltTxPdu](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [10.1.18 DltRxPdu](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.2 Published Information](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 122

[9.1 Dlt initialization](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.2 Overview of Dlt message transmission on one LogChannel](#page-89-0) . . . . . . 90 [9.3 SetLogLevelFilter](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.4 Buffer overflow indication](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[B Change History](#page-124-0) 125

8 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[R23-11](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [B.1.1 Added Specification Items in R23-11](#page-124-2) . . . . . . . . . . . . . . 125 [B.1.2 Changed Specification Items in R23-11](#page-129-0) . . . . . . . . . . . . 130 [B.1.3 Deleted Specification Items in R23-11](#page-129-1) . . . . . . . . . . . . . 130

[B.1 Change History of this document according to AUTOSAR Release](#page-124-1)

<span id="page-8-0"></span>**1 Introduction and functional overview**

communication bus (via a logging tool) at every ECU startup.

Basic Software module Dlt.

visible outside the ECU.

trace information on the bus.

This specification describes the functionality and the configuration of the AUTOSAR

It receives log information from DET, DEM, SW-Cs, or trace information of the RTE. The Dlt module transmits this data via communication busses to make this information

For this purpose, the Dlt module defines the API to send and receive dedicated log/

In addition, the NvM module can be optionally used to store an updated filter setting of the Dlt module persistently. This enables the ECU to transmit log/trace information with the desired level without the need of an explicit setup request coming from the

The Dlt module is located on top of the PduR and below the RTE as shown in [1.1.](#page-8-1)

<span id="page-8-1"></span>**Figure 1.1: Location of the Dlt module**

**Please note:** The Dlt Message Format, available Commands, and Protocol (to com-

9 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

municate with an external logging and tracing tool) are defined in [\[1\]](#page-11-3).

describe a log and trace event in a software. The log and trace message consists of a header and payload.

message. The possible users are SW-Cs, RTE (for VFB

traces), DEM, or DET.

via the VFB.

changes or value changes.

ASCII characters (e.g., ABS0 or COMB).

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym Description APID Application ID CTID Context ID

STMS Timestamp

VERB Verbose VERS Version Number WEID With ECU ID WSID With Session ID WTMS With Timestamp

Term Description:

Log and trace message A log and trace message contains all data and options to

Dlt User A Dlt User represents the source of a generated Dlt

Log Message A Log Message contains debug information like state

Trace Message A Trace messages contains information, which has passed

5

10 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

ECU ID ECU ID is the name of an ECU, composed by four 8-bit

<span id="page-9-1"></span>**2.1 Term and definition**

UEH Use Extended Header

The glossary below includes acronyms, abbreviations and definitions relevant to the

Diagnostic Log and Trace module that are not included in [\[2\]](#page-11-4) or in [\[3\]](#page-11-5).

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

11 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Term Description:

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-3"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-5"></span>[3] Requirements on Log and Trace

AUTOSAR\_FO\_RS\_LogAndTrace

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-11-13"></span>[11] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-11-12"></span>[10] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-11-14"></span>[12] Specification of Diagnostic Event Manager

<span id="page-11-2"></span>**3.2 Related standards and norms**

[\[4,](#page-11-6) ISO-7498-1]

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

12 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-11-10"></span>[8] Specification of NVRAM Manager

<span id="page-11-8"></span>[6] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-11-9"></span>[7] Specification of PDU Router

<span id="page-11-11"></span>[9] Specification of GPT Driver

<span id="page-11-4"></span>[2] Glossary

ence Model

<https://www.iso.org> ISO/IEC 7498-1:1994

AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-11-7"></span>[5] General Specification of Basic Software Modules

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-6"></span>[4] Information processing systems – Open Systems Interconnection – Basic Refer-

AUTOSAR provides a General Specification on Basic Software [\[5\]](#page-11-7) which is also valid

13 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-12-0"></span>**3.3 Related specification**

for Dlt.

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

This basic software module can be used for all car domains.

VFB Trace only supports the non-verbose mode. I.e., the Dlt module will send out the arguments in a raw format, simply doing a memory copy of the arguments to the trace

The Dlt data type model does NOT support arbitrarily nested complex data types, which AUTOSAR does. So there is no generic way to transform arguments given to the VFB

An ASAM Fibex description cannot be generated by the Dlt module as the in-memory representation might not be compliant to the SWCD data type description of the argu-

14 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Trace hook functions into Dlt data types needed for the verbose mode.

<span id="page-13-1"></span>**4.1 Limitations**

message.

ments.

<span id="page-14-0"></span>**5 Dependencies to other modules**

assignments, the NvM module[\[8\]](#page-11-10) can optionally be used.

The RTE [\[6\]](#page-11-8) (including the VFB and the BSW Scheduler) is used to interact with SW-Cs to generate Log and Trace messages and to call the Dlt module's Tx function cyclically.

In order to transmit Dlt messages on the communication bus, the Dlt module interacts

In order to load and store altered configurations like filter settings and/or Log Channel

In order to derive a time stamp, the GPT module[\[9\]](#page-11-11) can be used for this purpose.

In order to get a synchronized time value (Local Time Base derived from Global Time Base) in standard/extended format., the StbM module[\[10\]](#page-11-12) can be used for this purpose.

In order to be able to report default errors and to forward DET errors to the communication bus, the Dlt module has to interact with the DET module[\[11\]](#page-11-13). However, the

In order to be able to report development errors and to transmit DEM events on the communication bus, the Dlt module has to interact with the DEM module[\[12\]](#page-11-14) using a CDD and/or a SW-C. No standardized interaction between DEM and DLT is available.

15 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-14-1"></span>**5.1 RTE**

<span id="page-14-3"></span>**5.3 NvM**

<span id="page-14-4"></span>**5.4 GPT**

<span id="page-14-5"></span>**5.5 StbM**

<span id="page-14-6"></span>**5.6 DET**

<span id="page-14-7"></span>**5.7 DEM**

interaction with DET is optional.

<span id="page-14-2"></span>**5.2 PDU Router**

with the PDU Router[\[7\]](#page-11-9).

[\[SWS\\_Dlt\\_00241\]](#page-46-2) [\[SWS\\_Dlt\\_00243\]](#page-45-1)

[\[SWS\\_Dlt\\_00252\]](#page-49-2) [\[SWS\\_Dlt\\_00254\]](#page-49-3)

[\[SWS\\_Dlt\\_00430\]](#page-23-3) [\[SWS\\_Dlt\\_00432\]](#page-48-1)

[\[SWS\\_Dlt\\_00276\]](#page-21-4) [\[SWS\\_Dlt\\_00277\]](#page-22-0)

[\[SWS\\_Dlt\\_00021\]](#page-19-1) [\[SWS\\_Dlt\\_00245\]](#page-46-3)

[\[SWS\\_Dlt\\_00252\]](#page-49-2) [\[SWS\\_Dlt\\_00254\]](#page-49-3)

[\[SWS\\_Dlt\\_00078\]](#page-25-1) [\[SWS\\_Dlt\\_00453\]](#page-44-3)

[\[SWS\\_Dlt\\_00284\]](#page-21-3)

[\[SWS\\_Dlt\\_00285\]](#page-21-5)

[\[SWS\\_Dlt\\_00643\]](#page-17-3)

[\[SWS\\_Dlt\\_00769\]](#page-47-1)

[\[SWS\\_Dlt\\_00516\]](#page-61-2)

[\[SWS\\_Dlt\\_00003\]](#page-24-2)

[\[SWS\\_Dlt\\_00239\]](#page-44-4)

[\[SWS\\_Dlt\\_00239\]](#page-44-4)

[\[SWS\\_Dlt\\_00239\]](#page-44-4)

[\[SWS\\_Dlt\\_00271\]](#page-44-5)

[\[SWS\\_Dlt\\_00239\]](#page-44-4)

[\[SWS\\_Dlt\\_00239\]](#page-44-4)

5

16 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-15-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

to send log or trace messages to the

log levels and the trace status to an

by BSW and Applications shall be forwarded to the LT module.

able to set and query the trace status and log levels of log and trace sources of each ECU.

an ECU shall be accessible from the

to trace RTE/VFB calls.

to trace the RTE/VFB.

<span id="page-15-14"></span>**[RS\_LT\_00003]** Applications shall have the possibility

<span id="page-15-15"></span>**[RS\_LT\_00004]** The LT shall provide the actual set of

<span id="page-15-5"></span>**[RS\_LT\_00006]** Trace events from errors generated

<span id="page-15-3"></span>**[RS\_LT\_00008]** RTE shall provide an interface for LT

<span id="page-15-4"></span>**[RS\_LT\_00009]** The LT shall implement an interface

<span id="page-15-1"></span>**[RS\_LT\_00032]** A protocol shall be implemented to be

<span id="page-15-2"></span>**[RS\_LT\_00033]** A list of all log and trace sources of

<span id="page-15-17"></span>**[RS\_LT\_00034]** LT shall support a generic API for

<span id="page-15-6"></span>**[RS\_LT\_00036]** The LT shall provide a buffer for

<span id="page-15-16"></span>**[RS\_LT\_00038]** A mechanism shall be implemented

Application.

persistent way.

<span id="page-15-7"></span>**[RS\_LT\_00039]** The LT shall provide the possibility to

<span id="page-15-11"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-15-8"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-15-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-13"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-15-10"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

external client.

communicating over a LT communication module.

before initialization.

storing log and trace messages

store configuration data in a

able to initialize variables and hardware in a separate initialization

implemented by AUTOSAR Basic Software Modules shall be void

post-build configuration

to be able to set the trace status and log levels of registered Application IDs and context IDs of each

LT module.

Application.

The following tables reference requirements specified in an upper tracing level context and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement, this means that this requirement is not fulfilled by this document.

4

**Table 6.1: RequirementsTracing**

17 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[\[SWS\\_Dlt\\_00239\]](#page-44-4)

[\[SWS\\_Dlt\\_00239\]](#page-44-4) [\[SWS\\_Dlt\\_00437\]](#page-42-4)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

configuration structure as single

<span id="page-16-1"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-16-0"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

implementation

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

<span id="page-17-3"></span>**[SWS\_Dlt\_00643] Supported Service ID to Dlt Command Name mapping** d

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

**Note:** The layouts of the defined Dlt Commands, which can be received via Dlt Control

18 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Service ID Dlt Command Name Description 0x01 SetLogLevel Set the Log Level

<span id="page-17-1"></span>**7.1 Dlt specification**

<span id="page-17-2"></span>**7.1.1 Dlt commands**

tool).

settings.

c*[\(RS\\_LT\\_00032\)](#page-15-1)*

Messages, are defined in [\[1\]](#page-11-3).

<span id="page-18-0"></span>**7.1.2 Dlt interaction with software components**

having them to be filtered out later on by the Dlt module.

SessionId is managed as a port-defined-argument.

to notify the respective SW-C.

[text](#page-47-2) respectively.

(see [DltSwc](#page-99-2)).c*()*

as shown in [7.1.](#page-18-1)

same SW-C.

The Dlt module offers interfaces SW-Cs can use for sending Log and Trace Messages

Optionally, SW-Cs can provide a port for notifications on log level threshold and trace status changes, which are provided by the Dlt module separately for every tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1). These notifications can be used to avoid already the generation of Log and Trace Messages by the SW-Cs, instead of

Since the Dlt module supports multiple instances of SW-Cs, which use the same tuples of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1), an additional [DltSwcSessionId](#page-99-1)) parameter allows distinguishing log/trace messages from different instances of the

To separate those SW-Cs technically from each other and to avoid that SW-Cs have to use unique [DltSwcSessionId](#page-99-1))s in calls to [SendLogMessage](#page-76-0)/[SendTraceMessage](#page-77-0) (details, see next chapters), the Dlt module provides a dedicated [PPortPrototype](#page-122-1) per configured SW-C (see configuration parameter [DltSwcSessionId](#page-99-1)) where the

If a configured SW-C is marked as being interested in notifications on log level and trace state changes, the Dlt module also provides a corresponding [RPortPrototype](#page-122-2)

The information, which SW-C is responsible for which [DltSwcApplicationId](#page-101-1)[/](#page-102-1) [DltSwcContextId](#page-102-1) tuples, is configured for the SW-C and/or updated by the SW-C during runtime with a call to [Dlt\\_RegisterContext](#page-46-4) and [Dlt\\_UnregisterCon-](#page-47-2)

<span id="page-18-1"></span>**Figure 7.1: Interaction with SW-C (Port configuration)**

<span id="page-18-2"></span>**[SWS\_Dlt\_00644]** dThe Dlt module shall provide a [PPortPrototype](#page-122-1), [SwcMessage-](#page-87-2)[Service](#page-87-2), typed by interface [DltSwcMessageService](#page-75-1) for each configured SW-C

19 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-19-2"></span>**[SWS\_Dlt\_00645]** dThe [PPortPrototype](#page-122-1) [SwcMessageService](#page-87-2) typed by interface [DltSwcMessageService](#page-75-1) has [Dlt\\_SessionIDType](#page-80-3) as a port-defined argument.c*()*

<span id="page-19-3"></span>**[SWS\_Dlt\_00646]** dThe Dlt module shall provide an [RPortPrototype](#page-122-2), [Session-](#page-87-3)[ControlCallback](#page-87-3), typed by interface [LogTraceSessionControl](#page-74-1), for each configured SW-C (see configuration container DltSwc), where the configuration parameter [DltSwcSupportLogLevelAndTraceStatusChangeNotification](#page-99-3) is set to

<span id="page-19-4"></span>**[SWS\_Dlt\_00647]** dThe [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) tuples for which the SW-C is responsible for and therefore needs to be notified in case of log level or trace state changes shall be deduced from configuration parameter [DltSwc-](#page-101-2)

The Dlt module is able to inform SW-Cs about a log level change. For this purpose, they have to register at the Dlt module, using a tuple of [DltSwcApplicationId](#page-101-1)[/](#page-102-1)

**Note:**Because the development of SWCs are part of this specification, the Dlt module

<span id="page-19-5"></span>**[SWS\_Dlt\_00765]** dThe Dlt module shall remember all tuples of [DltSwcApplica](#page-101-1)[tionId](#page-101-1)s and [DltSwcContextId](#page-102-1)s of the SW-Cs, which register to the Dlt module.c

<span id="page-19-6"></span>**[SWS\_Dlt\_00766]** dThe Dlt module shall manage a log level and a trace state for every

**Note:** In addition, a dynamic registration supports the possibility for the Dlt module to see which SW-C/runnable is active and which not. This is essential to know which

When a SW-C is calling the [Dlt\\_RegisterContext](#page-46-4) method of the [DltSwcMes](#page-75-1)[sageService](#page-75-1) interface, a port defined argument value is provided [sessionId](#page-47-3) to the

The value of this port defined argument corresponds to [LogTraceSessionControl](#page-74-1) interface of the SW-C/runnable for providing information about the changing of a log

<span id="page-19-1"></span>**[SWS\_Dlt\_00021]** dThe Dlt module shall remember the relation between the registered tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1), and the port interface where

<span id="page-19-7"></span>**[SWS\_Dlt\_00768]** dIf the parameter [DltGeneralRegisterContextNotifica](#page-94-0)[tion](#page-94-0) is set to TRUE, every time [Dlt\\_RegisterContext](#page-46-4) is called, the Dlt mod-

20 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-19-0"></span>**7.1.2.1 Registering ApplicationIDs and ContextIds to Dlt**

tuple of [DltSwcApplicationId](#page-101-1) and [DltSwcContextId](#page-102-1).c*()*

SW-C to inform in case of a log level or trace status change.

TRUE.c*()*

[Context](#page-101-2) .c*()*

*()*

Dlt module.

level to the SW-C/runnable.

this tuple is registered.c*[\(RS\\_LT\\_00033\)](#page-15-2)*

[DltSwcContextId](#page-102-1) at runtime.

has to collect this information at runtime.

ule shall send the Dlt Control Message [Dlt\\_GetLogInfo](#page-50-2) containing the provided

In case a SW-C is going to be stopped, it should unregister itself. This information can be used to inform an external client (e.g. a logging device) about the current SW-C

<span id="page-20-5"></span>**[SWS\_Dlt\_00773]** dThe Dlt module shall delete all tuples of [DltSwcApplicationId](#page-101-1)s and [DltSwcContextId](#page-102-1)s of the SW-Cs which unregister to the Dlt module from the

**Note:** For these tuples, the Dlt module will not try to notify the corresponding SWC any

<span id="page-20-6"></span>**[SWS\_Dlt\_00774]** dIf the parameter [DltGeneralRegisterContextNotifica](#page-94-0)[tion](#page-94-0) is set to TRUE, every time [Dlt\\_UnregisterContext](#page-47-2) is called, the Dlt module shall send the Dlt Control Message [Dlt\\_GetLogInfo](#page-50-2) containing the provided [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) with parameter [status](#page-50-3) set to 5.c*()*

<span id="page-20-1"></span>**7.1.2.3 Using port defined argument values for the definition of SessionIds**

For every function call of [Dlt\\_SendLogMessage](#page-46-5), [Dlt\\_SendTraceMessage](#page-45-2), [Dlt\\_-](#page-46-4) [RegisterContext](#page-46-4) and [Dlt\\_UnregisterContext](#page-47-2), a port defined argument value

<span id="page-20-2"></span>**[SWS\_Dlt\_00022]** dPort defined argument values shall be used by the Dlt module as

**Note:** A session is the part of a SW-C for which a log level monitor is responsible. For each log level monitor the same SessionId (port defined argument value) shall be

SessionID. The value shall start at 0x1000 (for BSW modules the module ID is taken).c

<span id="page-20-4"></span>**[SWS\_Dlt\_00332]** dEach port of a SW-C connected to the Dlt module shall have a unique SessionId as port defined argument. The range of SessionIds shall be contin-

21 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-20-3"></span>**[SWS\_Dlt\_00023]** dThe port defined argument value corresponds to the defined

[DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1).c*()*

status.

list of registered applications.c*()*

more about LogLevel changes.

needs to be provided.

SessionIds.c*()*

used.

*()*

uous.c*()*

<span id="page-20-0"></span>**7.1.2.2 Unregistering ApplicationIDs and ContextIds to Dlt**

The VFB trace is specified in the RTE. The meaning of VFB trace is an implicit (system inherent) forwarding of SW-C communication data (which flows over the RTE) to the Dlt module. Trace means in this case that no explicit call by the SW-C is made to forward this data to Dlt. This section describes the interaction of the RTE with the Dlt module

In case the Dlt module is used as a VFB trace client, the RTE has to be configured accordingly. This means that the RTE configuration parameter RteVfbTraceClientPrefix

The configuration, whether VFB tracing is enabled at all and which traceable events

From its configuration, the RTE generator then updates in Generation Phase the RTEs Basic Software Module Description with BswModuleEntries for each configured VFB trace hook function. Those BswModuleEntries exactly describe the expected function

• The rest of the expected signature is defined by the contained arguments.

The Dlt module has to provide the implementation for all BswModuleEntries, which are referenced by the attribute outgoingCallback of the BswModuleDescription of the RTE,

<span id="page-21-3"></span>**[SWS\_Dlt\_00284]** dThe Dlt module shall be compliant to the VFB trace described in

<span id="page-21-4"></span>**[SWS\_Dlt\_00276]** dThe Dlt module shall provide the possibility to trace all kinds of

<span id="page-21-6"></span>**[SWS\_Dlt\_00027]** dThe Dlt module shall provide the implementation of the hook functions for every configured event given by an BswModuleEntry, which owns a [short-](#page-123-0)[Name](#page-123-0) starting with "Rte\_Dlt" provided by the BswModuleDefinition of the RTE.c*()*

<span id="page-21-7"></span>**[SWS\_Dlt\_00335]** dThe prototype of this hook function is to be taken from the Bsw

<span id="page-21-5"></span>**[SWS\_Dlt\_00285]** dBecause the interface [Dlt\\_SendTraceMessage](#page-45-2) is a SW-C interface, an internal function which is equivalent to [Dlt\\_SendTraceMessage](#page-45-2), shall be

22 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

implemented to be called by the generated hook functions.c*[\(RS\\_LT\\_00009\)](#page-15-4)*

to record a VFB trace and the internal control of the trace data.

are supported/activated, is solely configured in the RTE module.

• The expected function name is defined by the [shortName](#page-123-0).

<span id="page-21-1"></span>**7.1.3.1 Interfaces provided by Dlt for VFB traces**

prototype the configured trace clients have to provide:

whose [shortName](#page-123-0) starts with "Rte\_Dlt".

the AUTOSAR\_RTE\_SWS.c*[\(RS\\_LT\\_00008\)](#page-15-3)*

<span id="page-21-2"></span>**7.1.3.2 Generating hook functions**

trace events described in the SWS RTE.c*[\(RS\\_LT\\_00009\)](#page-15-4)*

ModuleEntry of the BSWModuleDescription of the RTE.c*()*

has to be configured with value "Dlt".

<span id="page-21-0"></span>**7.1.3 VFB trace**

<span id="page-22-0"></span>**[SWS\_Dlt\_00277]** dIn the hook function the internal representation of [Dlt\\_Send-](#page-45-2)[TraceMessage](#page-45-2) shall be called. This call shall be in non-verbose mode.c*[\(RS\\_LT\\_-](#page-15-4)*

<span id="page-22-1"></span>**[SWS\_Dlt\_00278]** dThe payload for this hook function call shall be filled with the arguments provided by the hook function. All data transported with the arguments shall be

<span id="page-22-9"></span>**[SWS\_Dlt\_00632]** dThe argument data shall be written in raw format to the payload.c

In some cases some events can be bundled to the same ContextId. This shall mostly

<span id="page-22-8"></span>**[SWS\_Dlt\_00484]** dThe Message Type (MSTP) entry in the generated trace message shall be set to [DLT\\_TYPE\\_APP\\_TRACE](#page-43-3), the Message Trace Info (MSTI) entry in this

<span id="page-22-3"></span>**[SWS\_Dlt\_00280]** dBecause non-verbose mode is used, a unique Message ID as defined in [\[SWS\\_Dlt\\_00031\]](#page-24-3) shall be used for each call to [Dlt\\_SendTraceMessage](#page-45-2).c

**Note:** The description for the Message ID-payload shall be generated and provided. This description can be generated from the SW-C description file, were the interface is

<span id="page-22-4"></span>**[SWS\_Dlt\_00281]** dIn each hook function the trace status of the ContextId shall be

Check the trace status of the ContextId before calling Dlt\_SendTraceMessage

<span id="page-22-5"></span>**[SWS\_Dlt\_00282]** dDlt shall use for every VFB trace hook function an own [DltSwc-](#page-102-1)[ContextId](#page-102-1) and thus handle for every VFB trace [DltSwcContextId](#page-102-1) a separate trace

<span id="page-22-6"></span>**[SWS\_Dlt\_00283]** dA separate function shall be implemented to modify the trace status of VFB trace hook functions. This function shall be harmonized with the SW-C

23 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

"vfb\_actual\_trace\_status\_contextXY" holds the trace status for a specific ContextId

<span id="page-22-2"></span>**[SWS\_Dlt\_00279]** dEvery hook function shall get its own [DltSwcContextId](#page-102-1).

be done if a very large number of signals are traced.c*()*

case shall be set to [DLT\\_TRACE\\_VFB](#page-83-2).c*()*

if (vfb\_actual\_trace\_status\_contextXY) { <internal\_Dlt\_SendTraceMessage>(...);

status. This can be done with a separate variable.c*()*

[LogTraceSessionControl](#page-74-1) interface.c*()*

<span id="page-22-7"></span>**[SWS\_Dlt\_00337]** dThe ApplicationID shall be "VFBT".c*()*

*[00009\)](#page-15-4)*

*()*

*()*

described.

/\*

\*/

c*()*

checked, such that:

provided.c*()*

<span id="page-23-5"></span>**[SWS\_Dlt\_00377]** dThe ApplicationID, ContextId and Message ID of a Log Message

SW-Cs and BSW modules can report errors to the DET module. Such errors can be forwarded to the Dlt module as messages with a suitable content using the [Dlt\\_-](#page-48-2)

**Note:** All parameters from the DET function Det\_ReportError are forwarded to the

<span id="page-23-3"></span>**[SWS\_Dlt\_00430]** dThe Dlt module shall provide the [Dlt\\_DetForwardErrorTrace](#page-48-2)

<span id="page-23-4"></span>**[SWS\_Dlt\_00376]** dThe ApplicationID, ContextId and MessageID of the Log Message

The payload of non-verbose messages contains the Message ID. The Message ID shall be unique for an ECU. The problem is that Message IDs are provided by a SW-C (the user of Dlt) and at the point in time when coding of the log and trace message calls are done there is no instance to guarantee the uniqueness of used Message IDs.

A possible solution is to map all Log Messages in a virtual memory segment and then use the memory address as Message ID. Another solution is to have an authoring tool

In addition, it could be possible to fix Message ID values during the post build process,

It is important to provide for every Message ID a description for the associated mes-

24 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Dlt function [Dlt\\_DetForwardErrorTrace](#page-48-2) by the DET fan-out capability.

function for the fan-out capability of DET.c*[\(RS\\_LT\\_00006\)](#page-15-5)*

<span id="page-23-2"></span>**7.1.6 Recommendation for generation of Message IDs**

that is responsible for the uniqueness of the Message IDs.

so uniqueness for the ECU can be guaranteed.

send by DET shall have the following values:

<span id="page-23-0"></span>**7.1.4 Log messages from DEM**

ApplicationID = "DEM"

MessageID = 0x00000001c*()*

[DetForwardErrorTrace](#page-48-2).

ApplicationID = "DET"

MessageID = 0x00000002

LogLevel = "Error"c*()*

ContextId = "STD"

sage.

<span id="page-23-1"></span>**7.1.5 Log messages from DET**

ContextId = "STD0"

sent for a DEM event shall have the following values:

<span id="page-24-3"></span>**[SWS\_Dlt\_00031]** dMessageIds used for DEM (0x00000001) and DET ( 0x00000002), and Trace Messages (0x00000003) are reserved and therefore not

The Dlt module specifies several configuration parameters, which can be reconfigured

This means, that those configuration parameters respectively data structures, which are based on them, have to be loaded into runtime variables during the startup of the

In addition, it might happen that SW-Cs and/or BSW modules are already generating log and trace data even though the Dlt module itself has not been initialized yet. For this scenario, the Dlt module offers the possibility to buffer even this data until the Dlt

<span id="page-24-2"></span>**[SWS\_Dlt\_00003]** dThe Dlt module shall be able to buffer data coming from calls to [Dlt\\_SendLogMessage](#page-46-5) and/or [Dlt\\_SendTraceMessage](#page-45-2) even if the Dlt module has

<span id="page-24-5"></span>**[SWS\_Dlt\_00648]** dWhen the [Dlt\\_Init](#page-44-6) is called, the optional timer [DltGeneral-](#page-94-1)

<span id="page-24-6"></span>**[SWS\_Dlt\_00649]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is disabled, static

<span id="page-24-4"></span>**[SWS\_Dlt\_00005]** dAs soon as the Dlt module is initialized by [Dlt\\_Init](#page-44-6) and the optional timer [DltGeneralStartUpDelayTimer](#page-94-1) has expired, all the log and trace data, which has been buffered meanwhile, shall be processed according to

The Dlt module offers the possibility to store configuration data in the NVRamManager module. Therefore, it is recommended to call the [Dlt\\_Init](#page-44-6) function only after the

The persistency functionality of the Dlt module supports the non-volatile saving of con-

The idea is to allow to customize the logging configuration during runtime and to assure

25 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

during runtime via API calls or via Dlt control messages.

The described functionalities result in the requirements below:

[StartUpDelayTimer](#page-94-1) shall be started if configured.c*()*

Dlt module configuration shall be used for initialization.c*()*

[\[SWS\\_Dlt\\_00651\]](#page-27-0), using the configured filter settings.c*()*

<span id="page-24-1"></span>**7.1.8 Persistent storage of configuration**

NVRamManager module has been initialized.

figuration values, which are modifiable during runtime.

that this configuration is recovered after an ECU reset or restart.

usable for SW-Cs.c*()*

Dlt module.

module is initialized.

not been initialized yet.c*[\(RS\\_LT\\_00036\)](#page-15-6)*

<span id="page-24-0"></span>**7.1.7 Startup behavior**

<span id="page-25-4"></span>**[SWS\_Dlt\_00451]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, nonvolatile memory blocks shall be used by the Dlt module to store the current Dlt config-

<span id="page-25-3"></span>**[SWS\_Dlt\_00449]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, the

<span id="page-25-2"></span>**[SWS\_Dlt\_00350]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, the

**Note:** Initial values in this case are the initial values for the persistent stored values for

<span id="page-25-1"></span>**[SWS\_Dlt\_00078]** dStoring the current configuration to NvRAM shall only be done if the parameter [DltGeneralNvRAMSupport](#page-93-1) is enabled and the storing has been explicitly requested by the Dlt Command [Dlt\\_StoreConfiguration](#page-51-1).c*[\(RS\\_LT\\_00039\)](#page-15-7)*

**Note:** To store the current configuration to NvRAM, the API NvM\_WriteBlock is used.

The Dlt data path describes the flow a Dlt Log and Trace Message takes from the source to the sink. The source can be either a SW-C or a BSW module, whereas the

Figure [7.2](#page-26-0) provides an overview of the separate steps to send a Dlt message on the

26 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Dlt module has to verify the validity of the non-volatile blocks used.c*()*

stored Dlt configuration shall be used as initial values.c*()*

<span id="page-25-0"></span>**7.1.9 Sending of Log and Trace Messages**

PDU Router is representing the sink.

communication bus:

uration persistently.c*()*

the first startup of the ECU.

<span id="page-26-0"></span>**Figure 7.2: Example Tx Data Path**

Sending of Log and Trace messages is done with the dedicated functions [Dlt\\_Send-](#page-46-5)

Two additional functions exist that allow to give additional attributes to Log and Trace messages. These functions are named [Dlt\\_SendLogMessageWithAttributes](#page-57-2) and [Dlt\\_SendTraceMessageWithAttributes](#page-58-1) respectively. These two are pure supersets of the previously mentioned ones, which remain in the Standard for backwards-compatibility and convenience purposes, for the common case where no

Please note that throughout this document, whenever the functions [Dlt\\_Send-](#page-46-5)[LogMessage](#page-46-5) or [Dlt\\_SendTraceMessage](#page-45-2) are being mentioned, these need to be understood as a shorthand notation a for [Dlt\\_SendLogMessage](#page-46-5) or [Dlt\\_SendLogMes](#page-57-2)[sageWithAttributes](#page-57-2) and [Dlt\\_SendTraceMessage](#page-45-2) or [Dlt\\_SendTraceMes-](#page-58-1)

<span id="page-26-1"></span>**[SWS\_Dlt\_00787]**{DRAFT} dCalling the function [Dlt\\_SendLogMessageWithAt](#page-57-2)[tributes](#page-57-2) with the parameter attributes set to NULL shall be equivalent to calling the

27 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[sageWithAttributes](#page-58-1) respectively, unless otherwise noted.

function [Dlt\\_SendLogMessage](#page-46-5) with the remaining parameters.c*()*

[LogMessage](#page-46-5) and [Dlt\\_SendTraceMessage](#page-45-2).

additional attributes are needed.

<span id="page-27-2"></span>**[SWS\_Dlt\_00782]**{DRAFT} dCalling the function [Dlt\\_SendTraceMessageWithAt](#page-58-1)[tributes](#page-58-1) with the parameter attributes set to NULL shall be equivalent to calling the

<span id="page-27-3"></span>**[SWS\_Dlt\_00783]**{DRAFT} dIf the configuration parameter [DltProtocolVersion](#page-96-0) is set to 1, a call to [Dlt\\_SendLogMessageWithAttributes](#page-57-2) or [Dlt\\_SendTraceMes](#page-58-1)[sageWithAttributes](#page-58-1) where the attribute's argument is non-NULL, shall return with

<span id="page-27-1"></span>**[SWS\_Dlt\_00650]** dThe following steps describe the logical order, in the context of

• Apply the current LogChannel threshold (see chapter *"Apply LogChannel*

• Copy Dlt message to LogChannel specific buffer (see chapter *"Copying Dlt mes-*

• Apply the message attributes, if any are present and supported (see chapter

**Note:** Because of optimizations in an implementation, the order might be changed. For instance, a typical optimization could be, that the Dlt header, which is created by Dlt module for each Dlt message, is NOT saved to the LogChannel specific buffer per Dlt message, but is created on-the-fly directly before sending the message to PduR.

<span id="page-27-0"></span>**[SWS\_Dlt\_00651]** dThe following steps have to be taken deferred/decoupled from the

• Send Dlt message to PduR according to TrafficShaping settings (see chapter

• Create Dlt Header according to header settings (see chapter *"Create Dlt message*

• Remove the Dlt message from the LogChannel specific buffer (see chapter *"Re-*

28 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

function [Dlt\\_SendTraceMessage](#page-45-2) with the remaining parameters.c*()*

calls to [Dlt\\_SendLogMessage](#page-46-5) or [Dlt\\_SendTraceMessage](#page-45-2):

• Filter message (see chapter *"Message filtering"*)

• Generate timestamp (see chapter *"Generating the timestamp"*)

• Check Message length (see chapter *"Check message length"*)

• Select target LogChannel(s) (see chapter *"Select target LogChannel"*)

*"Apply the message attributes, if any are present and supported"*)

context of calls to [Dlt\\_SendLogMessage](#page-46-5) or [Dlt\\_SendTraceMessage](#page-45-2):

*"Sending messages from LogChannel Buffer"*)

*moving messages from LogChannel buffer"*)

[DLT\\_E\\_NOT\\_SUPPORTED](#page-67-3).c*()*

*LogLevelThreshold"*)

c*()*

c*()*

*header"*)

*sage to the LogChannel buffer"*)

Depending of the current configuration, a timestamp may be added to the Dlt message.

<span id="page-28-2"></span>**[SWS\_Dlt\_00652]** dOnly if the parameter [DltHeaderUseTimestamp](#page-104-0) is set to TRUE,

<span id="page-28-3"></span>**[SWS\_Dlt\_00653]** dIf the parameter [DltHeaderUseTimestamp](#page-104-0) is set to TRUE, but the Dlt module cannot fetch a timestamp for any reason, the timestamp shall be set to

<span id="page-28-4"></span>**[SWS\_Dlt\_00654]** dIf the parameter [DltHeaderUseTimestamp](#page-104-0) is set to TRUE and [DltGeneralGptChannelRef](#page-96-1) is configured, the Dlt module shall call the API Gpt\_GetTimeElapsed with the configured channel reference (see [DltGeneral-](#page-96-1)

<span id="page-28-5"></span>**[SWS\_Dlt\_00655]** dIf the parameter [DltHeaderUseTimestamp](#page-104-0) is set to TRUE and [DltGeneralStbMTimeBaseRef](#page-97-0) is configured, the Dlt module shall call the API StbM\_GetCurrentTime with the configured time base reference (see [DltGeneral-](#page-97-0)[StbMTimeBaseRef](#page-97-0)) to fetch the current synchronized time and calculate the elapsed

Message filtering means to accept or discard an incoming log or trace message based on the [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) tuple, which is assigned to that

Filtering differs slightly between Log Messages ([Dlt\\_SendLogMessage](#page-46-5)) and trace

<span id="page-28-6"></span>**[SWS\_Dlt\_00656]** dFor Dlt Log Messages, the highest LogLevel Threshold shall be

<span id="page-28-7"></span>**[SWS\_Dlt\_00657]** dFor Dlt Log Messages, the lowest LogLevel Threshold shall be

**Note:** The [Dlt\\_MessageLogLevelType](#page-83-5) defines all possible Log Message filter lev-

<span id="page-28-8"></span>**[SWS\_Dlt\_00658]** dFor Log Message filtering the Dlt internally manages LogLevel threshold to [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) tuple mappings (see con-

<span id="page-28-9"></span>**[SWS\_Dlt\_00659]** dFor trace message filtering the Dlt internally manages trace activation state to [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) tuple mappings (see con-

**Note:** The matching algorithm for finding the proper mapping element (containing a threshold log level value in the Log Message case respectively containing a trace acti-

29 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-28-0"></span>**7.1.9.1 Generating the timestamp**

shall the Dlt module fetch a timestamp.c*()*

[GptChannelRef](#page-96-1)) to fetch the elapsed time.c*()*

0x00000000.c*()*

time.c*()*

message.

els.

<span id="page-28-1"></span>**7.1.9.2 Message filtering**

messages ([Dlt\\_SendTraceMessage](#page-45-2)).

figuration parameter [DltLogLevelThreshold](#page-109-1)).c*()*

figuration parameter [DltTraceStatusAssignment](#page-111-1)).c*()*

defined as [DLT\\_LOG\\_VERBOSE](#page-83-3)c*()*

defined as [DLT\\_LOG\\_OFF](#page-83-4).c*()*

vation state in the trace message case) is identical for Log Messages and trace mes-

<span id="page-29-1"></span>**[SWS\_Dlt\_00661]** dThe Dlt module shall find a matching mapping element (log level threshold respectively trace activation state) for the [DltSwcApplicationId](#page-101-1)[/](#page-102-1) [DltSwcContextId](#page-102-1) tuple contained in a [Dlt\\_SendLogMessage](#page-46-5) or [Dlt\\_Send-](#page-45-2)

• Check whether a mapping element exists, where [DltSwcApplicationId](#page-101-1)[/](#page-102-1) [DltSwcContextId](#page-102-1) tuple of mapping element equals to the [DltSwcApplica](#page-101-1)[tionId](#page-101-1)/[DltSwcContextId](#page-102-1) tuple of the log/trace message. If such a mapping

• In case no match has been found in step 1, check whether a mapping element exists, where the [DltSwcApplicationId](#page-101-1) equals the ApplicationID of the log/ trace message and the [DltSwcContextId](#page-102-1) of mapping element equals wildcard (value 0x00000000). If such a mapping element exists, the matching mapping

• In case no match has been found in step 1 and 2, the matching mapping element is the current DefaultLogLevelThreshold respectively the current Default

<span id="page-29-2"></span>**[SWS\_Dlt\_00662]** dIn the [Dlt\\_SendLogMessage](#page-46-5) case, the found mapping element is a log level threshold. If the log level value of the Log Message is numerically higher than this log level threshold, the Log Message is not further processed and [E\\_OK](#page-75-2) is

<span id="page-29-3"></span>**[SWS\_Dlt\_00663]** dIn the [Dlt\\_SendTraceMessage](#page-45-2) case, the found mapping element is a trace activation state. If the value of the trace activation state is FALSE, the

In this step, the Dlt module identifies on which LogChannel(s) the log or trace message

<span id="page-29-4"></span>**[SWS\_Dlt\_00664]** dFor LogChannel selection the Dlt module manages LogChannel to [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) tuple mappings. (see configuration

**Note:** There can be several LogChannels configured for a given [DltSwcApplica](#page-101-1)[tionId](#page-101-1)/[DltSwcContextId](#page-102-1) tuple contained in a [Dlt\\_SendLogMessage](#page-46-5) or [Dlt\\_-](#page-45-2)

30 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[TraceMessage](#page-45-2) call. To do so, the following steps shall be performed:

element exists, the matching mapping element is found.

message is not further processed and [E\\_OK](#page-75-2) is returned.c*()*

parameter [DltLogChannelAssignmentSwcContextRef](#page-110-2)).c*()*

<span id="page-29-0"></span>**7.1.9.3 Select target LogChannel**

sages.

element is found.

TraceStatus.

c*()*

returned.c*()*

will be transmitted.

[SendTraceMessage](#page-45-2) call.

<span id="page-30-2"></span>**[SWS\_Dlt\_00665]** dTo find the matching LogChannels for the [DltSwcApplica](#page-101-1)[tionId](#page-101-1)/[DltSwcContextId](#page-102-1) tuple contained in a [Dlt\\_SendLogMessage](#page-46-5) or [Dlt\\_-](#page-45-2)

• From all mapping elements, where [DltSwcApplicationId](#page-101-1)/[DltSwcContex](#page-102-1)[tId](#page-102-1) tuple of mapping element equals to the [DltSwcApplicationId](#page-101-1)/[DltSwc-](#page-102-1)[ContextId](#page-102-1) tuple of the log/trace message, the LogChannel shall be added to

• From all mapping elements, where ApplicationID of mapping element equals to the ApplicationID of the log/trace message AND the ContextId of mapping element equals wildcard (value 0x00000000), the LogChannel shall be added to

• If the list of output LogChannels is still empty after step 1 and 2. The default Log Channel (see configuration parameter [DltDefaultLogChannelRef](#page-112-1)) shall be

<span id="page-30-3"></span>**[SWS\_Dlt\_00666]** dIf the Dlt message length including the required Dlt headers exceeds the configured value given by [DltLogChannelMaxMessageLength](#page-114-0) for all assigned LogChannels, discard this Dlt message and return [DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-75-3).c

**Note:** If the message is short enough for at least one assigned LogChannel, continue to process this message for all LogChannels where the message is short enough.

In this step, the Dlt module decides, individually for each identified log and trace chan-

<span id="page-30-4"></span>**[SWS\_Dlt\_00667]** dLog messages with a log level numerically higher than the configured value of LogChannel threshold for the identified LogChannel shall be discarded and [E\\_OK](#page-75-2) shall be returned. This shall be done on each LogChannel from the list of

<span id="page-30-5"></span>**[SWS\_Dlt\_00668]** dTrace messages shall be filtered out, when the config parameter [DltTraceStatus](#page-112-2) is FALSE for the identified LogChannel. That means they do not

31 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

output LogChannels for the Log Message, considering [\[SWS\\_Dlt\\_00665\]](#page-30-2).c*()*

[SendTraceMessage](#page-45-2) call, the Dlt module shall do the following steps:

the list of output LogChannels.

the list of output LogChannels.

<span id="page-30-0"></span>**7.1.9.4 Check message length**

c*()*

*()*

added to the list of output LogChannels.

<span id="page-30-1"></span>**7.1.9.5 Apply LogChannel LogLevelThreshold**

nel, whether the current log or trace message may pass or not.

proceed to the next processing step and [E\\_OK](#page-75-2) is returned.c*()*

<span id="page-31-0"></span>**7.1.9.6 Copying Dlt message to the LogChannel buffer**

which the Dlt message is assigned to.

the Dlt log and trace message shall be discarded.

Dlt internal flags to store a buffer overflow event:

• If the buffer overflow flag is currently not set for this buffer:

**–** The Dlt log and trace message shall be discarded

**–** The Dlt log and trace message shall be discarded

sets back the flag cyclically according to a buffer overflow notification.

counter value shall be stored for the Dlt message.c*()*

will be written into the Message Counter Field (MCNT).

Channel buffer, DLT\_OK shall be returned.c*()*

• If the buffer overflow flag for this buffer was already set for this buffer:

figuration. Please refer to chapter (*"BufferOverflowNotification"*)

spective LogChannel.c*()*

c*()*

In this step the Dlt module copies the Dlt message to all buffers of the LogChannels,

<span id="page-31-2"></span>**[SWS\_Dlt\_00669]** dThe Dlt module shall copy the log/trace message which has passed the message filters to all assigned target LogChannel buffers where the Dlt message length is not larger than [DltLogChannelMaxMessageLength](#page-114-0) of the re-

<span id="page-31-3"></span>**[SWS\_Dlt\_00670]** dIf there was not enough space to copy the complete message to any of the assigned LogChannel's buffer, [DLT\\_E\\_NO\\_BUFFER](#page-75-4) shall be returned and

In addition, check each assigned buffer whether it was already full before, i.e., check

**–** Set the buffer overflow flag to indicate the occurrence of a buffer overflow

• Send Dlt Control Message(s) "BufferOverflowNotification" according to the con-

**Note:** The cyclically called [Dlt\\_TxFunction](#page-64-3) checks the status of the buffer overflow flag and the de-bounce time for sending buffer overflow notifications. This function also

<span id="page-31-4"></span>**[SWS\_Dlt\_00671]** dIf a new message has been copied successfully to the assigned LogChannel's buffer, the message counter shall be increased by 1. This message

**Note:** When the Dlt message is going to be transmitted, this message counter value

<span id="page-31-5"></span>**[SWS\_Dlt\_00672]** dIf a new message has been copied successfully to at least one Log

Optional attributes can be added to a message when using the APIs [Dlt\\_SendLogMessageWithAttributes](#page-57-2) or [Dlt\\_SendTraceMessageWithAt-](#page-58-1)

32 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-31-1"></span>**7.1.9.7 Apply the message attributes, if any are present and supported**

[tributes](#page-58-1), and if the configuration parameter [DltProtocolVersion](#page-96-0) is set to 2 or

The attributes are given as an additional function argument of type pointer to [Dlt\\_-](#page-86-4)

The [Dlt\\_MessageAttributesType](#page-86-4) structure has been designed to be extensible; any future extension of this structure will be provided as new fields, either with an in-band "invalid" state (e.g. a null pointer), or with a separate bool flag denoting the

Therefore, prior to calling a function defined in this standard which reads values from a [Dlt\\_MessageAttributesType](#page-86-4) structure (such as [Dlt\\_SendLogMessageWith-](#page-57-2)[Attributes](#page-57-2)), the application shall ensure that all members of the structure, including any additional non-standardized members, are initialized with default initialization.

The messageTags field of the [Dlt\\_MessageAttributesType](#page-86-4) type constitutes a pointer to an array of strings. This array has to be "terminated" with a null-pointer.

<span id="page-32-3"></span>**[SWS\_Dlt\_00780]** dThe sending of Dlt messages via the PduR API shall be decoupled

• Shortening runtime of calls from the SW-Cs/BSWs which trigger log/trace mes-

• In case traffic shaping functionality is enabled, the transmissions have to be pro-

• In case retry feature is enabled a decoupled BSW entity, which cares for retries,

<span id="page-32-1"></span>**[SWS\_Dlt\_00673]** dThe Dlt module shall transmit Dlt messages collected in the Log

<span id="page-32-2"></span>**[SWS\_Dlt\_00674]** dThe Dlt Message Header shall be assembled before

33 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Channel specific buffer from the context of the [Dlt\\_TxFunction](#page-64-3) function.c*()*

from the [Dlt\\_SendLogMessage](#page-46-5) and [Dlt\\_SendTraceMessage](#page-45-2) API call.c*()*

higher.

[MessageAttributesType](#page-86-4).

This can be done, for instance, with:

int i;

}

....

existence of a meaningful value for the subsequent field.

[Dlt\\_MessageAttributesType](#page-86-4) attributes = { 0 };

const char\*\* tags = attributes->messageTags;

for (i = 0; tags && (tags[i] != NULL); ++i) {

<span id="page-32-0"></span>**7.1.9.8 Sending messages from LogChannel Buffer**

**Note:** The decoupling is done because of the following reasons:

cessed by an asynchronous cyclic BSW entity anyway.

const char\* t = tags[i];

sages, to reduce blocking time.

is needed anyway.

PduR\_DltTransmit is called.c*()*

An implementation might typically read this field with code such as:

**Note:** For details regarding the assembling of the Dlt Message Header, please refer to

<span id="page-33-3"></span>**[SWS\_Dlt\_00675]** dThe Dlt module shall use the PduR\_DltTransmit function to send

<span id="page-33-5"></span>**[SWS\_Dlt\_00677]** dThe Dlt module shall monitor a transmit counter for each Dlt message in a LogChannel specific buffer. Each time it calls PduR\_DltTransmit for a Dlt

<span id="page-33-4"></span>**[SWS\_Dlt\_00676]** dIf the parameter [DltProtocolVersion](#page-96-0) is set to 2 or higher, then the WTGS bit shall be set to true if the value of the messageTags field of the Dlt\_MessageAttributesType value that has been passed to the API [Dlt\\_Send-](#page-57-2)[LogMessageWithAttributes](#page-57-2) or [Dlt\\_SendTraceMessageWithAttributes](#page-58-1) is a

<span id="page-33-2"></span>**[SWS\_Dlt\_00660]** dIf the parameter [DltProtocolVersion](#page-96-0) is set to 2 or higher, and the WTGS bit has been set to true, then the TAGS field shall be written as follows:

1. The NOTG field shall be set to the number of non-NULL pointers contained in the array pointed to by the messageTags field of the [Dlt\\_MessageAttributesType](#page-86-4) value that has been passed to the API [Dlt\\_SendLogMessageWithAttributes](#page-57-2) or

2. The strings pointed to by the messageTags array entries shall be written according

<span id="page-33-6"></span>**[SWS\_Dlt\_00678]** dThe UEH bit shall be set to 1 if at least one of the parameters [DltUseVerboseMode](#page-105-0) or [DltUseExtHeaderInNonVerbMode](#page-104-1) is set to TRUE. Oth-

<span id="page-33-7"></span>**[SWS\_Dlt\_00679]** dThe MSBF bit shall be set to 1 if the current platform is BIGEN-

<span id="page-33-8"></span>**[SWS\_Dlt\_00680]** dThe MSBF bit shall be set to 0 if the current platform is LITTLEEN-

<span id="page-33-9"></span>**[SWS\_Dlt\_00681]** dThe WEID bit shall be set to 1 if the parameter [Dlt-](#page-103-1)

<span id="page-33-10"></span>**[SWS\_Dlt\_00682]** dThe WSID bit shall be set to 1 if the parameter [DltHeaderUs-](#page-104-2)

34 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[HeaderUseEcuId](#page-103-1) is set to TRUE. Else, the WEID bit shall be set to 0.c*()*

[eSessionID](#page-104-2) is set to TRUE. Else, the WSID bit shall be set to 0.c*()*

the Dlt message with the configured [DltTxPduId](#page-119-1).c*()*

<span id="page-33-0"></span>**7.1.9.9 Create Dlt message header**

[Dlt\\_SendTraceMessageWithAttributes](#page-58-1).

Otherwise, the TAGS field shall be omitted.c*()*

to the rules defined by PRS\_Dlt\_01031.

<span id="page-33-1"></span>**7.1.9.9.1 Assembling the Dlt Header**

erwise, the UEH bit shall be set to 0.c*()*

DIAN.c*()*

DIAN.c*()*

message in the buffer, it shall increment the transmit counter.c*()*

non-NULL pointer. Otherwise, the WTGS bit shall be set to false.c*()*

the next section.

<span id="page-34-1"></span>**[SWS\_Dlt\_00683]** dThe WTMS bit shall be set to 1 if the parameter [DltHeaderUse-](#page-104-0)

<span id="page-34-3"></span>**[SWS\_Dlt\_00685]** dThe MCNT field shall be set to the stored value of this Dlt message

<span id="page-34-4"></span>**[SWS\_Dlt\_00686]** dThe optional ECU field shall only exist if [DltHeaderUseEcuId](#page-103-1) is

<span id="page-34-5"></span>**[SWS\_Dlt\_00687]** dThe optional ECU field shall be set to the value configured in [DltEcuIdValue](#page-107-2). If the configured ECU IDis shorter than 4 byte, the remaining bytes

<span id="page-34-6"></span>**[SWS\_Dlt\_00688]** dThe optional SEID field shall be set to the value configured via [DltSwcSessionId](#page-99-1) and shall only exist if [DltHeaderUseSessionID](#page-104-2) is set to TRUE.c

<span id="page-34-7"></span>**[SWS\_Dlt\_00689]** dThe optional TMSP field shall contain the derived timestamp if

<span id="page-34-8"></span>**[SWS\_Dlt\_00690]** dThe LEN field shall be set to the overall length of the finally assembled Dlt Data Message, which shall be the sum of the length of the Header, the length

<span id="page-34-12"></span>**[SWS\_Dlt\_00784]** dIf the parameter [DltProtocolVersion](#page-96-0) is set to 2 or higher, then the WPVL bit shall be set to the value of the [withPrivacyLevel](#page-86-5) field of the [Dlt\\_MessageAttributesType](#page-86-4) value that has been passed to the API [Dlt\\_SendLogMessageWithAttributes](#page-57-2) or [Dlt\\_SendTraceMessageWith-](#page-58-1)

<span id="page-34-13"></span>**[SWS\_Dlt\_00785]** dIf the parameter [DltProtocolVersion](#page-96-0) is set to 2 or higher, and the WPVL bit has been set to TRUE, then the PRLV field shall be set to the value of the [privacyLevel](#page-86-6) field of the [Dlt\\_MessageAttributesType](#page-86-4) value that has been passed to the API [Dlt\\_SendLogMessageWithAttributes](#page-57-2) or [Dlt\\_Send-](#page-58-1)[TraceMessageWithAttributes](#page-58-1). Otherwise, the PRLV field shall be omitted.c*()*

<span id="page-34-9"></span>**[SWS\_Dlt\_00691]** dIf the parameter [DltUseExtHeaderInNonVerbMode](#page-104-1) is set to

<span id="page-34-10"></span>**[SWS\_Dlt\_00692]** dThe VERB bit shall be set to '1 'if the parameter [DltUseVer-](#page-105-0)

<span id="page-34-11"></span>**[SWS\_Dlt\_00693]** dThe MSTP field shall be set to 0x0 if the Dlt message has to be

35 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

TRUE, the Dlt Extended Header has to be generated for Dlt Data Messages:c*()*

[Timestamp](#page-104-0) is set to TRUE. Else, the WSID bit shall be set to 0.c*()*

<span id="page-34-2"></span>**[SWS\_Dlt\_00684]** dThe VERS bits shall always be set to 001.c*()*

of the optional Extended Header, and the length of the Payload.c*()*

[Attributes](#page-58-1). Otherwise, the WPVL bit shall be set to FALSE.c*()*

[boseMode](#page-105-0) is set to TRUE. Else, the VERB bit shall be set to 0.c*()*

assembled due to the API call [Dlt\\_SendLogMessage](#page-46-5).c*()*

<span id="page-34-0"></span>**7.1.9.9.2 Assembling the Dlt Extended Header**

when it is copied to the LogChannel's buffer.c*()*

[DltHeaderUseTimestamp](#page-104-0) is set to TRUE.c*()*

set to TRUE.c*()*

*()*

shall be set to 0x00.c*()*

<span id="page-35-3"></span>**[SWS\_Dlt\_00694]** dThe MSTP field shall be set to 0x1 if the Dlt message has to be

<span id="page-35-4"></span>**[SWS\_Dlt\_00695]** dThe MTIN field shall be set accordingly to the Dlt\_MessageLogInfo

<span id="page-35-5"></span>**[SWS\_Dlt\_00696]** dThe MTIN field shall be set accordingly to the Dlt\_MessageTrace InfoType value, which has been passed by the API [Dlt\\_SendTraceMessage](#page-45-2).c*()*

<span id="page-35-6"></span>**[SWS\_Dlt\_00697]** dA Dlt message, for which PduR\_DltTransmit has been called, shall

• A negative TX confirmation for this [DltTxPduId](#page-119-1) has been received and the transmit counter of the Dlt message is greater than the configured [DltLogChan-](#page-115-0)

The Dlt module can receive Dlt commands via the Rx Data Path and/or via dedicated

<span id="page-35-7"></span>**[SWS\_Dlt\_00698]** dThe Dlt module shall ignore all received Dlt control messages via the Rx Data Path in case the parameter [DltGeneralRxDataPathSupport](#page-94-2) is set to

**Note:** In case the Rx Data Path is disabled, the Dlt client can be controlled via the

<span id="page-35-8"></span>**[SWS\_Dlt\_00699]** dIf [DltGeneralRxDataPathSupport](#page-94-2) is set to TRUE, the Dlt mod-

<span id="page-35-9"></span>**[SWS\_Dlt\_00700]** dIf a received Dlt command has been executed successfully, OK

<span id="page-35-10"></span>**[SWS\_Dlt\_00701]** dIf the Dlt command [Dlt\\_SetLogLevel](#page-49-4) is requested, the new Log Level shall be stored for the received tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcCon-](#page-102-1)

36 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

API calls (see [8\)](#page-42-0). These Dlt commands can be used to control the Dlt module.

Typ value, which has been passed by the API [Dlt\\_SendLogMessage](#page-46-5).c*()*

be removed from the LogChannel specific buffer in the following cases:

• A positive TX confirmation for this TxPduId has been received, or

assembled due to the API call [Dlt\\_SendTraceMessage](#page-45-2).c*()*

<span id="page-35-0"></span>**7.1.9.10 Removing messages from LogChannel buffer**

• PduR\_DltTransmit has returned with E\_NOT\_OK,

[nelMaxNumOfRetries](#page-115-0).

<span id="page-35-1"></span>**7.1.10 Receiving of Dlt commands**

optional control APIs defined in [8.](#page-42-0)

ule shall process received Dlt control messages.c*()*

c*()*

FALSE.c*()*

shall be returned.c*()*

[textId](#page-102-1).c*()*

<span id="page-35-2"></span>**7.1.10.1 SetLogLevel**

<span id="page-36-4"></span>**[SWS\_Dlt\_00702]** dIf the Dlt command [Dlt\\_SetLogLevel](#page-49-4) is requested, but the received tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) is unknown, the Dlt

<span id="page-36-5"></span>**[SWS\_Dlt\_00703]** dIf the Dlt command [Dlt\\_SetTraceStatus](#page-49-5) is requested, the new trace status shall be stored for the received tuple of [DltSwcApplicationId](#page-101-1)[/](#page-102-1)

<span id="page-36-6"></span>**[SWS\_Dlt\_00704]** dIf the Dlt command [Dlt\\_SetTraceStatus](#page-49-5) is requested, but the addressed tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) is unknown, the Dlt

<span id="page-36-7"></span>**[SWS\_Dlt\_00705]** dIf the Dlt command [Dlt\\_GetLogInfo](#page-50-2) is requested, the requested

<span id="page-36-8"></span>**[SWS\_Dlt\_00706]** dIf the Dlt command [Dlt\\_GetLogInfo](#page-50-2) is requested, but the addressed tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) is unknown, the Dlt

<span id="page-36-9"></span>**[SWS\_Dlt\_00708]** dIf the Dlt command [Dlt\\_GetDefaultLogLevel](#page-50-4) is requested, the

<span id="page-36-10"></span>**[SWS\_Dlt\_00709]** dIf the Dlt command [Dlt\\_StoreConfiguration](#page-51-1) is requested and the configuration parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, the following

• Call NvM\_WriteBlock to store the current configuration of the LogChannelAs-

**–** If NvM\_WriteBlock returned with E\_OK, the Dlt command [Dlt\\_Store-](#page-51-1)

**–** If NvM\_WriteBlock returned with something else than E\_OK, the Dlt command [Dlt\\_StoreConfiguration](#page-51-1) shall return with [DLT\\_E\\_ERROR](#page-67-4).

37 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

current value of the parameter [DltDefaultLogLevel](#page-107-3) shall be returned.c*()*

signment, LogChannelThreshold, and the LogLevelFilter.

[Configuration](#page-51-1) shall return with [E\\_OK](#page-67-5).

command shall be answered with [DLT\\_E\\_ERROR](#page-67-4).c*()*

command shall be answered with [DLT\\_E\\_ERROR](#page-67-4).c*()*

command shall be answered with [DLT\\_E\\_ERROR](#page-67-4).c*()*

<span id="page-36-0"></span>**7.1.10.2 SetTraceStatus**

[DltSwcContextId](#page-102-1).c*()*

<span id="page-36-1"></span>**7.1.10.3 GetLogInfo**

[logInfo](#page-80-4) shall be returned.c*()*

<span id="page-36-2"></span>**7.1.10.4 GetDefaultLogLevel**

<span id="page-36-3"></span>**7.1.10.5 StoreConfiguration**

steps shall be performed:

c*()*

<span id="page-37-1"></span>**[SWS\_Dlt\_00710]** dIf the Dlt command [Dlt\\_StoreConfiguration](#page-51-1) is requested and the configuration parameter [DltGeneralNvRAMSupport](#page-93-1) is set to FALSE, the Dlt command [Dlt\\_StoreConfiguration](#page-51-1) shall return [DLT\\_E\\_NOT\\_SUPPORTED](#page-67-3).c*()*

<span id="page-37-2"></span>**[SWS\_Dlt\_00711]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-52-2) is requested and if the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to FALSE, reset the following

<span id="page-37-3"></span>**[SWS\_Dlt\_00712]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-52-2) is requested and if the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, delete the stored configuration of the NvM by calling NvM\_EraseNvBlock and reset the following run-

<span id="page-37-4"></span>**[SWS\_Dlt\_00713]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-52-2) is requested and if the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to FALSE, [E\\_OK](#page-67-5) shall be returned if the Dlt module reset the current configuration values to the default configura-

<span id="page-37-5"></span>**[SWS\_Dlt\_00714]** dIf the Dlt command [Dlt\\_ResetToFactoryDefault](#page-52-2) is requested and the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, response with "ER-

• if the Dlt module could not reset the current configuration to the static default

38 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

• if the stored configuration of the NvM could not be deleted.

time parameters to the values stored in the Dlt module's static configuration:

runtime parameters to the values stored in the Dlt module's static configuration:

<span id="page-37-0"></span>**7.1.10.6 ResetToFactoryDefault**

• [DltDefaultLogLevel](#page-107-3)

• [DltDefaultLogLevel](#page-107-3)

• [DltDefaultTraceStatus](#page-111-2)

• [DltLogChannelThreshold](#page-115-1)

• [DltDefaultLogChannelRef](#page-112-1)

• [DltThreshold](#page-109-2)

tion successfully.c*()*

configuration or

• [DltDefaultTraceStatus](#page-111-2)

• [DltLogChannelThreshold](#page-115-1)

• [DltDefaultLogChannelRef](#page-112-1)

• [DltThreshold](#page-109-2)

c*()*

c*()*

ROR"

<span id="page-38-11"></span>**[SWS\_Dlt\_00775]** dIf the Dlt command [Dlt\\_SetMessageFiltering](#page-52-3) is requested, all the Dlt filters shall be enabled/disabled as requested, and the Dlt command shall be

<span id="page-38-6"></span>**[SWS\_Dlt\_00715]** dIf the Dlt command [Dlt\\_SetDefaultLogLevel](#page-53-2) is requested, the parameter [DltDefaultLogLevel](#page-107-3) shall be updated to the received [newLogLevel.](#page-83-5)c*()*

<span id="page-38-7"></span>**[SWS\_Dlt\_00716]** dIf the Dlt command [Dlt\\_SetDefaultTraceStatus](#page-53-3) is requested, the parameter [DltDefaultTraceStatus](#page-111-2) shall be updated to the received

<span id="page-38-8"></span>**[SWS\_Dlt\_00717]** dIf the Dlt command [Dlt\\_GetDefaultTraceStatus](#page-54-2) is requested, the current value of the parameter [DltDefaultTraceStatus](#page-111-2) shall be re-

<span id="page-38-9"></span>**[SWS\_Dlt\_00718]** dIf the Dlt command [Dlt\\_GetLogChannelNames](#page-54-3) is requested, the number of configured LogChannels and requested number of LogChannel names

<span id="page-38-10"></span>**[SWS\_Dlt\_00719]** dIf the Dlt Command [Dlt\\_GetTraceStatus](#page-55-2) is requested, the TraceStatus shall be returned for the received tuple of [DltSwcApplicationId](#page-101-1)[/](#page-102-1)

39 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

given by the parameter DltLogChannelName shall be returned.c*()*

answered with [E\\_OK](#page-67-5). Disabled filters will allow all messages to pass.c*()*

c*()*

<span id="page-38-0"></span>**7.1.10.7 SetMessageFiltering**

<span id="page-38-1"></span>**7.1.10.8 SetDefaultLogLevel**

<span id="page-38-2"></span>**7.1.10.9 SetDefaultTraceStatus**

<span id="page-38-3"></span>**7.1.10.10 GetDefaultTraceStatus**

<span id="page-38-4"></span>**7.1.10.11 GetLogChannelNames**

<span id="page-38-5"></span>**7.1.10.12 GetTraceStatus**

[DltSwcContextId](#page-102-1).c*()*

new TraceStatus.c*()*

turned.c*()*

<span id="page-39-0"></span>**7.1.10.13 SetLogChannelAssignment**

<span id="page-39-1"></span>**7.1.10.14 SetLogChannelThreshold**

mand shall return [DLT\\_E\\_ERROR](#page-67-4).c*()*

<span id="page-39-2"></span>**7.1.10.15 GetLogChannelThreshold**

shall return [DLT\\_E\\_ERROR](#page-67-4).c*()*

*()*

value received by the parameter newThreshold.c*()*

<span id="page-39-3"></span>**[SWS\_Dlt\_00720]** dIf the Dlt command [Dlt\\_SetLogChannelAssignment](#page-55-3) is requested with parameter [addRemoveOp](#page-71-0) set to [DLT\\_ASSIGN\\_ADD](#page-85-2), add the tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) to the LogChannel with the name provided by the parameter logChannelName. The Dlt command shall return [E\\_OK](#page-67-5) even if

<span id="page-39-4"></span>**[SWS\_Dlt\_00721]** dIf the Dlt command [Dlt\\_SetLogChannelAssignment](#page-55-3) is requested with parameter [addRemoveOp](#page-71-0) set to [DLT\\_ASSIGN\\_REMOVE](#page-85-3), remove the tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) from the LogChannel with the name provided by the parameter logChannelName. The Dlt command shall return [E\\_OK](#page-67-5) even

**Note:** If a tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) is not assigned explicitly to any specific LogChannel (any more), the mandatory default LogChannel (see

<span id="page-39-5"></span>**[SWS\_Dlt\_00722]** dIf the Dlt command [Dlt\\_SetLogChannelAssignment](#page-55-3) is requested with an unknown tuple of [DltSwcApplicationId](#page-101-1)/[DltSwcContextId](#page-102-1) or

<span id="page-39-6"></span>**[SWS\_Dlt\_00723]** dIf the Dlt command [Dlt\\_SetLogChannelThreshold](#page-56-1) is requested, the LogChannelThreshold of the addressed LogChannel shall be set to the

<span id="page-39-7"></span>**[SWS\_Dlt\_00724]** dIf the Dlt command [Dlt\\_SetLogChannelThreshold](#page-56-1) is requested and the logChannelName and/or the newThreshold is unknown, the Dlt com-

<span id="page-39-8"></span>**[SWS\_Dlt\_00725]** dIf the Dlt command [Dlt\\_GetLogChannelThreshold](#page-57-3) is requested, the LogChannelThreshold of the addressed LogChannel shall be returned.c

<span id="page-39-9"></span>**[SWS\_Dlt\_00726]** dIf the Dlt command [Dlt\\_GetLogChannelThreshold](#page-57-3) is requested and the logChannelName or the newThreshold is unknown, the Dlt command

40 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

an unknown LogChannel name, the Dlt command shall return [DLT\\_E\\_ERROR](#page-67-4).c*()*

the tuple was already assigned to the requested LogChannel before.c*()*

if the tuple was not assigned to the requested LogChannel before.c*()*

[DltDefaultLogChannelRef](#page-112-1)) will be used for transmission.

Typically, the Dlt module receives Dlt commands generated by a Dlt logging tool, which are answered by the Dlt module. Only two Dlt commands are triggered for sending by

• [Dlt\\_GetLogInfo](#page-50-2) (only in case one or more SW-Cs register/unregister them-

The buffer overflow notification is used to inform the Dlt Logging tool about the loss of Dlt messages. The amount of BufferOverflowNotifications on the bus can be limited/ de-bounced by configuration. This notification contains a counter which indicates the

<span id="page-40-5"></span>**[SWS\_Dlt\_00776]** dIf the Dlt module detects a buffer overflow, it shall send a Dlt command BufferOverflowNotification cyclically (see [DltLogChannelBuffer-](#page-114-1)

<span id="page-40-6"></span>**[SWS\_Dlt\_00777]** dThe parameter overflowCounter of the Dlt control message "Buffer OverflowNotification" shall be set to the number of lost Dlt messages since the last

Section "Error Handling" of the document [\[5\]](#page-11-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API service called with wrong parameter DLT\_E\_PARAM 0x01 Null pointer has been passed as an argument DLT\_E\_PARAM\_POINTER 0x02 Initialization failed DLT\_E\_INIT\_FAILED 0x03 Registration failed DLT\_E\_REGISTRATION 0x04

41 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-40-4"></span>**[SWS\_Dlt\_00727] Definiton of development errors in module Dlt** d

• BufferOverflowNotification (in case of a buffer overflow)

amount of lost Dlt messages since the last BufferOverflowNotification.

[OverflowTimer](#page-114-1)) as long as the buffer is still full.c*()*

transmission of the "BufferOverflowNotification".c*()*

<span id="page-40-2"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-40-3"></span>**7.2.1 Development Errors**

BSW modules.

<span id="page-40-0"></span>**7.1.11 Sending of Dlt commands**

<span id="page-40-1"></span>**7.1.11.1 BufferOverflowNotification**

the Dlt module itself:

selves)

DLT\_E\_DEPRECATED\_PARAMETER 0x06

c*()*

c*()*

<span id="page-41-0"></span>**7.2.2 Runtime Errors**

A deprecated parameter with a value different to 0

for a Dlt command has been received

<span id="page-41-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-41-2"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-41-3"></span>**7.2.5 Extended Production Errors**

There are no extended production errors.

<span id="page-41-4"></span>**[SWS\_Dlt\_00728] Definiton of runtime errors in module Dlt** d

*Type of error Related error code Error value* Message could not be sent DLT\_E\_SKIPPED\_TRANSMISSION 0x05

42 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Multiple Control Requests at the same time DLT\_E\_MULTIPLE\_REQUESTS 0x07

<span id="page-42-0"></span>**8 API specification**

In this section all types imported from the following modules are listed:

<span id="page-42-6"></span>**[SWS\_Dlt\_91009] Definition of imported datatypes of module Dlt** d

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Gpt.h Gpt\_ValueType

Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

StbM.h StbM\_VirtualLocalTimeType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampExtendedType (obsolete)

*Comment* The content of the initialization data structure is implementation

specific

43 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* This is the type of the data structure containing the initialization data for Dlt.

*Module Header File Imported Type*

Gpt Gpt.h Gpt\_ChannelType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-42-4"></span>**[SWS\_Dlt\_00437] Definition of datatype Dlt\_ConfigType** d

<span id="page-42-5"></span>implementation specific *Type* –

<span id="page-42-1"></span>**8.1 Imported types**

ComStack\_Types

StbM

c*()*

*Elements*

<span id="page-42-2"></span>**8.2 Type definitions**

*Name* Dlt\_ConfigType *Kind* Structure

<span id="page-42-3"></span>**8.2.1 Dlt\_ConfigType**

*Available via* Dlt.h

c*[\(SRS\\_BSW\\_00414\)](#page-16-0)*

bus (like CAN, FlexRay)

between Dlt module and external client.

<span id="page-43-0"></span>**8.2.2 Dlt\_MessageType**

*Available via* Dlt.h

<span id="page-43-1"></span>**8.2.3 Dlt\_MessageIDType**

*Size* 4 Elements

*Kind* Enumeration

*Available via* Dlt.h

*Available via* Dlt.h

*Range*

c*()*

c*()*

*Range*

c*()*

*Name* Dlt\_MessageType *Kind* Enumeration

<span id="page-43-4"></span>**[SWS\_Dlt\_00224] Definition of datatype Dlt\_MessageType** d

*Description* This type describes the type of the message.

*Name* Dlt\_MessageIDType (OBSOLETE)

<span id="page-43-2"></span>**8.2.4 Dlt\_MessageNetworkTraceInfoType**

*Name* Dlt\_MessageNetworkTraceInfoType

DLT\_NW\_TRACE\_ FLEXRAY

DLT\_NW\_TRACE\_ ETHERNET

*Description* This type describes transported type of a Dlt BUSMESSAGE.

*Kind* Array *Element type* uint8

**Tags:** atp.Status=OBSOLETE

<span id="page-43-3"></span>DLT\_TYPE\_LOG 0x00 A log message DLT\_TYPE\_APP\_TRACE 0x01 A trace message

<span id="page-43-5"></span>**[SWS\_Dlt\_00228]**{OBSOLETE} **Definition of datatype Dlt\_MessageIDType** d

*Description* Contains the unique MessageId for a message. This is only relevant in non-verbose mode.

<span id="page-43-6"></span>**[SWS\_Dlt\_00233] Definition of datatype Dlt\_MessageNetworkTraceInfoType** d

DLT\_NW\_TRACE\_IPC 0x01 Inter process communication

0x03 Flexray communication

0x05 Ethernet communication

DLT\_NW\_TRACE\_CAN 0x02 CAN communication

DLT\_NW\_TRACE\_MOST 0x04 MOST communication

DLT\_NW\_TRACE\_SOMEIP 0x06 SOME/IP communication

44 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

DLT\_TYPE\_NW\_TRACE 0x02 A message forwarded from a communication

DLT\_TYPE\_CONTROL 0x03 A message for internal use/control sent

<span id="page-44-0"></span>**8.3 Function definitions**

*Service Name* Dlt\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

Dlt\_Init function.c*[\(RS\\_LT\\_00039\)](#page-15-7)*

*Service Name* Dlt\_GetVersionInfo

*Syntax* void Dlt\_GetVersionInfo (

)

<span id="page-44-2"></span>**8.3.2 Dlt\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Dlt\_Init (

)

<span id="page-44-1"></span>**8.3.1 Dlt\_Init**

This is a list of functions provided for upper layer modules.

<span id="page-44-4"></span>**[SWS\_Dlt\_00239] Definition of API function Dlt\_Init** d

<span id="page-44-6"></span>[const Dlt\\_ConfigType\\*](#page-42-5) config

*Parameters (in)* config Pointer to a DLT configuration structure

<span id="page-44-5"></span>**[SWS\_Dlt\_00271] Definition of API function Dlt\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

5

45 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*[SRS\\_BSW\\_00407,](#page-16-1) [SRS\\_BSW\\_00358,](#page-15-12) [SRS\\_BSW\\_00414\)](#page-16-0)*

*Description* Dlt is using the NVRamManager and is to be initialized very late in the ECU startup phase. The Dlt\_Init() function should be called after the NVRamManager is initialized.

c*[\(SRS\\_BSW\\_00344,](#page-15-8) [SRS\\_BSW\\_00404,](#page-15-9) [SRS\\_BSW\\_00405,](#page-15-10) [SRS\\_BSW\\_00101,](#page-15-11)*

<span id="page-44-3"></span>**[SWS\_Dlt\_00453]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, the Dlt module shall use the API NvM\_ReadBlock of the NVRAM module for restoring the values from persistent storage for the variables required by [\[SWS\\_Dlt\\_00239\]](#page-44-4) in the

4

<span id="page-45-1"></span>**[SWS\_Dlt\_00243] Definition of API function Dlt\_SendTraceMessage** d

<span id="page-45-2"></span>[Dlt\\_SessionIDType](#page-80-3) sessionId,

*Return value* Std\_ReturnType E\_OK: The required operation succeeded.

components to trace parameters.

const uint8\* traceData, uint16 traceDataLength

[const Dlt\\_MessageTraceInfoType\\*](#page-84-2) traceInfo,

message.

sent.

traceDataLength Length of the data buffer traceData

unknown.

46 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* The service represents the interface to be used by basic software modules or by software

sessionId Number of the module (Module ID within BSW, Port defined argument value within SW-C) traceInfo Structure containing the relevant information for filtering the

traceData Buffer containing the parameters to be traced. The contents of

assigned LogChannels.

this pointer represents the payload of the Trace Message to be

DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all

DLT\_E\_NO\_BUFFER: Not enough buffer available, the Dlt message cannot be buffered for at least one LogChannel. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

*Description* Returns the version information of this module.

*Syntax* Std\_ReturnType Dlt\_SendTraceMessage (

*Available via* Dlt.h

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c*[\(RS\\_LT\\_00003\)](#page-15-14)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-45-0"></span>**8.3.3 Dlt\_SendTraceMessage**

*Service Name* Dlt\_SendTraceMessage

)

c*[\(SRS\\_BSW\\_00402\)](#page-15-13)*

<span id="page-46-0"></span>**8.3.4 Dlt\_SendLogMessage**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

<span id="page-46-1"></span>**8.3.5 Dlt\_RegisterContext**

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Service Name* Dlt\_RegisterContext

)

c*[\(RS\\_LT\\_00003\)](#page-15-14)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_SendLogMessage

)

*Syntax* Std\_ReturnType Dlt\_SendLogMessage (

<span id="page-46-2"></span>**[SWS\_Dlt\_00241] Definition of API function Dlt\_SendLogMessage** d

<span id="page-46-5"></span>[Dlt\\_SessionIDType](#page-80-3) sessionId,

const uint8\* logData, uint16 logDataLength

[const Dlt\\_MessageLogInfoType\\*](#page-82-2) logInfo,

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

*Description* The service represents the interface to be used by basic software modules or by software

sent.

logDataLength Length of the data buffer logData.

*Return value* Std\_ReturnType DLT\_OK: The required operation succeeded.

component to send Log Messages.

<span id="page-46-3"></span>**[SWS\_Dlt\_00245] Definition of API function Dlt\_RegisterContext** d

<span id="page-46-4"></span>[Dlt\\_SessionIDType](#page-80-3) sessionId, [Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId, const uint8\* appDescription,

const uint8\* contextDescription,

5

47 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Syntax* Std\_ReturnType Dlt\_RegisterContext (

uint8 appDescLen,

uint8 contextDescLen

4

appId the ApplicationId contextId the ContextId

*Return value* Std\_ReturnType E\_OK: The required operation succeeded.

<span id="page-47-1"></span>**[SWS\_Dlt\_00769] Definition of API function Dlt\_UnregisterContext** d

<span id="page-47-2"></span>[Dlt\\_SessionIDType](#page-80-3) sessionId, [Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId

appId the ApplicationId

5

48 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

contextId the ContextId

*Syntax* Std\_ReturnType Dlt\_UnregisterContext (

<span id="page-47-3"></span>sessionId number of the module (Module ID within BSW, Port defined argument value within SW-C)

appDescription Points to description string for the provided ApplicationId. At

contextDescLen The length of the description string (number of characters of

description string).

has already registered.

software component for a specific context. If a ContextId is being registered for an already registered ApplicationId then appDescription can be NULL and len\_appDescription zero.

sessionId number of the module (Module ID within BSW, Port defined argument value within SW-C)

unknown. *Description* The service has to be called when a software module wants to use services offered by DLT

maximum 255 characters are interpreted. appDescLen The length of the description for the ApplicationId string (number of characters of description string). contextDescription Points to description string for the provided context. At maximum 255 characters are interpreted.

DLT\_E\_CONTEXT\_ALREADY\_REG: The software module context

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-47-0"></span>**8.3.6 Dlt\_UnregisterContext**

*Service Name* Dlt\_UnregisterContext

)

c*[\(RS\\_LT\\_00033\)](#page-15-2)*

*Parameters (in)*

DLT\_E\_CONTEXT\_NOT\_YET\_REG: The software module context

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

4

unknown.

has not registered before.

*Return value* Std\_ReturnType E\_OK: The required operation succeeded.

*Description* The service has to be called when a software module is going to be stopped.

<span id="page-48-1"></span>**[SWS\_Dlt\_00432] Definition of API function Dlt\_DetForwardErrorTrace** d

moduleId Module ID of calling module.

instanceId The identifier of the index based instance of a module, starting

apiId ID of API service in which error is detected (defined in SWS of

errorId ID of detected development error (defined in SWS of calling

as the instanceId.

calling module)

module).

49 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

from 0. If the module is a single instance module it shall pass 0

*Available via* Dlt.h

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt\_Det.h

c*[\(RS\\_LT\\_00006\)](#page-15-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-48-0"></span>**8.3.7 Dlt\_DetForwardErrorTrace**

*Service Name* Dlt\_DetForwardErrorTrace

)

*Syntax* void Dlt\_DetForwardErrorTrace (

*Description* Service to forward error reports from Det to Dlt.

<span id="page-48-2"></span>uint16 moduleId, uint8 instanceId, uint8 apiId, uint8 errorId

c*[\(RS\\_LT\\_00033\)](#page-15-2)*

<span id="page-49-0"></span>**8.3.8 Dlt\_SetLogLevel**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

<span id="page-49-1"></span>**8.3.9 Dlt\_SetTraceStatus**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c*[\(RS\\_LT\\_00004,](#page-15-15) [RS\\_LT\\_00038\)](#page-15-16)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(RS\\_LT\\_00004,](#page-15-15) [RS\\_LT\\_00038\)](#page-15-16)*

*Service Name* Dlt\_SetTraceStatus

)

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_SetLogLevel

<span id="page-49-2"></span>**[SWS\_Dlt\_00252] Definition of API function Dlt\_SetLogLevel** d

<span id="page-49-4"></span>[Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId, [Dlt\\_MessageLogLevelType](#page-83-5) newLogLevel

appId ID of the SW-C contextId ID of the context

<span id="page-49-3"></span>**[SWS\_Dlt\_00254] Definition of API function Dlt\_SetTraceStatus** d

<span id="page-49-5"></span>[Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId, boolean newTraceStatus

appId ID of the SW-C contextId ID of the context

newTraceStatus New trace status

*Description* The service Dlt\_SetTraceStatus sets the trace status for a specific tuple of ApplicationID and

50 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Return value* Std\_ReturnType E\_OK: No error occurred

*Syntax* Std\_ReturnType Dlt\_SetTraceStatus (

*Return value* Std\_ReturnType E\_OK: No error occurred

ContextID.

newLogLevel new log level to set

*Description* This service is used to change the LogLevel for the given tuple of ApplicationID/ContextID.

E\_NOT\_OK: LogLevel could not be changed

E\_NOT\_OK: Trace status could not be changed

*Syntax* Std\_ReturnType Dlt\_SetLogLevel (

)

<span id="page-50-0"></span>**8.3.10 Dlt\_GetLogInfo**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* Dlt.h

*Service ID [hex]* 0x18

*Parameters (in)* None *Parameters (inout)* None

*Available via* Dlt.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-50-1"></span>**8.3.11 Dlt\_GetDefaultLogLevel**

*Service Name* Dlt\_GetDefaultLogLevel

)

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Dlt\_GetLogInfo

<span id="page-50-5"></span>**[SWS\_Dlt\_00732] Definition of API function Dlt\_GetLogInfo** d

[Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId,

options Used to filter the response in respect to the ApplicationId, Context Id and Trace Status information

E\_NOT\_OK: LogInfo could not be returned

E\_NOT\_OK: The default LogLevel could not be returned

appId Representation of the ApplicationId

<span id="page-50-3"></span>logInfo Details about the returned Application IDs

contextId Representation of the ContextId

*Description* Called to request information about registered ApplicationIds, their ContextIds and the

<span id="page-50-6"></span>**[SWS\_Dlt\_00733] Definition of API function Dlt\_GetDefaultLogLevel** d

<span id="page-50-4"></span>[Dlt\\_MessageLogLevelType\\*](#page-83-5) defaultLogLevel

*Description* Returns the Default Log Level currently used by the Dlt module. The returned Log Level might

51 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[Dlt\\_LogInfoType\\*](#page-80-4) logInfo

*Syntax* Std\_ReturnType Dlt\_GetLogInfo (

)

*Parameters (out)* status –

<span id="page-50-2"></span>uint8 options,

uint8\* status,

*Return value* Std\_ReturnType E\_OK: No error occurred

corresponding log level.

*Syntax* Std\_ReturnType Dlt\_GetDefaultLogLevel (

*Parameters (out)* defaultLogLevel Returns the stored LogLevel setting

differ from the one which is stored non volatile.

*Return value* Std\_ReturnType E\_OK: No error occurred

E\_NOT\_OK: The configuration could not be stored DLT\_E\_NOT\_SUPPORTED: Service is not supported

<span id="page-51-3"></span>**[SWS\_Dlt\_00734]** dA call to Dlt\_GetDefaultLogLevel shall return with E\_OK if the Dlt

<span id="page-51-4"></span>**[SWS\_Dlt\_00735]** dA call to Dlt\_GetDefaultLogLevel shall return with E\_NOT\_OK if the Dlt module cannot provide the current value of the parameter [DltDefault-](#page-107-3)

*Description* Copies the current Dlt configuration to NvRAM by calling NvM\_WriteBlock(). No return value

<span id="page-51-6"></span>**[SWS\_Dlt\_00737]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to FALSE, a call to [Dlt\\_StoreConfiguration](#page-51-1) shall return with DLT\_NOT\_SUPPORTED.c*()*

<span id="page-51-2"></span>**[SWS\_Dlt\_00729]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, a call to [Dlt\\_StoreConfiguration](#page-51-1) shall return with [DLT\\_E\\_ERROR](#page-67-4) in case the call to

<span id="page-51-7"></span>**[SWS\_Dlt\_00738]** dIf the parameter [DltGeneralNvRAMSupport](#page-93-1) is set to TRUE, a call to [Dlt\\_StoreConfiguration](#page-51-1) shall return with DLT\_OK in case the call to NvM\_

52 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

module provided the current value of the parameter [DltDefaultLogLevel](#page-107-3).c*()*

<span id="page-51-5"></span>**[SWS\_Dlt\_00736] Definition of API function Dlt\_StoreConfiguration** d

*Syntax* Std\_ReturnType Dlt\_StoreConfiguration (

*Return value* Std\_ReturnType E\_OK: No error occurred

expected from NvM\_WriteBlock()

<span id="page-51-1"></span>void )

NvM\_WriteBlock returned with E\_NOT\_OK.c*()*

WriteBlock returned with E\_OK.c*()*

[LogLevel](#page-107-3).c*()*

<span id="page-51-0"></span>**8.3.12 Dlt\_StoreConfiguration**

*Service ID [hex]* 0x1a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Dlt\_StoreConfiguration

E\_NOT\_OK: Configuration has not been reset

E\_NOT\_OK: Setting of message filtering failed

persistently stored default values. If the feature NvMRAM support is enabled, all stored Dlt

<span id="page-52-0"></span>**8.3.13 Dlt\_ResetToFactoryDefault**

*Service Name* Dlt\_ResetToFactoryDefault

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-52-1"></span>**8.3.14 Dlt\_SetMessageFiltering**

*Service Name* Dlt\_SetMessageFiltering

<span id="page-52-3"></span>)

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-52-2"></span>void )

<span id="page-52-4"></span>**[SWS\_Dlt\_00739] Definition of API function Dlt\_ResetToFactoryDefault** d

*Return value* Std\_ReturnType E\_OK: Configuration has been reset successfully

<span id="page-52-5"></span>**[SWS\_Dlt\_00770] Definition of API function Dlt\_SetMessageFiltering** d

*Syntax* Std\_ReturnType Dlt\_SetMessageFiltering ( boolean status

*Return value* Std\_ReturnType E\_OK: No error occurred

messages will pass the filter.

*Description* The service Dlt\_ResetToFactoryDefault sets the LogLevel and TraceStatus back to the

values in the NvM are deleted. No return value expected from NvM

*Parameters (in)* status TRUE: enable message filtering FALSE: disable message filtering

53 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* Switches on/off the message filtering functionality of the Dlt module. If disabled, all the

*Syntax* Std\_ReturnType Dlt\_ResetToFactoryDefault (

E\_NOT\_OK: Default LogLevel could not be set

E\_NOT\_OK: Default Trace Status could not be set

<span id="page-53-0"></span>**8.3.15 Dlt\_SetDefaultLogLevel**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

<span id="page-53-1"></span>**8.3.16 Dlt\_SetDefaultTraceStatus**

*Service Name* Dlt\_SetDefaultTraceStatus

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-53-3"></span>)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_SetDefaultLogLevel

)

<span id="page-53-4"></span>**[SWS\_Dlt\_00740] Definition of API function Dlt\_SetDefaultLogLevel** d

<span id="page-53-2"></span>[Dlt\\_MessageLogLevelType](#page-83-5) newLogLevel

*Description* Called to modify the pass through range for Log Messages for all not explicit set ContextIds.

<span id="page-53-5"></span>**[SWS\_Dlt\_00741]** dIf a call to [Dlt\\_SetDefaultLogLevel](#page-53-2) successfully set the re-

<span id="page-53-6"></span>**[SWS\_Dlt\_00742]** dIf a call to [Dlt\\_SetDefaultLogLevel](#page-53-2) could not set the re-

<span id="page-53-7"></span>**[SWS\_Dlt\_00743] Definition of API function Dlt\_SetDefaultTraceStatus** d

*Syntax* Std\_ReturnType Dlt\_SetDefaultLogLevel (

*Parameters (in)* newLogLevel sets the new filter value

*Return value* Std\_ReturnType E\_OK: No error occurred

quested DefaultLogLevel, it shall return with E\_OK.c*()*

quested DefaultLogLevel, it shall return with E\_NOT\_OK.c*()*

*Syntax* Std\_ReturnType Dlt\_SetDefaultTraceStatus ( boolean newTraceStatus

*Return value* Std\_ReturnType E\_OK: No error occurred

quested new DefaultTraceStatus, it shall return with E\_OK.c*()*

*Parameters (in)* newTraceStatus enabling/disabling of Trace messages

*Description* Called to enable or disable trace messages for all not explicitly set ContextIds.

<span id="page-53-8"></span>**[SWS\_Dlt\_00744]** dIf a call to Dlt\_SetDefaultTraceStatus successfully set the re-

54 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

E\_NOT\_OK: Default Trace Status could not be returned

Return it holds the number of configured LogChannels

list is limited by MaxNumberOfChannels.

<span id="page-54-4"></span>**[SWS\_Dlt\_00745]** dIf a call to Dlt\_SetDefaultTraceStatus could not set the requested

<span id="page-54-6"></span>**[SWS\_Dlt\_00747]** dIf a call to Dlt\_GetDefaultTraceStatus provided the current Default

<span id="page-54-7"></span>**[SWS\_Dlt\_00748]** dIf a call to Dlt\_GetDefaultTraceStatus could not provide the Default

<span id="page-54-8"></span>**[SWS\_Dlt\_00749] Definition of API function Dlt\_GetLogChannelNames** d

[Dlt\\_LogChannelNameInfoType](#page-85-4) logChannelNames

*Parameters (inout)* numberOfLogChannels Contains the number of requested LogChannels names. On

*Parameters (out)* logChannelNames Returns a list of configured LogChannel names. The size of the

5

55 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-54-3"></span>uint8\* numberOfLogChannels,

<span id="page-54-5"></span>**[SWS\_Dlt\_00746] Definition of API function Dlt\_GetDefaultTraceStatus** d

DefaultTraceStatus, it shall return with E\_NOT\_OK.c*()*

*Syntax* Std\_ReturnType Dlt\_GetDefaultTraceStatus ( boolean\* traceStatus

*Parameters (out)* traceStatus current trace status (enabled/disabled)

*Description* Returns the current Trace Status of the addressed LogChannel.

*Return value* Std\_ReturnType E\_OK: No error occurred

<span id="page-54-0"></span>**8.3.17 Dlt\_GetDefaultTraceStatus**

*Service Name* Dlt\_GetDefaultTraceStatus

*Service ID [hex]* 0x19

*Available via* Dlt.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-54-2"></span>)

TraceStatus, it shall return with E\_OK.c*()*

<span id="page-54-1"></span>**8.3.18 Dlt\_GetLogChannelNames**

*Service Name* Dlt\_GetLogChannelNames

)

*Service ID [hex]* 0x17

*Parameters (in)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Dlt\_GetLogChannelNames (

TraceStatus, it shall return with E\_NOT\_OK.c*()*

E\_NOT\_OK: LogChannelNames could not be returned

E\_NOT\_OK: TraceStatus could not be returned

requested amount of LogChannelNames and updates numberOfLogChannels as the outgoing

4

*Description* The caller provides the number of logChannelNames to be returned. The function returns the

information on how many LogChannels are actually configured.

*Return value* Std\_ReturnType E\_OK: No error occurred

<span id="page-55-4"></span>**[SWS\_Dlt\_00750] Definition of API function Dlt\_GetTraceStatus** d

<span id="page-55-2"></span>[Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId,

contextId ContextId

*Description* Returns the current Trace Status for a given tuple ApplicationId/ContextId.

*Parameters (out)* traceStatus current Trace Status of the tuple ApplicationId/ContextId

<span id="page-55-5"></span>**[SWS\_Dlt\_00751] Definition of API function Dlt\_SetLogChannelAssignment** d

[Dlt\\_LogChannelNameType](#page-85-5) logChannelName, [Dlt\\_AssignmentOperation](#page-85-6) addRemoveOp

5

56 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

boolean\* traceStatus

*Syntax* Std\_ReturnType Dlt\_GetTraceStatus (

*Parameters (in)* appId ApplicationId

*Return value* Std\_ReturnType E\_OK: No error occurred

*Syntax* Std\_ReturnType Dlt\_SetLogChannelAssignment (

<span id="page-55-3"></span>[Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId,

*Available via* Dlt.h

<span id="page-55-0"></span>**8.3.19 Dlt\_GetTraceStatus**

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Available via* Dlt.h

*Service ID [hex]* 0x20

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Dlt\_GetTraceStatus

)

<span id="page-55-1"></span>**8.3.20 Dlt\_SetLogChannelAssignment**

*Service Name* Dlt\_SetLogChannelAssignment

)

c*()*

c*()*

4 appId ID of the addressed application / SW-C

logChannelName Name of the addressed LogChannel

*Description* Adds/removes the addressed tuple ApplicationId/ContextId to/from the addressed LogChannel.

<span id="page-56-2"></span>**[SWS\_Dlt\_00752] Definition of API function Dlt\_SetLogChannelThreshold** d

<span id="page-56-1"></span>[Dlt\\_LogChannelNameType](#page-85-5) logChannelName, [Dlt\\_MessageLogLevelType](#page-83-5) newThreshold,

logChannelName Name of the addressed LogChannel

57 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

newTraceStatus TRUE: enable TraceMessages FALSE: disable TraceMessages

E\_NOT\_OK: Setting of LogChannelThreshold failed

newThreshold Threshold for LogMessages

addRemoveOp Operation to add/remove the addressed tuple ApplicationId/

ContextId to/from the addressed LogChannel

E\_NOT\_OK: LogChannel assignment failed

contextId ID of the addressed context

*Return value* Std\_ReturnType E\_OK: No error occurred

*Syntax* Std\_ReturnType Dlt\_SetLogChannelThreshold (

boolean newTraceStatus

*Parameters (in)*

c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-56-0"></span>**8.3.21 Dlt\_SetLogChannelThreshold**

*Service Name* Dlt\_SetLogChannelThreshold

)

*Reentrancy* Reentrant for different LogChannelNames

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Sets the filter threshold for the given LogChannel.

<span id="page-57-0"></span>**8.3.22 Dlt\_GetLogChannelThreshold**

*Service Name* Dlt\_GetLogChannelThreshold

)

*Reentrancy* Reentrant for different LogChannelNames

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* Dlt.h

*Service ID [hex]* 0x81

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

d

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Dlt\_GetLogChannelThreshold (

boolean\* traceStatus

*Parameters (in)* logChannelName Addressed LogChannel name

*Parameters (out)* logChannelThreshold Current LogChannelThreshold

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Returns the filter threshold for the given LogChannel.

<span id="page-57-1"></span>**8.3.23 Dlt\_SendLogMessageWithAttributes**

*Service Name* Dlt\_SendLogMessageWithAttributes

)

*Syntax* Std\_ReturnType Dlt\_SendLogMessageWithAttributes ( [Dlt\\_SessionIDType](#page-80-3) sessionId,

> const uint8\* logData, uint16 logDataLength,

<span id="page-57-4"></span>**[SWS\_Dlt\_00753] Definition of API function Dlt\_GetLogChannelThreshold** d

<span id="page-57-3"></span>[Dlt\\_LogChannelNameType](#page-85-5) logChannelName, [Dlt\\_MessageLogLevelType\\*](#page-83-5) logChannelThreshold,

<span id="page-57-5"></span>**[SWS\_Dlt\_91011] Definition of API function Dlt\_SendLogMessageWithAttributes**

<span id="page-57-2"></span>[const Dlt\\_MessageLogInfoType\\*](#page-82-2) logInfo,

[const Dlt\\_MessageAttributesType\\*](#page-86-4) attributes

message.

attributes Structure containing optional message attributes

sent. logDataLength Length of the data buffer logData.

5

58 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

sessionId For SW-C this is not visible (Port defined argument value), for BSW-modules it is the module number

logInfo Structure containing the relevant information for filtering the

logData Buffer containing the parameters to be logged. The contents of

this pointer represents the payload of the Log Message to be

traceStatus Current TraceStatus. TRUE: TraceMessages enabled. FALSE: TraceMessages disabled.

E\_NOT\_OK: LogChannelThreshold could not be returned

DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all

DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at

4

unknown.

<span id="page-58-2"></span>**[SWS\_Dlt\_91012] Definition of API function Dlt\_SendTraceMessageWithAt-**

<span id="page-58-1"></span>[const Dlt\\_MessageTraceInfoType\\*](#page-84-2) traceInfo,

[const Dlt\\_MessageAttributesType\\*](#page-86-4) attributes

message.

attributes Structure containing optional message attributes

assigned LogChannels

unknown.

59 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* The service represents the interface to be used by basic software modules or by software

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

DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at

*Syntax* Std\_ReturnType Dlt\_SendTraceMessageWithAttributes ( [Dlt\\_SessionIDType](#page-80-3) sessionId,

> const uint8\* traceData, uint16 traceDataLength,

*Description* The service represents the interface to be used by basic software modules or by software component to send Log Messages with attributes.

assigned LogChannels

any assigned LogChannel

*Return value* Std\_ReturnType DLT\_OK: The required operation succeeded.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

*Service ID [hex]* 0x82

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dlt.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-58-0"></span>**8.3.24 Dlt\_SendTraceMessageWithAttributes**

*Service Name* Dlt\_SendTraceMessageWithAttributes

)

c*()*

**tributes** d

*Parameters (in)*

This is a list of functions provided for other modules. The function prototypes of the

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

<span id="page-59-0"></span>**8.4 Callback notifications**

*Service Name* Dlt\_RxIndication

*Syntax* void Dlt\_RxIndication (

)

<span id="page-59-1"></span>**8.4.1 Dlt\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

<span id="page-59-2"></span>**8.4.2 Dlt\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* Dlt\_TriggerTransmit

)

*Syntax* Std\_ReturnType Dlt\_TriggerTransmit (

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

c*()*

*Sync/Async* Synchronous

callback functions shall be provided in the file Dlt\_Cbk.h.

<span id="page-59-3"></span>**[SWS\_Dlt\_00272] Definition of callback function Dlt\_RxIndication** d

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-59-4"></span>**[SWS\_Dlt\_00754] Definition of callback function Dlt\_TriggerTransmit** d

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

5

60 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

data in SduLength.

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-60-2"></span>**[SWS\_Dlt\_00755]** dIf development error detection is enabled for this module, the module shall check all parameters for being valid. If the check fails, the function shall raise

<span id="page-60-1"></span>**[SWS\_Dlt\_00273] Definition of callback function Dlt\_TxConfirmation** d

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

61 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

*Available via* Dlt.h

a development error and return.c*()*

*Service Name* Dlt\_TxConfirmation

*Syntax* void Dlt\_TxConfirmation (

)

<span id="page-60-0"></span>**8.4.3 Dlt\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

c*()*

*Sync/Async* Synchronous

c*()*

<span id="page-61-0"></span>**8.4.4 Dlt\_TpTxConfirmation**

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

<span id="page-61-1"></span>**8.4.5 Dlt\_CopyTxData**

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_CopyTxData

*Syntax* BufReq\_ReturnType Dlt\_CopyTxData ( PduIdType id,

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_TpTxConfirmation

*Syntax* void Dlt\_TpTxConfirmation (

)

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

<span id="page-61-3"></span>**[SWS\_Dlt\_00756] Definition of callback function Dlt\_TpTxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

5

62 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

whether the transmission was successful or not.

<span id="page-61-2"></span>**[SWS\_Dlt\_00516] Definition of callback function Dlt\_CopyTxData** d

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

4

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

<span id="page-62-1"></span>**[SWS\_Dlt\_91006] Definition of callback function Dlt\_StartOfReception** d

5

63 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Syntax* BufReq\_ReturnType Dlt\_StartOfReception ( PduIdType id,

*Parameters (in)* id Identification of the I-PDU.

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Parameters (inout)* None

*Available via* Dlt.h

<span id="page-62-0"></span>**8.4.6 Dlt\_StartOfReception**

*Service ID [hex]* 0x46

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_StartOfReception

)

c*[\(RS\\_LT\\_00034\)](#page-15-17)*

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

retransmit data after transmission problems.

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

4

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-63-1"></span>**[SWS\_Dlt\_91007] Definition of callback function Dlt\_TpRxIndication** d

Length equal to 0.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Parameters (inout)* None

*Available via* Dlt.h

<span id="page-63-0"></span>**8.4.7 Dlt\_TpRxIndication**

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_TpRxIndication

*Syntax* void Dlt\_TpRxIndication (

)

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

c*()*

c*()*

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

64 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

aborted. bufferSizePtr remains unchanged.

<span id="page-64-0"></span>**8.4.8 Dlt\_CopyRxData**

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* Dlt.h

<span id="page-64-2"></span>**8.5.1 Dlt\_TxFunction**

*Service ID [hex]* 0x80 *Description* –

*Available via* SchM\_Dlt.h

[TrafficShapingBandwidth](#page-116-0).c*()*

<span id="page-64-1"></span>**8.5 Scheduled functions**

*Service Name* Dlt\_TxFunction

*Syntax* void Dlt\_TxFunction (

<span id="page-64-3"></span>void )

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dlt\_CopyRxData

*Syntax* BufReq\_ReturnType Dlt\_CopyRxData ( PduIdType id,

)

<span id="page-64-6"></span>**[SWS\_Dlt\_91008] Definition of callback function Dlt\_CopyRxData** d

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

<span id="page-64-5"></span>**[SWS\_Dlt\_91005] Definition of scheduled function Dlt\_TxFunction** d

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-64-4"></span>**[SWS\_Dlt\_00758]** dIf the configuration parameter [DltGeneralTrafficShaping-](#page-95-0)[Support](#page-95-0) is set to TRUE, the Dlt messages shall be transmitted with the maximum bandwidth per LogChannel as configured using the parameter [DltLogChannel-](#page-116-0)

65 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

<span id="page-65-3"></span>**[SWS\_Dlt\_00759]** dIf the configuration parameter DltGeneralTrafficShapingSupport is

<span id="page-65-4"></span>**[SWS\_Dlt\_00760]** dThe [Dlt\\_TxFunction](#page-64-3) shall check the status of the flag, which

• If a buffer overflow occurred, the Dlt command "BufferOverflowNotification" shall

• After a time interval given by the parameter [DltLogChannelBufferOver-](#page-114-1)

<span id="page-65-5"></span>**[SWS\_Dlt\_00761]** dIf a Dlt message could not be sent, every time the [Dlt\\_TxFunc](#page-64-3)[tion](#page-64-3) is called, it shall retry to send this message one time. This shall be done for every message separately and taking care to not exceed the amount of retries given

This section defines all external interfaces, which are required to fulfill the core func-

This section defines all external interfaces, which are required to fulfill an optional func-

66 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

In this section all external interfaces required from other modules are listed.

<span id="page-65-6"></span>**[SWS\_Dlt\_00762] Definition of mandatory interfaces in module Dlt** d

PduR\_DltTransmit PduR\_Dlt.h Requests transmission of a PDU.

*API Function Header File Description*

The module relies on the following optional interfaces:

set to FALSE, all buffered Dlt messages shall be transmitted at once.c*()*

be sent only once, until the overflow flag is cleared again.

[flowTimer](#page-114-1), the buffer overflow flag shall be cleared.

This shall be done for every configured LogChannel separately.c*()*

indicates that a BufferOverflow occurred:

by [DltLogChannelMaxNumOfRetries](#page-115-0).c*()*

The module relies on the following interfaces:

<span id="page-65-0"></span>**8.6 Expected interfaces**

<span id="page-65-1"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

<span id="page-65-2"></span>**8.6.2 Optional interfaces**

tionality of the module.

c*()*

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

(relevant in normal mode).

corresponding RAM block.

corresponding NV block.

function call).

StbM.h Returns a time value (Local Time Base derived from

return of the function call). **Tags:** atp.Status=obsolete

Global Time Base) in extended format.

<span id="page-66-3"></span>**[SWS\_Dlt\_00763] Definition of optional interfaces in module Dlt** d

Gpt\_StartTimer Gpt.h Starts a timer channel. NvM\_EraseNvBlock NvM.h Service to erase a NV block.

Det\_ReportError Det.h Service to report development errors.

Gpt\_EnableNotification Gpt.h Enables the interrupt notification for a channel

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

<span id="page-66-2"></span>**[SWS\_Dlt\_00259] Definition of configurable interface Dlt\_InjectCall\_<SESSION>**

serviceId the service ID for the injection (user defined)

data pointer to data puffer with data belonging to the injection (service ID). The contents of the data is user defined

dataLength length of the data puffer provided

5

67 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-66-1"></span>[Dlt\\_ApplicationIDType](#page-79-3) appId, [Dlt\\_ContextIDType](#page-79-4) contextId,

appId the Application ID contextId the Context ID

uint32 serviceId, uint32 dataLength, const uint8\* data

*API Function Header File Description*

StbM\_GetCurrentTimeExtended

<span id="page-66-0"></span>**8.6.3 Configurable interfaces**

*Service Name* Dlt\_InjectCall\_<SESSION>

)

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (in)*

This section defines all configurable external interfaces.

*Syntax* void Dlt\_InjectCall\_<SESSION> (

(obsolete)

c*()*

d

4

*Description* Callback is called by Dlt to inject a function call in the SW-C. The behaviour trigged by this

<span id="page-67-7"></span>**[SWS\_Dlt\_00772] Definition of ClientServerInterface DltControlService** d

0 E\_OK Operation successful

<span id="page-67-4"></span>Service is not supported

specific to the application.

7 DLT\_E\_NOT\_

defaultLoglevel

*Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

traceStatus

*Type* boolean

*Direction* OUT

<span id="page-67-6"></span><span id="page-67-5"></span><span id="page-67-3"></span>SUPPORTED

9 DLT\_E\_ERROR –

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

*Comment* Returns the stored LogLevel setting

5

68 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

function should depend on the service\_id also the interpretation of the user data. Both are

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dlt.h

<span id="page-67-0"></span>**8.7 Service Interfaces**

<span id="page-67-2"></span>**8.7.1.1 DltControlService**

*Comment* – *IsService* true *Variation* –

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Possible Errors*

*Parameters*

*Parameters*

<span id="page-67-1"></span>**8.7.1 Client-Server-Interfaces**

*Name* DltControlService

*Operation* GetDefaultLogLevel

*Mapped to API* [Dlt\\_GetDefaultLogLevel](#page-50-4)

*Operation* GetDefaultTraceStatus

*Mapped to API* [Dlt\\_GetDefaultTraceStatus](#page-54-2)

c*()*

4

*Comment* Contains the number of requested LogChannels names. On Return it holds

*Comment* Returns a list of configured LogChannel names. The size of the list is limited

*Comment* Current TraceStatus. TRUE: TraceMessages enabled. FALSE: TraceMessages

the number of configured LogChannels

*Type* [Dlt\\_LogChannelNameInfoType](#page-85-4)

*Type* [Dlt\\_LogChannelNameType](#page-85-5)

*Comment* Addressed LogChannel name

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

disabled.

69 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* Current LogChannelThreshold

by MaxNumberOfChannels.

*Comment* current trace status (enabled/disabled)

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

numberOfLogChannels *Type* uint8 *Direction* INOUT

*Variation* – logChannelNames

*Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

logChannelName

*Direction* IN

*Variation* – logChannelThreshold

*Direction* OUT

*Type* boolean *Direction* OUT

*Variation* – traceStatusPtr

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

*Operation* GetLogChannelThreshold

*Mapped to API* [Dlt\\_GetLogChannelThreshold](#page-57-3)

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-67-5)

*Parameters*

*Parameters*

*Operation* GetLogChannelNames

*Mapped to API* [Dlt\\_GetLogChannelNames](#page-54-3)

*Comment* Used to filter the response in respect to the ApplicationId, ContextId and Trace

*Operation* GetLogInfo

*Mapped to API* [Dlt\\_GetLogInfo](#page-50-2)

options

appId

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Type* uint8 *Direction* OUT *Comment* – *Variation* –

*Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

*Direction* IN

*Variation* –

*Direction* IN *Comment* ContextId

*Variation* –

contextId

*Comment* ApplicationId

*Type* [Dlt\\_ContextIDType](#page-79-4)

contextId

status

logInfo

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Parameters*

*Operation* GetTraceStatus

*Mapped to API* [Dlt\\_GetTraceStatus](#page-55-2)

appId

Status information

*Comment* Representation of the ApplicationId

*Comment* Representation of the ContextId

*Comment* Details about the returned Application IDs

5

70 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Type* [Dlt\\_LogInfoType](#page-80-4)

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Comment* –

*Variation* –

*Parameters*

4

*Comment* current Trace Status of the tuple ApplicationId/ContextId

traceStatus

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Parameters*

*Parameters*

*Parameters*

*Operation* ResetToFactoryDefault

*Operation* SetDefaultLogLevel

*Mapped to API* [Dlt\\_SetDefaultLogLevel](#page-53-2)

*Operation* SetDefaultTraceStatus

*Mapped to API* [Dlt\\_SetDefaultTraceStatus](#page-53-3)

*Operation* SetLogChannelAssignment

*Mapped to API* [Dlt\\_SetLogChannelAssignment](#page-55-3)

appId

*Mapped to API* [Dlt\\_ResetToFactoryDefault](#page-52-2)

*Type* boolean *Direction* OUT

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

[DLT\\_E\\_ERROR](#page-67-4)

newDefaultLogLevel

*Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

newTraceStatus *Type* boolean *Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

*Direction* IN

*Variation* –

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

*Comment* enabling/disabling of Trace messages

*Comment* ID of the addressed application / SW-C

5

71 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Comment* sets the new filter value

4

contextId

*Direction* IN

*Variation* – logChannelName

*Direction* IN

<span id="page-71-0"></span>*Variation* – addRemoveOp

*Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

logChannelName

*Direction* IN

*Variation* – newLogLevelThreshold

*Direction* IN

*Variation* – newTraceStatus *Type* boolean *Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

*Operation* SetLogChannelThreshold

*Mapped to API* [Dlt\\_SetLogChannelThreshold](#page-56-1)

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* – *Parameters* appId

*Operation* SetLogLevel

*Mapped to API* [Dlt\\_SetLogLevel](#page-49-4)

*Parameters*

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Comment* ID of the addressed context

*Type* [Dlt\\_LogChannelNameType](#page-85-5)

*Type* [Dlt\\_AssignmentOperation](#page-85-6)

*Type* [Dlt\\_LogChannelNameType](#page-85-5)

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

*Comment* Threshold for LogMessages

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

5

72 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* Name of the addressed LogChannel

*Comment* TRUE: enable TraceMessages FALSE: disable TraceMessages

*Comment* Name of the addressed LogChannel

the addressed LogChannel

*Comment* Operation to add/remove the addressed tuple ApplicationId/ContextId to/from

4

*Comment* TRUE: enable message filtering FALSE: disable message filtering

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – newLogLevel

*Direction* IN

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

*Type* boolean *Direction* IN

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Comment* ID of the SW-C

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Comment* ID of the context

*Comment* New trace status

5

73 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Variation* –

[DLT\\_E\\_ERROR](#page-67-4)

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – newTraceStatus *Type* boolean *Direction* IN

*Variation* –

contextId

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* –

*Operation* SetTraceStatus

*Mapped to API* [Dlt\\_SetTraceStatus](#page-49-5)

*Parameters*

*Parameters*

*Operation* SetMessageFiltering

*Mapped to API* [Dlt\\_SetMessageFiltering](#page-52-3)

status

appId

contextId

*Comment* ID of the SW-C

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Comment* ID of the context

*Comment* new log level to set

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

4

*Possible Errors* [E\\_OK](#page-67-5)

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-67-5)

<span id="page-73-0"></span>**8.7.1.2 InjectionCallback**

*Comment* – *IsService* true *Variation* –

*Operation* InjectCall *Comment* –

*Variation* –

*Parameters*

*Mapped to API* [Dlt\\_InjectCall\\_<SESSION>](#page-66-1)

appId

contextId

serviceId

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* –

*Type* uint32 *Direction* IN *Comment* – *Variation* – dataLength

*Type* uint32

*Direction* IN

*Name* InjectionCallback

c*()*

*Operation* StoreConfiguration

*Mapped to API* [Dlt\\_StoreConfiguration](#page-51-1)

[DLT\\_E\\_ERROR](#page-67-4)

[DLT\\_E\\_ERROR](#page-67-4)

[DLT\\_E\\_NOT\\_SUPPORTED](#page-67-3)

<span id="page-73-4"></span>**[SWS\_Dlt\_00498] Definition of ClientServerInterface InjectionCallback** d

<span id="page-73-3"></span><span id="page-73-2"></span><span id="page-73-1"></span>1 E\_NOT\_OK Operation failed

5

74 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Possible Errors* 0 E\_OK Operation successful

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

4

<span id="page-74-3"></span>**[SWS\_Dlt\_00496] Definition of ClientServerInterface LogTraceSessionControl** d

<span id="page-74-2"></span><span id="page-74-1"></span>1 E\_NOT\_OK Operation failed

*Possible Errors* 0 E\_OK Operation successful

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

75 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* – *Variation* –

*Type* uint8\* *Direction* IN *Comment* – *Variation* –

data

[E\\_NOT\\_OK](#page-73-2)

*Possible Errors* [E\\_OK](#page-73-1)

*Comment* – *IsService* true *Variation* –

*Comment* – *Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-74-2)

*Parameters*

<span id="page-74-0"></span>**8.7.1.3 LogTraceSessionControl**

*Name* LogTraceSessionControl

*Operation* LogLevelChangedNotification

appId

contextId

logLevel

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

c*()*

<span id="page-75-1"></span>The message is too big for the internal Dlt buffer.

<span id="page-75-4"></span>The software module context has not registered

<span id="page-75-6"></span>The provided session id is unknown.

<span id="page-75-7"></span>before.

<span id="page-75-5"></span>The software module context has already registered.

*Operation* TraceStatusChangedNotification

appId

contextId

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* – newTraceStatus *Type* boolean *Direction* IN *Comment* –

*Variation* –

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

<span id="page-75-8"></span>**[SWS\_Dlt\_00495] Definition of ClientServerInterface DltSwcMessageService** d

<span id="page-75-2"></span>0 E\_OK Operation successful

5 DLT\_E\_NO\_BUFFER Buffer overflow.

5

76 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-75-3"></span>2 DLT\_E\_MSG\_TOO\_ LARGE

3 DLT\_E\_CONTEXT\_ ALREADY\_REG

4 DLT\_E\_UNKNOWN\_ SESSION\_ID

6 DLT\_E\_CONTEXT\_NOT\_ YET\_REG

9 DLT\_E\_ERROR –

*Comment* – *Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-74-2)

*Comment* – *IsService* true *Variation* –

*Possible Errors*

<span id="page-75-0"></span>**8.7.1.4 DltSwcMessageService**

*Name* DltSwcMessageService

*Operation* RegisterContext

*Mapped to API* [Dlt\\_RegisterContext](#page-46-4)

*Comment* –

*Parameters*

c*()*

4

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Variation* –

*Parameters*

appId

contextId

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* – appDescription *Type* uint8[] *Direction* IN *Comment* – *Variation* – appDescLen

*Type* uint8 *Direction* IN *Comment* – *Variation* – contextDescription *Type* uint8[] *Direction* IN *Comment* – *Variation* – contextDescLen *Type* uint8 *Direction* IN *Comment* –

*Variation* –

<span id="page-76-0"></span>[DLT\\_E\\_CONTEXT\\_ALREADY\\_REG](#page-75-5) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-75-6)

*Type* [Dlt\\_MessageLogInfoType](#page-82-2)

5

77 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Possible Errors* [E\\_OK](#page-75-2)

*Comment* –

*Variation* –

*Parameters*

*Operation* SendLogMessage

*Mapped to API* [Dlt\\_SendLogMessage](#page-46-5)

logInfo

logData

*Direction* IN *Comment* – *Variation* –

*Type* uint8[]

*Direction* IN

4

*Comment* – *Variation* – logDataLength

*Possible Errors* [E\\_OK](#page-75-2)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-75-2)

*Comment* –

*Variation* –

*Parameters*

*Operation* SendTraceMessage

*Mapped to API* [Dlt\\_SendTraceMessage](#page-45-2)

traceInfo

*Direction* IN

*Comment* –

*Parameters*

*Type* uint16 *Direction* IN *Comment* – *Variation* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-75-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-75-6)

*Type* [Dlt\\_MessageLogInfoType](#page-82-2)

*Type* [Dlt\\_MessageAttributesType](#page-86-4)

*Type* [Dlt\\_MessageTraceInfoType](#page-84-2)

5

78 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[DLT\\_E\\_NO\\_BUFFER](#page-75-4)

*Direction* IN *Comment* – *Variation* –

*Type* uint8[] *Direction* IN *Comment* – *Variation* – logDataLength

*Type* uint16 *Direction* IN *Comment* – *Variation* – attributes

*Direction* IN *Comment* –

*Variation* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-75-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-75-6)

<span id="page-77-0"></span>[DLT\\_E\\_NO\\_BUFFER](#page-75-4)

*Operation* SendLogMessageWithAttributes

*Mapped to API* [Dlt\\_SendLogMessageWithAttributes](#page-57-2)

logInfo

logData

4

*Variation* – traceData

*Possible Errors* [E\\_OK](#page-75-2)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-75-2)

*Comment* –

*Variation* –

*Operation* UnregisterContext

*Mapped to API* [Dlt\\_UnregisterContext](#page-47-2)

*Parameters*

*Type* uint8[] *Direction* IN *Comment* – *Variation* – traceDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-75-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-75-6)

*Type* [Dlt\\_MessageTraceInfoType](#page-84-2)

*Type* [Dlt\\_MessageAttributesType](#page-86-4)

5

79 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[DLT\\_E\\_NO\\_BUFFER](#page-75-4)

*Operation* SendTraceMessageWithAttributes

*Mapped to API* [Dlt\\_SendTraceMessageWithAttributes](#page-58-1)

traceInfo

*Direction* IN *Comment* – *Variation* – traceData

*Type* uint8[] *Direction* IN *Comment* – *Variation* – traceDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – attributes

*Direction* IN *Comment* –

*Variation* –

[DLT\\_E\\_MSG\\_TOO\\_LARGE](#page-75-3) [DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-75-6)

[DLT\\_E\\_NO\\_BUFFER](#page-75-4)

4

<span id="page-79-5"></span>**[SWS\_Dlt\_00226] Definition of ImplementationDataType Dlt\_ApplicationIDType** d

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

[DLT\\_E\\_UNKNOWN\\_SESSION\\_ID](#page-75-6) [DLT\\_E\\_CONTEXT\\_NOT\\_YET\\_REG](#page-75-7)

*Range* 0x00000000-0xFFFFFFFF – –

*Range* 0x00000000-0xFFFFFFFF – –

*Description* This type describes the ContextId. 0x00000000 means the so-called wildcard.

*Description* This type describes the ApplicationId. 0x00000000 means the so-called wildcard.

<span id="page-79-6"></span>**[SWS\_Dlt\_00227] Definition of ImplementationDataType Dlt\_ContextIDType** d

80 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

appId

*Parameters*

c*()*

c*()*

c*()*

*Possible Errors* [E\\_OK](#page-75-2)

<span id="page-79-0"></span>**8.7.2 Implementation Data Types**

<span id="page-79-1"></span>**8.7.2.1 Dlt\_ApplicationIDType**

<span id="page-79-3"></span>*Name* Dlt\_ApplicationIDType

*Kind* Type *Derived from* uint32

*Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-79-2"></span>**8.7.2.2 Dlt\_ContextIDType**

<span id="page-79-4"></span>*Name* Dlt\_ContextIDType

*Available via* Rte\_Dlt\_Type.h

*Kind* Type *Derived from* uint32

*Variation* –

contextId

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

<span id="page-80-6"></span>**[SWS\_Dlt\_00225] Definition of ImplementationDataType Dlt\_SessionIDType** d

<span id="page-80-7"></span>**[SWS\_Dlt\_91002] Definition of ImplementationDataType Dlt\_LogInfoType** d

*Type* Array of [Dlt\\_ApplicationIdInfoType](#page-81-1)

<span id="page-80-8"></span>**[SWS\_Dlt\_91003] Definition of ImplementationDataType Dlt\_ContextIdInfoType** d

5

81 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-80-0"></span>**8.7.2.3 Dlt\_SessionIDType**

<span id="page-80-3"></span>*Name* Dlt\_SessionIDType

*Available via* Rte\_Dlt\_Type.h

<span id="page-80-1"></span>**8.7.2.4 Dlt\_LogInfoType**

*Description* – *Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-80-2"></span>**8.7.2.5 Dlt\_ContextIdInfoType**

*Name* Dlt\_ContextIdInfoType

<span id="page-80-5"></span>contextId

logLevel

*Kind* Structure

*Name* Dlt\_LogInfoType *Kind* Structure

<span id="page-80-4"></span>appIdCount

appIdInfo

*Size*

*Type* uint16

*Comment* Number of AppIds

*Comment* Details of Application

*Type* [Dlt\\_ContextIDType](#page-79-4) *Comment* the ContextId

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

*Comment* the log message filter level

*Description* This type identifies the session.

*Kind* Type *Derived from* uint32

*Variation* –

c*()*

*Elements*

c*()*

*Elements*

4

<span id="page-81-2"></span>**[SWS\_Dlt\_91004] Definition of ImplementationDataType Dlt\_ApplicationIdInfo**

*Comment* Length of Context Description

traceStatus

contextDescLen

contextDesc

*Size*

*Description* Context Information

<span id="page-81-0"></span>**8.7.2.6 Dlt\_ApplicationIdInfoType**

*Name* Dlt\_ApplicationIdInfoType

<span id="page-81-1"></span>appId

contextIdCount

contextInfoList

appDescLen

appDesc

*Size*

*Description* Information about Applications

*Variation* –

c*()*

*Available via* Rte\_Dlt\_Type.h

*Size*

*Kind* Structure

*Available via* Rte\_Dlt\_Type.h

*Variation* –

c*()*

**Type** d

*Elements*

*Type* uint8 *Comment* 0: off 1: on

*Type* uint8

*Type* Array of uint8

*Comment* Context Description

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

*Comment* Length of contextInfoList

*Type* Array of [Dlt\\_ContextIdInfoType](#page-80-5)

*Comment* Length of Application Description

82 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Comment* List of Context information

*Comment* Application ID

*Type* uint16

*Type* uint8

*Type* Array of uint8

*Comment* Application Description

(yet not relevant)

(log,trace,...)

determines type of msg

<span id="page-82-4"></span>**[SWS\_Dlt\_00229] Definition of ImplementationDataType Dlt\_MessageOptions**

<span id="page-82-5"></span>**[SWS\_Dlt\_00236] Definition of ImplementationDataType Dlt\_MessageLogInfo**

*Type* [Dlt\\_MessageArgumentCount](#page-84-3)

*Type* [Dlt\\_MessageLogLevelType](#page-83-5)

*Type* [Dlt\\_MessageOptionsType](#page-82-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

83 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-82-3"></span>verbose\_mode – Bit 0: If set Verbose mode is used

message\_type – Bit 1-3 Dlt\_MessageTypeType:

<span id="page-82-0"></span>**8.7.2.7 Dlt\_MessageOptionsType**

*Name* Dlt\_MessageOptionsType

*Kind* Type *Derived from* uint8

*Description* Bitfield *Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-82-1"></span>**8.7.2.8 Dlt\_MessageLogInfoType**

*Name* Dlt\_MessageLogInfoType

<span id="page-82-2"></span>argCount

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

c*()*

*Available via* Rte\_Dlt\_Type.h

**Type** d

*Range*

c*()*

**Type** d

*Elements*

<span id="page-83-0"></span>**8.7.2.9 Dlt\_MessageLogLevelType**

*Name* Dlt\_MessageLogLevelType

*Description* This type describes the log level for each log message.

DLT\_TRACE\_FUNCTION\_

DLT\_TRACE\_FUNCTION\_

*Description* This type describes labels for trace messages.

*Kind* Type *Derived from* uint8

*Variation* –

c*()*

d

*Range*

c*()*

*Available via* Rte\_Dlt\_Type.h

<span id="page-83-1"></span>**8.7.2.10 Dlt\_MessageTraceType**

*Name* Dlt\_MessageTraceType

IN

OUT

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_Dlt\_Type.h

**Type** d

*Range*

<span id="page-83-7"></span>**[SWS\_Dlt\_00230] Definition of ImplementationDataType Dlt\_MessageLogLevel**

<span id="page-83-5"></span><span id="page-83-4"></span>DLT\_LOG\_OFF 0x00 Turn off logging DLT\_LOG\_FATAL 0x01 Fatal system error

DLT\_LOG\_ERROR 0x02 Errors occurring in a SW-C with

DLT\_LOG\_WARN 0x03 Log messages where a incorrect

DLT\_LOG\_DEBUG 0x05 Log messages, which are usable

<span id="page-83-3"></span>DLT\_LOG\_VERBOSE 0x06 Log messages with the highest

DLT\_TRACE\_VARIABLE 0x01 For tracing the value of a variable

DLT\_TRACE\_STATE 0x04 For tracing a state of a state

DLT\_TRACE\_VFB 0x05 For tracing RTE Events

84 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-83-6"></span>0x02 For tracing the calling of a function

function

machine

<span id="page-83-2"></span>0x03 For tracing the returning of a

<span id="page-83-8"></span>**[SWS\_Dlt\_00231] Definition of ImplementationDataType Dlt\_MessageTraceType**

DLT\_LOG\_INFO 0x04 Log messages providing

AUTOSAR CP R23-11

impact to correct functionality

behavior can not be ensured

only for debugging of a software

communicative level, here all possible states, information and everything else can be logged

information for better understanding of the internal behavior of a software

<span id="page-84-0"></span>**8.7.2.11 Dlt\_MessageArgumentCount**

<span id="page-84-3"></span>*Name* Dlt\_MessageArgumentCount

<span id="page-84-1"></span>**8.7.2.12 Dlt\_MessageTraceInfoType**

*Name* Dlt\_MessageTraceInfoType

<span id="page-84-2"></span>traceInfo

options

contextId

appId

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Kind* Structure

*Description* – *Variation* –

*Available via* Rte\_Dlt\_Type.h

*Kind* Type *Derived from* uint16

*Variation* –

*Available via* Rte\_Dlt\_Type.h

**Count** d

c*()*

**Type** d

*Elements*

c*()*

<span id="page-84-4"></span>**[SWS\_Dlt\_00235] Definition of ImplementationDataType Dlt\_MessageArgument**

*Description* The implementation shall mask out the upper 8 bits of the value, and use only the lower 8 bits.

<span id="page-84-5"></span>**[SWS\_Dlt\_00237] Definition of ImplementationDataType Dlt\_MessageTraceInfo**

*Type* [Dlt\\_MessageTraceType](#page-83-6)

*Type* [Dlt\\_MessageOptionsType](#page-82-3)

*Type* [Dlt\\_ContextIDType](#page-79-4)

*Type* [Dlt\\_ApplicationIDType](#page-79-3)

85 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-85-0"></span>**8.7.2.13 Dlt\_LogChannelNameInfoType**

<span id="page-85-4"></span>*Name* Dlt\_LogChannelNameInfoType

<span id="page-85-5"></span>*Name* Dlt\_LogChannelNameType

<span id="page-85-1"></span>**8.7.2.14 Dlt\_AssignmentOperation**

*Name* Dlt\_AssignmentOperation

*Size* MaxNumberOfChannels Elements

*Description* This type describes a list of LogChannel names.

*Kind* Array *Element type* uint8

*Description* This type describes the LogChannel name.

**InfoType** d

c*()*

c*()*

**tion** d

*Range*

c*()*

**Type** d

*Variation* –

*Available via* Rte\_Dlt\_Type.h

*Size* 4 Elements

*Available via* Rte\_Dlt\_Type.h

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-85-9"></span>**[SWS\_Dlt\_91013] Definition of ImplementationDataType Dlt\_LogChannelName**

<span id="page-85-7"></span>**[SWS\_Dlt\_00232] Definition of ImplementationDataType Dlt\_LogChannelName**

<span id="page-85-8"></span>**[SWS\_Dlt\_00730] Definition of ImplementationDataType Dlt\_AssignmentOpera-**

*Description* Adding or removing a LogChannel assignment for the given tuple of ApplicationId/ContextId.

86 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-85-6"></span><span id="page-85-3"></span>DLT\_ASSIGN\_REMOVE 0x00 Removing a LogChannel

<span id="page-85-2"></span>DLT\_ASSIGN\_ADD 0x01 Adding a LogChannel assignment

assignment

*Kind* Array *Element type* [Dlt\\_LogChannelNameType](#page-85-5)

<span id="page-86-0"></span>**8.7.2.15 Dlt\_MessageAttributesType**

*Name* Dlt\_MessageAttributesType

<span id="page-86-5"></span><span id="page-86-4"></span>withPrivacyLevel

<span id="page-86-6"></span>privacyLevel

messageTags

*Type* boolean *Comment* –

*Type* uint8 *Comment* –

*Comment* –

*Kind* ProvidedPort *Interface* [DltControlService](#page-67-6)

*Kind* RequiredPort *Interface* [InjectionCallback](#page-73-3) *Description* Callback Port to registered Application, which processes Injection.

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

*Type* const char\*

*Kind* Structure

*Description* – *Variation* –

*Available via* Rte\_Dlt\_Type.h

<span id="page-86-2"></span>**8.7.3.1 Dlt\_ControlService**

*Name* ControlService

<span id="page-86-3"></span>**8.7.3.2 Dlt\_InjectCallback\_{SW-C}**

*Name* InjectCallback\_{SW-C}

*Variation* –

**Type** d

*Elements*

c*()*

c*()*

**Dlt** d

c*()*

<span id="page-86-1"></span>**8.7.3 Ports**

<span id="page-86-9"></span>**[SWS\_Dlt\_91010] Definition of ImplementationDataType Dlt\_MessageAttributes**

<span id="page-86-7"></span>**[SWS\_Dlt\_00499] Definition of Port ControlService provided by module Dlt** d

<span id="page-86-8"></span>**[SWS\_Dlt\_00778] Definition of Port InjectCallback\_{SW-C} required by module**

87 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* Through this port SW-Cs can control log settings and other configurationitems of DLT.

<span id="page-87-0"></span>**8.7.3.3 Dlt\_SessionControlCallback\_{SW-C}**

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

<span id="page-87-1"></span>**8.7.3.4 Dlt\_SwcMessageService\_{SW-C}**

<span id="page-87-2"></span>*Name* SwcMessageService\_{SW-C}

messages. *Port Defined Type* [Dlt\\_SessionIDType](#page-80-3)

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

*Kind* RequiredPort *Interface* [LogTraceSessionControl](#page-74-1)

*Kind* ProvidedPort *Interface* [DltSwcMessageService](#page-75-1)

*Argument Value(s) Value* {ecuc(Dlt/DltSwc/DltSwcSessionId.value)}

*Description* Port used by Dlt to notify registered SW-C about LogLevel/TraceLevel Changes.

<span id="page-87-3"></span>*Name* SessionControlCallback\_{SW-C}

**module Dlt** d

**module Dlt** d

c*()*

c*()*

<span id="page-87-4"></span>**[SWS\_Dlt\_00779] Definition of Port SessionControlCallback\_{SW-C} required by**

<span id="page-87-5"></span>**[SWS\_Dlt\_91001] Definition of Port SwcMessageService\_{SW-C} provided by**

88 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Description* Through this port SW-Cs can register/unregister their contexts and send out log and trace

«module» NvM

Gpt\_StartTimer(Channel, Value)

StartDelayTimer()

**Figure 9.1: Dlt initialization**

89 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Load local configuration()

NvM\_ReadBlock(return, BlockId, NvM\_DstPtr)

Load configuration()

<span id="page-88-0"></span>**9 Sequence diagrams**

«module» Dlt

opt DltGeneralTimeStampSource == UPTIME

alt Dlt configuration

Dlt\_Init(config)

[DltGeneralNvRAMSupport == TRUE]

[DltGeneralNvRAMSupport == FALSE]

opt DltGeneralStartUpDelayTimer

<span id="page-88-1"></span>**9.1 Dlt initialization**

«module» EcuM

AUTOSAR CP R23-11

«module» Gpt

«module» Gpt

Apply Message filtering()

Select target LogChannel()

Check Message Length()

Gpt\_GetPredefTimerValue(return, PredefTimer, TimeValuePtr)

Apply current LogChannel threshold()

Add Message to LogChannelBuffer()

Increase Dlt Message Counter()

Remove Message from Buffer()

PduR\_DltTransmit(PduId)

PduR\_DltTransmit(PduId)

Compose Dlt Header()

<span id="page-89-0"></span>**9.2 Overview of Dlt message transmission on one LogChannel**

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

90 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Dlt\_TxFunction()

«module» Dlt

AUTOSAR CP R23-11

«module» PduR

«module» Dlt

> -

Store registered SWC()

Update LogLevelFilter()

Lookup registered SWC()

- 

**Figure 9.3: Set Log Level Filter**

91 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

 

--

PduR\_DltTransmit(PduId)

 

 

--

Dlt\_RxIndication(PduId)

<span id="page-90-0"></span>**9.3 SetLogLevelFilter**

opt LogLevelChange notification

LogLevelChangedNotification(appId, contextId)

Dlt\_RegisterContext(return, sessionId, appId, contextId, appDescription,

appDescLen, contextDescription, contextDescLen)

SWC

opt loop SWC registration

AUTOSAR CP R23-11

«module» PduR

«module» Dlt

 

 

Try to add Message to LogChannelBuffer()

Start BufferOverflowTimer()

Set BufferOverflowFlag()

Discard Message()

Select target LogChannel()

CheckMessage length()

Apply LogChannel threshold()

Apply Message filtering()

PduR\_DltTransmit(PduId)

Timer DltLogChannelBufferOverflowCheck(start)

If DltLogChannelBufferOverflowTimer expired: Reset BufferOverflowFlag AND Message Sent = FALSE()

MessageSent == TRUE()

SWC «module»

<span id="page-91-0"></span>**9.4 Buffer overflow indication**

loop

alt BufferOverflow Flag [BufferOverflowFlag == 1]

Dlt\_TxFunction()

alt OverFlow Message sent

[Buffer Overflow Message sent == FALSE]

[Buffer Overflow Message sent == TRUE]

**Figure 9.4: Buffer overflow indication**

92 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[BufferOverflowFlag == 0]

«module» Gpt

Dlt\_SendLogMessage(return, sessionId, logInfo, logData, logDataLength)

AUTOSAR CP R23-11

PduR

<span id="page-92-3"></span>enabled or disabled at pre-compile time to optimize resource

enabled or disabled at pre-compile time to optimize resource

<span id="page-92-0"></span>**10 Configuration specification**

Chapter [10.2](#page-121-0) specifies published information of the module Dlt.

<span id="page-92-1"></span>**10.1 Containers and configuration parameters**

**Description** Configuration of the Dlt (Log&Trace) module.

**Container Name Multiplicity Scope / Dependency**

Dlt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-42-0)

**SWS Item [ECUC\_Dlt\_00800]**

**Module Name** Dlt

**Post-Build Variant Support** true

Dlt.

<span id="page-92-2"></span>**10.1.1 Dlt**

**Included Containers**

Chapter [10.1](#page-92-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[DltConfigSet](#page-102-2) 1 This container lists all the global Dlt functionalities that can be

[DltGeneral](#page-93-2) 1 This container lists all the global Dlt functionalities that can be

[DltSwc](#page-99-2) 0..\* Contains necessary configuration parameters of the AUTOSAR

+container

+container

**Figure 10.1: Dlt**

93 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

+container

consumption.

consumption.

Dlt module to interact with SWCs.

DltGeneral: EcucParamConfContainerDef

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> DltConfigSet: EcucParamConfContainerDef

<span id="page-93-0"></span>**10.1.2 DltGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_Dlt\_00809]**

**SWS Item [ECUC\_Dlt\_00840] Parameter Name** DltGeneralDevErrorDetect

**Type** EcucBooleanParamDef

**Description** This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource consumption.

**Description** If the Default Error Tracer (Det) shall be used, this parameter shall be set to TRUE. Otherwise, it shall be set to FALSE.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-93-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

94 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-93-2"></span>**Container Name** DltGeneral **Parent Container** [Dlt](#page-92-3)

**Parent Container** [DltGeneral](#page-93-2)

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dlt\_00915] Parameter Name** DltGeneralNvRAMSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Dlt\_00847] Parameter Name** DltGeneralInjectionSupport

**Type** EcucBooleanParamDef

**Description** Enables or disables the Dlt Injection feature.

**Description** Enables or disables the Dlt NvRAM Support feature.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-94-0"></span>registeres and/or de-registers at/from the Dlt Module. Else, this notification is not sent.

**SWS Item [ECUC\_Dlt\_00846]**

**Type** EcucBooleanParamDef

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00897]**

**Type** EcucFloatParamDef **Range** [0.001 .. 10]

**Parameter Name** DltGeneralStartUpDelayTimer

**SWS Item [ECUC\_Dlt\_00848]**

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralRxDataPathSupport

**Parameter Name** DltGeneralRegisterContextNotification

**Description** If this parameter is set to TRUE, a Dlt Control Message is sent every time a SWC

**Link time** –

<span id="page-94-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Configurable delay in s of starting the transmission of Log and Trace messages after

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the Dlt module has been initialized.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

95 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** Enables or disables the Rx Data Path to control the Dlt module.

<span id="page-94-1"></span>Support = TRUE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: At least one RxPdu needs to be configured if DltGeneralRxDataPath

**SWS Item [ECUC\_Dlt\_00850]**

**Type** EcucBooleanParamDef

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00844] Parameter Name** DltGeneralVersionInfoApi

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00849]**

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralTrafficShapingSupport

**Parameter Name** DltGeneralTimeStampSupport

**Description** If a Time Stamp shall be added to the Dlt messages, this configuration parameter shall be set to TRUE. Otherwise, it shall be set to FALSE.

**Link time** –

**Post-build time** –

**Description** Enables or disables the TrafficShaping feature to limit the maximum bandwidth for Dlt

**Link time** –

**Post-build time** –

• True: version information API activated • False: version information API deactivated

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

96 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** Pre-processor switch for enabling Version Info API support.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-95-0"></span>messages. If enabled, the maximum bandwidth can be configured per LogChannel.

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Dlt\_00918] Parameter Name** DltMaxNumberOfChannels

**Type** EcucIntegerParamDef

**Description** Maximum number of log channels. This value is used to determine the size of arrays of

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

log channel names in the DLT API.

**Link time** –

**Post-build time** –

**Description** Selects the DLT protocol version to be used by Dlt module. Currently the versions 1

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** If TimeStampSupport is used the Dlt module shall fetch the time from the Gpt module

resolution timestamp output in the Dlt message.

5

97 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

PRS Dlt Protocol Specification.

**Type** Symbolic name reference to GptChannelConfiguration

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-96-1"></span>by calling Gpt\_GetTimeElapsed with the here referenced GptChannel. The tick duration can be deduced from the GptChannelTickFrequency parameter of the Gpt ChannelConfiguration container. This is necessary to calculate the microsecond

A GPT timer shall be used which starts with value 0 at ECU start-up according to the

<span id="page-96-0"></span>and 2 are supported.

**Parent Container** [DltGeneral](#page-93-2)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Dlt\_00905] Parameter Name** DltGeneralGptChannelRef

**SWS Item [ECUC\_Dlt\_00917] Parameter Name** DltProtocolVersion **Parent Container** [DltGeneral](#page-93-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Description** If the Dlt module shall be able to store modified parameters during runtime persistently, this reference shall be set and shall point to the NvmBlock.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

98 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Description** If TimeStampSupport is used the Dlt module shall fetch the time from the StbM module

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-97-0"></span>by calling StbM\_GetCurrentTime with the here referenced StbMSynchronizedTime

dependency: DltGeneralTimeStampSupport is set to TRUE and DltGeneralGptChannel

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: DltGeneralTimeStampSupport is set to TRUE and DltGeneralStbMTime

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

BaseRef is not configured.

**Type** Symbolic name reference to NvMBlockDescriptor

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltGeneral](#page-93-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dlt\_00914]**

**Parameter Name** DltGeneralStbMTimeBaseRef

Base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

Ref is not configured

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00845] Parameter Name** DltGeneralNvRamRef

DltGeneralInjectionSupport: EcucBooleanParamDef defaultValue = false

DltGeneralTrafficShapingSupport: EcucBooleanParamDef defaultValue = true

> DltGeneralVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +destination

+destination

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

GptChannelId: EcucIntegerParamDef

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

min = 0 max = 65535 symbolicNameValue = true

+parameter

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

min = 2 max = 65535

+parameter

DltGeneralDevErrorDetect: EcucBooleanParamDef

DltGeneralRegisterContextNotification: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

DltGeneralRxDataPathSupport: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+parameter

+reference

+parameter

DltGeneralTimeStampSupport: EcucBooleanParamDef defaultValue = false

DltGeneralStartUpDelayTimer: EcucFloatParamDef min = 0.001 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

DltGeneralNvRamRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DltGeneralNvRAMSupport: EcucBooleanParamDef defaultValue = false

DltGeneralGptChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DltGeneralStbMTimeBaseRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

**Figure 10.2: DltGeneral**

99 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

DltMaxNumberOfChannels: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

DltProtocolVersion: EcucIntegerParamDef min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

DltGeneral: EcucParamConfContainerDef

<span id="page-99-3"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-99-0"></span>**10.1.3 DltSwc**

**SWS Item [ECUC\_Dlt\_00856]**

**SWS Item [ECUC\_Dlt\_00852] Parameter Name** DltSwcSessionId

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

<span id="page-99-2"></span>with SWCs.

**Description** An ECU wide unique ID to identify the port a SWC (instance) uses.

**Post-build time** –

**Description** Flag indicating, whether Dlt has to provide a R-Port for the notification of the SWC about LogLevel or TraceStatus changes.

**Post-build time** –

5

100 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Parameter Name** DltSwcSupportLogLevelAndTraceStatusChangeNotification

**Description** Contains necessary configuration parameters of the AUTOSAR Dlt module to interact

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-99-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Container Name** DltSwc **Parent Container** [Dlt](#page-92-3)

**Post-Build Variant Multiplicity** true

**Parent Container** [DltSwc](#page-99-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltSwc](#page-99-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DltSwc](#page-99-2)

**SWS Item [ECUC\_Dlt\_00909]**

**Parameter Name** MaxSwcLogMessageLength

**SWS Item [ECUC\_Dlt\_00853]**

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

ContextId pairs which are supported by this SWC.

4 **Description** Defines the maximum allowed length (uint16) for LogMessages. The upper limit for the

**Post-build time** –

**Description** Defines the maximum allowed length (uint16) for TraceMessages. The upper limit for

**Post-build time** –

[DltSwcContext](#page-101-2) 0..\* This container contains the configuration of ApplicationId /

101 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

messages are configured.

are configured.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 8 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [DltSwc](#page-99-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**Range** 8 .. 65535

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Dlt\_00910]**

**Type** EcucIntegerParamDef

**Parameter Name** MaxSwcTraceMessageLength

**Type** EcucIntegerParamDef

range of this parameter is currently defined by the range of the data type. The actual upper limit for the range of this parameter is identical to the maximum length of all configured Dlt log or trace messages, which is known when all log or trace messages

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

the range of this parameter is currently defined by the range of the data type. The actual upper limit for the range of this parameter is identical to the maximum length of all configured Dlt log or trace messages, which is known when all log or trace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

DltSwcSupportLogLevelAndTraceStatusChangeNotification: EcucBooleanParamDef

+parameter

+parameter

defaultValue = false

DltSwcSessionId: EcucIntegerParamDef

+parameter

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MaxSwcLogMessageLength: EcucIntegerParamDef

MaxSwcTraceMessageLength: EcucIntegerParamDef

min = 8 max = 65535

min = 8 max = 65535

**Figure 10.3: DltSwc**

**Description** This container contains the configuration of ApplicationId / ContextId pairs which are

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-101-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

+parameter

<span id="page-101-2"></span>supported by this SWC.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

102 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

+parameter

+subContainer

+parameter

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-101-0"></span>**10.1.4 DltSwcContext**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dlt\_00854] Container Name** DltSwcContext **Parent Container** [DltSwc](#page-99-2)

**SWS Item [ECUC\_Dlt\_00858] Parameter Name** DltSwcApplicationId **Parent Container** [DltSwcContext](#page-101-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Abbreviation for the SWC (4 characters)

AUTOSAR CP R23-11

DltSwcApplicationId: EcucIntegerParamDef min = 0 max = 4294967295 DltSwcContextId: EcucIntegerParamDef min = 0 max = 4294967295

<span id="page-102-1"></span>4

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dlt\_00842] Container Name** DltConfigSet

**Container Name Multiplicity Scope / Dependency**

[DltLogLevelSetting](#page-107-4) 1 Contains settings for thresholds.

[DltTraceStatusSetting](#page-110-3) 1 Contains settings for trace status

[DltLogOutput](#page-112-3) 1 Contains settings for log/trace message output

[DltProtocol](#page-103-2) 1 Configuration parameters for handling the specific protocol

[DltRxPdu](#page-120-1) 0..\* Contains the Pdu IDs to be used for Dlt control messages

variants.

reception.

103 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Value Configuration Class**

**No Included Containers**

<span id="page-102-0"></span>**10.1.5 DltConfigSet**

**Configuration Parameters**

**Included Containers**

**Parent Container** [Dlt](#page-92-3)

**SWS Item [ECUC\_Dlt\_00859] Parameter Name** DltSwcContextId **Parent Container** [DltSwcContext](#page-101-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Abbreviation for the ContextId (4 characters)

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-102-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Description** This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource consumption.

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DltRxPduId: EcucIntegerParamDef

DltRxPduRef: EcucReferenceDef

+destination

+reference

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

DltRxPduUsesTp: EcucBooleanParamDef

DltProtocol: EcucParamConfContainerDef

DltLogLevelSetting: EcucParamConfContainerDef

DltTraceStatusSetting: EcucParamConfContainerDef

DltLogOutput: EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

**Description** Configuration parameters for handling the specific protocol variants.

+subContainer

+subContainer

DltRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-103-2"></span>**Figure 10.4: DltConfigSet**

**Description** Corresponds to field WEID (With ECU ID). If set ECU ID shall be placed in the header,

5

104 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-103-1"></span>else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneralNv RAMSupport is not set, Link-Time or Post-Build configuration shall be used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DltConfigSet: EcucParamConfContainerDef

<span id="page-103-0"></span>**10.1.6 DltProtocol**

**Configuration Parameters**

**SWS Item [ECUC\_Dlt\_00832]**

**SWS Item [ECUC\_Dlt\_00811] Parameter Name** DltHeaderUseEcuId

**Type** EcucBooleanParamDef

**Container Name** DltProtocol **Parent Container** [DltConfigSet](#page-102-2)

**Parent Container** [DltProtocol](#page-103-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-104-2"></span>4

**Description** Corresponds to field WSID (with Session ID). If set the Session ID shall be placed in the

**Description** Corresponds to field WTMS (With Timestamp). If set the timestamp shall be placed in

**Description** Non Verbose messages (opposed to verbose messages) do not need an extended

5

105 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

header, else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneral NvRAMSupport is not set, Link-Time or Post-Build configuration shall be used.

<span id="page-104-0"></span>the header, else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneral NvRAMSupport is not set, Link-Time or Post-Build configuration shall be used.

header. If this flag is set to true the extended header shall also be used for non verbose messages. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneralNv RAMSupport is not set, Link-Time or Post-Build configuration shall be used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-104-1"></span>dependency: Can only be true if DltGeneralTimeStampSupport is true.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: ECU

**Parent Container** [DltProtocol](#page-103-2)

**Scope / Dependency** scope: ECU

**Parent Container** [DltProtocol](#page-103-2)

**Scope / Dependency** scope: ECU

**Parent Container** [DltProtocol](#page-103-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00812]**

**Type** EcucBooleanParamDef

**Parameter Name** DltUseExtHeaderInNonVerbMode

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00814] Parameter Name** DltHeaderUseTimestamp

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00813] Parameter Name** DltHeaderUseSessionID

**Type** EcucBooleanParamDef

DltEcuIdValue: EcucStringParamDef

+parameter

DltEcuIdValueChoice: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 DltEcuIdCalloutChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

DltEcuIdCallout: EcucFunctionNameDef

+parameter

<span id="page-105-0"></span>4

**Description** If this flag is set to TRUE, the payload shall be transmitted in verbose mode, else the payload shall be transmitted in none-verbose mode.

[DltEcuId](#page-106-2) 1 This is a choice container to choose between a EcuId value or a

DltHeaderUseEcuId: EcucBooleanParamDef

DltHeaderUseSessionID: EcucBooleanParamDef

DltUseExtHeaderInNonVerbMode: EcucBooleanParamDef

> DltHeaderUseTimestamp: EcucBooleanParamDef

DltEcuId: EcucChoiceContainerDef

**Figure 10.5: DltProtocol**

106 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

DltUseVerboseMode: EcucBooleanParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

callout to get the EcuId.

**Scope / Dependency** scope: ECU

**Parent Container** [DltProtocol](#page-103-2)

**Scope / Dependency** scope: ECU

DltProtocol: EcucParamConfContainerDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Dlt\_00911] Parameter Name** DltUseVerboseMode

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

<span id="page-106-0"></span>**10.1.7 DltEcuId**

**Container Choices**

**SWS Item [ECUC\_Dlt\_00860]**

<span id="page-106-2"></span>Id.

**Container Name Multiplicity Scope / Dependency** [DltEcuIdCalloutChoice](#page-106-3) 0..1 EcuId via user defined callout. [DltEcuIdValueChoice](#page-107-5) 0..1 EcuId value configuration

**Description** This is a choice container to choose between a EcuId value or a callout to get the Ecu

**Description** If this choice is used the EcuId shall be fetched by calling the here configured callout

**Link time** –

**Post-build time** –

107 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X All Variants

**Choice Container Name** DltEcuId **Parent Container** [DltProtocol](#page-103-2)

<span id="page-106-1"></span>**10.1.8 DltEcuIdCalloutChoice**

**Parent Container** [DltEcuId](#page-106-2)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Dlt\_00902] Container Name** DltEcuIdCalloutChoice

**SWS Item [ECUC\_Dlt\_00862] Parameter Name** DltEcuIdCallout **Parent Container** [DltEcuIdCalloutChoice](#page-106-3)

**Type** EcucFunctionNameDef

**Description** EcuId via user defined callout.

<span id="page-106-3"></span>function.

<span id="page-107-0"></span>**10.1.9 DltEcuIdValueChoice**

**Parent Container** [DltEcuId](#page-106-2)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Range**

**Configuration Parameters**

**SWS Item [ECUC\_Dlt\_00901] Container Name** DltEcuIdValueChoice

**SWS Item [ECUC\_Dlt\_00861] Parameter Name** DltEcuIdValue **Parent Container** [DltEcuIdValueChoice](#page-107-5)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

<span id="page-107-1"></span>**10.1.10 DltLogLevelSetting**

**SWS Item [ECUC\_Dlt\_00863] Container Name** DltLogLevelSetting **Parent Container** [DltConfigSet](#page-102-2)

**SWS Item [ECUC\_Dlt\_00864] Parameter Name** DltDefaultLogLevel **Parent Container** [DltLogLevelSetting](#page-107-4)

**Type** EcucEnumerationParamDef

**Description** Contains settings for thresholds.

**Description** If this choice is used the EcuId shall be taken from the configured string. This is the

**Pre-compile time** X All Variants

representation type this as character.

**Link time** –

**Post-build time** –

**Description** This is the effective log level used in case no filter matches the given AppicationId and

DLT\_LOG\_DEBUG – DLT\_LOG\_ERROR –

DLT\_LOG\_FATAL –

5

108 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-107-4"></span><span id="page-107-3"></span>ContextId. This can be seen as a fall-through filter definition with wildcard for AppicationId and ContextId, which will be used, when no other filter matches.

<span id="page-107-5"></span><span id="page-107-2"></span>name of the ECU for use within the Dlt protocol. If you want to use a number

**Description** EcuId value configuration

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DLT\_LOG\_OFF: EcucEnumerationLiteralDef

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef +literal

+literal

+literal

+literal

+literal

+literal

+literal

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef

DltLogLevelThresholdSwcContextRef: EcucReferenceDef

ContextId pairs and their assigned LogLevel threshold.

DLT\_LOG\_INFO – DLT\_LOG\_OFF – DLT\_LOG\_VERBOSE – DLT\_LOG\_WARN –

[DltLogLevelThreshold](#page-109-1) 0..\* This container contains a preconfiguration of ApplicationId /

+literal

+literal

+literal

+literal

+literal

+reference

**Figure 10.6: DltLogLevelSetting**

109 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

+literal

+literal

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

EcucParamConfContainerDef DltDefaultLogLevel:

+parameter

+subContainer

**Container Name Multiplicity Scope / Dependency**

EcucEnumerationParamDef

DltLogLevelThreshold: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Value Configuration Class**

**Included Containers**

DltLogLevelSetting:

AUTOSAR CP R23-11

DltThreshold: EcucEnumerationParamDef

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+destination

<span id="page-109-0"></span>**10.1.11 DltLogLevelThreshold**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00894]**

**Parent Container** [DltLogLevelThreshold](#page-109-1)

**Type** Reference to [DltSwcContext](#page-101-2)

**Parameter Name** DltLogLevelThresholdSwcContextRef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_Dlt\_00865] Container Name** DltLogLevelThreshold **Parent Container** [DltLogLevelSetting](#page-107-4)

**SWS Item [ECUC\_Dlt\_00866] Parameter Name** DltThreshold

**Parent Container** [DltLogLevelThreshold](#page-109-1) **Description** LogLevel Threshold

**Type** EcucEnumerationParamDef

**Description** This container contains a preconfiguration of ApplicationId / ContextId pairs and their

DLT\_LOG\_DEBUG – DLT\_LOG\_ERROR – DLT\_LOG\_FATAL – DLT\_LOG\_INFO – DLT\_LOG\_OFF – DLT\_LOG\_VERBOSE –

DLT\_LOG\_WARN –

**Description** Reference to an ApplicationId/ContextId pair to which a LogLevel threshold is assigned.

110 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-109-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-109-1"></span>assigned LogLevel threshold.

<span id="page-110-0"></span>**10.1.12 DltLogChannelAssignment**

**SWS Item [ECUC\_Dlt\_00887] Container Name** DltLogChannelAssignment

**SWS Item [ECUC\_Dlt\_00896]**

**SWS Item [ECUC\_Dlt\_00888] Parameter Name** DltLogChannelRef

**Parent Container** [DltLogChannelAssignment](#page-110-4)

**Type** Reference to [DltLogChannel](#page-113-1)

**Parent Container** [DltLogChannelAssignment](#page-110-4)

**Type** Reference to [DltSwcContext](#page-101-2)

**Parameter Name** DltLogChannelAssignmentSwcContextRef

**Description** This container contains a preconfiguration of ApplicationId / ContextId pairs and their

**Description** Reference to an ApplicationId/ContextId pair that is assigned to a DltLogChannel.

**Description** Reference to a DltLogChannel that is assigned to an ApplicationId / ContextId pair.

<span id="page-110-3"></span>5

111 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-110-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-110-4"></span>assigned log channel.

**Parent Container** [DltLogOutput](#page-112-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-110-1"></span>**10.1.13 DltTraceStatusSetting**

**SWS Item [ECUC\_Dlt\_00869] Container Name** DltTraceStatusSetting

**Parent Container** [DltConfigSet](#page-102-2)

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Scope / Dependency**

<span id="page-111-2"></span>4

**Description** This is the effective trace status used in case no filter matches the given ApplicationId

[DltTraceStatusAssignment](#page-111-1) 0..\* This container contains a preconfiguration of ApplicationId /

DltDefaultTraceStatus: EcucBooleanParamDef

DltTraceStatusAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.7: DltTraceStatusSetting**

**Description** This container contains a preconfiguration of ApplicationId / ContextId pairs and their

<span id="page-111-1"></span>5

112 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

assigned trace status.

and ContextId. This can be seen as a fall-through filter definition with wildcard for ApplicationId and ContextId, which will be used, when no other filter matches.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ContextId pairs and their assigned trace status.

+reference

+parameter

DltTraceStatus: EcucBooleanParamDef

DltTraceStatusAssignmentSwcContextRef: EcucReferenceDef

DltSwcContext: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Description** Contains settings for trace status

**SWS Item [ECUC\_Dlt\_00870] Parameter Name** DltDefaultTraceStatus **Parent Container** [DltTraceStatusSetting](#page-110-3)

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

+parameter

+subContainer

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

DltTraceStatusSetting: EcucParamConfContainerDef

<span id="page-111-0"></span>**10.1.14 DltTraceStatusAssignment**

**SWS Item [ECUC\_Dlt\_00871] Container Name** DltTraceStatusAssignment **Parent Container** [DltTraceStatusSetting](#page-110-3)

**Post-Build Variant Multiplicity** true

**Value Configuration Class**

**Included Containers**

4

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

<span id="page-112-0"></span>**10.1.15 DltLogOutput**

**Configuration Parameters**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00895]**

**SWS Item [ECUC\_Dlt\_00875] Container Name** DltLogOutput **Parent Container** [DltConfigSet](#page-102-2)

**SWS Item [ECUC\_Dlt\_00889] Parameter Name** DltDefaultLogChannelRef

**Parent Container** [DltLogOutput](#page-112-3)

**Description** Contains settings for log/trace message output

**Parent Container** [DltTraceStatusAssignment](#page-111-1)

**Type** Reference to [DltSwcContext](#page-101-2)

**Parameter Name** DltTraceStatusAssignmentSwcContextRef

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00874] Parameter Name** DltTraceStatus

**Parent Container** [DltTraceStatusAssignment](#page-111-1)

**Type** EcucBooleanParamDef

**Description** Trace status for the given ApplicationId/ContextId tuple.

<span id="page-112-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to an ApplicationId/ContextId pair to which a DltTraceStatus is assigned.

**Description** Reference to the default log channel, which has to be used for a log/trace output, if no

<span id="page-112-1"></span>5

113 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-112-3"></span>other match has been found.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+subContainer

ContextId pairs and their assigned log channel.

+destination

lowerMultiplicity = 1 upperMultiplicity = \*

DltLogChannelRef: EcucReferenceDef

+reference

+reference

DltLogChannel: EcucParamConfContainerDef

DltLogChannelAssignmentSwcContextRef: EcucReferenceDef

> DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

DltDefaultLogChannelRef: EcucReferenceDef

+destination

**Multiplicity** 1

**Post-Build Variant Value** true

DltLogOutput: EcucParamConfContainerDef

<span id="page-113-0"></span>**10.1.16 DltLogChannel**

**Configuration Parameters**

**SWS Item [ECUC\_Dlt\_00876] Container Name** DltLogChannel **Parent Container** [DltLogOutput](#page-112-3)

**Description** Contains settings for log/trace message output

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Type** Reference to [DltLogChannel](#page-113-1)

**Container Name Multiplicity Scope / Dependency**

+subContainer

[DltLogChannel](#page-113-1) 1..\* Contains settings for log/trace message output

[DltLogChannelAssignment](#page-110-4) 0..\* This container contains a preconfiguration of ApplicationId /

DltLogChannelAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-113-1"></span>**Figure 10.8: DltLogOutput**

114 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**SWS Item [ECUC\_Dlt\_00886]**

**Type** EcucFloatParamDef

**Range** [0.001 .. 1]

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00881] Parameter Name** DltLogChannelBufferSize

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [DltLogChannel](#page-113-1)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00877] Parameter Name** DltLogChannelId **Parent Container** [DltLogChannel](#page-113-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00882]**

**Parent Container** [DltLogChannel](#page-113-1)

**Parameter Name** DltLogChannelMaxMessageLength

**Parent Container** [DltLogChannel](#page-113-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** DltLogChannelBufferOverflowTimer

<span id="page-114-1"></span>overflow occurred.

**Description** Buffer size in bytes for the LogChannel specific message buffer.

**Description** Specifies the cycle time in seconds for resetting the buffer overflow flag in case a buffer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Description** This is the 4 ASCII character long name of the log channel as used in the Dlt control messages as parameter name Dlt\_interface

<span id="page-114-0"></span>5

115 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

<span id="page-115-0"></span>VARIANT-POST-BUILD

4

**Post-build time** –

**Description** The maximum amount of retries for sending a Dlt log or trace message.

**Description** Segmentation will be used if a DLT message is larger than Pdu length.

DLT\_LOG\_ERROR –

<span id="page-115-1"></span>5

116 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Description** The maximum length of a Dlt log or trace message.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 8 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00884]**

**Type** EcucIntegerParamDef

**Parent Container** [DltLogChannel](#page-113-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00916]**

**Type** EcucBooleanParamDef

**Parent Container** [DltLogChannel](#page-113-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dlt\_00878] Parameter Name** DltLogChannelThreshold

**Type** EcucEnumerationParamDef

**Range** DLT\_LOG\_DEBUG –

**Parent Container** [DltLogChannel](#page-113-1) **Description** LogLevel Threshold

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** DltLogChannelSegmentationSupported

**Parameter Name** DltLogChannelMaxNumOfRetries

**Type** EcucIntegerParamDef

VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-116-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE,

**Link time** X VARIANT-LINK-TIME

dependency: DltGeneralTrafficShapingSupport enabled

**Description** Specifies the cycle time in seconds of the transmit functionality of this log channel.

117 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DLT\_LOG\_FATAL – DLT\_LOG\_INFO – DLT\_LOG\_OFF – DLT\_LOG\_VERBOSE – DLT\_LOG\_WARN –

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00883]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [DltLogChannel](#page-113-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dlt\_00885]**

**Type** EcucFloatParamDef

**Parent Container** [DltLogChannel](#page-113-1)

**Range** [0.001 .. 1]

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** DltLogChannelTransmitCycle

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** DltLogChannelTrafficShapingBandwidth

**Description** Set the maximum possible bandwith in bit/s.

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00879] Parameter Name** DltLogTraceStatusFlag **Parent Container** [DltLogChannel](#page-113-1)

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Description** Parameter to turn on/off tracing on this LogChannel completely.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

module's Tx Pdus.

[DltTxPdu](#page-119-2) 1 Contains the configuration parameters of the AUTOSAR Dlt

118 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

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

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

DltTxPduUsesTp: EcucBooleanParamDef

+parameter

+parameter

+parameter

**Figure 10.9: DltLogChannel**

119 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

+parameter

+reference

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

+subContainer

+parameter

min = 0 max = 4294967295

min = 8 max = 65535

+parameter

+parameter

+parameter

+parameter

AUTOSAR CP R23-11

DLT\_LOG\_OFF: EcucEnumerationLiteralDef

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-119-0"></span>**10.1.17 DltTxPdu**

**Configuration Parameters**

**SWS Item [ECUC\_Dlt\_00907]**

**SWS Item [ECUC\_Dlt\_00893]**

**Parameter Name** DltTxPduId **Parent Container** [DltTxPdu](#page-119-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dlt\_00892] Parameter Name** DltTxPduRef **Parent Container** [DltTxPdu](#page-119-2)

**Value Configuration Class**

**SWS Item [ECUC\_Dlt\_00913] Parameter Name** DltTxPduUsesTp **Parent Container** [DltTxPdu](#page-119-2)

**Type** EcucBooleanParamDef

**Description** Contains the configuration parameters of the AUTOSAR Dlt module's Tx Pdus.

**Description** The numerical value used as the ID of this I-PDU. This handle Id is used for the APIs

respectively confirm transmissions of I-PDUs.

**Description** If set to TRUE, the PDU is transmitted using the TP API. If FALSE, the IF API is used.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

5

120 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

COM-Stack.

<span id="page-119-2"></span><span id="page-119-1"></span>calls Dlt\_TxConfirmation, Dlt\_TriggerTransmit, Dlt\_TriggerIPDUSend or Dlt\_Trigger IPDUSendWithMetaData, Dlt\_CopyTxData and Dlt\_TpTxConfirmation to transmit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** DltTxPdu **Parent Container** [DltLogChannel](#page-113-1)

4

**Description** Contains the Pdu IDs to be used for Dlt control messages reception.

**Description** The numerical value used as the ID of this I-PDU. The DltRxPduId is required by the

Data to receive I-PDUs from the PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-120-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

121 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

API calls Dlt\_RxIndication, Dlt\_TpRxIndication, Dlt\_StartOfReception and Dlt\_CopyRx

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dlt\_00900]**

**SWS Item [ECUC\_Dlt\_00899]**

**Parameter Name** DltRxPduId **Parent Container** [DltRxPdu](#page-120-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dlt\_00912] Parameter Name** DltRxPduUsesTp **Parent Container** [DltRxPdu](#page-120-1)

**Container Name** DltRxPdu **Parent Container** [DltConfigSet](#page-102-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-120-0"></span>**10.1.18 DltRxPdu**

4 **Description** If set to TRUE, the PDU is received using the TP API. If FALSE, the IF API is used.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW

122 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

Additional module-specific published parameters are listed below if applicable.

environment. It thus contains version and manufacturer information.

COM-Stack.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dlt\_00898] Parameter Name** DltRxPduRef **Parent Container** [DltRxPdu](#page-120-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-121-0"></span>**10.2 Published Information**

**Value Configuration Class**

**Type** EcucBooleanParamDef

<span id="page-122-0"></span>**A Mentioned Class Tables**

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

<span id="page-122-2"></span>**Table A.1: PPortPrototype**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port requires.

<span id="page-122-3"></span>**Table A.2: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

Boolean 0..1 attr If set to true, this attribute indicates that the enclosing

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

5

123 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Stereotypes:** isOfType

RPortPrototype may be left unconnected and that this

aspect has explicitly been considered in the

software-component's design.

**Stereotypes:** isOfType

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *PortPrototype*, *[Referrable](#page-122-3)*

<span id="page-122-1"></span>*MultilanguageReferrable*, *PortPrototype*, *[Referrable](#page-122-3)*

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

<span id="page-123-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.3: Referrable**

124 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

*Class Referrable* (abstract)

shortName Fragment

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These specification

<span id="page-124-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

<span id="page-124-0"></span>**B Change History**

**lease R23-11**

**Number Heading**

[\[SWS\\_Dlt\\_00003\]](#page-24-2) [\[SWS\\_Dlt\\_00005\]](#page-24-4) [\[SWS\\_Dlt\\_00021\]](#page-19-1) [\[SWS\\_Dlt\\_00022\]](#page-20-2) [\[SWS\\_Dlt\\_00023\]](#page-20-3) [\[SWS\\_Dlt\\_00027\]](#page-21-6) [\[SWS\\_Dlt\\_00031\]](#page-24-3) [\[SWS\\_Dlt\\_00078\]](#page-25-1)

items do not appear as hyperlinks in the document.

<span id="page-124-2"></span>**B.1.1 Added Specification Items in R23-11**

[\[SWS\\_Dlt\\_00224\]](#page-43-4) Definition of datatype Dlt\_MessageType

[\[SWS\\_Dlt\\_00228\]](#page-43-5) Definition of datatype Dlt\_MessageIDType

[\[SWS\\_Dlt\\_00239\]](#page-44-4) Definition of API function Dlt\_Init

[\[SWS\\_Dlt\\_00241\]](#page-46-2) Definition of API function Dlt\_SendLogMessage [\[SWS\\_Dlt\\_00243\]](#page-45-1) Definition of API function Dlt\_SendTraceMessage [\[SWS\\_Dlt\\_00245\]](#page-46-3) Definition of API function Dlt\_RegisterContext [\[SWS\\_Dlt\\_00252\]](#page-49-2) Definition of API function Dlt\_SetLogLevel [\[SWS\\_Dlt\\_00254\]](#page-49-3) Definition of API function Dlt\_SetTraceStatus

[\[SWS\\_Dlt\\_00225\]](#page-80-6) Definition of ImplementationDataType Dlt\_SessionIDType [\[SWS\\_Dlt\\_00226\]](#page-79-5) Definition of ImplementationDataType Dlt\_ApplicationIDType [\[SWS\\_Dlt\\_00227\]](#page-79-6) Definition of ImplementationDataType Dlt\_ContextIDType

[\[SWS\\_Dlt\\_00233\]](#page-43-6) Definition of datatype Dlt\_MessageNetworkTraceInfoType

[\[SWS\\_Dlt\\_00229\]](#page-82-4) Definition of ImplementationDataType Dlt\_MessageOptionsType [\[SWS\\_Dlt\\_00230\]](#page-83-7) Definition of ImplementationDataType Dlt\_MessageLogLevelType [\[SWS\\_Dlt\\_00231\]](#page-83-8) Definition of ImplementationDataType Dlt\_MessageTraceType [\[SWS\\_Dlt\\_00232\]](#page-85-7) Definition of ImplementationDataType Dlt\_LogChannelNameType

[\[SWS\\_Dlt\\_00235\]](#page-84-4) Definition of ImplementationDataType Dlt\_MessageArgumentCount [\[SWS\\_Dlt\\_00236\]](#page-82-5) Definition of ImplementationDataType Dlt\_MessageLogInfoType [\[SWS\\_Dlt\\_00237\]](#page-84-5) Definition of ImplementationDataType Dlt\_MessageTraceInfoType

5

125 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

4

[\[SWS\\_Dlt\\_00259\]](#page-66-2) Definition of configurable interface Dlt\_InjectCall\_<SESSION>

[\[SWS\\_Dlt\\_00271\]](#page-44-5) Definition of API function Dlt\_GetVersionInfo [\[SWS\\_Dlt\\_00272\]](#page-59-3) Definition of callback function Dlt\_RxIndication [\[SWS\\_Dlt\\_00273\]](#page-60-1) Definition of callback function Dlt\_TxConfirmation

[\[SWS\\_Dlt\\_00432\]](#page-48-1) Definition of API function Dlt\_DetForwardErrorTrace

[\[SWS\\_Dlt\\_00495\]](#page-75-8) Definition of ClientServerInterface DltSwcMessageService [\[SWS\\_Dlt\\_00496\]](#page-74-3) Definition of ClientServerInterface LogTraceSessionControl

[\[SWS\\_Dlt\\_00498\]](#page-73-4) Definition of ClientServerInterface InjectionCallback [\[SWS\\_Dlt\\_00499\]](#page-86-7) Definition of Port ControlService provided by module Dlt

[\[SWS\\_Dlt\\_00643\]](#page-17-3) Supported Service ID to Dlt Command Name mapping

5

126 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

[\[SWS\\_Dlt\\_00516\]](#page-61-2) Definition of callback function Dlt\_CopyTxData

[\[SWS\\_Dlt\\_00437\]](#page-42-4) Definition of datatype Dlt\_ConfigType

**Number Heading**

[\[SWS\\_Dlt\\_00276\]](#page-21-4) [\[SWS\\_Dlt\\_00277\]](#page-22-0) [\[SWS\\_Dlt\\_00278\]](#page-22-1) [\[SWS\\_Dlt\\_00279\]](#page-22-2) [\[SWS\\_Dlt\\_00280\]](#page-22-3) [\[SWS\\_Dlt\\_00281\]](#page-22-4) [\[SWS\\_Dlt\\_00282\]](#page-22-5) [\[SWS\\_Dlt\\_00283\]](#page-22-6) [\[SWS\\_Dlt\\_00284\]](#page-21-3) [\[SWS\\_Dlt\\_00285\]](#page-21-5) [\[SWS\\_Dlt\\_00332\]](#page-20-4) [\[SWS\\_Dlt\\_00335\]](#page-21-7) [\[SWS\\_Dlt\\_00337\]](#page-22-7) [\[SWS\\_Dlt\\_00350\]](#page-25-2) [\[SWS\\_Dlt\\_00376\]](#page-23-4) [\[SWS\\_Dlt\\_00377\]](#page-23-5) [\[SWS\\_Dlt\\_00430\]](#page-23-3)

[\[SWS\\_Dlt\\_00449\]](#page-25-3) [\[SWS\\_Dlt\\_00451\]](#page-25-4) [\[SWS\\_Dlt\\_00453\]](#page-44-3) [\[SWS\\_Dlt\\_00484\]](#page-22-8)

[\[SWS\\_Dlt\\_00632\]](#page-22-9)

[\[SWS\\_Dlt\\_00644\]](#page-18-2) [\[SWS\\_Dlt\\_00645\]](#page-19-2) [\[SWS\\_Dlt\\_00646\]](#page-19-3) [\[SWS\\_Dlt\\_00647\]](#page-19-4) [\[SWS\\_Dlt\\_00648\]](#page-24-5)

4

5

127 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Number Heading**

[\[SWS\\_Dlt\\_00649\]](#page-24-6) [\[SWS\\_Dlt\\_00650\]](#page-27-1) [\[SWS\\_Dlt\\_00651\]](#page-27-0) [\[SWS\\_Dlt\\_00652\]](#page-28-2) [\[SWS\\_Dlt\\_00653\]](#page-28-3) [\[SWS\\_Dlt\\_00654\]](#page-28-4) [\[SWS\\_Dlt\\_00655\]](#page-28-5) [\[SWS\\_Dlt\\_00656\]](#page-28-6) [\[SWS\\_Dlt\\_00657\]](#page-28-7) [\[SWS\\_Dlt\\_00658\]](#page-28-8) [\[SWS\\_Dlt\\_00659\]](#page-28-9) [\[SWS\\_Dlt\\_00660\]](#page-33-2) [\[SWS\\_Dlt\\_00661\]](#page-29-1) [\[SWS\\_Dlt\\_00662\]](#page-29-2) [\[SWS\\_Dlt\\_00663\]](#page-29-3) [\[SWS\\_Dlt\\_00664\]](#page-29-4) [\[SWS\\_Dlt\\_00665\]](#page-30-2) [\[SWS\\_Dlt\\_00666\]](#page-30-3) [\[SWS\\_Dlt\\_00667\]](#page-30-4) [\[SWS\\_Dlt\\_00668\]](#page-30-5) [\[SWS\\_Dlt\\_00669\]](#page-31-2) [\[SWS\\_Dlt\\_00670\]](#page-31-3) [\[SWS\\_Dlt\\_00671\]](#page-31-4) [\[SWS\\_Dlt\\_00672\]](#page-31-5) [\[SWS\\_Dlt\\_00673\]](#page-32-1) [\[SWS\\_Dlt\\_00674\]](#page-32-2) [\[SWS\\_Dlt\\_00675\]](#page-33-3) [\[SWS\\_Dlt\\_00676\]](#page-33-4) [\[SWS\\_Dlt\\_00677\]](#page-33-5) [\[SWS\\_Dlt\\_00678\]](#page-33-6) [\[SWS\\_Dlt\\_00679\]](#page-33-7) [\[SWS\\_Dlt\\_00680\]](#page-33-8) [\[SWS\\_Dlt\\_00681\]](#page-33-9) [\[SWS\\_Dlt\\_00682\]](#page-33-10) [\[SWS\\_Dlt\\_00683\]](#page-34-1) [\[SWS\\_Dlt\\_00684\]](#page-34-2) [\[SWS\\_Dlt\\_00685\]](#page-34-3) [\[SWS\\_Dlt\\_00686\]](#page-34-4) [\[SWS\\_Dlt\\_00687\]](#page-34-5)

4

[\[SWS\\_Dlt\\_00727\]](#page-40-4) Definiton of development errors in module Dlt

5

128 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Number Heading**

[\[SWS\\_Dlt\\_00688\]](#page-34-6) [\[SWS\\_Dlt\\_00689\]](#page-34-7) [\[SWS\\_Dlt\\_00690\]](#page-34-8) [\[SWS\\_Dlt\\_00691\]](#page-34-9) [\[SWS\\_Dlt\\_00692\]](#page-34-10) [\[SWS\\_Dlt\\_00693\]](#page-34-11) [\[SWS\\_Dlt\\_00694\]](#page-35-3) [\[SWS\\_Dlt\\_00695\]](#page-35-4) [\[SWS\\_Dlt\\_00696\]](#page-35-5) [\[SWS\\_Dlt\\_00697\]](#page-35-6) [\[SWS\\_Dlt\\_00698\]](#page-35-7) [\[SWS\\_Dlt\\_00699\]](#page-35-8) [\[SWS\\_Dlt\\_00700\]](#page-35-9) [\[SWS\\_Dlt\\_00701\]](#page-35-10) [\[SWS\\_Dlt\\_00702\]](#page-36-4) [\[SWS\\_Dlt\\_00703\]](#page-36-5) [\[SWS\\_Dlt\\_00704\]](#page-36-6) [\[SWS\\_Dlt\\_00705\]](#page-36-7) [\[SWS\\_Dlt\\_00706\]](#page-36-8) [\[SWS\\_Dlt\\_00708\]](#page-36-9) [\[SWS\\_Dlt\\_00709\]](#page-36-10) [\[SWS\\_Dlt\\_00710\]](#page-37-1) [\[SWS\\_Dlt\\_00711\]](#page-37-2) [\[SWS\\_Dlt\\_00712\]](#page-37-3) [\[SWS\\_Dlt\\_00713\]](#page-37-4) [\[SWS\\_Dlt\\_00714\]](#page-37-5) [\[SWS\\_Dlt\\_00715\]](#page-38-6) [\[SWS\\_Dlt\\_00716\]](#page-38-7) [\[SWS\\_Dlt\\_00717\]](#page-38-8) [\[SWS\\_Dlt\\_00718\]](#page-38-9) [\[SWS\\_Dlt\\_00719\]](#page-38-10) [\[SWS\\_Dlt\\_00720\]](#page-39-3) [\[SWS\\_Dlt\\_00721\]](#page-39-4) [\[SWS\\_Dlt\\_00722\]](#page-39-5) [\[SWS\\_Dlt\\_00723\]](#page-39-6) [\[SWS\\_Dlt\\_00724\]](#page-39-7) [\[SWS\\_Dlt\\_00725\]](#page-39-8) [\[SWS\\_Dlt\\_00726\]](#page-39-9)

4

[\[SWS\\_Dlt\\_00730\]](#page-85-8) Definition of ImplementationDataType Dlt\_AssignmentOperation

**Number Heading**

[\[SWS\\_Dlt\\_00729\]](#page-51-2)

[\[SWS\\_Dlt\\_00734\]](#page-51-3) [\[SWS\\_Dlt\\_00735\]](#page-51-4)

[\[SWS\\_Dlt\\_00737\]](#page-51-6) [\[SWS\\_Dlt\\_00738\]](#page-51-7)

[\[SWS\\_Dlt\\_00741\]](#page-53-5) [\[SWS\\_Dlt\\_00742\]](#page-53-6)

[\[SWS\\_Dlt\\_00744\]](#page-53-8) [\[SWS\\_Dlt\\_00745\]](#page-54-4)

[\[SWS\\_Dlt\\_00747\]](#page-54-6) [\[SWS\\_Dlt\\_00748\]](#page-54-7)

[\[SWS\\_Dlt\\_00755\]](#page-60-2)

[\[SWS\\_Dlt\\_00758\]](#page-64-4) [\[SWS\\_Dlt\\_00759\]](#page-65-3) [\[SWS\\_Dlt\\_00760\]](#page-65-4) [\[SWS\\_Dlt\\_00761\]](#page-65-5)

[\[SWS\\_Dlt\\_00765\]](#page-19-5) [\[SWS\\_Dlt\\_00766\]](#page-19-6) [\[SWS\\_Dlt\\_00768\]](#page-19-7)

[\[SWS\\_Dlt\\_00728\]](#page-41-4) Definiton of runtime errors in module Dlt

[\[SWS\\_Dlt\\_00732\]](#page-50-5) Definition of API function Dlt\_GetLogInfo

[\[SWS\\_Dlt\\_00733\]](#page-50-6) Definition of API function Dlt\_GetDefaultLogLevel

[\[SWS\\_Dlt\\_00736\]](#page-51-5) Definition of API function Dlt\_StoreConfiguration

[\[SWS\\_Dlt\\_00739\]](#page-52-4) Definition of API function Dlt\_ResetToFactoryDefault [\[SWS\\_Dlt\\_00740\]](#page-53-4) Definition of API function Dlt\_SetDefaultLogLevel

[\[SWS\\_Dlt\\_00743\]](#page-53-7) Definition of API function Dlt\_SetDefaultTraceStatus

[\[SWS\\_Dlt\\_00746\]](#page-54-5) Definition of API function Dlt\_GetDefaultTraceStatus

[\[SWS\\_Dlt\\_00749\]](#page-54-8) Definition of API function Dlt\_GetLogChannelNames

[\[SWS\\_Dlt\\_00751\]](#page-55-5) Definition of API function Dlt\_SetLogChannelAssignment [\[SWS\\_Dlt\\_00752\]](#page-56-2) Definition of API function Dlt\_SetLogChannelThreshold [\[SWS\\_Dlt\\_00753\]](#page-57-4) Definition of API function Dlt\_GetLogChannelThreshold

[\[SWS\\_Dlt\\_00750\]](#page-55-4) Definition of API function Dlt\_GetTraceStatus

[\[SWS\\_Dlt\\_00754\]](#page-59-4) Definition of callback function Dlt\_TriggerTransmit

[\[SWS\\_Dlt\\_00756\]](#page-61-3) Definition of callback function Dlt\_TpTxConfirmation

[\[SWS\\_Dlt\\_00762\]](#page-65-6) Definition of mandatory interfaces in module Dlt [\[SWS\\_Dlt\\_00763\]](#page-66-3) Definition of optional interfaces in module Dlt

[\[SWS\\_Dlt\\_00769\]](#page-47-1) Definition of API function Dlt\_UnregisterContext [\[SWS\\_Dlt\\_00770\]](#page-52-5) Definition of API function Dlt\_SetMessageFiltering

5

129 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

4

[\[SWS\\_Dlt\\_00772\]](#page-67-7) Definition of ClientServerInterface DltControlService

[\[SWS\\_Dlt\\_00778\]](#page-86-8) Definition of Port InjectCallback\_{SW-C} required by module Dlt

[\[SWS\\_Dlt\\_00779\]](#page-87-4) Definition of Port SessionControlCallback\_{SW-C} required by module Dlt

[\[SWS\\_Dlt\\_91001\]](#page-87-5) Definition of Port SwcMessageService\_{SW-C} provided by module Dlt

[\[SWS\\_Dlt\\_91002\]](#page-80-7) Definition of ImplementationDataType Dlt\_LogInfoType

[\[SWS\\_Dlt\\_91005\]](#page-64-5) Definition of scheduled function Dlt\_TxFunction [\[SWS\\_Dlt\\_91006\]](#page-62-1) Definition of callback function Dlt\_StartOfReception [\[SWS\\_Dlt\\_91007\]](#page-63-1) Definition of callback function Dlt\_TpRxIndication [\[SWS\\_Dlt\\_91008\]](#page-64-6) Definition of callback function Dlt\_CopyRxData [\[SWS\\_Dlt\\_91009\]](#page-42-6) Definition of imported datatypes of module Dlt

<span id="page-129-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-129-1"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Dlt\\_91003\]](#page-80-8) Definition of ImplementationDataType Dlt\_ContextIdInfoType [\[SWS\\_Dlt\\_91004\]](#page-81-2) Definition of ImplementationDataType Dlt\_ApplicationIdInfoType

[\[SWS\\_Dlt\\_91010\]](#page-86-9) Definition of ImplementationDataType Dlt\_MessageAttributesType [\[SWS\\_Dlt\\_91011\]](#page-57-5) Definition of API function Dlt\_SendLogMessageWithAttributes [\[SWS\\_Dlt\\_91012\]](#page-58-2) Definition of API function Dlt\_SendTraceMessageWithAttributes

[\[SWS\\_Dlt\\_91013\]](#page-85-9) Definition of ImplementationDataType Dlt\_LogChannelNameInfoType

**Table B.1: Added Specification Items in R23-11**

130 of 130 Document ID 351: AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace

**Number Heading**

[\[SWS\\_Dlt\\_00773\]](#page-20-5) [\[SWS\\_Dlt\\_00774\]](#page-20-6) [\[SWS\\_Dlt\\_00775\]](#page-38-11) [\[SWS\\_Dlt\\_00776\]](#page-40-5) [\[SWS\\_Dlt\\_00777\]](#page-40-6)

[\[SWS\\_Dlt\\_00780\]](#page-32-3) [\[SWS\\_Dlt\\_00782\]](#page-27-2) [\[SWS\\_Dlt\\_00783\]](#page-27-3) [\[SWS\\_Dlt\\_00784\]](#page-34-12) [\[SWS\\_Dlt\\_00785\]](#page-34-13) [\[SWS\\_Dlt\\_00787\]](#page-26-1)

none

none