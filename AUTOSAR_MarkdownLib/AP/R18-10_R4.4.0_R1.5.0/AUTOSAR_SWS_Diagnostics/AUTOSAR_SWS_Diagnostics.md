**Document Title** Specification of Diagnostics

**Document Change History**

• Diagnostic Protocol replaced by Diagnostic Conversations

• Chapter 7 overall rework and

CommunicationControl, EcuReset

• Chapter 8 split into chapter 8 (C++ API) and chapter 9 (Service

• Chapter 7.1. Software Cluster added • Chapter 7.2. Diagnostic Service

Management, common parts for all

• Chapter 7.3. Event Management, several additions and rework • Chapter 8. API specification,

• Introduction of SoftwareCluster in

Document ID 723: AUTOSAR\_SWS\_Diagnostics

• Additional UDS services like

• ResponseOnEvent,

added

updates

Interfaces)

services separated

complete rework

• General API rework • TP Plug-in interface

SecurityAccess

• Initial release

APIs

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 723

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 223

writing from the publisher.

**Table of Contents**

3 of 223

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-11-1) 12

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-14-1) 15

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-16-1) 17

[7 Functional specification](#page-22-1) 23

[6.1 Not applicable requirements](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 UDS Transport Layer](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.1 Support of proprietary UDS Transport Layer](#page-23-1) . . . . . . . . . 24 [7.1.1.1 Initialization, Starting and Stopping of a proprietary](#page-24-0)

[7.1.1.2 UDS message reception on a proprietary UDS](#page-25-0)

[7.1.1.3 UDS message transmission on a proprietary UDS](#page-27-0)

[7.2.1.2 Assignment of UDS requests to Diagnostic Conver-](#page-34-0)

[7.2.1.2.2 Replacement of Diagnostic Conversations and](#page-37-0)

[7.2.1.3 UDS request Validation/Verification](#page-38-0) . . . . . . . . . . 39

— AUTOSAR CONFIDENTIAL —

[7.2.1.2.3 Refusal of incoming diagnostic request](#page-37-1) . . . . 38

[7.1.1.4 Channel Notifications](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [7.1.2 DoIP](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.3 Dispatching of UDS Requests](#page-29-0) . . . . . . . . . . . . . . . . . 30 [7.2 Diagnostic Server](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.2.1 Diagnostic Communication Management](#page-30-1) . . . . . . . . . . . 31 [7.2.1.1 Diagnostic Conversations](#page-30-2) . . . . . . . . . . . . . . . 31

[UDS TransportLayer](#page-24-0) . . . . . . . . . . . . . . . . . . 25

[TransportLayer](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26

[TransportLayer](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28

[7.2.1.1.1 Parallel Client Handling Variants](#page-31-0) . . . . . . . . 32 [7.2.1.1.2 Life-cycle of a Diagnostic Conversation](#page-32-0) . . . . 33 [7.2.1.1.3 Diagnostic Conversation Service Interface](#page-33-0) . . 34

[sations](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.2.1.2.1 Prioritization](#page-36-0) . . . . . . . . . . . . . . . . . . . 37

[initial values](#page-37-0) . . . . . . . . . . . . . . . . . . . 38

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Further applicable specification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Known Limitations](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 AUTOSAR Diagnostic Extract Template \(DEXT\)](#page-9-1) . . . . . . . . . . . . . 10 [1.2 Software Cluster](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2.1 Diagnostic Server](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2.2 Diagnostic Managers external dependencies](#page-11-0) . . . . . . . . . 12

[7.2.1.3.1 UDS request format checks](#page-38-1) . . . . . . . . . . 39 [7.2.1.3.2 Supported service checks](#page-38-2) . . . . . . . . . . . 39 [7.2.1.3.3 Session and Security Checks](#page-39-0) . . . . . . . . . . 40

[7.2.1.3.5 Condition checks](#page-40-1) . . . . . . . . . . . . . . . . 41

[7.2.1.4.1 Positive and negative responses](#page-41-1) . . . . . . . . 42 [7.2.1.4.2 Suppression of responses](#page-41-2) . . . . . . . . . . . 42 [7.2.1.4.3 Sending busy Responses](#page-42-0) . . . . . . . . . . . . 43

[7.2.1.6.1 Supported UDS Services](#page-43-1) . . . . . . . . . . . . 44 [7.2.1.6.2 Common service processing items](#page-44-0) . . . . . . . 45 [7.2.1.6.3 Service 0x10 – DiagnosticSessionControl](#page-44-1) . . . 45 [7.2.1.6.4 Service 0x11 – ECUReset](#page-45-0) . . . . . . . . . . . 46 [7.2.1.6.5 Service 0x14 – ClearDiagnosticInformation](#page-46-0) . . 47 [7.2.1.6.5.1 Clearing user-defined fault memory](#page-48-0) . . 49 [7.2.1.6.6 Service 0x19 – ReadDTCInformation](#page-49-0) . . . . . 50 [7.2.1.6.6.1 SF 0x01 – reportNumberOfDTCBySta-](#page-49-1)

[7.2.1.6.6.2 SF 0x02 – reportDTCByStatusMask](#page-49-2) . . 50

[7.2.1.6.6.3 SF 0x04 – reportDTCSnapshotRecord-](#page-50-0)

[7.2.1.6.6.4 SF 0x06 – reportDTCExtDataRecord-](#page-50-1)

[7.2.1.6.6.5 SF 0x07 – reportNumberOfDTCBy-](#page-50-2)

[7.2.1.6.6.6 SF 0x14 – reportDTCFaultDetection-](#page-51-0)

[7.2.1.6.6.7 SF 0x17 – reportUserDefMemory-](#page-51-1)

[7.2.1.6.6.8 SF 0x18 – reportUserDefMemoryDTC-](#page-51-2)

[7.2.1.6.6.9 SF 0x19 – reportUserDefMemory-](#page-51-3)

[7.2.1.6.7 Service 0x22 – ReadDataByIdentifier](#page-52-0) . . . . . 53 [7.2.1.6.8 Service 0x27 – SecurityAccess](#page-53-0) . . . . . . . . . 54 [7.2.1.6.9 Service 0x28 – CommunicationControl](#page-55-0) . . . . 56 [7.2.1.6.10 Service 0x2E – WriteDataByIdentifier](#page-56-0) . . . . . 57 [7.2.1.6.11 Service 0x31 – RoutineControl](#page-56-1) . . . . . . . . . 57 [7.2.1.6.12 Service 0x34 – RequestDownload](#page-57-0) . . . . . . . 58 [7.2.1.6.13 Service 0x35 – RequestUpload](#page-58-0) . . . . . . . . 59 [7.2.1.6.14 Service 0x36 – TransferData](#page-58-1) . . . . . . . . . . 59 [7.2.1.6.15 Service 0x37 – RequestTransferExit](#page-59-0) . . . . . . 60

— AUTOSAR CONFIDENTIAL —

4 of 223

[DTCExtDataRecordByDTCNumber](#page-51-3)

[and Confirmation](#page-40-0) . . . . . . . . . . . . . . . . 41

[tusMask](#page-49-1) . . . . . . . . . . . . . . . . . . 50

[ByDTCNumber](#page-50-0) . . . . . . . . . . . . . 51

[ByDTCNumber](#page-50-1) . . . . . . . . . . . . . 51

[SeverityMaskRecord](#page-50-2) . . . . . . . . . . 51

[Counter](#page-51-0) . . . . . . . . . . . . . . . . . 52

[DTCByStatusMask](#page-51-1) . . . . . . . . . . . 52

[SnapshotRecordByDTCNumber](#page-51-2) . . . . 52

. . . . . . . . . . . . . . . . . . . . . . 52

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[7.2.1.3.4 Manufacturer and Supplier Permission Checks](#page-40-0)

[7.2.1.4 UDS response handling](#page-41-0) . . . . . . . . . . . . . . . . 42

[7.2.1.5 Keep track of active non-default sessions](#page-42-1) . . . . . . 43 [7.2.1.6 UDS service processing](#page-43-0) . . . . . . . . . . . . . . . . 44

[7.2.1.6.16 Service 0x3E – TesterPresent](#page-60-0) . . . . . . . . . 61 [7.2.1.6.17 Service 0x85 – ControlDTCSetting](#page-60-1) . . . . . . . 61 [7.2.1.6.18 Service 0x86 – ResponseOnEvent](#page-61-0) . . . . . . . 62

[7.2.2.1.1 Definition](#page-64-2) . . . . . . . . . . . . . . . . . . . . . 65 [7.2.2.1.2 Monitors](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66 [7.2.2.1.3 Reporting](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [7.2.2.1.4 Debouncing](#page-66-1) . . . . . . . . . . . . . . . . . . . 67 [7.2.2.1.4.1 Counter-based debouncing](#page-67-0) . . . . . . . 68 [7.2.2.1.4.2 Time-based debouncing](#page-69-0) . . . . . . . . . 70 [7.2.2.1.4.3 Debounce algorithm reset](#page-71-0) . . . . . . . . 72 [7.2.2.1.4.4 Dependencies to enable conditions](#page-72-0) . . 73

[7.2.2.1.4.5 Dependencies to UDS service 0x85](#page-73-0)

[7.2.2.2.1 Status processing](#page-73-2) . . . . . . . . . . . . . . . . 74 [7.2.2.2.2 Status change notifications](#page-74-0) . . . . . . . . . . . 75 [7.2.2.2.3 Indicators](#page-74-1) . . . . . . . . . . . . . . . . . . . . . 75 [7.2.2.2.4 User controlled WarningIndicatorRequest-bit](#page-75-0) . 76

[7.2.2.4.1 DTC Introduction](#page-77-0) . . . . . . . . . . . . . . . . . 78 [7.2.2.4.1.1 Format](#page-77-1) . . . . . . . . . . . . . . . . . . 78 [7.2.2.4.1.2 Groups](#page-78-0) . . . . . . . . . . . . . . . . . . 79 [7.2.2.4.2 Destination](#page-78-1) . . . . . . . . . . . . . . . . . . . . 79 [7.2.2.4.3 EnableConditions](#page-79-0) . . . . . . . . . . . . . . . . 80 [7.2.2.4.4 StorageConditions](#page-79-1) . . . . . . . . . . . . . . . . 80 [7.2.2.4.5 DTC related data](#page-79-2) . . . . . . . . . . . . . . . . 80 [7.2.2.4.5.1 Triggering for data storage](#page-80-0) . . . . . . . 81 [7.2.2.4.5.2 Storage of snapshot record data](#page-80-1) . . . . 81 [7.2.2.4.5.3 Storage of extended data](#page-81-0) . . . . . . . . 82 [7.2.2.4.6 Clearing DTCs](#page-81-1) . . . . . . . . . . . . . . . . . . 82 [7.2.2.4.6.1 Locking of the DTC clearing process by](#page-82-0)

[7.2.2.2 DTC Status processing](#page-73-1) . . . . . . . . . . . . . . . . 74

[7.2.2.3 Operation Cycles Management](#page-75-1) . . . . . . . . . . . . 76 [7.2.2.4 Event memory](#page-76-0) . . . . . . . . . . . . . . . . . . . . . 77

[ControlDTCSettings](#page-73-0) . . . . . . . . . . . 74

[an client](#page-82-0) . . . . . . . . . . . . . . . . . . 83

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[7.2.2.4.6.2 ClearConditions](#page-82-1) . . . . . . . . . . . . . 83 [7.2.2.4.6.3 DTC clearing triggered by application](#page-83-0) . 84 [7.2.2.4.7 Aging](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85 [7.2.2.4.8 NumberOfStoredEntries](#page-85-0) . . . . . . . . . . . . 86

[7.2.4.2.1 Supported Diagnostic Mappings](#page-88-1) . . . . . . . . 89 [7.2.4.2.2 Reading Diagnostic Data Identifier](#page-89-0) . . . . . . . 90

[7.2.3 Required Configuration](#page-85-1) . . . . . . . . . . . . . . . . . . . . . 86 [7.2.4 Diagnostic Data Management](#page-86-0) . . . . . . . . . . . . . . . . . 87 [7.2.4.1 Internal and External Diagnostic Data Elements](#page-86-1) . . . 87 [7.2.4.2 Reading and Writing Diagnostic Data Identifier](#page-88-0) . . . 89

— AUTOSAR CONFIDENTIAL —

5 of 223

[7.2.1.7 Cancellation of a Diagnostic Conversation](#page-62-0) . . . . . . 63 [7.2.2 Diagnostic Event Management](#page-64-0) . . . . . . . . . . . . . . . . . 65 [7.2.2.1 Diagnostic Events](#page-64-1) . . . . . . . . . . . . . . . . . . . 65

[7.2.4.2.3 Writing Diagnostic Data Identifier](#page-90-0) . . . . . . . 91 [7.2.4.2.4 Reading and writing VIN data](#page-91-0) . . . . . . . . . 92

[8.1.2.1.1 uds\\_transport::UsdMessage::Address](#page-95-1) . . . . . 96 [8.1.2.1.2 uds\\_transport::UsdMessage::MetaInfoMap](#page-95-2) . . 96 [8.1.2.1.3 uds\\_transport::UsdMessage::TargetAddressType](#page-96-0) 97 [8.1.2.1.4 uds\\_transport::UdsMessage::payload](#page-96-1) . . . . . 97

[8.1.2.2.1 uds\\_transport::UdsMessage::UdsMessage](#page-96-3) . . 97 [8.1.2.2.2 uds\\_transport::UdsMessage::~UdsMessage](#page-97-0) . 98 [8.1.2.2.3 uds\\_transport::UdsMessage::AddMetaInfo](#page-97-1) . . 98 [8.1.2.2.4 uds\\_transport::UdsMessage::GetPayload](#page-97-2) . . . 98 [8.1.2.2.5 uds\\_transport::UdsMessage::GetSa](#page-98-0) . . . . . . 99 [8.1.2.2.6 uds\\_transport::UdsMessage::GetTa](#page-99-0) . . . . . . 100 [8.1.2.2.7 uds\\_transport::UdsMessage::GetTaType](#page-99-1) . . . 100

[8.1.3.1.1 uds\\_transport::UdsTransportProtocolHandler::InitializationResult1](#page-100-2)01

[8.1.3.2.5 uds\\_transport::UdsTransportProtocolHandler::NotifyReestablishment1](#page-102-1)03

[8.1.4.1.1 uds\\_transport::UdsTransportProtocolMgr::GlobalChannelIdentifier1](#page-105-2)06

[8.1.4.2.1 uds\\_transport::UdsTransportProtocolMgr::ChannelReestablished1](#page-106-3)07

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[8.1.4.1.2 uds\\_transport::UdsTransportProtocolMgr::IndicationResult1](#page-106-0)07 [8.1.4.1.3 uds\\_transport::UdsTransportProtocolMgr::TransmissionResult1](#page-106-1)07

[8.1.3.2.2 uds\\_transport::UdsTransportProtocolHandler::~UdsTransport1](#page-101-2)02 [8.1.3.2.3 uds\\_transport::UdsTransportProtocolHandler::GetHandlerID1](#page-101-3)02

[8.1.3.2.4 uds\\_transport::UdsTransportProtocolHandler::Initialize1](#page-102-0)03

[8.1.3.2.6 uds\\_transport::UdsTransportProtocolHandler::Start1](#page-103-0)04 [8.1.3.2.7 uds\\_transport::UdsTransportProtocolHandler::Stop1](#page-104-0)05 [8.1.3.2.8 uds\\_transport::UdsTransportProtocolHandler::Transmit1](#page-104-1)05

[8.1.3.2.1 uds\\_transport::UdsTransportProtocolHandler::UdsTransportProtocolHandler1](#page-101-1)02

[8.1.2.2 Methods](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . . . . 97

[8.1.3 UdsTransportProtocolHandler Class](#page-100-0) . . . . . . . . . . . . . . 101 [8.1.3.1 Types](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 101

[8.1.4 UdsTransportProtocolMgr Class](#page-105-0) . . . . . . . . . . . . . . . . 106 [8.1.4.1 Types](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[8.1.4.2 Methods](#page-106-2) . . . . . . . . . . . . . . . . . . . . . . . . . 107

— AUTOSAR CONFIDENTIAL —

6 of 223

[8.1.3.2 Methods](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . 102

[8 API specification](#page-92-0) 93

[8.1 C++ UDS Transportlayer API Interfaces](#page-92-1) . . . . . . . . . . . . . . . . . 93 [8.1.1 UDS Transportlayer Types](#page-92-2) . . . . . . . . . . . . . . . . . . . 93 [8.1.1.1 uds\\_transport::ByteVector](#page-92-3) . . . . . . . . . . . . . . . 93 [8.1.1.2 uds\\_transport::ChannelID](#page-92-4) . . . . . . . . . . . . . . . 93 [8.1.1.3 uds\\_transport::Priority](#page-92-5) . . . . . . . . . . . . . . . . . 93 [8.1.1.4 uds\\_transport::ProtocolKind](#page-93-0) . . . . . . . . . . . . . . 94 [8.1.1.5 uds\\_transport::UdsMessageConstPtr](#page-93-1) . . . . . . . . . 94 [8.1.1.6 uds\\_transport::UdsMessagePtr](#page-94-0) . . . . . . . . . . . . 95 [8.1.1.7 uds\\_transport::UdsTransportProtocolHandlerID](#page-94-1) . . . 95 [8.1.2 UdsMessage Class](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . 95 [8.1.2.1 Types](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[8.1.4.2.2 uds\\_transport::UdsTransportProtocolMgr::HandleMessage1](#page-107-0)08 [8.1.4.2.3 uds\\_transport::UdsTransportProtocolMgr::HandlerStopped1](#page-107-1)08 [8.1.4.2.4 uds\\_transport::UdsTransportProtocolMgr::IndicateMessage1](#page-108-0)09 [8.1.4.2.5 uds\\_transport::UdsTransportProtocolMgr::NotifyMessageFailure1](#page-109-0)10 [8.1.4.2.6 uds\\_transport::UdsTransportProtocolMgr::TransmitConfirmation1](#page-109-1)10

[8.1.5 Sequence Diagramms of UDS Transport Layer Interaction](#page-110-0) . . 111 [8.1.5.1 Lifecycle](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.1.5.2 UDS Request Processing](#page-111-0) . . . . . . . . . . . . . . . 112 [8.1.5.3 UDS Response Transmission](#page-112-0) . . . . . . . . . . . . . 113 [8.1.5.4 Channel Reestablishment](#page-113-0) . . . . . . . . . . . . . . . 114

[9 Service Interfaces](#page-114-0) 115

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

7 of 223

[9.1 Type definitions](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [9.1.1 Diagnostic service management](#page-114-2) . . . . . . . . . . . . . . . . 115 [9.1.1.1 ActivityStatusType](#page-114-3) . . . . . . . . . . . . . . . . . . . 115 [9.1.1.2 DiagnosticSessionType](#page-114-4) . . . . . . . . . . . . . . . . 115 [9.1.1.3 DiagnosticSecurityLevelType](#page-115-0) . . . . . . . . . . . . . 116 [9.1.1.4 DiagnosticConversationIdentifierType](#page-115-1) . . . . . . . . . 116 [9.1.1.5 UdsAddressType](#page-115-2) . . . . . . . . . . . . . . . . . . . . 116 [9.1.1.6 ByteVectorType](#page-115-3) . . . . . . . . . . . . . . . . . . . . . 116 [9.1.1.7 MetaInfoType](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . 117

[9.1.1.7.1 Standardized key values](#page-116-1) . . . . . . . . . . . . 117

[9.1.1.8 KeyCompareResultType](#page-117-0) . . . . . . . . . . . . . . . . 118 [9.1.1.9 ControlDtcStatusType](#page-117-1) . . . . . . . . . . . . . . . . . 118 [9.1.1.10 CommunicationControlStatusType](#page-117-2) . . . . . . . . . . 118 [9.1.1.11 ConfirmationStatusType](#page-118-0) . . . . . . . . . . . . . . . . 119 [9.1.1.12 StateType](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.1.1.13 SIDType](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.1.1.14 VINType](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . 120 [9.1.1.15 ExecutionTypeType](#page-119-1) . . . . . . . . . . . . . . . . . . . 120 [9.1.1.16 RestartTypeType](#page-119-2) . . . . . . . . . . . . . . . . . . . . 120 [9.1.2 Event memory management](#page-119-3) . . . . . . . . . . . . . . . . . . 120 [9.1.2.1 MonitorActionType](#page-119-4) . . . . . . . . . . . . . . . . . . . 120 [9.1.2.2 DebouncingStateType](#page-120-0) . . . . . . . . . . . . . . . . . 121 [9.1.2.3 DTCFormatType](#page-121-0) . . . . . . . . . . . . . . . . . . . . 122 [9.1.2.4 DTCGroupType](#page-121-1) . . . . . . . . . . . . . . . . . . . . . 122 [9.1.2.5 DTCStatusChangedType](#page-121-2) . . . . . . . . . . . . . . . 122 [9.1.2.6 DTCType](#page-121-3) . . . . . . . . . . . . . . . . . . . . . . . . 122 [9.1.2.7 UdsDTCStatusByteType](#page-122-0) . . . . . . . . . . . . . . . . 123 [9.1.2.8 EventStatusByteType](#page-122-1) . . . . . . . . . . . . . . . . . . 123 [9.1.2.9 WIRStatusType](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [9.1.2.10 FaultDetectionCounterType](#page-123-1) . . . . . . . . . . . . . . 124 [9.1.2.11 IndicatorStatusTyp](#page-123-2) . . . . . . . . . . . . . . . . . . . 124 [9.1.2.12 InitMonitorReasonType](#page-123-3) . . . . . . . . . . . . . . . . . 124 [9.1.2.13 OperationCycleStateType](#page-124-0) . . . . . . . . . . . . . . . 125 [9.1.2.14 SnapshotDataRecordType](#page-124-1) . . . . . . . . . . . . . . . 125

[9.1.2.15 SnapshotDataRecordsType](#page-124-2) . . . . . . . . . . . . . . 125 [9.1.2.16 SnapshotRecordUpdatedType](#page-125-0) . . . . . . . . . . . . . 126 [9.1.2.17 SnapshotDataIdentifersType](#page-125-1) . . . . . . . . . . . . . . 126 [9.1.2.18 SnapshotDataIdentiferType](#page-125-2) . . . . . . . . . . . . . . 126 [9.1.3 Diagnostic Over IP](#page-125-3) . . . . . . . . . . . . . . . . . . . . . . . . 126 [9.1.3.1 GIDstatusType](#page-125-4) . . . . . . . . . . . . . . . . . . . . . 126 [9.1.3.2 GIDType](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . 127

[9.2 Provided Service Interfaces](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . 127 [9.2.1 Diagnostic service management](#page-126-2) . . . . . . . . . . . . . . . . 127 [9.2.1.1 DiagnosticServer](#page-126-3) . . . . . . . . . . . . . . . . . . . . 127 [9.2.1.2 DiagnosticConversation](#page-127-0) . . . . . . . . . . . . . . . . 128 [9.2.2 Event memory management](#page-129-0) . . . . . . . . . . . . . . . . . . 130 [9.2.2.1 DiagnosticEvent](#page-129-1) . . . . . . . . . . . . . . . . . . . . 130 [9.2.2.2 DTCInformation](#page-131-0) . . . . . . . . . . . . . . . . . . . . . 132 [9.2.2.3 DiagnosticMemory](#page-133-0) . . . . . . . . . . . . . . . . . . . 134 [9.2.2.4 EnableCondition](#page-134-0) . . . . . . . . . . . . . . . . . . . . 135 [9.2.2.5 StorageCondition](#page-135-0) . . . . . . . . . . . . . . . . . . . . 136 [9.2.2.6 ClearCondition](#page-136-0) . . . . . . . . . . . . . . . . . . . . . 137 [9.2.2.7 OperationCycle](#page-137-0) . . . . . . . . . . . . . . . . . . . . . 138 [9.2.2.8 Indicator](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . 139

[9.3 Required Service Interfaces](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . 139 [9.3.1 Diagnostic service management](#page-138-2) . . . . . . . . . . . . . . . . 139 [9.3.1.1 GenericUDSService](#page-138-3) . . . . . . . . . . . . . . . . . . 139 [9.3.1.2 ServiceManufacturerValidation](#page-141-0) . . . . . . . . . . . . 142 [9.3.1.3 ServiceSupplierValidation](#page-143-0) . . . . . . . . . . . . . . . 144 [9.3.1.4 RoutineService](#page-145-0) . . . . . . . . . . . . . . . . . . . . . 146 [9.3.1.5 SecurityAccess](#page-148-0) . . . . . . . . . . . . . . . . . . . . . 149 [9.3.1.6 CommunicationControl](#page-150-0) . . . . . . . . . . . . . . . . . 151 [9.3.1.7 RequestRestart](#page-151-0) . . . . . . . . . . . . . . . . . . . . . 152 [9.3.2 Event memory management](#page-152-0) . . . . . . . . . . . . . . . . . . 153 [9.3.2.1 DiagnosticMonitor](#page-152-1) . . . . . . . . . . . . . . . . . . . 153 [9.3.3 DoIP protocol](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [9.3.3.1 DoIPGroupIdentification](#page-153-1) . . . . . . . . . . . . . . . . 154 [9.3.3.2 DoIPPowerModeInformation](#page-153-2) . . . . . . . . . . . . . . 154 [9.3.4 Common](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.3.4.1 DataElement](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . 156 [9.3.4.2 DataIdentifier](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . 158 [9.3.4.3 VINInformation](#page-158-0) . . . . . . . . . . . . . . . . . . . . . 159

[9.4 Application Errors](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [9.4.1 Application Error Domain](#page-160-1) . . . . . . . . . . . . . . . . . . . . 161 [9.4.1.1 Diag\\_Common](#page-160-2) . . . . . . . . . . . . . . . . . . . . . 161 [9.4.1.2 Diag\\_RequestRestart](#page-160-3) . . . . . . . . . . . . . . . . . 161 [9.4.1.3 Diag\\_ClearFailedReason](#page-160-4) . . . . . . . . . . . . . . . 161 [9.4.1.4 Diag\\_UDSNegativeResponseCode](#page-161-0) . . . . . . . . . . 162 [9.4.2 Application Error Sets](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . 163 [9.4.2.1 Diag\\_Common](#page-162-1) . . . . . . . . . . . . . . . . . . . . . 163

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[9.4.2.2 Diag\\_RequestRestart](#page-162-2) . . . . . . . . . . . . . . . . . 163 [9.4.2.3 Diag\\_ClearFailedReason](#page-162-3) . . . . . . . . . . . . . . . 163 [9.4.2.4 Diag\\_UDSNegativeResponseCode](#page-162-4) . . . . . . . . . . 163 [9.4.2.5 Diag\\_UDSNegativeResponseCodeValidation](#page-163-0) . . . . 164

[A Mentioned Manifest Elements](#page-163-1) 164

[B History of Constraints and Specification Items](#page-198-0) 199

[to AUTOSAR Release 17-10](#page-198-1) . . . . . . . . . . . . . . . . . . . . . . . . 199 [B.1.1 Added Traceables in 17-10](#page-198-2) . . . . . . . . . . . . . . . . . . . 199 [B.1.2 Changed Traceables in 17-10](#page-201-0) . . . . . . . . . . . . . . . . . . 202 [B.1.3 Deleted Traceables in 17-10](#page-203-0) . . . . . . . . . . . . . . . . . . 204 [B.1.4 Added Constraints in 17-10](#page-204-0) . . . . . . . . . . . . . . . . . . . 205 [B.1.5 Changed Constraints in 17-10](#page-204-1) . . . . . . . . . . . . . . . . . 205 [B.1.6 Deleted Constraints in 17-10](#page-204-2) . . . . . . . . . . . . . . . . . . 205

[to AUTOSAR Release 18-03](#page-204-3) . . . . . . . . . . . . . . . . . . . . . . . . 205 [B.2.1 Added Traceables in 18-03](#page-204-4) . . . . . . . . . . . . . . . . . . . 205 [B.2.2 Changed Traceables in 18-03](#page-205-0) . . . . . . . . . . . . . . . . . . 206 [B.2.3 Deleted Traceables in 18-03](#page-211-0) . . . . . . . . . . . . . . . . . . 212 [B.2.4 Added Constraints in 18-03](#page-212-0) . . . . . . . . . . . . . . . . . . . 213 [B.2.5 Changed Constraints in 18-03](#page-212-1) . . . . . . . . . . . . . . . . . 213 [B.2.6 Deleted Constraints in 18-03](#page-212-2) . . . . . . . . . . . . . . . . . . 213

[to AUTOSAR Release 18-10](#page-212-3) . . . . . . . . . . . . . . . . . . . . . . . . 213 [B.3.1 Added Traceables in 18-10](#page-212-4) . . . . . . . . . . . . . . . . . . . 213 [B.3.2 Changed Traceables in 18-10](#page-215-0) . . . . . . . . . . . . . . . . . . 216 [B.3.3 Deleted Traceables in 18-10](#page-221-0) . . . . . . . . . . . . . . . . . . 222 [B.3.4 Added Constraints in 18-10](#page-222-0) . . . . . . . . . . . . . . . . . . . 223 [B.3.5 Changed Constraints in 18-10](#page-222-1) . . . . . . . . . . . . . . . . . 223 [B.3.6 Deleted Constraints in 18-10](#page-222-2) . . . . . . . . . . . . . . . . . . 223

[B.1 Constraint and Specification Item History of this document according](#page-198-1)

[B.2 Constraint and Specification Item History of this document according](#page-204-3)

[B.3 Constraint and Specification Item History of this document according](#page-212-3)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-9-0"></span>**1 Introduction and functional overview**

<span id="page-9-1"></span>**1.1 AUTOSAR Diagnostic Extract Template (DEXT)**

AUTOSAR Adaptive Diagnostic Management (DM).

ment.

[DM](#page-11-2).

<span id="page-9-2"></span>**1.2 Software Cluster**

(e.g. DoIP on TCP/IP port 13400).

UDS request message

<span id="page-9-3"></span>**1.2.1 Diagnostic Server**

That means:

10 of 223

This specification describes the functionality, API and the configuration for the

The [DM](#page-11-2) is an [UDS](#page-12-0) diagnostic implementation according to ISO 14229-1[\[1\]](#page-13-2) for the Autosar Adaptive Platform. Unless stated otherwise in this document, the [DM](#page-11-2) implements the functionality as defined in the ISO 14229-1[\[1\]](#page-13-2). Derivations, limitation, OEM or supplier-specific behaviour according to ISO 14229-1[\[1\]](#page-13-2) are described in this docu-

The AUTOSAR Diagnostic Extract Template (DEXT) [\[2\]](#page-13-3) is the configuration input to the

The AUTOSAR adaptive platform is able to be extended with new software packages without re-flashing the entire ECU. The individual software packages are described by *SoftwareCluster*s. To support the current approaches of diagnostic management (like

DM is intended to support an own diagnostic server instance per installed *SoftwareCluster*. All diagnostic server instances share a single TransportLayer instance

The diagnostic service management response handling basically resembles the functionality of the [Dcm](#page-12-1) BSW module of the AUTOSAR Classic platform. I.e. it is responsible for processing/dispatching of diagnostic services according to ISO 14229-1[\[1\]](#page-13-2).

• Dispatching the request towards the [Diagnostic Server](#page-12-2) instances depending on target address and target address type (physical or functional) of received

• Correlating the diagnostic request to an existing UDS session (if already exists)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

• Receiving UDS diagnostic request messages from the network layer

• Extracting transport layer independent UDS information from it.

software updates), each *SoftwareCluster* have its own DiagnosticAddresses.

• Checking whether the diagnostic request is allowed within current session and

• If diagnostic request is NOT allowed, generate negative UDS response and send

• If diagnostic request is allowed, depending on [DM](#page-11-2)'s configuration and request

**–** either process the service internally within diagnostic service handling func-

**–** or process the service internally within event memory management function

Diagnostic Application A.2

> Dispatching towards Diagnostic Server Instances

Diagnostic Session Handling/Security Checks

Request Dispatching

Software Cluster B

Diagnostic Application B.2

Internal Processing

Diagnostic Application B.1

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Transport Layer API

**–** or hand it over for processing to an (external to [DM](#page-11-2)) Adaptive Application

The figure below depicts those processing steps and functional blocks of [DM](#page-11-2)'s diagnos-

Software Cluster A

security settings

type,

it to the network layer

tion block of [DM](#page-11-2)

block of [DM](#page-11-2)

tic service management part.

Ethernet

11 of 223

**Diagnostic Service Handling**

DoIP Custom TP

Diagnostic Session Handling/Security Checks

**Figure 1.1: Architecture Diagnostic Service Handling**

— AUTOSAR CONFIDENTIAL —

Request Dispatching

Internal Processing

Diagnostic Application A.1

<span id="page-11-0"></span>**1.2.2 Diagnostic Managers external dependencies**

<span id="page-11-1"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[3,](#page-13-4) AUTOSAR glossary].

<span id="page-11-8"></span><span id="page-11-7"></span>AA AUTOSAR Adaptive Application AP AUTOSAR Adaptive Platform

<span id="page-11-6"></span>CP AUTOSAR Classic Platform

**Abbreviation / Acronym: Description:**

12 of 223

**Figure 1.2: Diagnostic Managers external dependencies**

The glossary below includes acronyms and abbreviations relevant to the [DM](#page-11-2) module

<span id="page-11-4"></span>Channel An abstraction of a network specific communication channel. In

<span id="page-11-5"></span>DEXT AUTOSAR Diagnostic Extract[\[2\]](#page-13-3), describing diagnostic configu-

— AUTOSAR CONFIDENTIAL —

<span id="page-11-2"></span>ration of an ECU DM AUTOSAR Adaptive Diagnostic Management

<span id="page-11-3"></span>DTC Diagnostic Trouble Code according to ISO 14229-1[\[1\]](#page-13-2)

Src-IP, Src-Port, Target-IP, Target-Port.

CAN networks a Channel can be identified via CAN identifier. In Ethernet networks a Channel might be defined by the quadruple

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Abbreviation / Acronym: Description:**

<span id="page-12-16"></span>ECU Electronic control unit

<span id="page-12-15"></span><span id="page-12-5"></span>Execution Management Functional cluster Execution Management FDC Fault Detection Counter according to 14229-1[\[1\]](#page-13-2)

<span id="page-12-9"></span>PowerMode Vehicle basic status information retrieval of DoIP

<span id="page-12-8"></span>VIN Vehicle Identification Number according to ISO-3779

Classic Platform)

<span id="page-12-10"></span>GID Group identifier as used in DoIP

<span id="page-12-7"></span>SA Source Address of a UDS request

<span id="page-12-0"></span>UDS Unified Diagnostic Services

**Terms: Description:**

13 of 223

DID Data Identified according to ISO 14229-1[\[1\]](#page-13-2). This 16 bit value

MetaInfo Meta-Information in the form of a key-value map, which is given

<span id="page-12-14"></span>NRC Negative Response Code used by UDS in the diagnostic re-

<span id="page-12-12"></span>SID Service Identifier, identifying a diagnostic service according to

<span id="page-12-1"></span>Dcm Diagnostic Communication Manager (Module of the AUTOSAR

<span id="page-12-6"></span>DoIP Diagnostics over Internet Protocol (Communication protocol of

<span id="page-12-19"></span>Aging Unlearning/deleting of a no longer failed event/DTC after a de-

Associated ServiceInterface Describes the association of a [ServiceInterface](#page-192-0) to a [Diag-](#page-185-0)

<span id="page-12-11"></span>Diagnostic Conversation Diagnostic Conversation represents a conversation between Di-

<span id="page-12-4"></span>Diagnostic Management Diagnostic Management is a placeholder for the complete func-

<span id="page-12-2"></span>Diagnostic Server DM is intended to support an own Diagnostic Server instance per

<span id="page-12-13"></span>DTC group Uniquely identifies a set of [DTCs](#page-11-3). A DTC group is mapped to

<span id="page-12-18"></span>and OEM/supplier-specific. Extended Data Records Contains statistical data for a DTC. Extended data records are

<span id="page-12-3"></span>Event Uniquely identifies a fault path of the system. An application mon-

<span id="page-12-17"></span>Event memory The DM stores information about events in the event memory.

— AUTOSAR CONFIDENTIAL —

event memories.

tion.

from DM to external service processors.

and the diagnostic request was not processed.

UDS, such as 0x14 ClearDiagnosticInformation

automotive electronics according to ISO-13400[\[4\]](#page-14-3))

fined number of operation cycles from event memory.

agnostic Client (Tester) and [Diagnostic Server](#page-12-2).

tionality of diagnostic communication and event handling.

assigned to DTCs and maintained and stored by the DM.

itors the system and reports events to the DM.

[ServiceDependency](#page-197-0), see section [7.2.4.2.1.](#page-88-1)

[nosticServiceSwMapping](#page-185-0) by means of a referenced [Swc-](#page-197-0)

installed *SoftwareCluster*, see section [7.2](#page-30-0) for a detailed descrip-

the range of valid DTCs. By providing a group of DTCs it is expressed that a certain operation is requested on all DTCs of that group. The DTC group definition is provided by ISO 14229-1[\[1\]](#page-13-2)

There can be multiple event memories, each keeping information independently from each other. Examples of the event memory is the UDS primary event memory or the up to 256 user-defined

Document ID 723: AUTOSAR\_SWS\_Diagnostics

uniquely defines one ore more data elements (parameters) that

sponse to indicate the tester that a certain failure has occurred

can are used in diagnostics to read, write or control data.

**Terms: Description:**

<span id="page-13-0"></span>**3 Related documentation**

lease 2013-03) <http://www.iso.org>

<span id="page-13-4"></span>[3] Glossary

14 of 223

<span id="page-13-3"></span>[2] Diagnostic Extract Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_DiagnosticExtractTemplate

<span id="page-13-8"></span>GroupOfAllDTCs Identifies a special DTC group that contains all DTCs. This DTC

<span id="page-13-14"></span>Internal, External Classifies if a [DiagnosticDataElement](#page-170-0) is either managed

<span id="page-13-7"></span>see [7.2.4.1](#page-86-1) for the precise definition. Internally, Externally Definition of the support type of a SID by the DM. Internally

<span id="page-13-10"></span>ternal service processor is used. Monitor A monitor is a piece of software running within an application,

Operation cycle An operation cycle is the execution of monitor within an applica-

<span id="page-13-11"></span>Primary event memory The primary event memory is used to store events and event

<span id="page-13-13"></span>Snapshot Record Set of measurement values stored in the fault memory at a cer-

<span id="page-13-6"></span>SoftwareCluster A SoftwareCluster groups all AUTOSAR artifacts which are rele-

<span id="page-13-5"></span>diagnostic addresses. UDS service A diagnostic service as defined in ISO 14229-1[\[1\]](#page-13-2).

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-12"></span><span id="page-13-9"></span>UDS DTC status byte Status byte as defined in ISO 14229-1[\[1\]](#page-13-2), based on DTC level. User-defined event memory The user-defined event memory is used by the UDS service 0x19

<span id="page-13-2"></span>[1] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

— AUTOSAR CONFIDENTIAL —

containing information to repair the vehicle.

mental data information for occurred faults.

an diagnostic [event](#page-12-3).

run.

group is identified by the DTC value 0xFFFFFF in 14229-1[\[1\]](#page-13-2) and contains by default all DTCs of a fault memory. It is present by

internally inside DM or by an external adaptive applications,

means processing is done by DM itself, Externally means an ex-

monitoring the correct functionality of a certain system part. The result of such a function check is reported to the DM in form of

tion, from a start point to a defined end point inside the application

related data. It is typically used by OEMs for after sales purposes,

tain point of time during fault detection. It is used to gain environ-

vant to deploy software on a machine. This includes the definition of applications, i.e. their executables, application manifests, communication and diagnostics. In the context of diagnostics a SoftwareCluster can be addressed individually by its own set of

with subfunctions 0x17, 0x18 and 0x19. It behaves as the primary event memory but contains data independent from the primary fault memory. It is used to store information that are relevant for different purposes such as warranty or development.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

default in the DM and requires no configuration.

<span id="page-14-3"></span>[4] Road vehicles – Diagnostic communication over Internet Protocol (DoIP)

<span id="page-14-10"></span>[11] Road vehicles – Diagnostics on Controller Area Networks (CAN) – Part2: Network

<span id="page-14-12"></span>[13] Unified diagnostic services (UDS) - Part 2: Session layer services (Release 2013-

AUTOSAR provides a general specification [\[5\]](#page-14-4) which is also applicable for [Diagnos](#page-12-4)[tic Management](#page-12-4). The specification SWS General shall be considered as additional

This chapter describes known limitation of the [DM](#page-11-2) in respect to general claimed goals of the module. The nature of constraints can be a general exclusion of a certain do-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

and required specification for implementation of [Diagnostic Management](#page-12-4).

<http://www.iso.org>

AUTOSAR\_SWS\_General

<span id="page-14-7"></span>[8] Specification of Log and Trace AUTOSAR\_SWS\_LogAndTrace

<span id="page-14-8"></span>[9] Specification of Persistency

<span id="page-14-9"></span>[10] Requirements on Diagnostics AUTOSAR\_SRS\_Diagnostics

layer services

03)

<span id="page-14-11"></span>[12] Specification of Manifest

<http://www.iso.org>

<span id="page-14-13"></span>[14] Generic Structure Template

<span id="page-14-2"></span>**4.1 Known Limitations**

15 of 223

AUTOSAR\_SWS\_Persistency

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-14-0"></span>**3.2 Further applicable specification**

<span id="page-14-1"></span>**4 Constraints and assumptions**

<span id="page-14-4"></span>[5] General Specification of Adaptive Platform

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-14-6"></span>[7] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-14-5"></span>[6] Specification of Execution Management

main / functionality or it can be that the provided standard has not yet integrated this

• *Software Cluster*/*Diagnostic Server instances* are supported by [DM](#page-11-2) interfaces but

• Sub-functions of [UDS services](#page-13-5) are implemented according to ISO 14229-1[\[1\]](#page-13-2)

• The UDS mirror event memory is not supported by the [DM](#page-11-2). As a result of this, the

**–** 0x19 with subfunction 0x0F (reportMirrorMemoryDTCByStatusMask)

**–** 0x19 with subfunction 0x10 (reportMirrorMemoryDTCExtDataRecordBy-

**–** 0x19 with subfunction 0x11 (reportNumberOfMirrorMemoryDTCByStatus-

**–** 0x19 with subfunction 0x12 (reportNumberOfEmissionsOBDDTCByStatus-

Document ID 723: AUTOSAR\_SWS\_Diagnostics

• The OBD/WWH OBD is not supported by the [DM](#page-11-2). As a result of this, the [DM](#page-11-2) does

**–** 0x19 with subfunction 0x05 (reportDTCStoredDataByRecordNumber)

**–** 0x19 with subfunction 0x13 (reportEmissionsOBDDTCByStatusMask)

**–** 0x19 with subfunction 0x42 (reportWWHOBDDTCByMaskRecord)

— AUTOSAR CONFIDENTIAL —

• OBD ISO 15031 and WWH OBD ISO 27145 is not supported by the [DM](#page-11-2).

functionality and will do so in future releases.

• *DoIP edge node* is not supported by the [DM](#page-11-2).

**–** 0x24 ReadScalingDataByIdentifier

**–** 0x2A ReadDataByPeriodicIdentifier

**–** 0x2C DynamicallyDefineDataIdentifier

**–** 0x2F InputOutputControlByIdentifier

**–** 0x38 RequestFileTransfer

**–** 0x87 LinkControl

unless explicitly stated.

DTCNumber)

not support the [UDS service](#page-13-5).

Mask)

Mask)

16 of 223

**–** 0x3D WriteMemoryByAddress

**–** 0x83 AccessTimingParameter

**–** 0x84 SecuredDataTransmission

[DM](#page-11-2) does not support the [UDS service](#page-13-5).

**–** 0x23 ReadMemoryByAddress

• The following [UDS services](#page-13-5) are not implemented by the [DM](#page-11-2):

are not specified in detail.

[\[SWS\\_DM\\_00047\]](#page-31-1) [\[SWS\\_DM\\_00103\]](#page-39-1) [\[SWS\\_DM\\_00236\]](#page-53-1) [\[SWS\\_DM\\_00421\]](#page-31-2) [\[SWS\\_DM\\_00427\]](#page-36-1) [\[SWS\\_DM\\_00428\]](#page-36-2) [\[SWS\\_DM\\_00429\]](#page-36-3) [\[SWS\\_DM\\_00430\]](#page-36-4)

[\[SWS\\_DM\\_00102\]](#page-39-3) [\[SWS\\_DM\\_00380\]](#page-42-2) [\[SWS\\_DM\\_00381\]](#page-42-3) [\[SWS\\_DM\\_00382\]](#page-42-4) [\[SWS\\_DM\\_00383\]](#page-43-2) [\[SWS\\_DM\\_00435\]](#page-34-1)

[\[SWS\\_DM\\_00368\]](#page-42-5) [\[SWS\\_DM\\_00369\]](#page-42-6)

[\[SWS\\_DM\\_00268\]](#page-45-1) [\[SWS\\_DM\\_00341\]](#page-40-2)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**–** 0x19 with subfunction 0x55 (reportWWHOBDDTCWithPermanentStatus)

• Event Memory: Variant handling at runtime for events/DTCs is not supported.

• Event Memory: Event displacement is not supported. The [DM](#page-11-2) stores for each

• Event Memory: Interface to read the number of event memory entries is not

• Event Memory: Internal configuration parameters and [DM](#page-11-2) values as extended

As any other process started by [Execution Management](#page-12-5) [\[6\]](#page-14-5), [DM](#page-11-2) needs to interact

The following tables reference the requirements specified in [\[10\]](#page-14-9) and links to the fulfilling requirements by this document. Please note that the column "Satisfied by" being empty for a specific requirement means that the requirement is not fulfilled by this doc-

<span id="page-16-3"></span>**[SRS\_Diag\_04006]** Manage session handling [\[SWS\\_DM\\_00046\]](#page-31-3) [\[SWS\\_DM\\_00101\]](#page-39-2)

— AUTOSAR CONFIDENTIAL —

[DM](#page-11-2) is a service and therefore uses ara::com [\[7\]](#page-14-6) to communicate with applications.

The [DM](#page-11-2) may use ara::log ([\[8\]](#page-14-7), Log and Trace) for logging and tracing purposes.

[DM](#page-11-2) may use ara::per ([\[9\]](#page-14-8), Persistency) to store non-volatile data.

**Requirement Description Satisfied by**

sending a negative response

transmit diagnostic responses to

<span id="page-16-2"></span>**[SRS\_Diag\_04005]** Manage Security Access level handling

<span id="page-16-5"></span>**[SRS\_Diag\_04016]** Support "Busy handling" by

0x78

the application

<span id="page-16-4"></span>**[SRS\_Diag\_04019]** Provide confirmation after

• Event Memory: Details for combined events are not specified.

DTC related data.

data are not supported.

with the [Execution Management](#page-12-5).

<span id="page-16-1"></span>**6 Requirements Tracing**

ument.

17 of 223

<span id="page-16-0"></span>**5 Dependencies to other modules**

supported.

[\[SWS\\_DM\\_00365\]](#page-41-3) [\[SWS\\_DM\\_00366\]](#page-41-4)

[\[SWS\\_DM\\_00128\]](#page-57-1) [\[SWS\\_DM\\_00136\]](#page-58-2) [\[SWS\\_DM\\_00138\]](#page-59-1) [\[SWS\\_DM\\_00139\]](#page-59-2) [\[SWS\\_DM\\_00142\]](#page-59-3) [\[SWS\\_DM\\_00143\]](#page-59-4)

[\[SWS\\_DM\\_00061\]](#page-49-3) [\[SWS\\_DM\\_00062\]](#page-49-4) [\[SWS\\_DM\\_00063\]](#page-50-3) [\[SWS\\_DM\\_00217\]](#page-74-2) [\[SWS\\_DM\\_00218\]](#page-74-3) [\[SWS\\_DM\\_00244\]](#page-49-5) [\[SWS\\_DM\\_00245\]](#page-49-6) [\[SWS\\_DM\\_00246\]](#page-50-4) [\[SWS\\_DM\\_00370\]](#page-50-5) [\[SWS\\_DM\\_00371\]](#page-51-4) [\[SWS\\_DM\\_00372\]](#page-51-5) [\[SWS\\_DM\\_00373\]](#page-51-6)

[\[SWS\\_DM\\_00013\]](#page-67-1) [\[SWS\\_DM\\_00014\]](#page-67-2) [\[SWS\\_DM\\_00015\]](#page-69-1) [\[SWS\\_DM\\_00026\]](#page-72-1) [\[SWS\\_DM\\_00030\]](#page-70-0) [\[SWS\\_DM\\_00031\]](#page-70-1) [\[SWS\\_DM\\_00032\]](#page-70-2) [\[SWS\\_DM\\_00033\]](#page-70-3) [\[SWS\\_DM\\_00034\]](#page-70-4) [\[SWS\\_DM\\_00035\]](#page-70-5) [\[SWS\\_DM\\_00036\]](#page-70-6) [\[SWS\\_DM\\_00037\]](#page-72-2) [\[SWS\\_DM\\_00038\]](#page-71-1) [\[SWS\\_DM\\_00039\]](#page-72-3) [\[SWS\\_DM\\_00040\]](#page-71-2) [\[SWS\\_DM\\_00085\]](#page-70-7) [\[SWS\\_DM\\_00086\]](#page-72-4) [\[SWS\\_DM\\_00089\]](#page-67-3)

[\[SWS\\_DM\\_00393\]](#page-87-0) [\[SWS\\_DM\\_00397\]](#page-88-2) [\[SWS\\_DM\\_00401\]](#page-89-1) [\[SWS\\_DM\\_00404\]](#page-90-1) [\[SWS\\_DM\\_00407\]](#page-90-2) [\[SWS\\_DM\\_00408\]](#page-52-1) [\[SWS\\_DM\\_00418\]](#page-56-2) [\[SWS\\_DM\\_00503\]](#page-89-2) [\[SWS\\_DM\\_00504\]](#page-89-3) [\[SWS\\_DM\\_00505\]](#page-90-3) [\[SWS\\_DM\\_00506\]](#page-90-4) [\[SWS\\_DM\\_00508\]](#page-91-1)

[\[SWS\\_DM\\_00433\]](#page-37-2)

[\[SWS\\_DM\\_NA\]](#page-22-2)

[\[SWS\\_DM\\_NA\]](#page-22-2)

[\[SWS\\_DM\\_00374\]](#page-51-7)

[\[SWS\\_DM\\_00509\]](#page-91-2)

[\[SWS\\_DM\\_00651\]](#page-85-2)

[\[SWS\\_DM\\_00231\]](#page-60-2)

[\[SWS\\_DM\\_CONSTR\\_00394\]](#page-87-1) [\[SWS\\_DM\\_CONSTR\\_00395\]](#page-87-2) [\[SWS\\_DM\\_CONSTR\\_00396\]](#page-87-3)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Requirement Description Satisfied by**

diagnostic tool requests

services for reading/writing data in an ECU in an extended and manufacturer specific diagnostic

for storage of the events, status information and environmental

information according to ISO

shall support event specific debounce counters to improve

diagnostic configuration in

the number of event memory

DTCSettingControlOption Record as part of UDS service ControlDTCSetting shall be limited to GroupOfDTC

— AUTOSAR CONFIDENTIAL —

signal quality internally (According to ISO 14229-1

Appendix D)

applications

<span id="page-17-8"></span>**[SRS\_Diag\_04109]** Provide an interface to retrieve

entries

<span id="page-17-6"></span>**[SRS\_Diag\_04115]** The optional parameter

18 of 223

<span id="page-17-2"></span>**[SRS\_Diag\_04020]** Suppress responses to

<span id="page-17-0"></span>**[SRS\_Diag\_04059]** Configuration of timing

<span id="page-17-5"></span>**[SRS\_Diag\_04033]** Support the upload/download

session

parameters

<span id="page-17-1"></span>**[SRS\_Diag\_04064]** Provide configurable buffer sizes

data

<span id="page-17-3"></span>**[SRS\_Diag\_04067]** Provide the diagnostic status

<span id="page-17-7"></span>**[SRS\_Diag\_04068]** The diagnostic in AUTOSAR

<span id="page-17-4"></span>**[SRS\_Diag\_04097]** Decentralized and modular

14229-1

[\[SWS\\_DM\\_00065\]](#page-78-2) [\[SWS\\_DM\\_00091\]](#page-46-1) [\[SWS\\_DM\\_00092\]](#page-46-2) [\[SWS\\_DM\\_00116\]](#page-81-2) [\[SWS\\_DM\\_00117\]](#page-81-3) [\[SWS\\_DM\\_00121\]](#page-83-1) [\[SWS\\_DM\\_00122\]](#page-47-0) [\[SWS\\_DM\\_00123\]](#page-82-2) [\[SWS\\_DM\\_00124\]](#page-82-3) [\[SWS\\_DM\\_00144\]](#page-82-4) [\[SWS\\_DM\\_00145\]](#page-82-5) [\[SWS\\_DM\\_00146\]](#page-82-6) [\[SWS\\_DM\\_00147\]](#page-82-7) [\[SWS\\_DM\\_00159\]](#page-47-1) [\[SWS\\_DM\\_00160\]](#page-47-2) [\[SWS\\_DM\\_00481\]](#page-82-8)

[\[SWS\\_DM\\_CONSTR\\_00082\]](#page-78-3)

[\[SWS\\_DM\\_00129\]](#page-44-2) [\[SWS\\_DM\\_00130\]](#page-44-3)

[\[SWS\\_DM\\_00018\]](#page-67-4) [\[SWS\\_DM\\_00028\]](#page-69-2)

[\[SWS\\_DM\\_00017\]](#page-67-5) [\[SWS\\_DM\\_00019\]](#page-67-6) [\[SWS\\_DM\\_00020\]](#page-68-0) [\[SWS\\_DM\\_00021\]](#page-68-1) [\[SWS\\_DM\\_00022\]](#page-68-2) [\[SWS\\_DM\\_00023\]](#page-68-3) [\[SWS\\_DM\\_00024\]](#page-67-7) [\[SWS\\_DM\\_00025\]](#page-68-4)

[\[SWS\\_DM\\_00153\]](#page-80-2) [\[SWS\\_DM\\_00156\]](#page-81-4)

[\[SWS\\_DM\\_00239\]](#page-84-3) [\[SWS\\_DM\\_00240\]](#page-84-4) [\[SWS\\_DM\\_00241\]](#page-84-5) [\[SWS\\_DM\\_00242\]](#page-84-6)

[\[SWS\\_DM\\_00056\]](#page-76-1) [\[SWS\\_DM\\_00083\]](#page-78-4)

[\[SWS\\_DM\\_00061\]](#page-49-3) [\[SWS\\_DM\\_00062\]](#page-49-4) [\[SWS\\_DM\\_00063\]](#page-50-3) [\[SWS\\_DM\\_00217\]](#page-74-2) [\[SWS\\_DM\\_00218\]](#page-74-3) [\[SWS\\_DM\\_00244\]](#page-49-5) [\[SWS\\_DM\\_00245\]](#page-49-6) [\[SWS\\_DM\\_00246\]](#page-50-4) [\[SWS\\_DM\\_00247\]](#page-50-6) [\[SWS\\_DM\\_00370\]](#page-50-5) [\[SWS\\_DM\\_00371\]](#page-51-4) [\[SWS\\_DM\\_00372\]](#page-51-5) [\[SWS\\_DM\\_00373\]](#page-51-6) [\[SWS\\_DM\\_00374\]](#page-51-7)

[\[SWS\\_DM\\_00232\]](#page-60-4) [\[SWS\\_DM\\_00233\]](#page-61-1)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_CONSTR\\_00084\]](#page-78-5)

[\[SWS\\_DM\\_00046\]](#page-31-3)

[\[SWS\\_DM\\_00029\]](#page-68-5)

[\[SWS\\_DM\\_00243\]](#page-84-7)

[\[SWS\\_DM\\_00273\]](#page-80-3)

[\[SWS\\_DM\\_00215\]](#page-73-5)

[\[SWS\\_DM\\_00378\]](#page-73-7)

**Requirement Description Satisfied by**

diagnostic services according to the assigned diagnostic session

AndLengthFormatIdentifier

counter value non-volatile to over a power-down cycle

and trigger options for DTCSnapshotRecords and DTCExtendedDataRecords

SinceLastClear"

data changes

"confirmedDTC" and "testFailed

applications about diagnostic

memory defined by ISO 14229-1

<span id="page-18-11"></span>**[SRS\_Diag\_04133]** Aging for event memory entries [\[SWS\\_DM\\_00237\]](#page-84-1) [\[SWS\\_DM\\_00238\]](#page-84-2)

<span id="page-18-7"></span>**[SRS\_Diag\_04151]** Event status handling [\[SWS\\_DM\\_00213\]](#page-73-3) [\[SWS\\_DM\\_00214\]](#page-73-4)

<span id="page-18-4"></span>**[SRS\_Diag\_04159]** Control of DTC storage [\[SWS\\_DM\\_00088\]](#page-73-6) [\[SWS\\_DM\\_00229\]](#page-60-3)

— AUTOSAR CONFIDENTIAL —

<span id="page-18-2"></span>**[SRS\_Diag\_04117]** Configurable behavior for DTC deletion

<span id="page-18-0"></span>**[SRS\_Diag\_04119]** Handle the execution of

<span id="page-18-1"></span>**[SRS\_Diag\_04120]** Support a predefined Address

<span id="page-18-6"></span>**[SRS\_Diag\_04125]** Event debounce counter shall be configurable

<span id="page-18-9"></span>**[SRS\_Diag\_04127]** Configurable record numbers

<span id="page-18-12"></span>**[SRS\_Diag\_04140]** Aging for UDS status bits

<span id="page-18-8"></span>**[SRS\_Diag\_04150]** Support the primary fault

19 of 223

<span id="page-18-10"></span>**[SRS\_Diag\_04148]** Provide capabilities to inform

<span id="page-18-3"></span>**[SRS\_Diag\_04157]** Reporting of DTCs and related data

<span id="page-18-5"></span>**[SRS\_Diag\_04124]** Store the current debounce

[\[SWS\\_DM\\_00491\]](#page-61-2) [\[SWS\\_DM\\_00492\]](#page-61-3) [\[SWS\\_DM\\_00493\]](#page-61-4) [\[SWS\\_DM\\_00494\]](#page-62-1) [\[SWS\\_DM\\_00495\]](#page-62-2) [\[SWS\\_DM\\_00496\]](#page-62-3) [\[SWS\\_DM\\_00497\]](#page-62-4) [\[SWS\\_DM\\_00498\]](#page-62-5) [\[SWS\\_DM\\_00499\]](#page-62-6) [\[SWS\\_DM\\_00500\]](#page-62-7)

[\[SWS\\_DM\\_00011\]](#page-31-4) [\[SWS\\_DM\\_00016\]](#page-31-5) [\[SWS\\_DM\\_00422\]](#page-33-1) [\[SWS\\_DM\\_00423\]](#page-33-2) [\[SWS\\_DM\\_00424\]](#page-33-3) [\[SWS\\_DM\\_00425\]](#page-35-0) [\[SWS\\_DM\\_00426\]](#page-35-1) [\[SWS\\_DM\\_00432\]](#page-37-3)

[\[SWS\\_DM\\_00042\]](#page-63-0) [\[SWS\\_DM\\_00049\]](#page-37-4) [\[SWS\\_DM\\_00277\]](#page-63-1) [\[SWS\\_DM\\_00278\]](#page-63-2) [\[SWS\\_DM\\_00279\]](#page-63-3) [\[SWS\\_DM\\_00280\]](#page-63-4) [\[SWS\\_DM\\_00290\]](#page-37-5) [\[SWS\\_DM\\_00431\]](#page-37-6) [\[SWS\\_DM\\_00482\]](#page-63-5) [\[SWS\\_DM\\_00483\]](#page-34-2)

[\[SWS\\_DM\\_00329\]](#page-24-1) [\[SWS\\_DM\\_00330\]](#page-24-2) [\[SWS\\_DM\\_00331\]](#page-24-3) [\[SWS\\_DM\\_00332\]](#page-24-4) [\[SWS\\_DM\\_00333\]](#page-24-5) [\[SWS\\_DM\\_00340\]](#page-24-6) [\[SWS\\_DM\\_00342\]](#page-25-1) [\[SWS\\_DM\\_00345\]](#page-26-0) [\[SWS\\_DM\\_00346\]](#page-27-2) [\[SWS\\_DM\\_00347\]](#page-25-2) [\[SWS\\_DM\\_00348\]](#page-27-3) [\[SWS\\_DM\\_00349\]](#page-27-4) [\[SWS\\_DM\\_00350\]](#page-27-5) [\[SWS\\_DM\\_00351\]](#page-27-6) [\[SWS\\_DM\\_00356\]](#page-28-1) [\[SWS\\_DM\\_00357\]](#page-28-2) [\[SWS\\_DM\\_00358\]](#page-28-3) [\[SWS\\_DM\\_00359\]](#page-28-4) [\[SWS\\_DM\\_00385\]](#page-25-3) [\[SWS\\_DM\\_00386\]](#page-26-1) [\[SWS\\_DM\\_00387\]](#page-26-2) [\[SWS\\_DM\\_00388\]](#page-26-3) [\[SWS\\_DM\\_00389\]](#page-27-7) [\[SWS\\_DM\\_00392\]](#page-25-4)

[\[SWS\\_DM\\_00501\]](#page-62-8)

[\[SWS\\_DM\\_00484\]](#page-33-4)

[\[SWS\\_DM\\_00485\]](#page-63-6)

[\[SWS\\_DM\\_00487\]](#page-26-4)

[\[SWS\\_DM\\_00197\]](#page-55-1)

[\[SWS\\_DM\\_00341\]](#page-40-2)

[\[SWS\\_DM\\_00216\]](#page-73-8)

[\[SWS\\_DM\\_00168\]](#page-66-3)

[\[SWS\\_DM\\_CONSTR\\_00168\]](#page-85-3)

[\[SWS\\_DM\\_00002\]](#page-76-2) [\[SWS\\_DM\\_00003\]](#page-76-3) [\[SWS\\_DM\\_00004\]](#page-76-4) [\[SWS\\_DM\\_00167\]](#page-66-2) [\[SWS\\_DM\\_00169\]](#page-76-5) [\[SWS\\_DM\\_00192\]](#page-76-6)

[\[SWS\\_DM\\_00007\]](#page-64-3) [\[SWS\\_DM\\_00008\]](#page-65-1)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_NA\]](#page-22-2)

**Requirement Description Satisfied by**

parallel with assigned priorities

preemption/abortion

<span id="page-19-6"></span>**[SRS\_Diag\_04160]** ResponseOnEvent according to ISO 14229-1

<span id="page-19-2"></span>**[SRS\_Diag\_04166]** Several tester conversations in

<span id="page-19-1"></span>**[SRS\_Diag\_04168]** Adding of user-defined transport layers

<span id="page-19-5"></span>**[SRS\_Diag\_04169]** Provide an interface for external

<span id="page-19-0"></span>**[SRS\_Diag\_04171]** Synchronous and asynchronous

processors

<span id="page-19-7"></span>**[SRS\_Diag\_04179]** Provide interfaces for monitoring application.

the final response

<span id="page-19-4"></span>**[SRS\_Diag\_04172]** Inform external service

<span id="page-19-8"></span>**[SRS\_Diag\_04178]** Support operation cycles

20 of 223

UDS service processors.

interaction with external service

processors about outcome of

— AUTOSAR CONFIDENTIAL —

according to ISO 14229-1

<span id="page-19-3"></span>**[SRS\_Diag\_04167]** Conversation

[\[SWS\\_DM\\_00062\]](#page-49-4) [\[SWS\\_DM\\_00090\]](#page-46-3) [\[SWS\\_DM\\_00091\]](#page-46-1) [\[SWS\\_DM\\_00092\]](#page-46-2) [\[SWS\\_DM\\_00104\]](#page-43-3) [\[SWS\\_DM\\_00115\]](#page-46-4) [\[SWS\\_DM\\_00162\]](#page-47-3) [\[SWS\\_DM\\_00163\]](#page-47-4) [\[SWS\\_DM\\_00164\]](#page-47-5) [\[SWS\\_DM\\_00165\]](#page-65-2) [\[SWS\\_DM\\_00217\]](#page-74-2) [\[SWS\\_DM\\_00218\]](#page-74-3) [\[SWS\\_DM\\_00229\]](#page-60-3) [\[SWS\\_DM\\_00232\]](#page-60-4) [\[SWS\\_DM\\_00233\]](#page-61-1) [\[SWS\\_DM\\_00244\]](#page-49-5) [\[SWS\\_DM\\_00245\]](#page-49-6) [\[SWS\\_DM\\_00246\]](#page-50-4) [\[SWS\\_DM\\_00247\]](#page-50-6) [\[SWS\\_DM\\_00370\]](#page-50-5) [\[SWS\\_DM\\_00371\]](#page-51-4) [\[SWS\\_DM\\_00372\]](#page-51-5) [\[SWS\\_DM\\_00373\]](#page-51-6) [\[SWS\\_DM\\_00374\]](#page-51-7)

[\[SWS\\_DM\\_00219\]](#page-74-4) [\[SWS\\_DM\\_00220\]](#page-74-5)

[\[SWS\\_DM\\_00068\]](#page-65-4) [\[SWS\\_DM\\_00069\]](#page-65-5) [\[SWS\\_DM\\_00070\]](#page-66-4) [\[SWS\\_DM\\_00071\]](#page-66-5)

[\[SWS\\_DM\\_00151\]](#page-80-4) [\[SWS\\_DM\\_00155\]](#page-81-5)

[\[SWS\\_DM\\_00152\]](#page-80-5) [\[SWS\\_DM\\_00154\]](#page-81-6)

[\[SWS\\_DM\\_00074\]](#page-79-3) [\[SWS\\_DM\\_00087\]](#page-72-5) [\[SWS\\_DM\\_00377\]](#page-72-6) [\[SWS\\_DM\\_00379\]](#page-79-4)

[\[SWS\\_DM\\_00260\]](#page-83-2) [\[SWS\\_DM\\_00261\]](#page-83-3) [\[SWS\\_DM\\_00262\]](#page-83-4) [\[SWS\\_DM\\_00263\]](#page-83-5) [\[SWS\\_DM\\_00265\]](#page-83-6) [\[SWS\\_DM\\_00266\]](#page-84-8)

[\[SWS\\_DM\\_00090\]](#page-46-3) [\[SWS\\_DM\\_00096\]](#page-38-3) [\[SWS\\_DM\\_00097\]](#page-38-4) [\[SWS\\_DM\\_00104\]](#page-43-3) [\[SWS\\_DM\\_00113\]](#page-46-5) [\[SWS\\_DM\\_00114\]](#page-46-6) [\[SWS\\_DM\\_00126\]](#page-60-5) [\[SWS\\_DM\\_00127\]](#page-43-4) [\[SWS\\_DM\\_00128\]](#page-57-1) [\[SWS\\_DM\\_00131\]](#page-58-3) [\[SWS\\_DM\\_00134\]](#page-58-4) [\[SWS\\_DM\\_00137\]](#page-58-5) [\[SWS\\_DM\\_00140\]](#page-55-2) [\[SWS\\_DM\\_00141\]](#page-59-5) [\[SWS\\_DM\\_00162\]](#page-47-3) [\[SWS\\_DM\\_00170\]](#page-52-2) [\[SWS\\_DM\\_00177\]](#page-52-3) [\[SWS\\_DM\\_00186\]](#page-56-3) [\[SWS\\_DM\\_00198\]](#page-55-3) [\[SWS\\_DM\\_00199\]](#page-55-4) [\[SWS\\_DM\\_00201\]](#page-56-4) [\[SWS\\_DM\\_00210\]](#page-57-2) [\[SWS\\_DM\\_00211\]](#page-57-3) [\[SWS\\_DM\\_00212\]](#page-57-4) [\[SWS\\_DM\\_00227\]](#page-44-4) [\[SWS\\_DM\\_00234\]](#page-45-2) [\[SWS\\_DM\\_00235\]](#page-45-3) [\[SWS\\_DM\\_00236\]](#page-53-1) [\[SWS\\_DM\\_00269\]](#page-46-7) [\[SWS\\_DM\\_00360\]](#page-45-4) [\[SWS\\_DM\\_00361\]](#page-45-5) [\[SWS\\_DM\\_00363\]](#page-53-2) [\[SWS\\_DM\\_00364\]](#page-41-5) [\[SWS\\_DM\\_00367\]](#page-40-3) [\[SWS\\_DM\\_00376\]](#page-41-6) [\[SWS\\_DM\\_00419\]](#page-56-5)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00067\]](#page-65-3)

[\[SWS\\_DM\\_00267\]](#page-84-9)

[\[SWS\\_DM\\_NA\]](#page-22-2)

**Requirement Description Satisfied by**

related to diagnostic fault memory of ISO 14229-1

<span id="page-20-2"></span>**[SRS\_Diag\_04180]** Process all UDS Services

internally

<span id="page-20-6"></span>**[SRS\_Diag\_04183]** Notify interested parties about

<span id="page-20-3"></span>**[SRS\_Diag\_04185]** Notify applications about the

<span id="page-20-4"></span>**[SRS\_Diag\_04186]** Notify applications about the

cycle

Records

<span id="page-20-8"></span>**[SRS\_Diag\_04190]** Usage of internal data elements

<span id="page-20-9"></span>**[SRS\_Diag\_04194]** ClearDTC shall be accessible for applications

<span id="page-20-0"></span>**[SRS\_Diag\_04195]** Chronological reporting order of

ISO 14229-2

<span id="page-20-1"></span>**[SRS\_Diag\_04196]** UDS Service handling for all

21 of 223

<span id="page-20-5"></span>**[SRS\_Diag\_04192]** Provide the ability to handle

<span id="page-20-7"></span>**[SRS\_Diag\_04189]** Support a fine grained

event status changes

clearing of an event

start or restart of an operation

configuration for Snapshot Records and ExtendedData

in SnapshotRecords and ExtendedDataRecords

the DTCs located in the configured event memory

diagnostic services defined in

— AUTOSAR CONFIDENTIAL —

event specific enable conditions

[\[SWS\\_DM\\_00193\]](#page-48-1) [\[SWS\\_DM\\_00194\]](#page-48-2) [\[SWS\\_DM\\_00195\]](#page-48-3) [\[SWS\\_DM\\_00208\]](#page-48-4)

[\[SWS\\_DM\\_00104\]](#page-43-3) [\[SWS\\_DM\\_00226\]](#page-44-5)

[\[SWS\\_DM\\_00106\]](#page-40-4) [\[SWS\\_DM\\_00108\]](#page-40-5) [\[SWS\\_DM\\_00111\]](#page-40-6) [\[SWS\\_DM\\_00112\]](#page-40-7) [\[SWS\\_DM\\_00286\]](#page-40-8) [\[SWS\\_DM\\_00287\]](#page-41-7) [\[SWS\\_DM\\_00288\]](#page-41-8) [\[SWS\\_DM\\_00289\]](#page-41-9)

[\[SWS\\_DM\\_00096\]](#page-38-3) [\[SWS\\_DM\\_00098\]](#page-38-5) [\[SWS\\_DM\\_00099\]](#page-38-6) [\[SWS\\_DM\\_00100\]](#page-38-7) [\[SWS\\_DM\\_00101\]](#page-39-2) [\[SWS\\_DM\\_00102\]](#page-39-3) [\[SWS\\_DM\\_00103\]](#page-39-1) [\[SWS\\_DM\\_00202\]](#page-56-6) [\[SWS\\_DM\\_00203\]](#page-57-5) [\[SWS\\_DM\\_00230\]](#page-60-6) [\[SWS\\_DM\\_00231\]](#page-60-2) [\[SWS\\_DM\\_00249\]](#page-53-3) [\[SWS\\_DM\\_00252\]](#page-55-5) [\[SWS\\_DM\\_00362\]](#page-53-4) [\[SWS\\_DM\\_00409\]](#page-52-4) [\[SWS\\_DM\\_00412\]](#page-52-5) [\[SWS\\_DM\\_00413\]](#page-52-6) [\[SWS\\_DM\\_00414\]](#page-52-7) [\[SWS\\_DM\\_00415\]](#page-56-7) [\[SWS\\_DM\\_00416\]](#page-56-8) [\[SWS\\_DM\\_00417\]](#page-56-9) [\[SWS\\_DM\\_00437\]](#page-57-6) [\[SWS\\_DM\\_00438\]](#page-58-6) [\[SWS\\_DM\\_00439\]](#page-58-7) [\[SWS\\_DM\\_00440\]](#page-58-8) [\[SWS\\_DM\\_00441\]](#page-58-9) [\[SWS\\_DM\\_00442\]](#page-59-6) [\[SWS\\_DM\\_00443\]](#page-59-7) [\[SWS\\_DM\\_00444\]](#page-60-7) [\[SWS\\_DM\\_00445\]](#page-60-8) [\[SWS\\_DM\\_00446\]](#page-57-7) [\[SWS\\_DM\\_00447\]](#page-58-10) [\[SWS\\_DM\\_00448\]](#page-57-8) [\[SWS\\_DM\\_00507\]](#page-53-5)

[\[SWS\\_DM\\_00221\]](#page-74-6) [\[SWS\\_DM\\_00222\]](#page-74-7) [\[SWS\\_DM\\_00223\]](#page-75-2) [\[SWS\\_DM\\_00224\]](#page-75-3)

[\[SWS\\_DM\\_00154\]](#page-81-6) [\[SWS\\_DM\\_00155\]](#page-81-5)

[\[SWS\\_DM\\_00248\]](#page-45-6) [\[SWS\\_DM\\_00250\]](#page-53-6) [\[SWS\\_DM\\_00270\]](#page-54-0) [\[SWS\\_DM\\_00271\]](#page-54-1) [\[SWS\\_DM\\_00272\]](#page-54-2) [\[SWS\\_DM\\_00478\]](#page-54-3) [\[SWS\\_DM\\_00479\]](#page-54-4) [\[SWS\\_DM\\_00480\]](#page-54-5)

[\[SWS\\_DM\\_00148\]](#page-79-5) [\[SWS\\_DM\\_00150\]](#page-80-6)

[\[SWS\\_DM\\_00055\]](#page-76-7) [\[SWS\\_DM\\_00057\]](#page-77-4)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_CONSTR\\_00208\]](#page-55-6)

[\[SWS\\_DM\\_00153\]](#page-80-2)

[\[SWS\\_DM\\_00156\]](#page-81-4)

[\[SWS\\_DM\\_00011\]](#page-31-4)

[\[SWS\\_DM\\_00228\]](#page-44-6)

[\[SWS\\_DM\\_00060\]](#page-77-2)

[\[SWS\\_DM\\_NA\]](#page-22-2)

[\[SWS\\_DM\\_CONSTR\\_00059\]](#page-77-3)

**Requirement Description Satisfied by**

related to session and security management of ISO 14229

service execution mechanism at runtime to decide if a UDS request shall be processed or

<span id="page-21-0"></span>**[SRS\_Diag\_04200]** Support event combination [\[SWS\\_DM\\_NA\]](#page-22-2)

assign specific events to a customer specific DTC

supported UDS Services

the error logging module/system

<span id="page-21-8"></span>**[SRS\_Diag\_04197]** Clearing the user defined fault memory

internally

<span id="page-21-5"></span>**[SRS\_Diag\_04199]** Provide a configurable UDS

not

<span id="page-21-11"></span>**[SRS\_Diag\_04201]** Support a configuration to

<span id="page-21-4"></span>**[SRS\_Diag\_04203]** Common checks on all

<span id="page-21-1"></span>**[SRS\_Diag\_04202]** Report DTCs getting active to

Requests

<span id="page-21-9"></span>**[SRS\_Diag\_04204]** Provide the current status of

<span id="page-21-14"></span>**[SRS\_Diag\_04206]** Support of ExtendedData Records

<span id="page-21-7"></span>**[SRS\_Diag\_04208]** Inform the application about

<span id="page-21-2"></span>**[SRS\_Diag\_04209]** Pseudo parallel client interaction

<span id="page-21-12"></span>**[SRS\_Diag\_04211]** Persistent storage of DTC status

<span id="page-21-10"></span>**[SRS\_Diag\_04214]** Support the user defined fault

14229-1

22 of 223

according to ISO

each warning indicator.

diagnostic session and

and environmental data

memories defined by ISO

diagnostic security level changes on each tester connection.

<span id="page-21-3"></span>**[SRS\_Diag\_04210]** Fully parallel client interaction [\[SWS\\_DM\\_00011\]](#page-31-4)

<span id="page-21-13"></span>**[SRS\_Diag\_04205]** Support of SnapshotRecords [\[SWS\\_DM\\_00151\]](#page-80-4) [\[SWS\\_DM\\_00152\]](#page-80-5)

— AUTOSAR CONFIDENTIAL —

<span id="page-21-6"></span>**[SRS\_Diag\_04198]** Process all UDS Services

[\[SWS\\_DM\\_00390\]](#page-29-1) [\[SWS\\_DM\\_00391\]](#page-29-2)

[\[SWS\\_DM\\_00420\]](#page-30-3)

[\[SWS\\_DM\\_00449\]](#page-28-5)

[\[SWS\\_DM\\_CONSTR\\_00206\]](#page-85-4)

[\[SWS\\_DM\\_NA\]](#page-22-2)

**Requirement Description Satisfied by**

InputOutputControlByIDentifier

<span id="page-22-9"></span><span id="page-22-6"></span>**[SRS\_Eth\_00027]** No description [\[SWS\\_DM\\_00449\]](#page-28-5) **[SRS\_Eth\_00080]** No description [\[SWS\\_DM\\_00449\]](#page-28-5) **[SRS\_Eth\_00082]** No description [\[SWS\\_DM\\_00449\]](#page-28-5)

<span id="page-22-12"></span><span id="page-22-11"></span><span id="page-22-8"></span>**[SRS\_Eth\_00084]** No description [\[SWS\\_DM\\_00449\]](#page-28-5) **[TPS\_DEXT\_01008]** No description [\[SWS\\_DM\\_00058\]](#page-77-5) **[TPS\_DEXT\_03014]** No description [\[SWS\\_DM\\_00064\]](#page-78-6)

<span id="page-22-5"></span>**[SRS\_Eth\_00026]** No description [\[SWS\\_DM\\_00205\]](#page-29-3) [\[SWS\\_DM\\_00434\]](#page-29-4)

<span id="page-22-7"></span><span id="page-22-4"></span>**[SRS\_Eth\_00083]** No description [\[SWS\\_DM\\_00005\]](#page-28-6) [\[SWS\\_DM\\_00449\]](#page-28-5)

<span id="page-22-2"></span>**[SWS\_DM\_NA]** d These requirements are not applicable as they are not within the scope of this release. c*[\(SRS\\_Diag\\_04059,](#page-17-0) [SRS\\_Diag\\_04064,](#page-17-1) [SRS\\_Diag\\_04171,](#page-19-0)*

The functionality of [DM](#page-11-2) is split into two layers: the UDS Transport Layer and the Application Layer. On the UDS Transport Layer, [DM](#page-11-2) handles connections to Diagnostic Clients via standardized or user defined UDS Transport Protocols, see section [7.1](#page-23-0) for details. The subcomponent of [DM](#page-11-2) implementing a particular Transport Protocol is

On the Application Layer, [DM](#page-11-2) implements the two main building blocks of diagnostics: event memory management and diagnostic service handling, both according to [UDS](#page-12-0) ISO 14229-1[\[1\]](#page-13-2). On AUTOSAR adaptive platform the Application Layer can be split into multiple [SoftwareCluster](#page-13-6)s, each with its own diagnostic address. Accordingly, [DM](#page-11-2) instantiates for each [SoftwareCluster](#page-13-6) a [Diagnostic Server](#page-12-2) that implements

The link between the UDS Transport Layer and the the Application Layer is implemented by the Transport Protocol Manager, which dispatches UDS messages in both directions: UDS requests from Diagnostic Clients are forwarded to the respective responsible Diagnostic Server Instance, and UDS responses created by Diagnostic Server Instance are dispatched towards the respective Transport Protocol Handler that handles the connection to the Diagnostic

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

diagnostics with scope given by this [SoftwareCluster](#page-13-6), see section [7.2.](#page-30-0)

*[SRS\\_Diag\\_04195,](#page-20-0) [SRS\\_Diag\\_04200,](#page-21-0) [SRS\\_Diag\\_04202,](#page-21-1) [SRS\\_Diag\\_04218\)](#page-22-3)*

Server Instances

<span id="page-22-10"></span>**[SRS\_Diag\_04216]** Support for multiple Diagnostic

<span id="page-22-3"></span>**[SRS\_Diag\_04218]** Support of UDS service 0x2F

<span id="page-22-0"></span>**6.1 Not applicable requirements**

<span id="page-22-1"></span>**7 Functional specification**

called a Transport Protocol Handler.

A broad subcomponent view on [DM](#page-11-2) is given as follows:

Client.

UDS Transport

Application Layer

Layer

Document ID 723: AUTOSAR\_SWS\_Diagnostics

UDS Transport Protocol API

<span id="page-23-0"></span>**7.1 UDS Transport Layer**

[\[SWS\\_DM\\_00315\]](#page-100-3).

24 of 223

DoIP\_TransportProtocolHandler

<span id="page-23-1"></span>**7.1.1 Support of proprietary UDS Transport Layer**

Diagnostic Server A

Software Cluster A

Transport Protocol Manager

<span id="page-23-2"></span>**Figure 7.1: Component view on Diagnostic Management**

Since there exist standardized as well as OEM specific UDS Transport Layers, the [DM](#page-11-2) supports a standardized C++ API (called Transport Protocol API) where different kinds of UDS Transport Layers can be connected. Currently the Adaptive Platform only provides a detailed description of Ethernet-based network technologies, which mandates support of [DoIP](#page-12-6) [\[4\]](#page-14-3). It is very likely, that upcoming releases of the [DM](#page-11-2) will also detail CAN, CAN-FD, FR, ... networks. The Transport Protocol API allows for extensions of [DM](#page-11-2) towards not-yet-detailed and proprietary UDS Transport Protocols.

The UDS Transport Protocol API is formally described in section [8.1.](#page-92-1) This section describes the required interaction of the components using this API. Each (proprietary) UDS Transport Protocol implementation subclasses the abstract class UdsTransportProtocolHandler, which shall be provided by [DM](#page-11-2) according to

— AUTOSAR CONFIDENTIAL —

**Diagnostic Management**

Diagnostic Server B

Software Cluster B

Custom\_TransportProtocolHandler

<span id="page-24-0"></span>**7.1.1.1 Initialization, Starting and Stopping of a proprietary UDS TransportLayer**

<span id="page-24-1"></span>**[SWS\_DM\_00329] Lifecycle management of an Uds Transport Protocol implementation** d The lifecycle of an Uds Transport Protocol implementation shall

• Creation of Uds Transport Protocol implementation by calling its construc-

• Initializing of Uds Transport Protocol implementation by calling Initial-

• Starting of Uds Transport Protocol implementation by calling Start (see

• Stopping of Uds Transport Protocol implementation by calling Stop (see

<span id="page-24-2"></span>**[SWS\_DM\_00330] Construction of an Uds Transport Protocol implementation** d The [DM](#page-11-2) shall call the specific constructor of the Uds Transport Protocol implementation, where the argument handler\_id is unique among all by [DM](#page-11-2) instantiated Uds Transport Protocol implementations and the transport\_protocol\_mgr is set to the reference of the instance of UdsTransportPro-

<span id="page-24-3"></span>**[SWS\_DM\_00331] Initialization of an Uds Transport Protocol implementation** d The [DM](#page-11-2) shall call the Initialize (see [\[SWS\\_DM\\_00319\]](#page-102-2)) method of the Uds Transport Protocol implementation during startup/initialization phase, before reporting ApplicationState.kRunning to the execution management. c

**[SWS\_DM\_00332] Starting of an Uds Transport Protocol implementation** d The [DM](#page-11-2) shall call the Start (see [\[SWS\\_DM\\_00322\]](#page-103-1)) method of the Uds Transport Protocol implementation during startup/initialization phase, before reporting ApplicationState.kRunning to the execution management and after call to Initial-

<span id="page-24-5"></span>**[SWS\_DM\_00333] Stopping of an Uds Transport Protocol implementation** d The [DM](#page-11-2) shall call the Stop (see [\[SWS\\_DM\\_00323\]](#page-104-2)) method of each Uds Transport Protocol implementation, it has started, if it is switching to state Application-

<span id="page-24-6"></span>**[SWS\_DM\_00340] Waiting for Stop confirmation** d After having called Stop method of any Uds Transport Protocol implementation, it shall wait for the corresponding HandlerStopped (see [\[SWS\\_DM\\_00314\]](#page-107-2)) callback with the related handler\_id,

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

tocolMgr (see [\[SWS\\_DM\\_00306\]](#page-105-3)) provided by [DM](#page-11-2). c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

be managed by the [DM](#page-11-2) in the following order:

tor (see [\[SWS\\_DM\\_09015\]](#page-101-4)).

ize (see [\[SWS\\_DM\\_00319\]](#page-102-2))

[\[SWS\\_DM\\_00322\]](#page-103-1))

[\[SWS\\_DM\\_00323\]](#page-104-2))

c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

<span id="page-24-4"></span>*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

25 of 223

ize has returned. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

State.kTerminating. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

before it finally terminates the process. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

<span id="page-25-0"></span>**7.1.1.2 UDS message reception on a proprietary UDS TransportLayer**

least the following information of an incoming UDS request available:

• Type of the UDS target address (physical or functional)

• Size of the entire UDS message starting from SID

technology/transport layer independent part.

source address part is used for identification.

<span id="page-25-3"></span>t/distinguishable network endpoints.

size() returns 0). c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

26 of 223

• UDS source address of the request.

• UDS target address of the request.

c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

unique identification:

<span id="page-25-1"></span>**[SWS\_DM\_00342] Indication of UDS message reception** d Uds Transport Protocol implementation shall call IndicateMessage ([\[SWS\\_DM\\_00309\]](#page-108-1)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-24-2))), as soon as it has at

<span id="page-25-2"></span>**[SWS\_DM\_00347] Channel identification in Indication** d Uds Transport Protocol implementation shall determine a distinct identifier to identify the network specific channel over which the UDS request has been received, which can be later used to deliver the UDS response to the source of the UDS request. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

Note: A diagnostic client has basically two address parts which together serve for its

• The UDS source address (SA) in the clients/testers request which represent a

• The technology/transport layer specific/dependent network endpoint source address, from which the request from the client originates. In Ethernet-based networks this typically is an IP-address/port number pair, while in CAN networks it is the CAN identifier of the CAN-TP message used by the client. In UDS on CAN (ISO ISO-15765-2[\[11\]](#page-14-10)) contrary to DoIP, the SA is not explicitly transmitted, but directly deduced from the CAN identifier of the CAN-TP message. That means on CAN we do not have two separate address parts, only the network endpoint

The side effect of this is that from the viewpoint of [Diagnostic Server](#page-12-2), which supports parallel Diagnostic Clients, it is a perfectly valid scenario that two Diagnostic Clients with the same UDS [SA](#page-12-7) can be active in parallel if they originate from differen-

**[SWS\_DM\_00385] Acceptance of UDS message reception** d If the DM is able to process the indicated request, it shall return a std::pair with IndicationResult set to kIndicationOk and a UdsMessagePtr, which owns a valid UdsMessage object, with a capacity of so many bytes, the DM wants to process of the indicated request. The minimum size of the UdsMessage object shall be one byte. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

<span id="page-25-4"></span>**[SWS\_DM\_00392] Properties of returned UdsMessage** d If the DM accepted the UDS message reception, the returned UdsMessage owned by UdsMessagePtr shall return a ByteVector from GetPayload, which shall be empty (i.e. empty() returns true,

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Note: In the normal case, where DM accepts the complete UDS request for processing, it will provide a std::pair with IndicationResult set to kIndicationOk and a UdsMessagePtr, which owns a valid UdsMessage object, with the capacity equal (or greater) to parameter Size indicated by Uds Transport Protocol implementation. There are use cases (typically for negative responses), where the DM does NOT need the entire UDS request message data to generate the UDS response and therefore might return a UdsMessagePtr, which owns a valid UdsMessage object, with a capacity smaller than the indicated parameter Size. E.g. this is useful e.g. in the case, where DM is busy and wants to ignore/reject a second parallel request. For declining a second request WITH sending a negative response according to [\[SWS\\_DM\\_00049\]](#page-37-4), the DM would return an UdsMessagePtr with only enough capacity to be able to

**[SWS\_DM\_00386] Ignoring UDS message reception because DM is busy** d If the DM is busy and not able to process the indicated UDS request, it shall return a std::pair with IndicationResult set to kIndicationOccupied and a

Note: For declining/ignoring a second request without sending a negative response

**[SWS\_DM\_00387] Ignoring UDS message reception because DM has no (memory) ressources** d If the DM is not able to process the indicated UDS request, because it has not enough (memory) resources to hold the indicated UDS request, it shall return a std::pair with IndicationResult set to kIndicationOverflow and a

Note: There might exist Uds Transport Protocol implementations, which make NO distinction between [\[SWS\\_DM\\_00386\]](#page-26-1) and [\[SWS\\_DM\\_00387\]](#page-26-2). I.e. regardless, whether the DM returns a kIndicationOverflow or kIndicationOccupied, the behavior on transport layer level is the same. But, for instance, a CanTP Uds Transport Protocol implementation, would explicitly react on a kIndicationOver-

<span id="page-26-4"></span>**[SWS\_DM\_00487] Ignoring UDS message reception because of unknown target address** d If the DM is not able to process the indicated UDS request, because the indicated target address is unknown to DM, it shall return a std::pair with IndicationResult set to kIndicationUnknownTargetAddress and a UdsMes-

<span id="page-26-3"></span>**[SWS\_DM\_00388] Filling provided UdsMessage** d If the DM returned kIndicationOK from the IndicateMessage, the Uds Transport Protocol implementation shall fill the UdsMessage owned by UdsMessagePtr from the received UDS request starting from SID up to either UdsMessage full capacity or up to the entire

<span id="page-26-0"></span>**[SWS\_DM\_00345] Forwarding of UDS message** d If the Uds Transport Protocol implementation has filled the payload of the returned UdsMessagePtr, it shall call HandleMessage ([\[SWS\\_DM\\_00311\]](#page-107-3)) on its UdsTransportProtocolMgr ref-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

received UDS request message, whatever happens first. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

UdsMessagePtr equal to UdsMessagePtr(nullptr). c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

UdsMessagePtr equal to UdsMessagePtr(nullptr). c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

flow with sending a FC.OFLW on CanTP level to the UDS request sender.

sagePtr equal to UdsMessagePtr(nullptr). c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

<span id="page-26-2"></span>according to [\[SWS\\_DM\\_00290\]](#page-37-5), the DM would choose this behavior.

<span id="page-26-1"></span>construct a valid negative response.

erence ((see [\[SWS\\_DM\\_00330\]](#page-24-2)) with the returned UdsMessagePtr as argument. c

**[SWS\_DM\_00389] Skipping Forwarding of UDS message** d If the DM returned a IndicationResult NOT equal to kIndicationOK from the IndicateMessage, the Uds Transport Protocol implementation shall NOT call HandleMessage. c

<span id="page-27-2"></span>**[SWS\_DM\_00346] Aborting of UDS message** d If the Uds Transport Protocol implementation has already called IndicateMessage (see [\[SWS\\_DM\\_00342\]](#page-25-1)), but is not willing to call HandleMessage (maybe due to errors receiving the entire/remaining UDS request), it shall notify DM by calling NotifyMessageFailure ([\[SWS\\_DM\\_00310\]](#page-109-2)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-24-2)) with the returned UdsMessagePtr as argument. c

<span id="page-27-0"></span>**7.1.1.3 UDS message transmission on a proprietary UDS TransportLayer**

<span id="page-27-3"></span>**[SWS\_DM\_00348] Transmission of UDS response message** d DM shall send a diagnostic response UDS message to the same Uds Transport Protocol implementation, where it has received the UDS request message (see [\[SWS\\_DM\\_00345\]](#page-26-0)) by calling the Transmit (see [\[SWS\\_DM\\_00327\]](#page-104-3)) method of the Uds Transport Pro-

<span id="page-27-4"></span>**[SWS\_DM\_00349] Reuse channel identifier of Indication** d DM shall set the argument channel\_id in the Transmit call to the same value as in the Indication of the corresponding UDS request message (see [\[SWS\\_DM\\_00347\]](#page-25-2)). c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

<span id="page-27-5"></span>**[SWS\_DM\_00350] Confirmation of UDS message transmission** d When the Uds Transport Protocol implementation has a final feedback of the network layer, whether the UDS message triggered for transmission (see [\[SWS\\_DM\\_00348\]](#page-27-3)) could be sent on the network or not, it shall notify DM by calling TransmitConfirmation ([\[SWS\\_DM\\_00312\]](#page-109-3)) on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-24-2)) setting the message argument to the message parameter of the

<span id="page-27-6"></span>**[SWS\_DM\_00351] Confirmation Result** d When the the network layer was able to send the UDS response message to the network, the result argument in the TransmitConfirmation shall be set to kTransmitOk, otherwise to kTransmitFailed.

Each incoming UDS request message is assigned an exact Uds Transport Protocol implementation specific Channel. With the normal request/reply paradigm in diagnostics, the UDS response message is sent out at the same Channel, from

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-27-7"></span>*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

28 of 223

<span id="page-27-1"></span>**7.1.1.4 Channel Notifications**

tocol implementation. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

Transmit call ([\[SWS\\_DM\\_00348\]](#page-27-3)). c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

which the UDS request has been received. Therefore the Channel identifier is given to the [DM](#page-11-2) in IndicateMessage (see [\[SWS\\_DM\\_00309\]](#page-108-1)) in the form of parameter global\_channel\_id. The [Channel](#page-11-4) part from this parameter is then used in the

There are use cases, where a diagnostic request might be answered deferred after the restart of the [DM](#page-11-2). The UDS service for ECU reset is a candidate for such a requirement.

**[SWS\_DM\_00356] Requesting Notification of a channel reestablishment** d The [DM](#page-11-2) shall call the NotifyReestablishment (see [\[SWS\\_DM\\_00326\]](#page-102-3)) method of a Uds Transport Protocol implementation, with the parameter channel\_id set to the identifier of the [Channel](#page-11-4), where it needs a re-establishment notification. c

**[SWS\_DM\_00357] Validity/lifetime of a Notification Request** d A notification request registered at a Uds Transport Protocol implementation according to [\[SWS\\_DM\\_00356\]](#page-28-1) is valid only for the next call to Start until the following call to

<span id="page-28-3"></span>**[SWS\_DM\_00358] Notification of a channel reestablishment** d Uds Transport Protocol implementation shall call ChannelReestablished on its UdsTransportProtocolMgr reference ((see [\[SWS\\_DM\\_00330\]](#page-24-2)) setting the global\_channel\_id argument to the tuple consisting of its own handler\_id and the ChannelID it has received in NotifyReestablishment (see [\[SWS\\_DM\\_00356\]](#page-28-1)) once, in case it detects, that the underlying network [Channel](#page-11-4) rep-

**[SWS\_DM\_00359] Persistent Storage of Notification Request** d Uds Transport Protocol implementation shall store the notification request (see [\[SWS\\_DM\\_00356\]](#page-28-1)) persistently, to be able to fulfill the notification even after a DM restart. c

<span id="page-28-6"></span>**[SWS\_DM\_00005] DoIP Support** d [DM](#page-11-2) shall implement/provide a UDS Transport Layer implementation on Ethernet compliant with ISO-13400[\[4\]](#page-14-3), also called [DoIP](#page-12-6). c

**[SWS\_DM\_00475] DoIP Version** d [DM](#page-11-2) shall support following version of the [DoIP](#page-12-6) ISO

Note: According to the specification, for the vehicle identification request message

**[SWS\_DM\_00449] Supported DoIP message types** d [DM](#page-11-2) shall support following listed DoIP message types: c*[\(SRS\\_Eth\\_00026,](#page-22-5) [SRS\\_Eth\\_00080,](#page-22-6) [SRS\\_Eth\\_00082,](#page-22-7)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Stop of this Uds Transport Protocol implementation. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

<span id="page-28-4"></span>resented by ChannelID is getting available again. c*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

corresponding response in Transmit (see [\[SWS\\_DM\\_00327\]](#page-104-3)).

<span id="page-28-1"></span>The upcoming requirements shall cover this use case.

<span id="page-28-2"></span>*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

*[\(SRS\\_Diag\\_04168\)](#page-19-1)*

<span id="page-28-7"></span>*[\(SRS\\_Eth\\_00083\)](#page-22-4)*

13400-2 specification: 2012. c*()*

*[SRS\\_Eth\\_00083,](#page-22-4) [SRS\\_Eth\\_00084,](#page-22-8) [SRS\\_Eth\\_00027\)](#page-22-9)*

<span id="page-28-5"></span>0xFF shall be expected.

<span id="page-28-0"></span>**7.1.2 DoIP**

**Payload type value**

<span id="page-29-4"></span>*[\(SRS\\_Eth\\_00026\)](#page-22-5)*

<span id="page-29-2"></span>*[\(SRS\\_Diag\\_04216\)](#page-22-10)*

*[\(SRS\\_Diag\\_04216\)](#page-22-10)*

30 of 223

**Payload type Name**

tion response message

0x0005 Routing activation request 0x0006 Routing activation response

0x0001 Vehicle identification

0x0007 Alive check request 0x0008 Alive check response 0x4001 DoIP entity status request 0x4002 DoIP entity status response

0x8001 Diagnostic message

[DoIPPowerModeInformation](#page-154-1). c*[\(SRS\\_Eth\\_00026\)](#page-22-5)*

[DoIPGroupIdentification](#page-153-3). c*()*

<span id="page-29-0"></span>**7.1.3 Dispatching of UDS Requests**

0x0000 Generic DoIP header negative acknowledge

0x4003 Diagnostic power mode information request 0x4004 Diagnostic power mode information response

0x8002 Diagnostic message positive acknowledgement 0x8003 Diagnostic message negative acknowledgement

<span id="page-29-3"></span>**[SWS\_DM\_00205] Providing the [VIN](#page-12-8) in DoIP protocol messages** d If the [DM](#page-11-2) needs to know [VIN](#page-12-8) to be able to react or answer on some DoIP messages, it shall obtain it by using the method [Read](#page-159-0) of the service interface [VINInformation](#page-159-1). c

**[SWS\_DM\_00434] Providing the [PowerMode](#page-12-9) in DoIP protocol messages** d If the [DM](#page-11-2) needs to know the [PowerMode](#page-12-9) to be able to react or answer on any DoIP message, it shall obtain it by reading the value of the field [PowerMode](#page-154-0) of the service interface

<span id="page-29-5"></span>**[SWS\_DM\_00436] Providing the [GID](#page-12-10) in DoIP protocol messages** d If the [DM](#page-11-2) needs to know the [GID](#page-12-10) and the status of the [GID](#page-12-10) to be able to react or answer on any DoIP message, it shall obtain it by reading the value of the field GID of the service interface

<span id="page-29-1"></span>**[SWS\_DM\_00390] Dispatching physical Request** d [DM](#page-11-2) shall dispatch each UDS physical request to the [Diagnostic Server](#page-12-2) instance responsible for the [Soft](#page-192-1)[wareCluster](#page-192-1) with [diagnosticAddress](#page-193-0) matching the TargetAddress of the received UDS request and [addressSemantics](#page-193-1) set to [physicalAddress](#page-194-0). c

**[SWS\_DM\_00391] Dispatching functional Request** d [DM](#page-11-2) shall dispatch each UDS functional request to all [Diagnostic Server](#page-12-2) instances responsible for those [Soft](#page-192-1)[wareCluster](#page-192-1)s with a [diagnosticAddress](#page-193-0) matching the TargetAddress of the received UDS request and [addressSemantics](#page-193-1) set to [functionalAddress](#page-194-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

0x0002 Vehicle identification request message with EID 0x0003 Vehicle identification request message with VIN 0x0004 Vehicle announcement message/vehicle identifica-

<span id="page-30-0"></span>**7.2 Diagnostic Server**

[ter](#page-192-1)s, see [\[12\]](#page-14-11).

c*[\(SRS\\_Diag\\_04216\)](#page-22-10)*

cording to [\[SWS\\_DM\\_00420\]](#page-30-3).

<span id="page-30-2"></span>**7.2.1.1 Diagnostic Conversations**

<span id="page-30-1"></span>**7.2.1 Diagnostic Communication Management**

we assume that

mode.

31 of 223

The AUTOSAR adaptive platform is able to be extended with new software packages without re-flashing the entire ECU. The individual software packages are described by [SoftwareCluster](#page-13-6)s. To support the current approaches of diagnostic management (like software updates), each [SoftwareCluster](#page-192-1) has its own [diagnosticAd](#page-193-0)[dress](#page-193-0)es. For details on the semantics and precise configuration of [SoftwareClus-](#page-192-1)

[DM](#page-11-2) is intended to support an own [Diagnostic Server](#page-12-2) instance per installed [Soft](#page-192-1)[wareCluster](#page-192-1). All [Diagnostic Server](#page-12-2) instances share the same UDS Transport-Layer (see Figure [7.1\)](#page-23-2) and each [Diagnostic Server](#page-12-2) manages its own resources.

<span id="page-30-3"></span>**[SWS\_DM\_00420] Instantiation of Diagnostic Server** d [DM](#page-11-2) shall instantiate an independent [Diagnostic Server](#page-12-2) per configured [SoftwareCluster](#page-192-1) which references a [DiagnosticContributionSet](#page-168-0) in the role of [diagnosticExtract](#page-193-2) with dedicated resources and functionality configured by this [DiagnosticContributionSet](#page-168-0).

This chapter focuses on requirements concerning a single Diagnostic Server, hence

• requests from Diagnostic Clients are already dispatched towards this Diagnostic

• [DEXT](#page-11-5) configuration elements used in a requirement are meant to be part of the [DiagnosticContributionSet](#page-168-0) associated to the [Diagnostic Server](#page-12-2) ac-

In particular, we note that requests addressing different [SoftwareCluster](#page-13-6)s shall be

A central element in the handling of diagnostic communication is the term [Diagnos](#page-12-11)[tic Conversation](#page-12-11), which is described in section [7.2.1.1.](#page-30-2) A UDS request is always processed in the context of a Diagnostic Conversation. A single Diagnostic Server can handle multiple Diagnostic Conversations in parallel. In contrast to Classic Platform, Adaptive Platform provides two different modes of parallelism: fully and pseudo parallel

A [Diagnostic Conversation](#page-12-11) depicts a conversation between a distinct Diagnostic Client and a [Diagnostic Server](#page-12-2). In contrast to [CP](#page-11-6), on [AP](#page-11-7) the details of connections

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Details on required configuration items are described in section [7.2.3.](#page-85-1)

Server according to [\[SWS\\_DM\\_00390\]](#page-29-1) and [\[SWS\\_DM\\_00391\]](#page-29-2),

processed independently by the respective [Diagnostic Server](#page-12-2)s.

between Diagnostic Clients and [Diagnostic Server](#page-12-2)s are not statically configured, but a [Diagnostic Conversation](#page-12-11) is dynamically allocated during run-time of the

For an incoming UDS request, the [Diagnostic Server](#page-12-2) is identified via the target address of the UDS request (see [\[SWS\\_DM\\_00390\]](#page-29-1), [\[SWS\\_DM\\_00391\]](#page-29-2)), whereas

<span id="page-31-2"></span>**[SWS\_DM\_00421] Identification of a Diagnostic Client** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall identify a Diagnostic Client by means of the tuple of source\_addr and gobal\_channel\_id provided by the TP Layer on call of IndicateMessage, see

<span id="page-31-3"></span>**[SWS\_DM\_00046] Each [Diagnostic Conversation](#page-12-11) has its own session resources** d The [Diagnostic Server](#page-12-2) shall provide each [Diagnostic Conversa](#page-12-11)[tion](#page-12-11) with its own and independently managed diagnostic session, which can be any

<span id="page-31-1"></span>**[SWS\_DM\_00047] Each [Diagnostic Conversation](#page-12-11) has its own security-level resources** d The [Diagnostic Server](#page-12-2) shall provide each [Diagnostic Conver](#page-12-11)[sation](#page-12-11) with its own and independently managed security-level. c*[\(SRS\\_Diag\\_04005\)](#page-16-2)*

There are generally various approaches for a server (which the [Diagnostic Server](#page-12-2) implements) how to handle parallel/concurrent client requests. The ISO 14229-1[\[1\]](#page-13-2) does not prescribe a certain approach, because different variants of parallelism also require different amount of resources available within an ECU. Since the ISO 14229-1 also needs to support ECUs which are low on resources, it allows for greater flexibility

**[SWS\_DM\_00016] Configurable number of supported parallel Diagnostic Conversations** d [Diagnostic Server](#page-12-2) shall provide a configuration parameter, how many parallel [Diagnostic Conversation](#page-12-11)s (resp. Diagnostic Clients) it shall support. c

**[SWS\_DM\_00011] Selectability of parallelism mode** d [DM](#page-11-2) shall allow, that it can be configured, whether [Diagnostic Server](#page-12-2) supports fully parallel client mode or pseudo parallel client mode. c*[\(SRS\\_Diag\\_04166,](#page-19-2)*

**Pseudo Parallel Mode** The characteristic of this parallelism mode is, that there is only

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

a real parallelism as long as no Diagnostic Client switches to a non-default session. At the point in time one Diagnostic Client has switched to a non-default session, requests of other diagnostic clients (other [Diagnostic Conversation](#page-12-11)s) get rejected with the exception if the newly requested [Diagnostic Conver](#page-12-11)[sation](#page-12-11) has a higher priority than the current [Diagnostic Conversation](#page-12-11) in non-default session. This characteristic of the 'pseudo parallel mode' means, that

the identification of the Diagnostic Client is transport layer specific.

valid UDS session type. c*[\(SRS\\_Diag\\_04119,](#page-18-0) [SRS\\_Diag\\_04006\)](#page-16-3)*

[Diagnostic Server](#page-12-2).

[\[SWS\\_DM\\_00347\]](#page-25-2). c*[\(SRS\\_Diag\\_04005\)](#page-16-2)*

<span id="page-31-0"></span>**7.2.1.1.1 Parallel Client Handling Variants**

<span id="page-31-5"></span>in terms of supported parallelism.

*[SRS\\_Diag\\_04209,](#page-21-2) [SRS\\_Diag\\_04210\)](#page-21-3)*

<span id="page-31-4"></span>*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

the diagnostic session state is not an individual state per Diagnostic Client, but it

the classical client-server architectures from the business IT, where a great extent of parallelism is provided by the server and where each client has its own conversational context with the server, totally shielded from other clients. The session context is also well known from web based technology, where it is naturally/common sense, that it is a separate state/context individually for each client. This Fully Parallel Mode obviously requires more resources from the ECU ([Diagnos](#page-12-2)[tic Server](#page-12-2)) acting as the server compared to the Pseudo Parallel Mode. This is an important reason, that the ISO did not require it from UDS ISO 14229-1[\[1\]](#page-13-2) compliant ECUs as default implementation for handling of parallel clients. Previous ECUs (i.e. based on the [CP](#page-11-6)) were not always capable of providing this. [AP](#page-11-7) based ECUs are not resource-restricted in the same way, so the implementation

A [Diagnostic Server](#page-12-2) configured for Fully Parallel Mode allows, that it has at the same time N [Diagnostic Conversation](#page-12-11)s) with N different Diagnostic

Clients, where each is in a — possibly different — non-default session.

• the evaluation of incoming UDS requests as described in section [7.2.1.2,](#page-34-0)

• processing of UDS requests for UDS Services SessionControl (0x10).

such restrictions is given per UDS Service in section [7.2.1.6,](#page-43-0) if applicable.

The different behavior of the [Diagnostic Server](#page-12-2) depending on the configured parallelism mode is enforced via specification items that distinguish on the parallelism

In addition, note that some UDS Services involve global aspects of the [Diagnostic](#page-12-2) [Server](#page-12-2), e.g. the ControlDTCSetting Service 0x85, that cannot be handled independently on multiple [Diagnostic Conversation](#page-12-11)s. Such UDS Services require additional restrictions to avoid or coordinate parallel execution. Detailed specification of

The life-cycle of a [Diagnostic Conversation](#page-12-11) starts with the first reception of a UDS request from the given Diagnostic Client to the [Diagnostic Server](#page-12-2) and ends either if it is canceled (see section [7.2.1.7\)](#page-62-0) or if **all** of the following conditions are

firmation call from TP-layer according to [\[SWS\\_DM\\_00350\]](#page-27-5),

— AUTOSAR CONFIDENTIAL —

**–** suppressing positive response according to [\[SWS\\_DM\\_00365\]](#page-41-3),

**–** sending positive or final negative response and processing TransmitCon-

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Fully Parallel Mode** The characteristic of this parallelism mode is, that it more reflects

becomes a **global state for the entire [Diagnostic Server](#page-12-2)**.

of Fully Parallel Mode is usually possible.

mode of the [Diagnostic Server](#page-12-2). This applies to

<span id="page-32-0"></span>**7.2.1.1.2 Life-cycle of a Diagnostic Conversation**

• UDS request processing is finished by either

satisfied:

**–** suppressing negative response according to [\[SWS\\_DM\\_00366\]](#page-41-4).

Note: A [Diagnostic Conversation](#page-12-11) in Non-Default Session is kept alive, as long as no Session time-out occurred. In this case, possibly multiple UDS requests are

In some cases, the current state of a [Diagnostic Conversation](#page-12-11) needs to be known by some Adaptive Applications. For this purpose, the [Diagnostic Server](#page-12-2)

**[SWS\_DM\_00422] Instantiation of Diagnostic Conversation Service Interface** d The [Diagnostic Server](#page-12-2) shall provide as many instances of the Service Interface [DiagnosticConversation](#page-127-1) as the number of potential parallel Diagnostic Clients is

**[SWS\_DM\_00423] Assignment of Diagnostic Conversation to Service Instances** d On establishment of a new [Diagnostic Conversation](#page-12-11), the [Diagnostic Server](#page-12-2) shall assign this [Diagnostic Conversation](#page-12-11) to an inactive [DiagnosticConver](#page-127-1)[sation](#page-127-1) Service Instance, i.e. the the field value of [ActivityStatus](#page-127-2) is set to kInactive. After assignment, the fields of the [DiagnosticConversation](#page-127-1) Service Instance shall be updated according to the state of the given [Diagnostic Conver-](#page-12-11)

• [Identifier](#page-128-0) matching the values of IndicateMessage call that initiated the

• [DiagnosticSession](#page-127-3) matching the Diagnostic Session of this [Diagnostic](#page-12-11)

• [DiagnosticSecurityLevel](#page-128-1) matching the Diagnostic Security Level of this

<span id="page-33-4"></span>**[SWS\_DM\_00484] Updating DiagnosticConversation Service Instance fields** d During the life-cycle of a [Diagnostic Conversation](#page-12-11), the [Diagnostic Server](#page-12-2) shall update the fields of the assigned [DiagnosticConversation](#page-127-1) according to any

<span id="page-33-3"></span>**[SWS\_DM\_00424] Reset Service Instance fields on end of Diagnostic Conver[s](#page-12-2)ation** d If the life-cycle of a [Diagnostic Conversation](#page-12-11) ends, the [Diagnostic](#page-12-2)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

change of the state of the [Diagnostic Conversation](#page-12-11). c*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

creation of this [Diagnostic Conversation](#page-12-11) (see [\[SWS\\_DM\\_00347\]](#page-25-2)),

<span id="page-33-1"></span>provides instances of the Service Interface [DiagnosticConversation](#page-127-1).

<span id="page-33-2"></span>configured according to [\[SWS\\_DM\\_00016\]](#page-31-5). c*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

• [ActivityStatus](#page-127-2) set to kActive,

[Diagnostic Conversation](#page-12-11).

**–** suppressing any response according to [\[SWS\\_DM\\_00367\]](#page-40-3).

• associated Session is the Default Session.

<span id="page-33-0"></span>**7.2.1.1.3 Diagnostic Conversation Service Interface**

processed within this Lifecycle.

[sation](#page-12-11), i.e.,

[Conversation](#page-12-11),

c*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

[Server](#page-12-2) shall reset the field values of the assigned [DiagnosticConversation](#page-127-1) Ser-

Besides the described informative character of the [DiagnosticConversation](#page-127-1) Service Interface, it also provides methods for interaction with the state of a [Diagnostic](#page-12-11)

**[SWS\_DM\_00435] Default session change trigger from [AA](#page-11-8)s** d If [ResetToDe](#page-128-2)[faultSession](#page-128-2) method is called on a [DiagnosticConversation](#page-127-1) Service Instance with assigned [Diagnostic Conversation](#page-12-11), the [Diagnostic Server](#page-12-2) shall complete the latest ongoing request and then switch the Diagnostic Session of this [Diag-](#page-12-11)

<span id="page-34-2"></span>**[SWS\_DM\_00483] Cancellation trigger from [AA](#page-11-8)s** d If [Cancel](#page-128-3) method is called on a [DiagnosticConversation](#page-127-1) Service Instance with assigned [Diagnostic Con](#page-12-11)[versation](#page-12-11), the [Diagnostic Server](#page-12-2) shall cancel this [Diagnostic Conversa-](#page-12-11)

A UDS request is always processed within the context of a [Diagnostic Conversa](#page-12-11)[tion](#page-12-11). On reception, the [Diagnostic Server](#page-12-2) has to choose from the following three

• establish a new [Diagnostic Conversation](#page-12-11) and assign the UDS request to

The evaluation which option to choose involves several steps that are summarized in

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

• assign the UDS request to an existing [Diagnostic Conversation](#page-12-11),

vice Instance to its predefined initial values. c*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

[nostic Conversation](#page-12-11) to Default Session. c*[\(SRS\\_Diag\\_04006\)](#page-16-3)*

<span id="page-34-0"></span>**7.2.1.2 Assignment of UDS requests to Diagnostic Conversations**

[tion](#page-12-11) according to [\[SWS\\_DM\\_00482\]](#page-63-5). c*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

this [Diagnostic Conversation](#page-12-11),

Figure [7.2.](#page-35-2) The following requirements provide the details.

• reject the UDS request.

<span id="page-34-1"></span>[Conversation](#page-12-11).

options:

> **Cancel non-default DiagnosticConversation**

SWS\_DM\_00049 and SWS\_DM\_00290: Refusal of UDS request due to prioritization

SWS\_DM\_00431: Replacement of Diagnostic Conversations

[Yes]

**Prioritization**

**Prioritization of received UDS request against nondefault DiagnosticConversation**

> SWS\_DM\_00429: Prioritization in case of Pseudo Parallel Mode

SWS\_DM\_00430: Prioritization of Diagnostic Conversations in different cases

[No]

SWS\_DM\_00431: Replacement of Diagnostic Conversations

Priority of requested Diagnostic Conversation higher than priority of DiagnosticConversation ?

Reject reception of UDS request.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[No]

Is some Diagnostic Conversation in non-default session?

Requested Diagnostic Conversation has higher priority than some Diagnostic Conversation.

**Figure 7.2: UDS request assignment to a Diagnostic Conversation and Prioritization**

<span id="page-35-0"></span>**[SWS\_DM\_00425] Procedure to assign UDS requests to Diagnostic Conversations** d The [Diagnostic Server](#page-12-2) shall handle a newly received UDS request as

<span id="page-35-1"></span>**[SWS\_DM\_00426] Assigning a UDS request to an existing Diagnostic Conversation** d If a UDS request is received and there already exists a Diagnostic Conversation associated to the transmitting Diagnostic Client, then the [Diagnostic](#page-12-2) [Server](#page-12-2) shall assign this UDS request to the same [Diagnostic Conversation](#page-12-11).

— AUTOSAR CONFIDENTIAL —

**Prioritization of requested Diagnostic Conversation against all Diagnostic Conversations**

[Yes]

**Cancel DiagnosticConversation of lowest priority, preferrably one in default session**

[Yes]

Start of reception of UDS request on TP\_Handler

Is Client already assigned to some existing Diagnostic Conversation?

SWS\_DM\_00426: Assigning a UDS request to an existing Diagnostic Conversation

SWS:DM\_00433: Refusal of diagnostic request due to busy Diagnostic Conversation

SWS\_DM\_00427: Assignment of priority to requested Diagnostic Conversations

**Call IndicateMessage on TP\_Manager**

[Yes]

[No]

Is maximum number of parallel Diagnostic Conversations already reached?

SWS\_DM\_00432: Initial values for Diagnostic Conversation

reception of UDS request

specified in Figure [7.2.](#page-35-2) c*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

<span id="page-35-2"></span>Process received UDS request in context of assigned DiagnosticConversation

[No]

Conversation busy? Silently reject

[Yes]

Is the existing Diagnostic

c*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

36 of 223

Check parallel mode

> [Fully Parallel Mode]

SWS\_DM\_00421: Identification of a Diagnostic Client

> **Check resources**

[Pseudo Parallel Mode]

[Yes]

[No]

**Establish requested Diagnostic Conversation and assign UDS request.**

[No]

Note that the assignment of a UDS request to a Diagnostic Conversation does not necessarily mean that the UDS request is actually processed, see [\[SWS\\_DM\\_00433\]](#page-37-2).

If the [Diagnostic Server](#page-12-2) lacks resources for new Diagnostic Conversations, a prioritization of the requested Diagnostic Conversation against existing Diagnostic Conversations shall take place. For a [Diagnostic Server](#page-12-2) in pseudo parallel mode, prioritization is also required in case of an existing Diagnostic Conversation in non-default

**[SWS\_DM\_00427] Priority of a Diagnostic Conversation** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall take as the priority of a [Diagnostic Conversation](#page-12-11) the respective value provided by IndicateMessage call according to [\[SWS\\_DM\\_00309\]](#page-108-1) that estab-

**[SWS\_DM\_00428] Treatment of priority values** d The [Diagnostic Server](#page-12-2) shall consider a lower value as higher priority and vice versa. In particular, priority value 0

<span id="page-36-3"></span>**[SWS\_DM\_00429] Prioritization in case of Pseudo Parallel Mode and active nondefault session** d If the [Diagnostic Server](#page-12-2) is configured for Pseudo Parallel Mode according to [\[SWS\\_DM\\_00011\]](#page-31-4), the [Diagnostic Server](#page-12-2) shall check if a [Diag](#page-12-11)[nostic Conversation](#page-12-11) is in non-default session. If both is the case, the Diagnostic Server shall compare the priority of the requested [Diagnostic Conversation](#page-12-11) against the priority of the given [Diagnostic Conversation](#page-12-11) in non-default Session: If the priority of the requested [Diagnostic Conversation](#page-12-11) is higher than the priority of the [Diagnostic Conversation](#page-12-11) in non-default Session, the [Diagnos](#page-12-2)[tic Server](#page-12-2) shall replace the [Diagnostic Conversation](#page-12-11) in non-default Session by the requested [Diagnostic Conversation](#page-12-11) according to [\[SWS\\_DM\\_00431\]](#page-37-6) and assign the UDS request to the newly established [Diagnostic Conversation](#page-12-11). c

<span id="page-36-4"></span>**[SWS\_DM\_00430] Prioritization against all Diagnostic Conversations** d On prioritization, the [Diagnostic Server](#page-12-2) shall compare the priority of the requested [Di](#page-12-11)[agnostic Conversation](#page-12-11) against the priorities of the existing Diagnostic Conversa-

• If all priorities of the existing [Diagnostic Conversation](#page-12-11)s are higher or equal to the priority of the requested [Diagnostic Conversation](#page-12-11), the [Diagnos](#page-12-2)[tic Server](#page-12-2) shall refuse the UDS request according to [\[SWS\\_DM\\_00049\]](#page-37-4) and

• If some priority of the existing [Diagnostic Conversation](#page-12-11)s is lower than the priority of the requested [Diagnostic Conversation](#page-12-11), the [Diagnostic](#page-12-2) [Server](#page-12-2) shall replace the [Diagnostic Conversation](#page-12-11) of lowest priority by the requested [Diagnostic Conversation](#page-12-11) according to [\[SWS\\_DM\\_00431\]](#page-37-6) and assign the UDS request to the newly established [Diagnostic Conversation](#page-12-11).

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-36-2"></span>lished the given [Diagnostic Conversation](#page-12-11). c*[\(SRS\\_Diag\\_04005\)](#page-16-2)*

represents highest priority. c*[\(SRS\\_Diag\\_04005\)](#page-16-2)*

<span id="page-36-0"></span>**7.2.1.2.1 Prioritization**

<span id="page-36-1"></span>session.

*[\(SRS\\_Diag\\_04005\)](#page-16-2)*

[\[SWS\\_DM\\_00290\]](#page-37-5).

tions:

If multiple [Diagnostic Conversation](#page-12-11)s exist with the same lowest priority, the [Diagnostic Server](#page-12-2) shall prefer replacement of a [Diagnostic Conversa](#page-12-11)[tion](#page-12-11) within default Session before replacement of a [Diagnostic Conversa-](#page-12-11)

<span id="page-37-0"></span>**7.2.1.2.2 Replacement of Diagnostic Conversations and initial values**

<span id="page-37-6"></span>**[SWS\_DM\_00431] Replacement of Diagnostic Conversations** d On replacement of a given [Diagnostic Conversation](#page-12-11) by a requested [Diagnostic Conversa](#page-12-11)[tion](#page-12-11), the [Diagnostic Server](#page-12-2) shall cancel the given [Diagnostic Conversa](#page-12-11)[tion](#page-12-11) according to [\[SWS\\_DM\\_00482\]](#page-63-5) and establish a new [Diagnostic Conversa-](#page-12-11)

<span id="page-37-3"></span>**[SWS\_DM\_00432] Initial values for Diagnostic Conversation** d For a newly established Diagnostic Conversation, the [Diagnostic Server](#page-12-2) shall use the following ini-

<span id="page-37-2"></span>**[SWS\_DM\_00433] Refusal of diagnostic request due to busy Diagnostic Conversation** d If a UDS request is assigned to a [Diagnostic Conversation](#page-12-11) that has not finished processing of a formerly assigned UDS request, then the [Diagnos](#page-12-2)[tic Server](#page-12-2) shall ignore the new UDS request according to [\[SWS\\_DM\\_00386\]](#page-26-1). c

**[SWS\_DM\_00049] Refusal of diagnostic request due to prioritization with BusyRepeatRequest** d If prioritization demands refusal of an incoming UDS request and the configuration parameter [DiagnosticCommonProps](#page-166-0).[responseOnSecond-](#page-168-1)[DeclinedRequest](#page-168-1) is TRUE, the [Diagnostic Server](#page-12-2) shall accept this request according to [\[SWS\\_DM\\_00385\]](#page-25-3) without further processing and a negative response with NRC 0x21 (BusyRepeatRequest) shall be issued for this request. c*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

<span id="page-37-5"></span>**[SWS\_DM\_00290] Refusal of diagnostic request due to prioritization without response** d If prioritization demands refusal of an incoming UDS request and the configuration parameter [DiagnosticCommonProps](#page-166-0).[responseOnSecond-](#page-168-1)[DeclinedRequest](#page-168-1) is FALSE, the [Diagnostic Server](#page-12-2) shall ignore this request according to [\[SWS\\_DM\\_00386\]](#page-26-1) without further processing and no response shall be

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[tion](#page-12-11) in non-default Session.

[tion](#page-12-11) as requested. c*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

• Session set to Default Session,

• Security Level set to status Locked.

<span id="page-37-1"></span>**7.2.1.2.3 Refusal of incoming diagnostic request**

c*[\(SRS\\_Diag\\_04005\)](#page-16-2)*

tial values:

c*[\(SRS\\_Diag\\_04166\)](#page-19-2)*

<span id="page-37-4"></span>*[\(SRS\\_Diag\\_04020\)](#page-17-2)*

issued. c*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

<span id="page-38-0"></span>**7.2.1.3 UDS request Validation/Verification**

types of checks:

following sections.

39 of 223

<span id="page-38-3"></span>**[SWS\_DM\_00096] Validation Steps and Order** d The [Diagnostic Server](#page-12-2) shall execute the request validation, negative response code determination and processing

ISO 14229-1[\[1\]](#page-13-2) describes a common processing for all requests in "Figure 5 – General server response behavior". There are further optional [SID](#page-12-12) specific processing sequences. This document describes the [Diagnostic Server](#page-12-2) behavior for certain

• **manufacturer specific failure detected?** Decision by applying manufacturer

• **supplier-specific failure detected?** Decision by applying supplier-specific

<span id="page-38-4"></span>**[SWS\_DM\_00097] Abort on failed verification step** d Whenever one of the verification steps fails, further processing of the request shall be aborted and a negative

The negative response code to be used will be defined in each step described in the

<span id="page-38-5"></span>**[SWS\_DM\_00098] UDS message checks** d The [Diagnostic Server](#page-12-2) shall check, whether the diagnostic request is syntactically correct. I.e. whether it conforms to ISO 14229-1 message format specification. If it does not conform, the Verification shall be considered as failed and the negative response code shall be 0x13 (incorrectMessage-

<span id="page-38-6"></span>**[SWS\_DM\_00099] Supported Service SID level checks** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall check, whether there is a configured internal or external service processor for the incoming diagnostic request. If there is no service processor on [SID](#page-12-12) level, the Verification shall be considered as failed and the negative response code

<span id="page-38-7"></span>**[SWS\_DM\_00100] Supported Service subfunction level checks** d The [Diagnos](#page-12-2)[tic Server](#page-12-2) shall check, whether there is a configured internal or external service

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

• **SID supported in active session?** Decision according to section [7.2.1.3.3](#page-39-0)

• **SID security check o.k.?** Decision according to section [7.2.1.3.3](#page-39-0)

according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196,](#page-20-1) [SRS\\_Diag\\_04203\)](#page-21-4)*

specific checks according to section [7.2.1.3.4](#page-40-0)

checks according to section [7.2.1.3.4](#page-40-0)

response shall be sent back. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-38-1"></span>**7.2.1.3.1 UDS request format checks**

LengthOrInvalidFormat) c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

shall be 0x11 (serviceNotSupported) c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-38-2"></span>**7.2.1.3.2 Supported service checks**

• **SID supported?** Decision according to section [7.2.1.3.2](#page-38-2)

processor for the incoming diagnostic request. If there exists a service processor on [SID](#page-12-12) level, but not for the subfunction of the request, the Verification shall be considered as failed and the negative response code shall be 0x12 (subFunctionNotSupported) c

<span id="page-39-2"></span>**[SWS\_DM\_00101] Session Access SID level Permission** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall check, whether the service processor ([DiagnosticServiceIn](#page-184-0)[stance](#page-184-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPer](#page-165-0)[mission](#page-165-0).[diagnosticSession](#page-165-1). If [DiagnosticServiceInstance](#page-184-0) has no access

• or all other sub-functions also have no access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be 0x7F (serviceNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203,](#page-21-4) [SRS\\_Diag\\_04006\)](#page-16-3)*

<span id="page-39-3"></span>**[SWS\_DM\_00102] Session Access subfunction level Permission** d The [Diagnos](#page-12-2)[tic Server](#page-12-2) shall check, whether the service processor ([DiagnosticServiceIn](#page-184-0)[stance](#page-184-0)), which is assigned to handle the service has the permission to process the service in the current Diagnostic Session according to its [DiagnosticAccessPer](#page-165-0)[mission](#page-165-0).[diagnosticSession](#page-165-1). If [DiagnosticServiceInstance](#page-184-0) has no access

• and at least one other sub-functions has access permissions in the current Diag-

the Verification shall be considered as failed and the negative response code shall be 0x7E (subFunctionNotSupportedInActiveSession) c*[\(SRS\\_Diag\\_04203,](#page-21-4)*

**[SWS\_DM\_00103] Security Access level Permission** d The [Diagnostic Server](#page-12-2) shall check, whether the service processor ([DiagnosticServiceInstance](#page-184-0)), which is assigned to handle the service has the permission to process the service in the current Security-Level according to its [DiagnosticAccessPermission](#page-165-0).[secu](#page-165-2)[rityLevel](#page-165-2). If [DiagnosticServiceInstance](#page-184-0) has no access permissions in the current Security-Level, the Verification shall be considered as failed and the negative response code shall be 0x33 (securityAccessDenied). c*[\(SRS\\_Diag\\_04203,](#page-21-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

nostic Session,

nostic Session,

<span id="page-39-1"></span>*[SRS\\_Diag\\_04006\)](#page-16-3)*

*[SRS\\_Diag\\_04005\)](#page-16-2)*

40 of 223

<span id="page-39-0"></span>**7.2.1.3.3 Session and Security Checks**

permissions in the current Diagnostic Session and:

permissions in the current Diagnostic Session and:

• the [SID](#page-12-12) of the service has subfunctions

• either the [SID](#page-12-12) of the service has no subfunction

<span id="page-40-0"></span>**7.2.1.3.4 Manufacturer and Supplier Permission Checks and Confirmation**

tionError provided by [UDSNegativeResponseCode](#page-162-5). c*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

Context provided by [UDSNegativeResponseCode](#page-162-5). c*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

<span id="page-40-3"></span>*[\(SRS\\_Diag\\_04019,](#page-16-4) [SRS\\_Diag\\_04172\)](#page-19-4)*

sage. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-40-1"></span>**7.2.1.3.5 Condition checks**

<span id="page-40-6"></span>== 0).

41 of 223

<span id="page-40-4"></span>**[SWS\_DM\_00106] Signature of Manufacturer Permission Check Method** d The [Diagnostic Server](#page-12-2) shall call the method [Validate](#page-141-1) on each received request message. In case a call returned an ApplicationError contained in the ApplicationErrorSet [UDSNegativeResponseCode](#page-162-5), the Verification shall be considered as failed and the negative response code shall be equal to the value of the Applica-

<span id="page-40-5"></span>**[SWS\_DM\_00108] Signature of Supplier Permission Check Method** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall call the method [Validate](#page-143-1) on each received request message. In case a call returned an ApplicationError contained in the ApplicationErrorSet [UDSNegativeResponseCode](#page-162-5), the Verification shall be considered as failed and the negative response code shall be equal to the value of the error-

<span id="page-40-2"></span>**[SWS\_DM\_00341] Confirmation of service processing** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall call the method [Confirmation](#page-141-2) on every service instances for which [Validate](#page-141-1) was called. If message handling results in sending a positive or negative response, the [Confirmation](#page-141-2) call shall be deferred after reception of Transmit-Confirmation. In any other case, it shall be the last step of request processing. c

**[SWS\_DM\_00367] No service processing** d If Manufacturer- or Supplier Permission Check return the ApplicationError [kNoProcessingNoResponse](#page-161-1), the [Di](#page-12-2)[agnostic Server](#page-12-2) shall call without any service processing the [Confirmation](#page-141-2) with status parameter set to kNoProcessingNoResponse and do no response mes-

In some cases, diagnostic functionality shall only be executed if the vehicle is in a certain state. An example is the condition is that the vehicle is stopped (vehicle speed

**[SWS\_DM\_00111] Configurable environment condition checks** d The [Diagnos](#page-12-2)[tic Server](#page-12-2) shall perform a condition check when the ISO 14229-1[\[1\]](#page-13-2) mentions a service specific "Condition check" in the defined NRC handling for a given diagnostic service. The [Diagnostic Server](#page-12-2) shall send the configured NRC value (see

<span id="page-40-7"></span>**[SWS\_DM\_00112] Condition check definition** d The [Diagnostic Server](#page-12-2) shall execute a condition check according to [\[SWS\\_DM\\_00111\]](#page-40-6) by the presence of a [Diag](#page-174-0)[nosticEnvironmentalCondition](#page-174-0) referenced in the role [environmentalCondi-](#page-165-3)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-40-8"></span>[tion](#page-165-3) by the processed [DiagnosticServiceInstance](#page-184-0). c*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

[\[SWS\\_DM\\_00289\]](#page-41-9)) if the condition is not fulfilled. c*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

**[SWS\_DM\_00286] Configurable environmental condition check execution** d The [Diagnostic Server](#page-12-2) shall execute an environmental condition check before executing the requested service if defined. (see [DiagnosticEnvironmentalCondition](#page-174-0)

<span id="page-41-7"></span>**[SWS\_DM\_00287] Configurable environmental condition check criteria** d The environmental condition check shall be done by evaluation of the configured [Diagnos-](#page-173-0)

The [DiagnosticEnvConditionFormula](#page-173-0) may reference a [DiagnosticDataEle](#page-170-0)[ment](#page-170-0) by a [DiagnosticEnvDataCondition](#page-174-1) with a logical operator given as [Diag-](#page-173-1)

**[SWS\_DM\_00288] Configurable environmental condition check evaluates to TRUE** d If the computation of the [DiagnosticEnvConditionFormula](#page-173-0) evaluated to TRUE, the [Diagnostic Server](#page-12-2) shall execute the requested service. c

**[SWS\_DM\_00289] Configurable environmental condition check evaluates to FALSE** d The [Diagnostic Server](#page-12-2) shall send the NRC defined in [nrcValue](#page-173-2), if the computation of the [DiagnosticEnvConditionFormula](#page-173-0) evaluated to FALSE. If [nrcValue](#page-173-2) does not define a NRC, the [Diagnostic Server](#page-12-2) shall send NRC 0x22

<span id="page-41-6"></span>**[SWS\_DM\_00376] Positive response processing** d If an external service processor did not raise an ApplicationError, the [Diagnostic Server](#page-12-2) shall return a posi-

<span id="page-41-5"></span>**[SWS\_DM\_00364] Negative response processing** d If the external processor raised an ApplicationError contained in the ApplicationErrorSet [UDSNeg](#page-162-5)[ativeResponseCode](#page-162-5), the [Diagnostic Server](#page-12-2) shall return a negative response with the value of the errorCode of the raised ApplicationError. For details see

<span id="page-41-3"></span>**[SWS\_DM\_00365] Suppression of positive response in accordance to ISO 14229- 1[\[1\]](#page-13-2)** d In the case that the "suppressPosRspMsgIndicationBit" is set in the request, the [Diagnostic Server](#page-12-2) shall suppress the positive response. c*[\(SRS\\_Diag\\_04020\)](#page-17-2)*

<span id="page-41-4"></span>**[SWS\_DM\_00366] Suppression of negative response for functional requests in accordance to ISO 14229-1[\[1\]](#page-13-2)** d If the external processor raised an Application-Error contained in the ApplicationErrorSet [UDSNegativeResponseCode](#page-162-5), the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

element from DEXT [\[2\]](#page-13-3)). c*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

(ConditionsNotCorrect). c*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

<span id="page-41-1"></span>**7.2.1.4.1 Positive and negative responses**

ISO 14229-1[\[1\]](#page-13-2); chapter 10.2. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-41-0"></span>**7.2.1.4 UDS response handling**

tive response. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-41-2"></span>**7.2.1.4.2 Suppression of responses**

42 of 223

<span id="page-41-8"></span>[nosticEnvCompareCondition](#page-173-1).

<span id="page-41-9"></span>*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

[ticEnvConditionFormula](#page-173-0). c*[\(SRS\\_Diag\\_04199\)](#page-21-5)*

[Diagnostic Server](#page-12-2) shall suppress a negative response for the following error-

<span id="page-42-5"></span>**[SWS\_DM\_00368] Sending busy responses** d If the [Diagnostic Server](#page-12-2) is able to perform a diagnostic service, but needs additional time to finish the task and prepare the response, then the [Diagnostic Server](#page-12-2) shall send a negative response with NRC 0x78 (Response pending) when reaching the response time

<span id="page-42-6"></span>**[SWS\_DM\_00369] Maximum number of busy responses** d If the number of negative responses for a requested diagnostic request reaches the value defined in the configuration parameter [maxNumberOfRequestCorrectlyReceivedResponsePending](#page-167-0), the [Diagnostic Server](#page-12-2) module shall cancel the processing the active diagnostic request (according to [\[SWS\\_DM\\_00482\]](#page-63-5)) and send a negative response with NRC

<span id="page-42-2"></span>**[SWS\_DM\_00380] Support for S3 timer** d The [Diagnostic Server](#page-12-2) shall provide support for S3Server (session timeout) with a fixed value of 5 second. The timer handling

**[SWS\_DM\_00381] Session timeout** d Whenever a non-default session is active and when the session timeout (S3Server) is reached without receiving any diagnostic request, the [Diagnostic Server](#page-12-2) shall reset to the default session state. [Diagnos](#page-12-2)[tic Server](#page-12-2) internal states for service processing shall be reset according to ISO

<span id="page-42-4"></span>**[SWS\_DM\_00382] Session timeout start** d The session timeout timer (S3server) shall

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

• Completion of any final response message or an error indication during sending

<span id="page-42-3"></span>shall be implemented according to ISO 14229-2[\[13\]](#page-14-12). c*[\(SRS\\_Diag\\_04006\)](#page-16-3)*

of the response ([\[SWS\\_DM\\_00312\]](#page-109-3)/TransmitConfirmation)

Codes:

• kServiceNotSupported,

• kRequestOutOfRange,

<span id="page-42-0"></span>**7.2.1.4.3 Sending busy Responses**

0x10 (General reject). c*[\(SRS\\_Diag\\_04016\)](#page-16-5)*

14229-2[\[13\]](#page-14-12). c*[\(SRS\\_Diag\\_04006\)](#page-16-3)*

be started on

43 of 223

<span id="page-42-1"></span>**7.2.1.5 Keep track of active non-default sessions**

• kSubfunctionNotSupported,

• kServiceNotSupportedInActiveSession or

• kSubFunctionNotSupportedInActiveSession

and the request is functional addressed. c*[\(SRS\\_Diag\\_04020\)](#page-17-2)*

([p2ServerMax](#page-186-0)/[p2StarServerMax](#page-186-1)). c*[\(SRS\\_Diag\\_04016\)](#page-16-5)*

• Completion of the requested action in case no response message (positive and

• In case of an error during the reception of a multi-frame request message

Start of S3Server means reset the timer and start counting from the beginning. c

<span id="page-43-2"></span>**[SWS\_DM\_00383] Session timeout stop** d The session timeout timer (S3Server) shall be stopped when the reception of an [UDS](#page-12-0) message was indicated

This chapter describes the UDS service processing behavior of the [Diagnostic](#page-12-2)

**[SWS\_DM\_00127] Availability of diagnostic service processors** d The [Diagnos](#page-12-2)[tic Server](#page-12-2) shall provide a service processor on SID level for all services by existence of a [DiagnosticServiceClass](#page-183-0) referenced by a [DiagnosticServiceIn-](#page-184-0)

<span id="page-43-3"></span>**[SWS\_DM\_00104] Supported UDS Services** d The [Diagnostic Server](#page-12-2) shall sup-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**SID Service Support Type** 0x10 DiagnosticSessionControl Internally 0x11 ECUReset Externally 0x14 ClearDiagnosticInformation Internally 0x19 ReadDTCInformation Internally

0x28 CommunicationControl Externally 0x2E WriteDataByIdentifier Externally 0x31 RoutineControl Externally 0x34 RequestDownload Externally 0x35 RequestUpload Externally 0x36 TransferData Externally 0x37 RequestTransferExit Externally 0x3E TesterPresent Internally 0x85 ControlDTCSetting Internally 0x86 ResponseOnEvent Internally

c*[\(SRS\\_Diag\\_04196,](#page-20-1) [SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04198\)](#page-21-6)*

0x22 ReadDataByIdentifier Internally & Externally 0x27 SecurityAccess Internally & Externally

negative) is required / allowed.

<span id="page-43-0"></span>**7.2.1.6 UDS service processing**

[stance](#page-184-0).[serviceClass](#page-185-1). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-43-1"></span>**7.2.1.6.1 Supported UDS Services**

port the following listed UDS services:

*[\(SRS\\_Diag\\_04006\)](#page-16-3)*

<span id="page-43-4"></span>[Server](#page-12-2).

44 of 223

([\[SWS\\_DM\\_00310\]](#page-109-2)/ NotifyMessageFailure)

([\[SWS\\_DM\\_00309\]](#page-108-1)/IndicateMessage). c*[\(SRS\\_Diag\\_04006\)](#page-16-3)*

Note: Support Type [Internally](#page-13-7) means, that the service with the given SID can be completely processed internally within the [Diagnostic Server](#page-12-2) without relying on external functionality - typically in form of an [AA](#page-11-8). Support Type [Externally](#page-13-7) means, that the [Diagnostic Server](#page-12-2) needs to call an external function, to be able to process the service with the given SID. The mixed support Type Internally & Externally means, that for the service with the given SID partially calls to an external function have

This chapter contains rules for service processors, share among multiple services.

Memory related UDS services (such as 0x34 RequestDownload) use the request parameter addressAndLengthFormatIdentifier to identify the number of bytes transmitted on the bus for memory address and size. Regardless of the wire representation of address and length information, within the [Diagnostic Server](#page-12-2) and external service processors all addresses and data length information are mapped to a uint64 datatype.

<span id="page-44-2"></span>**[SWS\_DM\_00129] Supported addressAndLengthFormatIdentifier** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall support for each nibble of the addressAndLengthFormatIdenti-

<span id="page-44-3"></span>**[SWS\_DM\_00130] Not supported addressAndLengthFormatIdentifier** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall send the negative response 0x31 (requestOutOfRange), if an addressAndLengthFormatIdentifier with a value outside the range between 1 and 8

The UDS service DiagnosticSessionControl is used to enable different diagnostic ses-

**[SWS\_DM\_00226] Support of UDS service DiagnosticSessionControl** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall provide the UDS service 0x10 DiagnosticSessionControl ac-

<span id="page-44-4"></span>**[SWS\_DM\_00227] Check for supported sessions** d If the Subfunction addressed by the DiagnosticSessionControl according to [\[SWS\\_DM\\_00226\]](#page-44-5) is not supported by the configuration, i.e., there is no [DiagnosticSession](#page-186-2) configured with [id](#page-186-3) matching the requested Subfunction value, the [Diagnostic Server](#page-12-2) shall return a NRC 0x12

In the context of parallel clients, a DiagnosticSessionControl may lead to negative re-

**[SWS\_DM\_00228] Switch to requested Diagnostic Session** d On positive evaluation of a DiagnosticSessionControl request, the [Diagnostic Server](#page-12-2) shall switch

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-44-6"></span>sponses even for supported Subfunctions with positive permission checks.

to be done, but it partially could be also handled internally.

<span id="page-44-0"></span>**7.2.1.6.2 Common service processing items**

fier a value between 1 and 8. c*[\(SRS\\_Diag\\_04120\)](#page-18-1)*

<span id="page-44-1"></span>**7.2.1.6.3 Service 0x10 – DiagnosticSessionControl**

cording to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04198\)](#page-21-6)*

(SubfunctionNotSupported). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

is received. c*[\(SRS\\_Diag\\_04120\)](#page-18-1)*

<span id="page-44-5"></span>sions in the server.

the internal representation of Diagnostic Sessions to the [DiagnosticSession](#page-186-2) with [id](#page-186-3) matching the requested Subfunction value, and shall set new timing parameters according to the associated parameters [p2ServerMax](#page-186-0) and [p2StarServerMax](#page-186-1). c

<span id="page-45-6"></span>**[SWS\_DM\_00248] Notification about session change** d If the [Diagnostic](#page-12-2) [Server](#page-12-2) did successfully change the session of a conversation, it shall update the field [DiagnosticSession](#page-127-3) of provided service [DiagnosticConversation](#page-127-1) accordingly.

<span id="page-45-2"></span>**[SWS\_DM\_00234] Support of UDS service ECUReset** d The [Diagnostic Server](#page-12-2) shall provide the [UDS](#page-12-0) service 0x11 ECUReset according to ISO 14229-1[\[1\]](#page-13-2). c

**[SWS\_DM\_00235] ECUReset service processing** d The [Diagnostic Server](#page-12-2) shall call the method [RequestRestart](#page-151-1) of the interface [RequestRestart](#page-151-2) to process an ECU-Reset. The [RestartType](#page-151-3) parameter shall be set according to the value of the

In case the parameter [DiagnosticEcuResetClass](#page-172-1).[respondToReset](#page-172-2) is either not present or present and set to [DiagnosticResponseToEcuResetEnum](#page-181-0).[respond-](#page-181-1)

In case the parameter [DiagnosticEcuResetClass](#page-172-1).[respondToReset](#page-172-2) is present and set to [DiagnosticResponseToEcuResetEnum](#page-181-0).[respondAfterReset](#page-181-2) to:

<span id="page-45-1"></span>**[SWS\_DM\_00268] EcuReset positive response processing before reset** d If the external processor did NOT raise an ApplicationError, the [Diagnostic Server](#page-12-2) shall return a positive response before the actual reset, in case the parameter [DiagnosticEcuResetClass](#page-172-1).[respondToReset](#page-172-2) is either not present or present and set to [DiagnosticResponseToEcuResetEnum](#page-181-0).[respondBeforeReset](#page-181-1). c

<span id="page-45-4"></span>**[SWS\_DM\_00360] EcuReset positive response processing after reset** d If the external processor did NOT raise an ApplicationError, the [Diagnostic Server](#page-12-2) shall return a positive response after the actual reset if NotifyReestablishment method (see [\[SWS\\_DM\\_00326\]](#page-102-3)) is called (which could also happen after a restart of DM itself), in case the parameter [DiagnosticEcuResetClass](#page-172-1).[respondToReset](#page-172-2) is present and set to [DiagnosticResponseToEcuResetEnum](#page-181-0).[respondAfterRe-](#page-181-2)

Note: The information that the reset shall be transmitted after the NotifyReestablishment method (see [\[SWS\\_DM\\_00326\]](#page-102-3)) is called can be stored by a flag in non-volatile

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*[\(SRS\\_Diag\\_04198\)](#page-21-6)*

c*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

<span id="page-45-3"></span>*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-45-0"></span>**7.2.1.6.4 Service 0x11 – ECUReset**

[DiagnosticEcuReset](#page-172-0).[category](#page-190-0).

[BeforeReset](#page-181-1) to: kImmediate

kDefered c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

*[\(SRS\\_Diag\\_04019\)](#page-16-4)*

[set](#page-181-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-45-5"></span>memory.

46 of 223

The [ExecutionType](#page-151-4) parameter shall be set:

**[SWS\_DM\_00361] EcuReset application error processing** d If [RequestRestart](#page-151-1) raised an ApplicationError contained in the ApplicationErrorSet [Re](#page-162-6)[questRestart](#page-162-6), the [Diagnostic Server](#page-12-2) shall return a negative response with the

<span id="page-46-7"></span>**[SWS\_DM\_00269] Reaction on Unsupported Subfunction** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall send a negative response 0x12 (SubfunctionNotSupported), if the requested subfunction value is neither in configured range of default subfunction values (requestType, see ISO 14229-1[\[1\]](#page-13-2)) nor in range of the configured [DiagnosticEcuRe-](#page-172-0)

The UDS service ClearDiagnosticInformation is used to clear the ECUs fault memory.

<span id="page-46-3"></span>**[SWS\_DM\_00090] Support of UDS service ClearDiagnosticInformation** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall provide the UDS service 0x14 ClearDiagnosticInformation

**[SWS\_DM\_00091] Evaluation of ClearDiagnosticInformation parameters** d The [Diagnostic Server](#page-12-2) shall determine the [DTC group](#page-12-13) or single [DTC](#page-11-3) to clear from the 'groupOfDTC' parameter the UDS request. c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04117\)](#page-18-2)*

<span id="page-46-2"></span>**[SWS\_DM\_00092] Parameter range check for groupOfDTC request parameter** d The [Diagnostic Server](#page-12-2) shall reply with an NRC 0x31 (RequestOutOfRange) if the requested 'groupOfDTC' has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-78-6) or configured DTC by [DiagnosticTroubleCodeUds](#page-188-0).[udsDtc-](#page-188-1)

<span id="page-46-5"></span>**[SWS\_DM\_00113] Positive response for UDS service 0x14** d If [Diagnostic](#page-12-2) [Server](#page-12-2) has cleared the requested 'groupOfDTC', the [Diagnostic Server](#page-12-2) shall

The DTC clearing behavior is described in detail in section [7.2.2.4.6.](#page-81-1) It consists of resetting the DTC status and deleting snapshot records and extended data records.

<span id="page-46-6"></span>**[SWS\_DM\_00114] Limitation to one simultaneous DTC clear operation** d If a DTC clear operation is already in progress, the [Diagnostic Server](#page-12-2) shall deny an UDS request 0x14 and send a negative response 0x22 (conditionsNotCorrect). c

**[SWS\_DM\_00115] Memory error handling while clearing DTCs** d The [Diagnos](#page-12-2)[tic Server](#page-12-2) shall return a negative response NRC 0x72 (generalProgrammingFailure) if it encounters an error in the non-volatile memory while clearing the DTCs. c

The definition of a failure of the non-volatile memory is hardware and project specific. In general if the clear DTC operation could not delete the snapshot records, extended

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[set](#page-172-0).[customSubFunctionNumber](#page-172-3) in the ECU. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-46-1"></span>according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-46-0"></span>**7.2.1.6.5 Service 0x14 – ClearDiagnosticInformation**

[Value](#page-188-1). c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04117\)](#page-18-2)*

send a positive response. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-46-4"></span>*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

*[\(SRS\\_Diag\\_04180\)](#page-20-2)*

47 of 223

value 0x22. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

data records and if it could not reset the UDS DTC status byte because the underlying storage system reported and error, a non-volatile memory error can be assumed.

<span id="page-47-0"></span>**[SWS\_DM\_00122] UDS response behavior on not allowed clear operations** d If a DTC clear operation is requested and the DTC clear operation shall clear a DTC with a forbidden clear allowance according to [\[SWS\\_DM\\_00481\]](#page-82-8), the [Diagnostic Server](#page-12-2) shall send a negative response 0x22 (conditionsNotCorrect) in the following situations:

• it was requested to clear a single DTC and the DTC could not be cleared accord-

• it was requested to clear a DTC group and all the DTCs of the DTC group could

(This doesn't apply when one or more DTC are allowed to be cleared.)

<span id="page-47-1"></span>**[SWS\_DM\_00159] Allow only to clear [GroupOfAllDTCs](#page-13-8)** d If the configuration [Di](#page-166-0)[agnosticCommonProps](#page-166-0).[clearDtcLimitation](#page-167-1) is set to [clearAllDtcs](#page-166-1), the [Di](#page-12-2)[agnostic Server](#page-12-2) shall only allow to clear all DTCs via the [GroupOfAllDTC](#page-13-8) as defined in [\[SWS\\_DM\\_00065\]](#page-78-2). In case a different value is given in groupOfDTC request parameter, the [Diagnostic Server](#page-12-2) shall return a negative response 0x31

<span id="page-47-2"></span>**[SWS\_DM\_00160] Allow to clear single [DTCs](#page-11-3)** d If the configuration [Diagnostic-](#page-166-0)[CommonProps](#page-166-0).[clearDtcLimitation](#page-167-1) is set to [allSupportedDtcs](#page-166-2), the [Diagnos](#page-12-2)[tic Server](#page-12-2) shall allow to clear single DTCs or DTCGroups. [\[SWS\\_DM\\_00092\]](#page-46-2) de-

<span id="page-47-3"></span>**[SWS\_DM\_00162] Point in time for positive response for ClearDTC** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall send a positive response for a ClearDiagnosticInformation service after all memory is cleared in the server. This is regardless how the [Diagnostic](#page-12-2) [Server](#page-12-2) memory is organized (splitted, volatile, non-volatile). c*[\(SRS\\_Diag\\_04180,](#page-20-2)*

**[SWS\_DM\_00163] Definition of a failed clear operation with event clear allowed and event combination** d If it is requested to clear a single DTC and multiple [Diag](#page-176-0)[nosticEventToTroubleCodeUdsMapping](#page-176-0) referencing this [DiagnosticEvent-](#page-176-0)[ToTroubleCodeUdsMapping](#page-176-0).[troubleCodeUds](#page-176-1) the [Diagnostic Server](#page-12-2) shall send a negative response 0x22 (conditionsNotCorrect) if one event forbids the clear-

<span id="page-47-5"></span>**[SWS\_DM\_00164] Definition of a failed clear operation with event clear allowed and clearing a group of DTCs** d If it is requested to clear a group of DTCs, the [Di](#page-12-2)[agnostic Server](#page-12-2) shall send a negative response 0x22 (conditionsNotCorrect) if all DTCs of that group of DTC forbid the clearance according to [\[SWS\\_DM\\_00163\]](#page-47-4) or

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

ance of the DTC according to [\[SWS\\_DM\\_00481\]](#page-82-8). c*[\(SRS\\_Diag\\_04180\)](#page-20-2)*

ing to [\[SWS\\_DM\\_00481\]](#page-82-8)

(RequestOutOfRange). c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

[\[SWS\\_DM\\_00481\]](#page-82-8). c*[\(SRS\\_Diag\\_04180\)](#page-20-2)*

c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

<span id="page-47-4"></span>*[SRS\\_Diag\\_04196\)](#page-20-1)*

48 of 223

not be cleared according to [\[SWS\\_DM\\_00481\]](#page-82-8)

fines the possible and refused values. c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

<span id="page-48-0"></span>**7.2.1.6.5.1 Clearing user-defined fault memory**

<span id="page-48-1"></span>extension.

<span id="page-48-3"></span>*[\(SRS\\_Diag\\_04197\)](#page-21-8)*

*[\(SRS\\_Diag\\_04197\)](#page-21-8)*

OfRange). c*[\(SRS\\_Diag\\_04197\)](#page-21-8)*

<span id="page-48-4"></span>tion [7.2.2.4.6.](#page-81-1)

49 of 223

According to [\[SWS\\_DM\\_00090\]](#page-46-3) the [Diagnostic Server](#page-12-2) implements an ISO 14229- 1[\[1\]](#page-13-2) compatible UDS service ClearDiagnosticInformation. This implies a limitation that only the primary fault memory can be cleared using this UDS service. To provide means to clear the user-defined fault memories, the [Diagnostic Server](#page-12-2) prospectively implements an agreed proposal by ISO 14229-1 to allow clearance of used defined fault memories. The proposal can be found in the ISO 14229 document: "02\_ISO\_14229-1\_Comments-Summary\_2016-09-13.docx". Until the next final release of ISO 14229-1[\[1\]](#page-13-2) containing this extension, the [Diagnostic Server](#page-12-2) will im-

The clearance of a user-defined fault memory has the same behavior as the clearing of the primary fault memory. All requirements that are provided to clear the primary fault memory also apply to a clear of a user-defined fault memory. So finally it is a pure

**[SWS\_DM\_00193] Support of a user-defined fault memory clear request** d If the [Diagnostic Server](#page-12-2) receives a a UDS service 0x14 ClearDiagnosticInformation with a length of 5 bytes, the [Diagnostic Server](#page-12-2) shall interpret this request as a

**[SWS\_DM\_00194] Definition of the user-defined fault memory number for Clear-DiagnosticInformation** d If the [Diagnostic Server](#page-12-2) receives a UDS request to clear user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-48-1), the DM shall get the number of user-defined fault memory to be cleared from the fifth byte in the request. c

**[SWS\_DM\_00195] Clearing a user-defined memory** d If the [Diagnostic Server](#page-12-2) is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-48-1) and an [DiagnosticMemoryDestinationUserDefined](#page-179-0).[memoryId](#page-179-1) exists with the requested user-defined memory number according to [\[SWS\\_DM\\_00194\]](#page-48-2), the [Diagnostic Server](#page-12-2) shall clear the requested user-defined fault memory. c

For details about the fault memory clearing process please also refer to sec-

**[SWS\_DM\_00208] Validation of the requested user-defined memory number** d If the [Diagnostic Server](#page-12-2) is requested to clear the user-defined fault memory according to [\[SWS\\_DM\\_00193\]](#page-48-1) and no [DiagnosticMemoryDestinationUserDe](#page-179-0)[fined](#page-179-0).[memoryId](#page-179-1) exists with the requested user-defined memory number according to [\[SWS\\_DM\\_00194\]](#page-48-2), the [Diagnostic Server](#page-12-2) shall return a NRC 0x31 (RequestOut-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

plement this proposed extension in the way described in this chapter.

<span id="page-48-2"></span>request to clear user-defined fault memory. c*[\(SRS\\_Diag\\_04197\)](#page-21-8)*

<span id="page-49-0"></span>**7.2.1.6.6 Service 0x19 – ReadDTCInformation**

*[SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

iso11992\_4 0x03 iso14229\_1 0x01 saeJ2012\_da 0x00

ping is used:

Some [UDS](#page-12-0) responses for the Service "0x19 – ReadDTCInformation" use the parameter "DTCFormatIdentifier" as part of the response PDU. The [Diagnostic Server](#page-12-2) obtains the value used from the global configuration item [DiagnosticCommon-](#page-166-0)[Props](#page-166-0).[typeOfDtcSupported](#page-168-2). To provide the correct UDS values, the following map-

<span id="page-49-4"></span>**[SWS\_DM\_00062] Mapping between ISO 14229-1[\[1\]](#page-13-2) and Autosar Diagnostic Extract Template [\[2\]](#page-13-3) of the DTCFormatIdentifier** d If a positive response for service 0x19 with the ISO 14229-1[\[1\]](#page-13-2) parameter "DTCFormatIdentifier" is sent, the [Di](#page-12-2)[agnostic Server](#page-12-2) shall derive the value from [DiagnosticCommonProps](#page-166-0).[type-](#page-168-2)[OfDtcSupported](#page-168-2) applying the following mapping rule: c*[\(SRS\\_Diag\\_04180,](#page-20-2)*

<span id="page-49-5"></span>**[SWS\_DM\_00244] Support of UDS service ReadDTCInformation, Subfunction 0x01** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x01 (reportNumberOfDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCIn](#page-180-0)[formation](#page-180-0) of [category](#page-190-0) 'REPORT\_NUMBER\_OF\_DTC\_BY\_STATUS\_MASK'. c

<span id="page-49-3"></span>**[SWS\_DM\_00061] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCByStatusMask** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCByStatusMask, the [Di](#page-12-2)[agnostic Server](#page-12-2) shall set the response PDU "DTCFormatIdentifier" according to

<span id="page-49-6"></span>**[SWS\_DM\_00245] Support of UDS service ReadDTCInformation, Subfunction 0x02** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x02 (reportDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-180-0) of [cate](#page-190-0)[gory](#page-190-0) 'REPORT\_DTC\_BY\_STATUS\_MASK'. c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04157,](#page-18-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

the mapping of [\[SWS\\_DM\\_00062\]](#page-49-4). c*[\(SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

[typeOfDtcSupported](#page-168-2) "DTCFormatIdentifier"

<span id="page-49-1"></span>**7.2.1.6.6.1 SF 0x01 – reportNumberOfDTCByStatusMask**

*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

<span id="page-49-2"></span>**7.2.1.6.6.2 SF 0x02 – reportDTCByStatusMask**

*[SRS\\_Diag\\_04067\)](#page-17-3)*

<span id="page-50-0"></span>**7.2.1.6.6.3 SF 0x04 – reportDTCSnapshotRecordByDTCNumber**

<span id="page-50-1"></span>**7.2.1.6.6.4 SF 0x06 – reportDTCExtDataRecordByDTCNumber**

<span id="page-50-2"></span>**7.2.1.6.6.5 SF 0x07 – reportNumberOfDTCBySeverityMaskRecord**

[\[SWS\\_DM\\_00062\]](#page-49-4). c*[\(SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

*[SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

*[SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

<span id="page-50-3"></span>*[SRS\\_Diag\\_04157\)](#page-18-3)*

51 of 223

<span id="page-50-4"></span>**[SWS\_DM\_00246] Support of UDS service ReadDTCInformation, Subfunction 0x04** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x04 (reportDTCSnapshotRecordByDTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-180-0) of [category](#page-190-0) 'RE-PORT\_DTC\_SNAPSHOT\_RECORD\_BY\_DTC\_NUMBER'. c*[\(SRS\\_Diag\\_04180,](#page-20-2)*

<span id="page-50-5"></span>**[SWS\_DM\_00370] Support of UDS service ReadDTCInformation, Subfunction 0x06** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x06 (reportDTCExtDataRecordByDTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-180-0) of [category](#page-190-0) 'RE-PORT\_DTC\_EXT\_DATA\_RECORD\_BY\_DTC\_NUMBER'. c*[\(SRS\\_Diag\\_04180,](#page-20-2)*

<span id="page-50-6"></span>**[SWS\_DM\_00247] Support of UDS service ReadDTCInformation, Subfunction 0x07** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x07 (reportNumberOfDTCBySeverityMaskRecord) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-180-0) of [category](#page-190-0) 'RE-PORT\_NUMBER\_OF\_DTC\_BY\_SEVERITY\_MASK\_RECORD'. c*[\(SRS\\_Diag\\_04180,](#page-20-2)*

**[SWS\_DM\_00063] Providing rule for DTCFormatIdentifier in positive response ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord** d While sending the positive response for ReadDTCInformation.reportNumberOfDTCBySeverityMaskRecord, the [Diagnostic Server](#page-12-2) shall set the response PDU "DTCFormatIdentifier" according to the mapping of

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-51-0"></span>**7.2.1.6.6.6 SF 0x14 – reportDTCFaultDetectionCounter**

c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

*[SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

**ber**

52 of 223

<span id="page-51-1"></span>**7.2.1.6.6.7 SF 0x17 – reportUserDefMemoryDTCByStatusMask**

<span id="page-51-4"></span>**[SWS\_DM\_00371] Support of UDS service ReadDTCInformation, Subfunction 0x14** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x14 (report-DTCFaultDetectionCounter) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticRead-](#page-180-0)[DTCInformation](#page-180-0) of [category](#page-190-0) 'REPORT\_DTC\_FAULT\_DETECTION\_COUNTER'.

<span id="page-51-5"></span>**[SWS\_DM\_00372] Support of UDS service ReadDTCInformation, Subfunction 0x17** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x17 (reportUserDefMemoryDTCByStatusMask) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-180-0) of [category](#page-190-0) 'RE-PORT\_USER\_DEF\_MEMORY\_DTC\_BY\_STATUS\_MASK'. c*[\(SRS\\_Diag\\_04180,](#page-20-2)*

<span id="page-51-2"></span>**7.2.1.6.6.8 SF 0x18 – reportUserDefMemoryDTCSnapshotRecordByDTCNum-**

<span id="page-51-6"></span>**[SWS\_DM\_00373] Support of UDS service ReadDTCInformation, Subfunction 0x18** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x18 (reportUserDefMemoryDTCSnapshotRecordByDTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-180-0) of [category](#page-190-0) 'RE-PORT\_USER\_DEF\_MEMORY\_DTC\_SNAPSHOT\_RECORD\_BY\_DTC\_NUMBER'. c

<span id="page-51-3"></span>**7.2.1.6.6.9 SF 0x19 – reportUserDefMemoryDTCExtDataRecordByDTCNumber**

<span id="page-51-7"></span>**[SWS\_DM\_00374] Support of UDS service ReadDTCInformation, Subfunction 0x19** d The [Diagnostic Server](#page-12-2) shall support Subfunction 0x19 (reportUserDefMemoryDTCExtDataRecordByDTCNumber) of the UDS service 0x19 ReadDTCInformation according to ISO 14229-1[\[1\]](#page-13-2), provided the configuration contains a [DiagnosticReadDTCInformation](#page-180-0) of [category](#page-190-0) 'RE-PORT\_USER\_DEF\_MEMORY\_DTC\_EXT\_DATA\_RECORD\_BY\_DTC\_NUMBER'. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-52-0"></span>**7.2.1.6.7 Service 0x22 – ReadDataByIdentifier**

<span id="page-52-2"></span>tion provided to the [Diagnostic Server](#page-12-2) via [DEXT](#page-11-5) parameters.

tifier according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

[agnosticReadDataByIdentifier](#page-180-2). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-52-7"></span>permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

[DidToRead](#page-180-1). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

[\[SWS\\_DM\\_00508\]](#page-91-1). c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

53 of 223

The processing of a UDS Service ReadDataByIdentifier (0x22) is described in ISO 14229-1[\[1\]](#page-13-2), see in particular the evaluation sequence in Figure 15. On processing, the [Diagnostic Server](#page-12-2) needs to perform various checks. The following requirements determine the relation between the input data to be checked and the configura-

**[SWS\_DM\_00170] Realisation of UDS service ReadDataByIdentifier (0x22)** d The [Diagnostic Server](#page-12-2) shall implement the diagnostic service 0x22 ReadDataByIden-

<span id="page-52-5"></span>**[SWS\_DM\_00412] Check requested number of DataIdentifiers** d On reception of the UDS Service ReadDataByIdentifier (0x22), the [Diagnostic Server](#page-12-2) shall check the number of the requested DataIdentifiers against the configuration parameter [max-](#page-180-1)

<span id="page-52-4"></span>**[SWS\_DM\_00409] Check supported DataIdentifier** d On reception of the UDS Service ReadDataByIdentifier (0x22), a requested DataIdentifier shall be considered as supported if and only if there exists a [DiagnosticDataIdentifier](#page-170-1) with [id](#page-164-0) matching the DataIdentifier and this [DiagnosticDataIdentifier](#page-170-1) is referenced by a [Di-](#page-180-2)

<span id="page-52-6"></span>**[SWS\_DM\_00413] Check supported DataIdentifier in active session** d On reception of the UDS Service ReadDataByIdentifier (0x22), a requested DataIdentifier shall be considered as supported in active session if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00409\]](#page-52-4) and the active session passes the execution

**[SWS\_DM\_00414] Check supported DataIdentifier on active security level** d On reception of the UDS Service ReadDataByIdentifier (0x22), a requested DataIdentifier shall be considered as supported on active security level if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00409\]](#page-52-4) and the active security level passes the

<span id="page-52-1"></span>**[SWS\_DM\_00408] Retrieving data for requested DataIdentifier** d On reception of the UDS Service ReadDataByIdentifier (0x22), the [Diagnostic Server](#page-12-2) shall retrieve the data for a DataIdentifier according to its configuration as described in [\[SWS\\_DM\\_00401\]](#page-89-1), [\[SWS\\_DM\\_00503\]](#page-89-2), [\[SWS\\_DM\\_00504\]](#page-89-3), [\[SWS\\_DM\\_00404\]](#page-90-1),

<span id="page-52-3"></span>**[SWS\_DM\_00177] Reaction on ApplicationError** d If the external processor raised an ApplicationError contained in the ApplicationErrorSet [UD-](#page-162-5)[SNegativeResponseCode](#page-162-5), the [Diagnostic Server](#page-12-2) shall return a negative response with the value of the errorCode of the raised ApplicationError. c

Note: If multiple DataIdentifer are requested within one ReadDataByIdentifier request, [\[SWS\\_DM\\_00177\]](#page-52-3) might result in a deviation from ISO 14229-1[\[1\]](#page-13-2) in case the [AA](#page-11-8) raises

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

execution permission check as per [\[SWS\\_DM\\_00103\]](#page-39-1). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

an ApplicationError [kRequestOutOfRange](#page-161-2) (resulting in NRC 0x31). According to ISO 14229-1[\[1\]](#page-13-2), chapter 10.2, a tester expects to receive NRC 0x31 only in case **none** of the requested DataIdentifier are supported. Handling of Application-Errors as described in [\[SWS\\_DM\\_00177\]](#page-52-3) might lead to NRC 0x31 on processing one of the requested DataIdentfier without checking the other requested DataIdentifier.

<span id="page-53-1"></span>**[SWS\_DM\_00236] Realization of UDS service 0x27 SecurityAccess** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall implement the diagnostic service 0x27 SecurityAccess accord-

<span id="page-53-3"></span>**[SWS\_DM\_00249] Checking Supported Subfunction for RequestSeed** d On reception of a request for UDS Service SecurityAccess (0x27), the [Diagnostic Server](#page-12-2) shall call [GetSeed](#page-148-1) if the requested subfunction value (access type) matches to the value of the instance of [DiagnosticSecurityAccess](#page-182-0) with [requestSeedId](#page-182-1). The [securityAccessDataRecord](#page-148-2) parameter of the method [GetSeed](#page-148-1) shall be filled with the securityAccessDataRecord provided by the tester. If no data is provided by the tester, the [securityAccessDataRecord](#page-148-2) parameter shall be empty. c

Note: The static seed mechanism, as specified in ISO 14229-1[\[1\]](#page-13-2) - annex I.2 table I.1, needs to be done by the application with the implementation of [GetSeed](#page-148-1) / [Com-](#page-149-0)

**[SWS\_DM\_00507] Length check on UDS Service 0x27 request with Subfunction for RequestSeed** d On reception of a request for UDS Service SecurityAccess (0x27) with subfunction value matching the [requestSeedId](#page-182-1) of a configured [Diagnos](#page-182-0)[ticSecurityAccess](#page-182-0), the [Diagnostic Server](#page-12-2) shall perform the message length check against the optionally configured [accessDataRecordSize](#page-182-2) of the related [Di](#page-182-3)[agnosticSecurityLevel](#page-182-3). A non-present parameter [accessDataRecordSize](#page-182-2) results in a check against 0 additional request bytes. If the length check fails, the [Diag](#page-12-2)[nostic Server](#page-12-2) shall send NRC 0x13 (IncorrectMessageLengthOrInvalidFormat). c

<span id="page-53-4"></span>**[SWS\_DM\_00362] Checking Supported Subfunction for CompareKey** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall call [CompareKey](#page-149-0) when the requested subfunction value (access type) - 1 (to get the corresponding requestSeed) is similar to the value of instance

<span id="page-53-2"></span>**[SWS\_DM\_00363] Unsupported Subfunction** d If the requested subfunction value is not configured (no instances of [DiagnosticSecurityAccess](#page-182-0) with [request-](#page-182-1)[SeedId](#page-182-1), as well as the corresponding CompareKey values), a negative response 0x12 (SubfunctionNotSupported) shall be returned. (SubFunction not supported). c

<span id="page-53-6"></span>**[SWS\_DM\_00250] Notification about security-level change** d If [Diagnostic](#page-12-2) [Server](#page-12-2) did successfully change the security-level of a conversation, it shall update the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

of [DiagnosticSecurityAccess](#page-182-0) with [requestSeedId](#page-182-1). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-53-0"></span>**7.2.1.6.8 Service 0x27 – SecurityAccess**

*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

54 of 223

<span id="page-53-5"></span>[pareKey](#page-149-0).

ing to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196,](#page-20-1) [SRS\\_Diag\\_04005\)](#page-16-2)*

[DiagnosticSecurityLevel](#page-128-1) field of provided service [DiagnosticConversation](#page-127-1) accordingly. Whether a security level is applicable by the [DiagnosticSecurityAc-](#page-182-0)

<span id="page-54-0"></span>**[SWS\_DM\_00270] Counting of attempts to change security level** d The [Diagnos](#page-12-2)[tic Server](#page-12-2) module shall count the number of failed attempts to change a requested security level. The Counter shall be reset if the security level change has passed suc-

**[SWS\_DM\_00271] Evaluate the number of failed security level change attempts** d The [Diagnostic Server](#page-12-2) shall compare the number of failed [DiagnosticSecu](#page-182-3)[rityLevel](#page-182-3) changes with threshold value [numFailedSecurityAccess](#page-183-1) after each

If the number of failed attempts is below the threshold value [numFailedSecurity-](#page-183-1)[Access](#page-183-1) the [Diagnostic Server](#page-12-2) module shall send a negative response with [NRC](#page-12-14)

If the number of failed attempts reaches the threshold value [numFailedSecurity-](#page-183-1)[Access](#page-183-1) the [Diagnostic Server](#page-12-2) module shall start a delay timer configured with value [securityDelayTime](#page-183-2) (see [\[SWS\\_DM\\_00272\]](#page-54-2)) and send a negative response

In both cases a [DiagnosticSecurityLevel](#page-182-3) change must not be done if the attempt

The delay timer represents the required minimum time between security access attempts, after one time negative response with [NRC](#page-12-14) 0x36 (exceededNumberOfAttempts)

**[SWS\_DM\_00272] Expiration of the delay timer** d As long as the delay timer (see [\[SWS\\_DM\\_00271\]](#page-54-1)) configured with threshold value [securityDelayTime](#page-183-2) has not expired, all requests for [DiagnosticSecurityLevel](#page-182-3) change with subfunction value (access type) requestSeed shall be responded with [NRC](#page-12-14) 0x37 (requiredTimeDelayNo-

**[SWS\_DM\_00478] Persistent Storage of failed attempts to change security level** d The [Diagnostic Server](#page-12-2) module shall store the number of failed attempts persistently for every security access type separately. (see [\[SWS\\_DM\\_00270\]](#page-54-0)) c

<span id="page-54-4"></span>**[SWS\_DM\_00479] Blocking Timer for security access on Restart or Power down - power up cycle** d The [Diagnostic Server](#page-12-2) module shall restart the security delay timer with the higher value of [DiagnosticCommonProps](#page-166-0).[securityDelayTimeOn-](#page-168-3)[Boot](#page-168-3) / [DiagnosticSecurityLevel](#page-182-3).[securityDelayTime](#page-183-2) of the according DcmDspSecurityRow if at least one of the stored numbers of failed attempts are greater or equal than the threshold value [DiagnosticSecurityLevel](#page-182-3).[numFailedSecu](#page-183-1)[rityAccess](#page-183-1). The behavior is equal to the behavior on runtime [\[SWS\\_DM\\_00272\]](#page-54-2)) In case failed attempts are lower than the threshold value, the handling is equal to the behavior on runtime. (see [\[SWS\\_DM\\_00270\]](#page-54-0) and [\[SWS\\_DM\\_00271\]](#page-54-1)) c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[cess](#page-182-0) is defined by [securityLevel](#page-182-4). c*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

<span id="page-54-1"></span>cessfully. c*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

with [NRC](#page-12-14) 0x36 (exceededNumberOfAttempts).

failed before. c*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

failed attempt.

<span id="page-54-2"></span>was sent out.

tExpired).

<span id="page-54-3"></span>c*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

<span id="page-54-5"></span>*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

55 of 223

0x35 (InvalidKey).

**[SWS\_DM\_00480] Security Access Blocking Timer** d If [DiagnosticSecurityAc](#page-182-5)[cessClass](#page-182-5).[sharedTimer](#page-182-6) exists and is set to true, a shared delay timer instance and shared value [DiagnosticSecurityLevel](#page-182-3).[securityDelayTime](#page-183-2) shall be used for all security levels. As long as the blocking timer is running and not expired, all requests for every DiagnosticSecurityLevel change with subfunction value (access type) requestSeed shall be responded with [NRC](#page-12-14) 0x37 (requiredTimeDelayNotExpired). (see [\[SWS\\_DM\\_00272\]](#page-54-2)) If [DiagnosticSecurityAccessClass](#page-182-5).[sharedTimer](#page-182-6) not exists or is set to false, an independent timer instance and timer value shall be used for

<span id="page-55-6"></span>**[SWS\_DM\_CONSTR\_00208] Delay time value for sharedTimer** d If [Diagnostic-](#page-182-5)[SecurityAccessClass](#page-182-5).[sharedTimer](#page-182-6) exists and is set to true, the value [Diag](#page-182-3)[nosticSecurityLevel](#page-182-3).[securityDelayTime](#page-183-2) shall be identical for all configured

<span id="page-55-2"></span>**[SWS\_DM\_00140] Realisation of UDS service 0x28 CommunicationControl** d The [Diagnostic Server](#page-12-2) shall implement the diagnostic service 0x28 Communication-

<span id="page-55-5"></span>**[SWS\_DM\_00252] Reaction on Unsupported Subfunction** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall check, whether the Subfunction addressed by the CommunicationControl is supported by an existing [DiagnosticComControl](#page-166-3).[category](#page-190-0) in the configuration and allow further processing. If the Subfunction addressed by the Communication-Control is not supported by an existing [DiagnosticComControl](#page-166-3).[category](#page-190-0) in the configuration a negative response 0x12 (SubfunctionNotSupported) shall be returned.

<span id="page-55-1"></span>**[SWS\_DM\_00197] Communication control service processing** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall call the method [CommCtrlRequest](#page-150-1) of the interface [Communication-](#page-150-2)

<span id="page-55-3"></span>**[SWS\_DM\_00198] Negative Response processing** d If the external processor raised an ApplicationError contained in the ApplicationErrorSet [UD-](#page-162-5)[SNegativeResponseCode](#page-162-5), the [Diagnostic Server](#page-12-2) shall return a negative response with the value of the errorCode of the raised ApplicationError. c

**[SWS\_DM\_00199] Positive Response processing** d If the external processor did raise no ApplicationError, the [Diagnostic Server](#page-12-2) shall return a positive re-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[Control](#page-150-2) to process a communication control service. c*[\(SRS\\_Diag\\_04169\)](#page-19-5)*

each security level. c*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

security levels. c*[\(SRS\\_Diag\\_04208\)](#page-21-7)*

c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-55-4"></span>*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

56 of 223

sponse. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-55-0"></span>**7.2.1.6.9 Service 0x28 – CommunicationControl**

Control according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-56-0"></span>**7.2.1.6.10 Service 0x2E – WriteDataByIdentifier**

tifier according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-56-8"></span>[agnosticWriteDataByIdentifier](#page-189-0). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

57 of 223

<span id="page-56-1"></span>**7.2.1.6.11 Service 0x31 – RoutineControl**

<span id="page-56-6"></span>questRoutineResults. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-56-3"></span>tion provided to the [Diagnostic Server](#page-12-2) via [DEXT](#page-11-5) parameters.

The processing of a UDS Service WriteDataByIdentifier (0x2E) is described in ISO 14229-1[\[1\]](#page-13-2), see in particular the evaluation sequence in Figure 21. On processing, the [Diagnostic Server](#page-12-2) needs to perform various checks. The following requirements determine the relation between the input data to be checked and the configura-

**[SWS\_DM\_00186] Realisation of UDS service WriteDataByIdentifier (0x2E)** d The [Diagnostic Server](#page-12-2) shall implement the diagnostic service 0x2E WriteDataByIden-

<span id="page-56-7"></span>**[SWS\_DM\_00415] Check supported DataIdentifier** d On reception of the UDS Service WriteDataByIdentifier (0x2E), a requested DataIdentifier shall be considered as supported if and only if there exists a [DiagnosticDataIdentifier](#page-170-1) with [id](#page-164-0) matching the DataIdentifier and this [DiagnosticDataIdentifier](#page-170-1) is referenced by a [Di-](#page-189-0)

**[SWS\_DM\_00416] Check supported DataIdentifier in active session** d On reception of the UDS Service WriteDataByIdentifier (0x2E), a requested DataIdentifier shall be considered as supported in active session if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00415\]](#page-56-7) and the active session passes the execution

<span id="page-56-9"></span>**[SWS\_DM\_00417] Check supported DataIdentifier on active security level** d On reception of the UDS Service WriteDataByIdentifier (0x2E), a requested DataIdentifier shall be considered as supported on active security level if and only if the DataIdentifier is supported according to [\[SWS\\_DM\\_00415\]](#page-56-7) and the active security level passes the

<span id="page-56-2"></span>**[SWS\_DM\_00418] Writing data for requested DataIdentifier** d On reception of the UDS Service WriteDataByIdentifier (0x2E), the [Diagnostic Server](#page-12-2) shall write the data for a DataIdentifier according to its configuration as described in [\[SWS\\_DM\\_00505\]](#page-90-3), [\[SWS\\_DM\\_00506\]](#page-90-4), [\[SWS\\_DM\\_00407\]](#page-90-2), [\[SWS\\_DM\\_00509\]](#page-91-2). c

<span id="page-56-5"></span>**[SWS\_DM\_00419] Reaction on ApplicationError** d If the external processor raised an ApplicationError contained in the ApplicationErrorSet [UD-](#page-162-5)[SNegativeResponseCode](#page-162-5), the [Diagnostic Server](#page-12-2) shall return a negative response with the value of the errorCode of the raised ApplicationError. c

<span id="page-56-4"></span>**[SWS\_DM\_00201] Realization of UDS service RoutineControl (0x31)** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall implement the diagnostic service RoutineControl (0x31) according to ISO 14229-1[\[1\]](#page-13-2) for subFunctions startRoutine, stopRoutine and re-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

execution permission check as per [\[SWS\\_DM\\_00103\]](#page-39-1). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

**[SWS\_DM\_00202] Check for Supported RoutineIdentifier and Reaction** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall check, whether the RoutineIdentifier addressed by the UDS Service RoutineControl (0x31) is supported by an existing [DiagnosticRoutine](#page-181-3) with a matching [id](#page-181-4) in the configuration. If the RoutineIdentifier addressed by the UDS Service RoutineControl (0x31) is not supported a negative response with NRC 0x31

<span id="page-57-8"></span>**[SWS\_DM\_00448] Check supported RoutineIdentifier in active session** d On reception of the UDS Service RoutineControl (0x31), a requested RoutineIdentifier shall be considered as supported in active session if and only if the RoutineIdentifier is supported according to [\[SWS\\_DM\\_00202\]](#page-56-6) and the active session passes the execution permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2) and [\[SWS\\_DM\\_00102\]](#page-39-3). c

**[SWS\_DM\_00437] Check supported RoutineIdentifier on active security level** d On reception of the UDS Service RoutineControl (0x31), a requested DataIdentifier shall be considered as supported on active security level if and only if the RoutineIdentifier is supported according to [\[SWS\\_DM\\_00202\]](#page-56-6) and the active security level passes

<span id="page-57-5"></span>**[SWS\_DM\_00203] Check for Supported Subfunction and Reaction** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall check, whether the Subfunction addressed by the UDS Service RoutineControl (0x31) is supported by checking the existence of the corresponding attributes [start](#page-181-5) or [stop](#page-181-6) or [requestResult](#page-181-7) in the related [DiagnosticRoutine](#page-181-3) configuration. If the Subfunction addressed by the UDS Service RoutineControl (0x31) is not supported by the configuration a negative response NRC 0x12 (SubfunctionNot-

<span id="page-57-2"></span>**[SWS\_DM\_00210] UDS Service RoutineControl (0x31) startRoutine processing** d The [Diagnostic Server](#page-12-2) shall call the method [Start](#page-145-1) of the interface [Routine-](#page-145-2)

**[SWS\_DM\_00211] UDS Service RoutineControl (0x31) requestRoutineResults processing** d The [Diagnostic Server](#page-12-2) shall call the method [RequestResults](#page-146-0) of the interface [RoutineService](#page-145-2) to process the subfunction requestRoutineRe-

<span id="page-57-4"></span>**[SWS\_DM\_00212] UDS Service RoutineControl (0x31) stopRoutine processing** d The [Diagnostic Server](#page-12-2) shall call the method [Stop](#page-146-1) of the interface [RoutineSer-](#page-145-2)

<span id="page-57-1"></span>**[SWS\_DM\_00128] Realization of UDS service RequestDownload (0x34)** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall implement the UDS service RequestDownload (0x34) ac-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-57-3"></span>[Service](#page-145-2) to process the subfunction startRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

[vice](#page-145-2) to process the subfunction stopRoutine. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-57-7"></span>cording to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196,](#page-20-1) [SRS\\_Diag\\_04033\)](#page-17-5)*

the execution permission check as per [\[SWS\\_DM\\_00103\]](#page-39-1). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

(requestOutOfRange) shall be returned. c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

Supported) shall be returned. c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-57-0"></span>**7.2.1.6.12 Service 0x34 – RequestDownload**

sults. c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

58 of 223

<span id="page-57-6"></span>*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

**[SWS\_DM\_00446] Check Support of UDS service RequestDownload (0x34) in active session** d On reception of the UDS service RequestDownload (0x34), the service shall be considered as supported in active session if and only if the active session passes the execution permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2). c

**[SWS\_DM\_00447] Check Support of UDS service RequestDownload (0x34) on active security level** d On reception of the UDS service RequestDownload (0x34), the service shall be considered as supported on active security level if and only if the active security level passes the execution permission check as per [\[SWS\\_DM\\_00103\]](#page-39-1).

<span id="page-58-3"></span>**[SWS\_DM\_00131] UDS service RequestDownload (0x34) processing** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall call the method [HandleMessage](#page-139-0) of the interface [GenericUD-](#page-139-1)[SService](#page-139-1) to process a UDS service RequestDownload (0x34). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-58-4"></span>**[SWS\_DM\_00134] Realization of UDS service RequestUpload (0x35)** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall implement the UDS service RequestUpload (0x35) according

<span id="page-58-6"></span>**[SWS\_DM\_00438] Check Support of UDS service RequestUpload (0x35) in active session** d On reception of the UDS service RequestUpload (0x35), the service shall be considered as supported in active session if and only if the active session passes

**[SWS\_DM\_00439] Check Support of UDS service RequestUpload (0x35) on active security level** d On reception of the UDS service RequestUpload (0x35), the service shall be considered as supported on active security level if and only if the active security level passes the execution permission check as per [\[SWS\\_DM\\_00103\]](#page-39-1). c

**[SWS\_DM\_00136] UDS service RequestUpload (0x35) processing** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall call the method [HandleMessage](#page-139-0) of the interface [GenericUD-](#page-139-1)[SService](#page-139-1) to process a UDS service RequestUpload (0x35). c*[\(SRS\\_Diag\\_04033\)](#page-17-5)*

<span id="page-58-5"></span>**[SWS\_DM\_00137] Realization of UDS service TransferData (0x36)** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall implement the UDS service TransferData (0x36) according to

<span id="page-58-8"></span>**[SWS\_DM\_00440] Check Support of UDS service TransferData (0x36) in active session** d On reception of the UDS service TransferData (0x36), the service shall be considered as supported in active session if and only if the active session passes the

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-58-9"></span>execution permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-58-7"></span>the execution permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-58-10"></span>*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-58-2"></span>*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

59 of 223

<span id="page-58-0"></span>**7.2.1.6.13 Service 0x35 – RequestUpload**

to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-58-1"></span>**7.2.1.6.14 Service 0x36 – TransferData**

ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

**[SWS\_DM\_00441] Check Support of UDS service TransferData (0x36) on active security level** d On reception of the UDS service TransferData (0x36), the service shall be considered as supported on active security level if and only if the active security level passes the execution permission check as per [\[SWS\\_DM\\_00103\]](#page-39-1). c

**[SWS\_DM\_00138] UDS service TransferData (0x36) processing** d The [Diagnos](#page-12-2)[tic Server](#page-12-2) shall call the method [HandleMessage](#page-139-0) of the interface [GenericUD-](#page-139-1)

ISO 14229-1[\[1\]](#page-13-2) provides a UDS service TransferData (0x36) specific NRC evaluation sequence. This sequence has checks that in rotating order needs to be done by the [Diagnostic Server](#page-12-2) and by the service processor itself. Therefore before actually running the service processor, the service processor needs means to do a certain verification step. As the [GenericUDSService](#page-139-1) has only one single method this is not possible for the [GenericUDSService](#page-139-1). As a result of this, the entire service specific NRC handling is inside the [GenericUDSService](#page-139-1) for UDS service TransferData

**[SWS\_DM\_00139] UDS service TransferData (0x36) validation** d The [Diagnostic](#page-12-2) [Server](#page-12-2) shall realize all service specific [NRC](#page-12-14) validation with the [GenericUDSService](#page-139-1)

<span id="page-59-5"></span>**[SWS\_DM\_00141] Realization of UDS service RequestTransferExit (0x37)** d The [Diagnostic Server](#page-12-2) shall implement the UDS service RequestTransferExit (0x37)

**[SWS\_DM\_00442] Check Support of UDS service RequestTransferExit (0x37) in active session** d On reception of the UDS service RequestTransferExit (0x37), the service shall be considered as supported in active session if and only if the active session passes the execution permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2). c

**[SWS\_DM\_00443] Check Support of UDS service RequestTransferExit (0x37) on active security level** d On reception of the UDS service RequestTransferExit (0x37), the service shall be considered as supported on active security level if and only if the active security level passes the execution permission check as per [\[SWS\\_DM\\_00103\]](#page-39-1).

<span id="page-59-3"></span>**[SWS\_DM\_00142] UDS service RequestTransferExit (0x37) processing** d The [Diagnostic Server](#page-12-2) shall call the method [HandleMessage](#page-139-0) of the interface [GenericUDSService](#page-139-1) to process a UDS service RequestTransferExit (0x37). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

of the service processors. c*[\(SRS\\_Diag\\_04033\)](#page-17-5)*

<span id="page-59-0"></span>**7.2.1.6.15 Service 0x37 – RequestTransferExit**

<span id="page-59-6"></span>according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

[SService](#page-139-1) to process a UDS service TransferData (0x36). c*[\(SRS\\_Diag\\_04033\)](#page-17-5)*

<span id="page-59-1"></span>*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-59-2"></span>(0x36).

<span id="page-59-7"></span>*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

<span id="page-59-4"></span>*[\(SRS\\_Diag\\_04033\)](#page-17-5)*

**[SWS\_DM\_00143] UDS service RequestTransferExit (0x37) validation** d The [Di](#page-12-2)[agnostic Server](#page-12-2) shall realize all service specific [NRC](#page-12-14) validation with the [Gener-](#page-139-1)

<span id="page-60-5"></span>**[SWS\_DM\_00126] Realisation of UDS service 0x3E TesterPresent** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall internally implement the diagnostic service 0x3E TesterPresent

The UDS service ControlDTCSetting is used by a client to stop or resume the updating

**[SWS\_DM\_00229] Support of UDS service ControlDTCSetting (0x85)** d The [Diag](#page-12-2)[nostic Server](#page-12-2) shall provide the UDS service ControlDTCSetting (0x85) according

<span id="page-60-7"></span>**[SWS\_DM\_00444] Check Support of UDS service ControlDTCSetting (0x85) in active session** d On reception of the UDS service ControlDTCSetting (0x85), a requested subfunction shall be considered as supported in active session if and only if the active session passes the execution permission check as per [\[SWS\\_DM\\_00101\]](#page-39-2).

<span id="page-60-8"></span>**[SWS\_DM\_00445] Check Support of UDS service ControlDTCSetting (0x85) on active security level** d On reception of the UDS service ControlDTCSetting (0x85), a requested subfunction shall be considered as supported on active security level if and only if the active security level passes the execution permission check as per

<span id="page-60-6"></span>**[SWS\_DM\_00230] Check for supported subfunctions** d If the Subfunction addressed by the UDS service ControlDTCSetting (0x85) according to [\[SWS\\_DM\\_00229\]](#page-60-3) is not supported by the configuration, i.e., there is no [DiagnosticControlDTC-](#page-169-0)[Setting](#page-169-0) configured with [dtcSettingParameter](#page-169-1) matching the requested Subfunction value, the [Diagnostic Server](#page-12-2) shall return a NRC 0x12 (SubfunctionNotSup-

<span id="page-60-2"></span>**[SWS\_DM\_00231] Invalid value for optional request parameter** d If the [Diagnos](#page-12-2)[tic Server](#page-12-2) receives a UDS service ControlDTCSetting (0x85) request with DTCSettingControlOptionRecord != 0xFFFFFF, the [Diagnostic Server](#page-12-2) shall send a NRC

<span id="page-60-4"></span>**[SWS\_DM\_00232] Support of Subfunction 0x01 (ON)** d If the [Diagnostic Server](#page-12-2) receives a valid UDS service ControlDTCSetting (0x85) with Subfunction 0x01 (ON) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the [Diag-](#page-12-2)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

0x31 (RequestOutOfRange). c*[\(SRS\\_Diag\\_04203,](#page-21-4) [SRS\\_Diag\\_04115\)](#page-17-6)*

[icUDSService](#page-139-1) of the service processors. c*[\(SRS\\_Diag\\_04033\)](#page-17-5)*

<span id="page-60-0"></span>**7.2.1.6.16 Service 0x3E – TesterPresent**

according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04196\)](#page-20-1)*

<span id="page-60-1"></span>**7.2.1.6.17 Service 0x85 – ControlDTCSetting**

to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04159\)](#page-18-4)*

<span id="page-60-3"></span>of DTC status bits in the server.

[\[SWS\\_DM\\_00103\]](#page-39-1). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

ported). c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

[nostic Server](#page-12-2) shall:

61 of 223

c*[\(SRS\\_Diag\\_04203\)](#page-21-4)*

• enable the update of the [UDS DTC status byte](#page-13-9)

• disable the update of the [UDS DTC status byte](#page-13-9)

• update the field [ControlDTCStatus](#page-126-4) to kDTCSettingOff

• update the field [ControlDTCStatus](#page-126-4) to kDTCSettingOn

<span id="page-61-1"></span>**[SWS\_DM\_00233] Support of Subfunction 0x02 (OFF)** d If the [Diagnostic](#page-12-2) [Server](#page-12-2) receives a valid UDS service ControlDTCSetting (0x85) with Subfunction 0x02 (OFF) and optionally with DTCSettingControlOptionRecord of value 0xFFFFFF, the

With the UDS Service ResponseOnEvent (0x86), a tester requests an ECU to start or stop transmission of responses initiated by a specified event. Upon registering an event for transmission, the tester also specifies the corresponding service to respond

0x00/0x40 stopResponseOnEvent Control Supported 0x01/0x41 onDTCStatusChange Setup 0x19, 0x0E Supported 0x02/0x42 onTimerInterrupt Setup Not supported 0x03/0x43 onChangeOfDataIdentifier Setup 0x22 Supported 0x04 reportActivatedEvents Control Supported 0x05/0x45 StartResponseOnEvent Control Supported 0x06/0x46 clearResponseOnEvent Control Supported 0x07/0x47 onComparisonOfValues Setup 0x22 Supported Other OEM Specific Setup Not supported

**Table 7.1: Supported sub function of ResponseonEvent (0x86)**

<span id="page-61-2"></span>**[SWS\_DM\_00491] Realisation of UDS service 0x86 ResponseOnEvent** d The DM shall internally implement the diagnostic service 0x86 ResponseOnEvent according to

<span id="page-61-3"></span>**[SWS\_DM\_00492] Client Server communication** d The service ResponseOnEvent is related to a distinct client, i.e. the client performing the ResponseOnEvent initialisation

— AUTOSAR CONFIDENTIAL —

<span id="page-61-4"></span>receives the serviceToRespondTo-responses. c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

**sub-function**

**ServiceTo RespondTo**

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Support status**

• enable the storage in event memory

• disable the storage in event memory

<span id="page-61-0"></span>**7.2.1.6.18 Service 0x86 – ResponseOnEvent**

to (e.g: UDS Service ReadDataByIdentifier 0x22).

ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

**Sub-function name Kind of**

, c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04159\)](#page-18-4)*

c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04159\)](#page-18-4)*

[Diagnostic Server](#page-12-2) shall:

<span id="page-61-5"></span>**Sub function**

**ID**

**[SWS\_DM\_00493] Reestablishing of Client Server communication** d In case of a canceled diagnostic conversation this client receives the serviceToRespondToresponses after a successful reestablishing of a diagnostic conversation. c

<span id="page-62-1"></span>**[SWS\_DM\_00494] Supported sub functions of ResponseOnEvent service** d The client can request different subfunctions of service ResponseOnEvent to initialised ResponseOnEvent services. The ECU supported subfunctions are listed in Table [7.1](#page-61-5)

<span id="page-62-2"></span>**[SWS\_DM\_00495] Start initialisation of ResponseOnEvent** d The subfunction startResponseOnEvent shall always control all initialised ResponseOnEvent services.

<span id="page-62-3"></span>**[SWS\_DM\_00496] Stop initialisation of ResponseOnEvent** d The subfunction stopResponseOnEvent shall always control all initialised ResponseOnEvent services. c

**[SWS\_DM\_00497] Clear initialisation of ResponseOnEvent** d The subfunction clearResponseOnEvent shall set the ResponseOnEvent services to status

<span id="page-62-5"></span>**[SWS\_DM\_00498] Exclusive ResponseOnEvent ressources** d There is only one ResponseOnEvent resource per server which can be used by multiple clients. c

**[SWS\_DM\_00499] Replacement of a not started ResponseOnEvent initialisation** d If a new ResponseOnEvent initialisation is requested from a second client while a previous ResponseOnEvent initialisation is not started the new ResponseOnEvent initialisation replaces the previous ResponseOnEvent initialisation. c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

<span id="page-62-7"></span>**[SWS\_DM\_00500] Replacement of a started ResponseOnEvent initialisation** d If a new ResponseOnEvent initialisation is requested from a second client while a previous ResponseOnEvent initialisation is active the ResponseOnEvent services have to be stopped and the new ResponseOnEvent initialisation replaces the previous Respon-

<span id="page-62-8"></span>**[SWS\_DM\_00501] Behavior while trying ResponseOnEvent activation while ResponseOnEvent is not initialised** d A NRC 0x24 has to be sent if a ResponseOnEvent

Note: The upcoming ISO 14229-1 will provides a more detailed description of Respon-

There are two root causes for the cancellation of a [Diagnostic Conversation](#page-12-11):

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Supported sub function of Response on Event (0x86). c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

<span id="page-62-4"></span>*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

<span id="page-62-6"></span>*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

seOnEvent handling.

63 of 223

ResponseOnEvent-cleared. c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

seOnEvent initialisation. c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

service is not initialised. c*[\(SRS\\_Diag\\_04160\)](#page-19-6)*

<span id="page-62-0"></span>**7.2.1.7 Cancellation of a Diagnostic Conversation**

• Replacement by a newly requested Diagnostic Conversation according to

• Cancellation externally triggered by call of [Cancel](#page-128-3) method on the associated

• Maximum number of busy responses reached (according to [\[SWS\\_DM\\_00369\]](#page-42-6))

This section describes the actions to be performed on cancellation of a [Diagnostic](#page-12-11)

**[SWS\_DM\_00482] Cancellation of a Diagnostic Conversation** d Cancellation of a [Diagnostic Conversation](#page-12-11) shall be performed according to [\[SWS\\_DM\\_00277\]](#page-63-1), [\[SWS\\_DM\\_00278\]](#page-63-2), [\[SWS\\_DM\\_00279\]](#page-63-3), [\[SWS\\_DM\\_00280\]](#page-63-4), [\[SWS\\_DM\\_00485\]](#page-63-6). c

**[SWS\_DM\_00277] Cancellation of a Diagnostic Conversation in case of External Service Processing** d On Cancellation of a [Diagnostic Conversation](#page-12-11) in case a diagnostic request is currently processed on this [Diagnostic Conversation](#page-12-11) by a service processor external to the [Diagnostic Server](#page-12-2), the [Diagnostic Server](#page-12-2) shall notify this external service processor, that the processing for this service shall be

<span id="page-63-2"></span>**[SWS\_DM\_00278] Cancellation of a Diagnostic Conversation in case of Internal Processing** d On Cancellation of a [Diagnostic Conversation](#page-12-11) in case a diagnostic request is currently processed on this protocol internally within the [Diagnostic](#page-12-2) [Server](#page-12-2), the [Diagnostic Server](#page-12-2) shall abort started activity as far as possible. c

<span id="page-63-3"></span>**[SWS\_DM\_00279] Cancellation of a Diagnostic Conversation before Response Transmission** d On Cancellation of a [Diagnostic Conversation](#page-12-11) in case a diagnostic request is currently processed on this protocol and response transmission has not yet been started, the [Diagnostic Server](#page-12-2) shall skip sending any response, which implies **not** to call Transmit of the respective UDS Transport Protocol Handler. c

**[SWS\_DM\_00280] Cancellation of a Diagnostic Conversation at Response Transmission** d On Cancellation of a [Diagnostic Conversation](#page-12-11) in case a diagnostic request is currently processed on this [Diagnostic Conversation](#page-12-11) and the transmit functionality of the UDS TransportLayer was already called, nothing has to be done by the [Diagnostic Server](#page-12-2). This implies a sent out response. c*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

<span id="page-63-6"></span>**[SWS\_DM\_00485] Reinitialization of Service Instance on Cancellation of a Diagnostic Conversation** d On Cancellation of a [Diagnostic Conversation](#page-12-11), the [Diagnostic Server](#page-12-2) shall reset the values of the fields of the associated [Di](#page-127-1)[agnosticConversation](#page-127-1) Service Instance according to [\[SWS\\_DM\\_00424\]](#page-33-3). c

<span id="page-63-0"></span>**[SWS\_DM\_00042] Canceling external service processors** d External service pro-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

cessors, which are connected via the following service interfaces:

[DiagnosticConversation](#page-127-1) Service Instance.

canceled according to [\[SWS\\_DM\\_00042\]](#page-63-0). c*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

[\[SWS\\_DM\\_00431\]](#page-37-6),

<span id="page-63-5"></span>[Conversation](#page-12-11).

<span id="page-63-1"></span>*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

<span id="page-63-4"></span>*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

• [GenericUDSService](#page-139-1)

• [RoutineService](#page-145-2)

• [SecurityAccess](#page-148-3)

• [DataIdentifier](#page-157-1)

• [VINInformation](#page-159-1)

<span id="page-64-1"></span>**7.2.2.1 Diagnostic Events**

<span id="page-64-2"></span>**7.2.2.1.1 Definition**

unit of the [DM](#page-11-2).

<span id="page-64-3"></span>65 of 223

<span id="page-64-0"></span>**7.2.2 Diagnostic Event Management**

shall be canceled by a call to the corresponding Cancel method. c*[\(SRS\\_Diag\\_04167\)](#page-19-3)*

Diagnostic [events](#page-12-3) are used by applications to report the state of a monitored entity to the [DM](#page-11-2). An [event](#page-12-3) uniquely identifies the monitored entity in the system. The [DM](#page-11-2) receives event notifications from the applications and performs defined actions such as [DTC](#page-11-3) status changes or capturing and storage of extended data records or snapshot records. In other words, events are the input source for the event memory management

DM

**Figure 7.3: Example of diagnostic event usage**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Middleware

Diag\_Event1 Diag\_Event2 Diag\_Event3

Application Application

• [DataElement](#page-155-2)

**[SWS\_DM\_00007] Uniqueness of diagnostic events** d An [event](#page-12-3) is unique within the system and the DM shall only support notifications for a certain [event](#page-12-3) from one single source. The implies that only one application can report a certain [event](#page-12-3) and

<span id="page-65-1"></span>**[SWS\_DM\_00008] Diagnostic event processing interface** d The DM shall provide a service interface [DiagnosticEvent](#page-129-2) per configured [event](#page-12-3). c*[\(SRS\\_Diag\\_04179\)](#page-19-7)*

**[SWS\_DM\_00165] Considering only events referencing an DTC** d The DM shall consider configured events according to [\[SWS\\_DM\\_00008\]](#page-65-1) only if a [DiagnosticEventToTroubleCodeUdsMapping](#page-176-0) exists referencing the event and a [DiagnosticEventToTroubleCodeUdsMapping](#page-176-0).[troubleCodeUds](#page-176-1). c

A diagnostic monitor is a routine running inside an [AA](#page-11-8) entity determining the proper functionality of a component. This monitoring function identifies a specific fault type (e.g. short-circuit to ground, missing signal, etc.) for a monitoring path. A monitoring path represents the physical system or a circuit, that is being monitored (e.g. sensor

In general diagnostic monitors are independent from the DM. Once the ECU is started and initialized they are permanently monitoring a part of the system and reporting the state to the DM. There are use cases where it might not be required to continue to monitor the system part and the monitor could stop it's task until a certain situation

The [DM](#page-11-2) uses the [InitMonitor](#page-152-2) method of the [DiagnosticMonitor](#page-152-3) service interface

<span id="page-65-3"></span>**[SWS\_DM\_00067] Monitor initialization for clearing reason** d The [DM](#page-11-2) shall call the [InitMonitor](#page-152-2) method with the parameter [reason](#page-152-4) set to kClear, in case an associated [DTC](#page-11-3), belonging to the current monitoring path, was actually cleared via the [Clear](#page-133-1)

<span id="page-65-4"></span>**[SWS\_DM\_00068] Monitor initialization for operation cycle restart reason** d When a monitored path was (re)started by the setting of the [State](#page-137-1) field of the [Opera](#page-137-2)[tionCycle](#page-137-2) service interface to the value kStart, the [DM](#page-11-2) shall call the [InitMonitor](#page-152-2) method with the parameter [reason](#page-152-4) set to value kRestart. c*[\(SRS\\_Diag\\_04186\)](#page-20-4)*

<span id="page-65-5"></span>**[SWS\_DM\_00069] Monitor initialization for enable condition re-enabling reason** d In case an enable condition mapped to the diagnostic [event](#page-12-3) was changed to fulfilled and this way all related enable conditions of the event were fulfilled, the [DM](#page-11-2) shall call the [InitMonitor](#page-152-2) method with [reason](#page-152-4) parameter set to the value kReenabled. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

method of the [DiagnosticMemory](#page-133-2) service interface. c*[\(SRS\\_Diag\\_04185\)](#page-20-3)*

input). Each monitoring path is associated with exactly one diagnostic event.

to trigger a (re-)initialization of diagnostic [monitors](#page-13-10) in the [AA](#page-11-8).

the event reporting interface is explicitly not re-entrant. c*[\(SRS\\_Diag\\_04179\)](#page-19-7)*

<span id="page-65-2"></span>The available [events](#page-12-3) are derived from [DiagnosticEvent](#page-174-2).

*[\(SRS\\_Diag\\_04180\)](#page-20-2)*

<span id="page-65-0"></span>**7.2.2.1.2 Monitors**

arises.

*[\(SRS\\_Diag\\_04186\)](#page-20-4)*

<span id="page-66-4"></span>The detailed description of enable conditions can be found in section [7.2.2.4.3.](#page-79-0)

eter set to the value kReenabled. c*[\(SRS\\_Diag\\_04186\)](#page-20-4)*

• all related storage conditions of the [event](#page-12-3) are fulfilled

value kStorageReenabled, if:

ditions were disabled

c*[\(SRS\\_Diag\\_04186\)](#page-20-4)*

<span id="page-66-0"></span>**7.2.2.1.3 Reporting**

<span id="page-66-3"></span>in some situations.

[ticEvent](#page-174-2). c*[\(SRS\\_Diag\\_04179\)](#page-19-7)*

END. c*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

<span id="page-66-1"></span>**7.2.2.1.4 Debouncing**

67 of 223

• Counter-based debouncing

**[SWS\_DM\_00070] Monitor initialization for [DTC](#page-11-3) setting re-enabling reason** d In case [DTC](#page-11-3) setting is re-enabled via the UDS service request ControlDTCSetting - 0x85 (see ISO 14229-1[\[1\]](#page-13-2)), the [DM](#page-11-2) shall call the [InitMonitor](#page-152-2) method with [reason](#page-152-4) param-

<span id="page-66-5"></span>**[SWS\_DM\_00071] Monitor initialization for storage condition reenabling reason** d The [DM](#page-11-2) shall shall call the [InitMonitor](#page-152-2) method with [reason](#page-152-4) parameter set to the

• a storage condition mapped to the diagnostic [event](#page-12-3) was changed to fulfilled

The detailed description of storage conditions can be found in section [7.2.2.4.4.](#page-79-1)

Diagnostic events are reported by applications via the ara::com event [MonitorAc](#page-152-5)[tion](#page-152-5) of service interface [DiagnosticMonitor](#page-152-3). The reported [MonitorAction](#page-152-5) is processed by the DM, during the processing the diagnostic event and UDS DTC status bytes are calculated and DTC related data can be captured and stored in the fault memory. The DM provides also means to ignore a certain reported [MonitorAction](#page-152-5)

**[SWS\_DM\_00168] Availability of [DiagnosticMonitor](#page-152-3) service interfaces** d The [DM](#page-11-2) shall provide a service interface [DiagnosticMonitor](#page-152-3) per configured [Diagnos-](#page-174-2)

<span id="page-66-2"></span>**[SWS\_DM\_00167] Ignoring reported events for not started operation cycles** d A new received [MonitorAction](#page-152-5) ara::com event of service interface [Diagnostic-](#page-152-3)[Monitor](#page-152-3) shall be discarded, if the referenced [DiagnosticOperationCycle](#page-179-2) of this [DiagnosticEvent](#page-174-2) (via [DiagnosticEventToOperationCycleMapping](#page-176-2)) is set to

Debouncing of reported [events](#page-12-3) is the capability of the [DM](#page-11-2) to filter out undesirable

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

noise reported by [monitors](#page-13-10). It can be configured on a per event basis.

There are two kind of different debounce algorithms implemented by the [DM](#page-11-2):

• a kFailed or kPassed event was reported to the [event](#page-12-3) while its storage con-

• Time-based debouncing

failed as kFailed. c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

<span id="page-67-0"></span>**7.2.2.1.4.1 Counter-based debouncing**

c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

68 of 223

volatile memory. c*[\(SRS\\_Diag\\_04124\)](#page-18-5)*

<span id="page-67-7"></span>itor reports PREFAILED. c*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

<span id="page-67-2"></span>configured thresholds of the internal debounce counter.

debounce counter by linear mapping. c*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

<span id="page-67-3"></span>[DM](#page-11-2).

<span id="page-67-1"></span>**[SWS\_DM\_00013] Events without debouncing** d If an event is not referenced by any [DiagnosticEventToDebounceAlgorithmMapping](#page-175-0).[diagnosticEvent](#page-175-1), the DM

A monitoring application will report a [MonitorActionType](#page-119-5) of kPrepassed or kPrefailed for events belonging to a common monitoring path, that are debounced by the

**[SWS\_DM\_00089] Reporting kPrepassed or kPrefailed for events without an assigned debouncing algorithm** d A new received [MonitorAction](#page-152-5) ara::com event with kPrepassed or kPrefailed for an diagnostic event without assigned debouncing algorithm, the [DM](#page-11-2) shall interpret a reported kPrepassed as kPassed and kPre-

Counter-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce counter is used. Passed or failed event states for events are calculated by evaluating

**[SWS\_DM\_00014] Use of counter-based debouncing for events** d A [Diag](#page-174-2)[nosticEvent](#page-174-2) shall be subject to counter-based debouncing if the [Diagnos](#page-174-2)[ticEvent](#page-174-2) is referenced in the role [diagnosticEvent](#page-175-1) by a [DiagnosticEvent-](#page-175-0)[ToDebounceAlgorithmMapping](#page-175-0), where the referenced [debounceAlgorithm](#page-175-2) aggregates a [DiagEventDebounceCounterBased](#page-163-2) in the role [debounceAlgorithm](#page-175-2).

<span id="page-67-4"></span>**[SWS\_DM\_00018] Internal debounce counter init and storage** d If [Diagnos](#page-171-0)[ticDebounceAlgorithmProps](#page-171-0).[debounceCounterStorage](#page-171-1) is set to false, the DM shall initialize the event's internal debounce counter to '0' upon startup. If [Di](#page-171-0)[agnosticDebounceAlgorithmProps](#page-171-0).[debounceCounterStorage](#page-171-1) is set to true, the DM shall initialize the event's internal debounce counter to the value stored in non-

<span id="page-67-5"></span>**[SWS\_DM\_00017] Calculation of the FDC based on the internal debounce counter** d The [DM](#page-11-2) shall calculate the [FDC](#page-12-15) based on the value and range of the internal

<span id="page-67-6"></span>**[SWS\_DM\_00019] Internal debounce counter incrementation** d The [DM](#page-11-2) shall increment the event's internal debounce counter by the configured step-size value of [Di](#page-163-2)[agEventDebounceCounterBased](#page-163-2).[counterIncrementStepSize](#page-164-1), when the mon-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

shall not use a debounce algorithm for this event. c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

**[SWS\_DM\_00024] Qualified failed event using counter-based debouncing** d If the internal debounce counter is greater or equal to [DiagEventDebounceCoun](#page-163-2)[terBased](#page-163-2).[counterFailedThreshold](#page-164-2) the [DM](#page-11-2) shall process the event as FAILED.

<span id="page-68-0"></span>**[SWS\_DM\_00020] Internal debounce counter decrementation** d The [DM](#page-11-2) shall decrement the events internal debounce counter by the configured step-size value of [DiagEventDebounceCounterBased](#page-163-2).[counterDecrementStepSize](#page-164-3), when the related monitor reports kPrepassed as its [MonitorAction](#page-152-5) ara::com event. c

**[SWS\_DM\_00025] Qualified passed event using counter-based debouncing** d If the internal debounce counter is less or equal to [DiagEventDebounceCounter-](#page-163-2)[Based](#page-163-2).[counterPassedThreshold](#page-164-4) the [DM](#page-11-2) shall process the event as PASSED. c

<span id="page-68-1"></span>**[SWS\_DM\_00021] Direct failed qualification of counter-based events** d If the monitor reports FAILED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-163-2).[counterFailedThreshold](#page-164-2). c

**[SWS\_DM\_00029] Direct passed qualification of counter-based events** d If the monitor reports PASSED, the DM shall set the internal debounce counter to the value [DiagEventDebounceCounterBased](#page-163-2).[counterPassedThreshold](#page-164-4). c

**[SWS\_DM\_00022] Debounce counter jump up behavior** d If [DiagEventDe](#page-163-2)[bounceCounterBased](#page-163-2).[counterJumpUp](#page-164-5) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCoun](#page-163-2)[terBased](#page-163-2).[counterJumpUpValue](#page-164-6) if PREFAILED is reported for this event and the current debounce counter value is less than [DiagEventDebounceCounter-](#page-163-2)[Based](#page-163-2).[counterJumpUpValue](#page-164-6). After setting the internal debounce counter to [Di](#page-163-2)[agEventDebounceCounterBased](#page-163-2).[counterJumpUpValue](#page-164-6) the processing accord-

<span id="page-68-3"></span>**[SWS\_DM\_00023] Debounce counter jump down behavior** d If PREPASSED is reported for this event and the current debounce counter value is greater than [Di](#page-163-2)[agEventDebounceCounterBased](#page-163-2).[counterJumpDownValue](#page-164-7) and [counterJump-](#page-164-8)[Down](#page-164-8) is set to true for an event, the DM shall set the event's internal debounce counter to [DiagEventDebounceCounterBased](#page-163-2).[counterJumpDownValue](#page-164-7). After setting the internal debounce counter to [DiagEventDebounceCounterBased](#page-163-2).[counter-](#page-164-7)[JumpDownValue](#page-164-7) the processing according to [\[SWS\\_DM\\_00020\]](#page-68-0) shall be done. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

ing to [\[SWS\\_DM\\_00019\]](#page-67-6) shall be done. c*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

c*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

<span id="page-68-4"></span>*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

<span id="page-68-5"></span>*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

<span id="page-68-2"></span>*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

*[\(SRS\\_Diag\\_04125\)](#page-18-6)*

FDC min

Document ID 723: AUTOSAR\_SWS\_Diagnostics

FDC max

t

Failed

0

jump down value

step up

jump up value

<span id="page-69-0"></span>**7.2.2.1.4.2 Time-based debouncing**

<span id="page-69-1"></span>ing configured thresholds of the internal debounce counter.

jump down

step down

jump up

don't jump jump down

**Figure 7.4: Counter-based debouncing**

<span id="page-69-2"></span>**[SWS\_DM\_00028] Debounce counter persistency** d If [DiagnosticDebounceAl](#page-171-0)[gorithmProps](#page-171-0).[debounceCounterStorage](#page-171-1) is set to True, the [DM](#page-11-2) shall store the current value of the debounce counter in non-volatile memory. c*[\(SRS\\_Diag\\_04124\)](#page-18-5)*

Time-based debouncing is done on a per event based counting policy of reported PREPASSED or PREFAILED from diagnostic monitors. Per event an internal debounce timer value is used. Passed or failed event states for events are calculated by evaluat-

**[SWS\_DM\_00015] Use of timer based debouncing for events** d The existence of a [DiagnosticEventToDebounceAlgorithmMapping](#page-175-0) with an aggregation of

— AUTOSAR CONFIDENTIAL —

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

[DiagEventDebounceTimeBased](#page-164-9) by the referenced [DiagnosticDebounceAlgo](#page-171-0)[rithmProps](#page-171-0).[debounceAlgorithm](#page-171-2) shall activate a time-based debouncing for this

<span id="page-70-7"></span>**[SWS\_DM\_00085] Internal debounce counter init** d The DM shall initialize the

<span id="page-70-8"></span>Note: [DemDebounceCounterStorage](#page-70-8) is not supported for time-based debouncing.

<span id="page-70-0"></span>**[SWS\_DM\_00030] Calculation of the FDC based on the internal debounce timer** d The [DM](#page-11-2) shall calculate the [FDC](#page-12-15) based on the value and range of the internal debounce

The debounce counter is used to count upon a PREFAILED towards the qualified failed

<span id="page-70-1"></span>**[SWS\_DM\_00031] Starting time-based event debouncing for failed** d The [DM](#page-11-2) module shall start the debounce timer when a PREFAILED was reported by a [Diagnos](#page-152-3)[ticMonitor](#page-152-3) to qualify the reported event as FAILED only when the following condi-

• The debounce timer for the event is not already counting towards FAILED.

<span id="page-70-2"></span>**[SWS\_DM\_00032] Restrictions on restarting a running event debounce timer for failed** d If the debounce timer of a specific event is already counting towards FAILED, the [DM](#page-11-2) shall not restart the debounce timer upon a further report of PREFAILED. c

<span id="page-70-3"></span>**[SWS\_DM\_00033] Debounce timer behavior upon reported failed** d If the monitor reports FAILED, the [DM](#page-11-2) shall set the debounce timer value to [DiagEventDebounce-](#page-164-9)

<span id="page-70-4"></span>**[SWS\_DM\_00034] Starting time-based event debouncing for passed** d The [DM](#page-11-2) module shall start the debounce timer when a PREPASSED was reported by a [Di](#page-152-3)[agnosticMonitor](#page-152-3) to qualify the reported event as PASSED only when the following

• The debounce timer for the event is not already counting towards PASSED.

**[SWS\_DM\_00035] Restrictions on restarting a running event debounce timer for passed** d If the debounce timer of a specific event is already counting towards PASSED, the [DM](#page-11-2) shall not restart the debounce timer upon a further report of PREPASSED. c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

event's internal debounce counter to '0' upon startup. c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

[event](#page-12-3). c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

tions are met:

c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

conditions are met:

<span id="page-70-5"></span>c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

<span id="page-70-6"></span>*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

71 of 223

timer by linear mapping. c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

and upon a PREPASSED towards a qualified passed.

• The event is not already qualified as FAILED.

[TimeBased](#page-164-9).[timeFailedThreshold](#page-164-10). c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

• The event is not already qualified as PASSED.

FDC min (-128)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

FDC max (+127)

t

**[SWS\_DM\_00036] Debounce timer behavior upon reported passed** d If the monitor reports PASSED, the [DM](#page-11-2) shall set the debounce timer value to [DiagEventDebounce-](#page-164-9)

t passed

**Figure 7.5: Timer based debouncing**

<span id="page-71-1"></span>**[SWS\_DM\_00038] Continuing a frozen debounce timer** d If a debounce timer is frozen and a new PREPASSED or PREFAILED is reported for this event, the [DM](#page-11-2) module shall continue running the debounce timer starting with the frozen value. c

In some situations the application might want to reset the debouncing or to freeze it. The [DM](#page-11-2) provides the [MonitorAction](#page-152-5)s of service interface [DiagnosticMoni](#page-152-3)[tor](#page-152-3) RESET\_DEBOUNCING and FREEZE\_DEBOUNCING to provide some means of

— AUTOSAR CONFIDENTIAL —

t failed t failed

[TimeBased](#page-164-9).[timePassedThreshold](#page-164-11). c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

t failed t passed t failed

Failed

0

Passed

Failed

Passed

*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

72 of 223

<span id="page-71-0"></span>**7.2.2.1.4.3 Debounce algorithm reset**

<span id="page-71-2"></span>external control of the debounce counter.

**Event status**

**Debounce Time**

**Reports**

PREPASSED

PASSED

PREFAILED

FAILED

**[SWS\_DM\_00040] Definition of debounce counter reset** d To reset the debounce counter of an event, the DM shall set the corresponding debounce counter to zero. For time-based debouncing the debounce timer shall be stopped as well. c

<span id="page-72-1"></span>**[SWS\_DM\_00026] Application resetting the debounce counter** d A new received [MonitorAction](#page-152-5) ara::com event of service interface [DiagnosticMonitor](#page-152-3) with RE-

While resetting a timer based debounce counter, it is regardless if the timer is counting

**[SWS\_DM\_00037] Debounce time freeze request** d A new received [Mon](#page-152-5)[itorAction](#page-152-5) ara::com event of service interface [DiagnosticMonitor](#page-152-3) with FREEZE\_DEBOUNCING shall freeze the related debounce timer for event with con-

<span id="page-72-3"></span>**[SWS\_DM\_00039] Resetting the debounce counter upon starting or restarting an operation cycle** d If an operation cycle is started or restarted, the DM shall reset the debounce counter for all events referenced by [DiagnosticEventToOpera](#page-176-2)[tionCycleMapping](#page-176-2).[diagnosticEvent](#page-176-3) and referencing the started or restarted operation cycle by [DiagnosticEventToOperationCycleMapping](#page-176-2).[operationCy-](#page-176-4)

<span id="page-72-4"></span>**[SWS\_DM\_00086] Resetting the debounce counter after clearing DTC** d If the DM executes a ClearDTC command, the DM shall reset the debounce counter for all events that have a [DiagnosticEventToTroubleCodeUdsMapping](#page-176-0) to one of the cleared

As described in section [7.2.2.4.3](#page-79-0) enable conditions are used to suppress the result of reported event status information. Enable conditions have also effect on the debounc-

<span id="page-72-5"></span>**[SWS\_DM\_00087] Enable condition influence on debouncing behavior (freeze)** d If an enable condition is not fulfilled for an event according to [\[SWS\\_DM\\_00074\]](#page-79-3) and the debounce algorithm referenced by that event has the [DiagnosticDebounceAl](#page-171-0)[gorithmProps](#page-171-0).[debounceBehavior](#page-171-3) set to [freeze](#page-171-4), the DM shall freeze the according debounce counter or timer for the time the enabled condition is not fulfilled. This

<span id="page-72-6"></span>**[SWS\_DM\_00377] Enable condition influence on debouncing behavior (reset)** d If an enable condition is not fulfilled for an event according to [\[SWS\\_DM\\_00074\]](#page-79-3) and the debounce algorithm referenced by that event has the [DiagnosticDebounceAl](#page-171-0)[gorithmProps](#page-171-0).[debounceBehavior](#page-171-3) set to [reset](#page-171-5), the DM shall reset the according debounce counter or timer and freeze it for the time the enabled condition is not fulfilled.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

means that the debounce counter remains unchanged. c*[\(SRS\\_Diag\\_04192\)](#page-20-5)*

SET\_DEBOUNCING shall reset the debounce counter. c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

figured timer based debouncing. c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

<span id="page-72-0"></span>**7.2.2.1.4.4 Dependencies to enable conditions**

*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

<span id="page-72-2"></span>towards a failed or passed.

[cle](#page-176-4). c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

DTCs. c*[\(SRS\\_Diag\\_04068\)](#page-17-7)*

ing behavior of the [DM](#page-11-2).

c*[\(SRS\\_Diag\\_04192\)](#page-20-5)*

<span id="page-73-0"></span>**7.2.2.1.4.5 Dependencies to UDS service 0x85 ControlDTCSettings**

time the ControlDTCSetting is set to disabled. c*[\(SRS\\_Diag\\_04159\)](#page-18-4)*

rameters of the [DM](#page-11-2) to generic [UDS](#page-12-0) status bit transition descriptions.

<span id="page-73-7"></span>unchanged. c*[\(SRS\\_Diag\\_04159\)](#page-18-4)*

<span id="page-73-1"></span>**7.2.2.2 DTC Status processing**

<span id="page-73-3"></span>**[SWS\_DM\_00213] DTC status processing** d

<span id="page-73-2"></span>**7.2.2.2.1 Status processing**

standard. c*[\(SRS\\_Diag\\_04151\)](#page-18-7)*

c*[\(SRS\\_Diag\\_04151\)](#page-18-7)*

c*[\(SRS\\_Diag\\_04151\)](#page-18-7)*

<span id="page-73-5"></span>[tion](#page-152-5).

<span id="page-73-8"></span>bit.

74 of 223

<span id="page-73-6"></span>**[SWS\_DM\_00088] ControlDTCSetting influence (freeze)** d If ControlDTCSetting is set to disabled for an event and the debounce algorithm referenced by that event has the [DiagnosticDebounceAlgorithmProps](#page-171-0).[debounceBehavior](#page-171-3) set to [freeze](#page-171-4), the DM shall freeze the according debounce counter or timer for the time the ControlDTCSetting is set to disabled. This means that the debounce counter remains

**[SWS\_DM\_00378] ControlDTCSetting influence (reset)** d If ControlDTCSetting is set to disabled for an event and the debounce algorithm referenced by that event has the [DiagnosticDebounceAlgorithmProps](#page-171-0).[debounceBehavior](#page-171-3) set to [re](#page-171-5)[set](#page-171-5), the DM shall reset the according debounce counter or timer and freeze it for the

The [DM](#page-11-2) shall process the [UDS](#page-12-0) DTC status byte harmonizing with the ISO 14229-1[\[1\]](#page-13-2)

ISO 14229-1 Annex D generally defines status byte handling and the corresponding triggerings for them. The following requirements map interfaces and configuration pa-

<span id="page-73-4"></span>**[SWS\_DM\_00214] DTC status bit transitions triggered by test results** d The [DM](#page-11-2) shall process the [UDS](#page-12-0) DTC status byte triggered by the test results reported via the [MonitorAction](#page-152-5) event of the corresponding [DiagnosticMonitor](#page-152-3) service interface.

Note that if configured, kPrepassed or kPrefailed status reports reported via [Mon](#page-152-5)[itorAction](#page-152-5) trigger debounce mechanisms (see section [7.2.2.1.4\)](#page-66-1). These status reports do not have direct impact on the [UDS](#page-12-0) DTC status byte. If the status of an event gets fully qualified after debouncing (i.e.kPassed or kFailed), this information has the same impact on the status byte as it would have been reported via [MonitorAc-](#page-152-5)

**[SWS\_DM\_00215] Resetting the status of the [DTC](#page-11-3)** d The [DM](#page-11-2) shall update the status of the [UDS](#page-12-0) DTC status byte by setting **only** the kTestFailed bit to FALSE and leave all other bits unchanged, if the event [MonitorAction](#page-152-5) is set to kResetTestFailed.

Rationale: This is an AUTOSAR-specific additional reset condition for the 'testFailed'

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**[SWS\_DM\_00216] [DTC](#page-11-3) status bit transitions triggered by operation cycle changes** d The [DM](#page-11-2) shall process the [UDS](#page-12-0) DTC status byte triggered by operation cycle changes set in the OperationCycleState field of the corresponding [Opera-](#page-137-2)

Note that Operation cycles are assigned to events by [DiagnosticEventToOper-](#page-176-2)

<span id="page-74-2"></span>**[SWS\_DM\_00217] [DTC](#page-11-3) status bit transitions triggered by ClearDiagnosticInformation [UDS](#page-12-0) service** d The [DM](#page-11-2) shall process the [UDS](#page-12-0) DTC status byte triggered by the clearing of a DTC using the 0x14 ClearDiagnosticInformation [UDS](#page-12-0) service. c

**[SWS\_DM\_00218] Confirmation** d The [DM](#page-11-2) shall confirm the status of the [UDS](#page-12-0) DTC status byte by setting the kConfirmedDTC bit to TRUE if the threshold determined by the corresponding [DiagnosticEvent](#page-174-2).[eventFailureCycleCounterThresh](#page-174-3)[old](#page-174-3) configuration parameter is reached. c*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04157,](#page-18-3)*

Note that the TripCounter is processed according to the ISO 14229-1 specification.

If aging is supported for an event, the status is handled according to

If there is an indicator mapped to the [DTC](#page-11-3), the 'warningIndicatorRequested' bit is han-

<span id="page-74-4"></span>**[SWS\_DM\_00219] Observability of the status byte** d The [DM](#page-11-2) shall provide the current status of [events](#page-12-3) for the [AA](#page-11-8) via the [EventStatus](#page-129-3) field of the corresponding

<span id="page-74-5"></span>**[SWS\_DM\_00220] Notification about DTC status changes** d The [DM](#page-11-2) shall update the [AA](#page-11-8) for each DTC status changes by setting the [EventStatus](#page-129-3) of the corresponding

<span id="page-74-6"></span>**[SWS\_DM\_00221] Handling indicator status** d The [DM](#page-11-2) shall handle the status of indicators assigned to [events](#page-12-3) by the [DiagnosticConnectedIndicator](#page-168-4) configuration

<span id="page-74-7"></span>**[SWS\_DM\_00222] Observability of indicator status** d The [DM](#page-11-2) shall provide the status of an indicator via the [IndicatorStatus](#page-138-4) field of the corresponding [Indicator](#page-138-5)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[tionCycle](#page-137-2) service interface. c*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

<span id="page-74-3"></span>*[\(SRS\\_Diag\\_04180,](#page-20-2) [SRS\\_Diag\\_04157,](#page-18-3) [SRS\\_Diag\\_04067\)](#page-17-3)*

[DiagnosticEvent](#page-129-2) service interface. c*[\(SRS\\_Diag\\_04183\)](#page-20-6)*

[DiagnosticEvent](#page-129-2) service interface. c*[\(SRS\\_Diag\\_04183\)](#page-20-6)*

[ationCycleMapping](#page-176-2) configuration items.

*[SRS\\_Diag\\_04067\)](#page-17-3)*

[\[SWS\\_DM\\_00243\]](#page-84-7).

<span id="page-74-1"></span>**7.2.2.2.3 Indicators**

75 of 223

item. c*[\(SRS\\_Diag\\_04204\)](#page-21-9)*

service interface. c*[\(SRS\\_Diag\\_04204\)](#page-21-9)*

dled as described in section [7.2.2.2.3.](#page-74-1)

<span id="page-74-0"></span>**7.2.2.2.2 Status change notifications**

Note that the status of an indicator is determined by all the status information votes

**[SWS\_DM\_00223] Handling of 'warningIndicatorRequested' bit** d The [DM](#page-11-2) shall process the 'warningIndicatorRequested' bit of [events](#page-12-3) and [DTCs](#page-11-3) in accordance with the status vote for the assigned indicator. The 'warningIndicatorRequested' bit shall be set in case the status gets confirmed and consequently the [events](#page-12-3) shall vote positively

**[SWS\_DM\_00224] Indicator healing** d The [DM](#page-11-2) shall process indicator healing based on the [DiagnosticIndicator](#page-177-0).[healingCycleCounterThreshold](#page-177-1) configuration parameter of the corrsponding indicator assigned to an event via [Diagnos](#page-168-4)[ticConnectedIndicator](#page-168-4).[indicator](#page-168-5). If the number of cycles ([Diagnostic-](#page-168-4)[ConnectedIndicator](#page-168-4).[healingCycle](#page-168-6)) in which the status was reported but not failed reaches the threshold, the 'warningIndicatorRequested' bit shall be set to 0, and the event shall vote negatively for the activation of the indicator. c*[\(SRS\\_Diag\\_04204\)](#page-21-9)*

<span id="page-75-4"></span>**[SWS\_DM\_00476] User Controlled Warning IndicatorRequest-bit** d The failsafe SW-C shall report the required WIR-status to [DM](#page-11-2) (via the [WIRStatus](#page-129-4) and has to ensure that the current WIR-status of an event (in [DM](#page-11-2)) fits to the current failsafe-status in

The failsafe SW-C has to report the status after every change of failsafe state. Each invocation of the [WIRStatus](#page-129-4) in the Diagnostic Event Interface updated the WIR-bit for

<span id="page-75-5"></span>**[SWS\_DM\_00477] Not Storing of 'warningIndicatorRequested' bit** d Due to not storing the Status-Bit 7 ('warningIndicatorRequested' bit) on Shutdown, the failesafe Swc has to ensure that the 'warningIndicatorRequest' bit of an event fits to the current

The [DM](#page-11-2) supports operation cycles according to ISO 14229-1[\[1\]](#page-13-2). Operation cycles have direct effect on the event memory behavior, such as calculation of event or DTC status.

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-75-2"></span>provided by events assigned to the corresponding indicator.

<span id="page-75-0"></span>**7.2.2.2.4 User controlled WarningIndicatorRequest-bit**

• failsafe running: WIR-bit shall be set to "1"

failsafe status after inizalization of the [DM](#page-11-2). c*()*

<span id="page-75-1"></span>**7.2.2.3 Operation Cycles Management**

Examples of typical operation cycles are:

• Ignition on/off cycles

76 of 223

• failsafe not running: WIR-bit shall be set to "0"

for setting the indicator. c*[\(SRS\\_Diag\\_04204\)](#page-21-9)*

<span id="page-75-3"></span>For confirmation check [\[SWS\\_DM\\_00218\]](#page-74-3).

application:

the corresponding [events](#page-12-3) c*()*

• Power up/power down cycle

*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

77 of 223

<span id="page-76-0"></span>**7.2.2.4 Event memory**

• [primary event memory](#page-13-11)

• Accumulated operating time cycles

<span id="page-76-3"></span>trigger automatic restart of operation cycles.

started operation cycle. c*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

cycle states using service interface [OperationCycle](#page-137-2).

Operation cycles are managed by the [AA](#page-11-8), the DM is notified about changes to operation

<span id="page-76-2"></span>**[SWS\_DM\_00002] Automatic starting of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-179-2).[cycleAutostart](#page-179-3) is set to true, the [DM](#page-11-2) shall set the respective [State](#page-137-1) to kStart during the [ECU](#page-12-16) startup and [DM](#page-11-2) is initializing. c

A possible restart of the DM while the ECU is in operating mode, is not considered to

**[SWS\_DM\_00003] Automatic ending of operation cycles** d If the configuration of [DiagnosticOperationCycle](#page-179-2).[automaticEnd](#page-179-4) is set to true, the [DM](#page-11-2) shall set the

<span id="page-76-4"></span>**[SWS\_DM\_00004] Operation cycle persistency** d If the configuration of [Diagnos](#page-179-2)[ticOperationCycle](#page-179-2).[cycleStatusStorage](#page-179-5) is set to true, the [DM](#page-11-2) shall persist the

<span id="page-76-5"></span>**[SWS\_DM\_00169] Restart of operation cycles** d If the field [State](#page-137-1) of the service interface [OperationCycle](#page-137-2) is set to START and [State](#page-137-1) was already set to START before, the DM shall restart the operation cycle and perform all steps triggered with a

<span id="page-76-6"></span>**[SWS\_DM\_00192] Operation cycles are only ended once** d If the field [State](#page-137-1) of the service interface [OperationCycle](#page-137-2) is set to END and [State](#page-137-1) was already set to END before, the DM shall leave the [State](#page-137-1) set to END and take no further actions. c

The [event memory](#page-12-17) is the database for faults detected by the system. It stores status information for [events](#page-12-3), [DTCs](#page-11-3) and DTC related data. The DM uses the event memory

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**[SWS\_DM\_00055] Supported event memories** d The [DM](#page-11-2) shall support the

for an ISO 14229-1[\[1\]](#page-13-2) compliant handling of the fault memory.

<span id="page-76-7"></span>There can be multiple event memories handled by the DM.

• up to 256 [user-defined event memories](#page-13-12)

<span id="page-76-1"></span>according to ISO 14229-1[\[1\]](#page-13-2). c*[\(SRS\\_Diag\\_04214\)](#page-21-10)*

respective [State](#page-137-1) to kStop while the [ECU](#page-12-16) is shut down. c*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

operation cycle [State](#page-137-1) over the ECU power cycle. c*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

**[SWS\_DM\_00056] Availability of the primary event memory** d The [DM](#page-11-2) shall support the [primary event memory](#page-13-11) if a DTC exists having a [DiagnosticMemoryDesti](#page-178-0)[nationPrimary](#page-178-0) referenced by its [DiagnosticTroubleCodeProps](#page-187-0).[memoryDes-](#page-188-2)

<span id="page-77-4"></span>**[SWS\_DM\_00057] Availability of a user-defined event memory** d The [DM](#page-11-2) shall support the [user-defined event memory](#page-13-12) with the number [DiagnosticMemory-](#page-179-0)[DestinationUserDefined](#page-179-0).[memoryId](#page-179-1) if a DTC exists having a [DiagnosticMem](#page-179-0)[oryDestinationUserDefined](#page-179-0) with that user-defined number referenced by its [Di-](#page-187-0)

A diagnostic trouble code ([DTC](#page-11-3)) defines a unique identifier mapped to a diagnostic event. The [DTC](#page-11-3) is used by diagnostics to uniquely identify data within the event memory

**[SWS\_DM\_00060] Set of supported DTCs** d The existence of a [DiagnosticTrou-](#page-188-0)

Note: Due to DM restrictions the 'DiagnosticTroubleCodeObd' and 'DiagnosticTrouble-

**[SWS\_DM\_00058] DTC interpretation format** d The DM shall use one internal DTC format interpretation that is defined in [DiagnosticCommonProps](#page-166-0).[typeOfDtcSup-](#page-168-2)

<span id="page-77-3"></span>**[SWS\_DM\_CONSTR\_00059] Restriction on supported DTC format** d The DM shall support the following literals from interpreted [DiagnosticCommonProps](#page-166-0).[type-](#page-168-2)

Further information about the format mapping is defined in [\[SWS\\_DM\\_00062\]](#page-49-4).

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[bleCodeUds](#page-188-0) indicates that the DM shall support this DTC. c*[\(SRS\\_Diag\\_04201\)](#page-21-11)*

<span id="page-77-5"></span>The DTC itself is a 3 byte value, that has different interpretations.

[agnosticTroubleCodeProps](#page-187-0).[memoryDestination](#page-188-2). c*[\(SRS\\_Diag\\_04214\)](#page-21-10)*

[tination](#page-188-2). c*[\(SRS\\_Diag\\_04150\)](#page-18-8)*

<span id="page-77-0"></span>**7.2.2.4.1 DTC Introduction**

CodeJ1939' are not supported.

[ported](#page-168-2). c*[\(TPS\\_DEXT\\_01008\)](#page-22-11)*

[OfDtcSupported](#page-168-2) (see also [\[SWS\\_DM\\_00058\]](#page-77-5))

The following literals are **not** supported by the DM:

<span id="page-77-1"></span>**7.2.2.4.1.1 Format**

• iso11992\_4

• iso14229\_1

• iso15031\_6

c*[\(SRS\\_Diag\\_04201\)](#page-21-11)*

78 of 223

• saeJ1939\_73

• saeJ2012\_da

<span id="page-77-2"></span>database.

Besides the term [DTC](#page-11-3), diagnostics uses [DTC groups](#page-12-13) to address a range of single [DTCs](#page-11-3). A [DTC group](#page-12-13) is defined by using a dedicated [DTC](#page-11-3) value out of the range of

A definition of valid [DTC groups](#page-12-13) is provided by ISO 14229-1 [\[1\]](#page-13-2) - Annex D.1. The [DTC](#page-12-13) [group](#page-12-13) is used in diagnostic just as any other [DTC](#page-11-3) value, the [DM](#page-11-2) internally resolved the [DTC group](#page-12-13) and applies the requested operation to all [DTCs](#page-11-3) of that group. The most common [DTC group](#page-12-13) is the group of all DTCs, assigned to the DTC value 0xFFFFFF.

<span id="page-78-6"></span>**[SWS\_DM\_00064] Definition of DTC groups** d The existence of a [Diagnostic-](#page-187-1)[TroubleCodeGroup](#page-187-1) shall define the existence of the [DTC group](#page-12-13) with the [DTC](#page-11-3) iden-

<span id="page-78-2"></span>**[SWS\_DM\_00065] Always supported availability of the group of all DTCs** d The DM shall provide by default the [DTC group](#page-12-13) 'GroupOfAllDTCs' assigned to the DTC group identifier 0xFFFFFF. This is DTC group contains always all configured DTCs. c

<span id="page-78-3"></span>**[SWS\_DM\_CONSTR\_00082] Restriction on the configuration of the DTC group GroupOfAllDTCs** d The Dm shall ignore any configuration of a [DiagnosticTrou-](#page-187-1)

A configuration of the DTC group 0xFFFFFF via [DiagnosticTroubleCode-](#page-187-1)[Group](#page-187-1).[groupNumber](#page-187-2) is not required. Within the [DM](#page-11-2) basically all services and diagnostic requests having a [DTC](#page-11-3) as input parameter accept also [DTC group](#page-12-13). As result of this, the operation is applied on all [DTCs](#page-11-3) of that [DTC group](#page-12-13). To provide the reader a clear understanding if the [DTC](#page-11-3) also can be a [DTC group](#page-12-13), it is explicitly mentioned in this specification. In case a [DTC group](#page-12-13) is also valid, the [DTC group](#page-12-13) definition of this

Each DTC is stored in one of the supported event memories according to

**[SWS\_DM\_00083] Event memory destination of an DTC** d The existence of [Di](#page-187-0)[agnosticTroubleCodeProps](#page-187-0).[memoryDestination](#page-188-2) shall assign all DTCs referencing this [DiagnosticTroubleCodeProps](#page-187-0) to the [event memory](#page-12-17) referenced by [DiagnosticTroubleCodeProps](#page-187-0).[memoryDestination](#page-188-2). c*[\(SRS\\_Diag\\_04150\)](#page-18-8)*

<span id="page-78-5"></span>**[SWS\_DM\_CONSTR\_00084] Each DTC shall be assigned to an event memory destination** d The [DM](#page-11-2) shall only support [DTCs](#page-11-3) with a configured [DiagnosticTrou-](#page-187-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[bleCodeProps](#page-187-0).[memoryDestination](#page-188-2). c*[\(SRS\\_Diag\\_04150\)](#page-18-8)*

[bleCodeGroup](#page-187-1).[groupNumber](#page-187-2) with a value of 0xFFFFFF. c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

tifier [DiagnosticTroubleCodeGroup](#page-187-1).[groupNumber](#page-187-2) c*[\(TPS\\_DEXT\\_03014\)](#page-22-12)*

<span id="page-78-0"></span>**7.2.2.4.1.2 Groups**

*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

chapter applies.

79 of 223

<span id="page-78-1"></span>**7.2.2.4.2 Destination**

<span id="page-78-4"></span>[\[SWS\\_DM\\_00056\]](#page-76-1) and [\[SWS\\_DM\\_00057\]](#page-77-4).

valid [DTCs](#page-11-3) to identify the [group of DTCs](#page-12-13).

<span id="page-79-0"></span>**7.2.2.4.3 EnableConditions**

<span id="page-79-1"></span>**7.2.2.4.4 StorageConditions**

*[\(SRS\\_Diag\\_04192\)](#page-20-5)*

*[\(SRS\\_Diag\\_04192\)](#page-20-5)*

c*[\(SRS\\_Diag\\_04211\)](#page-21-12)*

80 of 223

<span id="page-79-2"></span>**7.2.2.4.5 DTC related data**

<span id="page-79-3"></span>[nosticEventToEnableConditionGroupMapping](#page-175-3)s.

[DiagnosticEnableCondition](#page-173-3)s are mapped to [DiagnosticEvent](#page-174-2)s by [Diag-](#page-175-3)

**[SWS\_DM\_00074] Handling of enable conditions** d If any of the enable conditions mapped to the [event](#page-12-3) are not fulfilled by a set [State](#page-134-1) field, the [DM](#page-11-2) shall ignore [Mon](#page-152-5)[itorAction](#page-152-5) ara::com events. Otherwise (all of the enable conditions mapped to the [event](#page-12-3) are fulfilled) shall accept and process the [MonitorAction](#page-152-5) ara::com events. c

In case the storage of event related data is triggered according to the [Diagnostic-](#page-166-0)[CommonProps](#page-166-0).[memoryEntryStorageTrigger](#page-167-2) configuration parameter, or in case the update of event related data is triggered according to the [DiagnosticFreeze-](#page-177-2)[Frame](#page-177-2).[trigger](#page-177-3) or [DiagnosticExtendedDataRecord](#page-176-5).[trigger](#page-177-4) configuration pa-

[DiagnosticStorageCondition](#page-186-4)s are mapped to [DiagnosticEvent](#page-174-2)s by [Diag-](#page-176-6)

**[SWS\_DM\_00379] Handling of storage conditions** d If any of the storage conditions mapped to the [event](#page-12-3) are not fulfilled by a set [State](#page-135-1) field, the [DM](#page-11-2) shall ignore [Moni](#page-152-5)[torAction](#page-152-5) ara::com events. Otherwise (all of the storage conditions mapped to the [event](#page-12-3) are fulfilled) shall accept and process the [MonitorAction](#page-152-5) ara::com events. c

<span id="page-79-5"></span>**[SWS\_DM\_00148] Persistent storage of event memory entries** d The [DM](#page-11-2) shall be

• snapshot data if configured (at least one corresponding [DiagnosticTrouble-](#page-187-0)

• extended data if configured (at least one corresponding [DiagnosticTrouble-](#page-187-0)[CodeProps](#page-187-0).[extendedDataRecord](#page-187-4) reference exists in the configuration)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

able to persistently store the status of all [DTCs](#page-11-3) and its DTC related data:

[CodeProps](#page-187-0).[freezeFrame](#page-187-3) reference exists in the configuration)

rameters, the [DM](#page-11-2) shall check all storage conditions assigned to the event.

<span id="page-79-4"></span>[nosticEventToStorageConditionGroupMapping](#page-176-6)s.

<span id="page-80-0"></span>**7.2.2.4.5.1 Triggering for data storage**

ration parameter. c*[\(SRS\\_Diag\\_04211\)](#page-21-12)*

*[\(SRS\\_Diag\\_04205,](#page-21-13) [SRS\\_Diag\\_04190\)](#page-20-8)*

<span id="page-80-2"></span>points in time.

81 of 223

<span id="page-80-1"></span>**7.2.2.4.5.2 Storage of snapshot record data**

<span id="page-80-6"></span>**[SWS\_DM\_00150] Primary trigger for event memory entry storage** d Creating and storing memory entries (incl. collecting DTC-related data) shall be triggered according to the [DiagnosticCommonProps](#page-166-0).[memoryEntryStorageTrigger](#page-167-2) configu-

Note that for updating snapshot record and extended data information record specific

<span id="page-80-4"></span>**[SWS\_DM\_00151] Snapshot record numeration** d In case [DiagnosticCommon-](#page-166-0)[Props](#page-166-0).[typeOfFreezeFrameRecordNumeration](#page-168-7) is set to calculated, snapshot records shall be numbered consecutively starting with 1 in their chronological order. If the parameter is set to configured, configured record numbers shall be used based on the [DiagnosticFreezeFrame](#page-177-2).[recordNumber](#page-177-5) configuration parameters of the

<span id="page-80-5"></span>**[SWS\_DM\_00152] Number of snapshot records for a DTC** d In case [Diagnostic-](#page-166-0)[CommonProps](#page-166-0).[typeOfFreezeFrameRecordNumeration](#page-168-7) is set to calculated, the number of snapshot records the [DM](#page-11-2) is able to store for a [DTC](#page-11-3) shall be determined by the [DiagnosticTroubleCodeProps](#page-187-0).[maxNumberFreezeFrameRecords](#page-188-3) configuration parameter. In case [DiagnosticCommonProps](#page-166-0).[typeOfFreezeFrameRe](#page-168-7)[cordNumeration](#page-168-7) is set to configured, the number of snapshot records is determined by the number of [DiagnosticFreezeFrame](#page-177-2)s configured for a DTC. c

Note that different snapshot records represent different snapshots collected in different

**[SWS\_DM\_00153] Triggering for snapshot record storage** d The data collection and the storage of the snapshot record shall be triggered by the [DiagnosticFreeze-](#page-177-2)[Frame](#page-177-2).[trigger](#page-177-3) configuration parameter. The data layout of snapshot records is defined by the [DiagnosticTroubleCodeProps](#page-187-0).[freezeFrameContent](#page-187-5) configuration class. Each referenced [DiagnosticDataIdentifier](#page-170-1) shall be captured in its order via the [DataIdentifier](#page-157-1) service interface. c*[\(SRS\\_Diag\\_04205,](#page-21-13) [SRS\\_Diag\\_04127\)](#page-18-9)*

<span id="page-80-3"></span>**[SWS\_DM\_00273] Notification event upon [snapshot record](#page-13-13) updates** d After the DM has captured and stored a new snapshot record or overwritten an existing snapshot record with new data, the DM shall update the ara::com field [SnapshotRecordUp-](#page-132-0)

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[dated](#page-132-0) of the service interface [DTCInformation](#page-131-1). c*[\(SRS\\_Diag\\_04148\)](#page-18-10)*

configuration options are available. For details check the following sections.

respective snapshot records. c*[\(SRS\\_Diag\\_04205,](#page-21-13) [SRS\\_Diag\\_04189\)](#page-20-7)*

<span id="page-81-0"></span>**7.2.2.4.5.3 Storage of extended data**

entry. c*[\(SRS\\_Diag\\_04206,](#page-21-14) [SRS\\_Diag\\_04190\)](#page-20-8)*

<span id="page-81-5"></span>data records is configurable.

*[SRS\\_Diag\\_04127\)](#page-18-9)*

82 of 223

<span id="page-81-1"></span>**7.2.2.4.6 Clearing DTCs**

<span id="page-81-6"></span>**[SWS\_DM\_00154] Number of extended data for a DTC** d The [DM](#page-11-2) shall store zero or one extended data for a [DTC](#page-11-3). Extended data consists of extended data records. If at least one [DiagnosticTroubleCodeProps](#page-187-0).[extendedDataRecord](#page-187-4) is configured for the corresponding DTC, the extended data shall be present in the event memory

Note that contrary to snapshot records, extended data records do not necessarily represent data collected in different points in time. Extended data consists of a configurable number of extended data records, which are all collected when the respective memory entry is created in the event memory. The update mechanism of extended

**[SWS\_DM\_00155] Extended data record numeration** d Extended data record numbers shall always be determined by the configuration. The [DiagnosticExtended-](#page-176-5)[DataRecord](#page-176-5).[recordNumber](#page-177-6) configuration parameter defines the record number for

<span id="page-81-4"></span>**[SWS\_DM\_00156] Triggering for extended data record storage and updates** d The data collection and storage of the extended data record shall be triggered by the [DiagnosticCommonProps](#page-166-0).[memoryEntryStorageTrigger](#page-167-2) trigger condition. Updating extended data records after being first stored, shall be configurable with the [DiagnosticExtendedDataRecord](#page-176-5).[update](#page-177-7) configuration parameter. The data layout of extended data record is defined by the order of [DiagnosticEx](#page-176-5)[tendedDataRecord](#page-176-5).[recordElement](#page-177-8). Each [DiagnosticDataElement](#page-170-0) shall be captured in its order via the [DataElement](#page-155-2) service interface. c*[\(SRS\\_Diag\\_04206,](#page-21-14)*

Clearing a [DTC](#page-11-3) or a [DTC group](#page-12-13) is the ability of the [DM](#page-11-2) to reset the DTC status byte

<span id="page-81-2"></span>**[SWS\_DM\_00116] Clearing a [DTC group](#page-12-13)** d When the DM is about to clear a [DTC](#page-12-13) [group](#page-12-13) is shall apply the same clear operation process as for a single [DTC](#page-11-3) on all the

<span id="page-81-3"></span>**[SWS\_DM\_00117] Clearing a DTC** d When the [DM](#page-11-2) is about to clear a [DTC](#page-11-3) it shall reset the event and UDS DTC status bytes and clear the [snapshot records](#page-13-13) and

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

and deleting DTC assigned snapshot records and extended data records.

[DTCs](#page-11-3) of the [DTC group](#page-12-13) which is cleared. c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

[extended data records](#page-12-18) stored for this [DTC](#page-11-3). c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

each extended data record. c*[\(SRS\\_Diag\\_04206,](#page-21-14) [SRS\\_Diag\\_04189\)](#page-20-7)*

<span id="page-82-0"></span>**7.2.2.4.6.1 Locking of the DTC clearing process by an client**

chapter describes the [DM](#page-11-2) behavior in this situations.

[nation](#page-178-1). c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

83 of 223

<span id="page-82-1"></span>**7.2.2.4.6.2 ClearConditions**

<span id="page-82-8"></span>[bleCodeUdsToClearConditionGroupMapping](#page-189-1)s.

are fulfilled) the clear is allowed. c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

The [DM](#page-11-2) supports more than one diagnostic clients as described in section [7.2.1.1.1.](#page-31-0) All configured clients can simultaneously send a ClearDTC diagnostic request. This

<span id="page-82-4"></span>**[SWS\_DM\_00144] Parallel clearing DTCs in different [DiagnosticMemoryDesti](#page-178-1)[nation](#page-178-1)** d The DM shall support parallel clearing of DTCs if the target of the clear DTC operation is a different [DiagnosticMemoryDestination](#page-178-1). c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

<span id="page-82-5"></span>**[SWS\_DM\_00145] Allow only one simultaneous clear DTC operation for one [Di](#page-178-1)[agnosticMemoryDestination](#page-178-1)** d If a diagnostic client is clearing the DTCs of a [Di](#page-178-1)[agnosticMemoryDestination](#page-178-1) the DM shall lock the clear DTC operation for all other clients requesting to clear the DTCs of the same [DiagnosticMemoryDesti-](#page-178-1)

<span id="page-82-6"></span>**[SWS\_DM\_00146] Unlock clear DTC operation for one [DiagnosticMemoryDes](#page-178-1)[tination](#page-178-1)** d After the DM has finished the clear DTC operation, it shall unlock the clear DTC operation for this [DiagnosticMemoryDestination](#page-178-1). c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

<span id="page-82-7"></span>**[SWS\_DM\_00147] Behavior while trying to clear DTCs on a locked [Diagnos](#page-178-1)[ticMemoryDestination](#page-178-1)** d If the DM is requested to clear DTCs of a [Diagnos](#page-178-1)[ticMemoryDestination](#page-178-1) and the DM has locked this [DiagnosticMemoryDesti](#page-178-1)[nation](#page-178-1) for clearing DTCs according to [\[SWS\\_DM\\_00144\]](#page-82-4), the DM shall refuse the second clear DTC operation and shall return a NRC 0x22 (ConditionsNotCorrect). c

In certain situations it is desirable to avoid that a [DTC](#page-11-3) is cleared from the [event mem](#page-12-17)[ory](#page-12-17). [DiagnosticClearCondition](#page-165-4)s are mapped to [DTC](#page-11-3)s by [DiagnosticTrou-](#page-189-1)

**[SWS\_DM\_00481] Handling of [DiagnosticClearCondition](#page-165-4)s** d If any of the clear conditions mapped to the [DTC](#page-11-3) to be cleared are not fulfilled by a set to false [State](#page-136-1) field, the clear is forbidden. Otherwise (all of the clear conditions mapped to the [DTC](#page-11-3)

The effect of a forbidden clear [DTC](#page-11-3) operation is described in the requirements below:

<span id="page-82-2"></span>**[SWS\_DM\_00123] Block status byte clearing during a clear DTC operation** d If the [DM](#page-11-2) is requested to clear a [DTC](#page-11-3) with a forbidden clear according to [\[SWS\\_DM\\_00481\]](#page-82-8) and a [DiagnosticEventToTroubleCodeUdsMapping](#page-176-0) exists with a mapping from this [DTC](#page-11-3) to an [event](#page-12-3) and the [event](#page-12-3) has [DiagnosticEvent](#page-174-2).[clearEventBehav](#page-174-4)[ior](#page-174-4) set to [noStatusByteChange](#page-166-4), the [DM](#page-11-2) shall not change the [DTC](#page-11-3) status byte. c

<span id="page-82-3"></span>**[SWS\_DM\_00124] Limited status byte clearing during a clear DTC operation** d If the [DM](#page-11-2) is requested to clear a [DTC](#page-11-3) with a forbidden clear according

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

to [\[SWS\\_DM\\_00481\]](#page-82-8) and a [DiagnosticEventToTroubleCodeUdsMapping](#page-176-0) exists with a mapping from this [DTC](#page-11-3) to an [event](#page-12-3) and the [event](#page-12-3) has [Diagnos](#page-174-2)[ticEvent](#page-174-2).[clearEventBehavior](#page-174-4) set to [onlyThisCycleAndReadiness](#page-166-5), the [DM](#page-11-2)

**[SWS\_DM\_00121] Forbidden clearing of snapshot records and extended data records** d If the [DM](#page-11-2) is requested to clear a [DTC](#page-11-3) with a forbidden clear according to [\[SWS\\_DM\\_00481\]](#page-82-8) the [DM](#page-11-2) shall leave all snapshot records and extended data records

Besides the UDS request ClearDiagnosticInformation according to section [7.2.1.6.5.1](#page-48-0) the DM supports the use case that the fault memory is cleared by an application call. One of the use cases is clearing of user-defined fault memory for diagnostic implementation without the ISO 14229-1[\[1\]](#page-13-2) extension as described in section [7.2.1.6.5.1.](#page-48-0) This could be realized using a dedicated diagnostic routine service, whose application is in

<span id="page-83-2"></span>**[SWS\_DM\_00260] instances of interface ClearDTC** d The DM shall offer for every configured [DiagnosticMemoryDestination](#page-178-1) a specific instance of the [Diagnos-](#page-133-2)

<span id="page-83-4"></span>**[SWS\_DM\_00262] Common semantic behavior for ClearDTC triggered via diagnostics or application** d The clear DTC operation itself is semantically identical, independent if triggered via diagnostic service or application method call. All requirements

<span id="page-83-3"></span>**[SWS\_DM\_00261] Usage of ClearDTC Interface** d If the method [Clear](#page-133-1) of the [Diag](#page-133-2)[nosticMemory](#page-133-2) interface is called, the DM shall clear the [DTC](#page-11-3) or [DTC group](#page-12-13) provided in the parameter [DTC](#page-133-3). The clear DTC shall clear the fault memory associated to the

<span id="page-83-5"></span>**[SWS\_DM\_00263] ClearDTC call on invalid DTC or DTCgroup** d If the method [Clear](#page-133-1) of the [DiagnosticMemory](#page-133-2) interface is called and the parameter [DTC](#page-133-3) has no matching configured DTC group according to [\[SWS\\_DM\\_00064\]](#page-78-6) or configured DTC by [DiagnosticTroubleCodeUds](#page-188-0).[udsDtcValue](#page-188-1), the DM shall trigger the error

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

shall set the [DTC](#page-11-3) status byte:

<span id="page-83-1"></span>c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

• Bit 1 TestFailedThisOperationCycle to '0'

• Bit 5 TestFailedSinceLastClear to '0'

for this [DTC](#page-11-3) unchanged. c*[\(SRS\\_Diag\\_04117\)](#page-18-2)*

charge of the clearing process.

84 of 223

[ticMemory](#page-133-2) interface. c*[\(SRS\\_Diag\\_04194\)](#page-20-9)*

for clear DTC apply in either case. c*[\(SRS\\_Diag\\_04194\)](#page-20-9)*

instance of the clearDTC interface only. c*[\(SRS\\_Diag\\_04194\)](#page-20-9)*

<span id="page-83-6"></span>WRONG\_DTC for that method call. c*[\(SRS\\_Diag\\_04194\)](#page-20-9)*

<span id="page-83-0"></span>**7.2.2.4.6.3 DTC clearing triggered by application**

• Bit 4 TestNotCompletedSinceLastClear to '1'

• Bit 6 TestNotCompletedThisOperationCycle to '1'.

**[SWS\_DM\_00265] ClearDTC called while another clear operation is in progress** d If the method [Clear](#page-133-1) of the [DiagnosticMemory](#page-133-2) interface is called and another clear DTC operation is currently in progress, the DM shall trigger the error BUSY. c

<span id="page-84-8"></span>**[SWS\_DM\_00266] ClearDTC processing in case of memory errors** d If the method [Clear](#page-133-1) of the [DiagnosticMemory](#page-133-2) interface is called and the DM detects physical memory errors and thus cannot guarantee that the clear operation was done success-

<span id="page-84-9"></span>**[SWS\_DM\_00267] Possible failure of ClearDTC** d If the method [Clear](#page-133-1) of the [DiagnosticMemory](#page-133-2) interface is called and the clear operation fails due to the reasons according to [\[SWS\\_DM\\_00122\]](#page-47-0), the DM shall trigger the error FAILED. c

<span id="page-84-1"></span>**[SWS\_DM\_00237] Aging** d The [DM](#page-11-2) shall only support [aging](#page-12-19) for DTCs if the corresponding [DiagnosticTroubleCodeProps](#page-187-0).[agingAllowed](#page-187-6) configuration param-

<span id="page-84-2"></span>**[SWS\_DM\_00238] Aging and healing** d If an indicator is configured for the corresponding event, the process of aging (counting of aging counter) shall be started only after the healing is completed ('warningIndicatorRequested' bit is set to 0). c

<span id="page-84-3"></span>**[SWS\_DM\_00239] Aging counter** d The [DM](#page-11-2) shall support an aging counter for each

Note that this counter shall be available as internal data element of extended data or

**[SWS\_DM\_00240] Processing the aging counter** d The [DM](#page-11-2) shall only allow processing the aging counter if the related DTC is stored in the event memory and the status

<span id="page-84-5"></span>**[SWS\_DM\_00241] Aging cycle and threshold** d The [aging](#page-12-19) shall be calculated based on the referred DiagnosticOperationCycle via the reference [DiagnosticAging](#page-165-5).[ag](#page-165-6)[ingCycle](#page-165-6). The [DiagnosticAging](#page-165-5).[threshold](#page-165-7) defines the number of aging cycles until aging. If [agingRequiresTestedCycle](#page-167-3) is set the cycle shall only be considered in which the status was reported but not failed ('testNotCompletedThisOperationCycle' bit and 'testFailedThisOperationCycle' bit are set to 0). If the threshold is reached, the event memory entry shall be deleted (aged) from the event memory. c

**[SWS\_DM\_00242] Re-occurrence after aging** d The [DM](#page-11-2) shall handle the reoccurrence of unlearned events like new events, since they were previously deleted

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

is qualified as passed ('testFailed' bit is set to 0). c*[\(SRS\\_Diag\\_04133\)](#page-18-11)*

<span id="page-84-7"></span>from the event memory by aging. c*[\(SRS\\_Diag\\_04133\)](#page-18-11)*

fully, the DM shall trigger the error MEMORY\_ERROR. c*[\(SRS\\_Diag\\_04194\)](#page-20-9)*

*[\(SRS\\_Diag\\_04194\)](#page-20-9)*

*[\(SRS\\_Diag\\_04194\)](#page-20-9)*

<span id="page-84-0"></span>**7.2.2.4.7 Aging**

*[\(SRS\\_Diag\\_04133\)](#page-18-11)*

<span id="page-84-4"></span>snapshot record.

<span id="page-84-6"></span>*[\(SRS\\_Diag\\_04133\)](#page-18-11)*

85 of 223

eter is set. c*[\(SRS\\_Diag\\_04133\)](#page-18-11)*

event memory entry. c*[\(SRS\\_Diag\\_04133\)](#page-18-11)*

**[SWS\_DM\_00243] Aging-related UDS DTC status byte processing** d As a conse-

• 'testFailedSinceLastClear' conditionally, if [statusBitHandlingTest-](#page-168-8)[FailedSinceLastClear](#page-168-8) is set to [statusBitAgingAndDisplacement](#page-186-5)

<span id="page-85-2"></span>**[SWS\_DM\_00651] NumberOfStoredEntries** d The [DM](#page-11-2) shall provide the field NumberOfStoredEntries of DiagnosticEventMemory to return the number of event memory entries (DTCs) currently stored in the primary event memory where the status of a DTC is pendingDTC = 1 and/or confirmedDTC = 1. An update notification shall be sent whenever the number of NumberOfStoredEntries has changed. c*[\(SRS\\_Diag\\_04109\)](#page-17-8)*

Note: The reported number of NumberOfStoredEntries shall be identical to the response of ReadDTCInformation (0x19) service with sub-function 0x01 (reportNum-

The Autosar Diagnostic Extract Template (DEXT) [\[2\]](#page-13-3) is used for the DM configuration. By design this format is made as exchange format between the tools in the diagnostic workflow, in different steps data is added. To accommodate the fact that data is incomplete and refined in a later step, the DEXT [\[2\]](#page-13-3) allows most of the elements to be optional and added at a later point in time. However at the point in time, when the DEXT [\[2\]](#page-13-3) is used to configure the DM, a certain minimum content is required. In this chapter a loose list of DEXT [\[2\]](#page-13-3) constraints is given. The mentioned elements need to be present so that the DM can be configured. Also the reaction on such missing elements is implementation specific, it is stated that the DM will not be able to behave as described in the document. A possible but not mandatory reaction is to refuse the

<span id="page-85-3"></span>**[SWS\_DM\_CONSTR\_00168] Required operation cycles for diagnostic events** d Each [DiagnosticEvent](#page-174-2) requires exactly one [DiagnosticEventToOpera](#page-176-2)[tionCycleMapping](#page-176-2) referencing the [diagnosticEvent](#page-176-3) and one [DiagnosticOp-](#page-179-2)

<span id="page-85-4"></span>**[SWS\_DM\_CONSTR\_00206] Supported format for data identifier for VIN-DataIdentifier** d A [DiagnosticDataIdentifier](#page-170-1) with [representsVin](#page-170-2) set to true, requires that it aggregates only one [DiagnosticParameter](#page-179-6) which itself aggregates a [DiagnosticDataElement](#page-170-0) having a 17 byte uint8 array as [baseType](#page-195-0). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

quence of aging, the [DM](#page-11-2) shall set the following status bits to 0:

berOfDTCByStatusMask) and a DTCStatusMask set to 0x0C.

DM generation at all and forcing the user to provide complete data.

• 'confirmedDTC' unconditionally

<span id="page-85-0"></span>**7.2.2.4.8 NumberOfStoredEntries**

<span id="page-85-1"></span>**7.2.3 Required Configuration**

[erationCycle](#page-179-2). c*[\(SRS\\_Diag\\_04178\)](#page-19-8)*

*[\(SRS\\_Eth\\_00026\)](#page-22-5)*

86 of 223

c*[\(SRS\\_Diag\\_04140\)](#page-18-12)*

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-86-0"></span>**7.2.4 Diagnostic Data Management**

In various situations, the [Diagnostic Server](#page-12-2) facilitates reading or writing of particular diagnostic data. One needs to distinguish between internal and external diagnostic data. By definition, internal data is managed by the [Diagnostic Server](#page-12-2) itself, and external data is managed by external applications. In the latter case, communication between [Diagnostic Server](#page-12-2) and the external application takes place via Service Interfaces. There are several Service Interfaces defined concerning diagnostic data.

The purpose of this chapter is to describe the supported use-cases for handling diag-

Recall that a [DiagnosticDataIdentifier](#page-170-1) is composed of [DiagnosticParame](#page-179-6)[ter](#page-179-6)s each of which aggregates a single [DiagnosticDataElement](#page-170-0). In different use cases, it is required to manage diagnostic data either on the level of [Diagnostic-](#page-170-1)

A [DiagnosticDataElement](#page-170-0) is called [internal](#page-13-14) if there exists a [DiagnosticDem-](#page-172-4)[ProvidedDataMapping](#page-172-4) referencing this [DiagnosticDataElement](#page-170-0), otherwise it is

Table [7.2](#page-86-2) gives a list of the supported [internal](#page-13-14) [DiagnosticDataElement](#page-170-0)s, where

**Data Provider** refers to the NameToken defined in the role of [dataProvider](#page-172-5) of the

**Context** defines the exclusive context in which this [DiagnosticDataElement](#page-170-0) is de-

<span id="page-86-2"></span>**Data Provider Content Format Context**

DEM\_CURRENT\_FDC Fault Detection Counter of contextual [DTC](#page-11-3) 1 byte DEM

[DTC](#page-11-3)– Cycles since first failed

[DTC](#page-11-3) – Cycles since last failed

— AUTOSAR CONFIDENTIAL —

[DTC](#page-11-3) – Failed cycles

Up-counting aging counter of contextual [DTC](#page-11-3), starting at 1 when aging starts

Operation Cycle Counter of contextual

Operation Cycle Counter of contextual

[DataIdentifier](#page-170-1) or on the fine granular level of [DiagnosticDataElement](#page-170-0)s.

nostic data and the way how to configure each use-case within the [DEXT](#page-11-5).

<span id="page-86-1"></span>**7.2.4.1 Internal and External Diagnostic Data Elements**

associated [DiagnosticDemProvidedDataMapping](#page-172-4),

DEM\_AGINGCTR\_DOWNCNT Down-counting aging counter of contextual [DTC](#page-11-3)

DEM\_AGINGCTR\_UPCNT Up-counting aging counter of contextual [DTC](#page-11-3)

DEM\_FAILED\_CYCLES Operation Cycle Counter of contextual

**Format** describes the data format of the [DiagnosticDataElement](#page-170-0).

called an [external](#page-13-14) [DiagnosticDataElement](#page-170-0).

**Content** describes the actual content of the data,

fined (if applicable).

DEM\_AGINGCTR\_UPCNT\_

DEM\_CYCLES\_SINCE\_LAST\_

DEM\_CYCLES\_SINCE\_

FIRST\_ACTIVE

FIRST\_FAILED

FAILED

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DEM

1 byte DCM

1 byte DCM

Fault Detection Counter maximum value during current operation cycle of contex-

Fault Detection Counter maximum value

fer to DemDTCSignificance) (0 = OC-

since last clear of contextual [DTC](#page-11-3)

DEM\_OCCCTR Occurrence counter of contextual [DTC](#page-11-3) 1 byte DEM

CURRENCE, 1 = FAULT)

[tic Conversation](#page-12-11)

DEM\_PRIORITY Priority of the contextual [DTC](#page-11-3) 1 byte DEM

[agnostic Conversation](#page-12-11)

**Table 7.2: Supported [internal](#page-13-14) [DiagnosticDataElement](#page-170-0)s**

<span id="page-87-0"></span>**[SWS\_DM\_00393] Retrieving data for [internal](#page-13-14) [DiagnosticDataElement](#page-170-0)s** d If [DM](#page-11-2) requires to provide or store data configured as [internal](#page-13-14) [DiagnosticDataEle](#page-170-0)[ment](#page-170-0) which is supported by the [Diagnostic Server](#page-12-2) according to Table [7.2,](#page-86-2) then [DM](#page-11-2) shall use the respective internally managed data value as defined in Table [7.2.](#page-86-2) c

<span id="page-87-1"></span>**[SWS\_DM\_CONSTR\_00394] [Internal](#page-13-14) [DiagnosticDataElement](#page-170-0)s are readonly** d A [DiagnosticDataIdentifier](#page-170-1) referenced by a [DiagnosticWrite-](#page-189-0)[DataByIdentifier](#page-189-0) service shall not contain any [internal](#page-13-14) [Diagnostic-](#page-170-0)

An [internal](#page-13-14) [DiagnosticDataElement](#page-170-0) is called DCM-exclusive resp. DEMexclusive if the context of the name token described in Table [7.2](#page-86-2) is set accordingly. The implicit restriction of such [DiagnosticDataElement](#page-170-0)s to the context in which they are defined is made explicit in the following requirements. These requirements are formulated in a way that Table [7.2](#page-86-2) might in future be extended by [internal](#page-13-14) [Di](#page-170-0)[agnosticDataElement](#page-170-0)s not restricted to exclusive use within a DCM resp. DEM

**[SWS\_DM\_CONSTR\_00395] Restriction on DEM-exclusive [Diagnostic-](#page-170-0)[DataElement](#page-170-0)s** d A [DiagnosticParameter](#page-179-6) containing a DEM-exclusive [inter](#page-13-14)[nal](#page-13-14) [DiagnosticDataElement](#page-170-0) shall not be contained in a [DiagnosticDataIden](#page-170-1)[tifier](#page-170-1) referenced by a [DiagnosticReadDataByIdentifier](#page-180-2), nor shall it be contained in a realization of [DiagnosticRoutineSubfunction](#page-181-8). c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

<span id="page-87-3"></span>**[SWS\_DM\_CONSTR\_00396] Restriction on DCM-exclusive [Diagnostic-](#page-170-0)[DataElement](#page-170-0)s** d A [DiagnosticParameter](#page-179-6) containing a DCM-exclusive [inter](#page-13-14)[nal](#page-13-14) [DiagnosticDataElement](#page-170-0) shall not be contained in a [DiagnosticDataIden](#page-170-1)[tifier](#page-170-1) referenced by a [DiagnosticDataIdentifierSet](#page-171-6) which is referenced by some [DiagnosticTroubleCodeProps](#page-187-0) in the role of [freezeFrameContent](#page-187-5), nor shall it be contained in a [DiagnosticExtendedDataRecord](#page-176-5). c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

tual [DTC](#page-11-3)

DEM\_OVFLIND Overflow indication of contextual [DTC](#page-11-3) (0 =

DEM\_SIGNIFICANCE Event significance of contextual [DTC](#page-11-3) (re-

DCM\_SESSION Current session of contextual [Diagnos-](#page-12-11)

DCM\_SECURITY\_LEVEL Current security level of contextual [Di-](#page-12-11)

False, 1 = True)

DEM\_MAX\_FDC\_DURING\_

DEM\_MAX\_FDC\_SINCE\_

CURRENT\_CYCLE

*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

<span id="page-87-2"></span>context.

88 of 223

[DataElement](#page-170-0). c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

LAST\_CLEAR

Note: The notion of [internal](#page-13-14) and [external](#page-13-14) is exclusively defined for [Diagnos-](#page-170-0)

<span id="page-88-2"></span>**[SWS\_DM\_00397] Retrieving data for [external](#page-13-14) [DiagnosticDataElement](#page-170-0)s** d If the [Diagnostic Server](#page-12-2) is required to read data configured as [external](#page-13-14) [Diag](#page-170-0)[nosticDataElement](#page-170-0), then the [Diagnostic Server](#page-12-2) shall utilize the associated [RPortPrototype](#page-191-0) typed by the [DataElement](#page-155-2) Service Interface and call its [Read](#page-155-3)

Note: In general, there are multiple instances of [DataElement](#page-155-2) Service Interface available in the running system. Which instance to choose for the given request to read an [external](#page-13-14) [DiagnosticDataElement](#page-170-0) is part of system integration. Support for this

The [Diagnostic Server](#page-12-2) supports multiple ways to read or write diagnostic data

[DataIdentifier](#page-170-1) independently as described in section [7.2.4.1,](#page-86-1)

• reading each [DiagnosticDataElement](#page-170-0) contained in the [Diagnostic-](#page-170-1)

• reading or writing the [DiagnosticDataIdentifier](#page-170-1) as a whole via the

• reading or writing the [DiagnosticDataIdentifier](#page-170-1) as a whole via the

The method to choose between these ways of data handling is by configuration of [DiagnosticMapping](#page-178-2)s refering to the [DiagnosticDataIdentifier](#page-170-1). This chapter describes the supported [DiagnosticMapping](#page-178-2)s and provides requirements on reading and writing [DiagnosticDataIdentifier](#page-170-1) reflecting the short description above.

There are multiple types of [DiagnosticMapping](#page-178-2)s related to [DiagnosticDataEle-](#page-170-0)

[DiagnosticDataIdenti-](#page-170-1)

**Table 7.3: Diagnostic Mappings**

— AUTOSAR CONFIDENTIAL —

[DiagnosticDataElement](#page-170-0) [DM](#page-11-2) internal data provider

[DiagnosticDataElement](#page-170-0) [SwcServiceDependency](#page-197-0)

[SwcServiceDependency](#page-197-0)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[DiagnosticDataElement](#page-170-0) [DataPrototype](#page-163-3)

**[DiagnosticMapping](#page-178-2) diagnostics endpoint target endpoint**

[fier](#page-170-1)

integration is provided by [DiagnosticMapping](#page-178-2)s described in section [7.2.4.2.1.](#page-88-1)

<span id="page-88-0"></span>**7.2.4.2 Reading and Writing Diagnostic Data Identifier**

defined as [DiagnosticDataIdentifier](#page-170-1):

[DataIdentifier](#page-157-1) service interface,

<span id="page-88-1"></span>**7.2.4.2.1 Supported Diagnostic Mappings**

[ment](#page-170-0)s and [DiagnosticDataIdentifier](#page-170-1):

[DiagnosticDemProvided-](#page-172-4)

[DiagnosticServiceSwMap-](#page-185-0)

[DiagnosticService-](#page-184-1)

[DiagnosticService-](#page-183-3)[DataIdentifierMapping](#page-183-3)

[DataMapping](#page-172-4)

[DataMapping](#page-184-1)

[ping](#page-185-0)

89 of 223

[GenericUDSService](#page-139-1) service interface.

[ticDataElement](#page-170-0)s and does not apply to [DiagnosticDataIdentifier](#page-170-1).

method. c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

The [DiagnosticDemProvidedDataMapping](#page-172-4) is used to distinguish between [in](#page-13-14)[ternal](#page-13-14) and [external](#page-13-14) [DiagnosticDataElement](#page-170-0) as described in section [7.2.4.1.](#page-86-1)

The [DiagnosticServiceDataMapping](#page-184-1) is currently not supported as input for the

The [DiagnosticServiceSwMapping](#page-185-0) maps a [DiagnosticDataElement](#page-170-0) in the role of [diagnosticDataElement](#page-185-2) to a [SwcServiceDependency](#page-197-0) in the role of

Note: The [DiagnosticServiceSwMapping](#page-185-0) also provides an indirect reference to a [DiagnosticDataIdentifier](#page-170-1) by means of referencing a [DiagnosticDataByI](#page-169-2)[dentifier](#page-169-2) in the role of [serviceInstance](#page-186-6) which itself references the [Diag](#page-170-1)[nosticDataIdentifier](#page-170-1) in the role of [dataIdentifier](#page-170-3). However, this variant of configuration shall not be used on [AP](#page-11-7), instead [DiagnosticServiceDataIden](#page-183-3)[tifierMapping](#page-183-3) shall be used. Main rational for this restriction is that [Diagnos](#page-185-0)[ticServiceSwMapping](#page-185-0) would allow for different configurations for reading and writing the same [DiagnosticDataIdentifier](#page-170-1). Instead, the [DiagnosticService-](#page-183-3)[DataIdentifierMapping](#page-183-3) shall be used to map a [DiagnosticDataIdentifier](#page-170-1)

The [DiagnosticServiceDataIdentifierMapping](#page-183-3) maps a [Diagnostic-](#page-169-2)[DataByIdentifier](#page-169-2) in the role of [diagnosticDataIdentifier](#page-183-4) to a [SwcSer-](#page-197-0)

Details regarding the modeling of diagnostic mappings can be found in the TPS Mani-

<span id="page-89-1"></span>**[SWS\_DM\_00401] Reading Diagnostic Data Identifier on Data Element level** d If the [Diagnostic Server](#page-12-2) is required to read data configured as [Diagnostic-](#page-170-1)[DataIdentifier](#page-170-1) and at least on of the [DiagnosticDataElement](#page-170-0)s aggregated in this [DiagnosticDataIdentifier](#page-170-1) is referenced by some [DiagnosticMap](#page-178-2)[ping](#page-178-2), then [Diagnostic Server](#page-12-2) shall retrieve the data by reading data from each [DiagnosticDataElement](#page-170-0) separately according to [\[SWS\\_DM\\_00393\]](#page-87-0) and

**[SWS\_DM\_00503] Reading Diagnostic Data Identifier by DataIdentifier interface** d If the [Diagnostic Server](#page-12-2) is required to read data configured as [Diagnos](#page-170-1)[ticDataIdentifier](#page-170-1) which is referenced by a [DiagnosticServiceDataIden](#page-183-3)[tifierMapping](#page-183-3) of [category](#page-190-0) DATA\_IDENTIFIER, then the [Diagnostic Server](#page-12-2) shall use the [DataIdentifier](#page-157-1) interface associated to the [DiagnosticDataIden-](#page-170-1)

<span id="page-89-3"></span>**[SWS\_DM\_00504] Reading Diagnostic Data Identifier by GenericUDSService interface** d If the [Diagnostic Server](#page-12-2) is required to read data configured as

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[viceDependency](#page-197-0) in the role of [mappedSwcServiceDependency](#page-183-5).

configuration of the [Diagnostic Server](#page-12-2).

to some application port.

fest Specification [\[12\]](#page-14-11).

90 of 223

[mappedSwcServiceDependencyInExecutable](#page-185-3).

<span id="page-89-0"></span>**7.2.4.2.2 Reading Diagnostic Data Identifier**

<span id="page-89-2"></span>[\[SWS\\_DM\\_00397\]](#page-88-2). c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

[tifier](#page-170-1) for reading the data. c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

[DiagnosticDataIdentifier](#page-170-1) which is referenced by a [DiagnosticService-](#page-183-3)[DataIdentifierMapping](#page-183-3) of [category](#page-190-0) GENERIC\_UDS\_SERVICE, then the [Diag](#page-12-2)[nostic Server](#page-12-2) shall use the instance of the [GenericUDSService](#page-139-1) interface referenced by the [DiagnosticServiceDataIdentifierMapping](#page-183-3) and call its [Han](#page-139-0)[dleMessage](#page-139-0) method with [SID](#page-139-2) set to 0x22 and [requestData](#page-139-3) set to the [id](#page-164-0) of the [DiagnosticDataIdentifier](#page-170-1). The [responseData](#page-139-4) is respectively composed of the requested [id](#page-164-0) and the content of every [dataRecord](#page-155-4) of the related [dataElement](#page-170-4).

<span id="page-90-1"></span>**[SWS\_DM\_00404] Default Service Interface for reading [DiagnosticDataIden](#page-170-1)[tifier](#page-170-1)** d If the [Diagnostic Server](#page-12-2) is required to read data configured as [DiagnosticDataIdentifier](#page-170-1) and none of the requirements [\[SWS\\_DM\\_00401\]](#page-89-1), [\[SWS\\_DM\\_00503\]](#page-89-2), [\[SWS\\_DM\\_00504\]](#page-89-3) applies, then the [Diagnostic Server](#page-12-2) shall utilize the associated [RPortPrototype](#page-191-0) typed by the [DataIdentifier](#page-157-1) Service In-

Note: The default configuration as described in [\[SWS\\_DM\\_00404\]](#page-90-1) assumes that there is a single instance of [PPortPrototype](#page-191-1) defined in the system matching the [RPort-](#page-191-0)[Prototype](#page-191-0) associated to the requested [DiagnosticDataIdentifier](#page-170-1) as defined in section [9.3.4.2.](#page-157-0) In this case, it is part of integration step to link these two ports.

<span id="page-90-3"></span>**[SWS\_DM\_00505] Writing Diagnostic Data Identifier by DataIdentifier interface** d If the [Diagnostic Server](#page-12-2) is required to write data configured as [Diagnos](#page-170-1)[ticDataIdentifier](#page-170-1) which is referenced by a [DiagnosticServiceDataIden](#page-183-3)[tifierMapping](#page-183-3) of [category](#page-190-0) DATA\_IDENTIFIER, then the [Diagnostic Server](#page-12-2) shall use the [DataIdentifier](#page-157-1) interface associated to the [DiagnosticDataIden-](#page-170-1)

**[SWS\_DM\_00506] Writing Diagnostic Data Identifier by GenericUDSService interface** d If the [Diagnostic Server](#page-12-2) is required to writing data configured as [DiagnosticDataIdentifier](#page-170-1) which is referenced by a [DiagnosticService-](#page-183-3)[DataIdentifierMapping](#page-183-3) of [category](#page-190-0) GENERIC\_UDS\_SERVICE, then the [Diag](#page-12-2)[nostic Server](#page-12-2) shall use the instance of the [GenericUDSService](#page-139-1) interface referenced by the [DiagnosticServiceDataIdentifierMapping](#page-183-3) and call its [Han](#page-139-0)[dleMessage](#page-139-0) method with [SID](#page-139-2) set to 0x2E and [requestData](#page-139-3) set to the [id](#page-164-0) of this [DiagnosticDataIdentifier](#page-170-1) followed by the data to be written to this [Diagnos-](#page-170-1)

<span id="page-90-2"></span>**[SWS\_DM\_00407] Default Service Interface for writing [DiagnosticDataIden](#page-170-1)[tifier](#page-170-1)** d If the [Diagnostic Server](#page-12-2) is required to write data configured as [DiagnosticDataIdentifier](#page-170-1) and none of the requirements [\[SWS\\_DM\\_00505\]](#page-90-3), [\[SWS\\_DM\\_00506\]](#page-90-4) applies, then the [Diagnostic Server](#page-12-2) shall utilize the associated [RPortPrototype](#page-191-0) typed by the [DataIdentifier](#page-157-1) Service Interface and call its

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

terface and call its [Read](#page-157-2) method. c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

<span id="page-90-0"></span>**7.2.4.2.3 Writing Diagnostic Data Identifier**

<span id="page-90-4"></span>[tifier](#page-170-1) for writing the data. c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

[ticDataIdentifier](#page-170-1). c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

[Write](#page-158-1) method. c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

91 of 223

c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

Note: The default configuration as described in [\[SWS\\_DM\\_00407\]](#page-90-2) assumes that there is a single instance of [PPortPrototype](#page-191-1) defined in the system matching the [RPort-](#page-191-0)[Prototype](#page-191-0) associated to the requested [DiagnosticDataIdentifier](#page-170-1) as defined in section [9.3.4.2.](#page-157-0) In this case, it is part of integration step to link these two ports.

<span id="page-91-1"></span>**[SWS\_DM\_00508] Reading DiagnosticDataIdentifier configured for representing [VIN](#page-12-8)** d If the [Diagnostic Server](#page-12-2) needs to read data configured as [Diagnos](#page-170-1)[ticDataIdentifier](#page-170-1) with attribute [representsVin](#page-170-2) set to true, the [Diagnostic](#page-12-2) [Server](#page-12-2) shall obtain it by using the method [Read](#page-159-0) of the service interface [VINInfor-](#page-159-1)

<span id="page-91-2"></span>**[SWS\_DM\_00509] Writing DiagnosticDataIdentifier configured for representing [VIN](#page-12-8)** d If the [Diagnostic Server](#page-12-2) needs to write data configured as [Diagnos](#page-170-1)[ticDataIdentifier](#page-170-1) with attribute [representsVin](#page-170-2) set to true, the [Diagnostic](#page-12-2) [Server](#page-12-2) shall call the method [Write](#page-159-2) of the service interface [VINInformation](#page-159-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-91-0"></span>**7.2.4.2.4 Reading and writing VIN data**

[mation](#page-159-1). c*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

*[\(SRS\\_Diag\\_04097\)](#page-17-4)*

<span id="page-92-0"></span>**8 API specification**

<span id="page-92-1"></span>**8.1 C++ UDS Transportlayer API Interfaces**

with a UDS Transportlayer implementation.

<span id="page-92-2"></span>**8.1.1 UDS Transportlayer Types**

<span id="page-92-6"></span>*Kind:* type alias

Table [8.1.](#page-92-6) c*()*

Table [8.2.](#page-92-7) c*()*

*Description:*

[8.3.](#page-93-2) c*()*

93 of 223

<span id="page-92-3"></span>**8.1.1.1 uds\_transport::ByteVector**

*Scope:* namespace ara::diag::uds\_transport *Derived from:* typedef ara::core::Span<uint8\_t>

*Description:* This is the type of ByteVector.

<span id="page-92-4"></span>**8.1.1.2 uds\_transport::ChannelID**

*Scope:* namespace ara::diag::uds\_transport

*Syntax:* using ara::diag::uds\_transport::ChannelID = uint32\_t; *Header file:* #include "ara/diag/uds\_transport/protocol\_types.h"

<span id="page-92-7"></span>*Kind:* type alias

*Derived from:* typedef uint32\_t

<span id="page-92-5"></span>**8.1.1.3 uds\_transport::Priority**

*Header file:* #include "ara/diag/uds\_transport/protocol\_types.h"

This chapter lists all provided and required C++ API interfaces of the [DM](#page-11-2) for interaction

<span id="page-92-9"></span>**[SWS\_DM\_00338]** d The type alias ara::diag::uds\_transport::ByteVector is defined in

**Table 8.1: type alias ara::diag::uds\_transport::ByteVector**

<span id="page-92-8"></span>**[SWS\_DM\_00337]** d The type alias ara::diag::uds\_transport::ChannelID is defined in

**Table 8.2: type alias ara::diag::uds\_transport::ChannelID**

<span id="page-92-10"></span>**[SWS\_DM\_00451]** d The type alias ara::diag::uds\_transport::Priority is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Syntax:* using ara::diag::uds\_transport::ByteVector = ara::core::Span<uint8\_t>;

<span id="page-93-2"></span>*Kind:* type alias

*Description:*

in Table [8.4.](#page-93-3) c*()*

*Description:*

94 of 223

<span id="page-93-3"></span>*Kind:* type alias

defined in Table [8.5.](#page-93-4) c*()*

<span id="page-93-4"></span>*Kind:* type alias

*Derived from:* typedef uint8\_t

*Scope:* namespace ara::diag::uds\_transport

<span id="page-93-0"></span>**8.1.1.4 uds\_transport::ProtocolKind**

*Derived from:* typedef ara::core::String

*Scope:* namespace ara::diag::uds\_transport

<span id="page-93-1"></span>**8.1.1.5 uds\_transport::UdsMessageConstPtr**

*Scope:* namespace ara::diag::uds\_transport

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

*Syntax:* using ara::diag::uds\_transport::ProtocolKind = ara::core::String;

*Header file:* #include "ara/diag/uds\_transport/protocol\_types.h"

*Syntax:* using ara::diag::uds\_transport::Priority = uint8\_t; *Header file:* #include "ara/diag/uds\_transport/protocol\_types.h"

**Table 8.3: type alias ara::diag::uds\_transport::Priority**

<span id="page-93-6"></span>**[SWS\_DM\_00452]** d The type alias ara::diag::uds\_transport::ProtocolKind is defined

**Table 8.4: type alias ara::diag::uds\_transport::ProtocolKind**

<span id="page-93-5"></span>**[SWS\_DM\_00304]** d The type alias ara::diag::uds\_transport::UdsMessageConstPtr is

*Derived from:* typedef std::unique\_ptr<const UdsMessage, std::function<void(const UdsMessage\*)» *Syntax:* using ara::diag::uds\_transport::UdsMessageConstPtr = std::unique\_ptr<const UdsMessage,

*Description:* This is the unique\_ptr for constant UdsMessages containing a custom deleter as provided by the generic/core DM part towards the UdsTransportLayer-Plugin.

ConstPtr shall behave like a std::unique\_ptr<const UdsMessage>! *Notes:* How the exact typedef for UdsMessageConstPtr looks like, is up to the DM product vendor. I.e.

> ConstPtr shall behave like a std::unique\_ptr<const UdsMessage>! **Table 8.5: type alias ara::diag::uds\_transport::UdsMessageConstPtr**

> > — AUTOSAR CONFIDENTIAL —

How the exact typedef for UdsMessageConstPtr looks like, is up to the DM product vendor. I.e. how f.i. the deleter signature looks like ... basically the minimal agreement is: UdsMessage

how f.i. the deleter signature looks like ... basically the minimal agreement is: UdsMessage

Document ID 723: AUTOSAR\_SWS\_Diagnostics

std::function<void(const UdsMessage\*)»;

<span id="page-94-0"></span>**8.1.1.6 uds\_transport::UdsMessagePtr**

*Scope:* namespace ara::diag::uds\_transport

fined in Table [8.6.](#page-94-3) c*()*

<span id="page-94-3"></span>*Kind:* type alias

<span id="page-94-6"></span>**[SWS\_DM\_00303]** d The type alias ara::diag::uds\_transport::UdsMessagePtr is de-

*Derived from:* typedef std::unique\_ptr<UdsMessage, std::function<void(UdsMessage\*)» *Syntax:* using ara::diag::uds\_transport::UdsMessagePtr = std::unique\_ptr<UdsMessage,

behave like a std::unique\_ptr<UdsMessage>!

behave like a std::unique\_ptr<UdsMessage>!

*Syntax:* using ara::diag::uds\_transport::UdsTransportProtocolHandlerID = uint8\_t;

*Description:* UdsTransportProtocolHandler are flexible "plugins", which need an identification.

*Description:* This is the unique\_ptr for UdsMessages containing a custom deleter as provided by the generic/core DM part towards the UdsTransportLayer-Plugin.

*Notes:* How the exact typedef for UdsMessagePtr looks like, is up to the DM product vendor. I.e. how

**Table 8.6: type alias ara::diag::uds\_transport::UdsMessagePtr**

<span id="page-94-7"></span>**[SWS\_DM\_00336]** d The type alias ara::diag::uds\_transport::UdsTransportProtocol

**Table 8.7: type alias ara::diag::uds\_transport::UdsTransportProtocolHandlerID**

<span id="page-94-5"></span>**[SWS\_DM\_00291]** d The class ara::diag::uds\_transport::UdsMessage is defined in Ta-

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

How the exact typedef for UdsMessagePtr looks like, is up to the DM product vendor. I.e. how f.i. the deleter signature looks like ... basically the minimal agreement is: UdsMessagePtr shall

f.i. the deleter signature looks like ... basically the minimal agreement is: UdsMessagePtr shall

std::function<void(UdsMessage\*)»;

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

<span id="page-94-1"></span>**8.1.1.7 uds\_transport::UdsTransportProtocolHandlerID**

HandlerID is defined in Table [8.7.](#page-94-4) c*()*

*Scope:* namespace ara::diag::uds\_transport

*Header file:* #include "ara/diag/uds\_transport/protocol\_types.h"

<span id="page-94-4"></span>*Kind:* type alias

<span id="page-94-2"></span>**8.1.2 UdsMessage Class**

ble [8.8.](#page-95-3) c*()*

95 of 223

*Derived from:* typedef uint8\_t

<span id="page-95-3"></span>*Kind:* class *Base class:* None

<span id="page-95-0"></span>**8.1.2.1 Types**

defined in Table [8.9.](#page-95-4) c*()*

<span id="page-95-4"></span>*Kind:* type alias

*Derived from:* uint16\_t

Map is defined in Table [8.10.](#page-95-5) c*()*

<span id="page-95-5"></span>*Kind:* type alias

96 of 223

*Syntax:* class UdsMessage

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

<span id="page-95-1"></span>**8.1.2.1.1 uds\_transport::UsdMessage::Address**

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h" *Description:* type for UDS source and target addresses

<span id="page-95-2"></span>**8.1.2.1.2 uds\_transport::UsdMessage::MetaInfoMap**

*Scope:* class ara::diag::uds\_transport::UdsMessage *Derived from:* ara::core::Map<ara::core::String, ara::core::String>

ara::core::String>; *Header file:* #include "ara/diag/uds\_transport/uds\_message.h" *Description:* Type for the meta information attached to a UdsMessage.

*Syntax:* using ara::diag::uds\_transport::UdsMessage::Address = uint16\_t;

ProtocolHandler read/write on it.

*Description:* class represents an UDS message exchanged between DM generic core (UdsTransport

request reception path or diagnostic response transmission path.

**Table 8.8: class ara::diag::uds\_transport::UdsMessage**

<span id="page-95-6"></span>**[SWS\_DM\_00293]** d The type alias ara::diag::uds\_transport::UdsMessage::Address is

**Table 8.9: type alias ara::diag::uds\_transport::UdsMessage::Address**

<span id="page-95-7"></span>**[SWS\_DM\_00294]** d The type alias ara::diag::uds\_transport::UdsMessage::MetaInfo

*Syntax:* using ara::diag::uds\_transport::UdsMessage::MetaInfoMap = ara::core::Map<ara::core::String,

**Table 8.10: type alias ara::diag::uds\_transport::UdsMessage::MetaInfoMap**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

ProtocolMgr) and a specific implementation of UdsTransportProtocolHandler on diagnostic

UdsMessage provides the storage for UDS requests/responses. Instances of UdsMessage (with optimized resource allocation) are only created by DM generic core. UdsTransport

<span id="page-96-0"></span>**8.1.2.1.3 uds\_transport::UsdMessage::TargetAddressType**

kFunctional= 1 –

*Syntax:* uds\_transport::ByteVector ara::diag::uds\_transport::UdsMessage::payload\_;

kPhysical= 0 – *Values:*

<span id="page-96-1"></span>**8.1.2.1.4 uds\_transport::UdsMessage::payload**

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

<span id="page-96-3"></span>**8.1.2.2.1 uds\_transport::UdsMessage::UdsMessage**

<span id="page-96-6"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::UdsMessage()

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

*Syntax:* inline UdsMessage ();

*Description:* type of target address in UdsMessage

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

Type is defined in Table [8.11.](#page-96-4) c*()*

<span id="page-96-4"></span>*Kind:* enum

defined in Table [8.12.](#page-96-5) c*()*

<span id="page-96-2"></span>**8.1.2.2 Methods**

sage is defined in Table [8.13.](#page-96-6) c*()*

*Kind:* function

*Visibility:* protected

97 of 223

<span id="page-96-5"></span>*Kind:* variable

*Type:* uds\_transport::ByteVector

*Description:* Payload of the uds message.

<span id="page-96-7"></span>**[SWS\_DM\_00296]** d The enum ara::diag::uds\_transport::UdsMessage::TargetAddress

**Table 8.11: enum ara::diag::uds\_transport::UdsMessage::TargetAddressType**

<span id="page-96-9"></span>**[SWS\_DM\_09028]** d The variable ara::diag::uds\_transport::UdsMessage::payload\_ is

**Table 8.12: variable ara::diag::uds\_transport::UdsMessage::payload\_**

<span id="page-96-8"></span>**[SWS\_DM\_09012]** d The function ara::diag::uds\_transport::UdsMessage::UdsMes-

*Description:* non public default ctor. The default ctor is protected as we want to forbid, that UdsTransport

**Table 8.13: function ara::diag::uds\_transport::UdsMessage::UdsMessage**

— AUTOSAR CONFIDENTIAL —

over UdsMessagePtrs to UdsTransportProtocolHandler.

Protocol handlers do create UdsMessages on its own! Only DM is allowed to create and hands

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-97-0"></span>**8.1.2.2.2 uds\_transport::UdsMessage::~UdsMessage**

<span id="page-97-3"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::~UdsMessage()

*Scope:* class ara::diag::uds\_transport::UdsMessage *Syntax:* inline virtual ~UdsMessage ();

*Description:* Destructing the uds message.

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

<span id="page-97-1"></span>**8.1.2.2.3 uds\_transport::UdsMessage::AddMetaInfo**

meta\_info)

*Scope:* class ara::diag::uds\_transport::UdsMessage

meta\_info);

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

<span id="page-97-2"></span>**8.1.2.2.4 uds\_transport::UdsMessage::GetPayload**

*Description:* add new metaInfo to this message.

sage is defined in Table [8.14.](#page-97-3) c*()*

Info is defined in Table [8.15.](#page-97-4) c*()*

*Kind:* function

*Return value:* None *Thread Safety:* unsafe

is defined in Table [8.16.](#page-98-1) c*()*

98 of 223

*Kind:* function

<span id="page-97-7"></span>**[SWS\_DM\_09010]** d The function ara::diag::uds\_transport::UdsMessage::~UdsMes-

**Table 8.14: function ara::diag::uds\_transport::UdsMessage::~UdsMessage**

<span id="page-97-6"></span>**[SWS\_DM\_00302]** d The function ara::diag::uds\_transport::UdsMessage::AddMeta

<span id="page-97-4"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::AddMetaInfo(std::shared\_ptr< const MetaInfoMap >

*Syntax:* virtual void AddMetaInfo (std::shared\_ptr< const MetaInfoMap >

*Parameters (in):* meta\_info meta information relevant for UdsMessage

already predefined meta-info keys for DoIP....)

*Notes:* typically called by the transport plugin to add channel specific meta-info. (see SWS - there are

**Table 8.15: function ara::diag::uds\_transport::UdsMessage::AddMetaInfo**

<span id="page-97-5"></span>**[SWS\_DM\_00300]** d The function ara::diag::uds\_transport::UdsMessage::GetPayload

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-98-1"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::GetPayload()

*Syntax:* inline virtual const uds\_transport::ByteVector& GetPayload () const ;

is allowed to do ressource allocation of buffer in the context of this call. *Notes:* marked as "unsafe" with regard to threadsafety as implementation is allowed to do ressource

**Table 8.16: function ara::diag::uds\_transport::UdsMessage::GetPayload**

<span id="page-98-4"></span>**[SWS\_DM\_00301]** d The function ara::diag::uds\_transport::UdsMessage::GetPayload

The entire payload (A\_Data) marked as "unsafe" with regard to threadsafety as implementation

needed by UdsTransportProtocolHandler impl. to fill the UdsMessage with data in RX path. I.e. UdsTransportProtocolHandler impl. gets the UdsMessage instance from call to UdsTransport ProtocolMgr::IndicateMessage() and then calls this method on it and write into returned uds\_transport::ByteVector. payload of the UDSMessage starting from SID. marked as "unsafe" with regard to threadsafety as implementation is allowed to do ressource allocation of buffer in

UdsTransportProtocolHandler impl. gets the UdsMessage instance from call to UdsTransport ProtocolMgr::IndicateMessage() and then calls this method on it and write into returned

marked as "unsafe" with regard to threadsafety as implementation is allowed to do ressource

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Return value:* const uds\_transport::ByteVector & The entire payload (A\_Data)

*Description:* Get the UDS message data starting with the SID (A\_Data as per ISO)

allocation of buffer in the context of this call.

*Syntax:* inline virtual uds\_transport::ByteVector& GetPayload ();

*Return value:* uds\_transport::ByteVector & payload of the UDSMessage starting from SID.

*Notes:* needed by UdsTransportProtocolHandler impl. to fill the UdsMessage with data in RX path. I.e.

**Table 8.17: function ara::diag::uds\_transport::UdsMessage::GetPayload**

<span id="page-98-3"></span>**[SWS\_DM\_00297]** d The function ara::diag::uds\_transport::UdsMessage::GetSa is de-

— AUTOSAR CONFIDENTIAL —

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

<span id="page-98-2"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::GetPayload()

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h" *Description:* return the underlying buffer for write access.

the context of this call.

uds\_transport::ByteVector.

<span id="page-98-0"></span>**8.1.2.2.5 uds\_transport::UdsMessage::GetSa**

allocation of buffer in the context of this call.

*Kind:* function

*Thread Safety:* unsafe

is defined in Table [8.17.](#page-98-2) c*()*

*Kind:* function

*Thread Safety:* unsafe

fined in Table [8.18.](#page-99-2) c*()*

<span id="page-99-2"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::GetSa()

*Syntax:* virtual Address GetSa () const noexcept;

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h" *Description:* Get the source address of the uds message.

<span id="page-99-0"></span>**8.1.2.2.6 uds\_transport::UdsMessage::GetTa**

<span id="page-99-3"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::GetTa()

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Syntax:* virtual Address GetTa () const noexcept;

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h" *Description:* Get the target address of the uds message.

<span id="page-99-1"></span>**8.1.2.2.7 uds\_transport::UdsMessage::GetTaType**

<span id="page-99-4"></span>*Symbol:* ara::diag::uds\_transport::UdsMessage::GetTaType()

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Return value:* Address The source address of the uds message.

**Table 8.18: function ara::diag::uds\_transport::UdsMessage::GetSa**

<span id="page-99-5"></span>**[SWS\_DM\_00298]** d The function ara::diag::uds\_transport::UdsMessage::GetTa is de-

**Table 8.19: function ara::diag::uds\_transport::UdsMessage::GetTa**

<span id="page-99-6"></span>**[SWS\_DM\_00299]** d The function ara::diag::uds\_transport::UdsMessage::GetTaType

*Return value:* Address The target address of the uds message.

The target address of the uds message.

*Syntax:* virtual TargetAddressType GetTaType () const noexcept;

*Return value:* TargetAddressType The target address type of the uds message. 5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

The source address of the uds message.

*Scope:* class ara::diag::uds\_transport::UdsMessage

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

fined in Table [8.19.](#page-99-3) c*()*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

is defined in Table [8.20.](#page-99-4) c*()*

*Kind:* function

The UdsTransportProtocolMgr used/provided by the

Document ID 723: AUTOSAR\_SWS\_Diagnostics

4

**Table 8.20: function ara::diag::uds\_transport::UdsMessage::GetTaType**

<span id="page-100-3"></span>**[SWS\_DM\_00315]** d The class ara::diag::uds\_transport::UdsTransportProtocolHan-

**Table 8.21: class ara::diag::uds\_transport::UdsTransportProtocolHandler**

<span id="page-100-2"></span>**8.1.3.1.1 uds\_transport::UdsTransportProtocolHandler::InitializationResult**

kInitializeFailed= 1 –

<span id="page-100-6"></span>**[SWS\_DM\_09017]** d The enum ara::diag::uds\_transport::UdsTransportProtocolHan-

**Table 8.22: enum ara::diag::uds\_transport::UdsTransportProtocolHandler::Initialization**

— AUTOSAR CONFIDENTIAL —

DM/DCM.

*Exception Safety:* noexcept *Thread Safety:* reentrant

dler is defined in Table [8.21.](#page-100-4) c*()*

<span id="page-100-4"></span>*Kind:* class *Base class:* None

<span id="page-100-1"></span>**8.1.3.1 Types**

**Result**

101 of 223

<span id="page-100-5"></span>*Kind:* enum

*Header file:* #include "ara/diag/uds\_transport/uds\_message.h"

<span id="page-100-0"></span>**8.1.3 UdsTransportProtocolHandler Class**

*Syntax:* class UdsTransportProtocolHandler

dler::InitializationResult is defined in Table [8.22.](#page-100-5) c*()*

kInitializeOk= 0 – *Values:*

*Description:* Result of Initialize handler.

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

transportprotocol\_manager\_

*Description:* Abstract Class, which a specific UDS Transport Protocol (plugin) shall subclass.

*Protected fields:* UdsTransportProtocolMgr &

*Description:* Get the target address type (phys/func) of the uds message.

The target address type of the uds message.

This is just a number/identification given by the DM core when instantiating a UdsTransportProtocol Handler instance to be able to distinguish it from other handler-plugins or built-in UdsTransport

this DM, with which UdsTransportProtocolHandler

Document ID 723: AUTOSAR\_SWS\_Diagnostics

ProtocolHandler implementations.

instance shall interact.

<span id="page-101-1"></span>**8.1.3.2.1 uds\_transport::UdsTransportProtocolHandler::UdsTransportProtocolHandler**

<span id="page-101-4"></span>**[SWS\_DM\_09015]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

<span id="page-101-5"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::UdsTransportProtocolHandler(const UdsTransportProtocolHandlerID handler\_id, UdsTransportProtocolMgr

*Syntax:* explicit inline UdsTransportProtocolHandler (const UdsTransport

ProtocolHandlerID handler\_id, UdsTransportProtocolMgr

**Table 8.23: function ara::diag::uds\_transport::UdsTransportProtocolHandler::UdsTrans-**

<span id="page-101-8"></span>**[SWS\_DM\_09016]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

**Table 8.24: function ara::diag::uds\_transport::UdsTransportProtocolHandler::~Uds**

<span id="page-101-7"></span>**[SWS\_DM\_00325]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

— AUTOSAR CONFIDENTIAL —

<span id="page-101-3"></span>**8.1.3.2.3 uds\_transport::UdsTransportProtocolHandler::GetHandlerID**

<span id="page-101-6"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::~UdsTransportProtocolHandler()

<span id="page-101-2"></span>**8.1.3.2.2 uds\_transport::UdsTransportProtocolHandler::~UdsTransport**

dler::~UdsTransportProtocolHandler is defined in Table [8.24.](#page-101-6) c*()*

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler *Syntax:* inline virtual ~UdsTransportProtocolHandler ();

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

*Description:* Destructor of UdsTransportProtocolHandler.

dler::GetHandlerID is defined in Table [8.25.](#page-102-4) c*()*

handler\_id the handler ID used by DM to identify this handler.

transport\_protocol\_mgr reference to UdsTransportProtocolMgr owned by

dler::UdsTransportProtocolHandler is defined in Table [8.23.](#page-101-5) c*()*

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler

&transport\_protocol\_mgr);

&transport\_protocol\_mgr)

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h" *Description:* Constructor of UdsTransportProtocolHandler.

<span id="page-101-0"></span>**8.1.3.2 Methods**

*Kind:* function

*Parameters (in):*

**portProtocolHandler**

*Kind:* function

**TransportProtocolHandler**

<span id="page-102-4"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::GetHandlerID()

*Return value:* UdsTransportProtocolHandlerID UdsTransportProtocolHandlerID.

<span id="page-102-0"></span>**8.1.3.2.4 uds\_transport::UdsTransportProtocolHandler::Initialize**

<span id="page-102-5"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::Initialize()

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler *Syntax:* virtual InitializationResult Initialize ()=0;

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

dler::NotifyReestablishment is defined in Table [8.27.](#page-102-6) c*()*

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler

channel\_id)

from its ctor.

*Syntax:* inline virtual UdsTransportProtocolHandlerID GetHandlerID () const ;

*Description:* Return the UdsTransportProtocolHandlerID, which was given to the implementation during

**Table 8.25: function ara::diag::uds\_transport::UdsTransportProtocolHandler::GetHan-**

<span id="page-102-2"></span>**[SWS\_DM\_00319]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

*Return value:* InitializationResult kInitializeOk if initialization was successful, else k

kInitializeOk if initialization was successful, else kInitializeFailed. **Table 8.26: function ara::diag::uds\_transport::UdsTransportProtocolHandler::Initialize**

<span id="page-102-1"></span>**8.1.3.2.5 uds\_transport::UdsTransportProtocolHandler::NotifyReestablishment**

<span id="page-102-3"></span>**[SWS\_DM\_00326]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-102-6"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::NotifyReestablishment(ChannelID

*Syntax:* virtual bool NotifyReestablishment (ChannelID channel\_id)=0;

InitializeFailed.

Must be called before Start(). The idea is to have "initialization" of handler-plugin separated

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler

UdsTransportProtocolHandlerID.

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

construction (ctor call).

dler::Initialize is defined in Table [8.26.](#page-102-5) c*()*

*Kind:* function

*Kind:* function

103 of 223

*Description:* Initializes handler.

*Kind:* function

**dlerID**

to UdsTransportProtocolMgr

fulfilled.

Mgr::ChannelReestablished()) if the given channel has been re-established after next Uds

based (e.g. a UDP based protocol), then the UdsTransportProtocolHandler shall call Uds TransportProtocolMgr::ChannelReestablished() after UdsTransportProtocolHandler::Start() as

: The detection/decision, whether the "same" client reconnects as before is an UdsProtocol Handler implementation specific decision. The general expectation is: If the channel is set up from exactly the same remote network-endpoint, it typically shall be given the same channelID (c\_y part of the tuple). To support this functionality the implementation at least has to store non-volatile, that this notification has to be done. Further it might be needed to store some additional connection specific info non-volatile to make sure, that the same channelID (c\_y part of the tuple) can be reassigned. This is the case if the mapping of protocol specific channel info -> channelID isn't a stable bijective mapping! Small example: The underlying network protocol, which UdsProtocolHandler implements is based on TCP. At the point in time, where the 0x11 SI request is received on channel identified by <p\_x, c\_y> the DM calls NotifyReestablishment() on this channelID. Now the implementation of UdsProtocolHandler stores non-volatile in the context of this call: the NetworkEndpoint (IP-address and port number) of the channelthe NetworkEndpoint (IP-address and port number) of the local port (because in this example, the UdsTransportProtocolHandler listens on/supports different ports)the channelID (c\_y part) it has currently assigned. After restart this channelID only shall be reused for a channel with exactly the same NetworkEndpoint addresses as stored non-volatile. If this channelID then gets reassigned, then UdsTransportProtocolMgr::ChannelReestablished() has to be called.

soon as it detects/assumes that the remote client/tester will be reachable again.

The main purpose of this method is to allow DM to provide an ECU-Reset (0x11 service), with configuration option "Pos. response AFTER reset". In this scenario the request for 0x11 will be received on a certain channel with identifying tuple <p\_x, c\_y> (GlobalChannelIdentifier). Then the ECU-Reset takes place and after ECU-Restart all UdsProtocolHandlers/plugins get restarted via call to UdsTransportProtocolHandler::Start(). Now there are two expectations, when this method has been called before and returned "true": IF the same remote client connects to the UdsProtocolHandler, it shall get a channel identification with the same identifying tuple <p\_x, c\_y> as last time.it shall call UdsTransportProtocolMgr::Channel

4 *Parameters (in):* channel\_id channelID, whose re-establishment shall be notified

*Return value:* bool true if notification request is accepted and can be

*Description:* Tells the UdsTransportProtocolHandler, that it shall notify the DM core via UdsTransportProtocol

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

**Reestablishment**

104 of 223

dler::Start is defined in Table [8.28.](#page-103-2) c*()*

*Syntax:* virtual void Start ()=0;

*Kind:* function

TransportProtocolHandler::Start().

Reestablished(GlobalChannelIdentifier<p\_x, c\_y>)

*Notes:* : IF the underlying network layer of the UdsTransportProtocolHandler isn't really connection

**Table 8.27: function ara::diag::uds\_transport::UdsTransportProtocolHandler::Notify**

<span id="page-103-1"></span>**[SWS\_DM\_00322]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-103-0"></span>**8.1.3.2.6 uds\_transport::UdsTransportProtocolHandler::Start**

<span id="page-103-2"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::Start()

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler

4

**Table 8.28: function ara::diag::uds\_transport::UdsTransportProtocolHandler::Start**

<span id="page-104-2"></span>**[SWS\_DM\_00323]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

other method but UdsTransportProtocolMgr::HandlerStopped() **Table 8.29: function ara::diag::uds\_transport::UdsTransportProtocolHandler::Stop**

<span id="page-104-3"></span>**[SWS\_DM\_00327]** d The function ara::diag::uds\_transport::UdsTransportProtocolHan-

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-104-5"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::Transmit(UdsMessageConstPtr

*Syntax:* virtual void Transmit (UdsMessageConstPtr message, ChannelID

starts just unnecessarily slows down DM startup.

<span id="page-104-0"></span>**8.1.3.2.7 uds\_transport::UdsTransportProtocolHandler::Stop**

<span id="page-104-4"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolHandler::Stop()

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler

*Description:* Method to indicate that this UdsTransportProtocolHandler should terminate.

Stopped(UdsTransportProtocolHandlerID)

<span id="page-104-1"></span>**8.1.3.2.8 uds\_transport::UdsTransportProtocolHandler::Transmit**

message, ChannelID channel\_id)

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolHandler

channel\_id)=0;

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

The implementation shall call its superclass Start() method as there might be some stack specific implementation. Implementation shall be asynchronous as DM might start many/different UdsTransportProtocolHandler in parallel and strong serialization of all those

If UdsTransportProtocolHandler has stopped, it shall call UdsTransportProtocolMgr::Handler

After return from Stop(), the handler-plugin shall NOT call to UdsTransportProtocolMgr with any

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h" *Description:* Start processing the implemented Uds Transport Protocol.

*Return value:* None

dler::Stop is defined in Table [8.29.](#page-104-4) c*()*

*Syntax:* virtual void Stop ()=0;

dler::Transmit is defined in Table [8.30.](#page-104-5) c*()*

*Kind:* function

105 of 223

*Kind:* function

*Return value:* None

Message::Ptr (unique\_ptr style). UdsTransport ProtocolHandler has to give back this Uds Message::Ptr via UdsTransportProtocol

Mgr::TransmitConfirmation() to signal, that it is done

4

*Parameters (in):*

*Return value:* None

defined in Table [8.31.](#page-105-4) c*()*

<span id="page-105-4"></span>*Kind:* class *Base class:* None

<span id="page-105-5"></span>*Kind:* type alias

*Description:*

<span id="page-105-1"></span>**8.1.4.1 Types**

**nelIdentifier**

106 of 223

*Header file:* #include "ara/diag/uds\_transport/protocol\_handler.h"

<span id="page-105-0"></span>**8.1.4 UdsTransportProtocolMgr Class**

*Syntax:* class UdsTransportProtocolMgr

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

Mgr::GlobalChannelIdentifier is defined in Table [8.32.](#page-105-5) c*()*

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

Protocol channel.

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolMgr *Derived from:* std::tuple<UdsTransportProtocolHandlerID, ChannelID>

*Description:* Transmit a Uds message via the underlying Uds Transport Protocol channel.

This transmit API covers T\_Data.req of ISO 14229-2 Figure 2. **Table 8.30: function ara::diag::uds\_transport::UdsTransportProtocolHandler::Transmit**

<span id="page-105-3"></span>**[SWS\_DM\_00306]** d The class ara::diag::uds\_transport::UdsTransportProtocolMgr is

**Table 8.31: class ara::diag::uds\_transport::UdsTransportProtocolMgr**

<span id="page-105-2"></span>**8.1.4.1.1 uds\_transport::UdsTransportProtocolMgr::GlobalChannelIdentifier**

*Syntax:* using ara::diag::uds\_transport::UdsTransportProtocolMgr::GlobalChannelIdentifier = std::tuple<UdsTransportProtocolHandlerID, ChannelID>;

<span id="page-105-6"></span>**[SWS\_DM\_09021]** d The type alias ara::diag::uds\_transport::UdsTransportProtocol

*Description:* Type of tuple to pack UdsTransportProtocolHandlerID and ChannelID together, to form a global

**Table 8.32: type alias ara::diag::uds\_transport::UdsTransportProtocolMgr::GlobalChan-**

— AUTOSAR CONFIDENTIAL —

unique (among all used UdsTransportProtocolHandlers within DM) identifier of a UdsTransport

Document ID 723: AUTOSAR\_SWS\_Diagnostics

message The message to be transmitted as a Uds

channel\_id identification of channel on which to transmit.

with this message.

<span id="page-106-0"></span>**8.1.4.1.2 uds\_transport::UdsTransportProtocolMgr::IndicationResult**

kIndicationOk= 0 – kIndicationOccupied= 1 – kIndicationOverflow= 2 –

kIndicationUnknownTargetAddress= 3 –

Mgr::IndicationResult is defined in Table [8.33.](#page-106-4) c*()*

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

Mgr::TransmissionResult is defined in Table [8.34.](#page-106-5) c*()*

kTransmitOk= 0 – *Values:*

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

Mgr::ChannelReestablished is defined in Table [8.35.](#page-106-6) c*()*

Identifier global\_channel\_id)

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolMgr

global\_channel\_id)=0;

<span id="page-106-4"></span>*Kind:* enum

<span id="page-106-5"></span>*Kind:* enum

*Values:*

*Description:*

*Description:*

107 of 223

<span id="page-106-2"></span>**8.1.4.2 Methods**

*Kind:* function

**sult**

<span id="page-106-9"></span>**[SWS\_DM\_00384]** d The enum ara::diag::uds\_transport::UdsTransportProtocol

**Table 8.33: enum ara::diag::uds\_transport::UdsTransportProtocolMgr::IndicationResult**

<span id="page-106-7"></span>**[SWS\_DM\_00307]** d The enum ara::diag::uds\_transport::UdsTransportProtocol

**Table 8.34: enum ara::diag::uds\_transport::UdsTransportProtocolMgr::TransmissionRe-**

<span id="page-106-3"></span>**8.1.4.2.1 uds\_transport::UdsTransportProtocolMgr::ChannelReestablished**

<span id="page-106-8"></span>**[SWS\_DM\_00313]** d The function ara::diag::uds\_transport::UdsTransportProtocol

<span id="page-106-6"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolMgr::ChannelReestablished(GlobalChannel

*Parameters (in):* global\_channel\_id transport protocol channel, which is available again. 5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Syntax:* virtual void ChannelReestablished (GlobalChannelIdentifier

<span id="page-106-1"></span>**8.1.4.1.3 uds\_transport::UdsTransportProtocolMgr::TransmissionResult**

kTransmitFailed= 1 –

the request. Ownership of the UdsMessage is given

Document ID 723: AUTOSAR\_SWS\_Diagnostics

back to the generic DM core here.

layer to session layer. It corresponds to T\_Data.ind of Figure 2 from ISO 14229-2. The behavior is asynchronously. I.e. the UdsMessage is handed over to Session Layer and it is expected, that it "instantly" returns, which means, that real processing of the message shall be done

4

*Description:* notification call from the given transport channel, that it has been reestablished since the last

**Table 8.35: function ara::diag::uds\_transport::UdsTransportProtocolMgr::Channel**

<span id="page-107-3"></span>**[SWS\_DM\_00311]** d The function ara::diag::uds\_transport::UdsTransportProtocol

*Parameters (in):* message The Uds message ptr (unique\_ptr semantics) with

*Description:* Hands over a valid received Uds message (currently this is only a request type) from transport

**Table 8.36: function ara::diag::uds\_transport::UdsTransportProtocolMgr::HandleMes-**

<span id="page-107-2"></span>**[SWS\_DM\_00314]** d The function ara::diag::uds\_transport::UdsTransportProtocol

<span id="page-107-5"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolMgr::HandlerStopped(UdsTransportProtocol

5

— AUTOSAR CONFIDENTIAL —

<span id="page-107-1"></span>**8.1.4.2.3 uds\_transport::UdsTransportProtocolMgr::HandlerStopped**

*Syntax:* virtual void HandlerStopped (UdsTransportProtocolHandlerID

<span id="page-107-4"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolMgr::HandleMessage(UdsMessagePtr

<span id="page-107-0"></span>**8.1.4.2.2 uds\_transport::UdsTransportProtocolMgr::HandleMessage**

(Re)Start from the UdsTransportProtocolHandler to which this channel belongs. To activate this notification a previous call to UdsTransportProtocolHandler::NotifyReestablishment() has to be done. See further documentation at UdsTransportProtocolHandler::NotifyReestablishment().

*Return value:* None

*Kind:* function

*Return value:* None

*Kind:* function

**sage**

108 of 223

**Reestablished**

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

Mgr::HandleMessage is defined in Table [8.36.](#page-107-4) c*()*

message)

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolMgr

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

asynchronously!

Mgr::HandlerStopped is defined in Table [8.37.](#page-107-5) c*()*

HandlerID handler\_id)

handler\_id)=0;

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolMgr

*Syntax:* virtual void HandleMessage (UdsMessagePtr message)=0;

4

*Description:* notification from handler, that it has stopped now (e.g. closed down network connections, freed

**Table 8.37: function ara::diag::uds\_transport::UdsTransportProtocolMgr::Handler**

<span id="page-108-1"></span>**[SWS\_DM\_00309]** d The function ara::diag::uds\_transport::UdsTransportProtocol

<span id="page-108-2"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolMgr::IndicateMessage(UdsMessage::Address

*Syntax:* virtual std::pair<IndicationResult, UdsMessagePtr> IndicateMessage

*Description:* Indicates a message start. This is an interface, which is just served/called by UdsTransport

**Table 8.38: function ara::diag::uds\_transport::UdsTransportProtocolMgr::IndicateMes-**

— AUTOSAR CONFIDENTIAL —

Message::TargetAddressType type, GlobalChannelIdentifier

source\_addr UDS source address of message target\_addr UDS target address of message

type indication whether its is phys/func request

priority the priority of the given message, used for

protocol\_kind identifier of protocol kind associated to message

ProtocolHandlers, which return true from UdsTransportProtocolHandlers::isStartOfMessage

This callback is expected as a reaction from handler to a call to UdsTransportProtocol

source\_addr, UdsMessage::Address target\_addr, UdsMessage::TargetAddressType type, GlobalChannelIdentifier global\_channel\_id, std::size\_t size, Priority priority, ProtocolKind

(UdsMessage::Address source\_addr, UdsMessage::Address target\_addr, Uds

global\_channel\_id, std::size\_t size, Priority priority, ProtocolKind

global\_channel\_id transport protocol channel on which message start happened size size in bytes of the UdsMessage starting from SID.

prioritization of conversations.

to the handler to get filled.

Pair of IndicationResult and a pointer to Uds Message owned/created by DM core and returned

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Parameters (in):* handler\_id indication, which plugin stopped.

<span id="page-108-0"></span>**8.1.4.2.4 uds\_transport::UdsTransportProtocolMgr::IndicateMessage**

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

resources, etc...)

Handler::Stop.

Mgr::IndicateMessage is defined in Table [8.38.](#page-108-2) c*()*

protocol\_kind)

*Return value:* std::pair< IndicationResult, Uds

MessagePtr >

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

IndicationSupported().

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolMgr

protocol\_kind)=0;

*Return value:* None

*Kind:* function

*Parameters (in):*

**sage**

109 of 223

**Stopped**

<span id="page-109-0"></span>**8.1.4.2.5 uds\_transport::UdsTransportProtocolMgr::NotifyMessageFailure**

Mgr::NotifyMessageFailure is defined in Table [8.39.](#page-109-4) c*()*

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

Mgr::TransmitConfirmation is defined in Table [8.40.](#page-109-5) c*()*

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolMgr

*Header file:* #include "ara/diag/uds\_transport/protocol\_mgr.h"

*Scope:* class ara::diag::uds\_transport::UdsTransportProtocolMgr

final HandleMessage() call.

message)

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None

*Parameters (in):*

**firmation**

110 of 223

**sageFailure**

<span id="page-109-2"></span>**[SWS\_DM\_00310]** d The function ara::diag::uds\_transport::UdsTransportProtocol

<span id="page-109-4"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolMgr::NotifyMessageFailure(UdsMessagePtr

*Parameters (in):* message the pointer to UdsMessage handed back over to the

*Description:* Indicates, that the message indicated via IndicateMessage() has failure and will not lead to a

**Table 8.39: function ara::diag::uds\_transport::UdsTransportProtocolMgr::NotifyMes-**

<span id="page-109-1"></span>**8.1.4.2.6 uds\_transport::UdsTransportProtocolMgr::TransmitConfirmation**

<span id="page-109-3"></span>**[SWS\_DM\_00312]** d The function ara::diag::uds\_transport::UdsTransportProtocol

<span id="page-109-5"></span>*Symbol:* ara::diag::uds\_transport::UdsTransportProtocolMgr::TransmitConfirmation(UdsMessageConst

*Description:* notification about the outcome of a transmit request called by core DM at the handler via Uds

This transmit API covers T\_Data.con of ISO 14229-2 Figure 2. **Table 8.40: function ara::diag::uds\_transport::UdsTransportProtocolMgr::TransmitCon-**

— AUTOSAR CONFIDENTIAL —

message for which message (created in IndicateMessage())

result Result of transmission. In case UDS message could

this is the confirmation.

TransmitFailed else.

be transmitted on network layer: kTransmitOk), k

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Syntax:* virtual void TransmitConfirmation (UdsMessageConstPtr message,

Ptr message, TransmissionResult result)

TransmissionResult result)=0;

TransportProtocolHandler::Transmit

session layer.

*Syntax:* virtual void NotifyMessageFailure (UdsMessagePtr message)=0;

<span id="page-110-0"></span>**8.1.5 Sequence Diagramms of UDS Transport Layer Interaction**

**Figure 8.1: UDS Transport Lifecycle**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-110-1"></span>**8.1.5.1 Lifecycle**

Implements UdsTransportProtocolMgr

DM Instance: DM\_Generic

<span id="page-111-0"></span>**8.1.5.2 UDS Request Processing**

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

112 of 223

**alt**

Instance1: UdsTransportProtocolHandlerImpl

Request: UdsMessage

:std::pair(kIndicationOccupied,UdsMessagePtr(nullptr)) || std::pair (kIndicationOverflow,UdsMessagePtr(nullptr))

IndicateMessage(UdsMessage::Address, UdsMessage::Address, UdsMessage:: TargetAddressType, GlobalChannelIdentifier, std::size\_t, std::shared\_ptr<const UdsMessage::

MetaInfoMap>): std::pair<IndicationResultType, UdsMessagePtr>

**UDS Pos/Neg Response Transmission**

**Figure 8.2: UDS Transport Request Processing**

— AUTOSAR CONFIDENTIAL —

AddMetaInfo(std::shared\_ptr<const MetaInfoMap>)

Prepare/Create MetaInfo()

Fill Payload From received UDS Request()

GetPayload(): udstransport::ByteVector&

HandleMessage(UdsMessagePtr)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Discard Bytes from UDS Request, which do not fit into provided message()

NotifyMessageFailure(UdsMessageConstPtr)

:std::pair(kIndicationOK, UdsMessagePtr)

UdsMessage()

> DM Instance: DM\_Generic

<span id="page-112-0"></span>**8.1.5.3 UDS Response Transmission**

UDS Response Tx()

:UdsTransportProtocolHandlerImpl

**alt Tx Result**

[Tx accepted by network layer]

GetPayload(): udstransport::ByteVector&

GetTaType(): TargetAddressType

GetTa(): Address

GetSa(): Address

[Tx NOT accepted by network layer]

**Figure 8.3: UDS Response Transmission**

— AUTOSAR CONFIDENTIAL —

Response: UdsMessage

Transmit(UdsMessageConstPtr, ChannelID)

TransmitConfirmation(messagePtr, kTransmitFailed)

TransmitConfirmation(messagePtr, kTransmitOk)

Implements UdsTransportProtocolMgr

UdsMessage()

Document ID 723: AUTOSAR\_SWS\_Diagnostics

:Diagnostic Client/Tester

> Instance2: UdsTransportProtocolHandlerImpl

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Persist network/transport protocol specific info, which identifies this ChannelID()

> Channel with ChannelID becomes available()

Instance1: UdsTransportProtocolHandlerImpl

<span id="page-113-0"></span>**8.1.5.4 Channel Reestablishment**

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

**Figure 8.4: UDS Transport Channel Reestablishment**

— AUTOSAR CONFIDENTIAL —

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

<span id="page-114-0"></span>**9 Service Interfaces**

Management.

level elements.

<span id="page-114-1"></span>**9.1 Type definitions**

<span id="page-114-3"></span>**9.1.1.1 ActivityStatusType**

*Derived from* uint8\_t

<span id="page-114-4"></span>**9.1.1.2 DiagnosticSessionType**

*Derived from* string

115 of 223

*Name* DiagnosticSessionType *Kind* TYPE\_REFERENCE

*Description* Represents the Diagnostic Session.

This chapter lists all types provided by the [DM](#page-11-2).

<span id="page-114-2"></span>**9.1.1 Diagnostic service management**

*Name* ActivityStatusType *Kind* TYPE\_REFERENCE

*Description* Possible states of an diagnostic conversation.

kActive 0x00 Currently active; i.e. request is curretnly processed or non-default session is active.

<span id="page-114-6"></span><span id="page-114-5"></span>**Table 9.1: Implementation Data Type - ActivityStatusType**

**Table 9.2: Implementation Data Type - DiagnosticSessionType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Range / Symbol Limit Description*

kInactive 0x01 Currently not active

This chapter lists all provided and required service interfaces of the Diagnostic

All variations defined in the following tables are described by the ARMQL (AUTOSAR Model Query Language) as defined in GST [\[14\]](#page-14-13). It allows in a clear and executable way to describe how interface variations are transformed to real interfaces dependent on a specific configuration. This language consists of FOR, LET and WHERE blocks. The **FOR** block iterates over a sequence, the **LET** block is used to give names to expressions and functions and the **WHERE** block specifies a condition to filter the items. Furthermore names defined at a higher level element are also visible at lower

<span id="page-115-0"></span>**9.1.1.3 DiagnosticSecurityLevelType**

*Derived from* string

*Kind* STRUCTURE

*Derived from* -

<span id="page-115-2"></span>**9.1.1.5 UdsAddressType**

<span id="page-115-3"></span>**9.1.1.6 ByteVectorType**

116 of 223

*Name* UdsAddressType *Kind* TYPE\_REFERENCE

*Name* ByteVectorType *Kind* VECTOR *Subelements* uint8\_t *Derived from* -

*Description* DataArrayType

*Derived from* uint16\_t

*Name* DiagnosticSecurityLevelType *Kind* TYPE\_REFERENCE

*Description* Represents the Diagnostic Security Level.

<span id="page-115-1"></span>**9.1.1.4 DiagnosticConversationIdentifierType**

*Name* DiagnosticConversationIdentifierType

*Subelements* diagnosticProtocolKind string

<span id="page-115-6"></span>**Table 9.3: Implementation Data Type - DiagnosticSecurityLevelType**

<span id="page-115-7"></span>diagnsoticServerAddress [UdsAddressType](#page-115-4)

**Table 9.4: Implementation Data Type - DiagnosticConversationIdentifierType**

<span id="page-115-4"></span>**Table 9.5: Implementation Data Type - UdsAddressType**

<span id="page-115-5"></span>**Table 9.6: Implementation Data Type - ByteVectorType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

testerAddress [UdsAddressType](#page-115-4)

*Description* Characterizes an ongoing Diagnostic Conversation.

*Description* Represents the UDS Address as defined in ISO-14229-1.

has been sent. The value in the MetaInf Map for this key, will be a stringified form of UDS source address in hex. For example tester SA of decimal 240 will have the stringified

been sent. The value in the MetaInf Map for this key, will be a stringified form of UDS source address in hex. For example TA of decimal 59 will have the stringified value

dressed. The value in the MetaInf Map for this key, will

pressed for current request. The value in the MetaInf Map

gets received in case of DoIP is used as UDS transport layer (this might be of interest in case the ECU is multihomed and could receive diagnostic requests via DoIP on different interfaces). The value in the MetaInf Map for this key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts separated with ":" according to section 2.2 of

gets received in case of DoIP is used as UDS transport layer. The value in the MetaInf Map for this key, will be the stringified decimal representation of the port number.

quest gets received in case of DoIP is used as UDS transport layer. The value in the MetaInf Map for this key, will be either a string in IPv4 address notation (decimal representation of address parts separated with ".") or a string in IPv6 notation (hexadecimal representation of address parts separated with ":" according to section 2.2 of RFC

Document ID 723: AUTOSAR\_SWS\_Diagnostics

for this key, will be the either "TRUE" or "FLASE"

<span id="page-116-0"></span>**9.1.1.7 MetaInfoType**

*Derived from* -

117 of 223

*Name* MetaInfoType *Kind* ASSOCIATIVE\_MAP

*Subelements* key string

<span id="page-116-1"></span>**9.1.1.7.1 Standardized key values**

<span id="page-116-2"></span>value string

**Key Format Description**

*Description* Meta-Inf map, which contains key-value pairs of MetaInfoKeyType, MetaInfoValueType. **Table 9.7: Implementation Data Type - MetaInfoType**

**kSA** [0-9A-Fa-f]{2,4} UDS Source Address from which the diagnostic request

value "F0" **kTA** [0-9A-Fa-f]{2,4} UDS Target Address to which the diagnostic request has

be either "PHYS" or "FUNC"

"3B" **kTAType** enumeration Indicator whether request is functional or physical ad-

**kSuppPosResponse** boolean Key for the flag, whether positive response shall be sup-

**kDoIPLocalIP** IPv4 or IPv6 Key for the local IP address on which the current request

RFC 4291 **kDoIPLocalPort** [0-9]{1,5} Key for the local port number on which the current request

**kDoIPRemoteIP** IPv4 or IPv6 Key for the remote IP address on which the current re-

4291)

— AUTOSAR CONFIDENTIAL —

quest gets received in case of DoIP is used as UDS transport layer. The value in the MetaInf Map for this key, will be the stringified decimal representation of the port number.

tion\_{SoftwareCluster}\_{Number} ServiceInterface, which

could be used directly in FindService()

<span id="page-117-4"></span>kContext == FaultMemory

**kDoIPRemotePort** [0-9]{1,5} Key for the remote port number on which the current re-

**kConversationInstanceId** Instance identification of DiagnosticConversa-

**kDtc** [0-9A-Fa-f]{1,6} DTC number for which this interface is triggered; only if

**Table 9.8: Standardized key values in [MetaInfoType](#page-116-2)**

**Table 9.9: Implementation Data Type - KeyCompareResultType**

kDTCSettingOn 0x00 Updating of diagnostic trouble code status bits is under normal

kDTCSettingOff 0x01 Updating of diagnostic trouble code status bits is stopped

communicationType uint8\_t nodeIdentificationNumber uint16\_t

<span id="page-117-3"></span>operating conditions

**Table 9.10: Implementation Data Type - ControlDtcStatusType**

<span id="page-117-5"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**kContext** enumeration DiagnosticCommunication; FaultMemory; DoIP

<span id="page-117-0"></span>**9.1.1.8 KeyCompareResultType**

*Derived from* uint8\_t

<span id="page-117-1"></span>**9.1.1.9 ControlDtcStatusType**

*Derived from* uint8\_t

*Name* ControlDtcStatusType *Kind* TYPE\_REFERENCE

*Description* Type for ControlDTCStatus status *Range / Symbol Limit Description*

<span id="page-117-2"></span>**9.1.1.10 CommunicationControlStatusType**

*Name* ComCtrlRequestParamsType

*Kind* STRUCTURE *Subelements* controlType uint8\_t

*Description*

118 of 223

*Name* KeyCompareResultType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kKeyValid 0x00 Key is valid kKeyInvalid 0x01 Key is invalid

4

*Description* ComCtrlRequestParamsType is a structure, which holds all parameters of an UDS 0x28

**Table 9.11: Implementation Data Type - ComCtrlRequestParamsType**

**Table 9.12: Implementation Data Type - ConfirmationStatusType**

<span id="page-118-3"></span>**Table 9.13: Implementation Data Type - StateType**

<span id="page-118-4"></span>**Table 9.14: Implementation Data Type - SIDType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-118-5"></span>communicationControl request.

*Description* Type used in the method confirmed for the status of the service processing

kResPosOk 0x00 Positive response has been sent out successfully kResPosNotOk 0x01 Positive response has not been sent out successfully kResNegOk 0x02 Negative response has been sent out successfull kResNegNotOk 0x03 Negative response has not been sent out successfully

*Derived from* -

<span id="page-118-0"></span>**9.1.1.11 ConfirmationStatusType**

*Derived from* uint8\_t

<span id="page-118-1"></span>**9.1.1.12 StateType**

<span id="page-118-2"></span>**9.1.1.13 SIDType**

119 of 223

*Name* StateType

*Derived from* bool *Description* boolean

*Name* SIDType

*Derived from* uint8\_t *Description* SIDType

*Kind* TYPE\_REFERENCE

*Kind* TYPE\_REFERENCE

*Name* ConfirmationStatusType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kResPosSuppressed 0x04 Positive answer suppressed kResNegSuppressed 0x05 Negative answer suppressed kCanceled 0x06 Processing is canceled

kNoProcessingNoResponse 0x07 Processing rejected in Validation

<span id="page-119-0"></span>**9.1.1.14 VINType**

*Name* VINType *Kind* ARRAY *Subelements* uint8\_t *Derived from* -

<span id="page-119-1"></span>**9.1.1.15 ExecutionTypeType**

*Derived from* uint8\_t

<span id="page-119-2"></span>**9.1.1.16 RestartTypeType**

*Derived from* string

<span id="page-119-4"></span>**9.1.2.1 MonitorActionType**

*Derived from* uint8\_t

120 of 223

*Name* RestartTypeType *Kind* TYPE\_REFERENCE

<span id="page-119-3"></span>**9.1.2 Event memory management**

*Name* MonitorActionType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the type of restart/reset.

*Name* ExecutionTypeType *Kind* TYPE\_REFERENCE

*Description* Type of execution of the restart. *Range / Symbol Limit Description*

*Description* 17 byte array of uint8 representing the VIN

<span id="page-119-8"></span><span id="page-119-7"></span>**Table 9.15: Implementation Data Type - VINType**

kImmediate 0x00 synchronous execution of restart (i.e. restart has happend when this method return). kDefered 0x01 asynchronous execution of restart (i.e. restart is defered to later point in time)

**Table 9.16: Implementation Data Type - ExecutionTypeType**

<span id="page-119-6"></span>**Table 9.17: Implementation Data Type - RestartTypeType**

*Description* Represents the status information reported by AAs being relevant for error monitoring.

<span id="page-119-5"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

kPassed 0x00 Monitor reports qualified test result passed. kFailed 0x01 Monitor reports qualified test result failed

kPrepassed 0x02 Monitor reports unqualified test result pre-passed.

Frames (if the triggering condition is connected to this threshold).

<span id="page-120-1"></span>< FDC < 127)

< FDC < 127)

127)

127)

< FDC < 0)

< FDC < 0)

-128 or FDC = 127)

-128 or FDC = 127)

storage conditions fulfilled)

storage conditions fulfilled)

Debouncing complete && enable conditions /

Debouncing complete && enable conditions /

Document ID 723: AUTOSAR\_SWS\_Diagnostics

4

**Table 9.18: Implementation Data Type - MonitorActionType**

kTemporarilyDefective 0 0x01 FALSE Bit 0: Temporarily Defective (corresponds to 0

kTemporarilyDefective 1 0x01 TRUE Bit 0: Temporarily Defective (corresponds to 0

kFinallyDefective 0 0x02 FALSE Bit 1: finally Defective (corresponds to FDC =

kFinallyDefective 2 0x02 TRUE Bit 1: finally Defective (corresponds to FDC =

kTemporarilyHealed 0 0x04 FALSE Bit 2: temporarily healed (corresponds to -128

kTemporarilyHealed 4 0x04 TRUE Bit 2: temporarily healed (corresponds to -128

kTestComplete 0 0x08 FALSE Bit 3: Test complete (corresponds to FDC =

kTestComplete 8 0x08 TRUE Bit 3: Test complete (corresponds to FDC =

kDTRUpdate 0 0x10 FALSE Bit 4: DTR Update (= Test complete &&

kDTRUpdate 16 0x10 TRUE Bit 4: DTR Update (= Test complete &&

**Table 9.19: Implementation Data Type - DebouncingStateType**

— AUTOSAR CONFIDENTIAL —

kFdcThresholdReached 0x04 Monitor triggers the storage of ExtendedDataRecords and Freeze

kResetTestFailed 0x05 Reset TestFailed Bit without any other side effects like readiness

kPrefailed 0x03 Monitor reports unqualified test result pre-failed.

kFreezeDebouncing 0x06 Freeze the internal debounce counter/timer. kResetDebouncing 0x07 Reset the internal debounce counter/timer. kPrestore 0x08 Capture and prestores the freeze frame data.

kClearPrestore 0x09 Clears a prestored freeze frame.

*Name Limit Mask State Description*

<span id="page-120-0"></span>**9.1.2.2 DebouncingStateType**

*Derived from* uint8\_t

121 of 223

*Name* DebouncingStateType *Kind* TYPE\_REFERENCE

*Description* DebouncingStateType

<span id="page-121-0"></span>**9.1.2.3 DTCFormatType**

kDTCFormatOBD 0 kDTCFormatUDS 1 kDTCFormatJ1939 2

<span id="page-121-1"></span>**9.1.2.4 DTCGroupType**

*Name* DTCGroupType *Kind* TYPE\_REFERENCE

*Derived from* uint32\_t *Description* uint32

<span id="page-121-2"></span>**9.1.2.5 DTCStatusChangedType**

*Kind* STRUCTURE *Subelements* DTC [DTCType](#page-121-4)

*Derived from* -

*Name* DTCType

*Derived from* uint32\_t *Description* uint32

*Kind* TYPE\_REFERENCE

<span id="page-121-3"></span>**9.1.2.6 DTCType**

122 of 223

*Name* DTCStatusChangedType

*Description* DTCStatusChangedType

*Name* DTCFormatType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-121-5"></span>**Table 9.20: Implementation Data Type - DTCFormatType**

<span id="page-121-7"></span>**Table 9.21: Implementation Data Type - DTCGroupType**

<span id="page-121-6"></span>udsDTCStatusByteOld [UdsDTCStatusByteType](#page-122-2) udsDTCStatusByteNew [UdsDTCStatusByteType](#page-122-2)

**Table 9.22: Implementation Data Type - DTCStatusChangedType**

<span id="page-121-4"></span>**Table 9.23: Implementation Data Type - DTCType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Derived from* uint8\_t *Description* DTCFormatType

<span id="page-122-0"></span>**9.1.2.7 UdsDTCStatusByteType**

*Derived from* uint8\_t

kTestNotCompletedSinceLast

kTestNotCompletedSinceLast

kTestNotCompletedThis OperationCycle

kTestNotCompletedThis OperationCycle

kTestNotCompletedThis OperationCycle

kTestNotCompletedThis OperationCycle

123 of 223

<span id="page-122-1"></span>**9.1.2.8 EventStatusByteType**

*Derived from* uint8\_t

*Name* EventStatusByteType *Kind* TYPE\_REFERENCE

*Description* EventStatusByteType

*Name Limit Mask State Description* kTestFailed 0 0x01 FALSE bit 0: TestFailed kTestFailed 1 0x01 TRUE bit 0: TestFailed

Clear

Clear

*Name* UdsDTCStatusByteType *Kind* TYPE\_REFERENCE

*Description* UdsDTCStatusByteType

*Name Limit Mask State Description* kTestFailed 0 0x01 FALSE bit 0: TestFailed kTestFailed 1 0x01 TRUE bit 0: TestFailed

kPendingDTC 0 0x04 FALSE bit 2: PendingDTC kPendingDTC 4 0x04 TRUE bit 2: PendingDTC kConfirmedDTC 0 0x08 FALSE bit 3: ConfirmedDTC kConfirmedDTC 8 0x08 TRUE bit 3: ConfirmedDTC

kTestFailedThisOperationCycle 0 0x02 FALSE bit 1: TestFailedThisOperationCycle kTestFailedThisOperationCycle 2 0x02 TRUE bit 1: TestFailedThisOperationCycle

kTestFailedSinceLastClear 0 0x20 FALSE bit 5: TestFailedSinceLastClear kTestFailedSinceLastClear 32 0x20 TRUE bit 5: TestFailedSinceLastClear

kWarningIndicatorRequested 0 0x80 FALSE bit 7: WarningIndicatorRequested kWarningIndicatorRequested 128 0x80 TRUE bit 7: WarningIndicatorRequested

kTestFailedThisOperationCycle 0 0x02 FALSE bit 1: TestFailedThisOperationCycle kTestFailedThisOperationCycle 2 0x02 TRUE bit 1: TestFailedThisOperationCycle

**Table 9.25: Implementation Data Type - EventStatusByteType**

— AUTOSAR CONFIDENTIAL —

**Table 9.24: Implementation Data Type - UdsDTCStatusByteType**

<span id="page-122-2"></span>0 0x10 FALSE bit 4: TestNotCompletedSinceLastClear

16 0x10 TRUE bit 4: TestNotCompletedSinceLastClear

0 0x40 FALSE bit 6: TestNotCompletedThisOperationCycle

<span id="page-122-3"></span>64 0x40 TRUE bit 6: TestNotCompletedThisOperationCycle

0 0x40 FALSE bit 6: TestNotCompletedThisOperationCycle

64 0x40 TRUE bit 6: TestNotCompletedThisOperationCycle

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-123-0"></span>**9.1.2.9 WIRStatusType**

*Derived from* bool *Description* bool

*Name* WIRStatusType *Kind* TYPE\_REFERENCE

<span id="page-123-1"></span>**9.1.2.10 FaultDetectionCounterType**

*Derived from* uint8\_t *Description* sint8

<span id="page-123-2"></span>**9.1.2.11 IndicatorStatusTyp**

*Derived from* uint8\_t

*Name* IndicatorStatusType *Kind* TYPE\_REFERENCE

*Description* IndicatorStatusType

<span id="page-123-3"></span>**9.1.2.12 InitMonitorReasonType**

*Derived from* uint8\_t

124 of 223

*Name* InitMonitorReasonType *Kind* TYPE\_REFERENCE

*Description* InitMonitorReasonType

*Range / Symbol Limit Description*

*Range / Symbol Limit Description* kOff 0x00 Indicator off mode

kContinous 0x01 Indicator continuously on mode kBlinking 0x02 Indicator blinking mode

kSlowFlash 0x04 Indicator slow flashing mode kFastFlash 0x05 Indicator fast flashing mode kOnDemand 0x06 Indicator on-demand mode kShort 0x07 Indicator short mode

kBlinkingAndContinous 0x03 Indicator blinking or continuously on mode

*Name* FaultDetectionCounterType *Kind* TYPE\_REFERENCE

<span id="page-123-5"></span><span id="page-123-4"></span>**Table 9.26: Implementation Data Type - WIRStatusType**

<span id="page-123-6"></span>**Table 9.27: Implementation Data Type - FaultDetectionCounterType**

<span id="page-123-7"></span>**Table 9.28: Implementation Data Type - IndicatorStatusType**

kClear 0x00 Event was cleared and all internal values and states are reset. 5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-124-5"></span>4

**Table 9.29: Implementation Data Type - InitMonitorReasonType**

**Table 9.30: Implementation Data Type - OperationCycleStateType**

<span id="page-124-4"></span><span id="page-124-3"></span>snapshotDataIdentifers [SnapshotDataIdentifersType](#page-125-5)

**Table 9.31: Implementation Data Type - SnapshotDataRecordType**

**Table 9.32: Implementation Data Type - SnapshotDataRecordsType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Description* Type containing a snapshot record number and its data of the snapshot record

kRestart 0x01 Operation cycle of the event was (re-)started kReenabled 0x02 Enable conditions or DTC settings re-enabled.

kStorageReenabled 0x03 Storage condition reenabled.

*Description* Represents the state information of operation cycles.

kStart 0x00 Start/restart the operation cycle.

kEnd 0x01 End the operation cycle

<span id="page-124-0"></span>**9.1.2.13 OperationCycleStateType**

<span id="page-124-1"></span>**9.1.2.14 SnapshotDataRecordType**

*Kind* STRUCTURE

<span id="page-124-2"></span>**9.1.2.15 SnapshotDataRecordsType**

*Kind* VECTOR

*Derived from* -

125 of 223

*Name* SnapshotDataRecordsType

*Subelements* [SnapshotDataRecordType](#page-124-3)

*Description* SnapshotDataRecordsType

*Derived from* -

*Name* SnapshotDataRecordType

*Subelements* snapshotRecordNumber uint8\_t

*Derived from* uint8\_t

*Name* OperationCycleStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-125-0"></span>**9.1.2.16 SnapshotRecordUpdatedType**

<span id="page-125-1"></span>**9.1.2.17 SnapshotDataIdentifersType**

*Kind* VECTOR

*Derived from* -

*Derived from* -

<span id="page-125-3"></span>**9.1.3 Diagnostic Over IP**

*Name* GIDstatusType *Kind* STRUCTURE *Subelements* GID [GIDType](#page-126-5)

<span id="page-125-4"></span>**9.1.3.1 GIDstatusType**

*Derived from* -

126 of 223

*Name* SnapshotDataIdentifersType

*Description* SnapshotDataIdentifersType

<span id="page-125-2"></span>**9.1.2.18 SnapshotDataIdentiferType**

*Kind* STRUCTURE

*Name* SnapshotDataIdentiferType

*Description* Type containing a DID number and its data.

*Subelements* dataIdentifer uint16\_t

*Subelements* [SnapshotDataIdentiferType](#page-125-6)

*Kind* STRUCTURE *Subelements* DTC [DTCType](#page-121-4)

*Derived from* -

*Name* SnapshotRecordUpdatedType

<span id="page-125-7"></span><span id="page-125-5"></span>snapshotDataRecord [SnapshotDataRecordsType](#page-124-4)

*Description* Contains the content of the updated snapshot record and the corresponding DTC number. **Table 9.33: Implementation Data Type - SnapshotRecordUpdatedType**

**Table 9.34: Implementation Data Type - SnapshotDataIdentifersType**

**Table 9.35: Implementation Data Type - SnapshotDataIdentiferType**

<span id="page-125-6"></span>dataElements [ByteVectorType](#page-115-5)

<span id="page-125-8"></span>furtherActionReq uint8\_t syncStatus uint8\_t

*Description* Type used in the method confirmed for the status of the service processing

**Table 9.36: Implementation Data Type - GIDstatusType**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-126-0"></span>**9.1.3.2 GIDType**

*Name* GIDType *Kind* ARRAY *Subelements* uint8\_t *Derived from* -

*Description* 6 byte array of uint8 representing the GID

This chapter lists all provided service interfaces of the [DM](#page-11-2).

*Kind* ProvidedPort *Interface* [DiagnosticServer](#page-126-6)

**Table 9.38: Port - DiagnosticServer\_{SoftwareCluster}**

<span id="page-126-6"></span><span id="page-126-4"></span>**Table 9.39: Service Interfaces - DiagnosticServer**

**Table 9.40: Service Interface DiagnosticServer - Field: ControlDTCStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-126-1"></span>**9.2 Provided Service Interfaces**

<span id="page-126-2"></span>**9.2.1 Diagnostic service management**

*Name* DiagnosticServer\_{SoftwareCluster}

*Description* Provides information about the ControlDTCStatus

*Description* Contains the current status of the ControlDTCStatus

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

<span id="page-126-3"></span>**9.2.1.1 DiagnosticServer**

Service Interface

Fields

Methods

127 of 223

*Name* DiagnosticServer

*Name* ControlDTCStatus

*Type* [ControlDtcStatusType](#page-117-3)

*NameSpace* ara::diag

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* ENABLED

Port

<span id="page-126-5"></span>**Table 9.37: Implementation Data Type - GIDType**

*Name* EnableControlDTC

*FireAndForget* true

Service Interface

Fields

*NameSpace* ara::diag

*Name* ActivityStatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

128 of 223

*Type* [ActivityStatusType](#page-114-5)

*Init-Value* To be done: specify value

*Type* [DiagnosticSessionType](#page-114-6)

*Init-Value* To be done: specify value

*Name* DiagnosticSession

*Name* DiagnosticConversation

Port

*Description* Enforce restoring DTC setting.

<span id="page-127-0"></span>**9.2.1.2 DiagnosticConversation**

*Name* DiagnosticConversation\_{SoftwareCluster}\_{Number}

*Description* Provides information about Diagnostic Conversation.

*Description* Represents the status of an active conversation.

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);** Number **:** MODEL**.**filterType**(**"Number"**); WHERE** Number**.**isWithin**(**SoftwareCluster**);**

**Table 9.41: Service Interface DiagnosticServer - Method: EnableControlDTC**

*Kind* ProvidedPort *Interface* [DiagnosticConversation](#page-127-1)

**Table 9.42: Port - DiagnosticConversation\_{SoftwareCluster}\_{Number}**

<span id="page-127-2"></span><span id="page-127-1"></span>**Table 9.43: Service Interfaces - DiagnosticConversation**

<span id="page-127-3"></span>**Table 9.44: Service Interface DiagnosticConversation - Field: ActivityStatus**

**Table 9.45: Service Interface DiagnosticConversation - Field: DiagnosticSession**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Description* Represents the current active diagnostic session of an active conversation.

<span id="page-128-1"></span>*Name* DiagnosticSecurityLevel

*Init-Value* To be done: specify value

*HasGetter* true *HasNotifier* true *HasSetter* false

*Name* Identifier

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* true

*Name* Cancel

*FireAndForget* true

129 of 223

Methods

*Type* [DiagnosticSecurityLevelType](#page-115-6)

<span id="page-128-0"></span>conversation.

*Init-Value* To be done: specify value

*Name* ResetToDefaultSession

*Type* [DiagnosticConversationIdentifierType](#page-115-7)

*Description* Method to reset the current session to default session.

*Description* Represents the current active diagnostic security level of an active conversation.

**Table 9.46: Service Interface DiagnosticConversation - Field: DiagnosticSecurityLevel**

*Description* Contains the identifier (i.e. DiagnosticProtocolKind, TargetAddress, SourceAddress) of the diagnostic

<span id="page-128-2"></span>**Table 9.47: Service Interface DiagnosticConversation - Field: Identifier**

**Table 9.48: Service Interface DiagnosticConversation - Method: ResetToDefaultSession**

*Description* Method to cancel the current diagnostic conversation. This includes current request execution and reset

**Table 9.49: Service Interface DiagnosticConversation - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-128-3"></span>of any conversation-specific states i.e. Session or Security.

<span id="page-129-0"></span>**9.2.2 Event memory management**

*Name* DiagnosticEvent\_{SoftwareCluster}\_{DiagnosticEvent}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

**WHERE** DiagnosticEvent**.**isWithin**(**SoftwareCluster**);**

*Description* Provides information on diagnostic event.

*Description* Contains the current status of the event.

*Description* Contains the current WIR status of the event.

*Type* [EventStatusByteType](#page-122-3)

*Kind* ProvidedPort *Interface* [DiagnosticEvent](#page-129-2)

DiagnosticEvent **:** MODEL**.**filterType**(**"DiagnosticEvent"**);**

**Table 9.50: Port - DiagnosticEvent\_{SoftwareCluster}\_{DiagnosticEvent}**

<span id="page-129-3"></span><span id="page-129-2"></span>**Table 9.51: Service Interfaces - DiagnosticEvent**

<span id="page-129-4"></span>**Table 9.52: Service Interface DiagnosticEvent - Field: EventStatus**

**Table 9.53: Service Interface DiagnosticEvent - Field: WIRStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-129-1"></span>**9.2.2.1 DiagnosticEvent**

Service Interface

Fields

*Name* DiagnosticEvent *NameSpace* ara::diag

*Name* EventStatus

*Name* WIRStatus

*HasGetter* true *HasNotifier* true *HasSetter* true *Init-Value* false

Methods

130 of 223

*Type* [WIRStatusType](#page-123-4)

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* 0x40

*Name* GetDTCNumber

*Parameter*

*Parameter*

*Application Error Set*

*Parameter*

*Parameter*

131 of 223

*Description* Returns the DTC related to the event. DTCFormat

*Direction* IN

*Type* [DTCType](#page-121-4)

*Direction* OUT

*Description* Gets the debouncing status of an event. debouncingState

*Direction* OUT

faultDetectionCounter

*Direction* OUT

*Description* Current debouncing state *Type* [DebouncingStateType](#page-120-1)

*Description* Returns the current value of fault detection counter of this event.

*Description* Current FaultDetectionCounter value *Type* [FaultDetectionCounterType](#page-123-5)

*Variation*

DTCOfEvent

*Variation*

*Name* GetDebouncingStatus

*Variation*

*Name* GetFaultDetectionCounter

*Variation*

*Description* Define DTC format for the return value.

*Description* DTC number in respective DTCFormatType

[Common](#page-162-7) This error set include the error to reject the restart execution.

**Table 9.54: Service Interface DiagnosticEvent - Method: GetDTCNumber**

**Table 9.55: Service Interface DiagnosticEvent - Method: GetDebouncingStatus**

**Table 9.56: Service Interface DiagnosticEvent - Method: GetFaultDetectionCounter**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Type* [DTCFormatType](#page-121-5)

<span id="page-131-0"></span>**9.2.2.2 DTCInformation**

Service Interface

Methods

*Parameter*

*Parameter*

*Application Error Set*

Events

132 of 223

*Name* DTCInformation *NameSpace* ara::diag

*Name* GetCurrentStatus

*Description* Determines the status of a DTC. DTC

*Variation*

*Variation*

*Name* DTCStatusChanged

*Type* [DTCStatusChangedType](#page-121-6)

*Type* [DTCType](#page-121-4)

*Direction* IN UDSDTCStatusByte

*Direction* OUT

*Description* Notification about the change in the status of a DTC.

*Name* DTCInformation\_{SoftwareCluster}\_{DiagnosticMemoryDestination}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Description* Provides information on diagnostic event.

*Kind* ProvidedPort *Interface* [DTCInformation](#page-131-1)

**WHERE** DiagnosticMemoryDestination**.**isWithin**(**SoftwareCluster**);**

*Description* DTC whose status is requested.

*Description* Contains the status of the DTC. *Type* [UdsDTCStatusByteType](#page-122-2)

DiagnosticMemoryDestination **:** MODEL**.**filterType**(**"DiagnosticMemoryDestination"**);**

**Table 9.57: Port - DTCInformation\_{SoftwareCluster}\_{DiagnosticMemoryDestination}**

<span id="page-131-1"></span>**Table 9.58: Service Interfaces - DTCInformation**

[Common](#page-162-7) This error set include the error to reject the restart execution.

**Table 9.59: Service Interface DTCInformation - Method: GetCurrentStatus**

**Table 9.60: Service Interface DTCInformation - Event: DTCStatusChanged**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Name* SnapshotRecordUpdated

133 of 223

*Type* [SnapshotRecordUpdatedType](#page-125-7)

*Description* Notification about an update of a SnapshotRecord.

<span id="page-132-0"></span>**Table 9.61: Service Interface DTCInformation - Event: SnapshotRecordUpdated**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-133-0"></span>**9.2.2.3 DiagnosticMemory**

*Description* Provides access to the fault memories.

*Name* DiagnosticMemory\_{SoftwareCluster}\_{DiagnosticMemoryDestination}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Kind* ProvidedPort *Interface* [DiagnosticMemory](#page-133-2)

**WHERE** DiagnosticMemoryDestination**.**isWithin**(**SoftwareCluster**);**

DiagnosticMemoryDestination **:** MODEL**.**filterType**(**"DiagnosticMemoryDestination"**);**

**Table 9.62: Port - DiagnosticMemory\_{SoftwareCluster}\_{DiagnosticMemoryDestina-**

<span id="page-133-2"></span>**Table 9.63: Service Interfaces - DiagnosticMemory**

**Table 9.64: Service Interface DiagnosticMemory - Field: NumberOfStoredEntries**

**Table 9.65: Service Interface DiagnosticMemory - Method: Clear**

— AUTOSAR CONFIDENTIAL —

This error set includes the different kind of rejections to clear DTCs.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Port

**tion}**

Fields

Methods

*Parameter*

*Application Error Set*

134 of 223

*Name* Clear

Service Interface

*NameSpace* ara::diag

*Type* uint32\_t *HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* 0

*Name* DiagnosticMemory

*Name* NumberOfStoredEntries

<span id="page-133-3"></span><span id="page-133-1"></span>DTC

*Variation*

[ClearFaile](#page-162-8)[dReason](#page-162-8)

*Description* Numbner of currently stored fault memory entries.

*Description* Method for Clearing a DTC or a group of DTCs.

*Direction* IN

*Description* DTC group to be cleared.

*Type* [DTCGroupType](#page-121-7)

<span id="page-134-0"></span>**9.2.2.4 EnableCondition**

Service Interface

*Name* State

*HasGetter* true *HasNotifier* false *HasSetter* true *Init-Value* 0

*Type* [StateType](#page-118-3)

Fields

135 of 223

*Name* EnableCondition *NameSpace* ara::diag

*Name* EnableCondition\_{SoftwareCluster}\_{DiagnosticEnableCondition}

*Description* Provides functionality for handling of enable conditions. *Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Description* Contains the current state of an enable condition.

*Kind* ProvidedPort *Interface* [EnableCondition](#page-134-2)

**WHERE** DiagnosticEnableCondition**.**isWithin**(**SoftwareCluster**);**

DiagnosticEnableCondition **:** MODEL**.**filterType**(**"DiagnosticEnableCondition"**);**

**Table 9.66: Port - EnableCondition\_{SoftwareCluster}\_{DiagnosticEnableCondition}**

<span id="page-134-2"></span><span id="page-134-1"></span>**Table 9.67: Service Interfaces - EnableCondition**

**Table 9.68: Service Interface EnableCondition - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-135-0"></span>**9.2.2.5 StorageCondition**

*Name* StorageCondition\_{SoftwareCluster}\_{DiagnosticStorageCondition}

*Description* Provides functionality for handling of storage conditions. *Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Description* Contains the current state of an storage condition.

*Kind* ProvidedPort *Interface* [StorageCondition](#page-135-2)

**WHERE** DiagnosticStorageCondition**.**isWithin**(**SoftwareCluster**);**

DiagnosticStorageCondition **:** MODEL**.**filterType**(**"DiagnosticStorageCondition"**);**

**Table 9.69: Port - StorageCondition\_{SoftwareCluster}\_{DiagnosticStorageCondition}**

<span id="page-135-2"></span><span id="page-135-1"></span>**Table 9.70: Service Interfaces - StorageCondition**

**Table 9.71: Service Interface StorageCondition - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Port

Service Interface

Fields

136 of 223

*Name* StorageCondition

*NameSpace* ara::diag

*Name* State

*HasGetter* true *HasNotifier* false *HasSetter* true

*Type* [StateType](#page-118-3)

*Init-Value* To be done: specify value

<span id="page-136-0"></span>**9.2.2.6 ClearCondition**

Service Interface

*Name* State

*HasGetter* true *HasNotifier* false *HasSetter* true *Init-Value* 0

*Type* [StateType](#page-118-3)

Fields

137 of 223

*Name* ClearCondition *NameSpace* ara::diag

*Name* ClearCondition\_{SoftwareCluster}\_{DiagnosticClearCondition}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Description* Provides functionality for handling of clear conditions.

*Description* Contains the current state of an clear DTC condition.

*Kind* ProvidedPort *Interface* [ClearCondition](#page-136-2)

**WHERE** DiagnosticClearCondition**.**isWithin**(**SoftwareCluster**);**

DiagnosticClearCondition **:** MODEL**.**filterType**(**"DiagnosticClearCondition"**);**

**Table 9.72: Port - ClearCondition\_{SoftwareCluster}\_{DiagnosticClearCondition}**

<span id="page-136-2"></span><span id="page-136-1"></span>**Table 9.73: Service Interfaces - ClearCondition**

**Table 9.74: Service Interface ClearCondition - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-137-0"></span>**9.2.2.7 OperationCycle**

Service Interface

*Name* State

*HasGetter* true *HasNotifier* true *HasSetter* true

Fields

138 of 223

*Name* OperationCycle *NameSpace* ara::diag

*Name* OperationCycle\_{SoftwareCluster}\_{DiagnosticOperationCycle}

*Description* Provides functionality for handling of operation cycles. *Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Description* Contains the current state of an operation cycle.

*Type* [OperationCycleStateType](#page-124-5)

*Init-Value* To be done: specify value

*Kind* ProvidedPort *Interface* [OperationCycle](#page-137-2)

**WHERE** DiagnosticOperationCycle**.**isWithin**(**SoftwareCluster**);**

DiagnosticOperationCycle **:** MODEL**.**filterType**(**"DiagnosticOperationCycle"**);**

**Table 9.75: Port - OperationCycle\_{SoftwareCluster}\_{DiagnosticOperationCycle}**

<span id="page-137-2"></span><span id="page-137-1"></span>**Table 9.76: Service Interfaces - OperationCycle**

**Table 9.77: Service Interface OperationCycle - Field: State**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-138-0"></span>**9.2.2.8 Indicator**

Service Interface

Fields

Port

139 of 223

*Name* Indicator *NameSpace* ara::diag

*Name* IndicatorStatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Type* [IndicatorStatusType](#page-123-6)

*Init-Value* IndicatorStatusType::kOff

*Description* Contains the current state of an indicator.

<span id="page-138-1"></span>**9.3 Required Service Interfaces**

<span id="page-138-2"></span>**9.3.1 Diagnostic service management**

<span id="page-138-3"></span>**9.3.1.1 GenericUDSService**

This chapter lists all required service interfaces of the [DM](#page-11-2).

*Name* Indicator\_{SoftwareCluster}\_{DiagnosticIndicator}

*Description* Provides functionality for handling of indicators.

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Kind* ProvidedPort *Interface* [Indicator](#page-138-5)

**WHERE** DiagnosticIndicator**.**isWithin**(**SoftwareCluster**);**

DiagnosticIndicator **:** MODEL**.**filterType**(**"DiagnosticIndicator"**);**

**Table 9.78: Port - Indicator\_{SoftwareCluster}\_{DiagnosticIndicator}**

<span id="page-138-5"></span><span id="page-138-4"></span>**Table 9.79: Service Interfaces - Indicator**

**Table 9.80: Service Interface Indicator - Field: IndicatorStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Name* GenericUDSService\_{SoftwareCluster}\_{DiagnosticServiceSwMapping}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

DID, RID,...).

**ping}**

Methods

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Application Error Set*

140 of 223

Service Interface

*NameSpace* ara::diag

*Name* GenericUDSService

*Name* HandleMessage

<span id="page-139-2"></span><span id="page-139-0"></span>SID

*Variation*

<span id="page-139-3"></span>requestData

*Variation*

metaInfo

*Variation*

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

*Type* [SIDType](#page-118-4)

*Type* [ByteVectorType](#page-115-5)

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

*Type* [ByteVectorType](#page-115-5)

*Direction* IN

*Direction* IN

<span id="page-139-4"></span>*Direction* IN responseData

*Direction* OUT

*Kind* RequiredPort *Interface* [GenericUDSService](#page-139-1)

**WHERE** DiagnosticServiceSwMapping**.**isWithin**(**SoftwareCluster**);**

*Description* Called for any request messsage of the mapped DiagnosticServiceSwMapping.

*Description* Diagnostic Request Service Identifier.

*Description* Diagnostic request data (starting after SID).

*Description* Diagnostic response data (starting after SID).

This error set includes all NegativeResponseCodes defined in UDS.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Table 9.83: Service Interface GenericUDSService - Method: HandleMessage**

— AUTOSAR CONFIDENTIAL —

*Description* Generic handler for UDS services. Can be mapped to any single diagnostic object (SID, Sub-Function,

DiagnosticServiceSwMapping **:** MODEL**.**filterType**(**"DiagnosticServiceSwMapping"**);**

**Table 9.81: Port - GenericUDSService\_{SoftwareCluster}\_{DiagnosticServiceSwMap-**

<span id="page-139-1"></span>**Table 9.82: Service Interfaces - GenericUDSService**

*Name* Cancel

*FireAndForget* true

*Parameter*

141 of 223

*Description* Called if the current conversation is canceled.

*Direction* IN

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

**Table 9.84: Service Interface GenericUDSService - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

metaInfo

*Variation*

<span id="page-141-0"></span>**9.3.1.2 ServiceManufacturerValidation**

*Name* ServiceManufacturerValidation

*Description* Called for any request message. requestData

*Variation*

metaInfo

*Variation*

[UDSNega](#page-163-4)[tiveRespon](#page-163-4)[seCodeVali](#page-163-4)[dation](#page-163-4)

*Name* Confirmation

<span id="page-141-2"></span>status

*FireAndForget* true

*Parameter*

142 of 223

*Direction* IN

*Direction* IN

*Name* ServiceManufacturerValidation\_{SoftwareCluster}

*Description* This service is the manufacturer notification handler.

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Kind* RequiredPort *Interface* [ServiceManufacturerValidation](#page-141-3)

**Table 9.85: Port - ServiceManufacturerValidation\_{SoftwareCluster}**

<span id="page-141-3"></span>**Table 9.86: Service Interfaces - ServiceManufacturerValidation**

This error set includes all NegativeResponseCodes defined in UDS + the possbility

Document ID 723: AUTOSAR\_SWS\_Diagnostics

to reject the request message without any response message.

**Table 9.87: Service Interface ServiceManufacturerValidation - Method: Validate**

5

— AUTOSAR CONFIDENTIAL —

*Description* This method is called by DM on a configured manufacturer/supplier notification handler, when a diagnostic request has been finished, to notify the handler about the outcome.

*Description* status/outcome of the service processing.

*Type* [ConfirmationStatusType](#page-118-5)

<span id="page-141-1"></span>*Description* Diagnostic request message including SID.

*Type* [ByteVectorType](#page-115-5)

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

Port

Service Interface

Methods

*Parameter*

*Parameter*

*Application Error Set*

*NameSpace* ara::diag

*Name* Validate

4

**Table 9.88: Service Interface ServiceManufacturerValidation - Method: Confirmation**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Variation*

metaInfo

*Parameter*

143 of 223

*Variation*

*Direction* IN

*Direction* IN

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

<span id="page-143-0"></span>**9.3.1.3 ServiceSupplierValidation**

*Name* ServiceSupplierValidation

*Description* Called for any request message. requestData

*Variation*

metaInfo

*Variation*

[UDSNega](#page-163-4)[tiveRespon](#page-163-4)[seCodeVali](#page-163-4)[dation](#page-163-4)

*Name* Confirmation

status

*FireAndForget* true

*Parameter*

144 of 223

*Direction* IN

*Direction* IN

*Name* ServiceSupplierValidation\_{SoftwareCluster}

*Description* This service is the supplier notification handler.

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Kind* RequiredPort *Interface* [ServiceSupplierValidation](#page-143-2)

**Table 9.89: Port - ServiceSupplierValidation\_{SoftwareCluster}**

<span id="page-143-2"></span>**Table 9.90: Service Interfaces - ServiceSupplierValidation**

This error set includes all NegativeResponseCodes defined in UDS + the possbility

Document ID 723: AUTOSAR\_SWS\_Diagnostics

to reject the request message without any response message.

**Table 9.91: Service Interface ServiceSupplierValidation - Method: Validate**

5

— AUTOSAR CONFIDENTIAL —

*Description* This method is called by DM on a configured manufacturer/supplier notification handler, when a diagnostic request has been finished, to notify the handler about the outcome.

*Description* status/outcome of the service processing.

*Type* [ConfirmationStatusType](#page-118-5)

<span id="page-143-1"></span>*Description* Diagnostic request message including SID.

*Type* [ByteVectorType](#page-115-5)

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

Port

Service Interface

Methods

*Parameter*

*Parameter*

*Application Error Set*

*NameSpace* ara::diag

*Name* Validate

4

**Table 9.92: Service Interface ServiceSupplierValidation - Method: Confirmation**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Variation*

metaInfo

*Parameter*

145 of 223

*Variation*

*Direction* IN

*Direction* IN

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

<span id="page-145-0"></span>**9.3.1.4 RoutineService**

Service Interface

Methods

*Parameter*

*Parameter*

*Parameter*

*Application Error Set*

146 of 223

*NameSpace* ara::diag

*Name* Start

*Name* RoutineService\_{SoftwareCluster}\_{DiagnosticRoutine}

*Name* RoutineService\_{SoftwareCluster}\_{DiagnosticRoutine}

*Description* Called for sub-function start of a routine.

<span id="page-145-1"></span>req\_{DiagnosticDataElement}

*Type* custom

*Direction* IN

*Direction* IN resp\_{DiagnosticDataElement}

*Type* custom

*Direction* OUT

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

metaInfo

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

**WHERE** DiagnosticRoutine**.**isWithin**(**SoftwareCluster**);**

*Description* Requires application providing methods of configured signature. *Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

**WHERE** DiagnosticRoutine**.**isWithin**(**SoftwareCluster**);**

*Kind* RequiredPort *Interface* [RoutineService](#page-145-2)

DiagnosticRoutine **:** MODEL**.**filterType**(**"DiagnosticRoutine"**);**

DiagnosticRoutine **:** MODEL**.**filterType**(**"DiagnosticRoutine"**);**

**Table 9.93: Port - RoutineService\_{SoftwareCluster}\_{DiagnosticRoutine}**

<span id="page-145-2"></span>**Table 9.94: Service Interfaces - RoutineService**

*Description* IN-Parameter of the start sub-function according to DiagnosticRoutine.

*Description* OUT-Parameter of the start sub-function according to DiagnosticRoutine.

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

This error set includes all NegativeResponseCodes defined in UDS.

*Variation* **FOR** arg **:** Method**.**getAttribute**(**"response"**);**

**Table 9.95: Service Interface RoutineService - Method: Start**

— AUTOSAR CONFIDENTIAL —

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Variation* **FOR** arg **:** Method**.**getAttribute**(**"request"**);**

*Name* Stop

*Parameter*

*Parameter*

*Parameter*

*Application Error Set*

*Parameter*

*Parameter*

*Parameter*

147 of 223

*Description* Called for sub-function stop of a routine if configured. req\_{DiagnosticDataElement}

*Type* custom

*Direction* IN

*Direction* IN resp\_{DiagnosticDataElement}

*Type* custom

*Direction* OUT

<span id="page-146-0"></span>req\_{DiagnosticDataElement}

*Type* custom

*Direction* IN

*Direction* IN resp\_{DiagnosticDataElement}

*Type* custom

metaInfo

*Variation*

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

*Description* Called for sub-function requestRoutineResults of a routine if configured.

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

Routine.

metaInfo

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

*Name* RequestResults

<span id="page-146-1"></span>*Description* IN-Parameter of the stop sub-function according to DiagnosticRoutine.

*Description* OUT-Parameter of the start sub-function according to DiagnosticRoutine.

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

*Description* IN-Parameter of the requestResults sub-function according to DiagnosticRoutine.

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

*Description* OUT-Parameter of the requestRoutineResults sub-function according to Diagnostic

5

— AUTOSAR CONFIDENTIAL —

This error set includes all NegativeResponseCodes defined in UDS.

*Variation* **FOR** arg **:** Method**.**getAttribute**(**"response"**);**

**Table 9.96: Service Interface RoutineService - Method: Stop**

*Variation* **FOR** arg **:** Method**.**getAttribute**(**"request"**);**

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Variation* **FOR** arg **:** Method**.**getAttribute**(**"request"**);**

4 *Variation* **FOR** arg **:** Method**.**getAttribute**(**"response"**);**

**Table 9.97: Service Interface RoutineService - Method: RequestResults**

**Table 9.98: Service Interface RoutineService - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Direction* OUT

*Description* Called if the current conversation is canceled.

*Direction* IN

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

metaInfo

*Variation*

*Application Error Set*

*Parameter*

148 of 223

*Name* Cancel

*FireAndForget* true

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

This error set includes all NegativeResponseCodes defined in UDS.

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

<span id="page-148-0"></span>**9.3.1.5 SecurityAccess**

*Description* SecurityAccess.

*Name* SecurityAccess *NameSpace* ara::diag

*Name* GetSeed

<span id="page-148-1"></span>Access)

*Variation*

metaInfo

*Variation*

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

seed

<span id="page-148-2"></span>securityAccessDataRecord

*Direction* IN

*Direction* IN

*Direction* OUT

*Description* provided seed *Type* [ByteVectorType](#page-115-5)

*Type* [ByteVectorType](#page-115-5)

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

Service Interface

Methods

*Parameter*

*Parameter*

*Parameter*

*Application Error Set*

149 of 223

*Name* SecurityAccess\_{SoftwareCluster}\_{DiagnosticSecurityLevel}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Kind* RequiredPort *Interface* [SecurityAccess](#page-148-3)

**WHERE** DiagnosticSecurityLevel**.**isWithin**(**SoftwareCluster**);**

*Description* provided securityAccessDataRecord

DiagnosticSecurityLevel **:** MODEL**.**filterType**(**"DiagnosticSecurityLevel"**);**

**Table 9.99: Port - SecurityAccess\_{SoftwareCluster}\_{DiagnosticSecurityLevel}**

<span id="page-148-3"></span>**Table 9.100: Service Interfaces - SecurityAccess**

*Description* Called for SecurityAccess (x027) with subfunction requestSeedId if configured (see DiagnosticSecurity

This error set includes all NegativeResponseCodes defined in UDS.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Table 9.101: Service Interface SecurityAccess - Method: GetSeed**

— AUTOSAR CONFIDENTIAL —

*Name* CompareKey

*Parameter*

*Parameter*

*Parameter*

*Application Error Set*

*Parameter*

150 of 223

*Name* Cancel

*FireAndForget* true

<span id="page-149-0"></span>key

*Variation*

metaInfo

*Variation*

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

metaInfo

*Variation*

result

*Direction* IN

*Direction* IN

*Direction* OUT

*Description* Called if the current conversation is canceled.

*Direction* IN

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

*Description* The key to be validated *Type* [ByteVectorType](#page-115-5)

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

*Description* Result of the key validation. *Type* [KeyCompareResultType](#page-117-4)

*Description* Called for SecurityAccess (x027) with subfunction sendKey if configured (see DiagnosticSecurityAccess).

This error set includes all NegativeResponseCodes defined in UDS.

**Table 9.102: Service Interface SecurityAccess - Method: CompareKey**

**Table 9.103: Service Interface SecurityAccess - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-150-0"></span>**9.3.1.6 CommunicationControl**

*Description* CommunicationControl.

*Name* CommunicationControl

*Name* CommCtrlRequest

<span id="page-150-1"></span>controlType

*Variation*

metaInfo

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

*Direction* IN

*Direction* IN

Service Interface

Methods

*Parameter*

*Parameter*

*Application Error Set*

151 of 223

*NameSpace* ara::diag

*Name* CommunicationControl\_{SoftwareCluster}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Kind* RequiredPort *Interface* [CommunicationControl](#page-150-2)

**Table 9.104: Port - CommunicationControl\_{SoftwareCluster}**

<span id="page-150-2"></span>**Table 9.105: Service Interfaces - CommunicationControl**

*Description* Called for CommunicationControl (x028) with any subfunction as subfunction value is part of argument list. Typically provider of this interface is considered as part of the state management.

**Table 9.106: Service Interface CommunicationControl - Method: CommCtrlRequest**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Type* [ComCtrlRequestParamsType](#page-117-5)

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

*Description* All UDS request parameters packed into a structure since it holds optional elementr

This error set includes all NegativeResponseCodes defined in UDS.

<span id="page-151-0"></span>**9.3.1.7 RequestRestart**

Service Interface

Methods

*Parameter*

*Parameter*

*Application Error Set*

152 of 223

*Name* RequestRestart *NameSpace* ara::diag

*Name* RequestRestart

<span id="page-151-3"></span><span id="page-151-1"></span>RestartType

*Variation*

*Variation*

[Re-](#page-162-6)

*Direction* IN ExecutionType

*Direction* IN

[questRestart](#page-162-6)

*Name* RequestRestart\_{SoftwareCluster}

*Kind* RequiredPort *Interface* [RequestRestart](#page-151-2) *Description* This is the service interface for requesting a restart of the machine, SWCL or application.

**Table 9.107: Port - RequestRestart\_{SoftwareCluster}**

<span id="page-151-2"></span>**Table 9.108: Service Interfaces - RequestRestart**

*Description* Type of execution: Immediate is synchronous (i.e. restart has happend when this

This error set include the error to reject the restart execution.

**Table 9.109: Service Interface RequestRestart - Method: RequestRestart**

— AUTOSAR CONFIDENTIAL —

<span id="page-151-4"></span>method return); Defered is asynchronous (i.e. restart is defered to later point in time)

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Description* Requests a restart of SoftwareCluster(s) or parts of SoftwareCluster(s) running on the machine.

*Description* Type of the requested reset. *Type* [RestartTypeType](#page-119-6)

*Type* [ExecutionTypeType](#page-119-7)

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

<span id="page-152-0"></span>**9.3.2 Event memory management**

*Name* DiagnosticMonitor\_{SoftwareCluster}\_{DiagnosticEvent}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

**WHERE** DiagnosticEvent**.**isWithin**(**SoftwareCluster**);**

*Kind* RequiredPort *Interface* [DiagnosticMonitor](#page-152-3)

**Table 9.110: Port - DiagnosticMonitor\_{SoftwareCluster}\_{DiagnosticEvent}**

<span id="page-152-3"></span>**Table 9.111: Service Interfaces - DiagnosticMonitor**

*Description* Event-specific notification for monitors about clearing, operation cycle restart or enable/storage condition

**Table 9.112: Service Interface DiagnosticMonitor - Method: InitMonitor**

*Description* Contains either the last (un-)qualified test result of the diagnostic monitor or commands to control the

**Table 9.113: Service Interface DiagnosticMonitor - Event: MonitorAction**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

DiagnosticEvent **:** MODEL**.**filterType**(**"DiagnosticEvent"**);**

*Description* The reason for initiallizing the monitor.

*Type* [InitMonitorReasonType](#page-123-7)

*Description* Requires diagnostic monitor reporting results of diagnostic event monitoring.

<span id="page-152-1"></span>**9.3.2.1 DiagnosticMonitor**

Port

Service Interface

Methods

*Parameter*

Events

153 of 223

*Name* DiagnosticMonitor

*NameSpace* ara::diag

*Name* InitMonitor

*Name* MonitorAction

*Type* [MonitorActionType](#page-119-5)

*FireAndForget* true

<span id="page-152-2"></span>re-enabling.

<span id="page-152-4"></span>reason

*Variation*

*Direction* IN

<span id="page-152-5"></span>debouncing or to force a prestorage.

<span id="page-153-0"></span>**9.3.3 DoIP protocol**

Port

*Variation*

Fields

Port

*Variation*

154 of 223

Service Interface

Service Interface

*NameSpace* ara::diag

*Name* GIDstatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Type* [GIDstatusType](#page-125-8)

*Init-Value* To be done: specify value

<span id="page-153-2"></span>**9.3.3.2 DoIPPowerModeInformation**

*Name* DoIPPowerModeInformation

*Description* DoIPPowerModeInformation

<span id="page-153-1"></span>**9.3.3.1 DoIPGroupIdentification**

*Name* DoIPGroupIdentification

*Description* DoIPGroupIdentification

*Name* DoIPGroupIdentification

*Description* Contains the current GID state for the DoIP protocol.

*Kind* RequiredPort *Interface* [DoIPGroupIdentification](#page-153-3)

<span id="page-153-3"></span>**Table 9.114: Port - DoIPGroupIdentification**

**Table 9.115: Service Interfaces - DoIPGroupIdentification**

**Table 9.116: Service Interface DoIPGroupIdentification - Field: GIDstatus**

*Kind* RequiredPort *Interface* [DoIPPowerModeInformation](#page-154-1)

**Table 9.117: Port - DoIPPowerModeInformation**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Name* DoIPPowerModeInformation

*Init-Value* To be done: specify value

*Description* Contains the current power state for the DoIP protocol.

<span id="page-154-1"></span><span id="page-154-0"></span>**Table 9.118: Service Interfaces - DoIPPowerModeInformation**

**Table 9.119: Service Interface DoIPPowerModeInformation - Field: PowerMode**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*NameSpace* ara::diag

*Name* PowerMode

*Type* uint8\_t *HasGetter* true *HasNotifier* true *HasSetter* false

Fields

<span id="page-155-0"></span>**9.3.4 Common**

Service Interface

Methods

*Parameter*

*Parameter*

*Application Error Set*

156 of 223

*Name* Read

Port

<span id="page-155-1"></span>**9.3.4.1 DataElement**

service.

*NameSpace* ara::diag::DataElement

<span id="page-155-3"></span>metaInfo

*Variation*

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

*Direction* IN

*Direction* OUT

*Name* DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Name* DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Description* Called for data aquisition of a DiagnosticDataElement.

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

dataRecord\_{DiagnosticDataElement} *Description* OUT-Parameter. *Type* custom

*Kind* RequiredPort *Interface* [DataElement](#page-155-2)

**WHERE** DiagnosticDataElement**.**isWithin**(**SoftwareCluster**);**

**WHERE** DiagnosticDataElement**.**isWithin**(**SoftwareCluster**);**

*Description* This is the service interface for any DiagnosticDataElement which is not used within a DataIdentifier

**Table 9.120: Port - DataElement\_{SoftwareCluster}\_{DiagnosticDataElement}**

DiagnosticDataElement **:** MODEL**.**filterType**(**"DiagnosticDataElement"**);**

DiagnosticDataElement **:** MODEL**.**filterType**(**"DiagnosticDataElement"**);**

<span id="page-155-2"></span>**Table 9.121: Service Interfaces - DataElement**

<span id="page-155-4"></span>This error set includes all NegativeResponseCodes defined in UDS.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Table 9.122: Service Interface DataElement - Method: Read**

— AUTOSAR CONFIDENTIAL —

*Name* Cancel

*FireAndForget* true

*Parameter*

157 of 223

*Description* Called if the current conversation is canceled.

*Direction* IN

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

**Table 9.123: Service Interface DataElement - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

metaInfo

*Variation*

<span id="page-157-0"></span>**9.3.4.2 DataIdentifier**

Service Interface

Methods

*Parameter*

*Parameter*

*Application Error Set*

158 of 223

*NameSpace* ara::diag

*Name* Read

<span id="page-157-2"></span>metaInfo

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

*Direction* IN

*Type* custom

*Direction* OUT

*Name* DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}

*Name* DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}

*Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

dataRecord\_{DiagnosticDataElement}

*Description* This is the default service interface for a DiagnosticDataIdentifier. *Variation* **FOR** SoftwareCluster **:** MODEL**.**filterType**(**"SoftwareCluster"**);**

*Kind* RequiredPort *Interface* [DataIdentifier](#page-157-1)

**WHERE** DiagnosticDataIdentifier**.**isWithin**(**SoftwareCluster**);**

**WHERE** DiagnosticDataIdentifier**.**isWithin**(**SoftwareCluster**);**

*Description* Called for ReadDataByIdentifer request for this DiagnosticDataIdentifier (if configured).

*Description* DataElement within response message.

DiagnosticDataIdentifier **:** MODEL**.**filterType**(**"DiagnosticDataIdentifier"**);**

**Table 9.124: Port - DataIdentifier\_{SoftwareCluster}\_{DiagnosticDataIdentifier}**

DiagnosticDataIdentifier **:** MODEL**.**filterType**(**"DiagnosticDataIdentifier"**);**

<span id="page-157-1"></span>**Table 9.125: Service Interfaces - DataIdentifier**

*Variation* **FOR** arg **:** Method**.**getAttribute**(**"dataElement"**);**

**Table 9.126: Service Interface DataIdentifier - Method: Read**

— AUTOSAR CONFIDENTIAL —

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

This error set includes all NegativeResponseCodes defined in UDS.

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Name* Write

*Parameter*

*Parameter*

*Application Error Set*

*Parameter*

Port

*Variation*

159 of 223

Service Interface

*Name* Cancel

*FireAndForget* true

<span id="page-158-1"></span>metaInfo

*Variation*

*Direction* IN

*Direction* IN

*Description* Called if the current conversation is canceled.

*Direction* IN

*Description* Requires handler for VIN information.

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

metaInfo

*Variation*

<span id="page-158-0"></span>**9.3.4.3 VINInformation**

*Name* VINInformation

*Type* custom

*Description* Called for WriteDataByIdentifer request for this DiagnosticDataIdentifier (if configured).

*Description* DataElement within the request message.

*Variation* **FOR** arg **:** Method**.**getAttribute**(**"dataElement"**);**

**Table 9.127: Service Interface DataIdentifier - Method: Write**

**Table 9.128: Service Interface DataIdentifier - Method: Cancel**

**Table 9.129: Port - VINInformation**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Kind* RequiredPort *Interface* [VINInformation](#page-159-1)

**LET** DiagnosticDataElement **=** arg**.**getAttribute**(**"dataElement"**);**

This error set includes all NegativeResponseCodes defined in UDS.

swDataDefProps **=** DiagnosticDataElement**.**getAttribute**(**"swDataDefProps"**);** BaseTypeRef **=** swDataDefProps**.**getAttribute**(**"baseTypeRef"**);**

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

dataRecord\_{DiagnosticDataElement}

*Name* VINInformation *NameSpace* ara::diag

Methods

*Parameter*

*Parameter*

*Application Error Set*

*Parameter*

*Parameter*

*Application Error Set*

160 of 223

*Name* Write

*Name* Read

*Description* Called for reading the VIN. metaInfo

*Variation*

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

*Description* Called for writing the VIN. vin

*Variation*

metaInfo

*Variation*

[UDSNega](#page-162-5)[tiveRespon](#page-162-5)[seCode](#page-162-5)

vin

*Direction* IN

*Description* VIN data. *Type* [VINType](#page-119-8)

*Direction* OUT

*Description* VIN data. *Type* [VINType](#page-119-8)

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

*Direction* IN

*Direction* IN

<span id="page-159-0"></span>*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

<span id="page-159-1"></span>**Table 9.130: Service Interfaces - VINInformation**

This error set includes all NegativeResponseCodes defined in UDS.

This error set includes all NegativeResponseCodes defined in UDS.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-159-2"></span>**Table 9.131: Service Interface VINInformation - Method: Read**

**Table 9.132: Service Interface VINInformation - Method: Write**

— AUTOSAR CONFIDENTIAL —

*Name* Cancel

*FireAndForget* true

*Parameter*

*Description* Called if the current operation is canceled.

*Direction* IN

This chapter lists all application errors of the [DM](#page-11-2).

*Name Code Description* kNoSuchDTC 0 No DTC available.

*Name Code Description*

*Name Code Description*

kRejected 0 Reject the request to restart.

*Description* MetaInfo of the request. *Type* [MetaInfoType](#page-116-2)

**Table 9.133: Service Interface VINInformation - Method: Cancel**

<span id="page-160-5"></span>**Table 9.134: Application Errors of Diag\_Common**

<span id="page-160-6"></span>**Table 9.135: Application Errors of Diag\_RequestRestart**

kBusy 1 DTC not cleared, as another clearing process is in progress. The

**Table 9.136: Application Errors of Diag\_ClearFailedReason**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-160-10"></span><span id="page-160-9"></span><span id="page-160-8"></span><span id="page-160-7"></span>caller can retry later.

kFailed 0 Failed to clear the DTC due to any other reason.

kMemoryError 2 An error occurred during erasing a memory location. kWrongDtc 3 DTC value does not exist in the current configuration

metaInfo

*Variation*

<span id="page-160-0"></span>**9.4 Application Errors**

<span id="page-160-1"></span>**9.4.1 Application Error Domain**

<span id="page-160-3"></span>**9.4.1.2 Diag\_RequestRestart**

<span id="page-160-4"></span>**9.4.1.3 Diag\_ClearFailedReason**

161 of 223

<span id="page-160-2"></span>**9.4.1.1 Diag\_Common**

<span id="page-161-0"></span>**9.4.1.4 Diag\_UDSNegativeResponseCode**

kFailurePreventsExecutionOfRequested

kSubFunctionNotSupportedInActive

Action

Session

162 of 223

*Name Code Description* kGeneralReject 0x10 According to ISO. kServiceNotSupported 0x11 According to ISO. kSubfunctionNotSupported 0x12 According to ISO. kIncorrectMessageLengthOrInvalidFormat 0x13 According to ISO. kResponseTooLong 0x14 According to ISO. kBusyRepeatRequest 0x21 According to ISO. kConditionsNotCorrect 0x22 According to ISO. kRequestSequenceError 0x24 According to ISO. kNoResponseFromSubnetComponent 0x25 According to ISO.

kRequestOutOfRange 0x31 According to ISO. kSecurityAccessDenied 0x33 According to ISO. kInvalidKey 0x35 According to ISO. kExceedNumberOfAttempts 0x36 According to ISO. kRequiredTimeDelayNotExpired 0x37 According to ISO. kUploadDownloadNotAccepted 0x70 According to ISO. kTransferDataSuspended 0x71 According to ISO. kGeneralProgrammingFailure 0x72 According to ISO. kWrongBlockSequenceCounter 0x73 According to ISO.

kServiceNotSupportedInActiveSession 0x7F According to ISO. kRpmTooHigh 0x81 According to ISO. kRpmTooLow 0x82 According to ISO. kEngineIsRunning 0x83 According to ISO. kEngineIsNotRunning 0x84 According to ISO. kEngineRunTimeTooLow 0x85 According to ISO. kTemperatureTooHigh 0x86 According to ISO. kTemperatureTooLow 0x87 According to ISO. kVehicleSpeedTooHigh 0x88 According to ISO. kVehicleSpeedTooLow 0x89 According to ISO. kThrottlePedalTooHigh 0x8A According to ISO. kThrottlePedalTooLow 0x8B According to ISO. kTransmissionRangeNotInNeutral 0x8C According to ISO. kTransmissionRangeNotInGear 0x8D According to ISO. kBrakeSwitchNotClosed 0x8F According to ISO. kShifterLeverNotInPark 0x90 According to ISO. kTorqueConverterClutchLocked 0x91 According to ISO. kVoltageTooHigh 0x92 According to ISO. kVoltageTooLow 0x93 According to ISO.

<span id="page-161-25"></span><span id="page-161-22"></span><span id="page-161-21"></span><span id="page-161-18"></span><span id="page-161-17"></span><span id="page-161-16"></span><span id="page-161-15"></span><span id="page-161-14"></span><span id="page-161-13"></span><span id="page-161-11"></span><span id="page-161-10"></span><span id="page-161-9"></span><span id="page-161-5"></span><span id="page-161-4"></span><span id="page-161-2"></span>0x26 According to ISO.

<span id="page-161-40"></span><span id="page-161-37"></span><span id="page-161-36"></span><span id="page-161-35"></span><span id="page-161-32"></span><span id="page-161-28"></span><span id="page-161-27"></span><span id="page-161-26"></span><span id="page-161-23"></span><span id="page-161-20"></span><span id="page-161-19"></span><span id="page-161-12"></span><span id="page-161-8"></span><span id="page-161-7"></span><span id="page-161-6"></span>0x7E According to ISO.

kNoProcessingNoResponse 0xFF Deviating from ISO - no further service processing and no

**Table 9.137: Application Errors of Diag\_UDSNegativeResponseCode**

— AUTOSAR CONFIDENTIAL —

<span id="page-161-39"></span><span id="page-161-38"></span><span id="page-161-34"></span><span id="page-161-33"></span><span id="page-161-31"></span><span id="page-161-30"></span><span id="page-161-29"></span><span id="page-161-24"></span><span id="page-161-3"></span><span id="page-161-1"></span>response (silently ignore request message).

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-162-0"></span>**9.4.2 Application Error Sets**

*Error Set Name* Common

*Reference* [kNoSuchDTC](#page-160-5)

<span id="page-162-2"></span>**9.4.2.2 Diag\_RequestRestart**

*Error Set Name* RequestRestart

<span id="page-162-3"></span>**9.4.2.3 Diag\_ClearFailedReason**

*Error Set Name* ClearFailedReason

*Reference* [kRejected](#page-160-6)

*Description* This error set include the error to reject the restart execution.

*Description* This error set include the error to reject the restart execution.

*Description* This error set includes the different kind of rejections to clear DTCs.

*Description* This error set includes all NegativeResponseCodes defined in UDS.

*Reference* [kBrakeSwitchNotClosed](#page-161-3), [kBusyRepeatRequest](#page-161-4), [kConditionsNotCorrect](#page-161-5),

[kGeneralReject](#page-161-11), [kGeneralProgrammingFailure](#page-161-12),

<span id="page-162-5"></span>[kEngineIsNotRunning](#page-161-6), [kEngineIsRunning](#page-161-7), [kEngineRunTimeTooLow](#page-161-8),

[kIncorrectMessageLengthOrInvalidFormat](#page-161-13), [kInvalidKey](#page-161-14),

[kRpmTooLow](#page-161-20), [kSecurityAccessDenied](#page-161-21), [kServiceNotSupported](#page-161-22), [kServiceNotSupportedInActiveSession](#page-161-23), [kShifterLeverNotInPark](#page-161-24), [kSubfunctionNotSupported](#page-161-25), [kSubFunctionNotSupportedInActiveSession](#page-161-26), [kTemperatureTooHigh](#page-161-27), [kTemperatureTooLow](#page-161-28), [kTorqueConverterClutchLocked](#page-161-29), [kThrottlePedalTooHigh](#page-161-30), [kThrottlePedalTooLow](#page-161-31), [kTransferDataSuspended](#page-161-32), [kTransmissionRangeNotInGear](#page-161-33), [kTransmissionRangeNotInNeutral](#page-161-34),

[kVoltageTooHigh](#page-161-38), [kVoltageTooLow](#page-161-39), [kWrongBlockSequenceCounter](#page-161-40)

**Table 9.141: Application Errors of Set UDSNegativeResponseCode**

— AUTOSAR CONFIDENTIAL —

[kExceedNumberOfAttempts](#page-161-9), [kFailurePreventsExecutionOfRequestedAction](#page-161-10),

[kNoResponseFromSubnetComponent](#page-161-15), [kResponseTooLong](#page-161-16), [kRequestOutOfRange](#page-161-2), [kRequestSequenceError](#page-161-17), [kRequiredTimeDelayNotExpired](#page-161-18), [kRpmTooHigh](#page-161-19),

[kUploadDownloadNotAccepted](#page-161-35), [kVehicleSpeedTooHigh](#page-161-36), [kVehicleSpeedTooLow](#page-161-37),

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Reference* [kBusy](#page-160-7), [kFailed](#page-160-8), [kMemoryError](#page-160-9), [kWrongDtc](#page-160-10)

<span id="page-162-4"></span>**9.4.2.4 Diag\_UDSNegativeResponseCode**

*Error Set Name* UDSNegativeResponseCode

163 of 223

<span id="page-162-7"></span><span id="page-162-6"></span>**Table 9.138: Application Errors of Set Common**

**Table 9.139: Application Errors of Set RequestRestart**

<span id="page-162-8"></span>**Table 9.140: Application Errors of Set ClearFailedReason**

<span id="page-162-1"></span>**9.4.2.1 Diag\_Common**

<span id="page-163-0"></span>**9.4.2.5 Diag\_UDSNegativeResponseCodeValidation**

*Description* This error set includes all NegativeResponseCodes defined in UDS + the possbility to reject the request message without any response message. *Reference* [kBrakeSwitchNotClosed](#page-161-3), [kBusyRepeatRequest](#page-161-4), [kConditionsNotCorrect](#page-161-5),

[kGeneralReject](#page-161-11), [kGeneralProgrammingFailure](#page-161-12),

[kSecurityAccessDenied](#page-161-21), [kServiceNotSupported](#page-161-22),

**Table 9.142: Application Errors of Set UDSNegativeResponseCodeValidation**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-163-2"></span>**Table A.1: DataPrototype**

*Note* This meta-class represents the ability to indicate that the counter-based debounce algorithm shall be

5

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *DiagEventDebounceAlgorithm*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Referrable*

<span id="page-163-4"></span>[kEngineIsNotRunning](#page-161-6), [kEngineIsRunning](#page-161-7), [kEngineRunTimeTooLow](#page-161-8),

[kServiceNotSupportedInActiveSession](#page-161-23), [kShifterLeverNotInPark](#page-161-24), [kSubfunctionNotSupported](#page-161-25), [kSubFunctionNotSupportedInActiveSession](#page-161-26), [kTemperatureTooHigh](#page-161-27), [kTemperatureTooLow](#page-161-28), [kTorqueConverterClutchLocked](#page-161-29), [kThrottlePedalTooHigh](#page-161-30), [kThrottlePedalTooLow](#page-161-31), [kTransferDataSuspended](#page-161-32), [kTransmissionRangeNotInGear](#page-161-33), [kTransmissionRangeNotInNeutral](#page-161-34),

[kVoltageTooHigh](#page-161-38), [kVoltageTooLow](#page-161-39), [kWrongBlockSequenceCounter](#page-161-40)

<span id="page-163-3"></span>[SwDataDefProps](#page-194-2) 0..1 aggr This property allows to specify data definition properties

This is related to set the ECUC choice container DemDebounceAlgorithmClass to DemDebounce

Integer 0..1 attr Threshold to allocate an event memory entry and to

capture the Freeze Frame.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

which apply on data prototype level.

[kIncorrectMessageLengthOrInvalidFormat](#page-161-13), [kInvalidKey](#page-161-14), [kNoProcessingNoResponse](#page-161-1), [kNoResponseFromSubnetComponent](#page-161-15), [kResponseTooLong](#page-161-16), [kRequestOutOfRange](#page-161-2), [kRequestSequenceError](#page-161-17), [kRequiredTimeDelayNotExpired](#page-161-18), [kRpmTooHigh](#page-161-19), [kRpmTooLow](#page-161-20),

[kExceedNumberOfAttempts](#page-161-9), [kFailurePreventsExecutionOfRequestedAction](#page-161-10),

[kUploadDownloadNotAccepted](#page-161-35), [kVehicleSpeedTooHigh](#page-161-36), [kVehicleSpeedTooLow](#page-161-37),

*Error Set Name* UDSNegativeResponseCodeValidation

<span id="page-163-1"></span>**A Mentioned Manifest Elements**

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

used by the DEM for this diagnostic monitor.

*Class* **DiagEventDebounceCounterBased**

CounterBased.

*Class DataPrototype* (abstract)

swDataDef Props

counterBased FdcThreshold StorageValue

164 of 223

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *AutosarDataPrototype*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Referrable*

4

Integer 1 attr This value shall be taken to decrement the internal

Integer 1 attr This value shall be taken to increment the internal

Boolean 1 attr This value activates or deactivates the counter

counterJumpUp Boolean 1 attr This value activates or deactivates the counter jump-up

**Table A.2: DiagEventDebounceCounterBased**

*Note* This meta-class represents the ability to indicate that the time-based pre-debounce algorithm shall be

*Base ARObject*, *DiagEventDebounceAlgorithm*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Referrable*

<span id="page-164-7"></span>Integer 1 attr This value represents the initial value of the internal

behavior.

Integer 1 attr This value defines the event-specific limit that indicates

This is related to set the EcuC choice container DemDebounceAlgorithmClass to DemDebounceTime

TimeValue 0..1 attr Threshold to allocate an event memory entry and to

TimeValue 1 attr This value represents the event-specific delay indicating the "failed" status.

TimeValue 1 attr This value represents the event-specific delay indicating

**Table A.3: DiagEventDebounceTimeBased**

*Note* This meta-class represents an abstract base class for the modeling of a diagnostic data identifier (DID). *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

<span id="page-164-0"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

**Table A.4: DiagnosticAbstractDataIdentifier**

— AUTOSAR CONFIDENTIAL —

<span id="page-164-12"></span>the "passed" status.

diagnostic workflow

<span id="page-164-5"></span>Integer 1 attr This value represents the initial value of the internal

Integer 1 attr This value defines the event-specific limit that indicates

debounce counter.

debounce counter.

jump-down behavior.

incrementing to decrementing.

decrementing to incrementing.

<span id="page-164-9"></span>the "passed" counter status.

capture the Freeze Frame.

DiagnosticAbstractDataIdentifier in the scope of

Document ID 723: AUTOSAR\_SWS\_Diagnostics

debounce counter if the counting direction changes from

debounce counter if the counting direction changes from

the "failed" counter status.

*Class* **DiagEventDebounceCounterBased**

*Class* **DiagEventDebounceTimeBased**

Base.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

*Class DiagnosticAbstractDataIdentifier* (abstract)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

*Referrable*, *PackageableElement*, *Referrable Subclasses* [DiagnosticDataIdentifier,](#page-170-1) DiagnosticDynamicDataIdentifier *Attribute Type Mul. Kind Note*

used by the Dem for this diagnostic monitor.

counter DecrementStep

counter IncrementStep

<span id="page-164-1"></span>Size

<span id="page-164-2"></span>counterFailed Threshold

<span id="page-164-8"></span>counterJump Down

counterJump DownValue

counterJumpUp

<span id="page-164-4"></span>counterPassed Threshold

timeBasedFdc Threshold StorageValue

<span id="page-164-10"></span>timeFailed Threshold

<span id="page-164-11"></span>timePassed Threshold

165 of 223

<span id="page-164-6"></span>Value

<span id="page-164-3"></span>Size

*Class* **DiagnosticAccessPermission**

[Diagnostic](#page-174-0)

*Class* **DiagnosticAging**

<span id="page-165-6"></span>agingCycle [DiagnosticOperation](#page-179-2) [Cycle](#page-179-2)

*Class* **DiagnosticClearCondition**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Note* Defines the aging algorithm.

<span id="page-165-1"></span>diagnostic Session

166 of 223

<span id="page-165-3"></span>environmental Condition

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Attribute Type Mul. Kind Note*

<span id="page-165-2"></span>[EnvironmentalCondition](#page-174-0)

*Note* This represents the specification of whether a given service can be accessed according to the existence

of information that are put into context for the purpose of checking for access rights.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

securityLevel [DiagnosticSecurityLevel](#page-182-3) \* ref This represents the associated DiagnosticSecurityLevels **Table A.5: DiagnosticAccessPermission**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

<span id="page-165-7"></span>threshold PositiveInteger 0..1 attr Number of aging cycles needed to unlearn/delete the

<span id="page-165-4"></span>**Table A.6: DiagnosticAging**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DiagnosticDesign::DiagnosticClearCondition

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *DiagnosticCondition*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

**Table A.7: DiagnosticClearCondition**

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class describes a clear condition for diagnostic purposes.

atp.recommendedPackage=DiagnosticConditions

event.

In other words, this meta-class acts as a mapping element between several (otherwise unrelated) pieces

[DiagnosticSession](#page-186-2) \* ref This represents the associated DiagnosticSessions

0..1 ref This represents the environmental conditions associated

with the access permission.

0..1 ref This represents the applicable aging cycle.

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=agingCycle, variationPoint.ShortLabel

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-165-0"></span>of meta-classes referenced by a particular DiagnosticAccessPermission.

**Tags:** atp.recommendedPackage=DiagnosticAccessPermissions

*Referrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticAging

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

<span id="page-165-5"></span>**Tags:** atp.recommendedPackage=DiagnosticAgings

*Enumeration* **DiagnosticClearDtcLimitationEnum**

*Enumeration* **DiagnosticClearEventBehaviorEnum**

*Note* Possible behavior for clearing events.

*Note* Scope of the DEM\_ClearDTC Api.

*Literal Description*

*Literal Description*

*Class* **DiagnosticComControl**

Class

<span id="page-166-4"></span>noStatusByte Change

comControl Class

customSub Function Number

167 of 223

*Base ARObject*

<span id="page-166-5"></span>onlyThisCycleAnd Readiness

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

The event status byte keeps unchanged.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Attribute Type Mul. Kind Note*

DiagnosticComControl

*Class* «atpVariation» **DiagnosticCommonProps**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

**Tags:** vh.latestBindingTime=codeGenerationTime

<span id="page-166-7"></span><span id="page-166-6"></span>**Table A.8: DiagnosticClearDtcLimitationEnum**

The OperationCycle and readiness bits of the event status byte are reset.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::CommunicationControl

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceInstance](#page-184-0)*,

1 ref This reference substantiates that abstract reference in the role serviceClass for this specific concrete class. Thereby, the reference represents the ability to access shared attributes among all DiagnosticComControl in the

sub-function number if none of the standardized values of

Document ID 723: AUTOSAR\_SWS\_Diagnostics

given context.

<span id="page-166-0"></span>category shall be used.

PositiveInteger 0..1 attr This attribute shall be used to define a custom

**Table A.10: DiagnosticComControl**

*Note* This meta-class aggregates a number of common properties that are shared among a diagnostic extract.

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=DiagnosticCommunicationControls

*[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Note* This represents an instance of the "Communication Control" diagnostic service.

<span id="page-166-3"></span>**Table A.9: DiagnosticClearEventBehaviorEnum**

<span id="page-166-2"></span><span id="page-166-1"></span>allSupportedDtcs DEM\_ClearDtc API accepts all supported DTC values. **Tags:** atp.EnumerationValue=0 clearAllDtcs DEM\_ClearDtc API accepts ClearAllDTCs only. **Tags:** atp.EnumerationValue=1

every aging cycles or else only tested aging cycle are

If the attribute is set to FALSE: aging cycle counter is

considered for aging cycle counter.

processed every aging cycle.

1 attr Defines the scope of the DEM\_ClearDTC Api.

aggregation is set to 0..\*.

DefProps.baseType attribute.

0..1 attr This attribute determines whether the capturing of

1 attr This attribute defines, whether support for event

1 attr Describes the primary trigger to allocate an event

1 attr This attribute defines the consideration of the fault

ByteOrderEnum 1 attr Defines the default endianness of the data belonging to a

terminated.

PositiveInteger 0..1 attr This attribute fixes the maximum number of event entries

PositiveInteger 1 attr Maximum number of negative responses with response

strategy is followed.

in the fault memory.

value gets reached.

response apply.

memory entry.

Boolean 1 attr This attribute defines, whether the confirmed bit is reset

Boolean 1 attr If set to FALSE the DCM will not respond to diagnostic

5

— AUTOSAR CONFIDENTIAL —

(Response IDs).

PositiveInteger 1 attr Mask for the supported DTC status bits by the Dem.

\* aggr Defines the used debounce algorithms relevant in the context of the enclosing

> DiagnosticCommonProps. Usually, there is a variety of debouncing algorithms to take into account and therefore the multiplicity of this

DID or RID which is applicable if the DiagnosticData Element does not define the endianness via the swData

environment data is done synchronously inside the report API function or whether the capturing shall be done asynchronously, i.e. after the report API function already

displacement is enabled or not, and which displacement

code 0x78 (requestCorrectlyReceived-ResponsePending) allowed per request. DCM will send a negative response with response code 0x10 (generalReject), in case the limit

Value 0xFF means that no limit number of NRC 0x78

confirmation process for the occurrence counter.

or not while an event memory entry will be displaced.

request that contains a service ID which is in the range from 0x40 to 0x7F or in the range from 0xC0 to 0xFF

Document ID 723: AUTOSAR\_SWS\_Diagnostics

If the attribute is set to TRUE: only tested aging cycle are

4

<span id="page-167-3"></span>Boolean 1 attr Defines whether the aging cycle counter is processed

considered.

*Class* «atpVariation» **DiagnosticCommonProps**

[DiagnosticClearDtc](#page-166-6) [LimitationEnum](#page-166-6)

[DiagnosticDebounce](#page-171-0) [AlgorithmProps](#page-171-0)

DiagnosticDataCapture

<span id="page-167-2"></span>DiagnosticMemoryEntry StorageTriggerEnum

DiagnosticOccurrence CounterProcessing

DiagnosticEvent DisplacementStrategy

Enum

Enum

Enum

agingRequires TestedCycle

<span id="page-167-1"></span>clearDtc Limitation

debounce AlgorithmProps

default Endianness

dtcStatus AvailabilityMask

event Displacement Strategy

environment DataCapture

maxNumberOf EventEntries

maxNumberOf Request Correctly Received Response Pending

<span id="page-167-0"></span>memoryEntry StorageTrigger

occurrence Counter Processing

resetConfirmed BitOnOverflow

responseOnAll RequestSids

can not be processed (e.g. due to priority assessment). TRUE: when the second request (Client B) can not be processed, it shall be answered with NRC21 BusyRepeat

FALSE: when the second request (Client B) can not be

This delay indicates the time at ECU boot power-on time where the Dcm remains in the default session and does

displacement mechanism shall be applied to the "Test

permanent storage of the "TestFailed" status bits.

GetTranslationType and does not relate to/influence the

record numbers for event-specific freeze frame records.

processed, it shall not be responded.

not accept a security access.

1 attr This attribute defines, whether the aging and

true: storage activated false: storage deactivated

0..1 attr Behavior of the linked indicator.

here.

elements. The granularity of the DiagonsticContributionSet is arbitrary in order to support the aspect of decentralized configuration, i.e. different contributors can come up with an own DiagnosticContribution

<span id="page-168-0"></span>**Table A.12: DiagnosticConnectedIndicator**

*Note* This meta-class represents a root node of a diagnostic extract. It bundles a given set of diagnostic model

5

— AUTOSAR CONFIDENTIAL —

supported Dem functionality.

FailedSinceLastClear" status bits.

1 attr This attribute defines the format returned by Dem\_Dcm

<span id="page-168-4"></span>1 attr This attribute defines the type of assigning freeze frame

1 ref The deactivation of indicators per event is defined as

healing of a diagnostic event. The operation cycle in which the warning indicator will be switched off is defined

Document ID 723: AUTOSAR\_SWS\_Diagnostics

4

<span id="page-168-3"></span>TimeValue 1 attr Start delay timer on power on in seconds.

Boolean 1 attr This parameter is used to activate/deactivate the

**Table A.11: DiagnosticCommonProps**

Boolean 1 attr Defines the reaction upon a second request (ClientB) that

Request.

*Class* «atpVariation» **DiagnosticCommonProps**

[DiagnosticStatusBit](#page-186-7) [HandlingTestFailed](#page-186-7) [SinceLastClearEnum](#page-186-7)

<span id="page-168-2"></span>DiagnosticTypeOfDtc SupportedEnum

<span id="page-168-7"></span>DiagnosticTypeOf FreezeFrameRecord NumerationEnum

*Class* **DiagnosticConnectedIndicator**

<span id="page-168-6"></span>IndicatorBehaviorEnum

behavior DiagnosticConnected

healingCycle [DiagnosticOperation](#page-179-2) [Cycle](#page-179-2)

*Class* **DiagnosticContributionSet**

Set.

169 of 223

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent *Note* Description of indicators that are defined per DiagnosticEvent. *Base ARObject*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

<span id="page-168-5"></span>indicator [DiagnosticIndicator](#page-177-0) 1 ref Reference to the used indicator.

**Tags:** atp.recommendedPackage=DiagnosticContributionSets

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticContribution

<span id="page-168-1"></span>responseOn Second Declined Request

securityDelay TimeOnBoot

statusBit HandlingTest FailedSinceLast

statusBit StorageTest Failed

typeOfDtc Supported

typeOfFreeze FrameRecord Numeration

<span id="page-168-8"></span>Clear

4

serviceTable DiagnosticServiceTable \* ref This represents the collection of DiagnosticServiceTables

<span id="page-169-0"></span>**Table A.13: DiagnosticContributionSet**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceInstance](#page-184-0)*,

<span id="page-169-2"></span>**Table A.14: DiagnosticControlDTCSetting**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ControlDTCSetting

*[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataByIdentifier *Note* This represents an abstract base class for all diagnostic services that access data by identifier. *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceInstance](#page-184-0)*,

*[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses* [DiagnosticReadDataByIdentifier,](#page-180-2) DiagnosticReadScalingDataByIdentifier, [DiagnosticWriteDataBy](#page-189-0)

**Tags:** atp.recommendedPackage=DiagnosticControlDtcSettings

*Note* This represents an instance of the "Control DTC Setting" diagnostic service.

0..1 aggr This attribute represents a collection of diagnostic

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

**Tags:** atp.Splitkey=commonProperties

\* ref This represents a DiagnosticCommonElement considered in the context of the DiagnosticContributionSet **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable

ContributionSet.

ContributionSet.

Label

<span id="page-169-1"></span>PositiveInteger 1 attr This represents the DTCSettingType defined by ISO

properties that are shared among the entire Diagnostic

**Tags:** atp.Splitkey=element, variationPoint.shortLabel

**Tags:** atp.Splitkey=serviceTable, variationPoint.short

to be considered in the scope of this Diagnostic

**Stereotypes:** atpSplitable; atpVariation

1 ref This reference substantiates that abstract reference in the role serviceClass for this specific concrete class. Thereby, the the reference represents the ability to access shared attributes among all DiagnosticControl

14229-1. The pre-defined values are 1 (ON) and 2 (OFF).

Document ID 723: AUTOSAR\_SWS\_Diagnostics

DTCSetting in the given context.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Packageable*

*Class* **DiagnosticContributionSet**

[Props](#page-166-0)

*Class* **DiagnosticControlDTCSetting**

dtcSettingClass DiagnosticControlDTC

dtcSetting Parameter

170 of 223

SettingClass

*Class DiagnosticDataByIdentifier* (abstract)

*Attribute Type Mul. Kind Note*

[Identifier](#page-189-0)

*Attribute Type Mul. Kind Note*

element DiagnosticCommon Element

common Properties *Element*, *Referrable*

[DiagnosticCommon](#page-166-0)

*Attribute Type Mul. Kind Note*

4

<span id="page-170-0"></span>**Table A.15: DiagnosticDataByIdentifier**

*Note* This meta-class represents the ability to describe a concrete piece of data to be taken into account for

scalingInfoSize PositiveInteger 0..1 attr Size in bytes of scaling information for the DiagnosticData

<span id="page-170-1"></span>**Table A.16: DiagnosticDataElement**

*Note* This meta-class represents the ability to model a diagnostic data identifier (DID) that is fully specified

*Base ARElement*, *ARObject*, *CollectableElement*, *[DiagnosticAbstractDataIdentifier](#page-164-12)*, *DiagnosticCommon Element*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-170-4"></span>dataElement [DiagnosticParameter](#page-179-6) 1..\* aggr This is the dataElement associated with the Diagnostic

didSize PositiveInteger 0..1 attr This attribute indicates the size in bytes of the Diagnostic

<span id="page-170-2"></span>representsVin Boolean 0..1 attr This attributes indicates whether the specific Diagnostic

**Table A.17: DiagnosticDataIdentifier**

— AUTOSAR CONFIDENTIAL —

1 ref This represents the linked DiagnosticDataIdentifier.

0..1 attr This attribute controls the meaning of the value of the

formulae and data constraints.

an array of data. The attribute determines the size of the array in terms of how many elements the array can take.

Element if used with DiagnosticReadScalingDataBy

in order to support the definition of e.g. computation

array size.

PositiveInteger 0..1 attr The existence of this attribute turns the data instance into

Identifier

[SwDataDefProps](#page-194-2) 0..1 aggr This property allows to specify data definition properties

DataIdentifier.

DataIdentifier.

Label

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

0..1 aggr This attribute represents the supported information

**Tags:** atp.Splitkey=dataElement, variationPoint.short

DataIdentifier represents the vehicle identification.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

associated with the DiagnosticDataIdentifier.

*Class DiagnosticDataByIdentifier* (abstract)

diagnostic purposes.

ArraySizeSemantics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

**Tags:** atp.recommendedPackage=DiagnosticDataIdentifiers

regarding the payload at configuration-time.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

<span id="page-170-3"></span>dataIdentifier [DiagnosticAbstractData](#page-164-12) [Identifier](#page-164-12)

*Class* **DiagnosticDataElement**

Enum

*Class* **DiagnosticDataIdentifier**

supportInfoByte DiagnosticSupportInfo Byte

171 of 223

arraySize Semantics

maxNumberOf Elements

swDataDef Props

*Class* **DiagnosticDataIdentifierSet**

<span id="page-171-6"></span>contexts.

dataIdentifier (ordered)

<span id="page-171-2"></span>debounce Algorithm

<span id="page-171-3"></span>debounce Behavior

debounce CounterStorage

172 of 223

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

*Note* Defines properties for the debounce algorithm class.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticDebounceAlgorithmProps**

DiagEventDebounce

[DiagnosticDebounce](#page-171-7) [BehaviorEnum](#page-171-7)

*Enumeration* **DiagnosticDebounceBehaviorEnum**

*Note* Event debounce algorithm behavior options.

**Tags:** atp.EnumerationValue=0

the next valid event report. **Tags:** atp.EnumerationValue=1

*Base ARObject*, *Referrable*

*Literal Description*

Algorithm

**Tags:** atp.recommendedPackage=DiagnosticDataIdentifierSets

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncingAlgorithm

*Note* This represents the ability to define a list of DiagnosticDataIdentifiers that can be reused in different

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

[DiagnosticDataIdentifier](#page-170-1) \* ref Reference to an orderd list of Data Identifiers.

<span id="page-171-0"></span>1 aggr This represents the actual debounce algorithm.

<span id="page-171-1"></span>Boolean 0..1 attr Switch to store the debounce counter value non-volatile or not.

enable condition is not fulfilled or ControlDTCSetting of the related event is disabled. After all related enable conditions are fulfilled and ControlDTCSetting of the related event is enabled again, the event

ControlDTCSetting of the related event is disabled. The qualification of the event will be restarted with

**Table A.19: DiagnosticDebounceAlgorithmProps**

<span id="page-171-4"></span>freeze The event debounce counter will be frozen with the current value and will not change while a related

qualification will continue with the next report of the event (i.e. SetEventStatus).

<span id="page-171-5"></span>reset The event debounce counter will be reset to initial value if a related enable condition is not fulfilled or

**Table A.20: DiagnosticDebounceBehaviorEnum**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticDebouncingAlgorithm

1 attr This attribute defines how the event debounce algorithm

<span id="page-171-7"></span>false: debounce counter value is volatile

will behave, if a related enable condition is not fulfilled or ControlDTCSetting of the related event is disabled.

true: debounce counter value shall be stored non-volatile

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Table A.18: DiagnosticDataIdentifierSet**

<span id="page-172-4"></span>access is further qualified by the DiagnosticDemProvided

sub-function number if none of the standardized values of

1 ref This reference substantiates that abstract reference in the role serviceClass for this specific concrete class. Thereby, the reference represents the ability to access shared attributes among all DiagnosticEcuReset in the

0..1 attr This attribute defines whether the response to the Ecu

Reset service shall be transmitted before or after the

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Class* **DiagnosticDemProvidedDataMapping**

*Class* **DiagnosticEcuReset**

ecuResetClass [DiagnosticEcuReset](#page-172-1) [Class](#page-172-1)

*Class* **DiagnosticEcuResetClass**

<span id="page-172-3"></span>customSub Function Number

<span id="page-172-2"></span>respondTo Reset

173 of 223

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Attribute Type Mul. Kind Note*

*Note* This represents the ability to define the nature of a data access for a DiagnosticDataElement in the Dem.

dataElement [DiagnosticDataElement](#page-170-0) 0..1 ref This represents the DiagnosticDataElement for which the

<span id="page-172-5"></span>dataProvider NameToken 1 attr This represents the ability to further specify the access

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceInstance](#page-184-0)*,

<span id="page-172-1"></span>**Table A.22: DiagnosticEcuReset**

*Note* This meta-class contains attributes shared by all instances of the "Ecu Reset" diagnostic service.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceClass](#page-183-0)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

**Table A.23: DiagnosticEcuResetClass**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute shall be used to define a custom

category shall be used.

given context.

actual reset.

*[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-172-0"></span>**Table A.21: DiagnosticDemProvidedDataMapping**

DataMapping.

within the Dem.

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

**Tags:** atp.recommendedPackage=DiagnosticEcuResets

*Note* This represents an instance of the "ECU Reset" diagnostic service.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[DiagnosticResponseTo](#page-181-0) [EcuResetEnum](#page-181-0)

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Class* **DiagnosticEnableCondition**

*Note* Specification of an enable condition.

*Attribute Type Mul. Kind Note* – – – – –

*Class DiagnosticEnvCompareCondition* (abstract)

*Base ARObject*, *DiagnosticEnvConditionFormulaPart*

compareType DiagnosticCompare

TypeEnum

*Class* **DiagnosticEnvConditionFormula**

Formula.nrcValue.

OperatorEnum

op DiagnosticLogical

174 of 223

part (ordered) DiagnosticEnvCondition FormulaPart

*Base ARObject*, *DiagnosticEnvConditionFormulaPart Attribute Type Mul. Kind Note*

*Subclasses* [DiagnosticEnvDataCondition,](#page-174-1) DiagnosticEnvModeCondition *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

<span id="page-173-3"></span>**Tags:** atp.recommendedPackage=DiagnosticConditions

specified in DiagnosticCompareCondition.compareType.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *DiagnosticCondition*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EnvironmentalCondition *Note* DiagnosticCompareConditions are atomic conditions. They are based on the idea of a comparison at

<span id="page-173-1"></span>**Table A.24: DiagnosticEnableCondition**

**Table A.25: DiagnosticEnvCompareCondition**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EnvironmentalCondition *Note* A DiagnosticEnvConditionFormula embodies the computation instruction that is to be evaluated at

<span id="page-173-2"></span>nrcValue PositiveInteger 0..1 attr This attribute represents the concrete NRC value that

**Table A.26: DiagnosticEnvConditionFormula**

— AUTOSAR CONFIDENTIAL —

logical operations specified by DiagnosticEnvConditionFormula.op.

runtime of some variable data with something constant. The type of the comparison (==, !=, <, <=, ...) is

comparison.

runtime to determine if the DiagnosticEnvironmentalCondition is currently present (i.e. the formula is evaluated to true) or not (otherwise). The formula itself consists of parts which are combined by the

If a diagnostic functionality cannot be executed because an environmental condition fails then the diagnostic stack shall send a negative response code (NRC) back to the client. The value of the NRC is directly related to the specific formula and is therefore formalized in the attribute DiagnosticEnvCondition

<span id="page-173-0"></span>1 attr This attributes represents the concrete type of the

shall be returned if the condition fails.

\* aggr This aggregation represents the collection of formula

(supported operators: and, or) of the condition formula.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

parts that can be combined by logical operators.

1 attr This attribute represents the concrete operator

*Class* **DiagnosticEnvDataCondition**

supported.

*Class* **DiagnosticEnvironmentalCondition**

formula [DiagnosticEnvCondition](#page-173-0) [Formula](#page-173-0)

modeElement DiagnosticEnvMode Element

*Class* **DiagnosticEvent**

<span id="page-174-4"></span>clearEvent Behavior

connected Indicator

eventClear Allowed

<span id="page-174-3"></span>eventFailure CycleCounter Threshold

175 of 223

*Attribute Type Mul. Kind Note*

vehicle is not driving, i.e. vehicle speed == 0).

*Referrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

*Referrable*, *PackageableElement*, *Referrable*

**Tags:** atp.recommendedPackage=DiagnosticEvents

*Attribute Type Mul. Kind Note*

*Note* This element is used to configure DiagnosticEvents.

*Attribute Type Mul. Kind Note*

[DiagnosticClearEvent](#page-166-7) [BehaviorEnum](#page-166-7)

[DiagnosticConnected](#page-168-4)

DiagnosticEventClear AllowedEnum

[Indicator](#page-168-4)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EnvironmentalCondition

*Base ARObject*, *[DiagnosticEnvCompareCondition](#page-173-1)*, *DiagnosticEnvConditionFormulaPart*

*Note* A DiagnosticEnvDataCondition is an atomic condition that compares the current value of the referenced

compareValue ValueSpecification 1 aggr This attribute represents a fixed compare value taken to

dataElement [DiagnosticDataElement](#page-170-0) 1 ref This reference represents the related diagnostic data

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EnvironmentalCondition *Note* The meta-class DignosticEnvironmentalCondition formalizes the idea of a condition which is evaluated

**Tags:** atp.recommendedPackage=DiagnosticEnvironmentalConditions

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

<span id="page-174-2"></span>**Table A.28: DiagnosticEnvironmentalCondition**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

**Table A.27: DiagnosticEnvDataCondition**

<span id="page-174-1"></span>DiagnosticDataElement with a constant value defined by the ValueSpecification. All compareTypes are

<span id="page-174-0"></span>element.

during runtime of the ECU by looking at "environmental" states (e.g. one such condition is that the

Condition.

evaluate the compare condition.

1 aggr This attribute represents the formula part of the DiagnosticEnvironmentalCondition.

\* aggr This aggregation contains a representation of Mode

0..1 attr This attribute defines the resulting UDS DTC status byte

**Stereotypes:** atpSplitable; atpVariation

0..1 attr This attribute defines whether the Dem has access to a "ClearEventAllowed" callback.

**Tags:** vh.latestBindingTime=postBuild

to the ClearEventAllowed callback.

vh.latestBindingTime=postBuild

event based fault confirmation. **Stereotypes:** atpVariation

\* aggr Event specific description of Indicators.

PositiveInteger 0..1 attr This attribute defines the number of failure cycles for the

5

— AUTOSAR CONFIDENTIAL —

Declarations in the context of a DiagnosticEnvironmental

for the related event, which shall not be cleared according

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 723: AUTOSAR\_SWS\_Diagnostics

1 attr This attribute is used to distinguish between SWC and

Frames is supported by the assigned event or not. True: Prestorage of FreezeFrames is supported False: Prestorage of FreezeFrames is not supported

operations PrestoreFreezeFrame and ClearPrestored FreezeFrame of the service interface DiagnosticMonitor) this attribute indicates if the Event requires the data to be stored in non-volatile memory. TRUE = Dem shall store the prestored data in non-volatile memory, FALSE = Data

reset the indication of a failed test in the current operation cycle. If the attribute is set to false then reporting PASSED will be ignored and not lead to a reset of the

can be lost at shutdown (not stored in Nvm)

BSW events.

Boolean 1 attr This attribute describes whether the Prestorage of Freeze

Boolean 0..1 attr If the Event uses a prestored freeze-frame (using the

Boolean 0..1 attr If the attribute is set to true then reporting PASSED will

**Table A.29: DiagnosticEvent**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

diagnosticEvent [DiagnosticEvent](#page-174-2) 1 ref Reference to a DiagnosticEvent to which a Debounce

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

diagnosticEvent [DiagnosticEvent](#page-174-2) 1 ref Reference to a DiagnosticEvent to which an Enable

**Table A.31: DiagnosticEventToEnableConditionGroupMapping**

— AUTOSAR CONFIDENTIAL —

**Table A.30: DiagnosticEventToDebounceAlgorithmMapping**

*Class* **DiagnosticEventToDebounceAlgorithmMapping**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEventToEnableConditionGroupMapping**

*Attribute Type Mul. Kind Note*

DiagnosticEnable ConditionGroup

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which EnableConditionGroup is applicable for a DiagnosticEvent. **Tags:** atp.recommendedPackage=DiagnosticMappings

<span id="page-175-1"></span>[DiagnosticDebounce](#page-171-0) [AlgorithmProps](#page-171-0)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which Debounce Algorithm is applicable for a DiagnosticEvent. **Tags:** atp.recommendedPackage=DiagnosticMappings

<span id="page-175-0"></span>indication of a failed test.

1 ref Reference to a DebounceAlgorithm assigned to a

DiagnosticEvent.

<span id="page-175-3"></span>Algorithm is assigned.

ConditionGroup is assigned.

DiagnosticEvent.

1 ref Reference to an EnableConditionGroup assigned to a

Document ID 723: AUTOSAR\_SWS\_Diagnostics

4

*Class* **DiagnosticEvent** eventKind DiagnosticEventKind Enum

prestorage FreezeFrame

prestored Freezeframe StoredInNvm

recoverableIn SameOperation

Cycle

<span id="page-175-2"></span>debounce Algorithm

enableCondition

Group

*Class* **DiagnosticEventToOperationCycleMapping**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEventToStorageConditionGroupMapping**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticEventToTroubleCodeUdsMapping**

*Attribute Type Mul. Kind Note*

troubleCodeUds [DiagnosticTroubleCode](#page-188-0) [Uds](#page-188-0)

*Class* **DiagnosticExtendedDataRecord**

*Note* Description of an extended data record.

DiagnosticStorage ConditionGroup

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which StorageConditionGroup is applicable for a DiagnosticEvent. **Tags:** atp.recommendedPackage=DiagnosticMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

*Note* Defines which UDS Diagnostic Trouble Code is applicable for a DiagnosticEvent. **Tags:** atp.recommendedPackage=DiagnosticMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticExtendedDataRecord

*Referrable*, *PackageableElement*, *Referrable*

**Tags:** atp.recommendedPackage=DiagnosticExtendedDataRecords

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

diagnosticEvent [DiagnosticEvent](#page-174-2) 1 ref Reference to a DiagnosticEvent to which a UDS

<span id="page-176-1"></span>**Table A.34: DiagnosticEventToTroubleCodeUdsMapping**

operationCycle [DiagnosticOperation](#page-179-2) [Cycle](#page-179-2)

storage ConditionGroup

177 of 223

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping *Note* Defines which OperationCycle is applicable for a DiagnosticEvent.

<span id="page-176-3"></span>**Tags:** atp.recommendedPackage=DiagnosticMappings

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

diagnosticEvent [DiagnosticEvent](#page-174-2) 1 ref Reference to a DiagnosticEvent to which a Storage

**Table A.33: DiagnosticEventToStorageConditionGroupMapping**

diagnosticEvent [DiagnosticEvent](#page-174-2) 1 ref Reference to a DiagnosticEvent to which an Operation

<span id="page-176-4"></span>**Table A.32: DiagnosticEventToOperationCycleMapping**

<span id="page-176-2"></span>Cycle is assigned.

ConditionGroup is assigned.

<span id="page-176-0"></span>DiagnosticEvent.

1 ref Reference to a StorageConditionGroup assigned to a

Diagnostic Trouble Code is assigned.

to a DiagnosticEvent.

<span id="page-176-5"></span>1 ref Reference to an UDS Diagnostic Trouble Code assigned

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-176-6"></span>Event.

1 ref Reference to an OperationCycle assigned to a Diagnostic

4

nature of the custom trigger.

1 attr This attribute specifies the primary trigger to allocate an

True: This extended data record is captured every time. False: This extended data record is only captured for new

extended data record.

event memory entry.

event memory entries.

nature of the custom trigger.

**Stereotypes:** atpVariation

event memory entry.

memory entries.

PositiveInteger 1 attr This attribute defines the number of healing cycles for the

WarningIndicatorOffCriteria **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_Diagnostics

record is stored/updated.

**Tags:** vh.latestBindingTime=preCompileTime

True: FreezeFrame record is captured every time. False: FreezeFrame record is only captured for new event

1 attr This attribute defines the primary trigger to allocate an

captured.

customTrigger String 0..1 attr This attribute shall be taken to verbally describe the

<span id="page-177-8"></span>recordElement [DiagnosticParameter](#page-179-6) \* aggr Defined DataElements in the extended record element. recordNumber PositiveInteger 1 attr This attribute specifies an unique identifier for an

<span id="page-177-7"></span>update Boolean 1 attr This attribute defines when an extended data record is

<span id="page-177-2"></span>**Table A.35: DiagnosticExtendedDataRecord**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

customTrigger String 0..1 attr This attribute shall be taken to verbally describe the

<span id="page-177-5"></span>recordNumber PositiveInteger 0..1 attr This attribute defines a record number for a freeze frame

update Boolean 0..1 attr This attribute defines the approach when the freeze frame

<span id="page-177-0"></span>**Table A.36: DiagnosticFreezeFrame**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

record.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticFreezeFrame *Note* This element describes combinations of DIDs for a non OBD relevant freeze frame. **Tags:** atp.recommendedPackage=DiagnosticFreezeFrames

*Referrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticIndicator

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=DiagnosticIndicators

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticExtendedDataRecord**

<span id="page-177-6"></span>TriggerEnum

*Class* **DiagnosticFreezeFrame**

<span id="page-177-3"></span>trigger DiagnosticRecord

*Class* **DiagnosticIndicator**

<span id="page-177-1"></span>healingCycle Counter Threshold

178 of 223

*Note* Definition of an indicator.

TriggerEnum

<span id="page-177-4"></span>trigger DiagnosticRecord

*Attribute Type Mul. Kind Note*

4

<span id="page-178-2"></span>**Table A.37: DiagnosticIndicator**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

*Subclasses* [DiagnosticDemProvidedDataMapping,](#page-172-4) [DiagnosticEventToDebounceAlgorithmMapping,](#page-175-0) [DiagnosticEvent](#page-175-3)

<span id="page-178-1"></span>**Table A.38: DiagnosticMapping**

[ToEnableConditionGroupMapping,](#page-175-3) [DiagnosticEventToOperationCycleMapping,](#page-176-2) [DiagnosticEventTo](#page-176-6) [StorageConditionGroupMapping,](#page-176-6) DiagnosticEventToTroubleCodeJ1939Mapping, [DiagnosticEventTo](#page-176-0) [TroubleCodeUdsMapping,](#page-176-0) DiagnosticFimAliasEventGroupMapping, DiagnosticFimAliasEventMapping, DiagnosticInhibitSourceEventMapping, DiagnosticJ1939SpnMapping, [DiagnosticServiceDataMapping,](#page-184-1) *DiagnosticSwMapping*, [DiagnosticTroubleCodeUdsToClearConditionGroupMapping,](#page-189-1) DiagnosticTrouble

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMemory](#page-178-1)*

*Note* This represents a primary memory for a diagnostic event.

*Attribute Type Mul. Kind Note* – – – – –

*Referrable*, *PackageableElement*, *Referrable*

*Note* This abstract meta-class represents a possible memory destination for a diagnostic event.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

<span id="page-178-0"></span>**Table A.39: DiagnosticMemoryDestination**

*[Destination](#page-178-1)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

**Table A.40: DiagnosticMemoryDestinationPrimary**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Subclasses* DiagnosticMemoryDestinationMirror, [DiagnosticMemoryDestinationPrimary,](#page-178-0) [DiagnosticMemory](#page-179-0)

*Note* Abstract element for different kinds of diagnostic mappings.

CodeUdsToTroubleCodeObdMapping *Attribute Type Mul. Kind Note* – – – – –

*Class DiagnosticMemoryDestination* (abstract)

[DestinationUserDefined](#page-179-0) *Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticMemoryDestinationPrimary**

179 of 223

*Referrable*, *PackageableElement*, *Referrable*

0..1 attr Defines the type of the indicator.

*Class* **DiagnosticIndicator** type DiagnosticIndicatorType Enum

*Class DiagnosticMapping* (abstract)

*Class* **DiagnosticMemoryDestinationUserDefined**

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticOperationCycle**

type DiagnosticOperation

*Class* **DiagnosticParameter**

supportInfo DiagnosticParameter

SupportInfo

*Base ARObject*

180 of 223

CycleTypeEnum

<span id="page-179-5"></span>cycleStatus Storage

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticOperationCycle

<span id="page-179-4"></span>*Referrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

<span id="page-179-2"></span>**Tags:** atp.recommendedPackage=DiagnosticOperationCycles

*Note* Definition of an operation cycle that is the base of the event qualifying and for Dem scheduling.

cycleAutostart Boolean 1 attr This attribute defines if the operation cycles is

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

automaticEnd Boolean 1 attr If set to true the driving cycle shall automatically end at

<span id="page-179-6"></span>**Table A.42: DiagnosticOperationCycle**

*Note* This meta-class represents the ability to describe information relevant for the execution of a specific

bitOffset PositiveInteger 1 attr This represents the bitOffset of the DiagnosticParameter dataElement [DiagnosticDataElement](#page-170-0) 1 aggr This represents the related dataElement of the Diagnostic

**Table A.43: DiagnosticParameter**

— AUTOSAR CONFIDENTIAL —

Parameter

diagnostic service, i.e. it can be taken to parameterize the service.

<span id="page-179-3"></span>Boolean 1 attr Defines if the operation cycle state is available over the

either Dem\_Shutdown() or Dem\_Init().

power cycle (stored non-volatile) or not.

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr This attribute represents the ability to define which bit of

vh.latestBindingTime=postBuild

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the support info byte is representing this part of the PID.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

non-volatile

volatile

1 attr Operation cycles types for the Dem.

automatically re-started during Dem\_PreInit.

• true: the operation cycle state is stored

• false: the operation cycle state is only stored

**Tags:** atp.recommendedPackage=DiagnosticMemoryDestinations *Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMemory](#page-178-1)*

<span id="page-179-0"></span>*[Destination](#page-178-1)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-179-1"></span>memoryId PositiveInteger 1 attr This represents the identifier of the user-defined memory. **Table A.41: DiagnosticMemoryDestinationUserDefined**

*Note* This represents a user-defined memory for a diagnostic event.

<span id="page-180-0"></span>1 ref This reference substantiates that abstract reference in the role serviceClass for this specific concrete class. Thereby, the reference represents the ability to access

> <span id="page-180-2"></span>shared attributes among all DiagnosticRead DTCInformation in the given context.

1 ref This reference substantiates that abstract reference in the role serviceClass for this specific concrete class. Thereby, the reference represents the ability to access shared attributes among all DiagnosticReadDataBy

DIDs in a single instance of DiagnosticReadDataBy

Document ID 723: AUTOSAR\_SWS\_Diagnostics

<span id="page-180-3"></span>Identifier in the given context.

*Class* **DiagnosticReadDTCInformation**

read

Class

DTCInformation

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

DiagnosticReadDTC InformationClass

*Class* **DiagnosticReadDataByIdentifier**

[IdentifierClass](#page-180-3)

*Class* **DiagnosticReadDataByIdentifierClass**

*Attribute Type Mul. Kind Note*

service.

181 of 223

readClass [DiagnosticReadDataBy](#page-180-3)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::ReadDTCInformation

*[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceInstance](#page-184-0)*,

**Table A.44: DiagnosticReadDTCInformation**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticDataByIdentifier](#page-169-2)*,

**Table A.45: DiagnosticReadDataByIdentifier**

*Note* This meta-class contains attributes shared by all instances of the "Read Data by Identifier" diagnostic

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceClass](#page-183-0)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

maxDidToRead PositiveInteger 1 attr This attribute represents the maximum number of allowed

**Table A.46: DiagnosticReadDataByIdentifierClass**

— AUTOSAR CONFIDENTIAL —

Identifier.

*[DiagnosticServiceInstance](#page-184-0)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

**Tags:** atp.recommendedPackage=DiagnosticReadDtcInformations

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataByIdentifier

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataByIdentifier

<span id="page-180-1"></span>**Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Note* This represents an instance of the "Read Data by Identifier" diagnostic service. **Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Note* This represents an instance of the "Read DTC Information" diagnostic service.

DiagnosticRoutine in the scope of diagnostic workflow

**Tags:** vh.latestBindingTime=preCompileTime

contains a manufacturer-specific value (for the identification of record identifiers) that is reported to the

Other use cases for this attribute are mentioned in ISO

**Stereotypes:** atpVariation

running routine.

27145 and ISO 26021.

tester.

0..1 aggr This represents the ability to request the result of a

0..1 ref This reference represents the access permission of the owning routine subfunction.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Enumeration* **DiagnosticResponseToEcuResetEnum**

respondAfterReset Answer to EcuReset service should come after the reset. **Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics *Note* This meta-class represents the ability to define a diagnostic routine. **Tags:** atp.recommendedPackage=DiagnosticRoutines

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

*Note*

<span id="page-181-1"></span>respondBefore Reset

access Permission

182 of 223

*Literal Description*

*Class* **DiagnosticRoutine**

requestResult DiagnosticRequest

<span id="page-181-7"></span>RoutineResults

*Class DiagnosticRoutineSubfunction* (abstract)

[DiagnosticAccess](#page-165-0) [Permission](#page-165-0)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics *Note* This meta-class acts as an abstract base class to routine subfunctions.

*Base ARObject*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::EcuReset

<span id="page-181-2"></span><span id="page-181-0"></span>Answer to EcuReset service should come before the reset.

<span id="page-181-3"></span>**Table A.47: DiagnosticResponseToEcuResetEnum**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

<span id="page-181-4"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

routineInfo PositiveInteger 0..1 attr This represents the routine info byte. The info byte

<span id="page-181-6"></span>stop DiagnosticStopRoutine 0..1 aggr This represents the ability to stop a running routine.

<span id="page-181-8"></span>**Table A.48: DiagnosticRoutine**

**Table A.49: DiagnosticRoutineSubfunction**

— AUTOSAR CONFIDENTIAL —

<span id="page-181-5"></span>start DiagnosticStartRoutine 0..1 aggr This represents the ability to start a routine

*Subclasses* DiagnosticRequestRoutineResults, DiagnosticStartRoutine, DiagnosticStopRoutine

The sendKey id can be computed by adding 1 to the

\* True: use shared timer instance and timer value for all

\* False: use separate timer instance and timer values for

Document ID 723: AUTOSAR\_SWS\_Diagnostics

1 ref This reference substantiates that abstract reference in the role serviceClass for this specific concrete class. Thereby, the reference represents the ability to access shared attributes among all DiagnosticSecurityAccess in

*Class* **DiagnosticSecurityAccess**

securityAccess Class

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::SecurityAccess

<span id="page-182-1"></span>*[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceInstance](#page-184-0)*,

<span id="page-182-4"></span>securityLevel [DiagnosticSecurityLevel](#page-182-3) 1 ref This reference identifies the applicable security level for

<span id="page-182-5"></span>**Table A.50: DiagnosticSecurityAccess**

*Note* This meta-class contains attributes shared by all instances of the "Security Access" diagnostic service.

<span id="page-182-6"></span>sharedTimer Boolean 0..1 attr Switch between separate or single shared timer instance

<span id="page-182-3"></span>**Table A.51: DiagnosticSecurityAccessClass**

*Note* This meta-class represents the ability to define a security level considered for diagnostic purposes.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

<span id="page-182-2"></span>PositiveInteger 0..1 attr This represents the size of the AccessDataRecord used

in GetSeed. Unit:byte.

**Tags:** atp.recommendedPackage=DiagnosticSecurityLevels

*Referrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticServiceClass](#page-183-0)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::SecurityAccess

**Tags:** atp.recommendedPackage=DiagnosticSecurityAccesss

requestSeedId

the given context.

the security access. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=securityLevel

and timer value.

each security level. **Tags:** atp.Status=draft

security access levels combined.

<span id="page-182-0"></span>**Tags:** atp.recommendedPackage=DiagnosticSecurityAccesss

requestSeedId PositiveInteger 1 attr This would be 0x01, 0x03, 0x05, ...

*Note* This represents an instance of the "Security Access" diagnostic service.

*Attribute Type Mul. Kind Note*

[DiagnosticSecurity](#page-182-5) [AccessClass](#page-182-5)

*Class* **DiagnosticSecurityAccessClass**

*Class* **DiagnosticSecurityLevel**

accessData RecordSize

183 of 223

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Attribute Type Mul. Kind Note*

4

<span id="page-183-1"></span>PositiveInteger 0..1 attr This represents the number of failed security accesses

<span id="page-183-0"></span>access. Unit: second.

TimeValue 1 attr This represents the delay time after a failed security

after which the delay time is activated.

keySize PositiveInteger 1 attr This represents the size of the security key. Unit: byte.

seedSize PositiveInteger 1 attr This represents the size of the security seed. Unit: byte. **Table A.52: DiagnosticSecurityLevel**

*Note* This meta-class provides the ability to define common properties that are shared among all instances of

*Subclasses* DiagnosticClearDiagnosticInformationClass, DiagnosticClearResetEmissionRelatedInfoClass, Diagnostic

**Table A.53: DiagnosticServiceClass**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DiagnosticDesign::DiagnosticMapping *Note* This meta-class provides the ability to define a diagnostic access to an entire DID.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*,

*DiagnosticSwMapping*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

[DiagnosticDataIdentifier](#page-170-1) 0..1 ref This reference represents the applicable DiagnosticData Identfiier.

0..1 iref **Tags:** atp.Status=draft

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

atp.recommendedPackage=DiagnosticServiceMappings

ComControlClass, DiagnosticControlDTCSettingClass, DiagnosticCustomServiceClass, DiagnosticData TransferClass, DiagnosticDynamicallyDefineDataIdentifierClass, [DiagnosticEcuResetClass,](#page-172-1) DiagnosticIo ControlClass, DiagnosticReadDTCInformationClass, [DiagnosticReadDataByIdentifierClass,](#page-180-3) Diagnostic ReadDataByPeriodicIDClass, DiagnosticReadMemoryByAddressClass, DiagnosticReadScalingDataBy IdentifierClass, DiagnosticRequestControlOfOnBoardDeviceClass, DiagnosticRequestCurrentPowertrain DataClass, DiagnosticRequestDownloadClass, DiagnosticRequestEmissionRelatedDTCClass, DiagnosticRequestEmissionRelatedDTCPermanentStatusClass, DiagnosticRequestFileTransferClass, DiagnosticRequestOnBoardMonitoringTestResultsClass, DiagnosticRequestPowertrainFreezeFrame DataClass, DiagnosticRequestUploadClass, DiagnosticRequestVehicleInfoClass, DiagnosticResponse OnEventClass, DiagnosticRoutineControlClass, [DiagnosticSecurityAccessClass,](#page-182-5) DiagnosticSession ControlClass, DiagnosticTransferExitClass, DiagnosticWriteDataByIdentifierClass, DiagnosticWrite

0..1 ref This represents the collection of DiagnosticAccess

1 attr This attribute is responsible for clarifying the validity of the

DiagnosticServiceClass.

<span id="page-183-3"></span>accessPermission reference.

Permissions that allow for the execution of the referencing

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::CommonService

sub-classes of DiagnosticServiceInstance.

*Referrable*, *PackageableElement*, *Referrable*

*Class* **DiagnosticSecurityLevel**

*Class DiagnosticServiceClass* (abstract)

MemoryByAddressClass *Attribute Type Mul. Kind Note*

> [DiagnosticAccess](#page-165-0) [Permission](#page-165-0)

DiagnosticAccess PermissionValidityEnum

*Class* **DiagnosticServiceDataIdentifierMapping**

**Tags:** atp.Status=draft

<span id="page-183-5"></span>[SwcService](#page-197-0) [Dependency](#page-197-0)

*Attribute Type Mul. Kind Note*

numFailed SecurityAccess

access Permission

access Permission Validity

<span id="page-183-4"></span>diagnosticData Identifier

mappedSwc Service Dependency

184 of 223

<span id="page-183-2"></span>securityDelay Time

required because the mapping could be different for different Processes referring to a specific Executable.

to the referenced DataPrototype in the role mappedData Element or (in case of a usage on the adaptive platform)

software of an adaptive AUTOSAR application that is

software that is accessed for diagnostic purpose. This

required because the mapping could be different for different Processes referring to a specific Executable.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=process

<span id="page-184-1"></span>atp.Status=draft

This kind of service mapping is applicable for the usage of SenderReceiverInterfaces or event/notifier

[DiagnosticDataElement](#page-170-0) 1 ref This represents the applicable payload that corresponds

[DataPrototype](#page-163-3) 0..1 iref This represents the dataElement in the application

[DataPrototype](#page-163-3) 0..1 iref This represents the dataElement in the application

process ProcessDesign 0..1 ref Reference to the representation of a Process that is

<span id="page-184-0"></span>**Table A.55: DiagnosticServiceDataMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::CommonService

mappedApDataElement.

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=process

atp.Status=draft

accessed for diagnostic purpose.

role is applicable on the classic platform.

4

**Table A.54: DiagnosticServiceDataIdentifierMapping**

*Note* This represents the ability to define a mapping of a diagnostic service to a software-component.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

process ProcessDesign 1 ref Reference to the representation of a Process that is

*Class* **DiagnosticServiceDataIdentifierMapping**

*Class* **DiagnosticServiceDataMapping**

diagnosticData Element

mappedApData Element

mappedData Element

185 of 223

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Attribute Type Mul. Kind Note*

*Class DiagnosticServiceInstance* (abstract)

*Note* This represents a concrete instance of a diagnostic service.

*Referrable*, *PackageableElement*, *Referrable*

semantics in ServiceInterfaces on the adaptive platform. **Tags:** atp.recommendedPackage=DiagnosticServiceMappings

4

[Control,](#page-166-3) [DiagnosticControlDTCSetting,](#page-169-0) DiagnosticCustomServiceInstance, *[DiagnosticDataByIdentifier](#page-169-2)*, DiagnosticDynamicallyDefineDataIdentifier, [DiagnosticEcuReset,](#page-172-0) DiagnosticIOControl, *Diagnostic MemoryByAddress*, [DiagnosticReadDTCInformation,](#page-180-0) DiagnosticReadDataByPeriodicID, Diagnostic RequestControlOfOnBoardDevice, DiagnosticRequestCurrentPowertrainData, DiagnosticRequest EmissionRelatedDTC, DiagnosticRequestEmissionRelatedDTCPermanentStatus, DiagnosticRequestFile Transfer, DiagnosticRequestOnBoardMonitoringTestResults, DiagnosticRequestPowertrainFreezeFrame Data, DiagnosticRequestVehicleInfo, DiagnosticResponseOnEvent, DiagnosticRoutineControl,

Instance.

basic-software module. If the former is used then this kind of service mapping is applicable for the usage

*DiagnosticSwMapping*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

[DiagnosticDataElement](#page-170-0) 0..1 ref This represents a DiagnosticDataElement required to

0..1 ref This represents the collection of DiagnosticAccess

DiagnosticServiceInstance..

this abstract reference. **Stereotypes:** atpAbstract

Permissions that allow for the execution of the referencing

meta-class provides properties that are shared among all instances of applicable sub-classes of DiagnosticService

The subclasses that affected by this pattern implement references to the applicable "class"-role that substantiate

execute the respective diagnostic service in the context of

ComponentType that is available without the definition of how it will be embedded into the component hierarchy.

hiearchy of an adaptive AUTOSAR model (under possible

Document ID 723: AUTOSAR\_SWS\_Diagnostics

consideration of the rootSoftwareComposition)

hiearchy (under possible consideration of the root

ServiceDependency. the latter is not derived from Referrable and therefore this detour needs to be implemented to still let BswServiceDependency become

the diagnostic service mapping,

0..1 ref This is supposed to represent a reference to a Bsw

0..1 ref This represents the ability to refer to an AtomicSw

0..1 iref This represents the ability to point into the component

0..1 iref This represents the ability to point into the component

the target of a reference.

**Tags:** atp.Status=draft

SoftwareComposition)

5

— AUTOSAR CONFIDENTIAL —

*Subclasses* DiagnosticClearDiagnosticInformation, DiagnosticClearResetEmissionRelatedInfo, [DiagnosticCom](#page-166-3)

serviceClass [DiagnosticServiceClass](#page-183-0) 0..1 ref This represents the corresponding "class", i.e. this

<span id="page-185-0"></span>**Table A.56: DiagnosticServiceInstance**

*Note* This represents the ability to define a mapping of a diagnostic service to a software-component or a

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*,

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

[DiagnosticSecurityAccess,](#page-182-0) DiagnosticSessionControl

*Attribute Type Mul. Kind Note*

*Class DiagnosticServiceInstance* (abstract)

<span id="page-185-1"></span>[DiagnosticAccess](#page-165-0) [Permission](#page-165-0)

*Class* **DiagnosticServiceSwMapping**

BswService DependencyIdent

[SwcService](#page-197-0) [Dependency](#page-197-0)

[SwcService](#page-197-0) [Dependency](#page-197-0)

<span id="page-185-3"></span>[SwcService](#page-197-0) [Dependency](#page-197-0)

of ClientServerInterfaces.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

access Permission

<span id="page-185-2"></span>diagnosticData Element

mappedBsw Service Dependency

mappedFlatSwc Service Dependency

mappedSwc Service DependencyIn Executable

mappedSwc Service DependencyIn System

required because the mapping could be different for different Processes referring to a specific Executable.

considered in this diagnostics service mapping.

DiagnosticSession in the scope of diagnostic workflow

The AUTOSAR configuration standard is to use SI units, so this parameter is defined as a float value in seconds.

<span id="page-186-7"></span>The AUTOSAR configuration standard is to use SI units, so this parameter is defined as a float value in seconds.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=process

0..1 ref This represents the service instance that needs to be

atp.Status=draft

(per Session Control).

(per Session Control).

TimeValue 1 attr This is the session value for P2\*ServerMax in seconds

4

<span id="page-186-2"></span>**Table A.57: DiagnosticServiceSwMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

<span id="page-186-3"></span>id PositiveInteger 1 attr This is the numerical identifier used to identify the

<span id="page-186-0"></span>p2ServerMax TimeValue 1 attr This is the session value for P2ServerMax in seconds

**Table A.58: DiagnosticSession**

<span id="page-186-5"></span>**Table A.59: DiagnosticStatusBitHandlingTestFailedSinceLastClearEnum**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *DiagnosticCondition*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-186-4"></span>5

— AUTOSAR CONFIDENTIAL —

process ProcessDesign 0..1 ref Reference to the representation of a Process that is

*Class* **DiagnosticServiceSwMapping**

serviceInstance [DiagnosticService](#page-184-0)

*Class* **DiagnosticSession**

<span id="page-186-1"></span>p2StarServer Max

*Literal Description*

statusBitNormal **Tags:** atp.EnumerationValue=1

*Class* **DiagnosticStorageCondition**

*Note* Specification of a storage condition.

statusBitAgingAnd Displacement

187 of 223

<span id="page-186-6"></span>[Instance](#page-184-0)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to define a diagnostic session. **Tags:** atp.recommendedPackage=DiagnosticSessions

*Referrable*, *PackageableElement*, *Referrable*

*Enumeration* **DiagnosticStatusBitHandlingTestFailedSinceLastClearEnum** *Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticCommonProps

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

**Tags:** atp.recommendedPackage=DiagnosticConditions

**Tags:** atp.EnumerationValue=0

*Note* Aging and displacement has no impact on the "TestFailedSinceLastClear" status bits.

4

<span id="page-187-1"></span>**Table A.60: DiagnosticStorageCondition**

*Note* The diagnostic trouble code group defines the DTCs belonging together and thereby forming a group.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

dtc DiagnosticTroubleCode \* ref This represents the collection of DiagnosticTroubleCodes

<span id="page-187-2"></span>groupNumber PositiveInteger 1 attr This represents the base number of the DTC group.

**Table A.61: DiagnosticTroubleCodeGroup**

*Note* This element defines common Dtc properties that can be reused by different non OBD-relevant DTCs.

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-189-2)*, *Multilanguage*

agingAllowed Boolean 0..1 attr This represents the decision whether aging is allowed for

aging [DiagnosticAging](#page-165-5) 0..1 ref Reference to an aging algorithm in case that an

<span id="page-187-3"></span>freezeFrame [DiagnosticFreezeFrame](#page-177-2) \* ref Define the links to a freeze frame class sampler.

5

— AUTOSAR CONFIDENTIAL —

defined by this DiagnosticTroubleCodeGroup. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=dtc, variationPoint.shortLabel

<span id="page-187-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

aging/unlearning of the event is allowed.

0..1 attr This attribute determines the point in time, when the data

this DiagnosticTroubleCodeProps.

\* ref Defines the links to an extended data class sampler. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 ref This represents the freeze frame layout as a set of DIDs.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 723: AUTOSAR\_SWS\_Diagnostics

actually is captured.

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

*Class* **DiagnosticStorageCondition**

*Class* **DiagnosticTroubleCodeGroup**

*Class* **DiagnosticTroubleCodeProps**

environment CaptureTo Reporting

<span id="page-187-4"></span>extendedData Record

<span id="page-187-5"></span>freezeFrame Content

188 of 223

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

<span id="page-187-6"></span>EnvironmentCaptureTo ReportingEnum

[DiagnosticExtended](#page-176-5) [DataRecord](#page-176-5)

[DiagnosticDataIdentifier](#page-171-6)

[Set](#page-171-6)

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodePropss

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes

4

priority PositiveInteger 1 attr Priority of the event, in view of full event buffer. A lower

**Table A.62: DiagnosticTroubleCodeProps**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *DiagnosticTroubleCode*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

functionalUnit PositiveInteger 0..1 attr This attribute specifies a 1-byte value which identifies the

**Table A.63: DiagnosticTroubleCodeUds**

— AUTOSAR CONFIDENTIAL —

udsDtcValue PositiveInteger 0..1 attr Unique Diagnostic Trouble Code value for UDS.

Boolean 0..1 attr This attribute describes the affection of the event by the

NameToken 0..1 attr This attribute specifies the Event OBD Readiness group

Dem PTO handling.

0..1 ref Defined properties associated with the DemDTC.

reports the DTC. This parameter

0..1 attr This attribute is used to identify (if applicable) the

0..1 attr DTC severity according to ISO 14229-1.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticTroubleCode

**Tags:** atp.recommendedPackage=DiagnosticTroubleCodes

*Note* This element is used to describe non OBD-relevant DTCs.

*Attribute Type Mul. Kind Note*

0..1 ref This reefrence identifies the layout of the WWH-OBD

same freeze frame class.

value means higher priority.

<span id="page-188-0"></span>0..1 attr Significance of the event, which indicates additional

multiple origins.

\* ref The event destination assigns events to none, one or

according event memory entry persistently to NVRAM. true: immediate non-volatile storage triggering enabled false: immediate non-volatile storage triggering disabled

frame records, which can maximal be stored for this event. Therefore all these freeze frame records have the

information concerning fault classification and resolution.

True: the event is affected by the Dem PTO handling. False: the event is not affected by the Dem PTO handling.

for PID \$01 and PID \$41 computation. This attribute is

corresponding basic vehicle / system function which

corresponding severity class of an WWH-OBD DTC.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

is necessary for the report of severity information.

only applicable for emission-related ECUs.

freeze frame.

Boolean 0..1 attr Switch to enable immediate storage triggering of an

PositiveInteger 0..1 attr This attribute defines the number of according freeze

*Class* **DiagnosticTroubleCodeProps**

[Set](#page-171-6)

significance DiagnosticSignificance Enum

*Class* **DiagnosticTroubleCodeUds**

dtcProps [DiagnosticTroubleCode](#page-187-0) [Props](#page-187-0)

severity DiagnosticUdsSeverity Enum

<span id="page-188-1"></span>DiagnosticWwhObdDtc

ClassEnum

[DiagnosticDataIdentifier](#page-171-6)

<span id="page-188-2"></span>[DiagnosticMemory](#page-178-1) [Destination](#page-178-1)

freezeFrame ContentWwh Obd

immediateNv DataStorage

<span id="page-188-3"></span>maxNumber FreezeFrame Records

memory Destination

considerPto Status

eventObd Readiness Group

wwhObdDtc Class

*Class* **DiagnosticTroubleCodeUdsToClearConditionGroupMapping**

atp.recommendedPackage=DiagnosticMappings

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

TroubleCodeUds. **Tags:** atp.Status=draft

DiagnosticClear ConditionGroup

*Class* **DiagnosticWriteDataByIdentifier**

IdentifierClass

troubleCodeUds [DiagnosticTroubleCode](#page-188-0) [Uds](#page-188-0)

writeClass DiagnosticWriteDataBy

*Class Identifiable* (abstract)

190 of 223

clearCondition Group

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DiagnosticDesign::DiagnosticClearCondition

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticMapping](#page-178-2)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Note* This meta-class provides the ability to map a DiagnosticClearConditionGroup to a collection of Diagnostic

**Table A.64: DiagnosticTroubleCodeUdsToClearConditionGroupMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[DiagnosticDataByIdentifier](#page-169-2)*,

<span id="page-189-2"></span>**Table A.65: DiagnosticWriteDataByIdentifier**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

— AUTOSAR CONFIDENTIAL —

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTp Address, CanTpChannel, CanTpNode, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CryptoServiceMapping*, Data PrototypeGroup, DataTransformation, DdsRpcServiceDeployment, DependencyOnArtifact, Deterministic ClientResourceNeeds, *DiagEventDebounceAlgorithm*, [DiagnosticConnectedIndicator,](#page-168-4) [DiagnosticData](#page-170-0) [5](#page-170-0)

*[DiagnosticServiceInstance](#page-184-0)*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::DataByIdentifier

*Note* This represents an instance of the "Write Data by Identifier" diagnostic service. **Tags:** atp.recommendedPackage=DiagnosticDataByIdentifiers

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

0..1 ref Thi reference identifies the applicable DiagnosticClear

0..1 ref This reference identifies the DiagnosticTroubleCodeUds that are relevant for the mapping.

1 ref This reference substantiates that abstract reference in the role serviceClass for this specific concrete class. Thereby, the reference represents the ability to access shared attributes among all DiagnosticWriteDataBy

Document ID 723: AUTOSAR\_SWS\_Diagnostics

Identifier in the given context.

<span id="page-189-1"></span>ConditionGroup. **Tags:** atp.Status=draft

<span id="page-189-0"></span>**Tags:** atp.Status=draft

4

4 [Element,](#page-170-0) DiagnosticFunctionInhibitSource, DiagnosticMasterToSlaveEventMapping, *[DiagnosticRoutine](#page-181-8) [Subfunction](#page-181-8)*, DoIpLogicAddress, E2EProfileConfiguration, ECUMapping, *EOCExecutableEntityRef Abstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, Ecuc EnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEventProtectionProps, EndToEnd Protection, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeature MapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeature Restriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlatInstanceDescriptor, Flexray ArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, General Parameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, Hw AttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToI PduMapping, ISignalTriggering, *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, NvBlockDescriptor, *Packageable Element*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, PersistencyFile Proxy, PersistencyKeyValuePair, PhmAction, *PhmActionItem*, PhmActionList, PhmArbitration, Phm LogicalExpression, PhmRule, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlot Mapping, ResourceConsumption, ResourceGroup, *RestAbstractEndpoint*, RestElementDef, Rest ResourceDef, RootSwComponentPrototype, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCallPoint*, *ServiceEventDeployment*, *ServiceField Deployment*, ServiceInstanceToSignalMapping, *ServiceInterfaceElementMapping*, ServiceInterface ElementSecureComConfig, ServiceInterfaceMapping, *ServiceMethodDeployment*, *ServiceNeeds*, Signal BasedFieldToISignalTriggeringMapping, SocketAddress, SomeipEventGroup, SomeipProvidedEvent Group, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StartupConfig, StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, [SwcServiceDependency,](#page-197-0) SwcTo ApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilter List, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, TpAddress, Traceable Text, *TracedFailure*, *TransformationProps*, TransformationPropsToServiceInterfaceElementMapping, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig, Wait

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

are mere design notes.

<span id="page-190-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

5

— AUTOSAR CONFIDENTIAL —

object.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

Document ID 723: AUTOSAR\_SWS\_Diagnostics

*Class Identifiable* (abstract)

Point

desc MultiLanguageOverview Paragraph

191 of 223

*Attribute Type Mul. Kind Note*

question is built or is used. Therefore it is a

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

on another port providing the specified interface.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

DocumentationBlock.

models.

An example is

<span id="page-191-1"></span>**Table A.66: Identifiable**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-189-2)*,

PortInterface 1 tref The interface that this port provides.

<span id="page-191-0"></span>**Table A.67: PPortPrototype**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-189-2)*,

**Table A.68: RPortPrototype**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *PortPrototype*, *Referrable*

*MultilanguageReferrable*, *PortPrototype*, *Referrable*

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

**Tags:** xml.attribute=true

**Stereotypes:** isOfType

PortInterface 1 tref The interface that this port requires, i.e. the port depends

**Stereotypes:** isOfType

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **PPortPrototype**

*Class* **RPortPrototype**

provided Interface

required Interface

*Class* **ServiceInterface**

*Class* **SoftwareCluster**

contained ARElement

containedFibex Element

contained Package Element

contained Process

193 of 223

**Tags:** atp.Status=draft

*Element*, *Referrable*

UploadablePackage

Element

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

<span id="page-192-0"></span>methods, events and fields. **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

<span id="page-192-1"></span>**Table A.69: ServiceInterface**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

ARElement \* ref This reference represents the collection of model

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

context of a ServiceInterface. **Stereotypes:** atpVariation **Tags:** atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation **Tags:** atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation **Tags:** atp.Status=draft

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

Document ID 723: AUTOSAR\_SWS\_Diagnostics

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

definition of the SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

atp.Status=draft

atp.Status=draft

Process \* ref This reference represent the processes contained in the

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

enclosing SoftwareCluster. **Tags:** atp.Status=draft

FibexElement \* ref This allows for referencing FibexElements that need to be

\* aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=dependsOn

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

**Tags:** atp.Splitkey=diagnosticAddress

0..1 ref This reference represents the definition of the diagnostic

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

Clusters of an "umbrella" SoftwareCluster.

**Tags:** atp.Splitkey=subSoftwareCluster

1 attr This attribute clarifies whether the address value shall be interpreted as a physical or a functional address.

Document ID 723: AUTOSAR\_SWS\_Diagnostics

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

information for the enclosing SoftwareCluster. The format of the version as well as how to tell a lower from a higher version is not prescribed by the AUTOSAR standard.

atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Status=draft

atp.Status=draft

[SoftwareCluster](#page-192-1) \* ref This reference is used to identify the sub-Software

version String 1 attr This attribute can be used to describe a version

<span id="page-193-3"></span>**Table A.70: SoftwareCluster**

*Note* This meta-class represents the ability to define a diagnostic address in an abstract form. Sub-classes are

**Table A.71: SoftwareClusterDiagnosticAddress**

— AUTOSAR CONFIDENTIAL —

supposed to clarify how the diagnostic address shall be defined according to the applicable addressing

atp.Status=draft

Cluster.

4

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

*Class* **SoftwareCluster** dependsOn SoftwareCluster

<span id="page-193-0"></span>diagnostic Address

<span id="page-193-2"></span>diagnostic Extract

module Instantiation

subSoftware Cluster

Dependency

[SoftwareCluster](#page-193-3) [DiagnosticAddress](#page-193-3)

AdaptiveModule Instantiation

[Set](#page-168-0)

[DiagnosticContribution](#page-168-0)

*Class SoftwareClusterDiagnosticAddress* (abstract)

**Tags:** atp.Status=draft

*Subclasses* SoftwareClusterDoipDiagnosticAddress

<span id="page-193-1"></span>[SoftwareCluster](#page-194-3) [DiagnosticAddress](#page-194-3) [SemanticsEnum](#page-194-3)

*Base ARObject*

address Semantics

194 of 223

scheme (DoIP vs. CAN TP vs. ...).

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

*Enumeration* **SoftwareClusterDiagnosticAddressSemanticsEnum**

<span id="page-194-3"></span>context of a SoftwareCluster. **Tags:** atp.Status=draft

<span id="page-194-1"></span><span id="page-194-0"></span>**Tags:** atp.EnumerationValue=1

<span id="page-194-2"></span>**Tags:** atp.EnumerationValue=0

functionalAddress This address represents a functional address.

physicalAddress This address represents a physical address.

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mul. Kind Note*

*Base ARObject*

additionalNative TypeQualifier

195 of 223

SwDataDefProps covers various aspects:

*Class* «atpVariation» **SwDataDefProps**

*Literal Description*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

*Note* This meta-class defines a list of semantics for the interpretation of diagnostic addresses in the

**Table A.72: SoftwareClusterDiagnosticAddressSemanticsEnum**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

5

— AUTOSAR CONFIDENTIAL —

be put into one string.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

...) related to the current data object.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

Document ID 723: AUTOSAR\_SWS\_Diagnostics

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:** vh.latestBindingTime=codeGenerationTime

4

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

0..1 attr Specifies the read or write access by MCD tools for this

refer to a base type directly

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memory AllocationKeywordPolicy of the referenced SwAddr

Document ID 723: AUTOSAR\_SWS\_Diagnostics

this data object.

system.

<span id="page-195-0"></span>baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended alignment of the

5

— AUTOSAR CONFIDENTIAL —

element.

section itself.

Method.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

dataConstr DataConstr 0..1 ref Data constraint for this data object.

*Class* «atpVariation» **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

display Presentation

swBit

Representation

swCalibration Access

196 of 223

SwCalibrationAccess

Enum

implementation DataType

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

Document ID 723: AUTOSAR\_SWS\_Diagnostics

4

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process.

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects.

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

5

— AUTOSAR CONFIDENTIAL —

MCD system).

parameters.

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=170 xml.typeElement=false

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

another data object.

swIntendedResolution.

*Class* «atpVariation» **SwDataDefProps**

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

197 of 223

Set

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

**Tags:** vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

\* aggr Defines the role of an associated data object of the same

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-197-0"></span>**Table A.73: SwDataDefProps**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServiceMapping

*Note* Specialization of ServiceDependency in the context of an SwcInternalBehavior. It allows to associate

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-189-2)*, *MultilanguageReferrable*,

5

— AUTOSAR CONFIDENTIAL —

ports, port groups and (in special cases) data defined for an atomic software component to a given

component.

**Stereotypes:** atpVariation

*Class* «atpVariation» **SwDataDefProps**

swRefresh Timing

swValueBlock Size

swValueBlock Size Mult (ordered)

valueAxisData Type

ApplicationPrimitive

ServiceNeeds element.

*Referrable*, *ServiceDependency Attribute Type Mul. Kind Note*

DataType

*Class* **SwcServiceDependency**

assignedData RoleBasedData

198 of 223

Assignment

4

**Table A.74: SwcServiceDependency**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-198-1"></span>**B.1 Constraint and Specification Item History of this document**

[\[SWS\\_DM\\_00277\]](#page-63-1) Cancellation of Active Protocol in case of External Service Processing

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_DM\\_00278\]](#page-63-2) Cancellation of Active Protocol in case of Internal Processing [\[SWS\\_DM\\_00279\]](#page-63-3) Cancellation of Active Protocol before Response Transmission [\[SWS\\_DM\\_00280\]](#page-63-4) Cancellation of Active Protocol during Response Transmission

[SWS\_DM\_00281] Cancellation of Active Protocol in Non-Default Session

[\[SWS\\_DM\\_00286\]](#page-40-8) Configurable environmental condition check execution [\[SWS\\_DM\\_00287\]](#page-41-7) Configurable environmental condition check criteria

[SWS\_DM\_00282] Handling of CurrentActiveProtocols

[SWS\_DM\_00284] SecurityAccess Service Interface

<span id="page-198-0"></span>**B History of Constraints and Specification Items**

serviceNeeds ServiceNeeds 1 aggr The associated ServiceNeeds.

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 17-10**

<span id="page-198-2"></span>**B.1.1 Added Traceables in 17-10**

**Number Heading**

199 of 223

\* aggr Defines the role of an associated port of the same

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=assignedPort, variationPoint.short

ServiceNeeeds and a PortGroup, for example to request a communication mode which applies for communication via these ports. The referred PortGroup shall be local to this atomic SWC, but via the links between the Port Groups, a tool can evaluate this information such that all the ports linked via this port group on the same ECU can

Document ID 723: AUTOSAR\_SWS\_Diagnostics

component.

Label

PortGroup 0..1 ref This reference specifies an association between the

be found.

*Class* **SwcServiceDependency**

Assignment

assignedPort RoleBasedPort

representedPort Group

4

Refusal of second diagnostic request from different diagnostic client without

[\[SWS\\_DM\\_00288\]](#page-41-8) Configurable environmental condition check evaluates to TRUE [\[SWS\\_DM\\_00289\]](#page-41-9) Configurable environmental condition check evaluates to FALSE

**Number Heading**

[\[SWS\\_DM\\_00291\]](#page-94-5) UdsMessage class

[\[SWS\\_DM\\_00294\]](#page-95-7) meta info map type

[\[SWS\\_DM\\_00301\]](#page-98-4) GetPayload method [\[SWS\\_DM\\_00302\]](#page-97-6) AddMetaInfo method [\[SWS\\_DM\\_00303\]](#page-94-6) UdsMessage Pointer

[\[SWS\\_DM\\_00297\]](#page-98-3) GetSa method [\[SWS\\_DM\\_00298\]](#page-99-5) GetTa method [\[SWS\\_DM\\_00299\]](#page-99-6) GetTaType method

[\[SWS\\_DM\\_00293\]](#page-95-6) UdsMessage Address type

[SWS\_DM\_00295] meta info map vendor type

[\[SWS\\_DM\\_00300\]](#page-97-5) GetPayload method readonly

[\[SWS\\_DM\\_00304\]](#page-93-5) Const UdsMessage Pointer

[\[SWS\\_DM\\_00307\]](#page-106-7) TransmissionResult type [SWS\_DM\_00308] Global Channel Identifier type [\[SWS\\_DM\\_00309\]](#page-108-1) IndicateMessage method [\[SWS\\_DM\\_00310\]](#page-109-2) NotifyMessageFailure method [\[SWS\\_DM\\_00311\]](#page-107-3) HandleMessage method [\[SWS\\_DM\\_00312\]](#page-109-3) TransmitConfirmation method [\[SWS\\_DM\\_00313\]](#page-106-8) ChannelReestablished method

[\[SWS\\_DM\\_00314\]](#page-107-2) HandlerStopped method

[SWS\_DM\_00316] Header file

[\[SWS\\_DM\\_00319\]](#page-102-2) Initialize method

[\[SWS\\_DM\\_00322\]](#page-103-1) Start method [\[SWS\\_DM\\_00323\]](#page-104-2) Stop method

200 of 223

[\[SWS\\_DM\\_00315\]](#page-100-3) UdsTransportProtocolHandler class

[SWS\_DM\_00321] constructor member initialization

[SWS\_DM\_00317] UdsTransportProtocolHandler constructor [SWS\_DM\_00318] UdsTransportProtocolHandler destructor

[SWS\_DM\_00320] UdsTransportProtocolHandler UdsTransportProtocolMgr member

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00306\]](#page-105-3) UdsTransportProtocolMgr class

[SWS\_DM\_00305] Const UdsMessage Pointer vendor type

[\[SWS\\_DM\\_00296\]](#page-96-7) TargetAddressType Address type

response

[SWS\_DM\_00292] UdsMessage non public constructors

[\[SWS\\_DM\\_00290\]](#page-37-5)

4

[SWS\_DM\_00324] UdsTransportProtocolHandler UdsTransportProtocolHandlerID member

[\[SWS\\_DM\\_00329\]](#page-24-1) Lifecycle management of an Uds Transport Protocol implementation

[\[SWS\\_DM\\_00330\]](#page-24-2) Construction of an Uds Transport Protocol implementation [\[SWS\\_DM\\_00331\]](#page-24-3) Initialization of an Uds Transport Protocol implementation [\[SWS\\_DM\\_00332\]](#page-24-4) Starting of an Uds Transport Protocol implementation [\[SWS\\_DM\\_00333\]](#page-24-5) Stopping of an Uds Transport Protocol implementation

[SWS\_DM\_00334] UdsTransportProtocolMgr may be an abstract class

**Number Heading**

[\[SWS\\_DM\\_00325\]](#page-101-7) GetHandlerID method

[\[SWS\\_DM\\_00327\]](#page-104-3) Transmit method

[SWS\_DM\_00335] Header file

[\[SWS\\_DM\\_00337\]](#page-92-8) ChannelID [\[SWS\\_DM\\_00338\]](#page-92-9) ByteVector

[\[SWS\\_DM\\_00326\]](#page-102-3) NotifyReestablishment method

[SWS\_DM\_00328] UdsMessage Pointer vendor type

[\[SWS\\_DM\\_00336\]](#page-94-7) UdsTransportProtocolHandlerID

[SWS\_DM\_00339] ByteVector vendor type

[\[SWS\\_DM\\_00340\]](#page-24-6) Waiting for Stop confirmation

[\[SWS\\_DM\\_00345\]](#page-26-0) Forwarding of UDS message [\[SWS\\_DM\\_00346\]](#page-27-2) Aborting of UDS message

[\[SWS\\_DM\\_00351\]](#page-27-6) Confirmation Result

[\[SWS\\_DM\\_00347\]](#page-25-2) Channel identification in Indication

[\[SWS\\_DM\\_00348\]](#page-27-3) Transmission of UDS response message [\[SWS\\_DM\\_00349\]](#page-27-4) Reuse channel identifier of Indication

[\[SWS\\_DM\\_00357\]](#page-28-2) Validity/lifetime of a Notification Request [\[SWS\\_DM\\_00358\]](#page-28-3) Notification of a channel reestablishment [\[SWS\\_DM\\_00359\]](#page-28-4) Persistent Storage of Notification Request

[\[SWS\\_DM\\_00361\]](#page-45-5) EcuReset application error processing

[\[SWS\\_DM\\_00363\]](#page-53-2) Positive response processing

201 of 223

[\[SWS\\_DM\\_00350\]](#page-27-5) Confirmation of UDS message transmission

[\[SWS\\_DM\\_00356\]](#page-28-1) Requesting Notification of a channel reestablishment

[\[SWS\\_DM\\_00360\]](#page-45-4) EcuReset positive response processing after reset

[\[SWS\\_DM\\_00362\]](#page-53-4) Checking Supported Subfunction for CompareKey

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00341\]](#page-40-2) Confirmation of service processing [\[SWS\\_DM\\_00342\]](#page-25-1) Indication of UDS message reception [SWS\_DM\_00343] Acceptance of UDS message reception [SWS\_DM\_00344] Refusal of UDS message reception

4

**Table B.1: Added Traceables in 17-10**

**Number Heading**

[\[SWS\\_DM\\_00364\]](#page-41-5) Negative response processing [\[SWS\\_DM\\_00365\]](#page-41-3) Suppression of response

[\[SWS\\_DM\\_00369\]](#page-42-6) Max. number of busy responses

[\[SWS\\_DM\\_00002\]](#page-76-2) Automatic starting of operation cycles [\[SWS\\_DM\\_00003\]](#page-76-3) Automatic ending of operation cycles

[\[SWS\\_DM\\_00019\]](#page-67-6) Internal debounce counter incrementation [\[SWS\\_DM\\_00020\]](#page-68-0) Internal debounce counter decrementation [\[SWS\\_DM\\_00023\]](#page-68-3) Debounce counter jump down behavior

[\[SWS\\_DM\\_00042\]](#page-63-0) Canceling external service processors [SWS\_DM\_00043] Request refusal in case of no resources

[SWS\_DM\_00045] Ignore ISO same resource access check

[SWS\_DM\_00048] Request refusal in case of no resources

[SWS\_DM\_00066] Monitor initialization

BusyRepeatRequest

[SWS\_DM\_00072] Availability of enable condition service interfaces

[SWS\_DM\_00051] Cancellation of Active Protocol with lower priority [SWS\_DM\_00052] Selection between multiple cancellation candidates

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_DM\\_00030\]](#page-70-0) Calculation of the FDC based on the internal debounce timer

[\[SWS\\_DM\\_00046\]](#page-31-3) Each Diagnostic Protocol has own session resources [\[SWS\\_DM\\_00047\]](#page-31-1) Each Diagnostic Protocol has own security-level resources

Refusal of second diagnostic request from different diagnostic client with

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[SWS\_DM\_00044] Request refusal in case of non-default session active

[\[SWS\\_DM\\_00004\]](#page-76-4) Operation cycle persistency

[\[SWS\\_DM\\_00367\]](#page-40-3) No service processing [\[SWS\\_DM\\_00368\]](#page-42-5) Sending busy responses

<span id="page-201-0"></span>**B.1.2 Changed Traceables in 17-10**

**Number Heading**

[\[SWS\\_DM\\_00049\]](#page-37-4)

202 of 223

[\[SWS\\_DM\\_00366\]](#page-41-4) Suppression of response for functional requests

[\[SWS\\_DM\\_00370\]](#page-50-5) Support of UDS service ReadDTCInformation, Subfunction 0x06 [\[SWS\\_DM\\_00371\]](#page-51-4) Support of UDS service ReadDTCInformation, Subfunction 0x14 [\[SWS\\_DM\\_00372\]](#page-51-5) Support of UDS service ReadDTCInformation, Subfunction 0x17 [\[SWS\\_DM\\_00373\]](#page-51-6) Support of UDS service ReadDTCInformation, Subfunction 0x18 [\[SWS\\_DM\\_00374\]](#page-51-7) Support of UDS service ReadDTCInformation, Subfunction 0x19

4

Reporting PREPASSED or PREFAILED for events without assigned debounc-

**Number Heading**

[\[SWS\\_DM\\_00089\]](#page-67-3)

[\[SWS\\_DM\\_00074\]](#page-79-3) Unsatisfied enable conditions [\[SWS\\_DM\\_00088\]](#page-73-6) ControlDTCSetting influence

[\[SWS\\_DM\\_00096\]](#page-38-3) Validation Steps and Order [\[SWS\\_DM\\_00098\]](#page-38-5) UDS message checks

ing algorithm

[\[SWS\\_DM\\_00099\]](#page-38-6) Supported Service SID level checks

[\[SWS\\_DM\\_00101\]](#page-39-2) Session Access SID level Permission

[\[SWS\\_DM\\_00103\]](#page-39-1) Security Access level Permission

[\[SWS\\_DM\\_00112\]](#page-40-7) Condition check definition

[\[SWS\\_DM\\_00136\]](#page-58-2) Request upload service processing

[SWS\_DM\_00166] Trigger to process event status

[\[SWS\\_DM\\_00177\]](#page-52-3) Negative Response processing [SWS\_DM\_00179] Positive Response processing

[\[SWS\\_DM\\_00169\]](#page-76-5) Restart of operation cycles

[SWS\_DM\_00184] Protocol Match Search

203 of 223

[\[SWS\\_DM\\_00148\]](#page-79-5) Persistent storage of event memory entries [\[SWS\\_DM\\_00153\]](#page-80-2) Triggering for snapshot record storage

[SWS\_DM\_00172] Reaction on Unsupported DataIdentifier [SWS\_DM\_00176] External ReadDataByIdentifier processing

[SWS\_DM\_00180] Provide Protocol Priority Configurability

[SWS\_DM\_00188] Reaction on Unsupported DataIdentifier

[SWS\_DM\_00189] WriteDataByIdentifier processing [\[SWS\\_DM\\_00192\]](#page-76-6) Operation cycles are only ended once

[SWS\_DM\_00182] Identification of a protocol for Priority Assignment

[\[SWS\\_DM\\_00202\]](#page-56-6) Check for Supported RoutineIdentifier and Reaction [\[SWS\\_DM\\_00203\]](#page-57-5) Check for Supported Subfunction and Reaction [\[SWS\\_DM\\_00205\]](#page-29-3) Providing the [VIN](#page-12-8) in DoIP protocol messages

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00100\]](#page-38-7) Supported Service subfunction level checks

[\[SWS\\_DM\\_00102\]](#page-39-3) Session Access subfunction level Permission

[SWS\_DM\_00105] Configurable Manufacturer Permission Check Services [\[SWS\\_DM\\_00106\]](#page-40-4) Signature of Manufacturer Permission Check Method [SWS\_DM\_00107] Configurable Supplier Permission Check Services [\[SWS\\_DM\\_00108\]](#page-40-5) Signature of Supplier Permission Check Method [\[SWS\\_DM\\_00111\]](#page-40-6) Configurable environment condition checks

[\[SWS\\_DM\\_00156\]](#page-81-4) Triggering for extended data record storage and updates

[\[SWS\\_DM\\_00167\]](#page-66-2) Ignoring reported events for not started operation cycles

4

**Table B.2: Changed Traceables in 17-10**

[SWS\_DM\_00076] Checking storage conditions in case the storage of event-related data is trig-

[SWS\_DM\_00077] Checking storage conditions in case the update of event-related data is trig-

**Table B.3: Deleted Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00214\]](#page-73-4) DTC status bit transitions triggered by test results

[\[SWS\\_DM\\_00249\]](#page-53-3) Checking Supported Subfunction for RequestSeed

[\[SWS\\_DM\\_00268\]](#page-45-1) EcuReset positive response processing before reset

[\[SWS\\_DM\\_00273\]](#page-80-3) Notification event upon [snapshot record](#page-13-13) updates

[SWS\_DM\_00258] Cancellation of Active Protocol in non-default session

[\[SWS\\_DM\\_00271\]](#page-54-1) Evaluate the number of failed security level change attempts

[\[SWS\\_DM\\_00215\]](#page-73-5) Resetting the status of the DTC

[\[SWS\\_DM\\_00252\]](#page-55-5) Reaction on Unsupported Subfunction

[\[SWS\\_DM\\_00269\]](#page-46-7) Reaction on Unsupported Subfunction

[\[SWS\\_DM\\_00272\]](#page-54-2) Expiration of the delay timer

[SWS\_DM\_00053] Cancellation of Active Protocol [SWS\_DM\_00054] Generic UDS Service Interface

gered

gered

[SWS\_DM\_00157] Snapshot record record data layout [SWS\_DM\_00171] Check for Supported DataIdentifier [SWS\_DM\_00187] Check for Supported DataIdentifier [SWS\_DM\_00204] Reaction on Unsupported Subfunction [SWS\_DM\_00251] Check for Supported Subfunction

[SWS\_DM\_CONSTR\_00275] Response processing after the actual reset

[SWS\_DM\_00075] Fulfilled enable conditions

[SWS\_DM\_00081] Routine Service Interface [SWS\_DM\_00093] Service Validation Interface [SWS\_DM\_00094] Data Services Interface

[SWS\_DM\_00149] DTC related data

204 of 223

<span id="page-203-0"></span>**B.1.3 Deleted Traceables in 17-10**

**Number Heading**

[\[SWS\\_DM\\_00270\]](#page-54-0) Counting of attempts to change security level

[SWS\_DM\_00274] Definition of an active diagnostic protocol

[SWS\_DM\_00001] Availability of operation cycle service interfaces

[SWS\_DM\_00073] Checking enable conditions after status reports

**Number Heading**

<span id="page-204-0"></span>**B.1.4 Added Constraints in 17-10**

<span id="page-204-1"></span>**B.1.5 Changed Constraints in 17-10**

<span id="page-204-2"></span>**B.1.6 Deleted Constraints in 17-10**

<span id="page-204-4"></span>**B.2.1 Added Traceables in 18-03**

[SWS\_DM\_00001] SRS Diagnostics

[\[SWS\\_DM\\_00380\]](#page-42-2) Support for S3 timer [\[SWS\\_DM\\_00381\]](#page-42-3) Session timeout [\[SWS\\_DM\\_00382\]](#page-42-4) Session timeout start [\[SWS\\_DM\\_00383\]](#page-43-2) Session timeout stop [\[SWS\\_DM\\_00384\]](#page-106-9) IndicationResult type

[\[SWS\\_DM\\_00376\]](#page-41-6) Positive response processing

[\[SWS\\_DM\\_00379\]](#page-79-4) Handling of storage conditions

[\[SWS\\_DM\\_00388\]](#page-26-3) Filling provided UdsMessage

[\[SWS\\_DM\\_00390\]](#page-29-1) Dispatching physical Request [\[SWS\\_DM\\_00391\]](#page-29-2) Dispatching functional Request [\[SWS\\_DM\\_00392\]](#page-25-4) Properties of returned UdsMessage

[\[SWS\\_DM\\_00378\]](#page-73-7) ControlDTCSetting influence (reset)

[\[SWS\\_DM\\_00385\]](#page-25-3) Acceptance of UDS message reception

[\[SWS\\_DM\\_00389\]](#page-27-7) Skipping Forwarding of UDS message

[\[SWS\\_DM\\_00386\]](#page-26-1) Ignoring UDS message reception because DM is busy

[\[SWS\\_DM\\_00387\]](#page-26-2) Ignoring UDS message reception because DM has no (memory) ressources

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Number Heading**

<span id="page-204-3"></span>**B.2 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 18-03**

[\[SWS\\_DM\\_00377\]](#page-72-6) Enable condition influence on debouncing behavior (reset)

none

none

none

4

[\[SWS\\_DM\\_00393\]](#page-87-0) Retrieving data for [internal](#page-13-14) [DiagnosticDataElement](#page-170-0)s [\[SWS\\_DM\\_00397\]](#page-88-2) Retrieving data for [external](#page-13-14) [DiagnosticDataElement](#page-170-0)s [\[SWS\\_DM\\_00401\]](#page-89-1) Reading Diagnostic Data Identifier on Data Element level [SWS\_DM\_00402] Reading Diagnostic Data Identifier by DataIdentifier interface

[SWS\_DM\_00405] Writing Diagnostic Data Identifier by DataIdentifier interface

[\[SWS\\_DM\\_00408\]](#page-52-1) Retrieving data for requested DataIdentifier

[\[SWS\\_DM\\_00412\]](#page-52-5) Check requested number of DataIdentifiers [\[SWS\\_DM\\_00413\]](#page-52-6) Check supported DataIdentifier in active session

[\[SWS\\_DM\\_00414\]](#page-52-7) Check supported DataIdentifier on active security level

[\[SWS\\_DM\\_00417\]](#page-56-9) Check supported DataIdentifier on active security level

[\[SWS\\_DM\\_00434\]](#page-29-4) Providing the [PowerMode](#page-12-9) in DoIP protocol messages [\[SWS\\_DM\\_CONSTR\\_00394](#page-87-1) [Internal](#page-13-14) ] [DiagnosticDataElement](#page-170-0)s are read-only

[\[SWS\\_DM\\_CONSTR\\_00395](#page-87-2) Restriction on ] DEM-exclusive [DiagnosticDataElement](#page-170-0)s [\[SWS\\_DM\\_CONSTR\\_00396](#page-87-3) Restriction on ] DCM-exclusive [DiagnosticDataElement](#page-170-0)s

**Table B.4: Added Traceables in 18-03**

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00416\]](#page-56-8) Check supported DataIdentifier in active session

[\[SWS\\_DM\\_00418\]](#page-56-2) Writing data for requested DataIdentifier

[\[SWS\\_DM\\_00002\]](#page-76-2) Automatic starting of operation cycles [\[SWS\\_DM\\_00003\]](#page-76-3) Automatic ending of operation cycles

[\[SWS\\_DM\\_00007\]](#page-64-3) Uniqueness of diagnostic events [\[SWS\\_DM\\_00008\]](#page-65-1) Diagnostic event processing interface

[\[SWS\\_DM\\_00409\]](#page-52-4) Check supported DataIdentifier [SWS\_DM\_00410] Check session permission [SWS\_DM\_00411] Check security level permission

[\[SWS\\_DM\\_00415\]](#page-56-7) Check supported DataIdentifier

[\[SWS\\_DM\\_00419\]](#page-56-5) Reaction on ApplicationError [\[SWS\\_DM\\_00420\]](#page-30-3) Instantiation of Diagnostic Server

<span id="page-205-0"></span>**B.2.2 Changed Traceables in 18-03**

**Number Heading**

206 of 223

[\[SWS\\_DM\\_00005\]](#page-28-6) DoIP Support

[SWS\_DM\_00403] Reading Diagnostic Data Identifier by GenericUDSService interface [\[SWS\\_DM\\_00404\]](#page-90-1) Default Service Interface for reading [DiagnosticDataIdentifier](#page-170-1)

[SWS\_DM\_00406] Writing Diagnostic Data Identifier by GenericUDSService interface [\[SWS\\_DM\\_00407\]](#page-90-2) Default Service Interface for writing [DiagnosticDataIdentifier](#page-170-1)

**Number Heading**

4

[SWS\_DM\_00012] DoIP configurable source address identification

[\[SWS\\_DM\\_00014\]](#page-67-2) Use of counter-based debouncing for events [\[SWS\\_DM\\_00015\]](#page-69-1) Use of timer based debouncing for events

[\[SWS\\_DM\\_00018\]](#page-67-4) Internal debounce counter init and storage [\[SWS\\_DM\\_00019\]](#page-67-6) Internal debounce counter incrementation [\[SWS\\_DM\\_00020\]](#page-68-0) Internal debounce counter decrementation

[\[SWS\\_DM\\_00026\]](#page-72-1) Application resetting the debounce counter

[\[SWS\\_DM\\_00022\]](#page-68-2) Debounce counter jump up behavior [\[SWS\\_DM\\_00023\]](#page-68-3) Debounce counter jump down behavior

[\[SWS\\_DM\\_00028\]](#page-69-2) Debounce counter persistency

[\[SWS\\_DM\\_00037\]](#page-72-2) Debounce time freeze request

[\[SWS\\_DM\\_00038\]](#page-71-1) Continuing a frozen debounce timer

[\[SWS\\_DM\\_00040\]](#page-71-2) Definition of debounce counter reset

[\[SWS\\_DM\\_00042\]](#page-63-0) Cancelling external service processors [SWS\_DM\_00043] Request refusal in case of no resources

[SWS\_DM\_00045] Ignore ISO same resource access check

[SWS\_DM\_00048] Request refusal in case of no resources

BusyRepeatRequest

[\[SWS\\_DM\\_00049\]](#page-37-4)

207 of 223

[\[SWS\\_DM\\_00021\]](#page-68-1) Direct failed qualification of counter-based events

[\[SWS\\_DM\\_00024\]](#page-67-7) Qualified failed event using counter-based debouncing [\[SWS\\_DM\\_00025\]](#page-68-4) Qualified passed event using counter-based debouncing

[\[SWS\\_DM\\_00029\]](#page-68-5) Direct passed qualification of counter-based events

[\[SWS\\_DM\\_00031\]](#page-70-1) Starting time-based event debouncing for failed

[\[SWS\\_DM\\_00033\]](#page-70-3) Debounce timer behavior upon reported failed [\[SWS\\_DM\\_00034\]](#page-70-4) Starting time-based event debouncing for passed

[\[SWS\\_DM\\_00036\]](#page-70-6) Debounce timer behavior upon reported passed

[SWS\_DM\_00041] Behavior according to ISO Multiple client handling flow

[SWS\_DM\_00044] Request refusal in case of non-default session active

[\[SWS\\_DM\\_00046\]](#page-31-3) Each Diagnostic Protocol has own session resources [\[SWS\\_DM\\_00047\]](#page-31-1) Each Diagnostic Protocol has own security-level resources

[\[SWS\\_DM\\_00030\]](#page-70-0) Calculation of the FDC based on the internal debounce timer

[\[SWS\\_DM\\_00032\]](#page-70-2) Restrictions on restarting a running event debounce timer for failed

[\[SWS\\_DM\\_00035\]](#page-70-5) Restrictions on restarting a running event debounce timer for passed

[\[SWS\\_DM\\_00039\]](#page-72-3) Resetting the debounce counter upon starting or restarting an operation cycle

5

— AUTOSAR CONFIDENTIAL —

Refusal of second diagnostic request from different diagnostic client with

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00017\]](#page-67-5) Calculation of the FDC based on the internal debounce counter

**Number Heading**

[\[SWS\\_DM\\_00013\]](#page-67-1) Events without debouncing

4

mation.reportNumberOfDTCByStatusMask

mation.reportNumberOfDTCBySeverityMaskRecord

Providing rule for DTCFormatIdentifier in positive response ReadDTCInfor-

Mapping between ISO 14229-1[\[1\]](#page-13-2) and Autosar Diagnostic Extract Template

Providing rule for DTCFormatIdentifier in positive response ReadDTCInfor-

Reporting PREPASSED or PREFAILED for events without assigned debounc-

[SWS\_DM\_00052] Selection between multiple cancellation candidates

[\[2\]](#page-13-3) of the DTCFormatIdentifier

[\[SWS\\_DM\\_00065\]](#page-78-2) Always supported availability of the group of all DTCs

[\[SWS\\_DM\\_00086\]](#page-72-4) Resetting the debounce counter after clearing DTC

[\[SWS\\_DM\\_00090\]](#page-46-3) Support of UDS service ClearDiagnosticInformation [\[SWS\\_DM\\_00091\]](#page-46-1) Evaluation of ClearDiagnosticInformation parameters

[\[SWS\\_DM\\_00114\]](#page-46-6) Limitation to one simultaneous DTC clear operation

[SWS\_DM\_00118] Event specific configuration to allow clearing of a DTC [SWS\_DM\_00119] Init value for events with clear allowed information

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00069\]](#page-65-5) Monitor initialization for enable condition reenabling reason [\[SWS\\_DM\\_00070\]](#page-66-4) Monitor initialization for [DTC](#page-11-3) setting re-enabling reason [\[SWS\\_DM\\_00071\]](#page-66-5) Monitor initialization for storage condition reenabling reason

[\[SWS\\_DM\\_00087\]](#page-72-5) Enable condition influence on debouncing behavior (freeze)

[\[SWS\\_DM\\_00092\]](#page-46-2) Parameter range check for groupOfDTC request parameter

[\[SWS\\_DM\\_00057\]](#page-77-4) Availability of a user-defined event memory

**Number Heading**

[\[SWS\\_DM\\_00061\]](#page-49-3)

[\[SWS\\_DM\\_00062\]](#page-49-4)

[\[SWS\\_DM\\_00063\]](#page-50-3)

[\[SWS\\_DM\\_00089\]](#page-67-3)

208 of 223

[\[SWS\\_DM\\_00055\]](#page-76-7) Supported event memories

[\[SWS\\_DM\\_00058\]](#page-77-5) DTC interpretation format [\[SWS\\_DM\\_00060\]](#page-77-2) Set of supported DTCs

[\[SWS\\_DM\\_00064\]](#page-78-6) Definition of DTC groups

[\[SWS\\_DM\\_00074\]](#page-79-3) Handling of enable conditions [\[SWS\\_DM\\_00085\]](#page-70-7) Internal debounce counter init

[\[SWS\\_DM\\_00096\]](#page-38-3) Validation Steps and Order [\[SWS\\_DM\\_00097\]](#page-38-4) Abort on failed verification step

[\[SWS\\_DM\\_00112\]](#page-40-7) Condition check definition

[\[SWS\\_DM\\_00116\]](#page-81-2) Clearing a [DTC group](#page-12-13)

[\[SWS\\_DM\\_00117\]](#page-81-3) Clearing a DTC

[\[SWS\\_DM\\_00088\]](#page-73-6) ControlDTCSetting influence (freeze)

ing algorithm

[\[SWS\\_DM\\_00111\]](#page-40-6) Configurable environment condition checks

[\[SWS\\_DM\\_00115\]](#page-46-4) Memory error handling while clearing DTCs

[\[SWS\\_DM\\_00113\]](#page-46-5) Positive response for UDS service 0x14

4

[SWS\_DM\_00120] Description of application interface to control the clear event behavior [\[SWS\\_DM\\_00121\]](#page-83-1) Forbidden clearing of snapshot records and extended data records

[\[SWS\\_DM\\_00144\]](#page-82-4) Parallel clearing DTCs in different [DiagnosticMemoryDestination](#page-178-1)

[\[SWS\\_DM\\_00146\]](#page-82-6) Unlock clear DTC operation for one [DiagnosticMemoryDestination](#page-178-1)

Allow only one simultaneous clear DTC operation for one [DiagnosticMem-](#page-178-1)

Behavior while trying to clear DTCs on a locked [DiagnosticMemoryDes-](#page-178-1)

[\[SWS\\_DM\\_00122\]](#page-47-0) UDS response behavior on not allowed clear operations [\[SWS\\_DM\\_00123\]](#page-82-2) Block status byte clearing during a clear DTC operation [\[SWS\\_DM\\_00124\]](#page-82-3) Limited status byte clearing during a clear DTC operation [SWS\_DM\_00125] Linking between event clear allowed and clearing a DTC [\[SWS\\_DM\\_00128\]](#page-57-1) Realisation of UDS service 0x34 RequestDownload

[\[SWS\\_DM\\_00129\]](#page-44-2) Supported addressAndLengthFormatIdentifier [\[SWS\\_DM\\_00130\]](#page-44-3) Not supported addressAndLengthFormatIdentifier

[oryDestination](#page-178-1)

[\[SWS\\_DM\\_00148\]](#page-79-5) Persistent storage of event memory entries

[\[SWS\\_DM\\_00156\]](#page-81-4) Triggering for extended data record storage and updates

[\[SWS\\_DM\\_00167\]](#page-66-2) Ignoring reported events for not started operation cycles [\[SWS\\_DM\\_00168\]](#page-66-3) Availability of DiagnosticMonitor service interfaces

[SWS\_DM\_00161] Negative response on not supported GroupOfDTC parameter

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00152\]](#page-80-5) Number of snapshot records for a DTC [\[SWS\\_DM\\_00153\]](#page-80-2) Triggering for snapshot record storage [\[SWS\\_DM\\_00154\]](#page-81-6) Number of extended data for a DTC [\[SWS\\_DM\\_00155\]](#page-81-5) Extended data record numeration

[\[SWS\\_DM\\_00159\]](#page-47-1) Allow only to clear [GroupOfAllDTCs](#page-13-8)

[\[SWS\\_DM\\_00162\]](#page-47-3) Point in time for positive response for ClearDTC

[SWS\_DM\_00182] Identification of a protocol for Priority Assignment

[tination](#page-178-1)

[\[SWS\\_DM\\_00151\]](#page-80-4) Snapshot record numeration

[\[SWS\\_DM\\_00160\]](#page-47-2) Allow to clear single [DTCs](#page-11-3)

[SWS\_DM\_00166] Trigger to process event status

[\[SWS\\_DM\\_00177\]](#page-52-3) Reaction on ApplicationError

[SWS\_DM\_00180] Provide Protocol Priority Configurability

[\[SWS\\_DM\\_00136\]](#page-58-2) Request upload service processing [\[SWS\\_DM\\_00138\]](#page-59-1) Transfer data service processing [\[SWS\\_DM\\_00139\]](#page-59-2) Transfer data service validation [\[SWS\\_DM\\_00142\]](#page-59-3) Transfer data service processing [\[SWS\\_DM\\_00143\]](#page-59-4) Transfer data service validation

**Number Heading**

[\[SWS\\_DM\\_00145\]](#page-82-5)

[\[SWS\\_DM\\_00147\]](#page-82-7)

4

Definition of the user-defined fault memory number for ClearDiagnosticInfor-

DTC status bit transitions triggered by ClearDiagnosticInformation UDS ser-

**Number Heading**

[\[SWS\\_DM\\_00194\]](#page-48-2)

[\[SWS\\_DM\\_00217\]](#page-74-2)

[SWS\_DM\_00183] Wildcards per attribute [SWS\_DM\_00184] Protocol Match Search

[\[SWS\\_DM\\_00213\]](#page-73-3) DTC status processing

[\[SWS\\_DM\\_00218\]](#page-74-3) Confirmation

[\[SWS\\_DM\\_00237\]](#page-84-1) Aging

210 of 223

[\[SWS\\_DM\\_00238\]](#page-84-2) Aging and healing [\[SWS\\_DM\\_00239\]](#page-84-3) Aging counter

mation

[\[SWS\\_DM\\_00215\]](#page-73-5) Resetting the status of the DTC

vice

[\[SWS\\_DM\\_00219\]](#page-74-4) Observability of the status byte

[\[SWS\\_DM\\_00227\]](#page-44-4) Check for supported sessions

[\[SWS\\_DM\\_00230\]](#page-60-6) Check for supported subfunctions

[\[SWS\\_DM\\_00232\]](#page-60-4) Support of Subfunction 0x01 (ON) [\[SWS\\_DM\\_00233\]](#page-61-1) Support of Subfunction 0x02 (OFF)

[\[SWS\\_DM\\_00240\]](#page-84-4) Processing the aging counter [\[SWS\\_DM\\_00241\]](#page-84-5) Aging cycle and threshold [\[SWS\\_DM\\_00242\]](#page-84-6) Reoccurrence after aging

[\[SWS\\_DM\\_00202\]](#page-56-6) Check for Supported RoutineIdentifier and Reaction [\[SWS\\_DM\\_00203\]](#page-57-5) Check for Supported Subfunction and Reaction [\[SWS\\_DM\\_00205\]](#page-29-3) Providing the [VIN](#page-12-8) in DoIP protocol messages

[\[SWS\\_DM\\_00214\]](#page-73-4) DTC status bit transitions triggered by test results

[\[SWS\\_DM\\_00220\]](#page-74-5) Notification about the changes of the status byte [\[SWS\\_DM\\_00223\]](#page-75-2) Handling of 'warningIndicatorRequested' bit

[\[SWS\\_DM\\_00229\]](#page-60-3) Support of UDS service ControlDTCSetting

[\[SWS\\_DM\\_00231\]](#page-60-2) Invalid value for optional request parameter

[\[SWS\\_DM\\_00243\]](#page-84-7) Aging-related UDS status byte processing

[\[SWS\\_DM\\_00249\]](#page-53-3) Checking Supported Subfunction for RequestSeed

[\[SWS\\_DM\\_00248\]](#page-45-6) Notification about session change

[\[SWS\\_DM\\_00250\]](#page-53-6) Notification about security-level change

[\[SWS\\_DM\\_00244\]](#page-49-5) Support of UDS service ReadDTCInformation, Subfunction 0x01 [\[SWS\\_DM\\_00245\]](#page-49-6) Support of UDS service ReadDTCInformation, Subfunction 0x02 [\[SWS\\_DM\\_00246\]](#page-50-4) Support of UDS service ReadDTCInformation, Subfunction 0x04 [\[SWS\\_DM\\_00247\]](#page-50-6) Support of UDS service ReadDTCInformation, Subfunction 0x07

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00236\]](#page-53-1) Realization of UDS service 0x27 SecurityAccess

4

Common semantic behavior for ClearDTC triggered via diagnostics or appli-

Refusal of second diagnostic request from different diagnostic client without

[SWS\_DM\_00258] Cancellation of Active Protocol in non-default session [SWS\_DM\_00259] Completion of already Active Protocols in default session

[\[SWS\\_DM\\_00265\]](#page-83-6) ClearDTC called while another clear operation is in progress

[\[SWS\\_DM\\_00271\]](#page-54-1) Evaluate the number of failed security level change attempts

[\[SWS\\_DM\\_00278\]](#page-63-2) Cancellation of Active Protocol in case of Internal Processing [\[SWS\\_DM\\_00279\]](#page-63-3) Cancellation of Active Protocol before Response Transmission [\[SWS\\_DM\\_00280\]](#page-63-4) Cancellation of Active Protocol at Response Transmission

[\[SWS\\_DM\\_00277\]](#page-63-1) Cancellation of Active Protocol in case of External Service Processing

[SWS\_DM\_00281] Cancellation of active DiagnosticConversation in Non-Default Session

[\[SWS\\_DM\\_00329\]](#page-24-1) Lifecycle management of an Uds Transport Protocol implementation

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00330\]](#page-24-2) Construction of an Uds Transport Protocol implementation [\[SWS\\_DM\\_00331\]](#page-24-3) Initialization of an Uds Transport Protocol implementation [\[SWS\\_DM\\_00332\]](#page-24-4) Starting of an Uds Transport Protocol implementation [\[SWS\\_DM\\_00333\]](#page-24-5) Stopping of an Uds Transport Protocol implementation

[\[SWS\\_DM\\_00268\]](#page-45-1) EcuReset positive response processing before reset

[\[SWS\\_DM\\_00273\]](#page-80-3) Notification event upon [snapshot record](#page-13-13) updates

[SWS\_DM\_00282] Handling of non-/active diagnostic conversations

response

[\[SWS\\_DM\\_00309\]](#page-108-1) IndicateMessage method

[\[SWS\\_DM\\_00340\]](#page-24-6) Waiting for Stop confirmation

[\[SWS\\_DM\\_00345\]](#page-26-0) Forwarding of UDS message [\[SWS\\_DM\\_00346\]](#page-27-2) Aborting of UDS message

[\[SWS\\_DM\\_00341\]](#page-40-2) Confirmation of service processing [\[SWS\\_DM\\_00342\]](#page-25-1) Indication of UDS message reception

[\[SWS\\_DM\\_00347\]](#page-25-2) Channel identification in Indication

[\[SWS\\_DM\\_00348\]](#page-27-3) Transmission of UDS response message [\[SWS\\_DM\\_00349\]](#page-27-4) Reuse channel identifier of Indication

[SWS\_DM\_00316] Header file

[SWS\_DM\_00335] Header file

[\[SWS\\_DM\\_00286\]](#page-40-8) Configurable environmental condition check execution

[\[SWS\\_DM\\_00270\]](#page-54-0) Counting of attempts to change security level

**Number Heading**

[\[SWS\\_DM\\_00262\]](#page-83-4)

[\[SWS\\_DM\\_00290\]](#page-37-5)

211 of 223

[\[SWS\\_DM\\_00260\]](#page-83-2) instances of interface ClearDTC [\[SWS\\_DM\\_00261\]](#page-83-3) Usage of ClearDTC Interface

cation

[\[SWS\\_DM\\_00272\]](#page-54-2) Expiration of the delay timer

4

[\[SWS\\_DM\\_00350\]](#page-27-5) Confirmation of UDS message transmission

[\[SWS\\_DM\\_00357\]](#page-28-2) Validity/lifetime of a Notification Request [\[SWS\\_DM\\_00358\]](#page-28-3) Notification of a channel reestablishment [\[SWS\\_DM\\_00359\]](#page-28-4) Persistent Storage of Notification Request

[\[SWS\\_DM\\_00356\]](#page-28-1) Requesting Notification of a channel reestablishment

[\[SWS\\_DM\\_00362\]](#page-53-4) Checking Supported Subfunction for CompareKey

[\[SWS\\_DM\\_00366\]](#page-41-4) Suppression of response for functional requests

[\[SWS\\_DM\\_00370\]](#page-50-5) Support of UDS service ReadDTCInformation, Subfunction 0x06 [\[SWS\\_DM\\_00371\]](#page-51-4) Support of UDS service ReadDTCInformation, Subfunction 0x14 [\[SWS\\_DM\\_00372\]](#page-51-5) Support of UDS service ReadDTCInformation, Subfunction 0x17 [\[SWS\\_DM\\_00373\]](#page-51-6) Support of UDS service ReadDTCInformation, Subfunction 0x18 [\[SWS\\_DM\\_00374\]](#page-51-7) Support of UDS service ReadDTCInformation, Subfunction 0x19

[\[SWS\\_DM\\_CONSTR\\_00082](#page-78-3) Restriction on the configuration of the DTC group GroupOfAllDTCs ]

[SWS\_DM\_00174] Internally implemented DID ActiveDiagnosticSessionDataIdentifier

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**Table B.5: Changed Traceables in 18-03**

[\[SWS\\_DM\\_CONSTR\\_00084](#page-78-5) Each DTC shall be assigned to an event memory destination ]

[\[SWS\\_DM\\_CONSTR\\_00206](#page-85-4) Supported format for data identifier for VINDataIdentifier ]

**Number Heading**

[\[SWS\\_DM\\_00351\]](#page-27-6) Confirmation Result

[\[SWS\\_DM\\_00363\]](#page-53-2) Unsupported Subfunction

[\[SWS\\_DM\\_00369\]](#page-42-6) Max. number of busy responses

[\[SWS\\_DM\\_CONSTR\\_00059](#page-77-3) Restriction on supported DTC format ]

[SWS\_DM\_CONSTR\_00207] Required VINDataIdentifier

[SWS\_DM\_00078] Unsatisfied storage conditions [SWS\_DM\_00079] Fulfilled storage conditions

[SWS\_DM\_00179] Positive Response processing

[SWS\_DM\_00172] Reaction on Unsupported DataIdentifier [SWS\_DM\_00173] Classification as Internally implemented DID

[SWS\_DM\_00175] Classification as Externally implemented DID [SWS\_DM\_00176] External ReadDataByIdentifier processing [SWS\_DM\_00178] Check requested number of DataIdentifiers

<span id="page-211-0"></span>**B.2.3 Deleted Traceables in 18-03**

**Number Heading**

212 of 223

[\[SWS\\_DM\\_CONSTR\\_00168](#page-85-3) Required operation cycles for diagnostic events ]

[SWS\_DM\_00072] Availability of enable condition service interfaces

4

**Table B.6: Deleted Traceables in 18-03**

<span id="page-212-3"></span>**B.3 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

**according to AUTOSAR Release 18-10**

[\[SWS\\_DM\\_00422\]](#page-33-1) Instantiation of Diagnostic Conversation Service Interface [\[SWS\\_DM\\_00423\]](#page-33-2) Assignment of Diagnostic Conversation to Service Instances [\[SWS\\_DM\\_00424\]](#page-33-3) Reset Service Instance fields on end of Diagnostic Conversation [\[SWS\\_DM\\_00425\]](#page-35-0) Procedure to assign UDS requests to Diagnostic Conversations [\[SWS\\_DM\\_00426\]](#page-35-1) Assigning a UDS request to an existing Diagnostic Conversation

[\[SWS\\_DM\\_00421\]](#page-31-2) Identification of a Diagnostic Client

**Number Heading**

<span id="page-212-0"></span>**B.2.4 Added Constraints in 18-03**

<span id="page-212-1"></span>**B.2.5 Changed Constraints in 18-03**

<span id="page-212-2"></span>**B.2.6 Deleted Constraints in 18-03**

<span id="page-212-4"></span>**B.3.1 Added Traceables in 18-10**

**Number Heading**

none

none

none

213 of 223

[SWS\_DM\_00188] Reaction on Unsupported DataIdentifier

[SWS\_DM\_00189] WriteDataByIdentifier processing [SWS\_DM\_00190] Negative Response processing [SWS\_DM\_00191] Positive Response processing [SWS\_DM\_00264] ClearDTC call on invalid DTCOrigin [SWS\_DM\_00292] UdsMessage non public constructors [SWS\_DM\_00343] Acceptance of UDS message reception [SWS\_DM\_00344] Refusal of UDS message reception

4

[\[SWS\\_DM\\_00429\]](#page-36-3) Prioritization in case of Pseudo Parallel Mode and active non-default session

[\[SWS\\_DM\\_00433\]](#page-37-2) Refusal of diagnostic request due to busy Diagnostic Conversation

[\[SWS\\_DM\\_00438\]](#page-58-6) Check Support of UDS service RequestUpload (0x35) in active session [\[SWS\\_DM\\_00439\]](#page-58-7) Check Support of UDS service RequestUpload (0x35) on active security level

[\[SWS\\_DM\\_00440\]](#page-58-8) Check Support of UDS service TransferData (0x36) in active session

[\[SWS\\_DM\\_00441\]](#page-58-9) Check Support of UDS service TransferData (0x36) on active security level [\[SWS\\_DM\\_00442\]](#page-59-6) Check Support of UDS service RequestTransferExit (0x37) in active session

[\[SWS\\_DM\\_00444\]](#page-60-7) Check Support of UDS service ControlDTCSetting (0x85) in active session

[\[SWS\\_DM\\_00446\]](#page-57-7) Check Support of UDS service RequestDownload (0x34) in active session

Check Support of UDS service RequestTransferExit (0x37) on active security

Check Support of UDS service ControlDTCSetting (0x85) on active security

Check Support of UDS service RequestDownload (0x34) on active security

[\[SWS\\_DM\\_00437\]](#page-57-6) Check supported RoutineIdentifier on active security level

**Number Heading**

[\[SWS\\_DM\\_00443\]](#page-59-7)

[\[SWS\\_DM\\_00445\]](#page-60-8)

[\[SWS\\_DM\\_00447\]](#page-58-10)

[\[SWS\\_DM\\_00451\]](#page-92-10) [\[SWS\\_DM\\_00452\]](#page-93-6)

214 of 223

[\[SWS\\_DM\\_00475\]](#page-28-7) DoIP Version

[\[SWS\\_DM\\_00427\]](#page-36-1) Priority of a Diagnostic Conversation

[\[SWS\\_DM\\_00430\]](#page-36-4) Prioritization against all Diagnostic Conversations

[\[SWS\\_DM\\_00431\]](#page-37-6) Replacement of Diagnostic Conversations [\[SWS\\_DM\\_00432\]](#page-37-3) Initial values for Diagnostic Conversation

[\[SWS\\_DM\\_00435\]](#page-34-1) Default session change trigger from [AA](#page-11-8)s [\[SWS\\_DM\\_00436\]](#page-29-5) Providing the [GID](#page-12-10) in DoIP protocol messages

level

level

level

[\[SWS\\_DM\\_00449\]](#page-28-5) Supported DoIP message types

[\[SWS\\_DM\\_00480\]](#page-54-5) Security Access Blocking Timer

[\[SWS\\_DM\\_00483\]](#page-34-2) Cancellation trigger from [AA](#page-11-8)s

[\[SWS\\_DM\\_00448\]](#page-57-8) Check supported RoutineIdentifier in active session

[\[SWS\\_DM\\_00476\]](#page-75-4) User Controlled Warning IndicatorRequest-bit [\[SWS\\_DM\\_00477\]](#page-75-5) Not Storing of 'warningIndicatorRequested' bit

[\[SWS\\_DM\\_00481\]](#page-82-8) Handling of [DiagnosticClearCondition](#page-165-4)s [\[SWS\\_DM\\_00482\]](#page-63-5) Cancellation of a Diagnostic Conversation

[\[SWS\\_DM\\_00478\]](#page-54-3) Persistent Storage of failed attempts to change security level

[\[SWS\\_DM\\_00484\]](#page-33-4) Updating DiagnosticConversation Service Instance fields

[\[SWS\\_DM\\_00479\]](#page-54-4) Blocking Timer for security access on Restart or Power down - power up cycle

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00428\]](#page-36-2) Treatment of priority values

4

[\[SWS\\_DM\\_00487\]](#page-26-4) Ignoring UDS message reception because of unknown target address

[\[SWS\\_DM\\_00491\]](#page-61-2) Realisation of UDS service 0x86 ResponseOnEvent

[\[SWS\\_DM\\_00494\]](#page-62-1) Supported sub functions of ResponseOnEvent service

[\[SWS\\_DM\\_00499\]](#page-62-6) Replacement of a not started ResponseOnEvent initialisation [\[SWS\\_DM\\_00500\]](#page-62-7) Replacement of a started ResponseOnEvent initialisation

[\[SWS\\_DM\\_00503\]](#page-89-2) Reading Diagnostic Data Identifier by DataIdentifier interface

[\[SWS\\_DM\\_00505\]](#page-90-3) Writing Diagnostic Data Identifier by DataIdentifier interface

[\[SWS\\_DM\\_00504\]](#page-89-3) Reading Diagnostic Data Identifier by GenericUDSService interface

[\[SWS\\_DM\\_00506\]](#page-90-4) Writing Diagnostic Data Identifier by GenericUDSService interface

[\[SWS\\_DM\\_00508\]](#page-91-1) Reading DiagnosticDataIdentifier configured for representing [VIN](#page-12-8) [\[SWS\\_DM\\_00509\]](#page-91-2) Writing DiagnosticDataIdentifier configured for representing [VIN](#page-12-8)

**Table B.7: Added Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00493\]](#page-61-4) Reestablishing of Client Server communication

[\[SWS\\_DM\\_00495\]](#page-62-2) Start initialisation of ResponseOnEvent [\[SWS\\_DM\\_00496\]](#page-62-3) Stop initialisation of ResponseOnEvent [\[SWS\\_DM\\_00497\]](#page-62-4) Clear initialisation of ResponseOnEvent [\[SWS\\_DM\\_00498\]](#page-62-5) Exclusive ResponseOnEvent ressources

is not initialised

Seed

[\[SWS\\_DM\\_CONSTR\\_00208](#page-55-6) Delay time value for sharedTimer ]

[\[SWS\\_DM\\_00651\]](#page-85-2) NumberOfStoredEntries

Reinitialization of Service Instance on Cancellation of a Diagnostic Conver-

Behavior while trying ResponseOnEvent activation while ResponseOnEvent

Length check on UDS Service 0x27 request with Subfunction for Request-

**Number Heading**

sation

[\[SWS\\_DM\\_00492\]](#page-61-3) Client Server communication

[\[SWS\\_DM\\_00485\]](#page-63-6)

[\[SWS\\_DM\\_00501\]](#page-62-8)

[\[SWS\\_DM\\_00507\]](#page-53-5)

[\[SWS\\_DM\\_09010\]](#page-97-7) [\[SWS\\_DM\\_09012\]](#page-96-8) [\[SWS\\_DM\\_09015\]](#page-101-4) [\[SWS\\_DM\\_09016\]](#page-101-8) [\[SWS\\_DM\\_09017\]](#page-100-6) [\[SWS\\_DM\\_09021\]](#page-105-6) [\[SWS\\_DM\\_09028\]](#page-96-9)

[\[SWS\\_DM\\_NA\]](#page-22-2)

<span id="page-215-0"></span>**B.3.2 Changed Traceables in 18-10**

[\[SWS\\_DM\\_00002\]](#page-76-2) Automatic starting of operation cycles [\[SWS\\_DM\\_00003\]](#page-76-3) Automatic ending of operation cycles

[\[SWS\\_DM\\_00008\]](#page-65-1) Diagnostic event processing interface [\[SWS\\_DM\\_00011\]](#page-31-4) Selectability of parallelism mode

[\[SWS\\_DM\\_00014\]](#page-67-2) Use of counter-based debouncing for events [\[SWS\\_DM\\_00015\]](#page-69-1) Use of timer based debouncing for events

[\[SWS\\_DM\\_00020\]](#page-68-0) Internal debounce counter decrementation [\[SWS\\_DM\\_00026\]](#page-72-1) Application resetting the debounce counter [\[SWS\\_DM\\_00031\]](#page-70-1) Starting time-based event debouncing for failed [\[SWS\\_DM\\_00034\]](#page-70-4) Starting time-based event debouncing for passed

[\[SWS\\_DM\\_00037\]](#page-72-2) Debounce time freeze request

[\[SWS\\_DM\\_00042\]](#page-63-0) Canceling external service processors

[\[SWS\\_DM\\_00067\]](#page-65-3) Monitor initialization for clearing reason

bouncing algorithm

[\[SWS\\_DM\\_00090\]](#page-46-3) Support of UDS service ClearDiagnosticInformation [\[SWS\\_DM\\_00091\]](#page-46-1) Evaluation of ClearDiagnosticInformation parameters

[\[SWS\\_DM\\_00092\]](#page-46-2) Parameter range check for groupOfDTC request parameter

[\[SWS\\_DM\\_00074\]](#page-79-3) Handling of enable conditions

[\[SWS\\_DM\\_00096\]](#page-38-3) Validation Steps and Order [\[SWS\\_DM\\_00098\]](#page-38-5) UDS message checks

[\[SWS\\_DM\\_00016\]](#page-31-5) Configurable number of supported parallel Diagnostic Conversations

[\[SWS\\_DM\\_00046\]](#page-31-3) Each [Diagnostic Conversation](#page-12-11) has its own session resources [\[SWS\\_DM\\_00047\]](#page-31-1) Each [Diagnostic Conversation](#page-12-11) has its own security-level resources [\[SWS\\_DM\\_00049\]](#page-37-4) Refusal of diagnostic request due to prioritization with BusyRepeatRequest

mation.reportNumberOfDTCByStatusMask

mation.reportNumberOfDTCBySeverityMaskRecord

5

— AUTOSAR CONFIDENTIAL —

[\[2\]](#page-13-3) of the DTCFormatIdentifier

[\[SWS\\_DM\\_00068\]](#page-65-4) Monitor initialization for operation cycle restart reason

[\[SWS\\_DM\\_00069\]](#page-65-5) Monitor initialization for enable condition re-enabling reason [\[SWS\\_DM\\_00070\]](#page-66-4) Monitor initialization for [DTC](#page-11-3) setting re-enabling reason [\[SWS\\_DM\\_00071\]](#page-66-5) Monitor initialization for storage condition reenabling reason

Providing rule for DTCFormatIdentifier in positive response ReadDTCInfor-

Mapping between ISO 14229-1[\[1\]](#page-13-2) and Autosar Diagnostic Extract Template

Providing rule for DTCFormatIdentifier in positive response ReadDTCInfor-

Reporting kPrepassed or kPrefailed for events without an assigned de-

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00004\]](#page-76-4) Operation cycle persistency

**Number Heading**

[\[SWS\\_DM\\_00005\]](#page-28-6) DoIP Support

[\[SWS\\_DM\\_00061\]](#page-49-3)

[\[SWS\\_DM\\_00062\]](#page-49-4)

[\[SWS\\_DM\\_00063\]](#page-50-3)

[\[SWS\\_DM\\_00089\]](#page-67-3)

4

**Number Heading**

[\[SWS\\_DM\\_00099\]](#page-38-6) Supported Service SID level checks

[\[SWS\\_DM\\_00101\]](#page-39-2) Session Access SID level Permission

[\[SWS\\_DM\\_00113\]](#page-46-5) Positive response for UDS service 0x14

[\[SWS\\_DM\\_00115\]](#page-46-4) Memory error handling while clearing DTCs

[\[SWS\\_DM\\_00126\]](#page-60-5) Realisation of UDS service 0x3E TesterPresent [\[SWS\\_DM\\_00127\]](#page-43-4) Availability of diagnostic service processors

[\[SWS\\_DM\\_00129\]](#page-44-2) Supported addressAndLengthFormatIdentifier [\[SWS\\_DM\\_00130\]](#page-44-3) Not supported addressAndLengthFormatIdentifier [\[SWS\\_DM\\_00131\]](#page-58-3) UDS service RequestDownload (0x34) processing [\[SWS\\_DM\\_00134\]](#page-58-4) Realization of UDS service RequestUpload (0x35) [\[SWS\\_DM\\_00136\]](#page-58-2) UDS service RequestUpload (0x35) processing [\[SWS\\_DM\\_00137\]](#page-58-5) Realization of UDS service TransferData (0x36) [\[SWS\\_DM\\_00138\]](#page-59-1) UDS service TransferData (0x36) processing [\[SWS\\_DM\\_00139\]](#page-59-2) UDS service TransferData (0x36) validation

[\[SWS\\_DM\\_00128\]](#page-57-1) Realization of UDS service RequestDownload (0x34)

[\[SWS\\_DM\\_00140\]](#page-55-2) Realisation of UDS service 0x28 CommunicationControl [\[SWS\\_DM\\_00141\]](#page-59-5) Realization of UDS service RequestTransferExit (0x37) [\[SWS\\_DM\\_00142\]](#page-59-3) UDS service RequestTransferExit (0x37) processing [\[SWS\\_DM\\_00143\]](#page-59-4) UDS service RequestTransferExit (0x37) validation

[\[SWS\\_DM\\_00156\]](#page-81-4) Triggering for extended data record storage and updates

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00153\]](#page-80-2) Triggering for snapshot record storage

[\[SWS\\_DM\\_00159\]](#page-47-1) Allow only to clear [GroupOfAllDTCs](#page-13-8)

217 of 223

[\[SWS\\_DM\\_00103\]](#page-39-1) Security Access level Permission

[\[SWS\\_DM\\_00104\]](#page-43-3) Supported UDS Services

[\[SWS\\_DM\\_00112\]](#page-40-7) Condition check definition

[\[SWS\\_DM\\_00117\]](#page-81-3) Clearing a DTC

[\[SWS\\_DM\\_00100\]](#page-38-7) Supported Service subfunction level checks

[\[SWS\\_DM\\_00102\]](#page-39-3) Session Access subfunction level Permission

[\[SWS\\_DM\\_00106\]](#page-40-4) Signature of Manufacturer Permission Check Method [\[SWS\\_DM\\_00108\]](#page-40-5) Signature of Supplier Permission Check Method [\[SWS\\_DM\\_00111\]](#page-40-6) Configurable environment condition checks

[\[SWS\\_DM\\_00114\]](#page-46-6) Limitation to one simultaneous DTC clear operation

[\[SWS\\_DM\\_00122\]](#page-47-0) UDS response behavior on not allowed clear operations [\[SWS\\_DM\\_00123\]](#page-82-2) Block status byte clearing during a clear DTC operation [\[SWS\\_DM\\_00124\]](#page-82-3) Limited status byte clearing during a clear DTC operation

[\[SWS\\_DM\\_00121\]](#page-83-1) Forbidden clearing of snapshot records and extended data records

4

Definition of a failed clear operation with event clear allowed and event com-

Definition of a failed clear operation with event clear allowed and clearing a

Definition of the user-defined fault memory number for ClearDiagnosticInfor-

**Number Heading**

[\[SWS\\_DM\\_00163\]](#page-47-4)

[\[SWS\\_DM\\_00164\]](#page-47-5)

[\[SWS\\_DM\\_00194\]](#page-48-2)

[\[SWS\\_DM\\_00160\]](#page-47-2) Allow to clear single [DTCs](#page-11-3)

[\[SWS\\_DM\\_00169\]](#page-76-5) Restart of operation cycles

[\[SWS\\_DM\\_00177\]](#page-52-3) Reaction on ApplicationError

[\[SWS\\_DM\\_00192\]](#page-76-6) Operation cycles are only ended once

[\[SWS\\_DM\\_00197\]](#page-55-1) Communication control service processing

[\[SWS\\_DM\\_00201\]](#page-56-4) Realization of UDS service RoutineControl (0x31) [\[SWS\\_DM\\_00202\]](#page-56-6) Check for Supported RoutineIdentifier and Reaction [\[SWS\\_DM\\_00203\]](#page-57-5) Check for Supported Subfunction and Reaction [\[SWS\\_DM\\_00205\]](#page-29-3) Providing the [VIN](#page-12-8) in DoIP protocol messages

[\[SWS\\_DM\\_00214\]](#page-73-4) DTC status bit transitions triggered by test results

[\[SWS\\_DM\\_00208\]](#page-48-4) Validation of the requested user-defined memory number [\[SWS\\_DM\\_00210\]](#page-57-2) UDS Service RoutineControl (0x31) startRoutine processing

[\[SWS\\_DM\\_00212\]](#page-57-4) UDS Service RoutineControl (0x31) stopRoutine processing

[\[SWS\\_DM\\_00216\]](#page-73-8) [DTC](#page-11-3) status bit transitions triggered by operation cycle changes

[\[SWS\\_DM\\_00211\]](#page-57-3) UDS Service RoutineControl (0x31) requestRoutineResults processing

[\[SWS\\_DM\\_00217\]](#page-74-2) [DTC](#page-11-3) status bit transitions triggered by ClearDiagnosticInformation [UDS](#page-12-0) service

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

mation [\[SWS\\_DM\\_00195\]](#page-48-3) Clearing a user-defined memory

[\[SWS\\_DM\\_00198\]](#page-55-3) Negative Response processing [\[SWS\\_DM\\_00199\]](#page-55-4) Positive Response processing

[\[SWS\\_DM\\_00213\]](#page-73-3) DTC status processing

[\[SWS\\_DM\\_00218\]](#page-74-3) Confirmation

218 of 223

[\[SWS\\_DM\\_00215\]](#page-73-5) Resetting the status of the [DTC](#page-11-3)

[\[SWS\\_DM\\_00219\]](#page-74-4) Observability of the status byte

[\[SWS\\_DM\\_00222\]](#page-74-7) Observability of indicator status

[\[SWS\\_DM\\_00220\]](#page-74-5) Notification about DTC status changes

bination

group of DTCs

[\[SWS\\_DM\\_00162\]](#page-47-3) Point in time for positive response for ClearDTC

[\[SWS\\_DM\\_00167\]](#page-66-2) Ignoring reported events for not started operation cycles [\[SWS\\_DM\\_00168\]](#page-66-3) Availability of [DiagnosticMonitor](#page-152-3) service interfaces

[\[SWS\\_DM\\_00170\]](#page-52-2) Realisation of UDS service ReadDataByIdentifier (0x22)

[\[SWS\\_DM\\_00186\]](#page-56-3) Realisation of UDS service WriteDataByIdentifier (0x2E)

[\[SWS\\_DM\\_00193\]](#page-48-1) Support of a user-defined fault memory clear request

4

[\[SWS\\_DM\\_00226\]](#page-44-5) Support of UDS service DiagnosticSessionControl

[\[SWS\\_DM\\_00229\]](#page-60-3) Support of UDS service ControlDTCSetting (0x85)

[\[SWS\\_DM\\_00236\]](#page-53-1) Realization of UDS service 0x27 SecurityAccess

[\[SWS\\_DM\\_00243\]](#page-84-7) Aging-related UDS DTC status byte processing

[\[SWS\\_DM\\_00249\]](#page-53-3) Checking Supported Subfunction for RequestSeed

[\[SWS\\_DM\\_00265\]](#page-83-6) ClearDTC called while another clear operation is in progress

[\[SWS\\_DM\\_00271\]](#page-54-1) Evaluate the number of failed security level change attempts

5

— AUTOSAR CONFIDENTIAL —

Cancellation of a Diagnostic Conversation in case of External Service Pro-

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00244\]](#page-49-5) Support of UDS service ReadDTCInformation, Subfunction 0x01 [\[SWS\\_DM\\_00245\]](#page-49-6) Support of UDS service ReadDTCInformation, Subfunction 0x02 [\[SWS\\_DM\\_00246\]](#page-50-4) Support of UDS service ReadDTCInformation, Subfunction 0x04 [\[SWS\\_DM\\_00247\]](#page-50-6) Support of UDS service ReadDTCInformation, Subfunction 0x07

[\[SWS\\_DM\\_00227\]](#page-44-4) Check for supported sessions

[\[SWS\\_DM\\_00230\]](#page-60-6) Check for supported subfunctions

[\[SWS\\_DM\\_00232\]](#page-60-4) Support of Subfunction 0x01 (ON) [\[SWS\\_DM\\_00233\]](#page-61-1) Support of Subfunction 0x02 (OFF) [\[SWS\\_DM\\_00234\]](#page-45-2) Support of UDS service ECUReset [\[SWS\\_DM\\_00235\]](#page-45-3) ECUReset service processing

[\[SWS\\_DM\\_00240\]](#page-84-4) Processing the aging counter [\[SWS\\_DM\\_00241\]](#page-84-5) Aging cycle and threshold [\[SWS\\_DM\\_00242\]](#page-84-6) Re-occurrence after aging

[\[SWS\\_DM\\_00248\]](#page-45-6) Notification about session change

[\[SWS\\_DM\\_00260\]](#page-83-2) instances of interface ClearDTC [\[SWS\\_DM\\_00261\]](#page-83-3) Usage of ClearDTC Interface

[\[SWS\\_DM\\_00267\]](#page-84-9) Possible failure of ClearDTC

[\[SWS\\_DM\\_00277\]](#page-63-1)

219 of 223

[\[SWS\\_DM\\_00250\]](#page-53-6) Notification about security-level change [\[SWS\\_DM\\_00252\]](#page-55-5) Reaction on Unsupported Subfunction

[\[SWS\\_DM\\_00263\]](#page-83-5) ClearDTC call on invalid DTC or DTCgroup

[\[SWS\\_DM\\_00269\]](#page-46-7) Reaction on Unsupported Subfunction

cessing

[\[SWS\\_DM\\_00266\]](#page-84-8) ClearDTC processing in case of memory errors

[\[SWS\\_DM\\_00270\]](#page-54-0) Counting of attempts to change security level

[\[SWS\\_DM\\_00268\]](#page-45-1) EcuReset positive response processing before reset

[\[SWS\\_DM\\_00273\]](#page-80-3) Notification event upon [snapshot record](#page-13-13) updates

[\[SWS\\_DM\\_00228\]](#page-44-6) Switch to requested Diagnostic Session

[\[SWS\\_DM\\_00231\]](#page-60-2) Invalid value for optional request parameter

**Number Heading**

[\[SWS\\_DM\\_00237\]](#page-84-1) Aging

4

[\[SWS\\_DM\\_00278\]](#page-63-2) Cancellation of a Diagnostic Conversation in case of Internal Processing [\[SWS\\_DM\\_00279\]](#page-63-3) Cancellation of a Diagnostic Conversation before Response Transmission [\[SWS\\_DM\\_00280\]](#page-63-4) Cancellation of a Diagnostic Conversation at Response Transmission

[\[SWS\\_DM\\_00329\]](#page-24-1) Lifecycle management of an Uds Transport Protocol implementation

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00286\]](#page-40-8) Configurable environmental condition check execution

[\[SWS\\_DM\\_00288\]](#page-41-8) Configurable environmental condition check evaluates to TRUE [\[SWS\\_DM\\_00289\]](#page-41-9) Configurable environmental condition check evaluates to FALSE [\[SWS\\_DM\\_00290\]](#page-37-5) Refusal of diagnostic request due to prioritization without response

**Number Heading**

[\[SWS\\_DM\\_00291\]](#page-94-5) [\[SWS\\_DM\\_00293\]](#page-95-6) [\[SWS\\_DM\\_00294\]](#page-95-7) [\[SWS\\_DM\\_00296\]](#page-96-7) [\[SWS\\_DM\\_00297\]](#page-98-3) [\[SWS\\_DM\\_00298\]](#page-99-5) [\[SWS\\_DM\\_00299\]](#page-99-6) [\[SWS\\_DM\\_00300\]](#page-97-5) [\[SWS\\_DM\\_00301\]](#page-98-4) [\[SWS\\_DM\\_00302\]](#page-97-6) [\[SWS\\_DM\\_00303\]](#page-94-6) [\[SWS\\_DM\\_00304\]](#page-93-5) [\[SWS\\_DM\\_00306\]](#page-105-3) [\[SWS\\_DM\\_00307\]](#page-106-7) [\[SWS\\_DM\\_00309\]](#page-108-1) [\[SWS\\_DM\\_00310\]](#page-109-2) [\[SWS\\_DM\\_00311\]](#page-107-3) [\[SWS\\_DM\\_00312\]](#page-109-3) [\[SWS\\_DM\\_00313\]](#page-106-8) [\[SWS\\_DM\\_00314\]](#page-107-2) [\[SWS\\_DM\\_00315\]](#page-100-3) [\[SWS\\_DM\\_00319\]](#page-102-2) [\[SWS\\_DM\\_00322\]](#page-103-1) [\[SWS\\_DM\\_00323\]](#page-104-2) [\[SWS\\_DM\\_00325\]](#page-101-7) [\[SWS\\_DM\\_00326\]](#page-102-3) [\[SWS\\_DM\\_00327\]](#page-104-3)

[\[SWS\\_DM\\_00336\]](#page-94-7) [\[SWS\\_DM\\_00337\]](#page-92-8)

4

**Number Heading**

[\[SWS\\_DM\\_00341\]](#page-40-2) Confirmation of service processing

[\[SWS\\_DM\\_00364\]](#page-41-5) Negative response processing

[\[SWS\\_DM\\_00367\]](#page-40-3) No service processing [\[SWS\\_DM\\_00368\]](#page-42-5) Sending busy responses

[\[SWS\\_DM\\_00361\]](#page-45-5) EcuReset application error processing

ISO 14229-1[\[1\]](#page-13-2)

[\[SWS\\_DM\\_00369\]](#page-42-6) Maximum number of busy responses

[\[SWS\\_DM\\_00376\]](#page-41-6) Positive response processing [\[SWS\\_DM\\_00379\]](#page-79-4) Handling of storage conditions

[\[SWS\\_DM\\_00385\]](#page-25-3) Acceptance of UDS message reception

[\[SWS\\_DM\\_00408\]](#page-52-1) Retrieving data for requested DataIdentifier [\[SWS\\_DM\\_00412\]](#page-52-5) Check requested number of DataIdentifiers [\[SWS\\_DM\\_00413\]](#page-52-6) Check supported DataIdentifier in active session

[\[SWS\\_DM\\_00386\]](#page-26-1) Ignoring UDS message reception because DM is busy

[\[SWS\\_DM\\_00414\]](#page-52-7) Check supported DataIdentifier on active security level

[\[SWS\\_DM\\_00417\]](#page-56-9) Check supported DataIdentifier on active security level

[\[SWS\\_DM\\_00416\]](#page-56-8) Check supported DataIdentifier in active session

[\[SWS\\_DM\\_00418\]](#page-56-2) Writing data for requested DataIdentifier

[\[SWS\\_DM\\_00419\]](#page-56-5) Reaction on ApplicationError

[\[SWS\\_DM\\_00393\]](#page-87-0) Retrieving data for [internal](#page-13-14) [DiagnosticDataElement](#page-170-0)s [\[SWS\\_DM\\_00397\]](#page-88-2) Retrieving data for [external](#page-13-14) [DiagnosticDataElement](#page-170-0)s [\[SWS\\_DM\\_00401\]](#page-89-1) Reading Diagnostic Data Identifier on Data Element level

[\[SWS\\_DM\\_00404\]](#page-90-1) Default Service Interface for reading [DiagnosticDataIdentifier](#page-170-1) [\[SWS\\_DM\\_00407\]](#page-90-2) Default Service Interface for writing [DiagnosticDataIdentifier](#page-170-1)

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[\[SWS\\_DM\\_00380\]](#page-42-2) Support for S3 timer [\[SWS\\_DM\\_00381\]](#page-42-3) Session timeout

[\[SWS\\_DM\\_00360\]](#page-45-4) EcuReset positive response processing after reset

[\[SWS\\_DM\\_00362\]](#page-53-4) Checking Supported Subfunction for CompareKey

[\[SWS\\_DM\\_00365\]](#page-41-3) Suppression of positive response in accordance to ISO 14229-1[\[1\]](#page-13-2)

[\[SWS\\_DM\\_00370\]](#page-50-5) Support of UDS service ReadDTCInformation, Subfunction 0x06 [\[SWS\\_DM\\_00371\]](#page-51-4) Support of UDS service ReadDTCInformation, Subfunction 0x14 [\[SWS\\_DM\\_00372\]](#page-51-5) Support of UDS service ReadDTCInformation, Subfunction 0x17 [\[SWS\\_DM\\_00373\]](#page-51-6) Support of UDS service ReadDTCInformation, Subfunction 0x18 [\[SWS\\_DM\\_00374\]](#page-51-7) Support of UDS service ReadDTCInformation, Subfunction 0x19

Suppression of negative response for functional requests in accordance to

[\[SWS\\_DM\\_00338\]](#page-92-9)

[\[SWS\\_DM\\_00366\]](#page-41-4)

[\[SWS\\_DM\\_00384\]](#page-106-9)

4

**Table B.8: Changed Traceables in 18-10**

**Number Heading**

<span id="page-221-0"></span>**B.3.3 Deleted Traceables in 18-10**

[SWS\_DM\_00001] SRS Diagnostics

[SWS\_DM\_00066] Monitor initialization

[SWS\_DM\_00166] Trigger to process event status

[SWS\_DM\_00183] Wildcards per attribute [SWS\_DM\_00184] Protocol Match Search

[SWS\_DM\_00295] meta info map vendor type

[SWS\_DM\_00185] No Match

222 of 223

[SWS\_DM\_00180] Provide Protocol Priority Configurability

[SWS\_DM\_00274] Definition of an active diagnostic protocol

[SWS\_DM\_00282] Handling of non-/active diagnostic conversations

[SWS\_DM\_00182] Identification of a protocol for Priority Assignment

**Number Heading**

[\[SWS\\_DM\\_00420\]](#page-30-3) Instantiation of Diagnostic Server

[\[SWS\\_DM\\_00434\]](#page-29-4) Providing the [PowerMode](#page-12-9) in DoIP protocol messages

[SWS\_DM\_00012] DoIP configurable source address identification

[SWS\_DM\_00043] Request refusal in case of no resources

[SWS\_DM\_00045] Ignore ISO same resource access check [SWS\_DM\_00048] Request refusal in case of no resources

[SWS\_DM\_00041] Behavior according to ISO Multiple client handling flow

[SWS\_DM\_00044] Request refusal in case of non-default session active

[SWS\_DM\_00051] Cancellation of Active Protocol with lower priority [SWS\_DM\_00052] Selection between multiple cancellation candidates

[SWS\_DM\_00105] Configurable Manufacturer Permission Check Services [SWS\_DM\_00107] Configurable Supplier Permission Check Services [SWS\_DM\_00118] Event specific configuration to allow clearing of a DTC [SWS\_DM\_00119] Init value for events with clear allowed information

[SWS\_DM\_00125] Linking between event clear allowed and clearing a DTC [SWS\_DM\_00161] Negative response on not supported GroupOfDTC parameter

[SWS\_DM\_00258] Cancellation of Active Protocol in non-default session [SWS\_DM\_00259] Completion of already Active Protocols in default session

[SWS\_DM\_00281] Cancellation of active DiagnosticConversation in Non-Default Session

5

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[SWS\_DM\_00120] Description of application interface to control the clear event behavior

4

[SWS\_DM\_00320] UdsTransportProtocolHandler UdsTransportProtocolMgr member

[SWS\_DM\_00324] UdsTransportProtocolHandler UdsTransportProtocolHandlerID member

**Number Heading**

[SWS\_DM\_00316] Header file

[SWS\_DM\_00335] Header file

[SWS\_DM\_00339] ByteVector vendor type

[SWS\_DM\_00410] Check session permission [SWS\_DM\_00411] Check security level permission [SWS\_DM\_CONSTR\_00207] Required VINDataIdentifier

<span id="page-222-0"></span>**B.3.4 Added Constraints in 18-10**

<span id="page-222-1"></span>**B.3.5 Changed Constraints in 18-10**

<span id="page-222-2"></span>**B.3.6 Deleted Constraints in 18-10**

none

none

none

223 of 223

[SWS\_DM\_00305] Const UdsMessage Pointer vendor type

[SWS\_DM\_00317] UdsTransportProtocolHandler constructor [SWS\_DM\_00318] UdsTransportProtocolHandler destructor

[SWS\_DM\_00334] UdsTransportProtocolMgr may be an abstract class

[SWS\_DM\_00402] Reading Diagnostic Data Identifier by DataIdentifier interface

[SWS\_DM\_00405] Writing Diagnostic Data Identifier by DataIdentifier interface

[SWS\_DM\_00403] Reading Diagnostic Data Identifier by GenericUDSService interface

[SWS\_DM\_00406] Writing Diagnostic Data Identifier by GenericUDSService interface

**Table B.9: Deleted Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 723: AUTOSAR\_SWS\_Diagnostics

[SWS\_DM\_00308] Global Channel Identifier type

[SWS\_DM\_00321] constructor member initialization

[SWS\_DM\_00328] UdsMessage Pointer vendor type