• Replaced Sd\_AclPolicyCheck() by Sd\_RequestRoutingGroupEnable()

• Added [SoAdSocketTimeToLive](#page-132-0).

and [<Up>\\_\[SoAd\]\[Tp\]](#page-96-0) [RxIndication\(\)](#page-96-0)

• Added ACL support.

events.

5

1 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

• Corrected occurrence of TpTp in [<Up>](#page-98-0) [\\_\[SoAd\]\[Tp\]TxConfirmation\(\)](#page-98-0)

• Added [SoAdSocketIpAddrAssign](#page-134-0)[mentChgNotifUpperLayerRef](#page-134-0).

• Removed module prefix from security

• Improved nPdu transmit requirements

• Improved TCP stream handling.

[\[SWS\\_SoAd\\_00734\]](#page-31-0) and [\[SWS\\_SoAd\\_00747\]](#page-31-1).

• Resolved contradiction in [\[SWS\\_SoAd\\_00683\]](#page-33-0).

**Document Title** Specification of Socket Adaptor

**Document Change History**

.

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 416

• Improved [SoAd\\_TcpIpEvent](#page-87-0)() requirement [\[SWS\\_SoAd\\_00688\]](#page-26-0).

• Improved nPdu requirements [\[SWS\\_SoAd\\_00691\]](#page-32-0) and [\[SWS\\_SoAd\\_00735\]](#page-32-1).

• Introduced config parameter

[tification](#page-131-0)

handling.

• Introduced

protocol header.

Sd service

published

5

2 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TLS (DRAFT)

editorial changes

• Added NA infix to "not applicable"

requirement [\[SWS\\_SoAd\\_NA\\_00296\]](#page-166-0).

[SoAdSocketSoConModeChgBswMNo-](#page-131-0)

• Added limitations for SomeIP protocol

• Introduced config parameter [SoAd-](#page-147-0)

• Introduced config parameter [SoAd-](#page-143-0)[SocketTcpAutoConnectTimeout](#page-143-0)

[SoAd\\_IsConnectionReady](#page-82-0)() to retrieve connection status from TcpIp

• Introduction of Security Event reporting

• Added limitations for checking SomeIP

• Support for selectable PDU reception paths for multiple instances of the same

• Changed Document Status from Final to

• Introduction of Transport Layer Security -

• minor corrections / clarifications /

• Added state switch in context of [SoAd\\_ReleaseRemoteAddr](#page-76-0)()

[SocketTcpRetransmissionTimeout](#page-147-0)

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

• Rollout of Runtime Errors

requirements

• Editorial changes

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

5

3 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

Std\_ReturnType

• Clarifications and corrections of

• Optimization for Client/Server

• Clarifications and corrections of

• Introduction of IPv6 for in-vehicle

• Support for decoupled data transmission

• Introduction of reliable TxConfirmations

• editorial Clarifications and corrections of

• Support for Service Migration of Service Discovery Clients (SpecificRoutingGroup

• [SoAd\\_RequestIpAddrAssignment](#page-65-0)

• Clarifications and corrections of requirements and sequence charts

• Clarifications and corrections of requirements and sequence charts

• Clarifications and corrections of requirements and sequence charts

• Removed chapter(s) on change

• TP API: NotifResultType replaced by

• TP API: Harmonization of ChangeParameter function

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• APIs for SWS TCP/IP module interaction

• Functionality to trigger IPdus for sending

• Rectify inconsistencies in synchronicity

added/updated

has been added

and reentrancy

Administration • Initial Release Revision

4 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

• DoIP functionality removed

• Adjust parameter multiplicity

• New traceability mechanism

• Allow for Post-Build Configuration

• API for IP address change notification

• Allow full handling of TCP connections

• ComStack Harmonization.

4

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

5 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

6 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[7.1 Socket Connections](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Socket Connection Open](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.1.2 Socket Connection Close](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.1.3 Socket Connection Open/Close Sequence Remarks](#page-26-1) . . . . . 27 [7.1.4 Notifications](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.5 Connection Status](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2 PDU Transmission](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.1 PDU Transmission via IF-API](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [7.2.2 PDU Transmission via IF-API and nPduUdpTxBuffer](#page-30-0) . . . . . 31 [7.2.3 PDU Transmission via IfRoutingGroupTransmit API](#page-33-1) . . . . . 34 [7.2.4 PDU Transmission via TP-API](#page-34-0) . . . . . . . . . . . . . . . . . 35 [7.3 PDU Header option](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.4 PDU Reception](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.4.1 PDU Reception via IF-API](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [7.4.2 PDU Reception via TP-API \(PDU Header disabled\)](#page-41-0) . . . . . 42 [7.4.3 PDU Reception via TP-API \(PDU Header enabled\)](#page-42-0) . . . . . . 43 [7.5 Best Match Algorithm](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.6 Message Acceptance Policy](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.7 TP PDU Cancelation](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.8 Disconnection and recovery](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.9 Routing Groups](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.10 PDU fan-out](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.11 Buffer handling](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 AUTOSAR TCP/IP Stack](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 Generic Upper Layer](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 File structure](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3.1 Code file structure](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 Version check](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.12 Security Events](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.13 Error Classification](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.13.1 Development Errors](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.13.2 Runtime Errors](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.13.3 Production Errors](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.13.4 Extended Production Errors](#page-51-2) . . . . . . . . . . . . . . . . . . . 52 [7.14 Version checking](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

[8 API specification](#page-52-0) 53

7 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[8.1 Imported types](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2 Type definitions](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.1 SoAd\\_SoConIdType](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.2 SoAd\\_SoConModeType](#page-53-2) . . . . . . . . . . . . . . . . . . . . . 54 [8.2.3 SoAd\\_RoutingGroupIdType](#page-53-3) . . . . . . . . . . . . . . . . . . . 54 [8.2.4 SoAd\\_ConfigType](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.5 SoAd\\_MeasurementIdxType](#page-54-1) . . . . . . . . . . . . . . . . . . 55 [8.3 Function definitions](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.1 General](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.1.1 SoAd\\_GetVersionInfo](#page-55-2) . . . . . . . . . . . . . . . . . 56 [8.3.1.2 SoAd\\_Init](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2 Normal Operation](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.2.1 SoAd\\_IfTransmit](#page-56-1) . . . . . . . . . . . . . . . . . . . . 57 [8.3.2.2 SoAd\\_IfRoutingGroupTransmit](#page-57-0) . . . . . . . . . . . . 58 [8.3.2.3 SoAd\\_IfSpecificRoutingGroupTransmit](#page-58-0) . . . . . . . . 59 [8.3.2.4 SoAd\\_TpTransmit](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [8.3.3 Transmit/Receive Cancelation API](#page-60-0) . . . . . . . . . . . . . . . 61 [8.3.3.1 SoAd\\_TpCancelTransmit](#page-60-1) . . . . . . . . . . . . . . . 61 [8.3.3.2 SoAd\\_TpCancelReceive](#page-61-0) . . . . . . . . . . . . . . . . 62 [8.3.4 Information and Control API](#page-61-1) . . . . . . . . . . . . . . . . . . 62 [8.3.4.1 SoAd\\_GetSoConId](#page-61-2) . . . . . . . . . . . . . . . . . . . 62 [8.3.4.2 SoAd\\_OpenSoCon](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [8.3.4.3 SoAd\\_CloseSoCon](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [8.3.4.4 SoAd\\_GetSoConMode](#page-64-0) . . . . . . . . . . . . . . . . . 65 [8.3.4.5 SoAd\\_RequestIpAddrAssignment](#page-65-1) . . . . . . . . . . . 66 [8.3.4.6 SoAd\\_ReleaseIpAddrAssignment](#page-66-0) . . . . . . . . . . . 67 [8.3.4.7 SoAd\\_GetLocalAddr](#page-67-0) . . . . . . . . . . . . . . . . . . 68 [8.3.4.8 SoAd\\_GetPhysAddr](#page-68-0) . . . . . . . . . . . . . . . . . . 69 [8.3.4.9 SoAd\\_GetRemoteAddr](#page-68-1) . . . . . . . . . . . . . . . . . 69 [8.3.4.10 SoAd\\_EnableRouting](#page-70-0) . . . . . . . . . . . . . . . . . 71 [8.3.4.11 SoAd\\_EnableSpecificRouting](#page-70-1) . . . . . . . . . . . . . 71 [8.3.4.12 SoAd\\_DisableRouting](#page-71-0) . . . . . . . . . . . . . . . . . 72 [8.3.4.13 SoAd\\_DisableSpecificRouting](#page-72-0) . . . . . . . . . . . . . 73 [8.3.4.14 SoAd\\_SetRemoteAddr](#page-73-0) . . . . . . . . . . . . . . . . . 74 [8.3.4.15 SoAd\\_SetUniqueRemoteAddr](#page-74-0) . . . . . . . . . . . . . 75 [8.3.4.16 SoAd\\_ReleaseRemoteAddr](#page-76-1) . . . . . . . . . . . . . . 77 [8.3.4.17 SoAd\\_TpChangeParameter](#page-77-0) . . . . . . . . . . . . . . 78

[8.3.4.18 SoAd\\_ReadDhcpHostNameOption](#page-77-1) . . . . . . . . . . 78 [8.3.4.19 SoAd\\_WriteDhcpHostNameOption](#page-79-0) . . . . . . . . . . 80 [8.3.4.20 SoAd\\_GetAndResetMeasurementData](#page-80-0) . . . . . . . . 81 [8.3.4.21 SoAd\\_IsConnectionReady](#page-82-1) . . . . . . . . . . . . . . . 83

[8.4 Callback notifications](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.4.1 SoAd\\_RxIndication](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [8.4.2 SoAd\\_CopyTxData](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85 [8.4.3 SoAd\\_TxConfirmation](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . 86 [8.4.4 SoAd\\_TcpAccepted](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . 87 [8.4.5 SoAd\\_TcpConnected](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . 88 [8.4.6 SoAd\\_TcpIpEvent](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.4.7 SoAd\\_LocalIpAddrAssignmentChg](#page-88-0) . . . . . . . . . . . . . . . 89 [8.5 Scheduled functions](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.5.1 Terms and definitions](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . 90 [8.5.2 SoAd\\_MainFunction](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . 90 [8.6 Expected interfaces](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.6.1 Mandatory interfaces](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . 91 [8.6.2 Optional interfaces](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.6.3 Configurable interfaces](#page-92-0) . . . . . . . . . . . . . . . . . . . . . 93 [8.6.3.1 <Up>\\_\[SoAd\]\[If\]RxIndication](#page-93-0) . . . . . . . . . . . . . 94 [8.6.3.2 <Up>\\_\[SoAd\]\[If\]TriggerTransmit](#page-93-1) . . . . . . . . . . . . 94 [8.6.3.3 <Up>\\_\[SoAd\]\[If\]TxConfirmation](#page-94-0) . . . . . . . . . . . . 95 [8.6.3.4 <Up>\\_\[SoAd\]\[Tp\]StartOfReception](#page-95-0) . . . . . . . . . . 96 [8.6.3.5 <Up>\\_\[SoAd\]\[Tp\]CopyRxData](#page-96-1) . . . . . . . . . . . . . 97 [8.6.3.6 <Up>\\_\[SoAd\]\[Tp\]RxIndication](#page-96-2) . . . . . . . . . . . . . 97 [8.6.3.7 <Up>\\_\[SoAd\]\[Tp\]CopyTxData](#page-97-0) . . . . . . . . . . . . . 98 [8.6.3.8 <Up>\\_\[SoAd\]\[Tp\]TxConfirmation](#page-98-1) . . . . . . . . . . . 99 [8.6.3.9 <Up>\\_SoConModeChg](#page-99-0) . . . . . . . . . . . . . . . . 100 [8.6.3.10 <Up>\\_LocalIpAddrAssignmentChg](#page-99-1) . . . . . . . . . . 100

[9 Sequence diagrams and Transition Tables](#page-100-0) 101

[10 Configuration specification](#page-110-0) 111

8 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[10.1 How to read this chapter](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.2 Containers and configuration parameters](#page-110-2) . . . . . . . . . . . . . . . . . 111 [10.2.1 SoAd](#page-110-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.2.2 SoAdBswModules](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . 112 [10.2.3 SoAdGeneral](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [10.2.4 SoAdSecurityEventRefs](#page-121-0) . . . . . . . . . . . . . . . . . . . . . 122

[9.1 Address - Assignment](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.2 Socket Connection Setup - UDP](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . 102 [9.3 Socket Connection Setup - TCP](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . 103 [9.4 Reception - Upper Layer If API](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . 105 [9.5 Reception - Upper Layer TP API](#page-105-0) . . . . . . . . . . . . . . . . . . . . . 106 [9.6 Transmission - Upper Layer If API - TCP](#page-107-0) . . . . . . . . . . . . . . . . . 108 [9.7 Transmission - Upper Layer If API - UDP](#page-108-0) . . . . . . . . . . . . . . . . . 109 [9.8 Transmission - Upper Layer TP API](#page-109-0) . . . . . . . . . . . . . . . . . . . . 110

[10.2.5 SoAdConfig](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [10.2.6 SoAdSocketConnectionGroup](#page-126-0) . . . . . . . . . . . . . . . . . 127 [10.2.7 SoAdSocketConnection](#page-137-0) . . . . . . . . . . . . . . . . . . . . . 138 [10.2.8 SoAdSocketProtocol](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.9 SoAdSocketUdp](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . 140 [10.2.10 SoAdSocketTcp](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . 144 [10.2.11 SoAdSocketRemoteAddress](#page-150-0) . . . . . . . . . . . . . . . . . . 151 [10.2.12 SoAdSocketRoute](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . . 153 [10.2.13 SoAdSocketRouteDest](#page-154-0) . . . . . . . . . . . . . . . . . . . . . 155 [10.2.14 SoAdPduRoute](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . 157 [10.2.15 SoAdPduRouteDest](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . 160 [10.2.16 SoAdRoutingGroup](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . 164 [10.3 Published Information](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 166

[A Not applicable requirements](#page-166-1) 167

[B Change history of AUTOSAR traceable items](#page-167-0) 168

[lease R23-11](#page-167-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [B.1.1 Added Specification Items in R23-11](#page-167-2) . . . . . . . . . . . . . . 168 [B.1.2 Changed Specification Items in R23-11](#page-167-3) . . . . . . . . . . . . 168 [B.1.3 Deleted Specification Items in R23-11](#page-167-4) . . . . . . . . . . . . . 168

[lease R24-11](#page-167-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [B.2.1 Added Specification Items in R24-11](#page-167-6) . . . . . . . . . . . . . . 168 [B.2.2 Changed Specification Items in R24-11](#page-167-7) . . . . . . . . . . . . 168 [B.2.3 Deleted Specification Items in R24-11](#page-168-0) . . . . . . . . . . . . . 169

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-167-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-167-5)

9 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

10 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

structure of the TCP/IP stack is shown schematically for information purposes.

determined as the source and sink that it needs to travel from and to.

**Figure 1.1: Extended AUTOSAR Communication Stack.**

11 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

[SoAdSocketProtocol](#page-138-1) contains a SoAdSocketTcp subcontainer).

[SoAdSocketProtocol](#page-138-1) contains a SoAdSocketUdp subcontainer).

12 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

13 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

SOME/IP Protocol Specification [\[3\]](#page-12-5) specifies with [PRS\_SOMEIP\_00535] that all Transport Protocol Bindings shall support transporting more than one SOME/IP message in a Transport Layer PDU. In case of TCP this requirement is out of SoAd scope since the message packing and transportation over a TCP stream can not be influenced by SoAd. In case of UDP collecting of SOME/IP message is limited to IF API only. According to [\[SWS\\_SoAd\\_00553\]](#page-35-0) a SOME/IP message will be retrieved from

14 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

This specification does not prescribe a certain physical layer or data rate.

(header ID in this document) and the second 4 bytes as payload length.

valid. Invalid IDs shall be responded with corresponding error codes.

<span id="page-13-1"></span>**4.1 Limitations**

unacceptably high percentage.

dedicated routing paths.

SOAD\_E\_INV\_PDUHEADER\_ID is raised.

upper layer via TP API and immediately sent over UDP. Packing of messages is not

15 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

foreseen and not supported in this case.

<span id="page-14-0"></span>**4.2 Applicability to car domains**

No restrictions.

<span id="page-15-0"></span>**5 Dependencies to other modules**

modules and how other modules will call the SoAd.

possible upper layer modules of the TcpIp module.

• PDU Router (PduR) [\[4\]](#page-12-6): IF-PDU and TP-PDU API

• XCP on Ethernet (Xcp) [\[6\]](#page-12-8) : IF-PDU API

• UDP Network Management (UdpNm) [\[5\]](#page-12-7): IF-PDU API

• Service Discovery (Sd) [\[7\]](#page-12-9): IF-PDU API, Control API [8.3.4](#page-61-1)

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

• Diagnostics over IP (DoIP) [\[8\]](#page-12-10): IF-PDU and TP-PDU API, Control API [8.3.4](#page-61-1)

For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral [\[2\]](#page-12-4).

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral [\[2\]](#page-12-4).

16 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[\[SWS\\_SoAd\\_00765\]](#page-19-0) [\[SWS\\_SoAd\\_00766\]](#page-19-1)

[\[SWS\\_SoAd\\_00532\]](#page-73-1) [\[SWS\\_SoAd\\_00694\]](#page-46-1) [\[SWS\\_SoAd\\_00695\]](#page-46-2) [\[SWS\\_SoAd\\_00742\]](#page-46-3) [\[SWS\\_SoAd\\_00743\]](#page-18-1) [\[SWS\\_SoAd\\_00745\]](#page-76-3) [\[SWS\\_SoAd\\_00746\]](#page-76-4) [\[SWS\\_SoAd\\_00762\]](#page-47-1)

[\[SWS\\_SoAd\\_00546\]](#page-30-1) [\[SWS\\_SoAd\\_00547\]](#page-30-2) [\[SWS\\_SoAd\\_00548\]](#page-31-2) [\[SWS\\_SoAd\\_00549\]](#page-31-3) [\[SWS\\_SoAd\\_00550\]](#page-32-2) [\[SWS\\_SoAd\\_00683\]](#page-33-0) [\[SWS\\_SoAd\\_00684\]](#page-33-2) [\[SWS\\_SoAd\\_00685\]](#page-31-4) [\[SWS\\_SoAd\\_00690\]](#page-32-3) [\[SWS\\_SoAd\\_00691\]](#page-32-0) [\[SWS\\_SoAd\\_00696\]](#page-32-4) [\[SWS\\_SoAd\\_00697\]](#page-33-3) [\[SWS\\_SoAd\\_00734\]](#page-31-0) [\[SWS\\_SoAd\\_00735\]](#page-32-1) [\[SWS\\_SoAd\\_00736\]](#page-32-5) [\[SWS\\_SoAd\\_00747\]](#page-31-1)

[\[SWS\\_SoAd\\_00738\]](#page-29-1) [\[SWS\\_SoAd\\_00739\]](#page-29-2)

[\[SWS\\_SoAd\\_00748\]](#page-80-1) [\[SWS\\_SoAd\\_00749\]](#page-81-0) [\[SWS\\_SoAd\\_00750\]](#page-81-1) [\[SWS\\_SoAd\\_00751\]](#page-81-2) [\[SWS\\_SoAd\\_00752\]](#page-81-3) [\[SWS\\_SoAd\\_00753\]](#page-81-4) [\[SWS\\_SoAd\\_00754\]](#page-81-5) [\[SWS\\_SoAd\\_00755\]](#page-81-6) [\[SWS\\_SoAd\\_00756\]](#page-82-3) [\[SWS\\_SoAd\\_00757\]](#page-80-2)

[\[SWS\\_SoAd\\_00774\]](#page-40-2) [\[SWS\\_SoAd\\_00775\]](#page-40-3)

[\[SWS\\_SoAd\\_00741\]](#page-27-1)

[\[SWS\\_SoAd\\_00740\]](#page-41-1)

[\[SWS\\_SoAd\\_00758\]](#page-39-0)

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

<span id="page-16-7"></span>**[SRS\_Eth\_00163]** Method Call Request Check [\[SWS\\_SoAd\\_00772\]](#page-39-1) [\[SWS\\_SoAd\\_00773\]](#page-40-1)

**Table 6.1: Requirements Tracing**

17 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

measurement counter values

**Requirement Description Satisfied by**

<span id="page-16-9"></span><span id="page-16-8"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_SoAd\\_00763\]](#page-49-2) [\[SWS\\_SoAd\\_00764\]](#page-50-2) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_SoAd\\_00732\]](#page-57-1) [\[SWS\\_SoAd\\_00744\]](#page-76-2)

<span id="page-17-0"></span>**7 Functional specification**

Order (Endianness) within a PDU.

<span id="page-17-1"></span>**7.1 Socket Connections**

order and completeness.

The SoAd enables PDU-based communication via the TCP/IP network. Therefore AU-TOSAR I-PDUs are mapped to socket connections which are configured and maintained by SoAd. To use a socket connection for more than one I-PDU a SoAd PDU Header can optionally be added in front of each I-PDU. A message acceptance policy is specified to define which TCP connections and UDP datagrams from remote nodes are accepted. Socket connections can be opened automatically or manually via a request from the upper layer. For disconnection and recovery of a socket connection a policy is defined. An upper layer of the SoAd can use the IF-API as well as the TP-API for transmission and reception of PDUs.To selectively enable/disable the routing of PDUs from or to socket connections PDU routing groups are defined and can be controlled by the upper layer of the SoAd. An IF-PDU can also be forwarded to multiple socket connections or a message received from a socket connection can be forwarded as different IF-PDUs to the same or different upper layers of the SoAd (PDU Fan-out).

Note: The SoAd Module does not provide any means for adaption of the Bit- or Byte-

The TCP/IP communication is based on internet sockets. An internet socket is the endpoint of a communication link which is identified by the tuple IP address and port. Depending on the transport protocol sockets are separated in UDP sockets for connection-less communication via the User Datagram Protocol (UDP) and TCP sockets for connection-oriented communication via the Transmission Control Protocol (TCP). TCP is based on point-to-point communication relations. A broadcast or multicast is not possible in TCP. TCP requires for one party to establish the connection and for the other to accept the incoming request. Two stations may establish multiple connections with each other, each will be handled by a different socket and need to differ at least in one of the port numbers used. In TCP all messages sent from a source to a sink are considered a continuous stream of consecutive bytes with preserved order. An acknowledgement scheme is in place to preserve the byte order spanning all messages. Messages are retransmitted by the source if the sink does not acknowledge reception within a certain time. TCP ensures data integrity (using checksums), byte

For the abstraction of the TCP/IP communication SoAd defines socket connections. A SoAd socket connection specifies a connection between a local socket (i.e. local address identifier and local port) and a remote socket (i.e. remote IP address and port), as well as connection parameters like transport protocol, usage of the SoAd PDU Header, buffer requirements, connection setup, transport protocol related parameters and so on. Each socket connection can be identified by a unique identifier (SoConId). For the simultaneous support of multiple communication partners per local socket, socket

18 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

connections with identical connection parameters can be grouped to socket connection

**[SWS\_SoAd\_00588]** dSoAd shall store a request to open or close a socket connection when called with [SoAd\\_OpenSoCon](#page-62-1)() and [SoAd\\_CloseSoCon](#page-63-1)() respectively, but handle the request only in the [SoAd\\_MainFunction](#page-89-3)() respecting the connection setup

6. pending transmissions initiated via [SoAd\\_IfRoutingGroupTransmit](#page-57-2)() or

**[SWS\_SoAd\_00589]** dIn the [SoAd\\_MainFunction](#page-89-3)(), SoAd shall try to open each

2. Open is either (a) explicitly requested by a previous [SoAd\\_OpenSoCon](#page-62-1)() call which has not been revoked by a following [SoAd\\_CloseSoCon](#page-63-1)() call or (b) im-

3. remote address is set (either specified by configuration or set via the function

4. local IP address is assigned, i.e. [SoAd\\_LocalIpAddrAssign](#page-88-1)[mentChg](#page-88-1)() has been called with the related LocalAddrId and

19 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

plicitly requested when [SoAdSocketAutomaticSoConSetup](#page-128-0) is TRUE

dSoAd shall lock the remote address during the following situations:

1. TCP socket connections not in state SOAD\_SOCON\_OFFLINE,

groups.

and shutdown policy.c

<span id="page-18-1"></span>**[SWS\_SoAd\_00743]**

2. active receptions,

4. active transmissions,

<span id="page-18-0"></span>**7.1.1 Socket Connection Open**

[SoAd\\_SetRemoteAddr](#page-73-2)())

c

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

3. pending receptions of TP-PDUs,

5. pending transmissions of the nPdu feature,

[SoAd\\_IfSpecificRoutingGroupTransmit](#page-58-1)().

A locked remote address can't be modified by upper layers.c

socket connection which fulfills all of the following criterias:

TCPIP\_IPADDR\_STATE\_ASSIGNED as State.

1. No TcpIp socket is assigned to the socket connection

<span id="page-19-2"></span>**[SWS\_SoAd\_00590]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-89-3)[Function](#page-89-3)() to open either a UDP socket connection which is part of a socket connection group containing a single socket connection (i.e. there is only one socket connection in the socket connection group configuration container) or a TCP socket

1. Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the TcpIp\_DomainType implicitly specified by [SoAdSocketLocalAddress-](#page-134-1)

3. Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by [SoAdSocketLocalAddressRef](#page-134-1) and local

4. In case of a TCP socket initiate the TCP connection by calling

dIf [SoAdSocketTcpAutoConnectTimeout](#page-143-0) has been configured for that socket connection to a value > 0 SoAd shall repeat the invocation stated in [\[SWS\\_SoAd\\_00590\]](#page-19-2) bullet (4) only for the time specified in [SoAdSocketTcpAutoConnectTimeout](#page-143-0).c

dIf [SoAdSocketTcpAutoConnectTimeout](#page-143-0) has elapsed for that socket connection

Note: Socket connections with elapsed [SoAdSocketTcpAutoConnectTimeout](#page-143-0) will

**[SWS\_SoAd\_00638]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-89-3)[Function](#page-89-3)() to open a TCP socket connection with [SoAdSocketTcpInitiate](#page-144-0) set to

20 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

and the socket connection has not yet reached SOAD\_SOCON\_ONLINE, then

3. the socket connection shall be put into SOAD\_SOCON\_OFFLINE.

4. the socket connection shall stay in SOAD\_SOCON\_OFFLINE.

2. the socket connection shall close related TcpIp socket.

1. the runtime error SOAD\_E\_TCP\_AUTOCONNECT\_FAILED shall be raised.

[Ref](#page-134-1), and the protocol type specified by [SoAdSocketProtocol](#page-138-1).

2. Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-21-0).

connection with [SoAdSocketTcpInitiate](#page-144-0) set to TRUE:

port specified by [SoAdSocketLocalPort](#page-130-0).

TcpIp\_TcpConnect().

*Upstream requirements:* [SRS\\_Eth\\_00017](#page-16-2)

*Upstream requirements:* [SRS\\_Eth\\_00017](#page-16-2)

become inactive until module is reset.

<span id="page-19-0"></span>**[SWS\_SoAd\_00765]**

<span id="page-19-1"></span>**[SWS\_SoAd\_00766]**

c

c

FALSE:

1. In case no Listen-Socket is assigned to the socket connection:

and local port specified by [SoAdSocketLocalPort](#page-130-0).

(d) Assign the Listen-Socket to the socket connection group

nections that are part of the TCP socket connection group

2. In case the Listen-Socket is already assigned to the socket connection:

c

(a) Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the TcpIp\_DomainType implicitly specified by [SoAdSocketLocal-](#page-134-1)[AddressRef](#page-134-1), and the protocol type specified by [SoAdSocketProtocol](#page-138-1).

(b) Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-21-0).

(c) Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by [SoAdSocketLocalAddressRef](#page-134-1)

(e) Activate the socket connection to accept connections from remote nodes

(a) Activate the socket connection to accept connections from remote nodes

Note: all socket connections of a TCP socket connection group (and [SoAdSock](#page-144-0)[etTcpInitiate](#page-144-0) set to FALSE) share one TcpIp socket for incoming connection requests ("Listen-Socket"), but use a separate TcpIp socket created by the TcpIp module and provided via [SoAd\\_TcpAccepted](#page-86-1)() after the connection has been establishment.

**[SWS\_SoAd\_00639]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-89-3)[Function](#page-89-3)() to open a UDP socket connection which is part of a socket connection group containing multiple socket connections (i.e. there is more than one socket con-

(a) Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the domain type implicitly specified by [SoAdSocketLocalAddress-](#page-134-1)

(b) Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-21-0)

(c) Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by [SoAdSocketLocalAddressRef](#page-134-1)

(e) Activate the socket connection for communication via the shared UDP socket

21 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[Ref](#page-134-1), and the protocol type specified by [SoAdSocketProtocol](#page-138-1).

nection in the socket connection group configuration container):

1. In case no UDP socket is assigned to the socket connection group:

and local port specified by [SoAdSocketLocalPort](#page-130-0).

(d) Assign the UDP socket to the socket connection group

of the socket connection group

(f) Listen for a remote connection requests on the Listen-Socket by calling TcpIp\_TcpListen() with MaxChannels set to the number of socket con-

2. In case the UDP socket is already assigned to the socket connection group:

Note: all socket connections of a UDP socket connection group share the same TcpIp

<span id="page-21-0"></span>**[SWS\_SoAd\_00689]** dIn case socket related parameters shall be changed as part of allocating a new socket, SoAd shall change the parameters according to the configuration of the associated socket connection by calling TcpIp\_ChangeParameter() with

1. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_RXWND\_MAX and the value specified by [SoAdSocketTpRxBufferMin](#page-133-0) if the optional parameter is enabled

2. TCPIP\_PARAMID\_FRAMEPRIO and the value specified by [SoAdSocket-](#page-129-0)

3. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_NAGLE and the value 0x01 if the related optional parameter [SoAdSocketTcpNoDelay](#page-147-1) is set to FALSE or 0x00 if

4. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE and the value

5. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_TIME and the value specified by [SoAdSocketTcpKeepAliveTime](#page-146-0) if the optional parameter

6. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_PROBES\_MAX and the value specified by [SoAdSocketTcpKeepAliveProbesMax](#page-146-1) if the op-

7. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_INTERVAL and the value specified by [SoAdSocketTcpKeepAliveInterval](#page-145-1) if the optional pa-

8. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_OPTIONFILTER and the value of TcpIpTcpConfigOptionFilterId specified in TcpIpTcpConfigOptionFilter referenced by [SoAdSocketTCPOptionFilterRef](#page-148-0) if the

9. TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value specified by [SoAdSocket-](#page-131-1)

10. TCPIP\_PARAMID\_FLOWLABEL and the value specified by [SoAdSocket-](#page-129-1)

22 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[PathMTUEnable](#page-131-1) if the optional parameter is enabled.

[FlowLabel](#page-129-1) if the optional parameter is enabled.

ParameterId and ParameterValue for each related clause as specified below:

[FramePriority](#page-129-0) if the optional parameter is enabled

the parameter is set to TRUE.

tional parameter is enabled

optional parameter is enabled.

rameter is enabled.

is enabled

specified by [SoAdSocketTcpKeepAlive](#page-145-0)

of the socket connection group

c

socket.

(a) Activate the socket connection for communication via the shared UDP socket

11. TCPIP\_PARAMID\_DSCP and the value specified by [SoAdSocketDifferenti-](#page-128-1)

12. In case of a UDP socket: TCPIP\_PARAMID\_UDP\_CHECKSUM and the value of

13. In case of a TCP socket: If [SoAdSocketTcpTlsConnection-](#page-149-0)[Ref](#page-149-0) is defined the function shall be called with the parameter ID TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT and the value from this reference as the parameter value to assign a TLS connection to this socket.

14. In case of a TCP socket: TCPIP\_PARAMID\_TCP\_RETRANSMIT\_TIMEOUT and the value specified by [SoAdSocketTcpRetransmissionTimeout](#page-147-0) if the optional parameter is enabled. If [SoAdSocketTcpRetransmissionTimeout](#page-147-0) is configured to INF, SoAd shall use the corresponding value representing INF

15. TCPIP\_PARAMID\_TTL and the value specified by [SoAdSocketTimeToLive](#page-132-0) if

**[SWS\_SoAd\_00591]** dWithin [SoAd\\_MainFunction](#page-89-3)() and after successfully performing the open actions, SoAd shall change the state of the socket connection to SOAD\_SOCON\_ONLINE in case of a UDP socket and either [SoAdSocketUdpLis](#page-141-0)[tenOnly](#page-141-0) is set to TRUE or a remote address is set by a value that does not contain

**[SWS\_SoAd\_00686]** dWithin [SoAd\\_MainFunction](#page-89-3)() and after successfully performing the open actions, SoAd shall change the state of the socket connection to

2. a UDP socket connection that is configured with a remote address containing

<span id="page-22-0"></span>**[SWS\_SoAd\_00592]** dWithin [SoAd\\_RxIndication](#page-83-1)() and before analyzing or forwarding of any message data, SoAd shall (a) overwrite the remote address parts specified with wildcards (e.g. remote IP address set to TCPIP\_IPADDR\_ANY) with the related source address parts of the received message and (b) change the state of the socket connection to SOAD\_SOCON\_ONLINE in case all of the following conditions

23 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

1. Current connection state is not SOAD\_SOCON\_ONLINE

[atedServicesField](#page-128-1) if the optional parameter is enabled.

[SoAdSocketUdpChecksumEnabled](#page-140-0).

from TcpIp module.

c

c

are true:

any wildcards.c

wildcards.

2. UDP socket

the optional parameter is enabled.

SOAD\_SOCON\_RECONNECT in case of

1. a TCP socket connection or

3. [SoAdSocketUdpListenOnly](#page-141-0) is set to FALSE

5. Remote address is set, but contains wildcards

1. Current connection state is not SOAD\_SOCON\_ONLINE

3. [SoAdSocketTcpInitiate](#page-144-0) is set to TRUE

[SocketTcpInitiate](#page-144-0) set to FALSE:

c

c

are true:

2. TCP socket

wildcards

E\_OK

c

4. [SoAdSocketMsgAcceptanceFilterEnabled](#page-130-1) is set to TRUE

6. Received message is accepted according to the message acceptance policy

**[SWS\_SoAd\_00593]** dWithin [SoAd\\_TcpConnected](#page-87-3)() SoAd shall change the state of the socket connection to SOAD\_SOCON\_ONLINE in case all of the following conditions

**[SWS\_SoAd\_00594]** dAt [SoAd\\_TcpAccepted](#page-86-1)(), SoAd shall perform the following actions if the TCP [SoAdSocketConnectionGroup](#page-127-0) related to SocketId has [SoAd-](#page-144-0)

1. choose one of the socket connections using the best match algorithm (see [\[SWS\\_SoAd\\_00680\]](#page-44-2)), and either proceed with the selected socket connection or skip further processing and return with E\_NOT\_OK if no match can be found

2. overwrite the remote address parts specified with wildcards (e.g. remote IP address set to TCPIP\_IPADDR\_ANY) with the related source address parts of the received message if the remote address set for the socket connection contains

3. assign the TcpIp socket used for the established connection and provided as

4. change the state of this socket connection to SOAD\_SOCON\_ONLINE and return

**[SWS\_SoAd\_00636]** dAt [SoAd\\_TcpAccepted](#page-86-1)(), SoAd shall perform the following actions if the TCP [SoAdSocketConnectionGroup](#page-127-0) related to SocketId has both [SoAdSocketTcpInitiate](#page-144-0) and [SoAdSocketMsgAcceptanceFilterEnabled](#page-130-1) set to FALSE and is not online (i.e. current connection state not SOAD\_SOCON\_ONLINE):

1. assign the TcpIp socket used for the established connection and provided as

24 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

parameter SocketIdConnected to the chosen socket connection,

parameter SocketIdConnected to the socket connection and

2. change the state of the socket connection to SOAD\_SOCON\_ONLINE and return

<span id="page-24-2"></span>**[SWS\_SoAd\_00595]** dFor socket connection with PDU Header mode disabled ([SoAd-](#page-127-1)[PduHeaderEnable](#page-127-1) = FALSE) and an upper layer with TP-API, SoAd shall call [<Up>](#page-95-1) [\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-95-1) with TpSduLength = 0 at the end of the con-

**[SWS\_SoAd\_00604]** dIn the [SoAd\\_MainFunction](#page-89-3)(), SoAd shall close each socket

3. No upper layer requested to keep the socket connection open at the time of the [SoAd\\_CloseSoCon](#page-63-1)() call (i.e. [SoAd\\_CloseSoCon](#page-63-1)() has been called as often as [SoAd\\_OpenSoCon](#page-62-1)()) or [SoAd\\_CloseSoCon](#page-63-1)() has been called with abort set

<span id="page-24-1"></span>**[SWS\_SoAd\_00637]** dSoAd shall perform the following actions within [SoAd\\_Main-](#page-89-3)

1. Terminate active TP sessions (if any) and notify the upper layer about the termi-

2. Disable further transmission or reception for this socket connection, i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall

4. Change the state of the socket connection to SOAD\_SOCON\_OFFLINE if closing of the socket connection results from a [SoAd\\_CloseSoCon](#page-63-1)() request or to

**[SWS\_SoAd\_00640]** dTo notify the upper layer about the termination of an active TP transmission on closing a socket connection within [SoAd\\_MainFunction](#page-89-3)(), SoAd

25 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

shall call [<Up>\\_\[SoAd\]\[Tp\]TxConfirmation\(\)](#page-98-0) with parameter result set to

2. Close is explicitly requested by a previous [SoAd\\_CloseSoCon](#page-63-1)() call

E\_OK.

nection setup.c

to TRUE.

nation

c

c

<span id="page-24-0"></span>**7.1.2 Socket Connection Close**

connection which fulfills all of the following criteria:

[Function](#page-89-3)() to close a socket connection:

simply be discarded.

3. Close related TcpIp sockets

SOAD\_SOCON\_RECONNECT otherwise.

1. Current connection state is not SOAD\_SOCON\_OFFLINE

c

1. E\_OK if disconnect is caused by [SoAd\\_CloseSoCon](#page-63-1)() and all data was correctly

<span id="page-25-0"></span>**[SWS\_SoAd\_00641]** dTo notify the upper layer about the termination of an active TP reception on closing a socket connection within [SoAd\\_MainFunction](#page-89-3)(), SoAd shall

1. E\_OK if disconnection is caused by [SoAd\\_CloseSoCon](#page-63-1)() and all received data

**[SWS\_SoAd\_00642]** dTo close related TcpIp sockets on closing a socket connection

(a) Close the related socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-63-1)() or set to FALSE in

(b) If all socket connections of a TCP socket connection group have been closed by [SoAd\\_CloseSoCon](#page-63-1)(): Close the related Listen-Socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-63-1)() or set to FALSE in case closing was not initiated by

(a) If the socket connection is NOT part of a socket connection group (i.e. there is only one socket connection in the socket connection group configuration container): Close the related socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-63-1)() or set

to FALSE in case closing was not initiated by [SoAd\\_CloseSoCon](#page-63-1)().

26 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

(b) If all socket connections of a UDP socket connection group have been closed by [SoAd\\_CloseSoCon](#page-63-1)(): Close the related UDP socket by calling TcpIp\_Close() with parameter abort set to the same value as provided by [SoAd\\_CloseSoCon](#page-63-1)()or set to FALSE in case closing was not initiated by

call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-96-0) with parameter result set to

within [SoAd\\_MainFunction](#page-89-3)(), SoAd shall perform the following actions:

case closing was not initiated by [SoAd\\_CloseSoCon](#page-63-1)().

was correctly delivered to the upper layer, and

transmitted, and

c

c

c

2. E\_NOT\_OK for any other cause.

2. E\_NOT\_OK for any other cause.

1. In case of a TCP socket connection:

[SoAd\\_CloseSoCon](#page-63-1)().

2. In case of a UDP socket connection:

[SoAd\\_CloseSoCon](#page-63-1)().

**[SWS\_SoAd\_00643]** dWithin [SoAd\\_TcpIpEvent](#page-87-0)() with Event set to

1. remove the assignment of the TcpIp socket identified by SocketId from the

2. close all socket connections of the related socket connection group that are in SOAD\_SOCON\_ONLINE (i.e. perform the specified closing actions with the excep-

**[SWS\_SoAd\_00645]** dWithin [SoAd\\_TcpIpEvent](#page-87-0)() with Event set to TCPIP\_TCP\_CLOSED for a Listen-Socket, SoAd shall remove the assignment of the TcpIp socket identified by SocketId from the related TCP socket connection

**[SWS\_SoAd\_00646]** dWithin [SoAd\\_TcpIpEvent](#page-87-0)() with Event set to

1. remove the assignment of the TcpIp socket identified by SocketId from the

2. close the socket connection if it is in SOAD\_SOCON\_ONLINE (i.e. perform the specified closing actions with the exception of closing related TcpIp socket).

<span id="page-26-0"></span>**[SWS\_SoAd\_00688]** dIf [SoAd\\_TcpIpEvent](#page-87-0)() is called with Event set to TCPIP\_TCP\_FIN\_RECEIVED, SoAd shall perform the closure according to [\[SWS\\_SoAd\\_00637\]](#page-24-1). SoAd shall close the related socket by calling TcpIp\_Close()

The Requirements describe in Chapters [7.1.1](#page-18-0) and [7.1.2](#page-24-0) shall lead to the following

27 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TCPIP\_UDP\_CLOSED, SoAd shall

c

c

group.c

related UDP socket connection group and

TCPIP\_TCP\_CLOSED or TCPIP\_TCP\_RESET, SoAd shall

<span id="page-26-1"></span>**7.1.3 Socket Connection Open/Close Sequence Remarks**

related socket connection and

with parameter abort set FALSE.c

intended behavior:

2: Main - ONLINE

Scenario 1:

1: Open

3: Close

4: Open

tion of closing related TcpIp sockets)

5: Main - OFFLINE

6: Main - ONLINE

executed.

Scenario 2:

2: Main - ONLINE

8: Main - OFFLINE

9: Main, no change

<span id="page-27-0"></span>**7.1.4 Notifications**

<span id="page-27-1"></span>**[SWS\_SoAd\_00741]**

revoked it before it was ever active

*Upstream requirements:* [SRS\\_Eth\\_00058](#page-16-3)

tional reference is set for the socket connection.c

1: Open

3: Close

4: Open

5: Close

6: Open

7: Close

Comment: Open request (4) will be executed after close request (3) has been

Rational: To clearly separate two communication sessions, close has to win

against open, i.e. open request (4) shall not revoke the close request (3)

Comment: Close request (5) revokes open request (4) and (7) revokes (6)

[ConModeChgNotification](#page-132-1) is set to TRUE for the socket connection.c

Rational: there is no need for the communication session as the upper layer

**[SWS\_SoAd\_00597]** dEach time a socket connection state changes, SoAd shall notify the upper layer of a socket connection state change with the configured upper layer notification function [<Up>\\_SoConModeChg\(\)](#page-99-2) and the new state if [SoAdSocketSo-](#page-132-1)

dEach time a socket connection state changes, SoAd shall notify the upper layer specified by [SoAdSocketSoConModeChgNotifUpperLayerRef](#page-135-0) with the configured upper layer notification function [<Up>\\_SoConModeChg\(\)](#page-99-2) and the new state if the op-

28 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**[SWS\_SoAd\_00598]** dEach time the IP address assignment related to a socket connection changes, SoAd shall notify the upper layer of the IP address assignment change with the configured upper layer notification function [<Up>\\_LocalIpAd](#page-99-3)[drAssignmentChg\(\)](#page-99-3) and the new address state if [SoAdSocketIpAddrAssign-](#page-130-2)

**[SWS\_SoAd\_00767]** dEach time a socket connection state changes, SoAd shall notify the BswM of the socket connection state change with the notification function BswM\_- SoAd\_SoConModeChg() and the new state if [SoAdSocketSoConModeChgBswMNo-](#page-131-0)

dEach time the IP address assignment related to socket connection changes, SoAd shall notify the upper layer specified by [SoAdSocketIpAddrAssignmentChgNo](#page-134-0)[tifUpperLayerRef](#page-134-0) with the configured upper layer notification function [<Up>\\_Lo](#page-99-3)[calIpAddrAssignmentChg\(\)](#page-99-3) and the new address state if the optional reference is

**[SWS\_SoAd\_00768]** dIf [SoAd\\_IsConnectionReady](#page-82-0)() is called and the referred socket connection has no socket assigned, SoAd shall return TCPIP\_E\_NOT\_OK.c

**[SWS\_SoAd\_00769]** dIf [SoAd\\_IsConnectionReady](#page-82-0)() is called and the referred socket connection has a socket assigned, SoAd shall call TcpIp\_IsConnection-Ready() to pass RemoteAddrPtr for the corresponding socket. The return value of

For the transmission of an upper layer module PDU via an UDP or TCP socket, the SoAd configuration specifies a PDU route which is linked to a socket connection. A PDU route ([SoAdPduRoute](#page-157-0), [SoAdPduRouteDest](#page-160-0)) describes the route from an upper layer module of the SoAd to the related socket of the TcpIp stack which is described by the socket connection ([SoAdSocketConnection](#page-137-1), [SoAdSocketConnec-](#page-127-0)

The upper layer module of the SoAd may use the Interface (IF) API or the Transport

29 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

Protocol (TP) API for the transmit request and data provision respectively.

TcpIp\_IsConnectionReady() shall be forwarded to the caller.c

[mentChgNotification](#page-130-2) is set to TRUE for the socket connection.c

[tification](#page-131-0) is set to TRUE for the socket connection.c

<span id="page-28-2"></span>**[SWS\_SoAd\_00776]**

set for the socket connection.c

<span id="page-28-0"></span>**7.1.5 Connection Status**

<span id="page-28-1"></span>**7.2 PDU Transmission**

[tionGroup](#page-127-0)).

*Status:* DRAFT

<span id="page-29-0"></span>**7.2.1 PDU Transmission via IF-API**

vided at [SoAd\\_IfTransmit](#page-56-2)().

*Upstream requirements:* [SRS\\_Eth\\_00124](#page-16-4)

*Upstream requirements:* [SRS\\_Eth\\_00124](#page-16-4)

[Transmit](#page-56-2)() call as TotalLength.c

ForceRetrieve set to TRUE.c

Type.MetaDataPtr instead of the whole group.c

further processing and return with E\_NOT\_OK.

using the IF-API, the SoAd shall

<span id="page-29-1"></span>**[SWS\_SoAd\_00738]**

[PduRouteDest](#page-160-0).c

<span id="page-29-2"></span>**[SWS\_SoAd\_00739]**

c

**[SWS\_SoAd\_00539]** dFor the transmission of a PDU requested by an upper layer

1. Identify the related socket connection and PDU route by using the TxPduId pro-

2. Call the related TcpIp transmit function depending on the connection type if the PDU length > 0 or [SoAdPduHeaderEnable](#page-127-1) is TRUE, otherwise SoAd shall Skip

dIf development error detection is enabled: In case of a transmit request for a [SoAdPduRoute](#page-157-0) that refers to a global PDU structure configured with a Meta-DataItem of the type SOCKET\_CONNECTION\_ID\_16 and the contained [SoAdP](#page-160-0)[duRouteDest](#page-160-0) refers to a socket connection group, SoAd shall raise the development error SOAD\_E\_INV\_METADATA, if the socket connection identified by PduInfo-Type.MetaDataPtr is not part of the socket connection group of the related [SoAd-](#page-160-0)

dIn case of a transmit request for a [SoAdPduRoute](#page-157-0) that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16 and the contained [SoAdPduRouteDest](#page-160-0) refers to a socket connection group, SoAd shall only perform the transmission on the socket connection identified by PduInfo-

**[SWS\_SoAd\_00540]** dIn case of a UDP socket connection the SoAd shall (if not specified otherwise) call TcpIp\_UdpTransmit() with SocketId and remote address specified in the SocketConnection and the PDU length specified in the [SoAd\\_If-](#page-56-2)

**[SWS\_SoAd\_00542]** dIn case of a TCP socket connection the SoAd shall call TcpIp\_TcpTransmit() with SocketId specified in the SocketConnection, the PDU length specified in the [SoAd\\_IfTransmit](#page-56-2)() call, as AvailableLength and

30 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

Note: TxPduId identifies a [SoAdPduRoute](#page-157-0) in the SoAd configuration which contains one or more [SoAdPduRouteDest](#page-160-0) container which references to a [SoAdSocketCon-](#page-137-1)

**[SWS\_SoAd\_00543]** dThe TcpIp module will retrieve the PDU data within the context of the TcpIp transmit call by using [SoAd\\_CopyTxData](#page-84-1)() where the SoAd shall copy (the requested part of) the PDU to the memory specified by parameter BufPtr.c

**[SWS\_SoAd\_00731]** dIf [SoAd\\_IfTransmit](#page-56-2)() was called with PduInfoPtr->Sdu-DataPtr set to NULL\_PTR, SoAd shall use [<Up>\\_\[SoAd\]\[If\]TriggerTransmit](#page-93-2)

**[SWS\_SoAd\_00544]** dIn case of a UDP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function ([<Up>\\_\[SoAd\]\[If\]Tx-](#page-94-1)[Confirmation\(\)](#page-94-1)) with result set to E\_OK within the next [SoAd\\_MainFunction](#page-89-3)()

**[SWS\_SoAd\_00545]** dIn case of a TCP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function ([<Up>\\_\[SoAd\]\[If\]](#page-94-1) [TxConfirmation\(\)](#page-94-1)) with result set to E\_OK within the [SoAd\\_TxConfirmation](#page-85-1)() callback function after all PDU data (from one or multiple transmit requests) have been

Note: there is only a single confirmation even in case of multiple transmit requests for the same PDU, i.e. in case a further transmit is requested for the same PDU on a TCP socket connection before the last request is completed, there is no separate

dIn case [SoAdTxUdpTriggerMode](#page-161-0) is set to TRIGGER\_NEVER for any PDU route [\(](#page-160-0) [SoAdPduRouteDest](#page-160-0)) related to a socket connection and all upper layers belonging to the related socket connection have SoAdTxUpperLayerType set to "IF", SoAd shall use

dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTrigger-](#page-161-0)[Mode](#page-161-0) is set to TRIGGER\_NEVER for the actual PDU ([SoAdPduRouteDest](#page-160-0)), SoAd shall

31 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

confirmation for the last request, but only a final confirmation for all PDU data.

<span id="page-30-0"></span>**7.2.2 PDU Transmission via IF-API and nPduUdpTxBuffer**

after the latest TcpIp\_UdpTransmit() call returning successfully.c

[\(\)](#page-93-2) to retrieve the PDU data from the upper layer.c

confirmed for transmission.c

<span id="page-30-1"></span>**[SWS\_SoAd\_00546]**

<span id="page-30-2"></span>**[SWS\_SoAd\_00547]**

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

the nPdu feature for this socket connection.c

[nection](#page-137-1)

store the PDU for the socket connection (instead of calling TcpIp\_UdpTransmit()

dIn case the nPdu feature is used for a socket connection and the related PDU parameter [SoAdTxPduCollectionSemantics](#page-157-1) is set to SOAD\_COLLECT\_LAST\_IS\_BEST, SoAd shall only store the transmission request (TxPduId and PduInfoPtr->Sdu-Length of [SoAd\\_IfTransmit](#page-56-2)()) instead of the PDU data. When SoAd needs to provide the PDU data, SoAd shall retrieve the data from the upper layer by calling

dIn case the nPdu feature is used for a socket connection, the related PDU parameter [SoAdTxPduCollectionSemantics](#page-157-1) is set to SOAD\_COLLECT\_LAST\_IS\_BEST and the upper layer doesn't provide all the data, previously requested for transmission according to [\[SWS\\_SoAd\\_00747\]](#page-31-1), via [<Up>\\_\[SoAd\]\[If\]TriggerTransmit\(\)](#page-93-2) in the context of [SoAd\\_CopyTxData](#page-84-1)(), SoAd shall abort the transmission and return

dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTrigger-](#page-161-0)[Mode](#page-161-0) is set to TRIGGER\_ALWAYS for the current PDU ([SoAdPduRouteDest](#page-160-0)) and the resulting PDU data and headers don't exceed [SoAdSocketnPduUdpTxBufferMin](#page-139-1), SoAd shall transmit all PDUs stored for the socket connection (if any) and the current

dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTrigger-](#page-161-0)[Mode](#page-161-0) is set to TRIGGER\_ALWAYS for the current PDU ([SoAdPduRouteDest](#page-160-0)) and the resulting PDU data and headers would exceed [SoAdSocketnPduUdpTxBufferMin](#page-139-1), SoAd shall first transmit all PDUs stored for the socket connection (if any) by calling TcpIp\_UdpTransmit() and then the current PDU by calling TcpIp\_UdpTransmit

dIn case the nPdu feature is used for a socket connection and [SoAdTxUdpTrigger-](#page-161-0)[Mode](#page-161-0) is set to TRIGGER\_NEVER for the current PDU ([SoAdPduRouteDest](#page-160-0)) and the

32 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

).c

<span id="page-31-1"></span>**[SWS\_SoAd\_00747]**

<span id="page-31-0"></span>**[SWS\_SoAd\_00734]**

BUFREQ\_E\_NOT\_OK.c

<span id="page-31-2"></span>**[SWS\_SoAd\_00548]**

<span id="page-31-4"></span>**[SWS\_SoAd\_00685]**

() once more.c

<span id="page-31-3"></span>**[SWS\_SoAd\_00549]**

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

[<Up>\\_\[SoAd\]\[If\]TriggerTransmit\(\)](#page-93-2).c

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

PDU by calling TcpIp\_UdpTransmit().c

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

resulting PDU data and headers would exceed [SoAdSocketnPduUdpTxBufferMin](#page-139-1), SoAd shall first transmit all PDUs stored for the socket connection by calling TcpIp\_-

dSoAd shall preserve the order of PDUs transmitted via a socket connection that uses the nPdu feature. Pdus collected on the sender side first shall be extracted and indi-

dIn case the nPdu feature is used for a socket connection and and all PDUs are configured with [SoAdTxPduCollectionSemantics](#page-157-1) set to SOAD\_COLLECT\_QUEUED,

dIn case the nPdu feature is used for a socket connection and all PDUs are configured with [SoAdTxPduCollectionSemantics](#page-157-1) set to SOAD\_COLLECT\_LAST\_IS\_BEST, SoAd shall only store the last instance of each PDU with the same PduId in the se-

dSoAd shall reject configurations in which the transmit properties (see [SoAdTxP](#page-157-1)[duCollectionSemantics](#page-157-1)) of the PDUs which are assigned to a socket connection are mixed. Furthermore all socket connnections of a socket connection group shall either be refered solely by PDUs with SOAD\_COLLECT\_LAST\_IS\_BEST or solely by

dSoAd shall maintain a nPdu specific timer for each socket connection using the nPdu

dWithin [SoAd\\_MainFunction](#page-89-3)() SoAd shall transmit all PDUs stored for a socket connection (if any) by calling TcpIp\_UdpTransmit() if the nPdu specific timer expired.c

33 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAd shall store all PDUs individually, also PDUs with the same PduId.c

quence their first instances were requested for transmission.c

UdpTransmit() and then store the PDU for the socket connection.c

cated to the receivers on the receiving side first as well.c

<span id="page-32-3"></span>**[SWS\_SoAd\_00690]**

<span id="page-32-0"></span>**[SWS\_SoAd\_00691]**

<span id="page-32-1"></span>**[SWS\_SoAd\_00735]**

<span id="page-32-5"></span>**[SWS\_SoAd\_00736]**

<span id="page-32-4"></span>**[SWS\_SoAd\_00696]**

<span id="page-32-2"></span>**[SWS\_SoAd\_00550]**

feature.c

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

PDUs with SOAD\_COLLECT\_QUEUED semantic.c

<span id="page-33-3"></span>**[SWS\_SoAd\_00697]**

<span id="page-33-0"></span>**[SWS\_SoAd\_00683]**

<span id="page-33-2"></span>**[SWS\_SoAd\_00684]**

tion have been sentc

son.

[Function](#page-89-3)().c

c

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

than the current nPdu specific timer value.c

lower than the current nPdu specific timer value.c

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

*Upstream requirements:* [SRS\\_Eth\\_00116](#page-16-5)

[SoAd\\_MainFunction](#page-89-3)() and with result set to

dIf a PDU with [SoAdTxUdpTriggerMode](#page-161-0) set to TRIGGER\_NEVER with a specific [SoAdTxUdpTriggerTimeout](#page-161-1) get buffered SoAd shall set the nPdu specific timer to the value of [SoAdTxUdpTriggerTimeout](#page-161-1) if the timer is not running or if it is lower

dIf a PDU with [SoAdTxUdpTriggerMode](#page-161-0) set to TRIGGER\_NEVER without a specific [SoAdTxUdpTriggerTimeout](#page-161-1) get buffered SoAd shall set the the nPdu specific timer to the value of [SoAdSocketUdpTriggerTimeout](#page-142-0) if the timer is not running or if it is

dSoAd shall stop the nPdu specific timer when the PDUs stored for the socket connec-

**[SWS\_SoAd\_00737]** dFor all PDUs that have been stored for a socket connection using the nPdu feature, SoAd shall call the upper layer with the related transmit confirmation function ([<Up>\\_\[SoAd\]\[If\]TxConfirmation\(\)](#page-94-1)) within the context of the

2. E\_NOT\_OK if the transmission was not successful or cancelled for any other rea-

**[SWS\_SoAd\_00662]** dAt [SoAd\\_IfRoutingGroupTransmit](#page-57-2)() SoAd shall store a trigger transmit request for each [SoAdPduRouteDest](#page-160-0) that contains a reference to the routing group identified by the parameter id for transmission in the [SoAd\\_Main-](#page-89-3)

**[SWS\_SoAd\_00720]** dAt [SoAd\\_IfSpecificRoutingGroupTransmit](#page-58-1)() SoAd shall store a trigger transmit request for each [SoAdPduRouteDest](#page-160-0) that contains a reference to the routing group identified by the parameter id for transmission on the socket connection identified by the parameter SoConId in the [SoAd\\_MainFunction](#page-89-3)().c

34 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

1. E\_OK if the related TcpIp\_UdpTransmit() call was successful,

<span id="page-33-1"></span>**7.2.3 PDU Transmission via IfRoutingGroupTransmit API**

**[SWS\_SoAd\_00665]** dIn the [SoAd\\_MainFunction](#page-89-3)() the SoAd shall check for pending triggered transmit request for [SoAdPduRouteDest](#page-160-0) and identify all related IF-

1. retrieve the data from the related upper layer by calling [<Up>\\_\[SoAd\]\[If\]](#page-93-2)

**[SWS\_SoAd\_00728]** dTo trigger PDU data from an upper layer SoAd shall set PduInfoType.SduDataPtr to the location of the buffer where the data shall be copied, set PduInfoType.SduDataLength to the length of this buffer and then call [<Up>](#page-93-2)

**[SWS\_SoAd\_00551]** dFor the transmission of a PDU requested by an upper layer

2. Identify the related socket connection and PDU route by using the TxPduId pro-

3. Store the TP transmission request for further processing in the [SoAd\\_Main-](#page-89-3)

Note: TxPduId identifies a [SoAdPduRoute](#page-157-0) in the SoAd configuration which contains one or more [SoAdPduRouteDest](#page-160-0) container which references to a [SoAdSocketCon-](#page-137-1)

**[SWS\_SoAd\_00552]** dIn the [SoAd\\_MainFunction](#page-89-3)() the SoAd shall check for pend-

1. Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-97-1) with PduInfo-

2. Depending on the connection type: retrieve data and call the related TcpIp trans-

35 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

ing TP transmission requests and process a pending request as specified below:

1. Skip further processing and return with E\_NOT\_OK if the PDU length is 0.

PDUs. For each identified IF-PDU SoAd shall process as specified below:

2. transmit the data via the related socket connection.

[TriggerTransmit\(\)](#page-93-2) and

[\\_\[SoAd\]\[If\]TriggerTransmit\(\)](#page-93-2).c

<span id="page-34-0"></span>**7.2.4 PDU Transmission via TP-API**

vided at [SoAd\\_TpTransmit](#page-59-1)().

using the TP-API, the SoAd shall

Type.SduLength = 0.

mit function.

[Function](#page-89-3)().

c

c

c

[nection](#page-137-1)

<span id="page-35-0"></span>**[SWS\_SoAd\_00553]** dIn case of a UDP socket connection the SoAd shall

or multiple SoAd main function execution cycles.

ous call and

length of the related TP PDU(s).

transmit call by using [SoAd\\_CopyTxData](#page-84-1)().

within [SoAd\\_CopyTxData](#page-84-1)().c

by parameter BufPtr within [SoAd\\_CopyTxData](#page-84-1)().c

c

1. retrieve all available data from the upper layer to a SoAd TP transmit buffer via the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-97-1) with PduInfoType.SduLength set to the value returned by availableDataPtr of the previ-

2. call TcpIp\_UdpTransmit() with SocketId and remote address specified in the SocketConnection and the PDU length specified in the [SoAd\\_TpTransmit](#page-59-1)() call as TotalLength after all data have been successfully retrieved within one

Note: The required TP buffer size for a socket connection can be derived from the

**[SWS\_SoAd\_00652]** dIf [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-97-1) return with BUFREQ\_E\_NOT\_OK for a UDP socket connection, SoAd shall immediately terminate the TP transmit session and notify the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]TxConfirmation\(\)](#page-98-0) with E\_NOT\_OK as

**[SWS\_SoAd\_00554]** dIn case of a TCP socket connection the SoAd shall call TcpIp\_TcpTransmit() with SocketId specified in the SocketConnection, the PDU length set to the value returned by availableDataPtr of the previous call to [<Up>\\_-](#page-97-1) [\[SoAd\]\[Tp\]CopyTxData\(\)](#page-97-1) as AvailableLength and ForceRetrieve set to FALSE.c

The TcpIp module will retrieve PDU data from SoAd within the context of the TcpIp

**[SWS\_SoAd\_00555]** dIn case of a UDP socket connection the SoAd shall copy (the requested part of) the PDU from the SoAd TP transmit buffer to the memory specified

**[SWS\_SoAd\_00556]** dIn case of a TCP socket connection the SoAd shall forward the request to the related upper layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-97-1) to copy (the requested part of) the PDU to the memory specified by parameter BufPtr

**[SWS\_SoAd\_00651]** dIf [<Up>\\_\[SoAd\]\[Tp\]CopyTxData\(\)](#page-97-1) return with BUFREQ\_E\_NOT\_OK for a TCP socket connection, SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) and (b)

36 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

close the socket connection in the next [SoAd\\_MainFunction](#page-89-3)().c

result. (Note: the related socket connection is not closed in this case.)c

**[SWS\_SoAd\_00557]** dIn case of a UDP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]](#page-98-0) [TxConfirmation\(\)](#page-98-0) and E\_OK as result within the [SoAd\\_MainFunction](#page-89-3)() after

**[SWS\_SoAd\_00667]** dIn case of a TCP socket connection configured with [SoAd-](#page-144-1)[SocketTcpImmediateTpTxConfirmation](#page-144-1) set to TRUE the SoAd shall call the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]](#page-98-0) [TxConfirmation\(\)](#page-98-0) and E\_OK as result within the [SoAd\\_MainFunction](#page-89-3)() after

**[SWS\_SoAd\_00670]** dIn case of a TCP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]Tx-](#page-98-0)[Confirmation\(\)](#page-98-0) and E\_NOT\_OK as result within the [SoAd\\_MainFunction](#page-89-3)() after

**[SWS\_SoAd\_00558]** dIn case of a TCP socket connection configured with [SoAd-](#page-144-1)[SocketTcpImmediateTpTxConfirmation](#page-144-1) set to FALSE the SoAd shall call the upper layer with the configured transmit confirmation function [<Up>\\_\[SoAd\]\[Tp\]Tx-](#page-98-0)[Confirmation\(\)](#page-98-0) and E\_OK as result within the [SoAd\\_TxConfirmation](#page-85-1)() callback

Note: [SoAd\\_TpTransmit](#page-59-1)() for a new TP session with the same PDU can be called

<span id="page-36-1"></span>**[SWS\_SoAd\_00197]** dIn case PDU header option is enabled ([SoAdPduHeaderEn](#page-127-1)[able](#page-127-1) is TRUE) for a socket connection and PDU transmission, SoAd shall insert the PDU Header with the configured HeaderId and the actual PDU length directly before the PDU data, i.e. TcpIp\_UdpTransmit() or TcpIp\_TcpTransmit() shall be called with a TotalLength or AvailableLength increased by the PDU Header length, the PDU Header shall be copied before the PDU data to a SoAd UDP transmit buffer (if any) and a memory specified by TcpIp within [SoAd\\_CopyTxData](#page-84-1)() requesting the

**[SWS\_SoAd\_00198]** dThe SoAd PDU header shall consist of a 4 byte ID field for unique identification of the PDU at the receiver and a 4 byte length field specifying the

37 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

function after all TP PDU data have been confirmed for transmission.c

TcpIp\_UdpTransmit() returns with TCPIP\_OK.c

TcpIp\_TcpTransmit() returns with E\_NOT\_OK.c

within [<Up>\\_\[SoAd\]\[Tp\]TxConfirmation\(\)](#page-98-0).

data length of the PDU. Both in BigEndian byte order.c

<span id="page-36-0"></span>**7.3 PDU Header option**

begin of the PDU data.c

TcpIp\_TcpTransmit() returns E\_OK.c

For the reception of a PDU via an UDP or TCP socket, the SoAd configuration specifies a socket route which refers to a socket connection. A socket route ([SoAdSock](#page-152-1)[etRoute](#page-152-1), [SoAdSocketRouteDest](#page-154-1)) describes the route from an UDP or TCP socket of the TcpIp stack (which is described by the socket connection ([SoAdSocketCon](#page-137-1)[nection](#page-137-1), [SoAdSocketConnectionGroup](#page-127-0))) to the related upper layer module of the

The upper layer module of the SoAd may use the Interface (IF) API or the Transport

**[SWS\_SoAd\_00562]** dFor the reception of a message from an UDP or TCP socket and forwarding of the received data as PDU to the related upper layer the SoAd shall

1. Identify the related socket connection and socket routes by using the SocketId

4. Skip further processing if PDU length is 0 and ([SoAdPduHeaderEnable](#page-127-1) is

5. Call the upper layer type related reception functions of the configured upper layer module depending on the [SoAdRxUpperLayerType](#page-155-0) specified in [SoAdSock-](#page-154-1)

**[SWS\_SoAd\_00657]** dIn case more than one socket connection belongs to a UDP socket connection group, a UDP socket is shared between all socket connections of the group and the related socket connection shall be selected according to the best

<span id="page-37-1"></span>**[SWS\_SoAd\_00563]** dIn case PDU header option is disabled ([SoAdPduHeaderEn](#page-127-1)[able](#page-127-1) is FALSE) for a socket connection, SoAd shall convert the received message as

1. In case the corresponding SoAdSocketRoute has [SoAdRxUpperLayerType](#page-155-0) = IF, SoAd shall map the UDP message or TCP segment 1:1 to the PDU and

2. In case the corresponding SoAdSocketRoute has [SoAdRxUpperLayerType](#page-155-0) = TP, SoAd shall map the UDP message or TCP segment to a PDU with unknown length and process according to [\[SWS\\_SoAd\\_00595\]](#page-24-2), [\[SWS\\_SoAd\\_00568\]](#page-41-2) and

38 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

2. Filter messages according to the message acceptance policy

<span id="page-37-0"></span>**7.4 PDU Reception**

Protocol (TP) API for PDU reception.

provided at [SoAd\\_RxIndication](#page-83-1)()

FALSE or [SoAdRxUpperLayerType](#page-155-0) is TP)

3. Convert the message into a PDU

[etRouteDest](#page-154-1) configuration

match algorithm (see [\[SWS\\_SoAd\\_00680\]](#page-44-2)).c

[\[SWS\\_SoAd\\_00641\]](#page-25-0).

process according to [\[SWS\\_SoAd\\_00567\]](#page-40-4).

SoAd.

c

followed:

c

Note: Since the TCP segmentation of transmitted PDUs is independent of PDU board-

**[SWS\_SoAd\_00709]** dIf [SoAdSocketUdpStrictHeaderLenCheckEnabled](#page-141-1) is enabled SoAd shall check if the length of the received UDP message does match the accumulated length of all PDUs including their PDU headers prior to forwarding any data to an upper layer. If the their lengths are different SoAd shall silently drop the

<span id="page-38-0"></span>**[SWS\_SoAd\_00559]** dIn case PDU header option is enabled ([SoAdPduHeaderEn](#page-127-1)[able](#page-127-1) is TRUE) for a UDP socket connection, SoAd shall convert the message into a

2. select the related socket route according to the received PDU Header ID ([SoAd-](#page-152-2)[RxPduHeaderId](#page-152-2)); if no socket route can be found, simply discard the PDU and

3. use the length field of the PDU Header to identify the length of the actual PDU and the start of the next PDU to proceed with (1) until the end of the message is reached. If the remainder is smaller than a PDU Header or the indicated length within the header SoAd shall stop processing and ignore the rest of the message.

<span id="page-38-1"></span>**[SWS\_SoAd\_00771]** dIn case PDU header option is enabled ([SoAdPduHeaderEn](#page-127-1)[able](#page-127-1) is TRUE) for a TCP socket connection, SoAd shall convert the message into a

1. extract remaining PDU payload from the received TCP segment if the previous TCP segment contained fragmented PDU payload. If the end of the TCP segment

2. extract remaining PDU header from the received TCP segment if the previous

3. extract the PDU header from the received TCP segment. If the PDU header is fragmented over this and the next TCP segment, then store the received part of

4. select the related socket route according to the received PDU Header ID (SoAd-RxPduHeaderId). If no socket route can be found, simply discard the PDU and

5. use the length field of the PDU header to identify the length of the actual PDU and the start of the next PDU to proceed with (3) until the end of the TCP fragment is reached. If at the end of the TCP segment the PDU header or payload is not

39 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TCP segment contained fragmented PDU header and continue with (4).

the PDU header and continue with (2) for the next TCP segment.

raise the runtime error SOAD\_E\_INV\_PDUHEADER\_ID.

completed, it shall be remembered for the next TCP segment.

ers, the received IF PDU can defer from the transmitted PDU.

PDU within [SoAd\\_RxIndication](#page-83-1)() according to the following:

raise the runtime error SOAD\_E\_INV\_PDUHEADER\_ID.

PDU within [SoAd\\_RxIndication](#page-83-1)() according to the following:

is not reached continue with (3)

1. extract the PDU Header from the received message

whole message without forwarding any data.c

c

**[SWS\_SoAd\_00710]** dIn case no valid PDU data was forwarded to an upper layer and the remote address of the socket connection was overwritten according to [\[SWS\\_SoAd\\_00592\]](#page-22-0) in context of the same [SoAd\\_RxIndication](#page-83-1)(), SoAd shall revert the remote address change and set the state of the socket connection back to

**[SWS\_SoAd\_00564]** dIn case of a TCP socket connection the SoAd shall confirm the reception of all data either forwarded to the upper layer or finally handled by SoAd (e.g. discarded data or processed PDU Header) by calling TcpIp\_TcpReceived() within

**[SWS\_SoAd\_00565]** dSoAd shall process TP- and IF-PDUs independently and within

Note: an ongoing TP reception on a socket connection blocks further TP receptions on

**[SWS\_SoAd\_00566]** dSoAd shall preserve the order of received data when using a

**[SWS\_SoAd\_00693]** dWhenever a PDU or a part of a PDU is received, that has to be stored in a SoAd receive buffer, is larger than the remaining available buffer size SoAd

dIf the measurement data is enabled (see [SoAdGetAndResetMeasurement-](#page-118-0)[DataApi](#page-118-0)), SoAd shall increment the corresponding measurement data whenever a

dIf [SoAdBswModuleRef](#page-115-0) is referencing Sd, then SoAd shall process incoming PDUs

40 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[SoAd\\_RxIndication](#page-83-1)() or [SoAd\\_MainFunction](#page-89-3)() respectively.c

each type according to the received order per socket connection.c

shall shall raise the runtime error SOAD\_E\_NOBUFS.c

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-16-7)

according to [\[SWS\\_SoAd\\_00773\]](#page-40-1).c

the same socket connection, but does not block any reception of IF-PDUs.

c

SOAD\_SOCON\_RECONNECT.c

SoAd receive buffer.c

<span id="page-39-0"></span>**[SWS\_SoAd\_00758]**

<span id="page-39-1"></span>**[SWS\_SoAd\_00772]**

received PDU is discarded.c

*Status:* DRAFT

<span id="page-40-1"></span>**[SWS\_SoAd\_00773]**

<span id="page-40-2"></span>**[SWS\_SoAd\_00774]**

<span id="page-40-3"></span>**[SWS\_SoAd\_00775]**

received PDU.c

E\_NOT\_OK.

IF-API:

*Status:* DRAFT

data to the related upper layer.c

*Status:* DRAFT

<span id="page-40-0"></span>**7.4.1 PDU Reception via IF-API**

Header is used

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-16-7)

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-16-7)

the server.c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-16-7)

dIn case a received PDU is extracted according to [\[SWS\\_SoAd\\_00559\]](#page-38-0), the matching [SoAdSocketRoute](#page-152-1) references a [SoAdRoutingGroup](#page-163-1) which is also referenced by SdServerServiceActivationRef of SdProvidedMethods and is disabled, then SoAd shall call Sd\_RequestRoutingGroupEnable(). Sd\_RequestRoutingGroupEnable() provides feedback to Sd that a Sd client tries to use a method of

dIf Sd\_RequestRoutingGroupEnable() returns E\_OK, SoAd shall forward the Pdu

Note: Within Sd\_RequestRoutingGroupEnable() Sd performs the ACL check. In case of success, it enables the corresponding routing group for faster processing of

dIf Sd\_RequestRoutingGroupEnable() returns E\_NOT\_OK, SoAd shall drop the

Note: Within Sd\_RequestRoutingGroupEnable() Sd performs the ACL check. In case of failure, the corresponding routing group stays disabled and it returns

<span id="page-40-4"></span>**[SWS\_SoAd\_00567]** dSoAd shall perform the following further actions within the [SoAd\\_RxIndication](#page-83-1)() function for reception of a PDU to an upper layer using the

1. assemble all data of a fragmented IF-PDU into a SoAd receive buffer if PDU

2. call [<Up>\\_\[SoAd\]\[If\]RxIndication\(\)](#page-93-3) of the related upper layer module (with RxPduId set to the ID specified by the upper layer module for the PDU

41 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

referenced by SoAdRxPduRef) for each completely received PDU

consecutive PDUs coming from the same remote node and it returns E\_OK.

3. dispatch the next IF-PDU (if any) if PDU Header mode is used

ments are considered as separate PDUs if PDU Header mode is disabled.

Note: IF-PDU fragmentation is only supported for TCP socket connections with PDU Header mode enabled as UDP does not guarantee the message order and TCP seg-

dIn case of a reception related to a SoAdSocketRouteDest, that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16, which is contained in a [SoAdSocketRoute](#page-152-1) that refers to a socket connection group, SoAd shall use PduInfoType.MetaDataPtr to provide the socket connection identifier (SoConId) where the PDU was received

<span id="page-41-2"></span>**[SWS\_SoAd\_00568]** dSoAd shall perform the following further actions within the [SoAd\\_RxIndication](#page-83-1)() function for reception of a PDU from a socket connection with

1. if the SoAd receive buffer does not contain any TP data for this socket connection

(a) Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3) with PduIn-

(b) If not all data can be processed (i.e. forwarded to an upper layer or stored in a SoAd receive buffer), discard all received data and skip further processing.

(c) Copy all received data which can be accepted by the upper layer module determined at (a) to the upper layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyRx-](#page-96-3)

(d) Copy all remaining data (i.e. data which are received but not delivered to the upper layer) to a SoAd receive buffer for later processing by [SoAd\\_-](#page-89-3)

2. if the SoAd receive buffer already contains TP data for this socket connection and is able to store all (newley) received data: copy all received data to the SoAd

42 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

receive buffer for later processing by [SoAd\\_MainFunction](#page-89-3)()

c

<span id="page-41-1"></span>**[SWS\_SoAd\_00740]**

*Upstream requirements:* [SRS\\_Eth\\_00124](#page-16-4)

with [<Up>\\_\[SoAd\]\[If\]RxIndication\(\)](#page-93-3).c

foType.SduLength = 0.

[Data\(\)](#page-96-3).

c

[MainFunction](#page-89-3)().

<span id="page-41-0"></span>**7.4.2 PDU Reception via TP-API (PDU Header disabled)**

PDU Header mode disabled to an upper layer using the TP-API:

**[SWS\_SoAd\_00569]** dIn the [SoAd\\_MainFunction](#page-89-3)() the SoAd shall process as specified below if the SoAd receive buffer contains TP data for a socket connection with

1. Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3) with PduInfo-

2. Copy all data belonging to this socket connection from the SoAd receive buffer which can be accepted by the upper layer module determined at (1) to the upper

**[SWS\_SoAd\_00570]** dIf [<Up>\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-95-1) or [<Up>\\_-](#page-96-3) [\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3) return with BUFREQ\_E\_NOT\_OK for a socket connection with PDU Header mode disabled, SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) and (b) close the socket

Note: SoAd will call call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-96-0) if the complete PDU has been forwarded to the upper layer, otherwise copy all received data which could not be forwarded to the upper layer to a SoAd receive buffer for later processing by [SoAd\\_-](#page-89-3) [MainFunction](#page-89-3)() with E\_NOT\_OK in case the socket connection is disconnected while

**[SWS\_SoAd\_00571]** dSoAd shall perform the following further actions within the [SoAd\\_RxIndication](#page-83-1)() function for reception of a PDU from a socket connection with

(a) After reception of a complete PDU Header, call [<Up>\\_\[SoAd\]\[Tp\]](#page-95-1) [StartOfReception\(\)](#page-95-1) of the related upper layer module with RxPduId set to the ID specified by the upper layer module for the PDU referenced by [SoAdRxPduRef](#page-156-1), set TpSduLength to the length specified in the PDU Header, and set PduInfoType.SduDataPtr and PduInfo-Type.SduLength to provide already received PDU data to the upper layer.

(b) if not all data can be processed (i.e. forwarded to an upper layer or stored in a SoAd receive buffer), discard all received data, call [<Up>\\_\[SoAd\]\[Tp\]](#page-96-0) [RxIndication\(\)](#page-96-0) with the same RxPduId as used at [<Up>\\_\[SoAd\]\[Tp\]](#page-95-1)

43 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3).

connection in the next [SoAd\\_MainFunction](#page-89-3)().c

<span id="page-42-0"></span>**7.4.3 PDU Reception via TP-API (PDU Header enabled)**

PDU Header mode enabled to an upper layer using the TP-API:

1. if no TP reception is in progress for the related socket connection

PDU Header mode disabled:

an active TP reception.

c

Type.SduLength = 0.

[StartOfReception\(\)](#page-95-1) and result set to E\_NOT\_OK and skip further pro-

(c) call [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3) of the related upper layer module with the same RxPduId as used at [<Up>\\_\[SoAd\]\[Tp\]StartOfRecep](#page-95-1)[tion\(\)](#page-95-1) and PduInfoType.SduDataPtr pointing to the PDU data provided by [SoAd\\_RxIndication](#page-83-1)() and PduInfoType.SduLength set to minimum of the received PDU data and the available receive buffer in the upper layer module specified by bufferSizePtr at [<Up>\\_\[SoAd\]\[Tp\]](#page-95-1)

(d) call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-96-0) if the complete PDU has been forwarded to the upper layer, otherwise copy all received data which could not be forwarded to the upper layer to a SoAd receive buffer for later pro-

2. if a TP reception is in progress for the related socket connection and the related SoAd receive buffer is able to store all received data: copy all received data to the related SoAd receive buffer for later processing by [SoAd\\_MainFunction](#page-89-3)()

**[SWS\_SoAd\_00572]** dIf [<Up>\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-95-1) does not return BUFREQ\_OK for a socket connection with PDU Header mode enabled, SoAd shall sim-

Note: [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-96-0) will not be called for a PDU when [<Up>](#page-95-1)

**[SWS\_SoAd\_00573]** dIf [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3) does not return BUFREQ\_OK for a socket connection with PDU Header mode enabled, SoAd shall terminate the TP receive session, simply discard all data of the PDU and call [<Up>](#page-96-0)

**[SWS\_SoAd\_00574]** dIn the [SoAd\\_MainFunction](#page-89-3)() the SoAd shall process as specified below if a TP reception is in progress for a socket connection with PDU Header

1. Query the available amount of data at the upper layer by calling the configurable callback function [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3) with PduInfo-

2. Copy all data belonging to this socket connection from the SoAd receive buffer which can be accepted by the upper layer module determined at (1) to the upper

44 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[\\_\[SoAd\]\[Tp\]StartOfReception\(\)](#page-95-1) does not return BUFREQ\_OK.

[\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-96-0) with E\_NOT\_OK.c

layer by calling [<Up>\\_\[SoAd\]\[Tp\]CopyRxData\(\)](#page-96-3)

cessing

ply discard all data of the PDU.c

Type.SduLength = 0.

mode enabled:

c

[StartOfReception\(\)](#page-95-1))

cessing by [SoAd\\_MainFunction](#page-89-3)()

3. call [<Up>\\_\[SoAd\]\[Tp\]RxIndication\(\)](#page-96-0) if the complete PDU has been for-

<span id="page-44-2"></span>**[SWS\_SoAd\_00680]** dSoAd shall use the following best match algorithm to select a socket connection of a socket connection group based on a provided (specific) remote

1. socket connections that have no (specific or wildcard) remote address set shall

2. the remote address of the remaining socket connections shall be compared with the provided remote address and the socket connection with the best match according to the following ordered list (item listed earlier has higher priority towards

**[SWS\_SoAd\_00524]** dIf [SoAdSocketMsgAcceptanceFilterEnabled](#page-130-1) is TRUE, SoAd shall only accept TCP connections or UDP datagrams from remote nodes with a source address that matches the remote address specified in the socket connection (either via configuration parameters [SoAdSocketRemoteIpAddress](#page-151-0) and [SoAd-](#page-151-1)

Note: If [SoAdSocketMsgAcceptanceFilterEnabled](#page-130-1) is TRUE and the remote address is not specified by the configuration or not yet set via [SoAd\\_SetRemoteAddr](#page-73-2)()

45 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

warded to the upper layer and dispatch the next TP-PDU (if any)

c

address:

c

be ignored

<span id="page-44-0"></span>**7.5 Best Match Algorithm**

items listed later) shall be selected:

(b) IP address match (and wildcard set for port)

(c) Port match (and wildcard set for IP address)

(d) Wildcards are used for both IP address and port

(e) No match (i.e. no socket connections can be selected)

[SocketRemotePort](#page-151-1) or set online with [SoAd\\_SetRemoteAddr](#page-73-2)() API).c

(a) IP address and port match

<span id="page-44-1"></span>**7.6 Message Acceptance Policy**

no message is accepted via the socket connection.

**[SWS\_SoAd\_00525]** dA remote address matches if both IP address and port match. The IP addresses match if they are identical or if the specified IP address is set to TCPIP\_IPADDR\_ANY (TCPIP\_IP6ADDR\_ANY). The port matches if they are identical

**[SWS\_SoAd\_00582]** dFor a UDP socket connection of type automatic (i.e. configuration parameter [SoAdSocketAutomaticSoConSetup](#page-128-0) set to TRUE) which uses a wildcard in the configured remote address (i.e. an ANY-String for IP address or port), SoAd shall (a) change the state of the socket connection to SOAD\_SOCON\_RECONNECT and (b) reset the remote address to the configured remote address after a PDU transmission, directly before the related transmit confirmation function is called (or would be

**[SWS\_SoAd\_00644]** dFor a TCP socket connection of type automatic (i.e. configuration parameter [SoAdSocketAutomaticSoConSetup](#page-128-0) set to TRUE) which uses a wildcard in the configured remote address (i.e. an ANY-String for IP address or port), SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) after a PDU transmission, directly before the related transmit confirmation function is called (or would be called if such a function is not configured) and

**[SWS\_SoAd\_00527]** dSoAd shall reset the remote address to the configured remote address (or unset the remote address in case no remote address has been configured)

**[SWS\_SoAd\_00635]** dIf [SoAdSocketMsgAcceptanceFilterEnabled](#page-130-1) is FALSE,

**[SWS\_SoAd\_00575]** dSoAd shall store a cancellation request when called with [SoAd\\_TpCancelReceive](#page-61-3)() and [SoAd\\_TpCancelTransmit](#page-60-2)(), but handle the request only in the [SoAd\\_MainFunction](#page-89-3)() respecting the connection loss and recovery

**[SWS\_SoAd\_00576]** dIf [SoAd\\_TpCancelReceive](#page-61-3)() or [SoAd\\_TpCancelTrans](#page-60-2)[mit](#page-60-2)() is called for a PDU where TP reception or TP transmission is not in progress,

46 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAd shall accept all TCP connection or UDP datagrams from remote nodes.c

(b) close the socket connection in the next [SoAd\\_MainFunction](#page-89-3)().c

within [SoAd\\_MainFunction](#page-89-3)() when a socket connection is closed.c

or if the specified port is set to TCPIP\_PORT\_ANY.c

called if such a function is not configured).c

<span id="page-45-0"></span>**7.7 TP PDU Cancelation**

SoAd shall ignore the request and return E\_NOT\_OK.c

policy.c

<span id="page-46-0"></span>**7.8 Disconnection and recovery**

mission.c

tion.c

[tiate](#page-144-0).c

<span id="page-46-1"></span>**[SWS\_SoAd\_00694]**

<span id="page-46-3"></span>**[SWS\_SoAd\_00742]**

<span id="page-46-2"></span>**[SWS\_SoAd\_00695]**

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

[tUdpAliveSupervisionTimeout](#page-140-1).c

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

set by the upper layer, SoAd shall

[SoAdSocketUdpAliveSupervisionTimeout](#page-140-1).c

**[SWS\_SoAd\_00577]** dWithin [SoAd\\_MainFunction](#page-89-3)(), SoAd shall close the socket connection for any communication cancelation request related to an active TP trans-

**[SWS\_SoAd\_00581]** dWithin [SoAd\\_MainFunction](#page-89-3)(), SoAd shall close the socket connection for any communication cancelation request related to an active TP recep-

**[SWS\_SoAd\_00586]** dSoAd shall automatically reestablish a socket connection which is in the connection state SOAD\_SOCON\_RECONNECT within [SoAd\\_MainFunction](#page-89-3)() - independent of the configuration parameter [SoAdSocketAutomaticSoConSetup](#page-128-0), i.e. connection shall be reestablished even if the parameter is set to FALSE. Reconnection shall be done by considering configuration parameter [SoAdSocketTcpIni-](#page-144-0)

**[SWS\_SoAd\_00587]** dSoAd shall return E\_NOT\_OK for TP-PDU Tx requests received

dIf a UDP socket connection is configured with a [SoAdSocketUdpAliveSu](#page-140-1)[pervisionTimeout](#page-140-1) and the remote address was overwritten, as described in [\[SWS\\_SoAd\\_00592\]](#page-22-0), the alive supervision timer for this socket connection shall be started with the value specified by the configuration parameter [SoAdSocke-](#page-140-1)

dIf a UDP socket connection is configured with a [SoAdSocketUdpAliveSupervi](#page-140-1)[sionTimeout](#page-140-1) and a datagram is received that passes the message acceptance filter, the timer shall be restarted with the value specified by the configuration parameter

dIf a UDP socket connection is configured with a [SoAdSocketUdpAliveSupervi](#page-140-1)[sionTimeout](#page-140-1), the alive supervision timer runs out and the remote address was not

47 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

1. change the state of the socket connection to SOAD\_SOCON\_RECONNECT,

at [SoAd\\_TpTransmit](#page-59-1)() within connection reestablishment.c

2. deactivate the alive supervision timer and

[tion](#page-89-3)().

<span id="page-47-1"></span>**[SWS\_SoAd\_00762]**

<span id="page-47-0"></span>**7.9 Routing Groups**

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

connection to SOAD\_SOCON\_RECONNECT.c

rameter [SoAdRoutingGroupIsEnabledAtInit](#page-164-0).c

c

3. reset the remote address to the configured remote address at [SoAd\\_MainFunc-](#page-89-3)

dIf the function [SoAd\\_ReleaseRemoteAddr](#page-76-0)() resets the remote address of a socket connection to a configured remote address containing wildcards and socket connection is in mode SOAD\_SOCON\_ONLINE, SoAd shall change the mode of the socket

To selectively enable/disable the routing of PDUs from or to socket connections routing

**[SWS\_SoAd\_00601]** dSoAd shall maintain the state of each configured routing group and activate or deactivate the state at initialization depending on the configuration pa-

**[SWS\_SoAd\_00721]** dFor RoutingGroups that are referenced by a [SoAdPduRout](#page-160-0)[eDest](#page-160-0) that refers to a [SoAdSocketConnectionGroup](#page-127-0) SoAd shall maintain independent states for each SocketConnection that is part of the referenced [SoAdSock](#page-127-0)[etConnectionGroup](#page-127-0) and handle them as if they were separate RoutingGroups.c

**[SWS\_SoAd\_00560]** dIf [SoAd\\_IfTransmit](#page-56-2)() is called with TxPduId specifying a [SoAdPduRouteDest](#page-160-0) which belongs only to inactive RoutingGroups, SoAd shall always skip the transmission for this [SoAdPduRouteDest](#page-160-0) and shall consider the transmission as successful unless all [SoAdPduRouteDest](#page-160-0) of a [SoAdPduRoute](#page-157-0) belong

**[SWS\_SoAd\_00561]** dIf [SoAd\\_TpTransmit](#page-59-1)() is called with TxPduId specifying a [SoAdPduRouteDest](#page-160-0) which belongs only to inactive RoutingGroups, SoAd shall always skip the transmission for this [SoAdPduRouteDest](#page-160-0) and shall consider the transmission as successful unless all [SoAdPduRouteDest](#page-160-0) of a [SoAdPduRoute](#page-157-0) belong

**[SWS\_SoAd\_00600]** dIf a PDU is received according to [SoAdSocketRouteDest](#page-154-1) which belongs only to inactive RoutingGroups, SoAd shall simply discard the PDU.c

48 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

only to inactive RoutingGroups. In the latter case SoAd shall return E\_NOT\_OK.c

only to inactive RoutingGroups. In the latter case SoAd shall return E\_NOT\_OK.c

groups are defined and can be controlled by the upper layer of the SoAd.

**[SWS\_SoAd\_00760]** dFor SoAdRoutingGroups that are referenced by a [SoAdSock](#page-154-1)[etRouteDest](#page-154-1) that belongs to a [SoAdSocketRoute](#page-152-1) referring to a [SoAdSocketCon](#page-127-0)[nectionGroup](#page-127-0), SoAd shall maintain independent states for each socket connection that is part of the referenced [SoAdSocketConnectionGroup](#page-127-0) and handle them as if

**[SWS\_SoAd\_00761]** dIf [SoAd\\_EnableSpecificRouting](#page-70-2)() is called with SoConId belonging to a [SoAdSocketConnectionGroup](#page-127-0) and for a [SoAdRoutingGroup](#page-163-1) that is referenced by a [SoAdSocketRouteDest](#page-154-1) that belongs to a [SoAdSocketRoute](#page-152-1) referring to the same [SoAdSocketConnectionGroup](#page-127-0) and that contains more than one [SoAdSocketRouteDest](#page-154-1), SoAd shall only enable the independent state for the

1. the same [SoAdSocketRouteDest](#page-154-1) is not active for any other socket connection of the same [SoAdSocketConnectionGroup](#page-127-0) (i.e. [SoAdSocketRouteDest](#page-154-1) is

2. no [SoAdRoutingGroup](#page-163-1) is enabled on the socket connection which is referenced by another [SoAdSocketRouteDest](#page-154-1) of the same [SoAdSocketRoute](#page-152-1) (i.e. the socket connection is not mapped to another [SoAdSocketRouteDest](#page-154-1) of the

Note: activation/deactivation of a routing group only affects new PDUs, i.e. PDUs which are already in an active reception or transmission process by an upper layer (e.g. long

**[SWS\_SoAd\_00602]** dSoAd shall support more than one [SoAdPduRouteDest](#page-160-0) per [SoAdPduRoute](#page-157-0) for upper layers of If-type, i.e. a single IF-PDU can be transmitted via

**[SWS\_SoAd\_00722]** dSoAd shall handle [SoAdPduRoute](#page-157-0) with [SoAdPduRouteDest](#page-160-0) referring to a [SoAdSocketConnectionGroup](#page-127-0) as if they were separate [SoAdP-](#page-160-0)

**[SWS\_SoAd\_00648]** dIf a transmit request on any of multiple socket connections re-

49 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[duRouteDest](#page-160-0) referring to each SocketConnection of this Group.c

turns E\_NOT\_OK, SoAd shall return E\_NOT\_OK at [SoAd\\_IfTransmit](#page-56-2)().c

TP-PDU which is received via a multiple CopyRxData calls) are not affected.

not already mapped to another socket connection) and

they were separate SoAdRoutingGroups.c

same [SoAdSocketRoute](#page-152-1)).

Otherwise, E\_NOT\_OK shall be returned.c

socket connection if:

<span id="page-48-0"></span>**7.10 PDU fan-out**

multiple socket connections.c

**[SWS\_SoAd\_00647]** dIn case of multiple socket connections, SoAd shall call the upper layer with the configured transmit confirmation function ([<Up>\\_\[SoAd\]\[If\]Tx-](#page-94-1)[Confirmation\(\)](#page-94-1)) with result set to E\_OK only once after transmission on all related

**[SWS\_SoAd\_00505]** dThe SoAd shall provide sufficient buffers to store received data which can't be forwarded to the upper layer within the context of [SoAd\\_RxIndica](#page-83-1)[tion](#page-83-1)() as well as buffers for data which can (or should) not be forwarded to TcpIp.c

**[SWS\_SoAd\_00599]** dThe SoAd shall provide sufficient buffers to store data which temporarily can't be forwarded to TcpIp, e.g. SoAd UDP TP transmit buffers or Udp-

dIf security event reporting has been enabled for the SoAd module ([SoAdEnableSe](#page-117-0)[curityEventReporting](#page-117-0) = true) the respective security events shall be reported to

The following table lists the security events which are standardized for the SoAd mod-

50 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

the IdsM via the interfaces defined in AUTOSAR\_SWS\_BSWGeneral [\[2\]](#page-12-4).c

socket connections succeeded.c

<span id="page-49-0"></span>**7.11 Buffer handling**

TxBuffer, nPduUdpTxBuffer.c

<span id="page-49-1"></span>**7.12 Security Events**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-16-8)

ule together with their trigger conditions:

<span id="page-49-2"></span>**[SWS\_SoAd\_00763]**

<span id="page-50-2"></span>**[SWS\_SoAd\_00764] Security events for SoAd**

*Name Description ID*

SEV\_DROP\_MSG\_RX\_UDP\_LENGTH SoAd dropped a message. The message contains at least

message.

SEV\_DROP\_MSG\_RX\_UDP\_SOCKET SoAd received a UDP message which violates stack

SEV\_DROP\_PDU\_RX\_TCP SoAd dropped a PDU. The PDU violates stack

Context data is not provided by the SoAd module for the security events.

SEV\_REJECTED\_TCP\_CONNECTION SoAd rejected a TCP connection. The connection request

violates stack configuration.

This section describes how the SoAd module has to manage the error classes that

For further details regarding the error classification please refer to Chapter 7.2. "Error

<span id="page-50-3"></span>**[SWS\_SoAd\_00777] Development error reporting for pointers** dIf development error detection is enabled each API of the SoAd shall check the validity of pointer arguments. If the check fails, the API shall raise the development error

The following table lists development error IDs the SoAd shall use for reporting of

51 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

configuration and was received via a UDP socket.

one PDU which violates stack configuration and was received via a UDP socket. The violation relates to the length of the PDUs compared to the overall length of the

configuration and was dropped. No suitable socket connection matching to configuration was found.

configuration and was received via a TCP socket.

SEV\_DROP\_PDU\_RX\_UDP SoAd dropped a PDU. The PDU violates stack

*Status:* DRAFT

<span id="page-50-0"></span>**7.13 Error Classification**

Handling" in SWS\_BSWGeneral [\[2\]](#page-12-4).

<span id="page-50-1"></span>**7.13.1 Development Errors**

SOAD\_E\_PARAM\_POINTER.c

development errors to the Default Error Tracer:

may occur during the life cycle of this basic software.

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-16-8)

AUTOSAR CP R24-11

6

7

8

9

50

**[SWS\_SoAd\_00101] Definiton of development errors in module SoAd** d

c

c

<span id="page-51-0"></span>**7.13.2 Runtime Errors**

errors to the Default Error Tracer:

<span id="page-51-1"></span>**7.13.3 Production Errors**

There are no production errors.

<span id="page-51-3"></span>**7.14 Version checking**

<span id="page-51-2"></span>**7.13.4 Extended Production Errors**

There are no extended production errors.

*Type of error Related error code Error value* API service called before initializing the module SOAD\_E\_UNINIT 0x01 API service called with NULL pointer SOAD\_E\_PARAM\_POINTER 0x02 Invalid argument SOAD\_E\_INV\_ARG 0x03 Invalid PDU ID SOAD\_E\_INV\_PDUID 0x06 Invalid socket address SOAD\_E\_INV\_SOCKETID 0x07 Invalid configuration set selection SOAD\_E\_INIT\_FAILED 0x08 Invalid meta data SOAD\_E\_INV\_METADATA 0x09

The following table lists runtime error IDs the SoAd shall use for reporting of runtime

*Type of error Related error code Error value* No buffer space available SOAD\_E\_NOBUFS 0x04 Unknown PduHeader ID SOAD\_E\_INV\_PDUHEADER\_ID 0x05 Automatic TCP connection failed SOAD\_E\_TCP\_AUTOCONNECT\_FAILED 0x10

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral [\[2\]](#page-12-4).

52 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**[SWS\_SoAd\_00759] Definiton of runtime errors in module SoAd** d

<span id="page-52-0"></span>**8 API specification**

The following types shall be imported by the SoAd from the modules given:

**[SWS\_SoAd\_00503] Definition of imported datatypes of module SoAd** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType TcpIp.h TcpIp\_DomainType TcpIp.h TcpIp\_EventType

TcpIp.h TcpIp\_StateType

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType TcpIp.h TcpIp\_LocalAddrIdType TcpIp.h TcpIp\_ParamIdType TcpIp.h TcpIp\_ProtocolType TcpIp.h TcpIp\_ReturnType TcpIp.h TcpIp\_SockAddrType TcpIp.h TcpIp\_SocketIdType

53 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType ComStack\_Types.h TPParameterType

*Module Header File Imported Type*

<span id="page-52-1"></span>**8.1 Imported types**

Comtype

TcpIp

c

<span id="page-53-0"></span>**8.2 Type definitions**

<span id="page-53-1"></span>**8.2.1 SoAd\_SoConIdType**

*Name* SoAd\_SoConIdType

*Kind* Type

*Available via* SoAd.h

<span id="page-53-2"></span>**8.2.2 SoAd\_SoConModeType**

*Name* SoAd\_SoConModeType

<span id="page-53-3"></span>**8.2.3 SoAd\_RoutingGroupIdType**

*Name* SoAd\_RoutingGroupIdType

*Derived from Basetype Variation*

SOAD\_SOCON\_ RECONNECT

*Description* type to specify the state of a SoAd socket connection.

*Kind* Enumeration

*Available via* SoAd.h

*Kind* Type

*Derived from*

c

*Range*

c

**[SWS\_SoAd\_00518] Definition of datatype SoAd\_SoConIdType** d

<span id="page-53-5"></span>*Basetype Variation*

*Range* 0..<SoAdSoConMax> 0..<SoAdSoConMax> Zero-based integer number *Description* SoCon identifier type for unique identification of a SoAd socket connection. The size of this type

**[SWS\_SoAd\_00512] Definition of datatype SoAd\_SoConModeType** d

SOAD\_SOCON\_ONLINE – –

SOAD\_SOCON\_OFFLINE – –

**[SWS\_SoAd\_00519] Definition of datatype SoAd\_RoutingGroupIdType** d

<span id="page-53-4"></span>5

54 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

depends on the maximum number of socket connections which is specified by configuration

<span id="page-53-6"></span>– –

uint16 –

uint8 –

parameter SoAdSoConMax.

Zero-based integer number

4

Max>

*Description* RoutingGroup identifier type for unique identification of a SoAd routing group. The size of this type

0..<SoAdRoutingGroup

depends on the maximum number of routing groups which is specified by configuration parameter

*Comment* The content of the configuration data structure is implementation

<span id="page-54-3"></span>SOAD\_MEAS\_DROP\_TCP 0x01 Measurement index of dropped

SOAD\_MEAS\_DROP\_UDP 0x02 Measurement index of dropped

0x03-0x7F reserved by AUTOSAR

0x80-0xEF Vendor specific range

PDUs caused by invalid destination TCP-Port

PDUs caused by invalid destination UDP-Port

uint16 – uint8 –

**[SWS\_SoAd\_00210] Definition of datatype SoAd\_ConfigType** d

specific.

**[SWS\_SoAd\_91010] Definition of datatype SoAd\_MeasurementIdxType** d

5

55 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdRoutingGroupMax.

<span id="page-54-2"></span>implementation specific *Type* –

*Description* Configuration data structure of the SoAd module.

*Range* 0..<SoAdRoutingGroup Max>

*Available via* SoAd.h

<span id="page-54-0"></span>**8.2.4 SoAd\_ConfigType**

*Kind* Structure

*Available via* SoAd.h

*Kind* Type *Derived from* uint8

*Range*

*Elements*

c

*Name* SoAd\_ConfigType

<span id="page-54-1"></span>**8.2.5 SoAd\_MeasurementIdxType**

*Name* SoAd\_MeasurementIdxType

SOAD\_MEAS\_ RESERVED\_1

SOAD\_MEAS\_ RESERVED\_2

c

0xF0-0xFE reserved by AUTOSAR (future use)

indexes

4

**[SWS\_SoAd\_00096] Definition of API function SoAd\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

SOAD\_MEAS\_ALL 0xFF represents all measurement

SOAD\_MEAS\_ RESERVED\_3

*Description* Index to select specific measurement data

*Available via* SoAd.h

<span id="page-55-1"></span>**8.3.1 General**

<span id="page-55-0"></span>**8.3 Function definitions**

<span id="page-55-2"></span>**8.3.1.1 SoAd\_GetVersionInfo**

*Service Name* SoAd\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

*Available via* SoAd.h

*Service Name* SoAd\_Init

*Syntax* void SoAd\_Init (

)

<span id="page-55-3"></span>**8.3.1.2 SoAd\_Init**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void SoAd\_GetVersionInfo (

)

*Description* Returns the version information.

**[SWS\_SoAd\_00093] Definition of API function SoAd\_Init** d

<span id="page-55-4"></span>[const SoAd\\_ConfigType\\*](#page-54-2) SoAdConfigPtr

5

56 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

c

c

4

**[SWS\_SoAd\_00211]** d[SoAd\\_Init](#page-55-4)() shall store the access to the configuration struc-

**[SWS\_SoAd\_00723]** d[SoAd\\_Init](#page-55-4)() initializes all global variables of a Socket Adaptor instance and puts all socket connections into the state SOAD\_SOCON\_OFFLINE.c

**[SWS\_SoAd\_00216]** dIf development error detection is enabled: [SoAd\\_Init](#page-55-4)() shall check the parameter SoAdConfigPtr for containing a valid configuration. If the check

fails, [SoAd\\_Init](#page-55-4)() shall raise the development error SOAD\_E\_INIT\_FAILED.c

**[SWS\_SoAd\_00091] Definition of API function SoAd\_IfTransmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

5

57 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-56-2"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Parameters (in)* SoAdConfigPtr Pointer to the configuration data of the SoAd module.

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

ture for subsequent API calls.c

<span id="page-56-0"></span>**8.3.2 Normal Operation**

<span id="page-56-1"></span>**8.3.2.1 SoAd\_IfTransmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* SoAd\_IfTransmit

*Syntax* Std\_ReturnType SoAd\_IfTransmit (

)

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Initializes the Socket Adaptor.

4

**[SWS\_SoAd\_00213]** dIf development error detection is enabled: [SoAd\\_IfTrans](#page-56-2)[mit](#page-56-2)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_IfTransmit](#page-56-2)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00214]** dIf development error detection is enabled: [SoAd\\_IfTrans](#page-56-2)[mit](#page-56-2)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_If-](#page-56-2)

dSoAd shall only consider PduInfoPtr->SduDataPtr set to NULL\_PTR as valid if

**[SWS\_SoAd\_00653]** dThe service [SoAd\\_IfTransmit](#page-56-2)() shall skip the transmit request and return E\_NOT\_OK if there is already an IF or TP transmission ongoing on the

Note: An IF transmission is considered as ongoing until [SoAd\\_IfTransmit](#page-56-2)() returns. A TP transmission is considered as ongoing until SoAd calls [<Up>\\_SoAdTpTxCon-](#page-98-0)

**[SWS\_SoAd\_00656] Definition of API function SoAd\_IfRoutingGroupTransmit** d

[Transmit](#page-56-2)() shall raise the development error SOAD\_E\_INV\_PDUID.c

SoAdIfTriggerTransmit is set to TRUE for the respective upper layer.c

*Description* Requests transmission of a PDU.

*Available via* SoAd.h

<span id="page-57-1"></span>**[SWS\_SoAd\_00732]**

[firmation\(\)](#page-98-0).

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-9)

related socket identified by TxPduId.c

<span id="page-57-0"></span>**8.3.2.2 SoAd\_IfRoutingGroupTransmit**

*Service Name* SoAd\_IfRoutingGroupTransmit

)

*Service ID [hex]* 0x1D

*Parameters (inout)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SoAd\_IfRoutingGroupTransmit (

<span id="page-57-2"></span>[SoAd\\_RoutingGroupIdType](#page-53-4) id

*Parameters (in)* id routing group identifier indirectly specifying PDUs to be

upper layer).

5

58 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

transmitted (after requesting the newest data from the related

c

4

*Description* Triggers the transmission of all If-TxPDUs identified by the parameter id after requesting the

**[SWS\_SoAd\_00661]** dIf development error detection is enabled: [SoAd\\_IfRouting-](#page-57-2)[GroupTransmit](#page-57-2)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_IfRoutingGroupTransmit](#page-57-2)() shall raise the development

**[SWS\_SoAd\_00658]** dIf development error detection is enabled: [SoAd\\_IfRouting-](#page-57-2)[GroupTransmit](#page-57-2)() shall check parameter id for being valid (i.e. id refers a routing group that has configuration parameter [SoAdRoutingGroupTxTriggerable](#page-164-1) set to TRUE). If the check fails, [SoAd\\_IfRoutingGroupTransmit](#page-57-2)() shall raise the devel-

**[SWS\_SoAd\_00711] Definition of API function SoAd\_IfSpecificRoutingGroup**

id routing group identifier indirectly specifying PDUs to be

SoConId socket connection index specifying the socket connection on which the PDUs shall be transmitted

connection specified by SoConId after requesting the data from the related upper layer.

E\_NOT\_OK The request was not successful.

upper layer).

<span id="page-58-1"></span>transmitted (after requesting the newest data from the related

*Syntax* Std\_ReturnType SoAd\_IfSpecificRoutingGroupTransmit ( [SoAd\\_RoutingGroupIdType](#page-53-4) id, [SoAd\\_SoConIdType](#page-53-5) SoConId

*Return value* Std\_ReturnType E\_OK The request was successful.

*Description* Triggers the transmission of all If-TxPDUs identified by the parameter id on the socket

5

59 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

E\_OK The request was successful E\_NOT\_OK The request was not successful.

*Parameters (out)* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c

**Transmit** d

*Parameters (in)*

opment error SOAD\_E\_INV\_ARG.c

<span id="page-58-0"></span>**8.3.2.3 SoAd\_IfSpecificRoutingGroupTransmit**

*Service Name* SoAd\_IfSpecificRoutingGroupTransmit

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

c

*Return value* Std\_ReturnType Result of operation

data from the related upper layer.

4

**[SWS\_SoAd\_00712]** dIf development error detection is enabled: [SoAd\\_IfSpeci](#page-58-1)[ficRoutingGroupTransmit](#page-58-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_IfSpecificRoutingGroupTransmit](#page-58-1)() shall

**[SWS\_SoAd\_00713]** dIf development error detection is enabled: [SoAd\\_IfSpecifi](#page-58-1)[cRoutingGroupTransmit](#page-58-1)() shall check parameter id for being valid (i.e. id refers a routing group that has configuration parameter [SoAdRoutingGroupTxTriggerable](#page-164-1) set to TRUE). If the check fails, [SoAd\\_IfSpecificRoutingGroupTransmit](#page-58-1)() shall

**[SWS\_SoAd\_00105] Definition of API function SoAd\_TpTransmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

**[SWS\_SoAd\_00224]** dIf development error detection is enabled: [SoAd\\_TpTrans](#page-59-1)[mit](#page-59-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_TpTransmit](#page-59-1)() shall raise the development error SOAD\_E\_UNINIT.c

60 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Available via* SoAd.h

<span id="page-59-0"></span>**8.3.2.4 SoAd\_TpTransmit**

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

c

*Sync/Async* Synchronous

*Service Name* SoAd\_TpTransmit

raise the development error SOAD\_E\_UNINIT.c

raise the development error SOAD\_E\_INV\_ARG.c

*Syntax* Std\_ReturnType SoAd\_TpTransmit (

)

*Description* Requests transmission of a PDU.

<span id="page-59-1"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

c

**[SWS\_SoAd\_00237]** dIf development error detection is enabled: [SoAd\\_TpTrans](#page-59-1)[mit](#page-59-1)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_Tp-](#page-59-1)

**[SWS\_SoAd\_00650]** dThe service [SoAd\\_TpTransmit](#page-59-1)() shall skip the transmit request and return E\_NOT\_OK if there is already an IF or TP transmission ongoing on the

[Transmit](#page-59-1)() shall raise the development error SOAD\_E\_INV\_PDUID.c

Note: No TxConfirmation is required when [SoAd\\_TpTransmit](#page-59-1)() failed.

**[SWS\_SoAd\_00522] Definition of API function SoAd\_TpCancelTransmit** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

**[SWS\_SoAd\_00605]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-60-2)[Transmit](#page-60-2)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_TpCancelTransmit](#page-60-2)() shall raise the development error

**[SWS\_SoAd\_00606]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-60-2)[Transmit](#page-60-2)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_-](#page-60-2) [TpCancelTransmit](#page-60-2)() shall raise the development error SOAD\_E\_INV\_PDUID.c

61 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

E\_NOT\_OK: Cancellation was rejected by the destination module.

related socket identified by TxPduId.c

<span id="page-60-0"></span>**8.3.3 Transmit/Receive Cancelation API**

<span id="page-60-1"></span>**8.3.3.1 SoAd\_TpCancelTransmit**

*Service Name* SoAd\_TpCancelTransmit

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c

c

*Sync/Async* Synchronous

<span id="page-60-2"></span>)

module.

*Syntax* Std\_ReturnType SoAd\_TpCancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-61-0"></span>**8.3.3.2 SoAd\_TpCancelReceive**

*Service Name* SoAd\_TpCancelReceive

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

<span id="page-61-1"></span>**8.3.4 Information and Control API**

*Service Name* SoAd\_GetSoConId

*Syntax* Std\_ReturnType SoAd\_GetSoConId (

)

<span id="page-61-4"></span>PduIdType TxPduId,

<span id="page-61-2"></span>**8.3.4.1 SoAd\_GetSoConId**

*Service ID [hex]* 0x07

SOAD\_E\_UNINIT.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-61-3"></span>)

module.

*Syntax* Std\_ReturnType SoAd\_TpCancelReceive ( PduIdType RxPduId

**[SWS\_SoAd\_00521] Definition of API function SoAd\_TpCancelReceive** d

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

**[SWS\_SoAd\_00607]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-61-3)[Receive](#page-61-3)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_TpCancelReceive](#page-61-3)() shall raise the development error

**[SWS\_SoAd\_00608]** dIf development error detection is enabled: [SoAd\\_TpCancel-](#page-61-3)[Receive](#page-61-3)() shall check parameter RxPduId for being valid. If the check fails, [SoAd\\_-](#page-61-3)

[TpCancelReceive](#page-61-3)() shall raise the development error SOAD\_E\_INV\_PDUID.c

**[SWS\_SoAd\_00509] Definition of API function SoAd\_GetSoConId** d

[SoAd\\_SoConIdType\\*](#page-53-5) SoConIdPtr

5

62 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

4

*Parameters (in)* TxPduId Transmit PduId specifying the SoAd socket connection for which

*Parameters (out)* SoConIdPtr Pointer to memory receiving the socket connection index asked for.

**[SWS\_SoAd\_00609]** dIf development error detection is enabled: [SoAd\\_GetSo-](#page-61-4)[ConId](#page-61-4)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_GetSoConId](#page-61-4)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00724]** dIn case [SoAd\\_GetSoConId](#page-61-4)() is called with a TxPduId related to a SoAdPduRoute with a fan-out (i.e. multiple [SoAdPduRouteDest](#page-160-0) specified),

**[SWS\_SoAd\_00610]** dIf development error detection is enabled: [SoAd\\_GetSo-](#page-61-4)[ConId](#page-61-4)() shall check parameter TxPduId for being valid. If the check fails, [SoAd\\_-](#page-61-4)

*Parameters (in)* SoConId socket connection index specifying the socket connection which

5

63 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

shall be opened

[SoAd\\_GetSoConId](#page-61-4)() shall skip further processings and return E\_NOT\_OK.c

[GetSoConId](#page-61-4)() shall raise the development error SOAD\_E\_INV\_PDUID.c

**[SWS\_SoAd\_00510] Definition of API function SoAd\_OpenSoCon** d

<span id="page-62-1"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId

the socket connection index shall be returned.

E\_OK The request was successful E\_NOT\_OK The request was not successful

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Return value* Std\_ReturnType Result of operation

*Description* Returns socket connection index related to the specified TxPduId.

*Parameters (inout)* None

*Available via* SoAd.h

<span id="page-62-0"></span>**8.3.4.2 SoAd\_OpenSoCon**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* SoAd\_OpenSoCon

*Syntax* Std\_ReturnType SoAd\_OpenSoCon (

)

c

4

**[SWS\_SoAd\_00615]** dIf development error detection is enabled: [SoAd\\_OpenSoCon](#page-62-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails,

**[SWS\_SoAd\_00611]** dIf development error detection is enabled: [SoAd\\_OpenSoCon](#page-62-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_OpenSoCon](#page-62-1)()

**[SWS\_SoAd\_00528]** dIf development error detection is enabled: In case [SoAd\\_OpenSoCon](#page-62-1)() is called for a socket connection with configuration parameter [SoAdSocketAutomaticSoConSetup](#page-128-0) set to "TRUE" the development error

[SoAd\\_OpenSoCon](#page-62-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00511] Definition of API function SoAd\_CloseSoCon** d

<span id="page-63-1"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId,

E\_OK The request was successful E\_NOT\_OK The request was not successful.

SoConId socket connection index specifying the socket connection which

abort TRUE: socket connection will immediately be terminated. FALSE:

E\_OK The request was successful E\_NOT\_OK The request was not successful.

using this socket connection.

socket connection will be terminated if no other upper layer is

shall be closed

5

64 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Return value* Std\_ReturnType Result of operation

shall raise the development error SOAD\_E\_INV\_ARG.c

SOAD\_E\_INV\_ARG shall be raised.c

*Service Name* SoAd\_CloseSoCon

*Syntax* Std\_ReturnType SoAd\_CloseSoCon (

)

boolean abort

*Return value* Std\_ReturnType Result of operation

*Description* This service closes the socket connection specified by SoConId.

<span id="page-63-0"></span>**8.3.4.3 SoAd\_CloseSoCon**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* SoAd.h

c

*Description* This service opens the socket connection specified by SoConId.

4

**[SWS\_SoAd\_00616]** dIf development error detection is enabled: [SoAd\\_CloseSo-](#page-63-1)[Con](#page-63-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_CloseSoCon](#page-63-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00612]** dIf development error detection is enabled: [SoAd\\_CloseSo-](#page-63-1)[Con](#page-63-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_Clos-](#page-63-1)

**[SWS\_SoAd\_00529]** dIf development error detection is enabled: In case [SoAd\\_Clos](#page-63-1)[eSoCon](#page-63-1)() is called for a socket connection with configuration parameter [SoAdSock](#page-128-0)[etAutomaticSoConSetup](#page-128-0) set to "TRUE" the development error SOAD\_E\_INV\_ARG

**[SWS\_SoAd\_91001] Definition of API function SoAd\_GetSoConMode** d

*Parameters (in)* SoConId socket connection index specifying the socket connection for

*Parameters (out)* ModePtr Pointer to memory where the socket connection state shall be stored.

65 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

which the state shall be returned.

[SoAd\\_SoConIdType](#page-53-5) SoConId, [SoAd\\_SoConModeType\\*](#page-53-6) ModePtr

*Description* Returns current state of the socket connection specified by SoConId.

[eSoCon](#page-63-1)() shall raise the development error SOAD\_E\_INV\_ARG.c

*Available via* SoAd.h

shall be raised.c

<span id="page-64-0"></span>**8.3.4.4 SoAd\_GetSoConMode**

*Service Name* SoAd\_GetSoConMode

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Return value* None

*Available via* SoAd.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void SoAd\_GetSoConMode (

)

c

<span id="page-65-1"></span>**8.3.4.5 SoAd\_RequestIpAddrAssignment**

*Service Name* SoAd\_RequestIpAddrAssignment

)

*Service ID [hex]* 0x0A

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c

SOAD\_E\_INV\_ARG.c

c

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType SoAd\_RequestIpAddrAssignment ( [SoAd\\_SoConIdType](#page-53-5) SoConId, TcpIp\_IpAddrAssignmentType Type,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

connection specified by SoConId is initiated.

*Description* By this API service the local IP address assignment which shall be used for the socket

**[SWS\_SoAd\_00613]** dIf development error detection is enabled: [SoAd\\_RequestI](#page-65-0)[pAddrAssignment](#page-65-0)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_RequestIpAddrAssignment](#page-65-0)() shall raise the development

**[SWS\_SoAd\_00617]** dIf development error detection is enabled, [SoAd\\_RequestI](#page-65-0)[pAddrAssignment](#page-65-0)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_RequestIpAddrAssignment](#page-65-0)() shall raise the development error

66 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

uint8 Netmask,

d

**[SWS\_SoAd\_00520] Definition of API function SoAd\_RequestIpAddrAssignment**

<span id="page-65-0"></span>const TcpIp\_SockAddrType\* LocalIpAddrPtr,

const TcpIp\_SockAddrType\* DefaultRouterPtr

SoConId Socket connection index specifying the socket connection for which the IP address shall be set Type Type of IP address assignment which shall be initiated. LocalIpAddrPtr Pointer to structure containing the IP address which shall be

Netmask Network mask of IPv4 address or address prefix of IPv6 address

DefaultRouterPtr Pointer to structure containing the IP address of the default router

E\_NOT\_OK: The request has not been accepted

NULL\_PTR otherwise.

STATIC.

assigned to the EthIf controller indirectly specified via SoConId. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

in CIDR Notation. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_

(gateway) which shall be assigned. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ ASSIGNMENT\_STATIC, can be set to NULL\_PTR otherwise.

<span id="page-66-0"></span>**8.3.4.6 SoAd\_ReleaseIpAddrAssignment**

*Service Name* SoAd\_ReleaseIpAddrAssignment

)

*Service ID [hex]* 0x0B

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

opment error SOAD\_E\_UNINIT.c

SOAD\_E\_INV\_ARG.c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SoAd\_ReleaseIpAddrAssignment ( [SoAd\\_SoConIdType](#page-53-5) SoConId

*Return value* Std\_ReturnType E\_OK: The request has been accepted

SoConId is released.

d

c

**[SWS\_SoAd\_00536] Definition of API function SoAd\_ReleaseIpAddrAssignment**

*Parameters (in)* SoConId socket connection index specifying the socket connection for

*Description* By this API service the local IP address assignment used for the socket connection specified by

**[SWS\_SoAd\_00618]** dIf development error detection is enabled: [SoAd\\_Relea](#page-66-1)[seIpAddrAssignment](#page-66-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_ReleaseIpAddrAssignment](#page-66-1)() shall raise the devel-

**[SWS\_SoAd\_00619]** dIf development error detection is enabled: [SoAd\\_Relea](#page-66-1)[seIpAddrAssignment](#page-66-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_ReleaseIpAddrAssignment](#page-66-1)() shall raise the development error

67 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-66-1"></span>which the IP address shall be released

E\_NOT\_OK: The request has not been accepted

<span id="page-67-0"></span>**8.3.4.7 SoAd\_GetLocalAddr**

*Service Name* SoAd\_GetLocalAddr

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* SoAd.h

c

*Parameters (inout)*

)

*Syntax* Std\_ReturnType SoAd\_GetLocalAddr (

*Return value* Std\_ReturnType Result of operation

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

**[SWS\_SoAd\_00621]** dIf development error detection is enabled: [SoAd\\_GetLocal-](#page-67-1)[Addr](#page-67-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_GetLocalAddr](#page-67-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00620]** dIf development error detection is enabled: [SoAd\\_GetLocal-](#page-67-1)[Addr](#page-67-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_Get-](#page-67-1)

68 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[LocalAddr](#page-67-1)() shall raise the development error SOAD\_E\_INV\_ARG.c

specified by SoConId, the netmask and default router

<span id="page-67-1"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId,

uint8\* NetmaskPtr,

connection for which the physical source address of the related

EthIf controller shall be obtained.

E\_OK The request was successful E\_NOT\_OK The request was not successful.

address) in network byte order is stored

<span id="page-68-0"></span>**8.3.4.8 SoAd\_GetPhysAddr**

*Service ID [hex]* 0x0D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* SoAd.h

<span id="page-68-1"></span>**8.3.4.9 SoAd\_GetRemoteAddr**

*Service Name* SoAd\_GetRemoteAddr

)

*Syntax* Std\_ReturnType SoAd\_GetRemoteAddr (

SOAD\_E\_UNINIT.c

c

*Service Name* SoAd\_GetPhysAddr

)

*Syntax* Std\_ReturnType SoAd\_GetPhysAddr (

*Return value* Std\_ReturnType Result of operation

connection specified by SoConId.

**[SWS\_SoAd\_00507] Definition of API function SoAd\_GetPhysAddr** d

*Parameters (in)* SoConId socket connection index representing the SoAd socket

*Description* Retrieves the physical source address of the EthIf controller used by the SoAd socket

*Parameters (out)* PhysAddrPtr Pointer to the memory where the physical source address (MAC

**[SWS\_SoAd\_00623]** dIf development error detection is enabled: [SoAd\\_Get-](#page-68-2)[PhysAddr](#page-68-2)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_GetPhysAddr](#page-68-2)() shall raise the development error

**[SWS\_SoAd\_00622]** dIf development error detection is enabled: [SoAd\\_Get-](#page-68-2)[PhysAddr](#page-68-2)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_-](#page-68-2)

<span id="page-68-3"></span>5

69 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[GetPhysAddr](#page-68-2)() shall raise the development error SOAD\_E\_INV\_ARG.c

**[SWS\_SoAd\_00655] Definition of API function SoAd\_GetRemoteAddr** d

[SoAd\\_SoConIdType](#page-53-5) SoConId, TcpIp\_SockAddrType\* IpAddrPtr

<span id="page-68-2"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId, uint8\* PhysAddrPtr

for which the actually specified remote address shall be obtained.

4

*Parameters (in)* SoConId socket connection index representing the SoAd socket connection

address and port) is stored.

E\_OK The request was successful E\_NOT\_OK The request was not successful.

*Parameters (out)* IpAddrPtr Pointer to a struct where the retrieved remote address (IP

*Description* Retrieves the remote address (IP address and port) actually used for the SoAd socket

**[SWS\_SoAd\_00659]** dIf development error detection is enabled: [SoAd\\_Ge](#page-68-3)[tRemoteAddr](#page-68-3)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_GetRemoteAddr](#page-68-3)() shall raise the development error

**[SWS\_SoAd\_00660]** dIf development error detection is enabled: [SoAd\\_Ge](#page-68-3)[tRemoteAddr](#page-68-3)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_GetRemoteAddr](#page-68-3)() shall raise the development error SOAD\_E\_INV\_ARG.c

**[SWS\_SoAd\_00666]** d[SoAd\\_GetRemoteAddr](#page-68-3)() shall immediately return E\_NOT\_OK if the remote address of the socket connection specified by parameter SoConId is not

**[SWS\_SoAd\_00664]** dAt [SoAd\\_GetRemoteAddr](#page-68-3)() SoAd shall retrieve the remote address (IP address and port) actually used for the socket connection specified by pa-

**[SWS\_SoAd\_00698]** d[SoAd\\_GetRemoteAddr](#page-68-3)() shall refuse the request if the domain set in IpAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service [SoAd\\_GetRemoteAddr](#page-68-3)() shall also raise the

70 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Return value* Std\_ReturnType Result of operation

connection specified by SoConId

*Service ID [hex]* 0x1C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c

rameter SoConId.c

development error SOAD\_E\_INV\_ARG.c

c

set.c

<span id="page-70-0"></span>**8.3.4.10 SoAd\_EnableRouting**

*Service Name* SoAd\_EnableRouting

*Service ID [hex]* 0x0E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

c

)

*Syntax* Std\_ReturnType SoAd\_EnableRouting (

*Return value* Std\_ReturnType Result of operation

by a SocketRoute.

[outing](#page-70-3)() shall raise the development error SOAD\_E\_INV\_ARG.c

*Syntax* Std\_ReturnType SoAd\_EnableSpecificRouting (

<span id="page-70-2"></span>[SoAd\\_RoutingGroupIdType](#page-53-4) id, [SoAd\\_SoConIdType](#page-53-5) SoConId

<span id="page-70-1"></span>**8.3.4.11 SoAd\_EnableSpecificRouting**

*Service Name* SoAd\_EnableSpecificRouting

)

*Service ID [hex]* 0x20

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_SoAd\_00516] Definition of API function SoAd\_EnableRouting** d

*Parameters (in)* id routing group identifier specifying the routing group to be enabled

*Description* Enables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by

**[SWS\_SoAd\_00624]** dIf development error detection is enabled: [SoAd\\_EnableR](#page-70-3)[outing](#page-70-3)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_EnableRouting](#page-70-3)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00625]** dIf development error detection is enabled: [SoAd\\_EnableR](#page-70-3)[outing](#page-70-3)() shall check parameter id for being valid. If the check fails, [SoAd\\_EnableR-](#page-70-3)

**[SWS\_SoAd\_00714] Definition of API function SoAd\_EnableSpecificRouting** d

5

71 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

E\_OK The request was successful E\_NOT\_OK The request was not successful.

parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way around specified

<span id="page-70-3"></span>[SoAd\\_RoutingGroupIdType](#page-53-4) id

4 *Parameters (in)* id routing group identifier specifying the routing group to be enabled

*Description* Enables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id only on the socket connection identified by SoConId.

**[SWS\_SoAd\_00715]** dIf development error detection is enabled: [SoAd\\_Enable-](#page-70-2)[SpecificRouting](#page-70-2)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_EnableSpecificRouting](#page-70-2)() shall raise the development er-

**[SWS\_SoAd\_00716]** dIf development error detection is enabled: [SoAd\\_Ena](#page-70-2)[bleSpecificRouting](#page-70-2)() shall check parameter id for being valid. If the check fails, [SoAd\\_EnableSpecificRouting](#page-70-2)() shall raise the development error

**[SWS\_SoAd\_00517] Definition of API function SoAd\_DisableRouting** d

*Parameters (in)* id routing group identifier specifying the routing group to be disabled

*Description* Disables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by

5

72 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

E\_OK The request was successful E\_NOT\_OK The request was not successful.

parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way around specified

<span id="page-71-1"></span>[SoAd\\_RoutingGroupIdType](#page-53-4) id

*Return value* Std\_ReturnType E\_OK The request was successful.

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

ror SOAD\_E\_UNINIT.c

SOAD\_E\_INV\_ARG.c

<span id="page-71-0"></span>**8.3.4.12 SoAd\_DisableRouting**

*Service Name* SoAd\_DisableRouting

*Service ID [hex]* 0x0F

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType SoAd\_DisableRouting (

*Return value* Std\_ReturnType Result of operation

by a SocketRoute.

c

SoConId socket connection index specifying the socket connection on

which the routing group shall be enabled

E\_NOT\_OK The request was not successful.

4

**[SWS\_SoAd\_00627]** dIf development error detection is enabled: [SoAd\\_DisableR](#page-71-1)[outing](#page-71-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_DisableRouting](#page-71-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00626]** dIf development error detection is enabled: [SoAd\\_DisableR](#page-71-1)[outing](#page-71-1)() shall check parameter id for being valid. If the check fails, [SoAd\\_DisableR-](#page-71-1)

**[SWS\_SoAd\_00717] Definition of API function SoAd\_DisableSpecificRouting** d

*Parameters (in)* id routing group identifier specifying the routing group to be disabled

*Description* Disables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id only on the socket connection identified by SoConId.

**[SWS\_SoAd\_00718]** dIf development error detection is enabled: [SoAd\\_Disable-](#page-72-1)[SpecificRouting](#page-72-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_DisableSpecificRouting](#page-72-1)() shall raise the development

**[SWS\_SoAd\_00719]** dIf development error detection is enabled: [SoAd\\_Dis](#page-72-1)[ableSpecificRouting](#page-72-1)() shall check parameter id for being valid. If the

73 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoConId socket connection index specifying the socket connection on

which the routing group shall be disabled

E\_NOT\_OK The request was not successful.

[outing](#page-71-1)() shall raise the development error SOAD\_E\_INV\_ARG.c

*Syntax* Std\_ReturnType SoAd\_DisableSpecificRouting (

*Return value* Std\_ReturnType E\_OK The request was successful.

<span id="page-72-1"></span>[SoAd\\_RoutingGroupIdType](#page-53-4) id, [SoAd\\_SoConIdType](#page-53-5) SoConId

<span id="page-72-0"></span>**8.3.4.13 SoAd\_DisableSpecificRouting**

*Service Name* SoAd\_DisableSpecificRouting

)

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* SoAd.h

c

check fails, [SoAd\\_DisableSpecificRouting](#page-72-1)() shall raise the development error

**[SWS\_SoAd\_00515] Definition of API function SoAd\_SetRemoteAddr** d

const TcpIp\_SockAddrType\* RemoteAddrPtr

SoConId socket connection index specifying the socket connection for which the remote address shall be set

E\_NOT\_OK: The request has not been accepted

RemoteAddrPtr Struct containint the IP address and port to be set.

*Description* By this API service the remote address (IP address and port) of the specified socket connection

**[SWS\_SoAd\_00628]** dIf development error detection is enabled: [SoAd\\_Se](#page-73-2)[tRemoteAddr](#page-73-2)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_SetRemoteAddr](#page-73-2)() shall raise the development error

**[SWS\_SoAd\_00531]** dIf development error detection is enabled and SoConId refers to a socket connection with configuration parameter [SoAdSocketAutomaticSoCon-](#page-128-0)[Setup](#page-128-0) set to TRUE, the function [SoAd\\_SetRemoteAddr](#page-73-2)() shall raise the development

dThe function [SoAd\\_SetRemoteAddr](#page-73-2)() shall only proceed if SoConId refers to a socket connection which is not currently locked by the SoAd. If it is locked, the re-

74 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-73-2"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

SOAD\_E\_INV\_ARG.c

<span id="page-73-0"></span>**8.3.4.14 SoAd\_SetRemoteAddr**

*Service Name* SoAd\_SetRemoteAddr

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c

error SOAD\_E\_INV\_ARG.c

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

quest shall be rejected and E\_NOT\_OK shall be returned.c

<span id="page-73-1"></span>**[SWS\_SoAd\_00532]**

*Parameters (in)*

c

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType SoAd\_SetRemoteAddr (

shall be set.

**[SWS\_SoAd\_00533]** dThe function [SoAd\\_SetRemoteAddr](#page-73-2)() shall set the remote address of the socket connection referred by parameter SoConId according to the IP

**[SWS\_SoAd\_00687]** dIf the function [SoAd\\_SetRemoteAddr](#page-73-2)() is used to set the remote address of a socket connection that is in the mode SOAD\_SOCON\_ONLINE to a value that contains wildcards, SoAd shall change the mode of the socket connection to

**[SWS\_SoAd\_00699]** d[SoAd\\_SetRemoteAddr](#page-73-2)() shall refuse the request if the domain set in RemoteAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service [SoAd\\_SetRemoteAddr](#page-73-2)() shall also

**[SWS\_SoAd\_00671] Definition of API function SoAd\_SetUniqueRemoteAddr** d

const TcpIp\_SockAddrType\* RemoteAddrPtr, [SoAd\\_SoConIdType\\*](#page-53-5) AssignedSoConIdPtr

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

**[SWS\_SoAd\_00672]** dIf development error detection is enabled: [SoAd\\_SetUni](#page-74-1)[queRemoteAddr](#page-74-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called.

75 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

address and port specified by parameter RemoteAddrPtr.c

raise the development error SOAD\_E\_INV\_ARG.c

<span id="page-74-0"></span>**8.3.4.15 SoAd\_SetUniqueRemoteAddr**

*Service Name* SoAd\_SetUniqueRemoteAddr

)

*Service ID [hex]* 0x1e

*Parameters (inout)* None

*Available via* SoAd.h

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType SoAd\_SetUniqueRemoteAddr (

<span id="page-74-1"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Return value* Std\_ReturnType E\_OK: The request was accepted.

SOAD\_SOCON\_RECONNECT.c

If the check fails, [SoAd\\_SetUniqueRemoteAddr](#page-74-1)() shall raise the development error

**[SWS\_SoAd\_00673]** dIf development error detection is enabled: [SoAd\\_SetU](#page-74-1)[niqueRemoteAddr](#page-74-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_SetUniqueRemoteAddr](#page-74-1)() shall raise the development error

**[SWS\_SoAd\_00675]** dThe function [SoAd\\_SetUniqueRemoteAddr](#page-74-1)() shall check if one of the socket connections of the socket connection group, identified by SoConId, is already configured with the address specified by RemoteAddrPtr. In this case, it shall return the socket connection index via AssignedSoConIdPtr and return E\_OK.c

**[SWS\_SoAd\_00676]** dIf no socket connection is already configured with the address

1. choose an unused socket connection using the best match algorithm described

3. set AssignedSoConIdPtr to the index of the chosen socket connection and

A socket connection is "unused" if its actual remote address has an IP address wildcard

**[SWS\_SoAd\_00678]** d[SoAd\\_SetUniqueRemoteAddr](#page-74-1)() shall reject the request and return E\_NOT\_OK if there are no unused socket connections within the socket connec-

**[SWS\_SoAd\_00700]** d[SoAd\\_SetUniqueRemoteAddr](#page-74-1)() shall refuse the request if the domain set in RemoteAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service [SoAd\\_SetUni-](#page-74-1)

76 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[queRemoteAddr](#page-74-1)() shall also raise the development error SOAD\_E\_INV\_ARG.c

specified by RemoteAddrPtr, [SoAd\\_SetUniqueRemoteAddr](#page-74-1)() shall:

2. set it to the remote address specified by RemoteAddrPtr

SOAD\_E\_UNINIT.c

SOAD\_E\_INV\_ARGc

4. return E\_OK.

and/or port wildcard.c

in [SWS\_SoAd\_00680]

tion group identified by SoConId.c

<span id="page-76-1"></span>**8.3.4.16 SoAd\_ReleaseRemoteAddr**

*Service Name* SoAd\_ReleaseRemoteAddr

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-9)

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

*Upstream requirements:* [SRS\\_Eth\\_00085](#page-16-1)

<span id="page-76-2"></span>**[SWS\_SoAd\_00744]**

SOAD\_E\_INV\_ARG.c

<span id="page-76-3"></span>**[SWS\_SoAd\_00745]**

once the lock is released.c

[SetUniqueRemoteAddr](#page-74-1)().

<span id="page-76-4"></span>**[SWS\_SoAd\_00746]**

setting.c

c

*Sync/Async* Synchronous

*Syntax* void SoAd\_ReleaseRemoteAddr (

**[SWS\_SoAd\_00733] Definition of API function SoAd\_ReleaseRemoteAddr** d

*Parameters (in)* SoConId Index of the socket connection for which the remote address shall be released.

*Description* By this API service the remote address (IP address and port) of the specified socket connection shall be released, i.e. set back to the configured remote address setting.

dIf development error detection is enabled and SoConId refers to a socket connection with configuration parameter [SoAdSocketAutomaticSoConSetup](#page-128-0) set to TRUE, the function [SoAd\\_ReleaseRemoteAddr](#page-76-0)() shall raise the development error

dThe function [SoAd\\_ReleaseRemoteAddr](#page-76-0)() shall only immediately proceed if the SoConId refers to a socket connection which is not currently locked by the SoAd. If it is locked, the request shall be postponed to the [SoAd\\_MainFunction](#page-89-3)() and executed

dThe function [SoAd\\_ReleaseRemoteAddr](#page-76-0)() shall reset the remote address of the socket connection referred by parameter SoConId to the configured remote address

Note: The intention is to roll back to a wildcard configuration after it was set via [SoAd\\_-](#page-74-1)

77 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-76-0"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

<span id="page-77-0"></span>**8.3.4.17 SoAd\_TpChangeParameter**

*Service Name* SoAd\_TpChangeParameter

)

<span id="page-77-1"></span>**8.3.4.18 SoAd\_ReadDhcpHostNameOption**

*Service Name* SoAd\_ReadDhcpHostNameOption

)

*Service ID [hex]* 0x1A *Sync/Async* Synchronous

*Syntax* Std\_ReturnType SoAd\_ReadDhcpHostNameOption ( [SoAd\\_SoConIdType](#page-53-5) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Parameters (in)* SoConId socket connection index specifying the socket connection for

5

78 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

which the hostname shall be read

<span id="page-77-3"></span>uint8\* length, uint8\* data

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

returning E\_NOT\_OK.c

*Parameters (in)*

c

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType SoAd\_TpChangeParameter ( PduIdType id,

uint16 value

<span id="page-77-2"></span>TPParameterType parameter,

**[SWS\_SoAd\_00508] Definition of API function SoAd\_TpChangeParameter** d

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

**[SWS\_SoAd\_00730]** d[SoAd\\_TpChangeParameter](#page-77-2)() shall always reject requests by

**[SWS\_SoAd\_00681] Definition of API function SoAd\_ReadDhcpHostNameOption**

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

buffer. Will be overwritten with the length of the actual data.

IETF RFC 4704 will be copied to.

E\_NOT\_OK: The request has not been accepted

Qualified Domain Name (FQDN) according to IETF RFC 4702/

4 *Parameters (inout)* length As input parameter, contains the length of the provided data

*Parameters (out)* data Pointer to provided memory buffer the hostname, i.e. the Fully

*Description* By this API service an upper layer of the SoAd can read the currently configured hostname, i.e. FQDN option in the DHCP submodule of the TCP/IP stack.

**[SWS\_SoAd\_00701]** dIf development error detection is enabled: [SoAd\\_Read-](#page-77-3)[DhcpHostNameOption](#page-77-3)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_ReadDhcpHostNameOption](#page-77-3)() shall raise the devel-

**[SWS\_SoAd\_00702]** dIf development error detection is enabled: [SoAd\\_Read-](#page-77-3)[DhcpHostNameOption](#page-77-3)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_ReadDhcpHostNameOption](#page-77-3)() shall raise the development error

**[SWS\_SoAd\_00703]** dThe service [SoAd\\_ReadDhcpHostNameOption](#page-77-3)() shall forward the call to TcpIp\_DhcpReadOption() with the parameter Option set to the option code 81 according to IETF RFC 4702 [\[9\]](#page-12-11), if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType TCPIP\_AF\_INET.c

**[SWS\_SoAd\_00704]** dThe service [SoAd\\_ReadDhcpHostNameOption](#page-77-3)() shall forward the call to TcpIp\_DhcpV6ReadOption() with the parameter Option set to the option code 39 according to IETF RFC 4704 [\[10\]](#page-12-12), if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType

79 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Available via* SoAd.h

opment error SOAD\_E\_UNINIT.c

SOAD\_E\_INV\_ARG.c

TCPIP\_AF\_INET6.c

c

<span id="page-79-0"></span>**8.3.4.19 SoAd\_WriteDhcpHostNameOption**

*Service Name* SoAd\_WriteDhcpHostNameOption

)

*Service ID [hex]* 0x1B *Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

SOAD\_E\_INV\_ARG.c

velopment error SOAD\_E\_UNINIT.c

*Parameters (in)*

*Syntax* Std\_ReturnType SoAd\_WriteDhcpHostNameOption ( [SoAd\\_SoConIdType](#page-53-5) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

DHCP submodule of the TCP/IP stack.

length Length of hostname to be set.

*Description* By this API service an upper layer of the SoAd can set the hostname, i.e. FQDN option in the

**[SWS\_SoAd\_00705]** dIf development error detection is enabled: [SoAd\\_WriteD](#page-79-1)[hcpHostNameOption](#page-79-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_WriteDhcpHostNameOption](#page-79-1)() shall raise the de-

**[SWS\_SoAd\_00706]** dIf development error detection is enabled: [SoAd\\_WriteD](#page-79-1)[hcpHostNameOption](#page-79-1)() shall check parameter SoConId for being valid. If the check fails, [SoAd\\_WriteDhcpHostNameOption](#page-79-1)() shall raise the development error

**[SWS\_SoAd\_00707]** dThe service [SoAd\\_WriteDhcpHostNameOption](#page-79-1)() shall forward the call to TcpIp\_DhcpWriteOption() with the parameter Option set to the option code 81 according to IETF RFC 4702 [\[9\]](#page-12-11), if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType TCPIP\_AF\_INET.c

**[SWS\_SoAd\_00708]** dThe service [SoAd\\_WriteDhcpHostNameOption](#page-79-1)() shall forward the call to TcpIp\_DhcpV6WriteOption() with the parameter Option set to the option code 39 according to IETF RFC 4704 [\[10\]](#page-12-12), if the socket connection

80 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-79-1"></span>uint8 length, const uint8\* data

d

c

**[SWS\_SoAd\_00679] Definition of API function SoAd\_WriteDhcpHostNameOption**

SoConId socket connection index specifying the socket connection for which the hostname shall be changed

data Pointer to memory containing the hostname, i.e. the Fully

IETF RFC 4704.

Qualified Domain Name (FQDN) according to IETF RFC 4702/

E\_NOT\_OK: The request has not been accepted

identified by SoConId is related to a local address of the TcpIp\_DomainType

**[SWS\_SoAd\_00010] Definition of API function SoAd\_GetAndResetMeasurement**

<span id="page-80-3"></span>Flag to trigger a reset of the measurement data

[SoAd\\_MeasurementIdxType](#page-54-3) MeasurementIdx,

*Parameters (out)* MeasurementDataPtr Reference to data buffer, where to copy measurement data

dThe function [SoAd\\_GetAndResetMeasurementData](#page-80-3)() shall be pre compile time configurable On/Off by the configuration parameter: [SoAdGetAndResetMeasure-](#page-118-0)

d[SoAd\\_GetAndResetMeasurementData](#page-80-3)() shall return measurement data for se-

81 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Description* Allows to read and reset detailed measurement data for diagnostic purposes. Get all

E\_NOT\_OK: failed

MeasurementIdx's at once is not supported. SOAD\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for MeasurementDataPtr in this

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

TCPIP\_AF\_INET6.c

**Data** d

c

<span id="page-80-0"></span>**8.3.4.20 SoAd\_GetAndResetMeasurementData**

*Service Name* SoAd\_GetAndResetMeasurementData

)

*Service ID [hex]* 0x45

*Parameters (inout)* None

*Available via* SoAd.h

<span id="page-80-2"></span>**[SWS\_SoAd\_00757]**

[mentDataApi](#page-118-0).c

<span id="page-80-1"></span>**[SWS\_SoAd\_00748]**

lected measurement index.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SoAd\_GetAndResetMeasurementData (

*Parameters (in)* MeasurementIdx Data index of measurement data

MeasurementReset

*Return value* Std\_ReturnType E\_OK: successful

Needed

case.

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

<span id="page-81-0"></span>**[SWS\_SoAd\_00749]**

<span id="page-81-1"></span>**[SWS\_SoAd\_00750]**

<span id="page-81-2"></span>**[SWS\_SoAd\_00751]**

<span id="page-81-3"></span>**[SWS\_SoAd\_00752]**

<span id="page-81-4"></span>**[SWS\_SoAd\_00753]**

SOAD\_MEAS\_ALL.c

<span id="page-81-5"></span>**[SWS\_SoAd\_00754]**

<span id="page-81-6"></span>**[SWS\_SoAd\_00755]**

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

measurement index is not supported.c

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

measurement data has been read.c

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

dAll measurement data which counts data shall not overrun.c

to NULL\_PTR. In this case the measurement data shall not be copied.c

dFor measurement index SOAD\_MEAS\_DROP\_TCP [SoAd\\_GetAndResetMeasure-](#page-80-3)

dFor measurement index SOAD\_MEAS\_DROP\_UDP [SoAd\\_GetAndResetMeasure-](#page-80-3)

d[SoAd\\_GetAndResetMeasurementData](#page-80-3)() shall return E\_NOT\_OK if the requested

d[SoAd\\_GetAndResetMeasurementData](#page-80-3)() shall additionally reset the measurement data to 0 if the MeasurementResetNeeded is true. The reset shall be applied after

d[SoAd\\_GetAndResetMeasurementData](#page-80-3)() shall reset all existing measurement data to 0, if MeasurementResetNeeded is true and measurement index is set to

d[SoAd\\_GetAndResetMeasurementData](#page-80-3)() shall accept MeasurementDataPtr set

82 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[mentData](#page-80-3)() shall return the number of dropped TCP-Port PDUs.c

[mentData](#page-80-3)() shall return the number of dropped UDP-Port PDUs.c

<span id="page-82-3"></span>**[SWS\_SoAd\_00756]**

SOAD\_E\_UNINIT.c

*Upstream requirements:* [SRS\\_Eth\\_00131](#page-16-6)

<span id="page-82-1"></span>**8.3.4.21 SoAd\_IsConnectionReady**

*Service Name* SoAd\_IsConnectionReady

)

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

<span id="page-82-2"></span>**8.4 Callback notifications**

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* TcpIp\_ReturnType SoAd\_IsConnectionReady (

<span id="page-82-0"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId,

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

secured connection is already established.

function shall raise the development error SOAD\_E\_INV\_ARG.c

dIf development error detection is enabled: [SoAd\\_GetAndResetMeasurement-](#page-80-3)[Data](#page-80-3)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_GetAndResetMeasurementData](#page-80-3)() shall raise the development error

**[SWS\_SoAd\_91011] Definition of API function SoAd\_IsConnectionReady** d

const TcpIp\_SockAddrType\* RemoteAddrPtr

*Return value* TcpIp\_ReturnType TCPIP\_E\_OK - Connection is ready for communication.

*Description* API allows to check if a communication over this socket connection is possible for a dedicated

**[SWS\_SoAd\_00770]** dIf development error detection is enabled: [SoAd\\_IsConnec](#page-82-0)[tionReady](#page-82-0)() shall check parameter SoConId for being valid. If the check fails, the

In AUTOSAR, the functions a module provides to layers which are placed below the module in the AUTOSAR software layer model, are called 'call-back functions'. Generally, a software entity A (SoAd), which, in order to be informed about some event C

83 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

request.

address and port.

SoConId Socket connection index specifying the socket connection for the

TCPIP\_E\_NOT\_OK - Request was rejected.

remote address. It includes that the socket connection is bound to a socket, a physical address is available for the requested remote address and if a security association is configured that a

TCPIP\_E\_PENDING - Connection establishment in progress.

RemoteAddrPtr Pointer to the structure containing the requested remote IP

in software entity B (TCP/IP stack), is registered as interested in event C at software entity B by calling a register mechanism B provides, and is called by entity B if event C occurs. In AUTOSAR the Call-back is usually implicitly registered by configuration.

The following services of the SoAd are called by the TCP/IP Stack.

**[SWS\_SoAd\_00097] Definition of API function SoAd\_RxIndication** d

<span id="page-83-1"></span>TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

const uint8\* BufPtr, uint16 Length

const TcpIp\_SockAddrType\* RemoteAddrPtr,

BufPtr Pointer to the received data.

*Description* The TCP/IP stack calls this primitive after the reception of data on a socket. The socket

**[SWS\_SoAd\_00264]** dIf development error detection is enabled: [SoAd\\_RxIndica](#page-83-1)[tion](#page-83-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_RxIndication](#page-83-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00267]** dIf development error detection is enabled: [SoAd\\_RxIndica](#page-83-1)[tion](#page-83-1)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-83-1)

**[SWS\_SoAd\_00268]** dIf development error detection is enabled: [SoAd\\_RxIndica](#page-83-1)[tion](#page-83-1)() shall check parameter RemoteAddrPtr for being valid. If the check fails,

84 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[RxIndication](#page-83-1)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c

[SoAd\\_RxIndication](#page-83-1)() shall raise the development error SOAD\_E\_INV\_ARG.c

SocketId Socket identifier of the related local socket resource.

RemoteAddrPtr Pointer to memory containing IP address and port of the remote host which sent the data.

Length Data length of the received TCP segment or UDP datagram.

identifier along with configuration information determines which module is to be called.

<span id="page-83-0"></span>**8.4.1 SoAd\_RxIndication**

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* SoAd\_RxIndication

*Syntax* void SoAd\_RxIndication (

)

<span id="page-84-0"></span>**8.4.2 SoAd\_CopyTxData**

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Available via* SoAd.h

c

*Sync/Async* Synchronous

*Service Name* SoAd\_CopyTxData

)

*Syntax* BufReq\_ReturnType SoAd\_CopyTxData (

Ip\_Transmit().

uint8\* BufPtr, uint16 BufLength

**[SWS\_SoAd\_00523] Definition of API function SoAd\_CopyTxData** d

<span id="page-84-1"></span>TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (out)* BufPtr Pointer to buffer for transmission data.

*Parameters (in)* SocketId Socket identifier of the related local socket resource. BufLength Length of provided data buffer.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

*Description* This service requests to copy data for transmission to the buffer indicated. This call is triggered

**[SWS\_SoAd\_00632]** dIf development error detection is enabled: [SoAd\\_CopyTx-](#page-84-1)[Data](#page-84-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_CopyTxData](#page-84-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00633]** dIf development error detection is enabled: [SoAd\\_CopyTx-](#page-84-1)[Data](#page-84-1)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-84-1)

85 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[CopyTxData](#page-84-1)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c

completely as requested.

by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData() may happen in the context of Tcp

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might

either close the socket or retry the transmit request)

<span id="page-85-0"></span>**8.4.3 SoAd\_TxConfirmation**

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

c

*Sync/Async* Synchronous

*Service Name* SoAd\_TxConfirmation

*Syntax* void SoAd\_TxConfirmation (

confirmed.

)

uint16 Length

**[SWS\_SoAd\_00098] Definition of API function SoAd\_TxConfirmation** d

<span id="page-85-1"></span>TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

Length Number of transmitted data bytes.

*Description* The TCP/IP stack calls this function after the data has been acknowledged by the peer for TCP.

**[SWS\_SoAd\_00269]** dIf development error detection is enabled: [SoAd\\_TxConfir](#page-85-1)[mation](#page-85-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_TxConfirmation](#page-85-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00270]** dIf development error detection is enabled: [SoAd\\_TxConfir](#page-85-1)[mation](#page-85-1)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-85-1) [TxConfirmation](#page-85-1)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c

**[SWS\_SoAd\_00271]** dIf development error detection is enabled: [SoAd\\_TxConfir](#page-85-1)[mation](#page-85-1)() shall check parameter Length for being valid. If the check fails, [SoAd\\_Tx-](#page-85-1)

86 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[Confirmation](#page-85-1)() shall raise the development error SOAD\_E\_INV\_ARG.c

Caveats: The upper layer might not be able to determine exactly which data bytes have been

<span id="page-86-0"></span>**8.4.4 SoAd\_TcpAccepted**

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* SoAd.h

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* SoAd\_TcpAccepted

)

*Syntax* Std\_ReturnType SoAd\_TcpAccepted (

*Return value* Std\_ReturnType Result of operation

**[SWS\_SoAd\_00099] Definition of callback function SoAd\_TcpAccepted** d

TcpIp\_SocketIdType SocketIdConnected, const TcpIp\_SockAddrType\* RemoteAddrPtr

RemoteAddrPtr IP address and port of the remote host.

*Description* This service gets called if the stack put a socket into the listen mode before (as server) and a

**[SWS\_SoAd\_00272]** dIf development error detection is enabled: [SoAd\\_TcpAc](#page-86-1)[cepted](#page-86-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_TcpAccepted](#page-86-1)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00273]** dIf development error detection is enabled: [SoAd\\_TcpAc](#page-86-1)[cepted](#page-86-1)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-86-1)

87 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[TcpAccepted](#page-86-1)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c

SocketId Socket identifier of the related local socket resource which has been used at TcpIp\_Bind() SocketIdConnected Socket identifier of the local socket resource used for the established connection.

stack shall close the connection.

peer connected to it (as client). In detail: The TCP/IP stack calls this function after a socket was set into the listen state with TcpIp\_TcpListen() and a TCP connection is requested by the peer.

E\_OK upper layer accepts the established connection

E\_NOT\_OK upper layer refuses the established connection, TcpIp

<span id="page-86-1"></span>TcpIp\_SocketIdType SocketId,

<span id="page-87-1"></span>**8.4.5 SoAd\_TcpConnected**

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

<span id="page-87-2"></span>**8.4.6 SoAd\_TcpIpEvent**

*Service ID [hex]* 0x17

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* SoAd\_TcpIpEvent

*Syntax* void SoAd\_TcpIpEvent (

)

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* SoAd\_TcpConnected

*Syntax* void SoAd\_TcpConnected (

)

**[SWS\_SoAd\_00100] Definition of callback function SoAd\_TcpConnected** d

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Description* This service gets called if the stack initiated a TCP connection before (as client) and the peer

**[SWS\_SoAd\_00274]** dIf development error detection is enabled: [SoAd\\_TcpCon](#page-87-3)[nected](#page-87-3)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_TcpConnected](#page-87-3)() shall raise the development error SOAD\_E\_UNINIT.c

**[SWS\_SoAd\_00275]** dIf development error detection is enabled: [SoAd\\_TcpCon](#page-87-3)[nected](#page-87-3)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_-](#page-87-3)

5

88 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[TcpConnected](#page-87-3)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c

**[SWS\_SoAd\_00146] Definition of callback function SoAd\_TcpIpEvent** d

<span id="page-87-0"></span>TcpIp\_SocketIdType SocketId, TcpIp\_EventType Event

(the server) acknowledged the connection set up. In detail: The TCP/IP stack calls this function after a socket was requested to connect with TcpIp\_TcpConnect() and a TCP connection is confirmed by the peer. The parameter value of SocketId equals the SocketId value of the

<span id="page-87-3"></span>TcpIp\_SocketIdType SocketId

preceeding TcpIp\_TcpConnect() call.

4

*Description* This service gets called if the stack encounters a condition described by the values in Event.

**[SWS\_SoAd\_00276]** dIf development error detection is enabled: [SoAd\\_-](#page-87-0) [TcpIpEvent](#page-87-0)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_TcpIpEvent](#page-87-0)() shall raise the development error

**[SWS\_SoAd\_00277]** dIf development error detection is enabled: [SoAd\\_-](#page-87-0) [TcpIpEvent](#page-87-0)() shall check parameter SocketId for being valid. If the check fails, [SoAd\\_TcpIpEvent](#page-87-0)() shall raise the development error SOAD\_E\_INV\_SOCKETID.c

**[SWS\_SoAd\_00278]** dIf development error detection is enabled: [SoAd\\_-](#page-87-0) [TcpIpEvent](#page-87-0)() shall check parameter Event for being valid. If the check fails, [SoAd\\_-](#page-87-0)

**[SWS\_SoAd\_00209] Definition of callback function SoAd\_LocalIpAddrAssign-**

IpAddrId IP address Identifier, representing an IP address specified in the

controller 0).

State state of IP address assignment

5

89 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-88-1"></span>TcpIp module configuraiton (e.g. static IPv4 address on EthIf

[TcpIpEvent](#page-87-0)() shall raise the development error SOAD\_E\_INV\_ARG.c

TcpIp\_LocalAddrIdType IpAddrId, TcpIp\_IpAddrStateType State

<span id="page-88-0"></span>**8.4.7 SoAd\_LocalIpAddrAssignmentChg**

*Service Name* SoAd\_LocalIpAddrAssignmentChg

)

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void SoAd\_LocalIpAddrAssignmentChg (

encountered.

Event This parameter contains a description of the event just

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.c

**mentChg** d

*Parameters (in)*

c

4

**[SWS\_SoAd\_00279]** dIf development error detection is enabled: [SoAd\\_LocalIpAd](#page-88-1)[drAssignmentChg](#page-88-1)() shall check that the service [SoAd\\_Init](#page-55-4)() was previously called. If the check fails, [SoAd\\_LocalIpAddrAssignmentChg](#page-88-1)() shall raise the development

**[SWS\_SoAd\_00729]** dIf [SoAd\\_LocalIpAddrAssignmentChg](#page-88-1)() is called with the parameter IpAddrId set to a local address which is not referenced by any [SoAd-](#page-127-0)[SocketConnectionGroup](#page-127-0), SoAd shall ignore the notification and return without any

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral [\[2\]](#page-12-4).

**[SWS\_SoAd\_00121] Definition of scheduled function SoAd\_MainFunction** d

90 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

*Description* This service gets called by the TCP/IP stack if an IP address assignment changes (i.e. new address assigned or assigned address becomes invalid).

*Return value* None

*Available via* SoAd.h

error SOAD\_E\_UNINIT.c

<span id="page-89-0"></span>**8.5 Scheduled functions**

<span id="page-89-1"></span>**8.5.1 Terms and definitions**

<span id="page-89-2"></span>**8.5.2 SoAd\_MainFunction**

*Service ID [hex]* 0x19

c

*Available via* SchM\_SoAd.h

<span id="page-89-3"></span>*Service Name* SoAd\_MainFunction

*Syntax* void SoAd\_MainFunction ( void )

*Description* Schedules the Socket Adaptor. (Entry point for scheduling)

further action.c

c

been configured then this callout shall be called.

allocate a new socket. Note: Each accepted incoming TCP connection also allocates a socket

bind a UDP or TCP socket to a local resource.

change a parameter of a socket. E.g. the Nagle algorithm may be controlled by this API.

close the socket and release all related resources.

EthIf controller implicitly specified via LocalAddrId.

address translation table specified by CtrlIdx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the specified IP address is initiated on the local network.

AddrId, the netmask and default router

**[SWS\_SoAd\_00131]** dThe main function for scheduling the SoAd (Entry point for scheduling) shall be called by the Schedule Manager according to the configured call

**[SWS\_SoAd\_00176]** dThe call period of the [SoAd\\_MainFunction](#page-89-3)() shall be deter-

In this chapter all interfaces required by the SoAd from other modules are listed.

This chapter defines all interfaces which are required by the SoAd to fulfill the core

<span id="page-90-2"></span>**[SWS\_SoAd\_00504] Definition of mandatory interfaces required by module So**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

TcpIp\_<Up>GetSocket TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_Bind TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_ChangeParameter TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_Close TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_GetCtrlIdx TcpIp.h TcpIp\_GetCtrlIdx returns the index of the controller

TcpIp\_GetIpAddr TcpIp.h Obtains the local IP address actually used by Local

TcpIp\_GetPhysAddr TcpIp.h Obtains the physical source address used by the

TcpIp\_GetRemotePhysAddr TcpIp.h TcpIp\_GetRemotePhysAddr queries the IP/physical

5

91 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

resource.

related to LocalAddrId.

mined by configuration parameter [SoAdMainFunctionPeriod](#page-118-1).c

*API Function Header File Description*

period.c

**Ad** d

<span id="page-90-0"></span>**8.6 Expected interfaces**

<span id="page-90-1"></span>**8.6.1 Mandatory interfaces**

functionality of the SoAd module.

socket is possible for a dedicated remote address. It includes that the socket is bound, a physical address is available for the requested remote address and if a security association is configured that a secured connection is already established.

for the IP address specified by LocalAddrId shall be

for the IP address specified by LocalAddrId shall be

establish a TCP connection to the configured peer.

listen on the TCP socket specified by the socket

to a remote node. The transmission of the data is

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive window) and configuration parameter (e.g. Nagle algorithm) .

node. The transmission of the data is immediately performed with this function call by forwarding it to

confirmed to the TCP/IP stack.

security events to the IdsM. **Tags:** atp.Status=obsolete

change the TcpIp state of the communication network identified by EthIf controller index.

4

TcpIp\_IsConnectionReady TcpIp.h API allows to check if a communication over this

TcpIp\_ReleaseIpAddrAssignment TcpIp.h By this API service the local IP address assignment

TcpIp\_RequestComMode TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_RequestIpAddrAssignment TcpIp.h By this API service the local IP address assignment

TcpIp\_TcpConnect TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_TcpListen TcpIp.h By this API service the TCP/IP stack is requested to

TcpIp\_TcpReceived TcpIp.h By this API service the reception of socket data is

TcpIp\_TcpTransmit TcpIp.h This service requests transmission of data via TCP

TcpIp\_UdpTransmit TcpIp.h This service transmits data via UDP to a remote

This chapter defines all interfaces which are required by the SoAd to fulfill an optional

<span id="page-91-1"></span>**[SWS\_SoAd\_00692] Definition of optional interfaces requested by module SoAd**

5

92 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

Det\_ReportError Det.h Service to report development errors. IdsM\_SetSecurityEvent (obsolete) IdsM.h This API is the application interface to report

*API Function Header File Description*

c

d

<span id="page-91-0"></span>**8.6.2 Optional interfaces**

functionality of the SoAd module.

released.

initiated.

identifier.

decoupled.

EthIf.

*API Function Header File Description*

security events with context data to the IdsM.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

be able to trigger the ACL policy check or explicitly grant access on the received Method call request

DHCP option data identified by parameter option for

DHCPv6 option data identified by parameter option

DHCPv6 option data identified by parameter option.

DHCP option data identified by parameter option.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

4

PduR\_SoAdTpCopyRxData PduR\_SoAd.h This function is called to provide the received data of

PduR\_SoAdTpCopyTxData PduR\_SoAd.h This function is called to acquire the transmit data of

TcpIp\_DhcpReadOption TcpIp.h By this API service the TCP/IP stack retrieves

TcpIp\_DhcpV6ReadOption TcpIp.h By this API service the TCP/IP stack retrieves

TcpIp\_DhcpV6WriteOption TcpIp.h By this API service the TCP/IP stack writes the

TcpIp\_DhcpWriteOption TcpIp.h By this API service the TCP/IP stack writes the

In this chapter all interfaces are listed where the target function could be configured. The target function is a call-back function implemented by an upper layer module. The function names contain a tag <Up> that is replaced with the module name abbreviation of the concrete upper layer module and two configurable infix [SoAd] and [If] or [Tp].

**[SWS\_SoAd\_00538]** dFor each configurable interface SoAd shall determine the function name by replacing the tag <Up> with the module name abbreviation of the related upper layer module (as specified in the SoAdBSWModules container using the SoAd-BswModuleRef reference parameter) and using the two infix according to the configu-

The ServiceID of the functions defined in this chapter are specified at the upper layer

93 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

ration parameters SoAdUseCallerInfix and SoAdUseTypeInfix.c

IdsM.h This API is the application interface to report

availableDataPtr.

Sd.h Callback function, which will be provided to SoAd to

**Tags:** atp.Status=draft

already received DHCP options.

for already received DHCPv6 options.

**Tags:** atp.Status=obsolete

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

Sd\_RequestRoutingGroupEnable

<span id="page-92-0"></span>**8.6.3 Configurable interfaces**

module implementing the functions.

(draft)

c

Data (obsolete)

<span id="page-93-0"></span>**8.6.3.1 <Up>\_[SoAd][If]RxIndication**

*Service Name* <Up>\_[SoAd][If]RxIndication

)

<span id="page-93-1"></span>**8.6.3.2 <Up>\_[SoAd][If]TriggerTransmit**

*Service Name* <Up>\_[SoAd][If]TriggerTransmit

)

*Sync/Async* Synchronous

*Parameters (out)* None

*Syntax* Std\_ReturnType <Up>\_[SoAd][If]TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. 5

94 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

data in SduLength.

number of copied bytes.

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void <Up>\_[SoAd][If]RxIndication (

<span id="page-93-3"></span>PduIdType RxPduId,

*Parameters (in)* RxPduId ID of the received PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_SoAd\_00663] Definition of configurable interface <Up>\_[SoAd][If]Trigger**

**cation** d

c

**Transmit** d

**[SWS\_SoAd\_00106] Definition of configurable interface <Up>\_[SoAd][If]RxIndi-**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-93-2"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

**[SWS\_SoAd\_00107] Definition of configurable interface <Up>\_[SoAd][If]TxCon-**

*Available via* <none>

<span id="page-94-0"></span>**8.6.3.3 <Up>\_[SoAd][If]TxConfirmation**

*Service Name* <Up>\_[SoAd][If]TxConfirmation

)

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void <Up>\_[SoAd][If]TxConfirmation (

<span id="page-94-1"></span>PduIdType TxPduId, Std\_ReturnType result

failure to transmit a PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

c

c

**firmation** d

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

95 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

<span id="page-95-0"></span>**8.6.3.4 <Up>\_[SoAd][Tp]StartOfReception**

*Service Name* <Up>\_[SoAd][Tp]StartOfReception

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* <none>

c

**Reception** d

*Parameters (in)*

**[SWS\_SoAd\_00138] Definition of configurable interface <Up>\_[SoAd][Tp]StartOf**

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

96 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

*Syntax* BufReq\_ReturnType <Up>\_[SoAd][Tp]StartOfReception (

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

<span id="page-95-1"></span>PduIdType id,

Length equal to 0.

<span id="page-96-1"></span>**8.6.3.5 <Up>\_[SoAd][Tp]CopyRxData**

*Service Name* <Up>\_[SoAd][Tp]CopyRxData

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* <none>

<span id="page-96-2"></span>**8.6.3.6 <Up>\_[SoAd][Tp]RxIndication**

*Service Name* <Up>\_[SoAd][Tp]RxIndication

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <Up>\_[SoAd][Tp]RxIndication ( PduIdType id,

<span id="page-96-0"></span>Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

c

**cation** d

*Syntax* BufReq\_ReturnType <Up>\_[SoAd][Tp]CopyRxData ( PduIdType id,

> <span id="page-96-3"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-96-4"></span>**[SWS\_SoAd\_00180] Definition of configurable interface <Up>\_[SoAd][Tp]RxIndi-**

**RxData** d

**[SWS\_SoAd\_00139] Definition of configurable interface <Up>\_[SoAd][Tp]Copy**

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

5

97 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

4

**[SWS\_SoAd\_00137] Definition of configurable interface <Up>\_[SoAd][Tp]Copy**

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

5

98 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

transmission was successful or not.

*Syntax* BufReq\_ReturnType <Up>\_[SoAd][Tp]CopyTxData ( PduIdType id,

> <span id="page-97-1"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Available via* <none>

<span id="page-97-0"></span>**8.6.3.7 <Up>\_[SoAd][Tp]CopyTxData**

*Service Name* <Up>\_[SoAd][Tp]CopyTxData

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

c

**TxData** d

*Parameters (in)*

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

<span id="page-98-2"></span>**[SWS\_SoAd\_00181] Definition of configurable interface <Up>\_[SoAd][Tp]TxCon-**

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

<span id="page-98-0"></span>the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

99 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

whether the transmission was successful or not.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Available via* <none>

<span id="page-98-1"></span>**8.6.3.8 <Up>\_[SoAd][Tp]TxConfirmation**

*Service Name* <Up>\_[SoAd][Tp]TxConfirmation

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void <Up>\_[SoAd][Tp]TxConfirmation ( PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

c

c

**firmation** d

<span id="page-99-0"></span>**8.6.3.9 <Up>\_SoConModeChg**

*Service Name* <Up>\_SoConModeChg

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Parameters (in)*

**signmentChg** d

*Parameters (in)*

c

c

*Syntax* void <Up>\_SoConModeChg (

)

<span id="page-99-1"></span>**8.6.3.10 <Up>\_LocalIpAddrAssignmentChg**

*Service Name* <Up>\_LocalIpAddrAssignmentChg

)

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void <Up>\_LocalIpAddrAssignmentChg (

<span id="page-99-3"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId, TcpIp\_IpAddrStateType State

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

**[SWS\_SoAd\_00514] Definition of configurable interface <Up>\_SoConModeChg** d

mode change.

Mode new socket connection mode

*Description* Notification about a SoAd socket connection state change, e.g. socket connection gets online

**[SWS\_SoAd\_00513] Definition of configurable interface <Up>\_LocalIpAddrAs-**

State state of IP address assignment

*Description* This function gets called by the SoAd if an IP address assignment related to a socket

100 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoConId socket connection index specifying the socket connection with the

SoConId socket connection index specifying the socket connection where the IP address assigment has changed

connection changes (i.e. new address assigned or assigned address becomes invalid).

<span id="page-99-2"></span>[SoAd\\_SoConIdType](#page-53-5) SoConId, [SoAd\\_SoConModeType](#page-53-6) Mode

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

SoAd\_LocalIpAddrAssignmentChg(TcpIp\_LocalAddrIdType,

<span id="page-100-0"></span>**9 Sequence diagrams and Transition Tables**

«module» :SoAd

-

 -- -

**Figure 9.1: SoAd Address Assignment**

101 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

 -

 
-

 

TcpIp\_IpAddrStateType)

<span id="page-100-1"></span>**9.1 Address - Assignment**

TcpIp\_IpAddrStateType)

<Up>\_LocalIpAddrAssignmentChg(SoAd\_SoConIdType,

:UpperLayer of SoAd

AUTOSAR CP R24-11

«module» :TcpIp

«module» :TcpIp

<span id="page-101-0"></span>**9.2 Socket Connection Setup - UDP**

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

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

opt (NOT UdpListenOnly) AND (wildcard remote address set)

SoAd\_SoConModeType)

 

 

PduLengthType\*)

SoAd\_SoConModeType)

opt (PDU header mode disabled) AND (upper Layer TP API)

<Up>\_SoConModeChg(SoAd\_SoConIdType,

alt UdpListenOnly OR non-wildcard remote address set

-

-

**Figure 9.2: SoAd Socket Connection Setup for UDP**

102 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

-

-

-

\$ %-

-

!"#

&

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType\*, uint8\*, uint16)

-

«module» :SoAd

-

opt SoCon to open (request via API OR automatic) AND local IP address assigned AND (remote address set OR UdpListenOnly)

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SocketIdType\*\*)

SoAd\_MainFunction()

-

 

 

<span id="page-102-0"></span>**9.3 Socket Connection Setup - TCP**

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

**Figure 9.3: SoAd Socket Connection Setup for TCP Part 1**

103 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAd\_MainFunction()

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_TcpListen(Std\_ReturnType,

const TcpIp\_SockAddrType\*)

TcpIp\_SocketIdType\*\*)

TcpIp\_TcpConnect(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

AUTOSAR CP R24-11

«module» :TcpIp

«module» :SoAd

-

**Figure 9.4: SoAd Socket Connection Setup for TCP Part 2**

104 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

- --

%-

& -

%-

!"# \$

!"# \$

SoAd\_TcpConnected(TcpIp\_SocketIdType)

SoAd\_TcpAccepted(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_SocketIdType, TcpIp\_SockAddrType\*)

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

<Up>\_SoConModeChg(SoAd\_SoConIdType,

AUTOSAR CP R24-11

«module» :TcpIp

«module» :TcpIp

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType, uint8\*, uint16)

<span id="page-104-0"></span>**9.4 Reception - Upper Layer If API**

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

**Figure 9.5: Reception for Upper Layer If API**

105 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

«module» :UpperLayer ("IF") of SoAd

«module» :SoAd

«module» :TcpIp

<span id="page-105-0"></span>**9.5 Reception - Upper Layer TP API**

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

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, PduInfoType\*, PduLengthType,

<Up>\_[SoAd][Tp]RxIndication(PduIdType,

-

 

 

 !-

"\$  &'

 %!-

"# \$ #

 

**Figure 9.6: Reception for Upper Layer TP API Part 1**

106 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

 

opt TCP socket connection AND (data delivered to UL OR PduHeader processed)

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

 

 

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

**Figure 9.7: Reception for Upper Layer TP API Part 2**

107 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

 

<span id="page-107-0"></span>**9.6 Transmission - Upper Layer If API - TCP**

SoAd\_IfTransmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

«module» :SoAd

loop until all Tx PDU data has been copied to TCP/IP buffer(s)

 

!"# - 

  opt PDU header option enabled AND PDU Header not fully written

uint32, boolean)

 

**Figure 9.8: Transmission for Upper Layer If API over TCP**

108 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

«module» :UpperLayer ("IF") of SoAd

opt all data of PDU confirmed

<Up>\_[SoAd][If]TxConfirmation(PduIdType, Std\_ReturnType)

opt TCP ACK received

«module» :TcpIp

<span id="page-108-0"></span>**9.7 Transmission - Upper Layer If API - UDP**

SoAd\_IfTransmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

«module» :SoAd

loop until all Tx PDU data has been copied to TCP/IP buffer(s)

 - -

 -

SoAd\_MainFunction()

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

TcpIp\_UdpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*, const TcpIp\_SockAddrType\*, uint16)

-

 -

 -

 !-

**Figure 9.9: Transmission for Upper Layer If API over UDP**

109 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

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

<span id="page-109-0"></span>**9.8 Transmission - Upper Layer TP API**

«module» :SoAd

-

opt PDU header option enabled AND PDU Header not fully written

 #\$ %-&- '- ( -

"-

!
-

SoAd\_MainFunction()

TcpIp\_[ Tcp | Udp ]Transmit( ... )

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

 )

opt TCP

opt UDP

SoAd\_TxConfirmation(TcpIp\_SocketIdType,

uint16)

**Figure 9.10: Transmission for Upper Layer TP API**

110 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

-!
--

«module» :UpperLayer ("TP") of SoAd

loop until all data is transmitted

-

 & \*\$+, 

opt UDP OR (TCP AND ImmediateTpTxConfirmation)

NotifResultType)

 - --

SoAd\_TpTransmit(Std\_ReturnType, PduIdType,

<Up>\_[SoAd][Tp]CopyTxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, RetryInfoType\*, PduLengthType\*\*)

const PduInfoType\*)

loop until all available Tx data has been copied to TCP/IP buffer(s)

<Up>\_[SoAd][Tp]CopyTxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, RetryInfoType\*, PduLengthType\*\*)

> -

<Up>\_[SoAd][Tp]TxConfirmation(PduIdType,

opt TCP ACK received OR (UDP, whole PDU has been copied to TcpIp Tx Buffer)

opt (TCP AND ImmediateTpTxConfirmation) AND (all data of PDU confirmed)

<Up>\_[SoAd][Tp]TxConfirmation(PduIdType,

NotifResultType)

<span id="page-110-0"></span>**10 Configuration specification**

<span id="page-110-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[2\]](#page-12-4).

instances of the UdpNm.

[SoAdMainFunctionPeriod](#page-118-1).c

<span id="page-110-4"></span>**Module Name** SoAd

**Post-Build Variant Support** true

module.c

<span id="page-110-3"></span>**10.2.1 SoAd**

SoAd.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-110-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-110-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters are divided into parameters used to enable features, parameters affecting all instances of the UdpNm and parameters affecting the respective

**[SWS\_SoAd\_00001]** dAll configuration items shall be located outside the kernel of the

**[SWS\_SoAd\_00208]** dAll timing parameters given as EcucFloatParamDef in unit seconds in the configuration, shall be converted to integer multiples of the parameter

intend to leave Chapter [10.1](#page-110-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-165-0) specifies published information of the module SoAd.

<span id="page-110-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_SoAd\_00001] Definition of EcucModuleDef SoAd** d

**Description** Configuration of the SoAd (Socket Adaptor) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

111 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

SoAd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-111-0"></span>**10.2.2 SoAdBswModules**

**Container Name** SoAdBswModules

**Parent Container** [SoAd](#page-110-4)

**Configuration Parameters**

**Included Parameters**

**ules** d

[SoAdBswModules](#page-111-1) 0..\* Each container describes a specific BSW module that the SoAd

[SoAdConfig](#page-125-1) 1 This container contains the configuration parameters and sub

[SoAdGeneral](#page-116-1) 1 This container contains all global configuration parameters of So Ad.

+container

+container

<span id="page-111-1"></span>**Figure 10.1: SoAd container**

**[ECUC\_SoAd\_00102] Definition of EcucParamConfContainerDef SoAdBswMod-**

**Description** Each container describes a specific BSW module that the SoAd shall interface to.

112 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Parameter Name Multiplicity ECUC ID**

[SoAdIf](#page-112-0) 1 [\[ECUC\\_SoAd\\_00104\]](#page-112-1) [SoAdIfTriggerTransmit](#page-112-2) 1 [\[ECUC\\_SoAd\\_00145\]](#page-112-3) [SoAdIfTxConfirmation](#page-112-4) 1 [\[ECUC\\_SoAd\\_00106\]](#page-112-5) [SoAdLocalIpAddrAssigmentChg](#page-113-0) 1 [\[ECUC\\_SoAd\\_00143\]](#page-113-1) [SoAdSoConModeChg](#page-113-2) 1 [\[ECUC\\_SoAd\\_00107\]](#page-113-3) [SoAdTp](#page-114-0) 1 [\[ECUC\\_SoAd\\_00105\]](#page-114-1) [SoAdUseCallerInfix](#page-114-2) 1 [\[ECUC\\_SoAd\\_00128\]](#page-114-3) [SoAdUseTypeInfix](#page-114-4) 1 [\[ECUC\\_SoAd\\_00129\]](#page-114-5) [SoAdBswModuleRef](#page-115-0) 1 [\[ECUC\\_SoAd\\_00124\]](#page-115-1)

shall interface to.

containers of the AUTOSAR SoAd module.

SoAdGeneral: EcucParamConfContainerDef

SoAdBswModules: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+container SoAdConfig: EcucParamConfContainerDef

**No Included Containers**

**Parameter Name** SoAdIf

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SoAdIfTxConfirmation **Parent Container** [SoAdBswModules](#page-111-1)

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [SoAdBswModules](#page-111-1)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdIfTriggerTransmit **Parent Container** [SoAdBswModules](#page-111-1)

**Type** EcucBooleanParamDef

<span id="page-112-1"></span>**[ECUC\_SoAd\_00104] Definition of EcucBooleanParamDef SoAdIf** d

**Description** Specifies if the BSW module supports the Communication Interface APIs or not. Value

**Link time** –

**Post-build time** –

<span id="page-112-3"></span>**[ECUC\_SoAd\_00145] Definition of EcucBooleanParamDef SoAdIfTriggerTrans-**

**Description** Specifies if the BSW module supports the TriggerTransmit API or not. Value true means that the API is supported.

**Link time** –

**Post-build time** –

<span id="page-112-5"></span>**[ECUC\_SoAd\_00106] Definition of EcucBooleanParamDef SoAdIfTxConfirmation**

**Description** Specifies if the BSW module supports the TxConfirmation API or not. Value true means that the API is supported.

<span id="page-112-4"></span>5

113 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-112-2"></span>**Pre-compile time** X All Variants

<span id="page-112-0"></span>true means that the APIs are supported. A module can have both Communication

Interface APIs and Transport Protocol APIs (e.g. the PduR module).

**Pre-compile time** X All Variants

c

c

c

d

**mit** d

4

**Link time** –

**Post-build time** –

<span id="page-113-1"></span>**[ECUC\_SoAd\_00143] Definition of EcucBooleanParamDef SoAdLocalIpAddrAs-**

**Description** Specifies if the BSW module supports the LocalIpAddrAssigmentChg API or not. Value

**Pre-compile time** X All Variants

<span id="page-113-0"></span>true means that the API is supported.

**Link time** –

**Post-build time** –

<span id="page-113-3"></span>**[ECUC\_SoAd\_00107] Definition of EcucBooleanParamDef SoAdSoConModeChg**

**Description** Specifies if the BSW module supports the SoConModeChg API or not. Value true

**Link time** –

**Post-build time** –

114 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

<span id="page-113-2"></span>means that the API is supported.

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**sigmentChg** d

c

c

d

c

**Type** EcucBooleanParamDef

**Parameter Name** SoAdLocalIpAddrAssigmentChg

**Parent Container** [SoAdBswModules](#page-111-1)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdSoConModeChg **Parent Container** [SoAdBswModules](#page-111-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-114-1"></span>**[ECUC\_SoAd\_00105] Definition of EcucBooleanParamDef SoAdTp** d

**Description** Specifies if the BSW module supports the TransportProtocol APIs or not. Value true

**Link time** –

**Post-build time** –

<span id="page-114-3"></span>**[ECUC\_SoAd\_00128] Definition of EcucBooleanParamDef SoAdUseCallerInfix** d

**Description** Specifies if SoAd shall use (TRUE) the infix "SoAd" when calling an upper layer module

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-114-5"></span>**[ECUC\_SoAd\_00129] Definition of EcucBooleanParamDef SoAdUseTypeInfix** d

**Description** Specifies if SoAd shall use (TRUE) the API type infix "Tp" or "If" when calling an upper

5

115 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

APIs and Transport Protocol APIs (e.g. the PduR module).

**Pre-compile time** X All Variants

<span id="page-114-0"></span>means that the APIs are supported. A module can have both Communication Interface

<span id="page-114-2"></span>function or not (FALSE). E.g. if SoAdUseCallerInfix is TRUE for the upper layer "ABC" then SoAd will call ABC\_SoAdIfRxIndication() otherwise SoAd would call ABC\_IfRx

<span id="page-114-4"></span>layer module function or not (FALSE). E.g. if SoAdUseTypeInfix is TRUE for the upper layer "ABC" then SoAd will call ABC\_IfRxIndication(), otherwise SoAd would call ABC\_

**Parameter Name** SoAdTp

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SoAdUseTypeInfix **Parent Container** [SoAdBswModules](#page-111-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** SoAdUseCallerInfix **Parent Container** [SoAdBswModules](#page-111-1)

**Type** EcucBooleanParamDef

Indication().

RxIndication().

**Value Configuration Class**

c

c

**Parent Container** [SoAdBswModules](#page-111-1)

**Type** EcucBooleanParamDef

4

<span id="page-115-1"></span>**[ECUC\_SoAd\_00124] Definition of EcucForeignReferenceDef SoAdBswModule**

**Description** This is a reference to one BSW module's configuration (i.e. not the ECUC parameter

reference selects one of them.

defined in the corresponding SWS.

**Link time** –

**Post-build time** –

116 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

<span id="page-115-0"></span>definition template). Example, there could be several configurations of PduR and this

configuration, what kind of upper layer he deals with. In case of a CDD SoAd expects UL-APIs in form of \_SoAd<If|Tp><function> and expects CDD Pdu configuration structures according to the Ecu Configuration specification (chapter CDD module\Socket Adaptor). In case it is one of the standardized AUTOSAR BSW modules, the configuration structures and API names for interaction with SoAd are

SoAd has to figure out from the structure of the referenced BSW module's

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**Ref** d

**Scope / Dependency** scope: local

**Parameter Name** SoAdBswModuleRef **Parent Container** [SoAdBswModules](#page-111-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Pre-compile time** X All Variants

Ecu Configuration Description Template

EcucModuleConfigurationValues

ARElement

SoAdBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-116-0"></span>**10.2.3 SoAdGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** SoAdGeneral **Parent Container** [SoAd](#page-110-4)

SoAdIf: EcucBooleanParamDef SoAdTp: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

**Description** This container contains all global configuration parameters of SoAd.

[SoAdDevErrorDetect](#page-117-1) 1 [\[ECUC\\_SoAd\\_00002\]](#page-117-2) [SoAdEnableSecurityEventReporting](#page-117-0) 1 [\[ECUC\\_SoAd\\_00164\]](#page-117-3) [SoAdGetAndResetMeasurementDataApi](#page-118-0) 1 [\[ECUC\\_SoAd\\_00162\]](#page-118-2) [SoAdIPv6AddressEnabled](#page-118-3) 1 [\[ECUC\\_SoAd\\_00039\]](#page-118-4) [SoAdMainFunctionPeriod](#page-118-1) 1 [\[ECUC\\_SoAd\\_00062\]](#page-118-5) [SoAdRoutingGroupMax](#page-119-0) 1 [\[ECUC\\_SoAd\\_00127\]](#page-119-1) [SoAdSoConMax](#page-119-2) 1 [\[ECUC\\_SoAd\\_00126\]](#page-119-3) [SoAdVersionInfoApi](#page-120-0) 1 [\[ECUC\\_SoAd\\_00004\]](#page-120-1)

**Parameter Name Multiplicity ECUC ID**

SoAdIfTxConfirmation: EcucBooleanParamDef

SoAdSoConModeChg: EcucBooleanParamDef

SoAdLocalIpAddrAssigmentChg: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 SoAdUseCallerInfix: EcucBooleanParamDef defaultValue = true SoAdUseTypeInfix: EcucBooleanParamDef defaultValue = true SoAdIfTriggerTransmit: EcucBooleanParamDef defaultValue = false

<span id="page-116-1"></span>**Figure 10.2: SoAd BswModules container**

<span id="page-116-2"></span>**[ECUC\_SoAd\_00003] Definition of EcucParamConfContainerDef SoAdGeneral** d

117 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

the security events that the SoAd module shall report to the IdsM in case the coresponding security related event occurs (and if So

AdEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

**Included Containers**

c

d

c

d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SoAdDevErrorDetect **Parent Container** [SoAdGeneral](#page-116-1)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdEnableSecurityEventReporting

**Multiplicity** 1

**Value Configuration Class**

**EventReporting** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SoAdGeneral](#page-116-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

[SoAdSecurityEventRefs](#page-122-0) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-117-2"></span>**[ECUC\_SoAd\_00002] Definition of EcucBooleanParamDef SoAdDevErrorDetect**

<span id="page-117-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-117-3"></span>**[ECUC\_SoAd\_00164] Definition of EcucBooleanParamDef SoAdEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

5

118 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

<span id="page-117-0"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-118-0"></span>4

<span id="page-118-2"></span>**[ECUC\_SoAd\_00162] Definition of EcucBooleanParamDef SoAdGetAndReset**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Allows for increased memory allocation to store IPv6 addresses.

<span id="page-118-4"></span>**[ECUC\_SoAd\_00039] Definition of EcucBooleanParamDef SoAdIPv6AddressEn-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Determines the frequency at which the SoAd\_MainFunction() is called in [s].

<span id="page-118-5"></span>**[ECUC\_SoAd\_00062] Definition of EcucFloatParamDef SoAdMainFunctionPeriod**

<span id="page-118-1"></span>5

119 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-118-3"></span>TRUE: Enables support for IPv6 addresses FALSE: Only IPv4 addresses are supported

**Scope / Dependency** scope: ECU

**Parent Container** [SoAdGeneral](#page-116-1)

**Scope / Dependency** scope: ECU

**Parent Container** [SoAdGeneral](#page-116-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Parameter Name** SoAdIPv6AddressEnabled

**Type** EcucBooleanParamDef

**Parameter Name** SoAdMainFunctionPeriod

**Parent Container** [SoAdGeneral](#page-116-1)

**Parameter Name** SoAdGetAndResetMeasurementDataApi

**Description** Enables / Disables the Get and Reset Measurement Data API

**MeasurementDataApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

d

**abled** d

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-119-1"></span>**[ECUC\_SoAd\_00127] Definition of EcucIntegerParamDef SoAdRoutingGroup**

**Description** Specifies the maximum number of SoAd routing groups. Furthermore it defines the

than 256, a uint8 is used, otherwise a uint16.

**Link time** –

**Post-build time** –

<span id="page-119-3"></span>**[ECUC\_SoAd\_00126] Definition of EcucIntegerParamDef SoAdSoConMax** d

**Description** Specifies the maximum number of SoAd socket connections. Furthermore it defines

**Pre-compile time** X All Variants

256, a uint8 is used, otherwise uint16.

**Link time** –

**Post-build time** –

5

120 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

<span id="page-119-0"></span>platform type used for RoutingGroupIdType. If SoAdRoutingGroupMax is not greater

<span id="page-119-2"></span>the platform type used for SoAd\_SoConIdType. If SoAdSoConMax is not greater than

**Multiplicity** 1

**Value Configuration Class**

c

c

**Max** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** SoAdRoutingGroupMax

**Type** EcucIntegerParamDef

**Parent Container** [SoAdGeneral](#page-116-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SoAdSoConMax **Parent Container** [SoAdGeneral](#page-116-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucFloatParamDef

<span id="page-120-0"></span>4

<span id="page-120-1"></span>**[ECUC\_SoAd\_00004] Definition of EcucBooleanParamDef SoAdVersionInfoApi** d

**Description** Activates the SoAd\_GetVersionInfo() API. TRUE: Enables the SoAd\_GetVersionInfo() API. FALSE: SoAd\_GetVersionInfo() API is not included.

**Link time** –

**Post-build time** –

121 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** SoAdVersionInfoApi **Parent Container** [SoAdGeneral](#page-116-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

SoAd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdGeneral: EcucParamConfContainerDef

+container

SoAdDevErrorDetect: EcucBooleanParamDef

SoAdIPv6AddressEnabled: EcucBooleanParamDef

EcucBooleanParamDef

SoAdSecurityEventRefs: EcucParamConfContainerDef

**Figure 10.3: SoAd General container**

**[ECUC\_SoAd\_00165] Definition of EcucParamConfContainerDef SoAdSecurity**

122 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

lowerMultiplicity = 0 upperMultiplicity = 1

max = INF SoAdSoConMax: EcucIntegerParamDef

max = 65535 SoAdGetAndResetMeasurementDataApi:

+parameter

+parameter

+parameter

+parameter

defaultValue = false

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+subContainer

<span id="page-121-0"></span>**10.2.4 SoAdSecurityEventRefs**

**EventRefs**

d

*Status:* DRAFT

AUTOSAR CP R24-11

SoAdVersionInfoApi: EcucBooleanParamDef

SoAdMainFunctionPeriod: EcucFloatParamDef

SoAdRoutingGroupMax: EcucIntegerParamDef

SoAdEnableSecurityEventReporting: EcucBooleanParamDef

defaultValue = false

defaultValue = false

min = 0

min = 0

**Container Name** SoAdSecurityEventRefs

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

[SEV\\_DROP\\_MSG\\_RX\\_UDP\\_LENGTH](#page-122-1) 0..1 [\[ECUC\\_SoAd\\_00168\]](#page-122-2) [SEV\\_DROP\\_MSG\\_RX\\_UDP\\_SOCKET](#page-123-0) 0..1 [\[ECUC\\_SoAd\\_00169\]](#page-123-1) [SEV\\_DROP\\_PDU\\_RX\\_TCP](#page-123-2) 0..1 [\[ECUC\\_SoAd\\_00166\]](#page-123-3) [SEV\\_DROP\\_PDU\\_RX\\_UDP](#page-124-0) 0..1 [\[ECUC\\_SoAd\\_00167\]](#page-124-1) [SEV\\_REJECTED\\_TCP\\_CONNECTION](#page-124-2) 0..1 [\[ECUC\\_SoAd\\_00170\]](#page-124-3)

<span id="page-122-2"></span>**[ECUC\_SoAd\_00168] Definition of EcucReferenceDef SEV\_DROP\_MSG\_RX\_**

**Description** SoAd dropped a message. The message contains at least one PDU which violates

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

123 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Tags:** atp.Status=draft

<span id="page-122-1"></span>stack configuration and was received via a UDP socket. The violation relates to the

length of the PDUs compared to the overall length of the message.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_DROP\_MSG\_RX\_UDP\_LENGTH

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [SoAdSecurityEventRefs](#page-122-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-122-0"></span>that the SoAd module shall report to the IdsM in case the coresponding security related event occurs (and if SoAdEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**Parent Container** [SoAdGeneral](#page-116-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**UDP\_LENGTH** *Status:* DRAFT

c

d

4

<span id="page-123-1"></span>**[ECUC\_SoAd\_00169] Definition of EcucReferenceDef SEV\_DROP\_MSG\_RX\_**

**Description** SoAd received a UDP message which violates stack configuration and was dropped.

**Link time** –

**Post-build time** –

<span id="page-123-3"></span>**[ECUC\_SoAd\_00166] Definition of EcucReferenceDef SEV\_DROP\_PDU\_RX\_TCP**

**Description** SoAd dropped a PDU. The PDU violates stack configuration and was received via a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

124 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-123-0"></span>No suitable socket connection matching to configuration was found.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** SEV\_DROP\_MSG\_RX\_UDP\_SOCKET

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Parent Container** [SoAdSecurityEventRefs](#page-122-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** SEV\_DROP\_PDU\_RX\_TCP **Parent Container** [SoAdSecurityEventRefs](#page-122-0)

<span id="page-123-2"></span>TCP socket.

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

*Status:* DRAFT

c

d

c

d

c

**UDP\_SOCKET** *Status:* DRAFT

<span id="page-124-1"></span>**[ECUC\_SoAd\_00167] Definition of EcucReferenceDef SEV\_DROP\_PDU\_RX\_UDP**

**Description** SoAd dropped a PDU. The PDU violates stack configuration and was received via a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-124-3"></span>**[ECUC\_SoAd\_00170] Definition of EcucReferenceDef SEV\_REJECTED\_TCP\_**

**Description** SoAd rejected a TCP connection. The connection request violates stack configuration.

**Link time** –

**Post-build time** –

125 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

*Status:* DRAFT

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**CONNECTION** *Status:* DRAFT

**Parameter Name** SEV\_DROP\_PDU\_RX\_UDP **Parent Container** [SoAdSecurityEventRefs](#page-122-0)

<span id="page-124-0"></span>UDP socket.

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_REJECTED\_TCP\_CONNECTION

**Type** Symbolic name reference to IdsMEvent

<span id="page-124-2"></span>**Tags:** atp.Status=draft

**Parent Container** [SoAdSecurityEventRefs](#page-122-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Tags:** atp.Status=draft

d

c

d

c

SoAdSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-125-0"></span>**10.2.5 SoAdConfig**

**Configuration Parameters**

**No Included Parameters**

**Container Name** SoAdConfig **Parent Container** [SoAd](#page-110-4)

+subContainer

SoAdGeneral:

SEV\_DROP\_PDU\_RX\_TCP: EcucReferenceDef

SEV\_DROP\_PDU\_RX\_UDP: EcucReferenceDef

SEV\_DROP\_MSG\_RX\_UDP\_LENGTH: EcucReferenceDef

SEV\_DROP\_MSG\_RX\_UDP\_SOCKET: EcucReferenceDef

SEV\_REJECTED\_TCP\_CONNECTION: EcucReferenceDef

**Figure 10.4: SoAd Security Events DRAFT**

**[ECUC\_SoAd\_00103] Definition of EcucParamConfContainerDef SoAdConfig** d

126 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-125-1"></span>AUTOSAR SoAd module.

requiresSymbolicNameValue = true

EcucBooleanParamDef defaultValue = false

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef SoAdEnableSecurityEventReporting:

+parameter

+reference

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

+destination

+destination

+destination

+destination

+destination

the socket in the TCP/IP stack for transmission. This PDU can consume meta data items of type SOCKET\_CONNECTION\_

enabled or disabled. A routing group consists of PDUs. Routing of PDUs can either be forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a SoAd PduRoute or the other way around specified by a SoAdSocket

specifies the socket connections belonging to the group and the parameters which are common for all socket connections of the group. A socket connection specifies how data can be received

an upper layer of the SoAd after reception in the TCP/IP Stack.

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdPduRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdSocketRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

and transmited via a TCP or UDP socket.

+subContainer

+subContainer

**Figure 10.5: SoAd Config container**

<span id="page-126-1"></span>**[ECUC\_SoAd\_00130] Definition of EcucParamConfContainerDef SoAdSocket**

127 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

+subContainer

+subContainer

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

SoAdConfig: EcucParamConfContainerDef

<span id="page-126-0"></span>**10.2.6 SoAdSocketConnectionGroup**

**ConnectionGroup** d

[SoAdPduRoute](#page-157-0) 0..\* Describes the path of a PDU from an upper layer of the SoAd to

ID\_16. [SoAdRoutingGroup](#page-163-1) 0..\* Each container describes a specific routing group which can be

Route. [SoAdSocketConnectionGroup](#page-127-0) 1..\* Specifies the configuration of a socket connection group, i.e.

[SoAdSocketRoute](#page-152-1) 0..\* Describes the path of a PDU from a socket in the TCP/IP stack to

**Container Name** SoAdSocketConnectionGroup

**Description** Specifies the configuration of a socket connection group, i.e. specifies the socket

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SoAdPduHeaderEnable **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

[SoAdPduHeaderEnable](#page-127-1) 1 [\[ECUC\\_SoAd\\_00131\]](#page-127-2) [SoAdSocketAutomaticSoConSetup](#page-128-0) 1 [\[ECUC\\_SoAd\\_00110\]](#page-128-2) [SoAdSocketDifferentiatedServicesField](#page-128-1) 0..1 [\[ECUC\\_SoAd\\_00158\]](#page-128-3) [SoAdSocketFlowLabel](#page-129-1) 0..1 [\[ECUC\\_SoAd\\_00157\]](#page-129-2) [SoAdSocketFramePriority](#page-129-0) 0..1 [\[ECUC\\_SoAd\\_00138\]](#page-129-3) [SoAdSocketIpAddrAssignmentChgNotification](#page-130-2) 1 [\[ECUC\\_SoAd\\_00112\]](#page-130-3) [SoAdSocketLocalPort](#page-130-0) 1 [\[ECUC\\_SoAd\\_00018\]](#page-130-4) [SoAdSocketMsgAcceptanceFilterEnabled](#page-130-1) 1 [\[ECUC\\_SoAd\\_00137\]](#page-130-5) [SoAdSocketPathMTUEnable](#page-131-1) 0..1 [\[ECUC\\_SoAd\\_00156\]](#page-131-2) [SoAdSocketSoConModeChgBswMNotification](#page-131-0) 0..1 [\[ECUC\\_SoAd\\_00173\]](#page-131-3) [SoAdSocketSoConModeChgNotification](#page-132-1) 1 [\[ECUC\\_SoAd\\_00111\]](#page-132-2) [SoAdSocketTimeToLive](#page-132-0) 0..1 [\[ECUC\\_SoAd\\_00178\]](#page-132-3) [SoAdSocketTpRxBufferMin](#page-133-0) 0..1 [\[ECUC\\_SoAd\\_00134\]](#page-133-1) [SoAdSocketIpAddrAssignmentChgNotifUpperLayerRef](#page-134-0) 0..1 [\[ECUC\\_SoAd\\_00175\]](#page-134-2) [SoAdSocketLocalAddressRef](#page-134-1) 1 [\[ECUC\\_SoAd\\_00017\]](#page-134-3) [SoAdSocketSoConModeChgNotifUpperLayerRef](#page-135-0) 0..1 [\[ECUC\\_SoAd\\_00161\]](#page-135-1)

received and transmited via a TCP or UDP socket.

[SoAdSocketConnection](#page-137-1) 1..\* Specifies the socket connection of the socket connection group. [SoAdSocketProtocol](#page-138-1) 1 Choice container: transport protocol for socket connection group

<span id="page-127-2"></span>**[ECUC\_SoAd\_00131] Definition of EcucBooleanParamDef SoAdPduHeaderEn-**

**Description** Enables the transmission of the PDU header (ID, length) on this socket connection.

5

128 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

is either UDP or TCP

<span id="page-127-1"></span>TRUE: add SoAd PDU header before PDU data FALSE: No SoAd PDU header is used

<span id="page-127-0"></span>connections belonging to the group and the parameters which are common for all socket connections of the group. A socket connection specifies how data can be

**Parent Container** [SoAdConfig](#page-125-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**able** d

4

<span id="page-128-2"></span>**[ECUC\_SoAd\_00110] Definition of EcucBooleanParamDef SoAdSocketAuto-**

**Description** Specifies if the setup of the socket connection shall be done automatically (TRUE) or

<span id="page-128-3"></span>**[ECUC\_SoAd\_00158] Definition of EcucIntegerParamDef SoAdSocketDifferenti-**

**Description** The 6-bit Differentiated Service Field in the IP headers may be used for classifying

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketAutomaticSoConSetup **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Parameter Name** SoAdSocketDifferentiatedServicesField

classified.

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucIntegerParamDef

**Type** EcucBooleanParamDef

**maticSoConSetup** d

**Value Configuration Class**

**atedServicesField** d

**Multiplicity** 0..1

**Range** 0 .. 63 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-128-0"></span>manually (FALSE) via SoAd\_OpenSoCon() and SoAd\_CloseSoCon().

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-128-1"></span>network traffic. If not set a value of zero is used to indicate packets that have not been

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

129 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-129-2"></span>**[ECUC\_SoAd\_00157] Definition of EcucIntegerParamDef SoAdSocketFlowLabel**

<span id="page-129-1"></span>sequences of packets for which it requests special handling by the IPv6 routers, such as non-default quality of service. If not set a Flow Label of zero is used to indicate

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-129-0"></span>specified priority will be used in the VLAN Tag PCP filed. If this optional parameter is

not available the default priority specified in the TcpIp module is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

130 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-129-3"></span>**[ECUC\_SoAd\_00138] Definition of EcucIntegerParamDef SoAdSocketFramePri-**

**Description** Specifies the priority of the Ethernet frame. If IEEE 802.1Q VLAN Tags are used, the

**Description** The 20-bit Flow Label field in the IPv6 header may be used by a source to label

packets that have not been labeled.

d

c

c

**ority** d

**Parameter Name** SoAdSocketFlowLabel **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucIntegerParamDef

**Range** 0 .. 1048575

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SoAdSocketFramePriority **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-130-3"></span>**[ECUC\_SoAd\_00112] Definition of EcucBooleanParamDef SoAdSocketIpAddr**

**Description** Specifies if the local IP address assignment change notification callback function of the

<span id="page-130-4"></span>**[ECUC\_SoAd\_00018] Definition of EcucIntegerParamDef SoAdSocketLocalPort**

<span id="page-130-5"></span>**[ECUC\_SoAd\_00137] Definition of EcucBooleanParamDef SoAdSocketMsgAc-**

**Description** Specifies if the message acceptance filter is enabled (TRUE) or not (FALSE). Note: if a

<span id="page-130-1"></span>5

131 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Description** Local UDP or TCP port used for this connection. If this parameter set to 0 SoAd requests TcpIp to select an ephemeral port.

<span id="page-130-2"></span>upper layer shall be called if the assignment of the local IP address used by this socket

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-130-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

wildcard is used in SoAdSocketRemoteAddress AND SoAdSocketUdpListenOnly is FALSE, this parameter must be TRUE. Note: if multiple SoAdSocketConnections are configured for one SoAdSocketConnectionGroup, this parameter must be TRUE.

**AssignmentChgNotification** d

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketLocalPort **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**ceptanceFilterEnabled** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketMsgAcceptanceFilterEnabled

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Parameter Name** SoAdSocketIpAddrAssignmentChgNotification

connection changes.

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucBooleanParamDef

4

<span id="page-131-2"></span>**[ECUC\_SoAd\_00156] Definition of EcucBooleanParamDef SoAdSocketPath**

**Description** Specifies if path MTU discovery shall be performed for this connection. If this optional

TcpIpIpV6PathMtuEnabled is set to FALSE.

<span id="page-131-3"></span>**[ECUC\_SoAd\_00173] Definition of EcucBooleanParamDef SoAdSocketSoCon**

**Description** Specifies if the BswM\_SoAd\_SoConModeChg notification shall be called in case of So

<span id="page-131-0"></span>5

132 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SoAdSocketRemoteAddress, SoAdSocketUdpListenOnly, SoAdSocket

<span id="page-131-1"></span>parameter is not available the default behavior configured for the controller in the TcpIp module via the parameter TcpIpIpV4PathMtuEnabled or TcpIpIpV6PathMtuEnabled is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter must not be set to TRUE if TcpIpIpV4PathMtuEnabled or

**Type** EcucBooleanParamDef

**Parameter Name** SoAdSocketPathMTUEnable **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucBooleanParamDef

applied.

**Parameter Name** SoAdSocketSoConModeChgBswMNotification

Con mode change

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucBooleanParamDef

ConnectionGroup

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**ModeChgBswMNotification** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**MTUEnable** d

4

<span id="page-132-2"></span>**[ECUC\_SoAd\_00111] Definition of EcucBooleanParamDef SoAdSocketSoCon**

**Description** Specifies if the SoCon mode change notification callback function of the upper layer shall be called in case of SoCon mode change.

<span id="page-132-3"></span>**[ECUC\_SoAd\_00178] Definition of EcucIntegerParamDef SoAdSocketTimeTo**

**Description** This parameter defines a value set in the header of an Internet Protocol (IP) packet that

5

133 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

packet passes through a router.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-132-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-132-0"></span>tells network devices the maximum number of router hops the packet can make before it is discarded. The TTL value is a counter that is decremented by 1 every time the

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketSoConModeChgNotification

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdSocketTimeToLive **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**ModeChgNotification** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

c

c

**Live** d

4

<span id="page-133-1"></span>**[ECUC\_SoAd\_00134] Definition of EcucIntegerParamDef SoAdSocketTpRx**

**Description** Specifies the amount of data in bytes (PDU data for the upper layer and PDU Header if

**Value Configuration Class**

c

**BufferMin** d

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketTpRxBufferMin **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** EcucIntegerParamDef

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-133-0"></span>used) the SoAd shall at least be able to buffer for data reception via each socket connection of the socket connection group and using an upper layer with TP.

IF-API, the required buffer size can be determined automatically.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

134 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

Note: in case of a TCP socket where PduHeaderMode is used and an upper layer with

<span id="page-134-2"></span>**[ECUC\_SoAd\_00175] Definition of EcucReferenceDef SoAdSocketIpAddrAssign-**

**Description** Reference to an additional upper layer that shall be called if the assignment of the local

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-134-0"></span>IP address used by this socket connection changes (although it is not a direct upper

**Parameter Name** SoAdSocketIpAddrAssignmentChgNotifUpperLayerRef

layer of the socket connection).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-134-3"></span>**[ECUC\_SoAd\_00017] Definition of EcucReferenceDef SoAdSocketLocalAddress**

135 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-134-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** Reference to [SoAdBswModules](#page-111-1)

**Parameter Name** SoAdSocketLocalAddressRef **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Description** Local IP address and interface used for this connection.

**Type** Symbolic name reference to TcpIpLocalAddr

**mentChgNotifUpperLayerRef**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

d

c

c

**Ref** d

<span id="page-135-1"></span>**[ECUC\_SoAd\_00161] Definition of EcucReferenceDef SoAdSocketSoConMode**

**Description** Reference to an additional upper layer that shall receive socket connection state

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

136 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-135-0"></span>changes (although it is not a direct upper layer of the socket connection).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SoAdSocketSoConModeChgNotifUpperLayerRef

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Type** Reference to [SoAdBswModules](#page-111-1)

**ChgNotifUpperLayerRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

SoAdSocketLocalPort: EcucIntegerParamDef

SoAdSocketSoConModeChgNotification: EcucBooleanParamDef

> SoAdBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

defaultValue = false

min = 0 max = 65535 defaultValue = 0

SoAdSocketFramePriority: EcucIntegerParamDef

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketSoConModeChgNotifUpperLayerRef: EcucReferenceDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketDifferentiatedServicesField: EcucIntegerParamDef

> SoAdSocketTimeToLive: EcucIntegerParamDef

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

SoAdSocketUdp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

defaultValue = false

+parameter

+parameter

SoAdSocketIpAddrAssignmentChgNotification: EcucBooleanParamDef

SoAdSocketPathMTUEnable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> SoAdSocketLocalAddressRef: EcucReferenceDef requiresSymbolicNameValue = true

SoAdSocketSoConModeChgBswMNotification: EcucBooleanParamDef

SoAdSocketTpRxBufferMin: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketIpAddrAssignmentChgNotifUpperLayerRef: EcucReferenceDef

+choice

+choice

SoAdSocketMsgAcceptanceFilterEnabled: EcucBooleanParamDef

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+parameter

**Figure 10.6: SoAd Socket Connection Group container**

137 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdSocketFlowLabel: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketProtocol: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = 1048575 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+parameter

+reference

+subContainer

+parameter

+reference

SoAdSocketAutomaticSoConSetup: EcucBooleanParamDef defaultValue = true

+parameter

+parameter

SoAdPduHeaderEnable: EcucBooleanParamDef

+parameter

+parameter

<span id="page-137-0"></span>**10.2.7 SoAdSocketConnection**

**Container Name** SoAdSocketConnection **Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Parameter Name** SoAdSocketId

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [SoAdSocketConnection](#page-137-1)

**Connection** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**[ECUC\_SoAd\_00009] Definition of EcucParamConfContainerDef SoAdSocket**

<span id="page-137-1"></span>Parameters which are common to all socket connections of a socket connection group

for a socket connection. If SoAdSocketRemoteAddress is not specified the remote address has to be set by the upper layer via

**Description** Specifies the socket connection (Id and remote address information). Note:

are specified directly at the group.

[SoAdSocketId](#page-137-2) 1 [\[ECUC\\_SoAd\\_00016\]](#page-137-3)

[SoAdSocketRemoteAddress](#page-151-2) 0..1 Container to specify the remote address (IP address and port)

<span id="page-137-3"></span>**[ECUC\_SoAd\_00016] Definition of EcucIntegerParamDef SoAdSocketId** d

**Description** Socket connection identifier used as SoConId in the interaction with upper layers.

**Link time** –

**Post-build time** –

138 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

withAuto = true

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-137-2"></span>SoAd\_SetRemoteAddr().

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

SoAdSocketRemoteIpAddress: EcucStringParamDef

SoAdSocketRemotePort: EcucIntegerParamDef

min = 0 max = 65535

+parameter

+parameter

<span id="page-138-1"></span>group. Container contains TCP specific parameters.

group. Container contains UDP specific parameters.

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-138-0"></span>**10.2.8 SoAdSocketProtocol**

**Choice Container Name** SoAdSocketProtocol

**Parent Container** [SoAdSocketConnectionGroup](#page-127-0)

**Container Name Multiplicity Scope / Dependency**

**col** d

c

**No Included Parameters**

**Container Choices**

+subContainer

SoAdSocketId: EcucIntegerParamDef

SoAdSocketRemoteAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: SoAd Socket Connection container**

**[ECUC\_SoAd\_00139] Definition of EcucChoiceContainerDef SoAdSocketProto-**

**Description** Specifies the transport protocol and transport protocol specific parameters used for the socket connections of the socket connection group.

[SoAdSocketTcp](#page-143-2) 0..1 TCP is used as transport protocol for the socket connection

[SoAdSocketUdp](#page-139-2) 0..1 UDP is used as transport protocol for the socket connection

139 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+subContainer

**[ECUC\_SoAd\_00140] Definition of EcucParamConfContainerDef SoAdSocket**

**Description** Specifies that UDP is used as transport protocol for the socket connection group and parameters only related to UDP socket connections.

<span id="page-139-3"></span>**[ECUC\_SoAd\_00135] Definition of EcucIntegerParamDef SoAdSocketnPduUdp**

**Description** Specifies the amount of data in bytes (PDU data provided by the upper layer and PDU

relevant if a nPduUdpTxBuffer is used.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

140 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-139-1"></span>Header if used) the SoAd shall be able to buffer for data transmission via this socket connection in case the UDP message shall be buffered for transmission of multiple

Note: in case of a UDP socket and an upper layer with TP API is configured, the required buffer size can be determined automatically. This optional parameter is only

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SoAdSocketnPduUdpTxBufferMin

PDUs per UDP.

**Parent Container** [SoAdSocketUdp](#page-139-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** 0 .. 65535

[SoAdSocketnPduUdpTxBufferMin](#page-139-1) 0..1 [\[ECUC\\_SoAd\\_00135\]](#page-139-3) [SoAdSocketUdpAliveSupervisionTimeout](#page-140-1) 0..1 [\[ECUC\\_SoAd\\_00149\]](#page-140-2) [SoAdSocketUdpChecksumEnabled](#page-140-0) 1 [\[ECUC\\_SoAd\\_00159\]](#page-140-3) [SoAdSocketUdpListenOnly](#page-141-0) 1 [\[ECUC\\_SoAd\\_00024\]](#page-141-2) [SoAdSocketUdpStrictHeaderLenCheckEnabled](#page-141-1) 1 [\[ECUC\\_SoAd\\_00154\]](#page-141-3) [SoAdSocketUdpTriggerTimeout](#page-142-0) 0..1 [\[ECUC\\_SoAd\\_00133\]](#page-142-1)

<span id="page-139-0"></span>**10.2.9 SoAdSocketUdp**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**TxBufferMin** d

c

<span id="page-139-2"></span>**Container Name** SoAdSocketUdp **Parent Container** [SoAdSocketProtocol](#page-138-1)

**Udp** d

4

<span id="page-140-2"></span>**[ECUC\_SoAd\_00149] Definition of EcucFloatParamDef SoAdSocketUdpAliveSu-**

is deactivated for the related socket connection group.

**Description** Specifies the time in [s] a UDP socket connection remains in the mode SOAD\_

dependency: SoAdTxUdpTriggerMode

**Scope / Dependency** scope: local

**Parent Container** [SoAdSocketUdp](#page-139-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**ChecksumEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Value Configuration Class**

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [SoAdSocketUdp](#page-139-2)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdSocketUdpChecksumEnabled

**Parameter Name** SoAdSocketUdpAliveSupervisionTimeout

**pervisionTimeout** d

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-1"></span>SOCON\_ONLINE after the latest reception of a frame from the remote peer specified by the remote address. If this optional parameter is not enabled UDP Alive Supervision

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-0"></span>the related socket. FALSE implies that the upper layer of the socket connection is either capable to handle malformed messages or applies a checksum mechanism itself.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-3"></span>**[ECUC\_SoAd\_00159] Definition of EcucBooleanParamDef SoAdSocketUdp**

**Description** Specifies if UDP checksum calculation shall be enabled (TRUE) or skipped (FALSE) on

5

141 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-141-0"></span>4

<span id="page-141-2"></span>**[ECUC\_SoAd\_00024] Definition of EcucBooleanParamDef SoAdSocketUdpLis-**

**Description** Specifies if the socket connection group is only used for reception (TRUE) or used for both reception and transmission (FALSE).

dependency: SoAdSocketProtocol

**Parameter Name** SoAdSocketUdpStrictHeaderLenCheckEnabled

<span id="page-141-3"></span>**[ECUC\_SoAd\_00154] Definition of EcucBooleanParamDef SoAdSocketUdpStrict**

**Description** Specifies if UDP messages shall be dropped (TRUE) if the length of all contained

dependency: SoAdPduHeaderEnable

142 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

set to TRUE if SoAdPduHeaderEnable is also set to TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-141-1"></span>PDUs does not match the length of the whole message or not (FALSE). Shall only be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketUdpListenOnly

**Type** EcucBooleanParamDef

**Parent Container** [SoAdSocketUdp](#page-139-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**HeaderLenCheckEnabled** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [SoAdSocketUdp](#page-139-2)

**Type** EcucBooleanParamDef

c

c

c

**tenOnly** d

SoAdSocketUdpTriggerTimeout: EcucFloatParamDef

SoAdSocketUdpAliveSupervisionTimeout: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

<span id="page-142-1"></span>**[ECUC\_SoAd\_00133] Definition of EcucFloatParamDef SoAdSocketUdpTrigger**

**Description** Specifies the timeout in [s] a nPduUdpTxBuffer is waiting for a PDU with TriggerMode =

only relevant if a nPduUdpTxBuffer is used.

dependency: SoAdTxUdpTriggerMode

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

143 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-142-0"></span>TRIGGER\_ALWAYS, i.e. when the timeout expires the nPduUdpTxBuffer is transmitted. Timer is reset after each UDP transmission. This optional parameter is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** SoAdSocketUdpTriggerTimeout

**Parent Container** [SoAdSocketUdp](#page-139-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

SoAdSocketUdp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Timeout** d

**[ECUC\_SoAd\_00141] Definition of EcucParamConfContainerDef SoAdSocket**

**Description** Specifies that TCP is used as transport protocol for the socket connection group and parameters only related to TCP socket connections.

<span id="page-143-3"></span>**[ECUC\_SoAd\_00174] Definition of EcucFloatParamDef SoAdSocketTcpAutoCon-**

**Description** Specifies the time in seconds how long 'TCP connect attempts are repeated to reach

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

144 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-143-0"></span>SOAD\_SOCON\_ONLINE. This parameter is restricted to socket connection groups

which are initiating a TCP connection and are under control of SoAd.

**Link time** X VARIANT-LINK-TIME

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SoAdSocketTcpAutoConnectTimeout

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

[SoAdSocketTcpAutoConnectTimeout](#page-143-0) 0..1 [\[ECUC\\_SoAd\\_00174\]](#page-143-3) [SoAdSocketTcpImmediateTpTxConfirmation](#page-144-1) 1 [\[ECUC\\_SoAd\\_00147\]](#page-144-2) [SoAdSocketTcpInitiate](#page-144-0) 1 [\[ECUC\\_SoAd\\_00022\]](#page-144-3) [SoAdSocketTcpKeepAlive](#page-145-0) 1 [\[ECUC\\_SoAd\\_00148\]](#page-145-2) [SoAdSocketTcpKeepAliveInterval](#page-145-1) 0..1 [\[ECUC\\_SoAd\\_00152\]](#page-145-3) [SoAdSocketTcpKeepAliveProbesMax](#page-146-1) 0..1 [\[ECUC\\_SoAd\\_00151\]](#page-146-2) [SoAdSocketTcpKeepAliveTime](#page-146-0) 0..1 [\[ECUC\\_SoAd\\_00153\]](#page-146-3) [SoAdSocketTcpNoDelay](#page-147-1) 0..1 [\[ECUC\\_SoAd\\_00023\]](#page-147-2) [SoAdSocketTcpRetransmissionTimeout](#page-147-0) 0..1 [\[ECUC\\_SoAd\\_00171\]](#page-147-3) [SoAdSocketTcpTxQuota](#page-148-1) 0..1 [\[ECUC\\_SoAd\\_00142\]](#page-148-2) [SoAdSocketTCPOptionFilterRef](#page-148-0) 0..1 [\[ECUC\\_SoAd\\_00155\]](#page-148-3) [SoAdSocketTcpTlsConnectionRef](#page-149-0) 0..1 [\[ECUC\\_SoAd\\_00163\]](#page-149-1)

<span id="page-143-1"></span>**10.2.10 SoAdSocketTcp**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**nectTimeout** d

c

<span id="page-143-2"></span>**Container Name** SoAdSocketTcp **Parent Container** [SoAdSocketProtocol](#page-138-1)

**Tcp** d

4

<span id="page-144-2"></span>**[ECUC\_SoAd\_00147] Definition of EcucBooleanParamDef SoAdSocketTcpImme-**

**Description** If set to FALSE, SoAd notifies the TP upper layer via transmit confirmation after a Tcp

<span id="page-144-3"></span>**[ECUC\_SoAd\_00022] Definition of EcucBooleanParamDef SoAdSocketTcpIniti-**

**Description** Specifies the initiator for this TCP connection. It will not be defined for UDP sockets.

145 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

to be initiated in the listen mode.

Initiate are set to true.

**Parameter Name** SoAdSocketTcpImmediateTpTxConfirmation

**Value Configuration Class**

**diateTpTxConfirmation** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

c

c

c

**ate** d

**Scope / Dependency** scope: local

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Type** EcucBooleanParamDef

**Parameter Name** SoAdSocketTcpInitiate **Parent Container** [SoAdSocketTcp](#page-143-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Parameter shall be configured only if SoAdSocketConnectionGroup.SoAd SocketAutomaticSoConSetup and SoAdSocketConnectionGroup.SoAdSocketTcp

<span id="page-144-1"></span>Ack has been received. If set to TRUE, SoAd notifies the TP upper layer via transmit

<span id="page-144-0"></span>TRUE: This TCP connection is initiated by this module. FALSE: This TCP connection is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

confirmation immediately after transmit has been accepted by TcpIp.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-145-2"></span>**[ECUC\_SoAd\_00148] Definition of EcucBooleanParamDef SoAdSocketTcpKeep**

**Description** Specifies to use the keep-alive mechanism for this connection. It will not be defined for

<span id="page-145-1"></span>dependency: TcpIpTcpKeepAliveEnabled

**Description** Specifies the interval in seconds between subsequent keepalive probes.

dependency: SoAdSocketTcpKeepAlive

146 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-145-3"></span>**[ECUC\_SoAd\_00152] Definition of EcucFloatParamDef SoAdSocketTcpKeep**

<span id="page-145-0"></span>UDP sockets. TRUE: This TCP connection will use the keep-alive mechanism. FALSE: This TCP connection will not use the keep-alive mechanism. Note: This parameter

must not be set to TRUE if TcpIpTcpKeepAliveEnabled is set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Alive** d

c

c

**Parameter Name** SoAdSocketTcpKeepAlive

**Type** EcucBooleanParamDef

**Parameter Name** SoAdSocketTcpKeepAliveInterval

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Multiplicity** 1

**Value Configuration Class**

**AliveInterval** d

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-146-2"></span>**[ECUC\_SoAd\_00151] Definition of EcucIntegerParamDef SoAdSocketTcpKeep**

**Description** Maximum number of times that TCP retransmits an individual data segment before

dependency: SoAdSocketTcpKeepAlive

<span id="page-146-3"></span>**[ECUC\_SoAd\_00153] Definition of EcucFloatParamDef SoAdSocketTcpKeep**

**Description** Specifies the time in seconds between the last data packet sent and the first keepalive

dependency: SoAdSocketTcpKeepAlive

147 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-146-1"></span>aborting the connection.

**AliveProbesMax** d

**Parameter Name** SoAdSocketTcpKeepAliveProbesMax

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**AliveTime** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketTcpKeepAliveTime

<span id="page-146-0"></span>probe.

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 7200 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-147-2"></span>**[ECUC\_SoAd\_00023] Definition of EcucBooleanParamDef SoAdSocketTcpNoDe-**

**Description** Specifies not to use the congestion control mechanism for this connection. It will not be

NagleEnabled is set to FALSE.

<span id="page-147-0"></span>dependency: TcpIpTcpNagleEnabled

<span id="page-147-3"></span>**[ECUC\_SoAd\_00171] Definition of EcucFloatParamDef SoAdSocketTcpRetrans-**

**Description** Timeout in [s] before an unacknowledged TCP segment is sent again. If the timeout is set to INF, no TCP segments shall be retransmitted.

148 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-147-1"></span>defined for UDP sockets. TRUE: This TCP connection will NOT use congestion control. FALSE: This TCP connection will use congestion control. If the optional parameter is not enabled, the default behavior configured for TcpIp via the parameter TcpIpTcp NagleEnabled is applied. Note: This parameter must not be set to FALSE if TcpIpTcp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**lay** d

**Parameter Name** SoAdSocketTcpNoDelay

**Type** EcucBooleanParamDef

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SoAdSocketTcpRetransmissionTimeout

**Multiplicity Configuration Class**

**Value Configuration Class**

**missionTimeout** d

c

c

<span id="page-148-2"></span>**[ECUC\_SoAd\_00142] Definition of EcucIntegerParamDef SoAdSocketTcpTx**

**Description** Specifies the maximum amount of bytes (PDU data provided by the upper layer and

<span id="page-148-1"></span>PDU Header if used) the SoAd may queue for transmission via TCP at the TcpIp

Rationale: prohibits that a socket connection consumes all available transmit buffers at the TcpIp and blocks transmissions via other socket connections. If the optional

module for each socket connection of this socket connection group.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-148-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

149 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-148-3"></span>**[ECUC\_SoAd\_00155] Definition of EcucReferenceDef SoAdSocketTCPOptionFil-**

**Description** Specifies which TCP option filter shall be applied on the related socket.

**Type** Symbolic name reference to TcpIpTcpConfigOptionFilter

parameter is not enabled, the amount of data is not limited.

**Quota** d

**Parameter Name** SoAdSocketTcpTxQuota

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Parameter Name** SoAdSocketTCPOptionFilterRef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**terRef** d

<span id="page-149-1"></span>**[ECUC\_SoAd\_00163] Definition of EcucReferenceDef SoAdSocketTcpTlsCon-**

**Description** If set the TCP socket is assigned to a TLS connection. The SoAd need to call Tcpip\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

150 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-149-0"></span>ChangeParameter with the reference to the TLS connection as the parameter.

**Parameter Name** SoAdSocketTcpTlsConnectionRef

**Type** Symbolic name reference to TcpIpTlsConnection

**Parent Container** [SoAdSocketTcp](#page-143-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**nectionRef** d

SoAdSocketTcpAutoConnectTimeout: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

SoAdSocketTcpInitiate: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.001 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

<span id="page-150-0"></span>**10.2.11 SoAdSocketRemoteAddress**

**moteAddress** d

+reference

SoAdSocketTcpRetransmissionTimeout: EcucFloatParamDef

defaultValue = false

SoAdSocketTcpKeepAlive: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucFloatParamDef

SoAdSocketTCPOptionFilterRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

**Figure 10.9: SoAd Socket Connection Protocol TCP container**

**[ECUC\_SoAd\_00113] Definition of EcucParamConfContainerDef SoAdSocketRe-**

151 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdSocketTcpTlsConnectionRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcpImmediateTpTxConfirmation: EcucBooleanParamDef

SoAdSocketTcp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R24-11

SoAdSocketTcpNoDelay: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcpTxQuota: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef

SoAdSocketTcpKeepAliveTime: EcucFloatParamDef

defaultValue = false SoAdSocketTcpKeepAliveProbesMax:

+parameter

+destination

+destination

+parameter

upperMultiplicity = 1 SoAdSocketTcpKeepAliveInterval:

min = 0 max = 65535 lowerMultiplicity = 0

> min = 0 max = INF defaultValue = 7200 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIp)

TcpIpTcpConfigOptionFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from TcpIp)

**Container Name** SoAdSocketRemoteAddress **Parent Container** [SoAdSocketConnection](#page-137-1)

**Parameter Name** SoAdSocketRemoteIpAddress **Parent Container** [SoAdSocketRemoteAddress](#page-151-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** SoAdSocketRemotePort **Parent Container** [SoAdSocketRemoteAddress](#page-151-2)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

c

c

**Port** d

**Address** d

**Description** Subcontainer of SoAdSocketConnection to specify the remote address (IP address and

<span id="page-151-3"></span>**[ECUC\_SoAd\_00019] Definition of EcucStringParamDef SoAdSocketRemoteIp**

**Description** IP address of remote node. The configured address must be of the same TcpIpDomain

See message acceptance policy for more details.

<span id="page-151-4"></span>**[ECUC\_SoAd\_00020] Definition of EcucIntegerParamDef SoAdSocketRemote**

**Description** Remote UDP or TCP port used for this connection. To accept any remote port, set So

<span id="page-151-1"></span>5

152 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

dependency: TcpIpDomainType

**Parameter Name Multiplicity ECUC ID**

[SoAdSocketRemoteIpAddress](#page-151-0) 1 [\[ECUC\\_SoAd\\_00019\]](#page-151-3) [SoAdSocketRemotePort](#page-151-1) 1 [\[ECUC\\_SoAd\\_00020\]](#page-151-4)

<span id="page-151-2"></span>port) for a socket connection. If SoAdSocketRemoteAddress is not specified the remote address has to be set by the upper layer via SoAd\_SetRemoteAddr().

<span id="page-151-0"></span>Type (i.e. IPv4 or IPv6) as the TcpIpLocalAddr referred by SoAdSocketLocalAddress Ref . To accept any remote IP address, set SoAdSocketRemoteIpAddress to "ANY".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AdSocketRemotePort to 0. See message acceptance policy for more details.

4

<span id="page-152-4"></span>**[ECUC\_SoAd\_00008] Definition of EcucParamConfContainerDef SoAdSocket**

**Description** Describes the path of a PDU from a socket in the TCP/IP stack to an upper layer of the SoAd after reception in the TCP/IP Stack.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-152-2"></span>is enabled.

[SoAdRxPduHeaderId](#page-152-2) 0..1 [\[ECUC\\_SoAd\\_00036\]](#page-152-3) [SoAdRxSocketConnOrSocketConnBundleRef](#page-153-0) 1 [\[ECUC\\_SoAd\\_00035\]](#page-153-1)

[SoAdSocketRouteDest](#page-154-1) 1..\* Container which specifies the socket route destination.

<span id="page-152-3"></span>**[ECUC\_SoAd\_00036] Definition of EcucIntegerParamDef SoAdRxPduHeaderId** d

**Description** ID contained in the packet received on the TCP/IP connection if the PDU header option

5

153 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-152-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Value** true

<span id="page-152-0"></span>**10.2.12 SoAdSocketRoute**

**Container Name** SoAdSocketRoute **Parent Container** [SoAdConfig](#page-125-1)

**Parameter Name** SoAdRxPduHeaderId **Parent Container** [SoAdSocketRoute](#page-152-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967296

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true

**Value Configuration Class**

c

**Route** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

4

<span id="page-153-1"></span>**[ECUC\_SoAd\_00035] Definition of EcucChoiceReferenceDef SoAdRxSocket**

**Description** Choice Reference to a SocketConnection or to a SocketConnectionGroup on which the

**Type** Choice reference to [ [SoAdSocketConnection,](#page-137-1) [SoAdSocketConnectionGroup](#page-127-0) ]

dependency: SoAdRxUpperLayerType

154 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

HeaderEnable set to TRUE.

upper layers with IF API.

**Parameter Name** SoAdRxSocketConnOrSocketConnBundleRef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Parameter shall be configured for SoAdSocketRoute that is related to a SoAdSocketConnection belonging to a SoAdSocketConnectionGroup with SoAdPdu

<span id="page-153-0"></span>PDU was received. The reference to a SocketConnectionGroup shall only be used for

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**ConnOrSocketConnBundleRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [SoAdSocketRoute](#page-152-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

SoAdSocketRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdSocketRouteDest: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-154-0"></span>**10.2.13 SoAdSocketRouteDest**

**Container Name** SoAdSocketRouteDest **Parent Container** [SoAdSocketRoute](#page-152-1)

Group.

**Parameter Name Multiplicity ECUC ID**

[SoAdRxPduId](#page-155-1) 0..1 [\[ECUC\\_SoAd\\_00116\]](#page-155-2) [SoAdRxUpperLayerType](#page-155-0) 1 [\[ECUC\\_SoAd\\_00115\]](#page-155-3) [SoAdRxPduRef](#page-156-1) 1 [\[ECUC\\_SoAd\\_00038\]](#page-156-2) [SoAdRxRoutingGroupRef](#page-156-3) 0..\* [\[ECUC\\_SoAd\\_00117\]](#page-156-4)

**RouteDest** d

**Configuration Parameters**

**Included Parameters**

SoAdRxPduRef: EcucReferenceDef

SoAdRxUpperLayerType: EcucEnumerationParamDef

+parameter

+reference

+parameter

+reference

+parameter

+reference

SoAdRxPduId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true SoAdRxRoutingGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.10: SoAd Socket Route container**

**[ECUC\_SoAd\_00114] Definition of EcucParamConfContainerDef SoAdSocket**

**Description** Describes the upper layer destination PDU for a message received on a TcpIp socket.

155 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdRxSocketConnOrSocketConnBundleRef: EcucChoiceReferenceDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

IF: EcucEnumerationLiteralDef

TP: EcucEnumerationLiteralDef

> SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-154-1"></span>This PDU can produce meta data items of type SOCKET\_CONNECTION\_ID\_16. Multiple socket route destinations in the SoAdSocketRoute can only be used for upper layers of interface type (IF) and only for SoAdSocketRoute referring a Socket ConnectionGroup. In this case SoAdRoutingGroups shall be used to map each SoAd SocketRouteDest uniquely to different socket connections of the SocketConnection

+literal

+literal

+destination

SoAdRxPduHeaderId: EcucIntegerParamDef min = 0 max = 4294967296 lowerMultiplicity = 0 upperMultiplicity = 1

**No Included Containers**

**Parameter Name** SoAdRxPduId

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** SoAdRxUpperLayerType **Parent Container** [SoAdSocketRouteDest](#page-154-1)

**Type** EcucEnumerationParamDef

**Range** IF If interface

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [SoAdSocketRouteDest](#page-154-1)

**Type** EcucIntegerParamDef

<span id="page-155-1"></span>the SoAd.

withAuto = true

<span id="page-155-2"></span>**[ECUC\_SoAd\_00116] Definition of EcucIntegerParamDef SoAdRxPduId** d

**Description** This unique identifier is used for a receive cancellation request from an upper layer of

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-155-3"></span>**[ECUC\_SoAd\_00115] Definition of EcucEnumerationParamDef SoAdRxUpper**

**Description** Specifies the upper layer interface type (must be "IF" in case of multiple RxPdus).

<span id="page-155-0"></span>TP TP interface

156 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

c

c

c

**LayerType** d

<span id="page-156-2"></span>**[ECUC\_SoAd\_00038] Definition of EcucReferenceDef SoAdRxPduRef** d

<span id="page-156-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-156-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: The same SoAdRoutingGroup shall not be referenced by multiple SoAd

<span id="page-156-4"></span>**[ECUC\_SoAd\_00117] Definition of EcucReferenceDef SoAdRxRoutingGroupRef**

**Description** Reference to the routing group. Mandatory if the parent SoAdSocketRoute contains more than one SoAdSocketRouteDest."

SocketRouteDest of the same SoAdSocketRoute.

**[ECUC\_SoAd\_00007] Definition of EcucParamConfContainerDef SoAdPduRoute**

157 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Parameter Name** SoAdRxPduRef **Parent Container** [SoAdSocketRouteDest](#page-154-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parameter Name** SoAdRxRoutingGroupRef **Parent Container** [SoAdSocketRouteDest](#page-154-1)

**Type** Reference to [SoAdRoutingGroup](#page-163-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

<span id="page-156-0"></span>**10.2.14 SoAdPduRoute**

**Value Configuration Class**

**Value Configuration Class**

c

d

c

d

**Description** Reference to the global PDU structure

**Container Name** SoAdPduRoute **Parent Container** [SoAdConfig](#page-125-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**lectionSemantics** d

c

**Range**

c

**Description** Describes the path of a PDU from an upper layer of the SoAd to the socket in the TCP/

CONNECTION\_ID\_16.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SoAdTxPduCollectionSemantics

**Type** EcucEnumerationParamDef

**Default value** [SOAD\\_COLLECT\\_QUEUED](#page-157-3)

BEST

**Parent Container** [SoAdPduRoute](#page-157-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

[SoAdTxPduCollectionSemantics](#page-157-1) 1 [\[ECUC\\_SoAd\\_00160\]](#page-157-2) [SoAdTxPduId](#page-158-0) 1 [\[ECUC\\_SoAd\\_00031\]](#page-158-1) [SoAdTxUpperLayerType](#page-158-2) 1 [\[ECUC\\_SoAd\\_00118\]](#page-158-3) [SoAdTxPduRef](#page-158-4) 1 [\[ECUC\\_SoAd\\_00030\]](#page-158-5)

[SoAdPduRouteDest](#page-160-0) 1..\* Container which specifies the PDU route destination.

<span id="page-157-2"></span>**[ECUC\_SoAd\_00160] Definition of EcucEnumerationParamDef SoAdTxPduCol-**

**Description** Specifies if this PDU shall be collected using a queued or last-is-best semantics. This

TriggerTransmit set to TRUE.

SOAD\_COLLECT\_LAST\_IS\_

<span id="page-157-0"></span>IP stack for transmission. This PDU can consume meta data items of type SOCKET\_

parameter is only relevant if the PDU collection feature is enabled. Shall only be set to SOAD\_COLLECT\_LAST\_IS\_BEST if the related upper layer is configured with SoAdIf

<span id="page-157-3"></span>executes.

SOAD\_COLLECT\_QUEUED The PDU data will instantly be stored in the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SoAdSocketnPduUdpTxBufferMin, SoAdIfTriggerTransmit

158 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-157-1"></span>The PDU data will be fetched via <Up>\_[SoAd] [If]TriggerTransmit just before the transmission

context of the SoAd\_IfTransmit API.

<span id="page-158-1"></span>**[ECUC\_SoAd\_00031] Definition of EcucIntegerParamDef SoAdTxPduId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-158-3"></span>**[ECUC\_SoAd\_00118] Definition of EcucEnumerationParamDef SoAdTxUpper**

**Description** Specifies the upper layer interface type (must be "IF" in case of multiple PduRoutes).

<span id="page-158-2"></span>TP TP Interface

<span id="page-158-5"></span>**[ECUC\_SoAd\_00030] Definition of EcucReferenceDef SoAdTxPduRef** d

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-158-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

159 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-158-0"></span>**Pre-compile time** X All Variants

**Description** Tx PDU ID of the PDU coming from the PDU Router.

withAuto = true

**Parameter Name** SoAdTxPduId **Parent Container** [SoAdPduRoute](#page-157-0)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** SoAdTxUpperLayerType

**Type** EcucEnumerationParamDef

**Range** IF If Interface

**Parent Container** [SoAdPduRoute](#page-157-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** SoAdTxPduRef **Parent Container** [SoAdPduRoute](#page-157-0)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Description** Reference to the global PDU structure

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**LayerType** d

4

SoAdTxPduRef: EcucReferenceDef

+reference

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

SoAdTxUpperLayerType:

SoAdTxPduHeaderId: EcucIntegerParamDef min = 0 max = 4294967296 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdTxRoutingGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination +reference

SoAdTxUdpTriggerMode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdTxUdpTriggerTimeout: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.11: SoAd Pdu Route container**

**[ECUC\_SoAd\_00119] Definition of EcucParamConfContainerDef SoAdPduRoute**

160 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdTxSocketConnOrSocketConnBundleRef: EcucChoiceReferenceDef

SoAdTxPduCollectionSemantics: EcucEnumerationParamDef defaultValue = SOAD\_COLLECT\_QUEUED

SoAdTxPduId: EcucIntegerParamDef min = 0 max = 65535 withAuto = true symbolicNameValue = true

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> > TP: EcucEnumerationLiteralDef

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SOAD\_COLLECT\_QUEUED: EcucEnumerationLiteralDef

SOAD\_COLLECT\_LAST\_IS\_BEST: EcucEnumerationLiteralDef

> SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+literal

+literal

TRIGGER\_ALWAYS: EcucEnumerationLiteralDef TRIGGER\_NEVER: EcucEnumerationLiteralDef

EcucEnumerationParamDef IF: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+destination

**Scope / Dependency** scope: ECU

SoAdPduRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdPduRouteDest: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-159-0"></span>**10.2.15 SoAdPduRouteDest**

**Dest** d

c

<span id="page-160-0"></span>**Container Name** SoAdPduRouteDest **Parent Container** [SoAdPduRoute](#page-157-0)

**Parameter Name** SoAdTxPduHeaderId **Parent Container** [SoAdPduRouteDest](#page-160-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967296

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Specifies the PDU route destination.

**Parameter Name Multiplicity ECUC ID**

[SoAdTxPduHeaderId](#page-160-1) 0..1 [\[ECUC\\_SoAd\\_00120\]](#page-160-2) [SoAdTxUdpTriggerMode](#page-161-0) 0..1 [\[ECUC\\_SoAd\\_00136\]](#page-161-2) [SoAdTxUdpTriggerTimeout](#page-161-1) 0..1 [\[ECUC\\_SoAd\\_00150\]](#page-161-3) [SoAdTxRoutingGroupRef](#page-162-0) 0..\* [\[ECUC\\_SoAd\\_00123\]](#page-162-1) [SoAdTxSocketConnOrSocketConnBundleRef](#page-162-2) 1 [\[ECUC\\_SoAd\\_00034\]](#page-162-3)

<span id="page-160-2"></span>**[ECUC\_SoAd\_00120] Definition of EcucIntegerParamDef SoAdTxPduHeaderId** d

<span id="page-160-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Parameter shall be configured for SoAdPduRouteDest that is related to a SoAdSocketConnection belonging to a SoAdSocketConnectionGroup with SoAdPdu

**Description** ID to be sent on the TCP/IP connection if the PDU header option is enabled.

HeaderEnable set to TRUE.

161 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-161-2"></span>**[ECUC\_SoAd\_00136] Definition of EcucEnumerationParamDef SoAdTxUdpTrig-**

**Description** Specifies whether a PDU triggers the transmission of the nPduUdpTxBuffer. If this

**Range** TRIGGER\_ALWAYS PDU triggers the transmission

This parameter is only relevant for UDP connections.

<span id="page-161-0"></span>parameter is set to TRIGGER\_NEVER, SoAd shall use an nPduUdpTxBuffer for the related socket connection. nPduUdpTxBuffer can only be used for upper layers with IF API, i.e. this parameter shall only be set to TRIGGER\_NEVER if all upper layers belonging to the related socket connection have SoAdTxUpperLayerType set to "IF".

TRIGGER\_NEVER PDU does not trigger the transmission

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-161-1"></span>this PDU is put into the buffer. This optional parameter is only relevant if SoAdTxUdp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SoAdSocketProtocol, SoAdTxUpperLayerType

<span id="page-161-3"></span>**[ECUC\_SoAd\_00150] Definition of EcucFloatParamDef SoAdTxUdpTriggerTime-**

**Description** Specifies the timeout in [s] the nPduUdpTxBuffer shall be transmitted at the latest after

5

162 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

TriggerMode is TRIGGER\_NEVER.

**gerMode** d

**Parameter Name** SoAdTxUdpTriggerMode **Parent Container** [SoAdPduRouteDest](#page-160-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** SoAdTxUdpTriggerTimeout **Parent Container** [SoAdPduRouteDest](#page-160-0)

**Type** EcucFloatParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**out** d

<span id="page-162-0"></span>4

<span id="page-162-1"></span>**[ECUC\_SoAd\_00123] Definition of EcucReferenceDef SoAdTxRoutingGroupRef**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-2"></span>PDU is to be sent on. The reference to a SocketConnectionGroup shall only be used

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-3"></span>**[ECUC\_SoAd\_00034] Definition of EcucChoiceReferenceDef SoAdTxSocket**

**Description** Choice Reference to a SocketConnection or to a SocketConnectionGroup on which the

**Type** Choice reference to [ [SoAdSocketConnection,](#page-137-1) [SoAdSocketConnectionGroup](#page-127-0) ]

dependency: SoAdTxUpperLayerType

163 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

for upper layers with IF API.

dependency: SoAdTxUdpTriggerMode

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**ConnOrSocketConnBundleRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [SoAdPduRouteDest](#page-160-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SoAdTxRoutingGroupRef **Parent Container** [SoAdPduRouteDest](#page-160-0)

**Description** Reference to the routing group.

**Type** Reference to [SoAdRoutingGroup](#page-163-1)

**Parameter Name** SoAdTxSocketConnOrSocketConnBundleRef

c

d

c

c

<span id="page-163-0"></span>**10.2.16 SoAdRoutingGroup**

**Container Name** SoAdRoutingGroup **Parent Container** [SoAdConfig](#page-125-1)

**Parameter Name** SoAdRoutingGroupId **Parent Container** [SoAdRoutingGroup](#page-163-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Description** Unique ID of Routing Group

**Group** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**[ECUC\_SoAd\_00109] Definition of EcucParamConfContainerDef SoAdRouting**

**Description** Each container describes a specific routing group which can be enabled or disabled. A

<span id="page-163-3"></span>**[ECUC\_SoAd\_00121] Definition of EcucIntegerParamDef SoAdRoutingGroupId** d

<span id="page-163-2"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

[SoAdRoutingGroupId](#page-163-2) 1 [\[ECUC\\_SoAd\\_00121\]](#page-163-3) [SoAdRoutingGroupIsEnabledAtInit](#page-164-0) 1 [\[ECUC\\_SoAd\\_00122\]](#page-164-2) [SoAdRoutingGroupTxTriggerable](#page-164-1) 1 [\[ECUC\\_SoAd\\_00146\]](#page-164-3)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

164 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

withAuto = true

<span id="page-163-1"></span>routing group consists of PDUs. Routing of PDUs can either be forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a SoAd

PduRoute or the other way around specified by a SoAdSocketRoute.

<span id="page-164-2"></span>**[ECUC\_SoAd\_00122] Definition of EcucBooleanParamDef SoAdRoutingGroupIs**

**Description** If set to true this routing group will be enabled after initializing the SoAd module (i.e.

<span id="page-164-3"></span>**[ECUC\_SoAd\_00146] Definition of EcucBooleanParamDef SoAdRoutingGroupTx**

**Description** Specifies if the If-TxPDUs related to the PduRouteDest containers referenced by this

**Link time** –

**Post-build time** –

165 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-164-1"></span>routing group can be triggered via SoAd\_IfRoutingGroupTransmit (TRUE) or not

<span id="page-164-0"></span>enabled in the SoAd\_Init function).

**EnabledAtInit** d

**Parameter Name** SoAdRoutingGroupIsEnabledAtInit

**Parameter Name** SoAdRoutingGroupTxTriggerable

(FALSE).

**Parent Container** [SoAdRoutingGroup](#page-163-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SoAdRoutingGroup](#page-163-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Triggerable** d

c

c

SoAdRoutingGroupId: EcucIntegerParamDef

SoAdRoutingGroupIsEnabledAtInit: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

SoAdRoutingGroupTxTriggerable: EcucBooleanParamDef defaultValue = false

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

**Figure 10.12: SoAd Routing Group container**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[2\]](#page-12-4).

166 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-165-0"></span>**10.3 Published Information**

<span id="page-166-1"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_-

SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341

167 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_- 00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_- 00164, SRS\_BSW\_00325, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_- 00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_- 00330, SRS\_BSW\_00331, SRS\_BSW\_00172, SRS\_BSW\_00010,

<span id="page-166-0"></span>**[SWS\_SoAd\_NA\_00296]**

<span id="page-167-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

[\[SWS\\_SoAd\\_00764\]](#page-50-2)

none

**TOSAR Release R23-11**

[\[SWS\\_SoAd\\_00775\]](#page-40-3) [\[SWS\\_SoAd\\_00776\]](#page-28-2)

<span id="page-167-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-167-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-167-4"></span>**B.1.3 Deleted Specification Items in R23-11**

**TOSAR Release R24-11**

[\[ECUC\\_SoAd\\_00178\]](#page-132-3) [\[SWS\\_SoAd\\_00777\]](#page-50-3)

<span id="page-167-6"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-167-7"></span>**B.2.2 Changed Specification Items in R24-11**

[00773\]](#page-40-1) [\[SWS\\_SoAd\\_00774\]](#page-40-2) [\[SWS\\_SoAd\\_00775\]](#page-40-3)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-167-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[SWS\\_SoAd\\_00771\]](#page-38-1) [\[SWS\\_SoAd\\_00772\]](#page-39-1) [\[SWS\\_SoAd\\_00773\]](#page-40-1) [\[SWS\\_SoAd\\_00774\]](#page-40-2)

[\[SWS\\_SoAd\\_00197\]](#page-36-1) [\[SWS\\_SoAd\\_00559\]](#page-38-0) [\[SWS\\_SoAd\\_00563\]](#page-37-1) [\[SWS\\_SoAd\\_00692\]](#page-91-1)

<span id="page-167-5"></span>**B.2 Traceable item history of this document according to AU-**

[\[ECUC\\_SoAd\\_00003\]](#page-116-2) [\[ECUC\\_SoAd\\_00008\]](#page-152-4) [\[ECUC\\_SoAd\\_00130\]](#page-126-1) [\[ECUC\\_SoAd\\_-](#page-122-2) [00168\]](#page-122-2) [\[SWS\\_SoAd\\_00180\]](#page-96-4) [\[SWS\\_SoAd\\_00181\]](#page-98-2) [\[SWS\\_SoAd\\_00504\]](#page-90-2) [\[SWS\\_SoAd\\_-](#page-21-0) [00689\]](#page-21-0) [\[SWS\\_SoAd\\_00692\]](#page-91-1) [\[SWS\\_SoAd\\_00764\]](#page-50-2) [\[SWS\\_SoAd\\_00772\]](#page-39-1) [\[SWS\\_SoAd\\_-](#page-40-1)

168 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-168-0"></span>**B.2.3 Deleted Specification Items in R24-11**

169 of 169 Document ID 416: AUTOSAR\_CP\_SWS\_SocketAdaptor

[ECUC\_SoAd\_00176] [ECUC\_SoAd\_00177]