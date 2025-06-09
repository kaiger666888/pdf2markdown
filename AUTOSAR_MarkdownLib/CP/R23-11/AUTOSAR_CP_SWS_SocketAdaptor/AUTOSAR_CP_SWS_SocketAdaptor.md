• Added [SoAdSocketIpAddrAssign](#page-117-0)[mentChgNotifUpperLayerRef](#page-117-0).

• Removed module prefix from security

• Improved nPdu transmit requirements

• Improved TCP stream handling.

• Improved [SoAd\\_TcpIpEvent](#page-78-0)() requirement [\[SWS\\_SoAd\\_00688\]](#page-25-0).

• Improved nPdu requirements [\[SWS\\_SoAd\\_00691\]](#page-30-0) and [\[SWS\\_SoAd\\_00735\]](#page-30-1).

• Added NA infix to "not applicable"

requirement [\[SWS\\_SoAd\\_NA\\_00296\]](#page-142-0).

[\[SWS\\_SoAd\\_00734\]](#page-29-0) and [\[SWS\\_SoAd\\_00747\]](#page-29-1).

• Resolved contradiction in [\[SWS\\_SoAd\\_00683\]](#page-31-0).

• Added ACL support.

events.

**Document Title** Specification of Socket Adaptor

**Document Change History**

5

1 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 416

• Introduced config parameter

[tification](#page-116-0)

handling.

• Introduced

protocol header.

Sd service

published

TLS (DRAFT)

requirements

5

2 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

• Editorial changes

editorial changes

• Rollout of Runtime Errors

[SoAdSocketSoConModeChgBswMNo-](#page-116-0)

• Added limitations for SomeIP protocol

• Introduced config parameter [SoAd-](#page-127-0)

• Introduced config parameter [SoAd-](#page-124-0)[SocketTcpAutoConnectTimeout](#page-124-0)

[SoAd\\_IsConnectionReady](#page-73-0)() to retrieve connection status from TcpIp

• Introduction of Security Event reporting

• Added limitations for checking SomeIP

• Support for selectable PDU reception paths for multiple instances of the same

• Changed Document Status from Final to

• Introduction of Transport Layer Security -

• minor corrections / clarifications /

• Clarifications and corrections of

• Added state switch in context of [SoAd\\_ReleaseRemoteAddr](#page-68-0)()

[SocketTcpRetransmissionTimeout](#page-127-0)

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

• Support for decoupled data transmission

• Introduction of reliable TxConfirmations

• editorial Clarifications and corrections of

• Support for Service Migration of Service Discovery Clients (SpecificRoutingGroup

• [SoAd\\_RequestIpAddrAssignment](#page-58-0)

• Clarifications and corrections of requirements and sequence charts

• Clarifications and corrections of requirements and sequence charts

• Clarifications and corrections of requirements and sequence charts

• Removed chapter(s) on change

• APIs for SWS TCP/IP module interaction

• Functionality to trigger IPdus for sending

• TP API: NotifResultType replaced by

• TP API: Harmonization of ChangeParameter function

• Optimization for Client/Server

• Clarifications and corrections of

• Introduction of IPv6 for in-vehicle

communication

requirements

requirements

• Editorial changes

communication

Handling)

API extension

• Editorial changes

• Editorial changes

documentation

added/updated

has been added

• DoIP functionality removed

Std\_ReturnType

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

5

3 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• Rectify inconsistencies in synchronicity

and reentrancy

• Adjust parameter multiplicity

• New traceability mechanism

• Allow for Post-Build Configuration

• API for IP address change notification

• Allow full handling of TCP connections

• ComStack Harmonization.

4

Administration • Initial Release Revision

4 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-15-0) 16

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-17-0) 18

6 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[7.1 Socket Connections](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Socket Connection Open](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.1.2 Socket Connection Close](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [7.1.3 Socket Connection Open/Close Sequence Remarks](#page-26-0) . . . . . 27 [7.1.4 Notifications](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.5 Connection Status](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2 PDU Transmission](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.1 PDU Transmission via IF-API](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [7.2.2 PDU Transmission via IF-API and nPduUdpTxBuffer](#page-29-2) . . . . . 30 [7.2.3 PDU Transmission via IfRoutingGroupTransmit API](#page-31-1) . . . . . 32 [7.2.4 PDU Transmission via TP-API](#page-32-0) . . . . . . . . . . . . . . . . . 33 [7.3 PDU Header option](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.4 PDU Reception](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.4.1 PDU Reception via IF-API](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [7.4.2 PDU Reception via TP-API \(PDU Header disabled\)](#page-38-0) . . . . . 39 [7.4.3 PDU Reception via TP-API \(PDU Header enabled\)](#page-39-0) . . . . . . 40 [7.5 Best Match Algorithm](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.6 Message Acceptance Policy](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.7 TP PDU Cancelation](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.8 Disconnection and recovery](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.9 Routing Groups](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.10 PDU fan-out](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.11 Buffer handling](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 AUTOSAR TCP/IP Stack](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 Generic Upper Layer](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 File structure](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3.1 Code file structure](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 Version check](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.12 Security Events](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.13 Error Classification](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.13.1 Development Errors](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . 46 [7.13.2 Runtime Errors](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.13.3 Transient Faults](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.13.4 Production Errors](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.13.5 Extended Production Errors](#page-46-3) . . . . . . . . . . . . . . . . . . . 47 [7.14 Version checking](#page-46-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[8 API specification](#page-47-0) 48

7 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[8.1 Imported types](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2 Type definitions](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.1 SoAd\\_SoConIdType](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.2 SoAd\\_SoConModeType](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [8.2.3 SoAd\\_RoutingGroupIdType](#page-48-1) . . . . . . . . . . . . . . . . . . . 49 [8.2.4 SoAd\\_ConfigType](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.2.5 SoAd\\_MeasurementIdxType](#page-49-1) . . . . . . . . . . . . . . . . . . 50 [8.3 Function definitions](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.1 General](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.1.1 SoAd\\_GetVersionInfo](#page-50-2) . . . . . . . . . . . . . . . . . 51 [8.3.1.2 SoAd\\_Init](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.2 Normal Operation](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.2.1 SoAd\\_IfTransmit](#page-51-1) . . . . . . . . . . . . . . . . . . . . 52 [8.3.2.2 SoAd\\_IfRoutingGroupTransmit](#page-52-0) . . . . . . . . . . . . 53 [8.3.2.3 SoAd\\_IfSpecificRoutingGroupTransmit](#page-52-1) . . . . . . . . 53 [8.3.2.4 SoAd\\_TpTransmit](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [8.3.3 Transmit/Receive Cancelation API](#page-54-0) . . . . . . . . . . . . . . . 55 [8.3.3.1 SoAd\\_TpCancelTransmit](#page-54-1) . . . . . . . . . . . . . . . 55 [8.3.3.2 SoAd\\_TpCancelReceive](#page-55-0) . . . . . . . . . . . . . . . . 56 [8.3.4 Information and Control API](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [8.3.4.1 SoAd\\_GetSoConId](#page-55-2) . . . . . . . . . . . . . . . . . . . 56 [8.3.4.2 SoAd\\_OpenSoCon](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [8.3.4.3 SoAd\\_CloseSoCon](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [8.3.4.4 SoAd\\_GetSoConMode](#page-58-1) . . . . . . . . . . . . . . . . . 59 [8.3.4.5 SoAd\\_RequestIpAddrAssignment](#page-58-2) . . . . . . . . . . . 59 [8.3.4.6 SoAd\\_ReleaseIpAddrAssignment](#page-59-0) . . . . . . . . . . . 60 [8.3.4.7 SoAd\\_GetLocalAddr](#page-60-0) . . . . . . . . . . . . . . . . . . 61 [8.3.4.8 SoAd\\_GetPhysAddr](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [8.3.4.9 SoAd\\_GetRemoteAddr](#page-61-1) . . . . . . . . . . . . . . . . . 62 [8.3.4.10 SoAd\\_EnableRouting](#page-62-0) . . . . . . . . . . . . . . . . . 63 [8.3.4.11 SoAd\\_EnableSpecificRouting](#page-63-0) . . . . . . . . . . . . . 64 [8.3.4.12 SoAd\\_DisableRouting](#page-64-0) . . . . . . . . . . . . . . . . . 65 [8.3.4.13 SoAd\\_DisableSpecificRouting](#page-65-0) . . . . . . . . . . . . . 66 [8.3.4.14 SoAd\\_SetRemoteAddr](#page-65-1) . . . . . . . . . . . . . . . . . 66 [8.3.4.15 SoAd\\_SetUniqueRemoteAddr](#page-67-0) . . . . . . . . . . . . . 68 [8.3.4.16 SoAd\\_ReleaseRemoteAddr](#page-68-1) . . . . . . . . . . . . . . 69

[8.3.4.17 SoAd\\_TpChangeParameter](#page-69-0) . . . . . . . . . . . . . . 70 [8.3.4.18 SoAd\\_ReadDhcpHostNameOption](#page-69-1) . . . . . . . . . . 70 [8.3.4.19 SoAd\\_WriteDhcpHostNameOption](#page-70-0) . . . . . . . . . . 71 [8.3.4.20 SoAd\\_GetAndResetMeasurementData](#page-72-0) . . . . . . . . 73 [8.3.4.21 SoAd\\_IsConnectionReady](#page-73-1) . . . . . . . . . . . . . . . 74

[8.4 Callback notifications](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.4.1 SoAd\\_RxIndication](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . 75 [8.4.2 SoAd\\_CopyTxData](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . 76 [8.4.3 SoAd\\_TxConfirmation](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . 76 [8.4.4 SoAd\\_TcpAccepted](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . 77 [8.4.5 SoAd\\_TcpConnected](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . 78 [8.4.6 SoAd\\_TcpIpEvent](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.4.7 SoAd\\_LocalIpAddrAssignmentChg](#page-78-2) . . . . . . . . . . . . . . . 79 [8.5 Scheduled functions](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.5.1 Terms and definitions](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . 80 [8.5.2 SoAd\\_MainFunction](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . 80 [8.6 Expected interfaces](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.6.1 Mandatory interfaces](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . 81 [8.6.2 Optional interfaces](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.6.3 Configurable interfaces](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [8.6.3.1 <Up>\\_\[SoAd\]\[If\]RxIndication](#page-82-1) . . . . . . . . . . . . . 83 [8.6.3.2 <Up>\\_\[SoAd\]\[If\]TriggerTransmit](#page-83-0) . . . . . . . . . . . . 84 [8.6.3.3 <Up>\\_\[SoAd\]\[If\]TxConfirmation](#page-84-0) . . . . . . . . . . . . 85 [8.6.3.4 <Up>\\_\[SoAd\]\[Tp\]StartOfReception](#page-84-1) . . . . . . . . . . 85 [8.6.3.5 <Up>\\_\[SoAd\]\[Tp\]CopyRxData](#page-85-0) . . . . . . . . . . . . . 86 [8.6.3.6 <Up>\\_\[SoAd\]\[Tp\]RxIndication](#page-86-0) . . . . . . . . . . . . . 87 [8.6.3.7 <Up>\\_\[SoAd\]\[Tp\]CopyTxData](#page-86-1) . . . . . . . . . . . . . 87 [8.6.3.8 <Up>\\_\[SoAd\]\[Tp\]TxConfirmation](#page-87-0) . . . . . . . . . . . 88 [8.6.3.9 <Up>\\_SoConModeChg](#page-88-0) . . . . . . . . . . . . . . . . 89 [8.6.3.10 <Up>\\_LocalIpAddrAssignmentChg](#page-88-1) . . . . . . . . . . 89

[9 Sequence diagrams and Transition Tables](#page-90-0) 91

[10 Configuration specification](#page-100-0) 101

8 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[10.1 How to read this chapter](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [10.2 Containers and configuration parameters](#page-100-2) . . . . . . . . . . . . . . . . . 101 [10.2.1 SoAd](#page-100-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [10.2.2 SoAdBswModules](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.2.3 SoAdGeneral](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[9.1 Address - Assignment](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.2 Socket Connection Setup - UDP](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . 92 [9.3 Socket Connection Setup - TCP](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . 93 [9.4 Reception - Upper Layer If API](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . 95 [9.5 Reception - Upper Layer TP API](#page-95-0) . . . . . . . . . . . . . . . . . . . . . 96 [9.6 Transmission - Upper Layer If API - TCP](#page-97-0) . . . . . . . . . . . . . . . . . 98 [9.7 Transmission - Upper Layer If API - UDP](#page-98-0) . . . . . . . . . . . . . . . . . 99 [9.8 Transmission - Upper Layer TP API](#page-99-0) . . . . . . . . . . . . . . . . . . . . 100

[10.2.4 SoAdSecurityEventRefs](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110 [10.2.5 SoAdConfig](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [10.2.6 SoAdSocketConnectionGroup](#page-112-0) . . . . . . . . . . . . . . . . . 113 [10.2.7 SoAdSocketConnection](#page-120-0) . . . . . . . . . . . . . . . . . . . . . 121 [10.2.8 SoAdSocketProtocol](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . 122 [10.2.9 SoAdSocketUdp](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.2.10 SoAdSocketTcp](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.11 SoAdSocketRemoteAddress](#page-131-0) . . . . . . . . . . . . . . . . . . 132 [10.2.12 SoAdSocketRoute](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . 133 [10.2.13 SoAdSocketRouteDest](#page-134-0) . . . . . . . . . . . . . . . . . . . . . 135 [10.2.14 SoAdPduRoute](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . 136 [10.2.15 SoAdPduRouteDest](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.16 SoAdRoutingGroup](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . 141 [10.3 Published Information](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 142

[A Not applicable requirements](#page-142-1) 143

[B Change history of AUTOSAR traceable items](#page-143-0) 144

9 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[lease R23-11](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [B.1.1 Added Specification Items in R23-11](#page-143-2) . . . . . . . . . . . . . . 144 [B.1.2 Changed Specification Items in R23-11](#page-143-3) . . . . . . . . . . . . 144 [B.1.3 Deleted Specification Items in R23-11](#page-143-4) . . . . . . . . . . . . . 144

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-143-1)

<span id="page-9-0"></span>**1 Introduction and functional overview**

Basic Software module Socket Adaptor (SoAd).

AUTOSAR R4.0.3 and AUTOSAR R4.1.1.

mented here.

This document specifies the functionality, API and the configuration of the AUTOSAR

The TCP/IP concept of data transmission, particularly using Ethernet as the physical layer, has been established as a de-facto standard in the computing and telecommunication environments. The addressing of applications, logical addressing of end points and physical addressing are all covered in a layered suite of protocols and number assignments. Dynamic configuration and routing are at the core of the concepts imple-

AUTOSAR follows a concept of static communication relations pre-determined at compile time and rigid during run-time. The data transmitted is considered just as pre-

The Socket Adaptor module aims at bridging the gap between these two concepts. By establishing a pre-determined configuration that includes the information required for AUTOSAR and leaving some items open to be updated during run-time the conflicting concepts are leveraged. Furthermore the SoAd decouples the call-back based software architecture from the socket based communication handling in the TCP/IP world.

The main purpose of the SoAd module is to create an interface between an AUTOSAR communication service module using PDUs (e.g. PDU Router) and a socket based TCP/IP stack. It will map I-PDU IDs to socket connections and vice versa. The TCP/IP protocol stack is specified in TcpIp SWS as shown in Figure 1. The internal functional

The SoAd Module, and thereby the Ethernet communication stack, was first introduced in AUTOSAR R4.0.1, some major conceptual changes have been applied between

10 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

structure of the TCP/IP stack is shown schematically for information purposes.

determined as the source and sink that it needs to travel from and to.

**Figure 1.1: Extended AUTOSAR Communication Stack.**

11 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-12-3) AUTOSAR glossary].

DHCPv4 Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMPv4 Internet Control Message Protocol

IETF Internet Engineering Task Force

IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 NDP Neighbor Discovery Protocol

TCP Transmission Control Protocol

UdpNm AUTOSAR UDP Network Management

TLS Transport Layer Security TP Transport Protocol UDP User Datagram Protocol

DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol Version 6

ICMPv6 Internet Control Message Protocol for Internet Protocol Version 6

TCP/IP A family of communication protocols used in computer networks

AUTOSAR Connector The SoAd serves as a (De)Multiplexer between different PDU sources/suppliers and the

[SoAdSocketProtocol](#page-121-2) contains a SoAdSocketTcp subcontainer).

[SoAdSocketProtocol](#page-121-2) contains a SoAdSocketUdp subcontainer).

12 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TCP socket connection A socket connection which uses TCP as transport protocol (choice container

UDP socket connection A socket connection which uses UDP as transport protocol (choice container

IF-PDU An IF-PDU is a PDU which is sent/received via the IF-API of the SoAd TP-PDU An TP-PDU is a PDU which is send/received via the TP-API of the SoAd

TCP/IP stack as well as between the TCP/IP stack and different PDU sinks/consumers. The term AUTOSAR connector refers to a source/supplier or sink/consumer of a PDU.

ARP Address Resolution Protocol DEM Diagnostic Event Manager DET Default Error Tracer

HTTP HyperText Transfer Protocol

**Abbreviation / Acronym: Description:**

DoIP Diagnostics over IP

IP Internet Protocol

Sd Service Discovery

**Term: Description:**

The glossary below includes acronyms and abbreviations relevant to the SoAd module

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-12-5"></span>[3] SOME/IP Protocol Specification

<span id="page-12-6"></span>[4] Specification of PDU Router

<span id="page-12-8"></span>[6] Specification of Module XCP AUTOSAR\_CP\_SWS\_XCP

<span id="page-12-9"></span>[7] Specification of Service Discovery

<span id="page-12-10"></span>[8] Specification of Diagnostic over IP

<https://rfc-editor.org/rfc/rfc4702.txt>

General], which is also valid for Socket Adaptor.

quired specification for Socket Adaptor.

Domain Name (FQDN) Option <https://rfc-editor.org/rfc/rfc4704.txt>

Name (FQDN) Option

<span id="page-12-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-12-7"></span>[5] Specification of UDP Network Management

AUTOSAR\_CP\_SWS\_ServiceDiscovery

AUTOSAR\_CP\_SWS\_DiagnosticOverIP

AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-12-11"></span>[9] The Dynamic Host Configuration Protocol (DHCP) Client Fully Qualified Domain

<span id="page-12-12"></span>[10] The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-12-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-12-4"></span>[2] General Specification of Basic Software Modules

<span id="page-12-3"></span>[1] Glossary

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-0"></span>**4 Constraints and assumptions**

scheme is included in this specification as an option.

responsible for managing the used port numbers.

The transmission of data using TCP/IP over Ethernet requires about 60 bytes of header information. This implies that for small messages the header overhead may reach an

To avoid further protocol overhead, the use of a single socket connection per PDU is described here. However, this solution is very resource intensive, particularly if many small PDUs are to be transmitted. One solution described here as an option is to add a small PDU header, containing an ID and length information. This enables transmission of multiple PDUs via one socket connection. Additionally, a resource conservation

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementers responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

SOME/IP Protocol Specification [\[3\]](#page-12-5) specifies to check Protocol Version prior to the check of Service ID and Method ID to be valid. SoAd does not check Protocol Version. Independent of future version It will always interpret the first 4 bytes as message ID

SOME/IP Protocol Specification [\[3\]](#page-12-5) specifies to check Interface Version prior to the check of Method ID to be valid. SoAd does not check Interface Version. SoAd performs routing to configured Message IDs independent of the contained Interface Version on

SOME/IP Protocol Specification [\[3\]](#page-12-5) specifies to check Service ID and Method ID to be

SoAd checks the SOME/IP message ID (header ID in this document) which is a combination of service ID and method ID. If the ID is not valid the module is not capable to respond with corresponding error codes. Instead, runtime error

SOME/IP Protocol Specification [\[3\]](#page-12-5) specifies with [PRS\_SOMEIP\_00535] that all Transport Protocol Bindings shall support transporting more than one SOME/IP message in a Transport Layer PDU. In case of TCP this requirement is out of SoAd scope since the message packing and transportation over a TCP stream can not be influenced by SoAd. In case of UDP collecting of SOME/IP message is limited to IF API only. According to [\[SWS\\_SoAd\\_00553\]](#page-32-1) a SOME/IP message will be retrieved from

14 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

This specification does not prescribe a certain physical layer or data rate.

(header ID in this document) and the second 4 bytes as payload length.

valid. Invalid IDs shall be responded with corresponding error codes.

<span id="page-13-1"></span>**4.1 Limitations**

unacceptably high percentage.

dedicated routing paths.

SOAD\_E\_INV\_PDUHEADER\_ID is raised.

upper layer via TP API and immediately sent over UDP. Packing of messages is not

15 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

foreseen and not supported in this case.

<span id="page-14-0"></span>**4.2 Applicability to car domains**

No restrictions.

<span id="page-15-0"></span>**5 Dependencies to other modules**

modules and how other modules will call the SoAd.

possible upper layer modules of the TcpIp module.

• PDU Router (PduR) [\[4\]](#page-12-6): IF-PDU and TP-PDU API

• XCP on Ethernet (Xcp) [\[6\]](#page-12-8) : IF-PDU API

• UDP Network Management (UdpNm) [\[5\]](#page-12-7): IF-PDU API

• Service Discovery (Sd) [\[7\]](#page-12-9): IF-PDU API, Control API [8.3.4](#page-55-1)

<span id="page-15-1"></span>**5.1 AUTOSAR TCP/IP Stack**

<span id="page-15-2"></span>**5.2 Generic Upper Layer**

use.

SoAd services used:

<span id="page-15-3"></span>**5.3 File structure**

<span id="page-15-4"></span>**5.3.1 Code file structure**

<span id="page-15-5"></span>**5.4 Version check**

This section outlines relations between the SoAd and related AUTOSAR basic software modules. It contains brief descriptions of the services required by the SoAd from other

The TcpIp module implements the main protocols of the TCP/IP protocol family (TCP, UDP, TLS, IPv4, ARP, ICMP, DHCP, IPv6, NDP, ICMPv6, DHCPv6) and provides dynamic, socket based communication via Ethernet. The SoAd module is one of the

The SoAd module provides a generic upper layer support, i.e. the SoAd offers its services to any upper layer which conforms to the SoAd generic upper layer API/configuration. Each upper layer of the SoAd may specify which kind of service it wants to

In the AUTOSAR architecture a number of SoAd upper layer modules are already defined. The following list specifies these module and provides a rough description of the

• Diagnostics over IP (DoIP) [\[8\]](#page-12-10): IF-PDU and TP-PDU API, Control API [8.3.4](#page-55-1)

For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral [\[2\]](#page-12-4).

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral [\[2\]](#page-12-4).

16 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[\[SWS\\_SoAd\\_00765\]](#page-19-0) [\[SWS\\_SoAd\\_00766\]](#page-19-1)

[\[SWS\\_SoAd\\_00532\]](#page-66-0) [\[SWS\\_SoAd\\_00694\]](#page-42-2) [\[SWS\\_SoAd\\_00695\]](#page-42-3) [\[SWS\\_SoAd\\_00742\]](#page-42-4) [\[SWS\\_SoAd\\_00743\]](#page-18-1) [\[SWS\\_SoAd\\_00745\]](#page-68-3) [\[SWS\\_SoAd\\_00746\]](#page-68-4) [\[SWS\\_SoAd\\_00762\]](#page-43-1)

[\[SWS\\_SoAd\\_00546\]](#page-29-3) [\[SWS\\_SoAd\\_00547\]](#page-29-4) [\[SWS\\_SoAd\\_00548\]](#page-30-2) [\[SWS\\_SoAd\\_00549\]](#page-30-3) [\[SWS\\_SoAd\\_00550\]](#page-31-2) [\[SWS\\_SoAd\\_00683\]](#page-31-0) [\[SWS\\_SoAd\\_00684\]](#page-31-3) [\[SWS\\_SoAd\\_00685\]](#page-30-4) [\[SWS\\_SoAd\\_00690\]](#page-30-5) [\[SWS\\_SoAd\\_00691\]](#page-30-0) [\[SWS\\_SoAd\\_00696\]](#page-30-6) [\[SWS\\_SoAd\\_00697\]](#page-31-4) [\[SWS\\_SoAd\\_00734\]](#page-29-0) [\[SWS\\_SoAd\\_00735\]](#page-30-1) [\[SWS\\_SoAd\\_00736\]](#page-30-7) [\[SWS\\_SoAd\\_00747\]](#page-29-1)

[\[SWS\\_SoAd\\_00738\]](#page-28-1) [\[SWS\\_SoAd\\_00739\]](#page-28-2)

[\[SWS\\_SoAd\\_00748\]](#page-72-1) [\[SWS\\_SoAd\\_00749\]](#page-72-2) [\[SWS\\_SoAd\\_00750\]](#page-72-3) [\[SWS\\_SoAd\\_00751\]](#page-72-4) [\[SWS\\_SoAd\\_00752\]](#page-72-5) [\[SWS\\_SoAd\\_00753\]](#page-72-6) [\[SWS\\_SoAd\\_00754\]](#page-73-2) [\[SWS\\_SoAd\\_00755\]](#page-73-3) [\[SWS\\_SoAd\\_00756\]](#page-73-4) [\[SWS\\_SoAd\\_00757\]](#page-72-7)

[\[SWS\\_SoAd\\_00774\]](#page-37-5) [\[SWS\\_SoAd\\_00775\]](#page-37-6)

[\[SWS\\_SoAd\\_00741\]](#page-27-3)

[\[SWS\\_SoAd\\_00740\]](#page-37-1)

[\[SWS\\_SoAd\\_00758\]](#page-37-2)

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-2"></span>**[SRS\_Eth\_00017]** TCP shall be implemented according to IETF RFC 793

<span id="page-16-3"></span>**[SRS\_Eth\_00058]** SoAd shall support generic upper layers

<span id="page-16-1"></span>**[SRS\_Eth\_00085]** Robustness aganist the change of

<span id="page-16-5"></span>**[SRS\_Eth\_00116]** The Socket Adaptor shall implement

<span id="page-16-4"></span>**[SRS\_Eth\_00124]** The SoAd shall implement

nodes

<span id="page-16-6"></span>**[SRS\_Eth\_00131]** The SoAd shall support access to

logical addresses

a mechanism to transmit multiple PDUs within the same UDP datagram

mechanisms to share the same PDU pair for the reception from and transmission to multiple remote

<span id="page-16-7"></span>**[SRS\_Eth\_00163]** Method Call Request Check [\[SWS\\_SoAd\\_00772\]](#page-37-3) [\[SWS\\_SoAd\\_00773\]](#page-37-4)

**Table 6.1: RequirementsTracing**

17 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

measurement counter values

**Requirement Description Satisfied by**

<span id="page-16-9"></span><span id="page-16-8"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_SoAd\\_00763\]](#page-45-3) [\[SWS\\_SoAd\\_00764\]](#page-45-4) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_SoAd\\_00732\]](#page-51-2) [\[SWS\\_SoAd\\_00744\]](#page-68-2)

<span id="page-17-0"></span>**7 Functional specification**

Order (Endianness) within a PDU.

<span id="page-17-1"></span>**7.1 Socket Connections**

order and completeness.

The SoAd enables PDU-based communication via the TCP/IP network. Therefore AU-TOSAR I-PDUs are mapped to socket connections which are configured and maintained by SoAd. To use a socket connection for more than one I-PDU a SoAd PDU Header can optionally be added in front of each I-PDU. A message acceptance policy is specified to define which TCP connections and UDP datagrams from remote nodes are accepted. Socket connections can be opened automatically or manually via a request from the upper layer. For disconnection and recovery of a socket connection a policy is defined. An upper layer of the SoAd can use the IF-API as well as the TP-API for transmission and reception of PDUs.To selectively enable/disable the routing of PDUs from or to socket connections PDU routing groups are defined and can be controlled by the upper layer of the SoAd. An IF-PDU can also be forwarded to multiple socket connections or a message received from a socket connection can be forwarded as different IF-PDUs to the same or different upper layers of the SoAd (PDU Fan-out).

Note: The SoAd Module does not provide any means for adaption of the Bit- or Byte-

The TCP/IP communication is based on internet sockets. An internet socket is the endpoint of a communication link which is identified by the tuple IP address and port. Depending on the transport protocol sockets are separated in UDP sockets for connection-less communication via the User Datagram Protocol (UDP) and TCP sockets for connection-oriented communication via the Transmission Control Protocol (TCP). TCP is based on point-to-point communication relations. A broadcast or multicast is not possible in TCP. TCP requires for one party to establish the connection and for the other to accept the incoming request. Two stations may establish multiple connections with each other, each will be handled by a different socket and need to differ at least in one of the port numbers used. In TCP all messages sent from a source to a sink are considered a continuous stream of consecutive bytes with preserved order. An acknowledgement scheme is in place to preserve the byte order spanning all messages. Messages are retransmitted by the source if the sink does not acknowledge reception within a certain time. TCP ensures data integrity (using checksums), byte

For the abstraction of the TCP/IP communication SoAd defines socket connections. A SoAd socket connection specifies a connection between a local socket (i.e. local address identifier and local port) and a remote socket (i.e. remote IP address and port), as well as connection parameters like transport protocol, usage of the SoAd PDU Header, buffer requirements, connection setup, transport protocol related parameters and so on. Each socket connection can be identified by a unique identifier (SoConId). For the simultaneous support of multiple communication partners per local socket, socket

18 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

connections with identical connection parameters can be grouped to socket connection

**[SWS\_SoAd\_00588]** dSoAd shall store a request to open or close a socket connection when called with [SoAd\\_OpenSoCon](#page-56-1)() and [SoAd\\_CloseSoCon](#page-57-1)() respectively, but handle the request only in the [SoAd\\_MainFunction](#page-79-3)() respecting the connection setup

<span id="page-18-1"></span>**[SWS\_SoAd\_00743]** dSoAd shall lock the remote address during the following situa-

6. pending transmissions initiated via [SoAd\\_IfRoutingGroupTransmit](#page-52-2)() or

**[SWS\_SoAd\_00589]** dIn the [SoAd\\_MainFunction](#page-79-3)(), SoAd shall try to open each

2. Open is either (a) explicitly requested by a previous [SoAd\\_OpenSoCon](#page-56-1)() call which has not been revoked by a following [SoAd\\_CloseSoCon](#page-57-1)() call or (b) im-

3. remote address is set (either specified by configuration or set via the function

4. local IP address is assigned, i.e. [SoAd\\_LocalIpAddrAssign](#page-78-3)[mentChg](#page-78-3)() has been called with the related LocalAddrId and

<span id="page-18-2"></span>**[SWS\_SoAd\_00590]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-79-3)[Function](#page-79-3)() to open either a UDP socket connection which is part of a socket connection group containing a single socket connection (i.e. there is only one socket connection in the socket connection group configuration container) or a TCP socket

19 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

plicitly requested when [SoAdSocketAutomaticSoConSetup](#page-113-0) is TRUE

A locked remote address can't be modified by upper layers.c*[\(SRS\\_Eth\\_00085\)](#page-16-1)*

1. TCP socket connections not in state SOAD\_SOCON\_OFFLINE,

groups.

tions:

c*()*

and shutdown policy.c*()*

2. active receptions,

4. active transmissions,

<span id="page-18-0"></span>**7.1.1 Socket Connection Open**

[SoAd\\_SetRemoteAddr](#page-65-2)())

3. pending receptions of TP-PDUs,

5. pending transmissions of the nPdu feature,

[SoAd\\_IfSpecificRoutingGroupTransmit](#page-52-3)().

socket connection which fulfills all of the following criterias:

TCPIP\_IPADDR\_STATE\_ASSIGNED as State.

connection with [SoAdSocketTcpInitiate](#page-125-0) set to TRUE:

1. No TcpIp socket is assigned to the socket connection

1. Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the TcpIp\_DomainType implicitly specified by [SoAdSocketLocalAddress-](#page-117-1)

3. Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by [SoAdSocketLocalAddressRef](#page-117-1) and local

4. In case of a TCP socket initiate the TCP connection by calling

<span id="page-19-0"></span>**[SWS\_SoAd\_00765]** dIf [SoAdSocketTcpAutoConnectTimeout](#page-124-0) has been configured for that socket connection to a value > 0 SoAd shall repeat the invocation stated in [\[SWS\\_SoAd\\_00590\]](#page-18-2) bullet (4) only for the time specified in [SoAdSocketTcpAuto-](#page-124-0)

<span id="page-19-1"></span>**[SWS\_SoAd\_00766]** dIf [SoAdSocketTcpAutoConnectTimeout](#page-124-0) has elapsed for that socket connection and the socket connection has not yet reached

Note: Socket connections with elapsed [SoAdSocketTcpAutoConnectTimeout](#page-124-0) will

**[SWS\_SoAd\_00638]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-79-3)[Function](#page-79-3)() to open a TCP socket connection with [SoAdSocketTcpInitiate](#page-125-0) set to

(a) Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the TcpIp\_DomainType implicitly specified by [SoAdSocketLocal-](#page-117-1)[AddressRef](#page-117-1), and the protocol type specified by [SoAdSocketProtocol](#page-121-2).

(b) Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-20-0).

(c) Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by [SoAdSocketLocalAddressRef](#page-117-1)

20 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

1. the runtime error SOAD\_E\_TCP\_AUTOCONNECT\_FAILED shall be raised.

2. the socket connection shall close related TcpIp socket.

3. the socket connection shall be put into SOAD\_SOCON\_OFFLINE.

4. the socket connection shall stay in SOAD\_SOCON\_OFFLINE.

1. In case no Listen-Socket is assigned to the socket connection:

and local port specified by [SoAdSocketLocalPort](#page-115-0).

(d) Assign the Listen-Socket to the socket connection group

[Ref](#page-117-1), and the protocol type specified by [SoAdSocketProtocol](#page-121-2).

port specified by [SoAdSocketLocalPort](#page-115-0).

TcpIp\_TcpConnect().

[ConnectTimeout](#page-124-0).c*[\(SRS\\_Eth\\_00017\)](#page-16-2)*

become inactive until module is reset.

SOAD\_SOCON\_ONLINE, then

c*[\(SRS\\_Eth\\_00017\)](#page-16-2)*

FALSE:

c*()*

2. Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-20-0).

(e) Activate the socket connection to accept connections from remote nodes

(a) Activate the socket connection to accept connections from remote nodes

Note: all socket connections of a TCP socket connection group (and [SoAdSock](#page-125-0)[etTcpInitiate](#page-125-0) set to FALSE) share one TcpIp socket for incoming connection requests ("Listen-Socket"), but use a separate TcpIp socket created by the TcpIp module and provided via [SoAd\\_TcpAccepted](#page-76-1)() after the connection has been establishment.

**[SWS\_SoAd\_00639]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-79-3)[Function](#page-79-3)() to open a UDP socket connection which is part of a socket connection group containing multiple socket connections (i.e. there is more than one socket con-

(a) Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the domain type implicitly specified by [SoAdSocketLocalAddress-](#page-117-1)

(b) Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-20-0)

(c) Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by [SoAdSocketLocalAddressRef](#page-117-1)

(e) Activate the socket connection for communication via the shared UDP socket

(a) Activate the socket connection for communication via the shared UDP socket

2. In case the UDP socket is already assigned to the socket connection group:

Note: all socket connections of a UDP socket connection group share the same TcpIp

<span id="page-20-0"></span>**[SWS\_SoAd\_00689]** dIn case socket related parameters shall be changed as part of allocating a new socket, SoAd shall change the parameters according to the configuration of the associated socket connection by calling TcpIp\_ChangeParameter() with

21 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

ParameterId and ParameterValue for each related clause as specified below:

[Ref](#page-117-1), and the protocol type specified by [SoAdSocketProtocol](#page-121-2).

nection in the socket connection group configuration container):

1. In case no UDP socket is assigned to the socket connection group:

and local port specified by [SoAdSocketLocalPort](#page-115-0).

(d) Assign the UDP socket to the socket connection group

of the socket connection group

of the socket connection group

nections that are part of the TCP socket connection group

2. In case the Listen-Socket is already assigned to the socket connection:

c*()*

c*()*

socket.

(f) Listen for a remote connection requests on the Listen-Socket by calling TcpIp\_TcpListen() with MaxChannels set to the number of socket con-

1. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_RXWND\_MAX and the value specified by [SoAdSocketTpRxBufferMin](#page-117-2) if the optional parameter is enabled

2. TCPIP\_PARAMID\_FRAMEPRIO and the value specified by [SoAdSocket-](#page-114-0)

3. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_NAGLE and the value 0x01 if the related optional parameter [SoAdSocketTcpNoDelay](#page-127-1) is set to FALSE or 0x00 if

4. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE and the value

5. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_TIME and the value specified by [SoAdSocketTcpKeepAliveTime](#page-127-2) if the optional parameter

6. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_PROBES\_MAX and the value specified by [SoAdSocketTcpKeepAliveProbesMax](#page-126-0) if the op-

7. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_INTERVAL and the value specified by [SoAdSocketTcpKeepAliveInterval](#page-126-1) if the optional pa-

8. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_OPTIONFILTER and the value of TcpIpTcpConfigOptionFilterId specified in TcpIpTcpConfigOptionFilter referenced by [SoAdSocketTCPOptionFilterRef](#page-128-0) if the

9. TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value specified by [SoAdSocket-](#page-115-1)

10. TCPIP\_PARAMID\_FLOWLABEL and the value specified by [SoAdSocket-](#page-114-1)

11. TCPIP\_PARAMID\_DSCP and the value specified by [SoAdSocketDifferenti-](#page-113-1)

12. In case of a UDP socket: TCPIP\_PARAMID\_UDP\_CHECKSUM and the value of

13. In case of a TCP socket: If [SoAdSocketTcpTlsConnection-](#page-129-0)[Ref](#page-129-0) is defined the function shall be called with the parameter ID TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT and the value from this reference as the parameter value to assign a TLS connection to this socket.

14. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_RETRANSMIT\_TIMEOUT and the value specified by [SoAdSocketTcpRetransmissionTimeout](#page-127-0) if the optional parameter is enabled. If [SoAdSocketTcpRetransmissionTimeout](#page-127-0) is configured to INF, SoAd shall use the corresponding value representing INF

22 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[PathMTUEnable](#page-115-1) if the optional parameter is enabled.

[atedServicesField](#page-113-1) if the optional parameter is enabled.

[FlowLabel](#page-114-1) if the optional parameter is enabled.

[SoAdSocketUdpChecksumEnabled](#page-122-0).

[FramePriority](#page-114-0) if the optional parameter is enabled

the parameter is set to TRUE.

tional parameter is enabled

optional parameter is enabled.

rameter is enabled.

from TcpIp module.

is enabled

specified by [SoAdSocketTcpKeepAlive](#page-125-1)

**[SWS\_SoAd\_00591]** dWithin [SoAd\\_MainFunction](#page-79-3)() and after successfully performing the open actions, SoAd shall change the state of the socket connection to SOAD\_SOCON\_ONLINE in case of a UDP socket and either [SoAdSocketUdpLis](#page-122-1)[tenOnly](#page-122-1) is set to TRUE or a remote address is set by a value that does not contain

**[SWS\_SoAd\_00686]** dWithin [SoAd\\_MainFunction](#page-79-3)() and after successfully performing the open actions, SoAd shall change the state of the socket connection to

2. a UDP socket connection that is configured with a remote address containing

<span id="page-22-0"></span>**[SWS\_SoAd\_00592]** dWithin [SoAd\\_RxIndication](#page-74-2)() and before analyzing or forwarding of any message data, SoAd shall (a) overwrite the remote address parts specified with wildcards (e.g. remote IP address set to TCPIP\_IPADDR\_ANY) with the related source address parts of the received message and (b) change the state of the socket connection to SOAD\_SOCON\_ONLINE in case all of the following conditions

1. Current connection state is not SOAD\_SOCON\_ONLINE

1. Current connection state is not SOAD\_SOCON\_ONLINE

3. [SoAdSocketTcpInitiate](#page-125-0) is set to TRUE

[SocketTcpInitiate](#page-125-0) set to FALSE:

4. [SoAdSocketMsgAcceptanceFilterEnabled](#page-115-2) is set to TRUE

6. Received message is accepted according to the message acceptance policy

**[SWS\_SoAd\_00593]** dWithin [SoAd\\_TcpConnected](#page-77-1)() SoAd shall change the state of the socket connection to SOAD\_SOCON\_ONLINE in case all of the following conditions

**[SWS\_SoAd\_00594]** dAt [SoAd\\_TcpAccepted](#page-76-1)(), SoAd shall perform the following actions if the TCP [SoAdSocketConnectionGroup](#page-112-1) related to SocketId has [SoAd-](#page-125-0)

23 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

3. [SoAdSocketUdpListenOnly](#page-122-1) is set to FALSE

5. Remote address is set, but contains wildcards

c*()*

c*()*

are true:

c*()*

c*()*

are true:

2. TCP socket

any wildcards.c*()*

wildcards.

2. UDP socket

SOAD\_SOCON\_RECONNECT in case of

1. a TCP socket connection or

1. choose one of the socket connections using the best match algorithm (see [\[SWS\\_SoAd\\_00680\]](#page-40-1)), and either proceed with the selected socket connection or skip further processing and return with E\_NOT\_OK if no match can be found

2. overwrite the remote address parts specified with wildcards (e.g. remote IP address set to TCPIP\_IPADDR\_ANY) with the related source address parts of the received message if the remote address set for the socket connection contains

3. assign the TcpIp socket used for the established connection and provided as

4. change the state of this socket connection to SOAD\_SOCON\_ONLINE and return

**[SWS\_SoAd\_00636]** dAt [SoAd\\_TcpAccepted](#page-76-1)(), SoAd shall perform the following actions if the TCP [SoAdSocketConnectionGroup](#page-112-1) related to SocketId has both [SoAdSocketTcpInitiate](#page-125-0) and [SoAdSocketMsgAcceptanceFilterEnabled](#page-115-2) set to FALSE and is not online (i.e. current connection state not SOAD\_SOCON\_ONLINE):

1. assign the TcpIp socket used for the established connection and provided as

2. change the state of the socket connection to SOAD\_SOCON\_ONLINE and return

<span id="page-23-1"></span>**[SWS\_SoAd\_00595]** dFor socket connection with PDU Header mode disabled ([SoAd-](#page-113-2)[PduHeaderEnable](#page-113-2) = FALSE) and an upper layer with TP-API, SoAd shall call [<Up>](#page-84-2) [\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-84-2) with TpSduLength = 0 at the end of the connection

**[SWS\_SoAd\_00604]** dIn the [SoAd\\_MainFunction](#page-79-3)(), SoAd shall close each socket

3. No upper layer requested to keep the socket connection open at the time of the [SoAd\\_CloseSoCon](#page-57-1)() call (i.e. [SoAd\\_CloseSoCon](#page-57-1)() has been called as often as [SoAd\\_OpenSoCon](#page-56-1)()) or [SoAd\\_CloseSoCon](#page-57-1)() has been called with abort set

24 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

2. Close is explicitly requested by a previous [SoAd\\_CloseSoCon](#page-57-1)() call

parameter SocketIdConnected to the chosen socket connection,

parameter SocketIdConnected to the socket connection and

wildcards

E\_OK

E\_OK.

to TRUE.

c*()*

<span id="page-23-0"></span>**7.1.2 Socket Connection Close**

connection which fulfills all of the following criteria:

1. Current connection state is not SOAD\_SOCON\_OFFLINE

c*()*

c*()*

setup.c*()*

<span id="page-24-0"></span>**[SWS\_SoAd\_00637]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-79-3)

1. Terminate active TP sessions (if any) and notify the upper layer about the termi-

2. Disable further transmission or reception for this socket connection, i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall

4. Change the state of the socket connection to SOAD\_SOCON\_OFFLINE if closing of the socket connection results from a [SoAd\\_CloseSoCon](#page-57-1)() request or to

**[SWS\_SoAd\_00640]** dTo notify the upper layer about the termination of an active TP transmission on closing a socket connection within [SoAd\\_MainFunction](#page-79-3)(), SoAd

1. E\_OK if disconnect is caused by [SoAd\\_CloseSoCon](#page-57-1)() and all data was correctly

<span id="page-24-1"></span>**[SWS\_SoAd\_00641]** dTo notify the upper layer about the termination of an active TP reception on closing a socket connection within [SoAd\\_MainFunction](#page-79-3)(), SoAd shall

1. E\_OK if disconnection is caused by [SoAd\\_CloseSoCon](#page-57-1)() and all received data

**[SWS\_SoAd\_00642]** dTo close related TcpIp sockets on closing a socket connection

(a) Close the related socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-57-1)() or set to FALSE in

(b) If all socket connections of a TCP socket connection group have been closed by [SoAd\\_CloseSoCon](#page-57-1)(): Close the related Listen-Socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-57-1)() or set to FALSE in case closing was not initiated by

25 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

within [SoAd\\_MainFunction](#page-79-3)(), SoAd shall perform the following actions:

case closing was not initiated by [SoAd\\_CloseSoCon](#page-57-1)().

shall call [<Up>\\_\[SoAd\]\[Tp\]TxConfirmation\(\)](#page-87-1) with parameter result set to

call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-86-2) with parameter result set to

was correctly delivered to the upper layer, and

[Function](#page-79-3)() to close a socket connection:

simply be discarded.

transmitted, and

2. E\_NOT\_OK for any other cause.

2. E\_NOT\_OK for any other cause.

1. In case of a TCP socket connection:

[SoAd\\_CloseSoCon](#page-57-1)().

3. Close related TcpIp sockets

SOAD\_SOCON\_RECONNECT otherwise.

nation

c*()*

c*()*

c*()*

2. In case of a UDP socket connection:

[SoAd\\_CloseSoCon](#page-57-1)().

related UDP socket connection group and

TCPIP\_TCP\_CLOSED or TCPIP\_TCP\_RESET, SoAd shall

tion of closing related TcpIp sockets)

related socket connection and

with parameter abort set FALSE.c*()*

TCPIP\_UDP\_CLOSED, SoAd shall

c*()*

c*()*

c*()*

group.c*()*

(a) If the socket connection is NOT part of a socket connection group (i.e. there is only one socket connection in the socket connection group configuration container): Close the related socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-57-1)() or set

to FALSE in case closing was not initiated by [SoAd\\_CloseSoCon](#page-57-1)().

**[SWS\_SoAd\_00643]** dWithin [SoAd\\_TcpIpEvent](#page-78-0)() with Event set to

1. remove the assignment of the TcpIp socket identified by SocketId from the

2. close all socket connections of the related socket connection group that are in SOAD\_SOCON\_ONLINE (i.e. perform the specified closing actions with the excep-

**[SWS\_SoAd\_00645]** dWithin [SoAd\\_TcpIpEvent](#page-78-0)() with Event set to TCPIP\_TCP\_CLOSED for a Listen-Socket, SoAd shall remove the assignment of the TcpIp socket identified by SocketId from the related TCP socket connection

**[SWS\_SoAd\_00646]** dWithin [SoAd\\_TcpIpEvent](#page-78-0)() with Event set to

1. remove the assignment of the TcpIp socket identified by SocketId from the

2. close the socket connection if it is in SOAD\_SOCON\_ONLINE (i.e. perform the specified closing actions with the exception of closing related TcpIp socket).

<span id="page-25-0"></span>**[SWS\_SoAd\_00688]** dIf [SoAd\\_TcpIpEvent](#page-78-0)() is called with Event set to TCPIP\_TCP\_FIN\_RECEIVED, SoAd shall perform the closure according to [\[SWS\\_SoAd\\_00637\]](#page-24-0). SoAd shall close the related socket by calling TcpIp\_Close()

26 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

(b) If all socket connections of a UDP socket connection group have been closed by [SoAd\\_CloseSoCon](#page-57-1)(): Close the related UDP socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-57-1)()or set to FALSE in case closing was not initiated by

<span id="page-26-0"></span>**7.1.3 Socket Connection Open/Close Sequence Remarks**

intended behavior:

2: Main - ONLINE

5: Main - OFFLINE

6: Main - ONLINE

Scenario 1:

1: Open

3: Close

4: Open

executed.

Scenario 2:

2: Main - ONLINE

8: Main - OFFLINE

9: Main, no change

revoked it before it was ever active

1: Open

3: Close

4: Open

5: Close

6: Open

7: Close

The Requirements describe in Chapters [7.1.1](#page-18-0) and [7.1.2](#page-23-0) shall lead to the following

Comment: Open request (4) will be executed after close request (3) has been

Rational: To clearly separate two communication sessions, close has to win

against open, i.e. open request (4) shall not revoke the close request (3)

Comment: Close request (5) revokes open request (4) and (7) revokes (6)

Rational: there is no need for the communication session as the upper layer

27 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**[SWS\_SoAd\_00597]** dEach time a socket connection state changes, SoAd shall notify the upper layer of a socket connection state change with the configured upper layer notification function [<Up>\\_SoConModeChg\(\)](#page-88-2) and the new state if [SoAdSocketSo-](#page-116-1)

<span id="page-27-3"></span>**[SWS\_SoAd\_00741]** dEach time a socket connection state changes, SoAd shall notify the upper layer specified by [SoAdSocketSoConModeChgNotifUpperLayerRef](#page-118-0) with the configured upper layer notification function [<Up>\\_SoConModeChg\(\)](#page-88-2) and the new state if the optional reference is set for the socket connection.c*[\(SRS\\_Eth\\_00058\)](#page-16-3)*

**[SWS\_SoAd\_00598]** dEach time the IP address assignment related to a socket connection changes, SoAd shall notify the upper layer of the IP address assignment change with the configured upper layer notification function [<Up>\\_LocalIpAddrAssign](#page-88-3)[mentChg\(\)](#page-88-3) and the new address state if [SoAdSocketIpAddrAssignmentChgNoti-](#page-114-2)

**[SWS\_SoAd\_00767]** dEach time a socket connection state changes, SoAd shall notify the BswM of the socket connection state change with the notification function BswM\_- SoAd\_SoConModeChg() and the new state if [SoAdSocketSoConModeChgBswMNo-](#page-116-0)

<span id="page-27-4"></span>**[SWS\_SoAd\_00776]**{DRAFT} dEach time the IP address assignment related to socket connection changes, SoAd shall notify the upper layer specified by [SoAdSocketI](#page-117-0)[pAddrAssignmentChgNotifUpperLayerRef](#page-117-0) with the configured upper layer notification function [<Up>\\_LocalIpAddrAssignmentChg\(\)](#page-88-3) and the new address state if the

**[SWS\_SoAd\_00768]** dIf [SoAd\\_IsConnectionReady](#page-73-0)() is called and the referred socket connection has no socket assigned, SoAd shall return TCPIP\_E\_NOT\_OK.c*()*

**[SWS\_SoAd\_00769]** dIf [SoAd\\_IsConnectionReady](#page-73-0)() is called and the referred socket connection has a socket assigned, SoAd shall call TcpIp\_IsConnectionReady() to pass RemoteAddrPtr for the corresponding socket. The return value of TcpIp\_Is-

For the transmission of an upper layer module PDU via an UDP or TCP socket, the SoAd configuration specifies a PDU route which is linked to a socket connection. A

28 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[ConModeChgNotification](#page-116-1) is set to TRUE for the socket connection.c*()*

[fication](#page-114-2) is set to TRUE for the socket connection.c*()*

[tification](#page-116-0) is set to TRUE for the socket connection.c*()*

optional reference is set for the socket connection.c*()*

ConnectionReady() shall be forwarded to the caller.c*()*

<span id="page-27-1"></span>**7.1.5 Connection Status**

<span id="page-27-2"></span>**7.2 PDU Transmission**

<span id="page-27-0"></span>**7.1.4 Notifications**

PDU route ([SoAdPduRoute](#page-135-1), [SoAdPduRouteDest](#page-138-1)) describes the route from an upper layer module of the SoAd to the related socket of the TcpIp stack which is described by the socket connection ([SoAdSocketConnection](#page-120-1), [SoAdSocketConnec-](#page-112-1)

The upper layer module of the SoAd may use the Interface (IF) API or the Transport

**[SWS\_SoAd\_00539]** dFor the transmission of a PDU requested by an upper layer

1. Identify the related socket connection and PDU route by using the TxPduId pro-

2. Call the related TcpIp transmit function depending on the connection type if the PDU length > 0 or [SoAdPduHeaderEnable](#page-113-2) is TRUE, otherwise SoAd shall Skip

<span id="page-28-1"></span>**[SWS\_SoAd\_00738]** dIf development error detection is enabled: In case of a transmit request for a [SoAdPduRoute](#page-135-1) that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16 and the contained [SoAd-](#page-138-1)[PduRouteDest](#page-138-1) refers to a socket connection group, SoAd shall raise the development error SOAD\_E\_INV\_METADATA, if the socket connection identified by PduInfoType.- MetaDataPtr is not part of the socket connection group of the related [SoAdP-](#page-138-1)

<span id="page-28-2"></span>**[SWS\_SoAd\_00739]** dIn case of a transmit request for a [SoAdPduRoute](#page-135-1) that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16 and the contained [SoAdPduRouteDest](#page-138-1) refers to a socket connection group, SoAd shall only perform the transmission on the socket connection identified by PduInfoType.MetaDataPtr instead of the whole group.c

**[SWS\_SoAd\_00540]** dIn case of a UDP socket connection the SoAd shall (if not specified otherwise) call TcpIp\_UdpTransmit() with SocketId and remote address specified in the SocketConnection and the PDU length specified in the [SoAd\\_IfTransmit](#page-51-3)() call

**[SWS\_SoAd\_00542]** dIn case of a TCP socket connection the SoAd shall call TcpIp\_- TcpTransmit() with SocketId specified in the SocketConnection, the PDU length specified in the [SoAd\\_IfTransmit](#page-51-3)() call, as AvailableLength and ForceRe-

29 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

Protocol (TP) API for the transmit request and data provision respectively.

[tionGroup](#page-112-1)).

c*()*

<span id="page-28-0"></span>**7.2.1 PDU Transmission via IF-API**

vided at [SoAd\\_IfTransmit](#page-51-3)().

further processing and return with E\_NOT\_OK.

using the IF-API, the SoAd shall

[duRouteDest](#page-138-1).c*[\(SRS\\_Eth\\_00124\)](#page-16-4)*

*[\(SRS\\_Eth\\_00124\)](#page-16-4)*

as TotalLength.c*()*

trieve set to TRUE.c*()*

Note: TxPduId identifies a [SoAdPduRoute](#page-135-1) in the SoAd configuration which contains one or more [SoAdPduRouteDest](#page-138-1) container which references to a [SoAdSocketCon-](#page-120-1)

**[SWS\_SoAd\_00543]** dThe TcpIp module will retrieve the PDU data within the context of the TcpIp transmit call by using [SoAd\\_CopyTxData](#page-75-2)() where the SoAd shall copy (the requested part of) the PDU to the memory specified by parameter BufPtr.c*()*

**[SWS\_SoAd\_00731]** dIf [SoAd\\_IfTransmit](#page-51-3)() was called with PduInfoPtr->Sdu-DataPtr set to NULL\_PTR, SoAd shall use [<Up>\\_\[SoAd\]\[If\]TriggerTransmit\(\)](#page-83-1) to re-

**[SWS\_SoAd\_00544]** dIn case of a UDP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function [\(<Up>\\_\[SoAd\]\[If\]TxCon](#page-84-3)[firmation\(\)\)](#page-84-3) with result set to E\_OK within the next [SoAd\\_MainFunction](#page-79-3)() after the

**[SWS\_SoAd\_00545]** dIn case of a TCP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function [\(<Up>\\_\[SoAd\]\[If\]TxCon](#page-84-3)[firmation\(\)\)](#page-84-3) with result set to E\_OK within the [SoAd\\_TxConfirmation](#page-75-3)() callback function after all PDU data (from one or multiple transmit requests) have been confirmed

Note: there is only a single confirmation even in case of multiple transmit requests for the same PDU, i.e. in case a further transmit is requested for the same PDU on a TCP socket connection before the last request is completed, there is no separate

<span id="page-29-3"></span>**[SWS\_SoAd\_00546]** dIn case [SoAdTxUdpTriggerMode](#page-138-2) is set to TRIGGER\_NEVER for any PDU route ([SoAdPduRouteDest](#page-138-1)) related to a socket connection and all upper layers belonging to the related socket connection have SoAdTxUpperLayerType set to "IF", SoAd shall use the nPdu feature for this socket connection.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

<span id="page-29-4"></span>**[SWS\_SoAd\_00547]** dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTriggerMode](#page-138-2) is set to TRIGGER\_NEVER for the actual PDU ([SoAdP](#page-138-1)[duRouteDest](#page-138-1)), SoAd shall store the PDU for the socket connection (instead of calling

<span id="page-29-1"></span>**[SWS\_SoAd\_00747]** dIn case the nPdu feature is used for a socket connection and the related PDU parameter [SoAdTxPduCollectionSemantics](#page-135-2) is set to SOAD\_COLLECT\_LAST\_IS\_BEST, SoAd shall only store the transmission request ( TxPduId and PduInfoPtr->SduLength of [SoAd\\_IfTransmit](#page-51-3)()) instead of the PDU data. When SoAd needs to provide the PDU data, SoAd shall retrieve the data from the upper layer by calling [<Up>\\_\[SoAd\]\[If\]TriggerTransmit\(\).](#page-83-1)c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

<span id="page-29-0"></span>**[SWS\_SoAd\_00734]** dIn case the nPdu feature is used for a socket connection, the related PDU parameter [SoAdTxPduCollectionSemantics](#page-135-2) is set to

30 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

confirmation for the last request, but only a final confirmation for all PDU data.

<span id="page-29-2"></span>**7.2.2 PDU Transmission via IF-API and nPduUdpTxBuffer**

TcpIp\_UdpTransmit()).c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

[nection](#page-120-1)

for transmission.c*()*

trieve the PDU data from the upper layer.c*()*

latest TcpIp\_UdpTransmit() call returning successfully.c*()*

SOAD\_COLLECT\_LAST\_IS\_BEST and the upper layer doesn't provide all the data, previously requested for transmission according to [\[SWS\\_SoAd\\_00747\]](#page-29-1), via [<Up>\\_-](#page-83-1) [\[SoAd\]\[If\]TriggerTransmit\(\)](#page-83-1) in the context of [SoAd\\_CopyTxData](#page-75-2)(), SoAd shall abort

<span id="page-30-2"></span>**[SWS\_SoAd\_00548]** dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTriggerMode](#page-138-2) is set to TRIGGER\_ALWAYS for the current PDU ([SoAdP](#page-138-1)[duRouteDest](#page-138-1)) and the resulting PDU data and headers don't exceed [SoAdSocket](#page-121-3)[nPduUdpTxBufferMin](#page-121-3), SoAd shall transmit all PDUs stored for the socket connection

<span id="page-30-4"></span>**[SWS\_SoAd\_00685]** dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTriggerMode](#page-138-2) is set to TRIGGER\_ALWAYS for the current PDU ([SoAdP](#page-138-1)[duRouteDest](#page-138-1)) and the resulting PDU data and headers would exceed [SoAdSocket](#page-121-3)[nPduUdpTxBufferMin](#page-121-3), SoAd shall first transmit all PDUs stored for the socket connection (if any) by calling TcpIp\_UdpTransmit() and then the current PDU by calling

<span id="page-30-3"></span>**[SWS\_SoAd\_00549]** dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTriggerMode](#page-138-2) is set to TRIGGER\_NEVER for the current PDU ([SoAdP](#page-138-1)[duRouteDest](#page-138-1)) and the resulting PDU data and headers would exceed [SoAdSocket](#page-121-3)[nPduUdpTxBufferMin](#page-121-3), SoAd shall first transmit all PDUs stored for the socket connection by calling TcpIp\_UdpTransmit() and then store the PDU for the socket connec-

<span id="page-30-5"></span>**[SWS\_SoAd\_00690]** dSoAd shall preserve the order of PDUs transmitted via a socket connection that uses the nPdu feature. Pdus collected on the sender side first shall be extracted and indicated to the receivers on the receiving side first as well.c*[\(SRS\\_Eth\\_-](#page-16-5)*

<span id="page-30-0"></span>**[SWS\_SoAd\_00691]** dIn case the nPdu feature is used for a socket connection and and all PDUs are configured with [SoAdTxPduCollectionSemantics](#page-135-2) set to SOAD\_COLLECT\_QUEUED, SoAd shall store all PDUs individually, also PDUs with the

<span id="page-30-1"></span>**[SWS\_SoAd\_00735]** dIn case the nPdu feature is used for a socket connection and all PDUs are configured with [SoAdTxPduCollectionSemantics](#page-135-2) set to SOAD\_COLLECT\_LAST\_IS\_BEST, SoAd shall only store the last instance of each PDU with the same PduId in the sequence their first instances were requested for transmis-

<span id="page-30-7"></span>**[SWS\_SoAd\_00736]** dSoAd shall reject configurations in which the transmit properties (see [SoAdTxPduCollectionSemantics](#page-135-2)) of the PDUs which are assigned to a socket connection are mixed. Furthermore all socket connnections of a socket connection group shall either be refered solely by PDUs with SOAD\_COLLECT\_LAST\_IS\_BEST or solely by PDUs with SOAD\_COLLECT\_QUEUED

<span id="page-30-6"></span>**[SWS\_SoAd\_00696]** dSoAd shall maintain a nPdu specific timer for each socket con-

31 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

(if any) and the current PDU by calling TcpIp\_UdpTransmit().c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

the transmission and return BUFREQ\_E\_NOT\_OK.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

TcpIp\_UdpTransmit() once more.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

tion.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

same PduId.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

sion.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

semantic.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

nection using the nPdu feature.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

*[00116\)](#page-16-5)*

<span id="page-31-2"></span>**[SWS\_SoAd\_00550]** dWithin [SoAd\\_MainFunction](#page-79-3)() SoAd shall transmit all PDUs stored for a socket connection (if any) by calling TcpIp\_UdpTransmit() if the nPdu spe-

<span id="page-31-4"></span>**[SWS\_SoAd\_00697]** dIf a PDU with [SoAdTxUdpTriggerMode](#page-138-2) set to TRIG-GER\_NEVER with a specific [SoAdTxUdpTriggerTimeout](#page-139-0) get buffered SoAd shall set the nPdu specific timer to the value of [SoAdTxUdpTriggerTimeout](#page-139-0) if the timer is not running or if it is lower than the current nPdu specific timer value.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

<span id="page-31-0"></span>**[SWS\_SoAd\_00683]** dIf a PDU with [SoAdTxUdpTriggerMode](#page-138-2) set to TRIG-GER\_NEVER without a specific [SoAdTxUdpTriggerTimeout](#page-139-0) get buffered SoAd shall set the the nPdu specific timer to the value of [SoAdSocketUdpTriggerTimeout](#page-123-0) if the timer is not running or if it is lower than the current nPdu specific timer value.c

<span id="page-31-3"></span>**[SWS\_SoAd\_00684]** dSoAd shall stop the nPdu specific timer when the PDUs stored

**[SWS\_SoAd\_00737]** dFor all PDUs that have been stored for a socket connection using the nPdu feature, SoAd shall call the upper layer with the related transmit confirmation function [\(<Up>\\_\[SoAd\]\[If\]TxConfirmation\(\)\)](#page-84-3) within the context of the [SoAd\\_-](#page-79-3)

2. E\_NOT\_OK if the transmission was not successful or cancelled for any other rea-

**[SWS\_SoAd\_00662]** dAt [SoAd\\_IfRoutingGroupTransmit](#page-52-2)() SoAd shall store a trigger transmit request for each [SoAdPduRouteDest](#page-138-1) that contains a reference to the routing group identified by the parameter id for transmission in the [SoAd\\_Main-](#page-79-3)

**[SWS\_SoAd\_00720]** dAt [SoAd\\_IfSpecificRoutingGroupTransmit](#page-52-3)() SoAd shall store a trigger transmit request for each [SoAdPduRouteDest](#page-138-1) that contains a reference to the routing group identified by the parameter id for transmission on the socket connection identified by the parameter SoConId in the [SoAd\\_MainFunction](#page-79-3)().c*()*

**[SWS\_SoAd\_00665]** dIn the [SoAd\\_MainFunction](#page-79-3)() the SoAd shall check for pending triggered transmit request for [SoAdPduRouteDest](#page-138-1) and identify all related IF-

1. retrieve the data from the related upper layer by calling [<Up>\\_\[SoAd\]\[If\]Trigger-](#page-83-1)

32 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

PDUs. For each identified IF-PDU SoAd shall process as specified below:

2. transmit the data via the related socket connection.

for the socket connection have been sentc*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

1. E\_OK if the related TcpIp\_UdpTransmit() call was successful,

<span id="page-31-1"></span>**7.2.3 PDU Transmission via IfRoutingGroupTransmit API**

cific timer expired.c*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

[MainFunction](#page-79-3)() and with result set to

*[\(SRS\\_Eth\\_00116\)](#page-16-5)*

son.

[Function](#page-79-3)().c*()*

[Transmit\(\)](#page-83-1) and

c*()*

**[SWS\_SoAd\_00728]** dTo trigger PDU data from an upper layer SoAd shall set PduInfoType.SduDataPtr to the location of the buffer where the data shall be copied, set PduInfoType.SduDataLength to the length of this buffer and then call

**[SWS\_SoAd\_00551]** dFor the transmission of a PDU requested by an upper layer

2. Identify the related socket connection and PDU route by using the TxPduId pro-

3. Store the TP transmission request for further processing in the [SoAd\\_Main-](#page-79-3)

Note: TxPduId identifies a [SoAdPduRoute](#page-135-1) in the SoAd configuration which contains one or more [SoAdPduRouteDest](#page-138-1) container which references to a [SoAdSocketCon-](#page-120-1)

**[SWS\_SoAd\_00552]** dIn the [SoAd\\_MainFunction](#page-79-3)() the SoAd shall check for pend-

1. Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-86-3) with PduInfoType.-

2. Depending on the connection type: retrieve data and call the related TcpIp trans-

1. retrieve all available data from the upper layer to a SoAd TP transmit buffer via the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-86-3) with PduInfoType.SduLength set to the value returned by availableDataPtr of the

2. call TcpIp\_UdpTransmit() with SocketId and remote address specified in the SocketConnection and the PDU length specified in the [SoAd\\_TpTransmit](#page-53-1)() call as TotalLength after all data have been successfully retrieved within one or

33 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

ing TP transmission requests and process a pending request as specified below:

<span id="page-32-1"></span>**[SWS\_SoAd\_00553]** dIn case of a UDP socket connection the SoAd shall

multiple SoAd main function execution cycles.

1. Skip further processing and return with E\_NOT\_OK if the PDU length is 0.

c*()*

c*()*

c*()*

c*()*

[nection](#page-120-1)

[<Up>\\_\[SoAd\]\[If\]TriggerTransmit\(\).](#page-83-1)c*()*

<span id="page-32-0"></span>**7.2.4 PDU Transmission via TP-API**

vided at [SoAd\\_TpTransmit](#page-53-1)().

using the TP-API, the SoAd shall

[Function](#page-79-3)().

SduLength = 0.

previous call and

mit function.

Note: The required TP buffer size for a socket connection can be derived from the

**[SWS\_SoAd\_00652]** dIf [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-86-3) return with BUFREQ\_E\_NOT\_OK for a UDP socket connection, SoAd shall immediately terminate the TP transmit session and notify the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]TxConfirmation\(\)](#page-87-1) with E\_NOT\_OK as result.

**[SWS\_SoAd\_00554]** dIn case of a TCP socket connection the SoAd shall call TcpIp\_- TcpTransmit() with SocketId specified in the SocketConnection, the PDU length set to the value returned by availableDataPtr of the previous call to [<Up>\\_\[SoAd\]\[Tp\]Copy-](#page-86-3)

The TcpIp module will retrieve PDU data from SoAd within the context of the TcpIp

**[SWS\_SoAd\_00555]** dIn case of a UDP socket connection the SoAd shall copy (the requested part of) the PDU from the SoAd TP transmit buffer to the memory specified

**[SWS\_SoAd\_00556]** dIn case of a TCP socket connection the SoAd shall forward the request to the related upper layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-86-3) to copy (the requested part of) the PDU to the memory specified by parameter BufPtr within

**[SWS\_SoAd\_00651]** dIf [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-86-3) return with BUFREQ\_E\_NOT\_OK for a TCP socket connection, SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) and (b)

**[SWS\_SoAd\_00557]** dIn case of a UDP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]TxConfir](#page-87-1)[mation\(\)](#page-87-1) and E\_OK as result within the [SoAd\\_MainFunction](#page-79-3)() after TcpIp\_UdpTrans-

**[SWS\_SoAd\_00667]** dIn case of a TCP socket connection configured with [SoAdSock](#page-125-2)[etTcpImmediateTpTxConfirmation](#page-125-2) set to TRUE the SoAd shall call the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]TxConfirma](#page-87-1)[tion\(\)](#page-87-1) and E\_OK as result within the [SoAd\\_MainFunction](#page-79-3)() after TcpIp\_TcpTransmit

**[SWS\_SoAd\_00670]** dIn case of a TCP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]TxConfir](#page-87-1)[mation\(\)](#page-87-1) and E\_NOT\_OK as result within the [SoAd\\_MainFunction](#page-79-3)() after TcpIp\_Tcp-

**[SWS\_SoAd\_00558]** dIn case of a TCP socket connection configured with [SoAdSock](#page-125-2)[etTcpImmediateTpTxConfirmation](#page-125-2) set to FALSE the SoAd shall call the upper

34 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

(Note: the related socket connection is not closed in this case.)c*()*

[TxData\(\)](#page-86-3) as AvailableLength and ForceRetrieve set to FALSE.c*()*

close the socket connection in the next [SoAd\\_MainFunction](#page-79-3)().c*()*

transmit call by using [SoAd\\_CopyTxData](#page-75-2)().

[SoAd\\_CopyTxData](#page-75-2)().c*()*

mit() returns with TCPIP\_OK.c*()*

Transmit() returns with E\_NOT\_OK.c*()*

() returns E\_OK.c*()*

by parameter BufPtr within [SoAd\\_CopyTxData](#page-75-2)().c*()*

length of the related TP PDU(s).

layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]TxConfirma](#page-87-1)[tion\(\)](#page-87-1) and E\_OK as result within the [SoAd\\_TxConfirmation](#page-75-3)() callback function after

Note: [SoAd\\_TpTransmit](#page-53-1)() for a new TP session with the same PDU can be called

<span id="page-34-2"></span>**[SWS\_SoAd\_00197]** dIn case PDU header option is enabled ([SoAdPduHeaderEn](#page-113-2)[able](#page-113-2) is TRUE) for a socket connection and PDU transmission, SoAd shall insert the PDU Header with the configured HeaderId and the actual PDU length directly before the PDU data, i.e. TcpIp\_UdpTransmit() or TcpIp\_TcpTransmit() shall be called with a TotalLength or AvailableLength increased by the PDU Header length, the PDU Header shall be copied before the PDU data to a SoAd UDP transmit buffer (if any) and a memory specified by TcpIp within [SoAd\\_CopyTxData](#page-75-2)() requesting the begin of

**[SWS\_SoAd\_00198]** dThe SoAd PDU header shall consist of a 4 byte ID field for unique identification of the PDU at the receiver and a 4 byte length field specifying the

For the reception of a PDU via an UDP or TCP socket, the SoAd configuration specifies a socket route which refers to a socket connection. A socket route ([SoAdSock](#page-132-1)[etRoute](#page-132-1), [SoAdSocketRouteDest](#page-134-1)) describes the route from an UDP or TCP socket of the TcpIp stack (which is described by the socket connection ([SoAdSocketCon](#page-120-1)[nection](#page-120-1), [SoAdSocketConnectionGroup](#page-112-1))) to the related upper layer module of the

The upper layer module of the SoAd may use the Interface (IF) API or the Transport

**[SWS\_SoAd\_00562]** dFor the reception of a message from an UDP or TCP socket and forwarding of the received data as PDU to the related upper layer the SoAd shall

1. Identify the related socket connection and socket routes by using the SocketId

4. Skip further processing if PDU length is 0 and ([SoAdPduHeaderEnable](#page-113-2) is

35 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

2. Filter messages according to the message acceptance policy

all TP PDU data have been confirmed for transmission.c*()*

data length of the PDU. Both in BigEndian byte order.c*()*

within [<Up>\\_\[SoAd\]\[Tp\]TxConfirmation\(\).](#page-87-1)

<span id="page-34-0"></span>**7.3 PDU Header option**

the PDU data.c*()*

SoAd.

<span id="page-34-1"></span>**7.4 PDU Reception**

Protocol (TP) API for PDU reception.

provided at [SoAd\\_RxIndication](#page-74-2)()

FALSE or [SoAdRxUpperLayerType](#page-134-2) is TP)

3. Convert the message into a PDU

5. Call the upper layer type related reception functions of the configured upper layer module depending on the [SoAdRxUpperLayerType](#page-134-2) specified in [SoAdSock-](#page-134-1)

**[SWS\_SoAd\_00657]** dIn case more than one socket connection belongs to a UDP socket connection group, a UDP socket is shared between all socket connections of the group and the related socket connection shall be selected according to the best

<span id="page-35-1"></span>**[SWS\_SoAd\_00563]** dIn case PDU header option is disabled ([SoAdPduHeaderEn](#page-113-2)[able](#page-113-2) is FALSE) for a socket connection, SoAd shall convert the received message as

1. In case the corresponding SoAdSocketRoute has [SoAdRxUpperLayerType](#page-134-2) = IF, SoAd shall map the UDP message or TCP segment 1:1 to the PDU and

2. In case the corresponding SoAdSocketRoute has [SoAdRxUpperLayerType](#page-134-2) = TP, SoAd shall map the UDP message or TCP segment to a PDU with unknown length and process according to [\[SWS\\_SoAd\\_00595\]](#page-23-1), [\[SWS\\_SoAd\\_00568\]](#page-38-1) and

Note: Since the TCP segmentation of transmitted PDUs is independent of PDU board-

**[SWS\_SoAd\_00709]** dIf [SoAdSocketUdpStrictHeaderLenCheckEnabled](#page-123-1) is enabled SoAd shall check if the length of the received UDP message does match the accumulated length of all PDUs including their PDU headers prior to forwarding any data to an upper layer. If the their lengths are different SoAd shall silently drop the

<span id="page-35-0"></span>**[SWS\_SoAd\_00559]** dIn case PDU header option is enabled ([SoAdPduHeaderEn](#page-113-2)[able](#page-113-2) is TRUE) for a UDP socket connection, SoAd shall convert the message into a

2. select the related socket route according to the received PDU Header ID ([SoAd-](#page-132-2)[RxPduHeaderId](#page-132-2)); if no socket route can be found, simply discard the PDU and

3. use the length field of the PDU Header to identify the length of the actual PDU and the start of the next PDU to proceed with (1) until the end of the message is reached. If the remainder is smaller than a PDU Header or the indicated length within the header SoAd shall stop processing and ignore the rest of the message.

36 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[etRouteDest](#page-134-1) configuration

match algorithm (see [\[SWS\\_SoAd\\_00680\]](#page-40-1)).c*()*

process according to [\[SWS\\_SoAd\\_00567\]](#page-37-7).

ers, the received IF PDU can defer from the transmitted PDU.

PDU within [SoAd\\_RxIndication](#page-74-2)() according to the following:

raise the runtime error SOAD\_E\_INV\_PDUHEADER\_ID.

1. extract the PDU Header from the received message

whole message without forwarding any data.c*()*

[\[SWS\\_SoAd\\_00641\]](#page-24-1).

c*()*

followed:

c*()*

c*()*

<span id="page-36-0"></span>**[SWS\_SoAd\_00771]** dIn case PDU header option is enabled ([SoAdPduHeaderEn](#page-113-2)[able](#page-113-2) is TRUE) for a TCP socket connection, SoAd shall convert the message into a

1. extract remaining PDU payload from the received TCP segment if the previous TCP segment contained fragmented PDU payload. If the end of the TCP segment

2. extract remaining PDU header from the received TCP segment if the previous

3. extract the PDU header from the received TCP segment. If the PDU header is fragmented over this and the next TCP segment, then store the received part of

4. select the related socket route according to the received PDU Header ID (SoAd-RxPduHeaderId). If no socket route can be found, simply discard the PDU and

5. use the length field of the PDU header to identify the length of the actual PDU and the start of the next PDU to proceed with (3) until the end of the TCP fragment is reached. If at the end of the TCP segment the PDU header or payload is not

**[SWS\_SoAd\_00710]** dIn case no valid PDU data was forwarded to an upper layer and the remote address of the socket connection was overwritten according to [\[SWS\\_SoAd\\_00592\]](#page-22-0) in context of the same [SoAd\\_RxIndication](#page-74-2)(), SoAd shall revert the remote address change and set the state of the socket connection back to

**[SWS\_SoAd\_00564]** dIn case of a TCP socket connection the SoAd shall confirm the reception of all data either forwarded to the upper layer or finally handled by SoAd (e.g. discarded data or processed PDU Header) by calling TcpIp\_TcpReceived() within

**[SWS\_SoAd\_00565]** dSoAd shall process TP- and IF-PDUs independently and within

Note: an ongoing TP reception on a socket connection blocks further TP receptions on

**[SWS\_SoAd\_00566]** dSoAd shall preserve the order of received data when using a

**[SWS\_SoAd\_00693]** dWhenever a PDU or a part of a PDU is received, that has to be stored in a SoAd receive buffer, is larger than the remaining available buffer size SoAd

37 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TCP segment contained fragmented PDU header and continue with (4).

the PDU header and continue with (2) for the next TCP segment.

raise the runtime error SOAD\_E\_INV\_PDUHEADER\_ID.

completed, it shall be remembered for the next TCP segment.

[SoAd\\_RxIndication](#page-74-2)() or [SoAd\\_MainFunction](#page-79-3)() respectively.c*()*

each type according to the received order per socket connection.c*()*

shall shall raise the runtime error SOAD\_E\_NOBUFS.c*()*

the same socket connection, but does not block any reception of IF-PDUs.

PDU within [SoAd\\_RxIndication](#page-74-2)() according to the following:

is not reached continue with (3)

c*()*

SOAD\_SOCON\_RECONNECT.c*()*

SoAd receive buffer.c*()*

<span id="page-37-2"></span>**[SWS\_SoAd\_00758]** dIf the measurement data is enabled (see [SoAdGetAndReset-](#page-106-0)[MeasurementDataApi](#page-106-0)), SoAd shall increment the corresponding measurement data

<span id="page-37-3"></span>**[SWS\_SoAd\_00772]**{DRAFT} dIf [SoAdEnableAclPolicyCheck](#page-105-1) is TRUE, SoAd

<span id="page-37-4"></span>**[SWS\_SoAd\_00773]**{DRAFT} dIn case a received PDU is extracted according to [\[SWS\\_SoAd\\_00559\]](#page-35-0), the matching [SoAdSocketRoute](#page-132-1) is disabled and the ACL check is enabled ([SoAdRxSomeIpAclCheck](#page-132-3) is TRUE), then SoAd shall call Sd\_AclPolicy-

<span id="page-37-5"></span>**[SWS\_SoAd\_00774]**{DRAFT} dIf Sd\_AclPolicyCheck() returns E\_OK, SoAd shall for-

Note: Within Sd\_AclPolicyCheck() Sd performs the ACL check. In case of success, it enables the corresponding routing group for faster processing of consecutive PDUs

<span id="page-37-6"></span>**[SWS\_SoAd\_00775]**{DRAFT} dIf Sd\_AclPolicyCheck() returns E\_NOT\_OK, SoAd shall

Note: Within Sd\_AclPolicyCheck() Sd performs the ACL check. In case of failure, the

<span id="page-37-7"></span>**[SWS\_SoAd\_00567]** dSoAd shall perform the following further actions within the [SoAd\\_RxIndication](#page-74-2)() function for reception of a PDU to an upper layer using the

1. assemble all data of a fragmented IF-PDU into a SoAd receive buffer if PDU

2. call [<Up>\\_\[SoAd\]\[If\]RxIndication\(\)](#page-82-2) of the related upper layer module (with RxPduId set to the ID specified by the upper layer module for the PDU referenced by

Note: IF-PDU fragmentation is only supported for TCP socket connections with PDU Header mode enabled as UDP does not guarantee the message order and TCP seg-

<span id="page-37-1"></span>**[SWS\_SoAd\_00740]** dIn case of a reception related to a SoAdSocketRouteDest, that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16, which is contained in a [SoAdSocketRoute](#page-132-1) that refers to a socket connection group, SoAd shall use PduInfoType.MetaDataPtr

38 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

shall perform ACL check according to [\[SWS\\_SoAd\\_00773\]](#page-37-4).c*[\(SRS\\_Eth\\_00163\)](#page-16-7)*

whenever a received PDU is discarded.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

Check() to perform the ACL check.c*[\(SRS\\_Eth\\_00163\)](#page-16-7)*

coming from the same remote node and it returns E\_OK.

drop the received PDU.c*[\(SRS\\_Eth\\_00163\)](#page-16-7)*

<span id="page-37-0"></span>**7.4.1 PDU Reception via IF-API**

Header is used

IF-API:

c*()*

ward the Pdu data to the related upper layer.c*[\(SRS\\_Eth\\_00163\)](#page-16-7)*

corresponding routing group stays disabled and it returns E\_NOT\_OK.

SoAdRxPduRef) for each completely received PDU

3. dispatch the next IF-PDU (if any) if PDU Header mode is used

ments are considered as separate PDUs if PDU Header mode is disabled.

to provide the socket connection identifier (SoConId) where the PDU was received

<span id="page-38-1"></span>**[SWS\_SoAd\_00568]** dSoAd shall perform the following further actions within the [SoAd\\_RxIndication](#page-74-2)() function for reception of a PDU from a socket connection with

1. if the SoAd receive buffer does not contain any TP data for this socket connection

(a) Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-85-1) with

(b) If not all data can be processed (i.e. forwarded to an upper layer or stored in a SoAd receive buffer), discard all received data and skip further processing.

(c) Copy all received data which can be accepted by the upper layer module determined at (a) to the upper layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyRxData](#page-85-1)

(d) Copy all remaining data (i.e. data which are received but not delivered to the upper layer) to a SoAd receive buffer for later processing by [SoAd\\_-](#page-79-3)

2. if the SoAd receive buffer already contains TP data for this socket connection and is able to store all (newley) received data: copy all received data to the SoAd

**[SWS\_SoAd\_00569]** dIn the [SoAd\\_MainFunction](#page-79-3)() the SoAd shall process as specified below if the SoAd receive buffer contains TP data for a socket connection with

1. Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-85-1) with PduInfoType.-

2. Copy all data belonging to this socket connection from the SoAd receive buffer which can be accepted by the upper layer module determined at (1) to the upper

**[SWS\_SoAd\_00570]** dIf [<Up>\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-84-2) or [<Up>\\_\[SoAd\]\[Tp\]](#page-85-1) [CopyRxData\(\)](#page-85-1) return with BUFREQ\_E\_NOT\_OK for a socket connection with PDU Header mode disabled, SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK

39 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

receive buffer for later processing by [SoAd\\_MainFunction](#page-79-3)()

layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\).](#page-85-1)

with [<Up>\\_\[SoAd\]\[If\]RxIndication\(\).](#page-82-2)c*[\(SRS\\_Eth\\_00124\)](#page-16-4)*

PduInfoType.SduLength = 0.

[\(\).](#page-85-1)

PDU Header mode disabled:

SduLength = 0.

c*()*

c*()*

[MainFunction](#page-79-3)().

<span id="page-38-0"></span>**7.4.2 PDU Reception via TP-API (PDU Header disabled)**

PDU Header mode disabled to an upper layer using the TP-API:

and received messages shall simply be discarded) and (b) close the socket connection

Note: SoAd will call call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-86-2) if the complete PDU has been forwarded to the upper layer, otherwise copy all received data which could not be forwarded to the upper layer to a SoAd receive buffer for later processing by [SoAd\\_Main-](#page-79-3)[Function](#page-79-3)() with E\_NOT\_OK in case the socket connection is disconnected while an

**[SWS\_SoAd\_00571]** dSoAd shall perform the following further actions within the [SoAd\\_RxIndication](#page-74-2)() function for reception of a PDU from a socket connection with

(a) After reception of a complete PDU Header, call [<Up>\\_\[SoAd\]\[Tp\]StartOfRe](#page-84-2)[ception\(\)](#page-84-2) of the related upper layer module with RxPduId set to the ID specified by the upper layer module for the PDU referenced by [SoAdRx-](#page-135-3)[PduRef](#page-135-3), set TpSduLength to the length specified in the PDU Header, and set PduInfoType.SduDataPtr and PduInfoType.SduLength to pro-

(b) if not all data can be processed (i.e. forwarded to an upper layer or stored in a SoAd receive buffer), discard all received data, call [<Up>\\_\[SoAd\]](#page-86-2) [\[Tp\]RxIndication\(\)](#page-86-2) with the same RxPduId as used at [<Up>\\_\[SoAd\]\[Tp\]](#page-84-2) [StartOfReception\(\)](#page-84-2) and result set to E\_NOT\_OK and skip further processing

(c) call [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-85-1) of the related upper layer module with the same RxPduId as used at [<Up>\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-84-2) and PduInfoType.SduDataPtr pointing to the PDU data provided by [SoAd\\_-](#page-74-2) [RxIndication](#page-74-2)() and PduInfoType.SduLength set to minimum of the received PDU data and the available receive buffer in the upper layer module specified by bufferSizePtr at [<Up>\\_\[SoAd\]\[Tp\]StartOfReception\(\)\)](#page-84-2)

(d) call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-86-2) if the complete PDU has been forwarded to the upper layer, otherwise copy all received data which could not be forwarded to the upper layer to a SoAd receive buffer for later processing

2. if a TP reception is in progress for the related socket connection and the related SoAd receive buffer is able to store all received data: copy all received data to the related SoAd receive buffer for later processing by [SoAd\\_MainFunction](#page-79-3)()

40 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

in the next [SoAd\\_MainFunction](#page-79-3)().c*()*

<span id="page-39-0"></span>**7.4.3 PDU Reception via TP-API (PDU Header enabled)**

PDU Header mode enabled to an upper layer using the TP-API:

1. if no TP reception is in progress for the related socket connection

vide already received PDU data to the upper layer.

by [SoAd\\_MainFunction](#page-79-3)()

c*()*

active TP reception.

**[SWS\_SoAd\_00572]** dIf [<Up>\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-84-2) does not return BUFREQ\_OK for a socket connection with PDU Header mode enabled, SoAd shall

Note: [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-86-2) will not be called for a PDU when [<Up>\\_\[SoAd\]](#page-84-2)

**[SWS\_SoAd\_00573]** dIf [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-85-1) does not return BUFREQ\_OK for a socket connection with PDU Header mode enabled, SoAd shall terminate the TP receive session, simply discard all data of the PDU and call [<Up>\\_\[SoAd\]\[Tp\]RxIndi-](#page-86-2)

**[SWS\_SoAd\_00574]** dIn the [SoAd\\_MainFunction](#page-79-3)() the SoAd shall process as specified below if a TP reception is in progress for a socket connection with PDU Header

1. Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-85-1) with PduInfoType.-

2. Copy all data belonging to this socket connection from the SoAd receive buffer which can be accepted by the upper layer module determined at (1) to the upper

3. call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-86-2) if the complete PDU has been forwarded to

<span id="page-40-1"></span>**[SWS\_SoAd\_00680]** dSoAd shall use the following best match algorithm to select a socket connection of a socket connection group based on a provided (specific) remote

1. socket connections that have no (specific or wildcard) remote address set shall

2. the remote address of the remaining socket connections shall be compared with the provided remote address and the socket connection with the best match according to the following ordered list (item listed earlier has higher priority towards

41 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

simply discard all data of the PDU.c*()*

[cation\(\)](#page-86-2) with E\_NOT\_OK.c*()*

SduLength = 0.

<span id="page-40-0"></span>**7.5 Best Match Algorithm**

items listed later) shall be selected:

(b) IP address match (and wildcard set for port)

(c) Port match (and wildcard set for IP address)

(d) Wildcards are used for both IP address and port

(a) IP address and port match

mode enabled:

c*()*

address:

be ignored

[\[Tp\]StartOfReception\(\)](#page-84-2) does not return BUFREQ\_OK.

layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-85-1)

the upper layer and dispatch the next TP-PDU (if any)

(e) No match (i.e. no socket connections can be selected)

[SocketRemotePort](#page-131-2) or set online with [SoAd\\_SetRemoteAddr](#page-65-2)() API).c*()*

**[SWS\_SoAd\_00524]** dIf [SoAdSocketMsgAcceptanceFilterEnabled](#page-115-2) is TRUE, SoAd shall only accept TCP connections or UDP datagrams from remote nodes with a source address that matches the remote address specified in the socket connection (either via configuration parameters [SoAdSocketRemoteIpAddress](#page-131-1) and [SoAd-](#page-131-2)

Note: If [SoAdSocketMsgAcceptanceFilterEnabled](#page-115-2) is TRUE and the remote address is not specified by the configuration or not yet set via [SoAd\\_SetRemoteAddr](#page-65-2)()

**[SWS\_SoAd\_00525]** dA remote address matches if both IP address and port match. The IP addresses match if they are identical or if the specified IP address is set to TCPIP\_IPADDR\_ANY (TCPIP\_IP6ADDR\_ANY). The port matches if they are identical

**[SWS\_SoAd\_00582]** dFor a UDP socket connection of type automatic (i.e. configuration parameter [SoAdSocketAutomaticSoConSetup](#page-113-0) set to TRUE) which uses a wildcard in the configured remote address (i.e. an ANY-String for IP address or port), SoAd shall (a) change the state of the socket connection to SOAD\_SOCON\_RECONNECT and (b) reset the remote address to the configured remote address after a PDU transmission, directly before the related transmit confirmation function is called (or would be

**[SWS\_SoAd\_00644]** dFor a TCP socket connection of type automatic (i.e. configuration parameter [SoAdSocketAutomaticSoConSetup](#page-113-0) set to TRUE) which uses a wildcard in the configured remote address (i.e. an ANY-String for IP address or port), SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) after a PDU transmission, directly before the related transmit confirmation function is called (or would be called if such a function is not configured) and

**[SWS\_SoAd\_00527]** dSoAd shall reset the remote address to the configured remote address (or unset the remote address in case no remote address has been configured)

**[SWS\_SoAd\_00635]** dIf [SoAdSocketMsgAcceptanceFilterEnabled](#page-115-2) is FALSE,

42 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAd shall accept all TCP connection or UDP datagrams from remote nodes.c*()*

(b) close the socket connection in the next [SoAd\\_MainFunction](#page-79-3)().c*()*

within [SoAd\\_MainFunction](#page-79-3)() when a socket connection is closed.c*()*

<span id="page-41-0"></span>**7.6 Message Acceptance Policy**

no message is accepted via the socket connection.

or if the specified port is set to TCPIP\_PORT\_ANY.c*()*

called if such a function is not configured).c*()*

c*()*

<span id="page-42-0"></span>**7.7 TP PDU Cancelation**

SoAd shall ignore the request and return E\_NOT\_OK.c*()*

<span id="page-42-1"></span>**7.8 Disconnection and recovery**

policy.c*()*

mission.c*()*

tion.c*()*

[tiate](#page-125-0).c*()*

*[Eth\\_00085\)](#page-16-1)*

**[SWS\_SoAd\_00575]** dSoAd shall store a cancellation request when called with [SoAd\\_TpCancelReceive](#page-55-3)() and [SoAd\\_TpCancelTransmit](#page-54-2)(), but handle the request only in the [SoAd\\_MainFunction](#page-79-3)() respecting the connection loss and recovery

**[SWS\_SoAd\_00576]** dIf [SoAd\\_TpCancelReceive](#page-55-3)() or [SoAd\\_TpCancelTrans](#page-54-2)[mit](#page-54-2)() is called for a PDU where TP reception or TP transmission is not in progress,

**[SWS\_SoAd\_00577]** dWithin [SoAd\\_MainFunction](#page-79-3)(), SoAd shall close the socket connection for any communication cancelation request related to an active TP trans-

**[SWS\_SoAd\_00581]** dWithin [SoAd\\_MainFunction](#page-79-3)(), SoAd shall close the socket connection for any communication cancelation request related to an active TP recep-

**[SWS\_SoAd\_00586]** dSoAd shall automatically reestablish a socket connection which is in the connection state SOAD\_SOCON\_RECONNECT within [SoAd\\_MainFunction](#page-79-3)() - independent of the configuration parameter [SoAdSocketAutomaticSoConSetup](#page-113-0), i.e. connection shall be reestablished even if the parameter is set to FALSE. Reconnection shall be done by considering configuration parameter [SoAdSocketTcpIni-](#page-125-0)

**[SWS\_SoAd\_00587]** dSoAd shall return E\_NOT\_OK for TP-PDU Tx requests received

<span id="page-42-2"></span>**[SWS\_SoAd\_00694]** dIf a UDP socket connection is configured with a [SoAdSocke](#page-122-2)[tUdpAliveSupervisionTimeout](#page-122-2) and the remote address was overwritten, as described in [\[SWS\\_SoAd\\_00592\]](#page-22-0), the alive supervision timer for this socket connection shall be started with the value specified by the configuration parameter [SoAdSocke-](#page-122-2)

<span id="page-42-4"></span>**[SWS\_SoAd\_00742]** dIf a UDP socket connection is configured with a [SoAdSock](#page-122-2)[etUdpAliveSupervisionTimeout](#page-122-2) and a datagram is received that passes the message acceptance filter, the timer shall be restarted with the value specified by the configuration parameter [SoAdSocketUdpAliveSupervisionTimeout](#page-122-2).c*[\(SRS\\_-](#page-16-1)*

<span id="page-42-3"></span>**[SWS\_SoAd\_00695]** dIf a UDP socket connection is configured with a [SoAdSocke](#page-122-2)[tUdpAliveSupervisionTimeout](#page-122-2), the alive supervision timer runs out and the re-

43 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

1. change the state of the socket connection to SOAD\_SOCON\_RECONNECT,

at [SoAd\\_TpTransmit](#page-53-1)() within connection reestablishment.c*()*

[tUdpAliveSupervisionTimeout](#page-122-2).c*[\(SRS\\_Eth\\_00085\)](#page-16-1)*

mote address was not set by the upper layer, SoAd shall

2. deactivate the alive supervision timer and

[tion](#page-79-3)().

c*[\(SRS\\_Eth\\_00085\)](#page-16-1)*

<span id="page-43-0"></span>**7.9 Routing Groups**

*()*

3. reset the remote address to the configured remote address at [SoAd\\_MainFunc-](#page-79-3)

<span id="page-43-1"></span>**[SWS\_SoAd\_00762]** dIf the function [SoAd\\_ReleaseRemoteAddr](#page-68-0)() resets the remote address of a socket connection to a configured remote address containing wildcards and socket connection is in mode SOAD\_SOCON\_ONLINE, SoAd shall change the mode

To selectively enable/disable the routing of PDUs from or to socket connections routing

**[SWS\_SoAd\_00601]** dSoAd shall maintain the state of each configured routing group and activate or deactivate the state at initialization depending on the configuration pa-

**[SWS\_SoAd\_00721]** dFor RoutingGroups that are referenced by a [SoAdPduRout](#page-138-1)[eDest](#page-138-1) that refers to a [SoAdSocketConnectionGroup](#page-112-1) SoAd shall maintain independent states for each SocketConnection that is part of the referenced [SoAdSock](#page-112-1)[etConnectionGroup](#page-112-1) and handle them as if they were separate RoutingGroups.c*()*

**[SWS\_SoAd\_00560]** dIf [SoAd\\_IfTransmit](#page-51-3)() is called with TxPduId specifying a [SoAdPduRouteDest](#page-138-1) which belongs only to inactive RoutingGroups, SoAd shall always skip the transmission for this [SoAdPduRouteDest](#page-138-1) and shall consider the transmission as successful unless all [SoAdPduRouteDest](#page-138-1) of a [SoAdPduRoute](#page-135-1) belong only to inactive RoutingGroups. In the latter case SoAd shall return E\_NOT\_OK.c*()*

**[SWS\_SoAd\_00561]** dIf [SoAd\\_TpTransmit](#page-53-1)() is called with TxPduId specifying a [SoAdPduRouteDest](#page-138-1) which belongs only to inactive RoutingGroups, SoAd shall always skip the transmission for this [SoAdPduRouteDest](#page-138-1) and shall consider the transmission as successful unless all [SoAdPduRouteDest](#page-138-1) of a [SoAdPduRoute](#page-135-1) belong only to inactive RoutingGroups. In the latter case SoAd shall return E\_NOT\_OK.c*()*

**[SWS\_SoAd\_00600]** dIf a PDU is received according to [SoAdSocketRouteDest](#page-134-1) which belongs only to inactive RoutingGroups, SoAd shall simply discard the PDU.c

**[SWS\_SoAd\_00760]** dFor SoAdRoutingGroups that are referenced by a [SoAdSock](#page-134-1)[etRouteDest](#page-134-1) that belongs to a [SoAdSocketRoute](#page-132-1) referring to a [SoAdSocketCon](#page-112-1)[nectionGroup](#page-112-1), SoAd shall maintain independent states for each socket connection that is part of the referenced [SoAdSocketConnectionGroup](#page-112-1) and handle them as if

44 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

of the socket connection to SOAD\_SOCON\_RECONNECT.c*[\(SRS\\_Eth\\_00085\)](#page-16-1)*

groups are defined and can be controlled by the upper layer of the SoAd.

rameter [SoAdRoutingGroupIsEnabledAtInit](#page-140-1).c*()*

they were separate SoAdRoutingGroups.c*()*

**[SWS\_SoAd\_00761]** dIf [SoAd\\_EnableSpecificRouting](#page-63-1)() is called with SoConId belonging to a [SoAdSocketConnectionGroup](#page-112-1) and for a [SoAdRoutingGroup](#page-140-2) that is referenced by a [SoAdSocketRouteDest](#page-134-1) that belongs to a [SoAdSocketRoute](#page-132-1) referring to the same [SoAdSocketConnectionGroup](#page-112-1) and that contains more than one [SoAdSocketRouteDest](#page-134-1), SoAd shall only enable the independent state for the

1. the same [SoAdSocketRouteDest](#page-134-1) is not active for any other socket connection of the same [SoAdSocketConnectionGroup](#page-112-1) (i.e. [SoAdSocketRouteDest](#page-134-1) is

2. no [SoAdRoutingGroup](#page-140-2) is enabled on the socket connection which is referenced by another [SoAdSocketRouteDest](#page-134-1) of the same [SoAdSocketRoute](#page-132-1) (i.e. the socket connection is not mapped to another [SoAdSocketRouteDest](#page-134-1) of the

Note: activation/deactivation of a routing group only affects new PDUs, i.e. PDUs which are already in an active reception or transmission process by an upper layer (e.g. long

**[SWS\_SoAd\_00602]** dSoAd shall support more than one [SoAdPduRouteDest](#page-138-1) per [SoAdPduRoute](#page-135-1) for upper layers of If-type, i.e. a single IF-PDU can be transmitted via

**[SWS\_SoAd\_00722]** dSoAd shall handle [SoAdPduRoute](#page-135-1) with [SoAdPduRouteDest](#page-138-1) referring to a [SoAdSocketConnectionGroup](#page-112-1) as if they were separate [SoAdP-](#page-138-1)

**[SWS\_SoAd\_00648]** dIf a transmit request on any of multiple socket connections re-

**[SWS\_SoAd\_00647]** dIn case of multiple socket connections, SoAd shall call the upper layer with the configured transmit confirmation function [\(<Up>\\_\[SoAd\]\[If\]TxCon](#page-84-3)[firmation\(\)\)](#page-84-3) with result set to E\_OK only once after transmission on all related socket

**[SWS\_SoAd\_00505]** dThe SoAd shall provide sufficient buffers to store received data which can't be forwarded to the upper layer within the context of [SoAd\\_RxIndica](#page-74-2)[tion](#page-74-2)() as well as buffers for data which can (or should) not be forwarded to TcpIp.c

45 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[duRouteDest](#page-138-1) referring to each SocketConnection of this Group.c*()*

turns E\_NOT\_OK, SoAd shall return E\_NOT\_OK at [SoAd\\_IfTransmit](#page-51-3)().c*()*

TP-PDU which is received via a multiple CopyRxData calls) are not affected.

not already mapped to another socket connection) and

socket connection if:

<span id="page-44-0"></span>**7.10 PDU fan-out**

multiple socket connections.c*()*

connections succeeded.c*()*

<span id="page-44-1"></span>**7.11 Buffer handling**

*()*

same [SoAdSocketRoute](#page-132-1)).

Otherwise, E\_NOT\_OK shall be returned.c*()*

**[SWS\_SoAd\_00599]** dThe SoAd shall provide sufficient buffers to store data which temporarily can't be forwarded to TcpIp, e.g. SoAd UDP TP transmit buffers or Udp-

<span id="page-45-3"></span>**[SWS\_SoAd\_00763]** dIf security event reporting has been enabled for the SoAd module ([SoAdEnableSecurityEventReporting](#page-105-2) = true) the respective security events shall be reported to the IdsM via the interfaces defined in AU-

The following table lists the security events which are standardized for the SoAd mod-

configuration and was received via a TCP socket.

configuration and was received via a UDP socket.

one PDU which violates stack configuration and was received via a UDP socket. The violation relates to the length of the PDUs compared to the overall length of the

configuration and was dropped. No suitable socket connection matching to configuration was found.

*Name Description ID*

SEV\_DROP\_MSG\_RX\_UDP\_LENGTH SoAd dropped a message. The message contains at least

message.

SEV\_DROP\_MSG\_RX\_UDP\_SOCKET SoAd received a UDP message which violates stack

Context data is not provided by the SoAd module for the security events.

SEV\_REJECTED\_TCP\_CONNECTION SoAd rejected a TCP connection. The connection request

violates stack configuration.

This section describes how the SoAd module has to manage the error classes that

For further details regarding the error classification please refer to Chapter 7.2. "Error

The following table lists development error IDs the SoAd shall use for reporting of

46 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SEV\_DROP\_PDU\_RX\_TCP SoAd dropped a PDU. The PDU violates stack

SEV\_DROP\_PDU\_RX\_UDP SoAd dropped a PDU. The PDU violates stack

TxBuffer, nPduUdpTxBuffer.c*()*

<span id="page-45-0"></span>**7.12 Security Events**

c*[\(RS\\_Ids\\_00810\)](#page-16-8)*

<span id="page-45-1"></span>**7.13 Error Classification**

Handling" in SWS\_BSWGeneral [\[2\]](#page-12-4).

<span id="page-45-2"></span>**7.13.1 Development Errors**

may occur during the life cycle of this basic software.

development errors to the Default Error Tracer:

TOSAR\_SWS\_BSWGeneral [\[2\]](#page-12-4).c*[\(RS\\_Ids\\_00810\)](#page-16-8)*

<span id="page-45-4"></span>**[SWS\_SoAd\_00764] Security events for SoAd** d

ule together with their trigger conditions:

AUTOSAR CP R23-11

50

6

7

8

9

**[SWS\_SoAd\_00101] Definiton of development errors in module SoAd** d

c*()*

c*()*

<span id="page-46-0"></span>**7.13.2 Runtime Errors**

<span id="page-46-1"></span>**7.13.3 Transient Faults**

There are no transient faults.

<span id="page-46-2"></span>**7.13.4 Production Errors**

There are no production errors.

<span id="page-46-4"></span>**7.14 Version checking**

<span id="page-46-3"></span>**7.13.5 Extended Production Errors**

There are no extended production errors.

errors to the Default Error Tracer:

*Type of error Related error code Error value* API service called before initializing the module SOAD\_E\_UNINIT 0x01 API service called with NULL pointer SOAD\_E\_PARAM\_POINTER 0x02 Invalid argument SOAD\_E\_INV\_ARG 0x03 Invalid PDU ID SOAD\_E\_INV\_PDUID 0x06 Invalid socket address SOAD\_E\_INV\_SOCKETID 0x07 Invalid configuration set selection SOAD\_E\_INIT\_FAILED 0x08 Invalid meta data SOAD\_E\_INV\_METADATA 0x09

The following table lists runtime error IDs the SoAd shall use for reporting of runtime

*Type of error Related error code Error value* No buffer space available SOAD\_E\_NOBUFS 0x04 Unknown PduHeader ID SOAD\_E\_INV\_PDUHEADER\_ID 0x05 Automatic TCP connection failed SOAD\_E\_TCP\_AUTOCONNECT\_FAILED 0x10

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral [\[2\]](#page-12-4).

47 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**[SWS\_SoAd\_00759] Definiton of runtime errors in module SoAd** d

<span id="page-47-0"></span>**8 API specification**

The following types shall be imported by the SoAd from the modules given:

**[SWS\_SoAd\_00503] Definition of imported datatypes of module SoAd** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType TcpIp.h TcpIp\_DomainType TcpIp.h TcpIp\_EventType

TcpIp.h TcpIp\_StateType

**[SWS\_SoAd\_00518] Definition of datatype SoAd\_SoConIdType** d

<span id="page-47-4"></span>5

48 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType TcpIp.h TcpIp\_LocalAddrIdType TcpIp.h TcpIp\_ParamIdType TcpIp.h TcpIp\_ProtocolType TcpIp.h TcpIp\_ReturnType TcpIp.h TcpIp\_SockAddrType TcpIp.h TcpIp\_SocketIdType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType ComStack\_Types.h TPParameterType

*Module Header File Imported Type*

<span id="page-47-1"></span>**8.1 Imported types**

ComStack\_Types

TcpIp

c*()*

<span id="page-47-2"></span>**8.2 Type definitions**

<span id="page-47-3"></span>**8.2.1 SoAd\_SoConIdType**

*Kind* Type

*Name* SoAd\_SoConIdType

*Derived from Basetype Variation*

uint16 –

Zero-based integer number

4

depends on the maximum number of socket connections which is specified by configuration

<span id="page-48-3"></span>– –

<span id="page-48-2"></span>0..<SoAdRoutingGroup

depends on the maximum number of routing groups which is specified by configuration parameter

Max>

*Description* RoutingGroup identifier type for unique identification of a SoAd routing group. The size of this type

49 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Range* 0..<SoAdSoConMax> 0..<SoAdSoConMax> Zero-based integer number *Description* SoCon identifier type for unique identification of a SoAd socket connection. The size of this type

**[SWS\_SoAd\_00512] Definition of datatype SoAd\_SoConModeType** d

SOAD\_SOCON\_ONLINE – –

SOAD\_SOCON\_OFFLINE – –

**[SWS\_SoAd\_00519] Definition of datatype SoAd\_RoutingGroupIdType** d

*Basetype Variation*

uint16 –

uint8 –

SoAdRoutingGroupMax.

uint8 –

parameter SoAdSoConMax.

*Available via* SoAd.h

<span id="page-48-0"></span>**8.2.2 SoAd\_SoConModeType**

*Name* SoAd\_SoConModeType

<span id="page-48-1"></span>**8.2.3 SoAd\_RoutingGroupIdType**

*Name* SoAd\_RoutingGroupIdType

*Range* 0..<SoAdRoutingGroup Max>

SOAD\_SOCON\_ RECONNECT

*Description* type to specify the state of a SoAd socket connection.

*Kind* Enumeration

*Available via* SoAd.h

*Kind* Type

*Available via* SoAd.h

*Derived from*

c*()*

c*()*

*Range*

c*()*

PDUs caused by invalid destination TCP-Port

PDUs caused by invalid destination UDP-Port

<span id="page-49-0"></span>**8.2.4 SoAd\_ConfigType**

*Kind* Structure

*Available via* SoAd.h

*Kind* Type *Derived from* uint8

*Available via* SoAd.h

*Elements*

c*()*

*Range*

c*()*

*Name* SoAd\_ConfigType

<span id="page-49-1"></span>**8.2.5 SoAd\_MeasurementIdxType**

*Name* SoAd\_MeasurementIdxType

SOAD\_MEAS\_ RESERVED\_1

SOAD\_MEAS\_ RESERVED\_2

SOAD\_MEAS\_ RESERVED\_3

*Description* Index to select specific measurement data

**[SWS\_SoAd\_00210] Definition of datatype SoAd\_ConfigType** d

specific.

**[SWS\_SoAd\_91010] Definition of datatype SoAd\_MeasurementIdxType** d

*Comment* The content of the configuration data structure is implementation

<span id="page-49-3"></span>SOAD\_MEAS\_DROP\_TCP 0x01 Measurement index of dropped

SOAD\_MEAS\_DROP\_UDP 0x02 Measurement index of dropped

SOAD\_MEAS\_ALL 0xFF represents all measurement

50 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

0x03-0x7F reserved by AUTOSAR

0x80-0xEF Vendor specific range

0xF0-0xFE reserved by AUTOSAR (future use)

indexes

<span id="page-49-2"></span>implementation specific *Type* –

*Description* Configuration data structure of the SoAd module.

<span id="page-50-0"></span>**8.3 Function definitions**

<span id="page-50-2"></span>**8.3.1.1 SoAd\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* SoAd.h

*Service Name* SoAd\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

ture for subsequent API calls.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void SoAd\_Init (

)

*Description* Initializes the Socket Adaptor.

<span id="page-50-3"></span>**8.3.1.2 SoAd\_Init**

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* SoAd\_GetVersionInfo

*Syntax* void SoAd\_GetVersionInfo (

)

*Description* Returns the version information.

**[SWS\_SoAd\_00093] Definition of API function SoAd\_Init** d

<span id="page-50-4"></span>[const SoAd\\_ConfigType\\*](#page-49-2) SoAdConfigPtr

*Parameters (in)* SoAdConfigPtr Pointer to the configuration data of the SoAd module.

**[SWS\_SoAd\_00211]** d[SoAd\\_Init](#page-50-4)() shall store the access to the configuration struc-

**[SWS\_SoAd\_00723]** d[SoAd\\_Init](#page-50-4)() initializes all global variables of a Socket Adaptor instance and puts all socket connections into the state SOAD\_SOCON\_OFFLINE.c*()*

51 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**[SWS\_SoAd\_00096] Definition of API function SoAd\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-50-1"></span>**8.3.1 General**

**[SWS\_SoAd\_00216]** dIf development error detection is enabled: [SoAd\\_Init](#page-50-4)() shall check the parameter SoAdConfigPtr for containing a valid configuration. If the check fails, [SoAd\\_Init](#page-50-4)() shall raise the development error SOAD\_E\_INIT\_FAILED.c*()*

**[SWS\_SoAd\_00091] Definition of API function SoAd\_IfTransmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

[Transmit](#page-51-3)() shall raise the development error SOAD\_E\_INV\_PDUID.c*()*

**[SWS\_SoAd\_00213]** dIf development error detection is enabled: [SoAd\\_IfTrans](#page-51-3)[mit](#page-51-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_IfTransmit](#page-51-3)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00214]** dIf development error detection is enabled: [SoAd\\_IfTrans](#page-51-3)[mit](#page-51-3)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_If-](#page-51-3)

<span id="page-51-2"></span>**[SWS\_SoAd\_00732]** dSoAd shall only consider PduInfoPtr->SduDataPtr set to NULL\_PTR as valid if SoAdIfTriggerTransmit is set to TRUE for the respective upper

**[SWS\_SoAd\_00653]** dThe service [SoAd\\_IfTransmit](#page-51-3)() shall skip the transmit request and return E\_NOT\_OK if there is already an IF or TP transmission ongoing on the

Note: An IF transmission is considered as ongoing until [SoAd\\_IfTransmit](#page-51-3)() returns. A TP transmission is considered as ongoing until SoAd calls [<Up>\\_SoAdTpTxConfir-](#page-87-1)

52 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-51-3"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

<span id="page-51-0"></span>**8.3.2 Normal Operation**

<span id="page-51-1"></span>**8.3.2.1 SoAd\_IfTransmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

layer.c*[\(SRS\\_BSW\\_00337\)](#page-16-9)*

[mation\(\).](#page-87-1)

related socket identified by TxPduId.c*()*

c*()*

*Sync/Async* Synchronous

*Service Name* SoAd\_IfTransmit

*Syntax* Std\_ReturnType SoAd\_IfTransmit (

)

*Description* Requests transmission of a PDU.

transmitted (after requesting the newest data from the related

<span id="page-52-0"></span>**8.3.2.2 SoAd\_IfRoutingGroupTransmit**

*Service Name* SoAd\_IfRoutingGroupTransmit

)

*Service ID [hex]* 0x1D

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c*()*

opment error SOAD\_E\_INV\_ARG.c*()*

<span id="page-52-1"></span>**8.3.2.3 SoAd\_IfSpecificRoutingGroupTransmit**

*Service Name* SoAd\_IfSpecificRoutingGroupTransmit

)

*Service ID [hex]* 0x1f

*Sync/Async* Asynchronous *Reentrancy* Reentrant

c*()*

**Transmit** d

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SoAd\_IfRoutingGroupTransmit (

*Return value* Std\_ReturnType Result of operation

data from the related upper layer.

<span id="page-52-2"></span>[SoAd\\_RoutingGroupIdType](#page-48-2) id

*Parameters (in)* id routing group identifier indirectly specifying PDUs to be

*Description* Triggers the transmission of all If-TxPDUs identified by the parameter id after requesting the

**[SWS\_SoAd\_00661]** dIf development error detection is enabled: [SoAd\\_IfRouting-](#page-52-2)[GroupTransmit](#page-52-2)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_IfRoutingGroupTransmit](#page-52-2)() shall raise the development

**[SWS\_SoAd\_00658]** dIf development error detection is enabled: [SoAd\\_IfRouting-](#page-52-2)[GroupTransmit](#page-52-2)() shall check parameter id for being valid (i.e. id refers a routing group that has configuration parameter [SoAdRoutingGroupTxTriggerable](#page-141-1) set to TRUE). If the check fails, [SoAd\\_IfRoutingGroupTransmit](#page-52-2)() shall raise the devel-

**[SWS\_SoAd\_00711] Definition of API function SoAd\_IfSpecificRoutingGroup**

<span id="page-52-3"></span>5

53 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Syntax* Std\_ReturnType SoAd\_IfSpecificRoutingGroupTransmit ( [SoAd\\_RoutingGroupIdType](#page-48-2) id, [SoAd\\_SoConIdType](#page-47-4) SoConId

upper layer).

E\_OK The request was successful E\_NOT\_OK The request was not successful.

**[SWS\_SoAd\_00656] Definition of API function SoAd\_IfRoutingGroupTransmit** d

transmitted (after requesting the newest data from the related

4

*Return value* Std\_ReturnType E\_OK The request was successful.

raise the development error SOAD\_E\_UNINIT.c*()*

raise the development error SOAD\_E\_INV\_ARG.c*()*

*Syntax* Std\_ReturnType SoAd\_TpTransmit (

)

*Description* Requests transmission of a PDU.

<span id="page-53-1"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Description* Triggers the transmission of all If-TxPDUs identified by the parameter id on the socket

**[SWS\_SoAd\_00712]** dIf development error detection is enabled: [SoAd\\_IfSpecifi](#page-52-3)[cRoutingGroupTransmit](#page-52-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_IfSpecificRoutingGroupTransmit](#page-52-3)() shall

**[SWS\_SoAd\_00713]** dIf development error detection is enabled: [SoAd\\_IfSpecifi](#page-52-3)[cRoutingGroupTransmit](#page-52-3)() shall check parameter id for being valid (i.e. id refers a routing group that has configuration parameter [SoAdRoutingGroupTxTriggerable](#page-141-1) set to TRUE). If the check fails, [SoAd\\_IfSpecificRoutingGroupTransmit](#page-52-3)() shall

**[SWS\_SoAd\_00105] Definition of API function SoAd\_TpTransmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

54 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Parameters (in)*

c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

<span id="page-53-0"></span>**8.3.2.4 SoAd\_TpTransmit**

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

c*()*

*Sync/Async* Synchronous

*Service Name* SoAd\_TpTransmit

upper layer).

id routing group identifier indirectly specifying PDUs to be

SoConId socket connection index specifying the socket connection on which the PDUs shall be transmitted

connection specified by SoConId after requesting the data from the related upper layer.

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK The request was not successful.

**[SWS\_SoAd\_00224]** dIf development error detection is enabled: [SoAd\\_TpTrans](#page-53-1)[mit](#page-53-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_TpTransmit](#page-53-1)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00237]** dIf development error detection is enabled: [SoAd\\_TpTrans](#page-53-1)[mit](#page-53-1)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_Tp-](#page-53-1)

**[SWS\_SoAd\_00650]** dThe service [SoAd\\_TpTransmit](#page-53-1)() shall skip the transmit request and return E\_NOT\_OK if there is already an IF or TP transmission ongoing on the

[Transmit](#page-53-1)() shall raise the development error SOAD\_E\_INV\_PDUID.c*()*

Note: No TxConfirmation is required when [SoAd\\_TpTransmit](#page-53-1)() failed.

**[SWS\_SoAd\_00522] Definition of API function SoAd\_TpCancelTransmit** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

**[SWS\_SoAd\_00605]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-54-2)[Transmit](#page-54-2)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_TpCancelTransmit](#page-54-2)() shall raise the development error

**[SWS\_SoAd\_00606]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-54-2)[Transmit](#page-54-2)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_-](#page-54-2) [TpCancelTransmit](#page-54-2)() shall raise the development error SOAD\_E\_INV\_PDUID.c*()*

55 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

E\_NOT\_OK: Cancellation was rejected by the destination module.

related socket identified by TxPduId.c*()*

<span id="page-54-0"></span>**8.3.3 Transmit/Receive Cancelation API**

<span id="page-54-1"></span>**8.3.3.1 SoAd\_TpCancelTransmit**

*Service Name* SoAd\_TpCancelTransmit

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c*()*

c*()*

*Sync/Async* Synchronous

<span id="page-54-2"></span>)

module.

*Syntax* Std\_ReturnType SoAd\_TpCancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-55-0"></span>**8.3.3.2 SoAd\_TpCancelReceive**

*Service Name* SoAd\_TpCancelReceive

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c*()*

<span id="page-55-1"></span>**8.3.4 Information and Control API**

*Service Name* SoAd\_GetSoConId

*Syntax* Std\_ReturnType SoAd\_GetSoConId (

)

<span id="page-55-4"></span>PduIdType TxPduId,

<span id="page-55-2"></span>**8.3.4.1 SoAd\_GetSoConId**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-55-3"></span>)

module.

*Syntax* Std\_ReturnType SoAd\_TpCancelReceive ( PduIdType RxPduId

**[SWS\_SoAd\_00521] Definition of API function SoAd\_TpCancelReceive** d

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

**[SWS\_SoAd\_00607]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-55-3)[Receive](#page-55-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_TpCancelReceive](#page-55-3)() shall raise the development error

**[SWS\_SoAd\_00608]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-55-3)[Receive](#page-55-3)() shall check parameter RxPduId for being valid. If the check fails, [SoAd\\_-](#page-55-3) [TpCancelReceive](#page-55-3)() shall raise the development error SOAD\_E\_INV\_PDUID.c*()*

**[SWS\_SoAd\_00509] Definition of API function SoAd\_GetSoConId** d

[SoAd\\_SoConIdType\\*](#page-47-4) SoConIdPtr

*Parameters (in)* TxPduId Transmit PduId specifying the SoAd socket connection for which

5

56 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

the socket connection index shall be returned.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

4 *Parameters (out)* SoConIdPtr Pointer to memory receiving the socket connection index asked for.

**[SWS\_SoAd\_00609]** dIf development error detection is enabled: [SoAd\\_GetSo-](#page-55-4)[ConId](#page-55-4)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_GetSoConId](#page-55-4)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00724]** dIn case [SoAd\\_GetSoConId](#page-55-4)() is called with a TxPduId related to a SoAdPduRoute with a fan-out (i.e. multiple [SoAdPduRouteDest](#page-138-1) specified),

**[SWS\_SoAd\_00610]** dIf development error detection is enabled: [SoAd\\_GetSo-](#page-55-4)[ConId](#page-55-4)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_-](#page-55-4)

*Parameters (in)* SoConId socket connection index specifying the socket connection which

**[SWS\_SoAd\_00615]** dIf development error detection is enabled: [SoAd\\_OpenSoCon](#page-56-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails,

57 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[SoAd\\_OpenSoCon](#page-56-1)() shall raise the development error SOAD\_E\_UNINIT.c*()*

shall be opened

E\_OK The request was successful E\_NOT\_OK The request was not successful.

[SoAd\\_GetSoConId](#page-55-4)() shall skip further processings and return E\_NOT\_OK.c*()*

[GetSoConId](#page-55-4)() shall raise the development error SOAD\_E\_INV\_PDUID.c*()*

**[SWS\_SoAd\_00510] Definition of API function SoAd\_OpenSoCon** d

<span id="page-56-1"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId

E\_OK The request was successful E\_NOT\_OK The request was not successful

*Return value* Std\_ReturnType Result of operation

*Available via* SoAd.h

<span id="page-56-0"></span>**8.3.4.2 SoAd\_OpenSoCon**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* SoAd\_OpenSoCon

*Syntax* Std\_ReturnType SoAd\_OpenSoCon (

*Return value* Std\_ReturnType Result of operation

*Description* This service opens the socket connection specified by SoConId.

)

c*()*

*Description* Returns socket connection index related to the specified TxPduId.

**[SWS\_SoAd\_00611]** dIf development error detection is enabled: [SoAd\\_OpenSoCon](#page-56-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_OpenSoCon](#page-56-1)()

**[SWS\_SoAd\_00528]** dIf development error detection is enabled: In case [SoAd\\_OpenSoCon](#page-56-1)() is called for a socket connection with configuration parameter [SoAdSocketAutomaticSoConSetup](#page-113-0) set to "TRUE" the development error

SoConId socket connection index specifying the socket connection which

abort TRUE: socket connection will immediately be terminated. FALSE:

E\_OK The request was successful E\_NOT\_OK The request was not successful.

using this socket connection.

socket connection will be terminated if no other upper layer is

shall be closed

**[SWS\_SoAd\_00616]** dIf development error detection is enabled: [SoAd\\_CloseSo-](#page-57-1)[Con](#page-57-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_CloseSoCon](#page-57-1)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00612]** dIf development error detection is enabled: [SoAd\\_CloseSo-](#page-57-1)[Con](#page-57-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_Clos-](#page-57-1)

**[SWS\_SoAd\_00529]** dIf development error detection is enabled: In case [SoAd\\_Clos](#page-57-1)[eSoCon](#page-57-1)() is called for a socket connection with configuration parameter [SoAdSock](#page-113-0)[etAutomaticSoConSetup](#page-113-0) set to "TRUE" the development error SOAD\_E\_INV\_ARG

58 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**[SWS\_SoAd\_00511] Definition of API function SoAd\_CloseSoCon** d

<span id="page-57-1"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId,

shall raise the development error SOAD\_E\_INV\_ARG.c*()*

SOAD\_E\_INV\_ARG shall be raised.c*()*

<span id="page-57-0"></span>**8.3.4.3 SoAd\_CloseSoCon**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

shall be raised.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* SoAd\_CloseSoCon

*Syntax* Std\_ReturnType SoAd\_CloseSoCon (

)

boolean abort

*Return value* Std\_ReturnType Result of operation

*Description* This service closes the socket connection specified by SoConId.

[eSoCon](#page-57-1)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

<span id="page-58-1"></span>**8.3.4.4 SoAd\_GetSoConMode**

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Return value* None

*Available via* SoAd.h

c*()*

d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* SoAd\_GetSoConMode

*Syntax* void SoAd\_GetSoConMode (

)

<span id="page-58-2"></span>**8.3.4.5 SoAd\_RequestIpAddrAssignment**

*Service Name* SoAd\_RequestIpAddrAssignment

)

*Service ID [hex]* 0x0A

*Parameters (in)*

*Sync/Async* Asynchronous

**[SWS\_SoAd\_91001] Definition of API function SoAd\_GetSoConMode** d

*Parameters (in)* SoConId socket connection index specifying the socket connection for

*Parameters (out)* ModePtr Pointer to memory where the socket connection state shall be stored.

**[SWS\_SoAd\_00520] Definition of API function SoAd\_RequestIpAddrAssignment**

<span id="page-58-0"></span>const TcpIp\_SockAddrType\* LocalIpAddrPtr,

const TcpIp\_SockAddrType\* DefaultRouterPtr

SoConId Socket connection index specifying the socket connection for which the IP address shall be set Type Type of IP address assignment which shall be initiated. LocalIpAddrPtr Pointer to structure containing the IP address which shall be

Netmask Network mask of IPv4 address or address prefix of IPv6 address

NULL\_PTR otherwise.

STATIC. 5

59 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

assigned to the EthIf controller indirectly specified via SoConId. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

in CIDR Notation. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_

which the state shall be returned.

[SoAd\\_SoConIdType](#page-47-4) SoConId, [SoAd\\_SoConModeType\\*](#page-48-3) ModePtr

*Description* Returns current state of the socket connection specified by SoConId.

*Syntax* Std\_ReturnType SoAd\_RequestIpAddrAssignment ( [SoAd\\_SoConIdType](#page-47-4) SoConId, TcpIp\_IpAddrAssignmentType Type,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

uint8 Netmask,

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted

connection specified by SoConId is initiated.

*Description* By this API service the local IP address assignment which shall be used for the socket

**[SWS\_SoAd\_00613]** dIf development error detection is enabled: [SoAd\\_RequestI](#page-58-0)[pAddrAssignment](#page-58-0)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_RequestIpAddrAssignment](#page-58-0)() shall raise the development

**[SWS\_SoAd\_00617]** dIf development error detection is enabled, [SoAd\\_RequestI](#page-58-0)[pAddrAssignment](#page-58-0)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_RequestIpAddrAssignment](#page-58-0)() shall raise the development error

**[SWS\_SoAd\_00536] Definition of API function SoAd\_ReleaseIpAddrAssignment**

*Parameters (in)* SoConId socket connection index specifying the socket connection for

*Description* By this API service the local IP address assignment used for the socket connection specified by

**[SWS\_SoAd\_00618]** dIf development error detection is enabled: [SoAd\\_Relea](#page-59-1)[seIpAddrAssignment](#page-59-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously

60 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-59-1"></span>which the IP address shall be released

E\_NOT\_OK: The request has not been accepted

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c*()*

SOAD\_E\_INV\_ARG.c*()*

*Service ID [hex]* 0x0B

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-59-0"></span>**8.3.4.6 SoAd\_ReleaseIpAddrAssignment**

*Service Name* SoAd\_ReleaseIpAddrAssignment

)

*Syntax* Std\_ReturnType SoAd\_ReleaseIpAddrAssignment ( [SoAd\\_SoConIdType](#page-47-4) SoConId

*Return value* Std\_ReturnType E\_OK: The request has been accepted

SoConId is released.

c*()*

d

c*()*

DefaultRouterPtr Pointer to structure containing the IP address of the default router

E\_NOT\_OK: The request has not been accepted

(gateway) which shall be assigned. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ ASSIGNMENT\_STATIC, can be set to NULL\_PTR otherwise.

called. If the check fails, [SoAd\\_ReleaseIpAddrAssignment](#page-59-1)() shall raise the devel-

**[SWS\_SoAd\_00619]** dIf development error detection is enabled: [SoAd\\_Relea](#page-59-1)[seIpAddrAssignment](#page-59-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_ReleaseIpAddrAssignment](#page-59-1)() shall raise the development error

**[SWS\_SoAd\_00506] Definition of API function SoAd\_GetLocalAddr** d

TcpIp\_SockAddrType\* LocalAddrPtr,

TcpIp\_SockAddrType\* DefaultRouterPtr

*Parameters (in)* SoConId socket connection index representing the SoAd socket connection

for which the actual local IP address shall be obtained.

is stored. The struct member domain shall be set by the caller of the API to the desired TcpIp\_DomainType and it shall be ensured by the caller that the struct is large enough to store an address of

(gateway) is stored (struct member "port" is not used and of arbitrary value). The struct must be of the same type and size as

address prefix of IPv6 address in CIDR Notation is stored

LocalAddrPtr Pointer to a struct where the local address (IP address and port)

the selected type (INET or INET6).

E\_OK The request was successful E\_NOT\_OK The request was not successful.

DefaultRouterPtr Pointer to struct where the IP address of the default router

LocalAddrPtr.

*Parameters (out)* NetmaskPtr Pointer to memory where Network mask of IPv4 address or

*Description* Retrieves the local address (IP address and port) actually used for the SoAd socket connection

**[SWS\_SoAd\_00621]** dIf development error detection is enabled: [SoAd\\_GetLocal-](#page-60-1)[Addr](#page-60-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_GetLocalAddr](#page-60-1)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00620]** dIf development error detection is enabled: [SoAd\\_GetLocal-](#page-60-1)[Addr](#page-60-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_Get-](#page-60-1)

61 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[LocalAddr](#page-60-1)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

specified by SoConId, the netmask and default router

<span id="page-60-1"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId,

uint8\* NetmaskPtr,

opment error SOAD\_E\_UNINIT.c*()*

<span id="page-60-0"></span>**8.3.4.7 SoAd\_GetLocalAddr**

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* SoAd.h

c*()*

*Parameters (inout)*

*Service Name* SoAd\_GetLocalAddr

)

*Syntax* Std\_ReturnType SoAd\_GetLocalAddr (

*Return value* Std\_ReturnType Result of operation

SOAD\_E\_INV\_ARG.c*()*

connection for which the physical source address of the related

for which the actually specified remote address shall be obtained.

EthIf controller shall be obtained.

E\_OK The request was successful E\_NOT\_OK The request was not successful.

address) in network byte order is stored

<span id="page-61-0"></span>**8.3.4.8 SoAd\_GetPhysAddr**

*Service ID [hex]* 0x0D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c*()*

<span id="page-61-1"></span>**8.3.4.9 SoAd\_GetRemoteAddr**

*Service ID [hex]* 0x1C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* SoAd\_GetRemoteAddr

)

*Syntax* Std\_ReturnType SoAd\_GetRemoteAddr (

c*()*

*Service Name* SoAd\_GetPhysAddr

)

*Syntax* Std\_ReturnType SoAd\_GetPhysAddr (

*Return value* Std\_ReturnType Result of operation

connection specified by SoConId.

**[SWS\_SoAd\_00507] Definition of API function SoAd\_GetPhysAddr** d

*Parameters (in)* SoConId socket connection index representing the SoAd socket

*Description* Retrieves the physical source address of the EthIf controller used by the SoAd socket

*Parameters (out)* PhysAddrPtr Pointer to the memory where the physical source address (MAC

**[SWS\_SoAd\_00623]** dIf development error detection is enabled: [SoAd\\_Get-](#page-61-2)[PhysAddr](#page-61-2)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_GetPhysAddr](#page-61-2)() shall raise the development error

**[SWS\_SoAd\_00622]** dIf development error detection is enabled: [SoAd\\_Get-](#page-61-2)[PhysAddr](#page-61-2)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_-](#page-61-2)

*Parameters (in)* SoConId socket connection index representing the SoAd socket connection

5

62 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[GetPhysAddr](#page-61-2)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

**[SWS\_SoAd\_00655] Definition of API function SoAd\_GetRemoteAddr** d

<span id="page-61-3"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId, TcpIp\_SockAddrType\* IpAddrPtr

<span id="page-61-2"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId, uint8\* PhysAddrPtr

4

address and port) is stored.

E\_OK The request was successful E\_NOT\_OK The request was not successful.

*Parameters (out)* IpAddrPtr Pointer to a struct where the retrieved remote address (IP

*Description* Retrieves the remote address (IP address and port) actually used for the SoAd socket

**[SWS\_SoAd\_00659]** dIf development error detection is enabled: [SoAd\\_Ge](#page-61-3)[tRemoteAddr](#page-61-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_GetRemoteAddr](#page-61-3)() shall raise the development error

**[SWS\_SoAd\_00660]** dIf development error detection is enabled: [SoAd\\_Ge](#page-61-3)[tRemoteAddr](#page-61-3)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_GetRemoteAddr](#page-61-3)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

**[SWS\_SoAd\_00666]** d[SoAd\\_GetRemoteAddr](#page-61-3)() shall immediately return E\_NOT\_OK if the remote address of the socket connection specified by parameter SoConId is not

**[SWS\_SoAd\_00664]** dAt [SoAd\\_GetRemoteAddr](#page-61-3)() SoAd shall retrieve the remote address (IP address and port) actually used for the socket connection specified by pa-

**[SWS\_SoAd\_00698]** d[SoAd\\_GetRemoteAddr](#page-61-3)() shall refuse the request if the domain set in IpAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service [SoAd\\_GetRemoteAddr](#page-61-3)() shall also raise the

*Parameters (in)* id routing group identifier specifying the routing group to be enabled 5

63 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**[SWS\_SoAd\_00516] Definition of API function SoAd\_EnableRouting** d

<span id="page-62-1"></span>[SoAd\\_RoutingGroupIdType](#page-48-2) id

*Return value* Std\_ReturnType Result of operation

connection specified by SoConId

*Parameters (inout)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c*()*

rameter SoConId.c*()*

development error SOAD\_E\_INV\_ARG.c*()*

<span id="page-62-0"></span>**8.3.4.10 SoAd\_EnableRouting**

*Service Name* SoAd\_EnableRouting

*Service ID [hex]* 0x0E *Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType SoAd\_EnableRouting (

c*()*

set.c*()*

4

*Description* Enables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by

**[SWS\_SoAd\_00624]** dIf development error detection is enabled: [SoAd\\_EnableR](#page-62-1)[outing](#page-62-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_EnableRouting](#page-62-1)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00625]** dIf development error detection is enabled: [SoAd\\_EnableR](#page-62-1)[outing](#page-62-1)() shall check parameter id for being valid. If the check fails, [SoAd\\_EnableR-](#page-62-1)

**[SWS\_SoAd\_00714] Definition of API function SoAd\_EnableSpecificRouting** d

*Parameters (in)* id routing group identifier specifying the routing group to be enabled

*Description* Enables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id only on the socket connection identified by SoConId.

**[SWS\_SoAd\_00715]** dIf development error detection is enabled: [SoAd\\_Enable-](#page-63-1)[SpecificRouting](#page-63-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_EnableSpecificRouting](#page-63-1)() shall raise the development er-

64 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoConId socket connection index specifying the socket connection on

which the routing group shall be enabled

E\_NOT\_OK The request was not successful.

[outing](#page-62-1)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

*Syntax* Std\_ReturnType SoAd\_EnableSpecificRouting (

*Return value* Std\_ReturnType E\_OK The request was successful.

<span id="page-63-1"></span>[SoAd\\_RoutingGroupIdType](#page-48-2) id, [SoAd\\_SoConIdType](#page-47-4) SoConId

E\_OK The request was successful E\_NOT\_OK The request was not successful.

parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way around specified

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

c*()*

*Return value* Std\_ReturnType Result of operation

by a SocketRoute.

<span id="page-63-0"></span>**8.3.4.11 SoAd\_EnableSpecificRouting**

*Service Name* SoAd\_EnableSpecificRouting

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

ror SOAD\_E\_UNINIT.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_SoAd\_00716]** dIf development error detection is enabled: [SoAd\\_Ena](#page-63-1)[bleSpecificRouting](#page-63-1)() shall check parameter id for being valid. If the check fails, [SoAd\\_EnableSpecificRouting](#page-63-1)() shall raise the development error

*Parameters (in)* id routing group identifier specifying the routing group to be disabled

*Description* Disables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by

**[SWS\_SoAd\_00627]** dIf development error detection is enabled: [SoAd\\_DisableR](#page-64-1)[outing](#page-64-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_DisableRouting](#page-64-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00626]** dIf development error detection is enabled: [SoAd\\_DisableR](#page-64-1)[outing](#page-64-1)() shall check parameter id for being valid. If the check fails, [SoAd\\_DisableR-](#page-64-1)

65 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[outing](#page-64-1)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

E\_OK The request was successful E\_NOT\_OK The request was not successful.

parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way around specified

**[SWS\_SoAd\_00517] Definition of API function SoAd\_DisableRouting** d

<span id="page-64-1"></span>[SoAd\\_RoutingGroupIdType](#page-48-2) id

SOAD\_E\_INV\_ARG.c*()*

*Service ID [hex]* 0x0F

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-64-0"></span>**8.3.4.12 SoAd\_DisableRouting**

*Service Name* SoAd\_DisableRouting

)

*Syntax* Std\_ReturnType SoAd\_DisableRouting (

*Return value* Std\_ReturnType Result of operation

by a SocketRoute.

<span id="page-65-0"></span>**8.3.4.13 SoAd\_DisableSpecificRouting**

*Service Name* SoAd\_DisableSpecificRouting

)

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c*()*

SOAD\_E\_INV\_ARG.c*()*

*Service ID [hex]* 0x10

*Sync/Async* Synchronous

<span id="page-65-1"></span>**8.3.4.14 SoAd\_SetRemoteAddr**

*Service Name* SoAd\_SetRemoteAddr

)

*Syntax* Std\_ReturnType SoAd\_SetRemoteAddr (

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SoAd\_DisableSpecificRouting (

*Return value* Std\_ReturnType E\_OK The request was successful.

<span id="page-65-3"></span>[SoAd\\_RoutingGroupIdType](#page-48-2) id, [SoAd\\_SoConIdType](#page-47-4) SoConId

**[SWS\_SoAd\_00717] Definition of API function SoAd\_DisableSpecificRouting** d

*Parameters (in)* id routing group identifier specifying the routing group to be disabled

*Description* Disables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id only on the socket connection identified by SoConId.

**[SWS\_SoAd\_00718]** dIf development error detection is enabled: [SoAd\\_Disable-](#page-65-3)[SpecificRouting](#page-65-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_DisableSpecificRouting](#page-65-3)() shall raise the development

**[SWS\_SoAd\_00719]** dIf development error detection is enabled: [SoAd\\_Dis](#page-65-3)[ableSpecificRouting](#page-65-3)() shall check parameter id for being valid. If the check fails, [SoAd\\_DisableSpecificRouting](#page-65-3)() shall raise the development error

**[SWS\_SoAd\_00515] Definition of API function SoAd\_SetRemoteAddr** d

const TcpIp\_SockAddrType\* RemoteAddrPtr

*Parameters (in)* SoConId socket connection index specifying the socket connection for

5

66 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

which the remote address shall be set

<span id="page-65-2"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

SoConId socket connection index specifying the socket connection on

which the routing group shall be disabled

E\_NOT\_OK The request was not successful.

4

*Description* By this API service the remote address (IP address and port) of the specified socket connection

**[SWS\_SoAd\_00628]** dIf development error detection is enabled: [SoAd\\_Se](#page-65-2)[tRemoteAddr](#page-65-2)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_SetRemoteAddr](#page-65-2)() shall raise the development error

**[SWS\_SoAd\_00531]** dIf development error detection is enabled and SoConId refers to a socket connection with configuration parameter [SoAdSocketAutomaticSoCon-](#page-113-0)[Setup](#page-113-0) set to TRUE, the function [SoAd\\_SetRemoteAddr](#page-65-2)() shall raise the development

<span id="page-66-0"></span>**[SWS\_SoAd\_00532]** dThe function [SoAd\\_SetRemoteAddr](#page-65-2)() shall only proceed if SoConId refers to a socket connection which is not currently locked by the SoAd. If it is locked, the request shall be rejected and E\_NOT\_OK shall be returned.c*[\(SRS\\_-](#page-16-1)*

**[SWS\_SoAd\_00533]** dThe function [SoAd\\_SetRemoteAddr](#page-65-2)() shall set the remote address of the socket connection referred by parameter SoConId according to the IP

**[SWS\_SoAd\_00687]** dIf the function [SoAd\\_SetRemoteAddr](#page-65-2)() is used to set the remote address of a socket connection that is in the mode SOAD\_SOCON\_ONLINE to a value that contains wildcards, SoAd shall change the mode of the socket connection to

**[SWS\_SoAd\_00699]** d[SoAd\\_SetRemoteAddr](#page-65-2)() shall refuse the request if the domain set in RemoteAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service [SoAd\\_SetRemoteAddr](#page-65-2)() shall also

67 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

address and port specified by parameter RemoteAddrPtr.c*()*

raise the development error SOAD\_E\_INV\_ARG.c*()*

*Return value* Std\_ReturnType E\_OK: The request has been accepted

shall be set.

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c*()*

*[Eth\\_00085\)](#page-16-1)*

error SOAD\_E\_INV\_ARG.c*()*

SOAD\_SOCON\_RECONNECT.c*()*

c*()*

RemoteAddrPtr Struct containint the IP address and port to be set.

E\_NOT\_OK: The request has not been accepted

<span id="page-67-0"></span>**8.3.4.15 SoAd\_SetUniqueRemoteAddr**

*Service Name* SoAd\_SetUniqueRemoteAddr

)

*Service ID [hex]* 0x1e

*Parameters (inout)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c*()*

SOAD\_E\_INV\_ARGc*()*

in [SWS\_SoAd\_00680]

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType SoAd\_SetUniqueRemoteAddr (

<span id="page-67-1"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Return value* Std\_ReturnType E\_OK: The request was accepted.

**[SWS\_SoAd\_00671] Definition of API function SoAd\_SetUniqueRemoteAddr** d

const TcpIp\_SockAddrType\* RemoteAddrPtr, [SoAd\\_SoConIdType\\*](#page-47-4) AssignedSoConIdPtr

SoConId Index of any socket connection that is part of the SoAdSocket

connection configured with the remote address (RemoteAddrPtr)

E\_NOT\_OK: The request was rejected, AssignedSoConIdPtr

RemoteAddrPtr Pointer to the structure containing the requested remote IP

ConnectionGroup.

address and port.

shall be stored.

remains unchanged.

Group where the specified remote address (IP address and port) is set or assign the remote address to an unused socket connection from the same SoAdSocketConnectionGroup.

*Parameters (out)* AssignedSoConIdPtr Pointer to the SoAd\_SoConIdType where the index of the socket

*Description* This API service shall either return the socket connection index of the SoAdSocketConnection

**[SWS\_SoAd\_00672]** dIf development error detection is enabled: [SoAd\\_SetUni](#page-67-1)[queRemoteAddr](#page-67-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_SetUniqueRemoteAddr](#page-67-1)() shall raise the development error

**[SWS\_SoAd\_00673]** dIf development error detection is enabled: [SoAd\\_SetU](#page-67-1)[niqueRemoteAddr](#page-67-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_SetUniqueRemoteAddr](#page-67-1)() shall raise the development error

**[SWS\_SoAd\_00675]** dThe function [SoAd\\_SetUniqueRemoteAddr](#page-67-1)() shall check if one of the socket connections of the socket connection group, identified by SoConId, is already configured with the address specified by RemoteAddrPtr. In this case, it shall return the socket connection index via AssignedSoConIdPtr and return E\_OK.c*()*

**[SWS\_SoAd\_00676]** dIf no socket connection is already configured with the address

1. choose an unused socket connection using the best match algorithm described

3. set AssignedSoConIdPtr to the index of the chosen socket connection and

68 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

specified by RemoteAddrPtr, [SoAd\\_SetUniqueRemoteAddr](#page-67-1)() shall:

2. set it to the remote address specified by RemoteAddrPtr

A socket connection is "unused" if its actual remote address has an IP address wildcard

**[SWS\_SoAd\_00678]** d[SoAd\\_SetUniqueRemoteAddr](#page-67-1)() shall reject the request and return E\_NOT\_OK if there are no unused socket connections within the socket connec-

**[SWS\_SoAd\_00700]** d[SoAd\\_SetUniqueRemoteAddr](#page-67-1)() shall refuse the request if the domain set in RemoteAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service [SoAd\\_SetUniqueRemoteAddr](#page-67-1)()

**[SWS\_SoAd\_00733] Definition of API function SoAd\_ReleaseRemoteAddr** d

*Parameters (in)* SoConId Index of the socket connection for which the remote address shall be released.

*Description* By this API service the remote address (IP address and port) of the specified socket connection shall be released, i.e. set back to the configured remote address setting.

<span id="page-68-2"></span>**[SWS\_SoAd\_00744]** dIf development error detection is enabled and SoConId refers to a socket connection with configuration parameter [SoAdSocketAutomaticSoCon-](#page-113-0)[Setup](#page-113-0) set to TRUE, the function [SoAd\\_ReleaseRemoteAddr](#page-68-0)() shall raise the devel-

<span id="page-68-3"></span>**[SWS\_SoAd\_00745]** dThe function [SoAd\\_ReleaseRemoteAddr](#page-68-0)() shall only immediately proceed if the SoConId refers to a socket connection which is not currently locked by the SoAd. If it is locked, the request shall be postponed to the [SoAd\\_Main-](#page-79-3)

<span id="page-68-4"></span>**[SWS\_SoAd\_00746]** dThe function [SoAd\\_ReleaseRemoteAddr](#page-68-0)() shall reset the remote address of the socket connection referred by parameter SoConId to the config-

69 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[Function](#page-79-3)() and executed once the lock is released.c*[\(SRS\\_Eth\\_00085\)](#page-16-1)*

shall also raise the development error SOAD\_E\_INV\_ARG.c*()*

<span id="page-68-0"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

4. return E\_OK.

and/or port wildcard.c*()*

tion group identified by SoConId.c*()*

<span id="page-68-1"></span>**8.3.4.16 SoAd\_ReleaseRemoteAddr**

*Service Name* SoAd\_ReleaseRemoteAddr

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

c*()*

*Sync/Async* Synchronous

*Syntax* void SoAd\_ReleaseRemoteAddr (

opment error SOAD\_E\_INV\_ARG.c*[\(SRS\\_BSW\\_00337\)](#page-16-9)*

ured remote address setting.c*[\(SRS\\_Eth\\_00085\)](#page-16-1)*

Note: The intention is to roll back to a wildcard configuration after it was set via [SoAd\\_-](#page-67-1)

**[SWS\_SoAd\_00508] Definition of API function SoAd\_TpChangeParameter** d

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

**[SWS\_SoAd\_00730]** d[SoAd\\_TpChangeParameter](#page-69-2)() shall always reject requests by

**[SWS\_SoAd\_00681] Definition of API function SoAd\_ReadDhcpHostNameOption**

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

[SetUniqueRemoteAddr](#page-67-1)().

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

returning E\_NOT\_OK.c*()*

*Service ID [hex]* 0x1A *Sync/Async* Synchronous

*Parameters (in)*

c*()*

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-69-0"></span>**8.3.4.17 SoAd\_TpChangeParameter**

*Service Name* SoAd\_TpChangeParameter

)

<span id="page-69-1"></span>**8.3.4.18 SoAd\_ReadDhcpHostNameOption**

*Service Name* SoAd\_ReadDhcpHostNameOption

)

*Syntax* Std\_ReturnType SoAd\_ReadDhcpHostNameOption ( [SoAd\\_SoConIdType](#page-47-4) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Parameters (in)* SoConId socket connection index specifying the socket connection for

5

70 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

which the hostname shall be read

<span id="page-69-3"></span>uint8\* length, uint8\* data

*Syntax* Std\_ReturnType SoAd\_TpChangeParameter ( PduIdType id,

uint16 value

<span id="page-69-2"></span>TPParameterType parameter,

buffer. Will be overwritten with the length of the actual data.

IETF RFC 4704 will be copied to.

E\_NOT\_OK: The request has not been accepted

Qualified Domain Name (FQDN) according to IETF RFC 4702/

4 *Parameters (inout)* length As input parameter, contains the length of the provided data

*Parameters (out)* data Pointer to provided memory buffer the hostname, i.e. the Fully

*Description* By this API service an upper layer of the SoAd can read the currently configured hostname, i.e. FQDN option in the DHCP submodule of the TCP/IP stack.

**[SWS\_SoAd\_00701]** dIf development error detection is enabled: [SoAd\\_Read-](#page-69-3)[DhcpHostNameOption](#page-69-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_ReadDhcpHostNameOption](#page-69-3)() shall raise the devel-

**[SWS\_SoAd\_00702]** dIf development error detection is enabled: [SoAd\\_Read-](#page-69-3)[DhcpHostNameOption](#page-69-3)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_ReadDhcpHostNameOption](#page-69-3)() shall raise the development error

**[SWS\_SoAd\_00703]** dThe service [SoAd\\_ReadDhcpHostNameOption](#page-69-3)() shall forward the call to TcpIp\_DhcpReadOption() with the parameter Option set to the option code 81 according to IETF RFC 4702 [\[9\]](#page-12-11), if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType TCPIP\_AF\_INET.c

**[SWS\_SoAd\_00704]** dThe service [SoAd\\_ReadDhcpHostNameOption](#page-69-3)() shall forward the call to TcpIp\_DhcpV6ReadOption() with the parameter Option set to the option code 39 according to IETF RFC 4704 [\[10\]](#page-12-12), if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType

**[SWS\_SoAd\_00679] Definition of API function SoAd\_WriteDhcpHostNameOption**

<span id="page-70-1"></span>5

71 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Available via* SoAd.h

SOAD\_E\_INV\_ARG.c*()*

TCPIP\_AF\_INET6.c*()*

*Service ID [hex]* 0x1B *Sync/Async* Synchronous

<span id="page-70-0"></span>**8.3.4.19 SoAd\_WriteDhcpHostNameOption**

*Service Name* SoAd\_WriteDhcpHostNameOption

)

*Syntax* Std\_ReturnType SoAd\_WriteDhcpHostNameOption ( [SoAd\\_SoConIdType](#page-47-4) SoConId,

> uint8 length, const uint8\* data

opment error SOAD\_E\_UNINIT.c*()*

c*()*

*()*

d

4

length Length of hostname to be set.

*Description* By this API service an upper layer of the SoAd can set the hostname, i.e. FQDN option in the

**[SWS\_SoAd\_00705]** dIf development error detection is enabled: [SoAd\\_WriteD](#page-70-1)[hcpHostNameOption](#page-70-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_WriteDhcpHostNameOption](#page-70-1)() shall raise the de-

**[SWS\_SoAd\_00706]** dIf development error detection is enabled: [SoAd\\_WriteD](#page-70-1)[hcpHostNameOption](#page-70-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_WriteDhcpHostNameOption](#page-70-1)() shall raise the development error

**[SWS\_SoAd\_00707]** dThe service [SoAd\\_WriteDhcpHostNameOption](#page-70-1)() shall forward the call to TcpIp\_DhcpWriteOption() with the parameter Option set to the option code 81 according to IETF RFC 4702 [\[9\]](#page-12-11), if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType TCPIP\_AF\_INET.c

**[SWS\_SoAd\_00708]** dThe service [SoAd\\_WriteDhcpHostNameOption](#page-70-1)() shall forward the call to TcpIp\_DhcpV6WriteOption() with the parameter Option set to the option code 39 according to IETF RFC 4704 [\[10\]](#page-12-12), if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType

72 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoConId socket connection index specifying the socket connection for which the hostname shall be changed

data Pointer to memory containing the hostname, i.e. the Fully

IETF RFC 4704.

Qualified Domain Name (FQDN) according to IETF RFC 4702/

E\_NOT\_OK: The request has not been accepted

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

DHCP submodule of the TCP/IP stack.

*Parameters (in)*

c*()*

*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

SOAD\_E\_INV\_ARG.c*()*

TCPIP\_AF\_INET6.c*()*

velopment error SOAD\_E\_UNINIT.c*()*

<span id="page-72-0"></span>**8.3.4.20 SoAd\_GetAndResetMeasurementData**

*Service Name* SoAd\_GetAndResetMeasurementData

)

*Service ID [hex]* 0x45

*Parameters (inout)* None

*Available via* SoAd.h

PDUs.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

PDUs.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SoAd\_GetAndResetMeasurementData (

*Parameters (in)* MeasurementIdx Data index of measurement data

MeasurementReset

*Return value* Std\_ReturnType E\_OK: successful

[dResetMeasurementDataApi](#page-106-0).c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

index is set to SOAD\_MEAS\_ALL.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

surement data for selected measurement index.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

Needed

case.

**Data** d

c*()*

**[SWS\_SoAd\_00010] Definition of API function SoAd\_GetAndResetMeasurement**

<span id="page-72-8"></span>Flag to trigger a reset of the measurement data

[SoAd\\_MeasurementIdxType](#page-49-3) MeasurementIdx,

*Parameters (out)* MeasurementDataPtr Reference to data buffer, where to copy measurement data

<span id="page-72-7"></span>**[SWS\_SoAd\_00757]** dThe function [SoAd\\_GetAndResetMeasurementData](#page-72-8)() shall be pre compile time configurable On/Off by the configuration parameter: [SoAdGetAn-](#page-106-0)

<span id="page-72-1"></span>**[SWS\_SoAd\_00748]** d[SoAd\\_GetAndResetMeasurementData](#page-72-8)() shall return mea-

<span id="page-72-2"></span>**[SWS\_SoAd\_00749]** dFor measurement index SOAD\_MEAS\_DROP\_TCP [SoAd\\_-](#page-72-8) [GetAndResetMeasurementData](#page-72-8)() shall return the number of dropped TCP-Port

<span id="page-72-3"></span>**[SWS\_SoAd\_00750]** dFor measurement index SOAD\_MEAS\_DROP\_UDP [SoAd\\_-](#page-72-8) [GetAndResetMeasurementData](#page-72-8)() shall return the number of dropped UDP-Port

<span id="page-72-4"></span>**[SWS\_SoAd\_00751]** d[SoAd\\_GetAndResetMeasurementData](#page-72-8)() shall return E\_NOT\_OK if the requested measurement index is not supported.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

<span id="page-72-5"></span>**[SWS\_SoAd\_00752]** d[SoAd\\_GetAndResetMeasurementData](#page-72-8)() shall additionally reset the measurement data to 0 if the MeasurementResetNeeded is true. The reset

<span id="page-72-6"></span>**[SWS\_SoAd\_00753]** d[SoAd\\_GetAndResetMeasurementData](#page-72-8)() shall reset all existing measurement data to 0, if MeasurementResetNeeded is true and measurement

73 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

shall be applied after measurement data has been read.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

*Description* Allows to read and reset detailed measurement data for diagnostic purposes. Get all

E\_NOT\_OK: failed

MeasurementIdx's at once is not supported. SOAD\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for MeasurementDataPtr in this

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

<span id="page-73-2"></span>**[SWS\_SoAd\_00754]** dAll measurement data which counts data shall not overrun.c

<span id="page-73-3"></span>**[SWS\_SoAd\_00755]** d[SoAd\\_GetAndResetMeasurementData](#page-72-8)() shall accept MeasurementDataPtr set to NULL\_PTR. In this case the measurement data shall not be

<span id="page-73-4"></span>**[SWS\_SoAd\_00756]** dIf development error detection is enabled: [SoAd\\_GetAn](#page-72-8)[dResetMeasurementData](#page-72-8)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_GetAndResetMeasurementData](#page-72-8)() shall raise

**[SWS\_SoAd\_91011] Definition of API function SoAd\_IsConnectionReady** d

const TcpIp\_SockAddrType\* RemoteAddrPtr

*Return value* TcpIp\_ReturnType TCPIP\_E\_OK - Connection is ready for communication.

*Description* API allows to check if a communication over this socket connection is possible for a dedicated

**[SWS\_SoAd\_00770]** dIf development error detection is enabled: [SoAd\\_IsConnec](#page-73-0)[tionReady](#page-73-0)() shall check parameter SoConId for being valid. If the check fails, the

74 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

request.

address and port.

SoConId Socket connection index specifying the socket connection for the

TCPIP\_E\_NOT\_OK - Request was rejected.

remote address. It includes that the socket connection is bound to a socket, a physical address is available for the requested remote address and if a security association is configured that a

TCPIP\_E\_PENDING - Connection establishment in progress.

RemoteAddrPtr Pointer to the structure containing the requested remote IP

the development error SOAD\_E\_UNINIT.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

*Syntax* TcpIp\_ReturnType SoAd\_IsConnectionReady (

<span id="page-73-0"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

secured connection is already established.

function shall raise the development error SOAD\_E\_INV\_ARG.c*()*

*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

copied.c*[\(SRS\\_Eth\\_00131\)](#page-16-6)*

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-73-1"></span>**8.3.4.21 SoAd\_IsConnectionReady**

*Service Name* SoAd\_IsConnectionReady

)

<span id="page-74-0"></span>**8.4 Callback notifications**

<span id="page-74-1"></span>**8.4.1 SoAd\_RxIndication**

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* SoAd\_RxIndication

*Syntax* void SoAd\_RxIndication (

)

In AUTOSAR, the functions a module provides to layers which are placed below the module in the AUTOSAR software layer model, are called 'call-back functions'. Generally, a software entity A (SoAd), which, in order to be informed about some event C in software entity B (TCP/IP stack), is registered as interested in event C at software entity B by calling a register mechanism B provides, and is called by entity B if event C occurs. In AUTOSAR the Call-back is usually implicitly registered by configuration.

The following services of the SoAd are called by the TCP/IP Stack.

**[SWS\_SoAd\_00097] Definition of API function SoAd\_RxIndication** d

<span id="page-74-2"></span>TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

const uint8\* BufPtr, uint16 Length

const TcpIp\_SockAddrType\* RemoteAddrPtr,

BufPtr Pointer to the received data.

*Description* The TCP/IP stack calls this primitive after the reception of data on a socket. The socket

**[SWS\_SoAd\_00264]** dIf development error detection is enabled: [SoAd\\_RxIndica](#page-74-2)[tion](#page-74-2)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_RxIndication](#page-74-2)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00267]** dIf development error detection is enabled: [SoAd\\_RxIndica](#page-74-2)[tion](#page-74-2)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-74-2) [RxIndication](#page-74-2)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c*()*

**[SWS\_SoAd\_00268]** dIf development error detection is enabled: [SoAd\\_RxIndica](#page-74-2)[tion](#page-74-2)() shall check parameter RemoteAddrPtr for being valid. If the check fails, [SoAd\\_RxIndication](#page-74-2)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

75 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SocketId Socket identifier of the related local socket resource.

RemoteAddrPtr Pointer to memory containing IP address and port of the remote host which sent the data.

Length Data length of the received TCP segment or UDP datagram.

identifier along with configuration information determines which module is to be called.

<span id="page-75-0"></span>**8.4.2 SoAd\_CopyTxData**

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Available via* SoAd.h

<span id="page-75-1"></span>**8.4.3 SoAd\_TxConfirmation**

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

*Service Name* SoAd\_TxConfirmation

*Syntax* void SoAd\_TxConfirmation (

)

uint16 Length

c*()*

*Sync/Async* Synchronous

*Service Name* SoAd\_CopyTxData

)

*Syntax* BufReq\_ReturnType SoAd\_CopyTxData (

Ip\_Transmit().

uint8\* BufPtr, uint16 BufLength

**[SWS\_SoAd\_00523] Definition of API function SoAd\_CopyTxData** d

<span id="page-75-2"></span>TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (out)* BufPtr Pointer to buffer for transmission data.

*Parameters (in)* SocketId Socket identifier of the related local socket resource. BufLength Length of provided data buffer.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

*Description* This service requests to copy data for transmission to the buffer indicated. This call is triggered

**[SWS\_SoAd\_00632]** dIf development error detection is enabled: [SoAd\\_CopyTx-](#page-75-2)[Data](#page-75-2)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_CopyTxData](#page-75-2)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00633]** dIf development error detection is enabled: [SoAd\\_CopyTx-](#page-75-2)[Data](#page-75-2)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-75-2)

[CopyTxData](#page-75-2)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c*()*

**[SWS\_SoAd\_00098] Definition of API function SoAd\_TxConfirmation** d

<span id="page-75-3"></span>TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

5

76 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

completely as requested.

by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData() may happen in the context of Tcp

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might

either close the socket or retry the transmit request)

4 Length Number of transmitted data bytes.

*Description* The TCP/IP stack calls this function after the data has been acknowledged by the peer for TCP.

**[SWS\_SoAd\_00269]** dIf development error detection is enabled: [SoAd\\_TxConfir](#page-75-3)[mation](#page-75-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_TxConfirmation](#page-75-3)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00270]** dIf development error detection is enabled: [SoAd\\_TxConfir](#page-75-3)[mation](#page-75-3)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-75-3) [TxConfirmation](#page-75-3)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c*()*

**[SWS\_SoAd\_00271]** dIf development error detection is enabled: [SoAd\\_TxConfir](#page-75-3)[mation](#page-75-3)() shall check parameter Length for being valid. If the check fails, [SoAd\\_Tx-](#page-75-3)

[Confirmation](#page-75-3)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

**[SWS\_SoAd\_00099] Definition of callback function SoAd\_TcpAccepted** d

TcpIp\_SocketIdType SocketIdConnected, const TcpIp\_SockAddrType\* RemoteAddrPtr

RemoteAddrPtr IP address and port of the remote host.

5

77 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SocketId Socket identifier of the related local socket resource which has been used at TcpIp\_Bind() SocketIdConnected Socket identifier of the local socket resource used for the established connection.

stack shall close the connection.

E\_OK upper layer accepts the established connection

E\_NOT\_OK upper layer refuses the established connection, TcpIp

<span id="page-76-1"></span>TcpIp\_SocketIdType SocketId,

Caveats: The upper layer might not be able to determine exactly which data bytes have been

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

<span id="page-76-0"></span>**8.4.4 SoAd\_TcpAccepted**

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* SoAd\_TcpAccepted

)

*Syntax* Std\_ReturnType SoAd\_TcpAccepted (

*Return value* Std\_ReturnType Result of operation

c*()*

*()*

confirmed.

4 *Description* This service gets called if the stack put a socket into the listen mode before (as server) and a

**[SWS\_SoAd\_00272]** dIf development error detection is enabled: [SoAd\\_TcpAc](#page-76-1)[cepted](#page-76-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_TcpAccepted](#page-76-1)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00273]** dIf development error detection is enabled: [SoAd\\_TcpAc](#page-76-1)[cepted](#page-76-1)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-76-1)

[TcpAccepted](#page-76-1)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c*()*

**[SWS\_SoAd\_00100] Definition of callback function SoAd\_TcpConnected** d

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Description* This service gets called if the stack initiated a TCP connection before (as client) and the peer

**[SWS\_SoAd\_00274]** dIf development error detection is enabled: [SoAd\\_TcpCon](#page-77-1)[nected](#page-77-1)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_TcpConnected](#page-77-1)() shall raise the development error SOAD\_E\_UNINIT.c*()*

**[SWS\_SoAd\_00275]** dIf development error detection is enabled: [SoAd\\_TcpCon](#page-77-1)[nected](#page-77-1)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-77-1) [TcpConnected](#page-77-1)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c*()*

78 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

(the server) acknowledged the connection set up. In detail: The TCP/IP stack calls this function after a socket was requested to connect with TcpIp\_TcpConnect() and a TCP connection is confirmed by the peer. The parameter value of SocketId equals the SocketId value of the

<span id="page-77-1"></span>TcpIp\_SocketIdType SocketId

preceeding TcpIp\_TcpConnect() call.

*Available via* SoAd.h

<span id="page-77-0"></span>**8.4.5 SoAd\_TcpConnected**

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* SoAd\_TcpConnected

*Syntax* void SoAd\_TcpConnected (

)

c*()*

peer connected to it (as client). In detail: The TCP/IP stack calls this function after a socket was set into the listen state with TcpIp\_TcpListen() and a TCP connection is requested by the peer.

<span id="page-78-1"></span>**8.4.6 SoAd\_TcpIpEvent**

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

c*()*

*()*

**mentChg** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* SoAd\_TcpIpEvent

*Syntax* void SoAd\_TcpIpEvent (

)

**[SWS\_SoAd\_00146] Definition of callback function SoAd\_TcpIpEvent** d

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

Event This parameter contains a description of the event just

encountered.

*Description* This service gets called if the stack encounters a condition described by the values in Event.

**[SWS\_SoAd\_00276]** dIf development error detection is enabled: [SoAd\\_-](#page-78-0) [TcpIpEvent](#page-78-0)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_TcpIpEvent](#page-78-0)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00277]** dIf development error detection is enabled: [SoAd\\_-](#page-78-0) [TcpIpEvent](#page-78-0)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_TcpIpEvent](#page-78-0)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c*()*

**[SWS\_SoAd\_00278]** dIf development error detection is enabled: [SoAd\\_-](#page-78-0) [TcpIpEvent](#page-78-0)() shall check parameter Event for being valid. If the check fails, [SoAd\\_-](#page-78-0)

**[SWS\_SoAd\_00209] Definition of callback function SoAd\_LocalIpAddrAssign-**

<span id="page-78-3"></span>5

79 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[TcpIpEvent](#page-78-0)() shall raise the development error SOAD\_E\_INV\_ARG.c*()*

TcpIp\_LocalAddrIdType IpAddrId, TcpIp\_IpAddrStateType State

<span id="page-78-2"></span>**8.4.7 SoAd\_LocalIpAddrAssignmentChg**

*Service Name* SoAd\_LocalIpAddrAssignmentChg

)

*Service ID [hex]* 0x18

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void SoAd\_LocalIpAddrAssignmentChg (

<span id="page-78-0"></span>TcpIp\_SocketIdType SocketId, TcpIp\_EventType Event

4

State state of IP address assignment

*Description* This service gets called by the TCP/IP stack if an IP address assignment changes (i.e. new address assigned or assigned address becomes invalid).

**[SWS\_SoAd\_00279]** dIf development error detection is enabled: [SoAd\\_LocalIpAd](#page-78-3)[drAssignmentChg](#page-78-3)() shall check that the service [SoAd\\_Init](#page-50-4)() was previously called. If the check fails, [SoAd\\_LocalIpAddrAssignmentChg](#page-78-3)() shall raise the development

**[SWS\_SoAd\_00729]** dIf [SoAd\\_LocalIpAddrAssignmentChg](#page-78-3)() is called with the parameter IpAddrId set to a local address which is not referenced by any [SoAd-](#page-112-1)[SocketConnectionGroup](#page-112-1), SoAd shall ignore the notification and return without any

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral [\[2\]](#page-12-4).

**[SWS\_SoAd\_00121] Definition of scheduled function SoAd\_MainFunction** d

80 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Parameters (in)*

c*()*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c*()*

<span id="page-79-0"></span>**8.5 Scheduled functions**

<span id="page-79-1"></span>**8.5.1 Terms and definitions**

<span id="page-79-2"></span>**8.5.2 SoAd\_MainFunction**

*Service ID [hex]* 0x19

c*()*

*Available via* SchM\_SoAd.h

<span id="page-79-3"></span>*Service Name* SoAd\_MainFunction

*Syntax* void SoAd\_MainFunction ( void )

*Description* Schedules the Socket Adaptor. (Entry point for scheduling)

further action.c*()*

controller 0).

IpAddrId IP address Identifier, representing an IP address specified in the

TcpIp module configuraiton (e.g. static IPv4 address on EthIf

been configured then this callout shall be called.

allocate a new socket. Note: Each accepted incoming TCP connection also allocates a socket

bind a UDP or TCP socket to a local resource.

change a parameter of a socket. E.g. the Nagle algorithm may be controlled by this API.

close the socket and release all related resources.

EthIf controller implicitly specified via LocalAddrId.

address translation table specified by CtrlIdx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the specified IP address is initiated on the local network.

for the IP address specified by LocalAddrId shall be

change the TcpIp state of the communication network identified by EthIf controller index.

AddrId, the netmask and default router

**[SWS\_SoAd\_00131]** dThe main function for scheduling the SoAd (Entry point for scheduling) shall be called by the Schedule Manager according to the configured call

**[SWS\_SoAd\_00176]** dThe call period of the [SoAd\\_MainFunction](#page-79-3)() shall be deter-

In this chapter all interfaces required by the SoAd from other modules are listed.

**[SWS\_SoAd\_00504] Definition of mandatory interfaces in module SoAd** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

TcpIp\_<Up>GetSocket TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_Bind TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_ChangeParameter TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_Close TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_GetCtrlIdx TcpIp.h TcpIp\_GetCtrlIdx returns the index of the controller

TcpIp\_GetIpAddr TcpIp.h Obtains the local IP address actually used by Local

TcpIp\_GetPhysAddr TcpIp.h Obtains the physical source address used by the

TcpIp\_GetRemotePhysAddr TcpIp.h TcpIp\_GetRemotePhysAddr queries the IP/physical

TcpIp\_ReleaseIpAddrAssignment TcpIp.h By this API service the local IP address assignment

TcpIp\_RequestComMode TcpIp.h By this API service the TCP/IP stack is requested to

5

81 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

resource.

released.

related to LocalAddrId.

*API Function Header File Description*

This chapter defines all interfaces which are required by the SoAd to fulfill the core

mined by configuration parameter [SoAdMainFunctionPeriod](#page-106-1).c*()*

period.c*()*

<span id="page-80-0"></span>**8.6 Expected interfaces**

<span id="page-80-1"></span>**8.6.1 Mandatory interfaces**

functionality of the SoAd module.

for the IP address specified by LocalAddrId shall be

establish a TCP connection to the configured peer.

listen on the TCP socket specified by the socket

to a remote node. The transmission of the data is

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive window) and configuration parameter (e.g. Nagle algorithm) .

node. The transmission of the data is immediately performed with this function call by forwarding it to

confirmed to the TCP/IP stack.

security events to the IdsM.

security events with context data to the IdsM.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

IdsM.h This API is the application interface to report

availableDataPtr.

4

TcpIp\_RequestIpAddrAssignment TcpIp.h By this API service the local IP address assignment

TcpIp\_TcpConnect TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_TcpListen TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_TcpReceived TcpIp.h By this API service the reception of socket data is

TcpIp\_TcpTransmit TcpIp.h This service requests transmission of data via TCP

TcpIp\_UdpTransmit TcpIp.h This service transmits data via UDP to a remote

This chapter defines all interfaces which are required by the SoAd to fulfill an optional

PduR\_SoAdTpCopyRxData PduR\_SoAd.h This function is called to provide the received data of

PduR\_SoAdTpCopyTxData PduR\_SoAd.h This function is called to acquire the transmit data of

5

82 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-81-1"></span>**[SWS\_SoAd\_00692] Definition of optional interfaces in module SoAd** d

Det\_ReportError Det.h Service to report development errors. IdsM\_SetSecurityEvent IdsM.h This API is the application interface to report

*API Function Header File Description*

initiated.

identifier.

decoupled.

EthIf.

*API Function Header File Description*

c*()*

Data

<span id="page-81-0"></span>**8.6.2 Optional interfaces**

IdsM\_SetSecurityEventWithContext

functionality of the SoAd module.

be able to trigger the ACL policy check on the

DHCP option data identified by parameter option for

DHCPv6 option data identified by parameter option

DHCPv6 option data identified by parameter option.

DHCP option data identified by parameter option.

received Method call request **Tags:** atp.Status=draft

already received DHCP options.

for already received DHCPv6 options.

4

Sd\_AclPolicyCheck (draft) Sd.h Callback function, which will be provided to SoAd to

TcpIp\_DhcpReadOption TcpIp.h By this API service the TCP/IP stack retrieves

TcpIp\_DhcpV6ReadOption TcpIp.h By this API service the TCP/IP stack retrieves

TcpIp\_DhcpV6WriteOption TcpIp.h By this API service the TCP/IP stack writes the

TcpIp\_DhcpWriteOption TcpIp.h By this API service the TCP/IP stack writes the

In this chapter all interfaces are listed where the target function could be configured. The target function is a call-back function implemented by an upper layer module. The function names contain a tag <Up> that is replaced with the module name abbreviation of the concrete upper layer module and two configurable infix [SoAd] and [If] or [Tp].

**[SWS\_SoAd\_00538]** dFor each configurable interface SoAd shall determine the function name by replacing the tag <Up> with the module name abbreviation of the related upper layer module (as specified in the SoAdBSWModules container using the SoAd-BswModuleRef reference parameter) and using the two infix according to the configu-

The ServiceID of the functions defined in this chapter are specified at the upper layer

**[SWS\_SoAd\_00106] Definition of configurable interface <Up>\_[SoAd][If]RxIndi-**

<span id="page-82-2"></span>5

83 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

ration parameters SoAdUseCallerInfix and SoAdUseTypeInfix.c*()*

*API Function Header File Description*

c*()*

**cation** d

<span id="page-82-0"></span>**8.6.3 Configurable interfaces**

module implementing the functions.

<span id="page-82-1"></span>**8.6.3.1 <Up>\_[SoAd][If]RxIndication**

*Service Name* <Up>\_[SoAd][If]RxIndication

)

*Sync/Async* Synchronous

*Syntax* void <Up>\_[SoAd][If]RxIndication (

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

const PduInfoType\* PduInfoPtr

4

**[SWS\_SoAd\_00663] Definition of configurable interface <Up>\_[SoAd][If]Trigger**

*Description* Indication of a received PDU from a lower layer communication interface module.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-83-1"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

*Parameters (in)* RxPduId ID of the received PDU.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

<span id="page-83-0"></span>**8.6.3.2 <Up>\_[SoAd][If]TriggerTransmit**

*Service Name* <Up>\_[SoAd][If]TriggerTransmit

)

*Sync/Async* Synchronous

*Parameters (out)* None

*Available via* <none>

c*()*

*Syntax* Std\_ReturnType <Up>\_[SoAd][If]TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

84 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

c*()*

**Transmit** d

<span id="page-84-0"></span>**8.6.3.3 <Up>\_[SoAd][If]TxConfirmation**

*Service Name* <Up>\_[SoAd][If]TxConfirmation

)

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void <Up>\_[SoAd][If]TxConfirmation (

<span id="page-84-3"></span>PduIdType TxPduId, Std\_ReturnType result

failure to transmit a PDU.

<span id="page-84-1"></span>**8.6.3.4 <Up>\_[SoAd][Tp]StartOfReception**

*Service Name* <Up>\_[SoAd][Tp]StartOfReception

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

**firmation** d

c*()*

**Reception** d

*Parameters (in)*

**[SWS\_SoAd\_00107] Definition of configurable interface <Up>\_[SoAd][If]TxCon-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**[SWS\_SoAd\_00138] Definition of configurable interface <Up>\_[SoAd][Tp]StartOf**

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

5

85 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

info Pointer to a PduInfoType structure containing the payload data

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

*Syntax* BufReq\_ReturnType <Up>\_[SoAd][Tp]StartOfReception (

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

<span id="page-84-2"></span>PduIdType id,

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

aborted. bufferSizePtr remains unchanged.

4 *Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

**[SWS\_SoAd\_00139] Definition of configurable interface <Up>\_[SoAd][Tp]Copy**

Length equal to 0.

*Syntax* BufReq\_ReturnType <Up>\_[SoAd][Tp]CopyRxData ( PduIdType id,

> <span id="page-85-1"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

86 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Available via* <none>

<span id="page-85-0"></span>**8.6.3.5 <Up>\_[SoAd][Tp]CopyRxData**

*Service Name* <Up>\_[SoAd][Tp]CopyRxData

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* <none>

c*()*

c*()*

**RxData** d

<span id="page-86-0"></span>**8.6.3.6 <Up>\_[SoAd][Tp]RxIndication**

*Service Name* <Up>\_[SoAd][Tp]TpRxIndication

)

<span id="page-86-1"></span>**8.6.3.7 <Up>\_[SoAd][Tp]CopyTxData**

*Service Name* <Up>\_[SoAd][Tp]CopyTxData

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

c*()*

**TxData** d

*Syntax* void <Up>\_[SoAd][Tp]TpRxIndication ( PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

*Syntax* BufReq\_ReturnType <Up>\_[SoAd][Tp]CopyTxData ( PduIdType id,

> <span id="page-86-3"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

**Indication** d

**[SWS\_SoAd\_00180] Definition of configurable interface <Up>\_[SoAd][Tp]TpRx**

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

5

87 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

<span id="page-86-2"></span>PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

**[SWS\_SoAd\_00137] Definition of configurable interface <Up>\_[SoAd][Tp]Copy**

4

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

**[SWS\_SoAd\_00181] Definition of configurable interface <Up>\_[SoAd][Tp]TpTx**

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Parameters (inout)* None

*Available via* <none>

<span id="page-87-0"></span>**8.6.3.8 <Up>\_[SoAd][Tp]TxConfirmation**

*Service Name* <Up>\_[SoAd][Tp]TpTxConfirmation

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <Up>\_[SoAd][Tp]TpTxConfirmation ( PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

c*()*

**Confirmation** d

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

<span id="page-87-1"></span>the PDU failed.

5

88 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

to determine the size of the following CFs.

retransmit data after transmission problems.

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4 *Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

**[SWS\_SoAd\_00514] Definition of configurable interface <Up>\_SoConModeChg** d

mode change.

Mode new socket connection mode

*Description* Notification about a SoAd socket connection state change, e.g. socket connection gets online

**[SWS\_SoAd\_00513] Definition of configurable interface <Up>\_LocalIpAddrAs-**

State state of IP address assignment

5

89 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoConId socket connection index specifying the socket connection with the

SoConId socket connection index specifying the socket connection where the IP address assigment has changed

whether the transmission was successful or not.

<span id="page-88-2"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId, [SoAd\\_SoConModeType](#page-48-3) Mode

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Available via* <none>

<span id="page-88-0"></span>**8.6.3.9 <Up>\_SoConModeChg**

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Parameters (in)*

**signmentChg** d

*Parameters (in)*

c*()*

*Service Name* <Up>\_SoConModeChg

*Syntax* void <Up>\_SoConModeChg (

)

<span id="page-88-1"></span>**8.6.3.10 <Up>\_LocalIpAddrAssignmentChg**

*Service Name* <Up>\_LocalIpAddrAssignmentChg

)

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <Up>\_LocalIpAddrAssignmentChg (

<span id="page-88-3"></span>[SoAd\\_SoConIdType](#page-47-4) SoConId, TcpIp\_IpAddrStateType State

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

c*()*

4

90 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

connection changes (i.e. new address assigned or assigned address becomes invalid).

*Description* This function gets called by the SoAd if an IP address assignment related to a socket

*Available via* <none>

c*()*

SoAd\_LocalIpAddrAssignmentChg(TcpIp\_LocalAddrIdType,

<span id="page-90-0"></span>**9 Sequence diagrams and Transition Tables**

«module» :SoAd

-

 -- -

**Figure 9.1**

91 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

 -

 
-

 

TcpIp\_IpAddrStateType)

<span id="page-90-1"></span>**9.1 Address - Assignment**

TcpIp\_IpAddrStateType)

<Up>\_LocalIpAddrAssignmentChg(SoAd\_SoConIdType,

:UpperLayer of SoAd

AUTOSAR CP R23-11

«module» :TcpIp

«module» :TcpIp

<span id="page-91-0"></span>**9.2 Socket Connection Setup - UDP**

:UpperLayer of SoAd

opt manual open of socket connection

--

[FALSE]

--

[TRUE]

--

 

PduLengthType\*)

<Up>\_SoConModeChg(SoAd\_SoConIdType,

opt (PDU header mode disabled) AND (upper Layer TP API)

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

opt message accepted according to message acceptance policy

'(

SoAd\_SoConModeType)

<Up>\_SoConModeChg(SoAd\_SoConIdType,

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

<Up>\_SoConModeChg(SoAd\_SoConIdType,

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

opt (NOT UdpListenOnly) AND (wildcard remote address set)

SoAd\_SoConModeType)

 

 

PduLengthType\*)

SoAd\_SoConModeType)

opt (PDU header mode disabled) AND (upper Layer TP API)

alt UdpListenOnly OR non-wildcard remote address set

-

-

**Figure 9.2**

92 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

-

-

-

\$ %-

-

!"#

&

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType\*, uint8\*, uint16)

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_LocalAddrIdType, uint16\*\*)

SoAd\_MainFunction()

TcpIp\_SocketIdType\*\*)

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

-

«module» :SoAd

-

opt SoCon to open (request via API OR automatic) AND local IP address assigned AND (remote address set OR UdpListenOnly)

-

 

 

<span id="page-92-0"></span>**9.3 Socket Connection Setup - TCP**

:UpperLayer of SoAd

opt manual open of socket connection

alt SoAdSocketTcpInitiate

-

 !-!-

SoAd\_SoConModeType)

[TRUE]

[FALSE]

  «module» :SoAd

 

opt SoCon to open (request via API OR automatic) AND local IP address assigned AND remote address set

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

TcpIp\_SocketIdType, uint16) <Up>\_SoConModeChg(SoAd\_SoConIdType,

**Figure 9.3**

93 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAd\_MainFunction()

TcpIp\_SocketIdType\*\*)

const TcpIp\_SockAddrType\*)

TcpIp\_TcpListen(Std\_ReturnType,

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_TcpConnect(Std\_ReturnType, TcpIp\_SocketIdType,

AUTOSAR CP R23-11

«module» :TcpIp

«module» :SoAd

SoAd\_TcpConnected(TcpIp\_SocketIdType) <Up>\_SoConModeChg(SoAd\_SoConIdType,

-

**Figure 9.4**

94 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

- --

%-

& -

%-

!"# \$

SoAd\_TcpAccepted(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_SocketIdType, TcpIp\_SockAddrType\*)

!"# \$

&

:UpperLayer of SoAd

alt SoAdSocketTcpInitiate

 

[TRUE]

-

--

[FALSE]

 

PduLengthType\*)

SoAd\_SoConModeType)

opt (PDU header mode disabled) AND (upper layer TP API)

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

opt message accepted according to message acceptance policy

<Up>\_SoConModeChg(SoAd\_SoConIdType,

PduLengthType\*)

SoAd\_SoConModeType)

opt (PDU header mode disabled) AND (upper layer TP API)

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

AUTOSAR CP R23-11

«module» :TcpIp

«module» :TcpIp

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType, uint8\*, uint16)

<span id="page-94-0"></span>**9.4 Reception - Upper Layer If API**

loop while segments of a fragmented I-PDU are received

loop until all data of segment/datagram are processed opt Begin of PDU

opt message accepted according to message acceptance policy

opt End of PDU OR PDU header mode disabled

PduInfoType\*)

-

 

 %!-

opt TCP socket connection

<Up>\_[SoAd][If]RxIndication(PduIdType,

opt TCP SoCon AND PDU is fragmented into serveral segments

 !-

 "\$  #

 

!

 

 

 

 

 "#

opt PDU is fragmented into serveral segements

 !- 

opt TCP socket connection AND (data delivered to UL OR PduHeader processed)

**Figure 9.5**

95 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

«module» :UpperLayer ("IF") of SoAd

«module» :SoAd

«module» :TcpIp

<span id="page-95-0"></span>**9.5 Reception - Upper Layer TP API**

loop while segments of a fragmented I-PDU are received

"# !-

alt all data delivered to UL

opt PDU header mode enabled

Std\_ReturnType)

&

[TRUE]

[FALSE]

loop until all data of segment/datagram are processed

PduLengthType\*\*)

opt message accepted according to message acceptance policy

opt (PDU header mode enabled) AND (begin of PDU)

 

<Up>\_[SoAd][Tp]CopyRxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, PduLengthType\*\*)

<Up>\_[SoAd][Tp]RxIndication(PduIdType,

-

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, PduInfoType\*, PduLengthType,

 

 

 !-

"\$  &'

 %!-

"# \$ #

 

**Figure 9.6**

96 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

 

opt TCP socket connection AND (data delivered to UL OR PduHeader processed) TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

 

 

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType\*, uint8\*, uint16)

( )#  \$

 \* <sup>+</sup>

 

  \$  

#

\$

 

#

 #

( ,"#!-

 

«module» :SoAd

«module» :UpperLayer ("TP") of SoAd

«module» :TcpIp

«module» :UpperLayer ("TP") of SoAd

opt data for upper layer available

-

-

Std\_ReturnType)

 -

 - 

<Up>\_[SoAd][Tp]CopyRxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, PduLengthType\*\*)

opt (all data provided to <UL>) AND (PDU header mode enabled)

<Up>\_[SoAd][Tp]RxIndication(PduIdType,

-

 - -

**Figure 9.7**

97 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

 -

 - 

SoAd\_MainFunction()

"-

! 

# 

 

 -

 -

opt TCP socket connection AND data delivered to UL

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

 -

 -

«module» :SoAd

«module» :TcpIp

-

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

TcpIp\_TcpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*,

> -

\$% - 

SoAd\_TxConfirmation(TcpIp\_SocketIdType, uint16)

& 

 

 

TcpIp\_MainFunction()

TcpIp\_MainFunction()

 

<span id="page-97-0"></span>**9.6 Transmission - Upper Layer If API - TCP**

SoAd\_IfTransmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

«module» :SoAd

loop until all Tx PDU data has been copied to TCP/IP buffer(s)

 

!"# - 

  opt PDU header option enabled AND PDU Header not fully written

uint32, boolean)

 

**Figure 9.8**

98 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

«module» :UpperLayer ("IF") of SoAd

opt all data of PDU confirmed

<Up>\_[SoAd][If]TxConfirmation(PduIdType, Std\_ReturnType)

opt TCP ACK received

«module» :TcpIp

<span id="page-98-0"></span>**9.7 Transmission - Upper Layer If API - UDP**

SoAd\_IfTransmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

«module» :SoAd

loop until all Tx PDU data has been copied to TCP/IP buffer(s)

 - -

 -

SoAd\_MainFunction()

TcpIp\_UdpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*, const TcpIp\_SockAddrType\*, uint16)

> SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

> > -

 -

 -

 !-

**Figure 9.9**

99 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

-

-

-

opt PDU header option enabled AND PDU Header not fully written

«module» :UpperLayer ("IF") of SoAd

opt data transmitted successfully

<Up>\_[SoAd][If]TxConfirmation(PduIdType, Std\_ReturnType)

«module» :TcpIp

> -

--- 
-

 --

\$# &

TcpIp\_MainFunction()

opt TCP AND TCP segment ready for Tx

 --

<span id="page-99-0"></span>**9.8 Transmission - Upper Layer TP API**

const PduInfoType\*)

«module» :SoAd

-

opt PDU header option enabled AND PDU Header not fully written

 #\$ %-&- '- ( -

"-

!
-

TcpIp\_[ Tcp | Udp ]Transmit( ... )

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

 )

opt TCP

opt UDP

SoAd\_TxConfirmation(TcpIp\_SocketIdType,

uint16)

**Figure 9.10**

100 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

-!
--

«module» :UpperLayer ("TP") of SoAd

loop until all data is transmitted

-

PduInfoType\*, RetryInfoType\*, PduLengthType\*\*)

 & \*\$+, 

opt UDP OR (TCP AND ImmediateTpTxConfirmation)

NotifResultType)

NotifResultType)

 - --

SoAd\_TpTransmit(Std\_ReturnType, PduIdType,

SoAd\_MainFunction() <Up>\_[SoAd][Tp]CopyTxData(BufReq\_ReturnType, PduIdType,

loop until all available Tx data has been copied to TCP/IP buffer(s)

<Up>\_[SoAd][Tp]CopyTxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, RetryInfoType\*, PduLengthType\*\*)

> -

<Up>\_[SoAd][Tp]TxConfirmation(PduIdType,

opt TCP ACK received OR (UDP, whole PDU has been copied to TcpIp Tx Buffer)

opt (TCP AND ImmediateTpTxConfirmation) AND (all data of PDU confirmed)

<Up>\_[SoAd][Tp]TxConfirmation(PduIdType,

<span id="page-100-0"></span>**10 Configuration specification**

<span id="page-100-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[2\]](#page-12-4).

instances of the UdpNm.

[SoAdMainFunctionPeriod](#page-106-1).c*()*

<span id="page-100-4"></span>**Module Name** SoAd

**Post-Build Variant Support** true

**SWS Item [ECUC\_SoAd\_00001]**

**Description** Configuration of the SoAd (Socket Adaptor) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

101 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

module.c*()*

<span id="page-100-3"></span>**10.2.1 SoAd**

SoAd.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-100-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-100-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters are divided into parameters used to enable features, parameters affecting all instances of the UdpNm and parameters affecting the respective

**[SWS\_SoAd\_00001]** dAll configuration items shall be located outside the kernel of the

**[SWS\_SoAd\_00208]** dAll timing parameters given as EcucFloatParamDef in unit seconds in the configuration, shall be converted to integer multiples of the parameter

intend to leave Chapter [10.1](#page-100-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-141-0) specifies published information of the module SoAd.

<span id="page-100-2"></span>**10.2 Containers and configuration parameters**

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

SoAd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-101-0"></span>**10.2.2 SoAdBswModules**

**Parent Container** [SoAd](#page-100-4)

**Parameter Name** SoAdIf

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00102] Container Name** SoAdBswModules

**SWS Item [ECUC\_SoAd\_00104]**

**Type** EcucBooleanParamDef

**Parent Container** [SoAdBswModules](#page-101-1)

[SoAdBswModules](#page-101-1) 0..\* Each container describes a specific BSW module that the SoAd

[SoAdConfig](#page-111-1) 1 This container contains the configuration parameters and sub

[SoAdGeneral](#page-105-3) 1 This container contains all global configuration parameters of So Ad.

+container

+container

+container

<span id="page-101-1"></span>**Figure 10.1: SoAd container**

**Description** Each container describes a specific BSW module that the SoAd shall interface to.

**Description** Specifies if the BSW module supports the Communication Interface APIs or not. Value

**Link time** –

**Post-build time** –

102 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

shall interface to.

containers of the AUTOSAR SoAd module.

SoAdGeneral: EcucParamConfContainerDef

SoAdBswModules: EcucParamConfContainerDef

SoAdConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

true means that the APIs are supported. A module can have both Communication

Interface APIs and Transport Protocol APIs (e.g. the PduR module).

**Pre-compile time** X All Variants

**SWS Item [ECUC\_SoAd\_00145] Parameter Name** SoAdIfTriggerTransmit **Parent Container** [SoAdBswModules](#page-101-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00106] Parameter Name** SoAdIfTxConfirmation **Parent Container** [SoAdBswModules](#page-101-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00143]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00107] Parameter Name** SoAdSoConModeChg **Parent Container** [SoAdBswModules](#page-101-1)

**Parent Container** [SoAdBswModules](#page-101-1)

**Parameter Name** SoAdLocalIpAddrAssigmentChg

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Specifies if the BSW module supports the TriggerTransmit API or not. Value true means that the API is supported.

**Link time** –

**Post-build time** –

**Description** Specifies if the BSW module supports the TxConfirmation API or not. Value true means that the API is supported.

**Link time** –

**Post-build time** –

true means that the API is supported.

**Link time** –

**Post-build time** –

**Description** Specifies if the BSW module supports the SoConModeChg API or not. Value true

5

103 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

means that the API is supported.

**Description** Specifies if the BSW module supports the LocalIpAddrAssigmentChg API or not. Value

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Description** Specifies if the BSW module supports the TransportProtocol APIs or not. Value true

**Link time** –

**Post-build time** –

**Description** Specifies if SoAd shall use (TRUE) the infix "SoAd" when calling an upper layer module

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies if SoAd shall use (TRUE) the API type infix "Tp" or "If" when calling an upper

5

104 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

APIs and Transport Protocol APIs (e.g. the PduR module).

**Pre-compile time** X All Variants

means that the APIs are supported. A module can have both Communication Interface

function or not (FALSE). E.g. if SoAdUseCallerInfix is TRUE for the upper layer "ABC" then SoAd will call ABC\_SoAdIfRxIndication() otherwise SoAd would call ABC\_IfRx

layer module function or not (FALSE). E.g. if SoAdUseTypeInfix is TRUE for the upper layer "ABC" then SoAd will call ABC\_IfRxIndication(), otherwise SoAd would call ABC\_

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00105]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00128] Parameter Name** SoAdUseCallerInfix **Parent Container** [SoAdBswModules](#page-101-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00129] Parameter Name** SoAdUseTypeInfix **Parent Container** [SoAdBswModules](#page-101-1)

**Type** EcucBooleanParamDef

Indication().

RxIndication().

**Parent Container** [SoAdBswModules](#page-101-1)

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SoAdTp

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** This is a reference to one BSW module's configuration (i.e. not the ECUC parameter

reference selects one of them.

defined in the corresponding SWS.

**Link time** –

**Post-build time** –

SoAdIf: EcucBooleanParamDef SoAdTp: EcucBooleanParamDef

SoAdIfTxConfirmation: EcucBooleanParamDef

SoAdSoConModeChg: EcucBooleanParamDef

SoAdLocalIpAddrAssigmentChg: EcucBooleanParamDef

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1 SoAdUseCallerInfix: EcucBooleanParamDef defaultValue = true SoAdUseTypeInfix: EcucBooleanParamDef defaultValue = true SoAdIfTriggerTransmit: EcucBooleanParamDef defaultValue = false

**Figure 10.2: SoAd BswModules container**

105 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

definition template). Example, there could be several configurations of PduR and this

configuration, what kind of upper layer he deals with. In case of a CDD SoAd expects UL-APIs in form of \_SoAd<If|Tp><function> and expects CDD Pdu configuration structures according to the Ecu Configuration specification (chapter CDD module\Socket Adaptor). In case it is one of the standardized AUTOSAR BSW modules, the configuration structures and API names for interaction with SoAd are

Ecu Configuration Description Template

EcucModuleConfigurationValues

ARElement

SoAd has to figure out from the structure of the referenced BSW module's

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

SoAdBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00124] Parameter Name** SoAdBswModuleRef **Parent Container** [SoAdBswModules](#page-101-1)

**Value Configuration Class**

<span id="page-105-0"></span>**10.2.3 SoAdGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SoAdGeneral](#page-105-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [SoAdGeneral](#page-105-3)

**SWS Item [ECUC\_SoAd\_00003]**

**SWS Item [ECUC\_SoAd\_00002] Parameter Name** SoAdDevErrorDetect **Parent Container** [SoAdGeneral](#page-105-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00176] Parameter Name** SoAdEnableAclPolicyCheck

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00164]**

**Parameter Name** SoAdEnableSecurityEventReporting

**Description** Switches the SoAd AclPolicy check:

modules).

**Description** This container contains all global configuration parameters of SoAd.

**Description** Switches the development error detection and notification on or off.

<span id="page-105-3"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-105-1"></span>• true: feature is enabled. • false: feature is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The value of this parameter shall be set to the same value as the Sd EnableAclCheck parameter (feature needs to be acitvated/deactivated in both

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

<span id="page-105-2"></span>5

106 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

false: reporting is disabled. **Tags:** atp.Status=draft

**Container Name** SoAdGeneral **Parent Container** [SoAd](#page-100-4)

4

**Link time** –

<span id="page-106-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-106-1"></span>**Post-build time** –

**Description** Determines the frequency at which the SoAd\_MainFunction() is called in [s].

**Link time** –

5

107 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Value Configuration Class Pre-compile time** X All Variants

**Description** Allows for increased memory allocation to store IPv6 addresses.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TRUE: Enables support for IPv6 addresses FALSE: Only IPv4 addresses are supported

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [SoAdGeneral](#page-105-3)

**Scope / Dependency** scope: ECU

**Parent Container** [SoAdGeneral](#page-105-3)

**Scope / Dependency** scope: ECU

**Parent Container** [SoAdGeneral](#page-105-3)

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00162]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00039] Parameter Name** SoAdIPv6AddressEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00062] Parameter Name** SoAdMainFunctionPeriod

**Type** EcucFloatParamDef

**Parameter Name** SoAdGetAndResetMeasurementDataApi

**Description** Enables / Disables the Get and Reset Measurement Data API

4

**Post-build time** –

**Description** Specifies the maximum number of SoAd routing groups. Furthermore it defines the

than 256, a uint8 is used, otherwise a uint16.

**Link time** –

**Post-build time** –

**Description** Specifies the maximum number of SoAd socket connections. Furthermore it defines

256, a uint8 is used, otherwise uint16.

**Link time** –

**Post-build time** –

**Description** Activates the SoAd\_GetVersionInfo() API. TRUE: Enables the SoAd\_GetVersionInfo() API. FALSE: SoAd\_GetVersionInfo() API is not included.

**Link time** –

**Post-build time** –

108 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

platform type used for RoutingGroupIdType. If SoAdRoutingGroupMax is not greater

the platform type used for SoAd\_SoConIdType. If SoAdSoConMax is not greater than

**Scope / Dependency** scope: ECU

**Parent Container** [SoAdGeneral](#page-105-3)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00126] Parameter Name** SoAdSoConMax **Parent Container** [SoAdGeneral](#page-105-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00004] Parameter Name** SoAdVersionInfoApi **Parent Container** [SoAdGeneral](#page-105-3)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00127] Parameter Name** SoAdRoutingGroupMax

**Type** EcucIntegerParamDef

the security events that the SoAd module shall report to the IdsM in case the coresponding security related event occurs (and if So

AdEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

max = INF SoAdSoConMax: EcucIntegerParamDef

max = 65535 SoAdGetAndResetMeasurementDataApi:

+parameter

+parameter

+parameter

+parameter

**Included Containers**

SoAd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdGeneral: EcucParamConfContainerDef

+container

**Container Name Multiplicity Scope / Dependency**

[SoAdSecurityEventRefs](#page-109-1) 0..1 Container for the references to IdsMEvent elements representing

SoAdDevErrorDetect: EcucBooleanParamDef

SoAdIPv6AddressEnabled: EcucBooleanParamDef

EcucBooleanParamDef

SoAdSecurityEventRefs: EcucParamConfContainerDef

SoAdEnableAclPolicyCheck: EcucBooleanParamDef

**Figure 10.3: SoAd General container**

109 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false

min = 0 max = 65535

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

AUTOSAR CP R23-11

SoAdVersionInfoApi: EcucBooleanParamDef

SoAdMainFunctionPeriod: EcucFloatParamDef

SoAdRoutingGroupMax: EcucIntegerParamDef

SoAdEnableSecurityEventReporting: EcucBooleanParamDef

defaultValue = false

defaultValue = false

min = 0

min = 0

<span id="page-109-0"></span>**10.2.4 SoAdSecurityEventRefs**

**Parent Container** [SoAdGeneral](#page-105-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**SWS Item [ECUC\_SoAd\_00169]**

**Parent Container** [SoAdSecurityEventRefs](#page-109-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00165] Container Name** SoAdSecurityEventRefs

**SWS Item [ECUC\_SoAd\_00168]**

**Parent Container** [SoAdSecurityEventRefs](#page-109-1)

**Parameter Name** SEV\_DROP\_MSG\_RX\_UDP\_LENGTH

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_DROP\_MSG\_RX\_UDP\_SOCKET

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

**Description** SoAd dropped a message. The message contains at least one PDU which violates

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** SoAd received a UDP message which violates stack configuration and was dropped.

**Link time** –

**Post-build time** –

110 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

No suitable socket connection matching to configuration was found.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

<span id="page-109-1"></span>that the SoAd module shall report to the IdsM in case the coresponding security related event occurs (and if SoAdEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

stack configuration and was received via a UDP socket . The violation relates to the

length of the PDUs compared to the overall length of the message.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_SoAd\_00166] Parameter Name** SEV\_DROP\_PDU\_RX\_TCP **Parent Container** [SoAdSecurityEventRefs](#page-109-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_SoAd\_00170]**

**Parent Container** [SoAdSecurityEventRefs](#page-109-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00167] Parameter Name** SEV\_DROP\_PDU\_RX\_UDP **Parent Container** [SoAdSecurityEventRefs](#page-109-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

TCP socket.

UDP socket.

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_REJECTED\_TCP\_CONNECTION

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Description** SoAd dropped a PDU. The PDU violates stack configuration and was received via a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** SoAd dropped a PDU. The PDU violates stack configuration and was received via a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

111 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Description** SoAd rejected a TCP connection. The connection request violates stack configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

SEV\_DROP\_PDU\_RX\_TCP: EcucReferenceDef

SEV\_DROP\_PDU\_RX\_UDP: EcucReferenceDef

+reference +destination

SEV\_DROP\_MSG\_RX\_UDP\_LENGTH: EcucReferenceDef

SEV\_DROP\_MSG\_RX\_UDP\_SOCKET: EcucReferenceDef

SEV\_REJECTED\_TCP\_CONNECTION: EcucReferenceDef

**Figure 10.4: SoAd Security Events DRAFT**

requiresSymbolicNameValue = true

EcucBooleanParamDef defaultValue = false

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

**Description** This container contains the configuration parameters and sub containers of the

112 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-111-1"></span>AUTOSAR SoAd module.

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

**Scope / Dependency** scope: local

EcucParamConfContainerDef SoAdEnableSecurityEventReporting:

+parameter

+reference

+reference

+reference

**SWS Item [ECUC\_SoAd\_00103]**

**Container Name** SoAdConfig **Parent Container** [SoAd](#page-100-4)

+reference

**No Included Containers**

SoAdGeneral:

SoAdSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-111-0"></span>**10.2.5 SoAdConfig**

**Configuration Parameters**

+subContainer

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

+destination

+destination

(from IdsM)

the socket in the TCP/IP stack for transmission. This PDU can consume meta data items of type SOCKET\_CONNECTION\_

enabled or disabled. A routing group consists of PDUs. Routing of PDUs can either be forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a SoAd PduRoute or the other way around specified by a SoAdSocket

specifies the socket connections belonging to the group and the parameters which are common for all socket connections of the group. A socket connection specifies how data can be received

an upper layer of the SoAd after reception in the TCP/IP Stack.

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdPduRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

and transmited via a TCP or UDP socket.

+subContainer

+subContainer

+subContainer

<span id="page-112-1"></span>connections belonging to the group and the parameters which are common for all socket connections of the group. A socket connection specifies how data can be

+subContainer

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[SoAdPduRoute](#page-135-1) 0..\* Describes the path of a PDU from an upper layer of the SoAd to

ID\_16. [SoAdRoutingGroup](#page-140-2) 0..\* Each container describes a specific routing group which can be

Route. [SoAdSocketConnectionGroup](#page-112-1) 1..\* Specifies the configuration of a socket connection group, i.e.

[SoAdSocketRoute](#page-132-1) 0..\* Describes the path of a PDU from a socket in the TCP/IP stack to

SoAdConfig: EcucParamConfContainerDef SoAdSocketConnectionGroup:

**Figure 10.5: SoAd Config container**

**Description** Specifies the configuration of a socket connection group, i.e. specifies the socket

received and transmited via a TCP or UDP socket.

113 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-112-0"></span>**10.2.6 SoAdSocketConnectionGroup**

**SWS Item [ECUC\_SoAd\_00130] Container Name** SoAdSocketConnectionGroup

**Parent Container** [SoAdConfig](#page-111-1)

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00131] Parameter Name** SoAdPduHeaderEnable **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00110]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00158]**

**Type** EcucIntegerParamDef

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Parameter Name** SoAdSocketDifferentiatedServicesField

classified.

**Parameter Name** SoAdSocketAutomaticSoConSetup **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 0..1

**Range** 0 .. 63 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Enables the transmission of the PDU header (ID, length) on this socket connection.

**Description** Specifies if the setup of the socket connection shall be done automatically (TRUE) or

**Description** The 6-bit Differentiated Service Field in the IP headers may be used for classifying

<span id="page-113-2"></span>TRUE: add SoAd PDU header before PDU data FALSE: No SoAd PDU header is used

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-113-0"></span>manually (FALSE) via SoAd\_OpenSoCon() and SoAd\_CloseSoCon().

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

114 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-113-1"></span>network traffic. If not set a value of zero is used to indicate packets that have not been

**SWS Item [ECUC\_SoAd\_00157] Parameter Name** SoAdSocketFlowLabel **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 1048575

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_SoAd\_00112]**

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Parameter Name** SoAdSocketIpAddrAssignmentChgNotification

connection changes.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00138] Parameter Name** SoAdSocketFramePriority **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** The 20-bit Flow Label field in the IPv6 header may be used by a source to label

packets that have not been labeled.

<span id="page-114-1"></span>sequences of packets for which it requests special handling by the IPv6 routers, such as non-default quality of service. If not set a Flow Label of zero is used to indicate

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

not available the default priority specified in the TcpIp module is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

upper layer shall be called if the assignment of the local IP address used by this socket

**Description** Specifies if the local IP address assignment change notification callback function of the

<span id="page-114-2"></span>5

115 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-114-0"></span>specified priority will be used in the VLAN Tag PCP filed. If this optional parameter is

**Description** Specifies the priority of the Ethernet frame. If IEEE 802.1Q VLAN Tags are used, the

4

**Description** Local UDP or TCP port used for this connection. If this parameter set to 0 SoAd requests TcpIp to select an ephemeral port.

**Description** Specifies if the message acceptance filter is enabled (TRUE) or not (FALSE). Note: if a

**Description** Specifies if path MTU discovery shall be performed for this connection. If this optional

<span id="page-115-1"></span>5

116 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-115-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-115-2"></span>wildcard is used in SoAdSocketRemoteAddress AND SoAdSocketUdpListenOnly is FALSE, this parameter must be TRUE. Note: if multiple SoAdSocketConnections are configured for one SoAdSocketConnectionGroup, this parameter must be TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SoAdSocketRemoteAddress, SoAdSocketUdpListenOnly, SoAdSocket

parameter is not available the default behavior configured for the controller in the TcpIp module via the parameter TcpIpIpV4PathMtuEnabled or TcpIpIpV6PathMtuEnabled is

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00018] Parameter Name** SoAdSocketLocalPort **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Type** EcucIntegerParamDef

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00137]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00156] Parameter Name** SoAdSocketPathMTUEnable **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Parameter Name** SoAdSocketMsgAcceptanceFilterEnabled

ConnectionGroup

applied.

**Value Configuration Class**

4

<span id="page-116-0"></span>TcpIpIpV6PathMtuEnabled is set to FALSE.

**Description** Specifies if the BswM\_SoAd\_SoConModeChg notification shall be called in case of So

**Description** Specifies if the SoCon mode change notification callback function of the upper layer shall be called in case of SoCon mode change.

117 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-116-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter must not be set to TRUE if TcpIpIpV4PathMtuEnabled or

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00111]**

**Type** EcucBooleanParamDef

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Parameter Name** SoAdSocketSoConModeChgNotification

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00173]**

**Type** EcucBooleanParamDef

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Parameter Name** SoAdSocketSoConModeChgBswMNotification

Con mode change

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00134] Parameter Name** SoAdSocketTpRxBufferMin **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**SWS Item [ECUC\_SoAd\_00017] Parameter Name** SoAdSocketLocalAddressRef **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00175]**

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Type** Reference to [SoAdBswModules](#page-101-1)

**Parameter Name** SoAdSocketIpAddrAssignmentChgNotifUpperLayerRef

layer of the socket connection).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-117-1"></span>5

118 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Tags:** atp.Status=draft

**Description** Local IP address and interface used for this connection.

**Type** Symbolic name reference to TcpIpLocalAddr

**Description** Specifies the amount of data in bytes (PDU data for the upper layer and PDU Header if

<span id="page-117-2"></span>used) the SoAd shall at least be able to buffer for data reception via each socket connection of the socket connection group and using an upper layer with TP.

IF-API, the required buffer size can be determined automatically.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-117-0"></span>IP address used by this socket connection changes (although it is not a direct upper

**Description** Reference to an additional upper layer that shall be called if the assignment of the local

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Note: in case of a TCP socket where PduHeaderMode is used and an upper layer with

<span id="page-118-0"></span>4

**Description** Reference to an additional upper layer that shall receive socket connection state

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[SoAdSocketConnection](#page-120-1) 1..\* Specifies the socket connection of the socket connection group. [SoAdSocketProtocol](#page-121-2) 1 Choice container: transport protocol for socket connection group

119 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_SoAd\_00161]**

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Type** Reference to [SoAdBswModules](#page-101-1)

**Parameter Name** SoAdSocketSoConModeChgNotifUpperLayerRef

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

changes (although it is not a direct upper layer of the socket connection).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

is either UDP or TCP

SoAdSocketSoConModeChgNotification: EcucBooleanParamDef

defaultValue = false

SoAdSocketFramePriority: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketSoConModeChgNotifUpperLayerRef: EcucReferenceDef

+destination

SoAdSocketIpAddrAssignmentChgNotifUpperLayerRef: EcucReferenceDef

> SoAdBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketDifferentiatedServicesField: EcucIntegerParamDef

+reference

+reference

+parameter

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketIpAddrAssignmentChgNotification: EcucBooleanParamDef

SoAdSocketPathMTUEnable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

TcpIpAddrId: EcucIntegerParamDef

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

SoAdSocketUdp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

+destination

+parameter

+parameter

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> SoAdSocketLocalAddressRef: EcucReferenceDef requiresSymbolicNameValue = true

SoAdSocketSoConModeChgBswMNotification: EcucBooleanParamDef

+choice

+choice

SoAdSocketAutomaticSoConSetup: EcucBooleanParamDef defaultValue = true

SoAdPduHeaderEnable: EcucBooleanParamDef

+parameter

+parameter

SoAdSocketLocalPort: EcucIntegerParamDef

SoAdSocketProtocol: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTpRxBufferMin: EcucIntegerParamDef

SoAdSocketMsgAcceptanceFilterEnabled: EcucBooleanParamDef

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

**Figure 10.6: SoAd Socket Connection Group container**

120 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

SoAdSocketFlowLabel: EcucIntegerParamDef

min = 0 max = 1048575 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+parameter

+parameter

+subContainer

+parameter

+parameter

+reference

min = 0 max = 65535 defaultValue = 0

<span id="page-120-0"></span>**10.2.7 SoAdSocketConnection**

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00009] Container Name** SoAdSocketConnection **Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**SWS Item [ECUC\_SoAd\_00016]**

**Parent Container** [SoAdSocketConnection](#page-120-1)

**Parameter Name** SoAdSocketId

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

> SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**Value Configuration Class**

**Included Containers**

**Description** Specifies the socket connection (Id and remote address information). Note:

**Description** Socket connection identifier used as SoConId in the interaction with upper layers.

**Link time** –

**Post-build time** –

[SoAdSocketRemoteAddress](#page-131-3) 0..1 Container to specify the remote address (IP address and port)

SoAdSocketId: EcucIntegerParamDef

SoAdSocketRemoteAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: SoAd Socket Connection container**

121 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

min = 0 max = 65535 withAuto = true symbolicNameValue = true

withAuto = true

**Container Name Multiplicity Scope / Dependency**

+parameter

+subContainer

**Pre-compile time** X All Variants

SoAd\_SetRemoteAddr().

are specified directly at the group.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-120-1"></span>Parameters which are common to all socket connections of a socket connection group

for a socket connection. If SoAdSocketRemoteAddress is not specified the remote address has to be set by the upper layer via

> SoAdSocketRemoteIpAddress: EcucStringParamDef

SoAdSocketRemotePort: EcucIntegerParamDef

min = 0 max = 65535

+parameter

+parameter

<span id="page-121-0"></span>**10.2.8 SoAdSocketProtocol**

**Container Choices**

<span id="page-121-1"></span>**10.2.9 SoAdSocketUdp**

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00139] Choice Container Name** SoAdSocketProtocol

**SWS Item [ECUC\_SoAd\_00140] Container Name** SoAdSocketUdp **Parent Container** [SoAdSocketProtocol](#page-121-2)

**SWS Item [ECUC\_SoAd\_00135]**

**Type** EcucIntegerParamDef

**Parent Container** [SoAdSocketUdp](#page-121-4)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Parameter Name** SoAdSocketnPduUdpTxBufferMin

PDUs per UDP.

**Parent Container** [SoAdSocketConnectionGroup](#page-112-1)

**Container Name Multiplicity Scope / Dependency**

**Description** Specifies the transport protocol and transport protocol specific parameters used for the socket connections of the socket connection group.

[SoAdSocketTcp](#page-124-2) 0..1 TCP is used as transport protocol for the socket connection

[SoAdSocketUdp](#page-121-4) 0..1 UDP is used as transport protocol for the socket connection

**Description** Specifies that UDP is used as transport protocol for the socket connection group and parameters only related to UDP socket connections.

**Description** Specifies the amount of data in bytes (PDU data provided by the upper layer and PDU

relevant if a nPduUdpTxBuffer is used.

<span id="page-121-3"></span>Header if used) the SoAd shall be able to buffer for data transmission via this socket connection in case the UDP message shall be buffered for transmission of multiple

Note: in case of a UDP socket and an upper layer with TP API is configured, the required buffer size can be determined automatically. This optional parameter is only

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

122 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-121-2"></span>group. Container contains TCP specific parameters.

<span id="page-121-4"></span>group. Container contains UDP specific parameters.

<span id="page-122-2"></span>4

dependency: SoAdTxUdpTriggerMode

**Description** Specifies the time in [s] a UDP socket connection remains in the mode SOAD\_

is deactivated for the related socket connection group.

SOCON\_ONLINE after the latest reception of a frame from the remote peer specified by the remote address. If this optional parameter is not enabled UDP Alive Supervision

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-122-0"></span>the related socket. FALSE implies that the upper layer of the socket connection is either capable to handle malformed messages or applies a checksum mechanism itself.

**Description** Specifies if UDP checksum calculation shall be enabled (TRUE) or skipped (FALSE) on

**Description** Specifies if the socket connection group is only used for reception (TRUE) or used for both reception and transmission (FALSE).

<span id="page-122-1"></span>5

123 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00149]**

**Parent Container** [SoAdSocketUdp](#page-121-4)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00159]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00024] Parameter Name** SoAdSocketUdpListenOnly

**Type** EcucBooleanParamDef

**Parent Container** [SoAdSocketUdp](#page-121-4)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**Parent Container** [SoAdSocketUdp](#page-121-4)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** SoAdSocketUdpChecksumEnabled

**Parameter Name** SoAdSocketUdpAliveSupervisionTimeout

<span id="page-123-1"></span>4

dependency: SoAdSocketProtocol

**Description** Specifies if UDP messages shall be dropped (TRUE) if the length of all contained

<span id="page-123-0"></span>dependency: SoAdPduHeaderEnable

**Description** Specifies the timeout in [s] a nPduUdpTxBuffer is waiting for a PDU with TriggerMode =

only relevant if a nPduUdpTxBuffer is used.

dependency: SoAdTxUdpTriggerMode

124 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

set to TRUE if SoAdPduHeaderEnable is also set to TRUE.

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00154]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00133]**

**Parent Container** [SoAdSocketUdp](#page-121-4)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketUdpTriggerTimeout

**Parent Container** [SoAdSocketUdp](#page-121-4)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketUdpStrictHeaderLenCheckEnabled

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PDUs does not match the length of the whole message or not (FALSE). Shall only be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TRIGGER\_ALWAYS, i.e. when the timeout expires the nPduUdpTxBuffer is transmitted. Timer is reset after each UDP transmission. This optional parameter is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

SoAdSocketUdpTriggerTimeout: EcucFloatParamDef

> min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

SoAdSocketUdpListenOnly: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SoAdSocketnPduUdpTxBufferMin: EcucIntegerParamDef

SoAdSocketUdpStrictHeaderLenCheckEnabled: EcucBooleanParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SoAdSocketUdpChecksumEnabled: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.8: SoAd Socket Connection Protocol UDP container**

**Description** Specifies that TCP is used as transport protocol for the socket connection group and parameters only related to TCP socket connections.

**Description** Specifies the time in seconds how long 'TCP connect attempts are repeated to reach

5

125 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-124-2"></span><span id="page-124-0"></span>SOAD\_SOCON\_ONLINE. This parameter is restricted to socket connection groups

which are initiating a TCP connection and are under control of SoAd.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

SoAdSocketUdp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-124-1"></span>**10.2.10 SoAdSocketTcp**

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00141] Container Name** SoAdSocketTcp **Parent Container** [SoAdSocketProtocol](#page-121-2)

**SWS Item [ECUC\_SoAd\_00174]**

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** SoAdSocketTcpAutoConnectTimeout

AUTOSAR CP R23-11

SoAdSocketUdpAliveSupervisionTimeout: EcucFloatParamDef

<span id="page-125-2"></span>4

**Description** If set to FALSE, SoAd notifies the TP upper layer via transmit confirmation after a Tcp

**Description** Specifies the initiator for this TCP connection. It will not be defined for UDP sockets.

**Description** Specifies to use the keep-alive mechanism for this connection. It will not be defined for

5

126 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

to be initiated in the listen mode.

Initiate are set to true.

**Parameter Name** SoAdSocketTcpImmediateTpTxConfirmation

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00147]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00022] Parameter Name** SoAdSocketTcpInitiate **Parent Container** [SoAdSocketTcp](#page-124-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SoAd\_00148] Parameter Name** SoAdSocketTcpKeepAlive

**Type** EcucBooleanParamDef

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

confirmation immediately after transmit has been accepted by TcpIp.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

must not be set to TRUE if TcpIpTcpKeepAliveEnabled is set to FALSE.

dependency: Parameter shall be configured only if SoAdSocketConnectionGroup.SoAd SocketAutomaticSoConSetup and SoAdSocketConnectionGroup.SoAdSocketTcp

Ack has been received. If set to TRUE, SoAd notifies the TP upper layer via transmit

<span id="page-125-0"></span>TRUE: This TCP connection is initiated by this module. FALSE: This TCP connection is

<span id="page-125-1"></span>UDP sockets. TRUE: This TCP connection will use the keep-alive mechanism. FALSE: This TCP connection will not use the keep-alive mechanism. Note: This parameter

<span id="page-126-1"></span>4

dependency: TcpIpTcpKeepAliveEnabled

**Description** Specifies the interval in seconds between subsequent keepalive probes.

<span id="page-126-0"></span>dependency: SoAdSocketTcpKeepAlive

**Description** Maximum number of times that TCP retransmits an individual data segment before

dependency: SoAdSocketTcpKeepAlive

127 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

aborting the connection.

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00152]**

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00151]**

**Type** EcucIntegerParamDef

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketTcpKeepAliveProbesMax

**Parameter Name** SoAdSocketTcpKeepAliveInterval

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_SoAd\_00153]**

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 7200 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00023] Parameter Name** SoAdSocketTcpNoDelay

**Type** EcucBooleanParamDef

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00171]**

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Parameter Name** SoAdSocketTcpRetransmissionTimeout

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SoAdSocketTcpKeepAliveTime

<span id="page-127-2"></span>probe.

**Description** Specifies the time in seconds between the last data packet sent and the first keepalive

<span id="page-127-1"></span>dependency: SoAdSocketTcpKeepAlive

NagleEnabled is set to FALSE.

<span id="page-127-0"></span>dependency: TcpIpTcpNagleEnabled

**Description** Timeout in [s] before an unacknowledged TCP segment is sent again. If the timeout is set to INF, no TCP segments shall be retransmitted. 5

128 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Description** Specifies not to use the congestion control mechanism for this connection. It will not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

defined for UDP sockets. TRUE: This TCP connection will NOT use congestion control. FALSE: This TCP connection will use congestion control. If the optional parameter is not enabled, the default behavior configured for TcpIp via the parameter TcpIpTcp NagleEnabled is applied. Note: This parameter must not be set to FALSE if TcpIpTcp

4

**Description** Specifies the maximum amount of bytes (PDU data provided by the upper layer and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PDU Header if used) the SoAd may queue for transmission via TCP at the TcpIp

Rationale: prohibits that a socket connection consumes all available transmit buffers at the TcpIp and blocks transmissions via other socket connections. If the optional

module for each socket connection of this socket connection group.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-128-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

parameter is not enabled, the amount of data is not limited.

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00142] Parameter Name** SoAdSocketTcpTxQuota

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00155]**

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** SoAdSocketTCPOptionFilterRef

**Description** Specifies which TCP option filter shall be applied on the related socket.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

129 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Type** Symbolic name reference to TcpIpTcpConfigOptionFilter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

<span id="page-129-0"></span>4

**Description** If set the TCP socket is assigned to a TLS connection. The SoAd need to call Tcpip\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

130 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00163]**

**Parent Container** [SoAdSocketTcp](#page-124-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** SoAdSocketTcpTlsConnectionRef

**Type** Symbolic name reference to TcpIpTlsConnection

**Scope / Dependency**

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ChangeParameter with the reference to the TLS connection as the parameter.

SoAdSocketTcpAutoConnectTimeout: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

SoAdSocketTcpInitiate: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.001 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcpRetransmissionTimeout: EcucFloatParamDef

defaultValue = false

SoAdSocketTcpKeepAlive: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucFloatParamDef

SoAdSocketTCPOptionFilterRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

**Figure 10.9: SoAd Socket Connection Protocol TCP container**

131 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdSocketTcpTlsConnectionRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

SoAdSocketTcpImmediateTpTxConfirmation: EcucBooleanParamDef

SoAdSocketTcp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

SoAdSocketTcpNoDelay: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcpTxQuota: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef

SoAdSocketTcpKeepAliveTime: EcucFloatParamDef

defaultValue = false SoAdSocketTcpKeepAliveProbesMax:

+parameter

+parameter

+parameter

+parameter

+destination

+destination

upperMultiplicity = 1 SoAdSocketTcpKeepAliveInterval:

min = 0 max = 65535 lowerMultiplicity = 0

> min = 0 max = INF defaultValue = 7200 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIp)

TcpIpTcpConfigOptionFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from TcpIp)

<span id="page-131-0"></span>**10.2.11 SoAdSocketRemoteAddress**

**SWS Item [ECUC\_SoAd\_00113] Container Name** SoAdSocketRemoteAddress **Parent Container** [SoAdSocketConnection](#page-120-1)

**SWS Item [ECUC\_SoAd\_00019] Parameter Name** SoAdSocketRemoteIpAddress **Parent Container** [SoAdSocketRemoteAddress](#page-131-3)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00020] Parameter Name** SoAdSocketRemotePort **Parent Container** [SoAdSocketRemoteAddress](#page-131-3)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Subcontainer of SoAdSocketConnection to specify the remote address (IP address and

**Description** IP address of remote node. The configured address must be of the same TcpIpDomain

See message acceptance policy for more details.

<span id="page-131-2"></span>dependency: TcpIpDomainType

**Description** Remote UDP or TCP port used for this connection. To accept any remote port, set So

132 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-131-3"></span>port) for a socket connection. If SoAdSocketRemoteAddress is not specified the remote address has to be set by the upper layer via SoAd\_SetRemoteAddr().

<span id="page-131-1"></span>Type (i.e. IPv4 or IPv6) as the TcpIpLocalAddr referred by SoAdSocketLocalAddress Ref . To accept any remote IP address, set SoAdSocketRemoteIpAddress to "ANY".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AdSocketRemotePort to 0. See message acceptance policy for more details.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-132-0"></span>**10.2.12 SoAdSocketRoute**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00177] Parameter Name** SoAdRxSomeIpAclCheck **Parent Container** [SoAdSocketRoute](#page-132-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00008] Container Name** SoAdSocketRoute **Parent Container** [SoAdConfig](#page-111-1)

**SWS Item [ECUC\_SoAd\_00036] Parameter Name** SoAdRxPduHeaderId **Parent Container** [SoAdSocketRoute](#page-132-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967296

<span id="page-132-2"></span><span id="page-132-1"></span>is enabled.

<span id="page-132-3"></span>HeaderEnable set to TRUE.

**Description** This parameter defines a flag that activates/deactivates the ACL check.

**Tags:** atp.Status=draft

**Description** Describes the path of a PDU from a socket in the TCP/IP stack to an upper layer of the SoAd after reception in the TCP/IP Stack.

**Description** ID contained in the packet received on the TCP/IP connection if the PDU header option

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

133 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

dependency: Parameter shall be configured for SoAdSocketRoute that is related to a SoAdSocketConnection belonging to a SoAdSocketConnectionGroup with SoAdPdu

4

**Description** Choice Reference to a SocketConnection or to a SocketConnectionGroup on which the

**Type** Choice reference to [ [SoAdSocketConnection,](#page-120-1) [SoAdSocketConnectionGroup](#page-112-1) ]

dependency: SoAdRxUpperLayerType

[SoAdSocketRouteDest](#page-134-1) 1..\* Container which specifies the socket route destination.

SoAdRxPduHeaderId: EcucIntegerParamDef min = 0 max = 4294967296 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdRxPduRef: EcucReferenceDef

+reference +destination

SoAdRxUpperLayerType: EcucEnumerationParamDef

> SoAdRxPduId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true SoAdRxRoutingGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

**Figure 10.10: SoAd Socket Route container**

134 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

+parameter

+parameter

SoAdRxSocketConnOrSocketConnBundleRef: EcucChoiceReferenceDef

SoAdRxSomeIpAclCheck: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

dependency: This parameter shall only be set if SoAdEnableAclPolicyCheck is set to

PDU was received. The reference to a SocketConnectionGroup shall only be used for

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

IF: EcucEnumerationLiteralDef

+literal

+literal

TP: EcucEnumerationLiteralDef

> SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SoAd\_00035]**

**Parent Container** [SoAdSocketRoute](#page-132-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

true.

**Parameter Name** SoAdRxSocketConnOrSocketConnBundleRef

**Container Name Multiplicity Scope / Dependency**

+parameter

+parameter

+reference

SoAdSocketRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdSocketRouteDest: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

upper layers with IF API.

<span id="page-134-0"></span>**10.2.13 SoAdSocketRouteDest**

**Configuration Parameters**

**SWS Item [ECUC\_SoAd\_00114] Container Name** SoAdSocketRouteDest **Parent Container** [SoAdSocketRoute](#page-132-1)

**SWS Item [ECUC\_SoAd\_00116]**

**Parent Container** [SoAdSocketRouteDest](#page-134-1)

**Type** EcucIntegerParamDef

**Parameter Name** SoAdRxPduId

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00115] Parameter Name** SoAdRxUpperLayerType **Parent Container** [SoAdSocketRouteDest](#page-134-1)

**Type** EcucEnumerationParamDef

Group.

the SoAd.

<span id="page-134-2"></span>withAuto = true

**Range** IF If interface

**Description** Describes the upper layer destination PDU for a message received on a TcpIp socket.

**Description** This unique identifier is used for a receive cancellation request from an upper layer of

**Description** Specifies the upper layer interface type (must be "IF" in case of multiple RxPdus).

TP TP interface

135 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-134-1"></span>This PDU can produce meta data items of type SOCKET\_CONNECTION\_ID\_16. Multiple socket route destinations in the SoAdSocketRoute can only be used for upper layers of interface type (IF) and only for SoAdSocketRoute referring a Socket ConnectionGroup. In this case SoAdRoutingGroups shall be used to map each SoAd SocketRouteDest uniquely to different socket connections of the SocketConnection

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-135-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: The same SoAdRoutingGroup shall not be referenced by multiple SoAd

<span id="page-135-1"></span>IP stack for transmission. This PDU can consume meta data items of type SOCKET\_

**Description** Reference to the routing group. Mandatory if the parent SoAdSocketRoute contains more than one SoAdSocketRouteDest."

SocketRouteDest of the same SoAdSocketRoute.

**Description** Describes the path of a PDU from an upper layer of the SoAd to the socket in the TCP/

<span id="page-135-2"></span>5

136 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

CONNECTION\_ID\_16.

**SWS Item [ECUC\_SoAd\_00038] Parameter Name** SoAdRxPduRef **Parent Container** [SoAdSocketRouteDest](#page-134-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SoAd\_00117] Parameter Name** SoAdRxRoutingGroupRef **Parent Container** [SoAdSocketRouteDest](#page-134-1)

**Type** Reference to [SoAdRoutingGroup](#page-140-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00007] Container Name** SoAdPduRoute **Parent Container** [SoAdConfig](#page-111-1)

**SWS Item [ECUC\_SoAd\_00160]**

**Parent Container** [SoAdPduRoute](#page-135-1)

**Parameter Name** SoAdTxPduCollectionSemantics

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-135-0"></span>**10.2.14 SoAdPduRoute**

**Configuration Parameters**

**Value Configuration Class**

**Description** Reference to the global PDU structure

The PDU data will be fetched via <Up>\_[SoAd] [If]TriggerTransmit just before the transmission

context of the SoAd\_IfTransmit API.

4 **Description** Specifies if this PDU shall be collected using a queued or last-is-best semantics. This

TriggerTransmit set to TRUE.

SOAD\_COLLECT\_LAST\_IS\_

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SoAdTxPduId **Parent Container** [SoAdPduRoute](#page-135-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SoAd\_00118] Parameter Name** SoAdTxUpperLayerType

**Type** EcucEnumerationParamDef

**Parent Container** [SoAdPduRoute](#page-135-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00031]**

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

**Default value** [SOAD\\_COLLECT\\_QUEUED](#page-136-0)

BEST

**Description** Tx PDU ID of the PDU coming from the PDU Router.

withAuto = true

**Range** IF If Interface

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Specifies the upper layer interface type (must be "IF" in case of multiple PduRoutes).

TP TP Interface

137 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

parameter is only relevant if the PDU collection feature is enabled. Shall only be set to SOAD\_COLLECT\_LAST\_IS\_BEST if the related upper layer is configured with SoAdIf

<span id="page-136-0"></span>executes.

SOAD\_COLLECT\_QUEUED The PDU data will instantly be stored in the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SoAdSocketnPduUdpTxBufferMin, SoAdIfTriggerTransmit

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

EcucEnumerationParamDef IF: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TP: EcucEnumerationLiteralDef

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SOAD\_COLLECT\_QUEUED: EcucEnumerationLiteralDef

SOAD\_COLLECT\_LAST\_IS\_BEST: EcucEnumerationLiteralDef

> SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

TRIGGER\_ALWAYS: EcucEnumerationLiteralDef TRIGGER\_NEVER: EcucEnumerationLiteralDef

**SWS Item [ECUC\_SoAd\_00030] Parameter Name** SoAdTxPduRef **Parent Container** [SoAdPduRoute](#page-135-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**Description** Reference to the global PDU structure

**Container Name Multiplicity Scope / Dependency**

SoAdPduRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdPduRouteDest: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

[SoAdPduRouteDest](#page-138-1) 1..\* Container which specifies the PDU route destination.

SoAdTxPduId: EcucIntegerParamDef min = 0 max = 65535 withAuto = true symbolicNameValue = true

SoAdTxPduRef: EcucReferenceDef

+parameter

+parameter

+reference

SoAdTxUpperLayerType:

SoAdTxPduHeaderId: EcucIntegerParamDef min = 0 max = 4294967296 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdTxRoutingGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+parameter

+parameter

+reference

+parameter

+parameter

SoAdTxUdpTriggerMode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdTxUdpTriggerTimeout: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.11: SoAd Pdu Route container**

138 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdTxSocketConnOrSocketConnBundleRef: EcucChoiceReferenceDef

SoAdTxPduCollectionSemantics: EcucEnumerationParamDef defaultValue = SOAD\_COLLECT\_QUEUED

<span id="page-138-0"></span>**10.2.15 SoAdPduRouteDest**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_SoAd\_00136] Parameter Name** SoAdTxUdpTriggerMode **Parent Container** [SoAdPduRouteDest](#page-138-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

<span id="page-138-1"></span>**SWS Item [ECUC\_SoAd\_00119] Container Name** SoAdPduRouteDest **Parent Container** [SoAdPduRoute](#page-135-1)

**SWS Item [ECUC\_SoAd\_00120] Parameter Name** SoAdTxPduHeaderId **Parent Container** [SoAdPduRouteDest](#page-138-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967296

**Description** Specifies the PDU route destination.

**Description** ID to be sent on the TCP/IP connection if the PDU header option is enabled.

<span id="page-138-2"></span>HeaderEnable set to TRUE.

**Range** TRIGGER\_ALWAYS PDU triggers the transmission

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

139 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Description** Specifies whether a PDU triggers the transmission of the nPduUdpTxBuffer. If this

This parameter is only relevant for UDP connections.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Parameter shall be configured for SoAdPduRouteDest that is related to a SoAdSocketConnection belonging to a SoAdSocketConnectionGroup with SoAdPdu

parameter is set to TRIGGER\_NEVER, SoAd shall use an nPduUdpTxBuffer for the related socket connection. nPduUdpTxBuffer can only be used for upper layers with IF API, i.e. this parameter shall only be set to TRIGGER\_NEVER if all upper layers belonging to the related socket connection have SoAdTxUpperLayerType set to "IF".

TRIGGER\_NEVER PDU does not trigger the transmission

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

<span id="page-139-0"></span>4

**Description** Specifies the timeout in [s] the nPduUdpTxBuffer shall be transmitted at the latest after

TriggerMode is TRIGGER\_NEVER.

dependency: SoAdTxUdpTriggerMode

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00034]**

**Parent Container** [SoAdPduRouteDest](#page-138-1)

**Parameter Name** SoAdTxSocketConnOrSocketConnBundleRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SoAd\_00123] Parameter Name** SoAdTxRoutingGroupRef **Parent Container** [SoAdPduRouteDest](#page-138-1)

**Description** Reference to the routing group.

**Type** Reference to [SoAdRoutingGroup](#page-140-2)

**SWS Item [ECUC\_SoAd\_00150] Parameter Name** SoAdTxUdpTriggerTimeout **Parent Container** [SoAdPduRouteDest](#page-138-1)

**Type** EcucFloatParamDef

**Post-build time** X VARIANT-POST-BUILD

this PDU is put into the buffer. This optional parameter is only relevant if SoAdTxUdp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PDU is to be sent on. The reference to a SocketConnectionGroup shall only be used

**Description** Choice Reference to a SocketConnection or to a SocketConnectionGroup on which the

5

140 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

for upper layers with IF API.

dependency: SoAdSocketProtocol, SoAdTxUpperLayerType

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-2"></span>routing group consists of PDUs. Routing of PDUs can either be forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a SoAd

PduRoute or the other way around specified by a SoAdSocketRoute.

**Pre-compile time** X All Variants

**Type** Choice reference to [ [SoAdSocketConnection,](#page-120-1) [SoAdSocketConnectionGroup](#page-112-1) ]

dependency: SoAdTxUpperLayerType

**Description** Each container describes a specific routing group which can be enabled or disabled. A

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** If set to true this routing group will be enabled after initializing the SoAd module (i.e.

<span id="page-140-1"></span>5

141 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

enabled in the SoAd\_Init function).

withAuto = true

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-140-0"></span>**10.2.16 SoAdRoutingGroup**

**SWS Item [ECUC\_SoAd\_00109] Container Name** SoAdRoutingGroup **Parent Container** [SoAdConfig](#page-111-1)

**SWS Item [ECUC\_SoAd\_00121] Parameter Name** SoAdRoutingGroupId **Parent Container** [SoAdRoutingGroup](#page-140-2)

**Description** Unique ID of Routing Group

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SoAd\_00122]**

**Parent Container** [SoAdRoutingGroup](#page-140-2)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdRoutingGroupIsEnabledAtInit

<span id="page-141-1"></span>4

**Description** Specifies if the If-TxPDUs related to the PduRouteDest containers referenced by this

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

+parameter

**Figure 10.12: SoAd Routing Group container**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[2\]](#page-12-4).

142 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

+parameter

+parameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

routing group can be triggered via SoAd\_IfRoutingGroupTransmit (TRUE) or not

SoAdRoutingGroupId: EcucIntegerParamDef

SoAdRoutingGroupIsEnabledAtInit: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

SoAdRoutingGroupTxTriggerable: EcucBooleanParamDef defaultValue = false

min = 0 max = 65535 withAuto = true symbolicNameValue = true

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-141-0"></span>**10.3 Published Information**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SoAd\_00146]**

**Parent Container** [SoAdRoutingGroup](#page-140-2)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdRoutingGroupTxTriggerable

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(FALSE).

**Value Configuration Class**

<span id="page-142-1"></span>**A Not applicable requirements**

*BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334)*

<span id="page-142-0"></span>**[SWS\_SoAd\_NA\_00296]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_- BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_- BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00160, SRS\_- BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_- BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_- BSW\_00006, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_- BSW\_00331, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_-*

143 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-143-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

[\[SWS\\_SoAd\\_00764\]](#page-45-4)

none

**TOSAR Release R23-11**

[\[SWS\\_SoAd\\_00775\]](#page-37-6) [\[SWS\\_SoAd\\_00776\]](#page-27-4)

<span id="page-143-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-143-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-143-4"></span>**B.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-143-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[SWS\\_SoAd\\_00771\]](#page-36-0) [\[SWS\\_SoAd\\_00772\]](#page-37-3) [\[SWS\\_SoAd\\_00773\]](#page-37-4) [\[SWS\\_SoAd\\_00774\]](#page-37-5)

[\[SWS\\_SoAd\\_00197\]](#page-34-2) [\[SWS\\_SoAd\\_00559\]](#page-35-0) [\[SWS\\_SoAd\\_00563\]](#page-35-1) [\[SWS\\_SoAd\\_00692\]](#page-81-1)

144 of 144 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor