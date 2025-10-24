<span id="page-0-0"></span>**Document Title** Specification of Diagnostic over

**Document Change History**

• New API:

• Editorial changes

• No content changes

• Editorial changes

incorporated

ISO 13400

5

1 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

• Removed obsolete elements

• CONC 649 DoIP Extension fully

• Added internal tester support

• Duplicate service IDs fixed

• Harmonized error classification

• Harmonized IP interface concept with

DoIP\_AllowNonTlsDoIPConnection

• incorporated DoIP Multiplexed Testers

• Most APIs reporting development errors no longer return with E\_NOT\_OK

IP

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 418

• Introduced CONC 649 DoIP Extension

• Updated the functionality of routing activation for security use-cases

• Increased multiplicity of DoIP target address so more than 255 DoIP

• Minor corrections / clarifications /

to the ChangeDocumentation

editorial changes; for details please refer

• Changed Document Status from Final to

• Support to add an increased number of

editorial changes; for details please refer

• Support for DoIP UDP Connections with

• Support for Further Action Code values for vehicle identification and vehicle

• Support for DoIP Activation line switch

• Introduction of reliable TxConfirmation

• Support for UDP multicast vehicle

• Harmonization of identical APIs

functions within BSW

• Updated the functionality to receive

vehicle announcements

DoIP target addresses

• DoIP header file clean-up

announcement

• Editorial changes

announcement

5

2 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

• Minor corrections / clarifications /

to the ChangeDocumentation

limited broadcast IP addresses

• Alignment of routing activation confirmation with ISO 13400

addresses could be used

4

in draft state

published

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• DET Renaming and Extension

• Support for parallel diagnostic sessions

• Harmonization of identical APIs within

• Handling UUDT messages within DoIP

• Harmonization of callback functions and

configuration parameter names

• Harmonization of identical APIs

• Multiplicity of some configuration parameters were updated

• Formalization of Service Interfaces

• Revised return values of Service

Incorporation

• Editorial changes

• Editorial changes

• Editorial changes

• Initial Release

3 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Interfaces

BSW

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-18-0) 19

[7.1 DoIP usage scenarios](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 DoIP Internal Tester Functionality Extension \(DRAFT\)](#page-19-0) . . . . 20 [7.2 Connection establishment](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 DoIP Message layout according ISO 13400-2](#page-26-0) . . . . . . . . . . . . . . 27 [7.3.1 Generic DoIP header](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.2 Payload types](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.2.1 Generic acknowledge](#page-29-1) . . . . . . . . . . . . . . . . . 30 [7.3.2.2 Vehicle Identification](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [7.3.2.3 Routing activation](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [7.3.2.4 Alive check](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.2.5 Node information](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.3.2.6 Diagnostic Message](#page-48-0) . . . . . . . . . . . . . . . . . . 49

[7.4 UDP communication](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.5 TCP communication](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.5.1 Reception of a TCP DoIP message](#page-55-1) . . . . . . . . . . . . . . 56 [7.5.2 Transmission of a TCP DoIP message](#page-58-0) . . . . . . . . . . . . . 59 [7.6 Error classification](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6.1 Development Errors](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6.2 Runtime Errors](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6.3 Production Errors](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6.4 Extended Production Errors](#page-62-4) . . . . . . . . . . . . . . . . . . . 63

5 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[4.1 Applicability to car domains](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Socket Adaptor \(SoAd\)](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Pdu Router \(PduR\)](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.3 Diagnostic Communication Manager \(Dcm\)](#page-13-2) . . . . . . . . . . . . . . . 14 [5.4 Default Error Tracer \(Det\)](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5 File structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.5.1 Code file structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related standards and norms](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Related specification](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8 API specification](#page-63-0) 64

[9 Sequence diagrams](#page-98-0) 99

[10 Configuration specification](#page-103-0) 104

6 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[9.1 UDP DoIP communication](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . 99 [9.2 Rx TCP message](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.3 Tx TCP message](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.4 Activation Line Handling - Active](#page-101-0) . . . . . . . . . . . . . . . . . . . . . 102 [9.5 Activation Line Handling - Inactive](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103

[8.1 Imported types](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.2 Type definitions](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.2.1 DoIP\\_ConfigType](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3 Function definitions](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.1 DoIP\\_TpTransmit](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.2 DoIP\\_TpCancelTransmit](#page-67-0) . . . . . . . . . . . . . . . . . . . . 68 [8.3.3 DoIP\\_TpCancelReceive](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 [8.3.4 DoIP\\_IfTransmit](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3.5 DoIP\\_IfCancelTransmit](#page-69-1) . . . . . . . . . . . . . . . . . . . . . 70 [8.3.6 DoIP\\_Init](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.7 DoIP\\_GetVersionInfo](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.8 DoIP\\_ActivationLineSwitch](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [8.3.9 DoIP\\_TriggerVehicleAnnouncement](#page-72-0) . . . . . . . . . . . . . . 73 [8.3.10 DoIP\\_AllowNonTlsDoIPConnection](#page-73-0) . . . . . . . . . . . . . . 74 [8.4 Call-back notifications](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.4.1 DoIP\\_SoAdTpCopyTxData](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [8.4.2 DoIP\\_SoAdTpTxConfirmation](#page-75-0) . . . . . . . . . . . . . . . . . 76 [8.4.3 DoIP\\_SoAdTpCopyRxData](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [8.4.4 DoIP\\_SoAdTpStartOfReception](#page-77-0) . . . . . . . . . . . . . . . . 78 [8.4.5 DoIP\\_SoAdTpRxIndication](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [8.4.6 DoIP\\_SoAdIfRxIndication](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [8.4.7 DoIP\\_SoAdIfTxConfirmation](#page-81-0) . . . . . . . . . . . . . . . . . . 82 [8.4.8 DoIP\\_SoConModeChg](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [8.4.9 DoIP\\_LocalIpAddrAssignmentChg](#page-83-0) . . . . . . . . . . . . . . . 84 [8.5 Scheduled functions](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.5.1 DoIP\\_MainFunction](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85 [8.6 Expected Interfaces](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.6.1 Mandatory Interfaces](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . 85 [8.6.2 Optional Interfaces](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.6.3 Configurable interfaces](#page-86-0) . . . . . . . . . . . . . . . . . . . . . 87 [8.6.3.1 <User>\\_DoIPGetPowerModeCallback](#page-86-1) . . . . . . . . 87 [8.6.3.2 <User>\\_DoIPRoutingActivationConfirmation](#page-87-0) . . . . . 88 [8.6.3.3 <User>\\_DoIPRoutingActivationAuthentication](#page-88-0) . . . . 89 [8.6.3.4 <User>\\_DoIPTriggerGidSyncCallback](#page-88-1) . . . . . . . . 89 [8.6.3.5 <User>\\_DoIPGetGidCallback](#page-89-0) . . . . . . . . . . . . . 90 [8.6.3.6 <User>\\_DoIPGetFurtherActionByteCallback](#page-90-0) . . . . . 91 [8.6.4 DoIP Service Component](#page-90-1) . . . . . . . . . . . . . . . . . . . . 91

[10.1 How to read this chapter](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2 Configuration and configuration parameters](#page-103-2) . . . . . . . . . . . . . . . 104 [10.2.1 Variants](#page-103-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.2 DoIP](#page-103-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.3 DoIPGeneral](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.4 DoIPGetGidCallback](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . 113 [10.2.5 DoIPPowerModeCallback](#page-113-0) . . . . . . . . . . . . . . . . . . . . 114 [10.2.6 DoIPTriggerGidSyncCallback](#page-114-0) . . . . . . . . . . . . . . . . . . 115 [10.2.7 DoIPConfigSet](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.8 DoIPInterface](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [10.2.9 DoIPChannel](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.2.10 DoIPPduRRxPdu](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.2.11 DoIPPduRTxPdu](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . 130 [10.2.12 DoIPConnections](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . 131 [10.2.13 DoIPTargetAddress](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . 134 [10.2.14 DoIPTcpConnection](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . 134 [10.2.15 DoIPSoAdTcpRxPdu](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . 136 [10.2.16 DoIPSoAdTcpTxPdu](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . 137 [10.2.17 DoIPUdpConnection](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.18 DoIPSoAdUdpRxPdu](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . 140 [10.2.19 DoIPSoAdUdpTxPdu](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . 141 [10.2.20 DoIPUdpVehicleAnnouncementConnection](#page-141-0) . . . . . . . . . . 142 [10.2.21 DoIPSoAdUdpVehicleAnnouncementTxPdu](#page-142-0) . . . . . . . . . 143 [10.2.22 DoIPFurtherActionByteCallback](#page-143-0) . . . . . . . . . . . . . . . . 144 [10.2.23 DoIPProtocolVersion](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . 145 [10.2.24 DoIPRoutingActivation](#page-146-0) . . . . . . . . . . . . . . . . . . . . . 147 [10.2.25 DoIPRoutingActivationAuthenticationCallback](#page-149-0) . . . . . . . . 150 [10.2.26 DoIPRoutingActivationConfirmationCallback](#page-151-0) . . . . . . . . . 152 [10.2.27 DoIPTester](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [10.3 Published Information](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 156

[A Change History](#page-156-0) 157

[lease R22-11](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [A.1.1 Added Specification Items in R22-11](#page-156-2) . . . . . . . . . . . . . . 157 [A.1.2 Changed Specification Items in R22-11](#page-156-3) . . . . . . . . . . . . 157 [A.1.3 Deleted Specification Items in R22-11](#page-157-0) . . . . . . . . . . . . . 158 [A.1.4 Added Constraints in R22-11](#page-157-1) . . . . . . . . . . . . . . . . . . 158 [A.1.5 Changed Constraints in R22-11](#page-157-2) . . . . . . . . . . . . . . . . 158 [A.1.6 Deleted Constraints in R22-11](#page-158-0) . . . . . . . . . . . . . . . . . 159

[lease R23-11](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [A.2.1 Added Specification Items in R23-11](#page-158-2) . . . . . . . . . . . . . . 159 [A.2.2 Changed Specification Items in R23-11](#page-158-3) . . . . . . . . . . . . 159 [A.2.3 Deleted Specification Items in R23-11](#page-159-0) . . . . . . . . . . . . . 160

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-156-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-158-1)

7 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-159-1)

8 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[lease R24-11](#page-159-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [A.3.1 Added Specification Items in R24-11](#page-159-2) . . . . . . . . . . . . . . 160 [A.3.2 Changed Specification Items in R24-11](#page-159-3) . . . . . . . . . . . . 160 [A.3.3 Deleted Specification Items in R24-11](#page-159-4) . . . . . . . . . . . . . 160

<span id="page-8-0"></span>**1 Introduction and functional overview**

the AUTOSAR Basic Software module Diagnostic over IP (DoIP).

ments set.

The intent of this document is to specify the functionality, API and the configuration of

For detailed introduction and information about DoIP please refer to ISO 13400 docu-

AUTOSAR as SW standard can provide a standardized solution of the ISO DoIP spec-

<span id="page-8-1"></span>**Figure 1.1: DoIP in the AUTOSAR ComStack Stack Architecture**

9 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

ification in the already existing Ethernet architecture as depict in [Figure](#page-8-1) [1.1.](#page-8-1)

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

Abbreviation / Acronym: Description:

EID Entity identifier GID Group identifier

IP Internet Protocol

ARP Address Resolution Protocol

DHCP Diagnostic Host Configuration Protocol

ICMP Internet Control Message Protocol

TCP/IP A family of communication protocols used in computer

10 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

networks

IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 TCP Transmission Control Protocol

VIN Vehicle Identification Number UDP User Datagram Protocol

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-4"></span>[1] General Specification of Basic Software Modules

<span id="page-10-8"></span>[5] Specification of Diagnostic Communication Manager

AUTOSAR\_CP\_SWS\_DiagnosticCommunicationManager

<span id="page-10-10"></span>[7] ISO 13400-2:2019 – Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Re-

AUTOSAR provides a General Specification on Basic Software modules [\[1\]](#page-10-4) (SWS BSW

Thus, the specification SWS BSW General [\[1\]](#page-10-4) shall be considered as additional and

11 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_SocketAdaptor

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-10-9"></span>[6] Specification of Default Error Tracer

<span id="page-10-11"></span>[8] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-10-3"></span>**3.3 Related specification**

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<https://www.iso.org/standard/74785.html>

<span id="page-10-2"></span>**3.2 Related standards and norms**

General), which is also valid for the DoIP module.

required specification for the DoIP module.

<span id="page-10-5"></span>[2] Specification of Socket Adaptor

<span id="page-10-6"></span>[3] Specification of TCP/IP Stack AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-10-7"></span>[4] Specification of PDU Router

lease 2019-12)

<span id="page-11-0"></span>**4 Constraints and assumptions**

The DoIP basic software module may be used for all car domains.

12 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-11-1"></span>**4.1 Applicability to car domains**

<span id="page-12-0"></span>**5 Dependencies to other modules**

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

are called by the DoIP module.

DoIP\_Types

DoIP\_TpCancelTransmit

DoIP\_LocalIpAddrAssignmentChg

DoIP\_TpCancelReceive

DoIP\_ActivationLineSwitch

DoIP\_TriggerVehicleAnnouncement

DoIP\_GetVersionInfo

DoIP\_Init

DoIP\_MainFunction

DoIP\_SoConModeChg

«derived\_generic\_interface» DoIP\_SoAdTpCopyTxData «derived\_generic\_interface» DoIP\_SoAdTpCopyRxData

«derived\_generic\_interface» DoIP\_TpTransmit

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

«realize»

«derived\_generic\_interface» DoIP\_SoAdIfTxConfirmation «derived\_generic\_interface» DoIP\_SoAdIfRxIndication

> «derived\_generic\_interface» DoIP\_IfTransmit

«derived\_generic\_interface» DoIP\_IfCancelTransmit

This section describes the relations and dependencies between the DoIP module and other AUTOSAR Basic Software modules. It describes briefly the services and interfaces required from other modules and how they call the DoIP module and how they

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

«mandatory»

«configurable»

«configurable»

**Figure 5.1: DoIPBSWInterfaces**

13 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

«configurable»

«mandatory»

«mandatory»

Det\_ReportError

«optional»

«configurable»

«configurable»

«configurable»

«derived\_generic\_interface» PduR\_DoIPTpTxConfirmation

«derived\_generic\_interface» PduR\_DoIPTpRxIndication

«derived\_generic\_interface» PduR\_DoIPTpCopyTxData «derived\_generic\_interface» PduR\_DoIPTpCopyRxData

SoAd\_GetPhysAddr

«derived\_generic\_interface» SoAd\_IfTransmit

«derived\_generic\_interface» PduR\_DoIPTpStartOfReception

> «derived\_generic\_interface» SoAd\_TpTransmit

<User>\_DoIPRoutingActivationAuthentication

<User>\_DoIPTriggerGidSyncCallback

<User>\_DoIPGetFurtherActionByteCallback

<User>\_DoIPGetPowerModeCallback

«derived\_generic\_interface» PduR\_DoIPIfTxConfirmation

<User>\_DoIPGetGidCallback

<User>\_DoIPRoutingActivationConfirmation

SoAd\_ReadDhcpHostNameOption

SoAd\_GetSoConId

SoAd\_CloseSoCon

SoAd\_OpenSoCon

SoAd\_WriteDhcpHostNameOption

Dcm\_GetVin

SoAd\_ReleaseIpAddrAssignment

SoAd\_RequestIpAddrAssignment

«module» DoIP

<span id="page-13-0"></span>**5.1 Socket Adaptor (SoAd)**

<span id="page-13-1"></span>**5.2 Pdu Router (PduR)**

according destination and back.

ule.

PduR.

error ID.

the communication stack. It provides:

nal Dcm or other TP module)

<span id="page-13-3"></span>**5.4 Default Error Tracer (Det)**

The Socket Adaptor [\[2\]](#page-10-5) is the lower layer module of the DoIP module. It provides:

• Transmission of Data via multiple socket connection

<span id="page-13-2"></span>**5.3 Diagnostic Communication Manager (Dcm)**

• Reception of Data via multiple socket connection

• Notification on Socket status changes

• Notification on IP Address status changes

• Interfaces and callbacks for Socket connection establishment and notification

The Socket Adaptor is the interfacing module for the TCP/IP Stack [\[3\]](#page-10-6) that supports IP, TCP, UDP,IPv4, IPv6 and address assignment mechanisms like AutoIP and DHCP.

The Pdu Router [\[4\]](#page-10-7) is the module used by the DoIP module to connect to the rest of

• Forward diagnostic messages from the DoIP module to other modules (i.e. inter-

• Forward diagnostic messages from Dcm or other TP modules to the DoIP mod-

The PduR is the module to route the diagnostic message from the DoIP module to their

The Diagnostic Communication Manager [\[5\]](#page-10-8) is the module providing the VIN to the DoIP module. Additionally the Dcm will execute the ECU local diagnostic routed via

If the configuration parameter DoIPDevelopmentErrorDetect is set to true and a DoIP API is called with incorrect parameters, the Default Error Tracer [\[6\]](#page-10-9) is called with an

14 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-14-0"></span>**5.5 File structure**

<span id="page-14-1"></span>**5.5.1 Code file structure**

For details refer to chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral [\[1\]](#page-10-4).

15 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[\[SWS\\_DoIP\\_00022\]](#page-66-2) [\[SWS\\_DoIP\\_00023\]](#page-67-1) [\[SWS\\_DoIP\\_00024\]](#page-68-1) [\[SWS\\_DoIP\\_00026\]](#page-70-2) [\[SWS\\_DoIP\\_00031\]](#page-74-1) [\[SWS\\_DoIP\\_00032\]](#page-75-1) [\[SWS\\_DoIP\\_00033\]](#page-76-1) [\[SWS\\_DoIP\\_00037\]](#page-77-1) [\[SWS\\_DoIP\\_00038\]](#page-79-1) [\[SWS\\_DoIP\\_00197\]](#page-53-1) [\[SWS\\_DoIP\\_00198\]](#page-54-0) [\[SWS\\_DoIP\\_00200\]](#page-58-1) [\[SWS\\_DoIP\\_00207\]](#page-55-2) [\[SWS\\_DoIP\\_00208\]](#page-55-3) [\[SWS\\_DoIP\\_00209\]](#page-55-4) [\[SWS\\_DoIP\\_00210\]](#page-56-0) [\[SWS\\_DoIP\\_00212\]](#page-56-1) [\[SWS\\_DoIP\\_00214\]](#page-56-2) [\[SWS\\_DoIP\\_00216\]](#page-57-0) [\[SWS\\_DoIP\\_00217\]](#page-57-1) [\[SWS\\_DoIP\\_00218\]](#page-57-2) [\[SWS\\_DoIP\\_00219\]](#page-58-2) [\[SWS\\_DoIP\\_00220\]](#page-58-3) [\[SWS\\_DoIP\\_00221\]](#page-58-4) [\[SWS\\_DoIP\\_00223\]](#page-59-0) [\[SWS\\_DoIP\\_00224\]](#page-59-1) [\[SWS\\_DoIP\\_00225\]](#page-59-2) [\[SWS\\_DoIP\\_00226\]](#page-60-0) [\[SWS\\_DoIP\\_00228\]](#page-60-1) [\[SWS\\_DoIP\\_00229\]](#page-59-3) [\[SWS\\_DoIP\\_00230\]](#page-59-4) [\[SWS\\_DoIP\\_00231\]](#page-60-2) [\[SWS\\_DoIP\\_00232\]](#page-61-0) [\[SWS\\_DoIP\\_00233\]](#page-61-1) [\[SWS\\_DoIP\\_00244\]](#page-80-1) [\[SWS\\_DoIP\\_00245\]](#page-81-1) [\[SWS\\_DoIP\\_00253\]](#page-57-3) [\[SWS\\_DoIP\\_00254\]](#page-61-2) [\[SWS\\_DoIP\\_00257\]](#page-61-3) [\[SWS\\_DoIP\\_00259\]](#page-57-4) [\[SWS\\_DoIP\\_00260\]](#page-56-3) [\[SWS\\_DoIP\\_00277\]](#page-69-2) [\[SWS\\_DoIP\\_00278\]](#page-69-3) [\[SWS\\_DoIP\\_00279\]](#page-60-3) [\[SWS\\_DoIP\\_00284\]](#page-60-4) [\[SWS\\_DoIP\\_00311\]](#page-57-5)

[\[SWS\\_DoIP\\_00004\]](#page-26-2) [\[SWS\\_DoIP\\_00005\]](#page-27-0) [\[SWS\\_DoIP\\_00006\]](#page-27-1) [\[SWS\\_DoIP\\_00007\]](#page-28-0) [\[SWS\\_DoIP\\_00008\]](#page-28-1) [\[SWS\\_DoIP\\_00009\]](#page-29-2) [\[SWS\\_DoIP\\_00010\]](#page-29-3) [\[SWS\\_DoIP\\_00012\]](#page-30-0) [\[SWS\\_DoIP\\_00013\]](#page-30-1) [\[SWS\\_DoIP\\_00014\]](#page-30-2) [\[SWS\\_DoIP\\_00016\]](#page-30-3) [\[SWS\\_DoIP\\_00017\]](#page-30-4) [\[SWS\\_DoIP\\_00018\]](#page-30-5) [\[SWS\\_DoIP\\_00019\]](#page-31-1) [\[SWS\\_DoIP\\_00292\]](#page-31-2) [\[SWS\\_DoIP\\_00293\]](#page-38-0) [\[SWS\\_DoIP\\_00321\]](#page-27-2) [\[SWS\\_DoIP\\_00322\]](#page-27-3)

[\[SWS\\_DoIP\\_00015\]](#page-31-3) [\[SWS\\_DoIP\\_00050\]](#page-88-2) [\[SWS\\_DoIP\\_00051\]](#page-89-1) [\[SWS\\_DoIP\\_00056\]](#page-94-0) [\[SWS\\_DoIP\\_00057\]](#page-95-0) [\[SWS\\_DoIP\\_00059\]](#page-32-0) [\[SWS\\_DoIP\\_00060\]](#page-32-1) [\[SWS\\_DoIP\\_00061\]](#page-32-2) [\[SWS\\_DoIP\\_00062\]](#page-32-3) [\[SWS\\_DoIP\\_00063\]](#page-33-0) [\[SWS\\_DoIP\\_00064\]](#page-33-1) [\[SWS\\_DoIP\\_00065\]](#page-33-2) [\[SWS\\_DoIP\\_00066\]](#page-33-3) [\[SWS\\_DoIP\\_00067\]](#page-34-0) [\[SWS\\_DoIP\\_00068\]](#page-34-1) [\[SWS\\_DoIP\\_00069\]](#page-34-2) [\[SWS\\_DoIP\\_00070\]](#page-34-3) [\[SWS\\_DoIP\\_00071\]](#page-35-0) [\[SWS\\_DoIP\\_00072\]](#page-35-1) [\[SWS\\_DoIP\\_00073\]](#page-36-0) [\[SWS\\_DoIP\\_00074\]](#page-36-1) [\[SWS\\_DoIP\\_00075\]](#page-36-2) [\[SWS\\_DoIP\\_00076\]](#page-23-0) [\[SWS\\_DoIP\\_00077\]](#page-36-3) [\[SWS\\_DoIP\\_00078\]](#page-36-4) [\[SWS\\_DoIP\\_00079\]](#page-36-5) [\[SWS\\_DoIP\\_00080\]](#page-37-0) [\[SWS\\_DoIP\\_00081\]](#page-37-1) [\[SWS\\_DoIP\\_00082\]](#page-37-2) [\[SWS\\_DoIP\\_00083\]](#page-37-3) [\[SWS\\_DoIP\\_00084\]](#page-37-4) [\[SWS\\_DoIP\\_00086\]](#page-38-1) [\[SWS\\_DoIP\\_00087\]](#page-38-2) [\[SWS\\_DoIP\\_00088\]](#page-38-3) [\[SWS\\_DoIP\\_00089\]](#page-38-4) [\[SWS\\_DoIP\\_00205\]](#page-23-1) [\[SWS\\_DoIP\\_00263\]](#page-94-1) [\[SWS\\_DoIP\\_00264\]](#page-95-1) [\[SWS\\_DoIP\\_00287\]](#page-65-2) [\[SWS\\_DoIP\\_00288\]](#page-90-2) [\[SWS\\_DoIP\\_00289\]](#page-97-0) [\[SWS\\_DoIP\\_00290\]](#page-96-0)

[\[SWS\\_DoIP\\_00291\]](#page-38-5)

5

16 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-3"></span>**[RS\_Diag\_00024]** DoIP messages shall be

<span id="page-15-2"></span>**[RS\_Diag\_00025]** Valid DoIP messages shall be recognized

<span id="page-15-1"></span>**[RS\_Diag\_00026]** DoIP Vehicle Identification shall be provided

**Requirement Description Satisfied by**

bi-directionally routed

[\[SWS\\_DoIP\\_00121\]](#page-49-0) [\[SWS\\_DoIP\\_00122\]](#page-49-1) [\[SWS\\_DoIP\\_00123\]](#page-49-2) [\[SWS\\_DoIP\\_00124\]](#page-49-3) [\[SWS\\_DoIP\\_00125\]](#page-49-4) [\[SWS\\_DoIP\\_00126\]](#page-50-0) [\[SWS\\_DoIP\\_00127\]](#page-50-1) [\[SWS\\_DoIP\\_00128\]](#page-50-2) [\[SWS\\_DoIP\\_00129\]](#page-50-3) [\[SWS\\_DoIP\\_00130\]](#page-51-0) [\[SWS\\_DoIP\\_00131\]](#page-51-1) [\[SWS\\_DoIP\\_00132\]](#page-52-0) [\[SWS\\_DoIP\\_00133\]](#page-52-1) [\[SWS\\_DoIP\\_00134\]](#page-52-2) [\[SWS\\_DoIP\\_00135\]](#page-53-2) [\[SWS\\_DoIP\\_00136\]](#page-53-3) [\[SWS\\_DoIP\\_00137\]](#page-53-4) [\[SWS\\_DoIP\\_00138\]](#page-53-5)

[\[SWS\\_DoIP\\_00002\]](#page-22-0) [\[SWS\\_DoIP\\_00039\]](#page-82-1) [\[SWS\\_DoIP\\_00040\]](#page-83-2) [\[SWS\\_DoIP\\_00058\]](#page-23-2) [\[SWS\\_DoIP\\_00085\]](#page-24-0) [\[SWS\\_DoIP\\_00115\]](#page-24-1) [\[SWS\\_DoIP\\_00201\]](#page-20-1) [\[SWS\\_DoIP\\_00202\]](#page-21-0) [\[SWS\\_DoIP\\_00204\]](#page-21-1) [\[SWS\\_DoIP\\_00234\]](#page-21-2) [\[SWS\\_DoIP\\_00235\]](#page-22-1) [\[SWS\\_DoIP\\_00241\]](#page-23-3) [\[SWS\\_DoIP\\_00243\]](#page-23-4) [\[SWS\\_DoIP\\_00296\]](#page-21-3) [\[SWS\\_DoIP\\_00297\]](#page-34-4) [\[SWS\\_DoIP\\_00298\]](#page-35-2) [\[SWS\\_DoIP\\_00306\]](#page-22-2) [\[SWS\\_DoIP\\_00358\]](#page-23-5)

[\[SWS\\_DoIP\\_00154\]](#page-25-0) [\[SWS\\_DoIP\\_00155\]](#page-25-1)

[\[SWS\\_DoIP\\_00047\]](#page-86-2) [\[SWS\\_DoIP\\_00054\]](#page-90-3) [\[SWS\\_DoIP\\_00090\]](#page-45-1) [\[SWS\\_DoIP\\_00091\]](#page-46-0) [\[SWS\\_DoIP\\_00092\]](#page-46-1) [\[SWS\\_DoIP\\_00093\]](#page-46-2)

[\[SWS\\_DoIP\\_00001\]](#page-22-3) [\[SWS\\_DoIP\\_00002\]](#page-22-0) [\[SWS\\_DoIP\\_00039\]](#page-82-1) [\[SWS\\_DoIP\\_00040\]](#page-83-2) [\[SWS\\_DoIP\\_00058\]](#page-23-2) [\[SWS\\_DoIP\\_00085\]](#page-24-0) [\[SWS\\_DoIP\\_00115\]](#page-24-1) [\[SWS\\_DoIP\\_00201\]](#page-20-1) [\[SWS\\_DoIP\\_00202\]](#page-21-0) [\[SWS\\_DoIP\\_00204\]](#page-21-1) [\[SWS\\_DoIP\\_00234\]](#page-21-2) [\[SWS\\_DoIP\\_00235\]](#page-22-1) [\[SWS\\_DoIP\\_00241\]](#page-23-3) [\[SWS\\_DoIP\\_00243\]](#page-23-4) [\[SWS\\_DoIP\\_00296\]](#page-21-3) [\[SWS\\_DoIP\\_00297\]](#page-34-4) [\[SWS\\_DoIP\\_00298\]](#page-35-2) [\[SWS\\_DoIP\\_00306\]](#page-22-2)

[\[SWS\\_DoIP\\_00094\]](#page-47-0) [\[SWS\\_DoIP\\_00095\]](#page-47-1) [\[SWS\\_DoIP\\_00096\]](#page-47-2) [\[SWS\\_DoIP\\_00097\]](#page-47-3) [\[SWS\\_DoIP\\_00098\]](#page-48-1) [\[SWS\\_DoIP\\_00099\]](#page-48-2)

[\[SWS\\_DoIP\\_00058\]](#page-23-2) [\[SWS\\_DoIP\\_00105\]](#page-40-0) [\[SWS\\_DoIP\\_00107\]](#page-40-1) [\[SWS\\_DoIP\\_00115\]](#page-24-1) [\[SWS\\_DoIP\\_00139\]](#page-44-1) [\[SWS\\_DoIP\\_00140\]](#page-44-2) [\[SWS\\_DoIP\\_00141\]](#page-45-2) [\[SWS\\_DoIP\\_00142\]](#page-24-2) [\[SWS\\_DoIP\\_00143\]](#page-24-3) [\[SWS\\_DoIP\\_00144\]](#page-24-4) [\[SWS\\_DoIP\\_00145\]](#page-25-3) [\[SWS\\_DoIP\\_00146\]](#page-25-4) [\[SWS\\_DoIP\\_00159\]](#page-25-5) [\[SWS\\_DoIP\\_00358\]](#page-23-5)

[\[SWS\\_DoIP\\_00048\]](#page-87-1) [\[SWS\\_DoIP\\_00049\]](#page-88-3) [\[SWS\\_DoIP\\_00055\]](#page-91-1) [\[SWS\\_DoIP\\_00101\]](#page-39-1) [\[SWS\\_DoIP\\_00102\]](#page-39-2) [\[SWS\\_DoIP\\_00103\]](#page-40-2) [\[SWS\\_DoIP\\_00104\]](#page-40-3) [\[SWS\\_DoIP\\_00105\]](#page-40-0) [\[SWS\\_DoIP\\_00106\]](#page-39-3) [\[SWS\\_DoIP\\_00107\]](#page-40-1) [\[SWS\\_DoIP\\_00108\]](#page-41-0) [\[SWS\\_DoIP\\_00109\]](#page-41-1) [\[SWS\\_DoIP\\_00110\]](#page-41-2) [\[SWS\\_DoIP\\_00111\]](#page-42-0) [\[SWS\\_DoIP\\_00112\]](#page-42-1) [\[SWS\\_DoIP\\_00113\]](#page-43-0) [\[SWS\\_DoIP\\_00114\]](#page-42-2) [\[SWS\\_DoIP\\_00116\]](#page-44-3) [\[SWS\\_DoIP\\_00117\]](#page-39-4) [\[SWS\\_DoIP\\_00118\]](#page-44-4) [\[SWS\\_DoIP\\_00119\]](#page-44-5) [\[SWS\\_DoIP\\_00120\]](#page-44-6) [\[SWS\\_DoIP\\_00160\]](#page-41-3) [\[SWS\\_DoIP\\_00161\]](#page-41-4) [\[SWS\\_DoIP\\_00262\]](#page-93-0) [\[SWS\\_DoIP\\_00274\]](#page-42-3) [\[SWS\\_DoIP\\_00294\]](#page-26-3) [\[SWS\\_DoIP\\_00295\]](#page-26-4)

[\[SWS\\_DoIP\\_00173\]](#page-51-2)

[\[SWS\\_DoIP\\_00156\]](#page-25-2)

[\[SWS\\_DoIP\\_00261\]](#page-91-0)

[\[SWS\\_DoIP\\_00358\]](#page-23-5)

[\[SWS\\_DoIP\\_00100\]](#page-48-3)

4

**Requirement Description Satisfied by**

allowed on a single port

DHCP host name option.

to retrieve diagnostic power mode

maintain connection to different

<span id="page-16-7"></span>**[RS\_Diag\_00027]** DoIP diagnostic message shall have a format

<span id="page-16-1"></span>**[RS\_Diag\_00028]** Multiple DoIP sockets shall be

<span id="page-16-3"></span>**[RS\_Diag\_00047]** DoIP shall be able to access the

<span id="page-16-5"></span>**[RS\_Diag\_00080]** DoIP shall implement a mechanism

<span id="page-16-0"></span>**[RS\_Diag\_00081]** DoIP shall be able to dynamically

testers

<span id="page-16-6"></span>**[RS\_Diag\_00082]** DoIP shall implement a mechanism

<span id="page-16-2"></span>**[RS\_Diag\_00083]** DoIP shall implement a mechanism

<span id="page-16-4"></span>**[RS\_Diag\_00084]** DoIP shall implement routing

to retrieve Entity Status

activation mechanism

to check if diagnostic testers are alive

5

17 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

4

**Table 6.1: Requirements Tracing**

18 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[\[SWS\\_DoIP\\_00027\]](#page-70-3)

[\[SWS\\_DoIP\\_00027\]](#page-70-3)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

<span id="page-17-0"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-17-1"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

implementation

<span id="page-18-0"></span>**7 Functional specification**

about DoIP usage scenarios please refer to ISO 13400-1.

in the following chapters.

**1 [\[7\]](#page-10-10))**

<span id="page-18-1"></span>**7.1 DoIP usage scenarios**

with the environment (see [Figure](#page-19-1) [7.2\)](#page-19-1).

This specification provides the AUTOSAR representation of ISO 13400-2 as specified

This chapter gives only a brief overview of some use cases. For detailed information

The use cases for usage of DoIP differ from the single connection of external test equipment (see [Figure](#page-18-2) [7.1\)](#page-18-2) to a brought interconnectivity of the car or single ECUs

<span id="page-18-2"></span>**Figure 7.1: Connection of an external test equipment directly to the car (see ISO 13400-**

19 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

The DoIP is using for this interaction a protocol that executes several services within the single DoIP entities to fulfil the service related requirements of the DoIP ISO 13400 [\[7\]](#page-10-10):

• Vehicle identification and announcement: Is necessary to detect who is partici-

• Routing Activation: Allows that single Diagnostic Message pathes are activated or not to treat different protocols different (like UDS and OBD) and to also treat

• Node information: Provides general information of the single DoIP entity. Usually used by the testers to get the current DoIP protocol relevant information from the

<span id="page-19-1"></span>**Figure 7.2: Highly interconnected system of several Cars via the DoIP protocol (see ISO**

Note: Related to CONC\_649 DoIP Extension. Everything that is implemented in this

This usecase covers the possibility of in vehicle DoIP communication. The tester(s)

The requirement to be able to communicate with EXTERNAL and INTERNAL test

20 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-19-0"></span>**7.1.1 DoIP Internal Tester Functionality Extension (DRAFT)**

• Alive mechanism: Is used to maintain different tester connections

Some of the DoIP services are exemplarily:

pating in the DoIP communication

single testers different

single DoIPEntities

**13400-1 [\[7\]](#page-10-10))**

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

This chapter describes the maintenance of the socket connections of the DoIP module

dThe DoIP module shall determine the DoIP Activation Line status by the calls to DoIP\_ActivationLineSwitch (uint8 InterfaceId, boolean \*Active) based on the value of

21 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

- Internal IP interface has typically a static IP address assigned.

There shall be the possibility for a DoIP module (CP or AP) to

o Whether Activation Line functionality plays a role/is needed

faces (maybe sharing the same physical Ethernet interface/MAC address).

from each other. That f.i. means that:

interface has its own logical activation line)

different connections of the same interface)

- Configure on which interfaces it shall "work"

<span id="page-20-0"></span>**7.2 Connection establishment**

o Whether dynamic IP assignment shall take place

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

on the external interface:

- Per interface configure

<span id="page-20-1"></span>**[SWS\_DoIP\_00201]**

means:

the boolean parameter Active per DoIPInterface with a given InterfaceId. The Activation Line status is considered "active", if the boolean value in the call is set to TRUE. The Activation Line status is considered "inactive", if the boolean value in the call is set

dIf data is received from SoAd or PduR (i.e. communication related interfaces are called) via PduIds related to a certain DoIPInterface configured with DoIPInterface-ActLineCtrl = TRUE, where the status of the Activation Line of this DoIPInterface is currently inactive, the DoIP module shall ignore all these requests and return a nega-

Note: The return value depends on the API that is called. If it is Std\_ReturnType it shall return E\_NOT\_OK, if it is BufReq\_ReturnType it shall return BUFREQ\_NOT\_OK.

dFor activation line controlled DoIP Interfaces with DoIPInterfaceActLineCtrl = TRUE, DoIP shall establish the corresponding connections for these interfaces according to [\[SWS\\_DoIP\\_00306\]](#page-22-2) if corresponding Activation Line Status switches to "active".

dFor non activation line controlled DoIP Interfaces with DoIPInterfaceActLineCtrl = FALSE, DoIP shall establish the corresponding connections for these interfaces according to [\[SWS\\_DoIP\\_00306\]](#page-22-2) in context of first call to DoIP\_MainFunction().

dIf the Activation Line status of a DoIPInterface switches to "inactive", the DoIP module shall shall loop over all DoIPTcpConnection, DoIPUdpConnection, and DoIPUdpVehicleAnnouncementConnections. For each of these DoIPConnections the DoIP module shall retrieve the corresponding SoConId via call to the SoAd\_GetSoConId and close

22 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

all the connection by a call to SoAd\_CloseSoCon with the retrieved SoConId.c

to FALSE.c

<span id="page-21-0"></span>**[SWS\_DoIP\_00202]**

<span id="page-21-1"></span>**[SWS\_DoIP\_00204]**

<span id="page-21-3"></span>**[SWS\_DoIP\_00296]**

<span id="page-21-2"></span>**[SWS\_DoIP\_00234]**

tive return value as return value.c

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

(SRS\_Eth\_00081, SRS\_Eth\_00028, SRS\_Eth\_00026).c

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

(SRS\_Eth\_00081, SRS\_Eth\_00028, SRS\_Eth\_00026).c

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

<span id="page-22-1"></span>**[SWS\_DoIP\_00235]**

<span id="page-22-2"></span>**[SWS\_DoIP\_00306]**

<span id="page-22-3"></span>**[SWS\_DoIP\_00001]**

<span id="page-22-0"></span>**[SWS\_DoIP\_00002]**

*Upstream requirements:* [RS\\_Diag\\_00081](#page-16-0)

pConnection (for UDP communication):

connections with the following information:

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

(c) All Routing activation status of this socket connection

(f) Time since last TCP communication (Rx or Tx)

(g) Information if the connection is active or notc

(a) State of the SocketConnectionc

(d) Status of the SocketConnection

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

dIn addition to [\[SWS\\_DoIP\\_00234\]](#page-21-2), the DoIP module shall release the corresponding IP Address assignment via the call to SoAd\_ReleaseIpAddrAssignment for those connections, which belong to the DoIPInterface for which the Activation Line status

dTo open the socket connections (triggered by SWS\_DoIP\_00204 or SWS\_DoIP\_00296) of an DoIP interface the DoIP module shall loop over all its associated DoIPTcpConnection, DoIPUdpConnection and DoIPUdpVehicleAnnouncementConnections. For each DoIP connections belonging to respective DoIP Interfaces which has a DoIPRequestAddressAssignment set to true the DoIP module shall retrieve the corresponding SoConId via call to the SoAd\_GetSoConId() and trigger the IP Address assignment via subsequent calls to SoAd\_RequestIpAddrAssignment() with the retrieved SoConId, LocalIpAddrPtr and DefaultRouterPtr set to NULL\_PTR, Netmask set to 0, and Type set to TCPIP\_IPADDR\_ASSIGNMENT\_ALL. For each of these DoIP connections (irrespective of the value of DoIPRequestAddressAssignment) the DoIP module shall open the respective connection by an according call to

switched to "inactive", that have DoIPRequestAddressAssignment set to true.c

SoAd\_OpenSoCon(). (SRS\_Eth\_00081, SRS\_Eth\_00028, SRS\_Eth\_00026).c

dThe DoIP module shall maintain the following information of the configured DoIPUd-

dThe DoIP module shall be able to maintain DoIPMaxTesterConnections configured

(b) Source Address (SA) as soon as the information is available for the DoIP module

23 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

(a) DoIPSoAdTcpRxPduId, describes the connection to the SocketConnection

<span id="page-23-3"></span>**[SWS\_DoIP\_00241]**

<span id="page-23-4"></span>**[SWS\_DoIP\_00243]**

[\[SWS\\_DoIP\\_00115\]](#page-24-1).c

<span id="page-23-1"></span>**[SWS\_DoIP\_00205]**

<span id="page-23-2"></span>**[SWS\_DoIP\_00058]**

<span id="page-23-5"></span>**[SWS\_DoIP\_00358]**

<span id="page-23-0"></span>**[SWS\_DoIP\_00076]**

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

reported socket connection.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

dIf the DoIP module is called with DoIP\_SoConModeChg and the Mode set to SOAD\_SOCON\_ONLINE the state of the socket connection shall be considered as

dIf the DoIP module is called with DoIP\_SoConModeChg and the Mode set to something else than SOAD\_SOCON\_ONLINE the state of the socket connection shall be considered as offline and the DoIP module shall behave as described in

dIf the function DoIP\_SoConModeChg is called with Mode set to SOAD\_SOCON\_ONLINE for a UDP vehicle announcement connection, the DoIP module shall send the vehicle announcement message via the corresponding Tx PDU configured in the DoIPUdpVehicleAnnouncementConnection and belonging to the

dIf a connection needs to be closed based on DoIP specific behavior, the DoIP module shall call the function SoAd\_CloseSoCon with the parameter abort set to FALSE and the SoConId determined by a call to the function SoAd\_GetSoConId for the corresponding DoIPSoAdTcpTxPdu. Additionally, the inactivity timer shall be stopped.c

dIf a connection needs to be reset based on DoIP specific behavior, the DoIP module shall call the function SoAd\_CloseSoCon with the parameter abort set to TRUE and the SoConId determined by a call to the function SoAd\_GetSoConId for the corresponding

dIf the parameter DoIPVinGidMaster is set to true and the Container DoIP-TriggerGIDSynchronization is configured, the DoIP module shall call the <User>\_DoIPTriggerGIDSynchronization function (after successful IP Address assignment, see [\[SWS\\_DoIP\\_00306\]](#page-22-2)) and repeat this call within the DoIP\_MainFunction

24 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028,](#page-16-1) [RS\\_Diag\\_00083](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028,](#page-16-1) [RS\\_Diag\\_00083](#page-16-2)

DoIPSoAdTcpTxPdu. Additionally, the inactivity timer shall be stopped.c

online and the DoIP module shall behave as described in [\[SWS\\_DoIP\\_00143\]](#page-24-3).c

until its return value equals to E\_OK or until the complete connection is closed for any

dIf a change in the IP address assignment indicated by DoIP\_LocalIpAddrAssignmentChg with another TCP\_IpAddrStateType then TCPIP\_IPADDR\_STATE\_ASSIGNED, the function to start GID synchronisation as described in [\[SWS\\_DoIP\\_00076\]](#page-23-0) shall not be called any longer independent from

dIf a TCP socket connection gets closed (after the DoIP\_SoConModeChg was called with different mode value than SOAD\_SOCON\_ONLINE or any other reason described

Note: This includes cleaning up all the buffers/internal variables and scheduled asynchronous or pending function calls as well as reducing the amount of tester connected

dThe DoIP module shall maintain an inactivity timer for each registered TCP connec-

dAfter a successful TCP socket connection (i.e. DoIP\_SoConModeChg) the DoIP mod-

dIf no Routing Activation request was received on a new opened socket within the configured DoIPInitialInactivityTime, the DoIP module shall reset the socket connection

25 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

other reason.c

<span id="page-24-0"></span>**[SWS\_DoIP\_00085]**

the before return value.c

<span id="page-24-1"></span>**[SWS\_DoIP\_00115]**

<span id="page-24-2"></span>**[SWS\_DoIP\_00142]**

<span id="page-24-3"></span>**[SWS\_DoIP\_00143]**

<span id="page-24-4"></span>**[SWS\_DoIP\_00144]**

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

as described in [\[SWS\\_DoIP\\_00358\]](#page-23-5).c

ule shall start the inactivity timer.c

by 1.

tion.c

*Upstream requirements:* [RS\\_Diag\\_00028,](#page-16-1) [RS\\_Diag\\_00081](#page-16-0)

*Upstream requirements:* [RS\\_Diag\\_00028,](#page-16-1) [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00083](#page-16-2)

by [\[SWS\\_DoIP\\_00058\]](#page-23-2) or [\[SWS\\_DoIP\\_00358\]](#page-23-5)) the DoIP module shall

- unregister and release the socket connection to the related Tester,

- discard the ongoing diagnostic message processing and

- reset the inactivity timer of the given socket connection.c

<span id="page-25-5"></span>**[SWS\_DoIP\_00159]**

<span id="page-25-3"></span>**[SWS\_DoIP\_00145]**

<span id="page-25-4"></span>**[SWS\_DoIP\_00146]**

<span id="page-25-0"></span>**[SWS\_DoIP\_00154]**

shall start with "DoIP-".c

order to set the hostname.c

<span id="page-25-1"></span>**[SWS\_DoIP\_00155]**

<span id="page-25-2"></span>**[SWS\_DoIP\_00156]**

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

formed on the socket (send or receive).c

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_00047](#page-16-3)

*Upstream requirements:* [RS\\_Diag\\_00047](#page-16-3)

*Upstream requirements:* [RS\\_Diag\\_00047](#page-16-3)

module shall reset the inactivity timer to 0.c

dIf a Routing Activation request was received on a new opened socket before the inactivity timer elapsed (i.e. the configured DoIPInitialInactivityTime did not pass) the DoIP

dAfter a routing activation has been performed (see [\[SWS\\_DoIP\\_00159\]](#page-25-5)), the DoIP module shall reset the inactivtity timer to 0 always when data communication is per-

dIf the inactivity timer reaches the time configured in DoIPGeneralInactivityTime, the corresponding socket connection shall be reset as described in [\[SWS\\_DoIP\\_00358\]](#page-23-5).c

dIf the API DoIP\_LocalIpAddrAssignmentChg is called with the State set to TCPIP\_IPADDR\_STATE\_ASSIGNED, the DoIP module shall call the function SoAd\_ReadDhcpHostNameOption with the received SoConId to get the currently set host name option. The returned Byte buffer shall be considered as ASCII buffer and

dIf the ASCII buffer returned in [\[SWS\\_DoIP\\_00154\]](#page-25-0) does not start with "DoIP-" and the configuration parameter DoIPDhcpOptionVinUse is set to FALSE the DoIP module shall call the SoAd\_WriteDhcpHostNameOption with a pointer to the string "DoIP-" in

dIf the ASCII buffer returned in [\[SWS\\_DoIP\\_00154\]](#page-25-0) does not start with "DoIP-" and the configuration parameter DoIPDhcpOptionVinUse is set to TRUE the DoIP module shall call the SoAd\_WriteDhcpHostNameOption with a pointer to to the ASCII buffer "DoIP-VIN<vinnumberinascii>" with <vinnumberinascii> representing the ASCII representation of the VIN that is retrieved via Dcm\_GetVin. If no valid VIN could be retrieved the DoIP shall use the configured DoIPVinInvalidityPattern in ASCII representation.c

26 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-26-3"></span>**[SWS\_DoIP\_00294]**

be established.

<span id="page-26-4"></span>**[SWS\_DoIP\_00295]**

"0x07".c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

quests a secure or unsecured connection.

scribed in the chapter [7.3.1.](#page-26-1)

<span id="page-26-1"></span>**7.3.1 Generic DoIP header**

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

<span id="page-26-2"></span>**[SWS\_DoIP\_00004]**

actual payload data.

c

dWhen receiving a routing activation request on a TCP connection where DoIPTcp-Connection/DoIPTcpConnectionSecurityRequired is not set or set to FALSE, the DoIP module shall search for a DoIPTester with an assigned container that matches DoIPTesterSA. If such a DoIPTester container was found and the matching DoIPRoutingActivation container (refer to [\[SWS\\_DoIP\\_00108\]](#page-41-0)) has the attribute DoIPRoutingActivationSecurityRequired not set or set to FALSE, the connection will

If such a DoIPTester container was found and the matching DoIPRoutingActivation container (refer to [\[SWS\\_DoIP\\_00108\]](#page-41-0)) has the attribute DoIPRoutingActivationSecurityRequired is set to TRUE, the connection shall be rejected with the response code

dWhen receiving a routing activation request on a TCP connection where DoIPTcp-Connection/DoIPTcpConnectionSecurityRequired set to TRUE, the DoIP module shall

Rationale: A secure TCP connection can be established with a DoIPTester that re-

A DoIP message can be identified by its generic DoIP header structure, which is de-

All Pdus received or sent via the SoAd shall support the the DoIP header structure as defined in the ISO 13400-2 [\[7\]](#page-10-10) table 11. The DoIP header is described in this chapter.

dThe first 8 Bytes of a DoIP message shall contain the DoIP Header followed by the

27 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

search for a DoIPTester with an assigned container that matches DoIPTesterSA.

If such a DoIPTester container was found, the connection will be established.c

<span id="page-26-0"></span>**7.3 DoIP Message layout according ISO 13400-2**

Item Position (Byte) Length (Byte)

dByte 0 of the DoIP header shall contain the protocol version e.g. 0x02.c

**Table 7.1: DoIP message Generic header Layout**

<span id="page-27-5"></span>**[SWS\_DoIP\_00333] Used DoIP protocol version** dThe DoIP module shall use the configured DoIPProtocolVersion [\[ECUC\\_DoIP\\_00102\]](#page-144-1) as DoIP protocol version in all

dThe Byte 1 of the DoIP header shall contain the inverse protocol version e.g. 0xFD

dIf config parameter DoIP\_ISO13400\_2\_2012 is enabled, the DoIP entity shall accept

dIf config parameter DoIP\_ISO13400\_2\_2019 is enabled, the DoIP entity shall accept

<span id="page-27-4"></span>**[SWS\_DoIP\_00323]** dIf a routing activation request with protocol version 0x02 was received on an unsecured connection to activate a secured route, then the DoIP entity shall send back the routing activation response 0x06 and close this socket connection

28 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Protocol version 0 1 Inverse protocol version 1 1

Payload type 2 2 Payload length 4 4 Payload type specific message content 8 ...

Generic DoIP header synchronization pattern

Generic DoIP payload type and payload length

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

generic headers of send DoIP messages.c

value shall be added if the protocol version is 0x02.c

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

according to [\[SWS\\_DoIP\\_00058\]](#page-23-2).c

received frames with protocol version 0x02.c

received frames with protocol version 0x03.c

<span id="page-27-0"></span>**[SWS\_DoIP\_00005]**

<span id="page-27-1"></span>**[SWS\_DoIP\_00006]**

<span id="page-27-2"></span>**[SWS\_DoIP\_00321]**

<span id="page-27-3"></span>**[SWS\_DoIP\_00322]**

<span id="page-28-2"></span>**[SWS\_DoIP\_00324]** dThe DoIP entity shall use the protocol version configured in DoIPAnnouncedProtocolVersion as advertised protocol version in vehicle announce-

<span id="page-28-3"></span>**[SWS\_DoIP\_00325]** dIf a vehicle identification request was received with protocol version 0xFF, the DoIP entity shall use the protocol version configured in DoIPAnnounced-

<span id="page-28-4"></span>**[SWS\_DoIP\_00326]** dFor transmission of DoIP responses over Tcp, the DoIP entity shall use the same protocol version as received and extracted from the first request of

<span id="page-28-5"></span>**[SWS\_DoIP\_00327]** dFor transmission of DoIP responses over UDP, the DoIP entity shall use the same protocol version as received and extracted from the request.c

dThe following PayloadTypes shall be supported for reception of DoIP messages:

Payload Type value Payload type name Chapter in DoIP SWS Connection Kind

[7.3.2.1](#page-29-1) UDP/TCP

[7.3.2.2.1](#page-32-4) UDP

[7.3.2.2.2](#page-32-5) UDP

[7.3.2.2.3](#page-33-4) UDP

[7.3.2.2.1](#page-32-4) UDP

[7.3.2.5.1](#page-45-4) UDP

negative acknowledge

request message

message with EID

message with VIN

message/vehicle identification response

information request

0x0005 Routing activation request [7.3.2.3.1](#page-39-5) TCP 0x0008 Alive Check response [7.3.2.4.2](#page-45-3) TCP 0x4001 DoIP entity status request [7.3.2.5.3](#page-47-4) UDP

0x8001 Diagnostic message [7.3.2.6.1](#page-48-4) TCP

**Table 7.2: DoIP payload types received by a DoIP entity, chapter reference and the con-**

29 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

message

ProtocolVersion as protocol version in the vehicle identification response.c

ments.c

this tester.c

<span id="page-28-0"></span>**[SWS\_DoIP\_00007]**

<span id="page-28-1"></span>**[SWS\_DoIP\_00008]**

c

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

0x0000 Generic DoIP header

0x0001 Vehicle Identification

0x0002 Vehicle identification request

0x0003 Vehicle identification request

0x0004 Vehicle announcement

0x4003 Diagnostic power mode

**nection type they are received on**

dByte 2 and Byte 3 shall contain the PayloadType.c

[7.3.2.1](#page-29-1) UDP/TCP

[7.3.2.2.4](#page-34-5) UDP

[7.3.2.5.2](#page-46-3) UDP

[7.3.2.6.2](#page-51-3) TCP

[7.3.2.6.3](#page-52-3) TCP

<span id="page-29-2"></span>**[SWS\_DoIP\_00009]**

c

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

0x0000 Generic DoIP header

0x0004 Vehicle announcement

0x4004 Diagnostic power mode

0x8003 Diagnostic message

**connection type they are transmitted on**

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

2 it means that 10 Bytes in total were received).c

This chapter describes the different Payload types in detail.

<span id="page-29-3"></span>**[SWS\_DoIP\_00010]**

<span id="page-29-0"></span>**7.3.2 Payload types**

<span id="page-29-1"></span>**7.3.2.1 Generic acknowledge**

0x8002 Diagnostic message positive

dThe following PayloadTypes shall be supported for sending of DoIP messages:

Payload Type value Payload type name Chapter in DoIP SWS Connection Kind

**Table 7.3: DoIP payload types transmitted by a DoIP entity, chapter reference and the**

dBytes 4 to 7 shall contain the payload length in Bytes not including the length of the DoIP header information (i.e. if a DoIP message is received with Payload length set to

This chapter contains the check of the DoIP header with the according negative ac-

30 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

knowledge messages with payload type 0x0000 for an invalid DoIP header.

negative acknowledge

information response

negative acknowledgement

acknowledgement

0x0006 Routing activation response [7.3.2.3.2](#page-43-1) TCP 0x0007 Alive Check request [7.3.2.4.1](#page-44-7) TCP 0x4002 DoIP entity status response [7.3.2.5.4](#page-47-5) UDP

message/vehicle identification response

<span id="page-30-0"></span>**[SWS\_DoIP\_00012]**

<span id="page-30-1"></span>**[SWS\_DoIP\_00013]**

<span id="page-30-2"></span>**[SWS\_DoIP\_00014]**

<span id="page-30-3"></span>**[SWS\_DoIP\_00016]**

<span id="page-30-4"></span>**[SWS\_DoIP\_00017]**

<span id="page-30-5"></span>**[SWS\_DoIP\_00018]**

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

a Negative Response (NACK) with value 0x03.

"Registered [Routing Active]".c

13400 connection state "Registered [Routing Active]".c

dIf an invalid DoIP header was received, a DoIP message with payload type 0x0000 shall be transmitted with the payload described in [\[SWS\\_DoIP\\_00013\]](#page-30-1) on the TxPdu which is related to the RxPdu the message was received on, if the according Socket-

dThe payload of the generic DoIP header shall contain the corresponding NACK code

dIf the Protocol information is incorrect, (see [\[SWS\\_DoIP\\_00005\]](#page-27-0), [\[SWS\\_DoIP\\_00006\]](#page-27-1), [\[SWS\\_DoIP\\_00321\]](#page-27-2), [\[SWS\\_DoIP\\_00322\]](#page-27-3), and [\[SWS\\_DoIP\\_00015\]](#page-31-3) for valid information) the NACK code 0x00 shall be sent

dIf a payload type is not supported (see [\[SWS\\_DoIP\\_00008\]](#page-28-1) for valid payload types) the DoIP module shall send the NACK code 0x01 to indicate that an unknown payload type was requested. The message shall be discarded for further processing. For TCP\_DATA socket connections, this NACK shall only be sent as response in the ISO

dIf the payload length exceeds the value configured by DoIPMaxRequestBytes, the DoIP module shall send the NACK code 0x02 to indicate that the message is too large. The message shall be discarded for further processing. For TCP\_DATA socket connections, this NACK shall only be sent as response in the ISO 13400 connection state

dIf the DoIP module is called with DoIP\_SoAdTpStartOfReception() and the indicated payload length exceeds the currently available buffer size, the function must return with BUFREQ\_E\_OVFL value (No buffer of the required length can be provided) and trigger

31 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Connection status has not changed since the reception of the DoIP messagec

(1 Byte) as specified from [\[SWS\\_DoIP\\_00014\]](#page-30-2) to [\[SWS\\_DoIP\\_00019\]](#page-31-1).c

and the according socket shall be closed (see [\[SWS\\_DoIP\\_00058\]](#page-23-2)).c

The currently available buffer size calculation shall be based on Payload Type. If the DoIP message is processed internally (see [\[SWS\\_DoIP\\_00008\]](#page-28-1)) the locally available buffer, other case the upper layer (PduR\_DoIPTpStartOfReception) provided buffer size shall be the base for the response. For TCP\_DATA socket connections, this NACK shall only be sent as response in the ISO 13400 connection, state "Registered [Routing

dIf the DoIP module is called with a payload length that is not valid for the specific payload type, the NACK code 0x04 shall be sent and the corresponding connection shall be closed (see [\[SWS\\_DoIP\\_00058\]](#page-23-2)). For TCP\_DATA socket connections, this NACK shall be sent as response for payload type "Routing Activation Request" in any ISO 13400 connection state and for payload type "Alive Check Response" in any ISO

All other DoIP messages received on the TCP\_DATA socket connections shall only be

Note: The single valid payload length ranges for the single payload types are described in the single subchapters of the payloads (see [\[SWS\\_DoIP\\_00008\]](#page-28-1) for the list of all

dIf a DoIP message with payload Type 0x0000 is received on a configured DoIPUdp-

dOn a vehicle identification request the Protocol Type 0xFF and the inverse Protocol Type 0x00 shall be supported as default values, additionally to the ProtocolType de-

32 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

responded in the ISO 13400 connection state "Registered [Routing Active]".c

receive payload types and the according chapter references).

scribed in [\[SWS\\_DoIP\\_00005\]](#page-27-0) and [\[SWS\\_DoIP\\_00006\]](#page-27-1).c

Connection or DoIPTcpConnection, the message shall be discarded.c

Active]".c

<span id="page-31-1"></span>**[SWS\_DoIP\_00019]**

<span id="page-31-2"></span>**[SWS\_DoIP\_00292]**

<span id="page-31-3"></span>**[SWS\_DoIP\_00015]**

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

13400 connection state "Registered".

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

<span id="page-31-0"></span>**7.3.2.2 Vehicle Identification**

<span id="page-32-4"></span>**7.3.2.2.1 Vehicle Identification request (payload type 0x0001)**

quest message with payload type 0x0001 shall be exactly 0.c

dWhen the module receives a DoIP message with payload type 0x0001 on a connection different than a configured DoIPUdpConnection, the module shall discard the DoIP

Note: This also means that it is not allowed to receive this payload type on a TCP

dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-31-1)) for vehicle identification re-

dIf a DoIP message with payload Type 0x0001 is received on the configured DoIPUdpConnection, the DoIP module shall respond with a vehicle identification response/vehicle announcement message after the configured DoIPInitialVehicleAnnouncement-

The payload data structure of a vehicle identification request message with EID shall

**Table 7.4: Vehicle identification request with EID payload data**

dWhen the module receives a DoIP message with payload Type 0x0002 on a connection different than a configured DoIPUdpConnection, the module shall discard the DoIP

33 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-32-5"></span>**7.3.2.2.2 Vehicle Identification request with EID (payload type 0x0002)**

Item Position (Byte) Length (Byte)

EID 0 6

<span id="page-32-2"></span>**[SWS\_DoIP\_00061]**

<span id="page-32-0"></span>**[SWS\_DoIP\_00059]**

<span id="page-32-1"></span>**[SWS\_DoIP\_00060]**

<span id="page-32-3"></span>**[SWS\_DoIP\_00062]**

message.c

message.c

connection.

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

be supported as described in Table [7.4:](#page-0-0)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

Payload type vehicle identification request message with EID

Time with payload type 0x0004.c

Note: This also means that it is not allowed to receive this payload type on a TCP

dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-31-1)) for vehicle identification re-

dIf a DoIP message with payload Type 0x0002 is received on the configured DoIPUd-

dIf the Parameter DoIPUseMacAddressForIdentification is set to true the received "EID" 6 payload data bytes shall be compared to the MacAddress received via SoAd\_GetPhysAddr . If they match the DoIP module shall respond with a vehicle identification response/vehicle announcement message with payload type 0x0004.c

dIf the Parameter DoIPUseMacAddressForIdentification is set to false the received "EID" 6 payload data bytes shall be compared to the configured [DoIPEid](#page-119-0). If they match the DoIP module shall respond with a vehicle identification response/vehicle

The payload data structure of a vehicle identification request message with VIN shall

**Table 7.5: Vehicle identification request with VIN payload data**

34 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-33-4"></span>**7.3.2.2.3 Vehicle Identification request with VIN (payload type 0x003)**

Item Position (Byte) Length (Byte)

VIN 0 17

connection.

<span id="page-33-0"></span>**[SWS\_DoIP\_00063]**

<span id="page-33-1"></span>**[SWS\_DoIP\_00064]**

<span id="page-33-2"></span>**[SWS\_DoIP\_00065]**

<span id="page-33-3"></span>**[SWS\_DoIP\_00066]**

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

be supported as described in Table [7.5:](#page-0-0)

Payload type vehicle identification request message with VIN

announcement message with payload type 0x0004.c

quest message with payload type 0x0002 shall be exactly 6.c

pConnection, the DoIP module shall further process the message.c

<span id="page-34-0"></span>**[SWS\_DoIP\_00067]**

<span id="page-34-1"></span>**[SWS\_DoIP\_00068]**

<span id="page-34-2"></span>**[SWS\_DoIP\_00069]**

<span id="page-34-3"></span>**[SWS\_DoIP\_00070]**

message.c

connection.

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

**0x0004)**

according to [\[SWS\\_DoIP\\_00205\]](#page-23-1).c

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

<span id="page-34-4"></span>**[SWS\_DoIP\_00297]**

dWhen the module receives a DoIP message with payload Type 0x0003 on a connection different than a configured DoIPUdpConnection, the module shall discard the DoIP

Note: This also means that it is not allowed to receive this payload type on a TCP

dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-31-1)) for vehicle identification re-

dIf a DoIP message with payload Type 0x0003 is received on the configured DoIPUd-

dThe DoIP 17 payload data bytes shall be compared to the data retrieved by the function Dcm\_GetVin. If the function returns E\_OK, the VIN pointer is considered to contain valid information. If the function returns E\_NOT\_OK or the returned VIN do not match the requested VIN, the DoIP message with payload Type 0x0003 shall be ignored. If the requested VIN matches the derived VIN, the DoIP module shall respond with a vehicle identification response/vehicle announcement message with payload type 0x0004.c

<span id="page-34-5"></span>**7.3.2.2.4 Vehicle Identification response/vehicle announcement (payload type**

dFor a DoIP Interface with DoIPInterfaceAnnouncementStart = DOIP\_AUTOMATIC\_ANNOUNCE, the DoIP module shall start Vehicle announcement

35 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

quest message with payload type 0x0003, shall be exactly 17.c

pConnection the DoIP module shall further process the message.c

<span id="page-35-2"></span>**[SWS\_DoIP\_00298]**

<span id="page-35-0"></span>**[SWS\_DoIP\_00071]**

[\[SWS\\_DoIP\\_00086\]](#page-38-1)).c

Vehicle identification number

Entity identification

Group identification

<span id="page-35-1"></span>**[SWS\_DoIP\_00072]**

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

DoIP entity logical address information

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

message shall be supported as described in Table [7.6.](#page-0-0)

Item Position (Byte) Length (Byte)

VIN 0 17

Logical Address 17 2

EID 19 6

GID 25 6 Further action byte 31 1 VIN/GID Status 32 1

dFor a DoIP Interface with DoIPInterfaceAnnouncementStart = DOIP\_ONTRIGGER\_ANNOUNCE, the sending of vehicle announcement only starts if DoIP\_TriggerVehicleAnnouncement () has been called for that Interface.c

**[SWS\_DoIP\_00299]** dIf DoIP\_TriggerVehicleAnnouncement() is called, but the corresponding socket is not yet ONLINE then the request shall be remembered and vehicle

dIf the DoIP module needs to send a vehicle announcement message (see [\[SWS\\_DoIP\\_00205\]](#page-23-1) and [\[SWS\\_DoIP\\_00298\]](#page-35-2)), it shall send the vehicle announcement message via the configured DoIPUdpVehicleAnnouncementConnection after DoIPInitialVehicleAnnouncementTime. This message shall be sent DoIPVehicleAnnouncementCount times with a delay of DoIPVehicleAnnouncementInterval between each message. The last "VIN/GID Status" byte of the Vehicle identification response message is optional as defined in the ISO 13400-2 standard. It shall exist only if the "DoIPUseVehicleIdentificationSyncStatus" configuration parameter is set to True. (See

The payload data structure of a vehicle identification response/vehicle announcement

**Table 7.6: Vehicle identification response/vehicle announcement message payload data**

dThe "VIN" of a vehicle identification response/vehicle announcement message shall be derived by calling Dcm\_GetVin. If Dcm\_GetVin returns E\_OK, the 17 Bytes in the pointer shall be used, if the callback returns E\_NOT\_OK the 17 Bytes shall be filled with

36 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

announcement shall be sent as soon as the socket goes ONLINE.c

the configured DoIPVinInvalidityPattern with "Further Action Required" field set to 0x00 and VIN/GID sync. Status field set to 0x10 if (DoIPUseVehicleIdentificationSyncStatus)

dThe "LA" of a vehicle identification response/vehicle announcement message shall

dThe "EID" of a vehicle identification response/vehicle announcement message of a DoIPInterface shall contain the MAC address derived by SoAd\_GetPhysAddr() if the corresponding configuration parameter DoIPUseMacAddressForIdentification is set to

dThe "EID" of a vehicle identification response/vehicle announcement message of a DoIPInterface shall contain the configured [DoIPEid](#page-119-0) if the corresponding configuration

dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the same value as the EID used in the interface referenced by DoIPUseEidAs-

dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPGID value, if the configuration parameter DoIPVinGidMas-

dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the value retrieved by the configured DoIPGetGidCallback function(for the signature see <User>\_DoIPGetGidcallback, [\[SWS\\_DoIP\\_00051\]](#page-89-1)), if the configuration parameter DoIPVinGidMaster is set to true, the configuration parameter DoIPUseEIDas-GID is set to false and the parameter DoIPGID is not configured. If the function does

37 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

ter is set to true, the configuration reference DoIPUseEidAsGidRef is disabled.c

parameter DoIPUseMacAddressForIdentification is set to false.c

is set to true.c

<span id="page-36-0"></span>**[SWS\_DoIP\_00073]**

<span id="page-36-1"></span>**[SWS\_DoIP\_00074]**

<span id="page-36-2"></span>**[SWS\_DoIP\_00075]**

<span id="page-36-3"></span>**[SWS\_DoIP\_00077]**

<span id="page-36-4"></span>**[SWS\_DoIP\_00078]**

<span id="page-36-5"></span>**[SWS\_DoIP\_00079]**

GidRef.c

true.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

contain the configured DoIPLogicalAddress.c

not return E\_OK the GID shall consist of 6 Bytes according to the configured DoIPGID-

dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPGID value, if the configuration parameter DoIPVinGidMas-

dThe "GID" of a vehicle identification response/vehicle announcement message shall contain the value retrieved by the configured DoIPGetGID function, if the configuration parameter DoIPVinGidMaster is set to false and the parameter DoIPGID is not configured. If the function does not return E\_OK, the GID shall consist of 6 Bytes according

dThe "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x10 if any DoIPRoutingActivation with DoIPRoutingActivationNumber equal to 0xE0 is configured and the according RoutingActivation

dThe "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x00, if no DoIPRoutingActivation with DoIPRoutin-

dThe "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x00, if any DoIPRoutingActivation with DoIPRoutingActivationNumber equal to 0xE0 is configured and the according RoutingActivation

38 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

InvalidityPattern.c

<span id="page-37-0"></span>**[SWS\_DoIP\_00080]**

<span id="page-37-1"></span>**[SWS\_DoIP\_00081]**

<span id="page-37-2"></span>**[SWS\_DoIP\_00082]**

<span id="page-37-3"></span>**[SWS\_DoIP\_00083]**

<span id="page-37-4"></span>**[SWS\_DoIP\_00084]**

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

to the configured DoIPGIDInvalidityPattern.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

was not yet successfully performed.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

was successfully performed.c

gActivationNumber equal to 0xE0 is configured.c

ter is set to false and the parameter DoIPGID is configured.c

<span id="page-38-1"></span>**[SWS\_DoIP\_00086]**

<span id="page-38-2"></span>**[SWS\_DoIP\_00087]**

<span id="page-38-3"></span>**[SWS\_DoIP\_00088]**

<span id="page-38-4"></span>**[SWS\_DoIP\_00089]**

<span id="page-38-5"></span>**[SWS\_DoIP\_00291]**

<span id="page-38-0"></span>**[SWS\_DoIP\_00293]**

status" byte shall be 0x00.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

sponse/vehicle announcement message.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

the "VIN/GID status" byte shall be 0x10.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

the "VIN/GID status" byte shall be 0x00.c

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Upstream requirements:* [RS\\_Diag\\_00025](#page-15-2)

Connection, the message shall be discarded.c

dIf the configuration parameter DoIPUseVehicleIdentificationSyncStatus is set to true, the "VIN/GID status" byte shall be additionally added to the vehicle identification re-

dIf a valid VIN could be requested in [\[SWS\\_DoIP\\_00072\]](#page-35-1), the value of the "VIN/GID

dIf no valid VIN could be requested in [\[SWS\\_DoIP\\_00072\]](#page-35-1) and the vehicle GID synchronization was not yet successful as described in [\[SWS\\_DoIP\\_00076\]](#page-23-0), the value of

dIf no valid VIN could be requested in [\[SWS\\_DoIP\\_00072\]](#page-35-1) and the vehicle GID synchronization was already successful as described in [\[SWS\\_DoIP\\_00076\]](#page-23-0), the value of

dThe "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the 1 Byte value retrieved by a call to the configured DoIPFurtherActionByteCallback (if configured, for the signature see <User>\_DoIPGetFurtherActionByteCallback, [\[SWS\\_DoIP\\_00288\]](#page-90-2)). If the function returns E\_OK, the "Further action" byte shall be set to the retrieved value of Further-ActionByte. If the function returns E\_NOT\_OK, the "Further action" byte shall be set

according to [\[SWS\\_DoIP\\_00082\]](#page-37-2), [\[SWS\\_DoIP\\_00083\]](#page-37-3) or [\[SWS\\_DoIP\\_00084\]](#page-37-4).c

dIf a DoIP message with payload Type 0x0004 is received on a configured DoIPUdp-

39 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-39-0"></span>**7.3.2.3 Routing activation**

as described in Table [7.7:](#page-0-0)

Reserved and OEM specific data

<span id="page-39-1"></span>**[SWS\_DoIP\_00101]**

<span id="page-39-4"></span>**[SWS\_DoIP\_00117]**

<span id="page-39-2"></span>**[SWS\_DoIP\_00102]**

<span id="page-39-3"></span>**[SWS\_DoIP\_00106]**

message.c

connection,

External test equipment address information

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

matches a configured DoIPTesterSA.c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

<span id="page-39-5"></span>**7.3.2.3.1 Routing activation request (payload type 0x0005)**

Source address 0 2 Activation Type 2 1

Reserved by the ISO (0x00000000) 3 4 OEM specific 7 4

Item Position (Byte) Length (Byte)

The payload data structure of a routing activation request message shall be supported

**Table 7.7: Routing activation request message payload data**

dWhen the module receives a DoIP message with payload Type 0x0005 on a connection different than a configured DoIPTcpConnection, the module shall discard the DoIP

Note: That means that it is also not allowed to receive this payload type on a UDP

dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-31-1)) for Routing Activation Re-

dIf a routing activation request message is received with a valid DoIP header, the DoIP module shall process further to [\[SWS\\_DoIP\\_00103\]](#page-40-2), if the field "Source address"

dIf a routing activation request message is received with a valid "Source address" but the connection this Routing activation was received on is already Registered [Routing Active] to another source address, the DoIP module shall send a routing activation response message on the same connection the request was received on, with the

40 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

quest Message with payload type 0x0005 shall be either exactly 7 or 11.c

routing activation response code set to 0x02. Additionally, the socket connection shall

dIf a routing activation request message is received with a "Source address" that does not match a configured DoIPTesterSA, the routing activation response message shall be sent on the same connection as the received request with the routing activation response code 0x00. Additionally the socket connection shall be closed as defined in

dThe DoIP module shall always continue with processing as defined in [\[SWS\\_DoIP\\_00105\]](#page-40-0), either if the received "Source Address" is already registered to a connection as described in [\[SWS\\_DoIP\\_00002\]](#page-22-0) and it is the same socket connection this routing activation request was received on, or if the received "Source Address" is

dIf the received "Source Address" is already registered to another connection, belonging to the same DoIPInterface, an alive check request to this connection shall be triggered as described in [\[SWS\\_DoIP\\_00139\]](#page-44-1) and [\[SWS\\_DoIP\\_00140\]](#page-44-2) and it shall be waiting for the alive check response message or until the time configured in parameter DoIPAliveCheckResponseTimeout expired. If the alive check response was received within the configured time, the DoIP module shall send a routing activation response message with the activation response code set to 0x03. Additionally the socket connection shall be closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-23-2). If the "Source Address" is not already registered or the DoIPAliveCheckResponseTimeout expired without receiving an alive check response message the DoIP module shall continue

dIf the amount of registered connections is smaller than the configured DoIPMax-TesterConnections, the DoIP module shall proceed with the message as described in [\[SWS\\_DoIP\\_00108\]](#page-41-0) otherwise an alive check request shall be sent to all registered connections as described in [\[SWS\\_DoIP\\_00139\]](#page-44-1) and [\[SWS\\_DoIP\\_00140\]](#page-44-2). If none of the alive checks times out (i.e. all tester respond with a valid alive check response within the configured DoIPAliveCheckResponseTimeout) the DoIP module shall send a routing activation response message with the activation response code set to 0x01.

41 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

be closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-23-2).c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

not registered to a connection yet.c

*Upstream requirements:* [RS\\_Diag\\_00084,](#page-16-4) [RS\\_Diag\\_00083](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_00084,](#page-16-4) [RS\\_Diag\\_00083](#page-16-2)

<span id="page-40-3"></span>**[SWS\_DoIP\_00104]**

[\[SWS\\_DoIP\\_00058\]](#page-23-2).c

<span id="page-40-2"></span>**[SWS\_DoIP\_00103]**

<span id="page-40-0"></span>**[SWS\_DoIP\_00105]**

with [\[SWS\\_DoIP\\_00107\]](#page-40-1).c

<span id="page-40-1"></span>**[SWS\_DoIP\_00107]**

Additionally the socket connection shall be closed as defined in [\[SWS\\_DoIP\\_00058\]](#page-23-2). If at least one of them times out the DoIP module shall close the socket connection and

dIf the "Activation type" bytes matches the DoIPRoutingActivationNumber of one of the DoIPRoutingActivationRef of the "Source Address" (i.e. DoIPTester has a DoIPRoutingActivationRef configured which has the DoIPRoutingActivationNumber equal to "Acti-

dIf the "Activation type" bytes do not fulfill the [\[SWS\\_DoIP\\_00108\]](#page-41-0) requirement, the DoIP module shall send a routing activation response message with the activation response code set to 0x06. In this case the socket connection shall be closed as

dIf an DoIPRoutingActivationAuthenticationCallback is configured for the referenced DoIPRoutingActivation, the DoIP module shall call this callback (for the signature see <User>\_DoIPRoutingActivationAuthentication, [\[SWS\\_DoIP\\_00049\]](#page-88-3)). If the DoIPRoutingActivationAuthenticationReqLength is not configured to 0, the DoIP module shall handle additionally the first DoIPRoutingActivationAuthenticationReqLength

dIf the DoIPRoutingActivationAuthenticationCallback returns with E\_OK the routing activation authentication shall be considered as successful. If the DoIPRoutingActivationAuthenticationResLength is not set to 0 the first DoIPRoutingActivationAuthenticationResLength byte shall be attached in routing activation response message in the

dIf the DoIPRoutingActivationAuthenticationCallback returns DOIP\_E\_PENDING, the DoIP module shall trigger the callback at next DoIP\_MainFunction calls again until

42 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

vation type") the DoIP module shall proceed with [\[SWS\\_DoIP\\_00109\]](#page-41-1).c

continue as described in [\[SWS\\_DoIP\\_00108\]](#page-41-0).c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

bytes of the optional field "OEM specific".c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

field "OEM specific" as described in [\[SWS\\_DoIP\\_00120\]](#page-44-6).c

defined in [\[SWS\\_DoIP\\_00058\]](#page-23-2).c

<span id="page-41-0"></span>**[SWS\_DoIP\_00108]**

<span id="page-41-3"></span>**[SWS\_DoIP\_00160]**

<span id="page-41-1"></span>**[SWS\_DoIP\_00109]**

<span id="page-41-4"></span>**[SWS\_DoIP\_00161]**

<span id="page-41-2"></span>**[SWS\_DoIP\_00110]**

something else than DOIP\_E\_PENDING is returned. Additionally, the socket connection shall be considered as registered to this DoIPTesterSA without activating the routing. In this case, the connection is in ISO 13400 connection state "Registered[Pending

dIf the DoIPRoutingActivationAuthenticationCallback returns something else (e.g. E\_NOT\_OK) the DoIP module shall send a routing activation response message with the activation response code set to 0x04 and the socket connection shall be considered

dIf a DoIPRoutingActivationConfirmationCallback is configured for the referenced DoIPRoutingActivation, the DoIP module shall call this callback (for the signature see <User>\_DoIPRoutingActivationConfirmation, [\[SWS\\_DoIP\\_00048\]](#page-87-1)). If the DoIPRoutingActivationConfirmationReqLength is not configured to 0, the DoIP module shall handle additionally the last DoIPRoutingActivationConfirmationReqLength bytes of the optional field "OEM specific". If the Callback returns with E\_OK the routing activation confirmation shall be considered as successful and if the DoIPRoutingActivationConfirmationResLengthis not set to 0, the last DoIPRoutingActivationConfirmationResLength bytes shall be attached in routing activation response message in the field "OEM spe-

dIf the DoIPRoutingActivationConfirmationCallback returns DOIP\_E\_PENDING, the DoIP module shall send a routing activation response message once with the routing activation response code set to 0x11. In this case, the connection is in ISO 13400

dIf the DoIPRoutingActivationConfirmationCallback returns E\_NOT\_OK, the DoIP module shall send a routing activation response message with the activation response code set to 0x05 and the socket connection shall be closed as defined in

43 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

as registered to this DoIPTesterSA without activating the routing.c

for Authentication]".c

<span id="page-42-0"></span>**[SWS\_DoIP\_00111]**

<span id="page-42-1"></span>**[SWS\_DoIP\_00112]**

<span id="page-42-2"></span>**[SWS\_DoIP\_00114]**

<span id="page-42-3"></span>**[SWS\_DoIP\_00274]**

[\[SWS\\_DoIP\\_00058\]](#page-23-2).c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

cific" as described in [\[SWS\\_DoIP\\_00120\]](#page-44-6).c

connection state "Registered [Pending for Confirmation]".c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

<span id="page-43-0"></span>**[SWS\_DoIP\_00113]**

dress.c

c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

the routing for this routing activation.

"Registered [Routing Active]".

ported as described in Table [7.8:](#page-0-0)

External test equipment address information

Routing activation status information

Exceptions are:

dIf no response was sent because of the before mentioned checks, this DoIPRoutingActivation is confirmed, authorized and valid. A routing activation response message shall be sent with the activation response code set to 0x10 and the socket connection shall be considered as Registered [Routing Active] to this DoIPTesterSA and enable

Note: From now on the routing to the configured DoIPTargetAdressRef are activated and valid so the diagnostic request messages related to the specified DoIPTargetAdress received via this socket connection are routed to the respective target ad-

<span id="page-43-2"></span>**[SWS\_DoIP\_00330]** dThe DoIP module shall silently discard any message other than routing activation request message or messages required for authentication or confirmation received on a socket connection in any ISO 13400 connection state other than

• The protocol version or inverse protocol version check. If this check fails it shall

• Alive check response is valid in any ISO 13400 connection state "Registered".

The payload data structure of a routing activation response message shall be sup-

**Table 7.8: Routing activation response message payload data**

44 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

always be responded and handled according to [\[SWS\\_DoIP\\_00014\]](#page-30-2).

Generic header checks for this payload type shall be responded.

<span id="page-43-1"></span>**7.3.2.3.2 Routing activation response (payload type 0x0006)**

Item Position (Byte) Length (Byte)

Logical Address Tester 0 2

Logical address of DoIP entity 2 2 Routing activation response code 4 1 Reserved by ISO (0x00000000) 5 4 OEM specific 9 4

<span id="page-44-3"></span>**[SWS\_DoIP\_00116]**

<span id="page-44-4"></span>**[SWS\_DoIP\_00118]**

<span id="page-44-5"></span>**[SWS\_DoIP\_00119]**

<span id="page-44-6"></span>**[SWS\_DoIP\_00120]**

<span id="page-44-0"></span>**7.3.2.4 Alive check**

<span id="page-44-1"></span>**[SWS\_DoIP\_00139]**

<span id="page-44-2"></span>**[SWS\_DoIP\_00140]**

icalAddress.c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

be filled with the specified length data.c

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

[\[SWS\\_DoIP\\_00274\]](#page-42-3) and [\[SWS\\_DoIP\\_00113\]](#page-43-0).c

<span id="page-44-7"></span>**7.3.2.4.1 Alive check request (payload type 0x0007)**

but only the generic DoIP header and the payload type set 0x0007.c

activation request message was received from.c

dThe "Logical Address Tester" field shall be set to the Tester SA the according routing

dThe "Logical Address DoIP entity" shall be set to the configured parameter DoIPLog-

dThe "Routing activation response code shall be set according to the response conditions specified in [\[SWS\\_DoIP\\_00106\]](#page-39-3), [\[SWS\\_DoIP\\_00104\]](#page-40-3), [\[SWS\\_DoIP\\_00105\]](#page-40-0), [\[SWS\\_DoIP\\_00107\]](#page-40-1), [\[SWS\\_DoIP\\_00160\]](#page-41-3), [\[SWS\\_DoIP\\_00111\]](#page-42-0), [\[SWS\\_DoIP\\_00114\]](#page-42-2),

dIf the DoIPRoutingActivationAuthenticationResLength and/or DoIPRoutingActivation-ConfirmationResLength are used (different from zero), the "OEM specific" field shall

Note: see details of the RoutingActivation request and response structures in [7.3.2.3.](#page-39-0)

dIf the DoIP module needs to send a alive check request, it shall have no payload data

dAfter sending an alive check request the DoIP module shall wait the configured time DoIPAliveCheckResponseTimeout to receive a valid alive check response and

45 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[\[SWS\\_DoIP\\_00141\]](#page-45-2). If it does not receive an alive check response, the socket connection on which the alive check request was sent shall be reset as described in

The payload data structure of a alive check response message shall be supported as

**Table 7.9: Alive check response message payload data**

dIf an Alive check response is received on a socket connection which is in any ISO 13400 connection state "Registered" and the field "SourceAddress" matches the registered Source Address of this socket connection, then the DoIP module shall reset the

Note: The alive check response can always be sent (not only after an according re-

<span id="page-45-5"></span>**[SWS\_DoIP\_00332]** dIf an Alive check response is received on a socket connection which is in any ISO 13400 connection state "Registered" and the field "SourceAddress" does not match the registered Source Address of this socket connection, then the

<span id="page-45-4"></span>**7.3.2.5.1 Diagnostic power mode information request (payload type 0x4003)**

dWhen the module receives a DoIP message with payload Type 0x4003 on a connection different than a configured DoIPUdpConnection, the module shall discard the DoIP

46 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

quest): With this method the test equipment can reset the inactivity time.c

socket connection shall be closed as described in [\[SWS\\_DoIP\\_00058\]](#page-23-2).c

<span id="page-45-3"></span>**7.3.2.4.2 Alive check response (payload type 0x0008)**

Source address 0 2

Item Position (Byte) Length (Byte)

[\[SWS\\_DoIP\\_00358\]](#page-23-5).c

described in Table [7.9:](#page-0-0)

<span id="page-45-2"></span>**[SWS\_DoIP\_00141]**

general inactivity timer.

<span id="page-45-0"></span>**7.3.2.5 Node information**

*Upstream requirements:* [RS\\_Diag\\_00080](#page-16-5)

<span id="page-45-1"></span>**[SWS\_DoIP\_00090]**

message.c

External test equipment address information

*Upstream requirements:* [RS\\_Diag\\_00083](#page-16-2)

Note: This means also that it is not allowed to receive this payload type on a TCP

dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-31-1)) for diagnostic power mode

dAfter a valid Diagnostic power mode request message, the DoIP module shall send a Diagnostic Power mode information response message ([\[SWS\\_DoIP\\_00093\]](#page-46-2)) on the

<span id="page-46-3"></span>**7.3.2.5.2 Diagnostic power mode information response (payload type 0x4004)**

The payload data structure of a diagnostic power mode information response shall be

**Table 7.10: Diagnostic power mode information response message payload data**

dThe "Diagnostic Power Mode" byte of diagnostic power mode information response message contains the 1 Byte value retrieved by a call to the configured DoIPPowerModeCallback (for the signature see <User>DoIPGetPowerModeStatus, [\[SWS\\_DoIP\\_00047\]](#page-86-2)). If the function returns E\_OK, the "Diagnostic Power Mode" shall be set to the retrieved value of PowerStateReady, otherwise it shall be set to 0x00 to

47 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Item Position (Byte) Length (Byte)

Diagnostic power mode 0 1

information request message with payload type 0x4003 shall be exactly 0.c

connection.

<span id="page-46-0"></span>**[SWS\_DoIP\_00091]**

<span id="page-46-1"></span>**[SWS\_DoIP\_00092]**

Diagnostic Power Mode

<span id="page-46-2"></span>**[SWS\_DoIP\_00093]**

*Upstream requirements:* [RS\\_Diag\\_00080](#page-16-5)

*Upstream requirements:* [RS\\_Diag\\_00080](#page-16-5)

configured DoIPUdpConnection.c

supported as described in Table [7.10:](#page-0-0)

*Upstream requirements:* [RS\\_Diag\\_00080](#page-16-5)

indicate that the power mode is not ready.c

<span id="page-47-4"></span>**7.3.2.5.3 Diagnostic entity status request (payload type 0x4001)**

dWhen the module receives a DoIP message with payload Type 0x4001 on a connection different than a configured DoIPUdpConnection, the module shall discard the DoIP

Note: This means also that it is not allowed to receive this payload type on a TCP

dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-31-1)) for diagnostic entity status

dAfter a valid Diagnostic entity status request message, the DoIP module shall send a Diagnostic entity status response message on the configured DoIPUdpConnection.c

The payload data structure of a diagnostic entity status response message shall be

**Table 7.11: Diagnostic entity status response message payload data**

dThe "Node Type" byte of a diagnostic entity status response message shall contain the configured DoIPNodeType, whereas DOIP\_GATEWAY shall be represented by 0x00

48 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

request message with payload type 0x4001 shall be exactly 0.c

<span id="page-47-5"></span>**7.3.2.5.4 Diagnostic entity status response (payload type 0x4002)**

Item Position (Byte) Length (Byte)

Node Type 0 1 Max open sockets 1 1 Currently open socket 2 1 Max. data size 3 4

<span id="page-47-0"></span>**[SWS\_DoIP\_00094]**

<span id="page-47-1"></span>**[SWS\_DoIP\_00095]**

<span id="page-47-2"></span>**[SWS\_DoIP\_00096]**

DoIP Entity Status Response

<span id="page-47-3"></span>**[SWS\_DoIP\_00097]**

message.c

connection.

*Upstream requirements:* [RS\\_Diag\\_00082](#page-16-6)

*Upstream requirements:* [RS\\_Diag\\_00082](#page-16-6)

*Upstream requirements:* [RS\\_Diag\\_00082](#page-16-6)

supported as described in Table [7.11:](#page-0-0)

*Upstream requirements:* [RS\\_Diag\\_00082](#page-16-6)

and DOIP\_NODE shall be represented by 0x01.c

<span id="page-48-1"></span>**[SWS\_DoIP\_00098]**

<span id="page-48-2"></span>**[SWS\_DoIP\_00099]**

[\[SWS\\_DoIP\\_00002\]](#page-22-0).c

<span id="page-48-3"></span>**[SWS\_DoIP\_00100]**

data size" field.c

in Table [7.12:](#page-0-0)

Logical address information

Diagnostic message data

standard.c

*Upstream requirements:* [RS\\_Diag\\_00082](#page-16-6)

*Upstream requirements:* [RS\\_Diag\\_00082](#page-16-6)

*Upstream requirements:* [RS\\_Diag\\_00082](#page-16-6)

<span id="page-48-0"></span>**7.3.2.6 Diagnostic Message**

internal ECU or sent out to the target network.

dThe "Max open sockets" byte of a diagnostic entity status response message shall contain the configured DoIPMaxTesterConnections. This parameter represents the maximum number of concurrent TCP\_DATA sockets allowed with this DoIP entity, excluding the reserve socket required for socket handling as defined in the ISO 13400-2

dThe "Currently open sockets" byte of a diagnostic entity status response message shall contain the currently active connections, based on the information described in

dThe "Max data size" bytes are only supported if the configuration parameter DoIPEntityStatusMaxByteFieldUse is set to TRUE. In this case, the diagnostic entity status response message shall contain the configured DoIPMaxRequestBytes in the "Max

For enhanced diagnostic as well as for emissions related diagnostic communication, the DoIP module uses the same diagnostic message structure and payload types. Additionally it provides an acknowledge mechanism to provide early feedback to the tester wether the diagnostic message was received and successfully received for the

<span id="page-48-4"></span>**7.3.2.6.1 Diagnostic message (for request and response) (payload type 0x8001)**

The payload data structure of a diagnostic message shall be supported as described

**Table 7.12: Diagnostic message payload data**

49 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

User data 4 ...

<span id="page-49-0"></span>**[SWS\_DoIP\_00121]**

<span id="page-49-1"></span>**[SWS\_DoIP\_00122]**

<span id="page-49-2"></span>**[SWS\_DoIP\_00123]**

<span id="page-49-3"></span>**[SWS\_DoIP\_00124]**

<span id="page-49-4"></span>**[SWS\_DoIP\_00125]**

shall be discarded.c

carded.c

message.c

connection.

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

described in [\[SWS\\_DoIP\\_00058\]](#page-23-2).c

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

payload type 0x8001 shall be at least 5 byte.c

dWhen the module receives a DoIP message with payload Type 0x8001 on a connection different than a configured DoIPTcpConnection, the module shall discard the DoIP

Note: This means also that it is not allowed to receive this payload type on a UDP

dThe expected payload length (see [\[SWS\\_DoIP\\_00019\]](#page-31-1)) for diagnostic messages with

dIf a diagnostic message on a socket connection arrived, which is in the state Registered [Routing Active], and the "Source Address" does not match, a negative acknowledge set to 0x02 shall be sent. Additionally, the socket connection shall be closed as

dIf the DoIP module receives a diagnostic message with a "Target Addess" (equals DoIPTargetAddressValue) which is not connected via DoIPRoutingActivationRef and DoIPTargetddressRef to the received valid DoIPTesterSA, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x03. Additionally the message shall be dis-

dIf the DoIP module receives a diagnostic message with the payload data length in the DoIP header is set to a value bigger than DoIPMaxRequestBytes-4, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x04. Additionally the message

50 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Note: see details of the negative acknowledge message in [7.3.2.6.3.](#page-52-3)

<span id="page-50-0"></span>**[SWS\_DoIP\_00126]**

<span id="page-50-1"></span>**[SWS\_DoIP\_00127]**

shall be discarded.c

<span id="page-50-2"></span>**[SWS\_DoIP\_00128]**

<span id="page-50-3"></span>**[SWS\_DoIP\_00129]**

message.c

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

identify the start of the next frame.c

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

bination as configured in DoIPChannelc

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

cation described in chapter [7.5.1](#page-55-1)

message shall be discarded.c

dIf the DoIP module receives a diagnostic message and [\[SWS\\_DoIP\\_00125\]](#page-49-4) does not apply but the current buffer size is not sufficient to receive the message, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x05. Additionally the

Note: This means that the PduR\_DoIPTpStartOfReception is not accepting the buffer.

dIf the DoIP module receives a diagnostic message and the according "TargetAddress" was not activated by routing activation as described in [\[SWS\\_DoIP\\_00113\]](#page-43-0), the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x06. Additionally the message

<span id="page-50-4"></span>**[SWS\_DoIP\_00331]** dDiagnostic messages shall only be evaluated in the ISO 13400 connection state "Registered [Routing Active]". If a DoIP message of payload type "Diagnostic Message" is received on a TCP\_DATA socket connection which is not in the ISO 13400 connection state "Registered [Routing Active]", the DoIP message shall be silently discarded as soon as the payload type is evaluated. No further checks shall be performed on followed messages fields. Only the payload length shall be used to

dIf no negative acknowledge was sent the DoIP module shall evaluate the message and forward the content (i.e. all UDS Data, not the TargetAddress and SourceAddress) to the DoIPPduRRxPdu connected to the received TargetAddress/SourceAddress com-

Note: For how to proceed with the communication please refer to the TCP communi-

dIf the PduR accepted all Data, the DoIP module shall send a diagnostic acknowledge

51 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-51-0"></span>**[SWS\_DoIP\_00130]**

<span id="page-51-1"></span>**[SWS\_DoIP\_00131]**

<span id="page-51-2"></span>**[SWS\_DoIP\_00173]**

SoAd to PduR and back.

as described in Table [7.13:](#page-0-0)

Logical address information

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

the "TargetAddress" set to the DoIPTesterSA.c

nostic payload data which shall not be modified by DoIP.c

dThe DoIP module will get a diagnostic response message (i.e DoIP\_TpTransmit or DoIP\_IfTransmit is called with DoIPPduRTxPdu which matches to the DoIPPduRRx-Pdu that handled the data to the PduR) via the upper layer connection to the PduR, so it has to monitor whether the socket connection the request was received on is still established. If the socket connection has been closed, the response shall be discarded

dIf the DoIP module is called with DoIPPduRTxPdu in the DoIP\_TpTransmit or DoIP\_IfTransmit as described in [\[SWS\\_DoIP\\_00130\]](#page-51-0) and the according socket connection has not been closed since the reception of the according diagnostic message, the DoIP module shall prepare a diagnostic message via the according socket connection with the "SourceAddress" set to the DoIPTargetAddressValue of the request and

dThe field "User data" of the [\[SWS\\_DoIP\\_00131\]](#page-51-1) message contains the actual diag-

Note: The reception and transmission of diagnostic payload data is described more in detail in chapter [7.5,](#page-55-0) the diagnostic communication related part of this specification

Note: Because of enhanced diagnostic and emissions related diagnostic communication behavior, several responses to the tester could be sent out before the final response is sent. The DoIP module is not evaluating the content or the amount of responses or requests to the target address. It is just routing the diagnostic data from

The payload data structure of a diagnostic acknowledge message shall be supported

5

52 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-51-3"></span>**7.3.2.6.2 Diagnostic acknowledge message (payload type 0x8002)**

Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

and the DoIP shall return with E\_NOT\_OK in the return value.c

4

**Table 7.13: Diagnostic acknowledge message payload data**

dIf the DoIP module needs to send a diagnostic acknowledge message the "Source Address" shall be set to the according "TargetAddress" of the received message.c

dIf the DoIP module needs to send a diagnostic acknowledge message the "Target Address" shall be set to the according "SourceAddress" of the received message.c

dIf the DoIP module needs to send a diagnostic acknowledge message the field "previous diag message" shall be filled with the number of bytes of the original request message as configured in the parameter DoIPNumByteDiagAckNack for the DoIPTester

<span id="page-52-3"></span>**7.3.2.6.3 Diagnostic negative acknowledge message (payload type 0x8003)**

Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

Previous diagnostic message 5 ...

The payload data structure of a diagnostic negative acknowledge message shall be

4 1

**Table 7.14: Diagnostic negative acknowledge payload data**

53 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

ACK code (0x00) 4 1 Previous diagnostic message 5 ...

Diagnostic message acknowledge information

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

supported as described in Table [7.14:](#page-0-0)

Diagnostic message acknowledge information

the request was received on.c

<span id="page-52-0"></span>**[SWS\_DoIP\_00132]**

<span id="page-52-1"></span>**[SWS\_DoIP\_00133]**

<span id="page-52-2"></span>**[SWS\_DoIP\_00134]**

Logical address information

Diagnostic message negative

acknowledge code

<span id="page-53-2"></span>**[SWS\_DoIP\_00135]**

<span id="page-53-3"></span>**[SWS\_DoIP\_00136]**

<span id="page-53-4"></span>**[SWS\_DoIP\_00137]**

<span id="page-53-5"></span>**[SWS\_DoIP\_00138]**

this chapter.

ing.c

<span id="page-53-1"></span>**[SWS\_DoIP\_00197]**

sage.c

sage.c

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

*Upstream requirements:* [RS\\_Diag\\_00027](#page-16-7)

DoIPTester the request was received on.c

<span id="page-53-0"></span>**7.4 UDP communication**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

dIf the DoIP module needs to send a diagnostic negative acknowledge message the "Source Address" shall be set to the according "TargetAddress" of the received mes-

dIf the DoIP module needs to send a diagnostic negative acknowledge message the "Target Address" shall be set to the according "SourceAddress" of the received mes-

dIf the DoIP module needs to send a diagnostic negative acknowledge message, the "Diagnostic message negative acknowledge code" shall be set to the value specified by the specification item that is triggering the diagnostic negative acknowledge message.c

dIf the DoIP module needs to send a diagnostic negative acknowledge message the field "previous diag message" shall be filled with the configured number of the original request message as configured in the parameter DoIPNumByteDiagAckNack for the

DoIP messages that are communicated via UDP connection are communicated on the SoAd Interface APIs. So all messages which are received via UDP as described in Table [7.2](#page-0-0) and sent via UDP as described in Table [7.3](#page-0-0) shall be treated as described in

dIf the SoAd calls the DoIP module via the Interface DoIP\_SoAdIfRxIndication, the DoIP module shall copy the message into the internal UDP buffer for further process-

54 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Note: Further processing depends on the header information and on the payload type. For details refer to chapter [7.3.2.](#page-29-0) Which messages are expected to be received on

dIf the DoIP module shall send a DoIP message via UDP it shall call the SoAd\_IfTransmit with the TxPduId set to the SoAd internal TxPduId that is retrieved via the according configured DoIPSoAdUdpTxPduRef, the PduInfoPtr shall contain the length of the message and the pointer to the to be transmitted message buffer and

Note: The events that lead to the sending of UDP DoIP messages are described in the rest of the specification. Which DoIP message shall use UDP connection is described

**[SWS\_DoIP\_00199]** dIf the SoAd calls the DoIP module via the Interface DoIP\_SoAdIfTxConfirmation, the DoIP module shall release the buffer which is related

**[SWS\_DoIP\_00286]** dDoIP module shall consider the announcement successful and process DoIPVehicleAnnouncementCount if the SoAd calls the DoIP module via the interface DoIP\_SoAdIfTxConfirmation with Result set to E\_OK for the announcement related SoAd\_IfTransmit() call i.e. if E\_NOT\_OK is returned for the last announcement

**[SWS\_DoIP\_00276]** dIf DoIP receives more UDP requests on a connection than the configured amount of DoIPMaxUDPRequestPerConnection, only DoIPMaxUDPRequestPerConnection requests (including the request that has just been accepted) shall be processed and responded. DoIP shall silently discard the request messages that

**[SWS\_DoIP\_00310]** dIf a UDP message contains more than one DoIP requests, DoIP shall process and respond to the first DoIP request and discard the remaining re-

55 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Note: Tester will detect discarded UDP requests via timeout handling.

Note: Tester will detect discarded UDP requests via timeout handling.

UDP connection is described in Table [7.2.](#page-0-0)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

additionally the buffer shall be locked.c

message, it will not be considered an announcement.c

<span id="page-54-0"></span>**[SWS\_DoIP\_00198]**

in Table [7.3.](#page-0-0)

to the received TxPduId.c

cannot be processed.c

quests.c

<span id="page-55-0"></span>**7.5 TCP communication**

<span id="page-55-1"></span>**7.5.1 Reception of a TCP DoIP message**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

after copying and return BUFREQ\_OK.c

chapter.

<span id="page-55-2"></span>**[SWS\_DoIP\_00207]**

and return BUFREQ\_OK.c

DoIP\_SoAdTpCopyRxData.

<span id="page-55-3"></span>**[SWS\_DoIP\_00208]**

<span id="page-55-4"></span>**[SWS\_DoIP\_00209]**

[7.3.1\)](#page-26-1).

DoIP messages that are communicated via TCP connection are communicated on the SoAd Tp APIs. So all messages which are received via TCP as described in Table [7.2](#page-0-0) and sent via TCP as described in Table [7.3](#page-0-0) shall be treated as described in this

dIf the function DoIP\_SoAdTpStartOfReception is called with TpSduLength set to 0, the DoIP module shall fill in the bufferSizePtr the available buffer size in the DoIP for the reception of the TCP message, lock the according buffer for other TCP connections

Note: The API will be called from SoAd only once per TCP connection, directly when the socket is connected. All the data will be transferred to DoIP via the API

dIf the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength set to 0 the DoIP module shall return in the parameter bufferSizePtr the length to the maximum necessary bytes to

Note: The DoIP module knows internal when a new DoIP message is started because of the DoIP protocol payload length information (see chapter Generic DoIP header

dIf the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength is not set to 0 and the DoIP TCP buffer is big enough to copy all the data, the DoIP module shall copy the received data to the internal TCP buffer, return the parameter bufferSizePtr set to the available buffer

56 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

evaluate the DoIP relevant data for routing of diagnostic data.c

<span id="page-56-0"></span>**[SWS\_DoIP\_00210]**

BUFREQ\_E\_NOT\_OK.c

<span id="page-56-2"></span>**[SWS\_DoIP\_00214]**

<span id="page-56-1"></span>**[SWS\_DoIP\_00212]**

from DoIP Header.c

tainer DoIPChannel.

<span id="page-56-3"></span>**[SWS\_DoIP\_00260]**

stream.

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

dIf the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength is not set to 0 and the DoIP TCP buffer is not big enough to copy all the data, the DoIP module shall return

dIf the DoIP module has received sufficient data to evaluate the DoIP header and the payload type is not diagnostic message the DoIP shall copy all data of this DoIP message to the internal DoIP TCP buffer, lock the according buffer for other TCP con-

Note: The length of the DoIP message is encoded in the DoIP header. It has to be considered that after the first DoIP message, there can be more in one single TCP

dIf the DoIP module has received sufficient data to evaluate the DoIP header, the payload type is diagnostic message and the Routing was already activated for the SourceAddress/TargetAddress combination on this DoIPInterface, the DoIP module shall call the PduR\_DoIPTpStartOfReception with the according id set to the DoIP-PduRRxPduId matching the SourceAddress/TargetAddress combination of the diagnostic message on this DoIPInterface, set the info.SduLength to the already received diagnostic data, set the info->SduDataPtr to the buffer containing the received diagnostic data and set the TpSduLength to the total size of the diagnostic message extracted

Note: For the SourceAddress/TargetAddress combinations refer to configuration con-

dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_OK the reception was accepted and the DoIP module shall forward already received data of the diagnostic message to

57 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

the upper layer by subsequent calls to PduR\_DoIPTpCopyRxData.c

nections and process the DoIP message as described in [\[SWS\\_DoIP\\_00219\]](#page-58-2).c

<span id="page-57-2"></span>**[SWS\_DoIP\_00218]**

<span id="page-57-4"></span>**[SWS\_DoIP\_00259]**

<span id="page-57-3"></span>**[SWS\_DoIP\_00253]**

with E\_NOT\_OK.c

<span id="page-57-0"></span>**[SWS\_DoIP\_00216]**

DoIP message.c

<span id="page-57-5"></span>**[SWS\_DoIP\_00311]**

<span id="page-57-1"></span>**[SWS\_DoIP\_00217]**

message.c

E\_NOT\_OK.c

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

before the next DoIP header.c

dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_OK the reception was accepted and the DoIP shall forward all subsequent calls to DoIP\_SoAdTpCopyRxData directly

dAt the end of the copy procedure via PduR\_DoIPTpCopyRxData to PduR, the DoIP module has to modify the available buffer size pointer returned to SoAd in order to stop

dIf the buffer size reported by PduR\_DoIPTpStartOfReception does not suffice for already received data, DoIP shall abort the reception and call PduR\_DoIPTpRxIndication

dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_E\_NOT\_OK, the DoIP module shall send a diagnostic negative acknowledge message with the diagnostic message negative acknowledge code set to 0x08 and discard all the TCP data until the next

Note: PduR\_DoIPTpRxIndication() will not be called when

dIf PduR\_DoIPTpStartOfReception returns BUFREQ\_E\_OVFL, the DoIP module shall send a diagnostic negative acknowledge message with the diagnostic message negative acknowledge code set to 0x05 and discard all the TCP data until the next DoIP

dIf PduR\_DoIPTpCopyRxData returns BUFREQ\_E\_NOT\_OK, the DoIP module shall discard all the TCP data until the next DoIP message and call the PduR\_DoIPTpRxIndication with the according PduId and the result set to

58 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

PduR\_DoIPStartOfReception() does not return BUFREQ\_OK.

to PduR\_DoIPTpCopyRxData until all diagnostic data was handed to the PduR.c

<span id="page-58-4"></span>**[SWS\_DoIP\_00221]**

<span id="page-58-2"></span>**[SWS\_DoIP\_00219]**

<span id="page-58-1"></span>**[SWS\_DoIP\_00200]**

<span id="page-58-3"></span>**[SWS\_DoIP\_00220]**

closed.

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

according chapters in this specification.

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

a reception for diagnostic message is currently ongoing.c

retrieved via the according configured DoIPSoAdTcpRxPduRef.c

<span id="page-58-0"></span>**7.5.2 Transmission of a TCP DoIP message**

the data to be transmitted and lock the buffer to send.c

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

with the according PduId and the result set to E\_OK.c

dIf all diagnostic data was successfully forwarded to the PduR (see [\[SWS\\_DoIP\\_00216\]](#page-57-0)) the DoIP module shall call the PduR\_DoIPTpRxIndication

dIf the DoIP module has received with the DoIP\_SoAdTpCopyRxData operations enough data to evaluate the DoIP header and the payload type is not diagnostic message (see [\[SWS\\_DoIP\\_00214\]](#page-56-2)), the DoIP module shall receive via subsequent calls to

Note: The possible DoIP messages on TCP are described in Table [7.2](#page-0-0) and in the

dIf the function DoIP\_SoAdTpRxIndication is called the DoIP module shall release all data connected to the reception and forward the result to PduR\_DoIPTpRxIndication if

Note: The function DoIP\_SoAdTpRxIndication is only called once when the socket is

**[SWS\_DoIP\_00258]** dIf the DoIP module is called with DoIP\_TpCancelReceive, the DoIP module shall call the SoAd\_TpCancelReceive function with the RxPduId that is

dIf the DoIP module needs to send a DoIP message that is not a diagnostic message on the TCP connection, the DoIP shall call the SoAd\_TpTransmit with the TxPduId containing the Id of the according socket, the PduInfoPtr.SduLength set to the size of

59 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

DoIP\_SoAdTpCopyRxData all data for the DoIP message and process it.c

Note: If the call to SoAd\_TpTransmit returns E\_OK the DoIP module shall consider that the data will be transmitted by subsequent calls to the DoIP\_SoAdTpCopyTxData.

dIf the call to SoAd\_TpTransmit returns E\_NOT\_OK the DoIP module shall discard the

dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit, with a valid id and the info.SduLength is set to 0 the DoIP shall return BUFREQ\_OK and set the parameter availableDataPtr to the total available data

dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit, with a valid id and the info.SduLength is not set to 0, the DoIP module shall copy the bytes specified in the info.SduLength to the info->SduDataPtr, return BUFREQ\_OK and set the parameter availableDataPtr to the total available data

dIf the function DoIP\_SoAdTpTxConfirmation is called the DoIP module shall release

dIf the function DoIP\_TpTransmit or DoIP\_IfTransmit is called and the data package is allowed to be sent according to the current DoIP protocol related information, the DoIP

1.) If the connection to the SoAd is idle, the DoIP shall call the SoAd\_TpTransmit

2.) If the connection to the SoAd is not idle, the DoIP shall store the transmission request and call SoAd\_TpTransmit according to [\[SWS\\_DoIP\\_00284\]](#page-60-4) as soon as the

60 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-59-0"></span>**[SWS\_DoIP\_00223]**

<span id="page-59-1"></span>**[SWS\_DoIP\_00224]**

<span id="page-59-2"></span>**[SWS\_DoIP\_00225]**

<span id="page-59-3"></span>**[SWS\_DoIP\_00229]**

<span id="page-59-4"></span>**[SWS\_DoIP\_00230]**

the buffer related to the id.c

module shall return E\_OK.

connection is idle again.c

DoIP message.c

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

function according to [\[SWS\\_DoIP\\_00284\]](#page-60-4).

size of the current DoIP message to be transmitted.c

size of the current DoIP message after the copy process.c

<span id="page-60-4"></span>**[SWS\_DoIP\_00284]**

<span id="page-60-0"></span>**[SWS\_DoIP\_00226]**

<span id="page-60-3"></span>**[SWS\_DoIP\_00279]**

<span id="page-60-1"></span>**[SWS\_DoIP\_00228]**

<span id="page-60-2"></span>**[SWS\_DoIP\_00231]**

to be transmitted.c

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

calls to the DoIP\_SoAdTpCopyTxData.

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

module shall return E\_NOT\_OK.c

dTo transmit a DoIP diagnostic message the DoIP shall assemble the DoIP header considering the information of the handed PduInfoPtr.SduLength and call SoAd\_TpTransmit with the TxPduId set to the according PduId of the socket connection and the PduInfoPtr.SduLength set to the sum of the following lengths: DoIP header (8 Byte), the DoIP diagnostic message specific data (4 Byte) and received length of the

dIf the function DoIP\_TpTransmit or DoIP\_IfTransmit is called and the data package is not allowed according to the current DoIP protocol related information, the DoIP

dIf the DoIPPduType of a DoIPPduRTxPdu is DOIP\_IFPDU, the content of the PDU provided by DoIP\_IfTransmit shall be stored completely in the DoIP internal buffer. If

Note: If the function SoAd\_TpTransmit returns for the use case "diagnostic message" E\_OK, the DoIP module shall consider that the data will be transmitted by subsequent

dIf the call to SoAd\_TpTransmit returns for the use case "diagnostic message" E\_NOT\_OK the DoIP module shall discard the DoIP message and, in case the DoIPPduType of the corresponding DoIPPduRTxPdu is DOIP\_TPPDU, call the

dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit for the use case "diagnostic message", with a valid id and the info.SduLength is set to 0 the DoIP shall return BUFREQ\_OK and set the parameter availableDataPtr to the total available data size of the current buffered DoIP message

61 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

call to DoIP\_TpTransmit or DoIP\_IfTransmit (PduInfoPtr.SduLength).c

the buffer is too small, E\_NOT\_OK shall be returned immediately.c

PduR\_DoIPTpTxConfirmation with result set to E\_NOT\_OK.c

Note: This means that only the length for the created DoIP header and the diagnostic

dIf the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit for the use case "diagnostic message" with a valid id and the info.SduLength is not set to 0, the DoIP module shall copy the bytes specified in the info.SduLength to the info->SduDataPtr. If the requested bytes are more than in the DoIP internal buffer, the DoIP shall call the PduR\_DoIPTpCopyTxData with the info.SduLength set to the remaining requested data bytes and the info-> SduDataPtr

dIf the call to PduR\_DoIPTpCopyTxData returns BUFREQ\_OK or all the requested data was part of the DoIP internal buffer, the DoIP module shall return BUFREQ\_OK and set the parameter availableDataPtr to the remaining data size of the DoIP header and diagnostic SourceAddress/TargetAddress if they have not been copied completely

dIf the DoIP module has copied via subsequent calls to DoIP\_SoAdTpCopyTxData for the use case "diagnostic message" all information stored in the DoIP internal buffer, the DoIP module shall forward all subsequent calls to DoIP\_SoAdTpCopyTxData/DoIP\_SoAdTpTxConfirmation for this transmission directly to the PduR using PduR\_DoIPTpCopyTxData/PduR\_DoIPTpTxConfirmation in case the DoIPPduRTxPdu is DOIP\_TPPDU and PduR\_DoIPIfTxConfirmation

dIf the DoIP module is called with DoIP\_TpCancelTransmit or DoIP\_IfCancelTransmit, the DoIP module shall call the SoAd\_TpCancelTransmit function of the according

62 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

SourceAddress/TargetAddress is returned and not the total data length.

set to the position where the PduR shall continue to copy the data.c

or to the remaining data size returned from PduR\_DoIPTpCopyTxData.c

otherwise, and release the internal buffer for this transmission.c

<span id="page-61-0"></span>**[SWS\_DoIP\_00232]**

<span id="page-61-2"></span>**[SWS\_DoIP\_00254]**

<span id="page-61-1"></span>**[SWS\_DoIP\_00233]**

<span id="page-61-3"></span>**[SWS\_DoIP\_00257]**

SoAdTxPduId.c

)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

<span id="page-62-0"></span>**7.6 Error classification**

<span id="page-62-1"></span>**7.6.1 Development Errors**

Wrong Lower Layer (SoAd) or Upper Layer (Pdu

Router) Id received

<span id="page-62-2"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

<span id="page-62-3"></span>**7.6.3 Production Errors**

There are no production errors.

<span id="page-62-4"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

c

<span id="page-62-5"></span>**[SWS\_DoIP\_00148] Definiton of development errors in module DoIP** d

*Type of error Related error code Error value* API service call without module initialization DOIP\_E\_UNINIT 0x01 NULL-Pointer on any API call DOIP\_E\_PARAM\_POINTER 0x02

API call with invalid Parameter DOIP\_E\_INVALID\_PARAMETER 0x04 DoIP Init service call failure DOIP\_E\_INIT\_FAILED 0x05

63 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

DOIP\_E\_INVALID\_PDU\_SDU\_ID 0x03

<span id="page-63-0"></span>**8 API specification**

The follwing types shall be imported by the DoIP module from the modules given:

<span id="page-63-3"></span>**[SWS\_DoIP\_00020] Definition of imported datatypes of module DoIP** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

SoAd.h SoAd\_SoConModeType

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType

The following types are contained in the Rte\_DoIP\_Type.h header file, which is gener-

<span id="page-63-4"></span>**[SWS\_DoIP\_00266] Definition of ImplementationDataType DoIP\_PowerStateType**

0x03-0xFF 0x03-0xFF Reserved

64 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Description* Used for handling of the PowerMode in DoIP entity status requests

<span id="page-63-2"></span>DOIP\_NOT\_READY 0x00 DoIP Power Mode "not ready" DOIP\_READY 0x01 DoIP Power Mode "ready"

DOIP\_NOT\_SUPPORTED 0x02 DoIP Power Mode "not supported"

Std\_Types.h Std\_VersionInfoType TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_SockAddrType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

*Module Header File Imported Type*

SoAd SoAd.h SoAd\_SoConIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-63-1"></span>**8.1 Imported types**

ated by the RTE generator:

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_DoIP\_Type.h

*Name* DoIP\_PowerStateType

Comtype

TcpIp

c

d

c

*Range*

<span id="page-64-4"></span>**[SWS\_DoIP\_00267] Definition of ImplementationDataType AuthenticationReq**

<span id="page-64-1"></span><span id="page-64-0"></span>AuthenticationCallback.DoIPRoutingActivationAuthenticationReqLength)} Elements

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-NAME)}

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivationAuthentication Callback.DoIPRoutingActivationAuthenticationResLength)} Elements

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

<span id="page-64-5"></span>**[SWS\_DoIP\_00268] Definition of ImplementationDataType AuthenticationRes**

<span id="page-64-6"></span>**[SWS\_DoIP\_00269] Definition of ImplementationDataType ConfirmationReqData**

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback.Do

<span id="page-64-7"></span>**[SWS\_DoIP\_00270] Definition of ImplementationDataType ConfirmationResData**

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback.Do

<span id="page-64-3"></span>5

65 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

IPRoutingActivationConfirmationResLength)} Elements

<span id="page-64-2"></span>IPRoutingActivationConfirmationReqLength)} Elements

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

**DataType\_{Name}** d

*Description* –

**DataType\_{Name}** d

*Description* –

**Type\_{Name}** d

*Description* –

**Type\_{Name}** d

*Available via* Rte\_DoIP\_Type.h

*Available via* Rte\_DoIP\_Type.h

c

c

c

*Available via* Rte\_DoIP\_Type.h

*Name* AuthenticationReqDataType\_{Name}

*Name* AuthenticationResDataType\_{Name}

*Name* ConfirmationReqDataType\_{Name}

*Name* ConfirmationResDataType\_{Name}

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

OEM-specific use

4

<span id="page-65-2"></span>**[SWS\_DoIP\_00287] Definition of ImplementationDataType DoIP\_FurtherAction**

*Range* 0x11..0xFF – Available for additional

**[SWS\_DoIP\_00272]** dThe value of DOIP\_E\_PENDING shall be 0x10.c

<span id="page-65-5"></span>**[SWS\_DoIP\_00025] Definition of datatype DoIP\_ConfigType** d

<span id="page-65-3"></span>Implementation specific *Type* –

The following Data Types shall be used for the functions defined in this specification.

specific 5

66 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Comment* The content of the configuration data structure is implementation

*Description* Used to get the OEM specific Further Action Byte for the DoIP vehicle identification response/

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

*Description* –

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_DoIP\_Type.h

<span id="page-65-0"></span>**8.2 Type definitions**

<span id="page-65-1"></span>**8.2.1 DoIP\_ConfigType**

*Kind* Structure

*Elements*

*Name* DoIP\_ConfigType

c

d

c

**ByteType**

*Available via* Rte\_DoIP\_Type.h

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Name* DoIP\_FurtherActionByteType

<span id="page-65-4"></span>vehicle announcement.

4

This chapter contains a list of functions provided to upper layer modules.

<span id="page-66-2"></span>**[SWS\_DoIP\_00022] Definition of API function DoIP\_TpTransmit**

*Description* Configuration data structure of the DoIP module

*Available via* DoIP.h

<span id="page-66-0"></span>**8.3 Function definitions**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Syntax* Std\_ReturnType DoIP\_TpTransmit (

)

*Description* Requests transmission of a PDU.

shall raise the development error DOIP\_E\_UNINIT.c

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

**[SWS\_DoIP\_00162]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00163]** dIf development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPPduRTxPduId. If the check fails the

67 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Service Name* DoIP\_TpTransmit

<span id="page-66-1"></span>**8.3.1 DoIP\_TpTransmit**

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

*Sync/Async* Synchronous

c

d

c

**[SWS\_DoIP\_00164]** dIf development error detection is enabled: The function shall check if the PduInfoPtr is not a NULL\_PTR. If the check fails the function shall raise

<span id="page-67-1"></span>**[SWS\_DoIP\_00023] Definition of API function DoIP\_TpCancelTransmit**

the development error DOIP\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType DoIP\_TpCancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the

destination module.

module. The call of this API to cancel an ongoing transmission will close the used TCP

module. *Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

**[SWS\_DoIP\_00166]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00167]** dIf development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPPduRTxPduId. If the check fails the

68 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

E\_NOT\_OK: Cancellation was rejected by the destination

<span id="page-67-0"></span>**8.3.2 DoIP\_TpCancelTransmit**

d

c

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_TpCancelTransmit

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

*Sync/Async* Synchronous

)

*Parameters (in)* TxPduId –

connection.

shall raise the development error DOIP\_E\_UNINIT.c

<span id="page-68-0"></span>**8.3.3 DoIP\_TpCancelReceive**

d

c

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_TpCancelReceive

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType DoIP\_TpCancelReceive ( PduIdType RxPduId

shall raise the development error DOIP\_E\_UNINIT.c

<span id="page-68-1"></span>**[SWS\_DoIP\_00024] Definition of API function DoIP\_TpCancelReceive**

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the

destination module.

module. The call of this API to cancel an ongoing reception will close the used TCP connection.

module. *Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

**[SWS\_DoIP\_00169]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00170]** dIf development error detection is enabled: The function shall check if the RxPduId matches a configured DoIPPduRRxPduId. If the check fails the

69 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

E\_NOT\_OK: Cancellation was rejected by the destination

<span id="page-69-0"></span>**8.3.4 DoIP\_IfTransmit**

d

c

d

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Syntax* Std\_ReturnType DoIP\_IfTransmit (

)

*Description* Requests transmission of a PDU.

*Service Name* DoIP\_IfTransmit

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP.h

<span id="page-69-1"></span>**8.3.5 DoIP\_IfCancelTransmit**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_IfCancelTransmit

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType DoIP\_IfCancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

5

70 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Sync/Async* Synchronous

<span id="page-69-2"></span>**[SWS\_DoIP\_00277] Definition of API function DoIP\_IfTransmit**

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-69-3"></span>**[SWS\_DoIP\_00278] Definition of API function DoIP\_IfCancelTransmit**

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: Cancellation was rejected by the destination module.

4 *Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

module.

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Syntax* void DoIP\_Init (

)

*Service Name* DoIP\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

<span id="page-70-1"></span>**8.3.7 DoIP\_GetVersionInfo**

*Service Name* DoIP\_GetVersionInfo

*Service ID [hex]* 0x00

*Syntax* void DoIP\_GetVersionInfo (

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-70-2"></span>**[SWS\_DoIP\_00026] Definition of API function DoIP\_Init**

IP module is operational.

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-17-0) [SRS\\_BSW\\_00411](#page-17-1)

[const DoIP\\_ConfigType\\*](#page-65-3) DoIPConfigPtr

*Parameters (in)* DoIPConfigPtr Pointer to the configuration data of the DoIP module

<span id="page-70-3"></span>**[SWS\_DoIP\_00027] Definition of API function DoIP\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

5

71 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Description* This service initializes all global variables of the DoIP module. After return of this service the Do

*Available via* DoIP.h

<span id="page-70-0"></span>**8.3.6 DoIP\_Init**

c

d

c

d

4

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_DoIP\_00172]** dIf development error detection is enabled: The function shall check if the versioninfo is not a NULL\_PTR. If the check fails the function shall raise

**[SWS\_DoIP\_00030]** dIf source code for caller and callee of DoIP\_GetVersionInfo is available, the DoIP module should realize DoIP\_GetVersionInfo as a macro, defined in

<span id="page-71-1"></span>**[SWS\_DoIP\_91000] Definition of API function DoIP\_ActivationLineSwitch** d

*Parameters (in)* InterfaceId Indentifier of the DoIP interface for which DoIP\_ActivationLine

*Description* This function is to be used by integrators to inform the DoIP implementation about the status of the activation line of a DoIP interface with given InterfaceId.

72 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Parameters (inout)* Active Boolean value acting as input parameter to request active/

Switch function is called.

inactive status of the given DoIP Interface and acts as an output

parameter indicating the activation line status.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* DoIP.h

the module's header file.c

*Service ID [hex]* 0x0e

*Parameters (out)* None *Return value* None

*Available via* DoIP.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

*Description* Returns the version information of this module.

the development error DOIP\_E\_PARAM\_POINTER.c

((SRS\_BSW\_00323, SRS\_BSW\_00386)

<span id="page-71-0"></span>**8.3.8 DoIP\_ActivationLineSwitch**

*Service Name* DoIP\_ActivationLineSwitch

)

*Syntax* void DoIP\_ActivationLineSwitch (

uint8 InterfaceId , boolean\* Active

**[SWS\_DoIP\_00285]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00302]** dIf development error detection is enabled DoIP\_ Activation-LineSwitch (InterfaceId,\*Active) shall check if interface identified by InterfaceId actually exists and DoIPInterfaceActLineCtrl is set to TRUE. If the check fails, the function shall

**[SWS\_DoIP\_00303]** dIf development error detection is enabled call to DoIP\_ ActivationLineSwitch shall check if the interface identified by InterfaceId actually exists. If the check fails, the function shall raise the development error

<span id="page-72-1"></span>**[SWS\_DoIP\_91002] Definition of API function DoIP\_TriggerVehicleAnnounce-**

*Parameters (in)* InterfaceId Indentifier of the DoIP interface for which DoIP\_TriggerVehicle

*Description* This function is used to notify the DoIP module to start vehicle announcement for DoIP

**[SWS\_DoIP\_00304]** dIf development error detection is enabled DoIP\_TriggerVehicleAnnouncement shall check if the interface identified by InterfaceId is configured with DoIPInterfaceActLineCtrl set to FALSE. If the check fails the

73 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PARAMETER.c

Announcement is called.

interfaces with given InterfaceId. This function is just a trigger to start the DoIPInitialVehicle

shall raise the development error DOIP\_E\_UNINIT.c

DOIP\_E\_INVALID\_PARAMETER.c

**ment** d

c

<span id="page-72-0"></span>**8.3.9 DoIP\_TriggerVehicleAnnouncement**

*Service Name* DoIP\_TriggerVehicleAnnouncement

)

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void DoIP\_TriggerVehicleAnnouncement ( uint8 InterfaceId

AnnouncementTime timeout.

raise the development error DOIP\_E\_INVALID\_PARAMETER.c

**[SWS\_DoIP\_00305]** dIf development error detection is enabled call to DoIP\_TriggerVehicleAnnouncement shall check if the interface identified by InterfaceId actually exists. If the check fails, the function shall raise the development error

<span id="page-73-2"></span>**[SWS\_DoIP\_91003] Definition of API function DoIP\_AllowNonTlsDoIPConnection**

DOIP\_E\_INVALID\_PARAMETER.c

d

c

SoAd module.

<span id="page-73-0"></span>**8.3.10 DoIP\_AllowNonTlsDoIPConnection**

*Service Name* DoIP\_AllowNonTlsDoIPConnection

)

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

<span id="page-73-1"></span>**8.4 Call-back notifications**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void DoIP\_AllowNonTlsDoIPConnection (

boolean NonTlsAllowed

*Parameters (in)* NonTlsAllowed NonTlsAllowed: Requested behavior of DoIP

*Description* Call with argument NonTlsAllowed==TRUE to allow unsecured DoIP connection

connection with NRC 0x07 and require the tester to use TLS.

In AUTOSAR, the functions a module provides to layers which are placed below the module in the AUTOSAR software layer model, are called 'call-back functions'. Generally, a software entity A (DoIP), which, in order to be informed about some event C in software entity B (SoAd), is registered as interested in event C at software entity B by calling a register mechanism B provides, and is called by entity B if event C occurs.

This chapter contains a list of Call-Back functions which are called by the lower layer

74 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

establishments. If called with NonTlsAllowed==FALSE, DoIP will close the unsecured

<span id="page-74-0"></span>**8.4.1 DoIP\_SoAdTpCopyTxData**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_SoAdTpCopyTxData

)

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType DoIP\_SoAdTpCopyTxData ( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

d

<span id="page-74-1"></span>**[SWS\_DoIP\_00031] Definition of callback function DoIP\_SoAdTpCopyTxData**

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

5

75 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4 *Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

**[SWS\_DoIP\_00175]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00176]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpTxPduId. If the check fails the

**[SWS\_DoIP\_00177]** dIf development error detection is enabled: The function shall check that neither the info nor the availableDataPtr are a NULL\_PTR. If the check fails

**[SWS\_DoIP\_00178]** dIf development error detection is enabled: The function shall check if the retry is a NULL\_PTR. If the check fails the function shall raise the develop-

<span id="page-75-1"></span>**[SWS\_DoIP\_00032] Definition of callback function DoIP\_SoAdTpTxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed. 5

76 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

the function shall raise the development error DOIP\_E\_PARAM\_POINTER.c

the position indicated by availableDataPtr.

shall raise the development error DOIP\_E\_UNINIT.c

ment error DOIP\_E\_INVALID\_PARAMETER.c

<span id="page-75-0"></span>**8.4.2 DoIP\_SoAdTpTxConfirmation**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_SoAdTpTxConfirmation

)

*Service ID [hex]* 0x48

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void DoIP\_SoAdTpTxConfirmation ( PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

*Available via* DoIP.h

c

d

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

4

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

**[SWS\_DoIP\_00180]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00181]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpTxPduId. If the check fails the

**[SWS\_DoIP\_00182]** dIf development error detection is enabled: The function shall check if the result is valid. If the check fails the function shall raise the development

<span id="page-76-1"></span>**[SWS\_DoIP\_00033] Definition of callback function DoIP\_SoAdTpCopyRxData**

info Provides the source buffer (SduDataPtr) and the number of bytes

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

whether the transmission was successful or not.

shall raise the development error DOIP\_E\_UNINIT.c

error DOIP\_E\_INVALID\_PARAMETER.c

<span id="page-76-0"></span>**8.4.3 DoIP\_SoAdTpCopyRxData**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_SoAdTpCopyRxData

)

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType DoIP\_SoAdTpCopyRxData ( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

5

77 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

c

d

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

4

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

**[SWS\_DoIP\_00183]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00036]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the

**[SWS\_DoIP\_00184]** dIf development error detection is enabled: The function shall check that neither the info nor the bufferSizePtr are a NULL\_PTR. If the check fails,

<span id="page-77-1"></span>**[SWS\_DoIP\_00037] Definition of callback function DoIP\_SoAdTpStartOfRecep-**

5

78 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

the function shall raise the development error DOIP\_E\_PARAM\_POINTER.c

layer. Each call to this function provides the next part of the I-PDU data. The size of the

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

shall raise the development error DOIP\_E\_UNINIT.c

<span id="page-77-0"></span>**8.4.4 DoIP\_SoAdTpStartOfReception**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_SoAdTpStartOfReception

)

*Service ID [hex]* 0x46

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType DoIP\_SoAdTpStartOfReception (

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

PduIdType id,

*Parameters (in)* id Identification of the I-PDU.

*Available via* DoIP.h

c

**tion**

d

4

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

**[SWS\_DoIP\_00186]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00187]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the

**[SWS\_DoIP\_00188]** dIf development error detection is enabled: The function shall check if the bufferSizePtr is not a NULL\_PTR. If the check fails the function shall raise

**[SWS\_DoIP\_00189]** dIf development error detection is enabled: The function shall check if the TpSduLength is not 0. If TpSduLength is not 0 the function shall raise the

Note: This is because SoAd will call the DoIP module only once with the TpSduLength

79 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

Length equal to 0.

shall raise the development error DOIP\_E\_UNINIT.c

the development error DOIP\_E\_PARAM\_POINTER.c

development error DOIP\_E\_INVALID\_PARAMETER.c

set to 0 after the TCP connection has been established.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Parameters (inout)* None

*Available via* DoIP.h

c

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

<span id="page-79-0"></span>**8.4.5 DoIP\_SoAdTpRxIndication**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_SoAdTpRxIndication

)

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void DoIP\_SoAdTpRxIndication (

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

shall raise the development error DOIP\_E\_UNINIT.c

error DOIP\_E\_INVALID\_PARAMETER.c

d

c

<span id="page-79-1"></span>**[SWS\_DoIP\_00038] Definition of callback function DoIP\_SoAdTpRxIndication**

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

**[SWS\_DoIP\_00190]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00191]** dIf development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the

**[SWS\_DoIP\_00192]** dIf development error detection is enabled: The function shall check if the result is valid. If the check fails the function shall raise the development

80 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

<span id="page-80-0"></span>**8.4.6 DoIP\_SoAdIfRxIndication**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_SoAdIfRxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

error id if it is a NULL\_PTR.c

*Sync/Async* Synchronous

)

*Syntax* void DoIP\_SoAdIfRxIndication (

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

shall raise the development error DOIP\_E\_UNINIT.c

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_DoIP\_00246]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00247]** dIf development error detection is enabled: The function shall check if the RxPduId matches a configured DoIPSoAdUdpRxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

**[SWS\_DoIP\_00248]** dIf development error detection is enabled: The function shall check the validity of the PduInfoPtr and call the DET with DOIP\_E\_PARAM\_POINTER

81 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

d

c

<span id="page-80-1"></span>**[SWS\_DoIP\_00244] Definition of callback function DoIP\_SoAdIfRxIndication**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-81-0"></span>**8.4.7 DoIP\_SoAdIfTxConfirmation**

*Upstream requirements:* [RS\\_Diag\\_00024](#page-15-3)

*Service Name* DoIP\_SoAdIfTxConfirmation

)

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

*Sync/Async* Synchronous

*Syntax* void DoIP\_SoAdIfTxConfirmation (

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

shall raise the development error DOIP\_E\_UNINIT.c

d

c

<span id="page-81-1"></span>**[SWS\_DoIP\_00245] Definition of callback function DoIP\_SoAdIfTxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**[SWS\_DoIP\_00249]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00250]** dIf development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPSoAdUdpTxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.c

82 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-82-0"></span>**8.4.8 DoIP\_SoConModeChg**

*Service Name* DoIP\_SoConModeChg

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* void DoIP\_SoConModeChg (

)

d

c

<span id="page-82-1"></span>**[SWS\_DoIP\_00039] Definition of callback function DoIP\_SoConModeChg**

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

Mode new mode

SoConId socket connection index specifying the socket connection with the

mode change.

*Description* Notification about a SoAd socket connection state change, e.g. socket connection gets online

**[SWS\_DoIP\_00193]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00194]** dIf development error detection is enabled: The function shall check if the SoConId and Mode are valid. If the check fails the function shall raise the

83 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

shall raise the development error DOIP\_E\_UNINIT.c

development error DOIP\_E\_INVALID\_PARAMETER.c

<span id="page-83-0"></span>**8.4.9 DoIP\_LocalIpAddrAssignmentChg**

*Service Name* DoIP\_LocalIpAddrAssignmentChg

)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* DoIP.h

<span id="page-83-1"></span>**8.5 Scheduled functions**

non reentrant.

*Parameters (in)*

*Sync/Async* Synchronous

*Upstream requirements:* [RS\\_Diag\\_00081,](#page-16-0) [RS\\_Diag\\_00028](#page-16-1)

*Syntax* void DoIP\_LocalIpAddrAssignmentChg (

shall raise the development error DOIP\_E\_UNINIT.c

development error DOIP\_E\_INVALID\_PARAMETER.c

SoAd\_SoConIdType SoConId, TcpIp\_IpAddrStateType State

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

State state of IP address assignment

*Description* This function gets called by the SoAd if an IP address assignment related to a socket

**[SWS\_DoIP\_00195]** dIf development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function

**[SWS\_DoIP\_00196]** dIf development error detection is enabled: The function shall check if the SoConId and State are valid. If the check fails the function shall raise the

The Basic Software Scheduler within the Rte [\[8\]](#page-10-11) directly calls these functions. The following functions shall have no return value and no parameter. All functions shall be

84 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Chg**

d

c

<span id="page-83-2"></span>**[SWS\_DoIP\_00040] Definition of callback function DoIP\_LocalIpAddrAssignment**

SoConId socket connection index specifying the socket connection where the IP address assigment has changed

connection changes (i.e. new address assigned or assigned address becomes invalid).

<span id="page-84-0"></span>**8.5.1 DoIP\_MainFunction**

*Service ID [hex]* 0x02

c

call period.c

the module.

d

*Available via* SchM\_DoIP.h

<span id="page-84-1"></span>**8.6 Expected Interfaces**

<span id="page-84-2"></span>**8.6.1 Mandatory Interfaces**

*Service Name* DoIP\_MainFunction

*Syntax* void DoIP\_MainFunction ( void )

configuration parameter DoIPMainFunctionPeriod.c

<span id="page-84-3"></span>**[SWS\_DoIP\_00041] Definition of scheduled function DoIP\_MainFunction** d

**[SWS\_DoIP\_00042]** dThe main function for scheduling the DoIP module (Entry point for scheduling) shall be called by the Schedule Manager according to the configured

**[SWS\_DoIP\_00043]** dThe call period of the DoIP\_MainFunction() is determined by the

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-84-4"></span>**[SWS\_DoIP\_00044] Definition of mandatory interfaces required by module DoIP**

PduR\_DoIPTpCopyRxData PduR\_DoIPTp.h This function is called to provide the received data of

5

85 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

J1979-DA)

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

Dcm\_GetVin Dcm.h Function to get the VIN (as defined in SAE

*Description* Schedules the Diagnostic over IP module. (Entry point for scheduling)

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

controller used by the SoAd socket connection

read the currently configured hostname, i.e. FQDN option in the DHCP submodule of the TCP/IP stack.

used for the socket connection specified by SoConId

which shall be used for the socket connection

set the hostname, i.e. FQDN option in the DHCP

specified by SoConId is initiated.

submodule of the TCP/IP stack.

availableDataPtr.

was successful or not.

Length equal to 0.

by SoConId.

specified by SoConId.

specified TxPduId.

by SoConId.

is released.

4

PduR\_DoIPTpCopyTxData PduR\_DoIPTp.h This function is called to acquire the transmit data of

PduR\_DoIPTpRxIndication PduR\_DoIPTp.h Called after an I-PDU has been received via the TP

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

86 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

SoAd\_TpTransmit SoAd.h Requests transmission of a PDU.

c

<span id="page-85-0"></span>**8.6.2 Optional Interfaces**

optional functionality of the DoIP module.

*API Function Header File Description*

confirms the transmission of a PDU, or the failure to

transmit a PDU.

<span id="page-86-3"></span>**[SWS\_DoIP\_00045] Definition of optional interfaces requested by module DoIP** d

PduR\_DoIPIfTxConfirmation PduR\_DoIPIf.h The lower layer communication interface module

Note: The PduR\_DoIPIfTxConfirmation optional interface is needed only if the DoIPPduType is set to DOIP\_IFPDU for at least one Tx PDU, which is the case when UUDT

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of inter-

<span id="page-86-2"></span>**[SWS\_DoIP\_00047] Definition of configurable interface <User>\_DoIPGetPower**

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

c

frames are sent via Ethernet

**ModeCallback**

d

c

<span id="page-86-0"></span>**8.6.3 Configurable interfaces**

faces is not fixed because they are configurable.

<span id="page-86-1"></span>**8.6.3.1 <User>\_DoIPGetPowerModeCallback**

*Service Name* <User>\_DoIPGetPowerModeCallback

)

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None

*Available via* DoIP\_Externals.h

*Syntax* Std\_ReturnType <User>\_DoIPGetPowerModeCallback (

[DoIP\\_PowerStateType\\*](#page-63-2) PowerStateReady

*Return value* Std\_ReturnType E\_OK: PowerStateReady contains valid information

*Description* Callback function to check if the PowerMode of the DoIP entity is ready or not.

([\[ECUC\\_DoIP\\_00027\]](#page-113-1)).

*Parameters (out)* PowerStateReady Pointer containing the information of the PowerModeStatus. Only

87 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

valid if the return value equals E\_OK.

The <User> part of the function name is configurable via parameter DoIPPowerModeDirect

E\_NOT\_OK: PowerStateReady contains no valid information

*Upstream requirements:* [RS\\_Diag\\_00080](#page-16-5)

needed if DoIPRoutingActivationConfirmationReqLength is not 0.

(TRUE) or not (FALSE). Only valid if the return value equals E\_

activation. Only needed if DoIPRoutingActivationConfirmationRes Length if not 0. Contains valid data if function return with E\_OK.

DOIP\_E\_PENDING: Confirmation still running. Call next DoIP\_

E\_NOT\_OK: Confirmed and/or ConfirmationResData do not

<span id="page-87-0"></span>**8.6.3.2 <User>\_DoIPRoutingActivationConfirmation**

*Service Name* <User>\_DoIPRoutingActivationConfirmation

**tivationConfirmation**

d

c

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

)

*Sync/Async* Synchronous *Reentrancy* Don't care

*Available via* DoIP\_Externals.h

*Parameters (inout)* None

*Parameters (out)*

<span id="page-87-1"></span>**[SWS\_DoIP\_00048] Definition of configurable interface <User>\_DoIPRoutingAc-**

*Parameters (in)* ConfirmationReqData Pointer to OEM specific bytes for Routing activation request. Only

OK.

*Return value* Std\_ReturnType E\_OK: Confirmed and ConfirmationResData contain valid Data.

88 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Confirmed Pointer containing the information if Confirmation was successful

ConfirmationResData Pointer to OEM specific bytes for Response on Routing

MainFunction cycle again.

contain valid information.

*Syntax* Std\_ReturnType <User>\_DoIPRoutingActivationConfirmation (

const uint8\* ConfirmationReqData, uint8\* ConfirmationResData

boolean\* Confirmed,

*Description* Callback function to get the confirmation for the Routing Activation.

needed if DoIPRoutingActivationAuthenticationReqLength is not

(TRUE) or not (FALSE). Only valid if the return value equals E\_

Only needed if DoIPRoutingActivationAuthenticationResLength if

DOIP\_E\_PENDING: Authentication still running. Call next DoIP\_

E\_NOT\_OK: Authentified and/or AuthenticationResData do not

not 0. Contains valid data if function return with E\_OK.

Authentified Pointer containing the information if Confirmation was successful

AuthenticationResData Pointer to OEM specific bytes for Response on Routing activation.

MainFunction cycle again.

contain valid information.

<span id="page-88-0"></span>**8.6.3.3 <User>\_DoIPRoutingActivationAuthentication**

*Service Name* <User>\_DoIPRoutingActivationAuthentication

**tivationAuthentication**

d

c

d

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

)

*Sync/Async* Synchronous *Reentrancy* Don't care

*Available via* DoIP\_Externals.h

<span id="page-88-1"></span>**8.6.3.4 <User>\_DoIPTriggerGidSyncCallback**

*Service Name* <User>\_DoIPTriggerGidSyncCallback

void )

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Parameters (inout)* None

*Parameters (out)*

**SyncCallback**

<span id="page-88-3"></span>**[SWS\_DoIP\_00049] Definition of configurable interface <User>\_DoIPRoutingAc-**

*Parameters (in)* AuthenticationReqData Pointer to OEM specific bytes for Routing activation request. Only

0.

OK.

*Return value* Std\_ReturnType E\_OK: Authentified and AuthenticationResData contain valid Data.

<span id="page-88-2"></span>**[SWS\_DoIP\_00050] Definition of configurable interface <User>\_DoIPTriggerGid**

5

89 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Syntax* Std\_ReturnType <User>\_DoIPRoutingActivationAuthentication (

const uint8\* AuthenticationReqData, uint8\* AuthenticationResData

boolean\* Authentified,

*Description* Callback function to get the confirmation for the Routing Activation.

*Syntax* Std\_ReturnType <User>\_DoIPTriggerGidSyncCallback (

E\_NOT\_OK: GroupIdentifier Synchronization could not be

E\_NOT\_OK: GroupId does not contain a valid value

configured to get on a vehicle identification the GID. If the return value is not E\_OK the DoIP

The <User> part of the function name is configurable via parameter DoIPGetGidDirect

triggered so try again next MainFunction

GidSyncCallback is configured to trigger the synchronization process of the GroupIdentifier. The <User> part of the function name is configurable via parameter DoIPTriggerGidSyncDirect

4

*Description* Function is used in the case that DoIPVinGIDMaster is set to true and a container DoIPTrigger

<span id="page-89-1"></span>**[SWS\_DoIP\_00051] Definition of configurable interface <User>\_DoIPGetGidCall-**

*Description* Function is used in the case that DoIPVinGIDMaster is set to false and DoIPGetGidCallback is

90 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Return value* Std\_ReturnType E\_OK: GroupIdentifier Synchronization was triggered

([\[ECUC\\_DoIP\\_00029\]](#page-114-1)).

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* DoIP\_Externals.h

<span id="page-89-0"></span>**8.6.3.5 <User>\_DoIPGetGidCallback**

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Service Name* <User>\_DoIPGetGidCallback

)

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None

*Available via* DoIP\_Externals.h

*Syntax* Std\_ReturnType <User>\_DoIPGetGidCallback ( uint8\* GroupId

*Parameters (out)* GroupId Pointer to GroupIdentifier

shall use the default GID.

([\[ECUC\\_DoIP\\_00028\]](#page-112-1)).

*Return value* Std\_ReturnType E\_OK: GroupId contains a valid value

c

**back**

d

c

<span id="page-90-0"></span>**8.6.3.6 <User>\_DoIPGetFurtherActionByteCallback**

*Service Name* <User>\_DoIPGetFurtherActionByteCallback

**ActionByteCallback**

d

c

mode handling.

d

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

)

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None

*Available via* DoIP\_Externals.h

<span id="page-90-1"></span>**8.6.4 DoIP Service Component**

*Upstream requirements:* [RS\\_Diag\\_00080](#page-16-5)

<span id="page-90-2"></span>**[SWS\_DoIP\_00288] Definition of configurable interface <User>\_DoIPGetFurther**

[DoIP\\_FurtherActionByteType\\*](#page-65-4) FurtherActionByte

*Parameters (out)* FurtherActionByte Pointer containing the information of the FurtherActionByte. Only

*Description* Callback function to get the OEM specific Further Action Byte for the DoIP vehicle identification

The following section describes the DoIP service representation and the condition for which configuration Services have to be requested and provided by the DoIP module.

**[SWS\_DoIP\_00052]** dA DoIP Service Component with the ShortName DoIP shall be

The DoIP Service Component shall provide the interface CallbackGetPowerMode as described below to request the value of the Power mode for DoIP diagnostic power

<span id="page-90-3"></span>**[SWS\_DoIP\_00054] Definition of ClientServerInterface CallbackGetPowerMode**

91 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Return value* Std\_ReturnType E\_OK: FurtherActionByte contains valid information

response/vehicle announcement.

provided based on the configuration of the DoIP module.c

<span id="page-90-4"></span>valid if the return value equals E\_OK.

E\_NOT\_OK: FurtherActionByte contains no valid information

*Syntax* Std\_ReturnType <User>\_DoIPGetFurtherActionByteCallback (

*Name* CallbackGetPowerMode

*Operation* GetPowerMode

*Variation* {ecuc(DoIP/DoIPGeneral/DoIPPowerModeCallback/DoIPPowerModeDirect)} == NULL

<span id="page-91-4"></span><span id="page-91-3"></span><span id="page-91-2"></span>1 E\_NOT\_OK Operation failed

The DoIP Service Component shall be equipped with a service port as described below to request the value of the Power mode for DoIP diagnostic power mode handling.

<span id="page-91-0"></span>**[SWS\_DoIP\_00261] Definition of Port CBGetPowerMode required by module Do**

*Possible Errors* 0 E\_OK Operation successful

*Type* [DoIP\\_PowerStateType](#page-63-2)

*Kind* RequiredPort *Interface* [CallbackGetPowerMode](#page-91-4)

nAuthenticationCallback configured without direct Callback functions.

*Variation* {ecuc(DoIP/DoIPGeneral/DoIPPowerModeCallback/DoIPPowerModeDirect)} == NULL

The DoIP Service Component shall provide the service port interface <NameOfRoutingActivation>\_RoutingActivation as described below for each DoIPRoutingActivation that has at least DoIPRoutingActivationConfirmationCallback or DoIPRoutingActivatio-

<span id="page-91-1"></span>**[SWS\_DoIP\_00055] Definition of ClientServerInterface {Name}\_RoutingActiva-**

92 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

PowerStateReady

*Variation* –

[E\\_NOT\\_OK](#page-91-3)

*Upstream requirements:* [RS\\_Diag\\_00080](#page-16-5)

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Name* CBGetPowerMode

*Description* –

*Direction* OUT *Comment* –

*Comment* – *IsService* true

*Comment* – *Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-91-2)

*Parameters*

c

**IP**

d

c

**tion**

d

*Name* {Name}\_RoutingActivation

*Operation* RoutingActivationAuthentication

Func)} ==NULL)) Authentified

*Direction* IN *Comment* –

AuthenticationResData

*Direction* OUT *Comment* –

[E\\_NOT\\_OK](#page-92-1) [DOIP\\_E\\_PENDING](#page-92-2)

*Operation* RoutingActivationConfirmation

*Type* boolean *Direction* OUT *Comment* – *Variation* – AuthenticationReqData

*Variation* (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

<span id="page-92-1"></span><span id="page-92-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Variation* (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

*Type* [AuthenticationReqDataType\\_{Name}](#page-64-0)

Activation.SHORT-NAME)}

Activation.SHORT-NAME)}

5

93 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Type* [AuthenticationResDataType\\_{Name}](#page-64-1)

Length)} > 0

Length)} > 0

<span id="page-92-2"></span>16 DOIP\_E\_PENDING RoutingActivation still pending.

ActivationConfirmationFunc)} == ""))

<span id="page-92-3"></span>AuthenticationCallback)} != null) && ({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting Activation/DoIPRoutingActivationAuthenticationCallback/DoIPRoutingActivationAuthentication Func)} == "")) || (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/Do IPRoutingActivationConfirmationCallback)} != null) && ({ecuc(DoIP/DoIPConfigSet/Do IPInterface/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-NAME)}

AuthenticationCallback)} != NULL) && ({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting Activation/DoIPRoutingActivationAuthenticationCallback/DoIPRoutingActivationAuthentication

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

ActivationAuthenticationCallback.DoIPRoutingActivationAuthenticationReq

ActivationAuthenticationCallback.DoIPRoutingActivationAuthenticationRes

*Comment* – *IsService* true

*Comment* – *Mapped to API* –

*Possible Errors* [E\\_OK](#page-92-0)

*Comment* – *Mapped to API* –

*Possible Errors*

*Parameters*

4 *Variation* (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRoutingActivation

*Type* [ConfirmationReqDataType\\_{Name}](#page-64-2)

Length)} > 0

Length)} > 0

Activation.SHORT-NAME)}

Activation.SHORT-NAME)}

The DoIP Service Component shall be equipped with a service port as described below for each DoIPRoutingActivation that has at least DoIPRoutingActivationConfirmationCallback or DoIPRoutingActivationAuthenticationCallback configured without direct

<span id="page-93-0"></span>**[SWS\_DoIP\_00262] Definition of Port CB{Name}RoutingActivation required by**

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-NAME)}

94 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

*Type* [ConfirmationResDataType\\_{Name}](#page-64-3)

Func)} ==NULL)) Confirmed

*Parameters*

*Direction* IN *Comment* –

ConfirmedResData

*Direction* OUT *Comment* –

[E\\_NOT\\_OK](#page-92-1) [DOIP\\_E\\_PENDING](#page-92-2)

*Possible Errors* [E\\_OK](#page-92-0)

Callback functions.

*Description* –

*Upstream requirements:* [RS\\_Diag\\_00084](#page-16-4)

*Name* CB{Name}RoutingActivation

*Kind* RequiredPort *Interface* [{Name}\\_RoutingActivation](#page-92-3)

**module DoIP**

c

d

c

*Type* boolean *Direction* OUT *Comment* – *Variation* – ConfirmedReqData

ConfirmationCallback)} != NULL) && ({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting Activation/DoIPRoutingActivationConfirmationCallback/DoIPRoutingActivationConfirmation

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting ActivationConfirmationCallback.DoIPRoutingActivationConfirmationRes

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

ActivationConfirmationCallback.DoIPRoutingActivationConfirmationReq

The DoIP Service Component shall provide the service port interface CallbackTriggerGIDSyncronization as described below if the container DoIPTriggerGIDSyncCall-

<span id="page-94-0"></span>**[SWS\_DoIP\_00056] Definition of ClientServerInterface CallbackTriggerGIDSyn-**

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPTriggerGidSyncCallback)} != NULL) && ({ecuc(DoIP/Do

<span id="page-94-3"></span>1 E\_NOT\_OK Operation failed

The DoIP Service Component shall be equipped with a service port as described below if the container DoIPTriggerGIDSyncCallback is configured without direct Callback

<span id="page-94-1"></span>**[SWS\_DoIP\_00263] Definition of Port CBTriggerGIDSynchronization required by**

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPTriggerGidSyncCallback)} != NULL) && ({ecuc(DoIP/DoIPGeneral/

95 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

DoIPTriggerGidSyncCallback/DoIPTriggerGidSyncDirect)} == NULL) && ({ecuc(DoIP/Do

*Kind* RequiredPort *Interface* [CallbackTriggerGIDSynchronization](#page-94-4)

IPGeneral/DoIPVinGidMaster)} == TRUE)

<span id="page-94-2"></span>IP/DoIPGeneral/DoIPVinGidMaster)} == TRUE)

*Possible Errors* 0 E\_OK Operation successful

<span id="page-94-4"></span>IPGeneral/DoIPTriggerGidSyncCallback/DoIPTriggerGidSyncDirect)} == NULL) && ({ecuc(Do

back is configured without direct Callback function.

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Operation* TriggerGIDSynchronization

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Name* CBTriggerGIDSynchronization

[E\\_NOT\\_OK](#page-94-3)

*Name* CallbackTriggerGIDSynchronization

**chronization**

*Comment* – *IsService* true

*Comment* – *Mapped to API* – *Variation* – *Possible Errors* [E\\_OK](#page-94-2)

d

c

d

c

function.

**module DoIP**

*Description* –

The DoIP Service Component shall provide the service port interface CallbackGetGID as described below to request the GID if the container DoIPGetGidCallback is config-

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPGetGidCallback)} != NULL) && ({ecuc(DoIP/DoIPGeneral/Do

<span id="page-95-3"></span>1 E\_NOT\_OK Operation failed

The DoIP Service Component shall provide the service port as described below to request the GID if the container DoIPGetGidCallback is configured without direct Call-

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPGetGidCallback)} != NULL) && ({ecuc(DoIP/DoIPGeneral/DoIPGet

96 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-95-1"></span>**[SWS\_DoIP\_00264] Definition of Port CBGetGID required by module DoIP**

<span id="page-95-0"></span>**[SWS\_DoIP\_00057] Definition of ClientServerInterface CallbackGetGID**

<span id="page-95-4"></span><span id="page-95-2"></span>IPGetGidCallback/DoIPGetGidDirect)} == NULL)

*Possible Errors* 0 E\_OK Operation successful

ured without direct Callback function.

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

Data

*Type* uint8 *Direction* OUT *Comment* –

*Variation* –

*Kind* RequiredPort *Interface* [CallbackGetGID](#page-95-4)

GidCallback/DoIPGetGidDirect)} == NULL)

[E\\_NOT\\_OK](#page-95-3)

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Name* CBGetGID

*Description* –

*Name* CallbackGetGID

*Comment* – *IsService* true

*Operation* GetGID *Comment* – *Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-95-2)

*Parameters*

back function

c

d

c

d

The DoIP Service Component shall provide the interface DoIPActivationLineStatus as

The DoIP Service Component shall provide the interface CallbackGetFurtherAction-Byte as described below to request the value of the OEM specific Further Action Byte

<span id="page-96-0"></span>**[SWS\_DoIP\_00290] Definition of ClientServerInterface CallbackGetFurtherAction**

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPFurtherActionByteCallback/DoIPFurtherAction

The DoIP Service Component shall be equipped with a service port per DoIPInterface as described below to request the value of the Further Action Byte for DoIP diagnostic

97 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-96-2"></span>1 E\_NOT\_OK Operation failed

*Type* [DoIP\\_FurtherActionByteType](#page-65-4)

described below to be informed on the transition of the ActivationLine for DoIP.

for the DoIP vehicle identification response/vehicle announcement.

*Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Operation* GetFurtherActionByte

*Comment* – *IsService* true

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-96-1)

*Parameters*

c

*Name* CallbackGetFurtherActionByte

<span id="page-96-3"></span><span id="page-96-1"></span>ByteDirect)} == NULL

*Mapped to API* [<User>\\_DoIPGetFurtherActionByteCallback](#page-90-4)

FurtherActionByte

*Direction* OUT *Comment* –

*Variation* –

vehicle identification response/vehicle announcement.

[E\\_NOT\\_OK](#page-96-2)

*Possible Errors* 0 E\_OK Operation successful

**Byte**

d

<span id="page-97-0"></span>**[SWS\_DoIP\_00289] Definition of Port CBGetfurtherActionByte\*\_{DoIPInterface\_**

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPFurtherActionByteCallback/DoIPFurtherActionByte

98 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**short\_name}\* required by module DoIP** *Upstream requirements:* [RS\\_Diag\\_00026](#page-15-1)

*Name* CBGetfurtherActionByte\*\_{DoIPInterface\_short\_name}\*

Direct)} == NULL

*Kind* RequiredPort *Interface* [CallbackGetFurtherActionByte](#page-96-3)

d

c

*Description* –

<span id="page-98-0"></span>**9 Sequence diagrams**

«module» DoIP

-

 

DoIP\_SoAdIfTxConfirmation()

**Figure 9.1: DoIP UDP communication**

99 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

SoAd\_IfTransmit()

DoIP\_SoAdIfRxIndication()

 

<span id="page-98-1"></span>**9.1 UDP DoIP communication**

DoIP\_MainFunction()

AUTOSAR CP R24-11

«module» SoAd

<span id="page-99-0"></span>**9.2 Rx TCP message**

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

100 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

 

opt Only called once when the socket is closed

DoIP\_SoAdTpRxIndication()

 

 

opt Only when socket connection is opened

DoIP\_SoAdTpCopyRxData()

DoIP\_SoAdTpStartOfReception()

AUTOSAR CP R24-11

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

101 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

SoAd\_TpTransmit()

SoAd\_TpTransmit()

DoIP\_SoAdTpCopyTxData()

DoIP\_SoAdTpTxConfirmation()

 

 

 

SoAd\_MainFunction()

 

reduce complexity this detail was omitted.

DoIP\_TpTransmit()

<span id="page-100-0"></span>**9.3 Tx TCP message**

«module» PduR

[TCP Message from PduR]

alt

loop until all data is send

PduR\_DoIPCopyTxData()

PduR\_DoIPTxConfirmation()

[DoIP internal TCP Message]

<span id="page-101-0"></span>**9.4 Activation Line Handling - Active**

DoIP\_ActivationLineSwitch(InterfaceId, \*Active)

alt New Activation Line Status == DOIP\_ACTIVATION\_LINE\_ACTIVE

«module» Rte

-

-
 -

-

**Figure 9.4: Activation Line Handling - Active**

102 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

 -

loop All TCP and UDP connections

«module» DoIP

opt DoIPRequestAddressAssignment is TRUE

 -

loop over all DoIPUdpVehicleAnnouncementConnection

 -

SoAd\_RequestIpAddrAssignment()

DoIP\_SoConModeChg()

DoIP\_LocalIpAddrAssignmentChg()

SoAd\_OpenSoCon()

SoAd\_GetSoConId()

 -

 -

-

-

AUTOSAR CP R24-11

«module» SoAd

<span id="page-102-0"></span>**9.5 Activation Line Handling - Inactive**

alt New Activation Line Status == DOIP\_ACTIVATION\_LINE\_INACTIVE

DoIP\_ActivationLineSwitch(InterfaceId, \*Active)

«module» Rte

loop All TCP and UDP connections

SoAd\_CloseSoCon()

DoIP\_SoConModeChg()

SoAd\_ReleaseIpAddrAssignment()

DoIP\_LocalIpAddrAssignmentChg()

SoAd\_GetSoConId()

«module» DoIP

opt DoIPRequestAddressAssignment is TRUE

**Figure 9.5: Activation Line Handling - Inactive**

103 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

AUTOSAR CP R24-11

«module» SoAd

<span id="page-103-0"></span>**10 Configuration specification**

<span id="page-103-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[1\]](#page-10-4).

<span id="page-103-3"></span>**10.2.1 Variants**

<span id="page-103-4"></span>**10.2.2 DoIP**

**Included Containers**

c

**Module Name** DoIP

**Post-Build Variant Support** true

Chapter [10.2](#page-103-2) specifies the structure (containers) and the parameters of the module DoIP. Chapter [10.3](#page-155-0) specifies additionally published information of the module DoIP.

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. For a detailed descrip-

<span id="page-103-2"></span>**10.2 Configuration and configuration parameters**

For details refer to the chapter 10.1.2 "Variants" in SWS\_BSWGeneral [\[1\]](#page-10-4).

tion of parameters please refer to chapter [7](#page-18-0) and chapter [8.](#page-63-0)

**[ECUC\_DoIP\_00001] Definition of EcucModuleDef DoIP** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the DoIP (Diagnostic over IP) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[DoIPConfigSet](#page-115-1) 1 This container contains the configuration parameters and sub

[DoIPGeneral](#page-104-1) 1 This container specifies the general configuration parameters of

104 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

the DoIP module.

<span id="page-103-5"></span>containers of the AUTOSAR DoIP module.

DoIPPowerModeDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPGetGidDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTriggerGidSyncDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

DoIPConfigSet: EcucParamConfContainerDef

DoIPPowerModeCallback: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter +subContainer

DoIPGetGidCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +parameter

DoIPTriggerGidSyncCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-104-1"></span>**Figure 10.1: [DoIP](#page-103-5)**

**[ECUC\_DoIP\_00002] Definition of EcucParamConfContainerDef DoIPGeneral** d

**Description** This container specifies the general configuration parameters of the DoIP module.

105 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

+subContainer

**Parameter Name Multiplicity ECUC ID**

[DoIPDevelopmentErrorDetect](#page-105-0) 1 [\[ECUC\\_DoIP\\_00004\]](#page-105-1) [DoIPDhcpOptionVinUse](#page-105-2) 1 [\[ECUC\\_DoIP\\_00067\]](#page-105-3) [DoIPEntityStatusMaxByteFieldUse](#page-106-0) 1 [\[ECUC\\_DoIP\\_00064\]](#page-106-1) [DoIPGIDInvalidityPattern](#page-106-2) 1 [\[ECUC\\_DoIP\\_00065\]](#page-106-3) [DoIPHostNameSizeMax](#page-107-0) 1 [\[ECUC\\_DoIP\\_00073\]](#page-107-1) [DoIPMainFunctionPeriod](#page-107-2) 1 [\[ECUC\\_DoIP\\_00006\]](#page-107-3) [DoIPMaxRequestBytes](#page-107-4) 1 [\[ECUC\\_DoIP\\_00019\]](#page-107-5) [DoIPMaxUDPRequestPerConnection](#page-108-0) 1 [\[ECUC\\_DoIP\\_00074\]](#page-108-1) [DoIPNodeType](#page-108-2) 1 [\[ECUC\\_DoIP\\_00021\]](#page-108-3) [DoIPVersionInfoApi](#page-109-0) 1 [\[ECUC\\_DoIP\\_00005\]](#page-109-1) [DoIPVinGidMaster](#page-109-2) 1 [\[ECUC\\_DoIP\\_00017\]](#page-109-3) [DoIPVinInvalidityPattern](#page-109-4) 1 [\[ECUC\\_DoIP\\_00066\]](#page-109-5) [DoIPUseEidAsGidRef](#page-110-0) 0..1 [\[ECUC\\_DoIP\\_00106\]](#page-110-1)

+container

DoIP: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPGeneral: EcucParamConfContainerDef

+container

<span id="page-104-0"></span>**10.2.3 DoIPGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** DoIPGeneral **Parent Container** [DoIP](#page-103-5)

the GID. (If this container is not present no callback function shall

retrieve the current power mode. This container shall always be

trigger the GID synchronization. (If this container does not exist no callback function shall be used by DoIP module to trigger the

be used by DoIP module to retrive the GID.)

**Included Containers**

c

c

**Use** d

**Detect** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DoIPDevelopmentErrorDetect

**Type** EcucBooleanParamDef

**Parameter Name** DoIPDhcpOptionVinUse

**Type** EcucBooleanParamDef

**Parent Container** [DoIPGeneral](#page-104-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [DoIPGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

[DoIPGetGidCallback](#page-112-2) 0..1 This container describes the usage of a callback function to get

present.

<span id="page-105-1"></span>**[ECUC\_DoIP\_00004] Definition of EcucBooleanParamDef DoIPDevelopmentError**

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-105-3"></span>**[ECUC\_DoIP\_00067] Definition of EcucBooleanParamDef DoIPDhcpOptionVin**

**Description** If DoIPDhcpOptionVinUse is set to true the DoIP module will add the VIN to the Dhcp host name if no valid Dhcp host name is already set.

**Link time** –

**Post-build time** –

5

106 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-105-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-105-0"></span>GID synchronization.)

[DoIPPowerModeCallback](#page-113-2) 1 This container describes the usage of a callback function to

[DoIPTriggerGidSyncCallback](#page-114-2) 0..1 This container describes the usage of a callback function to

<span id="page-106-0"></span>4

<span id="page-106-1"></span>**[ECUC\_DoIP\_00064] Definition of EcucBooleanParamDef DoIPEntityStatusMax**

**Description** This parameter is used to distinguish the optional support of the Max data size element

**Pre-compile time** X All Variants

of a diagnostic entity status response.

**Link time** –

**Post-build time** –

<span id="page-106-3"></span>**[ECUC\_DoIP\_00065] Definition of EcucIntegerParamDef DoIPGIDInvalidityPat-**

**Description** Specifies the Byte pattern that is used for response messages if no valid GID could be

**Pre-compile time** X All Variants

Only the value '0' or '255' is allowed".

**Link time** –

**Post-build time** –

107 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** DoIPGIDInvalidityPattern

**Type** EcucIntegerParamDef

<span id="page-106-2"></span>retrieved.

**Parent Container** [DoIPGeneral](#page-104-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** DoIPEntityStatusMaxByteFieldUse

c

c

c

**tern** d

**ByteFieldUse** d

<span id="page-107-1"></span>**[ECUC\_DoIP\_00073] Definition of EcucIntegerParamDef DoIPHostNameSizeMax**

**Description** Maximum Size of the DHCP HostName in ASCII. This parameter is necessary to

**Link time** –

<span id="page-107-2"></span>**Post-build time** –

**Description** Determines the frequency at which the DoIP\_MainFunction() is called in [s].

**Link time** –

**Post-build time** –

<span id="page-107-5"></span>**[ECUC\_DoIP\_00019] Definition of EcucIntegerParamDef DoIPMaxRequestBytes**

**Description** Specifies the maximum allowed bytes of a DoIP message request without the DoIP

<span id="page-107-4"></span>5

108 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-107-3"></span>**[ECUC\_DoIP\_00006] Definition of EcucFloatParamDef DoIPMainFunctionPeriod**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

configuration.

<span id="page-107-0"></span>reserve the correct amount of bytes for working with the DHCP HostName option. Minimum range is 5 because Dhcp Host Name should be at least "DoIP-" on any

d

c

d

c

d

**Parameter Name** DoIPHostNameSizeMax

**Type** EcucIntegerParamDef

**Parent Container** [DoIPGeneral](#page-104-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 5 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DoIPMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [DoIPGeneral](#page-104-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DoIPMaxRequestBytes

**Type** EcucIntegerParamDef

header.

**Parent Container** [DoIPGeneral](#page-104-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

4

<span id="page-108-1"></span>**[ECUC\_DoIP\_00074] Definition of EcucIntegerParamDef DoIPMaxUDPRequest**

**Description** This parameter captures the maximum amount of UDP Requests necessary to handle parallel within a single UDP connection.

**Link time** –

**Post-build time** –

<span id="page-108-3"></span>**[ECUC\_DoIP\_00021] Definition of EcucEnumerationParamDef DoIPNodeType** d

<span id="page-108-2"></span>DOIP\_NODE The DoIP Entity is a DoIP Node.

**Pre-compile time** X All Variants

**Range** DOIP\_GATEWAY The DoIP Entity is a DoIP Gateway.

**Link time** –

**Post-build time** –

109 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X All Variants

**Link time** –

<span id="page-108-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**Parent Container** [DoIPGeneral](#page-104-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DoIPNodeType **Parent Container** [DoIPGeneral](#page-104-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Describes the Type of the DoIP node.

**Type** EcucEnumerationParamDef

**Parameter Name** DoIPMaxUDPRequestPerConnection

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**PerConnection** d

c

c

c

<span id="page-109-1"></span>**[ECUC\_DoIP\_00005] Definition of EcucBooleanParamDef DoIPVersionInfoApi** d

**Description** Activates the DoIP\_GetVersionInfo() API. TRUE: Enables the DoIP\_GetVersionInfo() API. FALSE: DoIP\_GetVersionInfo() API is not included.

**Link time** –

<span id="page-109-2"></span>**Post-build time** –

<span id="page-109-3"></span>**[ECUC\_DoIP\_00017] Definition of EcucBooleanParamDef DoIPVinGidMaster** d

**Description** Specifies if the DoIP entity is the Vehicle identification Master for the GID (Group ID).

**Link time** –

**Post-build time** –

<span id="page-109-5"></span>**[ECUC\_DoIP\_00066] Definition of EcucIntegerParamDef DoIPVinInvalidityPattern**

**Description** Specifies the Byte pattern that is used for response messages if no valid VIN could be

5

110 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

Only the value '0' or '255' is allowed".

**Pre-compile time** X All Variants

dependency: DoIPUseEIDasGID, DoIPTriggerGIDSynchronization

<span id="page-109-0"></span>**Pre-compile time** X All Variants

**Parameter Name** DoIPVersionInfoApi **Parent Container** [DoIPGeneral](#page-104-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DoIPVinGidMaster **Parent Container** [DoIPGeneral](#page-104-1)

**Type** EcucBooleanParamDef

**Parameter Name** DoIPVinInvalidityPattern

**Type** EcucIntegerParamDef

<span id="page-109-4"></span>retrieved.

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [DoIPGeneral](#page-104-1)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

4

**Link time** – **Post-build time** –

<span id="page-110-1"></span>**[ECUC\_DoIP\_00106] Definition of EcucReferenceDef DoIPUseEidAsGidRef** d

**Description** Reference to the interface containing the EID which shall be used as GID. Depending

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

111 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AddressForIdentification.

<span id="page-110-0"></span>on the configuration, the GID is derived either from DoIPEid or from DoIPUseMac

dependency: Parameter shall only be enabled if DoIPVinGidMaster is true. Either Do IPEid or DoIPUseMacAddressForIdentification shall be set for the referenced interface.

**Scope / Dependency** scope: local

**Parameter Name** DoIPUseEidAsGidRef

**Type** Reference to [DoIPInterface](#page-117-1)

**Parent Container** [DoIPGeneral](#page-104-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

DoIPVersionInfoApi: EcucBooleanParamDef

DoIPVinInvalidityPattern: EcucIntegerParamDef

DoIPMaxRequestBytes: EcucIntegerParamDef

EcucEnumerationLiteralDef

DOIP\_NODE: EcucEnumerationLiteralDef

DoIPHostNameSizeMax: EcucIntegerParamDef min = 5

> DoIPInterface: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

DoIPGeneral: EcucParamConfContainerDef

DoIPDevelopmentErrorDetect: EcucBooleanParamDef

EcucFloatParamDef

DoIPGIDInvalidityPattern: EcucIntegerParamDef

DoIPEntityStatusMaxByteFieldUse: EcucBooleanParamDef

DoIPVinGidMaster: EcucBooleanParamDef

EcucIntegerParamDef

**Figure 10.2: [DoIPGeneral](#page-104-1)**

112 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

min = 1 max = 255

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

DoIPUseEidAsGidRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPMaxUDPRequestPerConnection: max = 255

+destination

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

EcucEnumerationParamDef DOIP\_GATEWAY:

+parameter

<span id="page-112-0"></span>**10.2.4 DoIPGetGidCallback**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** DoIPGetGidCallback **Parent Container** [DoIPGeneral](#page-104-1)

**Parameter Name** DoIPGetGidDirect **Parent Container** [DoIPGetGidCallback](#page-112-2)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

the GID.)

**Parameter Name Multiplicity ECUC ID**

[DoIPGetGidDirect](#page-112-3) 0..1 [\[ECUC\\_DoIP\\_00028\]](#page-112-1)

<span id="page-112-1"></span>**[ECUC\_DoIP\_00028] Definition of EcucFunctionNameDef DoIPGetGidDirect** d

**Description** If the DoIPGetGidDirect parameter exist the DoIP module shall call the configured

port interface to retrive the GID.

**Post-build time** –

**Post-build time** –

113 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**back** d

c

**[ECUC\_DoIP\_00024] Definition of EcucParamConfContainerDef DoIPGetGidCall-**

<span id="page-112-2"></span>container is not present no callback function shall be used by DoIP module to retrive

<span id="page-112-3"></span>callback function (<User>\_DoIPGetGID) direct. (It is not needed to specify a service port to the DoIP service component.) If the DoIPGetGidDirect parameter does NOT exist the DoIP module shall use a RPort with a CallbackGetGID type of client-server

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Description** This container describes the usage of a callback function to get the GID. (If this

<span id="page-113-0"></span>**10.2.5 DoIPPowerModeCallback**

**Parent Container** [DoIPGeneral](#page-104-1)

<span id="page-113-2"></span>**Container Name** DoIPPowerModeCallback

**Parameter Name** DoIPPowerModeDirect **Parent Container** [DoIPPowerModeCallback](#page-113-2)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Callback** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**[ECUC\_DoIP\_00023] Definition of EcucParamConfContainerDef DoIPPowerMode**

**Description** This container describes the usage of a callback function to retrieve the current power mode. This container shall always be present.

<span id="page-113-1"></span>**[ECUC\_DoIP\_00027] Definition of EcucFunctionNameDef DoIPPowerModeDirect**

**Description** If the DoIPPowerModeDirect parameter exist the DoIP module shall call the configured

**Post-build time** –

**Post-build time** –

114 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-113-3"></span>callback function (<User>\_DoIPGetPowerModeCallback) direct. (It is not needed to specify a service port to the DoIP service component.) If the DoIPPowerModeDirect parameter does NOT present the DoIP module shall use a RPort with a CallbackGet PowerMode type of client-server port interface to retrive the current power mode.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[DoIPPowerModeDirect](#page-113-3) 0..1 [\[ECUC\\_DoIP\\_00027\]](#page-113-1)

<span id="page-114-0"></span>**10.2.6 DoIPTriggerGidSyncCallback**

**Parent Container** [DoIPGeneral](#page-104-1)

**Container Name** DoIPTriggerGidSyncCallback

**Parameter Name** DoIPTriggerGidSyncDirect **Parent Container** [DoIPTriggerGidSyncCallback](#page-114-2)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**SyncCallback** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Direct** d

**[ECUC\_DoIP\_00025] Definition of EcucParamConfContainerDef DoIPTriggerGid**

DoIP module to trigger the GID synchronization.)

<span id="page-114-1"></span>**[ECUC\_DoIP\_00029] Definition of EcucFunctionNameDef DoIPTriggerGidSync**

**Description** If the DoIPTriggerGidSyncDirect parameter exist the DoIP module shall call the

**Post-build time** –

**Post-build time** –

115 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

GID synchronization.

<span id="page-114-2"></span>synchronization. (If this container does not exist no callback function shall be used by

<span id="page-114-3"></span>configured callback function (<User>\_DoIPTriggerGidSyncCallback) direct. (It is not needed to specify a service port to the DoIP service component.) If the DoIPTriggerGid SyncDirect parameter does NOT present the DoIP module shall use a RPort with a CallbackTriggerGIDSynchnonization type of client-server port interface to trigger the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Description** This container describes the usage of a callback function to trigger the GID

**Parameter Name Multiplicity ECUC ID**

[DoIPTriggerGidSyncDirect](#page-114-3) 0..1 [\[ECUC\\_DoIP\\_00029\]](#page-114-1)

**[ECUC\_DoIP\_00003] Definition of EcucParamConfContainerDef DoIPConfigSet** d

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-115-1"></span>AUTOSAR DoIP module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DoIPGid](#page-115-2) 0..1 [\[ECUC\\_DoIP\\_00015\]](#page-115-3) [DoIPLogicalAddress](#page-116-0) 1 [\[ECUC\\_DoIP\\_00020\]](#page-116-1)

<span id="page-115-3"></span>**[ECUC\_DoIP\_00015] Definition of EcucIntegerParamDef DoIPGid** d

[DoIPInterface](#page-117-1) 1..255 This container defines a logical IP interface and collects

**Description** Configured GID (Group ID of) for vehicle identification/vehicle announcement.

<span id="page-115-2"></span>properties to configure this interface.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Master is true and DoIPUseEidAsGidRef is disabled.

116 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

dependency: DoIPVinGIDMaster, DoIPGetGID DoIPGid shall be used if DoIPVinGid

<span id="page-115-0"></span>**10.2.7 DoIPConfigSet**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Container Name** DoIPConfigSet

**Parent Container** [DoIP](#page-103-5)

**Parameter Name** DoIPGid **Parent Container** [DoIPConfigSet](#page-115-1)

**Type** EcucIntegerParamDef **Range** 0 .. 281474976710655

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-116-1"></span>**[ECUC\_DoIP\_00020] Definition of EcucIntegerParamDef DoIPLogicalAddress** d

**Description** Describes the logical address of the DoIP entity, i.e. the LA that will route diagnostic requests to the Dcm of the DoIP entity.

117 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-116-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** DoIPLogicalAddress **Parent Container** [DoIPConfigSet](#page-115-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

DoIPEid: EcucIntegerParamDef

max = 281474976710655 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

+subContainer

+subContainer

+subContainer

+parameter

+subContainer

+parameter

DoIPLogicalAddress: EcucIntegerParamDef

**Figure 10.3: [DoIPConfigSet](#page-115-1)**

**[ECUC\_DoIP\_00100] Definition of EcucParamConfContainerDef DoIPInterface** d

**Description** This container defines a logical IP interface and collects properties to configure this

118 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

DoIPGid: EcucIntegerParamDef

max = 281474976710655 lowerMultiplicity = 0 upperMultiplicity = 1

DoIPInterface: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0

+parameter

+parameter

<span id="page-117-1"></span>interface.

<span id="page-117-0"></span>**10.2.8 DoIPInterface**

**Container Name** DoIPInterface **Parent Container** [DoIPConfigSet](#page-115-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

+subContainer

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

DoIPChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

DoIPConnections: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPInterfaceActLineCtrl: EcucBooleanParamDef

DoIPConfigSet: EcucParamConfContainerDef

information, i.e. the single Pdu References and Handle IDs to

Action byte. This container shall always be present. If the Do IPFurtherActionByteDirect parameter is not present, the DoIP module will use an RPort of ServiceInterface CallbackGetFurther

Byte\_<shortname of enclosing DoIPInterface container>".

representing for each container a possible routing activation request message to the DoIP entity and the according references to the activated diagnostic messages.

ActionByte with the name "CBGetFurtherAction

<span id="page-118-0"></span>connectable Tester for the DoIP entity.

connection is considered to be disconnected. Represents parameter T\_TCP\_Alive

**Included Parameters**

**Included Containers**

c

**Timeout** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DoIPAliveCheckResponseTimeout

**Parent Container** [DoIPInterface](#page-117-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** [0 .. INF] **Default value** –

[DoIPChannel](#page-126-1) 1..65536 Configuration of one DoIPChannel.

[DoIPConnections](#page-130-1) 1 Container contains all lower layer connection specific

the SoAd. [DoIPFurtherActionByteCallback](#page-143-1) 0..1 This container describes the Callbackfunction to get the Further

[DoIPProtocolVersion](#page-144-2) 1 This container defines the protocol version of the DoIP entity. [DoIPRoutingActivation](#page-146-1) 0..255 This container describes the routing activation possibilities by

<span id="page-118-1"></span>**[ECUC\_DoIP\_00009] Definition of EcucFloatParamDef DoIPAliveCheckResponse**

5

119 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[DoIPTester](#page-153-1) 1..255 This container describes the properties of the possible

**Description** Timeout in [s] for waiting for a response to an Alive Check request before the

Check of ISO 13400-2.

[DoIPAliveCheckResponseTimeout](#page-118-0) 1 [\[ECUC\\_DoIP\\_00009\]](#page-118-1) [DoIPEid](#page-119-0) 0..1 [\[ECUC\\_DoIP\\_00014\]](#page-119-1) [DoIPGeneralInactivityTime](#page-119-2) 1 [\[ECUC\\_DoIP\\_00068\]](#page-119-3) [DoIPInitialInactivityTime](#page-120-0) 1 [\[ECUC\\_DoIP\\_00010\]](#page-120-1) [DoIPInitialVehicleAnnouncementTime](#page-120-2) 1 [\[ECUC\\_DoIP\\_00008\]](#page-120-3) [DoIPInterfaceActLineCtrl](#page-121-0) 1 [\[ECUC\\_DoIP\\_00101\]](#page-121-1) [DoIPInterfaceAnnouncementStart](#page-121-2) 1 [\[ECUC\\_DoIP\\_00099\]](#page-121-3) [DoIPInterfaceId](#page-122-0) 1 [\[ECUC\\_DoIP\\_00098\]](#page-122-1) [DoIPMaxTesterConnections](#page-122-2) 1 [\[ECUC\\_DoIP\\_00012\]](#page-122-3) [DoIPUseMacAddressForIdentification](#page-122-4) 1 [\[ECUC\\_DoIP\\_00013\]](#page-122-5) [DoIPUseVehicleIdentificationSyncStatus](#page-123-0) 1 [\[ECUC\\_DoIP\\_00016\]](#page-123-1) [DoIPVehicleAnnouncementCount](#page-123-2) 0..1 [\[ECUC\\_DoIP\\_00094\]](#page-123-3) [DoIPVehicleAnnouncementInterval](#page-124-0) 0..1 [\[ECUC\\_DoIP\\_00007\]](#page-124-1)

4

**Link time** –

**Post-build time** –

**Description** Configured EID (Entity ID of) for vehicle identification/vehicle announcement. Only

<span id="page-119-0"></span>necessary if DoIPUseMacAddressForIdentification is set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: DoIPEid shall be used if DoIPUseMacAddressForIdentification of the

<span id="page-119-2"></span>module will close the according socket connection. Represents parameter T\_TCP\_

<span id="page-119-1"></span>**[ECUC\_DoIP\_00014] Definition of EcucIntegerParamDef DoIPEid** d

same DoIPInterface is false.

<span id="page-119-3"></span>**[ECUC\_DoIP\_00068] Definition of EcucFloatParamDef DoIPGeneralInactivity**

**Description** Timeout in [s] for maximum inactivity of a TCP socket connection before the DoIP

General\_Inactivity of ISO 13400-2.

**Link time** –

5

120 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DoIPEid **Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** DoIPGeneralInactivityTime

**Parent Container** [DoIPInterface](#page-117-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 281474976710655

**Value Configuration Class**

c

c

**Time** d

4

<span id="page-120-1"></span>**[ECUC\_DoIP\_00010] Definition of EcucFloatParamDef DoIPInitialInactivityTime** d

**Description** Timeout in [s] used for initial inactivity of a connected TCP socket connection directly

**Link time** –

**Post-build time** –

<span id="page-120-3"></span>**[ECUC\_DoIP\_00008] Definition of EcucFloatParamDef DoIPInitialVehicleAn-**

**Description** Time to wait in [s] for sending first vehicle anouncement message after IP address

**Link time** –

**Post-build time** –

121 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-120-0"></span>after socket connection. Represents parameter T\_TCP\_Initial\_Inactivity of ISO

<span id="page-120-2"></span>assignment. Represents parameter A\_DoIP\_Announce\_Wait of ISO 13400-2.

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** DoIPInitialInactivityTime

**Type** EcucFloatParamDef

13400-2.

**Parameter Name** DoIPInitialVehicleAnnouncementTime

**Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 1

**Value Configuration Class**

**nouncementTime** d

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-117-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

<span id="page-121-1"></span>**[ECUC\_DoIP\_00101] Definition of EcucBooleanParamDef DoIPInterfaceActLine**

<span id="page-121-0"></span>• is started "on-demand" when an activation line is sensed (TRUE) or

**Pre-compile time** X All Variants

**Ctrl** d

c

c

**Parameter Name** DoIPInterfaceActLineCtrl

**Type** EcucBooleanParamDef

**Parameter Name** DoIPInterfaceAnnouncementStart

**Type** EcucEnumerationParamDef

**Default value** [DOIP\\_AUTOMATIC\\_ANNOUNCE](#page-121-4)

**Description** This attribute defines whether the network interface

• is always available (FALSE).

**Link time** –

**Post-build time** –

<span id="page-121-3"></span>**[ECUC\_DoIP\_00099] Definition of EcucEnumerationParamDef DoIPInterfaceAn-**

**Description** This attribute defines, when vehicle announcement is started on a DoIPInterface

<span id="page-121-2"></span>switches to SOAD\_SOCON\_ONLINE

**Pre-compile time** X All Variants

given DoIPInterface instance

**Link time** –

**Post-build time** –

122 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Range** DOIP\_AUTOMATIC\_ANNOUNCE AUTOMATIC announcement DOIP\_ONTRIGGER\_ ANNOUNCE

• Automatic: As soon as the underlying UDP vehicle announcement connection

• OnTrigger: As soon as the API DoIP\_TriggerVehicleAnnouncement is called for the

<span id="page-121-4"></span>TRIGGERED announcement

**Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**nouncementStart** d

<span id="page-122-1"></span>**[ECUC\_DoIP\_00098] Definition of EcucIntegerParamDef DoIPInterfaceId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-122-3"></span>**[ECUC\_DoIP\_00012] Definition of EcucIntegerParamDef DoIPMaxTesterConnec-**

**Description** Maximum amount of tester connections that shall be maintained at one time before

**Link time** –

**Post-build time** –

<span id="page-122-5"></span>**[ECUC\_DoIP\_00013] Definition of EcucBooleanParamDef DoIPUseMacAddress**

**Description** Provided the information if a configured EID at vehicle identification response/vehicle

<span id="page-122-4"></span>5

123 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

identification/announcement.

announcement is used or the MAC address. TRUE: Use MAC Address instead of EID for Vehicle identification/announcement. FALSE: Use configured EID for vehicle

**Pre-compile time** X All Variants

<span id="page-122-2"></span>alive check is performed.

**Description** This parameter is an identifier of the DoIPInterface. The value of this parameter will be

**Pre-compile time** X All Variants

<span id="page-122-0"></span>assigned to the symbolic name derived from the container short name.

**Parameter Name** DoIPInterfaceId **Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 1

**Value Configuration Class**

c

c

**tions** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 1

**Value Configuration Class**

**ForIdentification** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 1

**Parameter Name** DoIPUseMacAddressForIdentification

**Parameter Name** DoIPMaxTesterConnections

**Type** EcucIntegerParamDef

4

<span id="page-123-1"></span>**[ECUC\_DoIP\_00016] Definition of EcucBooleanParamDef DoIPUseVehicleIdenti-**

**Description** Defines if the optional VIN/GID synchronization status is used additionally in the vehicle

**Pre-compile time** X All Variants

<span id="page-123-0"></span>identification/announcement.

**Link time** –

<span id="page-123-2"></span>**Post-build time** –

<span id="page-123-3"></span>**[ECUC\_DoIP\_00094] Definition of EcucIntegerParamDef DoIPVehicleAnnounce-**

**Description** Number of vehicle announcement messages on IP address assignment. Represents parameter A\_DoIP\_Announce\_Num of ISO 13400-2.

**Link time** –

**Post-build time** –

124 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

dependency: DoIPEid

**Parameter Name** DoIPUseVehicleIdentificationSyncStatus

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [DoIPInterface](#page-117-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** DoIPVehicleAnnouncementCount

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**mentCount** d

**Value Configuration Class**

**ficationSyncStatus** d

c

c

c

<span id="page-124-1"></span>**[ECUC\_DoIP\_00007] Definition of EcucFloatParamDef DoIPVehicleAnnounce-**

<span id="page-124-0"></span>Represents parameter A\_DoIP\_Announce\_Interval of ISO 13400-2.

**Pre-compile time** X All Variants

**Description** Time to wait in [s] for sending subsequent vehicle anouncement messages.

**Link time** –

**Post-build time** –

125 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**mentInterval** d

**Parameter Name** DoIPVehicleAnnouncementInterval

**Parent Container** [DoIPInterface](#page-117-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Value Configuration Class**

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

DoIPFurtherActionByteCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPProtocolVersion: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPUseVehicleIdentificationSyncStatus: EcucBooleanParamDef

> DoIPInterfaceAnnouncementStart: EcucEnumerationParamDef defaultValue = DOIP\_AUTOMATIC\_ANNOUNCE

DoIPEid: EcucIntegerParamDef

**Figure 10.4: [DoIPInterface](#page-117-1)**

126 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

max = 281474976710655 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

+parameter

+parameter

DoIPGeneralInactivityTime: EcucFloatParamDef

DoIPVehicleAnnouncementCount: EcucIntegerParamDef

DoIPMaxTesterConnections: EcucIntegerParamDef

DoIPUseMacAddressForIdentification: EcucBooleanParamDef

> min = 0 max = INF

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

+subContainer

min = 1 max = 255

DoIPConnections: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPInterfaceActLineCtrl: EcucBooleanParamDef

+subContainer

+subContainer

+parameter

+parameter

+parameter

DoIPInterface: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> DoIPChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

> > DoIPFurtherActionByteDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

> > > +literal

+literal

DOIP\_ONTRIGGER\_ANNOUNCE: EcucEnumerationLiteralDef

DOIP\_AUTOMATIC\_ANNOUNCE: EcucEnumerationLiteralDef

DoIPVehicleAnnouncementInterval: EcucFloatParamDef

DoIPInitialInactivityTime: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = INF

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

DoIPInitialVehicleAnnouncementTime: EcucFloatParamDef

DoIPAliveCheckResponseTimeout: EcucFloatParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+subContainer

+subContainer

min = 0 max = INF

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

min = 0 max = 255

+parameter

DoIPInterfaceId: EcucIntegerParamDef

symbolicNameValue = true

of the PduR. If the parameter is not configured the channel is for

**[ECUC\_DoIP\_00069] Definition of EcucParamConfContainerDef DoIPChannel** d

[DoIPPduRRxPdu](#page-127-1) 0..1 This container contains the Rx Pdus to connect with the Rx Pdus of the PduR. [DoIPPduRTxPdu](#page-129-1) 0..1 This container contains the Tx Pdus to connect with the Tx Pdus

<span id="page-126-3"></span>**[ECUC\_DoIP\_00070] Definition of EcucReferenceDef DoIPChannelSARef** d

<span id="page-126-5"></span>**[ECUC\_DoIP\_00071] Definition of EcucReferenceDef DoIPChannelTARef** d

127 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-126-2"></span>functional addressing.

<span id="page-126-0"></span>**10.2.9 DoIPChannel**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

c

<span id="page-126-1"></span>**Container Name** DoIPChannel **Parent Container** [DoIPInterface](#page-117-1)

**Post-Build Variant Multiplicity** false

**Description** Configuration of one DoIPChannel.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DoIPChannelSARef **Parent Container** [DoIPChannel](#page-126-1)

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency**

**Scope / Dependency**

**Post-Build Variant Value** false

**Description** Reference to the DoIPTester.

**Type** Reference to [DoIPTester](#page-153-1)

<span id="page-126-4"></span>**Parameter Name** DoIPChannelTARef **Parent Container** [DoIPChannel](#page-126-1)

**Description** Reference to the target address.

**Type** Reference to [DoIPTargetAddress](#page-133-2)

[DoIPChannelSARef](#page-126-2) 1 [\[ECUC\\_DoIP\\_00070\]](#page-126-3) [DoIPChannelTARef](#page-126-4) 1 [\[ECUC\\_DoIP\\_00071\]](#page-126-5)

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DoIPPduRRxPduId: EcucIntegerParamDef

+destination

EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPPduRTxPduId: EcucIntegerParamDef

+destination

+destination

DOIP\_IFPDU: EcucEnumerationLiteralDef

DOIP\_TPPDU: EcucEnumerationLiteralDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

upperMultiplicity = 1 DoIPChannelTARef:

+parameter

+reference

+reference

+reference

DoIPPduRRxPduRef: EcucReferenceDef

DoIPPduRTxPduRef: EcucReferenceDef

> min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

<span id="page-127-1"></span>**Figure 10.5: [DoIPChannel](#page-126-1)**

**[ECUC\_DoIP\_00055] Definition of EcucParamConfContainerDef DoIPPduRRx**

128 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Description** This container contains the Rx Pdus to connect with the Rx Pdus of the PduR.

+literal

+literal

DoIPPduRRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

DoIPChannelSARef: EcucReferenceDef lowerMultiplicity = 1

+destination

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

DoIPChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

<span id="page-127-0"></span>**10.2.10 DoIPPduRRxPdu**

**Configuration Parameters**

**Container Name** DoIPPduRRxPdu **Parent Container** [DoIPChannel](#page-126-1)

**Pdu** d

DoIPPduRTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> DoIPPduType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = DOIP\_TPPDU

+parameter

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Included Parameters**

**No Included Containers**

**Parameter Name** DoIPPduRRxPduId **Parent Container** [DoIPPduRRxPdu](#page-127-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DoIPPduRRxPduRef **Parent Container** [DoIPPduRRxPdu](#page-127-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

c

c

c

**Parameter Name Multiplicity ECUC ID**

[DoIPPduRRxPduId](#page-128-0) 1 [\[ECUC\\_DoIP\\_00057\]](#page-128-1) [DoIPPduRRxPduRef](#page-128-2) 1 [\[ECUC\\_DoIP\\_00058\]](#page-128-3)

<span id="page-128-1"></span>**[ECUC\_DoIP\_00057] Definition of EcucIntegerParamDef DoIPPduRRxPduId** d

<span id="page-128-0"></span>**Pre-compile time** X All Variants

**Description** The DoIPPduRRxPduId is required by the API call DoIP\_TpCancelReceive.

**Link time** –

**Post-build time** –

<span id="page-128-3"></span>**[ECUC\_DoIP\_00058] Definition of EcucReferenceDef DoIPPduRRxPduRef** d

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

129 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

<span id="page-128-2"></span>COM-Stack.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**[ECUC\_DoIP\_00056] Definition of EcucParamConfContainerDef DoIPPduRTxPdu**

**Description** This container contains the Tx Pdus to connect with the Tx Pdus of the PduR. If the

<span id="page-129-3"></span>**[ECUC\_DoIP\_00060] Definition of EcucIntegerParamDef DoIPPduRTxPduId** d

**Description** The DoIPPduRTxPduId is required by DoIP\_TpTransmit or DoIP\_IfTransmit and DoIP\_

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-129-2"></span>TpCancelTransmit.

<span id="page-129-4"></span>withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-129-5"></span>**[ECUC\_DoIP\_00075] Definition of EcucEnumerationParamDef DoIPPduType** d

**Description** API Type to use for communication with PduR. DOIP\_IFPDU for UUDT messages, DOIP\_TPPDU for all other diagnostic messages. 5

130 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[DoIPPduRTxPduId](#page-129-2) 1 [\[ECUC\\_DoIP\\_00060\]](#page-129-3) [DoIPPduType](#page-129-4) 0..1 [\[ECUC\\_DoIP\\_00075\]](#page-129-5) [DoIPPduRTxPduRef](#page-130-2) 1 [\[ECUC\\_DoIP\\_00059\]](#page-130-3)

<span id="page-129-1"></span>parameter is not configured the channel is for functional addressing.

<span id="page-129-0"></span>**10.2.11 DoIPPduRTxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** DoIPPduRTxPdu **Parent Container** [DoIPChannel](#page-126-1)

**Parameter Name** DoIPPduRTxPduId **Parent Container** [DoIPPduRTxPdu](#page-129-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DoIPPduType **Parent Container** [DoIPPduRTxPdu](#page-129-1)

d

c

c

4

<span id="page-130-4"></span>DOIP\_TPPDU DOIP\_TPPDU for all other diagnostic messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-130-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Range** DOIP\_IFPDU DOIP\_IFPDU for UUDT messages,

<span id="page-130-3"></span>**[ECUC\_DoIP\_00059] Definition of EcucReferenceDef DoIPPduRTxPduRef** d

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**[ECUC\_DoIP\_00032] Definition of EcucParamConfContainerDef DoIPConnec-**

**Description** Container contains all lower layer connection specific information, i.e. the single Pdu References and Handle IDs to the SoAd.

131 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**tions** d

**Default value** [DOIP\\_TPPDU](#page-130-4)

**Scope / Dependency** scope: local

**Parameter Name** DoIPPduRTxPduRef **Parent Container** [DoIPPduRTxPdu](#page-129-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** DoIPConnections **Parent Container** [DoIPInterface](#page-117-1)

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-130-0"></span>**10.2.12 DoIPConnections**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Value Configuration Class**

<span id="page-130-2"></span>COM-Stack.

**Type** EcucEnumerationParamDef

**No Included Parameters**

[DoIPUdpVehicleAnnouncement](#page-141-1)

[Connection](#page-141-1)

c

**Container Name Multiplicity Scope / Dependency**

[DoIPTargetAddress](#page-133-2) 1..65535 This container describes a possible TargetAddress that is

[DoIPTcpConnection](#page-134-0) 2..255 This container describes a TCP connection to the lower layer So Ad module. [DoIPUdpConnection](#page-138-1) 1..255 This Container describes a Udp connection to the lower layer So Ad module.

132 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

supported by DoIP.

lower layer SoAd module.

0..255 This container describes the UDP multicast connections to the

**Included Containers**

DoIPSoAdTcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdTcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdUdpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdUdpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPTargetAddressValue: EcucIntegerParamDef

min = 0 max = 65535

min = 0 max = 4294967295 withAuto = true symbolicNameValue = true

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

+destination

+parameter

+reference

DoIPSoAdUdpVehicleAnnouncementTxPduId: EcucIntegerParamDef

DoIPSoAdUdpVehicleAnnouncementTxPduRef: EcucReferenceDef

DoIPConnections: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPTcpConnection: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 255

DoIPUdpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: [DoIPConnections](#page-130-1)**

133 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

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

<span id="page-133-0"></span>**10.2.13 DoIPTargetAddress**

<span id="page-133-2"></span>**Container Name** DoIPTargetAddress **Parent Container** [DoIPConnections](#page-130-1)

**Parameter Name** DoIPTargetAddressValue **Parent Container** [DoIPTargetAddress](#page-133-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-133-1"></span>**10.2.14 DoIPTcpConnection**

**Description** Valid Target Address of a DoIP target address.

**dress** d

c

c

**nection** d

**Value** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**[ECUC\_DoIP\_00053] Definition of EcucParamConfContainerDef DoIPTargetAd-**

<span id="page-133-4"></span>**[ECUC\_DoIP\_00054] Definition of EcucIntegerParamDef DoIPTargetAddress**

**[ECUC\_DoIP\_00045] Definition of EcucParamConfContainerDef DoIPTcpCon-**

134 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-133-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This container describes a possible TargetAddress that is supported by DoIP.

**Parameter Name Multiplicity ECUC ID**

[DoIPTargetAddressValue](#page-133-3) 1 [\[ECUC\\_DoIP\\_00054\]](#page-133-4)

<span id="page-134-0"></span>**Container Name** DoIPTcpConnection **Parent Container** [DoIPConnections](#page-130-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Assignment** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SecurityRequired** d

c

c

**Description** This container describes a TCP connection to the lower layer SoAd module.

[DoIPRequestAddressAssignment](#page-134-1) 1 [\[ECUC\\_DoIP\\_00095\]](#page-134-2) [DoIPTcpConnectionSecurityRequired](#page-134-3) 0..1 [\[ECUC\\_DoIP\\_00097\]](#page-134-4)

[DoIPSoAdTcpRxPdu](#page-135-1) 1 This container describes a Rx PDU received via SoAd over TCP [DoIPSoAdTcpTxPdu](#page-137-0) 1 This container describes a Tx PDU sent via SoAd over TCP

<span id="page-134-2"></span>**[ECUC\_DoIP\_00095] Definition of EcucBooleanParamDef DoIPRequestAddress**

**Parent Container** [DoIPTcpConnection,](#page-134-0) [DoIPUdpConnection,](#page-138-1) [DoIPUdpVehicleAnnouncementConnection](#page-141-1) **Description** The DoIP module shall request IP address assignment by calling SoAd\_RequestIpAddr

<span id="page-134-1"></span>Assignment() for the TcpIpLocalAddr related to this DoIpConnection.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Indicates if the associated TCP socket uses a secure connection (e.g. TLS)

<span id="page-134-4"></span>**[ECUC\_DoIP\_00097] Definition of EcucBooleanParamDef DoIPTcpConnection**

<span id="page-134-3"></span>5

135 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DoIPRequestAddressAssignment

**Parameter Name** DoIPTcpConnectionSecurityRequired

**Parent Container** [DoIPTcpConnection](#page-134-0)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Type** EcucBooleanParamDef

4

DoIPSoAdTcpTxPduRef: EcucReferenceDef

+parameter

DoIPSoAdTcpTxPduId: EcucIntegerParamDef

<span id="page-135-1"></span>**Figure 10.7: [DoIPTcpConnection](#page-134-0)**

**[ECUC\_DoIP\_00080] Definition of EcucParamConfContainerDef DoIPSoAdTcpRx**

136 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Description** This container describes a Rx PDU received via SoAd over TCP

[DoIPSoAdTcpRxPduId](#page-136-1) 1 [\[ECUC\\_DoIP\\_00082\]](#page-136-2) [DoIPSoAdTcpRxPduRef](#page-136-3) 1 [\[ECUC\\_DoIP\\_00083\]](#page-136-4)

**Parameter Name Multiplicity ECUC ID**

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

ISO13400\_2\_2019 is enabled.

dependency: DoIPTcpConnectionSecurityRequired shall only be enabled if DoIP\_

DoIPSoAdTcpRxPduId: EcucIntegerParamDef

DoIPSoAdTcpRxPduRef: EcucReferenceDef

+reference +destination

+destination

min = 0 max = 65535 withAuto = true symbolicNameValue = true

**Scope / Dependency** scope: local

DoIPTcpConnection: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 255

DoIPSoAdTcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

<span id="page-135-0"></span>**10.2.15 DoIPSoAdTcpRxPdu**

**Container Name** DoIPSoAdTcpRxPdu **Parent Container** [DoIPTcpConnection](#page-134-0)

**Pdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

DoIPSoAdTcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

c

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

<span id="page-136-2"></span>**[ECUC\_DoIP\_00082] Definition of EcucIntegerParamDef DoIPSoAdTcpRxPduId**

**Description** The DoIPSoAdTcpRxPduId is required by the API call DoIP\_SoAdTpRxIndication to

**Pre-compile time** X All Variants

<span id="page-136-1"></span>receive I-PDUs from the SoAd.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-136-4"></span>**[ECUC\_DoIP\_00083] Definition of EcucReferenceDef DoIPSoAdTcpRxPduRef** d

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**[ECUC\_DoIP\_00081] Definition of EcucParamConfContainerDef DoIPSoAdTcpTx**

137 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

<span id="page-136-3"></span>COM-Stack.

c

d

c

c

**Pdu** d

**Parameter Name** DoIPSoAdTcpRxPduId **Parent Container** [DoIPSoAdTcpRxPdu](#page-135-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DoIPSoAdTcpRxPduRef **Parent Container** [DoIPSoAdTcpRxPdu](#page-135-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-136-0"></span>**10.2.16 DoIPSoAdTcpTxPdu**

<span id="page-137-0"></span>**Container Name** DoIPSoAdTcpTxPdu **Parent Container** [DoIPTcpConnection](#page-134-0)

**Parameter Name** DoIPSoAdTcpTxPduId **Parent Container** [DoIPSoAdTcpTxPdu](#page-137-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DoIPSoAdTcpTxPduRef **Parent Container** [DoIPSoAdTcpTxPdu](#page-137-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Description** This container describes a Tx PDU sent via SoAd over TCP

**Parameter Name Multiplicity ECUC ID**

[DoIPSoAdTcpTxPduId](#page-137-1) 1 [\[ECUC\\_DoIP\\_00085\]](#page-137-2) [DoIPSoAdTcpTxPduRef](#page-137-3) 1 [\[ECUC\\_DoIP\\_00084\]](#page-137-4)

<span id="page-137-2"></span>**[ECUC\_DoIP\_00085] Definition of EcucIntegerParamDef DoIPSoAdTcpTxPduId** d

**Description** The DoIPSoAdTcpTxPduId is required by the API call DoIP\_SoAdTpTxConfirmation

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-137-4"></span>**[ECUC\_DoIP\_00084] Definition of EcucReferenceDef DoIPSoAdTcpTxPduRef** d

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

138 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

<span id="page-137-3"></span>COM-Stack.

<span id="page-137-1"></span>that is called by the SoAd to confirm that the IPdu has been transmitted successfully.

<span id="page-138-0"></span>**10.2.17 DoIPUdpConnection**

**Container Name** DoIPUdpConnection **Parent Container** [DoIPConnections](#page-130-1)

**nection** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

DoIPUdpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

DoIPSoAdUdpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

c

**[ECUC\_DoIP\_00052] Definition of EcucParamConfContainerDef DoIPUdpCon-**

[DoIPSoAdUdpRxPdu](#page-139-1) 1 This container describes a Rx PDU received via SoAd over UDP. [DoIPSoAdUdpTxPdu](#page-140-1) 1 This container describes a Tx PDU sent via SoAd over UDP.

<span id="page-138-2"></span>For parameter table [\[ECUC\\_DoIP\\_00095\]](#page-134-2) [DoIPRequestAddress](#page-134-1) [Assignment,](#page-134-1) see definition below container [DoIPTcpConnection.](#page-134-0)

> DoIPSoAdUdpRxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

DoIPSoAdUdpRxPduRef: EcucReferenceDef

DoIPSoAdUdpTxPduRef: EcucReferenceDef

DoIPSoAdUdpTxPduId: EcucIntegerParamDef

**Figure 10.8: [DoIPUdpConnection](#page-138-1)**

139 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

+reference

+parameter

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

**Description** This Container describes a Udp connection to the lower layer SoAd module.

[DoIPRequestAddressAssignment](#page-138-2) 1 [\[ECUC\\_DoIP\\_00095\]](#page-134-2)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

DoIPSoAdUdpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

<span id="page-138-1"></span>AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

(from EcucPdu)

<span id="page-139-0"></span>**10.2.18 DoIPSoAdUdpRxPdu**

<span id="page-139-1"></span>**Container Name** DoIPSoAdUdpRxPdu **Parent Container** [DoIPUdpConnection](#page-138-1)

**Parameter Name** DoIPSoAdUdpRxPduId **Parent Container** [DoIPSoAdUdpRxPdu](#page-139-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DoIPSoAdUdpRxPduRef **Parent Container** [DoIPSoAdUdpRxPdu](#page-139-1)

**RxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**[ECUC\_DoIP\_00046] Definition of EcucParamConfContainerDef DoIPSoAdUdp**

<span id="page-139-3"></span>**[ECUC\_DoIP\_00048] Definition of EcucIntegerParamDef DoIPSoAdUdpRxPduId**

**Description** The DoIPSoAdUdpRxPduId is required by the API call DoIP\_SoAdIfRxIndication to

**Pre-compile time** X All Variants

<span id="page-139-2"></span>receive I-PDUs from the SoAd.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-139-5"></span>**[ECUC\_DoIP\_00049] Definition of EcucReferenceDef DoIPSoAdUdpRxPduRef** d

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

<span id="page-139-4"></span>5

140 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

withAuto = true

COM-Stack.

**Description** This container describes a Rx PDU received via SoAd over UDP.

[DoIPSoAdUdpRxPduId](#page-139-2) 1 [\[ECUC\\_DoIP\\_00048\]](#page-139-3) [DoIPSoAdUdpRxPduRef](#page-139-4) 1 [\[ECUC\\_DoIP\\_00049\]](#page-139-5)

**Parameter Name Multiplicity ECUC ID**

4

**[ECUC\_DoIP\_00047] Definition of EcucParamConfContainerDef DoIPSoAdUdp**

<span id="page-140-3"></span>**[ECUC\_DoIP\_00051] Definition of EcucIntegerParamDef DoIPSoAdUdpTxPduId**

**Description** The DoIPSoAdUdpTxPduId is required by the API call DoIP\_SoAdIfTxConfirmation

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

141 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-140-2"></span>that is called by the SoAd to confirm that the IPdu has been transmitted successfully.

**Description** This container describes a Tx PDU sent via SoAd over UDP.

**Parameter Name Multiplicity ECUC ID**

[DoIPSoAdUdpTxPduId](#page-140-2) 1 [\[ECUC\\_DoIP\\_00051\]](#page-140-3) [DoIPSoAdUdpTxPduRef](#page-141-2) 1 [\[ECUC\\_DoIP\\_00050\]](#page-141-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-140-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-140-0"></span>**10.2.19 DoIPSoAdUdpTxPdu**

**Container Name** DoIPSoAdUdpTxPdu **Parent Container** [DoIPUdpConnection](#page-138-1)

**Parameter Name** DoIPSoAdUdpTxPduId **Parent Container** [DoIPSoAdUdpTxPdu](#page-140-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Post-Build Variant Value** true

**Value Configuration Class**

c

**TxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

4

<span id="page-141-3"></span>**[ECUC\_DoIP\_00050] Definition of EcucReferenceDef DoIPSoAdUdpTxPduRef** d

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**[ECUC\_DoIP\_00076] Definition of EcucParamConfContainerDef DoIPUdpVehicle**

**Description** This container describes the UDP multicast connections to the lower layer SoAd

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

1 This container describes the vehicle announcement TxPdu sent

via the SoAd.

<span id="page-141-4"></span>For parameter table [\[ECUC\\_DoIP\\_00095\]](#page-134-2) [DoIPRequestAddressAssignment,](#page-134-1) see def-

142 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

withAuto = true

<span id="page-141-2"></span>COM-Stack.

<span id="page-141-0"></span>**10.2.20 DoIPUdpVehicleAnnouncementConnection**

**Container Name** DoIPUdpVehicleAnnouncementConnection

<span id="page-141-1"></span>module.

**Container Name Multiplicity Scope / Dependency**

inition below container [DoIPTcpConnection.](#page-134-0)

**Parameter Name Multiplicity ECUC ID**

[DoIPRequestAddressAssignment](#page-141-4) 1 [\[ECUC\\_DoIP\\_00095\]](#page-134-2)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**AnnouncementConnection** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[DoIPSoAdUdpVehicle](#page-142-1) [AnnouncementTxPdu](#page-142-1)

c

**Parent Container** [DoIPConnections](#page-130-1)

**Value Configuration Class**

**Parameter Name** DoIPSoAdUdpTxPduRef **Parent Container** [DoIPSoAdUdpTxPdu](#page-140-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

c

c

<span id="page-142-0"></span>**10.2.21 DoIPSoAdUdpVehicleAnnouncementTxPdu**

<span id="page-142-1"></span>**Container Name** DoIPSoAdUdpVehicleAnnouncementTxPdu **Parent Container** [DoIPUdpVehicleAnnouncementConnection](#page-141-1)

**Parameter Name** DoIPSoAdUdpVehicleAnnouncementTxPduId **Parent Container** [DoIPSoAdUdpVehicleAnnouncementTxPdu](#page-142-1)

transmitted successfully.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

143 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Parameter Name Multiplicity ECUC ID**

[DoIPSoAdUdpVehicleAnnouncementTxPduId](#page-142-2) 1 [\[ECUC\\_DoIP\\_00078\]](#page-142-3) [DoIPSoAdUdpVehicleAnnouncementTxPduRef](#page-143-2) 1 [\[ECUC\\_DoIP\\_00079\]](#page-143-3)

**VehicleAnnouncementTxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**AnnouncementTxPduId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

c

c

**[ECUC\_DoIP\_00077] Definition of EcucParamConfContainerDef DoIPSoAdUdp**

<span id="page-142-3"></span>**[ECUC\_DoIP\_00078] Definition of EcucIntegerParamDef DoIPSoAdUdpVehicle**

**Description** The DoIPSoAdUdpVehicleAnnouncementTxPduId is required by the API call DoIP\_So

**Pre-compile time** X All Variants

<span id="page-142-2"></span>AdIfTxConfirmation() that is called by the SoAd to confirm that the IPdu has been

**Description** This container describes the vehicle announcement TxPdu sent via the SoAd.

<span id="page-143-3"></span>**[ECUC\_DoIP\_00079] Definition of EcucReferenceDef DoIPSoAdUdpVehicleAn-**

**Description** Reference to the "global" PDU structure to allow harmonization of handle IDs in the

**[ECUC\_DoIP\_00092] Definition of EcucParamConfContainerDef DoIPFurtherAc-**

**Description** This container describes the Callbackfunction to get the Further Action byte. This

IPInterface container>".

**Parameter Name Multiplicity ECUC ID**

[DoIPFurtherActionByteDirect](#page-144-3) 0..1 [\[ECUC\\_DoIP\\_00093\]](#page-144-4)

144 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-143-1"></span>container shall always be present. If the DoIPFurtherActionByteDirect parameter is not present, the DoIP module will use an RPort of ServiceInterface CallbackGetFurther ActionByte with the name "CBGetFurtherActionByte\_<shortname of enclosing Do

**Parameter Name** DoIPSoAdUdpVehicleAnnouncementTxPduRef **Parent Container** [DoIPSoAdUdpVehicleAnnouncementTxPdu](#page-142-1)

<span id="page-143-2"></span>COM-Stack.

**nouncementTxPduRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**tionByteCallback** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-143-0"></span>**10.2.22 DoIPFurtherActionByteCallback**

**Container Name** DoIPFurtherActionByteCallback

**Parent Container** [DoIPInterface](#page-117-1)

VARIANT-POST-BUILD

<span id="page-144-4"></span>**[ECUC\_DoIP\_00093] Definition of EcucFunctionNameDef DoIPFurtherAction**

**Description** Direct C Callback function to get the OEM specific Further Action Byte for the DoIP

<span id="page-144-2"></span>**Post-build time** –

<span id="page-144-1"></span>**[ECUC\_DoIP\_00102] Definition of EcucParamConfContainerDef DoIPProtocol**

145 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Description** This container defines the protocol version of the DoIP entity.

**Parameter Name Multiplicity ECUC ID**

[DoIP\\_ISO13400\\_2\\_2012](#page-145-0) 1 [\[ECUC\\_DoIP\\_00103\]](#page-145-1) [DoIP\\_ISO13400\\_2\\_2019](#page-145-2) 1 [\[ECUC\\_DoIP\\_00105\]](#page-145-3) [DoIPAnnouncedProtocolVersion](#page-145-4) 1 [\[ECUC\\_DoIP\\_00104\]](#page-145-5)

"CBGetFurtherActionByte" but will call the configured function.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-144-3"></span>vehicle identification response/vehicle announcement. If the DoIPFurtherActionByte Direct parameter is present, the DoIP module will not use an RPort of ServiceInterface

**ByteDirect** d

**Parameter Name** DoIPFurtherActionByteDirect **Parent Container** [DoIPFurtherActionByteCallback](#page-143-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

<span id="page-144-0"></span>**10.2.23 DoIPProtocolVersion**

**Container Name** DoIPProtocolVersion **Parent Container** [DoIPInterface](#page-117-1)

**Value Configuration Class**

c

**Version** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-145-1"></span>**[ECUC\_DoIP\_00103] Definition of EcucBooleanParamDef DoIP\_**

<span id="page-145-0"></span>ISO13400-2:2012 compliant tester using protocol version 0x02.

**Pre-compile time** X All Variants

**Description** If this parameter is enabled, the DoIP entity supports communication with

**Link time** –

**Post-build time** –

**Description** If this parameter is enabled, the DoIP entity supports communication with

**Link time** –

**Post-build time** –

<span id="page-145-5"></span>**[ECUC\_DoIP\_00104] Definition of EcucEnumerationParamDef DoIPAnnounced**

**Description** This parameter defines the used protocol version for vehicle announcements and

DOIP\_ISO13400\_2\_2019 ISO13400-2:2019 5

146 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-145-4"></span>vehicle identification responses if the vehicle identification request contains protocol

<span id="page-145-3"></span>**[ECUC\_DoIP\_00105] Definition of EcucBooleanParamDef DoIP\_**

<span id="page-145-2"></span>ISO13400-2:2019 compliant tester using protocol version 0x03.

**Pre-compile time** X All Variants

**ISO13400\_2\_2012** d

**Value Configuration Class**

**ISO13400\_2\_2019** d

**Value Configuration Class**

**ProtocolVersion** d

**Multiplicity** 1

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DoIP\_ISO13400\_2\_2012 **Parent Container** [DoIPProtocolVersion](#page-144-2)

**Type** EcucBooleanParamDef

**Parameter Name** DoIP\_ISO13400\_2\_2019 **Parent Container** [DoIPProtocolVersion](#page-144-2)

**Type** EcucBooleanParamDef

**Parameter Name** DoIPAnnouncedProtocolVersion

**Type** EcucEnumerationParamDef

version 0xFF.

**Range** DOIP\_ISO13400\_2\_2012 ISO13400-2:2012

**Parent Container** [DoIPProtocolVersion](#page-144-2)

DOIP\_ISO13400\_2\_2012: EcucEnumerationLiteralDef

+literal

+literal

DOIP\_ISO13400\_2\_2019: EcucEnumerationLiteralDef

4

**Link time** –

**Post-build time** –

DoIP\_ISO13400\_2\_2012: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

DoIP\_ISO13400\_2\_2019: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

DoIPAnnouncedProtocolVersion: EcucEnumerationParamDef

**Figure 10.9: [DoIPProtocolVersion](#page-144-2)**

**[ECUC\_DoIP\_00030] Definition of EcucParamConfContainerDef DoIPRoutingAc-**

**Description** This container describes the routing activation possibilities by representing for each

147 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Parameter Name Multiplicity ECUC ID**

[DoIPRoutingActivationNumber](#page-147-0) 1 [\[ECUC\\_DoIP\\_00033\]](#page-147-1) [DoIPRoutingActivationSecurityRequired](#page-147-2) 0..1 [\[ECUC\\_DoIP\\_00096\]](#page-147-3) [DoIPTargetAddressRef](#page-148-0) 1..65535 [\[ECUC\\_DoIP\\_00034\]](#page-148-1)

according references to the activated diagnostic messages.

<span id="page-146-1"></span>container a possible routing activation request message to the DoIP entity and the

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

DoIPProtocolVersion: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-146-0"></span>**10.2.24 DoIPRoutingActivation**

**Container Name** DoIPRoutingActivation

**Parent Container** [DoIPInterface](#page-117-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**tivation** d

**Scope / Dependency** scope: local

**Value Configuration Class**

c

0..1 Container describes the Callbackfunction to call on a Routing

0..1 Container describes the Callbackfunction to call on a Routing

container.

<span id="page-147-0"></span>container.

<span id="page-147-1"></span>**[ECUC\_DoIP\_00033] Definition of EcucIntegerParamDef DoIPRoutingActivation**

**Description** Identifies the Routing activation Number which is received for a DoIP routing activation

<span id="page-147-3"></span>**[ECUC\_DoIP\_00096] Definition of EcucBooleanParamDef DoIPRoutingActivation**

148 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-147-2"></span>**Post-build time** X VARIANT-POST-BUILD

Activation Request for Authentication. If this container is configured but the DoIPRoutingActivationAuthenticationFunc parameter is not present, the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<RoutingActivation>RoutingActivation". <Routing Activation> is the ShortName of the DoIPRoutingActiviation

Activation Request for Confirmation. If this container is configured but the DoIPRoutingActivationConfirmationFunc parameter is not present the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<RoutingActivation>RoutingActivation". <Routing Activation> is the ShortName of the DoIPRoutingActiviation

**Included Containers**

[DoIPRoutingActivation](#page-149-1) [AuthenticationCallback](#page-149-1)

[DoIPRoutingActivation](#page-151-1) [ConfirmationCallback](#page-151-1)

c

c

c

**Number** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DoIPRoutingActivationNumber **Parent Container** [DoIPRoutingActivation](#page-146-1)

**Parameter Name** DoIPRoutingActivationSecurityRequired

**Description** Indicates if a routing activation requires a secure TCP connection

**Parent Container** [DoIPRoutingActivation](#page-146-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**SecurityRequired** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

request message.

<span id="page-148-1"></span>**[ECUC\_DoIP\_00034] Definition of EcucReferenceDef DoIPTargetAddressRef** d

**Description** Reference to all DoIPTargetAddress which are activated on this Routing activation.

149 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-148-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** DoIPTargetAddressRef **Parent Container** [DoIPRoutingActivation](#page-146-1)

**Type** Reference to [DoIPTargetAddress](#page-133-2)

**Multiplicity** 1..65535

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

DoIPRoutingActivationConfirmationFunc: EcucFunctionNameDef

DoIPRoutingActivationConfirmationReqLength: EcucIntegerParamDef

DoIPRoutingActivationConfirmationResLength: EcucIntegerParamDef

DoIPRoutingActivationAuthenticationFunc: EcucFunctionNameDef

DoIPRoutingActivationAuthenticationReqLength: EcucIntegerParamDef

DoIPRoutingActivationAuthenticationResLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

min = 0 max = 4

+destination

+parameter

+parameter

+parameter

min = 0 max = 4

min = 0 max = 4

+parameter

+parameter

+parameter

min = 0 max = 4

lowerMultiplicity = 0 upperMultiplicity = 1

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

DoIPRoutingActivationNumber: EcucIntegerParamDef

DoIPRoutingActivationConfirmationCallback: EcucParamConfContainerDef

DoIPRoutingActivationAuthenticationCallback: EcucParamConfContainerDef

DoIPRoutingActivationSecurityRequired: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.10: [DoIPRoutingActivation](#page-146-1)**

**[ECUC\_DoIP\_00035] Definition of EcucParamConfContainerDef DoIPRoutingAc-**

**Description** Container describes the Callbackfunction to call on a Routing Activation Request for

150 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

IPRoutingActiviation container.

<span id="page-149-1"></span>Authentication. If this container is configured but the DoIPRoutingActivation AuthenticationFunc parameter is not present, the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<Routing Activation>RoutingActivation". <RoutingActivation> is the ShortName of the Do

lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTargetAddressRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255

+parameter

+reference

+subContainer

+subContainer

+parameter

<span id="page-149-0"></span>**10.2.25 DoIPRoutingActivationAuthenticationCallback**

**Container Name** DoIPRoutingActivationAuthenticationCallback

**tivationAuthenticationCallback** d

**Configuration Parameters**

**Parent Container** [DoIPRoutingActivation](#page-146-1)

**Included Parameters**

**No Included Containers**

**AuthenticationFunc** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**AuthenticationReqLength** d

**Multiplicity** 1

**Range** 0 .. 4

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

**Type** EcucFunctionNameDef

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DoIPRoutingActivationAuthenticationFunc **Parent Container** [DoIPRoutingActivationAuthenticationCallback](#page-149-1)

[DoIPRoutingActivationAuthenticationFunc](#page-150-0) 0..1 [\[ECUC\\_DoIP\\_00039\]](#page-150-1) [DoIPRoutingActivationAuthenticationReqLength](#page-150-2) 1 [\[ECUC\\_DoIP\\_00040\]](#page-150-3) [DoIPRoutingActivationAuthenticationResLength](#page-151-2) 1 [\[ECUC\\_DoIP\\_00041\]](#page-151-3)

<span id="page-150-1"></span>**[ECUC\_DoIP\_00039] Definition of EcucFunctionNameDef DoIPRoutingActivation**

**Description** Direct C Callback function to trigger the authentication function for routing activation. If

call the configured function.

**Post-build time** –

**Post-build time** –

**Parameter Name** DoIPRoutingActivationAuthenticationReqLength **Parent Container** [DoIPRoutingActivationAuthenticationCallback](#page-149-1)

handled to the API.

<span id="page-150-3"></span>**[ECUC\_DoIP\_00040] Definition of EcucIntegerParamDef DoIPRoutingActivation**

**Description** Describes the amount of bytes used to handle to the authentication function on routing

5

151 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-150-0"></span>the DoIPRoutingActivationAuthenticationFunc parameter is present, the DoIP module will not use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation but

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

activation. If 0 is configured as length the parameter AuthenticationReqData will not be

VARIANT-POST-BUILD

<span id="page-150-2"></span>VARIANT-POST-BUILD

<span id="page-151-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-151-3"></span>**[ECUC\_DoIP\_00041] Definition of EcucIntegerParamDef DoIPRoutingActivation**

**Description** Describes the amount of bytes used to read by the authentication function on routing

**Post-build time** –

**[ECUC\_DoIP\_00061] Definition of EcucParamConfContainerDef DoIPRoutingAc-**

**Description** Container describes the Callbackfunction to call on a Routing Activation Request for

152 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Post-build time** –

**Parameter Name** DoIPRoutingActivationAuthenticationResLength **Parent Container** [DoIPRoutingActivationAuthenticationCallback](#page-149-1)

<span id="page-151-0"></span>**10.2.26 DoIPRoutingActivationConfirmationCallback**

**Container Name** DoIPRoutingActivationConfirmationCallback

container.

fetched via the API.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

activation. If 0 is configured as length the parameter AuthenticationResData will not be

<span id="page-151-1"></span>Confirmation. If this container is configured but the DoIPRoutingActivationConfirmation Func parameter is not present the DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name "CB<RoutingActivation>Routing Activation". <RoutingActivation> is the ShortName of the DoIPRoutingActiviation

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Default value** – **Post-Build Variant Value** false

**AuthenticationResLength** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 4 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**tivationConfirmationCallback** d

**Configuration Parameters**

**Parent Container** [DoIPRoutingActivation](#page-146-1)

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Included Parameters**

**No Included Containers**

**ConfirmationFunc** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**ConfirmationReqLength** d

**Multiplicity** 1

**Range** 0 .. 4

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

**Type** EcucFunctionNameDef

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DoIPRoutingActivationConfirmationFunc **Parent Container** [DoIPRoutingActivationConfirmationCallback](#page-151-1)

[DoIPRoutingActivationConfirmationFunc](#page-152-0) 0..1 [\[ECUC\\_DoIP\\_00036\]](#page-152-1) [DoIPRoutingActivationConfirmationReqLength](#page-152-2) 1 [\[ECUC\\_DoIP\\_00037\]](#page-152-3) [DoIPRoutingActivationConfirmationResLength](#page-153-2) 1 [\[ECUC\\_DoIP\\_00038\]](#page-153-3)

<span id="page-152-1"></span>**[ECUC\_DoIP\_00036] Definition of EcucFunctionNameDef DoIPRoutingActivation**

**Description** Direct C Callback function to trigger the confirmation function for routing activation. If

**Post-build time** –

**Post-build time** –

**Parameter Name** DoIPRoutingActivationConfirmationReqLength **Parent Container** [DoIPRoutingActivationConfirmationCallback](#page-151-1)

handled to the API.

<span id="page-152-3"></span>**[ECUC\_DoIP\_00037] Definition of EcucIntegerParamDef DoIPRoutingActivation**

**Description** Describes the amount of bytes used to handle to the confirmation function on routing

5

153 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

the configured function.

<span id="page-152-0"></span>the DoIPRoutingActivationConfirmationFunc parameter is present the DoIP module will not use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation but call

VARIANT-POST-BUILD

<span id="page-152-2"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

activation. If 0 is configured as length the parameter ConfirmedReqData will not be

<span id="page-153-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-153-3"></span>**[ECUC\_DoIP\_00038] Definition of EcucIntegerParamDef DoIPRoutingActivation**

**Description** Describes the amount of bytes used to read by the confirmation function on routing

**Post-build time** –

**[ECUC\_DoIP\_00031] Definition of EcucParamConfContainerDef DoIPTester** d

**Description** This container describes the properties of the possible connectable Tester for the DoIP

154 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Post-build time** –

**Parameter Name** DoIPRoutingActivationConfirmationResLength **Parent Container** [DoIPRoutingActivationConfirmationCallback](#page-151-1)

fetched via the API.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

activation. If 0 is configured as length the parameter ConfirmedResData will not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Default value** – **Post-Build Variant Value** false

**ConfirmationResLength** d

**Multiplicity** 1

**Value Configuration Class**

<span id="page-153-0"></span>**10.2.27 DoIPTester**

**Configuration Parameters**

**Range** 0 .. 4 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** DoIPTester **Parent Container** [DoIPInterface](#page-117-1)

**Post-Build Variant Multiplicity** false

<span id="page-153-1"></span>entity.

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Included Parameters**

**No Included Containers**

c

c

c

**Nack** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DoIPNumByteDiagAckNack

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [DoIPTester](#page-153-1)

**Scope / Dependency** scope: local

**Parameter Name** DoIPTesterSA **Parent Container** [DoIPTester](#page-153-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

[DoIPNumByteDiagAckNack](#page-154-0) 1 [\[ECUC\\_DoIP\\_00042\]](#page-154-1) [DoIPTesterSA](#page-154-2) 1 [\[ECUC\\_DoIP\\_00043\]](#page-154-3) [DoIPRoutingActivationRef](#page-155-1) 1..255 [\[ECUC\\_DoIP\\_00062\]](#page-155-2)

<span id="page-154-1"></span>**[ECUC\_DoIP\_00042] Definition of EcucIntegerParamDef DoIPNumByteDiagAck**

**Description** Specifies the number of original Diagnostic request bytes the DoIP entity responses on a NACK of a diagnostic response message to the Tester.

<span id="page-154-3"></span>**[ECUC\_DoIP\_00043] Definition of EcucIntegerParamDef DoIPTesterSA** d

**Description** Source Address of the Tester sent via routing activation or diagnostic message.

155 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-154-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-154-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

<span id="page-155-2"></span>**[ECUC\_DoIP\_00062] Definition of EcucReferenceDef DoIPRoutingActivationRef**

**Description** Reference to a DoIPRoutingActivation describing the possible routing activations of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DoIPNumByteDiagAckNack: EcucIntegerParamDef

DoIPTesterSA: EcucIntegerParamDef

+destination

min = 0 max = 4294967295

+parameter

+parameter

+reference

min = 0 max = 65535

DoIPRoutingActivationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 255

**Figure 10.11: [DoIPTester](#page-153-1)**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[1\]](#page-10-4).

156 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

**Parameter Name** DoIPRoutingActivationRef

<span id="page-155-1"></span>DoIPTester

**Type** Reference to [DoIPRoutingActivation](#page-146-1)

**Parent Container** [DoIPTester](#page-153-1)

**Scope / Dependency** scope: local

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

<span id="page-155-0"></span>**10.3 Published Information**

**Multiplicity** 1..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-156-1"></span>**A.1 Traceable item history of this document according to**

5

157 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R22-11**

<span id="page-156-2"></span>**A.1.1 Added Specification Items in R22-11**

<span id="page-156-3"></span>**A.1.2 Changed Specification Items in R22-11**

**Number Heading**

[\[SWS\\_DoIP\\_00020\]](#page-63-3) [\[SWS\\_DoIP\\_00022\]](#page-66-2) [\[SWS\\_DoIP\\_00023\]](#page-67-1) [\[SWS\\_DoIP\\_00024\]](#page-68-1) [\[SWS\\_DoIP\\_00025\]](#page-65-5) [\[SWS\\_DoIP\\_00026\]](#page-70-2) [\[SWS\\_DoIP\\_00027\]](#page-70-3) [\[SWS\\_DoIP\\_00031\]](#page-74-1) [\[SWS\\_DoIP\\_00032\]](#page-75-1) [\[SWS\\_DoIP\\_00033\]](#page-76-1) [\[SWS\\_DoIP\\_00037\]](#page-77-1) [\[SWS\\_DoIP\\_00038\]](#page-79-1) [\[SWS\\_DoIP\\_00039\]](#page-82-1) [\[SWS\\_DoIP\\_00040\]](#page-83-2) [\[SWS\\_DoIP\\_00041\]](#page-84-3) [\[SWS\\_DoIP\\_00044\]](#page-84-4) [\[SWS\\_DoIP\\_00045\]](#page-86-3) [\[SWS\\_DoIP\\_00047\]](#page-86-2) [\[SWS\\_DoIP\\_00048\]](#page-87-1) [\[SWS\\_DoIP\\_00049\]](#page-88-3) [\[SWS\\_DoIP\\_00050\]](#page-88-2) [\[SWS\\_DoIP\\_00051\]](#page-89-1)

<span id="page-156-0"></span>**A Change History**

none

4

**Table A.1: Changed Specification Items in R22-11**

158 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

<span id="page-157-0"></span>**A.1.3 Deleted Specification Items in R22-11**

<span id="page-157-1"></span>**A.1.4 Added Constraints in R22-11**

<span id="page-157-2"></span>**A.1.5 Changed Constraints in R22-11**

none

none

none

**Number Heading**

[\[SWS\\_DoIP\\_00054\]](#page-90-3) [\[SWS\\_DoIP\\_00055\]](#page-91-1) [\[SWS\\_DoIP\\_00056\]](#page-94-0) [\[SWS\\_DoIP\\_00057\]](#page-95-0) [\[SWS\\_DoIP\\_00148\]](#page-62-5) [\[SWS\\_DoIP\\_00244\]](#page-80-1) [\[SWS\\_DoIP\\_00245\]](#page-81-1) [\[SWS\\_DoIP\\_00261\]](#page-91-0) [\[SWS\\_DoIP\\_00262\]](#page-93-0) [\[SWS\\_DoIP\\_00263\]](#page-94-1) [\[SWS\\_DoIP\\_00264\]](#page-95-1) [\[SWS\\_DoIP\\_00266\]](#page-63-4) [\[SWS\\_DoIP\\_00267\]](#page-64-4) [\[SWS\\_DoIP\\_00268\]](#page-64-5) [\[SWS\\_DoIP\\_00269\]](#page-64-6) [\[SWS\\_DoIP\\_00270\]](#page-64-7) [\[SWS\\_DoIP\\_00277\]](#page-69-2) [\[SWS\\_DoIP\\_00278\]](#page-69-3) [\[SWS\\_DoIP\\_00287\]](#page-65-2) [\[SWS\\_DoIP\\_00288\]](#page-90-2) [\[SWS\\_DoIP\\_00289\]](#page-97-0) [\[SWS\\_DoIP\\_00290\]](#page-96-0) [\[SWS\\_DoIP\\_91000\]](#page-71-1) [\[SWS\\_DoIP\\_91002\]](#page-72-1)

<span id="page-158-0"></span>**A.1.6 Deleted Constraints in R22-11**

**AUTOSAR Release R23-11**

<span id="page-158-2"></span>**A.2.1 Added Specification Items in R23-11**

<span id="page-158-3"></span>**A.2.2 Changed Specification Items in R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_DoIP\\_00016\]](#page-30-3) [\[SWS\\_DoIP\\_00017\]](#page-30-4) [\[SWS\\_DoIP\\_00019\]](#page-31-1) [\[SWS\\_DoIP\\_00077\]](#page-36-3) [\[SWS\\_DoIP\\_00078\]](#page-36-4) [\[SWS\\_DoIP\\_00110\]](#page-41-2) [\[SWS\\_DoIP\\_00113\]](#page-43-0) [\[SWS\\_DoIP\\_00114\]](#page-42-2) [\[SWS\\_DoIP\\_00141\]](#page-45-2)

[\[SWS\\_DoIP\\_00321\]](#page-27-2) [\[SWS\\_DoIP\\_00322\]](#page-27-3) [\[SWS\\_DoIP\\_00323\]](#page-27-4) [\[SWS\\_DoIP\\_00324\]](#page-28-2) [\[SWS\\_DoIP\\_00325\]](#page-28-3) [\[SWS\\_DoIP\\_00326\]](#page-28-4) [\[SWS\\_DoIP\\_00327\]](#page-28-5) [\[SWS\\_DoIP\\_00330\]](#page-43-2) [\[SWS\\_DoIP\\_00331\]](#page-50-4) [\[SWS\\_DoIP\\_00332\]](#page-45-5)

<span id="page-158-1"></span>**A.2 Traceable item history of this document according to**

**Table A.2: Added Specification Items in R23-11**

**Table A.3: Changed Specification Items in R23-11**

159 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

none

<span id="page-159-0"></span>**A.2.3 Deleted Specification Items in R23-11**

**AUTOSAR Release R24-11**

<span id="page-159-2"></span>**A.3.1 Added Specification Items in R24-11**

[\[SWS\\_DoIP\\_00333\]](#page-27-5) Used DoIP protocol version

<span id="page-159-3"></span>**A.3.2 Changed Specification Items in R24-11**

<span id="page-159-4"></span>**A.3.3 Deleted Specification Items in R24-11**

**Number Heading**

<span id="page-159-1"></span>**A.3 Traceable item history of this document according to**

**Table A.4: Added Specification Items in R24-11**

160 of 160 Document ID 418: AUTOSAR\_CP\_SWS\_DiagnosticOverIP

[\[SWS\\_DoIP\\_91003\]](#page-73-2) Definition of API function DoIP\_AllowNonTlsDoIPConnection

none

none

none