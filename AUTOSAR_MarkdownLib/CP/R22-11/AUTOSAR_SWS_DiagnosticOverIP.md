**Document Title** Specification of Diagnostic over

**Document Change History**

1 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

• No content changes

E\_NOT\_OK

• Editorial changes

incorporated

with ISO 13400

• Most APIs reporting development errors no longer return with

• Removed obsolete elements

• CONC 649 DoIP Extension fully

• Added internal tester support • Harmonized IP interface concept

• Duplicate service IDs fixed • Harmonized error classification

IP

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

**Document Identification No** 418

• Introduced CONC 649 DoIP Extension in draft state

addresses could be used

Final to published

vehicle announcements

of DoIP target addresses • DoIP header file clean-up

• Minor corrections / clarifications / editorial changes; for details please refer to the ChangeDocumentation • Changed Document Status from

• Updated the functionality to receive

• Support to add an increased number

• Minor corrections / clarifications / editorial changes; for details please refer to the ChangeDocumentation

• Support for DoIP UDP Connections with limited broadcast IP addresses

• Support for Further Action Code values for vehicle identification and

• Alignment of routing activation confirmation with ISO 13400

• Support for DoIP Activation line

• Harmonization of identical APIs

• DET Renaming and Extension

• Support for parallel diagnostic

functions within BSW

• Support for UDP multicast vehicle

vehicle announcement

• Editorial changes

announcement • Introduction of reliable TxConfirmation

Incorporation

sessions

2 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

switch

• Updated the functionality of routing activation for security use-cases • Increased multiplicity of DoIP target address so more than 255 DoIP

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Harmonization of identical APIs

• Handling UUDT messages within

• Harmonization of identical APIs • Multiplicity of some configuration parameters were updated

• Formalization of Service Interfaces • Revised return values of Service

• Harmonization of callback functions and configuration parameter names

within BSW

• Editorial changes

• Editorial changes

Interfaces • Editorial changes

• Initial Release

3 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

DoIP

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-20-0) 21

[7.1 DoIP usage scenarios](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1 DoIP Internal Tester Functionality Extension \(DRAFT\)](#page-21-0) . . . . 22 [7.2 Connection establishment](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3 DoIP Message layout according ISO 13400-2](#page-26-0) . . . . . . . . . . . . . . 27 [7.3.1 Generic DoIP header](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.2 Payload types](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.2.1 Generic acknowledge](#page-28-1) . . . . . . . . . . . . . . . . . 29 [7.3.2.2 Vehicle Identification](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [7.3.2.3 Routing activation](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [7.3.2.4 Alive check](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.3.2.5 Node information](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [7.3.2.6 Diagnostic Message](#page-41-0) . . . . . . . . . . . . . . . . . . 42

[7.4 UDP communication](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.5 TCP communication](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.5.1 Reception of a TCP DoIP message](#page-45-1) . . . . . . . . . . . . . . 46 [7.5.2 Transmission of a TCP DoIP message](#page-48-0) . . . . . . . . . . . . . 49 [7.6 Error classification](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6.1 Development Errors](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6.2 Runtime Errors](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6.3 Transient Faults](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6.4 Production Errors](#page-50-4) . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6.5 Extended Production Errors](#page-50-5) . . . . . . . . . . . . . . . . . . . 51

5 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

[4.1 Applicability to car domains](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Socket Adaptor \(SoAd\)](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Pdu Router \(PduR\)](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.3 Diagnostic Communication Manager \(Dcm\)](#page-13-1) . . . . . . . . . . . . . . . 14 [5.4 Default Error Tracer \(Det\)](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5 File structure](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5.1 Code file structure](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related standards and norms](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3 Related specification](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8 API specification](#page-51-0) 52

[9 Sequence diagrams](#page-79-0) 80

[10 Configuration specification](#page-84-0) 85

6 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

[9.1 UDP DoIP communication](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [9.2 Rx TCP message](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.3 Tx TCP message](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.4 Activation Line Handling - Active](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [9.5 Activation Line Handling - Inactive](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84

[8.1 Imported types](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2 Type definitions](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.1 DoIP\\_ConfigType](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3 Function definitions](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1 DoIP\\_TpTransmit](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.2 DoIP\\_TpCancelTransmit](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [8.3.3 DoIP\\_TpCancelReceive](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.3.4 DoIP\\_IfTransmit](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.5 DoIP\\_IfCancelTransmit](#page-56-1) . . . . . . . . . . . . . . . . . . . . . 57 [8.3.6 DoIP\\_Init](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.3.7 DoIP\\_GetVersionInfo](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . 58 [8.3.8 DoIP\\_ActivationLineSwitch](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [8.3.9 DoIP\\_ TriggerVehicleAnnouncement](#page-58-1) . . . . . . . . . . . . . . 59 [8.4 Call-back notifications](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.4.1 DoIP\\_SoAdTpCopyTxData](#page-59-1) . . . . . . . . . . . . . . . . . . . 60 [8.4.2 DoIP\\_SoAdTpTxConfirmation](#page-61-0) . . . . . . . . . . . . . . . . . 62 [8.4.3 DoIP\\_SoAdTpCopyRxData](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [8.4.4 DoIP\\_SoAdTpStartOfReception](#page-63-0) . . . . . . . . . . . . . . . . 64 [8.4.5 DoIP\\_SoAdTpRxIndication](#page-64-0) . . . . . . . . . . . . . . . . . . . 65 [8.4.6 DoIP\\_SoAdIfRxIndication](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66 [8.4.7 DoIP\\_SoAdIfTxConfirmation](#page-65-1) . . . . . . . . . . . . . . . . . . 66 [8.4.8 DoIP\\_SoConModeChg](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [8.4.9 DoIP\\_LocalIpAddrAssignmentChg](#page-67-0) . . . . . . . . . . . . . . . 68 [8.5 Scheduled functions](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.5.1 DoIP\\_MainFunction](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . 68 [8.6 Expected Interfaces](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.6.1 Mandatory Interfaces](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . 69 [8.6.2 Optional Interfaces](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.6.3 Configurable interfaces](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [8.6.3.1 <User>\\_DoIPGetPowerModeCallback](#page-70-1) . . . . . . . . 71 [8.6.3.2 <User>\\_DoIPRoutingActivationConfirmation](#page-70-2) . . . . . 71 [8.6.3.3 <User>\\_DoIPRoutingActivationAuthentication](#page-71-0) . . . . 72 [8.6.3.4 <User>\\_DoIPTriggerGidSyncCallback](#page-72-0) . . . . . . . . 73 [8.6.3.5 <User>\\_DoIPGetGidCallback](#page-72-1) . . . . . . . . . . . . . 73 [8.6.3.6 <User>\\_DoIPGetFurtherActionByteCallback](#page-73-0) . . . . . 74 [8.6.4 DoIP Service Component](#page-73-1) . . . . . . . . . . . . . . . . . . . . 74

[10.1 How to read this chapter](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2 Configuration and configuration parameters](#page-84-2) . . . . . . . . . . . . . . . 85 [10.2.1 Variants](#page-84-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2.2 DoIP](#page-84-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2.3 DoIPGeneral](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [10.2.4 DoIPFurtherActionByteCallback](#page-91-0) . . . . . . . . . . . . . . . . 92 [10.2.5 DoIPGetGidCallback](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.6 DoIPPowerModeCallback](#page-92-0) . . . . . . . . . . . . . . . . . . . . 93 [10.2.7 DoIPTriggerGidSyncCallback](#page-93-0) . . . . . . . . . . . . . . . . . . 94 [10.2.8 DoIPConfigSet](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.2.9 DoIPInterface](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [10.2.10 DoIPChannel](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.11 DoIPPduRRxPdu](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.12 DoIPPduRTxPdu](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.2.13 DoIPConnections](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.14 DoIPTargetAddress](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.15 DoIPTcpConnection](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.16 DoIPSoAdTcpRxPdu](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . 111 [10.2.17 DoIPSoAdTcpTxPdu](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . 112 [10.2.18 DoIPUdpConnection](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . 113 [10.2.19 DoIPSoAdUdpRxPdu](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . 113 [10.2.20 DoIPSoAdUdpTxPdu](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [10.2.21 DoIPUdpVehicleAnnouncementConnection](#page-114-0) . . . . . . . . . . 115 [10.2.22 DoIPSoAdUdpVehicleAnnouncementTxPdu](#page-115-0) . . . . . . . . . 116 [10.2.23 DoIPRoutingActivation](#page-115-1) . . . . . . . . . . . . . . . . . . . . . 116 [10.2.24 DoIPRoutingActivationAuthenticationCallback](#page-118-0) . . . . . . . . 119 [10.2.25 DoIPRoutingActivationConfirmationCallback](#page-119-0) . . . . . . . . . 120 [10.2.26 DoIPTester](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.3 Published Information](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 123

7 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-7-0"></span>**1 Introduction and functional overview**

the AUTOSAR Basic Software module Diagnostic over IP (DoIP).

ments set.

The intent of this document is to specify the functionality, API and the configuration of

For detailed introduction and information about DoIP please refer to ISO 13400 docu-

AUTOSAR as SW standard can provide a standardized solution of the ISO DoIP spec-

<span id="page-7-1"></span>**Figure 1.1: DoIP in the AUTOSAR ComStack Stack Architecture**

8 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

ification in the already existing Ethernet architecture as depict in [Figure](#page-7-1) [1.1.](#page-7-1)

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

Abbreviation / Acronym: Description:

EID Entity identifier GID Group identifier

IP Internet Protocol

ARP Address Resolution Protocol

DHCP Diagnostic Host Configuration Protocol

ICMP Internet Control Message Protocol

TCP/IP A family of communication protocols used in computer

9 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

networks

IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 TCP Transmission Control Protocol

VIN Vehicle Identification Number UDP User Datagram Protocol

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SWS\_SocketAdaptor

<span id="page-9-5"></span>[2] Specification of Socket Adaptor

<span id="page-9-6"></span>[3] Specification of TCP/IP Stack AUTOSAR\_SWS\_TcpIp

<span id="page-9-7"></span>[4] Specification of PDU Router

<http://www.iso.org>

<span id="page-9-11"></span>[8] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-9-3"></span>**3.3 Related specification**

AUTOSAR\_SWS\_PDURouter

<span id="page-9-9"></span>[6] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-9-2"></span>**3.2 Related standards and norms**

General), which is also valid for the DoIP module.

required specification for the DoIP module.

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-4"></span>[1] General Specification of Basic Software Modules

<span id="page-9-8"></span>[5] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager

<span id="page-9-10"></span>[7] Road vehicles – Diagnostic communication over Internet Protocol (DoIP)

1. ISO 13400-2, Road vehicles - Diagnostic communication over Internet Protocol

AUTOSAR provides a General Specification on Basic Software modules [\[1\]](#page-9-4) (SWS BSW

Thus, the specification SWS BSW General [\[1\]](#page-9-4) shall be considered as additional and

10 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

(DoIP) - Part 2: Transport protocol and network layer services

<span id="page-10-0"></span>**4 Constraints and assumptions**

The DoIP basic software module may be used for all car domains.

11 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-10-1"></span>**4.1 Applicability to car domains**

<span id="page-11-0"></span>**5 Dependencies to other modules**

are called by the DoIP module.

This section describes the relations and dependencies between the DoIP module and other AUTOSAR Basic Software modules. It describes briefly the services and interfaces required from other modules and how they call the DoIP module and how they

12 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

SoAd\_ReadDhcpHostNameOption

SoAd\_GetSoConId

SoAd\_CloseSoCon

SoAd\_OpenSoCon

SoAd\_WriteDhcpHostNameOption

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«optional»

«optional»

«mandatory»

Dcm\_GetVin

SoAd\_ReleaseIpAddrAssignment

SoAd\_RequestIpAddrAssignment

Det\_ReportError

«derived\_generic\_interface» PduR\_DoIPIfTxConfirmation

«derived\_generic\_interface» SoAd\_TpTransmit

«derived\_generic\_interface» PduR\_DoIPTpTxConfirmation

«derived\_generic\_interface» PduR\_DoIPTpCopyTxData «derived\_generic\_interface» PduR\_DoIPTpCopyRxData

SoAd\_GetPhysAddr

«derived\_generic\_interface» SoAd\_IfTransmit

«derived\_generic\_interface» PduR\_DoIPTpStartOfReception

«derived\_generic\_interface» PduR\_DoIPTpRxIndication

«module» DoIP

DoIP\_Types

DoIP\_TpCancelTransmit

DoIP\_LocalIpAddrAssignmentChg

DoIP\_TpCancelReceive

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

DoIP\_ActivationLineSwitch

DoIP\_TriggerVehicleAnnouncement

DoIP\_GetVersionInfo

DoIP\_Init

DoIP\_MainFunction

DoIP\_SoConModeChg

«derived\_generic\_interface» DoIP\_SoAdTpCopyTxData «derived\_generic\_interface» DoIP\_SoAdTpCopyRxData

«derived\_generic\_interface» DoIP\_TpTransmit

«derived\_generic\_interface» DoIP\_SoAdIfTxConfirmation «derived\_generic\_interface» DoIP\_SoAdIfRxIndication

«derived\_generic\_interface» DoIP\_IfTransmit

«derived\_generic\_interface» DoIP\_IfCancelTransmit

<span id="page-12-0"></span>**5.1 Socket Adaptor (SoAd)**

«derived\_generic\_interface» DoIP\_SoAdTpStartOfReception «derived\_generic\_interface» DoIP\_SoAdTpRxIndication «derived\_generic\_interface» DoIP\_SoAdTpTxConfirmation

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

**Figure 5.1: DoIPBSWInterfaces**

The Socket Adaptor [\[2\]](#page-9-5) is the lower layer module of the DoIP module. It provides:

13 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

«realize»

• Interfaces and callbacks for Socket connection establishment and notification

The Socket Adaptor is the interfacing module for the TCP/IP Stack [\[3\]](#page-9-6) that supports IP, TCP, UDP,IPv4, IPv6 and address assignment mechanisms like AutoIP and DHCP.

The Pdu Router [\[4\]](#page-9-7) is the module used by the DoIP module to connect to the rest of

• Forward diagnostic messages from the DoIP module to other modules (i.e. inter-

• Forward diagnostic messages from Dcm or other TP modules to the DoIP mod-

The PduR is the module to route the diagnostic message from the DoIP module to their

The Diagnostic Communication Manager [\[5\]](#page-9-8) is the module providing the VIN to the Do IP module. Additionally the Dcm will execute the ECU local diagnostic routed via Pdu

If the configuration parameter DoIPDevelopmentErrorDetect is set to true and a DoIP API is called with incorrect parameters, the Default Error Tracer [\[6\]](#page-9-9) is called with an

For details refer to chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral [\[1\]](#page-9-4).

14 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

• Transmission of Data via multiple socket connection

<span id="page-13-1"></span>**5.3 Diagnostic Communication Manager (Dcm)**

• Reception of Data via multiple socket connection

• Notification on Socket status changes

<span id="page-13-0"></span>**5.2 Pdu Router (PduR)**

according destination and back.

ule.

R.

error ID.

<span id="page-13-3"></span>**5.5 File structure**

<span id="page-13-4"></span>**5.5.1 Code file structure**

the communication stack. It provides:

nal Dcm or other TP module)

<span id="page-13-2"></span>**5.4 Default Error Tracer (Det)**

• Notification on IP Address status changes

[\[SWS\\_DoIP\\_00027\]](#page-57-2)

[\[SWS\\_DoIP\\_00027\]](#page-57-2)

[\[SWS\\_DoIP\\_00022\]](#page-54-2) [\[SWS\\_DoIP\\_00023\]](#page-54-3) [\[SWS\\_DoIP\\_00024\]](#page-55-1) [\[SWS\\_DoIP\\_00026\]](#page-57-3) [\[SWS\\_DoIP\\_00031\]](#page-59-2) [\[SWS\\_DoIP\\_00032\]](#page-61-1) [\[SWS\\_DoIP\\_00033\]](#page-62-1) [\[SWS\\_DoIP\\_00037\]](#page-63-1) [\[SWS\\_DoIP\\_00038\]](#page-64-1) [\[SWS\\_DoIP\\_00197\]](#page-44-1) [\[SWS\\_DoIP\\_00198\]](#page-44-2) [\[SWS\\_DoIP\\_00200\]](#page-47-0) [\[SWS\\_DoIP\\_00207\]](#page-45-2) [\[SWS\\_DoIP\\_00208\]](#page-45-3) [\[SWS\\_DoIP\\_00209\]](#page-46-0) [\[SWS\\_DoIP\\_00210\]](#page-46-1) [\[SWS\\_DoIP\\_00212\]](#page-46-2) [\[SWS\\_DoIP\\_00214\]](#page-46-3) [\[SWS\\_DoIP\\_00216\]](#page-47-1) [\[SWS\\_DoIP\\_00217\]](#page-47-2) [\[SWS\\_DoIP\\_00218\]](#page-46-4) [\[SWS\\_DoIP\\_00219\]](#page-47-3) [\[SWS\\_DoIP\\_00220\]](#page-48-1) [\[SWS\\_DoIP\\_00221\]](#page-47-4)

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-2"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-14-3"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-14-1"></span>**[SRS\_Eth\_00024]** DoIP messages shall be

**Requirement Description Satisfied by**

a function to read out the version information of a dedicated module implementation

Modules shall apply a naming rule for enabling/disabling the

15 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

existence of the API

bi-directionally routed

[\[SWS\\_DoIP\\_00223\]](#page-48-2) [\[SWS\\_DoIP\\_00224\]](#page-48-3) [\[SWS\\_DoIP\\_00225\]](#page-48-4) [\[SWS\\_DoIP\\_00226\]](#page-48-5) [\[SWS\\_DoIP\\_00228\]](#page-49-0) [\[SWS\\_DoIP\\_00229\]](#page-48-6) [\[SWS\\_DoIP\\_00230\]](#page-48-7) [\[SWS\\_DoIP\\_00231\]](#page-49-1) [\[SWS\\_DoIP\\_00232\]](#page-49-2) [\[SWS\\_DoIP\\_00233\]](#page-49-3) [\[SWS\\_DoIP\\_00244\]](#page-65-2) [\[SWS\\_DoIP\\_00245\]](#page-65-3) [\[SWS\\_DoIP\\_00253\]](#page-47-5) [\[SWS\\_DoIP\\_00254\]](#page-49-4) [\[SWS\\_DoIP\\_00257\]](#page-49-5) [\[SWS\\_DoIP\\_00259\]](#page-47-6) [\[SWS\\_DoIP\\_00260\]](#page-46-5) [\[SWS\\_DoIP\\_00277\]](#page-56-2) [\[SWS\\_DoIP\\_00278\]](#page-56-3) [\[SWS\\_DoIP\\_00279\]](#page-49-6) [\[SWS\\_DoIP\\_00284\]](#page-48-8) [\[SWS\\_DoIP\\_00311\]](#page-47-7)

[\[SWS\\_DoIP\\_00004\]](#page-27-1) [\[SWS\\_DoIP\\_00005\]](#page-27-2) [\[SWS\\_DoIP\\_00006\]](#page-27-3) [\[SWS\\_DoIP\\_00007\]](#page-27-4) [\[SWS\\_DoIP\\_00008\]](#page-27-5) [\[SWS\\_DoIP\\_00009\]](#page-28-2) [\[SWS\\_DoIP\\_00010\]](#page-28-3) [\[SWS\\_DoIP\\_00012\]](#page-29-0) [\[SWS\\_DoIP\\_00013\]](#page-29-1) [\[SWS\\_DoIP\\_00014\]](#page-29-2) [\[SWS\\_DoIP\\_00016\]](#page-29-3) [\[SWS\\_DoIP\\_00017\]](#page-29-4) [\[SWS\\_DoIP\\_00018\]](#page-29-5) [\[SWS\\_DoIP\\_00019\]](#page-29-6) [\[SWS\\_DoIP\\_00292\]](#page-29-7) [\[SWS\\_DoIP\\_00293\]](#page-34-1)

16 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**[SRS\_Eth\_00025]** Valid DoIP messages shall be recognized

[\[SWS\\_DoIP\\_00015\]](#page-30-1) [\[SWS\\_DoIP\\_00050\]](#page-72-2) [\[SWS\\_DoIP\\_00051\]](#page-72-3) [\[SWS\\_DoIP\\_00056\]](#page-76-0) [\[SWS\\_DoIP\\_00057\]](#page-77-0) [\[SWS\\_DoIP\\_00059\]](#page-30-2) [\[SWS\\_DoIP\\_00060\]](#page-30-3) [\[SWS\\_DoIP\\_00061\]](#page-30-4) [\[SWS\\_DoIP\\_00062\]](#page-30-5) [\[SWS\\_DoIP\\_00063\]](#page-30-6) [\[SWS\\_DoIP\\_00064\]](#page-31-0) [\[SWS\\_DoIP\\_00065\]](#page-31-1) [\[SWS\\_DoIP\\_00066\]](#page-31-2) [\[SWS\\_DoIP\\_00067\]](#page-31-3) [\[SWS\\_DoIP\\_00068\]](#page-31-4) [\[SWS\\_DoIP\\_00069\]](#page-31-5) [\[SWS\\_DoIP\\_00070\]](#page-31-6) [\[SWS\\_DoIP\\_00071\]](#page-32-0) [\[SWS\\_DoIP\\_00072\]](#page-32-1) [\[SWS\\_DoIP\\_00073\]](#page-33-0) [\[SWS\\_DoIP\\_00074\]](#page-33-1) [\[SWS\\_DoIP\\_00075\]](#page-33-2) [\[SWS\\_DoIP\\_00076\]](#page-24-0) [\[SWS\\_DoIP\\_00077\]](#page-33-3) [\[SWS\\_DoIP\\_00078\]](#page-33-4) [\[SWS\\_DoIP\\_00079\]](#page-33-5) [\[SWS\\_DoIP\\_00080\]](#page-33-6) [\[SWS\\_DoIP\\_00081\]](#page-33-7) [\[SWS\\_DoIP\\_00082\]](#page-33-8) [\[SWS\\_DoIP\\_00083\]](#page-33-9) [\[SWS\\_DoIP\\_00084\]](#page-34-2) [\[SWS\\_DoIP\\_00086\]](#page-34-3) [\[SWS\\_DoIP\\_00087\]](#page-34-4) [\[SWS\\_DoIP\\_00088\]](#page-34-5) [\[SWS\\_DoIP\\_00089\]](#page-34-6) [\[SWS\\_DoIP\\_00205\]](#page-24-1) [\[SWS\\_DoIP\\_00263\]](#page-77-1) [\[SWS\\_DoIP\\_00264\]](#page-77-2) [\[SWS\\_DoIP\\_00287\]](#page-53-3) [\[SWS\\_DoIP\\_00288\]](#page-73-2) [\[SWS\\_DoIP\\_00289\]](#page-78-0) [\[SWS\\_DoIP\\_00290\]](#page-78-1) [\[SWS\\_DoIP\\_00291\]](#page-34-7)

**Requirement Description Satisfied by**

17 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-16-0"></span>**[SRS\_Eth\_00026]** DoIP Vehicle Identification shall be provided

[\[SWS\\_DoIP\\_00121\]](#page-41-1) [\[SWS\\_DoIP\\_00122\]](#page-41-2) [\[SWS\\_DoIP\\_00123\]](#page-41-3) [\[SWS\\_DoIP\\_00124\]](#page-41-4) [\[SWS\\_DoIP\\_00125\]](#page-41-5) [\[SWS\\_DoIP\\_00126\]](#page-42-0) [\[SWS\\_DoIP\\_00127\]](#page-42-1) [\[SWS\\_DoIP\\_00128\]](#page-42-2) [\[SWS\\_DoIP\\_00129\]](#page-42-3) [\[SWS\\_DoIP\\_00130\]](#page-42-4) [\[SWS\\_DoIP\\_00131\]](#page-42-5) [\[SWS\\_DoIP\\_00132\]](#page-43-0) [\[SWS\\_DoIP\\_00133\]](#page-43-1) [\[SWS\\_DoIP\\_00134\]](#page-43-2) [\[SWS\\_DoIP\\_00135\]](#page-44-3) [\[SWS\\_DoIP\\_00136\]](#page-44-4) [\[SWS\\_DoIP\\_00137\]](#page-44-5) [\[SWS\\_DoIP\\_00138\]](#page-44-6) [\[SWS\\_DoIP\\_00173\]](#page-42-6)

[\[SWS\\_DoIP\\_00002\]](#page-24-2) [\[SWS\\_DoIP\\_00039\]](#page-66-1) [\[SWS\\_DoIP\\_00040\]](#page-67-3) [\[SWS\\_DoIP\\_00058\]](#page-24-3) [\[SWS\\_DoIP\\_00085\]](#page-25-0) [\[SWS\\_DoIP\\_00115\]](#page-25-1) [\[SWS\\_DoIP\\_00201\]](#page-22-1) [\[SWS\\_DoIP\\_00202\]](#page-23-0) [\[SWS\\_DoIP\\_00204\]](#page-23-1) [\[SWS\\_DoIP\\_00234\]](#page-23-2) [\[SWS\\_DoIP\\_00235\]](#page-23-3) [\[SWS\\_DoIP\\_00241\]](#page-24-4) [\[SWS\\_DoIP\\_00243\]](#page-24-5) [\[SWS\\_DoIP\\_00296\]](#page-23-4) [\[SWS\\_DoIP\\_00297\]](#page-32-2) [\[SWS\\_DoIP\\_00298\]](#page-32-3) [\[SWS\\_DoIP\\_00306\]](#page-23-5) [\[SWS\\_DoIP\\_00358\]](#page-24-6)

[\[SWS\\_DoIP\\_00154\]](#page-25-2) [\[SWS\\_DoIP\\_00155\]](#page-26-1) [\[SWS\\_DoIP\\_00156\]](#page-26-2)

[\[SWS\\_DoIP\\_00047\]](#page-70-3) [\[SWS\\_DoIP\\_00054\]](#page-73-3) [\[SWS\\_DoIP\\_00090\]](#page-39-1) [\[SWS\\_DoIP\\_00091\]](#page-39-2) [\[SWS\\_DoIP\\_00092\]](#page-39-3) [\[SWS\\_DoIP\\_00093\]](#page-39-4) [\[SWS\\_DoIP\\_00261\]](#page-74-0)

**Requirement Description Satisfied by**

<span id="page-17-3"></span>**[SRS\_Eth\_00027]** DoIP diagnostic message shall have a format

<span id="page-17-0"></span>**[SRS\_Eth\_00028]** Multiple DoIP sockets shall be

<span id="page-17-1"></span>**[SRS\_Eth\_00047]** DoIP shall be able to access the

<span id="page-17-2"></span>**[SRS\_Eth\_00080]** DoIP shall implement a

DHCP host name option.

mechanism to retrieve diagnostic power mode

18 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

allowed on a single port

[\[SWS\\_DoIP\\_00001\]](#page-24-7) [\[SWS\\_DoIP\\_00002\]](#page-24-2) [\[SWS\\_DoIP\\_00039\]](#page-66-1) [\[SWS\\_DoIP\\_00040\]](#page-67-3) [\[SWS\\_DoIP\\_00058\]](#page-24-3) [\[SWS\\_DoIP\\_00085\]](#page-25-0) [\[SWS\\_DoIP\\_00115\]](#page-25-1) [\[SWS\\_DoIP\\_00201\]](#page-22-1) [\[SWS\\_DoIP\\_00202\]](#page-23-0) [\[SWS\\_DoIP\\_00204\]](#page-23-1) [\[SWS\\_DoIP\\_00234\]](#page-23-2) [\[SWS\\_DoIP\\_00235\]](#page-23-3) [\[SWS\\_DoIP\\_00241\]](#page-24-4) [\[SWS\\_DoIP\\_00243\]](#page-24-5) [\[SWS\\_DoIP\\_00296\]](#page-23-4) [\[SWS\\_DoIP\\_00297\]](#page-32-2) [\[SWS\\_DoIP\\_00298\]](#page-32-3) [\[SWS\\_DoIP\\_00306\]](#page-23-5) [\[SWS\\_DoIP\\_00358\]](#page-24-6)

[\[SWS\\_DoIP\\_00094\]](#page-39-5) [\[SWS\\_DoIP\\_00095\]](#page-40-0) [\[SWS\\_DoIP\\_00096\]](#page-40-1) [\[SWS\\_DoIP\\_00097\]](#page-40-2) [\[SWS\\_DoIP\\_00098\]](#page-40-3) [\[SWS\\_DoIP\\_00099\]](#page-40-4) [\[SWS\\_DoIP\\_00100\]](#page-40-5)

[\[SWS\\_DoIP\\_00058\]](#page-24-3) [\[SWS\\_DoIP\\_00105\]](#page-35-0) [\[SWS\\_DoIP\\_00107\]](#page-36-0) [\[SWS\\_DoIP\\_00115\]](#page-25-1) [\[SWS\\_DoIP\\_00139\]](#page-38-1) [\[SWS\\_DoIP\\_00140\]](#page-38-2) [\[SWS\\_DoIP\\_00141\]](#page-38-3) [\[SWS\\_DoIP\\_00142\]](#page-25-3) [\[SWS\\_DoIP\\_00143\]](#page-25-4) [\[SWS\\_DoIP\\_00144\]](#page-25-5) [\[SWS\\_DoIP\\_00145\]](#page-25-6) [\[SWS\\_DoIP\\_00146\]](#page-25-7) [\[SWS\\_DoIP\\_00159\]](#page-25-8) [\[SWS\\_DoIP\\_00358\]](#page-24-6)

**Requirement Description Satisfied by**

to different testers

dynamically maintain connection

mechanism to retrieve Entity

mechanism to check if diagnostic testers are alive

19 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-18-0"></span>**[SRS\_Eth\_00081]** DoIP shall be able to

<span id="page-18-2"></span>**[SRS\_Eth\_00082]** DoIP shall implement a

<span id="page-18-1"></span>**[SRS\_Eth\_00083]** DoIP shall implement a

Status

[\[SWS\\_DoIP\\_00048\]](#page-70-4) [\[SWS\\_DoIP\\_00049\]](#page-71-1) [\[SWS\\_DoIP\\_00055\]](#page-74-1) [\[SWS\\_DoIP\\_00101\]](#page-35-1) [\[SWS\\_DoIP\\_00102\]](#page-35-2) [\[SWS\\_DoIP\\_00103\]](#page-35-3) [\[SWS\\_DoIP\\_00104\]](#page-35-4) [\[SWS\\_DoIP\\_00105\]](#page-35-0) [\[SWS\\_DoIP\\_00106\]](#page-35-5) [\[SWS\\_DoIP\\_00107\]](#page-36-0) [\[SWS\\_DoIP\\_00108\]](#page-36-1) [\[SWS\\_DoIP\\_00109\]](#page-36-2) [\[SWS\\_DoIP\\_00110\]](#page-36-3) [\[SWS\\_DoIP\\_00111\]](#page-36-4) [\[SWS\\_DoIP\\_00112\]](#page-37-0) [\[SWS\\_DoIP\\_00113\]](#page-37-1) [\[SWS\\_DoIP\\_00114\]](#page-37-2) [\[SWS\\_DoIP\\_00116\]](#page-38-4) [\[SWS\\_DoIP\\_00117\]](#page-35-6) [\[SWS\\_DoIP\\_00118\]](#page-38-5) [\[SWS\\_DoIP\\_00119\]](#page-38-6) [\[SWS\\_DoIP\\_00120\]](#page-38-7) [\[SWS\\_DoIP\\_00160\]](#page-36-5) [\[SWS\\_DoIP\\_00161\]](#page-36-6) [\[SWS\\_DoIP\\_00262\]](#page-76-1) [\[SWS\\_DoIP\\_00274\]](#page-37-3) [\[SWS\\_DoIP\\_00294\]](#page-26-3) [\[SWS\\_DoIP\\_00295\]](#page-26-4)

**Requirement Description Satisfied by**

20 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

activation mechanism

<span id="page-19-0"></span>**[SRS\_Eth\_00084]** DoIP shall implement routing

<span id="page-20-0"></span>**7 Functional specification**

about DoIP usage scenarios please refer to ISO 13400-1.

in the following chapters.

**1 [\[7\]](#page-9-10))**

<span id="page-20-1"></span>**7.1 DoIP usage scenarios**

with the environment (see [Figure](#page-21-1) [7.2\)](#page-21-1).

This specification provides the AUTOSAR representation of ISO 13400-2 as specified

This chapter gives only a brief overview of some use cases. For detailed information

The use cases for usage of DoIP differ from the single connection of external test equipment (see [Figure](#page-20-2) [7.1\)](#page-20-2) to a brought interconnectivity of the car or single ECUs

<span id="page-20-2"></span>**Figure 7.1: Connection of an external test equipment directly to the car (see ISO 13400-**

21 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

The DoIP is using for this interaction a protocol that executes several services within the single DoIP entities to fulfil the service related requirements of the DoIP ISO 13400 [\[7\]](#page-9-10):

• Vehicle identification and announcement: Is necessary to detect who is partici-

• Routing Activation: Allows that single Diagnostic Message pathes are activated or not to treat different protocols different (like UDS and OBD) and to also treat

• Node information: Provides general information of the single DoIP entity. Usually used by the testers to get the current DoIP protocol relevant information from the

<span id="page-21-1"></span>**Figure 7.2: Highly interconnected system of several Cars via the DoIP protocol (see ISO**

Note: Related to CONC\_649 DoIP Extension. Everything that is implemented in this

This usecase covers the possibility of in vehicle DoIP communication. The tester(s)

The requirement to be able to communicate with EXTERNAL and INTERNAL test

22 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-21-0"></span>**7.1.1 DoIP Internal Tester Functionality Extension (DRAFT)**

• Alive mechanism: Is used to maintain different tester connections

Some of the DoIP services are exemplarily:

pating in the DoIP communication

single testers different

single DoIPEntities

**13400-1 [\[7\]](#page-9-10))**

section is in DRAFT state.

can also reside within the vehicle network.

equipment via DoIP can be generalized as:

An ECU/DoIP node might be "multi-homed". I.e. it can have multiple logical IP inter-

In this case, the ECU shall be able to "communicate" on each of its IP interfaces via DoIP independently. I.e. DoIP functionalities on each IP interface have to be isolated

- An "Activation-Line-Low" trigger is something restricted to a certain IP interface. So not ALL DoIP connections on ALL interfaces are closed down then, but just the one aggregated to the IP interface for which an "Activation-Line-Low" happened. (so each

- During the routing activation, checks for a SA that has already been registered/activated shall also be restricted to that interface! So, it would be possible, that a tester with SA X can have a valid routing activation on two different interfaces (but not on two

DoIP communication on the vehicle internal IP interface typically differs from the one

- Internal IP interface is typically always active/enabled through the lifecycle of the ECU

- Internal IP interface therefore typically has no assigned "Activation-Line" semantics. I.e. on an abstract level for internal IP interface, the "Activation-Line" is always "high".

To break this down to the more general notion of "multi-homed" ECUs/DoIP nodes, this

o Whether Vehicle announcement shall be done or not (and when it shall be done)

This chapter describes the maintenance of the socket connections of the DoIp module

<span id="page-22-1"></span>**[SWS\_DoIP\_00201]** dThe DoIP module shall determine the DoIP Activation Line status by the calls to DoIP\_ActivationLineSwitch (uint8 InterfaceId, boolean \*Active) based on the value of the boolean parameter Active per DoIPInterface with a given InterfaceId. The Activation Line status is considered "active", if the boolean value in the call is set

23 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

- Internal IP interface has typically a static IP address assigned.

There shall be the possibility for a DoIP module (CP or AP) to

o Whether Activation Line functionality plays a role/is needed

faces (maybe sharing the same physical Ethernet interface/MAC address).

from each other. That f.i. means that:

interface has its own logical activation line)

different connections of the same interface)

- Configure on which interfaces it shall "work"

<span id="page-22-0"></span>**7.2 Connection establishment**

o Whether dynamic IP assignment shall take place

on the external interface:

- Per interface configure

means:

to TRUE. The Activation Line status is considered "inactive", if the boolean value in the

<span id="page-23-0"></span>**[SWS\_DoIP\_00202]** dIf data is received from SoAd or PduR (i.e. communication related interfaces are called) via PduIds related to a certain DoIPInterface configured with DoIPInterfaceActLineCtrl = TRUE, where the status of the Activation Line of this DoIPInterface is currently inactive, the DoIP module shall ignore all these requests and return a negative return value as return value.c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

Note: The return value depends on the API that is called. If it is Std\_ReturnType it shall return E\_NOT\_OK, if it is BufReq\_ReturnType it shall return BUFREQ\_NOT\_OK.

<span id="page-23-1"></span>**[SWS\_DoIP\_00204]** dFor activation line controlled DoIP Interfaces with DoIPInterface ActLineCtrl = TRUE, DoIP shall establish the corresponding connections for these interfaces according to [\[SWS\\_DoIP\\_00306\]](#page-23-5) if corresponding Activation Line Status switches to "active". (SRS\_Eth\_00081, SRS\_Eth\_00028, SRS\_Eth\_00026).c*[\(SRS\\_-](#page-18-0)*

<span id="page-23-4"></span>**[SWS\_DoIP\_00296]** dFor non activation line controlled DoIP Interfaces with DoIPInterfaceActLineCtrl = FALSE, DoIP shall establish the corresponding connections for these interfaces according to [\[SWS\\_DoIP\\_00306\]](#page-23-5) in context of first call to DoIP\_Main Function(). (SRS\_Eth\_00081, SRS\_Eth\_00028, SRS\_Eth\_00026).c*[\(SRS\\_Eth\\_00081,](#page-18-0)*

<span id="page-23-2"></span>**[SWS\_DoIP\_00234]** dIf the Activation Line status of a DoIPInterface switches to "inactive", the DoIP module shall shall loop over all DoIPTcpConnection, DoIPUdpConnection, and DoIPUdpVehicleAnnouncementConnections. For each of these DoIPConnections the DoIP module shall retrieve the corresponding SoConId via call to the So Ad\_GetSoConId and close all the connection by a call to SoAd\_CloseSoCon with the

<span id="page-23-3"></span>**[SWS\_DoIP\_00235]** dIn addition to [\[SWS\\_DoIP\\_00234\]](#page-23-2), the DoIP module shall release the corresponding IP Address assignment via the call to SoAd\_ReleaseIpAddr Assignment for those connections, which belong to the DoIPInterface for which the Activation Line status switched to "inactive", that have DoIPRequestAddressAssignment

<span id="page-23-5"></span>**[SWS\_DoIP\_00306]** dTo open the socket connections (triggered by SWS\_DoIP\_00204 or SWS\_DoIP\_00296) of an DoIP interface the DoIP module shall loop over all its associated DoIPTcpConnection, DoIPUdpConnection and DoIPUdpVehicleAnnouncementConnections. For each DoIP connections belonging to respective DoIP Interfaces which has a DoIPRequestAddressAssignment set to true the DoIP module shall retrieve the corresponding SoConId via call to the SoAd\_GetSoConId() and trigger the IP Address assignment via subsequent calls to SoAd\_RequestIpAddrAssignment() with the retrieved SoConId, LocalIpAddrPtr and DefaultRouterPtr set to NULL\_PTR, Netmask set to 0, and Type set to TCPIP\_IPADDR\_ASSIGNMENT\_ALL. For each of these DoIP connections (irrespective of the value of DoIPRequestAddressAssignment) the DoIP module shall open the respective connection by an according call to SoAd\_Open

24 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

call is set to FALSE.c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

retrieved SoConId.c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

set to true.c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

*[Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

*[SRS\\_Eth\\_00028\)](#page-17-0)*

SoCon(). (SRS\_Eth\_00081, SRS\_Eth\_00028, SRS\_Eth\_00026).c*[\(SRS\\_Eth\\_00081,](#page-18-0)*

<span id="page-24-7"></span>**[SWS\_DoIP\_00001]** dThe DoIP module shall maintain the following information of the

<span id="page-24-2"></span>**[SWS\_DoIP\_00002]** dThe DoIP module shall be able to maintain DoIPMaxTesterCon-

(b) Source Address (SA) as soon as the information is available for the DoIP module

(g) Information if the connection is active or notc*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

<span id="page-24-4"></span>**[SWS\_DoIP\_00241]** dIf the DoIP module is called with DoIP\_SoConModeChg and the Mode set to SOAD\_SOCON\_ONLINE the state of the socket connection shall be considered as online and the DoIP module shall behave as described in

<span id="page-24-5"></span>**[SWS\_DoIP\_00243]** dIf the DoIP module is called with DoIP\_SoConModeChg and the Mode set to something else than SOAD\_SOCON\_ONLINE the state of the socket connection shall be considered as offline and the DoIP module shall behave as described

<span id="page-24-1"></span>**[SWS\_DoIP\_00205]** dIf the function DoIP\_SoConModeChg is called with Mode set to SOAD\_SOCON\_ONLINE for a UDP vehicle announcement connection, the DoIP module shall send the vehicle announcement message via the corresponding Tx PDU configured in the DoIPUdpVehicleAnnouncementConnection and belonging to the re-

<span id="page-24-3"></span>**[SWS\_DoIP\_00058]** dIf a connection needs to be closed based on DoIP specific behavior, the DoIP module shall call the function SoAd\_CloseSoCon with the parameter abort set to FALSE and the SoConId determined by a call to the function SoAd\_Get SoConId for the corresponding DoIPSoAdTcpTxPdu. Additionally, the inactivity timer

<span id="page-24-6"></span>**[SWS\_DoIP\_00358]** dIf a connection needs to be reset based on DoIP specific behavior, the DoIP module shall call the function SoAd\_CloseSoCon with the parameter abort set to TRUE and the SoConId determined by a call to the function SoAd\_Get SoConId for the corresponding DoIPSoAdTcpTxPdu. Additionally, the inactivity timer

<span id="page-24-0"></span>**[SWS\_DoIP\_00076]** dIf the parameter DoIPVinGIDMaster is set to true and the Container DoIPTriggerGIDSynchronization is configured, the DoIP module shall call the

25 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

shall be stopped.c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028,](#page-17-0) [SRS\\_Eth\\_00083\)](#page-18-1)*

shall be stopped.c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028,](#page-17-0) [SRS\\_Eth\\_00083\)](#page-18-1)*

(a) DoIPSoAdTcpRxPduId, describes the connection to the SocketConnection

configured DoIPUdpConnection (for UDP communication):

nections configured connections with the following information:

(a) State of the SocketConnectionc*[\(SRS\\_Eth\\_00081\)](#page-18-0)*

(c) All Routing activation status of this socket connection

[\[SWS\\_DoIP\\_00143\]](#page-25-4).c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

in [\[SWS\\_DoIP\\_00115\]](#page-25-1).c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

ported socket connection.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

(f) Time since last TCP communication (Rx or Tx)

(d) Status of the SocketConnection

*[SRS\\_Eth\\_00028\)](#page-17-0)*

<User>\_DoIPTriggerGIDSynchronization function (after successful IP Address assignment, see [\[SWS\\_DoIP\\_00306\]](#page-23-5)) and repeat this call within the DoIP\_MainFunction until its return value equals to E\_OK or until the complete connection is closed for any other

<span id="page-25-0"></span>**[SWS\_DoIP\_00085]** dIf a change in the IP address assignment indicated by Do IP\_LocalIpAddrAssignmentChg with another TCP\_IpAddrStateType then TCPIP\_ IPADDR\_STATE\_ASSIGNED, the function to start GID synchronisation as described in [\[SWS\\_DoIP\\_00076\]](#page-24-0) shall not be called any longer independent from the before re-

<span id="page-25-1"></span>**[SWS\_DoIP\_00115]** dIf a TCP socket connection gets closed (after the DoIP\_SoCon ModeChg was called with different mode value than SOAD\_SOCON\_ONLINE or any other reason described by [\[SWS\\_DoIP\\_00058\]](#page-24-3) or [\[SWS\\_DoIP\\_00358\]](#page-24-6)) the DoIP mod-

- reset the inactivity timer of the given socket connection.c*[\(SRS\\_Eth\\_00028,](#page-17-0) [SRS\\_-](#page-18-0)*

Note: This includes cleaning up all the buffers/internal variables and scheduled asynchronous or pending function calls as well as reducing the amount of tester connected

<span id="page-25-3"></span>**[SWS\_DoIP\_00142]** dThe DoIP module shall maintain an inactivity timer for each reg-

<span id="page-25-4"></span>**[SWS\_DoIP\_00143]** dAfter a successful TCP socket connection (i.e. DoIP\_SoCon

<span id="page-25-5"></span>**[SWS\_DoIP\_00144]** dIf no Routing Activation request was received on a new opened socket within the configured DoIPInitialInactivityTime, the DoIP module shall reset the

<span id="page-25-8"></span>**[SWS\_DoIP\_00159]** dIf a Routing Activation request was received on a new opened socket before the inactivity timer elapsed (i.e. the configured DoIPInitialInactivityTime did not pass) the DoIP module shall reset the inactivity timer to 0.c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

<span id="page-25-6"></span>**[SWS\_DoIP\_00145]** dAfter a routing activation has been performed (see [\[SWS\\_DoIP\\_00159\]](#page-25-8)), the DoIP module shall reset the inactivtity timer to 0 always when data communication is performed on the socket (send or receive).c

<span id="page-25-7"></span>**[SWS\_DoIP\_00146]** dIf the inactivity timer reaches the time configured in DoIPGeneralInactivityTime, the corresponding socket connection shall be reset as described in

<span id="page-25-2"></span>**[SWS\_DoIP\_00154]** dIf the API DoIP\_LocalIpAddrAssignmentChg is called with the State set to TCPIP\_IPADDR\_STATE\_ASSIGNED, the DoIP module shall call the func-

26 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

ModeChg) the DoIP module shall start the inactivity timer.c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

socket connection as described in [\[SWS\\_DoIP\\_00358\]](#page-24-6).c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

- unregister and release the socket connection to the related Tester,

- discard the ongoing diagnostic message processing and

reason.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*[Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00083\)](#page-18-1)*

istered TCP connection.c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

[\[SWS\\_DoIP\\_00358\]](#page-24-6).c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

ule shall

by 1.

*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

turn value.c*[\(SRS\\_Eth\\_00028,](#page-17-0) [SRS\\_Eth\\_00081\)](#page-18-0)*

tion SoAd\_ReadDhcpHostNameOption with the received SoConId to get the currently set host name option. The returned Byte buffer shall be considered as ASCII buffer

<span id="page-26-1"></span>**[SWS\_DoIP\_00155]** dIf the ASCII buffer returned in [\[SWS\\_DoIP\\_00154\]](#page-25-2) does not start with "DoIP-" and the configuration parameter DoIPDhcpOptionVinUse is set to FALSE the DoIP module shall call the SoAd\_WriteDhcpHostNameOption with a pointer to the

<span id="page-26-2"></span>**[SWS\_DoIP\_00156]** dIf the ASCII buffer returned in [\[SWS\\_DoIP\\_00154\]](#page-25-2) does not start with "DoIP-" and the configuration parameter DoIPDhcpOptionVinUse is set to TRUE the DoIP module shall call the SoAd\_WriteDhcpHostNameOption with a pointer to to the ASCII buffer "DoIP-VIN<vinnumberinascii>" with <vinnumberinascii> representing the ASCII representation of the VIN that is retrieved via Dcm\_GetVin. If no valid VIN could be retrieved the DoIP shall use the configured DoIPVinInvalidityPattern in ASCII

<span id="page-26-3"></span>**[SWS\_DoIP\_00294]** dWhen receiving a routing activation request on a TCP connection where DoIPTcpConnection/DoIPTcpConnectionSecurityRequired is not set or set to FALSE, the DoIP module shall search for a DoIPTester with an assigned container that matches DoIPTesterSA. If such a DoIPTester container was found and the matching DoIPRoutingActivation container (refer to [\[SWS\\_DoIP\\_00108\]](#page-36-1)) has the attribute DoIPRoutingActivationSecurityRequired not set or set to FALSE, the connection will

If such a DoIPTester container was found and the matching DoIPRoutingActivation container (refer to [\[SWS\\_DoIP\\_00108\]](#page-36-1)) has the attribute DoIPRoutingActivationSecurityRequired is set to TRUE, the connection shall be rejected with the response code

<span id="page-26-4"></span>**[SWS\_DoIP\_00295]** dWhen receiving a routing activation request on a TCP connection where DoIPTcpConnection/DoIPTcpConnectionSecurityRequired set to TRUE, the DoIP module shall search for a DoIPTester with an assigned container that matches

If such a DoIPTester container was found, the connection will be established.c*[\(SRS\\_-](#page-19-0)*

Rationale: A secure TCP connection can be established with a DoIPTester that re-

A DoIP message can be identified by its generic DoIP header structure, which is de-

27 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

and shall start with "DoIP-".c*[\(SRS\\_Eth\\_00047\)](#page-17-1)*

representation.c*[\(SRS\\_Eth\\_00047\)](#page-17-1)*

be established.

DoIPTesterSA.

*[Eth\\_00084\)](#page-19-0)*

"0x07".c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

scribed in the chapter 7.3.1.

quests a secure or unsecured connection.

<span id="page-26-0"></span>**7.3 DoIP Message layout according ISO 13400-2**

string "DoIP-" in order to set the hostname.c*[\(SRS\\_Eth\\_00047\)](#page-17-1)*

All Pdus received or sent via the SoAd shall support the the DoIP header structure as defined in the ISO 13400-2 [\[7\]](#page-9-10) table 11. The DoIP header is described in this chapter.

<span id="page-27-1"></span>**[SWS\_DoIP\_00004]** dThe first 8 Bytes of a DoIP message shall contain the DoIP

**Table 7.1: DoIP message Generic header Layout**

<span id="page-27-2"></span>**[SWS\_DoIP\_00005]** dByte 0 of the DoIP header has to contain the protocol version

<span id="page-27-3"></span>**[SWS\_DoIP\_00006]** dThe Byte 1 of the DoIP header shall contain the inverse protocol version e.g. 0xFD value shall be added if the protocol version is 0x02.c*[\(SRS\\_Eth\\_-](#page-15-0)*

<span id="page-27-4"></span>**[SWS\_DoIP\_00007]** dByte 2 and Byte 3 shall contain the PayloadType.c*[\(SRS\\_Eth\\_-](#page-15-0)*

<span id="page-27-5"></span>**[SWS\_DoIP\_00008]** dThe following PayloadTypes shall be supported for reception of

[7.3.2.1](#page-28-1) UDP/TCP

[7.3.2.2.1](#page-30-7) UDP

[7.3.2.2.2](#page-30-8) UDP

[7.3.2.2.3](#page-31-7) UDP

[7.3.2.2.1](#page-30-7) UDP

Payload Type value Payload type name Chapter in DoIP SWS Connection Kind

negative acknowledge

request message

message with EID

message with VIN

message/vehicle identification response

0x0005 Routing activation request [7.3.2.3.1](#page-34-8) TCP

5

28 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

message

Item Position (Byte) Length (Byte)

Protocol version 0 1 Inverse protocol version 1 1

Payload type 2 2 Payload length 4 4 Payload type specific message content 8 ...

<span id="page-27-0"></span>**7.3.1 Generic DoIP header**

Generic DoIP header synchronization pattern

Generic DoIP payload type and payload length

e.g. 0x02.c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

*[00025\)](#page-15-0)*

*[00025\)](#page-15-0)*

DoIP messages:

c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

0x0000 Generic DoIP header

0x0001 Vehicle Identification

0x0002 Vehicle identification request

0x0003 Vehicle identification request

0x0004 Vehicle announcement

c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

Header followed by the actual payload data.

4

**Table 7.2: DoIP payload types received by a DoIP entity, chapter reference and the con-**

<span id="page-28-2"></span>**[SWS\_DoIP\_00009]** dThe following PayloadTypes shall be supported for sending of

**Table 7.3: DoIP payload types transmitted by a DoIP entity, chapter reference and the**

<span id="page-28-3"></span>**[SWS\_DoIP\_00010]** dBytes 4 to 7 shall contain the payload length in Bytes not including the length of the DoIP header information (i.e. if a DoIP message is received with Payload length set to 2 it means that 10 Bytes in total were received).c*[\(SRS\\_Eth\\_-](#page-15-0)*

This chapter contains the check of the DoIP header with the according negative ac-

29 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

knowledge messages with payload type 0x0000 for an invalid DoIP header.

Payload Type value Payload type name Chapter in DoIP SWS Connection Kind

[7.3.2.5.1](#page-39-7) UDP

[7.3.2.1](#page-28-1) UDP/TCP

[7.3.2.2.4](#page-32-4) UDP

[7.3.2.5.2](#page-39-8) UDP

[7.3.2.6.2](#page-43-3) TCP

[7.3.2.6.3](#page-43-4) TCP

0x0008 Alive Check response [7.3.2.4.2](#page-38-8) TCP 0x4001 DoIP entity status request [7.3.2.5.3](#page-39-6) UDP

0x8001 Diagnostic message [7.3.2.6.1](#page-41-6) TCP

information request

negative acknowledge

information response

negative acknowledgement

acknowledgement

This chapter describes the different Payload types in detail.

0x0006 Routing activation response [7.3.2.3.2](#page-37-4) TCP 0x0007 Alive Check request [7.3.2.4.1](#page-38-9) TCP 0x4002 DoIP entity status response [7.3.2.5.4](#page-40-6) UDP

message/vehicle identification response

0x4003 Diagnostic power mode

**nection type they are received on**

0x0000 Generic DoIP header

0x0004 Vehicle announcement

0x4004 Diagnostic power mode

0x8003 Diagnostic message

**connection type they are transmitted on**

0x8002 Diagnostic message positive

DoIP messages:

*[00025\)](#page-15-0)*

<span id="page-28-0"></span>**7.3.2 Payload types**

<span id="page-28-1"></span>**7.3.2.1 Generic acknowledge**

c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

<span id="page-29-0"></span>**[SWS\_DoIP\_00012]** dIf an invalid DoIP header was received, a DoIP message with payload type 0x0000 shall be transmitted with the payload described in [\[SWS\\_DoIP\\_00013\]](#page-29-1) on the TxPdu which is related to the RxPdu the message was received on, if the according SocketConnection status has not changed since the re-

<span id="page-29-1"></span>**[SWS\_DoIP\_00013]** dThe payload of the generic DoIP header shall contain the corresponding NACK code (1 Byte) as specified from [\[SWS\\_DoIP\\_00014\]](#page-29-2) to

<span id="page-29-2"></span>**[SWS\_DoIP\_00014]** dIf the Protocol information is incorrect, (see [\[SWS\\_DoIP\\_00005\]](#page-27-2), [\[SWS\\_DoIP\\_00006\]](#page-27-3) and [\[SWS\\_DoIP\\_00015\]](#page-30-1) for valid information) the NACK code 0x00 shall be sent and the according socket shall be closed (see

<span id="page-29-3"></span>**[SWS\_DoIP\_00016]** dIf a payload type is not supported (see [\[SWS\\_DoIP\\_00008\]](#page-27-5) for valid payload types) the DoIP module shall send the NACK code 0x01 to indicate that a unkown payload type was requested. The message shall be discarded for further

<span id="page-29-4"></span>**[SWS\_DoIP\_00017]** dIf the payload length exceeds the value configured by DoIPMax RequestBytes, the DoIP module shall send the NACK code 0x02 to indicate that the message is too large. The message shall be discarded for further processing.c*[\(SRS\\_-](#page-15-0)*

<span id="page-29-5"></span>**[SWS\_DoIP\_00018]** dIf the DoIP module is called with DoIP\_SoAdTpStartOfReception() and the indicated payload length exceeds the currently available buffer size, the function must return with BUFREQ\_E\_OVFL value (No buffer of the required length

The currently available buffer size calculation shall be based on Payload Type. If the DoIP message is processed internally (see [\[SWS\\_DoIP\\_00008\]](#page-27-5)) the locally avalailable buffer, other case the upper layer (PduR\_DoIPTpStartOfReception) provided buffer

<span id="page-29-6"></span>**[SWS\_DoIP\_00019]** dIf the DoIP module is called with a payload length that is not valid for the specifc payload type, the NACK code 0x04 shall be sent and the according

Note: The single valid payload length ranges for the single payload types are described in the single subchapters of the payloads (see [\[SWS\\_DoIP\\_00008\]](#page-27-5) for the list of all

<span id="page-29-7"></span>**[SWS\_DoIP\_00292]** dIf a DoIP message with payload Type 0x0000 is received on a configured DoIPUdpConnection or DoIPTcpConnection, the message shall be dis-

30 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

can be provided) and trigger a Negative Response (NACK) with value 0x03.

size shall be the base for the response.c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

receive payload types and the according chapter references).

socket shall be closed (see [\[SWS\\_DoIP\\_00058\]](#page-24-3)).c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

ception of the DoIP messagec*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

[\[SWS\\_DoIP\\_00019\]](#page-29-6).c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

[\[SWS\\_DoIP\\_00058\]](#page-24-3)).c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

processing.c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

carded.c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

*[Eth\\_00025\)](#page-15-0)*

<span id="page-30-0"></span>**7.3.2.2 Vehicle Identification**

*[00026\)](#page-16-0)*

connection.

*[Eth\\_00026\)](#page-16-0)*

connection.

*[Eth\\_00026\)](#page-16-0)*

<span id="page-30-1"></span>**[SWS\_DoIP\_00015]** dOn a vehicle identification request the Protocol Type 0xFF and the inverse Protocol Type 0x00 shall be supported as default values, additionally to the ProtocolType described in [\[SWS\\_DoIP\\_00005\]](#page-27-2) and [\[SWS\\_DoIP\\_00006\]](#page-27-3).c*[\(SRS\\_Eth\\_-](#page-16-0)*

<span id="page-30-4"></span>**[SWS\_DoIP\_00061]** dWhen the module receives a DoIP message with payload type 0x0001 on a connection different than a configured DoIPUdpConnection, the module

Note: This also means that it is not allowed to receive this payload type on a TCP

<span id="page-30-2"></span>**[SWS\_DoIP\_00059]** dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-29-6)) for vehicle identification request message with payload type 0x0001 shall be exactly 0.c*[\(SRS\\_-](#page-16-0)*

<span id="page-30-3"></span>**[SWS\_DoIP\_00060]** dIf a DoIP message with payload Type 0x0001 is received on the configured DoIPUdpConnection, the DoIP module shall respond with a vehicle identification response/vehicle announcement message after the configured DoIPInitialVehi-

The payload data structure of a vehicle identification request message with EID shall

**Table 7.4: Vehicle identification request with EID payload data**

<span id="page-30-5"></span>**[SWS\_DoIP\_00062]** dWhen the module receives a DoIP message with payload Type 0x0002 on a connection different than a configured DoIPUdpConnection, the module

Note: This also means that it is not allowed to receive this payload type on a TCP

<span id="page-30-6"></span>**[SWS\_DoIP\_00063]** dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-29-6)) for vehicle identification request message with payload type 0x0002 shall be exactly 6.c*[\(SRS\\_-](#page-16-0)*

31 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-30-7"></span>**7.3.2.2.1 Vehicle Identification request (payload type 0x0001)**

cleAnnouncementTime with payload type 0x0004.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

<span id="page-30-9"></span>Item Position (Byte) Length (Byte)

EID 0 6

shall discard the DoIP message.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

<span id="page-30-8"></span>**7.3.2.2.2 Vehicle Identification request with EID (payload type 0x0002)**

shall discard the DoIP message.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

be supported as described in Table [7.4:](#page-30-9)

Payload type vehicle identification request message with EID

<span id="page-31-0"></span>**[SWS\_DoIP\_00064]** dIf a DoIP message with payload Type 0x0002 is received on the configured DoIPUdpConnection, the DoIP module shall further process the message.c

<span id="page-31-1"></span>**[SWS\_DoIP\_00065]** dIf the Parameter DoIPUseMacAdressForIdentification is set to true the received "EID" 6 payload data bytes shall be compared to the MacAddress received via SoAd\_GetPhysAddr . If they match the DoIP module shall respond with a vehicle identification response/vehicle announcement message with payload type

<span id="page-31-2"></span>**[SWS\_DoIP\_00066]** dIf the Parameter DoIPUseMacAdressForIdentification is set to false the received "EID" 6 payload data bytes shall be compared to the configured Do IPEID. If they match the DoIP module shall respond with a vehicle identification response/vehicle announcement message with payload type 0x0004.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

The payload data structure of a vehicle identification request message with VIN shall

**Table 7.5: Vehicle identification request with VIN payload data**

<span id="page-31-3"></span>**[SWS\_DoIP\_00067]** dWhen the module receives a DoIP message with payload Type 0x0003 on a connection different than a configured DoIPUdpConnection, the module

Note: This also means that it is not allowed to receive this payload type on a TCP

<span id="page-31-4"></span>**[SWS\_DoIP\_00068]** dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-29-6)) for vehicle identification request message with payload type 0x0003, shall be exactly 17.c

<span id="page-31-5"></span>**[SWS\_DoIP\_00069]** dIf a DoIP message with payload Type 0x0003 is received on the configured DoIPUdpConnection the DoIP module shall further process the message.c

<span id="page-31-6"></span>**[SWS\_DoIP\_00070]** dThe DoIP 17 payload data bytes shall be compared to the data retrieved by the function Dcm\_GetVin. If the function returns E\_OK, the VIN pointer is considered to contain valid information. If the function returns E\_NOT\_OK or the returned VIN do not match the requested VIN, the DoIP message with payload Type 0x0003 shall be ignored. If the requested VIN matches the derived VIN, the DoIP module shall respond with a vehicle identification response/vehicle announcement mes-

32 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-31-7"></span>**7.3.2.2.3 Vehicle Identification request with VIN (payload type 0x003)**

<span id="page-31-8"></span>Item Position (Byte) Length (Byte)

VIN 0 17

shall discard the DoIP message.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

sage with payload type 0x0004.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

connection.

*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

0x0004.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

be supported as described in Table [7.5:](#page-31-8)

Payload type vehicle identification request message with VIN

<span id="page-32-4"></span>**7.3.2.2.4 Vehicle Identification response/vehicle announcement (payload type**

<span id="page-32-2"></span>**[SWS\_DoIP\_00297]** dFor a DoIP Interface with DoIPInterfaceAnnouncementStart = DOIP\_AUTOMATIC\_ANNOUNCE, the DoIP module shall start Vehicle announcement

<span id="page-32-3"></span>**[SWS\_DoIP\_00298]** dFor a DoIP Interface with DoIPInterfaceAnnouncementStart = DOIP\_ONTRIGGER\_ANNOUNCE, the sending of vehicle announcement only starts if DoIP\_TriggerVehicleAnnouncement () has been called for that Interface.c*[\(SRS\\_Eth\\_-](#page-18-0)*

**[SWS\_DoIP\_00299]** dIf DoIP\_TriggerVehicleAnnouncement() is called, but the corresponding socket is not yet ONLINE then the request shall be remembered and vehicle

<span id="page-32-0"></span>**[SWS\_DoIP\_00071]** dIf the DoIP module needs to send a vehicle announcement message (see [\[SWS\\_DoIP\\_00205\]](#page-24-1) and [\[SWS\\_DoIP\\_00298\]](#page-32-3)), it shall send the vehicle announcement message via the configured DoIPUdpVehicleAnnouncementConnection after DoIPInitialVehicleAnnouncementTime. This message shall be sent DoIPVehicleAnnouncementCount times with a delay of DoIPVehicleAnnouncementInterval between each message. The last "VIN/GID Status" byte of the Vehicle identification response message is optional as defined in the ISO 13400-2 standard. It shall exist only if the "DoIPUseVehicleIdentificationSyncStatus" configuration parameter is set to True.

The payload data structure of a vehicle identification response/vehicle announcement

**Table 7.6: Vehicle identification response/vehicle announcement message payload data**

<span id="page-32-1"></span>**[SWS\_DoIP\_00072]** dThe "VIN" of a vehicle identification response/vehicle announcement message shall be derived by calling Dcm\_GetVin. If Dcm\_GetVin returns E\_OK, the 17 Bytes in the pointer shall be used, if the callback returns E\_NOT\_OK the 17 Bytes shall be filled with the configured DoIPVinInvalidityPattern with "Further Action Required" field set to 0x00 and VIN/GID sync. Status field set to 0x10 if (DoIPUse

33 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

according to [\[SWS\\_DoIP\\_00205\]](#page-24-1).c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

announcement shall be sent as soon as the socket goes ONLINE.c*()*

<span id="page-32-5"></span>Item Position (Byte) Length (Byte)

VIN 0 17

Logical Address 17 2

EID 19 6

GID 25 6 Further action byte 31 1 VIN/GID Status 32 1

VehicleIdentificationSyncStatus) is set to true.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

(See [\[SWS\\_DoIP\\_00086\]](#page-34-3)).c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

message shall be supported as described in Table [7.6.](#page-32-5)

**0x0004)**

*[00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

Vehicle identification number

Entity identification

Group identification

DoIP entity logical address information

<span id="page-33-0"></span>**[SWS\_DoIP\_00073]** dThe "LA" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPLogicalAddress.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

<span id="page-33-1"></span>**[SWS\_DoIP\_00074]** dThe "EID" of a vehicle identification response/vehicle announcement message shall contain the MAC address derived by Soad\_GetPhysAddr if the configuration parameter DoIPUseMacAdressForIdentification is set to true.c*[\(SRS\\_-](#page-16-0)*

<span id="page-33-2"></span>**[SWS\_DoIP\_00075]** dThe "EID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPEID if the configuration parameter Do

<span id="page-33-3"></span>**[SWS\_DoIP\_00077]** dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the same value as for the EID, if both configuration parameter and DoIPUseEIDasGID are set to true (see [\[SWS\\_DoIP\\_00074\]](#page-33-1) and

<span id="page-33-4"></span>**[SWS\_DoIP\_00078]** dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPGID value, if the configuration parameter DoIPVinGIDMaster is set to true, the configuration parameter DoIPUseEIDasGID

<span id="page-33-5"></span>**[SWS\_DoIP\_00079]** dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the value retrieved by the configured DoIPGetGidCallback function(for the signature see <User>\_DoIPGetGidcallback, [\[SWS\\_DoIP\\_00051\]](#page-72-3)), if the configuration parameter DoIPVinGIDMaster is set to true, the configuration parameter DoIPUseEIDasGID is set to false and the parameter DoIPGID is not configured. If the function does not return E\_OK the GID shall consist of 6 Bytes according to the

<span id="page-33-6"></span>**[SWS\_DoIP\_00080]** dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPGID value, if the configuration parameter DoIPVinGIDMaster is set to false and the parameter DoIPGID is configured.c

<span id="page-33-7"></span>**[SWS\_DoIP\_00081]** dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the value retrieved by the configured DoIPGetGID function, if the configuration parameter DoIPVinGIDMaster is set to false and the parameter DoIPGID is not configured. If the function does not return E\_OK, the GID shall consist of 6 Bytes according to the configured DoIPGIDInvalidityPattern.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

<span id="page-33-8"></span>**[SWS\_DoIP\_00082]** dThe "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x10 if any DoIPRoutingActivation with DoIPRoutingActivationNumber equal to 0xE0 is configured and the according

<span id="page-33-9"></span>**[SWS\_DoIP\_00083]** dThe "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x00, if no DoIPRoutingActivation with DoIPRoutingActivationNumber equal to 0xE0 is configured.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

34 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

RoutingActivation was not yet successfully performed.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

is set to false and the parameter DoIPGID is configured.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

configured DoIPGIDInvalidityPattern.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

IPUseMacAdressForIdentification is set to false.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

[\[SWS\\_DoIP\\_00075\]](#page-33-2)).c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*[Eth\\_00026\)](#page-16-0)*

*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

<span id="page-34-2"></span>**[SWS\_DoIP\_00084]** dThe "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x00, if any DoIPRoutingActivation with DoIPRoutingActivationNumber equal to 0xE0 is configured and the according

<span id="page-34-3"></span>**[SWS\_DoIP\_00086]** dIf the configuration parameter DoIPUseVehicleIdentificationSync Status is set to true, the "VIN/GID status" byte shall be additionally added to the vehicle

<span id="page-34-4"></span>**[SWS\_DoIP\_00087]** dIf a valid VIN could be requested in [\[SWS\\_DoIP\\_00072\]](#page-32-1), the

<span id="page-34-5"></span>**[SWS\_DoIP\_00088]** dIf no valid VIN could be requested in [\[SWS\\_DoIP\\_00072\]](#page-32-1) and the vehicle GID synchronization was not yet successful as described in [\[SWS\\_DoIP\\_00076\]](#page-24-0), the value of the "VIN/GID status" byte shall be 0x10.c*[\(SRS\\_-](#page-16-0)*

<span id="page-34-6"></span>**[SWS\_DoIP\_00089]** dIf no valid VIN could be requested in [\[SWS\\_DoIP\\_00072\]](#page-32-1) and the vehicle GID synchronization was already successful as described in [\[SWS\\_DoIP\\_00076\]](#page-24-0), the value of the "VIN/GID status" byte shall be 0x00.c*[\(SRS\\_-](#page-16-0)*

<span id="page-34-7"></span>**[SWS\_DoIP\_00291]** dThe "Further action" byte of a vehicle identification response/ vehicle announcement message shall contain the 1 Byte value retrieved by a call to the configured DoIPFurtherActionByteCallback (if configured, for the signature see <User>\_DoIPGetFurtherActionByteCallback, [\[SWS\\_DoIP\\_00288\]](#page-73-2)). If the function returns E\_OK, the "Further action" byte shall be set to the retrieved value of FurtherAction Byte. If the function returns E\_NOT\_OK, the "Further action" byte shall be set according to [\[SWS\\_DoIP\\_00082\]](#page-33-8), [\[SWS\\_DoIP\\_00083\]](#page-33-9) or [\[SWS\\_DoIP\\_00084\]](#page-34-2).c*[\(SRS\\_Eth\\_-](#page-16-0)*

<span id="page-34-1"></span>**[SWS\_DoIP\_00293]** dIf a DoIP message with payload Type 0x0004 is received on a configured DoIPUdpConnection, the message shall be discarded.c*[\(SRS\\_Eth\\_00025\)](#page-15-0)*

The payload data structure of a routing activation request message shall be supported

5

35 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-34-8"></span>**7.3.2.3.1 Routing activation request (payload type 0x0005)**

Source address 0 2 Activation Type 2 1

<span id="page-34-9"></span>Item Position (Byte) Length (Byte)

identification response/vehicle announcement message.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

RoutingActivation was successfully performed.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

value of the "VIN/GID status" byte shall be 0x00.c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*[Eth\\_00026\)](#page-16-0)*

*[Eth\\_00026\)](#page-16-0)*

*[00026\)](#page-16-0)*

<span id="page-34-0"></span>**7.3.2.3 Routing activation**

as described in Table [7.7:](#page-34-9)

Reserved and OEM specific data

External test equipment address information

4

**Table 7.7: Routing activation request message payload data**

<span id="page-35-1"></span>**[SWS\_DoIP\_00101]** dWhen the module receives a DoIP message with payload Type 0x0005 on a connection different than a configured DoIPTcpConnection, the module

Note: That means that it is also not allowed to receive this payload type on a UDP

<span id="page-35-6"></span>**[SWS\_DoIP\_00117]** dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-29-6)) for Routing Activation Request Message with payload type 0x0005 shall be either exactly

<span id="page-35-2"></span>**[SWS\_DoIP\_00102]** dIf a routing activation request message is received with a valid DoIP header, the DoIP module shall process further to [\[SWS\\_DoIP\\_00103\]](#page-35-3), if the field

<span id="page-35-5"></span>**[SWS\_DoIP\_00106]** dIf a routing activation request message is received with a valid "Source address" but the connection this Routing activation was received on is already registered to another source address, the DoIP module shall send a routing activation response message on the same connection the request was received on, with the routing activation response code set to 0x02. Additionally the socket connection shall

<span id="page-35-4"></span>**[SWS\_DoIP\_00104]** dIf a routing activation request message is received with a "Source address" that does not match a configured DoIPTesterSA, the routing activation response message shall be sent on the same connection as the received request with the routing activation response code 0x00. Additionally the socket connection shall

<span id="page-35-3"></span>**[SWS\_DoIP\_00103]** dThe DoIP module shall always continue with processing as defined in [\[SWS\\_DoIP\\_00105\]](#page-35-0), either if the received "Source Address" is already registered to a connection as described in [\[SWS\\_DoIP\\_00002\]](#page-24-2) and it is the same socket connection this routing activation request was received on, or if the received "Source

<span id="page-35-0"></span>**[SWS\_DoIP\_00105]** dIf the received "Source Address" is already registered to another connection, belonging to the same DoIPInterface, an alive check request to this connection shall be triggered as described in [\[SWS\\_DoIP\\_00139\]](#page-38-1) and [\[SWS\\_DoIP\\_00140\]](#page-38-2) and it shall be waiting for the alive check response message or until the time configured in parameter DoIPAliveCheckResponseTimeout expired. If the alive check response was received within the configured time, the DoIP module shall send a routing activation response message with the activation response code set to 0x03. Additionally the socket connection shall be closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-24-3). If the "Source Address" is not already registered or the DoIPAlive CheckResponseTimeout expired without receiving an alive check response message

36 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

"Source address" matches a configured DoIPTesterSA.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

be closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-24-3).c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

be closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-24-3).c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

Address" is not registered to a connection yet.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

Reserved by the ISO (0x00000000) 3 4 OEM specific 7 4

shall discard the DoIP message.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

connection,

7 or 11.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

the DoIP module shall continue with [\[SWS\\_DoIP\\_00107\]](#page-36-0).c*[\(SRS\\_Eth\\_00084,](#page-19-0) [SRS\\_-](#page-18-1)*

<span id="page-36-0"></span>**[SWS\_DoIP\_00107]** dIf the amount of registered connections is smaller than the configured DoIPMaxTesterConnections, the DoIP module shall proceed with the message as described in [\[SWS\\_DoIP\\_00108\]](#page-36-1) otherwise an alive check request shall be sent to all registered connections as described in [\[SWS\\_DoIP\\_00139\]](#page-38-1) and [\[SWS\\_DoIP\\_00140\]](#page-38-2). If none of the alive checks times out (i.e. all tester respond with a valid alive check response within the configured DoIPAliveCheckResponseTimeout) the DoIP module shall send a routing activation response message with the activation response code set to 0x01. Additionally the socket connection shall be closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-24-3). If at least one of them times out the DoIp module shall close the socket connection and continue as described in [\[SWS\\_DoIP\\_00108\]](#page-36-1).c

<span id="page-36-1"></span>**[SWS\_DoIP\_00108]** dIf the "Activation type" bytes matches the DoIPRoutingActivationNumber of one of the DoIPRoutingActivationRef of the "Source Address" (i.e. DoIPTester has a DoIPRoutingActivationRef configured which has the DoIPRouting ActivationNumber equal to "Activation type") the DoIP module shall proceed with

<span id="page-36-5"></span>**[SWS\_DoIP\_00160]** dIf the "Activation type" bytes do not fulfill the [\[SWS\\_DoIP\\_00108\]](#page-36-1) requirement, the DoIP module shall send a routing activation response message with the activation response code set to 0x06. In this case the socket connection shall be

<span id="page-36-2"></span>**[SWS\_DoIP\_00109]** dIf an DoIPRoutingActivationAuthenticationCallback is configured for the referenced DoIPRoutingActivation, the DoIP module shall call this callback (for the signature see <User>\_DoIPRoutingActivationAuthentication, [\[SWS\\_DoIP\\_00049\]](#page-71-1)). If the DoIPRoutingActivationAuthenticationReqLength is not configured to 0, the Do IP module shall handle additionally the first DoIPRoutingActivationAuthenticationReq

<span id="page-36-6"></span>**[SWS\_DoIP\_00161]** dIf the DoIPRoutingActivationAuthenticationCallback returns with E\_OK the routing activation authentication shall be considered as successful. If the Do IPRoutingActivationAuthenticationResLength is not set to 0 the first DoIPRoutingActivationAuthenticationResLength byte shall be attached in routing activation response message in the field "OEM specific" as described in [\[SWS\\_DoIP\\_00120\]](#page-38-7).c*[\(SRS\\_Eth\\_-](#page-19-0)*

<span id="page-36-3"></span>**[SWS\_DoIP\_00110]** dIf the DoIPRoutingActivationAuthenticationCallback returns DOIP\_E\_PENDING the DoIP module shall trigger the callback at next DoIP\_MainFunction call again until something else than DOIP\_E\_PENDING is returned. Additionally the socket connection shall be considered as registered to this DoIPTesterSA without

<span id="page-36-4"></span>**[SWS\_DoIP\_00111]** dIf the DoIPRoutingActivationAuthenticationCallback returns something else (e.g. E\_NOT\_OK) the DoIP module shall send a routing activation response message with the activation response code set to 0x04 and the socket con-

37 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

*[Eth\\_00083\)](#page-18-1)*

*[00084\)](#page-19-0)*

*[\(SRS\\_Eth\\_00084,](#page-19-0) [SRS\\_Eth\\_00083\)](#page-18-1)*

[\[SWS\\_DoIP\\_00109\]](#page-36-2).c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

activating the routing.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-24-3).c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

Length bytes of the optional field "OEM specific".c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

nection shall be considered as registered to this DoIPTesterSA without activating the

<span id="page-37-0"></span>**[SWS\_DoIP\_00112]** dIf a DoIPRoutingActivationConfirmationCallback is configured for the referenced DoIPRoutingActivation, the DoIp module shall call this callback (for the signature see <User>\_DoIPRoutingActivationConfirmation, [\[SWS\\_DoIP\\_00048\]](#page-70-4)). If the DoIPRoutingActivationConfirmationReqLength is not configured to 0, the Do IP module shall handle additionally the last DoIPRoutingActivationConfirmationReq Length bytes of the optional field "OEM specific". If the Callback returns with E\_OK the routing activation confirmation shall be considered as successful and if the Do IPRoutingActivationConfirmationResLengthis not set to 0, the last DoIPRoutingActivationConfirmationResLength bytes shall be attached in routing activation response message in the field "OEM specific" as described in [\[SWS\\_DoIP\\_00120\]](#page-38-7).c*[\(SRS\\_Eth\\_-](#page-19-0)*

<span id="page-37-2"></span>**[SWS\_DoIP\_00114]** dIf the DoIPRoutingActivationConfirmationCallback returns DOIP\_E\_PENDING, the DoIP module shall send a routing activation response mes-

<span id="page-37-3"></span>**[SWS\_DoIP\_00274]** dIf the DoIPRoutingActivationConfirmationCallback returns E\_ NOT\_OK, the DoIP module shall send a routing activation response message with the activation response code set to 0x05 and the socket connection shall be closed as

<span id="page-37-1"></span>**[SWS\_DoIP\_00113]** dIf no response was sent because of the before mentioned checks this DoIPRoutingActivation is confirmed, authorized and valid so the DoIP module shall send a routing activation response message with the activation response code set to 0x10 and the socket connection shall be considered as registered to this DoIPTester SA and enable the routing for this routing activation. From now on the routing to the configured DoIPTargetAdressRef are active and valid so the diagnostic request messages related to the specified DoIPTargetAdress received via this socket connection

The payload data structure of a routing activation response message shall be sup-

**Table 7.8: Routing activation response message payload data**

38 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

sage once with the activation response code set to 0x11.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

defined in [\[SWS\\_DoIP\\_00058\]](#page-24-3).c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

<span id="page-37-4"></span>**7.3.2.3.2 Routing activation response (payload type 0x0006)**

<span id="page-37-5"></span>Item Position (Byte) Length (Byte)

Logical Address Tester 0 2

Logical address of DoIP entity 2 2 Routing activation response code 4 1 Reserved by ISO (0x00000000) 5 4 OEM specific 9 4

are active.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

ported as described in Table [7.8:](#page-37-5)

External test equipment address information

Routing activation status information

routing.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

*[00084\)](#page-19-0)*

<span id="page-38-4"></span>**[SWS\_DoIP\_00116]** dThe "Logical Address Tester" field shall be set to the Tester SA the according routing activation request message was received from.c*[\(SRS\\_Eth\\_-](#page-19-0)*

<span id="page-38-5"></span>**[SWS\_DoIP\_00118]** dThe "Logical Address DoIP entity" shall be set to the configured

<span id="page-38-6"></span>**[SWS\_DoIP\_00119]** dThe "Routing activation response code shall be set according to the response conditions specified in [\[SWS\\_DoIP\\_00106\]](#page-35-5), [\[SWS\\_DoIP\\_00104\]](#page-35-4), [\[SWS\\_DoIP\\_00105\]](#page-35-0), [\[SWS\\_DoIP\\_00107\]](#page-36-0), [\[SWS\\_DoIP\\_00160\]](#page-36-5), [\[SWS\\_DoIP\\_00111\]](#page-36-4), [\[SWS\\_DoIP\\_00114\]](#page-37-2), [\[SWS\\_DoIP\\_00274\]](#page-37-3) and [\[SWS\\_DoIP\\_00113\]](#page-37-1).c*[\(SRS\\_Eth\\_-](#page-19-0)*

<span id="page-38-7"></span>**[SWS\_DoIP\_00120]** dThe "OEM specific" field shall be filled with the optional values as defined in chapter 7.3.2.2.1. if the according DoIPRoutingActivationAuthenticationResLength and/or DoIPRoutingActivationConfirmationResLength is used.c*[\(SRS\\_-](#page-19-0)*

<span id="page-38-1"></span>**[SWS\_DoIP\_00139]** dIf the DoIP module needs to send a alive check request, it shall have no payload data but only the generic DoIP header and the payload type set

<span id="page-38-2"></span>**[SWS\_DoIP\_00140]** dAfter sending an alive check request the DoIP module shall wait the configured time DoIPAliveCheckResponseTimeout to receive a valid alive check response and [\[SWS\\_DoIP\\_00141\]](#page-38-3). If it does not receive an alive check response, the socket connection on which the alive check request was sent shall be reset as

The payload data structure of a alive check response message shall be supported as

**Table 7.9: Alive check response message payload data**

<span id="page-38-3"></span>**[SWS\_DoIP\_00141]** dIf the received Alive check response field "SourceAddress" matches the registered Source Address of the socket connection the response was received on, the DoIP module shall do nothing. Otherwise it shall reset the socket

39 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

parameter DoIPLogicalAddress.c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

<span id="page-38-9"></span>**7.3.2.4.1 Alive check request (payload type 0x0007)**

described in [\[SWS\\_DoIP\\_00358\]](#page-24-6).c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

<span id="page-38-8"></span>**7.3.2.4.2 Alive check response (payload type 0x0008)**

Source address 0 2

<span id="page-38-10"></span>Item Position (Byte) Length (Byte)

connection as described in [\[SWS\\_DoIP\\_00358\]](#page-24-6).c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

*[00084\)](#page-19-0)*

*[00084\)](#page-19-0)*

*[Eth\\_00084\)](#page-19-0)*

<span id="page-38-0"></span>**7.3.2.4 Alive check**

0x0007.c*[\(SRS\\_Eth\\_00083\)](#page-18-1)*

described in Table [7.9:](#page-38-10)

External test equipment address information

Note: The alive check response can always be sent (not only after an according re-

<span id="page-39-7"></span>**7.3.2.5.1 Diagnostic power mode information request (payload type 0x4003)**

<span id="page-39-1"></span>**[SWS\_DoIP\_00090]** dWhen the module receives a DoIP message with payload Type 0x4003 on a connection different than a configured DoIPUdpConnection, the module

Note: This means also that it is not allowed to receive this payload type on a TCP

<span id="page-39-2"></span>**[SWS\_DoIP\_00091]** dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-29-6)) for diagnostic power mode information request message with payload type 0x4003 shall be

<span id="page-39-3"></span>**[SWS\_DoIP\_00092]** dAfter a valid Diagnostic power mode request message, the DoIP module shall send a Diagnostic Power mode information response message ([\[SWS\\_DoIP\\_00093\]](#page-39-4)) on the configured DoIPUdpConnection.c*[\(SRS\\_Eth\\_00080\)](#page-17-2)*

<span id="page-39-8"></span>**7.3.2.5.2 Diagnostic power mode information response (payload type 0x4004)**

The payload data structure of a diagnostic power mode information response shall be

**Table 7.10: Diagnostic power mode information response message payload data**

<span id="page-39-4"></span>**[SWS\_DoIP\_00093]** dThe "Diagnostic Power Mode" byte of diagnostic power mode information response message contains the 1 Byte value retrieved by a call to the configured DoIPPowerModeCallback (for the signature see <User>DoIPGetPowerModeStatus, [\[SWS\\_DoIP\\_00047\]](#page-70-3)). If the function returns E\_OK, the "Diagnostic Power Mode" shall be set to the retrieved value of PowerStateReady, otherwise it shall be set to 0x00

<span id="page-39-5"></span>**[SWS\_DoIP\_00094]** dWhen the module receives a DoIP message with payload Type 0x4001 on a connection different than a configured DoIPUdpConnection, the module

40 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-39-9"></span>Item Position (Byte) Length (Byte)

Diagnostic power mode 0 1

to indicate that the power mode is not ready.c*[\(SRS\\_Eth\\_00080\)](#page-17-2)*

shall discard the DoIP message.c*[\(SRS\\_Eth\\_00082\)](#page-18-2)*

<span id="page-39-6"></span>**7.3.2.5.3 Diagnostic entity status request (payload type 0x4001)**

quest): With this method the test equipment can reset the inactivity time.

<span id="page-39-0"></span>**7.3.2.5 Node information**

exactly 0.c*[\(SRS\\_Eth\\_00080\)](#page-17-2)*

supported as described in Table [7.10:](#page-39-9)

Diagnostic Power Mode

connection.

shall discard the DoIP message.c*[\(SRS\\_Eth\\_00080\)](#page-17-2)*

Note: This means also that it is not allowed to receive this payload type on a TCP

<span id="page-40-0"></span>**[SWS\_DoIP\_00095]** dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-29-6)) for diagnostic entity status request message with payload type 0x4001 shall be exactly 0.c

<span id="page-40-1"></span>**[SWS\_DoIP\_00096]** dAfter a valid Diagnostic entity status request message, the DoIP module shall send a Diagnostic entity status response message (see Table [7.11\)](#page-40-7) on

The payload data structure of a diagnostic entity status response message shall be

**Table 7.11: Diagnostic entity status response message payload data**

<span id="page-40-2"></span>**[SWS\_DoIP\_00097]** dThe "Node Type" byte of a diagnostic entity status response message shall contain the configured DoIPNodeType, whereas DOIP\_GATEWAY shall be represented by 0x00 and DOIP\_NODE shall be represented by 0x01.c*[\(SRS\\_Eth\\_-](#page-18-2)*

<span id="page-40-3"></span>**[SWS\_DoIP\_00098]** dThe "Max open sockets" byte of a diagnostic entity status response message shall contain the configured DoIPMaxTesterConnections. This parameter represents the maximum number of concurrent TCP\_DATA sockets allowed with this DoIP entity, excluding the reserve socket required for socket handling as de-

<span id="page-40-4"></span>**[SWS\_DoIP\_00099]** dThe "Currently open sockets" byte of a diagnostic entity status response message shall contain the currently active connections, based on the infor-

<span id="page-40-5"></span>**[SWS\_DoIP\_00100]** dThe "Max data size" bytes are only supported if the configuration parameter DoIPEntityStatusMaxByteFieldUse is set to TRUE. In this case, the diagnostic entity status response message shall contain the configured DoIPMaxRequest

41 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

the configured DoIPUdpConnection.c*[\(SRS\\_Eth\\_00082\)](#page-18-2)*

supported as described in Table [7.11:](#page-40-7)

<span id="page-40-6"></span>**7.3.2.5.4 Diagnostic entity status response (payload type 0x4002)**

<span id="page-40-7"></span>Item Position (Byte) Length (Byte)

Node Type 0 1 Max open sockets 1 1 Currently open socket 2 1 Max. data size 3 4

fined in the ISO 13400-2 standard.c*[\(SRS\\_Eth\\_00082\)](#page-18-2)*

Bytes in the "Max data size" field.c*[\(SRS\\_Eth\\_00082\)](#page-18-2)*

mation described in [\[SWS\\_DoIP\\_00002\]](#page-24-2).c*[\(SRS\\_Eth\\_00082\)](#page-18-2)*

connection.

*[\(SRS\\_Eth\\_00082\)](#page-18-2)*

DoIP Entity Status Response

*[00082\)](#page-18-2)*

<span id="page-41-0"></span>**7.3.2.6 Diagnostic Message**

in Table [7.12:](#page-41-7)

connection.

Logical address information

Diagnostic message data

internal ECU or sent out to the target network.

For enhanced diagnostic as well as for emissions related diagnostic communication, the DoIP module uses the same diagnostic message structure and payload types. Additionally it provides an acknowledge mechanism to provide early feedback to the tester wether the diagnostic message was received and successfully received for the

<span id="page-41-6"></span>**7.3.2.6.1 Diagnostic message (for request and response) (payload type 0x8001)**

The payload data structure of a diagnostic message shall be supported as described

**Table 7.12: Diagnostic message payload data**

<span id="page-41-1"></span>**[SWS\_DoIP\_00121]** dWhen the module receives a DoIP message with payload Type 0x8001 on a connection different than a configured DoIPTcpConnection, the module

Note: This means also that it is not allowed to receive this payload type on a UDP

<span id="page-41-2"></span>**[SWS\_DoIP\_00122]** dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-29-6)) for diagnostic messages with payload type 0x8001 shall be at least 5 byte.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

<span id="page-41-3"></span>**[SWS\_DoIP\_00123]** dIf the DoIP module receives a diagnostic message with a "Source Address" (equals DoIPTesterSA) which is not registered on an established socket connection, the DoIP modules shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x02. Additionally the socket connection shall be closed as described in

<span id="page-41-4"></span>**[SWS\_DoIP\_00124]** dIf the DoIP module receives a diagnostic message with a "Target Addess" (equals DoIPTargetAdressValue) which is not connected via DoIPRoutingActivationRef and DoIPTargetAdressRef to the received valid DoIPTesterSA, than the Do IP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x03. Additionally the message

<span id="page-41-5"></span>**[SWS\_DoIP\_00125]** dIf the DoIP module receives a diagnostic message with the payload data length in the DoIP header is set to a value bigger than DoIPMaxRequest

42 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-41-7"></span>Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

User data 4 ...

shall discard the DoIP message.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

[\[SWS\\_DoIP\\_00058\]](#page-24-3).c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

shall be discarded.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

Bytes-4, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x04.

<span id="page-42-0"></span>**[SWS\_DoIP\_00126]** dIf the DoIP module receives a diagnostic message and [\[SWS\\_DoIP\\_00125\]](#page-41-5) does not apply but the current buffer size is not sufficient to receive the message, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to

Note: This means that the PduR\_DoIPTpStartOfReception is not accepting the buffer.

<span id="page-42-1"></span>**[SWS\_DoIP\_00127]** dIf the DoIP module receives a diagnostic message and the according "TargetAddress" was not activated by routing activation as described in [\[SWS\\_DoIP\\_00113\]](#page-37-1), the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to

<span id="page-42-2"></span>**[SWS\_DoIP\_00128]** dIf no negative acknowledge was sent the DoIP module shall evaluate the message and forward the content (i.e. all UDS Data, not the TargetAddress and SourceAddress) to the DoIPPduRRxPdu connected to the received TargetAddress/SourceAddress combination as configured in DoIPChannelc*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

Note: For how to proceed with the communication please refer to the TCP communi-

<span id="page-42-3"></span>**[SWS\_DoIP\_00129]** dIf the PduR accepted all Data, the DoIP module shall send a diagnostic acknowledge message as described in Table [7.13.](#page-43-5)c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

<span id="page-42-4"></span>**[SWS\_DoIP\_00130]** dThe DoIP module will get a diagnostic response message (i.e Do IP\_TpTransmit or DoIP\_IfTransmit is called with DoIPPduRTxPdu which matches to the DoIPPduRRxPdu that handled the data to the PduR) via the upper layer connection to the PduR, so it has to monitor whether the socket connection the request was received on is still established. If the socket connection has been closed, the response shall be discarded and the DoIP shall return with E\_NOT\_OK in the return value.c*[\(SRS\\_Eth\\_-](#page-17-3)*

<span id="page-42-5"></span>**[SWS\_DoIP\_00131]** dIf the DoIP module is called with DoIPPduRTxPdu in the DoIP\_ TpTransmit or DoIP\_IfTransmit as described in [\[SWS\\_DoIP\\_00130\]](#page-42-4) and the according socket connection has not been closed since the reception of the according diagnostic message, the DoIP module shall prepare a diagnostic message via the according socket connection with the "SourceAddress" set to the DoIPTargetAdressValue of the

<span id="page-42-6"></span>**[SWS\_DoIP\_00173]** dThe field "User data" of the [\[SWS\\_DoIP\\_00131\]](#page-42-5) message contains the actual diagnostic payload data which shall not be modified by DoIP.c*[\(SRS\\_-](#page-17-3)*

Note: The reception and transmission of diagnostic payload data is described more in detail in chapter [7.5,](#page-45-0) the diagnostic communication related part of this specification

43 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

request and the "TargetAddress" set to the DoIPTesterSA.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

Additionally the message shall be discarded.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

0x05. Additionally the message shall be discarded.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

0x06. Additionally the message shall be discarded.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

cation described in chapter [7.5.1](#page-45-1)

*[00027\)](#page-17-3)*

*[Eth\\_00027\)](#page-17-3)*

Note: Because of enhanced diagnostic and emissions related diagnostic communication behavior, several responses to the tester could be sent out before the final response is sent. The DoIP module is not evaluating the content or the amount of responses or requests to the target address. It is just routing the diagnostic data from

The payload data structure of a diagnostic acknowledge message shall be supported

**Table 7.13: Diagnostic acknowledge message payload data**

<span id="page-43-0"></span>**[SWS\_DoIP\_00132]** dIf the DoIP module needs to send a diagnostic acknowledge message the "Source Address" shall be set to the according "TargetAddress" of the

<span id="page-43-1"></span>**[SWS\_DoIP\_00133]** dIf the DoIP module needs to send a diagnostic acknowledge message the "Target Address" shall be set to the according "SourceAddress" of the

<span id="page-43-2"></span>**[SWS\_DoIP\_00134]** dIf the DoIP module needs to send a diagnostic acknowledge message the field "previous diag message" shall be filled with the number of bytes of the original request message as configured in the parameter DoIPNumByteDiagAck

<span id="page-43-4"></span>**7.3.2.6.3 Diagnostic negative acknowledge message (payload type 0x8003)**

The payload data structure of a diagnostic negative acknowledge message shall be

5

44 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

Nack for the DoIPTester the request was received on.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

<span id="page-43-6"></span>Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

<span id="page-43-3"></span>**7.3.2.6.2 Diagnostic acknowledge message (payload type 0x8002)**

<span id="page-43-5"></span>Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

ACK code (0x00) 4 1 Previous diagnostic message 5 ...

SoAd to PduR and back.

as described in Table [7.13:](#page-43-5)

Diagnostic message acknowledge information

received message.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

received message.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

supported as described in Table [7.14:](#page-43-6)

Diagnostic message acknowledge information

Logical address information

Logical address information

4

**Table 7.14: Diagnostic negative acknowledge payload data**

<span id="page-44-3"></span>**[SWS\_DoIP\_00135]** dIf the DoIP module needs to send a diagnostic negative acknowledge message the "Source Address" shall be set to the according "TargetAddress" of

<span id="page-44-4"></span>**[SWS\_DoIP\_00136]** dIf the DoIP module needs to send a diagnostic negative acknowledge message the "Target Address" shall be set to the according "SourceAddress" of

<span id="page-44-5"></span>**[SWS\_DoIP\_00137]** dIf the DoIP module needs to send a diagnostic negative acknowledge message, the "Diagnostic message negative acknowledge code" shall be set to the value specified by the specification item that is triggering the diagnostic negative

<span id="page-44-6"></span>**[SWS\_DoIP\_00138]** dIf the DoIP module needs to send a diagnostic negative acknowledge message the field "previous diag message" shall be filled with the configured number of the original request message as configured in the parameter DoIPNumByte DiagAckNack for the DoIPTester the request was received on.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

DoIP messages that are communicated via UDP connection are communicated on the SoAd Interface APIs. So all messages which are received via UDP as described in Table 2 and sent via UDP as described in Table 3 shall be treated as described in this

<span id="page-44-1"></span>**[SWS\_DoIP\_00197]** dIf the SoAd calls the DoIP module via the Interface DoIP\_SoAdIf RxIndication, the DoIP module shall copy the message into the internal UDP buffer for

Note: Further processing depends on the header information and on the payload type. For details refer to chapter [7.3.2.](#page-28-0) Which messages are expected to be received on

<span id="page-44-2"></span>**[SWS\_DoIP\_00198]** dIf the DoIP module shall send a DoIP message via UDP it shall call the SoAd\_IfTransmit with the TxPduId set to the SoAd internal TxPduId that is retrieved via the according configured DoIPSoAdUdpTxPduRef, the PduInfoPtr shall contain the length of the message and the pointer to the to be transmitted message

Note: The events that lead to the sending of UDP DoIP messages are described in the rest of the specification. Which DoIP message shall use UDP connection is described

45 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

buffer and additionally the buffer shall be locked.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

Previous diagnostic message 5 ...

the received message.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

the received message.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

acknowledge message.c*[\(SRS\\_Eth\\_00027\)](#page-17-3)*

<span id="page-44-0"></span>**7.4 UDP communication**

further processing.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

UDP connection is described in Table 2.

chapter.

in Table 3.

4 1

Diagnostic message negative

acknowledge code

**[SWS\_DoIP\_00199]** dIf the SoAd calls the DoIP module via the Interface DoIP\_So AdIfTxConfirmation, the DoIP module shall release the buffer which is related to the

**[SWS\_DoIP\_00286]** dDoIP module shall consider the announcement successful and process DoIPVehicleAnnouncementCount if the SoAd calls the DoIP module via the interface DoIP\_SoAdIfTxConfirmation with Result set to E\_OK for the announcement related SoAd\_IfTransmit() call i.e. if E\_NOT\_OK is returned for the last announcement

**[SWS\_DoIP\_00276]** dIf DoIP receives more UDP requests on a connection than the configured amount of DoIPMaxUDPRequestPerConnection, only DoIPMaxUDPRequestPerConnection requests (including the request that has just been accepted) shall be processed and responded. DoIP shall silently discard the request messages that

**[SWS\_DoIP\_00310]** dIf a UDP message contains more than one DoIP requests, Do IP shall process and respond to the first DoIP request and discard the remaining re-

DoIP messages that are communicated via TCP connection are communicated on the SoAd Tp APIs. So all messages which are received via TCP as described in Table 2 and sent via TCP as described in Table 3 shall be treated as described in this chapter.

<span id="page-45-2"></span>**[SWS\_DoIP\_00207]** dIf the function DoIP\_SoAdTpStartOfReception is called with Tp SduLength set to 0, the DoIP module shall fill in the bufferSizePtr the available buffer size in the DoIP for the reception of the TCP message, lock the according buffer for

Note: The API will be called from SoAd only once per TCP connection, directly when the socket is connected. All the data will be transferred to DoIP via the API DoIP\_So

<span id="page-45-3"></span>**[SWS\_DoIP\_00208]** dIf the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength set to 0 the DoIP module shall return in the parameter bufferSizePtr the length to the maximum necessary bytes to evaluate the DoIP relevant data for routing of diagnostic data.c

46 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

message, it will not be considered an announcement.c*()*

Note: Tester will detect discarded UDP requests via timeout handling.

Note: Tester will detect discarded UDP requests via timeout handling.

other TCP connections and return BUFREQ\_OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

received TxPduId.c*()*

cannot be processed.c*()*

<span id="page-45-0"></span>**7.5 TCP communication**

AdTpCopyRxData.

*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

<span id="page-45-1"></span>**7.5.1 Reception of a TCP DoIP message**

quests.c*()*

Note: The DoIP module knows internal when a new DoIP message is started because of the DoIP protocol payload length information (see chapter Generic DoIP header

<span id="page-46-0"></span>**[SWS\_DoIP\_00209]** dIf the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength is not set to 0 and the DoIP TCP buffer is big enough to copy all the data, the DoIP module shall copy the received data to the internal TCP buffer, return the parameter bufferSizePtr set to the

<span id="page-46-1"></span>**[SWS\_DoIP\_00210]** dIf the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength is not set to 0 and the DoIP TCP buffer is not big enough to copy all the data, the DoIP module shall

<span id="page-46-3"></span>**[SWS\_DoIP\_00214]** dIf the DoIP module has received sufficient data to evaluate the DoIP header and the payload type is not diagnostic message the DoIP shall copy all data of this DoIP message to the internal DoIP TCP buffer, lock the according buffer for other TCP connections and process the DoIP message as described in

Note: The length of the DoIP message is encoded in the DoIP header. It has to be considered that after the first DoIP message, there can be more in one single TCP

<span id="page-46-2"></span>**[SWS\_DoIP\_00212]** dIf the DoIP module has received sufficient data to evaluate the DoIP header, the payload type is diagnostic message and the Routing was already activated for the SourceAddress/TargetAddress combination on this DoIPInterface, the DoIP module shall call the PduR\_DoIPTpStartOfReception with the according id set to the DoIPPduRRxPduId matching the SourceAddress/TargetAddress combination of the diagnostic message on this DoIPInterface, set the info.SduLength to the already received diagnostic data, set the info->SduDataPtr to the buffer containing the received diagnostic data and set the TpSduLength to the total size of the diagnostic message

Note: For the SourceAddress/TargetAddress combinations refer to configuration con-

<span id="page-46-5"></span>**[SWS\_DoIP\_00260]** dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_OK the reception was accepted and the DoIP module shall forward already received data of the diagnostic message to the upper layer by subsequent calls to PduR\_DoIPTpCopyRx

<span id="page-46-4"></span>**[SWS\_DoIP\_00218]** dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_OK the reception was accepted and the DoIP shall forward all subsequent calls to DoIP\_So AdTpCopyRxData directly to PduR\_DoIPTpCopyRxData until all diagnostic data was

47 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

available buffer after copying and return BUFREQ\_OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

return BUFREQ\_E\_NOT\_OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

extracted from DoIP Header.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

[\[SWS\\_DoIP\\_00219\]](#page-47-3).c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

[7.3.1\)](#page-27-0).

stream.

tainer DoIPChannel.

Data.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

handed to the PduR.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

<span id="page-47-6"></span>**[SWS\_DoIP\_00259]** dAt the end of the copy procedure via PduR\_DoIPTpCopyRxData to PduR, the DoIP module has to modify the available buffer size pointer returned to

<span id="page-47-5"></span>**[SWS\_DoIP\_00253]** dIf the buffer size reported by PduR\_DoIPTpStartOfReception does not suffice for already received data, DoIP shall abort the reception and call Pdu

<span id="page-47-1"></span>**[SWS\_DoIP\_00216]** dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_E\_NOT\_ OK, the DoIP module shall send a diagnostic negative acknowledge message with the diagnostic message negative acknowledge code set to 0x08 and discard all the

Note: PduR\_DoIPTpRxIndication() will not be called when PduR\_DoIPStartOfRecep-

<span id="page-47-7"></span>**[SWS\_DoIP\_00311]** dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_E\_OVFL, the DoIP module shall send a diagnostic negative acknowledge message with the diagnostic message negative acknowledge code set to 0x05 and discard all the TCP

<span id="page-47-2"></span>**[SWS\_DoIP\_00217]** dIf PduR\_DoIPTpCopyRxData returns BUFREQ\_E\_NOT\_OK, the DoIP module shall discard all the TCP data until the next DoIP message and call the PduR\_DoIPTpRxIndication with the according PduId and the result set to E\_NOT\_

<span id="page-47-4"></span>**[SWS\_DoIP\_00221]** dIf all diagnostic data was successfully forwarded to the PduR (see [\[SWS\\_DoIP\\_00216\]](#page-47-1)) the DoIP module shall call the PduR\_DoIPTpRxIndication

<span id="page-47-3"></span>**[SWS\_DoIP\_00219]** dIf the DoIP module has received with the DoIP\_SoAdTpCopy RxData operations enough data to evaluate the DoIP header and the payload type is not diagnostic message (see [\[SWS\\_DoIP\\_00214\]](#page-46-3)), the DoIP module shall receive via subsequent calls to DoIP\_SoAdTpCopyRxData all data for the DoIP message and

Note: The possible DoIP messages on TCP are described in Table 2 and in the ac-

<span id="page-47-0"></span>**[SWS\_DoIP\_00200]** dIf the function DoIP\_SoAdTpRxIndication is called the DoIp module shall release all data connected to the reception and forward the result to PduR\_ DoIPTpRxIndication if a reception for diagnostic message is currently ongoing.c*[\(SRS\\_-](#page-14-1)*

Note: The function DoIP\_SoAdTpRxIndication is only called once when the socket is

**[SWS\_DoIP\_00258]** dIf the DoIP module is called with DoIP\_TpCancelReceive, the DoIP module shall call the SoAd\_TpCancelReceive function with the RxPduId that is

48 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

retrieved via the according configured DoIPSoAdTcpRxPduRef.c*()*

with the according PduId and the result set to E\_OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

SoAd in order to stop before the next DoIP header.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

R\_DoIPTpRxIndication with E\_NOT\_OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

TCP data until the next DoIP message.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

data until the next DoIP message.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

tion() does not return BUFREQ\_OK.

OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

process it.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*[Eth\\_00024\)](#page-14-1)*

closed.

cording chapters in this specification.

<span id="page-48-0"></span>**7.5.2 Transmission of a TCP DoIP message**

module shall discard the DoIP message.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*[00024\)](#page-14-1)*

<span id="page-48-1"></span>**[SWS\_DoIP\_00220]** dIf the DoIP module needs to send a DoIP message that is not a diagnostic message on the TCP connection, the DoIP shall call the SoAd\_TpTransmit with the TxPduId containing the Id of the according socket, the PduInfoPtr.SduLength set to the size of the data to be transmitted and lock the buffer to send.c*[\(SRS\\_Eth\\_-](#page-14-1)*

Note: If the call to SoAd\_TpTransmit returns E\_OK the DoIP module shall consider that the data will be transmitted by subsequent calls to the DoIP\_SoAdTpCopyTxData.

<span id="page-48-2"></span>**[SWS\_DoIP\_00223]** dIf the call to SoAd\_TpTransmit returns E\_NOT\_OK the DoIP

<span id="page-48-3"></span>**[SWS\_DoIP\_00224]** dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit, with a valid id and the info.SduLength is set to 0 the DoIP shall return BUFREQ\_OK and set the parameter availableDataPtr to the total available

<span id="page-48-4"></span>**[SWS\_DoIP\_00225]** dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit, with a valid id and the info.SduLength is not set to 0, the DoIP module shall copy the bytes specified in the info.SduLength to the info->SduData Ptr, return BUFREQ\_OK and set the parameter availableDataPtr to the total available data size of the current DoIP message after the copy process.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

<span id="page-48-6"></span>**[SWS\_DoIP\_00229]** dIf the function DoIP\_SoAdTpTxConfirmation is called the DoIP

<span id="page-48-7"></span>**[SWS\_DoIP\_00230]** dIf the function DoIP\_TpTransmit or DoIP\_IfTransmit is called and the data package is allowed to be sent according to the current DoIP protocol related

1.) If the connection to the SoAd is idle, the DoIP shall call the SoAd\_TpTransmit

2.) If the connection to the SoAd is not idle, the DoIP shall store the transmission request and call SoAd\_TpTransmit according to [\[SWS\\_DoIP\\_00284\]](#page-48-8) as soon as the

<span id="page-48-8"></span>**[SWS\_DoIP\_00284]** dTo transmit a DoIP diagnostic message the DoIP shall assemble the DoIP header considering the information of the handed PduInfoPtr.SduLength and call SoAd\_TpTransmit with the TxPduId set to the according PduId of the socket connection and the PduInfoPtr.SduLength set to the sum of the following lengths: DoIP header (8 Byte), the DoIP diagnostic message specific data (4 Byte) and received length of the call to DoIP\_TpTransmit or DoIP\_IfTransmit (PduInfoPtr.SduLength).c

<span id="page-48-5"></span>**[SWS\_DoIP\_00226]** dIf the function DoIP\_TpTransmit or DoIP\_IfTransmit is called and the data package is not allowed according to the current DoIP protocol related infor-

49 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

mation, the DoIP module shall return E\_NOT\_OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

data size of the current DoIP message to be transmitted.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

module shall release the buffer related to the id.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

information, the DoIP module shall return E\_OK.

function according to [\[SWS\\_DoIP\\_00284\]](#page-48-8).

connection is idle again.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

<span id="page-49-6"></span>**[SWS\_DoIP\_00279]** dIf the DoIPPduType of a DoIPPduRTxPdu is DOIP\_IFPDU, the content of the PDU provided by DoIP\_IfTransmit shall be stored completely in the Do IP internal buffer. If the buffer is too small, E\_NOT\_OK shall be returned immediately.c

Note: If the function SoAd\_TpTransmit returns for the use case "diagnostic message" E\_OK, the DoIP module shall consider that the data will be transmitted by subsequent

<span id="page-49-0"></span>**[SWS\_DoIP\_00228]** dIf the call to SoAd\_TpTransmit returns for the use case "diagnostic message" E\_NOT\_OK the DoIP module shall discard the DoIP message and, in case the DoIPPduType of the corresponding DoIPPduRTxPdu is DOIP\_TPPDU, call the PduR\_DoIPTpTxConfirmation with result set to E\_NOT\_OK.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

<span id="page-49-1"></span>**[SWS\_DoIP\_00231]** dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit for the use case "diagnostic message", with a valid id and the info.SduLength is set to 0 the DoIP shall return BUFREQ\_OK and set the parameter availableDataPtr to the total available data size of the current buffered DoIP

Note: This means that only the length for the created DoIP header and the diagnostic

<span id="page-49-2"></span>**[SWS\_DoIP\_00232]** dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit for the use case "diagnostic message" with a valid id and the info.SduLength is not set to 0, the DoIP module shall copy the bytes specified in the info.SduLength to the info->SduDataPtr. If the requested bytes are more than in the Do IP internal buffer, the DoIP shall call the PduR\_DoIPTpCopyTxData with the info.Sdu Length set to the remaining requested data bytes and the info-> SduDataPtr set to the

<span id="page-49-4"></span>**[SWS\_DoIP\_00254]** dIf the call to PduR\_DoIPTpCopyTxData returns BUFREQ\_OK or all the requested data was part of the DoIP internal buffer, the DoIP module shall return BUFREQ\_OK and set the parameter availableDataPtr to the remaining data size of the DoIP header and diagnostic SourceAddress/TargetAddress if they have not been copied completely or to the remaining data size returned from PduR\_DoIPTpCopyTx

<span id="page-49-3"></span>**[SWS\_DoIP\_00233]** dIf the DoIP module has copied via subsequent calls to DoIP\_So AdTpCopyTxData for the use case "diagnostic message" all information stored in the DoIP internal buffer, the DoIP module shall forward all subsequent calls to DoIP\_SoAd TpCopyTxData/DoIP\_SoAdTpTxConfirmation for this transmission directly to the PduR using PduR\_DoIPTpCopyTxData/PduR\_DoIPTpTxConfirmation in case the DoIPPdu RTxPdu is DOIP\_TPPDU and PduR\_DoIPIfTxConfirmation otherwise, and release the

<span id="page-49-5"></span>**[SWS\_DoIP\_00257]** dIf the DoIP module is called with DoIP\_TpCancelTransmit or Do IP\_IfCancelTransmit, the DoIP module shall call the SoAd\_TpCancelTransmit function

50 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

SourceAddress/TargetAddress is returned and not the total data length.

position where the PduR shall continue to copy the data.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

Data.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

calls to the DoIP\_SoAdTpCopyTxData.

message to be transmitted.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

internal buffer for this transmission.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

of the according SoAdTxPduId.c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

)

<span id="page-50-0"></span>**7.6 Error classification**

<span id="page-50-1"></span>**7.6.1 Development Errors**

Wrong Lower Layer (SoAd) or Upper Layer (Pdu

*Type of error Related error code Error value* API service call without module initialization DOIP\_E\_UNINIT 0x01 NULL-Pointer on any API call DOIP\_E\_PARAM\_POINTER 0x02

API call with invalid Parameter DOIP\_E\_INVALID\_PARAMETER 0x04 DoIP Init service call failure DOIP\_E\_INIT\_FAILED 0x05

51 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

DOIP\_E\_INVALID\_PDU\_SDU\_ID 0x03

**[SWS\_DoIP\_00148]** d

<span id="page-50-2"></span>**7.6.2 Runtime Errors**

<span id="page-50-3"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-50-4"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-50-5"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

Router) Id received

c*()*

<span id="page-51-0"></span>**8 API specification**

*Module Header File Imported Type*

SoAd SoAd.h SoAd\_SoConIdType

Std Std\_Types.h Std\_ReturnType

generated by the RTE generator:

*Name* DoIP\_PowerStateType

**[SWS\_DoIP\_00266]** d

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_DoIP\_Type.h

The follwing types shall be imported by the DoIP module from the modules given:

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

SoAd.h SoAd\_SoConModeType

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType

c*()* The following types are contained in the Rte\_DoIP\_Type.h header file, which is

0x03-0xFF 0x03-0xFF Reserved

52 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

*Description* Used for handling of the PowerMode in DoIP entity status requests

<span id="page-51-2"></span>DOIP\_NOT\_READY 0x00 DoIP Power Mode "not ready" DOIP\_READY 0x01 DoIP Power Mode "ready"

DOIP\_NOT\_SUPPORTED 0x02 DoIP Power Mode "not supported"

Std\_Types.h Std\_VersionInfoType TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_SockAddrType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-51-1"></span>**8.1 Imported types**

**[SWS\_DoIP\_00020]** d

ComStack\_Types

TcpIp

*Range*

c*()*

**[SWS\_DoIP\_00267]** d

*Description* –

**[SWS\_DoIP\_00268]** d

*Description* –

**[SWS\_DoIP\_00269]** d

*Description* –

**[SWS\_DoIP\_00270]** d

*Description* –

c*()*

c*()*

c*()*

c*()*

*Available via* Rte\_DoIP\_Type.h

*Available via* Rte\_DoIP\_Type.h

*Available via* Rte\_DoIP\_Type.h

*Available via* Rte\_DoIP\_Type.h

*Name* AuthenticationReqDataType\_{Name}

*Name* AuthenticationResDataType\_{Name}

*Name* ConfirmationReqDataType\_{Name}

*Name* ConfirmationResDataType\_{Name}

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-NAME)}

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivationAuthentication Callback.DoIPRoutingActivationAuthenticationResLength)} Elements

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback.Do

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback.Do

53 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-52-2"></span>IPRoutingActivationConfirmationReqLength)} Elements

<span id="page-52-3"></span>IPRoutingActivationConfirmationResLength)} Elements

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

<span id="page-52-1"></span><span id="page-52-0"></span>AuthenticationCallback.DoIPRoutingActivationAuthenticationReqLength)} Elements

OEM-specific use

<span id="page-53-3"></span>**[SWS\_DoIP\_00287]** d

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*Available via* Rte\_DoIP\_Type.h

<span id="page-53-0"></span>**8.2 Type definitions**

<span id="page-53-1"></span>**8.2.1 DoIP\_ConfigType**

*Kind* Structure

*Available via* DoIP.h

*Name* DoIP\_ConfigType

<span id="page-53-2"></span>**8.3 Function definitions**

**[SWS\_DoIP\_00025]** d

*Elements*

c*()*

*Name* DoIP\_FurtherActionByteType

<span id="page-53-5"></span>vehicle announcement.

<span id="page-53-4"></span>Implementation specific *Type* –

*Description* Configuration data structure of the DoIP module

*Range* 0x11..0xFF – Available for additional

**[SWS\_DoIP\_00272]** dThe value of DOIP\_E\_PENDING shall be 0x10.c*()*

The following Data Types shall be used for the functions defined in this specification.

specific

This chapter contains a list of functions provided to upper layer modules.

54 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

*Comment* The content of the configuration data structure is implementation

*Description* Used to get the OEM specific Further Action Byte for the DoIP vehicle identification response/

<span id="page-54-0"></span>**8.3.1 DoIP\_TpTransmit**

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

<span id="page-54-1"></span>**8.3.2 DoIP\_TpCancelTransmit**

*Service Name* DoIP\_TpCancelTransmit

)

*Parameters (in)* TxPduId –

<span id="page-54-3"></span>**[SWS\_DoIP\_00023]** d

*Service ID [hex]* 0x54

*Parameters (inout)* None

*Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Sync/Async* Synchronous

*Service Name* DoIP\_TpTransmit

*Syntax* Std\_ReturnType DoIP\_TpTransmit (

)

*Description* Requests transmission of a PDU.

shall raise the development error DOIP\_E\_UNINIT.c*()*

the development error DOIP\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType DoIP\_TpCancelTransmit ( PduIdType TxPduId

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

**[SWS\_DoIP\_00162]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00163]** dIf development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPPduRTxPduId. If the check fails the

**[SWS\_DoIP\_00164]** dIf development error detection is enabled: The function shall check if the PduInfoPtr is not a NULL\_PTR. If the check fails the function shall raise

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

*Sync/Async* Synchronous Reentrant for different PduIds. Non reentrant for the same PduId.

5

55 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-54-2"></span>**[SWS\_DoIP\_00022]** d

E\_NOT\_OK: Cancellation was rejected by the destination

4

module. *Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

**[SWS\_DoIP\_00166]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00167]** dIf development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPPduRTxPduId. If the check fails the

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

destination module.

module. The call of this API to cancel an ongoing transmission will close the used TCP

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the

*Parameters (out)* None

*Available via* DoIP.h

<span id="page-55-0"></span>**8.3.3 DoIP\_TpCancelReceive**

*Service Name* DoIP\_TpCancelReceive

)

<span id="page-55-1"></span>**[SWS\_DoIP\_00024]** d

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

connection.

shall raise the development error DOIP\_E\_UNINIT.c*()*

*Syntax* Std\_ReturnType DoIP\_TpCancelReceive ( PduIdType RxPduId

shall raise the development error DOIP\_E\_UNINIT.c*()*

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the

destination module.

module. The call of this API to cancel an ongoing reception will close the used TCP connection.

module. *Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

**[SWS\_DoIP\_00169]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00170]** dIf development error detection is enabled: The function shall check if the RxPduId matches a configured DoIPPduRRxPduId. If the check fails the

56 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

E\_NOT\_OK: Cancellation was rejected by the destination

<span id="page-56-0"></span>**8.3.4 DoIP\_IfTransmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

<span id="page-56-1"></span>**8.3.5 DoIP\_IfCancelTransmit**

*Service Name* DoIP\_IfCancelTransmit

)

module.

*Syntax* Std\_ReturnType DoIP\_IfCancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

module. *Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

57 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

<span id="page-56-3"></span>**[SWS\_DoIP\_00278]** d

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Sync/Async* Synchronous

*Sync/Async* Synchronous

*Service Name* DoIP\_IfTransmit

*Syntax* Std\_ReturnType DoIP\_IfTransmit (

)

*Description* Requests transmission of a PDU.

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: Cancellation was rejected by the destination

<span id="page-56-2"></span>**[SWS\_DoIP\_00277]** d

<span id="page-57-0"></span>**8.3.6 DoIP\_Init**

<span id="page-57-3"></span>**[SWS\_DoIP\_00026]** d

*Service Name* DoIP\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

<span id="page-57-1"></span>**8.3.7 DoIP\_GetVersionInfo**

*Service Name* DoIP\_GetVersionInfo

*Syntax* void DoIP\_GetVersionInfo (

*Description* Returns the version information of this module.

the development error DOIP\_E\_PARAM\_POINTER.c*()*

)

c*[\(SRS\\_BSW\\_00407,](#page-14-2) [SRS\\_BSW\\_00411\)](#page-14-3)*

((SRS\_BSW\_00323, SRS\_BSW\_00386)

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

<span id="page-57-2"></span>**[SWS\_DoIP\_00027]** d

*Service ID [hex]* 0x00

*Return value* None

*Available via* DoIP.h

the module's header file.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void DoIP\_Init (

)

[const DoIP\\_ConfigType\\*](#page-53-4) DoIPConfigPtr

*Parameters (in)* DoIPConfigPtr Pointer to the configuration data of the DoIP module

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_DoIP\_00172]** dIf development error detection is enabled: The function shall check if the versioninfo is not a NULL\_PTR. If the check fails the function shall raise

**[SWS\_DoIP\_00030]** dIf source code for caller and callee of DoIP\_GetVersionInfo is available, the DoIP module should realize DoIP\_GetVersionInfo as a macro, defined in

58 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

IP module is operational.

*Description* This service initializes all global variables of the DoIP module. After return of this service the Do

<span id="page-58-0"></span>**8.3.8 DoIP\_ActivationLineSwitch**

*Service Name* DoIP\_ActivationLineSwitch

)

*Syntax* void DoIP\_ActivationLineSwitch (

shall raise the development error DOIP\_E\_UNINIT.c*()*

<span id="page-58-1"></span>**8.3.9 DoIP\_ TriggerVehicleAnnouncement**

*Service Name* DoIP\_TriggerVehicleAnnouncement

)

*Syntax* void DoIP\_TriggerVehicleAnnouncement ( uint8 InterfaceId

raise the development error DOIP\_E\_INVALID\_PARAMETER.c*()*

uint8 InterfaceId , boolean\* Active

*Parameters (in)* InterfaceId Indentifier of the DoIP interface for which DoIP\_ActivationLine

*Description* This function is to be used by integrators to inform the DoIP implementation about the status of the activation line of a DoIP interface with given InterfaceId.

**[SWS\_DoIP\_00285]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00302]** dIf development error detection is enabled DoIP\_ ActivationLine Switch (InterfaceId,\*Active) shall check if interface identified by InterfaceId actually exists and DoIPInterfaceActLineCtrl is set to TRUE. If the check fails, the function shall

**[SWS\_DoIP\_00303]** dIf development error detection is enabled call to DoIP\_ ActivationLineSwitch shall check if the interface identified by InterfaceId actually exists. If the check fails, the function shall raise the development error DOIP\_E\_INVALID\_PARAM-

5

59 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

*Parameters (inout)* Active Boolean value acting as input parameter to request active/

Switch function is called.

inactive status of the given DoIP Interface and acts as an output

parameter indicating the activation line status.

**[SWS\_DoIP\_91000]** d

*Service ID [hex]* 0x0e

*Parameters (out)* None *Return value* None

*Available via* DoIP.h

c*()*

ETER.c*()*

**[SWS\_DoIP\_91002]** d

*Service ID [hex]* 0x0d

*Sync/Async* Asynchronous

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

Announcement is called.

interfaces with given InterfaceId. This function is just a trigger to start the DoIPInitialVehicle

*Parameters (in)* InterfaceId Indentifier of the DoIP interface for which DoIP\_TriggerVehicle

*Description* This function is used to notify the DoIP module to start vehicle announcement for DoIP

**[SWS\_DoIP\_00304]** dIf development error detection is enabled DoIP\_ TriggerVehicle Announcement shall check if the interface identified by InterfaceId is configured with DoIPInterfaceActLineCtrl set to FALSE. If the check fails the function shall raise the

**[SWS\_DoIP\_00305]** dIf development error detection is enabled call to DoIP\_ Trigger VehicleAnnouncement shall check if the interface identified by InterfaceId actually exists. If the check fails, the function shall raise the development error DOIP\_E\_INVALID\_

In AUTOSAR, the functions a module provides to layers which are placed below the module in the AUTOSAR software layer model, are called 'call-back functions'. Generally, a software entity A (DoIP), which, in order to be informed about some event C in software entity B (SoAd), is registered as interested in event C at software entity B by calling a register mechanism B provides, and is called by entity B if event C occurs.

This chapter contains a list of Call-Back functions which are called by the lower layer

5

60 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

AnnouncementTime timeout.

development error DOIP\_E\_INVALID\_PARAMETER.c*()*

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

PARAMETER.c*()*

SoAd module.

<span id="page-59-2"></span>**[SWS\_DoIP\_00031]** d

*Service ID [hex]* 0x43

<span id="page-59-0"></span>**8.4 Call-back notifications**

<span id="page-59-1"></span>**8.4.1 DoIP\_SoAdTpCopyTxData**

*Service Name* DoIP\_SoAdTpCopyTxData

)

*Syntax* BufReq\_ReturnType DoIP\_SoAdTpCopyTxData ( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

c*()*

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

**[SWS\_DoIP\_00175]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00176]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpTxPduId. If the check fails the

**[SWS\_DoIP\_00177]** dIf development error detection is enabled: The function shall check that neither the info nor the availableDataPtr are a NULL\_PTR. If the check fails

61 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

the function shall raise the development error DOIP\_E\_PARAM\_POINTER.c*()*

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

shall raise the development error DOIP\_E\_UNINIT.c*()*

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Parameters (in)*

**[SWS\_DoIP\_00178]** dIf development error detection is enabled: The function shall check if the retry is a NULL\_PTR. If the check fails the function shall raise the develop-

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

**[SWS\_DoIP\_00180]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00181]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpTxPduId. If the check fails the

**[SWS\_DoIP\_00182]** dIf development error detection is enabled: The function shall check if the result is valid. If the check fails the function shall raise the development

62 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

whether the transmission was successful or not.

ment error DOIP\_E\_INVALID\_PARAMETER.c*()*

<span id="page-61-0"></span>**8.4.2 DoIP\_SoAdTpTxConfirmation**

*Service Name* DoIP\_SoAdTpTxConfirmation

)

*Syntax* void DoIP\_SoAdTpTxConfirmation ( PduIdType id,

shall raise the development error DOIP\_E\_UNINIT.c*()*

error DOIP\_E\_INVALID\_PARAMETER.c*()*

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

<span id="page-61-1"></span>**[SWS\_DoIP\_00032]** d

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-62-0"></span>**8.4.3 DoIP\_SoAdTpCopyRxData**

*Service Name* DoIP\_SoAdTpCopyRxData

)

*Syntax* BufReq\_ReturnType DoIP\_SoAdTpCopyRxData ( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

**[SWS\_DoIP\_00183]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00036]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the

**[SWS\_DoIP\_00184]** dIf development error detection is enabled: The function shall check that neither the info nor the bufferSizePtr are a NULL\_PTR. If the check fails,

63 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

the function shall raise the development error DOIP\_E\_PARAM\_POINTER.c*()*

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

shall raise the development error DOIP\_E\_UNINIT.c*()*

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

<span id="page-62-1"></span>**[SWS\_DoIP\_00033]** d

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-63-0"></span>**8.4.4 DoIP\_SoAdTpStartOfReception**

*Service Name* DoIP\_SoAdTpStartOfReception

)

*Syntax* BufReq\_ReturnType DoIP\_SoAdTpStartOfReception (

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

**[SWS\_DoIP\_00186]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00187]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the

**[SWS\_DoIP\_00188]** dIf development error detection is enabled: The function shall check if the bufferSizePtr is not a NULL\_PTR. If the check fails the function shall raise

**[SWS\_DoIP\_00189]** dIf development error detection is enabled: The function shall check if the TpSduLength is not 0. If TpSduLength is not 0 the function shall raise the

64 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

is aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

PduIdType id,

Length equal to 0.

shall raise the development error DOIP\_E\_UNINIT.c*()*

the development error DOIP\_E\_PARAM\_POINTER.c*()*

development error DOIP\_E\_INVALID\_PARAMETER.c*()*

<span id="page-63-1"></span>**[SWS\_DoIP\_00037]** d

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

Note: This is because SoAd will call the DoIP module only once with the TpSduLength

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

**[SWS\_DoIP\_00190]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00191]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the

**[SWS\_DoIP\_00192]** dIf development error detection is enabled: The function shall check if the result is valid. If the check fails the function shall raise the development

65 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

set to 0 after the TCP connection has been established.

<span id="page-64-0"></span>**8.4.5 DoIP\_SoAdTpRxIndication**

*Service Name* DoIP\_SoAdTpRxIndication

)

*Syntax* void DoIP\_SoAdTpRxIndication (

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

shall raise the development error DOIP\_E\_UNINIT.c*()*

error DOIP\_E\_INVALID\_PARAMETER.c*()*

<span id="page-64-1"></span>**[SWS\_DoIP\_00038]** d

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-65-0"></span>**8.4.6 DoIP\_SoAdIfRxIndication**

*Service Name* DoIP\_SoAdIfRxIndication

)

*Syntax* void DoIP\_SoAdIfRxIndication (

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

shall raise the development error DOIP\_E\_UNINIT.c*()*

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_DoIP\_00246]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00247]** dIf development error detection is enabled: The function shall check if the RxPduId matches a configured DoIPSoAdUdpRxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

**[SWS\_DoIP\_00248]** dIf development error detection is enabled: The function shall check the validity of the PduInfoPtr and call the DET with DOIP\_E\_PARAM\_POINTER

5

66 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-65-2"></span>**[SWS\_DoIP\_00244]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

error id if it is a NULL\_PTR.c*()*

<span id="page-65-3"></span>**[SWS\_DoIP\_00245]** d

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

<span id="page-65-1"></span>**8.4.7 DoIP\_SoAdIfTxConfirmation**

*Service Name* DoIP\_SoAdIfTxConfirmation

)

*Syntax* void DoIP\_SoAdIfTxConfirmation (

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

*Sync/Async* Synchronous

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**[SWS\_DoIP\_00249]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00250]** dIf development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPSoAdUdpTxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c*()*

failure to transmit a PDU.

shall raise the development error DOIP\_E\_UNINIT.c*()*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

<span id="page-66-0"></span>**8.4.8 DoIP\_SoConModeChg**

*Service Name* DoIP\_SoConModeChg

*Syntax* void DoIP\_SoConModeChg (

)

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

Mode new mode

<span id="page-66-1"></span>**[SWS\_DoIP\_00039]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

shall raise the development error DOIP\_E\_UNINIT.c*()*

development error DOIP\_E\_INVALID\_PARAMETER.c*()*

*Parameters (in)*

*Sync/Async* Synchronous

c*[\(SRS\\_Eth\\_00024\)](#page-14-1)*

the PDU failed.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

SoConId socket connection index specifying the socket connection with the

mode change.

*Description* Notification about a SoAd socket connection state change, e.g. socket connection gets online

**[SWS\_DoIP\_00193]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00194]** dIf development error detection is enabled: The function shall check if the SoConId and Mode are valid. If the check fails the function shall raise the

67 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-67-0"></span>**8.4.9 DoIP\_LocalIpAddrAssignmentChg**

*Service Name* DoIP\_LocalIpAddrAssignmentChg

)

*Syntax* void DoIP\_LocalIpAddrAssignmentChg (

SoAd\_SoConIdType SoConId, TcpIp\_IpAddrStateType State

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

State state of IP address assignment

*Description* This function gets called by the SoAd if an IP address assignment related to a socket

**[SWS\_DoIP\_00195]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00196]** dIf development error detection is enabled: The function shall check if the SoConId and State are valid. If the check fails the function shall raise the

The Basic Software Scheduler within the Rte [\[8\]](#page-9-11) directly calls these functions. The following functions shall have no return value and no parameter. All functions shall be

5

68 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

SoConId socket connection index specifying the socket connection where the IP address assigment has changed

connection changes (i.e. new address assigned or assigned address becomes invalid).

<span id="page-67-3"></span>**[SWS\_DoIP\_00040]** d

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

c*[\(SRS\\_Eth\\_00081,](#page-18-0) [SRS\\_Eth\\_00028\)](#page-17-0)*

<span id="page-67-1"></span>**8.5 Scheduled functions**

<span id="page-67-2"></span>**8.5.1 DoIP\_MainFunction**

*Service Name* DoIP\_MainFunction

*Syntax* void DoIP\_MainFunction ( void )

**[SWS\_DoIP\_00041]** d

non reentrant.

shall raise the development error DOIP\_E\_UNINIT.c*()*

development error DOIP\_E\_INVALID\_PARAMETER.c*()*

*Parameters (in)*

*Sync/Async* Synchronous

4

**[SWS\_DoIP\_00042]** dThe main function for scheduling the DoIP module (Entry point for scheduling) shall be called by the Schedule Manager according to the configured

**[SWS\_DoIP\_00043]** dThe call period of the DoIP\_MainFunction() is determined by the

This chapter defines all interfaces which are required to fulfill the core functionality of

PduR\_DoIPTpCopyRxData PduR\_DoIPTp.h This function is called to provide the received data of

PduR\_DoIPTpCopyTxData PduR\_DoIPTp.h This function is called to acquire the transmit data of

PduR\_DoIPTpRxIndication PduR\_DoIPTp.h Called after an I-PDU has been received via the TP

5

69 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

J1979-DA)

availableDataPtr.

was successful or not.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

Dcm\_GetVin Dcm.h Function to get the VIN (as defined in SAE

*Description* Schedules the Diagnostic over IP module. (Entry point for scheduling)

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

configuration parameter DoIPMainFunctionPeriod.c*()*

*Service ID [hex]* 0x02

c*()*

call period.c*()*

the module.

**[SWS\_DoIP\_00044]** d

*Available via* SchM\_DoIP.h

<span id="page-68-0"></span>**8.6 Expected Interfaces**

<span id="page-68-1"></span>**8.6.1 Mandatory Interfaces**

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

controller used by the SoAd socket connection

read the currently configured hostname, i.e. FQDN option in the DHCP submodule of the TCP/IP stack.

used for the socket connection specified by SoConId

which shall be used for the socket connection

set the hostname, i.e. FQDN option in the DHCP

confirms the transmission of a PDU, or the failure to

specified by SoConId is initiated.

submodule of the TCP/IP stack.

Length equal to 0.

by SoConId.

specified by SoConId.

specified TxPduId.

by SoConId.

is released.

transmit a PDU.

4

PduR\_DoIPTpStartOfReception PduR\_DoIPTp.h This function is called at the start of receiving an

PduR\_DoIPTpTxConfirmation PduR\_DoIPTp.h This function is called after the I-PDU has been

SoAd\_CloseSoCon SoAd.h This service closes the socket connection specified

SoAd\_GetPhysAddr SoAd.h Retrieves the physical source address of the EthIf

SoAd\_GetSoConId SoAd.h Returns socket connection index related to the

SoAd\_OpenSoCon SoAd.h This service opens the socket connection specified

SoAd\_ReadDhcpHostNameOption SoAd.h By this API service an upper layer of the SoAd can

SoAd\_ReleaseIpAddrAssignment SoAd.h By this API service the local IP address assignment

SoAd\_RequestIpAddrAssignment SoAd.h By this API service the local IP address assignment

SoAd\_WriteDhcpHostNameOption SoAd.h By this API service an upper layer of the SoAd can

This chapter defines all interfaces which are required by the DoIP module to fulfill an

Det\_ReportError Det.h Service to report development errors.

PduR\_DoIPIfTxConfirmation PduR\_DoIPIf.h The lower layer communication interface module

c*()* Note: The PduR\_DoIPIfTxConfirmation optional interface is needed only if the Do IPPduType is set to DOIP\_IFPDU for at least one Tx PDU, which is the case when

70 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

SoAd\_TpTransmit SoAd.h Requests transmission of a PDU.

c*()*

<span id="page-69-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_DoIP\_00045]** d

optional functionality of the DoIP module.

UUDT frames are sent via Ethernet

*API Function Header File Description*

*API Function Header File Description*

<span id="page-70-0"></span>**8.6.3 Configurable interfaces**

<span id="page-70-3"></span>**[SWS\_DoIP\_00047]** d

faces is not fixed because they are configurable.

<span id="page-70-1"></span>**8.6.3.1 <User>\_DoIPGetPowerModeCallback**

*Service Name* <User>\_DoIPGetPowerModeCallback

)

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None

*Available via* DoIP\_Externals.h

c*[\(SRS\\_Eth\\_00080\)](#page-17-2)*

<span id="page-70-4"></span>**[SWS\_DoIP\_00048]** d

*Syntax* Std\_ReturnType <User>\_DoIPGetPowerModeCallback (

[DoIP\\_PowerStateType\\*](#page-51-2) PowerStateReady

*Return value* Std\_ReturnType E\_OK: PowerStateReady contains valid information

*Description* Callback function to check if the PowerMode of the DoIP entity is ready or not.

*Syntax* Std\_ReturnType <User>\_DoIPRoutingActivationConfirmation (

const uint8\* ConfirmationReqData, uint8\* ConfirmationResData

*Parameters (in)* ConfirmationReqData Pointer to OEM specific bytes for Routing activation request. Only

*Parameters (out)* Confirmed Pointer containing the information if Confirmation was successful

OK. 5

71 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

boolean\* Confirmed,

<span id="page-70-2"></span>**8.6.3.2 <User>\_DoIPRoutingActivationConfirmation**

*Service Name* <User>\_DoIPRoutingActivationConfirmation

)

*Sync/Async* Synchronous *Reentrancy* Don't care

*Parameters (inout)* None

*Parameters (out)* PowerStateReady Pointer containing the information of the PowerModeStatus. Only

<span id="page-70-5"></span>valid if the return value equals E\_OK.

E\_NOT\_OK: PowerStateReady contains no valid information

<span id="page-70-6"></span>needed if DoIPRoutingActivationConfirmationReqLength is not 0.

(TRUE) or not (FALSE). Only valid if the return value equals E\_

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of inter-

activation. Only needed if DoIPRoutingActivationConfirmationRes Length if not 0. Contains valid data if function return with E\_OK.

DOIP\_E\_PENDING: Confirmation still running. Call next DoIP\_

<span id="page-71-2"></span>needed if DoIPRoutingActivationAuthenticationReqLength is not

(TRUE) or not (FALSE). Only valid if the return value equals E\_

Only needed if DoIPRoutingActivationAuthenticationResLength if

DOIP\_E\_PENDING: Authentication still running. Call next DoIP\_

E\_NOT\_OK: Authentified and/or AuthenticationResData do not

not 0. Contains valid data if function return with E\_OK.

Authentified Pointer containing the information if Confirmation was successful

AuthenticationResData Pointer to OEM specific bytes for Response on Routing activation.

MainFunction cycle again.

contain valid information.

E\_NOT\_OK: Confirmed and/or ConfirmationResData do not

4

*Return value* Std\_ReturnType E\_OK: Confirmed and ConfirmationResData contain valid Data.

*Description* Callback function to get the confirmation for the Routing Activation.

*Syntax* Std\_ReturnType <User>\_DoIPRoutingActivationAuthentication (

const uint8\* AuthenticationReqData, uint8\* AuthenticationResData

*Parameters (in)* AuthenticationReqData Pointer to OEM specific bytes for Routing activation request. Only

0.

OK.

*Return value* Std\_ReturnType E\_OK: Authentified and AuthenticationResData contain valid Data.

72 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

boolean\* Authentified,

*Description* Callback function to get the confirmation for the Routing Activation.

<span id="page-71-0"></span>**8.6.3.3 <User>\_DoIPRoutingActivationAuthentication**

*Service Name* <User>\_DoIPRoutingActivationAuthentication

)

*Sync/Async* Synchronous *Reentrancy* Don't care

*Available via* DoIP\_Externals.h

c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

*Parameters (inout)* None

*Parameters (out)*

*Available via* DoIP\_Externals.h

c*[\(SRS\\_Eth\\_00084\)](#page-19-0)*

<span id="page-71-1"></span>**[SWS\_DoIP\_00049]** d

ConfirmationResData Pointer to OEM specific bytes for Response on Routing

MainFunction cycle again.

contain valid information.

<span id="page-72-4"></span>E\_NOT\_OK: GroupIdentifier Synchronization could not be

E\_NOT\_OK: GroupId does not contain a valid value

configured to get on a vehicle identification the GID. If the return value is not E\_OK the DoIP

triggered so try again next MainFunction

GidSyncCallback is configured to trigger the synchronization process of the GroupIdentifier.

<span id="page-72-0"></span>**8.6.3.4 <User>\_DoIPTriggerGidSyncCallback**

*Service Name* <User>\_DoIPTriggerGidSyncCallback

void )

*Syntax* Std\_ReturnType <User>\_DoIPTriggerGidSyncCallback (

*Return value* Std\_ReturnType E\_OK: GroupIdentifier Synchronization was triggered

*Description* Function is used in the case that DoIPVinGIDMaster is set to true and a container DoIPTrigger

<span id="page-72-2"></span>**[SWS\_DoIP\_00050]** d

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP\_Externals.h

<span id="page-72-1"></span>**8.6.3.5 <User>\_DoIPGetGidCallback**

*Service Name* <User>\_DoIPGetGidCallback

<span id="page-72-5"></span>)

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None

*Available via* DoIP\_Externals.h

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*Syntax* Std\_ReturnType <User>\_DoIPGetGidCallback ( uint8\* GroupId

*Parameters (out)* GroupId Pointer to GroupIdentifier

shall use the default GID.

*Return value* Std\_ReturnType E\_OK: GroupId contains a valid value

*Description* Function is used in the case that DoIPVinGIDMaster is set to false and DoIPGetGidCallback is

73 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

<span id="page-72-3"></span>**[SWS\_DoIP\_00051]** d

<span id="page-73-0"></span>**8.6.3.6 <User>\_DoIPGetFurtherActionByteCallback**

*Syntax* Std\_ReturnType <User>\_DoIPGetFurtherActionByteCallback (

[DoIP\\_FurtherActionByteType\\*](#page-53-5) FurtherActionByte

*Parameters (out)* FurtherActionByte Pointer containing the information of the FurtherActionByte. Only

*Description* Callback function to get the OEM specific Further Action Byte for the DoIP vehicle identification

The following section describes the DoIP service representation and the condition for which configuration Services have to be requested and provided by the DoIP module.

**[SWS\_DoIP\_00052]** dA DoIP Service Component with the ShortName DoIP shall be

The DoIP Service Component shall provide the interface CallbackGetPowerMode as described below to request the value of the Power mode for DoIP diagnostic power

*Variation* {ecuc(DoIP/DoIPGeneral/DoIPPowerModeCallback/DoIPPowerModeDirect)} == NULL

<span id="page-73-6"></span><span id="page-73-5"></span><span id="page-73-4"></span>1 E\_NOT\_OK Operation failed

5

74 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

*Possible Errors* 0 E\_OK Operation successful

*Return value* Std\_ReturnType E\_OK: FurtherActionByte contains valid information

response/vehicle announcement.

provided based on the configuration of the DoIP module.c*()*

<span id="page-73-7"></span>valid if the return value equals E\_OK.

E\_NOT\_OK: FurtherActionByte contains no valid information

*Service Name* <User>\_DoIPGetFurtherActionByteCallback

)

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None

*Available via* DoIP\_Externals.h

<span id="page-73-1"></span>**8.6.4 DoIP Service Component**

*Name* CallbackGetPowerMode

*Operation* GetPowerMode

*Parameters* PowerStateReady

*Mapped to API* [<User>\\_DoIPGetPowerModeCallback](#page-70-5)

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

mode handling.

<span id="page-73-3"></span>**[SWS\_DoIP\_00054]** d

*Comment* – *IsService* true

*Comment* –

*Variation* –

<span id="page-73-2"></span>**[SWS\_DoIP\_00288]** d

4

c*[\(SRS\\_Eth\\_00080\)](#page-17-2)* The DoIP Service Component shall be equipped with a service port as described below to request the value of the Power mode for DoIP diagnostic

*Type* [DoIP\\_PowerStateType](#page-51-2)

*Kind* RequiredPort *Interface* [CallbackGetPowerMode](#page-73-6)

*Variation* {ecuc(DoIP/DoIPGeneral/DoIPPowerModeCallback/DoIPPowerModeDirect)} == NULL

c*[\(SRS\\_Eth\\_00080\)](#page-17-2)* The DoIP Service Component shall provide the service port interface <NameOfRoutingActivation>\_RoutingActivation as described below for each Do IPRoutingActivation that has at least DoIPRoutingActivationConfirmationCallback or DoIPRoutingActivationAuthenticationCallback configured without direct Callback func-

*Variation* (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

<span id="page-74-3"></span><span id="page-74-2"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Variation* (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

5

75 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-74-4"></span>16 DOIP\_E\_PENDING RoutingActivation still pending.

ActivationConfirmationFunc)} == ""))

<span id="page-74-5"></span>AuthenticationCallback)} != null) && ({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting Activation/DoIPRoutingActivationAuthenticationCallback/DoIPRoutingActivationAuthentication Func)} == "")) || (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/Do IPRoutingActivationConfirmationCallback)} != null) && ({ecuc(DoIP/DoIPConfigSet/Do IPInterface/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-NAME)}

AuthenticationCallback)} != NULL) && ({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting Activation/DoIPRoutingActivationAuthenticationCallback/DoIPRoutingActivationAuthentication

*Direction* OUT *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-73-5)

*Possible Errors* [E\\_OK](#page-73-4)

power mode handling.

<span id="page-74-0"></span>**[SWS\_DoIP\_00261]** d

*Description* –

<span id="page-74-1"></span>**[SWS\_DoIP\_00055]** d

*Comment* – *IsService* true

*Comment* –

*Parameters* Authentified

*Possible Errors*

*Name* {Name}\_RoutingActivation

*Operation* RoutingActivationAuthentication

*Mapped to API* [<User>\\_DoIPRoutingActivationAuthentication](#page-71-2)

Func)} ==NULL))

*Type* boolean

tions.

*Name* CBGetPowerMode

4

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

ConfirmationCallback)} != NULL) && ({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting Activation/DoIPRoutingActivationConfirmationCallback/DoIPRoutingActivationConfirmation

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

ActivationConfirmationCallback.DoIPRoutingActivationConfirmationReq

ActivationAuthenticationCallback.DoIPRoutingActivationAuthenticationReq

ActivationAuthenticationCallback.DoIPRoutingActivationAuthenticationRes

*Type* [AuthenticationReqDataType\\_{Name}](#page-52-0)

Activation.SHORT-NAME)}

Activation.SHORT-NAME)}

*Variation* (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

*Type* [ConfirmationReqDataType\\_{Name}](#page-52-2)

Length)} > 0

Activation.SHORT-NAME)}

5

76 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

*Type* [ConfirmationResDataType\\_{Name}](#page-52-3)

*Type* [AuthenticationResDataType\\_{Name}](#page-52-1)

Length)} > 0

Length)} > 0

*Direction* OUT *Comment* – *Variation* – AuthenticationReqData

*Direction* IN *Comment* –

AuthenticationResData

*Direction* OUT *Comment* –

[E\\_NOT\\_OK](#page-74-3) [DOIP\\_E\\_PENDING](#page-74-4)

*Mapped to API* [<User>\\_DoIPRoutingActivationConfirmation](#page-70-6)

Func)} ==NULL)) Confirmed

*Direction* IN *Comment* –

ConfirmedResData

*Direction* OUT

*Comment* –

*Type* boolean *Direction* OUT *Comment* – *Variation* – ConfirmedReqData

*Operation* RoutingActivationConfirmation

*Possible Errors* [E\\_OK](#page-74-2)

*Comment* –

*Parameters*

4

Activation.SHORT-NAME)}

c*[\(SRS\\_Eth\\_00084\)](#page-19-0)* The DoIP Service Component shall be equipped with a service port as described below for each DoIPRoutingActivation that has at least DoIPRouting ActivationConfirmationCallback or DoIPRoutingActivationAuthenticationCallback con-

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-NAME)}

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPTriggerGidSyncCallback)} != NULL) && ({ecuc(DoIP/Do

<span id="page-76-3"></span>1 E\_NOT\_OK Operation failed

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)* The DoIP Service Component shall be equipped with a service port as described below if the container DoIPTriggerGIDSyncCallback is configured

77 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-76-2"></span>IP/DoIPGeneral/DoIPVinGidMaster)} == TRUE)

*Possible Errors* 0 E\_OK Operation successful

<span id="page-76-4"></span>IPGeneral/DoIPTriggerGidSyncCallback/DoIPTriggerGidSyncDirect)} == NULL) && ({ecuc(Do

c*[\(SRS\\_Eth\\_00084\)](#page-19-0)* The DoIP Service Component shall provide the service port interface CallbackTriggerGIDSyncronization as described below if the container DoIPTrig-

Length)} > 0

*Kind* RequiredPort *Interface* [{Name}\\_RoutingActivation](#page-74-5)

gerGIDSyncCallback is configured without direct Callback function.

*Possible Errors* [E\\_OK](#page-74-2)

<span id="page-76-1"></span>**[SWS\_DoIP\_00262]** d

*Description* –

<span id="page-76-0"></span>**[SWS\_DoIP\_00056]** d

*Comment* – *IsService* true

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-76-2)

without direct Callback function.

[E\\_NOT\\_OK](#page-74-3) [DOIP\\_E\\_PENDING](#page-74-4)

figured without direct Callback functions.

*Name* CB{Name}RoutingActivation

*Name* CallbackTriggerGIDSynchronization

*Operation* TriggerGIDSynchronization

*Mapped to API* [<User>\\_DoIPTriggerGidSyncCallback](#page-72-4)

[E\\_NOT\\_OK](#page-76-3)

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting ActivationConfirmationCallback.DoIPRoutingActivationConfirmationRes

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

<span id="page-77-1"></span>**[SWS\_DoIP\_00263]** d

*Description* –

<span id="page-77-0"></span>**[SWS\_DoIP\_00057]** d

*Comment* – *IsService* true

*Operation* GetGID *Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-77-3)

without direct Callback function

<span id="page-77-2"></span>**[SWS\_DoIP\_00264]** d

*Description* –

Line for DoIP.

*Name* CBGetGID

*Parameters*

*Mapped to API* [<User>\\_DoIPGetGidCallback](#page-72-5)

Data

*Type* uint8 *Direction* OUT *Comment* –

*Variation* –

*Kind* RequiredPort *Interface* [CallbackGetGID](#page-77-5)

GidCallback/DoIPGetGidDirect)} == NULL)

[E\\_NOT\\_OK](#page-77-4)

*Name* CallbackGetGID

*Name* CBTriggerGIDSynchronization

*Kind* RequiredPort *Interface* [CallbackTriggerGIDSynchronization](#page-76-4)

IPGeneral/DoIPVinGidMaster)} == TRUE)

GidCallback is configured without direct Callback function.

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPTriggerGidSyncCallback)} != NULL) && ({ecuc(DoIP/DoIPGeneral/

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)* The DoIP Service Component shall provide the service port interface CallbackGetGID as described below to request the GID if the container DoIPGet

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPGetGidCallback)} != NULL) && ({ecuc(DoIP/DoIPGeneral/Do

<span id="page-77-4"></span>1 E\_NOT\_OK Operation failed

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)* The DoIP Service Component shall provide the service port as described below to request the GID if the container DoIPGetGidCallback is configured

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPGetGidCallback)} != NULL) && ({ecuc(DoIP/DoIPGeneral/DoIPGet

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)* The DoIP Service Component shall provide the interface DoIPActivationLineStatus as described below to be informed on the transition of the Activation

78 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-77-5"></span><span id="page-77-3"></span>IPGetGidCallback/DoIPGetGidDirect)} == NULL)

*Possible Errors* 0 E\_OK Operation successful

DoIPTriggerGidSyncCallback/DoIPTriggerGidSyncDirect)} == NULL) && ({ecuc(DoIP/Do

The DoIP Service Component shall provide the interface CallbackGetFurtherAction Byte as described below to request the value of the OEM specific Further Action Byte

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPFurtherActionByteCallback/DoIPFurtherAction

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)* The DoIP Service Component shall be equipped with a service port per DoIPInterface as described below to request the value of the Further Action

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPFurtherActionByteCallback/DoIPFurtherActionByte

79 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

Byte for DoIP diagnostic vehicle identification response/vehicle announcement.

<span id="page-78-3"></span>1 E\_NOT\_OK Operation failed

*Type* [DoIP\\_FurtherActionByteType](#page-53-5)

for the DoIP vehicle identification response/vehicle announcement.

<span id="page-78-4"></span><span id="page-78-2"></span>ByteDirect)} == NULL

*Mapped to API* [<User>\\_DoIPGetFurtherActionByteCallback](#page-73-7)

FurtherActionByte

*Direction* OUT *Comment* –

*Name* CBGetfurtherActionByte\*\_{DoIPInterface\_short\_name}\*

Direct)} == NULL

*Kind* RequiredPort *Interface* [CallbackGetFurtherActionByte](#page-78-4)

*Variation* –

[E\\_NOT\\_OK](#page-78-3)

*Possible Errors* 0 E\_OK Operation successful

<span id="page-78-1"></span>**[SWS\_DoIP\_00290]** d

*Comment* – *IsService* true

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-78-2)

<span id="page-78-0"></span>**[SWS\_DoIP\_00289]** d

*Description* –

c*[\(SRS\\_Eth\\_00026\)](#page-16-0)*

*Parameters*

*Name* CallbackGetFurtherActionByte

*Operation* GetFurtherActionByte

<span id="page-79-0"></span>**9 Sequence diagrams**

«module» DoIP

-

 

SoAd\_IfTransmit()

DoIP\_SoAdIfTxConfirmation()

**Figure 9.1: DoIP UDP communication**

80 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

DoIP\_SoAdIfRxIndication()

DoIP\_MainFunction()

 

<span id="page-79-1"></span>**9.1 UDP DoIP communication**

AUTOSAR CP R22-11

«module» SoAd

<span id="page-80-0"></span>**9.2 Rx TCP message**

«module» PduR

loop while connection is open

alt Payload type

[matches diagnostic message]

loop until all data was forwarded to PduR

PduR\_DoIPCopyRxData()

PduR\_DoIPRxIndication()

PduR\_DoIPStartOfReception()

[no diagnostic message]

«module» DoIP

-

 

 

**Figure 9.2: DoIP TCP message reception**

81 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

 

opt Only called once when the socket is closed

DoIP\_SoAdTpRxIndication()

 

 

opt Only when socket connection is opened

DoIP\_SoAdTpCopyRxData()

DoIP\_SoAdTpStartOfReception()

AUTOSAR CP R22-11

«module» SoAd

«module» SoAd

Note that more than one CopyRxData could provide the data of one request, but to

«module» DoIP

-

 -

 - 

 - - 

 

DoIP\_MainFunction()

**Figure 9.3: DoIP TCP message transmission**

82 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

SoAd\_TpTransmit()

SoAd\_TpTransmit()

DoIP\_SoAdTpCopyTxData()

DoIP\_SoAdTpTxConfirmation()

 

 

 

SoAd\_MainFunction()

 

reduce complexity this detail was omitted.

DoIP\_TpTransmit()

<span id="page-81-0"></span>**9.3 Tx TCP message**

«module» PduR

[TCP Message from PduR]

alt

loop until all data is send

PduR\_DoIPCopyTxData()

PduR\_DoIPTxConfirmation()

[DoIP internal TCP Message]

<span id="page-82-0"></span>**9.4 Activation Line Handling - Active**

DoIP\_ActivationLineSwitch(InterfaceId, \*Active)

alt New Activation Line Status == DOIP\_ACTIVATION\_LINE\_ACTIVE

-

«module» DoIP

loop All TCP and UDP connections

opt DoIPRequestAddressAssignment is TRUE

-
 -

-

**Figure 9.4: Activation Line Handling - Active**

83 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

 -

 -

loop over all DoIPUdpVehicleAnnouncementConnection

 -

SoAd\_RequestIpAddrAssignment()

SoAd\_GetSoConId()

SoAd\_OpenSoCon()

DoIP\_LocalIpAddrAssignmentChg()

DoIP\_SoConModeChg()

 -

 -

-

-

«module» Rte

AUTOSAR CP R22-11

«module» SoAd

<span id="page-83-0"></span>**9.5 Activation Line Handling - Inactive**

alt New Activation Line Status == DOIP\_ACTIVATION\_LINE\_INACTIVE

DoIP\_ActivationLineSwitch(InterfaceId, \*Active)

«module» DoIP

loop All TCP and UDP connections

opt DoIPRequestAddressAssignment is TRUE

**Figure 9.5: Activation Line Handling - Inactive**

84 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

SoAd\_GetSoConId()

SoAd\_ReleaseIpAddrAssignment()

DoIP\_LocalIpAddrAssignmentChg()

SoAd\_CloseSoCon()

DoIP\_SoConModeChg()

«module» Rte

AUTOSAR CP R22-11

«module» SoAd

<span id="page-84-0"></span>**10 Configuration specification**

<span id="page-84-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[1\]](#page-9-4).

<span id="page-84-3"></span>**10.2.1 Variants**

<span id="page-84-4"></span>**10.2.2 DoIP**

**Included Containers**

DoIP.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification, Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

intend to leave Chapter 10.1 in the specification to guarantee comprehension.

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. For a detailed descrip-

<span id="page-84-2"></span>**10.2 Configuration and configuration parameters**

For details refer to the chapter 10.1.2 "Variants" in SWS\_BSWGeneral [\[1\]](#page-9-4).

**Description** Configuration of the DoIP (Diagnostic over IP) module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[DoIPConfigSet](#page-94-1) 1 This container contains the configuration parameters and sub

[DoIPGeneral](#page-85-1) 1 This container specifies the general configuration parameters of

85 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

the DoIP module.

<span id="page-84-5"></span>containers of the AUTOSAR DoIP module.

tion of parameters please refer to chapter [7](#page-20-0) and chapter [8.](#page-51-0)

**SWS Item [ECUC\_DoIP\_00001]**

**Module Name** DoIP

**Post-Build Variant Support** true

DoIPPowerModeDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPGetGidDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTriggerGidSyncDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

DoIPConfigSet: EcucParamConfContainerDef

+container

+subContainer

DoIPPowerModeCallback: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer +parameter

DoIPGetGidCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +parameter

DoIPTriggerGidSyncCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-85-1"></span>**Figure 10.1: DoIPConfig**

**Description** This container specifies the general configuration parameters of the DoIP module.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

86 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Description** Switches the development error detection and notification on or off.

DoIP: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPGeneral: EcucParamConfContainerDef

+container

<span id="page-85-0"></span>**10.2.3 DoIPGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_DoIP\_00002]**

**SWS Item [ECUC\_DoIP\_00004] Parameter Name** DoIPDevelopmentErrorDetect

**Type** EcucBooleanParamDef

**Container Name** DoIPGeneral **Parent Container** [DoIP](#page-84-5)

**Parent Container** [DoIPGeneral](#page-85-1)

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**SWS Item [ECUC\_DoIP\_00067] Parameter Name** DoIPDhcpOptionVinUse

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4 **Description** If DoIPDhcpOptionVinUse is set to true the DoIP module will add the VIN to the Dhcp host name if no valid Dhcp host name is already set.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

of a diagnostic entity status response.

**Link time** –

**Post-build time** –

Only the value '0' or '255' is allowed".

**Link time** –

**Post-build time** –

**Description** Maximum Size of the DHCP HostName in ASCII. This parameter is necessary to

5

87 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Description** Specifies the Byte pattern that is used for response messages if no valid GID could be

**Pre-compile time** X All Variants

reserve the correct amount of bytes for working with the DHCP HostName option. Minimum range is 5 because Dhcp Host Name should be at least "DoIP-" on any

**Description** This parameter is used to distinguish the optional support of the Max data size element

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**SWS Item [ECUC\_DoIP\_00073] Parameter Name** DoIPHostNameSizeMax

**SWS Item [ECUC\_DoIP\_00065] Parameter Name** DoIPGIDInvalidityPattern

**Type** EcucIntegerParamDef

retrieved.

configuration.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00064]**

**Type** EcucBooleanParamDef

**Parameter Name** DoIPEntityStatusMaxByteFieldUse

**Value Configuration Class**

**Type** EcucBooleanParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Determines the frequency at which the DoIP\_MainFunction() is called in [s].

**Link time** –

**Post-build time** –

**Description** Specifies the maximum allowed bytes of a DoIP message request without the DoIP

**Link time** –

**Post-build time** –

**Description** This parameter captures the maximum amount of UDP Requests necessary to handle parallel within a single UDP connection.

5

88 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Multiplicity** 1

**Value Configuration Class**

**Range** 5 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**Multiplicity** 1

**Range** 1 .. 255

**SWS Item [ECUC\_DoIP\_00074]**

**Type** EcucIntegerParamDef

**Parameter Name** DoIPMaxUDPRequestPerConnection

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00019] Parameter Name** DoIPMaxRequestBytes

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

header.

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00006] Parameter Name** DoIPMainFunctionPeriod

**Type** EcucFloatParamDef

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

**Range** DOIP\_GATEWAY The DoIP Entity is a DoIP Gateway.

**Link time** –

**Post-build time** –

**Description** Specifies if the DoIP entity shall use its EID if it is the Master for vehicle identification gid on the vehicle identification/vehicle announcement.

**Link time** –

**Post-build time** –

**Description** Activates the DoIP\_GetVersionInfo() API. TRUE: Enables the DoIP\_GetVersionInfo() API. FALSE: DoIP\_GetVersionInfo() API is not included.

**Link time** –

**Post-build time** –

89 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

DOIP\_NODE The DoIP Entity is a DoIP Node.

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00005] Parameter Name** DoIPVersionInfoApi **Parent Container** [DoIPGeneral](#page-85-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00018] Parameter Name** DoIPUseEIDasGID **Parent Container** [DoIPGeneral](#page-85-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00021] Parameter Name** DoIPNodeType **Parent Container** [DoIPGeneral](#page-85-1)

**Description** Describes the Type of the DoIP node.

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00017] Parameter Name** DoIPVinGidMaster **Parent Container** [DoIPGeneral](#page-85-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-85-1)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00066] Parameter Name** DoIPVinInvalidityPattern

**Type** EcucIntegerParamDef

retrieved.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Description** Specifies if the DoIP entity is the Vehicle identification Master for the GID (Group ID).

**Link time** –

**Post-build time** –

**Description** Specifies the Byte pattern that is used for response messages if no valid VIN could be

**Pre-compile time** X All Variants

the GID. (If this container is not present no callback function shall

retrieve the current power mode. This container shall always be

trigger the GID synchronization. (If this container does not exist no callback function shall be used by DoIP module to trigger the

be used by DoIP module to retrive the GID.)

Only the value '0' or '255' is allowed".

**Link time** –

**Post-build time** –

[DoIPGetGidCallback](#page-91-2) 0..1 This container describes the usage of a callback function to get

present.

90 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

GID synchronization.)

[DoIPPowerModeCallback](#page-92-1) 1 This container describes the usage of a callback function to

[DoIPTriggerGidSyncCallback](#page-93-1) 0..1 This container describes the usage of a callback function to

**Pre-compile time** X All Variants

dependency: DoIPUseEIDasGID, DoIPTriggerGIDSynchronization

DoIPVersionInfoApi: EcucBooleanParamDef

DoIPVinInvalidityPattern: EcucIntegerParamDef

DoIPMaxRequestBytes: EcucIntegerParamDef

EcucEnumerationLiteralDef

DOIP\_NODE: EcucEnumerationLiteralDef

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

DoIPUseEIDasGID: EcucBooleanParamDef

DoIPHostNameSizeMax: EcucIntegerParamDef min = 5 max = 255

DoIPGeneral: EcucParamConfContainerDef

DoIPDevelopmentErrorDetect: EcucBooleanParamDef

EcucFloatParamDef

DoIPGIDInvalidityPattern: EcucIntegerParamDef

DoIPEntityStatusMaxByteFieldUse: EcucBooleanParamDef

DoIPVinGidMaster: EcucBooleanParamDef

DoIPMaxUDPRequestPerConnection: EcucIntegerParamDef

**Figure 10.2: [DoIPGeneral](#page-85-1)**

91 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

min = 1 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

DoIPDhcpOptionVinUse: EcucBooleanParamDef

DoIPNodeType:

min = 0 max = INF

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

DoIPMainFunctionPeriod: defaultValue = false

+parameter

+parameter

+parameter

EcucEnumerationParamDef DOIP\_GATEWAY:

+parameter

+parameter

<span id="page-91-0"></span>**10.2.4 DoIPFurtherActionByteCallback**

**SWS Item [ECUC\_DoIP\_00092]**

**SWS Item [ECUC\_DoIP\_00093] Parameter Name** DoIPFurtherActionByteDirect **Parent Container** [DoIPFurtherActionByteCallback](#page-91-3)

**Type** EcucFunctionNameDef

**Parent Container** [DoIPInterface](#page-96-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

<span id="page-91-1"></span>**10.2.5 DoIPGetGidCallback**

**SWS Item [ECUC\_DoIP\_00024] Container Name** DoIPGetGidCallback **Parent Container** [DoIPGeneral](#page-85-1)

**SWS Item [ECUC\_DoIP\_00028] Parameter Name** DoIPGetGidDirect **Parent Container** [DoIPGetGidCallback](#page-91-2)

the GID.)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Container Name** DoIPFurtherActionByteCallback

**Description** This container describes the Callbackfunction to get the Further Action byte. This

**Description** Direct C Callback function to get the OEM specific Further Action Byte for the DoIP

**Post-build time** –

**Description** This container describes the usage of a callback function to get the GID. (If this

5

92 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

"CBGetFurtherActionByte" but will call the configured function.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

IPInterface container>".

<span id="page-91-3"></span>container shall always be present. If the DoIPFurtherActionByteDirect parameter is not present, the DoIP module will use an RPort of ServiceInterface CallbackGetFurther ActionByte with the name "CBGetFurtherActionByte\_<shortname of enclosing Do

vehicle identification response/vehicle announcement. If the DoIPFurtherActionByte Direct parameter is present, the DoIP module will not use an RPort of ServiceInterface

<span id="page-91-2"></span>container is not present no callback function shall be used by DoIP module to retrive

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4 **Description** If the DoIPGetGidDirect parameter exist the DoIP module shall call the configured

port interface to retrive the GID.

**Post-build time** –

**Post-build time** –

**Description** This container describes the usage of a callback function to retrieve the current power mode. This container shall always be present.

**Description** If the DoIPPowerModeDirect parameter exist the DoIP module shall call the configured

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

93 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-92-1"></span>callback function (<User>\_DoIPGetPowerModeCallback) direct. (It is not needed to specify a service port to the DoIP service component.) If the DoIPPowerModeDirect parameter does NOT present the DoIP module shall use a RPort with a CallbackGet PowerMode type of client-server port interface to retrive the current power mode.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-92-0"></span>**10.2.6 DoIPPowerModeCallback**

**Parent Container** [DoIPGeneral](#page-85-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_DoIP\_00023] Container Name** DoIPPowerModeCallback

**SWS Item [ECUC\_DoIP\_00027] Parameter Name** DoIPPowerModeDirect **Parent Container** [DoIPPowerModeCallback](#page-92-1)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Type** EcucFunctionNameDef

callback function (<User>\_DoIPGetGID) direct. (It is not needed to specify a service port to the DoIP service component.) If the DoIPGetGidDirect parameter does NOT exist the DoIP module shall use a RPort with a CallbackGetGID type of client-server

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Description** This container describes the usage of a callback function to trigger the GID

**Description** If the DoIPTriggerGidSyncDirect parameter exist the DoIP module shall call the

**Post-build time** –

**Post-build time** –

94 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

GID synchronization.

DoIP module to trigger the GID synchronization.)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-93-0"></span>**10.2.7 DoIPTriggerGidSyncCallback**

**Parent Container** [DoIPGeneral](#page-85-1)

**SWS Item [ECUC\_DoIP\_00025] Container Name** DoIPTriggerGidSyncCallback

**SWS Item [ECUC\_DoIP\_00029] Parameter Name** DoIPTriggerGidSyncDirect **Parent Container** [DoIPTriggerGidSyncCallback](#page-93-1)

**Type** EcucFunctionNameDef

**Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-93-1"></span>synchronization. (If this container does not exist no callback function shall be used by

configured callback function (<User>\_DoIPTriggerGidSyncCallback) direct. (It is not needed to specify a service port to the DoIP service component.) If the DoIPTriggerGid SyncDirect parameter does NOT present the DoIP module shall use a RPort with a CallbackTriggerGIDSynchnonization type of client-server port interface to trigger the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-94-0"></span>**10.2.8 DoIPConfigSet**

**Configuration Parameters**

**Parent Container** [DoIP](#page-84-5)

**Parameter Name** DoIPEid **Parent Container** [DoIPConfigSet](#page-94-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** DoIPGid **Parent Container** [DoIPConfigSet](#page-94-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00015]**

**Type** EcucIntegerParamDef **Range** 0 .. 281474976710655

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00003] Container Name** DoIPConfigSet

**SWS Item [ECUC\_DoIP\_00014]**

**Type** EcucIntegerParamDef **Range** 0 .. 281474976710655

**Description** This container contains the configuration parameters and sub containers of the

**Description** Configured EID (Entity ID of) for vehicle identification/vehicle announcement. Only

necessary if DoIPUseMacAddressForIdentification is set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: DoIPUseEIDasGID, DoIPVinGIDMaster, DoIPGetGID

95 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

dependency: DoIPUseMacAdressForIdentification

**Description** Configured GID (Group ID of) for vehicle identification/vehicle announcement.

<span id="page-94-1"></span>AUTOSAR DoIP module.

**SWS Item [ECUC\_DoIP\_00020] Parameter Name** DoIPLogicalAddress **Parent Container** [DoIPConfigSet](#page-94-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Description** Describes the logical address of the DoIP entity, i.e. the LA that will route diagnostic requests to the Dcm of the DoIP entity.

[DoIPInterface](#page-96-1) 1..255 This container defines a logical IP interface and collects

96 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

properties to configure this interface.

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

DoIPLogicalAddress: EcucIntegerParamDef

**Figure 10.3: [DoIPConfigSet](#page-94-1)**

**Description** This container defines a logical IP interface and collects properties to configure this

97 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

DoIPGid: EcucIntegerParamDef

max = 281474976710655 lowerMultiplicity = 0 upperMultiplicity = 1

DoIPEid: EcucIntegerParamDef

max = 281474976710655 lowerMultiplicity = 0 upperMultiplicity = 1

DoIPInterface: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-96-1"></span>interface.

<span id="page-96-0"></span>**10.2.9 DoIPInterface**

**Configuration Parameters**

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_DoIP\_00100] Container Name** DoIPInterface **Parent Container** [DoIPConfigSet](#page-94-1)

+parameter

+parameter

+subContainer

min = 0

min = 0

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

DoIPChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

DoIPConnections: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPInterfaceActLineCtrl: EcucBooleanParamDef

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

DoIPConfigSet: EcucParamConfContainerDef

**SWS Item [ECUC\_DoIP\_00009]**

**Type** EcucFloatParamDef

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00010] Parameter Name** DoIPInitialInactivityTime

**Type** EcucFloatParamDef

**SWS Item [ECUC\_DoIP\_00068] Parameter Name** DoIPGeneralInactivityTime

**Type** EcucFloatParamDef

**Parameter Name** DoIPAliveCheckResponseTimeout

**Description** Timeout in [s] for waiting for a response to an Alive Check request before the

**Link time** –

**Post-build time** –

**Description** Timeout in [s] for maximum inactivity of a TCP socket connection before the DoIP

General\_Inactivity of ISO 13400-2:2012

**Link time** –

**Post-build time** –

**Description** Timeout in [s] used for initial inactivity of a connected TCP socket connection directly

**Link time** –

**Post-build time** –

98 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Pre-compile time** X All Variants

13400-2:2012

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Check of ISO 13400-2:2012.

connection is considered to be disconnected. Represents parameter T\_TCP\_Alive

module will close the according socket connection. Represents parameter T\_TCP\_

after socket connection. Represents parameter T\_TCP\_Initial\_Inactivity of ISO

**SWS Item [ECUC\_DoIP\_00008]**

**Type** EcucFloatParamDef

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_DoIP\_00099]**

**Parameter Name** DoIPInterfaceAnnouncementStart

**Type** EcucEnumerationParamDef

**Default value** [DOIP\\_AUTOMATIC\\_ANNOUNCE](#page-98-0)

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00101] Parameter Name** DoIPInterfaceActLineCtrl

**Type** EcucBooleanParamDef

**Description** This attribute defines whether the network interface

**Parameter Name** DoIPInitialVehicleAnnouncementTime

**Description** Time to wait in [s] for sending first vehicle anouncement message after IP address

**Link time** –

**Post-build time** –

• is always available (FALSE).

**Link time** –

**Post-build time** –

**Description** This attribute defines, when vehicle announcement is started on a DoIPInterface

**Range** DOIP\_AUTOMATIC\_ANNOUNCE AUTOMATIC announcement DOIP\_ONTRIGGER\_ ANNOUNCE

**Link time** –

5

99 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Value Configuration Class Pre-compile time** X All Variants

switches to SOAD\_SOCON\_ONLINE

for the given DoIPInterface instance

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

assignment. Represents parameter A\_DoIP\_Announce\_Wait of ISO 13400-2:2012

• is started "on-demand" when an activation line is sensed (TRUE) or

• Automatic: As soon as the underlying UDP vehicle announcement connection

• OnTrigger: As soon as the API DoIP\_TriggerVehicleAnnouncement is called

<span id="page-98-0"></span>TRIGGERED announcement

4

**Description** This parameter is an identifier of the DoIPInterface. The value of this parameter will be

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

assigned to the symbolic name derived from the container short name.

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Maximum amount of tester connections that shall be maintained at one time before

**Link time** –

**Post-build time** –

**Description** Provided the information if a configured EID at vehicle identification response/vehicle

**Link time** –

**Post-build time** –

100 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

identification/announcement. Dependencies: DoIPEID

**Pre-compile time** X All Variants

announment is used or the MAC address. TRUE: Use MAC Address instead of EID for

Vehicle identification/announcement. FALSE: Use configured EID for vehicle

alive check is performed.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00013]**

**Type** EcucBooleanParamDef

**Parameter Name** DoIPUseMacAddressForIdentification

**SWS Item [ECUC\_DoIP\_00012] Parameter Name** DoIPMaxTesterConnections

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_DoIP\_00098] Parameter Name** DoIPInterfaceId **Parent Container** [DoIPInterface](#page-96-1)

**SWS Item [ECUC\_DoIP\_00016]**

**Type** EcucBooleanParamDef

**Parent Container** [DoIPInterface](#page-96-1)

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-96-1)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00007]**

**Type** EcucFloatParamDef

**Parameter Name** DoIPVehicleAnnouncementInterval

**SWS Item [ECUC\_DoIP\_00094]**

**Type** EcucIntegerParamDef

**Parameter Name** DoIPVehicleAnnouncementCount

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** DoIPUseVehicleIdentificationSyncStatus

**Description** Defines if the optional VIN/GID synchronization status is used additionally in the vehicle

**Pre-compile time** X All Variants

identification/announcement.

**Link time** –

**Post-build time** –

**Description** Number of vehicle announcement messages on IP address assignment. Represents

**Link time** –

**Post-build time** –

**Description** Time to wait in [s] for sending subsequent vehicle anouncement messages.

**Link time** –

**Post-build time** –

101 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

parameter A\_DoIP\_Announce\_Num of ISO 13400-2:2012.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Represents parameter A\_DoIP\_Announce\_Interval of ISO 13400-2:2012

information, i.e. the single Pdu References and Handle IDs to

Action byte. This container shall always be present. If the Do IPFurtherActionByteDirect parameter is not present, the DoIP module will use an RPort of ServiceInterface CallbackGetFurther

Byte\_<shortname of enclosing DoIPInterface container>".

representing for each container a possible routing activation request message to the DoIP entity and the according references to the activated diagnostic messages.

ActionByte with the name "CBGetFurtherAction

connectable Tester for the DoIP entity.

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[DoIPChannel](#page-103-1) 1..65536 Configuration of one DoIPChannel.

[DoIPConnections](#page-106-1) 1 Container contains all lower layer connection specific

the SoAd. [DoIPFurtherActionByteCallback](#page-91-3) 0..1 This container describes the Callbackfunction to get the Further

[DoIPRoutingActivation](#page-115-2) 0..255 This container describes the routing activation possibilities by

102 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

[DoIPTester](#page-121-1) 1..255 This container describes the properties of the possible

DoIPFurtherActionByteCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPUseVehicleIdentificationSyncStatus: EcucBooleanParamDef

> DoIPInterfaceAnnouncementStart: EcucEnumerationParamDef defaultValue = DOIP\_AUTOMATIC\_ANNOUNCE

**Figure 10.4: [DoIPInterface](#page-96-1)**

103 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

DoIPConnections: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPInterfaceActLineCtrl: EcucBooleanParamDef

DoIPInterface: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> DoIPChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

DoIPGeneralInactivityTime: EcucFloatParamDef

DoIPVehicleAnnouncementCount: EcucIntegerParamDef

DoIPMaxTesterConnections: EcucIntegerParamDef

DoIPUseMacAddressForIdentification: EcucBooleanParamDef

> min = 0 max = INF

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

+subContainer

+subContainer

+parameter

+parameter

DoIPFurtherActionByteDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

DOIP\_ONTRIGGER\_ANNOUNCE: EcucEnumerationLiteralDef

DOIP\_AUTOMATIC\_ANNOUNCE: EcucEnumerationLiteralDef

DoIPVehicleAnnouncementInterval: EcucFloatParamDef

DoIPInitialInactivityTime: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

DoIPInitialVehicleAnnouncementTime: EcucFloatParamDef

DoIPAliveCheckResponseTimeout: EcucFloatParamDef

min = 0 max = INF

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

min = 0 max = 255

+parameter

DoIPInterfaceId: EcucIntegerParamDef

symbolicNameValue = true

<span id="page-103-0"></span>**10.2.10 DoIPChannel**

**Configuration Parameters**

**Scope / Dependency**

**Scope / Dependency**

**Included Containers**

**SWS Item [ECUC\_DoIP\_00069]**

**SWS Item [ECUC\_DoIP\_00070] Parameter Name** DoIPChannelSARef **Parent Container** [DoIPChannel](#page-103-1)

**Description** Reference to the DoIPTester.

**Type** Reference to [DoIPTester](#page-121-1)

**SWS Item [ECUC\_DoIP\_00071] Parameter Name** DoIPChannelTARef **Parent Container** [DoIPChannel](#page-103-1)

**Description** Reference to the target address.

**Type** Reference to [DoIPTargetAddress](#page-109-2)

**Container Name Multiplicity Scope / Dependency**

[DoIPPduRRxPdu](#page-104-1) 0..1 This container contains the Rx Pdus to connect with the Rx Pdus of the PduR. [DoIPPduRTxPdu](#page-105-1) 0..1 This container contains the Tx Pdus to connect with the Tx Pdus

104 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

functional addressing.

of the PduR. If the parameter is not configured the channel is for

**Description** Configuration of one DoIPChannel.

<span id="page-103-1"></span>**Container Name** DoIPChannel **Parent Container** [DoIPInterface](#page-96-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Post-Build Variant Value** false

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DoIPPduRRxPduId: EcucIntegerParamDef

+destination

+destination

EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

DoIPPduRTxPduId: EcucIntegerParamDef

DOIP\_IFPDU: EcucEnumerationLiteralDef

DOIP\_TPPDU: EcucEnumerationLiteralDef

min = 0 max = 65535 symbolicNameValue = true

upperMultiplicity = 1 DoIPChannelTARef:

+reference

+parameter

+reference

+parameter

**Figure 10.5: [DoIPChannel](#page-103-1)**

**Description** This container contains the Rx Pdus to connect with the Rx Pdus of the PduR.

<span id="page-104-1"></span>5

105 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

+reference

DoIPPduRRxPduRef: EcucReferenceDef

DoIPPduRTxPduRef: EcucReferenceDef

> min = 0 max = 65535 symbolicNameValue = true

+literal

+literal

DoIPPduRRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPChannelSARef: EcucReferenceDef lowerMultiplicity = 1

+destination

+reference

+subContainer

+subContainer

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

DoIPChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

<span id="page-104-0"></span>**10.2.11 DoIPPduRRxPdu**

**Configuration Parameters**

**SWS Item [ECUC\_DoIP\_00055] Container Name** DoIPPduRRxPdu **Parent Container** [DoIPChannel](#page-103-1)

**SWS Item [ECUC\_DoIP\_00057] Parameter Name** DoIPPduRRxPduId **Parent Container** [DoIPPduRRxPdu](#page-104-1)

DoIPPduRTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> DoIPPduType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = DOIP\_TPPDU

+parameter

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-105-1"></span>parameter is not configured the channel is for functional addressing.

**Description** The DoIPPduRRxPduId is required by the API call DoIP\_TpCancelReceive.

**Link time** –

**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Description** This container contains the Tx Pdus to connect with the Tx Pdus of the PduR. If the

**Description** The DoIPPduRTxPduId is required by DoIP\_TpTransmit or DoIP\_IfTransmit and DoIP\_

5

106 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

TpCancelTransmit.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

COM-Stack.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

<span id="page-105-0"></span>**10.2.12 DoIPPduRTxPdu**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_DoIP\_00058] Parameter Name** DoIPPduRRxPduRef **Parent Container** [DoIPPduRRxPdu](#page-104-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00056] Container Name** DoIPPduRTxPdu **Parent Container** [DoIPChannel](#page-103-1)

**SWS Item [ECUC\_DoIP\_00060] Parameter Name** DoIPPduRTxPduId **Parent Container** [DoIPPduRTxPdu](#page-105-1)

4

**Link time** –

**Post-build time** –

**Description** API Type to use for communication with PduR. DOIP\_IFPDU for UUDT messages, DOIP\_TPPDU for all other diagnostic messages.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

<span id="page-106-1"></span>5

107 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

COM-Stack.

**Range** DOIP\_IFPDU DOIP\_IFPDU for UUDT messages,

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** [DOIP\\_TPPDU](#page-106-2)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-106-0"></span>**10.2.13 DoIPConnections**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_DoIP\_00059] Parameter Name** DoIPPduRTxPduRef **Parent Container** [DoIPPduRTxPdu](#page-105-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00032] Container Name** DoIPConnections **Parent Container** [DoIPInterface](#page-96-1)

**SWS Item [ECUC\_DoIP\_00075] Parameter Name** DoIPPduType **Parent Container** [DoIPPduRTxPdu](#page-105-1)

**Type** EcucEnumerationParamDef

**Pre-compile time** X All Variants

<span id="page-106-2"></span>DOIP\_TPPDU DOIP\_TPPDU for all other diagnostic messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4 **Description** Container contains all lower layer connection specific information, i.e. the single Pdu References and Handle IDs to the SoAd.

[DoIPTargetAddress](#page-109-2) 1..65535 This container describes a possible TargetAddress that is

[DoIPTcpConnection](#page-109-3) 2..255 This container describes a TCP connection to the lower layer So Ad module. [DoIPUdpConnection](#page-112-2) 1..255 This Container describes a Udp connection to the lower layer So Ad module.

108 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

supported by DoIP.

lower layer SoAd module.

0..255 This container describes the UDP multicast connections to the

**Post-Build Variant Multiplicity** false

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

[DoIPUdpVehicleAnnouncement](#page-114-1)

[Connection](#page-114-1)

**Included Containers**

DoIPSoAdTcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdTcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

DoIPSoAdUdpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdUdpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPTargetAddressValue: EcucIntegerParamDef

DoIPSoAdUdpVehicleAnnouncementTxPduId: EcucIntegerParamDef

DoIPSoAdUdpVehicleAnnouncementTxPduRef: EcucReferenceDef

min = 0 max = 65535

min = 0 max = 4294967295 symbolicNameValue = true

DoIPConnections: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPTcpConnection: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 255

DoIPUdpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: [DoIPConnections](#page-106-1)**

109 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

+destination

+reference

+parameter

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DoIPUdpVehicleAnnouncementConnection: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 255

DoIPSoAdUdpVehicleAnnouncementTxPdu: EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-109-0"></span>**10.2.14 DoIPTargetAddress**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-109-1"></span>**10.2.15 DoIPTcpConnection**

**SWS Item [ECUC\_DoIP\_00045] Container Name** DoIPTcpConnection **Parent Container** [DoIPConnections](#page-106-1)

**SWS Item [ECUC\_DoIP\_00095]**

**Parent Container** [DoIPTcpConnection](#page-109-3)

**Type** EcucBooleanParamDef

**Parameter Name** DoIPRequestAddressAssignment

<span id="page-109-2"></span>**SWS Item [ECUC\_DoIP\_00053] Container Name** DoIPTargetAddress **Parent Container** [DoIPConnections](#page-106-1)

**SWS Item [ECUC\_DoIP\_00054] Parameter Name** DoIPTargetAddressValue **Parent Container** [DoIPTargetAddress](#page-109-2)

**Type** EcucIntegerParamDef

**Description** Valid Target Address of a DoIP target address.

**Description** This container describes a possible TargetAddress that is supported by DoIP.

**Description** This container describes a TCP connection to the lower layer SoAd module.

**Description** The DoIP module shall request IP address assignment by calling SoAd\_RequestIpAddr

**Link time** –

**Post-build time** –

110 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-109-3"></span>Assignment() for the TcpIpLocalAddr related to this DoIpConnection.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_DoIP\_00097]**

**Parent Container** [DoIPTcpConnection](#page-109-3)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Scope / Dependency** scope: local

<span id="page-110-0"></span>**10.2.16 DoIPSoAdTcpRxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_DoIP\_00083] Parameter Name** DoIPSoAdTcpRxPduRef **Parent Container** [DoIPSoAdTcpRxPdu](#page-110-1)

**Type** Reference to Pdu

**SWS Item [ECUC\_DoIP\_00080] Container Name** DoIPSoAdTcpRxPdu **Parent Container** [DoIPTcpConnection](#page-109-3)

**SWS Item [ECUC\_DoIP\_00082] Parameter Name** DoIPSoAdTcpRxPduId **Parent Container** [DoIPSoAdTcpRxPdu](#page-110-1)

**Included Containers**

**Parameter Name** DoIPTcpConnectionSecurityRequired

**Container Name Multiplicity Scope / Dependency**

**Description** This container describes a Rx PDU received via SoAd over TCP

<span id="page-110-1"></span>receive I-PDUs from the SoAd.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

5

111 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

COM-Stack.

**Description** Indicates if the associated TCP socket uses a secure connection (e.g. TLS)

[DoIPSoAdTcpRxPdu](#page-110-1) 1 This container describes a Rx PDU received via SoAd over TCP [DoIPSoAdTcpTxPdu](#page-111-1) 1 This container describes a Tx PDU sent via SoAd over TCP

**Description** The DoIPSoAdTcpRxPduId is required by the API call DoIP\_SoAdTpRxIndication to

**Pre-compile time** X All Variants

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-111-0"></span>**10.2.17 DoIPSoAdTcpTxPdu**

**SWS Item [ECUC\_DoIP\_00081] Container Name** DoIPSoAdTcpTxPdu **Parent Container** [DoIPTcpConnection](#page-109-3)

**SWS Item [ECUC\_DoIP\_00085] Parameter Name** DoIPSoAdTcpTxPduId **Parent Container** [DoIPSoAdTcpTxPdu](#page-111-1)

**Description** This container describes a Tx PDU sent via SoAd over TCP

**Description** The DoIPSoAdTcpTxPduId is required by the API call DoIP\_SoAdTpTxConfirmation

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

112 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

COM-Stack.

<span id="page-111-1"></span>that is called by the SoAd to confirm that the IPdu has been transmitted successfully.

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_DoIP\_00084] Parameter Name** DoIPSoAdTcpTxPduRef **Parent Container** [DoIPSoAdTcpTxPdu](#page-111-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.2.18 DoIPUdpConnection**

**Configuration Parameters**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-112-1"></span>**10.2.19 DoIPSoAdUdpRxPdu**

**SWS Item [ECUC\_DoIP\_00046] Container Name** DoIPSoAdUdpRxPdu **Parent Container** [DoIPUdpConnection](#page-112-2)

**SWS Item [ECUC\_DoIP\_00048] Parameter Name** DoIPSoAdUdpRxPduId **Parent Container** [DoIPSoAdUdpRxPdu](#page-112-3)

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item [ECUC\_DoIP\_00052] Container Name** DoIPUdpConnection **Parent Container** [DoIPConnections](#page-106-1)

**SWS Item [ECUC\_DoIP\_00095]**

**Parent Container** [DoIPUdpConnection](#page-112-2)

**Type** EcucBooleanParamDef

**Parameter Name** DoIPRequestAddressAssignment

**Container Name Multiplicity Scope / Dependency**

**Description** This Container describes a Udp connection to the lower layer SoAd module.

**Description** The DoIP module shall request IP address assignment by calling SoAd\_RequestIpAddr

**Link time** –

**Post-build time** –

**Description** This container describes a Rx PDU received via SoAd over UDP.

<span id="page-112-3"></span>receive I-PDUs from the SoAd.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** The DoIPSoAdUdpRxPduId is required by the API call DoIP\_SoAdIfRxIndication to

5

113 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

[DoIPSoAdUdpRxPdu](#page-112-3) 1 This container describes a Rx PDU received via SoAd over UDP. [DoIPSoAdUdpTxPdu](#page-113-1) 1 This container describes a Tx PDU sent via SoAd over UDP.

<span id="page-112-2"></span>Assignment() for the TcpIpLocalAddr related to this DoIpConnection.

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

COM-Stack.

**Description** This container describes a Tx PDU sent via SoAd over UDP.

**Description** The DoIPSoAdUdpTxPduId is required by the API call DoIP\_SoAdIfTxConfirmation

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

114 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

<span id="page-113-1"></span>that is called by the SoAd to confirm that the IPdu has been transmitted successfully.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_DoIP\_00049] Parameter Name** DoIPSoAdUdpRxPduRef **Parent Container** [DoIPSoAdUdpRxPdu](#page-112-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-113-0"></span>**10.2.20 DoIPSoAdUdpTxPdu**

**SWS Item [ECUC\_DoIP\_00047] Container Name** DoIPSoAdUdpTxPdu **Parent Container** [DoIPUdpConnection](#page-112-2)

**SWS Item [ECUC\_DoIP\_00051] Parameter Name** DoIPSoAdUdpTxPduId **Parent Container** [DoIPSoAdUdpTxPdu](#page-113-1)

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_DoIP\_00050] Parameter Name** DoIPSoAdUdpTxPduRef **Parent Container** [DoIPSoAdUdpTxPdu](#page-113-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00076]**

**SWS Item [ECUC\_DoIP\_00095]**

**Type** EcucBooleanParamDef

**Parameter Name** DoIPRequestAddressAssignment

**Parent Container** [DoIPConnections](#page-106-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[DoIPSoAdUdpVehicle](#page-115-3) [AnnouncementTxPdu](#page-115-3)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Description** This container describes the UDP multicast connections to the lower layer SoAd

**Description** The DoIP module shall request IP address assignment by calling SoAd\_RequestIpAddr

**Link time** –

**Post-build time** –

Assignment() for the TcpIpLocalAddr related to this DoIpConnection.

1 This container describes the vehicle announcement TxPdu sent

**Pre-compile time** X All Variants

via the SoAd.

115 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

COM-Stack.

<span id="page-114-0"></span>**10.2.21 DoIPUdpVehicleAnnouncementConnection**

**Container Name** DoIPUdpVehicleAnnouncementConnection

<span id="page-114-1"></span>module.

**Parent Container** [DoIPUdpVehicleAnnouncementConnection](#page-114-1)

**Container Name Multiplicity Scope / Dependency**

<span id="page-115-0"></span>**10.2.22 DoIPSoAdUdpVehicleAnnouncementTxPdu**

**Container Name** DoIPSoAdUdpVehicleAnnouncementTxPdu **Parent Container** [DoIPUdpVehicleAnnouncementConnection](#page-114-1)

**Parameter Name** DoIPSoAdUdpVehicleAnnouncementTxPduId **Parent Container** [DoIPSoAdUdpVehicleAnnouncementTxPdu](#page-115-3)

**Parameter Name** DoIPSoAdUdpVehicleAnnouncementTxPduRef **Parent Container** [DoIPSoAdUdpVehicleAnnouncementTxPdu](#page-115-3)

COM-Stack.

transmitted successfully.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the "global" PDU structure to allow harmonization of handle IDs in the

<span id="page-115-2"></span>5

116 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Description** This container describes the vehicle announcement TxPdu sent via the SoAd.

**Description** The DoIPSoAdUdpVehicleAnnouncementTxPduId is required by the API call DoIP\_So

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-115-3"></span>AdIfTxConfirmation() that is called by the SoAd to confirm that the IPdu has been

**SWS Item [ECUC\_DoIP\_00077]**

**SWS Item [ECUC\_DoIP\_00078]**

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_DoIP\_00079]**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-115-1"></span>**10.2.23 DoIPRoutingActivation**

**Parent Container** [DoIPInterface](#page-96-1)

**SWS Item [ECUC\_DoIP\_00030] Container Name** DoIPRoutingActivation

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

4 **Description** This container describes the routing activation possibilities by representing for each

**Description** Identifies the Routing activation Number which is received for a DoIP routing activation

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Scope / Dependency** scope: local

**Multiplicity** 1..65535

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_DoIP\_00096]**

**Parent Container** [DoIPRoutingActivation](#page-115-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_DoIP\_00034] Parameter Name** DoIPTargetAddressRef **Parent Container** [DoIPRoutingActivation](#page-115-2)

**Type** Reference to [DoIPTargetAddress](#page-109-2)

**Parameter Name** DoIPRoutingActivationSecurityRequired

**Description** Indicates if a routing activation requires a secure TCP connection

**Description** Reference to all DoIPTargetAddress which are activated on this Routing activation.

117 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**SWS Item [ECUC\_DoIP\_00033]**

**Type** EcucIntegerParamDef

**Parameter Name** DoIPRoutingActivationNumber **Parent Container** [DoIPRoutingActivation](#page-115-2)

request message.

**Configuration Parameters**

**Value Configuration Class**

according references to the activated diagnostic messages.

container a possible routing activation request message to the DoIP entity and the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DoIPRoutingActivationConfirmationFunc: EcucFunctionNameDef

DoIPRoutingActivationConfirmationReqLength: EcucIntegerParamDef

DoIPRoutingActivationConfirmationResLength: EcucIntegerParamDef

DoIPRoutingActivationAuthenticationFunc: EcucFunctionNameDef

DoIPRoutingActivationAuthenticationReqLength: EcucIntegerParamDef

DoIPRoutingActivationAuthenticationResLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

min = 0 max = 4

min = 0 max = 4

min = 0 max = 4

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

+parameter

min = 0 max = 4

lowerMultiplicity = 0 upperMultiplicity = 1

0..1 Container describes the Callbackfunction to call on a Routing

0..1 Container describes the Callbackfunction to call on a Routing

container.

container.

DoIPRoutingActivationNumber: EcucIntegerParamDef

DoIPRoutingActivationConfirmationCallback: EcucParamConfContainerDef

DoIPRoutingActivationAuthenticationCallback: EcucParamConfContainerDef

DoIPRoutingActivationSecurityRequired: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: [DoIPRoutingActivation](#page-115-2)**

118 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTargetAddressRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

+reference

+parameter

min = 0 max = 255 Activation Request for Authentication. If this container is configured but the DoIPRoutingActivationAuthenticationFunc parameter is not present, the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<RoutingActivation>RoutingActivation". <Routing Activation> is the ShortName of the DoIPRoutingActiviation

Activation Request for Confirmation. If this container is configured but the DoIPRoutingActivationConfirmationFunc parameter is not present the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<RoutingActivation>RoutingActivation". <Routing Activation> is the ShortName of the DoIPRoutingActiviation

**Included Containers**

[DoIPRoutingActivation](#page-118-1) [AuthenticationCallback](#page-118-1)

[DoIPRoutingActivation](#page-119-1) [ConfirmationCallback](#page-119-1)

> DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

**Container Name Multiplicity Scope / Dependency**

<span id="page-118-0"></span>**10.2.24 DoIPRoutingActivationAuthenticationCallback**

**Container Name** DoIPRoutingActivationAuthenticationCallback

**Parameter Name** DoIPRoutingActivationAuthenticationFunc **Parent Container** [DoIPRoutingActivationAuthenticationCallback](#page-118-1)

**Description** Container describes the Callbackfunction to call on a Routing Activation Request for

**Description** Direct C Callback function to trigger the authentication function for routing activation. If

IPRoutingActiviation container.

call the configured function.

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

119 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Description** Describes the amount of bytes used to handle to the authentication function on routing

<span id="page-118-1"></span>Authentication. If this container is configured but the DoIPRoutingActivation AuthenticationFunc parameter is not present, the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<Routing Activation>RoutingActivation". <RoutingActivation> is the ShortName of the Do

the DoIPRoutingActivationAuthenticationFunc parameter is present, the DoIP module will not use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation but

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

activation. If 0 is configured as length the parameter AuthenticationReqData will not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_DoIP\_00035]**

**Parent Container** [DoIPRoutingActivation](#page-115-2)

**SWS Item [ECUC\_DoIP\_00039]**

**Type** EcucFunctionNameDef

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 4 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_DoIP\_00040]**

**Type** EcucIntegerParamDef

**Parameter Name** DoIPRoutingActivationAuthenticationReqLength **Parent Container** [DoIPRoutingActivationAuthenticationCallback](#page-118-1)

handled to the API.

**Value Configuration Class**

<span id="page-119-1"></span>VARIANT-POST-BUILD

4

**Description** Describes the amount of bytes used to read by the authentication function on routing

**Post-build time** –

**Description** Container describes the Callbackfunction to call on a Routing Activation Request for

**Description** Direct C Callback function to trigger the confirmation function for routing activation. If

5

120 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

activation. If 0 is configured as length the parameter AuthenticationResData will not be

Confirmation. If this container is configured but the DoIPRoutingActivationConfirmation Func parameter is not present the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<RoutingActivation>Routing Activation". <RoutingActivation> is the ShortName of the DoIPRoutingActiviation

the DoIPRoutingActivationConfirmationFunc parameter is present the DoIP module will not use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation but call

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** 0 .. 4 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00061]**

**Parent Container** [DoIPRoutingActivation](#page-115-2)

**SWS Item [ECUC\_DoIP\_00036]**

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_DoIP\_00041]**

**Type** EcucIntegerParamDef

**Parameter Name** DoIPRoutingActivationAuthenticationResLength **Parent Container** [DoIPRoutingActivationAuthenticationCallback](#page-118-1)

<span id="page-119-0"></span>**10.2.25 DoIPRoutingActivationConfirmationCallback**

**Container Name** DoIPRoutingActivationConfirmationCallback

container.

the configured function.

**Parameter Name** DoIPRoutingActivationConfirmationFunc **Parent Container** [DoIPRoutingActivationConfirmationCallback](#page-119-1)

fetched via the API.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Description** Describes the amount of bytes used to handle to the confirmation function on routing

**Post-build time** –

**Description** Describes the amount of bytes used to read by the confirmation function on routing

**Post-build time** –

121 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 4 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 4 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00038]**

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_DoIP\_00037]**

**Type** EcucIntegerParamDef

**Parameter Name** DoIPRoutingActivationConfirmationReqLength **Parent Container** [DoIPRoutingActivationConfirmationCallback](#page-119-1)

**Parameter Name** DoIPRoutingActivationConfirmationResLength **Parent Container** [DoIPRoutingActivationConfirmationCallback](#page-119-1)

fetched via the API.

handled to the API.

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

activation. If 0 is configured as length the parameter ConfirmedReqData will not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

activation. If 0 is configured as length the parameter ConfirmedResData will not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-121-0"></span>**10.2.26 DoIPTester**

**Configuration Parameters**

**SWS Item [ECUC\_DoIP\_00031]**

**SWS Item [ECUC\_DoIP\_00042] Parameter Name** DoIPNumByteDiagAckNack

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-121-1"></span>entity.

**Description** This container describes the properties of the possible connectable Tester for the DoIP

**Description** Specifies the number of original Diagnostic request bytes the DoIP entity responses on a NACK of a diagnostic response message to the Tester.

**Description** Source Address of the Tester sent via routing activation or diagnostic message.

**Description** Reference to a DoIPRoutingActivation describing the possible routing activations of the

5

122 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** DoIPTester **Parent Container** [DoIPInterface](#page-96-1)

**Parent Container** [DoIPTester](#page-121-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_DoIP\_00043] Parameter Name** DoIPTesterSA **Parent Container** [DoIPTester](#page-121-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [DoIPTester](#page-121-1)

**Multiplicity** 1..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_DoIP\_00062] Parameter Name** DoIPRoutingActivationRef

DoIPTester

**Type** Reference to [DoIPRoutingActivation](#page-115-2)

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

4

min = 0 max = 4294967295

min = 0 max = 65535

+parameter

+parameter

DoIPRoutingActivationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 255

**Figure 10.8: [DoIPTester](#page-121-1)**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[1\]](#page-9-4).

123 of 123 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP

+reference +destination

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-122-0"></span>**10.3 Published Information**

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

**Value Configuration Class**

**No Included Containers**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DoIPNumByteDiagAckNack: EcucIntegerParamDef

DoIPTesterSA: EcucIntegerParamDef