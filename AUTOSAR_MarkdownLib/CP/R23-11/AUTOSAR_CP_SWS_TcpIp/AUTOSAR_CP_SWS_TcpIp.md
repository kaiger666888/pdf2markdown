• Minor corrections and clarifications

• Wildcards descriptions improvement

• Introduction of IND, TCP window scale option, TCP SACK and TLS updates for

• Editorial changes

Charging Interface

• Editorial changes

• Editorial changes

published

5

1 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• Introduction of IPsec

• ARP defensive processing

• Transition OFFLINE to ONLINE

• Introduction of IdsM (DRAFT)

• Add [TcpIp\\_IsConnectionReady](#page-87-0)()

• Minor corrections and clarifications

• Minor corrections and clarifications

• Minor corrections and clarifications

• Changed Document Status from Final to

**Document Title** Specification of TCP/IP Stack

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 617

• Introduction of Transport Layer Security -

4

TLS (DRAFT)

editorial changes

requirements

requirements

• Editorial changes

IPv4/IPv6 frames

requirements

• Editorial changes

communication

• Support for Switch

Auto-Configuration

requirements

5

2 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• Editorial changes

• Editorial changes

• ARP timing improvements

• minor corrections / clarifications /

• Clarifications and corrections of

• Improvements for robustness

• Introduction of diagnostic features

• Support for transmission of fragmented

• Clarifications and corrections of

• Clarifications and corrections of

• Introduction of IPv6 for in-vehicle

Control/Configuration, Semi-Static

• Clarifications and corrections of requirements and sequence charts

• Clarifications and corrections of

• TcpIp generic upper layer support (CDD)

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Added control functions for ARP

• Clarifications and corrections of

• Removed chapter(s) on change

requirements

• Editorial changes

documentation

4

Administration • Initial Release

3 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

AUTOSAR Release Management

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-18-0) 19

[5 Dependencies to other modules](#page-19-0) 20

[6 Requirements Tracing](#page-20-0) 21

[7 Functional specification](#page-23-0) 24

5 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[7.1 System Scalability](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.1 Background & Rationale](#page-23-2) . . . . . . . . . . . . . . . . . . . . 24 [7.1.2 Requirements](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2 Internet Protocol Version 4](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 Internet Protocol \(IPv4\)](#page-25-2) . . . . . . . . . . . . . . . . . . . . . 26 [7.2.2 Address Resolution Protocol \(ARP\)](#page-26-0) . . . . . . . . . . . . . . 27 [7.2.3 Dynamic Configuration of IPv4 Link-Local Addresses \(Auto-IP\)](#page-27-0) 28 [7.2.4 Internet Control Message Protocol \(ICMPv4\)](#page-27-1) . . . . . . . . . 28 [7.3 Internet Protocol Version 6](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.1 Internet Protocol \(IPv6\)](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [7.3.2 Internet Control Message Protocol \(ICMPv6\)](#page-29-1) . . . . . . . . . 30 [7.3.3 Neighbor Discovery Protocol \(NDP\)](#page-29-2) . . . . . . . . . . . . . . 30 [7.4 Internet Protocol Security \(IPsec\)](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [7.5 IP Based Protocols](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.1 Local Address Table](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.2 User Datagram Protocol \(UDP\)](#page-31-2) . . . . . . . . . . . . . . . . . 32 [7.5.3 Transmission Control Protocol \(TCP\)](#page-32-0) . . . . . . . . . . . . . 33 [7.5.4 Transport Layer Security \(TLS\)](#page-33-0) . . . . . . . . . . . . . . . . . 34 [7.5.5 Dynamic Host Configuration Protocol](#page-40-0) . . . . . . . . . . . . . 41 [7.5.5.1 Dynamic Host Configuration Protocol \(DHCPv4\)](#page-40-1) . . 41

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2 Applicability to car domains](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19

[5.1 EthIf](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2 EthSM](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3 Socket Adaptor](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.4 KeyM](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.5 CSM](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6 File structure](#page-19-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6.1 Code file structure](#page-19-7) . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.7 Version check](#page-19-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

[7.5.5.2 Dynamic Host Configuration Protocol \(DHCPv6\)](#page-41-0) . . 42

[7.6 Message Reception](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.7 Message Transmission](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.8 TCP/IP Stack state handling](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.9 Error Classification](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.9.1 Development Errors](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [7.9.2 Runtime Errors](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.9.3 Transient Faults](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.9.4 Production Errors](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.9.5 Extended Production Errors](#page-53-2) . . . . . . . . . . . . . . . . . . . 54 [7.10 Version checking](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.11 Security Events](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[8 API specification](#page-55-0) 56

6 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[8.1 Imported types](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2 Type definitions](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3 Symbol definitions](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.4 Function definitions](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.4.1 General](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.4.1.1 TcpIp\\_Init](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.4.1.2 TcpIp\\_GetVersionInfo](#page-64-2) . . . . . . . . . . . . . . . . . 65 [8.4.2 Core Communication Control](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [8.4.2.1 TcpIp\\_Close](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . 66 [8.4.2.2 TcpIp\\_Bind](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.4.2.3 TcpIp\\_TcpConnect](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [8.4.2.4 TcpIp\\_TcpListen](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69 [8.4.2.5 TcpIp\\_TcpReceived](#page-69-0) . . . . . . . . . . . . . . . . . . 70 [8.4.2.6 TcpIp\\_RequestComMode](#page-69-1) . . . . . . . . . . . . . . . 70 [8.4.3 Extended Communication Control and Information](#page-70-0) . . . . . . 71 [8.4.3.1 TcpIp\\_RequestIpAddrAssignment](#page-70-1) . . . . . . . . . . 71 [8.4.3.2 TcpIp\\_ReleaseIpAddrAssignment](#page-72-0) . . . . . . . . . . . 73 [8.4.3.3 TcpIp\\_ResetIpAssignment](#page-72-1) . . . . . . . . . . . . . . . 73 [8.4.3.4 TcpIp\\_IcmpTransmit](#page-73-0) . . . . . . . . . . . . . . . . . . 74 [8.4.3.5 TcpIp\\_IcmpV6Transmit](#page-74-0) . . . . . . . . . . . . . . . . . 75 [8.4.3.6 TcpIp\\_DhcpReadOption](#page-75-0) . . . . . . . . . . . . . . . . 76 [8.4.3.7 TcpIp\\_DhcpV6ReadOption](#page-76-0) . . . . . . . . . . . . . . 77 [8.4.3.8 TcpIp\\_DhcpWriteOption](#page-77-0) . . . . . . . . . . . . . . . . 78 [8.4.3.9 TcpIp\\_DhcpV6WriteOption](#page-78-0) . . . . . . . . . . . . . . 79 [8.4.3.10 TcpIp\\_ChangeParameter](#page-80-0) . . . . . . . . . . . . . . . 81 [8.4.3.11 TcpIp\\_GetIpAddr](#page-80-1) . . . . . . . . . . . . . . . . . . . . 81 [8.4.3.12 TcpIp\\_GetPhysAddr](#page-81-0) . . . . . . . . . . . . . . . . . . 82 [8.4.3.13 TcpIp\\_GetRemotePhysAddr](#page-82-0) . . . . . . . . . . . . . . 83 [8.4.3.14 TcpIp\\_GetCtrlIdx](#page-83-0) . . . . . . . . . . . . . . . . . . . . 84 [8.4.3.15 TcpIp\\_GetArpCacheEntries](#page-84-0) . . . . . . . . . . . . . . 85 [8.4.3.16 TcpIp\\_GetNdpCacheEntries](#page-85-0) . . . . . . . . . . . . . . 86 [8.4.3.17 TcpIp\\_GetAndResetMeasurementData](#page-86-0) . . . . . . . 87

[8.4.3.18 TcpIp\\_IsConnectionReady](#page-87-1) . . . . . . . . . . . . . . . 88 [8.4.4 Transmission](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.4.4.1 TcpIp\\_UdpTransmit](#page-88-1) . . . . . . . . . . . . . . . . . . . 89 [8.4.4.2 TcpIp\\_TcpTransmit](#page-89-0) . . . . . . . . . . . . . . . . . . . 90

> [8.7.3.3.1 <Up\\_RxIndication>](#page-96-0) . . . . . . . . . . . . . . . 97 [8.7.3.3.2 <Up\\_TcpIpEvent>](#page-96-1) . . . . . . . . . . . . . . . . 97 [8.7.3.3.3 <Up\\_TxConfirmation>](#page-97-0) . . . . . . . . . . . . . . 98 [8.7.3.3.4 <Up\\_TcpAccepted>](#page-97-1) . . . . . . . . . . . . . . . 98 [8.7.3.3.5 <Up\\_TcpConnected>](#page-98-0) . . . . . . . . . . . . . . 99 [8.7.3.3.6 <Up\\_CopyTxData>](#page-98-1) . . . . . . . . . . . . . . . 99 [8.7.3.3.7 <Up\\_LocalIpAddrAssignmentChg>](#page-99-0) . . . . . . 100

[8.7.3.4 <Up\\_IcmpMsgHandler>](#page-100-0) . . . . . . . . . . . . . . . . 101 [8.7.3.5 <Up\\_DADAddressConflict>](#page-100-1) . . . . . . . . . . . . . . 101 [8.7.3.6 <Up\\_TlsGetCurrentTime>](#page-101-0) . . . . . . . . . . . . . . . 102 [8.7.3.7 <Up\\_TlsServerGetPskIdentityHint>](#page-102-0) . . . . . . . . . . 103 [8.7.3.8 <Up\\_TlsClientGetPskIdentity >](#page-103-0) . . . . . . . . . . . . 104 [8.7.3.9 <Up\\_TlsServerGetPskIdentity>](#page-104-0) . . . . . . . . . . . . 105

[8.8 Service Interfaces](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

[9.1 TCP Connection Setup - Client](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . 106 [9.2 TCP Connection Setup - Server](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . 107 [9.3 Reception](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.4 Transmission TCP](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [9.5 Transmission UDP](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [9.6 Connection setup for a TLS server](#page-110-0) . . . . . . . . . . . . . . . . . . . . 111 [9.7 TLS connection assignment to socket](#page-111-0) . . . . . . . . . . . . . . . . . . . 112

[9 Sequence diagrams](#page-105-0) 106

[10 Configuration specification](#page-112-0) 113

7 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[10.1 How to read this chapter](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.2 Containers and configuration parameters](#page-112-2) . . . . . . . . . . . . . . . . . 113 [10.2.1 TcpIp](#page-112-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.2.2 TcpIpGeneral](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [10.2.3 TcpIpIpV4General](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . 119 [10.2.4 TcpIpIpV6General](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . 121

[8.5 Callback notifications](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.5.1 TcpIp\\_RxIndication](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . 91 [8.6 Scheduled functions](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.6.1 Terms and definitions](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . 92 [8.6.2 TcpIp\\_MainFunction](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . 92 [8.7 Expected interfaces](#page-91-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.7.1 Mandatory interfaces](#page-91-4) . . . . . . . . . . . . . . . . . . . . . . 92 [8.7.2 Optional interfaces](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.7.3 Configurable interfaces](#page-93-0) . . . . . . . . . . . . . . . . . . . . . 94 [8.7.3.1 TcpIp\\_<Up>GetSocket](#page-94-0) . . . . . . . . . . . . . . . . . 95 [8.7.3.2 <Up\\_PhysAddrTableChg>](#page-95-0) . . . . . . . . . . . . . . . 96 [8.7.3.3 SocketOwner functions](#page-95-1) . . . . . . . . . . . . . . . . . 96

[10.2.5 TcpIpSecurityEventRefs](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [10.2.6 TcpIpConfig](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.2.7 TcpIpCtrl](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [10.2.8 TcpIpIpVXCtrl](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [10.2.9 TcpIpIpV4Ctrl](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [10.2.10 TcpIpIpV4MtuConfig](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . 134 [10.2.11 TcpIpIpV6Ctrl](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.2.12 TcpIpIpV6MtuConfig](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . 137 [10.2.13 TcpIpDhcpServerConfig](#page-137-0) . . . . . . . . . . . . . . . . . . . . . 138 [10.2.14 TcpIpDhcpAddressAssignment](#page-139-0) . . . . . . . . . . . . . . . . . 140 [10.2.15 TcpIpDuplicateAddressDetectionConfig](#page-140-0) . . . . . . . . . . . . 141 [10.2.16 TcpIpIpConfig](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [10.2.17 TcpIpIpV4Config](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . 143 [10.2.18 TcpIpArpConfig](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . . 144 [10.2.19 TcpIpAutoIpConfig](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.2.20 TcpIpDhcpConfig](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.21 TcpIpIcmpConfig](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.22 TcpIpIcmpMsgHandler](#page-147-0) . . . . . . . . . . . . . . . . . . . . . 148 [10.2.23 TcpIpIpFragmentationConfig](#page-148-0) . . . . . . . . . . . . . . . . . . 149 [10.2.24 TcpIpIpV6Config](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.2.25 TcpIpDhcpV6Config](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . 153 [10.2.26 TcpIpIcmpV6Config](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . 156 [10.2.27 TcpIpIcmpV6MsgHandler](#page-157-0) . . . . . . . . . . . . . . . . . . . . 158 [10.2.28 TcpIpIpV6ConfigExtHeaderFilter](#page-158-0) . . . . . . . . . . . . . . . . 159 [10.2.29 TcpIpIpV6FragmentationConfig](#page-159-0) . . . . . . . . . . . . . . . . . 160 [10.2.30 TcpIpNdpConfig](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.2.31 TcpIpNdpArNudConfig](#page-165-0) . . . . . . . . . . . . . . . . . . . . . 166 [10.2.32 TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-0) . . . . . . . . . . . . 172 [10.2.33 TcpIpNdpPrefixList](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . 176 [10.2.34 TcpIpNdpPrefixListEntry](#page-175-1) . . . . . . . . . . . . . . . . . . . . 176 [10.2.35 TcpIpNdpSlaacConfig](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . 177 [10.2.36 TcpIpLocalAddr](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . 181 [10.2.37 TcpIpAddrAssignment](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . 183 [10.2.38 TcpIpStaticIpAddressConfig](#page-183-0) . . . . . . . . . . . . . . . . . . 184 [10.2.39 TcpIpNvmBlock](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . 186 [10.2.40 TcpIpPhysAddrConfig](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . 187 [10.2.41 TcpIpPhysAddrChgHandler](#page-186-1) . . . . . . . . . . . . . . . . . . . 187 [10.2.42 TcpIpSocketOwnerConfig](#page-188-0) . . . . . . . . . . . . . . . . . . . . 189 [10.2.43 TcpIpSocketOwner](#page-188-1) . . . . . . . . . . . . . . . . . . . . . . . 189 [10.2.44 TcpIpTcpConfig](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . . 195 [10.2.45 TcpIpTcpConfigOptionFilter](#page-201-0) . . . . . . . . . . . . . . . . . . . 202 [10.2.46 TcpIpUdpConfig](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . . . . 203 [10.2.47 TcpIpTlsConfig](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 204 [10.2.48 TcpIpTlsConnectionGroup](#page-204-0) . . . . . . . . . . . . . . . . . . . 205 [10.2.49 TcpIpTlsConnection](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . 207 [10.2.50 TcpIpTlsCiphersuites](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . 213

8 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[10.2.51 TcpIpTlsCiphersuiteDefinition](#page-214-0) . . . . . . . . . . . . . . . . . . 215 [10.2.52 TcpIpTlsCiphersuiteWorker](#page-218-0) . . . . . . . . . . . . . . . . . . . 219 [10.2.53 TcpIpTlsHandshake](#page-223-0) . . . . . . . . . . . . . . . . . . . . . . . 224 [10.2.54 TcpIpTlsCertificateIdentity](#page-229-0) . . . . . . . . . . . . . . . . . . . 230 [10.2.55 TcpIpTlsPskIdentity](#page-232-0) . . . . . . . . . . . . . . . . . . . . . . . 233 [10.2.56 TcpIpIpSecConfigSet](#page-236-0) . . . . . . . . . . . . . . . . . . . . . . 237 [10.2.57 TcpIpEncryptionAlgorithm](#page-238-0) . . . . . . . . . . . . . . . . . . . . 239 [10.2.58 TcpIpEncryptionTransformJobPair](#page-240-0) . . . . . . . . . . . . . . . 241 [10.2.59 TcpIpIntegrityAlgorithm](#page-242-0) . . . . . . . . . . . . . . . . . . . . . 243 [10.2.60 TcpIpIntegrityTransformJobPair](#page-243-0) . . . . . . . . . . . . . . . . 244 [10.2.61 TcpIpSpdEntry](#page-246-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 247 [10.2.62 IKE](#page-251-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 252 [10.2.63 IKEGeneral](#page-252-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 253 [10.2.64 IKEMessageFormat](#page-253-0) . . . . . . . . . . . . . . . . . . . . . . . 254 [10.2.65 IKEConnections](#page-259-0) . . . . . . . . . . . . . . . . . . . . . . . . . 260 [10.2.66 IKEConnection](#page-264-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 265 [10.2.67 IKESession](#page-269-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 270 [10.2.68 IKEChildSaProposal](#page-270-0) . . . . . . . . . . . . . . . . . . . . . . . 271 [10.2.69 IKEIkeSaProposal](#page-272-0) . . . . . . . . . . . . . . . . . . . . . . . . 273 [10.2.70 IKESignatureAuthenticationVariant](#page-274-0) . . . . . . . . . . . . . . . 275 [10.2.71 IKETransforms](#page-277-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 278 [10.2.72 IKEDhTransform](#page-280-0) . . . . . . . . . . . . . . . . . . . . . . . . . 281 [10.2.73 IKEEncrTransform](#page-283-0) . . . . . . . . . . . . . . . . . . . . . . . . 284 [10.2.74 IKEIntegTransform](#page-287-0) . . . . . . . . . . . . . . . . . . . . . . . . 288 [10.2.75 IKEPrfTransform](#page-290-0) . . . . . . . . . . . . . . . . . . . . . . . . . 291 [10.2.76 IKECertificates](#page-292-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 293 [10.2.77 IKECertificate](#page-294-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 295 [10.3 Published Information](#page-295-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 296

9 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-9-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module TCP/IP.

the Ethernet Interface (EthIf) modules.

This specification describes the functionality, API and the configuration for the AU-

The AUTOSAR TCP/IP module offers functionality to send and receive Internet Protocol data. The TCP/IP Stack (TcpIp) is located between the Socket Adaptor (SoAd) and

**Figure 1.1: Extended AUTOSAR Communication Stack**

10 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-11-2) AUTOSAR glossary].

ARP Address Resolution Protocol DAD Duplicate Address Detection DEM Diagnostic Event Manager DET Default Error Tracer

ECC Elliptic Curve Cryptography ECU Electronic Control Unit EthIf Ethernet Interface EthSM Ethernet State Manager HSM Hardware Security Module HTTP HyperText Transfer Protocol

DHCP Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMP Internet Control Message Protocol

IETF Internet Engineering Task Force

IND Inverse Neighbor Discovery IPsec Internet Protocol Security IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol PKI Public Key Infrastructure PRF Pseudo Random Function RNG Random Number Generator

SACK Selective Acknowledgment SNI Server Name Identification

TCP Transmission Control Protocol

TLS Transport Layer Security TP Transport Protocol UDP User Datagram Protocol

SoAd Socket Adaptor

IP Internet Protocol

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Tcp/Ip module

DHCPv4 Dynamic Host Configuration Protocol for Internet Protocol Version 4 DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol Version 6

ICMPv4 Internet Control Message Protocol for Internet Protocol Version 4 ICMPv6 Internet Control Message Protocol for Internet Protocol Version 6

RSA Rivest-Shamir-Adleman. A method using public and private key for data encryption and decryption.

TCP/IP A family of communication protocols used in computer networks

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

11 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-3"></span>[2] Layered Software Architecture

<span id="page-11-5"></span>[4] Specification of Socket Adaptor

<span id="page-11-2"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-4"></span>[3] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-11-6"></span>[5] General Specification of Basic Software Modules

<span id="page-11-7"></span>[6] Requirements on Ethernet Support in AUTOSAR

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_TR\_BSWModuleList

<span id="page-11-10"></span>[9] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_KeyManager

AUTOSAR\_FO\_RS\_IPsecProtocol

<https://rfc-editor.org/rfc/rfc3927.txt>

<https://rfc-editor.org/rfc/rfc1122.txt>

<https://rfc-editor.org/rfc/rfc826.txt>

<https://rfc-editor.org/rfc/rfc791.txt>

<span id="page-11-17"></span>[16] Internet Protocol

<https://www.rfc-editor.org/info/rfc894>

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-11-13"></span>[12] Dynamic Configuration of IPv4 Link-Local Addresses

<span id="page-11-14"></span>[13] Requirements for Internet Hosts - Communication Layers

<span id="page-11-15"></span>[14] An Ethernet Address Resolution Protocol:Or Converting Network Protocol Addresses to 48.bit Ethernet Address for Transmission on Ethernet Hardware

12 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-11-16"></span>[15] A Standard for the Transmission of IP Datagrams over Ethernet Networks

AUTOSAR\_CP\_SWS\_SocketAdaptor

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_Ethernet

<span id="page-11-8"></span>[7] Specification of ECU Configuration

<span id="page-11-9"></span>[8] List of Basic Software Modules

<span id="page-11-11"></span>[10] Specification of Key Manager

<span id="page-11-12"></span>[11] Requirements on IPsec Protocol

<span id="page-12-0"></span>[17] IP DATAGRAM REASSEMBLY ALGORITHMS <https://www.rfc-editor.org/info/rfc815>

<https://www.rfc-editor.org/info/rfc4632>

<https://www.rfc-editor.org/info/rfc1112>

<https://www.rfc-editor.org/info/rfc1191>

<span id="page-12-5"></span>[22] Dynamic Host Configuration Protocol <https://rfc-editor.org/rfc/rfc2131.txt>

<https://rfc-editor.org/rfc/rfc768.txt>

<https://rfc-editor.org/rfc/rfc793.txt>

<https://rfc-editor.org/rfc/rfc5681.txt>

<span id="page-12-10"></span>[27] IP Version 6 Addressing Architecture <https://rfc-editor.org/rfc/rfc4291.txt>

<https://rfc-editor.org/rfc/rfc2464.txt>

<https://rfc-editor.org/rfc/rfc6724.txt>

<https://rfc-editor.org/rfc/rfc5095.txt>

<span id="page-12-16"></span>[33] Path MTU Discovery for IP version 6 <https://rfc-editor.org/rfc/rfc1981.txt>

<https://rfc-editor.org/rfc/rfc4429.txt>

<span id="page-12-15"></span>[32] IPv6 Stateless Address Autoconfiguration <https://rfc-editor.org/rfc/rfc4862.txt>

<span id="page-12-13"></span>[30] Handling of Overlapping IPv6 Fragments <https://rfc-editor.org/rfc/rfc5722.txt>

<span id="page-12-14"></span>[31] Deprecation of Type 0 Routing Headers in IPv6

<span id="page-12-17"></span>[34] Optimistic Duplicate Address Detection (DAD) for IPv6

13 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-12-9"></span>[26] Internet Protocol, Version 6 (IPv6) Specification <https://www.rfc-editor.org/info/rfc8200>

<span id="page-12-11"></span>[28] Transmission of IPv6 Packets over Ethernet Networks

<span id="page-12-12"></span>[29] Default Address Selection for Internet Protocol Version 6 (IPv6)

<span id="page-12-2"></span>[19] Host Extensions for IP Multicasting

<span id="page-12-3"></span>[20] Internet Control Message Protocol <https://rfc-editor.org/rfc/rfc792.txt>

gregation Plan

<span id="page-12-4"></span>[21] Path MTU Discovery

<span id="page-12-6"></span>[23] User Datagram Protocol

<span id="page-12-8"></span>[25] TCP Congestion Control

<span id="page-12-7"></span>[24] Transmission Control Protocol

<span id="page-12-1"></span>[18] Classless Inter-domain Routing (CIDR):The Internet Address Assignment and Ag-

<span id="page-13-0"></span>[35] Internet Control Message Protocol (ICMPv6) for the Internet Protocol Version 6

<span id="page-13-3"></span>[38] The Dynamic Host Configuration Protocol (DHCP) Client Fully Qualified Domain

<span id="page-13-4"></span>[39] The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified

(IPv6) Specification

Name (FQDN) Option

<https://rfc-editor.org/rfc/rfc4443.txt>

<https://rfc-editor.org/rfc/rfc3315.txt>

<https://rfc-editor.org/rfc/rfc4702.txt>

<https://rfc-editor.org/rfc/rfc6582.txt>

<https://rfc-editor.org/rfc/rfc2132.txt>

<https://rfc-editor.org/rfc/rfc5942.txt>

<https://rfc-editor.org/rfc/rfc6437.txt>

<https://rfc-editor.org/rfc/rfc2474.txt>

<https://rfc-editor.org/rfc/rfc5246.txt>

<https://rfc-editor.org/rfc/rfc4492.txt>

<https://rfc-editor.org/rfc/rfc4279.txt>

<https://www.rfc-editor.org/info/rfc7366>

Layer Security (DTLS)

gram Transport Layer Security (DTLS) <https://www.rfc-editor.org/info/rfc7525>

<span id="page-13-10"></span>[45] The Transport Layer Security (TLS) Protocol Version 1.2

<span id="page-13-13"></span>[48] Pre-Shared Key Ciphersuites for Transport Layer Security (TLS)

<span id="page-13-15"></span>[50] The Transport Layer Security (TLS) Protocol Version 1.3

<span id="page-13-8"></span>[43] IPv6 Flow Label Specification

Headers

(TLS)

<span id="page-13-6"></span>[41] DHCP Options and BOOTP Vendor Extensions

Domain Name (FQDN) Option <https://rfc-editor.org/rfc/rfc4704.txt>

<span id="page-13-1"></span>[36] Neighbor Discovery for IP version 6 (IPv6) <https://rfc-editor.org/rfc/rfc4861.txt>

<span id="page-13-2"></span>[37] Dynamic Host Configuration Protocol for IPv6 (DHCPv6)

<span id="page-13-5"></span>[40] The NewReno Modification to TCP's Fast Recovery Algorithm

<span id="page-13-7"></span>[42] IPv6 Subnet Model:The Relationship between Links and Subnet Prefixes

<span id="page-13-9"></span>[44] Definition of the Differentiated Services Field (DS Field) in the IPv4 and IPv6

<span id="page-13-11"></span>[46] Elliptic Curve Cryptography (ECC) Cipher Suites for Transport Layer Security

<span id="page-13-12"></span>[47] Recommendations for Secure Use of Transport Layer Security (TLS) and Data-

<span id="page-13-14"></span>[49] Encrypt-then-MAC for Transport Layer Security (TLS) and Datagram Transport

14 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<https://tools.ietf.org/html/rfc8446>

<span id="page-14-0"></span>[51] Record Size Limit Extension for TLS <https://tools.ietf.org/html/rfc8449>

<span id="page-14-5"></span>[55] RFC 4302, IP Authentication Header

Parameters

(AH)

(IKE) Peers

ESP and AH

curity Payload (ESP)

Encapsulating Security Payload (ESP)

<https://www.rfc-editor.org/info/rfc7383>

<span id="page-14-17"></span><span id="page-14-16"></span>[67] RFC 6379, Suite B Cryptographic Suites for IPsec

Internet Key Exchange Protocol Version 2 (IKEv2)

(IKEv2)

[parameters.xhtml](https://www.iana.org/assignments/bootp-dhcp-parameters/bootp-dhcp-parameters.xhtml)

<span id="page-14-1"></span>[52] Dynamic Host Configuration Protocol (DHCP) and Bootstrap Protocol (BOOTP)

<https://www.iana.org/assignments/dhcpv6-parameters/dhcpv6-parameters.xhtml>

<span id="page-14-7"></span>[58] RFC 4304, Extended Sequence Number (ESN) Addendum to IPsec Domain of

<span id="page-14-8"></span>[59] RFC 8221, Cryptographic Algorithm Implementation Requirements and Usage Guidance for Encapsulating Security Payload (ESP) and Authentication Header

<span id="page-14-10"></span><span id="page-14-9"></span>[60] RFC 4478, Repeated Authentication in Internet Key Exchange (IKEv2) Protocol

[61] RFC 3706, A Traffic-Based Method of Detecting Dead Internet Key Exchange

<span id="page-14-11"></span>[62] RFC 7427, Signature Authentication in the Internet Key Exchange Version 2

<span id="page-14-12"></span>[63] RFC 4543, The Use of Galois Message Authentication Code (GMAC) in IPsec

[65] RFC 4106, The Use of Galois/Counter Mode (GCM) in IPsec Encapsulating Se-

<span id="page-14-15"></span>[66] RFC 4309, Using Advanced Encryption Standard (AES) CCM Mode with IPsec

[68] RFC 8247, Algorithm Implementation Requirements and Usage Guidance for the

15 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-14-18"></span>[69] Internet Key Exchange Protocol Version 2 (IKEv2) Message Fragmentation

<span id="page-14-14"></span><span id="page-14-13"></span>[64] RFC 4494, The AES-CMAC-96 Algorithm and Its Use with IPsec

[https://www.iana.org/assignments/bootp-dhcp-parameters/bootp-dhcp-](https://www.iana.org/assignments/bootp-dhcp-parameters/bootp-dhcp-parameters.xhtml)

<span id="page-14-2"></span>[53] Dynamic Host Configuration Protocol for IPv6 (DHCPv6)

<span id="page-14-4"></span><span id="page-14-3"></span>[54] RFC 4301, Security Architecture for the Internet Protocol

[57] RFC 7296, Internet Key Exchange Protocol Version 2 (IKEv2)

Interpretation (DOI) for Internet Security Association

<span id="page-14-6"></span>[56] RFC 4303, IP Encapsulating Security Payload (ESP)

<span id="page-15-1"></span>[70] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Release 2019-12)

AUTOSAR provides a Specification of Layered Software Architecture [\[2\]](#page-11-3), which is also

AUTOSAR provides a General Specification for Basic Software modules [\[5\]](#page-11-6), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

AUTOSAR provides a Specification of ECU Configuration [\[7\]](#page-11-8), which is also valid for

16 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

AUTOSAR provides a Specification of Basis Software Mode Manager [\[3\]](#page-11-4).

AUTOSAR provides a Specification of Socket Adaptor [\[4\]](#page-11-5).

AUTOSAR provides a Specification of Ethernet [\[6\]](#page-11-7).

AUTOSAR provides a List of Basic Software Modules [\[8\]](#page-11-9).

AUTOSAR provides a Specification of Key Manager [\[10\]](#page-11-11).

AUTOSAR provides a Specification of IPsecProtocol [\[11\]](#page-11-12).

AUTOSAR provides a Specification of Crypto Service Manager [\[9\]](#page-11-10).

<https://www.iso.org>

valid for TcpIp.

also valid for TcpIp.

IETF RFC 3927 [\[12\]](#page-11-13).

IETF RFC 1122 [\[13\]](#page-11-14).

IETF RFC 826 [\[14\]](#page-11-15).

IETF RFC 894 [\[15\]](#page-11-16).

IETF RFC 791 [\[16\]](#page-11-17).

IETF RFC 815 [\[17\]](#page-12-0).

IETF RFC 4632 [\[18\]](#page-12-1).

IETF RFC 1112 [\[19\]](#page-12-2).

IETF RFC 792 [\[20\]](#page-12-3).

IETF RFC 1191 [\[21\]](#page-12-4).

IETF RFC 2131 [\[22\]](#page-12-5).

IETF RFC 768 [\[23\]](#page-12-6).

TcpIp.

quired specification for TcpIp.

<span id="page-15-0"></span>**3.2 Related specification**

IETF RFC 793 [\[24\]](#page-12-7).

IETF RFC 5681 [\[25\]](#page-12-8).

IETF RFC 8200 [\[26\]](#page-12-9).

IETF RFC 4291 [\[27\]](#page-12-10).

IETF RFC 2464 [\[28\]](#page-12-11).

IETF RFC 6724 [\[29\]](#page-12-12).

IETF RFC 5722 [\[30\]](#page-12-13).

IETF RFC 5095 [\[31\]](#page-12-14).

IETF RFC 4862 [\[32\]](#page-12-15).

IETF RFC 1981 [\[33\]](#page-12-16).

IETF RFC 4429 [\[34\]](#page-12-17).

IETF RFC 4443 [\[35\]](#page-13-0).

IETF RFC 4861 [\[36\]](#page-13-1).

IETF RFC 3315 [\[37\]](#page-13-2).

IETF RFC 4702 [\[38\]](#page-13-3).

IETF RFC 4704 [\[39\]](#page-13-4).

IETF RFC 6582 [\[40\]](#page-13-5).

IETF RFC 2132 [\[41\]](#page-13-6).

IETF RFC 5942 [\[42\]](#page-13-7).

IETF RFC 6437 [\[43\]](#page-13-8).

IETF RFC 2474 [\[44\]](#page-13-9).

IETF RFC 5246 [\[45\]](#page-13-10).

IETF RFC 4492 [\[46\]](#page-13-11).

IETF RFC 7525 [\[47\]](#page-13-12).

IETF RFC 4279 [\[48\]](#page-13-13).

IETF RFC 7366 [\[49\]](#page-13-14).

IETF RFC 8446 [\[50\]](#page-13-15).

IETF RFC 8449 [\[51\]](#page-14-0).

IANA DHCP Options [\[52\]](#page-14-1).

IANA DHCPv6 Options [\[53\]](#page-14-2).

17 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IETF RFC 4301 [\[54\]](#page-14-3).

IETF RFC 4302 [\[55\]](#page-14-4).

IETF RFC 4303 [\[56\]](#page-14-5).

IETF RFC 7296 [\[57\]](#page-14-6).

IETF RFC 4304 [\[58\]](#page-14-7).

IETF RFC 8221 [\[59\]](#page-14-8).

IETF RFC 4478 [\[60\]](#page-14-9).

IETF RFC 3706 [\[61\]](#page-14-10).

IETF RFC 7427 [\[62\]](#page-14-11).

IETF RFC 4543 [\[63\]](#page-14-12).

IETF RFC 4494 [\[64\]](#page-14-13).

IETF RFC 4106 [\[65\]](#page-14-14).

IETF RFC 4309 [\[66\]](#page-14-15).

IETF RFC 6379 [\[67\]](#page-14-16).

IETF RFC 8247 [\[68\]](#page-14-17).

IETF RFC 7383 [\[69\]](#page-14-18).

IETF ISO13400-2 [\[70\]](#page-15-1).

18 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-18-0"></span>**4 Constraints and assumptions**

responsible for managing the used port numbers.

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementer's responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

This specification does not prescribe a certain physical layer or data rate. Although a CDD interface is specified, allowing additional upper layer modules, a fan-out of one

• A TLS implementation shall not support data compression or decompression.

• No support for dynamic "downgrading" of a TCP connection with an established

• Static TLS connection assignment is bound to the port configuration of the server. Thus, using different TLS settings for different connections (possibly originating

socket to multiple upper layer modules is not intended to be supported.

The AUTOSAR TLS implementation has the following limitations:

• No support for secure connection over UDP (e.g. for DTLS)

• No session hash and extended master secret IETF RFC 7627

TLS connection to a plain TCP connection (without TLS)

The AUTOSAR IPsec implementation has the following limitations:

from different clients) to the same server port is not possible.

• IPsec in "tunnel mode" is not supported right now. Transport mode only.

19 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• Session renegotiation shall not be supported.

• No client Hello padding extension IETF RFC7685

• No support for TLS versions lower than 1.2.

• No support of FQDN

• IPv6 is not supported

No restrictions.

• Multicast is not supported

<span id="page-18-2"></span>**4.2 Applicability to car domains**

<span id="page-18-1"></span>**4.1 Limitations**

<span id="page-19-0"></span>**5 Dependencies to other modules**

The Ethernet Interface is the lower layer module of the Tcp/Ip module.

The Socket Adaptor is the upper layer module of the Tcp/Ip module.

The Ethernet State Manager controls the communication mode of the Tcp/Ip module by requesting communication modes from the Tcp/Ip module. Tcp/Ip notifies the EthSM

The Key Manager module provides operations for certificate handling for the TLS and

The crypto service manager allows to perform crypto job and key operations used by

For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral.

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

20 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-19-1"></span>**5.1 EthIf**

<span id="page-19-2"></span>**5.2 EthSM**

<span id="page-19-4"></span>**5.4 KeyM**

<span id="page-19-5"></span>**5.5 CSM**

IPsec sub module.

the TLS and IPsec sub module.

<span id="page-19-6"></span>**5.6 File structure**

<span id="page-19-7"></span>**5.6.1 Code file structure**

<span id="page-19-8"></span>**5.7 Version check**

about communication mode changes.

<span id="page-19-3"></span>**5.3 Socket Adaptor**

<span id="page-20-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [chapter](#page-11-0) [3](#page-11-0) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_TcpIp\\_00353\]](#page-30-1)

[\[SWS\\_TcpIp\\_00355\]](#page-30-2)

[\[SWS\\_TcpIp\\_00355\]](#page-30-2)

[\[SWS\\_TcpIp\\_00355\]](#page-30-2)

[\[SWS\\_TcpIp\\_00356\]](#page-31-3)

[\[SWS\\_TcpIp\\_00353\]](#page-30-1)

[\[SWS\\_TcpIp\\_00357\]](#page-31-4)

[\[SWS\\_TcpIp\\_00357\]](#page-31-4)

[\[SWS\\_TcpIp\\_00356\]](#page-31-3)

[\[SWS\\_TcpIp\\_00358\]](#page-31-5)

[\[SWS\\_TcpIp\\_00147\]](#page-67-1)

[\[SWS\\_TcpIp\\_00254\]](#page-67-2)

[\[SWS\\_TcpIp\\_00277\]](#page-27-2) [\[SWS\\_TcpIp\\_00297\]](#page-27-3)

[\[SWS\\_TcpIp\\_00279\]](#page-44-1) [\[SWS\\_TcpIp\\_00280\]](#page-47-0)

[\[SWS\\_TCPIP\\_00020\]](#page-77-1) [\[SWS\\_TCPIP\\_00190\]](#page-78-1) [\[SWS\\_TcpIp\\_00243\]](#page-78-2) [\[SWS\\_TcpIp\\_00244\]](#page-78-3) [\[SWS\\_TcpIp\\_00245\]](#page-78-4) [\[SWS\\_TcpIp\\_00246\]](#page-78-5) [\[SWS\\_TcpIp\\_00247\]](#page-78-6) [\[SWS\\_TcpIp\\_00248\]](#page-79-0) [\[SWS\\_TcpIp\\_00249\]](#page-79-1) [\[SWS\\_TcpIp\\_00250\]](#page-79-2) [\[SWS\\_TcpIp\\_00251\]](#page-79-3) [\[SWS\\_TcpIp\\_00252\]](#page-79-4)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Protocol shall be supported according to IETF RFC 7296

reauthentication and rekeying

handover of exchanged keys

based on X.509v3 certificates with

"MUST" in IETF RFC 8247 shall be

(SPD) shall be configurable for IPs, IP ranges, protocols, ports and port

(SPD) default behavior shall be

(PAD) shall be configurable for use

priority order of the algorithms used by IKEv2 during the IKE\_INIT

Modules shall check passed API

parameters for validity

according to IETF RFC 792

specified in IETF RFC 1122 shall be

<span id="page-20-14"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_TcpIp\\_00361\]](#page-54-1) [\[SWS\\_TcpIp\\_00362\]](#page-54-2)

<span id="page-20-13"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_TcpIp\\_00282\]](#page-53-4) [\[SWS\\_TcpIp\\_00283\]](#page-101-1)

5

21 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-20-3"></span>**[RS\_IPSEC\_00004]** The Internet Key Exchange (IKEv2)

<span id="page-20-4"></span>**[RS\_IPSEC\_00010]** IKEv2 shall support periodic

<span id="page-20-5"></span>**[RS\_IPSEC\_00011]** IKEv2 shall support a seamless

<span id="page-20-6"></span>**[RS\_IPSEC\_00013]** IKEv2 shall support dead peer detection

<span id="page-20-7"></span>**[RS\_IPSEC\_00014]** IKEv2 shall support authentication

<span id="page-20-2"></span>**[RS\_IPSEC\_00021]** All algorithms which are classified as

<span id="page-20-9"></span>**[RS\_IPSEC\_00022]** IPsec's Security Policy Database

ranges

BYPASS

<span id="page-20-8"></span>**[RS\_IPSEC\_00025]** IPsec's Peer Authorization Database

with X.509v3

negotiations

<span id="page-20-10"></span>**[RS\_IPSEC\_00023]** IPsec's Security Policy Database

<span id="page-20-11"></span>**[RS\_IPSEC\_00027]** It shall be possible to define the

<span id="page-20-15"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-20-1"></span>**[SRS\_Eth\_00016]** ICMPv4 shall be implemented

<span id="page-20-16"></span>**[SRS\_Eth\_00045]** TCPIP automatic IP address

<span id="page-20-12"></span>**[SRS\_Eth\_00019]** TCP and UDP related requirement

implemented

assignment

<span id="page-20-17"></span>**[SRS\_Eth\_00065]** An API shall be available to fill DHCP options field

digital signatures

supported by IKEv2

[\[SWS\\_TCPIP\\_00040\]](#page-75-1) [\[SWS\\_TCPIP\\_00189\]](#page-76-1) [\[SWS\\_TcpIp\\_00233\]](#page-75-2) [\[SWS\\_TcpIp\\_00234\]](#page-76-2) [\[SWS\\_TcpIp\\_00235\]](#page-76-3) [\[SWS\\_TcpIp\\_00236\]](#page-76-4) [\[SWS\\_TcpIp\\_00237\]](#page-76-5) [\[SWS\\_TcpIp\\_00238\]](#page-76-6) [\[SWS\\_TcpIp\\_00239\]](#page-77-2) [\[SWS\\_TcpIp\\_00240\]](#page-77-3) [\[SWS\\_TcpIp\\_00241\]](#page-77-4) [\[SWS\\_TcpIp\\_00242\]](#page-77-5)

[\[SWS\\_TcpIp\\_00216\]](#page-73-1) [\[SWS\\_TcpIp\\_00217\]](#page-73-2) [\[SWS\\_TcpIp\\_00218\]](#page-40-4) [\[SWS\\_TcpIp\\_00219\]](#page-31-6)

[\[SWS\\_TcpIp\\_00164\]](#page-29-3) [\[SWS\\_TcpIp\\_00263\]](#page-30-3) [\[SWS\\_TcpIp\\_00264\]](#page-30-4) [\[SWS\\_TcpIp\\_00281\]](#page-30-5)

[\[SWS\\_TcpIp\\_00282\]](#page-53-4) [\[SWS\\_TcpIp\\_00283\]](#page-101-1)

[\[SWS\\_TcpIp\\_00162\]](#page-29-4) [\[SWS\\_TcpIp\\_00269\]](#page-29-5)

[\[SWS\\_TcpIp\\_00267\]](#page-47-1) [\[SWS\\_TcpIp\\_00268\]](#page-47-2)

[\[SWS\\_TcpIp\\_00278\]](#page-29-6) [\[SWS\\_TcpIp\\_00298\]](#page-29-7)

[\[SWS\\_TCPIP\\_00018\]](#page-94-1) [\[SWS\\_TCPIP\\_00223\]](#page-96-2) [\[SWS\\_TCPIP\\_00224\]](#page-96-3) [\[SWS\\_TCPIP\\_00225\]](#page-97-2) [\[SWS\\_TCPIP\\_00226\]](#page-97-3) [\[SWS\\_TCPIP\\_00227\]](#page-98-2) [\[SWS\\_TCPIP\\_00228\]](#page-98-3) [\[SWS\\_TCPIP\\_00229\]](#page-99-1) [\[SWS\\_TcpIp\\_00220\]](#page-95-2) [\[SWS\\_TcpIp\\_00221\]](#page-95-3)

[\[SWS\\_TcpIp\\_00260\]](#page-42-0) [\[SWS\\_TcpIp\\_00261\]](#page-30-7) [\[SWS\\_TcpIp\\_00262\]](#page-30-8) [\[SWS\\_TcpIp\\_00266\]](#page-43-0) [\[SWS\\_TcpIp\\_00370\]](#page-27-4) [\[SWS\\_TcpIp\\_00371\]](#page-27-5)

[\[SWS\\_TCPIP\\_00255\]](#page-52-1) [\[SWS\\_TcpIp\\_00256\]](#page-52-2) [\[SWS\\_TcpIp\\_00257\]](#page-52-3) [\[SWS\\_TcpIp\\_00258\]](#page-53-5)

[\[SWS\\_TcpIp\\_00284\]](#page-86-1) [\[SWS\\_TcpIp\\_00285\]](#page-86-2) [\[SWS\\_TcpIp\\_00286\]](#page-86-3) [\[SWS\\_TcpIp\\_00287\]](#page-86-4) [\[SWS\\_TcpIp\\_00288\]](#page-86-5) [\[SWS\\_TcpIp\\_00289\]](#page-87-2) [\[SWS\\_TcpIp\\_00290\]](#page-87-3) [\[SWS\\_TcpIp\\_00291\]](#page-87-4) [\[SWS\\_TcpIp\\_00292\]](#page-87-5) [\[SWS\\_TcpIp\\_00293\]](#page-87-6) [\[SWS\\_TcpIp\\_00294\]](#page-87-7) [\[SWS\\_TcpIp\\_00295\]](#page-86-6)

[\[SWS\\_TcpIp\\_00222\]](#page-94-2)

[\[SWS\\_TcpIp\\_00063\]](#page-32-1)

[\[SWS\\_TcpIp\\_00265\]](#page-30-6)

[\[SWS\\_TcpIp\\_00259\]](#page-53-6)

[\[SWS\\_TcpIp\\_00296\]](#page-44-2)

[\[SWS\\_TcpIp\\_00311\]](#page-36-0)

[\[SWS\\_TcpIp\\_00326\]](#page-40-6)

[\[SWS\\_TcpIp\\_00327\]](#page-40-7)

4

<span id="page-21-5"></span>**[SRS\_Eth\_00087]** Semi-Static Auto-Configuration [\[SWS\\_TcpIp\\_00058\]](#page-40-2) [\[SWS\\_TcpIp\\_00201\]](#page-40-3)

<span id="page-21-10"></span>**[SRS\_Eth\_00088]** DHCP Server [\[SWS\\_TcpIp\\_00058\]](#page-40-2) [\[SWS\\_TcpIp\\_00200\]](#page-40-5)

**Requirement Description Satisfied by**

received DHCP options field

shall be implemented according to

Detection (DAD) for IPv6 shall be implemented according to IETF RFC

shall be implemented according to

shall be implemented according to

algorithm according to IETF RFC 896

Subnet Prefixes shall be considered according to IETF RFC 5942

report relevant runtime errors from

can be opened in parallel shall be

5

22 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

measurement counter values

communication patterns

the used protocols

according to IETF RFC 4443

<span id="page-21-15"></span>**[SRS\_Eth\_00066]** An API shall be available to read any

<span id="page-21-3"></span>**[SRS\_Eth\_00090]** The Neighbor Discovery Protocol

<span id="page-21-14"></span>**[SRS\_Eth\_00091]** The Optimistic Duplicate Address

4429

<span id="page-21-1"></span>**[SRS\_Eth\_00092]** The IPv6 Addressing Architecture

<span id="page-21-12"></span>**[SRS\_Eth\_00097]** The Path MTU Discovery for IPv6

<span id="page-21-2"></span>**[SRS\_Eth\_00098]** ICMPv6 shall be implemented

<span id="page-21-6"></span>**[SRS\_Eth\_00109]** TCP shall support the Nagle

<span id="page-21-4"></span>**[SRS\_Eth\_00110]** The Relationship between Links and

<span id="page-21-13"></span>**[SRS\_Eth\_00112]** Ethernet-related BSW modules shall

<span id="page-21-11"></span>**[SRS\_Eth\_00129]** The TCPIP shall support access to

<span id="page-21-7"></span>**[SRS\_Eth\_00134]** Configuration of ciphersuites for TLS connections

<span id="page-21-8"></span>**[SRS\_Eth\_00135]** The number of TLS connections that

<span id="page-21-9"></span>**[SRS\_Eth\_00136]** The size of a TLS fragment length

configurable

shall be configurable

<span id="page-21-0"></span>**[SRS\_Eth\_00111]** Robustness against unexpected

<span id="page-21-16"></span>**[SRS\_Eth\_00103]** TcpIp shall support generic upper layers

IETF RFC 4861

IETF RFC 4291

IETF RFC 1981

[\[SWS\\_TCPIP\\_91013\]](#page-102-1) [\[SWS\\_TCPIP\\_91014\]](#page-103-1) [\[SWS\\_TCPIP\\_91015\]](#page-104-2) [\[SWS\\_TcpIp\\_00325\]](#page-40-8)

[\[SWS\\_TcpIp\\_00300\]](#page-33-1) [\[SWS\\_TcpIp\\_00302\]](#page-33-2)

[\[SWS\\_TcpIp\\_00300\]](#page-33-1) [\[SWS\\_TcpIp\\_00329\]](#page-34-1)

[\[SWS\\_TcpIp\\_00304\]](#page-34-0)

[\[SWS\\_TcpIp\\_00325\]](#page-40-8)

[\[SWS\\_TcpIp\\_00352\]](#page-30-9)

[\[SWS\\_TcpIp\\_00352\]](#page-30-9)

[\[SWS\\_TcpIp\\_00352\]](#page-30-9)

[\[SWS\\_TcpIp\\_00352\]](#page-30-9)

4

**Table 6.1: RequirementsTracing**

23 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Requirement Description Satisfied by**

possible using custom software.

requirements as defined in IETF RFC 5246 for version 1.2 or higher

cryptography as defined in IETF RFC

(DoIP) shall support at least one ciphersuite as defined in ISO13400-2.

pre-shared keys as defined in IETF

implemented according to IETF RFC

shall be implemented according to

(ESP) shall be implemented according to IETF RFC 4303

Protocol shall be implemented according to IETF RFC 7296

Internet Protocol shall be

<span id="page-22-8"></span>**[SRS\_Eth\_00137]** PSK Identity to PSK mapping shall be

<span id="page-22-4"></span>**[SRS\_Eth\_00138]** TLS shall support at least basic

<span id="page-22-6"></span>**[SRS\_Eth\_00139]** TLS shall support elliptic curve

4492

<span id="page-22-5"></span>**[SRS\_Eth\_00140]** TLS for diagnostic communication

RFC 4279

<span id="page-22-0"></span>**[SRS\_Eth\_00142]** The Security Architecture for the

4301

<span id="page-22-1"></span>**[SRS\_Eth\_00143]** The IP Authentication Header (AH)

<span id="page-22-2"></span>**[SRS\_Eth\_00144]** IP Encapsulating Security Payload

<span id="page-22-3"></span>**[SRS\_Eth\_00145]** The Internet Key Exchange (IKEv2)

IETF RFC 4302

<span id="page-22-7"></span>**[SRS\_Eth\_00141]** TLS shall support the use of

<span id="page-23-0"></span>**7 Functional specification**

other AUTOSAR modules (beside Dem and Det) is shown.

specific functionalities defined in the subchapters below.c*()*

IPv4 - In-Vehicle and Diagnostic Communication

<span id="page-23-1"></span>**7.1 System Scalability**

• **Scalability Class 1:**

• **Scalability Class 2:**

<span id="page-23-2"></span>**7.1.1 Background & Rationale**

according to the following scalability classes:

Figure 2 provides an architecture overview of the AUTOSAR TCP/IP stack. The TCP/IP stack consists of the sub modules within the red box. Furthermore the interaction with

**Figure 7.1: TCP/IP Architecture Overview**

**[SWS\_TcpIp\_00052]** dThe TCP/IP stack shall consist of sub modules implementing

The TcpIp module supports a variety of different use case, not all of them are required by each user. In order to achieve a scalable TcpIp Stack the protocols shall be grouped

24 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IPv6 - In-Vehicle and Diagnostic Communication

**IPv4-Global Communication Feature Group:**

**IPv6-Global Communication Feature Group:**

• Path MTU Discovery

• Path MTU Discovery

**Special Features Group:**

• DHCP Server

• IPv6 Anycasts Addresses

• NDP Redirect Messages

IPv4 and IPv6 (Dual Stack) - In-Vehicle and Diagnostic Communication

**Feature Scalability Class 1 Scalability Class 2 Scalability Class 3**

**Table 7.1: TcpIp Scalability Classes**

In addition to the scalability classes, the following Feature Groups allow a more finegrained selection of optional features to address the specific needs of certain ECUs.

The following protocols shall be available in the respective Scalability Class:

IPv4 X X ARP X X ICMPv4 X X DHCPv4 X X Auto-IP X X UDP X X X TCP X X X IPv6 X X NDP X X ICMPv6 X X DHCPv6 X X

The following features are available for Scalability Classes 1 and 3.

The following features are available for Scalability Classes 2 and 3.

The following features are available for Scalability Classes 1, 2 and 3.

25 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• **Scalability Class 3:**

**Security Features Group:**

• TLS

• IPsec

<span id="page-25-0"></span>**7.1.2 Requirements**

The following features are available for Scalability Classes 1, 2 and 3.

Scalability Classes, column Scalability Class 1.c*()*

Scalability Classes, column Scalability Class 2.c*()*

<span id="page-25-1"></span>**7.2 Internet Protocol Version 4**

IETF RFC 791 (Internet Protocol of version 4).c*()*

according to IETF RFC 4632, section 3.1.c*()*

3.2.1.3 (Addressing), 3.2.1.7 (TTL), and 3.3.2 (Reassembly).c*()*

<span id="page-25-2"></span>**7.2.1 Internet Protocol (IPv4)**

cording to IETF RFC 894.c*()*

delivery protocol.

Figure 3: TcpIp Scalability Classes, column Scalability Class 3.c*()*

**[SWS\_TcpIp\_00148]** dThe TcpIp module for IPv4 - In-Vehicle and Diagnostic Communication (Scalability class 1) shall support the features listed in Figure 3: TcpIp

**[SWS\_TcpIp\_00149]** dThe TcpIp module for IPv6 - In-Vehicle and Diagnostic Communication (Scalability class 2) shall support the features listed in Figure 3: TcpIp

**[SWS\_TcpIp\_00150]** dThe TcpIp module for IPv4 and IPv6 (Dual Stack) - In-Vehicle and Diagnostic Communication (Scalability class 3) shall support the features listed in

The Internet Protocol (IP) is the main protocol of the TCP/IP stack and is responsible for delivering datagrams from a source host identified by the source address to one or multiple destination hosts identified by the destination address. IP hides the underlying physical network interface, is an unreliable, best-effort, and connectionless packet

**[SWS\_TcpIp\_00053]** dThe TcpIp shall implement the Internet Protocol as defined in

**[SWS\_TcpIp\_00095]** dThe TcpIp shall encapsulate IP packets in Ethernet frames ac-

**[SWS\_TcpIp\_00096]** dThe TcpIp shall support the identification of the network an IP address belongs to, by using a network mask (prefix) in addition to the IP address

**[SWS\_TcpIp\_00102]** dThe TcpIp shall fulfill the Internet Protocol related requirements specified by IETF RFC 1122, section 3.2.1.1 (Version number), 3.2.1.2 (Checksum),

26 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**[SWS\_TcpIp\_00097]** dThe TcpIp shall be able to transmit IP datagrams to a group of hosts identified by a single IP destination address (multicast address) according to

**[SWS\_TcpIp\_00098]** dThe TcpIp shall be able to receive multicast IP datagrams identified by a single IP destination address (multicast address) according to IETF RFC

**[SWS\_TcpIp\_00054]** dThe TcpIp shall be able to reassemble incoming datagrams that are fragmented according to IETF RFC 815 (IP Datagram Reassembly Algorithms).c*()*

**[SWS\_TcpIp\_00231]** dThe TcpIp shall fragment oversized IPv4 frames before transmission according to the description in IETF 791 Section Fragmentation and Reassem-

**[SWS\_TcpIp\_00055]** dThe TcpIp shall discover the maximum transmission unit (MTU)

**[SWS\_TcpIp\_00056]** dThe TcpIp shall implement the Address Resolution Protocol

**[SWS\_TcpIp\_00090]** dThe TcpIp shall limit the number of ARP table (address resolution cache) entries to the number specified by the configuration parameter [TcpI-](#page-144-0)

**[SWS\_TcpIp\_00091]** dThe TcpIp shall remove entries of the ARP table if they are not used for the timeout specified by the configuration parameter [TcpIpArpTableEn](#page-144-1)[tryTimeout](#page-144-1). If [TcpIpArpTableEntryTimeout](#page-144-1) is set to INF, the TcpIp module

**[SWS\_TcpIp\_00092]** dIf [TcpIpArpDefensiveProcessing](#page-143-1) is set to FALSE, the TcpIp shall use the information from each received IP packet to update the ARP ta-

**[SWS\_TcpIp\_00142]** dThe TcpIp shall call [Up\\_PhysAddrTableChg](#page-95-4)() directly after

• If TcpIp adds a new entry or updates an existing one, the parameter valid shall be set to TRUE and the parameters IpAddrPtr and PhysAddrPtr shall be set ac-

• In case TcpIp removes an entry, valid shall be set to FALSE and the parameters

IpAddrPtr and PhysAddrPtr shall be set according to the removed entry.

**[SWS\_TcpIp\_00350]** dAfter the transmission of an ARP request the TcpIp shall skip the transmission of any further ARP requests to the same destination within a duration

27 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

1112, section 4 and 7.2 (excluding the requirement for IGMP).c*()*

for a path as defined in IETF RFC 1191 (Path MTU Discovery).c*()*

IETF RFC 1112, section 4, 6.2, and 6.4.c*()*

<span id="page-26-0"></span>**7.2.2 Address Resolution Protocol (ARP)**

shall never remove entries from the ARP table.c*()*

ble in addition to received ARP packets.c*()*

cording to the new or updated entry.

(ARP) as defined in IETF RFC 826.c*()*

[pArpTableSizeMax](#page-144-0).c*()*

each ARP table change:

c*()*

bly.c*()*

of [TcpIpArpRequestTimeout](#page-144-2) seconds, according to the mechanism to prevent ARP

**[SWS\_TcpIp\_00351]** dThe TcpIp shall process received ARP packets either directly within the context of the [TcpIp\\_RxIndication](#page-90-2)() or the first subsequent [TcpIp\\_-](#page-91-5)

**[SWS\_TcpIp\_00093]** dOn assignment of a new IP address the TcpIp shall send a configurable number ([TcpIpArpNumGratuitousARPonStartup](#page-143-2)) of gratuitous ARP replies according to IETF RFC 2002, section 4.6, second indent. These announcements shall be timed according to IETF RFC 5227 section 2.3. Announcing an Ad-

<span id="page-27-4"></span>**[SWS\_TcpIp\_00370]** dIf [TcpIpArpDefensiveProcessing](#page-143-1) is set to TRUE, the ARP shall silently discard all received ARP packets that have not been requested by a pre-

<span id="page-27-5"></span>**[SWS\_TcpIp\_00371]** dIf [TcpIpArpDefensiveProcessing](#page-143-1) is set to TRUE, the ARP shall skip the update of the ARP table upon processing received Gratuitous ARP pack-

**[SWS\_TcpIp\_00057]** dThe TcpIp shall support the dynamic configuration of IPv4 Link Local addresses as defined in IETF RFC 3927 (Dynamic Configuration of IPv4 Link-

**[SWS\_TcpIp\_00059]** dThe TcpIp shall support the transmission and reception of Internet Control Message Protocol (ICMPv4) messages as defined in IETF RFC 792

<span id="page-27-2"></span>**[SWS\_TcpIp\_00277]** dThe TcpIp shall only reply to ICMPv4 Echo Request Messages if they are valid and [TcpIpIcmpEchoReplyEnabled](#page-146-2) is set to TRUE.c*[\(SRS\\_Eth\\_-](#page-20-1)*

<span id="page-27-3"></span>**[SWS\_TcpIp\_00297]** dIf a [TcpIpIcmpMsgHandler](#page-147-1) is configured, the TcpIp shall call the respective [Up\\_IcmpMsgHandler](#page-100-2)() if an ICMPv4 message is received and not

Note: For example, if the TcpIp replies to an ICMP echo request [Up\\_IcmpMsgHan-](#page-100-2)

28 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-27-0"></span>**7.2.3 Dynamic Configuration of IPv4 Link-Local Addresses (Auto-IP)**

viously transmitted ARP request.c*[\(SRS\\_Eth\\_00111\)](#page-21-0)*

<span id="page-27-1"></span>**7.2.4 Internet Control Message Protocol (ICMPv4)**

(Internet Control Message Protocol in version 4).c*()*

handled by the TcpIp directly.c*[\(SRS\\_Eth\\_00016\)](#page-20-1)*

[dler](#page-100-2)() is not called for this message.

flooding described in IETF RFC 1122, section 2.3.2.1 ARP Cache Validation.c*()*

[MainFunction](#page-91-5)().c*()*

ets.c*[\(SRS\\_Eth\\_00111\)](#page-21-0)*

Local Addresses).c*()*

*[00016\)](#page-20-1)*

dress.c*()*

<span id="page-28-0"></span>**7.3 Internet Protocol Version 6**

provided in the Solicitation message.c*()*

sion of IPv6 Packets over Ethernet Networks).c*()*

with SYN-ACK message.c*()*

security concern.c*()*

*()*

**[SWS\_TcpIp\_00376]**{DRAFT} dTcpIp shall process a received Inverse Neighbor Discovery (IND) Solicitation message and respond with an Advertisement message, as described in IETF RFC 3122. The neighbor cache shall be updated with the values

**[SWS\_TcpIp\_00377]**{DRAFT} dTLS shall be able to process X.509 v3 certificates and X.509 v2 certificate revocation list (CRL) profiles, as described in IETF RFC 5280.c*()*

**[SWS\_TcpIp\_00378]**{DRAFT} dIf [TcpIpTcpWindowScaleOptionEnabled](#page-200-0) is set to TRUE, the TCP window scale option (WSopt) and mechanism shall be supported according to IETF RFC 7323, chapter 2. The value given by [TcpIpTcpWindowScale](#page-200-1) shall be the value transmitted in SYN message and the limiting factor when replying

**[SWS\_TcpIp\_00153]** dThe TcpIp shall support the frame format for transmission of IPv6 packets and the method of forming IPv6 link-local addresses and statelessly autoconfigured addresses on Ethernet networks as defined in IETF RFC 2464 (Transmis-

**[SWS\_TcpIp\_00154]** dThe TcpIp shall support the source address selection algorithm as defined in IETF RFC 6724 (Default Address Selection for Internet Protocol Version

**[SWS\_TcpIp\_00156]** dThe TcpIp shall support the IETF RFC 5095 (Deprecation of Type 0 Routing Headers in IPv6). The functionality provided by IPv6's Type 0 Routing Header can be exploited in order to achieve traffic amplification over a remote path for the purposes of generating denial-of-service traffic. This document updates the IPv6 specification to deprecate the use of IPv6 Type 0 Routing Headers, in light of this

**[SWS\_TcpIp\_00157]** dThe TcpIp shall support the section 5.1. Node Configuration Variables, section 5.3. Creation of Link-Local Addresses, section 5.4, Duplicate Address Detection, section 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency of the IETF RFC 4862 (IPv6 Stateless Address Autoconfiguration).c

**[SWS\_TcpIp\_00158]** dThe TcpIp shall support the Path MTU Discovery for IPv6 as defined in IETF RFC 1981 (Path MTU Discovery for IP version 6). If the max. MTU is

**[SWS\_TcpIp\_00159]** dThe TcpIp shall support the Duplicate Address Detection as defined in IETF RFC 4429 (Optimistic Duplicate Address Detection (DAD) for IPv6).c*()*

29 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

used, the Path MTU Discovery shall not try to increase the value.c*()*

6 (IPv6)). Only section 5 Source Address Selection shall be supported.c*()*

<span id="page-29-0"></span>**7.3.1 Internet Protocol (IPv6)**

and reception).c*()*

*[00098\)](#page-21-2)*

Protocol, Version 6 (IPv6) Specification).c*()*

quirements for host only.c*[\(SRS\\_Eth\\_00092\)](#page-21-1)*

<span id="page-29-1"></span>**7.3.2 Internet Control Message Protocol (ICMPv6)**

for the Internet Protocol Version 6 (IPv6) Specification).c*()*

handled by the TcpIp directly.c*[\(SRS\\_Eth\\_00098\)](#page-21-2)*

<span id="page-29-2"></span>**7.3.3 Neighbor Discovery Protocol (NDP)**

[dler](#page-100-2)() is not called for this message.

**[SWS\_TcpIp\_00160]** dThe TcpIp shall support the basic IPv6 header and the initially defined IPv6 extension headers and options as defined in IETF RFC 8200 (Internet

**[SWS\_TcpIp\_00161]** dThe TcpIp shall support the reception and reassembly of fragmented IPv6 frames according to IETF RFC 8200 Section 4.5 Fragment Header.c*()*

**[SWS\_TcpIp\_00155]** dThe TcpIp shall support the section 4, first paragraph of the IETF RFC 5722 (Handling of Overlapping IPv6 Fragments). The IETF RFC 5722 demonstrates the security issues associated with allowing overlapping fragments and updates the IPv6 specification to explicitly forbid overlapping fragments (transmission

**[SWS\_TcpIp\_00232]** dThe TcpIp shall fragment oversized IPv6 frames before trans-

<span id="page-29-4"></span>**[SWS\_TcpIp\_00162]** dThe TcpIp shall support the section 2, IPv6 Addressing of IETF RFC 4291 (IP Version 6 Addressing Architecture) excluding Section 2.6. Anycast Addresses. Section 2.8 A Node's Required Addresses shall be limited to the node re-

<span id="page-29-5"></span>**[SWS\_TcpIp\_00269]** dThe TcpIp shall support the Section 2.6. Anycast Addresses of

**[SWS\_TcpIp\_00163]** dThe TcpIp shall support the Internet Control Message Protocol Version 6 as defined in IETF RFC 4443 (Internet Control Message Protocol (ICMPv6)

<span id="page-29-6"></span>**[SWS\_TcpIp\_00278]** dThe TcpIp shall only reply to ICMPv6 Echo Request Messages if they are valid and [TcpIpIcmpV6EchoReplyEnabled](#page-156-0) is set to TRUE.c*[\(SRS\\_Eth\\_-](#page-21-2)*

<span id="page-29-7"></span>**[SWS\_TcpIp\_00298]** dIf a [TcpIpIcmpV6MsgHandler](#page-157-1) is configured, the TcpIp shall call the respective [Up\\_IcmpMsgHandler](#page-100-2)() if an ICMPv6 message is received and not

Note: For example, if the TcpIp replies to an ICMPv6 echo request [Up\\_IcmpMsgHan-](#page-100-2)

<span id="page-29-3"></span>**[SWS\_TcpIp\_00164]** dThe TcpIp shall support the Neighbor Discovery protocol for IP Version 6 as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6))

30 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IETF RFC 4291 (IP Version 6 Addressing Architecture).c*[\(SRS\\_Eth\\_00092\)](#page-21-1)*

mission according to IETF RFC 8200 Section 4.5 Fragment Header.c*()*

except the sections 4.5 Redirect Message Format, 6.2. Router Specification, 7.2.8.

<span id="page-30-5"></span>**[SWS\_TcpIp\_00281]** dThe TcpIp shall support the handling of redirect messages as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) Section 8.3.

<span id="page-30-7"></span>**[SWS\_TcpIp\_00261]** dIf [TcpIpNdpDefensiveProcessing](#page-166-0) is set to TRUE, the NDP shall silently discard all received Neighbor Advertisements that have not been re-

<span id="page-30-8"></span>**[SWS\_TcpIp\_00262]** dIf [TcpIpNdpDefensiveProcessing](#page-166-0) is set to TRUE, the NDP shall skip the update of the Neighbor Cache upon processing received Neighbor Solic-

<span id="page-30-3"></span>**[SWS\_TcpIp\_00263]** dThe TcpIp shall limit the number of neighbor cache entries to the number specified by the configuration parameter [TcpIpNdpMaxNeighborCache-](#page-166-1)

<span id="page-30-4"></span>**[SWS\_TcpIp\_00264]** dIn case the neighbor cache is full and a new entry shall be added, the TcpIp shall drop the oldest entry to be able to add the new entryc*[\(SRS\\_-](#page-21-3)*

<span id="page-30-6"></span>**[SWS\_TcpIp\_00265]** dThe TcpIp shall adhere to the rules defined in IETF RFC 5942 - Section 4 "Host Rules" and shall use the updated definition of "on-link" according to

**[SWS\_TcpIp\_00165]** dIf a packet shall be transmitted to a remote host and the link layer address does not exist in the Neighbor Cache, the TcpIp shall queue this packet according to IETF RFC 4861, section 7.2.2. Sending Neighbor Solicitations, 5th para-

<span id="page-30-9"></span>**[SWS\_TcpIp\_00352]** dTcpIp shall support IPsec according to AUTOSAR foundation RS\_IPsecProtocol [\[11\]](#page-11-12).c*[\(SRS\\_Eth\\_00142,](#page-22-0) [SRS\\_Eth\\_00143,](#page-22-1) [SRS\\_Eth\\_00144,](#page-22-2) [SRS\\_-](#page-22-3)*

<span id="page-30-1"></span>**[SWS\_TcpIp\_00353]** dIKEv2 shall be implemented according to IETF RFC 7296 and [\[RS\\_IPSEC\\_00021\]](#page-20-2) with the limitations defined in [\[RS\\_IPSEC\\_00004\]](#page-20-3). IKEv1 shall not

Note: To ensure that IKEv2 is interoperable with the IETF IPsec standards in general and resolve any ambiguities, the open source IPsec implementation strongSwan

<span id="page-30-2"></span>**[SWS\_TcpIp\_00355]** dThe general IKEv2 connection configuration, e.g. connection lifetime and re-keying / re-authentication timeouts, dead peer detection, may be config-

31 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IETF RFC 5942 - Section 6 "Updates to RFC 4861".c*[\(SRS\\_Eth\\_00110\)](#page-21-4)*

graph and transmit the packet when the address has been resolved.c*()*

Proxy Neighbor Advertisements and 8. Redirect Function.c*[\(SRS\\_Eth\\_00090\)](#page-21-3)*

quested by a previously transmitted Neighbor Solicitation.c*[\(SRS\\_Eth\\_00111\)](#page-21-0)*

Host Specification.c*[\(SRS\\_Eth\\_00090\)](#page-21-3)*

[Size](#page-166-1) ([\[ECUC\\_TcpIp\\_00129\]](#page-166-2))c*[\(SRS\\_Eth\\_00090\)](#page-21-3)*

<span id="page-30-0"></span>**7.4 Internet Protocol Security (IPsec)**

be supported.c*[\(RS\\_IPSEC\\_00004,](#page-20-3) [RS\\_IPSEC\\_00021\)](#page-20-2)*

(strongswan.org) is used as reference.

itations.c*[\(SRS\\_Eth\\_00111\)](#page-21-0)*

*[Eth\\_00090\)](#page-21-3)*

*[Eth\\_00145\)](#page-22-3)*

ured via the settings in the container "[IKEConnections](#page-259-1)".c*[\(RS\\_IPSEC\\_00010,](#page-20-4) [RS\\_-](#page-20-5)*

<span id="page-31-3"></span>**[SWS\_TcpIp\_00356]** dThe IKEv2 certificates used for for authentication with other IKEv2 nodes may be configured via the settings in the container "[IKECertificates](#page-292-1)"

<span id="page-31-4"></span>**[SWS\_TcpIp\_00357]** dThe security policy database, which defines which connections shall be protected by IPsec and by which protections, may be configured via the settings in the container "[TcpIpSpdEntry](#page-246-1)" and "[TcpIpIpSecPriority](#page-247-0)". The IpSecPriority is used to establish the order in which the SpdEntries are checked. The first successful rule match will be executed, disregarding all lower priority rules.c*[\(RS\\_-](#page-20-9)*

<span id="page-31-5"></span>**[SWS\_TcpIp\_00358]** dThe priority of proposed algorithms for IKEv2 handshakes may

**[SWS\_TcpIp\_00099]** dThe TcpIp shall maintain a table of local IP addresses, which can be assigned to an EthIf controller during runtime according to the configuration

Note: Each entry of the local IP address table is uniquely identified by the configuration

**[SWS\_TcpIp\_00100]** dIn case no [TcpIpStaticIpAddressConfig](#page-183-1) is provided, the TcpIp shall enable to specify a multicast IP address during runtime via [TcpIp\\_Re-](#page-70-2)

**[SWS\_TcpIp\_00130]** dThe Local IP address used for a socket is specified via

<span id="page-31-6"></span>**[SWS\_TcpIp\_00219]** dIf a [TcpIpAddrAssignment](#page-182-1) configured with TCPIP\_STORE is started, TcpIp shall check the NvMBlock (see [\[ECUC\\_TcpIp\\_00184\]](#page-185-1)) for a valid IP address. If a valid address is present, TcpIp shall assign this address as if it was a static address. If no valid address is present, TcpIp shall start the respective IP address assignment method related to the [TcpIpAddrAssignment](#page-182-1). Once the procedure is complete, TcpIp shall store the new address in the NvMBlock.c*[\(SRS\\_Eth\\_00087\)](#page-21-5)*

**[SWS\_TcpIp\_00060]** dThe TcpIp shall implement the User Datagram Protocol (UDP)

32 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

be configured in the container "[IKEIkeSaProposal](#page-272-1)".c*[\(RS\\_IPSEC\\_00027\)](#page-20-11)*

container [TcpIpLocalAddr](#page-180-1) (including its subcontainers).c*()*

and "[IKECertificate](#page-294-1)".c*[\(RS\\_IPSEC\\_00014,](#page-20-7) [RS\\_IPSEC\\_00025\)](#page-20-8)*

*[IPSEC\\_00011,](#page-20-5) [RS\\_IPSEC\\_00013\)](#page-20-6)*

*[IPSEC\\_00022,](#page-20-9) [RS\\_IPSEC\\_00023\)](#page-20-10)*

<span id="page-31-0"></span>**7.5 IP Based Protocols**

<span id="page-31-1"></span>**7.5.1 Local Address Table**

parameter [TcpIpAddrId](#page-180-2).

[TcpIp\\_Bind](#page-66-1)().c*()*

[questIpAddrAssignment](#page-70-2)().c*()*

<span id="page-31-2"></span>**7.5.2 User Datagram Protocol (UDP)**

as defined in IETF RFC 768 (User Datagram Protocol).c*()*

**[SWS\_TcpIp\_00103]** dThe TcpIp shall fulfill the UDP related requirements specified by IETF RFC 1122, section 4.1.3.1 (Ports), 4.1.3.4 (UDP Checksums), and 4.1.3.6

**[SWS\_TcpIp\_00373]**{DRAFT} dIf [TcpIpTcpSackEnabled](#page-198-0) is set to TRUE, the Selective Acknowledgement (SACK) mechanism shall be supported according to IETF RFC

**[SWS\_TcpIp\_00061]** dThe TcpIp shall implement the Transmission Control Protocol

**[SWS\_TcpIp\_00104]** dThe TcpIp shall fulfill the TCP related requirements specified by IETF RFC 1122, section 4.2.2.3 (Window Size), 4.2.2.5 (TCP Options), 4.2.2.6 (MSS), 4.2.2.7 (Checksum), 4.2.2.9 (Initial sequence number selection), 4.2.2.10 (Simultaneous Open Attempts), 4.2.2.11 (Recovery from Old Duplicate SYN), 4.2.2.13 (Closing a Connection, excluding "half-duplex close"), 4.2.2.15 (Retransmission Timeout), 4.2.2.16 (Managing the Window), 4.2.2.17 (Probing Zero Windows), 4.2.2.18 (Passive OPEN Calls), 4.2.2.19 (TTL), 4.2.3.2 (delayed ACK), 4.2.3.6 (TCP Keep Alive), and

**[SWS\_TcpIp\_00062]** dThe TcpIp shall support the Window and Acknowledgment

<span id="page-32-1"></span>**[SWS\_TcpIp\_00063]** dThe TcpIp shall implement the Nagle Algorithm as defined in

**[SWS\_TcpIp\_00064]** dThe TcpIp shall implement the congestion control strategies slow-start, congestion avoidance, fast retransmit and fast recovery as defined in IETF

**[SWS\_TcpIp\_00168]** dThe TcpIp shall support the specific algorithm for responding to partial acknowledgments as defined in IETF RFC 6582 (The NewReno Modification to TCP's Fast Recovery Algorithm).The modification shall only be used if the Fast

33 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

2018. If enabled, the SACK option shall be sent in the TCP handshakec*()*

(TCP) as defined in IETF RFC 793 (Transmission Control Protocol)c*()*

(Invalid Addresses).c*()*

<span id="page-32-0"></span>**7.5.3 Transmission Control Protocol (TCP)**

4.2.3.10 (Remote Address Validation).c*()*

• 4.2.3.4 When to Send Data.

c*()*

RFC 5681.c*()*

Strategies in TCP as defined in ETF RFC 1122:

• 4.2.3.2 When to Send an ACK Segment

• 4.2.3.3 When to Send a Window Update

Recovery strategy of IETF RFC 5681 is enabled.c*()*

• 4.2.3.1 Retransmission Timeout Calculation

IETF RFC 1122: 4.2.3.4 When to Send Data.c*[\(SRS\\_Eth\\_00109\)](#page-21-6)*

<span id="page-33-0"></span>**7.5.4 Transport Layer Security (TLS)**

tificateStatus handshake message.c*()*

*[SRS\\_Eth\\_00140\)](#page-22-5)*

**[SWS\_TcpIp\_00374]**{DRAFT} dTcpIp shall be able to process the BasicOCSPResponse according to IETF RFC 6960, section 4.2.1, sent by a TLS server in the Cer-

**[SWS\_TcpIp\_00375]**{DRAFT} dIf the parameter [TcpIpTlsRootCertUpdateCall](#page-212-1)[outFunction](#page-212-1) is enabled, the callout function, provided in it's value and defined in the header file given by [TcpIpTlsRootCertUpdateCalloutHeaderFile](#page-213-0), shall be

**[SWS\_TcpIp\_00379]**{DRAFT} dIf [TcpIpTlsUseExtensionMaxFragmentLength](#page-208-0) is set to TRUE then the max\_fragment\_length extension shall be used to negotiate the max. fragment length between TLS server and client according to IETF RFC 6066, chapter 4. If [TcpIpTlsUseExtensionRecordSizeLimit](#page-209-0) is set to TRUE, this ex-

**[SWS\_TcpIp\_00380]**{DRAFT} dIf [TcpIpTlsUseExtensionTrustedCAKeys](#page-209-1) is set to TRUE then the TLS client shall transmit the elements of [TcpIpTlsTrustedCAList](#page-231-0) in its ClientHello message using the trusted\_ca\_keys extension according to IETF RFC 6066, chapter 6. Each element of [TcpIpTlsTrustedCAList](#page-231-0) represents a KeyM root

**[SWS\_TcpIp\_00381]**{DRAFT} dIf [TcpIpTlsUseExtensionCertificateStatus-](#page-208-1)[Request](#page-208-1) is set to TRUE the status\_request\_v2 extension shall be supported according to IETF RFC 6961. The TLS Client shall transmit a CertificateStatusRequest containing the elements of [TcpIpTlsUseExtensionTrustedCAKeys](#page-209-1) in its ClientHello message. If [TcpIpTlsUseExtensionTrustedCAKeys](#page-209-1) contains more than one ele-

<span id="page-33-1"></span>**[SWS\_TcpIp\_00300]** dTcpIp shall support the Transport Layer Security for TCP communication according to IETF RFC5246, at least chapters 7 and 8.c*[\(SRS\\_Eth\\_00138,](#page-22-4)*

At least those parts from IETF RFC5246 need to be implemented that are required for a basic and compatible interoperability with other nodes without any optional extensions.

**[SWS\_TcpIp\_00301]** dFurther recommendation according to IETF RFC 7525 for a

<span id="page-33-2"></span>**[SWS\_TcpIp\_00302]** dTLS connection requests with TLS version lower than 1.2 (IETF RFC5246) shall be disregarded respectively rejected with an alert. Thus, no backward compatibility handling to TLS versions lower than TLS 1.2 as described in IETF

**[SWS\_TcpIp\_00346]** dIf the TLS connection references TlsCiphersuiteDefinition of type TLS\_VERSION\_V13, then TLS V1.3 shall be the preferred protocol version. Only if this fails and ciphersuites for TLS V1.2 are also assigned to the TLS connection, then

34 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

RFC5246, App. E shall be implemented or supported.c*[\(SRS\\_Eth\\_00138\)](#page-22-4)*

called once a new, valid, root certificate is received during TLS handshake.c*()*

tension must not be sent and must be ignored on reception.c*()*

certificate and is referenced by [TcpIpTlsTrustedCAListEntry](#page-231-1).c*()*

ment, the CertificateStatusRequest shall be of type ocsp\_multi.c*()*

secure TLS implementation shall be considered.c*()*

a downgrade operation to TLS V1.2 shall be allowed.c*()*

Info: If the TLS connection does not contain ciphersuites for TLS V1.3, then the hand-

**[SWS\_TcpIp\_00303]** dSession renegotiation shall be discarded by AUTOSAR TLS

The KeyExchange algorithms as described in section 7.4.7 and section 8 of IETF RFC5246 depend on the ciphersuites. The necessary CSM jobs for key exchange

<span id="page-34-0"></span>**[SWS\_TcpIp\_00304]** dIf ciphersuites for TLS include support for elliptic curves then mandatory parts of IETF RFC 4492 shall be supported accordingly.c*[\(SRS\\_Eth\\_00139\)](#page-22-6)*

At least, the corresponding Key Exchange algorithms according to section 2 of IETF RFC 4492 have to be implemented such as ECDHE. Extensions according to section 5 only have to be supported if certificates with respective elliptic curve parameters are

<span id="page-34-1"></span>**[SWS\_TcpIp\_00329]** dThe TLS implementation must support at least one ciphersuite that corresponds to the DoIP specification ISO13400-2 so that an upper layer is able

**[SWS\_TcpIp\_00305]** dThe TLS connection shall have a configuration parameter that defines if the socket is used for TLS client or TLS server communication from the node's

**[SWS\_TcpIp\_00306]** dA TLS connection that is used for TLS server requires a refer-

In the configuration, TLS connections can be collected in [TcpIpTlsConnection-](#page-204-1)[Group](#page-204-1). If one TLS connection in a group is already active, another TLS connection of the same group shall not be activated. In other words, only one TLS connection of a group shall be active at the same time. This allows to define exclusive resources for a TLS connection group and resources for TLS connections in the same group can be

**[SWS\_TcpIp\_00315]** dA TLS Server shall request client authentication if the selected TLS connection is configured accordingly (i.e. the config parameter [TcpIpTlsUse-](#page-207-0)[ClientAuthenticationRequest](#page-207-0) is set to TRUE). In this case, a local certificate with its private key is also required for a TLS client and shall be provided to the server

**[SWS\_TcpIp\_00349]** dIf [TcpIpTlsUseExtensionRecordSizeLimit](#page-209-0) is set to TRUE then the record\_size\_limit extension shall be used to negotiate the max. fragment length between TLS server and client according to IETF RFC 8449, chapter 4.1.c

The assignment of TLS connections to TCP sockets is either based on static configuration (static TLS connection assignment) or done dynamically by means of an API call

35 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

to connect such a socket to a diagnostic communication.c*[\(SRS\\_Eth\\_00140\)](#page-22-5)*

shake shall be initiated indicating TLS V1.2 protocol.

are therefore referenced in the ciphersuite configuration.

ence to a local certificate with its private key.c*()*

on demand during the TLS handshake.c*()*

(dynamic TLS connection assignment).

implementation.c*()*

expected to be used.

perspective.c*()*

shared.

*()*

**[SWS\_TcpIp\_00307]** dIn dynamic TLS connection assignment a TLS connection shall be assigned to a TCP socket through a function call to [TcpIp\\_ChangeParameter](#page-80-2)() with the ParameterId TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT. The ParameterValue of the function provides a reference to a TLS connection for this socket.c

Note: A typical approach to dynamically assign a TLS connection to a socket is during the channel set-up before a socket connection has been established. However, it shall also be possible to perform this operation after the socket connection has been established. This might be useful starting with plain text communication and later on switching to TLS encrypted communication to accomplish for e.g. a STARTTLS opera-

**[SWS\_TcpIp\_00337]** dFor dynamic TLS connection assignment via [TcpIp\\_-](#page-80-2) [ChangeParameter](#page-80-2)(), the call to [TcpIp\\_ChangeParameter](#page-80-2)() shall initiate the TLS

• a TLS Server shall wait for a ClientHello as the next message on this socket.

• after that TcpIp shall no longer pass on plain messages to upper or lower layer

The successful completion of the TLS handshake is signaled according to

**[SWS\_TcpIp\_00308]** dFor static TLS connection assignment a port and optionally an address is defined for at least one TLS connection, TCP shall check during TCP SYN (either reception or transmission of SYN) if a port assignment is available for any TLS connection and if this TLS connection is not in use. If so, the TCP shall check the ports

**[SWS\_TcpIp\_00343]** dFor static TLS connection assignment the TCP client shall check its remote port configuration when the SYN frame will be transmitted. If the TLS port configuration matches it shall assign the corresponding TLS connection to

Note: This approach rules out use cases where one client uses different TLS settings (including not using TLS at all) for different local sockets when connecting to the same remote listening socket. However, having one client connecting to the same remote listening socket via different local sockets using different TLS settings is deemed an

**[SWS\_TcpIp\_00344]** dFor static TLS connection assignment the TCP server shall check its local port configuration when the SYN frame is received. If the TLS port configuration matches it shall assign the corresponding TLS connection to the socket.c

36 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

and automatically assign this TLS connection to the socket if a port matches.c*()*

• a TLS Client shall start sending a ClientHello message.

exotic use case and is thus deliberately not supported.

*()*

tion.

c*()*

handshake as follows:

[\[SWS\\_TcpIp\\_00345\]](#page-36-1).

the socket.c*()*

*()*

but pass it on to TLS.

Note: This approach rules out use cases where one server uses different TLS settings (including not using TLS at all) for different remote sockets but the same local listening socket. However, having one server using different TLS settings for different clients with the same listening socket is deemed an exotic use case and is thus deliberately

**[SWS\_TcpIp\_00336]** dFor static TLS connection assignment the TCP client shall initiate the TLS handshake if a TLS connection is assigned to the socket after the SYN

**[SWS\_TcpIp\_00309]** dFor static TLS connection assignment at the TCP client the interface [<Up\\_TcpConnected>](#page-98-4) shall not be called after sending the ACK of the SYN to the server. Instead, this function shall be called after the TLS handshake has been

**[SWS\_TcpIp\_00328]** dFor static TLS connection the TCP server shall expect a TLS handshake after the ACK for the SYN has been received. All incoming messages for

**[SWS\_TcpIp\_00310]** dFor static TLS connection assignment at the TCP server side the interface [<Up\\_TcpAccepted>](#page-97-4) shall not be called after the ACK has been received. Instead, this function shall be called after the TLS handshake has been finished suc-

<span id="page-36-1"></span>**[SWS\_TcpIp\_00345]** dFor both dynamic and static TLS connection assignment, the socket owner shall be informed with [<Up\\_TcpIpEvent>](#page-96-4)() and the event type TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED if an event callback is defined for a socket owner and the TLS handshake has been finished successfully. For static TLS connection assignment the call to [<Up\\_TcpIpEvent>](#page-96-4) and the event type TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED shall take place after the call to [<Up\\_TcpAc-](#page-97-4)

<span id="page-36-0"></span>**[SWS\_TcpIp\_00311]** dA TLS server shall select the locally assigned ciphersuite with the highest priority that matches with one of the received ciphersuites. The local certificate that was assigned to this combination of TLS connection and TLS ciphersuite

**[SWS\_TcpIp\_00316]** dThe TLS SERVER shall provide the certificate referenced by [TcpIpTlsConnection](#page-206-1)/ [TcpIpTlsCipherKeyMLocalCertificate](#page-230-0) through the server\_certificate message. The certificate shall be requested from the Key Manager

**[SWS\_TcpIp\_00338]** dIf a certificate is received with the certificate or certificateVerify handshake message of TLS it shall be provided to the Key Manager using the function KeyM\_SetCertificate() with the reference [TcpIpTlsCipherKeyMRemote-](#page-230-1)[Certificate](#page-230-1) of [TcpIpTlsConnection](#page-206-1). Afterwards, the certificate is verified using the function KeyM\_VerifyCertificate() or, if more than one certificate has been received with the handshake message, with the function KeyM\_VerifyCertificateChain(). This function also uses the [TcpIpTlsCipherKeyMRemoteCertificate](#page-230-1)

37 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

not supported.

cessfully.c*()*

reference.c*()*

finished successfully.c*()*

ACK has been transmitted successfully.c*()*

this socket shall further be passed on to TLS.c*()*

[cepted>](#page-97-4)/[<Up\\_TcpConnected>](#page-98-4).c*()*

shall be provided during the handshake.c*[\(SRS\\_Eth\\_00134\)](#page-21-7)*

with the function KeyM\_GetCertificate().c*()*

The TLS module uses CSM jobs that are assigned to the ciphersuite to perform the cryptographic operations. The key material will be negotiated and loaded during the

Note: CSM jobs can run synchronously or asynchronously. If a job shall run in asynchronous or synchronous mode depends on its configuration. For asynchronous jobs a callback is needed which are not defined in this document. They are vendor specific

**[SWS\_TcpIp\_00339]** dTLS shall use the CSM job referenced by [TcpIpTlsCsmRan](#page-204-2)[domGenerateJobRef](#page-204-2) referenced by [TcpIpTlsHandshake](#page-223-1) and referenced in the [TcpIpTlsConnection](#page-206-1) to generate random values. The system outside the TLS is

**[SWS\_TcpIp\_00340]** dAfter selection of the ciphersuite the assigned [TcpIpTl](#page-223-1)[sHandshake](#page-223-1) of the TLS connection will provide all necessary references to CSM jobs

Info: Not all CSM jobs referenced in the [TcpIpTlsHandshake](#page-223-1) container are required. Which of the jobs and keys configured for a TLS handshake are needed for operation mainly depends on the ciphersuite and its associated certificate. They must be preconfigured and assigned accordingly. It also depends on the TLS type if it is a TLS Server or a TLS Client, which ciphersuites are assigned to the TLS connections and which public key type is contained in the certificate, i.e. if it is an ECC or RSA public

The following table provides an overview of jobs and keys for CSM that needs to be

38 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Job type RSA ECC TcpIpTlsCsmPrfMac[Job|Key]Ref C/S C/S TcpIpTlsCsmHashVerifyJobRef C/S C/S TcpIpTlsCsmMasterSecretKeyRef C/S C/S TcpIpTlsCsmKeyExchangeCalcPubValJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeKeyRef - C/S<sup>2</sup> TcpIpTlsCsmKeyExchangeCalcSecretJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeSignatureGenerate[Job|Key]Ref - S/B TcpIpTlsCsmKeyExchangeSignatureVerify[Job|Key]Ref - C/B TcpIpTlsCsmKeyExchangeEncrypt[Job|Key]Ref C/B - TcpIpTlsCsmKeyExchangeDecrypt[Job|Key]Ref S/B -

and shall be configured accordingly in the CSM as documented.

responsible to collect entropy to seed the RNG if needed.c*()*

configured for the handshake operation:

C: TLS Client implementation

S: TLS Server implementation

B: Additionally required if client authentication is activated.

<sup>1</sup> Reference is used for asynchronous DH(E) operation.

<sup>2</sup> Reference is used for synchronous DH(E) operation.

and keys necessary to accomplish the key exchange algorithms.c*()*

handshake.

key.

The following examples can be used as a guideline.

into [TcpIpTlsCsmKeyExchangeDecryptKeyRef](#page-225-2).

A ciphersuite that references RSA provides [TcpIpTlsCsmKeyExchangeEncryp](#page-225-0)[tJobRef](#page-225-0) for the TLS client to encrypt the pre-master secret. First, the TLS client verifies the received certificate, will take the public key and copy it into the CSM key location referenced by [TcpIpTlsCsmKeyExchangeEncryptKeyRef](#page-225-1). Then encrypts the pre-master secret and send it to the TLS server. The Server uses [TcpIpTlsCsmKeyExchangeDecryptJobRef](#page-224-0) to decrypt the pre-master secret. The job either references statically the private key or, if [TcpIpTlsConnec](#page-206-1)[tion](#page-206-1)/ [TcpIpTlsCipherKeyMLocalCertificate](#page-230-0)/ KeyMCertPrivateKeyStorageCryptoKeyRef/ KeyMCryptoKeyCsmKeyTargetRef is available, copy this key

A ciphersuite references ECDHE\_ECDSA and the used certificate contains appropriate ECC keys, ECDSA capable in this case. The server generates DH-parameter using the crypto job Csm\_KeyExchangeCalcPubVal() using the reference to [TcpIpTlsCsmKeyExchangeKeyRef](#page-226-0) and signs the result using [TcpIpTlsHand](#page-223-1)[shake](#page-223-1)/ [TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef](#page-226-1) holding a reference to the certificate private key. If the key is not statically assigned to the job it must be copied accordingly (see Example #1). The resulting data is sent to the TLS client, who verifies the certificate and uses the key of the certificate to verify the provided ECDSA signature from the server using [TcpIpTlsHandshake](#page-223-1)/ [TcpIpTlsC](#page-227-0)[smKeyExchangeSignatureVerifyKeyRef](#page-227-0). Afterwards, if successful, calculates its own DH parameter and provides this to the server. Both, TLS client and server will

then calculate the pre-master secret using Csm\_KeyExchangeCalcSecret().

The selected ciphersuite defines a pre-shared key according to IETF RFC 4279. The server provides the psk\_identity\_hint in the ServerKeyExchange message. This can either be derived from the [TcpIpTlsPskIdentity](#page-232-1)/ [TcpIpTlsPresharedKeyIden](#page-233-0)[tityHint](#page-233-0) or, if not specified, it can be queried from the user callback [TcpIpTlsP](#page-234-0)[skGetKeyIdentityHintFunc](#page-234-0). The TLS client uses the hint to select a pre-shared key that is known by both the TLS Client and this TLS Server. If one key can uniquely be identified with the identity hint, then the [TcpIpTlsPskIdentity](#page-232-1) configuration can be used as an alternative to the callback functions. In this case, the selected key can be determined by [TcpIpTlsPresharedKeyIdentityHint](#page-233-0) and the [TcpIpTl](#page-232-2)[sPresharedKeyIdentity](#page-232-2) with [TcpIpTlsPresharedKeyCsmKeyRef](#page-235-0) can be used [f](#page-233-1)urther. A more flexible solution provides the usage of the callback [TcpIpTlsPskGet-](#page-233-1)

39 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Example #1:**

**Example #2:**

**Example #3:**

[ClientKeyIdentityFunc](#page-233-1) that allows the selection of a key with its identity at runtime. After the key and its identity has been selected on the client side, the psk\_identity will be provided back to the TLS server through the ClientKeyExchange message. On the TLS server side, the corresponding key can be identified in the same way, either through the static configuration of [TcpIpTlsPskIdentity](#page-232-1)/ [TcpIpTlsPreshared-](#page-232-2)[KeyIdentity](#page-232-2) or can be queried through a callback function determined by [TcpIpTl](#page-234-1)[sPskGetServerKeyIdentityFunc](#page-234-1) on server side. After the key has been selected, the master secret can be determined with the corresponding CSM jobs that are allo-

**[SWS\_TcpIp\_00341]** dTLS shall use [TcpIpTlsHandshake](#page-223-1) /[TcpIpTlsC](#page-223-2)[smHashVerifyJobRef](#page-223-2) to calculate the hash over the handshake messages

**[SWS\_TcpIp\_00347]** dTLS shall use [TcpIpTlsCsmPrfMacJobRef](#page-228-0) to calculate the master secret. The configuration item [TcpIpTlsCsmPRFSupportType](#page-223-3) shall specify

If [TcpIpTlsCsmPRFSupportType](#page-223-3) is set to TLS\_PRF\_CSM\_NO\_SUPPORT then [TcpIpTlsCsmPrfMacJobRef](#page-228-0) references a job for MAC generation. If it is set to TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT, then the re-direction support mentioned below shall be used. If the configuration is set to TLS\_PRF\_CSM\_FULL\_SUPPORT then the CSM job will generate the master secret completely on its own. The TLS just need to call the job and the master secret will be available in the element ID #1 of [TcpIpTlsCsmMasterSecretKeyRef](#page-227-1). A key

It is recommended to use input and output re-direction for the [TcpIpTlsCsmPrf-](#page-228-0)[MacJobRef](#page-228-0), that was introduced in CSM with AUTOSAR V4.4. This allows to leave the master secret and intermediate results of the calculation within the crypto driver (e.g. in HSM). The key elements of [TcpIpTlsCsmPrfMacKeyRef](#page-228-1) is used for input and [TcpIpTlsCsmMasterSecretKeyRef](#page-227-1) as output reference for this job. Csm\_KeyElementSet() is used for initial value settings, Csm\_KeyCopy() and Csm\_- KeyElementCopyPartial() are used to set-up the input values for the job operation. Csm\_KeyElementCopyPartial() is finally used to distribute the master secret results to the [TcpIpTlsCiphersuiteWorker](#page-218-1) key references that are used by the

**[SWS\_TcpIp\_00312]** dIf [TcpIpTlsServerNameIdentification](#page-229-1) is configured for a TLS connection the configured name shall be added to the Client Hello message as

**[SWS\_TcpIp\_00313]** dIf a TLS server receives a ClientHello message that contains a server name identification with length greater than 0 the server shall search in [TcpIpTlsCertificateIdentity](#page-229-2) for a matching identity reference and shall pro-

40 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

vide the certificate that is located in this container during the handshake.c*()*

cated in the [TcpIpTlsHandshake](#page-223-1) container.

which is provided with the finish handshake message.c*()*

distribution to the worker jobs must be done in any case.

worker jobs during application data transmission.

the server name identification (SNI).c*()*

how the CSM job supports the generation of the master secret.c*()*

**[SWS\_TcpIp\_00314]** dThe time stamp information that is contained in the ClientHello message shall be provided through the configured [TcpIpTlsConnectionGetTime-](#page-206-2)

<span id="page-40-8"></span>**[SWS\_TcpIp\_00325]** dIf a ciphersuite is used for pre-shared keys and [TcpIpTl](#page-216-0)[sUsePresharedKeys](#page-216-0) is set to TRUE, callback functions shall provide the necessary information on the TLS client and the TLS server side to select the pre-shared keys according to IETF RFC 4279. The callbacks are used to provide the identity hint and eventually the key identification during the handshake. The callback functions are used to select the CSM key that is used for further processing. Alternatively, if callback functions are not configured, the static parameter configuration from [TcpIpTlsPskIden-](#page-232-1)

<span id="page-40-6"></span>**[SWS\_TcpIp\_00326]** dTLS shall be able to open and maintain a maximum number of

<span id="page-40-7"></span>**[SWS\_TcpIp\_00327]** dTCP data streams shall be segmented by TLS into fragments. The maximum size of a fragment shall be used as configured in [TcpIpTlsMaxFrag](#page-207-1)[mentLength](#page-207-1). A TCP socket must be able to transmit at least such a fragment within

**[SWS\_TcpIp\_00348]** dOn reception of a TLS "close\_notify" message the TLS connection shall be closed and all security related resources shall be destroyed. It shall not be possible to perform further plain text communication through TCP on this socket after the TLS connection was closed. Thus, it is recommended to close the TCP socket,

<span id="page-40-5"></span>**[SWS\_TcpIp\_00200]** dThe server part of the Dynamic Host Configuration Protocol shall be pre compile time configurable ON/OFF by the configuration parameter

<span id="page-40-3"></span>**[SWS\_TcpIp\_00201]** dThe server part of the Dynamic Host Configuration Protocol shall respond to client requests by assigning an available IP address according to the

<span id="page-40-4"></span>**[SWS\_TcpIp\_00218]** dIf the configuration contains [TcpIpDhcpAddressAssign](#page-139-1)[ment](#page-139-1) that refer to specific ports of an Ethernet Switch, DHCP server shall identify the port the request was received from, by calling EthIf\_GetPortMacAddr() with the MAC address of the DHCP client and choose an available IP address of the [TcpIpDhcpAddressAssignment](#page-139-1) related to the same port.c*[\(SRS\\_Eth\\_00087\)](#page-21-5)*

<span id="page-40-2"></span>**[SWS\_TcpIp\_00058]** dThe TcpIp shall implement the client and the server part of the Dynamic Host Configuration Protocol (DHCPv4) for the dynamic configuration of

41 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIpDhcpServerEnabled](#page-114-1) (see [\[ECUC\\_TcpIp\\_00183\]](#page-114-2))c*[\(SRS\\_Eth\\_00088\)](#page-21-10)*

DHCP server configuration for the related [TcpIpCtrl](#page-128-1).c*[\(SRS\\_Eth\\_00087\)](#page-21-5)*

<span id="page-40-1"></span>**7.5.5.1 Dynamic Host Configuration Protocol (DHCPv4)**

connections as defined in [TcpIpTlsMaxConnections](#page-203-1).c*[\(SRS\\_Eth\\_00135\)](#page-21-8)*

[tity](#page-232-1) can be used.c*[\(SRS\\_Eth\\_00141,](#page-22-7) [SRS\\_Eth\\_00137\)](#page-22-8)*

[Func](#page-206-2) callout function.c*()*

one segment.c*[\(SRS\\_Eth\\_00136\)](#page-21-9)*

<span id="page-40-0"></span>**7.5.5 Dynamic Host Configuration Protocol**

too.c*()*

IPv4 addresses as defined in IETF RFC 2131 (Dynamic Host Configuration Protocol).c

**[SWS\_TcpIp\_00152]** dThe TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv4 Client requirements as defined in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4 (DHCPv4) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 2 The Client FQDN Option and section 3 DHCP Client Behavior shall be supported.

**[SWS\_TcpIp\_00166]** dThe TcpIp shall support the client part of the Dynamic Host Configuration Protocol for IPv6 (DHCPv6) which enables DHCP servers to pass configuration parameters such as IPv6 network addresses to IPv6 nodes as defined in IETF RFC 3315 (Dynamic Host Configuration Protocol for IPv6 (DHCPv6)).Due to the fact that only the client functionality shall be supported, the following sections shall not

*[\(SRS\\_Eth\\_00087,](#page-21-5) [SRS\\_Eth\\_00088\)](#page-21-10)*

be supported:

c*()*

fulfilled:

• Relay Agent Behavior

<span id="page-41-1"></span>**7.6 Message Reception**

in the local address table ([TcpIpAddrId](#page-180-2)).

• Server Behavior

Sub-Section 3.2, 3.3, 3.5 shall not be supported.c*()*

<span id="page-41-0"></span>**7.5.5.2 Dynamic Host Configuration Protocol (DHCPv6)**

• Section 12. Management of Temporary Addresses

supported. Sub-Section 5.1, 5.2, 5.4 shall not be supported.c*()*

• Section 22.5. Identity Association for Temporary Addresses Option

**[SWS\_TcpIp\_00167]** dThe TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv6 Client requirements as defined in IETF RFC 4704 (The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 4 DHCPv6 Client FQDN Option and section 5 DHCPv6 Client Behavior shall be

**[SWS\_TcpIp\_00169]** dThe TcpIp IP-layer shall map received IP datagrams to an entry

The local address table mapping is successfully if ALL of the following conditions are

42 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• Section 21. Authentication of DHCP Messages

• Section 22.11. Authentication Option

• Section 22.14. Rapid Commit Option

1. The receiving interface matches the interface assigned to the local address table

2. The destination IP address contained in the IP header matches the currently

All IP datagrams which cannot be mapped to an entry in the local address table shall be silently discarded. All successfully mapped IP datagrams shall be forwarded to the

**[SWS\_TcpIp\_00359]** dIf IPsec is has been configured, all received IP datagrams shall

The IP datagram is only forwarded to the upper layer if it contains a valid Authentication header as per IETF RFC 4302. Otherwise the IP Datagram shall be

The IP datagram is forwarded to the upper layer without any IPSec processing.

<span id="page-42-0"></span>**[SWS\_TcpIp\_00260]** dAll IP datagrams mapped to an IPv6 entry in the local address table, configured with the optional [TcpIpLocalAddrIPv6ExtHeaderFilterRef](#page-181-0) ([\[ECUC\\_TcpIp\\_00200\]](#page-181-1)), that contains at least one IPv6 extension header not listed in the referenced [TcpIpIpV6ConfigExtHeaderFilter](#page-158-1) ([\[ECUC\\_TcpIp\\_00198\]](#page-158-2)) shall be silently discarded. If the Ipv6 entry in the local address table is not configured with the optional [TcpIpLocalAddrIPv6ExtHeaderFilterRef](#page-181-0), then this frame shall be

**[SWS\_TcpIp\_00170]** dThe TcpIp UDP-layer shall map received UDP datagrams to sockets based on the destination port as contained in the UDP protocol header and the local address ([TcpIpAddrId](#page-180-2)). The local address ([TcpIpAddrId](#page-180-2)) matches if ANY of

• The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl

is identical to the EthIfCtrl used in the local address ([TcpIpAddrId](#page-180-2))

The socket is bound to a local address and the EthIfCtrl is identical to the EthIfCtrl used in the local address ([TcpIpAddrId](#page-180-2)) and the received local address ([TcpI-](#page-180-2)

43 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• The socket is bound to the local address ([TcpIpAddrId](#page-180-2))

• The socket is bound to TCPIP\_LOCALADDRID\_ANY

The IP datagram shall be dropped without any IPSec processing.

assigned IP address of the local address table entry.

be mapped to a Security Policy entry and processed as below:

1. **TCPIP\_IPSEC\_POLICY\_PROTECT:**

2. **TCPIP\_IPSEC\_POLICY\_BYPASS:**

3. **TCPIP\_IPSEC\_POLICY\_DISCARD:**

processed.c*[\(SRS\\_Eth\\_00111\)](#page-21-0)*

the following conditions is fulfilled:

[pAddrId](#page-180-2)) is a broadcast address.c*()*

dropped and optional callback invoked.

entry (EthIfCtrl).

upper layer protocol.c*()*

c*()*

**[SWS\_TcpIp\_00171]** dFor received UDP datagrams where the local address ([TcpI](#page-180-2)[pAddrId](#page-180-2)) is a broadcast or multicast address, all matching sockets shall receive the

Note: A socket may either be explicitly bound to a local IP address by using [TcpIp\\_-](#page-66-1) [Bind](#page-66-1)() or implicitly as part of [TcpIp\\_UdpTransmit](#page-88-2)() (if it is called without a previous

<span id="page-43-1"></span>**[SWS\_TcpIp\_00172]** dThe TcpIp TCP-layer shall map received TCP datagrams to sockets based on the destination port as contained in the TCP protocol header and the local address ([TcpIpAddrId](#page-180-2)). The local address ([TcpIpAddrId](#page-180-2)) matches if ANY of

• The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl

**[SWS\_TcpIp\_00173]** dSockets with established TCP connections shall match source port, source IP address, destination port and destination IP address as contained in the protocol headers additionally to the generic TCP mapping criteria described in

**[SWS\_TcpIp\_00174]** dReceived TCP datagrams where the local address ([TcpIpAd-](#page-180-2)

<span id="page-43-0"></span>**[SWS\_TcpIp\_00266]** dIf the filtering of TCP options has been enabled on a socket via [TcpIp\\_ChangeParameter](#page-80-2)(), the TcpIp shall check received segments against the allowed list of options ([\[ECUC\\_TcpIp\\_00202\]](#page-201-1) [TcpIpTcpConfigOptionFilter](#page-201-2)) and if it contains at least one TCP option not listed the segment shall be silently discarded.c

**[SWS\_TcpIp\_00203]** dFor receptions the TcpIp Module shall ignore the protocol checksum fields of frames with respect to the configuration of the Ethernet Controller

• for IPv4 frames if IPv4 checksum verification in hardware is enabled, i.e. EthC-

• for ICMP frames if ICMP checksum verification in hardware is enabled, i.e. EthC-

• for TCP frames if TCP checksum verification in hardware is enabled, i.e. EthC-

• for UDP frames if UDP checksum verification in hardware is enabled, i.e. EthC-

44 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• The socket is bound to a unicast local address ([TcpIpAddrId](#page-180-2))

is identical to the used in the local address ([TcpIpAddrId](#page-180-2))

[drId](#page-180-2)) is a broadcast or multicast address, shall be silently discarded.c*()*

trlEnableOffloadChecksumIPv4 is set to TRUE

trlEnableOffloadChecksumICMP is set to TRUE

trlEnableOffloadChecksumTCP is set to TRUE

trlEnableOffloadChecksumUDP is set to TRUE

• The socket is bound to TCPIP\_LOCALADDRID\_ANY

incoming message.c*()*

call of [TcpIp\\_Bind](#page-66-1)()).

[\[SWS\\_TcpIp\\_00172\]](#page-43-1).c*()*

*[\(SRS\\_Eth\\_00111\)](#page-21-0)*

according to the following list:

c*()*

the following conditions is fulfilled:

In all other cases, the TcpIp module shall treat frames with mismatching checksums

<span id="page-44-1"></span>**[SWS\_TcpIp\_00279]** dFor receptions the TcpIp Module shall accept UDP datagrams containing a zero checksum only on sockets that have been configured accordingly (i.e. [TcpIp\\_ChangeParameter](#page-80-2)() has been called with

<span id="page-44-2"></span>**[SWS\_TcpIp\_00296]** dIf the measurement data is enabled (see [TcpIpGetAn](#page-115-0)[dResetMeasurementDataApi](#page-115-0)), TcpIp shall increment the corresponding measure-

• If a TCP datagram is accepted and the socket is assigned to a TLS connection,

• If a received TLS application message was successfully processed and verified, the data contents should be passed back to TCP to further provide it to the configured upper layer. This provides full transparency of data reception to the upper

• If message reception is passed on to TLS but cannot be processed, because a TLS connection has not yet been established or the message cannot be authen-

• After TLS has processed a message and all data has been consumed completey, TCP should be notified to release all related resources for this message, regard-

**[SWS\_TcpIp\_00175]** dIf data is transmitted using a socket which is bound to an IPv4 Unicast local address ([TcpIpAddrId](#page-180-2)) the TcpIp shall use the IP address assigned to the local address ([TcpIpAddrId](#page-180-2)) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address ([TcpI-](#page-180-2)

**[SWS\_TcpIp\_00176]** dIf data is transmitted using an IPv4 socket which is bound to a local address ([TcpIpAddrId](#page-180-2)) using the wildcard "ANY", then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-180-2)), which is of type IPv4 Unicast and assigned to the same EthIfCtrl, as the bound local address ([TcpIpAddrId](#page-180-2))

**[SWS\_TcpIp\_00177]** dIf data is transmitted using an IPv4 socket which is bound to TCPIP\_LOCALADDRID\_ANY, then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-180-2)), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP ad-

45 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ticated and/or decrypted correctly, the message should be dropped.

TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).c*[\(SRS\\_Eth\\_00019\)](#page-20-12)*

The following guidelines are recommended for TLS data handling:

TCP should pass the data to TLS for further processing.

less if the message was processed successfully or not.

ment data whenever a received datagram is discarded.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

according the related protocol specification.c*()*

layer.

<span id="page-44-0"></span>**7.7 Message Transmission**

as source IP address in the IP datagram header.c*()*

[pAddrId](#page-180-2)) is mapped to.c*()*

dress in the IP datagram header. If no matching subnet is found the IPv4 Unicast local

**[SWS\_TcpIp\_00178]** dIf data is transmitted using an IPv4 UDP socket which is bound to a local address ([TcpIpAddrId](#page-180-2)) of type Multicast, then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-180-2)), which is of type IPv4 Unicast and assigned to the same EthIfCtrl, as the bound local address ([TcpIpAddrId](#page-180-2))

**[SWS\_TcpIp\_00179]** dIf data is transmitted using an IPv4 UDP socket which is bound to a local address ([TcpIpAddrId](#page-180-2)) of type Broadcast, then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-180-2)), which is of type IPv4 Unicast and assigned to the same EthIfCtrl, as the bound local address ([TcpIpAddrId](#page-180-2))

**[SWS\_TcpIp\_00180]** dIf data is transmitted using an IPv4 UDP socket which is not bound, then the TcpIp uses the IP address of the configured local address ([TcpIpAd](#page-180-2)[drId](#page-180-2)), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast local address ([TcpIpAd-](#page-180-2)

**[SWS\_TcpIp\_00181]** dIf data is transmitted using a socket which is bound to an IPv6 Unicast local address ([TcpIpAddrId](#page-180-2)) the TcpIp shall use the IP address assigned to local address ([TcpIpAddrId](#page-180-2)) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address ([TcpIpAddrId](#page-180-2))

**[SWS\_TcpIp\_00182]** dIf data is transmitted using an IPv6 socket which is bound to a local address ([TcpIpAddrId](#page-180-2)) using the wildcard "ANY", the TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses ([TcpIpAddrId](#page-180-2)) on the

**[SWS\_TcpIp\_00183]** dIf data is transmitted using an IPv6 socket which is bound to TCPIP\_LOCALADDRID\_ANY, the TcpIp shall select the interface that has a local address ([TcpIpAddrId](#page-180-2)) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6).c

**[SWS\_TcpIp\_00184]** dIf data is transmitted using an IPv6 UDP socket which is bound to a local address ([TcpIpAddrId](#page-180-2)) of type Multicast, the TcpIp - shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses ([TcpIpAddrId](#page-180-2)) on the

46 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

same EthIfCtrl as the bound local address ([TcpIpAddrId](#page-180-2)) only.c*()*

same EthIfCtrl as the bound local address ([TcpIpAddrId](#page-180-2)) only.c*()*

address ([TcpIpAddrId](#page-180-2)) of EthIfCtrl = 0 is selected.c*()*

as source IP address in the IP datagram header.c*()*

as source IP address in the IP datagram header.c*()*

[drId](#page-180-2)) of EthIfCtrl = 0 is selected.c*()*

is mapped to.c*()*

*()*

**[SWS\_TcpIp\_00185]** dIf data is transmitted using an IPv6 UDP socket which is not bound, the TcpIp shall select the interface that has a local address ([TcpIpAddrId](#page-180-2)) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in

**[SWS\_TcpIp\_00101]** dThe TcpIp shall choose the correct next hop for each datagram it sends according to IETF RFC 1122, section 3.3.1.1. (IPv4) and IETF RFC4861

**[SWS\_TcpIp\_00131]** dTcpIp shall always call EthIf\_Transmit() with parameter Tx-

<span id="page-46-1"></span>**[SWS\_TcpIp\_00191]** dIf the parameter [TcpIpArpPacketQueueEnabled](#page-143-3) is set to TRUE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 1122, section 2.3.2.2 and accept the

**[SWS\_TcpIp\_00192]** dIf the parameter [TcpIpArpPacketQueueEnabled](#page-143-3) is set to FALSE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address resolu-

<span id="page-46-2"></span>**[SWS\_TcpIp\_00193]** dIf the parameter [TcpIpNdpPacketQueueEnabled](#page-168-0) is set to TRUE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 4861, section 7.2.2 and accept

**[SWS\_TcpIp\_00194]** dIf the parameter [TcpIpNdpPacketQueueEnabled](#page-168-0) is set to FALSE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address

<span id="page-46-0"></span>**[SWS\_TcpIp\_00202]** dAfter the maximum retries configured via [\[ECUC\\_TcpIp\\_00069\]](#page-197-0)

**[SWS\_TcpIp\_00204]** dFor transmissions the TcpIp Module shall skip the calculation of the protocol checksums and fill the field with the value 0 for frames with respect to the

47 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• either TCPIP\_PARAMID\_TCP\_RETRANSMIT\_TIMEOUT if provided by [TcpIp\\_-](#page-80-2)

• [TcpIpTcpRetransmissionTimeout](#page-198-1) if TCPIP\_PARAMID\_TCP\_RETRANSMIT\_TIMEOUT

section 5 of IETF RFC 6724 (Default Address Selection for IPv6).c*()*

section 5.2. Conceptual Sending Algorithm (IPv6).c*()*

tion but reject the transmission request with E\_NOT\_OK.c*()*

resolution but reject the transmission request with E\_NOT\_OK.c*()*

was not provided by [TcpIp\\_ChangeParameter](#page-80-2)()

shall be restarted the last time before the TCP connection is closed.c*()*

configuration of the Ethernet Controller according the following list:

Confirmation set to FALSE.c*()*

transmission request with E\_OK.c*()*

the transmission request with E\_OK.c*()*

are transmitted, the timer according to

[ChangeParameter](#page-80-2)() or

• for IPv4 frames if IPv4 checksum calculation in hardware is enabled, i.e. EthC-

• for not fragmented ICMP frames if ICMP checksum calculation in hardware is

• for TCP frames if TCP checksum calculation in hardware is enabled, EthCtr-

• for not fragmented UDP frames if UDP checksum calculation in hardware is en-

In all other cases, the TcpIp module shall calculate the checksum according the related

<span id="page-47-0"></span>**[SWS\_TcpIp\_00280]** dFor transmissions the TcpIp Module shall skip the calculation of the UDP protocol checksum and use the value zero instead, on sockets that have been configured accordingly (i.e. [TcpIp\\_ChangeParameter](#page-80-2)() has been called with

<span id="page-47-1"></span>**[SWS\_TcpIp\_00267]** dPer default or if [TcpIp\\_ChangeParameter](#page-80-2)() with ParameterId set to TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to TRUE has been called for a socket, the maximum size for outbound datagrams from this socket shall

<span id="page-47-2"></span>**[SWS\_TcpIp\_00268]** dIf [TcpIp\\_ChangeParameter](#page-80-2)() with ParameterId set to TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to FALSE has been called for a socket, the maximum size for outbound datagrams from this socket is be determined

**[SWS\_TcpIp\_00320]** dIf transmission is requested from upper layer to TCP and the connection is configured for TLS but the handshake has not yet been started or com-

**[SWS\_TcpIp\_00360]** dIf IPSec is has been configured, each IP datagram to be sent

**[SWS\_TcpIp\_00363]** dIf [TcpIp\\_IsConnectionReady](#page-87-0)() is called and a security as-

48 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Authentication header as per IETF RFC 4302 shall be inserted after the IP

by TcpIp shall be mapped to a Security Policy entry and processed as following:

The IP datagram is transmitted without any IPSec processing.

enabled, EthCtrlEnableOffloadChecksumICMP is set to TRUE

abled, EthCtrlEnableOffloadChecksumUDP is set to TRUE

TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).c*[\(SRS\\_Eth\\_00019\)](#page-20-12)*

be determined by the Path MTU discovery.c*[\(SRS\\_Eth\\_00097\)](#page-21-12)*

pleted, the message transmission request shall return E\_NOT\_OK.c*()*

by the static configuration.c*[\(SRS\\_Eth\\_00097\)](#page-21-12)*

• **TCPIP\_IPSEC\_POLICY\_PROTECT:**

• **TCPIP\_IPSEC\_POLICY\_BYPASS:**

• **TCPIP\_IPSEC\_POLICY\_DISCARD:**

The IP datagram shall be dropped.

sociation is configured, the module shall:

header.

c*()*

trlEnableOffloadChecksumIPv4 is set to TRUE

lEnableOffloadChecksumTCP is set to TRUE

protocol specification.c*()*

• check if socket exists and is bound to an assigned local address.

• check if a security association is established for this socket.

If all checks are successful, the function shall return TCPIP\_E\_OK.c*()*

• check if socket exists and is bound to an assigned local address.

If all checks are successful, the function shall return TCPIP\_E\_OK.c*()*

resolution (if not already started) and return TCPIP\_E\_PENDING.c*()*

a security association is configured but not established:

TCPIP\_E\_PENDING.

TCPIP\_E\_NOT\_OK.

return TCPIP\_E\_PENDING.

<span id="page-48-0"></span>**7.8 TCP/IP Stack state handling**

sociation is not configured, the module shall:

*()*

c*()*

• check if the provided remote address has a corresponding physical address.

**[SWS\_TcpIp\_00365]** dIf [TcpIp\\_IsConnectionReady](#page-87-0)() is called and a security as-

• check if the provided remote address has a corresponding physical address.

**[SWS\_TcpIp\_00366]** dIf [TcpIp\\_IsConnectionReady](#page-87-0)() is called and the socket is not bound to an assigned local address, the function shall return TCPIP\_E\_NOT\_OK.c

**[SWS\_TcpIp\_00367]** dIf [TcpIp\\_IsConnectionReady](#page-87-0)() is called and the provided remote address has no corresponding physical address, TcpIp shall start the address

**[SWS\_TcpIp\_00368]** dIf [TcpIp\\_IsConnectionReady](#page-87-0)() is called and for the socket

• If the security association establishment is in progress, TcpIp shall return

• If the security association establishment is not started and the security association allows to initiate the secure connection, TcpIp shall start establishment and

• If the security association establishment is not started and the security association does not allow to initiate the secure connection, TcpIp shall return

**[SWS\_TcpIp\_00083]** dThe TcpIp module shall maintain a separate state for each EthIf controller used by the TcpIp module, store the latest state request and distinguish at least the following states: TCPIP\_STATE\_OFFLINE, TCPIP\_STATE\_STARTUP, TCPIP\_STATE\_ONLINE, TCPIP\_STATE\_ONHOLD, and TCPIP\_STATE\_SHUTDOWN.c*()*

**[SWS\_TcpIp\_00136]** dThe TcpIp module shall initiate according actions to achieve the

49 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

requested state if the stored state request is not the active state.c*()*

**[SWS\_TcpIp\_00084]** dAfter each transition the TcpIp module shall report the new state

<span id="page-49-0"></span>**[SWS\_TcpIp\_00075]** dIf TCPIP\_STATE\_ONLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_OFFLINE for that EthIf controller, the TcpIp

• enable all IP address assignments according to the configured assignment methods ([TcpIpAssignmentMethod](#page-182-2)) and triggers ([TcpIpAssignmentTrig](#page-183-2)[ger](#page-183-2)) for that EthIf controller. (Note: If the assignment trigger is configured to TCPIP\_MANUAL no assignment is actually performed but initiation by the upper

**[SWS\_TcpIp\_00127]** dIn case multiple IP address assignment methods are configured and a new address from an assignment method with a higher priority (1 is highest) becomes available, TcpIp shall use the new IP address and release the IP address

**[SWS\_TcpIp\_00088]** dIf TCPIP\_STATE\_OFFLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller, the TcpIp

**[SWS\_TcpIp\_00085]** dIf at least one IP address has been successfully assigned to an EthIf controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller, the TcpIp module shall enter the state TCPIP\_STATE\_ONLINE for the EthIf

Note: After successfully assignment of an IP address to the EthIf controller the upper layer module will be notified via [<Up\\_LocalIpAddrAssignmentChg>](#page-99-2)() with State

**[SWS\_TcpIp\_00076]** dIf TCPIP\_STATE\_ONHOLD is requested for an EthIf controller and the current state is TCPIP\_STATE\_ONLINE for that EthIf controller, the TcpIp mod-

• notify the upper layer via [<Up\\_LocalIpAddrAssignmentChg>](#page-99-2)() with State TCPIP\_IPADDR\_STATE\_ONHOLD for all assigned IP addresses of the related

• deactivate the communication within the TcpIp module for the related EthIf con-

50 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• enter the state TCPIP\_STATE\_ONHOLD for the EthIf controller.

• enter the state TCPIP\_STATE\_STARTUP for the EthIf controller.

previously assigned by an assignment method with a lower priority.c*()*

• abort all ongoing IP address assignment actions appropriate and

• enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.

to EthSM via EthSM\_TcpIpModeIndication().c*()*

module shall

module shall

controller.c*()*

ule shall

TCPIP\_IPADDR\_STATE\_ASSIGNED.

EthIf controller, and

troller, and

c*()*

c*()*

layer enabled) and

**[SWS\_TcpIp\_00086]** dIf TCPIP\_STATE\_ONLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_ONHOLD for that EthIf controller, the TcpIp mod-

• reactivate the communication within the TcpIp module for the related EthIf con-

• call [<Up\\_LocalIpAddrAssignmentChg>](#page-99-2)() with State TCPIP\_IPADDR\_STATE\_ASSIGNED for all assigned IP addresses of the

<span id="page-50-0"></span>**[SWS\_TcpIp\_00077]** dIf TCPIP\_STATE\_OFFLINE is requested or all assigned IP address have been released for an EthIf controller and the current state is TCPIP\_STATE\_ONLINE or TCPIP\_STATE\_ONHOLD for that EthIf controller, the TcpIp

• call [<Up\\_LocalIpAddrAssignmentChg>](#page-99-2)() with State TCPIP\_IPADDR\_STATE\_UNASSIGNED for all assigned IP addresses of the

• deactivate the communication within the TcpIp module for the related EthIf con-

• release related resources, i.e. any socket using the EthIf controller shall be closed and thereafter any IP address assigned to the EthIf controller shall be

• in case the no EthIf controller is assigned any more, all unbound sockets shall be

**[SWS\_TcpIp\_00372]** dIf TCPIP\_STATE\_ONLINE is requested and the current state of

• immediately finish releasing all related resources stated in [\[SWS\\_TcpIp\\_00077\]](#page-50-0),

• TCP connections shall be aborted and the ones that are still in one of the states (SYN-RECEIVED, CLOSE-WAIT, FIN-WAIT-1, FIN-WAIT-2) shall transmit a RST-segment to inform a remote host as soon as possible that the connection

• enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller without indication

51 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• enter the state TCPIP\_STATE\_SHUTDOWN for the EthIf controller.

an EthIf controller is TCPIP\_STATE\_SHUTDOWN, then TcpIp module shall

• enter the state TCPIP\_STATE\_ONLINE for the EthIf controller.

c*()*

c*()*

c*()*

module shall

troller,

unassigned,

was closed,

this state to the EthSM,

ule shall

troller,

related EthIf controller, and

related EthIf controller,

released as well, and

• after all resources have been released and state TCPIP\_STATE\_OFFLINE was entered, start assigning the resources according to the requirement

**[SWS\_TcpIp\_00087]** dIf the current state of an EthIf controller is TCPIP\_STATE\_SHUTDOWN and all related resources have been released, the TcpIp module shall enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.c*()*

**[SWS\_TcpIp\_00094]** dThe TcpIp module shall only accept new TCP connections if the

**[SWS\_TcpIp\_00144]** dThe TcpIp module shall indicate events related to sockets to the upper layer module by using the [<Up\\_TcpIpEvent>](#page-96-4) API and the following events: TCPIP\_TCP\_RESET, TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_FIN\_RECEIVED

Section "Error Handling" of the document [\[5\]](#page-11-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

The following table lists development error IDs the Tcp/Ip shall use for reporting of

**[SWS\_TCPIP\_00042] Definiton of development errors in module TcpIp** d

*Type of error Related error code Error value* API service called before initializing the module TCPIP\_E\_UNINIT 0x01 API service called with NULL pointer TCPIP\_E\_PARAM\_POINTER 0x02 Invalid argument TCPIP\_E\_INV\_ARG 0x03 No buffer space available TCPIP\_E\_NOBUFS 0x04 Message too long TCPIP\_E\_MSGSIZE 0x07 Protocol wrong type for socket TCPIP\_E\_PROTOTYPE 0x08 Address already in use TCPIP\_E\_ADDRINUSE 0x09 Can't assign requested address TCPIP\_E\_ADDRNOTAVAIL 0x0A Socket is already connected TCPIP\_E\_ISCONN 0x0B

5

52 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

related EthIf controller is in state TCPIP\_STATE\_ONLINE.c*()*

[\[SWS\\_TcpIp\\_00075\]](#page-49-0).

and TCPIP\_UDP\_CLOSED.c*()*

<span id="page-51-0"></span>**7.9 Error Classification**

the respective subsections below.

development errors to the Default Error Tracer:

<span id="page-51-1"></span>**7.9.1 Development Errors**

BSW modules.

c*()*

4 *Type of error Related error code Error value* Socket is not connected TCPIP\_E\_NOTCONN 0x0C Protocol not available TCPIP\_E\_NOPROTOOPT 0x0D Address family not supported by protocol family TCPIP\_E\_AFNOSUPPORT 0x0E Invalid configuration set selection TCPIP\_E\_INIT\_FAILED 0x0F

The following table lists runtime error IDs the Tcp/Ip shall use for reporting of runtime

*Type of error Related error code Error value* Operation timed out TCPIP\_E\_TIMEDOUT 0x01 Connection refused TCPIP\_E\_CONNREFUSED 0x02 No route to host TCPIP\_E\_HOSTUNREACH 0x03 Path does not support frame size TCPIP\_E\_PACKETTOBIG 0x04 Duplicate IP Address detected TCPIP\_E\_DADCONFLICT 0x05

<span id="page-52-2"></span>**[SWS\_TcpIp\_00256]** dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(TCPIP\_E\_TIMEDOUT) if one of the following conditions applies:

• TcpIp module has sent a SYN to establish a connection but did not receive any

• An established idle TCP connection is closed because the peer is no longer present, i.e. keep-alive timer runs out and peer does not respond to keep-alive

• An established TCP connection is closed because the peer does not respond, i.e. the maximum number of retransmissions has been sent without acknowl-

<span id="page-52-3"></span>**[SWS\_TcpIp\_00257]** dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(TCPIP\_E\_CONNREFUSED) if one of the following conditions ap-

• An ICMP message Destination Unreachable/Protocol Unreachable is received

• An ICMP message Destination Unreachable/Port Unreachable is received be-

53 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

because the peer doesn't provide a service at the requested protocol.

cause the peer doesn't provide a service at the requested port.

probes according to IETF RFC 1122 chapter 4.2.3.6 TCP Keep-Alives.

edgement, according to [\[SWS\\_TcpIp\\_00202\]](#page-46-0).

<span id="page-52-1"></span>**[SWS\_TCPIP\_00255] Definiton of runtime errors in module TcpIp** d

c*()*

<span id="page-52-0"></span>**7.9.2 Runtime Errors**

c*[\(SRS\\_Eth\\_00112\)](#page-21-13)*

response.

c*[\(SRS\\_Eth\\_00112\)](#page-21-13)*

plies:

errors to the Default Error Tracer:

<span id="page-53-5"></span>**[SWS\_TcpIp\_00258]** dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(TCPIP\_E\_HOSTUNREACH) if one of the following conditions ap-

• An ICMP message Destination Unreachable is received because the network or

<span id="page-53-6"></span>**[SWS\_TcpIp\_00259]** dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(TCPIP\_E\_PACKETTOBIG) if one of the following conditions ap-

• An ICMP message Destination Unreachable/ Fragmentation needed but DF bit set is received because the network can't forward an oversized frame since the

<span id="page-53-4"></span>**[SWS\_TcpIp\_00282]** dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(TCPIP\_E\_DADCONFLICT) if one of the following conditions ap-

• A duplicate IP address was found by the Duplicate Address Detection (DAD)

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

54 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

host is unreachable or there is no route to the destination.

c*[\(SRS\\_Eth\\_00112\)](#page-21-13)*

c*[\(SRS\\_Eth\\_00112\)](#page-21-13)*

c*[\(SRS\\_Eth\\_00112\)](#page-21-13)*

algorithm.

<span id="page-53-0"></span>**7.9.3 Transient Faults**

There are no transient faults.

<span id="page-53-1"></span>**7.9.4 Production Errors**

There are no production errors.

<span id="page-53-3"></span>**7.10 Version checking**

<span id="page-53-2"></span>**7.9.5 Extended Production Errors**

There are no extended production errors.

DF (don't fragment) Flag is set.

c*[\(SRS\\_Eth\\_00091,](#page-21-14) [SRS\\_BSW\\_00452\)](#page-20-13)*

plies:

plies:

plies:

<span id="page-54-0"></span>**7.11 Security Events**

c*[\(RS\\_Ids\\_00810\)](#page-20-14)*

TOSAR\_SWS\_BSWGeneral.c*[\(RS\\_Ids\\_00810\)](#page-20-14)*

<span id="page-54-2"></span>**[SWS\_TcpIp\_00362] Security events for TcpIp** d

ule together with their trigger conditions.

<span id="page-54-1"></span>**[SWS\_TcpIp\_00361]** dIf security event reporting has been enabled for the TcpIp module ([TcpIpEnableSecurityEventReporting](#page-115-1) = true) the respective security events shall be reported to the IdsM via the interfaces defined in AU-

The following table lists the security events which are standardized for the TcpIp mod-

*Name Description ID* SEV\_ARP\_IP\_ADDR\_CONFLICT Received local IP address in ARP reply for different MAC. 10

TCP-Port.

UDP-Port.

SEV\_IPV4\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV4 address. 13 SEV\_IPV6\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV6 address. 14

55 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

SEV\_TCP\_DROP\_INV\_PORT Dropped TCP packet because of invalid destination

SEV\_UDP\_DROP\_INV\_PORT Dropped UDP packet because of invalid destination

AUTOSAR CP R23-11

11

12

<span id="page-55-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h BufReq\_ReturnType Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-55-4"></span>implementation specific *Type* –

*Description* Configuration data structure of the TcpIp module.

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType KeyM KeyM.h KeyM\_CertDataType

**[SWS\_TCPIP\_00008] Definition of imported datatypes of module TcpIp** d

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_FilterActionType

Rte\_KeyM\_Type.h KeyM\_CertificateIdType

Std\_Types.h Std\_VersionInfoType

specific.

<span id="page-55-3"></span>5

56 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Comment* The content of the configuration data structure is implementation

**[SWS\_TCPIP\_00067] Definition of datatype TcpIp\_ConfigType** d

**[SWS\_TCPIP\_00009] Definition of datatype TcpIp\_DomainType** d

Eth\_GeneralTypes.h Eth\_FrameType

<span id="page-55-1"></span>**8.1 Imported types**

<span id="page-55-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* TcpIp.h

*Kind* Type *Derived from* uint16

*Name* TcpIp\_ConfigType

*Name* TcpIp\_DomainType

Eth

c*()*

*Elements*

c*()*

4

TCPIP\_AF\_INET6 0x1c Use IPv6

*Range* TCPIP\_AF\_INET 0x02 Use IPv4

**[SWS\_TCPIP\_00010] Definition of datatype TcpIp\_ProtocolType** d

**[SWS\_TCPIP\_00012] Definition of datatype TcpIp\_SockAddrType** d

*Type* [TcpIp\\_DomainType](#page-55-3)

from this structure via a cast to the specific struct type.)

**[SWS\_TCPIP\_00013] Definition of datatype TcpIp\_SockAddrInetType** d

*Type* [TcpIp\\_DomainType](#page-55-3)

*Type* uint16 *Comment* port number

*Size* 1

structure via cast.

*Type* Array of uint32

*Comment* IPv4 address in network byte order *Description* This structure defines an IPv4 address type which can be derived from the generic address

57 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Comment* This is the code for the address format of this address

*Comment* This is the code for the address format of this address

*Description* Generic structure used by APIs to specify an IP address. (A specific address type can be derived

<span id="page-56-1"></span>TCPIP\_IPPROTO\_UDP 0x11 Use UDP

*Range* TCPIP\_IPPROTO\_TCP 0x06 Use TCP

*Description* TcpIp address families.

*Name* TcpIp\_ProtocolType *Kind* Enumeration

*Name* TcpIp\_SockAddrType

*Name* TcpIp\_SockAddrInetType

domain

port

addr

<span id="page-56-0"></span>domain

*Description* Protocol type used by a socket.

*Available via* TcpIp.h

*Available via* TcpIp.h

*Kind* Structure

*Available via* TcpIp.h

*Kind* Structure

*Available via* TcpIp.h

c*()*

c*()*

c*()*

c*()*

*Elements*

*Elements*

**[SWS\_TCPIP\_00014] Definition of datatype TcpIp\_SockAddrInet6Type** d

*Comment* This is the code for the address format of this address

*Type* [TcpIp\\_DomainType](#page-55-3)

*Type* uint16 *Comment* port number

*Size* 4

<span id="page-57-0"></span>configured in the TcpIp module.

structure via cast.

*Type* Array of uint32

*Comment* IPv6 address in network byte order *Description* This structure defines a IPv6 address type which can be derived from the generic address

**[SWS\_TCPIP\_00030] Definition of datatype TcpIp\_LocalAddrIdType** d

**[SWS\_TCPIP\_00038] Definition of datatype TcpIp\_SocketIdType** d

<span id="page-57-1"></span>*Basetype Variation*

INVALID shall specify an invalid socket handle.

uint16 –

uint8 –

*Description* Address identification type for unique identification of a local IP address and EthIf Controller

*Description* Socket identifier type for unique identification of a TcpIp stack socket. TCPIP\_SOCKETID\_

58 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Name* TcpIp\_SockAddrInet6Type

domain

port

addr

*Kind* Structure

*Available via* TcpIp.h

*Kind* Type *Derived from* uint8

*Available via* TcpIp.h

*Kind* Type

*Available via* TcpIp.h

*Derived from*

*Name* TcpIp\_LocalAddrIdType

*Name* TcpIp\_SocketIdType

*Elements*

c*()*

c*()*

c*()*

controller is ONLINE, i.e. communication via at least one IP address is possible.

controller is ONHOLD, i.e. no communication is currently possible (e.g. link down).

controller is OFFLINE, i.e. no communication

controller is STARTUP, i.e. IP address assignment in progress or ready for manual start, communication is currently not possible.

controller is SHUTDOWN, i.e. release of resources using the EthIf controller, release

**[SWS\_TCPIP\_00073] Definition of datatype TcpIp\_StateType** d

<span id="page-58-0"></span>TCPIP\_STATE\_ONLINE – TCP/IP stack state for a specific EthIf

TCPIP\_STATE\_ONHOLD – TCP/IP stack state for a specific EthIf

TCPIP\_STATE\_OFFLINE – TCP/IP stack state for a specific EthIf

TCPIP\_STATE\_STARTUP – TCP/IP stack state for a specific EthIf

is possible.

– TCP/IP stack state for a specific EthIf

<span id="page-58-2"></span>– local IP address is assigned

– local IP address is unassigned

been released.

been released.

0x03 A FIN signal was received on the TCP

<span id="page-58-1"></span>TCPIP\_TCP\_RESET 0x01 TCP connection was reset, TCP socket and

TCPIP\_TCP\_CLOSED 0x02 TCP connection was closed successfully,

TCPIP\_UDP\_CLOSED 0x04 UDP socket and all related resources have

5

59 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

– local IP address is assigned, but cannot be

used as the network is not active

all related resources have been released.

TCP socket and all related resources have

connection, TCP socket is still valid.

of IP address assignment.

*Name* TcpIp\_StateType *Kind* Enumeration

*Available via* TcpIp.h

*Name* TcpIp\_IpAddrStateType

*Kind* Enumeration

*Available via* TcpIp.h

*Name* TcpIp\_EventType *Kind* Enumeration

TCPIP\_STATE\_ SHUTDOWN

*Description* Specifies the TcpIp state for a specific EthIf controller.

TCPIP\_IPADDR\_STATE\_

TCPIP\_IPADDR\_STATE\_

TCPIP\_IPADDR\_STATE\_

*Description* Specifies the state of local IP address assignment

TCPIP\_TCP\_FIN\_ RECEIVED

**[SWS\_TCPIP\_00031] Definition of datatype TcpIp\_EventType** d

ASSIGNED

ONHOLD

UNASSIGNED

**[SWS\_TCPIP\_00082] Definition of datatype TcpIp\_IpAddrStateType** d

*Range*

c*()*

*Range*

c*()*

*Range*

0x05 TLS handshake successfully established, TLS connection available.

<span id="page-59-0"></span>– Static configured IPv4/IPv6 address.

– Linklocal IPv4/IPv6 address assignment using DoIP parameters.

– Dynamic configured IPv4/IPv6 address by

– Linklocal IPv4/IPv6 address assignment.

– Dynamic configured IPv4/IPv6 address by Router Advertisement.

– All configured TcpIpAssignmentMethods with

<span id="page-59-5"></span><span id="page-59-4"></span>– operation failed because of an ARP/NDP cache miss.

TcpIpAssignmentTrigger set to TCPIP\_

DHCP.

MANUAL

<span id="page-59-2"></span><span id="page-59-1"></span>TCPIP\_E\_OK – operation completed successfully.

TCPIP\_E\_NOT\_OK – operation failed.

TCPIP\_E\_PENDING – operation in progress

60 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**[SWS\_TCPIP\_00065] Definition of datatype TcpIp\_IpAddrAssignmentType** d

TCPIP\_TLS\_ HANDSHAKE\_ SUCCEEDED

*Description* Events reported by TcpIp.

*Name* TcpIp\_IpAddrAssignmentType

TCPIP\_IPADDR\_ ASSIGNMENT\_STATIC

TCPIP\_IPADDR\_ ASSIGNMENT\_ LINKLOCAL\_DOIP

TCPIP\_IPADDR\_ ASSIGNMENT\_DHCP

TCPIP\_IPADDR\_ ASSIGNMENT\_ LINKLOCAL

TCPIP\_IPADDR\_ ASSIGNMENT\_IPV6\_

TCPIP\_IPADDR\_ ASSIGNMENT\_ALL

*Description* Specification of IPv4/IPv6 address assignment policy.

TCPIP\_E\_PHYS\_ADDR\_

**[SWS\_TCPIP\_00066] Definition of datatype TcpIp\_ReturnType** d

ROUTER

*Available via* TcpIp.h

*Kind* Enumeration

*Available via* TcpIp.h

*Name* TcpIp\_ReturnType *Kind* Enumeration

<span id="page-59-3"></span>MISS

*Description* TcpIp specific return type.

*Available via* TcpIp.h

c*()*

*Range*

c*()*

*Range*

c*()*

receive window for the socket.

outgoing frames on the socket.

according to IETF RFC 1122 (chapter 4.2.3.4 When to Send Data) is enabled or not. [boolean]

Probes are sent on the socket connection. [boolean]

outgoing frames on the socket. For IPv6 this parameter specifies the value of the HopLimit field used in the IPv6 header. [uint8]

the last data packet sent (simple ACKs are not considered data) and the first keepalive probe.

times that a keepalive probe is retransmitted. [uint16]

between subsequent keepalive

shall be applied on the related

Discovery shall be performed on the related socket. [boolean]

to IETF RFC 6437. [uint32]

Code Point according to IETF

handling shall be enabled (TRUE) or skipped (FALSE) on the related

connection reference to a TCP

RetransmissionTimeout (ECUC\_

before a unacknowledged segment is retransmitted (overrides TcpIpTcp

RFC 2474. [uint8]

socket. [boolean]

TcpIp\_00068))

<span id="page-60-0"></span>0x00 Specifies the maximum TCP

0x01 Specifies the frame priority for

0x02 Specifies if the Nagle Algorithm

0x03 Specifies if TCP Keep Alive

0x05 Specifies the time in [s] between

[uint32]

probes. [uint32]

socket. [uint8]

0x06 Specifies the maximum number of

0x08 Specifies which TCP option filter

0x0a The 20-bit Flow Label according

0x0c 0x0c Specifies if UDP checksum

0x0d 0x0d is used to assign a TLS

0x0e TCP Retransmission timeout

socket.

0x07 Specifies the interval in [s]

0x09 Specifies if the Path MTU

TCPIP\_PARAMID\_TTL 0x04 Specifies the time to live value for

TCPIP\_PARAMID\_DSCP 0x0b The 6-bit Differentiated Service

5

61 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[uint16]

[uint8]

**[SWS\_TCPIP\_00126] Definition of datatype TcpIp\_ParamIdType** d

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_TIME

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_PROBES\_

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_INTERVAL

TCPIP\_PARAMID\_TCP\_ OPTIONFILTER

TCPIP\_PARAMID\_ PATHMTU\_ENABLE

TCPIP\_PARAMID\_ FLOWLABEL

TCPIP\_PARAMID\_UDP\_

TCPIP\_PARAMID\_TLS\_ CONNECTION\_ ASSIGNMENT

TCPIP\_PARAMID\_TCP\_ RETRANSMIT\_TIMEOUT

CHECKSUM

MAX

RXWND\_MAX

NAGLE

KEEPALIVE

TCPIP\_PARAMID\_ FRAMEPRIO

*Name* TcpIp\_ParamIdType

*Kind* Type *Derived from* uint8

*Range*

parameter IDs. [vendor specific]

0x80 Start of vendor specific range of

4

*Description* Type for the specification of all supported Parameter IDs and their data types.

*Type* Array of uint32

*Type* Array of uint8

*Size* 1

*Size* 6

*Type* uint8

**[SWS\_TCPIP\_91004] Definition of datatype TcpIp\_ArpCacheEntryType** d

*Comment* IPv4 address in network byte order

*Comment* physical address in network byte order

**[SWS\_TCPIP\_91003] Definition of datatype TcpIp\_NdpCacheEntryType** d

*Comment* IPv6 address in network byte order

*Comment* physical address in network byte order

62 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Type* Array of uint32

*Type* Array of uint8

*Size* 4

*Size* 6

*Type* uint8

*Comment* state of the address entry (TCPIP\_ARP\_ENTRY\_STATIC, TCPIP\_

*Comment* state of the address entry (TCPIP\_NDP\_ENTRY\_STATIC, TCPIP\_

NDP\_ENTRY\_VALID, TCPIP\_NDP\_ENTRY\_STALE)

<span id="page-61-1"></span>ARP\_ENTRY\_VALID, TCPIP\_ARP\_ENTRY\_STALE)

TCPIP\_PARAMID\_ VENDOR\_SPECIFIC

*Available via* TcpIp.h

*Kind* Structure

*Available via* TcpIp.h

*Kind* Structure

*Available via* TcpIp.h

*Name* TcpIp\_ArpCacheEntryType

<span id="page-61-0"></span>InetAddr

PhysAddr

State

*Name* TcpIp\_NdpCacheEntryType

Inet6Addr

PhysAddr

State

*Description* TcpIp\_NdpCacheEntries elements type

*Description* TcpIp\_ArpCacheEntries elements type

c*()*

c*()*

c*()*

*Elements*

*Elements*

PDUs caused by invalid destination TCP-Port

PDUs caused by invalid destination UDP-Port

address

address

indexes

0x05-0x7F reserved by AUTOSAR

0x80-0xEF Vendor specific range

0xF0-0xFE reserved by AUTOSAR (future use)

datagrams caused by invalid IPv4

datagrams caused by invalid IPv6

**[SWS\_TCPIP\_91010] Definition of datatype TcpIp\_MeasurementIdxType** d

**[SWS\_TCPIP\_91011] Definition of datatype TcpIp\_TlsConnectionIdType** d

*Description* TLS connection identifier type for unique identification of a TLS connection. TCPIP\_

TLSCONNECTIONID\_INVALID shall specify an invalid TLS connection handle.

5

63 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-62-2"></span>*Basetype Variation*

**[SWS\_TCPIP\_00133] Definition of symbol TCPIP\_IPADDR\_ANY** d

uint16 –

uint8 –

<span id="page-62-1"></span>TCPIP\_MEAS\_DROP\_TCP 0x01 Measurement index of dropped

TCPIP\_MEAS\_DROP\_UDP 0x02 Measurement index of dropped

TCPIP\_MEAS\_DROP\_IPV4 0x03 Measurement index of dropped

TCPIP\_MEAS\_DROP\_IPV6 0x04 Measurement index of dropped

TCPIP\_MEAS\_ALL 0xFF represents all measurement

*Name* TcpIp\_MeasurementIdxType

TCPIP\_MEAS\_ RESERVED\_1

TCPIP\_MEAS\_ RESERVED\_2

TCPIP\_MEAS\_ RESERVED\_3

*Description* Index to select specific measurement data

*Name* TcpIp\_TlsConnectionIdType

*Kind* Type *Derived from* uint8

*Available via* TcpIp.h

*Kind* Type

*Available via* TcpIp.h

<span id="page-62-0"></span>**8.3 Symbol definitions**

*Kind* Symbol *Base Type* uint32

*Name* TCPIP\_IPADDR\_ANY

*Derived from*

*Range*

c*()*

c*()*

4

*Value* implementation specific, defines the value used as wildcard

**[SWS\_TCPIP\_00132] Definition of symbol TCPIP\_IP6ADDR\_ANY** d

**[SWS\_TCPIP\_00134] Definition of symbol TCPIP\_PORT\_ANY** d

*Value* implementation specific, defines the value used as wildcard for all IP6 address parts

**[SWS\_TCPIP\_00135] Definition of symbol TCPIP\_LOCALADDRID\_ANY** d

64 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Value* implementation specific, defines the value used as wildcard

This is a list of functions provided for upper layer modules.

*Description* IP address wildcard.

*Name* TCPIP\_IP6ADDR\_ANY

*Description* IP6 address wildcard.

*Name* TCPIP\_PORT\_ANY

*Value* Zero (0) is used as wildcard

*Name* TCPIP\_LOCALADDRID\_ANY

*Base Type* [TcpIp\\_LocalAddrIdType](#page-57-0)

*Description* LocalAddrId wildcard.

<span id="page-63-0"></span>**8.4 Function definitions**

*Available via* TcpIp.

*Kind* Symbol *Base Type* uint32

*Available via* TcpIp.h

*Kind* Symbol *Base Type* uint16

*Kind* Symbol

*Available via* TcpIp.h

*Description* Port wildcard. *Available via* TcpIp.h

c*()*

c*()*

c*()*

c*()*

<span id="page-64-0"></span>**8.4.1 General**

<span id="page-64-1"></span>**8.4.1.1 TcpIp\_Init**

*Service Name* TcpIp\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-64-2"></span>**8.4.1.2 TcpIp\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* TcpIp.h

• Module Id

• Vendor Id

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* TcpIp\_GetVersionInfo

*Syntax* void TcpIp\_GetVersionInfo (

)

*Description* Returns the version information.

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void TcpIp\_Init (

)

*Return value* void None

**[SWS\_TCPIP\_00002] Definition of API function TcpIp\_Init** d

instance for further processing.

<span id="page-64-4"></span>[const TcpIp\\_ConfigType\\*](#page-55-4) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration data of the TcpIp module

**[SWS\_TCPIP\_00004] Definition of API function TcpIp\_GetVersionInfo** d

<span id="page-64-3"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_TcpIp\_00005]** dThe function [TcpIp\\_GetVersionInfo](#page-64-3)() shall return the ver-

65 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

sion information of this module. The version information includes:

*Description* This service initializes the TCP/IP Stack. TcpIp\_Init may not block the start-up process for an

indefinite amount of time. Caveats: The call of this service is mandatory before using the TcpIp

• Vendor specific version numbers (BSW00407).

**[SWS\_TCPIP\_00017] Definition of API function TcpIp\_Close** d

<span id="page-65-2"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

for the socket specified by [SocketId](#page-65-3) in case it is a TCP socket:

RST-Segment and releasing all related resources.

*Parameters (in)* SocketId Socket handle identifying the local socket resource.

resources.

*Description* By this API service the TCP/IP stack is requested to close the socket and release all related

**[SWS\_TcpIp\_00109]** dThe service [TcpIp\\_Close](#page-65-2)() shall perform the following actions

(a) **abort = FALSE:** the connection shall be terminated after performing a regular connection termination handshake and releasing all related resources.

(b) **abort = TRUE:** connection shall immediately be terminated by sending a

2. if the socket is in the Listen state, the Listen state shall be left immediately and

66 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-65-3"></span>Abort TRUE: connection will immediately be terminated by sending a

RST-Segment and releasing all related resources. FALSE: connection will be terminated after performing a regular connection termination handshake and releasing all related

E\_NOT\_OK: The request has not been accepted.

TCPIP\_VERSION\_INFO\_APIc*()*

*Service Name* TcpIp\_Close

*Sync/Async* Asynchronous

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

1. if the connection is active and

related resources shall be released.

c*()*

c*()*

<span id="page-65-1"></span>**8.4.2.1 TcpIp\_Close**

<span id="page-65-0"></span>**8.4.2 Core Communication Control**

*Syntax* Std\_ReturnType TcpIp\_Close (

resources.

)

boolean Abort

**[SWS\_TcpIp\_00006]** dThe function [TcpIp\\_GetVersionInfo](#page-64-3)() shall be pre compile time configurable On/Off by the configuration parameter:

c*()*

**[SWS\_TcpIp\_00110]** dThe service [TcpIp\\_Close](#page-65-2)() shall release all related resources

Note: The upper layer will be notified via [<Up\\_TcpIpEvent>](#page-96-4)(TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_RESET or TCPIP\_UDP\_CLOSED) after the socket and all related resources have been released. After this call the [SocketId](#page-65-3) is invalid until allocated

immediately for the socket specified by [SocketId](#page-65-3) in case it is a UDP socket .c*()*

**[SWS\_TCPIP\_00015] Definition of API function TcpIp\_Bind** d

uint16\* PortPtr

*Return value* Std\_ReturnType Result of operation

resource.

<span id="page-66-1"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId, [TcpIp\\_LocalAddrIdType](#page-57-0) LocalAddrId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

<span id="page-66-3"></span><span id="page-66-2"></span>LocalAddrId IP address identifier representing the local IP address and EthIf controller to bind the socket to.

has to be specified as LocalAddrId.

incoming packet has no effect then.

the parameter to the chosen value.

E\_OK The request has been accepted

transmission.

LocalAddrId. *Parameters (inout)* PortPtr Pointer to memory where the local port to which the socket shall

use) *Description* By this API service the TCP/IP stack is requested to bind a UDP or TCP socket to a local

67 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Note: to listen to all EthIf controller, TCPIP\_LOCALADDRID\_ANY

In case the socket shall be used as client socket, the IP address and EthIf controller represented by LocalAddrId is used for

Note: for an automatic selection of the Local IP address and EthIf Controller, TCPIP\_LOCALADDRID\_ANY has to be specified as

be bound is specified. In case the parameter is specified as TCPIP\_PORT\_ANY, the TCP/IP stack shall choose the local port automatically from the range 49152 to 65535 and shall update

E\_NOT\_OK The request has not been accepted (e.g. address in

Note: to listen on any IP addresss of a EthIf controller, the configuration parameter TcpIpStaticIpAddress referenced by LocalAddrId must be set to "ANY". The remote IP address of an

again with [TcpIp\\_GetSocket](#page-94-3)().

*Service Name* TcpIp\_Bind

*Service ID [hex]* 0x05

*Parameters (out)* None

*Available via* TcpIp.h

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType TcpIp\_Bind (

)

<span id="page-66-0"></span>**8.4.2.2 TcpIp\_Bind**

**[SWS\_TcpIp\_00111]** dThe service [TcpIp\\_Bind](#page-66-1)() shall bind the socket specified by parameter [SocketId](#page-66-2) to the local resource specified by parameters [LocalAddrId](#page-66-3)

Note: Sockets that shall be switched in a listening state later on must be bound to a local resource. Optionally this API can be used to specify the local IP address and port

**[SWS\_TcpIp\_00146]** d[TcpIp\\_Bind](#page-66-1)() shall check if there is another socket already bound to the same port, protocol and local address and if that is the case refuse the request and return E\_NOT\_OK. If development error detection is enabled, the service [TcpIp\\_Bind](#page-66-1)() shall also raise the development error code TCPIP\_E\_ADDRINUSE.c*()*

<span id="page-67-1"></span>**[SWS\_TcpIp\_00147]** dIf development error detection is enabled: [TcpIp\\_Bind](#page-66-1)() shall check if the parameter [LocalAddrId](#page-66-3) is valid. If the check fails, [TcpIp\\_Bind](#page-66-1)() shall refuse the request and raise the development error code TCPIP\_E\_ADDRNOTAVAIL

<span id="page-67-2"></span>**[SWS\_TcpIp\_00254]** d[TcpIp\\_Bind](#page-66-1)() shall check if the local address specified by [LocalAddrId](#page-66-3) is assigned and if that is not the case refuse the request and return

used by later calls of [TcpIp\\_TcpConnect](#page-67-3)() or [TcpIp\\_UdpTransmit](#page-88-2)().

**[SWS\_TCPIP\_00022] Definition of API function TcpIp\_TcpConnect** d

<span id="page-67-3"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Description* By this API service the TCP/IP stack is requested to establish a TCP connection to the

**[SWS\_TcpIp\_00112]** dThe service [TcpIp\\_TcpConnect](#page-67-3)() shall establish a TCP connection between the local socket specified by parameter [SocketId](#page-67-4) and the remote

68 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-67-5"></span><span id="page-67-4"></span>RemoteAddrPtr IP address and port of the remote host to connect to.

remoteAddrPtr found.

E\_NOT\_OK: The request has not been accepted, e.g. connection is already established or no route to destination specified by

[const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr

and PortPtr.c*()*

instead.c*[\(SRS\\_BSW\\_00323\)](#page-20-15)*

E\_NOT\_OKc*[\(SRS\\_Eth\\_00045\)](#page-20-16)*

<span id="page-67-0"></span>**8.4.2.3 TcpIp\_TcpConnect**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c*()*

*Sync/Async* Asynchronous

*Service Name* TcpIp\_TcpConnect

)

*Syntax* Std\_ReturnType TcpIp\_TcpConnect (

configured peer.

socket specified with parameter [RemoteAddrPtr](#page-67-5).c*()*

**[SWS\_TcpIp\_00129]** dIf development error detection is enabled and the parameter [RemoteAddrPtr](#page-67-5) equals NULL\_PTR, the [TcpIp\\_TcpConnect](#page-67-3)() function shall raise

the development error code TCPIP\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType TcpIp\_TcpListen (

socket identifier.

)

**[SWS\_TCPIP\_00023] Definition of API function TcpIp\_TcpListen** d

<span id="page-68-1"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

<span id="page-68-3"></span><span id="page-68-2"></span>MaxChannels Maximum number of new parallel connections established on this

configured to be a server socket.

E\_NOT\_OK: The request has not been accepted, the socket is not

listen connection.

*Description* By this API service the TCP/IP stack is requested to listen on the TCP socket specified by the

**[SWS\_TcpIp\_00113]** dThe service [TcpIp\\_TcpListen](#page-68-1)() shall put the socket specified by [SocketId](#page-68-2) to the listen state (i.e. local socket is listening for incoming connections).c

**[SWS\_TcpIp\_00114]** dTcpIp shall derive a separate socket from the listen socket to establish a new connection from an incoming connection request on the listen socket and limit the number of new parallel connections to the value specified by [MaxChan-](#page-68-3)

69 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

uint16 MaxChannels

<span id="page-68-0"></span>**8.4.2.4 TcpIp\_TcpListen**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c*()*

*()*

[nels](#page-68-3).c*()*

*Service Name* TcpIp\_TcpListen

*Sync/Async* Asynchronous

<span id="page-69-0"></span>**8.4.2.5 TcpIp\_TcpReceived**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c*()*

*Sync/Async* Asynchronous

*Service Name* TcpIp\_TcpReceived

)

consumed bytes specified by [Length](#page-69-4).c*()*

<span id="page-69-1"></span>**8.4.2.6 TcpIp\_RequestComMode**

*Service Name* TcpIp\_RequestComMode

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-69-5"></span>)

*Syntax* Std\_ReturnType TcpIp\_RequestComMode ( uint8 CtrlIdx, [TcpIp\\_StateType](#page-58-0) State

*Return value* Std\_ReturnType E\_OK: Service accepted

*Syntax* Std\_ReturnType TcpIp\_TcpReceived (

uint32 Length

**[SWS\_TCPIP\_00024] Definition of API function TcpIp\_TcpReceived** d

<span id="page-69-2"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Description* By this API service the reception of socket data is confirmed to the TCP/IP stack.

**[SWS\_TcpIp\_00115]** dThe service [TcpIp\\_TcpReceived](#page-69-2)() shall increase the TCP receive window of the socket specified by [SocketId](#page-69-3) considering the number of finally

**[SWS\_TCPIP\_00070] Definition of API function TcpIp\_RequestComMode** d

State Requested TcpIp state.

*Description* By this API service the TCP/IP stack is requested to change the TcpIp state of the communication network identified by EthIf controller index.

70 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-69-4"></span><span id="page-69-3"></span>Length Number of bytes finally consumed by the upper layer.

CtrlIdx EthIf controller index to identify the communication network where the TcpIp state is requested.

E\_NOT\_OK: Service denied

E\_NOT\_OK: The request has not been accepted

**[SWS\_TcpIp\_00071]** dIf TCPIP\_STATE\_ONLINE is requested, the TcpIp module shall initiate activation of the TcpIp communication on the related EthIf controller (e.g. start IP-Address assignment according to the configured IP address assignment policy for

**[SWS\_TcpIp\_00072]** dIf TCPIP\_STATE\_OFFLINE is requested, the TcpIp module shall initiate deactivation of the TcpIp communication on the related EthIf controller

**[SWS\_TcpIp\_00074]** dIf TCPIP\_STATE\_ONHOLD is requested, the TcpIp module shall set the TcpIp communication to on hold, i.e. new transmit requests shall not be ac-

**[SWS\_TcpIp\_00089]** dIf TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN is requested as state the function [TcpIp\\_RequestComMode](#page-69-5)() shall abort with E\_NOT\_OK and report TCPIP\_E\_INV\_ARG if development error detection is enabled.c

Note: According to [\[SWS\\_TcpIp\\_00075\]](#page-49-0) and [\[SWS\\_TcpIp\\_00077\]](#page-50-0) TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN are intermediate states arising from requesting TCPIP\_STATE\_OFFLINE or TCPIP\_STATE\_ONLINE. Re-

**[SWS\_TCPIP\_00037] Definition of API function TcpIp\_RequestIpAddrAssign-**

(e.g. close all sockets using the specified EthIf controller).c*()*

cepted, but sockets and assigned IP addresses shall be kept.c*()*

<span id="page-70-0"></span>**8.4.3 Extended Communication Control and Information**

*Syntax* Std\_ReturnType TcpIp\_RequestIpAddrAssignment (

uint8 Netmask,

<span id="page-70-2"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalAddrId, [TcpIp\\_IpAddrAssignmentType](#page-59-0) Type,

[const TcpIp\\_SockAddrType\\*](#page-56-0) LocalIpAddrPtr,

[const TcpIp\\_SockAddrType\\*](#page-56-0) DefaultRouterPtr

<span id="page-70-3"></span>LocalAddrId IP address index specifying the IP address for which an assignment shall be initiated. Type Type of IP address assignment which shall be initiated

NULL\_PTR otherwise.

5

71 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-70-4"></span>LocalIpAddrPtr Pointer to structure containing the IP address which shall be

assigned to the EthIf controller indirectly specified via LocalAddr Id. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

questing these intermediate states is not useful.

<span id="page-70-1"></span>**8.4.3.1 TcpIp\_RequestIpAddrAssignment**

*Service Name* TcpIp\_RequestIpAddrAssignment

)

*Service ID [hex]* 0x0A

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

the EthIf controller).c*()*

*()*

**ment** d

4

<span id="page-71-1"></span>STATIC.

*Description* By this API service the local IP address assignment for the IP address specified by LocalAddrId

**[SWS\_TcpIp\_00116]** dThe service [TcpIp\\_RequestIpAddrAssignment](#page-70-2)() shall initiate the local IP address assignment according to the IP address table entry specified

**[SWS\_TcpIp\_00079]** dIn case [TcpIp\\_RequestIpAddrAssignment](#page-70-2)() is called with parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC and no [TcpIp-](#page-183-1)[StaticIpAddressConfig](#page-183-1) container is configured for the [TcpIpLocalAddr](#page-180-1) specified by parameter [LocalAddrId](#page-70-3), TcpIp shall assign the IP address, netmask and default router specified by parameter [LocalIpAddrPtr](#page-70-4), [Netmask](#page-71-0) and [Default-](#page-71-1)[RouterPtr](#page-71-1) as soon as TCPIP\_STATE\_ONLINE is requested or immediately if already

**[SWS\_TcpIp\_00080]** dIn case a multicast address is assigned, TcpIp shall derive the related physical address from the multicast IP address and add the derived address to the Eth MAC address filter by calling EthIf\_UpdatePhysAddrFilter() with action

**[SWS\_TcpIp\_00299]** dIn case [TcpIp\\_RequestIpAddrAssignment](#page-70-2)() is called with parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_ALL, the IP address assignment for the IP address table entry specified by [LocalAddrId](#page-70-3) shall be initiated for all configured [TcpIpAssignmentMethod](#page-182-2) with [TcpIpAssignmentTrigger](#page-183-2) set to

**[SWS\_TcpIp\_00195]** dIf [TcpIp\\_RequestIpAddrAssignment](#page-70-2)() is called for a [Lo](#page-70-3)[calAddrId](#page-70-3) configured with [TcpIpAssignmentTrigger](#page-183-2) set to TCPIP\_MANUAL,

**[SWS\_TcpIp\_00196]** dIf [TcpIp\\_ReleaseIpAddrAssignment](#page-72-2) is called for a [Lo](#page-72-3)[calAddrId](#page-72-3) configured with [TcpIpAssignmentTrigger](#page-183-2) set to TCPIP\_MANUAL,

**[SWS\_TcpIp\_00197]** d[TcpIpAddrAssignment](#page-182-1) configured with [TcpIpAssign-](#page-183-2)

72 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Return value* Std\_ReturnType E\_OK: The request has been accepted

shall be initiated.

by [LocalAddrId](#page-70-3) using the method specified by Type.c*()*

TcpIp shall consider the related assignment as available.c*()*

TcpIp shall consider the related assignment as unavailable.c*()*

[mentTrigger](#page-183-2) set to TCPIP\_AUTOMATIC shall always be available.c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c*()*

requested.c*()*

TCPIP\_MANUAL.c*()*

set to ETH\_ADD\_TO\_FILTER.c*()*

<span id="page-71-0"></span>Netmask Network mask of IPv4 address or address prefix of IPv6 address

DefaultRouterPtr Pointer to structure containing the IP address of the default router

E\_NOT\_OK: The request has not been accepted

in CIDR Notation. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_

(gateway) which shall be assigned. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ ASSIGNMENT\_STATIC, can be set to NULL\_PTR otherwise.

**[SWS\_TcpIp\_00198]** dIf [TcpIp\\_RequestIpAddrAssignment](#page-70-2)() is called for a [Lo](#page-70-3)[calAddrId](#page-70-3) configured with [TcpIpAssignmentTrigger](#page-183-2) set to TCPIP\_AUTOMATIC,

**[SWS\_TcpIp\_00199]** dIf [TcpIp\\_ReleaseIpAddrAssignment](#page-72-2)() is called for a [Lo](#page-72-3)[calAddrId](#page-72-3) configured with [TcpIpAssignmentTrigger](#page-183-2) set to TCPIP\_AUTOMATIC,

**[SWS\_TCPIP\_00078] Definition of API function TcpIp\_ReleaseIpAddrAssignment**

TcpIp shall reject the request and return E\_NOT\_OK.c*()*

TcpIp shall reject the request and return E\_NOT\_OK.c*()*

*Syntax* Std\_ReturnType TcpIp\_ReleaseIpAddrAssignment (

*Return value* Std\_ReturnType E\_OK: The request has been accepted

shall be released.

[TcpIp\\_LocalAddrIdType](#page-57-0) LocalAddrId

*Parameters (in)* LocalAddrId IP address index specifying the IP address for which an

*Description* By this API service the local IP address assignment for the IP address specified by LocalAddrId

**[SWS\_TcpIp\_00117]** dThe service [TcpIp\\_ReleaseIpAddrAssignment](#page-72-2)() shall release the local IP address assignment related to the IP address table entry specified

**[SWS\_TCPIP\_00215] Definition of API function TcpIp\_ResetIpAssignment** d

<span id="page-72-4"></span>5

73 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-72-3"></span><span id="page-72-2"></span>assignment shall be released.

E\_NOT\_OK: The request has not been accepted

<span id="page-72-0"></span>**8.4.3.2 TcpIp\_ReleaseIpAddrAssignment**

*Service Name* TcpIp\_ReleaseIpAddrAssignment

)

*Service ID [hex]* 0x0B

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-72-1"></span>**8.4.3.3 TcpIp\_ResetIpAssignment**

*Service Name* TcpIp\_ResetIpAssignment

*Syntax* Std\_ReturnType TcpIp\_ResetIpAssignment (

void )

by [LocalAddrId](#page-72-3).c*()*

*Service ID [hex]* 0x1b

*Sync/Async* Synchronous

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

d

c*()*

4

<span id="page-73-1"></span>**[SWS\_TcpIp\_00216]** dThe service [TcpIp\\_ResetIpAssignment](#page-72-4)() shall reset all persistently stored IP addresses in the NvMBlock (see [[\[ECUC\\_TcpIp\\_00184\]](#page-185-1)]) to invalid

Note: The next time the [TcpIpAddrAssignment](#page-182-1) configured with TCPIP\_STORE are started, the related address assignment method are started to obtain new IP ad-

<span id="page-73-2"></span>**[SWS\_TcpIp\_00217]** dThe service [TcpIp\\_ResetIpAssignment](#page-72-4)() shall be pre compile time configurable On/Off by the configuration parameter: [TcpIpResetIpAs-](#page-116-0)

E\_NOT\_OK: switch port could not be initialized

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType E\_OK: success

*Description* Resets all learned IP-addresses to invalid values.

values (e.g. to 0.0.0.0 for IPv4 addresses).c*[\(SRS\\_Eth\\_00087\)](#page-21-5)*

[signmentApi](#page-116-0) (see [\[ECUC\\_TcpIp\\_00182\]](#page-116-1)).c*[\(SRS\\_Eth\\_00087\)](#page-21-5)*

*Syntax* Std\_ReturnType TcpIp\_IcmpTransmit (

uint8 Ttl, uint8 Type, uint8 Code, uint16 DataLength, const uint8\* DataPtr

**[SWS\_TCPIP\_00039] Definition of API function TcpIp\_IcmpTransmit** d

<span id="page-73-3"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalIpAddrId, [const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr,

<span id="page-73-5"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

Ttl Time to live value to be used for the ICMP message. If 0 is

specified the default value shall be used.

<span id="page-73-4"></span>Type type field value to be used in the ICMP message (Note: the value

<span id="page-73-6"></span>message.

RemoteAddrPtr pointer to struct representing the remote address

message data) 5

74 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

controller which shall be used for transmission of the ICMP

of the type field determines the format of the remaining ICMP

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-73-0"></span>**8.4.3.4 TcpIp\_IcmpTransmit**

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

*Service Name* TcpIp\_IcmpTransmit

)

c*()*

dresses.

4

<span id="page-74-2"></span>DataLength length of ICMP message

*Description* By this API service the TCP/IP stack sends an ICMP message according to the specified

**[SWS\_TcpIp\_00118]** dThe service [TcpIp\\_IcmpTransmit](#page-73-3)() shall (a) construct an ICMP message according to the parameters [Type](#page-73-4), [Code](#page-74-1), [DataLength](#page-74-2) and [DataPtr](#page-74-3) and (b) transmit the ICMP message using the local IP address and EthIf controller specified by [LocalIpAddrId](#page-73-5) to the destination specified by [RemoteAddrPtr](#page-73-6) using

**[SWS\_TCPIP\_00187] Definition of API function TcpIp\_IcmpV6Transmit** d

<span id="page-74-4"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalIpAddrId, [const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr,

<span id="page-74-9"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-74-11"></span>HopLimit Hop Limit value to be used for the ICMPv6 message. If 0 is

<span id="page-74-6"></span>ICMPv6 message data) Code code field value to be used in the ICMPv6 message

<span id="page-74-5"></span>Type type field value to be used in the ICMPv6 message. (Note: the

<span id="page-74-8"></span>DataPtr Pointer to data which shall be sent as ICMPv6 message data

specified the default value shall be used.

<span id="page-74-10"></span>message.

<span id="page-74-7"></span>DataLength length of ICMPv6 message

5

75 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

RemoteAddrPtr pointer to struct representing the remote address

controller which shall be used for transmission of the ICMPv6

value of the type field determines the format of the remaining

*Return value* Std\_ReturnType Result of operation

parameters.

a time to live value according to the parameter Ttl.c*()*

*Syntax* Std\_ReturnType TcpIp\_IcmpV6Transmit (

uint8 HopLimit, uint8 Type, uint8 Code, uint16 DataLength, const uint8\* DataPtr

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-74-0"></span>**8.4.3.5 TcpIp\_IcmpV6Transmit**

*Service Name* TcpIp\_IcmpV6Transmit

)

*Service ID [hex]* 0x18

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

<span id="page-74-1"></span>Code code field value to be used in the ICMP message

<span id="page-74-3"></span>DataPtr Pointer to data which shall be sent as ICMP message data

E\_OK The ICMP message has been sent successfully E\_NOT\_OK The ICMP message was not sent.

E\_OK: The ICMPv6 message has been sent successfully E\_NOT\_OK: The ICMPv6 message was not sent.

4

*Description* By this API service the TCP/IP stack sends an ICMPv6 message according to the specified

**[SWS\_TcpIp\_00230]** dThe service [TcpIp\\_IcmpV6Transmit](#page-74-4)() shall (a) construct an ICMPv6 message according to the parameters [Type](#page-74-5), [Code](#page-74-6), [DataLength](#page-74-7) and [Dat](#page-74-8)[aPtr](#page-74-8) and (b) transmit the ICMPv6 message using the local IP address and EthIf controller specified by [LocalIpAddrId](#page-74-9) to the destination specified by [RemoteAddrPtr](#page-74-10)

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-75-0"></span>**8.4.3.6 TcpIp\_DhcpReadOption**

*Service Name* TcpIp\_DhcpReadOption

)

*Service ID [hex]* 0x0D *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* TcpIp.h

c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

*Parameters (in)*

*Syntax* Std\_ReturnType TcpIp\_DhcpReadOption (

*Return value* Std\_ReturnType Result of operation

uint8 Option, uint8\* DataLength, uint8\* DataPtr

c*()*

*Return value* Std\_ReturnType Result of operation

using a Hop Limit value according to the parameter [HopLimit](#page-74-11).c*()*

<span id="page-75-1"></span>**[SWS\_TCPIP\_00040] Definition of API function TcpIp\_DhcpReadOption** d

<span id="page-75-3"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalIpAddrId,

*Parameters (inout)* DataLength As input parameter, contains the length of the provided data

*Description* By this API service the TCP/IP stack retrieves DHCP option data identified by parameter option

<span id="page-75-2"></span>**[SWS\_TcpIp\_00233]** dIf development error detection is enabled: [TcpIp\\_DhcpRead-](#page-75-3)[Option](#page-75-3)() shall check if the parameter [LocalIpAddrId](#page-75-4) is valid. If the check fails, [TcpIp\\_DhcpReadOption](#page-75-3)() shall raise the development error TCPIP\_E\_INV\_ARG.c

76 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Parameters (out)* DataPtr Pointer to memory containing DHCP option data

for already received DHCP options.

<span id="page-75-4"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-75-7"></span><span id="page-75-6"></span><span id="page-75-5"></span>Option DHCP option (note: according to IANA DHCP Options)

controller for which the DHCP option shall be read.

E\_OK requested data retrieved successfully. E\_NOT\_OK requested data could not be retrieved.

buffer. Will be overwritten with the length of the actual data.

parameters.

<span id="page-76-2"></span>**[SWS\_TcpIp\_00234]** dIf development error detection is enabled: [TcpIp\\_DhcpRead-](#page-75-3)[Option](#page-75-3)() shall check if the parameter [Option](#page-75-5) is valid. If the check fails, [TcpIp\\_-](#page-75-3) [DhcpReadOption](#page-75-3)() shall raise the development error TCPIP\_E\_INV\_ARG.c*[\(SRS\\_-](#page-21-15)*

<span id="page-76-3"></span>**[SWS\_TcpIp\_00235]** dIf development error detection is enabled: [TcpIp\\_DhcpRead-](#page-75-3)[Option](#page-75-3)() shall check if the parameter [DataLength](#page-75-6) is valid (i.e. the buffer is large enough for the requested option). If the check fails, [TcpIp\\_DhcpReadOption](#page-75-3)() shall

<span id="page-76-4"></span>**[SWS\_TcpIp\_00236]** dIf the requested option has been set for the address specified by [LocalIpAddrId](#page-75-4), [TcpIp\\_DhcpReadOption](#page-75-3)() shall copy this option into the buffer provided by [DataPtr](#page-75-7), set the parameter [DataLength](#page-75-6) to the length of the option and

<span id="page-76-5"></span>**[SWS\_TcpIp\_00237]** dIf the requested option has not been set for the address specified by [LocalIpAddrId](#page-75-4), [TcpIp\\_DhcpReadOption](#page-75-3)() shall set the parameter [DataLength](#page-75-6) to zero, leave the buffer provided by [DataPtr](#page-75-7) unchanged and return

<span id="page-76-1"></span>**[SWS\_TCPIP\_00189] Definition of API function TcpIp\_DhcpV6ReadOption** d

<span id="page-76-7"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalIpAddrId,

*Parameters (inout)* DataLength As input parameter, contains the length of the provided data

*Description* By this API service the TCP/IP stack retrieves DHCPv6 option data identified by parameter

<span id="page-76-6"></span>**[SWS\_TcpIp\_00238]** dIf development error detection is enabled: [TcpIp\\_-](#page-76-7) [DhcpV6ReadOption](#page-76-7)() shall check if the parameter [LocalIpAddrId](#page-76-8) is valid. If

77 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Parameters (out)* DataPtr Pointer to memory containing DHCPv6 option data

option for already received DHCPv6 options.

<span id="page-76-8"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-76-11"></span><span id="page-76-10"></span><span id="page-76-9"></span>Option DHCP option (note: according to IANA DHCP[v6] Options)

controller for which the DHCPv6 option shall be read.

E\_OK: requested data retrieved successfully. E\_NOT\_OK: requested data could not be retrieved.

buffer. Will be overwritten with the length of the actual data.

raise the development error TCPIP\_E\_INV\_ARG.c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

*[Eth\\_00066\)](#page-21-15)*

return E\_OK.c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

<span id="page-76-0"></span>**8.4.3.7 TcpIp\_DhcpV6ReadOption**

*Service Name* TcpIp\_DhcpV6ReadOption

)

*Syntax* Std\_ReturnType TcpIp\_DhcpV6ReadOption (

uint16 Option, uint16\* DataLength, uint8\* DataPtr

*Return value* Std\_ReturnType Result of operation

E\_OK.c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

*Service ID [hex]* 0x19

*Available via* TcpIp.h

c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

the check fails, [TcpIp\\_DhcpV6ReadOption](#page-76-7)() shall raise the development error

<span id="page-77-2"></span>**[SWS\_TcpIp\_00239]** dIf development error detection is enabled: [TcpIp\\_-](#page-76-7) [DhcpV6ReadOption](#page-76-7)() shall check if the parameter [Option](#page-76-9) is valid. If the check fails, [TcpIp\\_DhcpV6ReadOption](#page-76-7)() shall raise the development error

<span id="page-77-3"></span>**[SWS\_TcpIp\_00240]** dIf development error detection is enabled: [TcpIp\\_-](#page-76-7) [DhcpV6ReadOption](#page-76-7)() shall check if the parameter [DataLength](#page-76-10) is valid (i.e. the buffer is large enough for the requested option). If the check fails, [TcpIp\\_-](#page-76-7) [DhcpV6ReadOption](#page-76-7)() shall raise the development error TCPIP\_E\_INV\_ARG.c*[\(SRS\\_-](#page-21-15)*

<span id="page-77-4"></span>**[SWS\_TcpIp\_00241]** dIf the requested option has been set for the address specified by [LocalIpAddrId](#page-76-8), [TcpIp\\_DhcpV6ReadOption](#page-76-7)() shall copy this option into the buffer provided by [DataPtr](#page-76-11), set the parameter [DataLength](#page-76-10) to the length of the option and

<span id="page-77-5"></span>**[SWS\_TcpIp\_00242]** dIf the requested option has not been set for the address specified by [LocalIpAddrId](#page-76-8), [TcpIp\\_DhcpV6ReadOption](#page-76-7)() shall set the parameter [DataLength](#page-76-10) to zero, leave the buffer provided by [DataPtr](#page-76-11) unchanged and return

<span id="page-77-1"></span>**[SWS\_TCPIP\_00020] Definition of API function TcpIp\_DhcpWriteOption** d

<span id="page-77-6"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalIpAddrId,

<span id="page-77-9"></span>DataLength length of DHCP option data

5

78 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-77-7"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-77-8"></span>Option DHCP option (note: according to IANA DHCP Options)

<span id="page-77-10"></span>DataPtr Pointer to memory containing DHCP option data

E\_OK no error occured.

controller for which the DHCP option shall be written.

E\_NOT\_OK DHCP option data could not be written.

TCPIP\_E\_INV\_ARG.c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

TCPIP\_E\_INV\_ARG.c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

return E\_OK.c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

<span id="page-77-0"></span>**8.4.3.8 TcpIp\_DhcpWriteOption**

*Service Name* TcpIp\_DhcpWriteOption

)

*Syntax* Std\_ReturnType TcpIp\_DhcpWriteOption (

uint8 Option, uint8 DataLength, const uint8\* DataPtr

*Return value* Std\_ReturnType Result of operation

E\_OK.c*[\(SRS\\_Eth\\_00066\)](#page-21-15)*

*Service ID [hex]* 0x0E *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*[Eth\\_00066\)](#page-21-15)*

4 *Description* By this API service the TCP/IP stack writes the DHCP option data identified by parameter

<span id="page-78-2"></span>**[SWS\_TcpIp\_00243]** dIf development error detection is enabled: [TcpIp\\_Dhcp-](#page-77-6)[WriteOption](#page-77-6)() shall check if the parameter [LocalIpAddrId](#page-77-7) is valid. If the check fails, [TcpIp\\_DhcpWriteOption](#page-77-6)() shall raise the development error

<span id="page-78-3"></span>**[SWS\_TcpIp\_00244]** dIf development error detection is enabled: [TcpIp\\_Dhcp-](#page-77-6)[WriteOption](#page-77-6)() shall check if the parameter [Option](#page-77-8) is valid. If the check fails, [TcpIp\\_DhcpWriteOption](#page-77-6)() shall raise the development error TCPIP\_E\_INV\_ARG.c

<span id="page-78-4"></span>**[SWS\_TcpIp\_00245]** dIf development error detection is enabled: [TcpIp\\_Dhcp-](#page-77-6)[WriteOption](#page-77-6)() shall check if the parameter [DataLength](#page-77-9) is valid (i.e. the length of the provided option is not larger than supported by the protocol). If the check fails, [TcpIp\\_DhcpWriteOption](#page-77-6)() shall raise the development error TCPIP\_E\_INV\_ARG.c

<span id="page-78-5"></span>**[SWS\_TcpIp\_00246]** dIf the length indicated by [DataLength](#page-77-9) is larger than zero [TcpIp\\_DhcpWriteOption](#page-77-6)() shall set the option identified by [Option](#page-77-8) to the value provided by [DataPtr](#page-77-10) internally for the address specified by [LocalIpAddrId](#page-77-7) and

<span id="page-78-6"></span>**[SWS\_TcpIp\_00247]** dIf the length indicated by [DataLength](#page-77-9) is equal to zero [TcpIp\\_DhcpWriteOption](#page-77-6)() shall unset the option identified by [Option](#page-77-8) for the ad-

<span id="page-78-1"></span>**[SWS\_TCPIP\_00190] Definition of API function TcpIp\_DhcpV6WriteOption** d

<span id="page-78-7"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalIpAddrId,

*Parameters (in)* LocalIpAddrId IP address identifier representing the local IP address and EthIf

5

79 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-78-8"></span>controller for which the DHCPv6 option shall be written.

dress specified by [LocalIpAddrId](#page-77-7) and return E\_OK.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

option.

TCPIP\_E\_INV\_ARG.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

*Available via* TcpIp.h

c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

return E\_OK.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

<span id="page-78-0"></span>**8.4.3.9 TcpIp\_DhcpV6WriteOption**

*Service Name* TcpIp\_DhcpV6WriteOption

)

*Service ID [hex]* 0x1a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType TcpIp\_DhcpV6WriteOption (

uint16 Option, uint16 DataLength, const uint8\* DataPtr

4

<span id="page-79-6"></span>DataLength length of DHCPv6 option data

*Description* By this API service the TCP/IP stack writes the DHCPv6 option data identified by parameter

<span id="page-79-0"></span>**[SWS\_TcpIp\_00248]** dIf development error detection is enabled: [TcpIp\\_-](#page-78-7) [DhcpV6WriteOption](#page-78-7)() shall check if the parameter [LocalIpAddrId](#page-78-8) is valid. If the check fails, [TcpIp\\_DhcpV6WriteOption](#page-78-7)() shall raise the development error

<span id="page-79-1"></span>**[SWS\_TcpIp\_00249]** dIf development error detection is enabled: [TcpIp\\_-](#page-78-7) [DhcpV6WriteOption](#page-78-7)() shall check if the parameter [Option](#page-79-5) is valid. If the check fails, [TcpIp\\_DhcpV6WriteOption](#page-78-7)() shall raise the development error

<span id="page-79-2"></span>**[SWS\_TcpIp\_00250]** dIf development error detection is enabled: [TcpIp\\_-](#page-78-7) [DhcpV6WriteOption](#page-78-7)() shall check if the parameter [DataLength](#page-79-6) is valid (i.e. the length of the provided option is not larger than supported by the protocol). If the check fails, [TcpIp\\_DhcpV6WriteOption](#page-78-7)() shall raise the development error

<span id="page-79-3"></span>**[SWS\_TcpIp\_00251]** dIf the length indicated by [DataLength](#page-79-6) is larger than zero [TcpIp\\_DhcpV6WriteOption](#page-78-7)() shall set the option identified by [Option](#page-79-5) to the value provided by [DataPtr](#page-79-7) internally for the address specified by [LocalIpAddrId](#page-78-8) and

<span id="page-79-4"></span>**[SWS\_TcpIp\_00252]** dIf the length indicated by [DataLength](#page-79-6) is equal to zero [TcpIp\\_DhcpV6WriteOption](#page-78-7)() shall unset the option identified by [Option](#page-79-5) for the

80 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

address specified by [LocalIpAddrId](#page-78-8) and return E\_OK.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

*Return value* Std\_ReturnType Result of operation

option.

TCPIP\_E\_INV\_ARG.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

TCPIP\_E\_INV\_ARG.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

TCPIP\_E\_INV\_ARG.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

return E\_OK.c*[\(SRS\\_Eth\\_00065\)](#page-20-17)*

<span id="page-79-5"></span>Option DHCP option (note: according to IANA DHCP[v6] Options

<span id="page-79-7"></span>DataPtr Pointer to memory containing DHCPv6 option data

E\_OK: no error occured.

E\_NOT\_OK: DHCPv6 option data could not be written.

<span id="page-80-0"></span>**8.4.3.10 TcpIp\_ChangeParameter**

*Service Name* TcpIp\_ChangeParameter

)

*Service ID [hex]* 0x0F

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-80-1"></span>**8.4.3.11 TcpIp\_GetIpAddr**

*Service ID [hex]* 0x10

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* TcpIp\_GetIpAddr

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType TcpIp\_ChangeParameter (

specified by [ParameterValue](#page-80-4) for the [SocketId](#page-80-5).c*()*

*Syntax* Std\_ReturnType TcpIp\_GetIpAddr (

)

uint8\* NetmaskPtr,

**[SWS\_TCPIP\_00016] Definition of API function TcpIp\_ChangeParameter** d

<span id="page-80-5"></span>SocketId Socket identifier of the related local socket resource.

<span id="page-80-4"></span>ParameterValue Pointer to memory containing the new parameter value

E\_NOT\_OK: The parameter could not be changed.

<span id="page-80-3"></span>ParameterId Identifier of the parameter to be changed

<span id="page-80-2"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId, [TcpIp\\_ParamIdType](#page-60-0) ParameterId, const uint8\* ParameterValue

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The parameter has been changed successfully.

Nagle algorithm may be controlled by this API.

**[SWS\_TCPIP\_00032] Definition of API function TcpIp\_GetIpAddr** d

<span id="page-80-6"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalAddrId, [TcpIp\\_SockAddrType\\*](#page-56-0) IpAddrPtr,

[TcpIp\\_SockAddrType\\*](#page-56-0) DefaultRouterPtr

*Parameters (in)* LocalAddrId Local address identifier referring to the local IP address which

5

81 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

shall be obtained.

*Description* By this API service the TCP/IP stack is requested to change a parameter of a socket. E.g. the

**[SWS\_TcpIp\_00119]** dThe service [TcpIp\\_ChangeParameter](#page-80-2)() shall change the parameter specified by [ParameterId](#page-80-3) with the value (casted to the respective data type)

4

*Parameters (inout)*

*Available via* TcpIp.h

<span id="page-81-0"></span>**8.4.3.12 TcpIp\_GetPhysAddr**

*Service Name* TcpIp\_GetPhysAddr

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType TcpIp\_GetPhysAddr (

uint8\* PhysAddrPtr

c*()*

<span id="page-81-1"></span>IpAddrPtr Pointer to a struct where the IP address shall be stored. The

DefaultRouterPtr Pointer to struct where the IP address of the default router

E\_OK: The request was successful

shall not be used.

IpAddrPtr.

*Parameters (out)* NetmaskPtr Pointer to memory where Network mask of IPv4 address or

*Description* Obtains the local IP address actually used by LocalAddrId, the netmask and default router

**[SWS\_TcpIp\_00205]** d[TcpIp\\_GetIpAddr](#page-80-6)() shall refuse the request if the domain set in [IpAddrPtr](#page-81-1) does not match the [TcpIp\\_DomainType](#page-55-3) of the selected local address and return E\_NOT\_OK. If development error detection is enabled, the service [TcpIp\\_-](#page-80-6)

**[SWS\_TcpIp\_00206]** d[TcpIp\\_GetIpAddr](#page-80-6)() shall refuse the request if the domain set in [IpAddrPtr](#page-81-1) does not match the domain set in DefaultRouterPtr and return E\_NOT\_OK. If development error detection is enabled, the service [TcpIp\\_GetI-](#page-80-6)

[GetIpAddr](#page-80-6)() shall also raise the development error TCPIP\_E\_INV\_ARG.c*()*

[pAddr](#page-80-6)() shall also raise the development error TCPIP\_E\_INV\_ARG.c*()*

**[SWS\_TCPIP\_00033] Definition of API function TcpIp\_GetPhysAddr** d

[TcpIp\\_LocalAddrIdType](#page-57-0) LocalAddrId,

*Parameters (in)* LocalAddrId Local address identifier implicitely specifing the EthIf controller for

*Parameters (out)* PhysAddrPtr Pointer to the memory where the physical source address (MAC

5

82 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

which the physical address shall be obtained.

address) in network byte order is stored

*Return value* Std\_ReturnType Result of operation

struct member domain shall be set to the desired TcpIp\_Domain Type and it shall be ensured that the struct is large enough to store an address of the selected type (INET or INET6). Struct members not related to the IP address are of arbitrary value and

(gateway) is stored (struct member "port" is not used and of arbitrary value). The struct must be of the same type and size as

address prefix of IPv6 address in CIDR Notation is stored

AddrPtr and the local domain type do not match

E\_NOT\_OK: The request was not successful, e.g. domain in Ip

4

*Description* Obtains the physical source address used by the EthIf controller implicitly specified via Local

**[SWS\_TCPIP\_00137] Definition of API function TcpIp\_GetRemotePhysAddr** d

<span id="page-82-1"></span>[const TcpIp\\_SockAddrType\\*](#page-56-0) IpAddrPtr,

E\_OK The request was successful

<span id="page-82-3"></span><span id="page-82-2"></span>CtrlIdx EthIf controller index to identify the related ARP/NDP table. IpAddrPtr specifies the IP address for which the physical address shall be

address is currently unknown.

provided via PhysAddrPtr

Idx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the

<span id="page-82-4"></span>initRes specifies if the address resolution shall be initiated (TRUE) or not

(FALSE) in case the physical address related to the specified IP

related to the specified IP address is stored in network byte order.

[TCPIP\\_E\\_PHYS\\_ADDR\\_MISS](#page-59-3): physical address currently unknown (address resolution initiated if initRes set to TRUE)

retrieved

*Parameters (out)* PhysAddrPtr Pointer to the memory where the physical address (MAC address)

*Return value* [TcpIp\\_ReturnType](#page-59-1) [TCPIP\\_E\\_OK](#page-59-2): specified IP address resolved, physical address

*Description* TcpIp\_GetRemotePhysAddr queries the IP/physical address translation table specified by Ctrl

**[SWS\_TcpIp\_00138]** d[TcpIp\\_GetRemotePhysAddr](#page-82-1)() shall lookup the physical address for the IP address specified by [IpAddrPtr](#page-82-2) at the IP/physical address translation

1. If the physical address is already known, [PhysAddrPtr](#page-82-4) shall be set to the related

83 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

specified IP address is initiated on the local network.

physical address and the function shall return with TCPIP\_E\_OK.

specified via IpAddrId.

E\_NOT\_OK The request was not successful, e.g. no unique Ctrl

*Return value* Std\_ReturnType Result of operation

AddrId.

<span id="page-82-0"></span>**8.4.3.13 TcpIp\_GetRemotePhysAddr**

*Service Name* TcpIp\_GetRemotePhysAddr

)

*Syntax* [TcpIp\\_ReturnType](#page-59-1) TcpIp\_GetRemotePhysAddr ( uint8 CtrlIdx,

> uint8\* PhysAddrPtr, boolean initRes

*Available via* TcpIp.h

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* TcpIp.h

2. Otherwise it shall

table related to the controller identified by [CtrlIdx](#page-82-3).

c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

(a) initiate an address resolution if parameter initRes is set to TRUE and

**[SWS\_TcpIp\_00139]** d[TcpIp\\_GetRemotePhysAddr](#page-82-1)() shall immediately return with TCPIP\_E\_NOT\_OK if it is called with an IP address that is not part of the same sub network as the local address currently assigned to the controller identified by [CtrlIdx](#page-82-3).c

(b) return with TCPIP\_E\_PHYS\_ADDR\_MISS.

**[SWS\_TCPIP\_00140] Definition of API function TcpIp\_GetCtrlIdx** d

<span id="page-83-1"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalAddrId,

*Description* TcpIp\_GetCtrlIdx returns the index of the controller related to LocalAddrId.

*Parameters (in)* LocalAddrId Local address identifier implicitely specifing the EthIf controller

*Parameters (out)* CtrlIdxPtr Pointer to the memory where the index of the controller related to

**[SWS\_TcpIp\_00141]** d[TcpIp\\_GetCtrlIdx](#page-83-1)() shall return the index of the controller

84 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-83-2"></span>that shall be returned.

LocalAddrId is stored

E\_OK the request was successful E\_NOT\_OK the request was not successful.

[PhysAddrPtr](#page-82-4) is not updated in this case.c*()*

<span id="page-83-0"></span>**8.4.3.14 TcpIp\_GetCtrlIdx**

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Available via* TcpIp.h

related to [LocalAddrId](#page-83-2).c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* TcpIp\_GetCtrlIdx

*Syntax* Std\_ReturnType TcpIp\_GetCtrlIdx (

*Return value* Std\_ReturnType Result of operation

)

uint8\* CtrlIdxPtr

*()*

c*()*

<span id="page-84-0"></span>**8.4.3.15 TcpIp\_GetArpCacheEntries**

*Service Name* TcpIp\_GetArpCacheEntries

)

*Service ID [hex]* 0x1d

*Available via* TcpIp.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType TcpIp\_GetArpCacheEntries ( uint8 ctrlIdx,

PTR in this case.

provided by [entryListPtr](#page-84-2) unchanged and return E\_OK.c*()*

<span id="page-84-1"></span>uint32\* numberOfElements,

**[SWS\_TCPIP\_91002] Definition of API function TcpIp\_GetArpCacheEntries** d

[TcpIp\\_ArpCacheEntryType\\*](#page-61-0) entryListPtr

*Parameters (in)* ctrlIdx EthIf controller index to identify the related ARP table.

*Return value* Std\_ReturnType E\_OK: physical address cache could be read.

*Parameters (inout)* numberOfElements In: Maximum number of entries that can be stored in output entry

*Parameters (out)* entryListPtr Pointer to memory where the list of cache entries shall be stored.

*Description* Copies entries from the physical address cache of the IPv4 instance that is active on the EthIf

**[SWS\_TcpIp\_00271]** d[TcpIp\\_GetArpCacheEntries](#page-84-1)() shall only consider [en-](#page-84-2)

**[SWS\_TcpIp\_00272]** dIf [TcpIp\\_GetArpCacheEntries](#page-84-1)() is called with [numberO](#page-84-3)[fElements](#page-84-3) set to zero, TcpIp shall set the parameter [numberOfElements](#page-84-3) to the number of valid entries in the physical address cache related to ctrlIdx, leave the buffer

**[SWS\_TcpIp\_00273]** dIf the [numberOfElements](#page-84-3) is greater zero, [TcpIp\\_GetArp-](#page-84-1)[CacheEntries](#page-84-1)() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by [entryListPtr](#page-84-2), set the parameter [numberOfElements](#page-84-3) to the number of copied elements and return E\_OK.c

85 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[tryListPtr](#page-84-2) set to NULL\_PTR as valid if [numberOfElements](#page-84-3) is set to zero.c*()*

<span id="page-84-3"></span><span id="page-84-2"></span>ListPtr. Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

E\_NOT\_OK: physical address cache could not be read (i.e. no

IPv4 instance active on this controller)

controller specified by ctrlIdx into a user provided buffer. The function will copy all or numberOf Elements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_

<span id="page-85-0"></span>**8.4.3.16 TcpIp\_GetNdpCacheEntries**

*Service Name* TcpIp\_GetNdpCacheEntries

)

*Service ID [hex]* 0x1c

*Available via* TcpIp.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType TcpIp\_GetNdpCacheEntries ( uint8 ctrlIdx,

PTR in this case.

provided by [entryListPtr](#page-85-2) unchanged and return E\_OK.c*()*

<span id="page-85-1"></span>uint32\* numberOfElements,

**[SWS\_TCPIP\_91001] Definition of API function TcpIp\_GetNdpCacheEntries** d

[TcpIp\\_NdpCacheEntryType\\*](#page-61-1) entryListPtr

*Parameters (in)* ctrlIdx EthIf controller index to identify the related NDP table.

*Return value* Std\_ReturnType E\_OK: physical address cache could be read.

*Parameters (inout)* numberOfElements In: Maximum number of entries that can be stored in output entry

*Parameters (out)* entryListPtr Pointer to memory where the list of cache entries shall be stored.

*Description* Copies entries from the physical address cache of the IPv6 instance that is active on the EthIf

**[SWS\_TcpIp\_00274]** d[TcpIp\\_GetNdpCacheEntries](#page-85-1)() shall only consider [en-](#page-85-2)

**[SWS\_TcpIp\_00275]** dIf [TcpIp\\_GetNdpCacheEntries](#page-85-1)() is called with [numberO](#page-85-3)[fElements](#page-85-3) set to zero, TcpIp shall set the parameter [numberOfElements](#page-85-3) to the number of valid entries in the physical address cache related to ctrlIdx, leave the buffer

**[SWS\_TcpIp\_00276]** dIf the [numberOfElements](#page-85-3) is greater zero, [TcpIp\\_GetNdp-](#page-85-1)[CacheEntries](#page-85-1)() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by [entryListPtr](#page-85-2), set the parameter [numberOfElements](#page-85-3) to the number of copied elements and return E\_OK.c

86 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[tryListPtr](#page-85-2) set to NULL\_PTR as valid if [numberOfElements](#page-85-3) is set to zero.c*()*

<span id="page-85-3"></span><span id="page-85-2"></span>ListPtr. Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

E\_NOT\_OK: physical address cache could not be read (i.e. no

IPv6 instance active on this controller)

controller specified by ctrlIdx into a user provided buffer. The function will copy all or numberOf Elements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_

<span id="page-86-0"></span>**8.4.3.17 TcpIp\_GetAndResetMeasurementData**

*Service Name* TcpIp\_GetAndResetMeasurementData

)

*Service ID [hex]* 0x45

*Parameters (inout)* None

*Available via* TcpIp.h

not be copied.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType TcpIp\_GetAndResetMeasurementData (

*Parameters (in)* MeasurementIdx Data index of measurement data

[TcpIpGetAndResetMeasurementDataApi](#page-115-0).c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

the development error TCPIP\_E\_UNINIT.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

surement data for selected measurement index.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

which cannot be mapped to a valid local IP/Port.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

which cannot be mapped to a valid local IP/Port.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

MeasurementReset

*Return value* Std\_ReturnType E\_OK: successful

<span id="page-86-9"></span>Needed

case.

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

**Data** d

c*()*

**[SWS\_TCPIP\_91006] Definition of API function TcpIp\_GetAndResetMeasurement**

[TcpIp\\_MeasurementIdxType](#page-62-1) MeasurementIdx,

*Parameters (out)* MeasurementDataPtr Reference to data buffer, where to copy measurement data

<span id="page-86-1"></span>**[SWS\_TcpIp\_00284]** dThe function [TcpIp\\_GetAndResetMeasurementData](#page-86-7)() shall be pre compile time configurable On/Off by the configuration parameter:

<span id="page-86-2"></span>**[SWS\_TcpIp\_00285]** dIf development error detection is enabled: [TcpIp\\_GetAn](#page-86-7)[dResetMeasurementData](#page-86-7)() shall check that the service [TcpIp\\_Init](#page-64-4)() was previously called. If the check fails, [TcpIp\\_GetAndResetMeasurementData](#page-86-7)() shall raise

<span id="page-86-6"></span>**[SWS\_TcpIp\_00295]** d[TcpIp\\_GetAndResetMeasurementData](#page-86-7)() shall accept [MeasurementDataPtr](#page-86-8) set to NULL\_PTR. In this case the measurement data shall

<span id="page-86-3"></span>**[SWS\_TcpIp\_00286]** d[TcpIp\\_GetAndResetMeasurementData](#page-86-7)() shall return mea-

<span id="page-86-4"></span>**[SWS\_TcpIp\_00287]** dFor measurement index TCPIP\_MEAS\_DROP\_TCP [TcpIp\\_-](#page-86-7) [GetAndResetMeasurementData](#page-86-7)() shall return the number of all TCP datagrams

<span id="page-86-5"></span>**[SWS\_TcpIp\_00288]** dFor measurement index TCPIP\_MEAS\_DROP\_UDP [TcpIp\\_-](#page-86-7) [GetAndResetMeasurementData](#page-86-7)() shall return the number of all UDP datagrams

87 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Description* Allows to read and reset detailed measurement data for diagnostic purposes. Get all

<span id="page-86-8"></span>E\_NOT\_OK: failed

MeasurementIdx's at once is not supported. TCPIP\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for MeasurementDataPtr in this

<span id="page-86-7"></span>Flag to trigger a reset of the measurement data

<span id="page-87-2"></span>**[SWS\_TcpIp\_00289]** dFor measurement index TCPIP\_MEAS\_DROP\_IPV4 [TcpIp\\_-](#page-86-7) [GetAndResetMeasurementData](#page-86-7)() shall return the number of all dropped IPv4 data-

<span id="page-87-3"></span>**[SWS\_TcpIp\_00290]** dFor measurement index TCPIP\_MEAS\_DROP\_IPV6 [TcpIp\\_-](#page-86-7) [GetAndResetMeasurementData](#page-86-7)() shall return the number of all dropped IPv6 data-

<span id="page-87-4"></span>**[SWS\_TcpIp\_00291]** d[TcpIp\\_GetAndResetMeasurementData](#page-86-7)() shall return E\_NOT\_OK if the requested measurement index is not supported.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

<span id="page-87-5"></span>**[SWS\_TcpIp\_00292]** d[TcpIp\\_GetAndResetMeasurementData](#page-86-7)() shall additionally reset the measurement data to 0 if the [MeasurementResetNeeded](#page-86-9) is true. The reset

<span id="page-87-6"></span>**[SWS\_TcpIp\_00293]** d[TcpIp\\_GetAndResetMeasurementData](#page-86-7)() shall reset all existing measurement data to 0, if [MeasurementResetNeeded](#page-86-9) is true and measure-

<span id="page-87-7"></span>**[SWS\_TcpIp\_00294]** dAll measurement data which counts data shall not overrun.c

**[SWS\_TCPIP\_91016] Definition of API function TcpIp\_IsConnectionReady** d

[const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr

shall be applied after measurement data has been read.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

grams, caused by invalid IP address.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

grams, caused by invalid IP address.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

ment index is set to TCPIP\_MEAS\_ALL.c*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

*Syntax* [TcpIp\\_ReturnType](#page-59-1) TcpIp\_IsConnectionReady (

<span id="page-87-0"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (in)* SocketId Socket handle identifying the local socket resource.

*Return value* [TcpIp\\_ReturnType](#page-59-1) [TCPIP\\_E\\_OK](#page-59-2) - SocketId is ready for communication.

*Description* API allows to check if a communication over this socket is possible for a dedicated remote

88 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

RemoteAddrPtr Pointer to the structure containing the requested remote IP

[TCPIP\\_E\\_NOT\\_OK](#page-59-4) - Request was rejected.

address. It includes that the socket is bound, a physical address is available for the requested remote address and if a security association is configured that a secured connection is already

[TCPIP\\_E\\_PENDING](#page-59-5) - Connection establishment in progress.

<span id="page-87-8"></span>address and port.

*[\(SRS\\_Eth\\_00129\)](#page-21-11)*

<span id="page-87-1"></span>**8.4.3.18 TcpIp\_IsConnectionReady**

*Service Name* TcpIp\_IsConnectionReady

)

established.

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c*()*

*Sync/Async* Synchronous

**[SWS\_TcpIp\_00369]** dIf development error detection is enabled and the parameter [RemoteAddrPtr](#page-87-8) equals NULL\_PTR, the [TcpIp\\_IsConnectionReady](#page-87-0)() function

shall raise the development error code TCPIP\_E\_PARAM\_POINTER.c*()*

**[SWS\_TCPIP\_00025] Definition of API function TcpIp\_UdpTransmit** d

<span id="page-88-2"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId, const uint8\* DataPtr,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

uint16 TotalLength

[const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr,

<span id="page-88-4"></span>SocketId Socket identifier of the related local socket resource.

<span id="page-88-5"></span>RemoteAddrPtr IP address and port of the remote host to transmit to.

<span id="page-88-3"></span>TotalLength indicates the payload size of the UDP datagram.

*Return value* Std\_ReturnType E\_OK: Request to transmit the UDP message has been accepted.

immediately performed with this function call by forwarding it to EthIf.

<span id="page-88-6"></span>**[SWS\_TcpIp\_00120]** dWith respect to [\[SWS\\_TcpIp\\_00191\]](#page-46-1) and [\[SWS\\_TcpIp\\_00193\]](#page-46-2), the service [TcpIp\\_UdpTransmit](#page-88-2)() shall immediately transmit [TotalLength](#page-88-3) data bytes via UDP and the socket specified by [SocketId](#page-88-4) to a remote socket specified by

Note: Transmission stated in [\[SWS\\_TcpIp\\_00120\]](#page-88-6) is done according to the sequence

**[SWS\_TcpIp\_00121]** d[DataPtr](#page-88-7) shall either point to a linear buffer of [TotalLength](#page-88-3) bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service [TcpIp\\_UdpTransmit](#page-88-2)() shall either use all data from the linear buffer if [DataPtr](#page-88-7) is not a NULL\_PTR, or retrieve [TotalLength](#page-88-3) data bytes from the upper layer by calling [<Up\\_CopyTxData>](#page-98-5)() one or multiple times in the context of this service

89 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Description* This service transmits data via UDP to a remote node. The transmission of the data is

<span id="page-88-7"></span>DataPtr Pointer to a linear buffer of TotalLength bytes containing the data

to be transmitted. In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from upper layer via callback <Up>\_CopyTxData().

E\_NOT\_OK: UDP message could not be sent because of a

permanent error, e.g. message is too long.

<span id="page-88-0"></span>**8.4.4 Transmission**

<span id="page-88-1"></span>**8.4.4.1 TcpIp\_UdpTransmit**

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

[RemoteAddrPtr](#page-88-5).c*()*

otherwise.c*()*

diagram specified in section [section](#page-109-0) [9.5.](#page-109-0)

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* TcpIp\_UdpTransmit

)

*Syntax* Std\_ReturnType TcpIp\_UdpTransmit (

**[SWS\_TcpIp\_00122]** dThe service [TcpIp\\_UdpTransmit](#page-88-2)() shall select the local IP address and port for transmission if the socket specified by [SocketId](#page-88-4) has not been

bound to a local resource via a previous call to [TcpIp\\_Bind](#page-66-1)().c*()*

**[SWS\_TCPIP\_00050] Definition of API function TcpIp\_TcpTransmit** d

<span id="page-89-1"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId, const uint8\* DataPtr, uint32 AvailableLength, boolean ForceRetrieve

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

configuration parameter (e.g. Nagle algorithm) .

data is decoupled.

<span id="page-89-2"></span>SocketId Socket identifier of the related local socket resource.

new data if available).

<span id="page-89-5"></span>Data(). AvailableLength Available data for transmission in bytes.

*Description* This service requests transmission of data via TCP to a remote node. The transmission of the

<span id="page-89-3"></span>**[SWS\_TcpIp\_00123]** dThe service [TcpIp\\_TcpTransmit](#page-89-1)() shall transmit data via

Note: Transmission stated in [\[SWS\\_TcpIp\\_00123\]](#page-89-3) is done according to the sequence

**[SWS\_TcpIp\_00124]** d[DataPtr](#page-89-4) shall either point to a linear buffer of [Available-](#page-89-5)[Length](#page-89-5) bytes containing the data for transmission or be a NULL\_PTR. For data trans-

90 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TCP and the socket specified by [SocketId](#page-89-2) to the connected remote socket.c*()*

<span id="page-89-4"></span>DataPtr Pointer to a linear buffer of AvailableLength bytes containing the

<span id="page-89-6"></span>ForceRetrieve This parameter is only valid if DataPtr is a NULL\_PTR. Indicates

data to be transmitted. In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from upper layer via callback <Up>\_CopyTx

how the TCP/IP stack retrieves data from upper layer if DataPtr is a NULL\_PTR. TRUE: the whole data indicated by availableLength shall be retrieved from the upper layer via one or multiple <Up>\_ CopyTxData() calls within the context of this transmit function. FALSE: The TCP/IP stack may retrieve up to availableLength data from the upper layer. It is allowed to retrieve less than availableLength bytes. Note: Not retrieved data will be provided by upper layer with the next call to TcpIp\_TcpTransmit (along with

E\_NOT\_OK: The request has not been accepted, e.g. due to a

lack of buffer space or the socket is not connected.

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive window) and

<span id="page-89-0"></span>**8.4.4.2 TcpIp\_TcpTransmit**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

diagram specified in section [section](#page-108-0) [9.4.](#page-108-0)

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* TcpIp\_TcpTransmit

)

*Syntax* Std\_ReturnType TcpIp\_TcpTransmit (

mission the service [TcpIp\\_TcpTransmit](#page-89-1)() shall either use all data from the linear buffer if [DataPtr](#page-89-4) is not a NULL\_PTR, or retrieve up to [AvailableLength](#page-89-5) data bytes from the upper layer by calling [<Up\\_CopyTxData>](#page-98-5)() one or multiple times in the con-

**[SWS\_TcpIp\_00125]** dThe service [TcpIp\\_TcpTransmit](#page-89-1)() shall retrieve exactly [AvailableLength](#page-89-5) bytes from the upper layer if the parameter [DataPtr](#page-89-4) is a NULL\_PTR and [ForceRetrieve](#page-89-6) is TRUE. (If [DataPtr](#page-89-4) is a NULL\_PTR and [ForceRe-](#page-89-6)

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive win-

[trieve](#page-89-6) is FALSE, TcpIp may retrieve less data then available).c*()*

**[SWS\_TCPIP\_00029] Definition of API function TcpIp\_RxIndication** d

CtrlIdx Index of the EthIf controller.

LenByte Length of received data.

*Description* By this API service the TCP/IP stack gets an indication and the data of a received frame.

91 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

PhysAddrPtr pointer to Physical source address (MAC address in network byte order) of received Ethernet frame DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet header is not provided).

dow) and configuration parameter (e.g. Nagle algorithm).

This is a list of functions provided for other modules.

text of this service otherwise.c*()*

<span id="page-90-0"></span>**8.5 Callback notifications**

*Service Name* TcpIp\_RxIndication

*Syntax* void TcpIp\_RxIndication (

)

<span id="page-90-2"></span>uint8 CtrlIdx,

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr, uint16 LenByte

<span id="page-90-1"></span>**8.5.1 TcpIp\_RxIndication**

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TcpIp.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-91-0"></span>**8.6 Scheduled functions**

<span id="page-91-1"></span>**8.6.1 Terms and definitions**

<span id="page-91-2"></span>**8.6.2 TcpIp\_MainFunction**

*Service ID [hex]* 0x15

c*()*

*Available via* SchM\_TcpIp.h

<span id="page-91-3"></span>**8.7 Expected interfaces**

<span id="page-91-4"></span>**8.7.1 Mandatory interfaces**

ality of the module.

<span id="page-91-5"></span>*Service Name* TcpIp\_MainFunction

*Syntax* void TcpIp\_MainFunction ( void )

*Description* Schedules the TCP/IP stack. (Entry point for scheduling)

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

5

92 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

**[SWS\_TCPIP\_00027] Definition of mandatory interfaces in module TcpIp** d

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral.

**[SWS\_TCPIP\_00026] Definition of scheduled function TcpIp\_MainFunction** d

4

indexed controller

Ethernet controller.

indexed controller.

and Tag pointer.

pointer and Tag pointer.

by the result pointer.

and stores the hash.

key to a target key.

this function.

key.

actual TcpIp state (e.g. online, offline).

and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext pointer

encryption and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext

decrypted plaintext in the memory location pointed

the memory location pointed by the result pointer.

same crypto driver. The keyElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset into the target key is also specified with

the key exchange and stores the public key in the memory location pointed by the public value pointer.

exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a key element in the same

buffer

EthIf\_GetPhysAddr EthIf.h Obtains the physical source address used by the

EthIf\_SetPhysAddr EthIf.h Sets the physical source address used by the

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit

This section defines all interfaces, which are required to fulfill an optional functionality

Csm\_AEADDecrypt Csm.h Uses the given data to perform an AEAD encryption

Csm\_AEADEncrypt Csm.h Uses the given input data to perform a AEAD

Csm\_Decrypt Csm.h Decrypts the given encrypted data and store the

Csm\_Encrypt Csm.h Encrypts the given data and store the ciphertext in

Csm\_Hash Csm.h Uses the given data to perform the hash calculation

Csm\_KeyElementCopy Csm.h This function shall copy a key elements from one

Csm\_KeyElementCopyPartial Csm.h Copies a key element to another key element in the

Csm\_KeyExchangeCalcPubVal Csm.h Calculates the public value of the current user for

5

93 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Csm\_KeyExchangeCalcSecret Csm.h Calculates the shared secret key for the key

**[SWS\_TCPIP\_00028] Definition of optional interfaces in module TcpIp** d

*API Function Header File Description*

EthSM\_TcpIpModeIndication EthSM\_TcpIp.h This service is called by the TcpIp to report the

*API Function Header File Description*

c*()*

<span id="page-92-0"></span>**8.7.2 Optional interfaces**

of the module.

and stores the MAC in the memory location pointed

memory location pointed by the result pointer.

location pointed by the result pointer.

is generated with the given data.

security events to the IdsM.

IdsM.h This API is the application interface to report

calculation and stores the signature in the memory

indexed controller filter. If the Ethernet Controller is not capable to do the filtering, the software has to do

security events with context data to the IdsM.

management module to temporarily store the

previously provided with KeyM\_SetCertificate() against already stored and provided certificates

against a list of certificates. It is a pre-requisite that the certificate that shall be checked has already been written with KeyM\_SetCertificate() and that the root certificate is either in the list or is already assigned to one of the other certificates.

stored with other certificate IDs.

to by the MAC pointer.

generated with the given data.

4

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

this.

data

certificate.

EthIf\_UpdatePhysAddrFilter EthIf.h Update the physical source address to/from the

IdsM\_SetSecurityEvent IdsM.h This API is the application interface to report

KeyM\_GetCertificate KeyM.h This function provides the DER encoded certificate

KeyM\_SetCertificate KeyM.h This function provides the certificate data to the key

KeyM\_VerifyCertificate KeyM.h This function verifies a certificate that was

KeyM\_VerifyCertificateChain KeyM.h This function performs a certificate verification

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

The ServiceID of the functions defined in this chapter are specified at the upper layer

94 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Csm\_RandomGenerate Csm.h Generate a random number and stores it in the

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

<span id="page-93-0"></span>**8.7.3 Configurable interfaces**

module implementing the functions.

are not fixed because they are configurable.

Data

c*()*

<span id="page-94-0"></span>**8.7.3.1 TcpIp\_<Up>GetSocket**

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* TcpIp.h

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

*[Eth\\_00103\)](#page-21-16)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* TcpIp\_<Up>GetSocket

)

*Syntax* Std\_ReturnType TcpIp\_<Up>GetSocket (

*Parameters (in)* Domain IP address family.

*Return value* Std\_ReturnType Result of operation

ment error TCPIP\_E\_AFNOSUPPORT if it is invalid.c*()*

<span id="page-94-1"></span>**[SWS\_TCPIP\_00018] Definition of API function TcpIp\_<Up>GetSocket** d

<span id="page-94-4"></span>Protocol Socket protocol as sub-family of parameter type.

value is E\_OK.

accepted incoming TCP connection also allocates a socket resource.

**[SWS\_TcpIp\_00128]** dIf development error detection is enabled, the service [TcpIp\\_-](#page-94-3) [GetSocket](#page-94-3)() shall check the parameter [Domain](#page-94-4) for being valid and raise the develop-

<span id="page-94-2"></span>**[SWS\_TcpIp\_00222]** dFor each configured [TcpIpSocketOwner](#page-188-2) TcpIp shall provide a separate [TcpIp\\_GetSocket](#page-94-3)() API by replacing the tag <Up> with the short name of the [TcpIpSocketOwner](#page-188-2) container. Sockets allocated by a dedicated [TcpIp\\_-](#page-94-3) [GetSocket](#page-94-3)() API shall be assigned exclusively to the respective upper layer.c*[\(SRS\\_-](#page-21-16)*

95 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

E\_OK The request has been accepted

This socket identifier must be provided for all further API calls which requires a SocketId. Note: SocketIdPtr is only valid if return

E\_NOT\_OK The request has not been accepted: no free socket

*Parameters (out)* SocketIdPtr Pointer to socket identifier representing the requested socket.

*Description* By this API service the TCP/IP stack is requested to allocate a new socket. Note: Each

<span id="page-94-3"></span>[TcpIp\\_DomainType](#page-55-3) Domain, [TcpIp\\_ProtocolType](#page-56-1) Protocol, [TcpIp\\_SocketIdType\\*](#page-57-1) SocketIdPtr

<span id="page-95-0"></span>**8.7.3.2 <Up\_PhysAddrTableChg>**

*Service Name* <Up\_PhysAddrTableChg>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TcpIp\_Externals.h

<span id="page-95-1"></span>**8.7.3.3 SocketOwner functions**

*Syntax* void <Up\_PhysAddrTableChg> (

<span id="page-95-4"></span>uint8 CtrlIdx,

boolean valid

specified by CtrlIdx.

**Chg>** d

*Parameters (in)*

c*()*

**[SWS\_TCPIP\_00143] Definition of configurable interface <Up\_PhysAddrTable**

CtrlIdx EthIf controller index of the related ARP/NDP table.

entry

*Description* This API is called by TcpIp in case of a change in the ARP/NDP table related to the controller

<span id="page-95-2"></span>**[SWS\_TcpIp\_00220]** dFor sockets related to a [TcpIpSocketOwner](#page-188-2) with [TcpIp-](#page-191-0)[SocketOwnerUpperLayerType](#page-191-0) set to 'SOAD', TcpIp shall replace the tag <Up> with

<span id="page-95-3"></span>**[SWS\_TcpIp\_00221]** dFor sockets related to a [TcpIpSocketOwner](#page-188-2) with [TcpIp-](#page-191-0)[SocketOwnerUpperLayerType](#page-191-0) set to 'CDD', TcpIp shall use the configured API

96 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

'SoAd' for each of the following configurable interfaces.c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

names for each of the following configurable interfaces.c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

IpAddrPtr specifies the IP address of the changed ARP/NDP table entry PhysAddrPtr specifies the physical address of the changed ARP/NDP table

valid specifies if the ARP/NDP table entry is added or changed (TRUE) or has been removed (FALSE)

[const TcpIp\\_SockAddrType\\*](#page-56-0) IpAddrPtr,

const uint8\* PhysAddrPtr,

<span id="page-96-0"></span>**8.7.3.3.1 <Up\_RxIndication>**

*Service Name* <Up\_RxIndication>

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

<span id="page-96-1"></span>**8.7.3.3.2 <Up\_TcpIpEvent>**

*Service Name* <Up\_TcpIpEvent>

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

*Syntax* void <Up\_TcpIpEvent> (

)

*Parameters (in)*

*Syntax* void <Up\_RxIndication> (

)

<span id="page-96-2"></span>**[SWS\_TCPIP\_00223] Definition of configurable interface <Up\_RxIndication>** d

[const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr,

BufPtr Pointer to the received data.

*Description* The TCP/IP stack calls this primitive after the reception of data on a socket. The socket

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

<span id="page-96-3"></span>**[SWS\_TCPIP\_00224] Definition of configurable interface <Up\_TcpIpEvent>** d

<span id="page-96-4"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId, [TcpIp\\_EventType](#page-58-1) Event

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

SocketId Socket identifier of the related local socket resource.

RemoteAddrPtr Pointer to memory containing IP address and port of the remote host which sent the data.

Length Data length of the received TCP segment or UDP datagram.

identifier along with configuration information determines which module is to be called.

Event This parameter contains a description of the event just

encountered.

*Description* This service gets called if the stack encounters a condition described by the values in Event. *Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

97 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

const uint8\* BufPtr, uint16 Length

OwnerHeaderFileName

OwnerHeaderFileName

<span id="page-97-0"></span>**8.7.3.3.3 <Up\_TxConfirmation>**

*Service Name* <Up\_TxConfirmation>

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

<span id="page-97-1"></span>**8.7.3.3.4 <Up\_TcpAccepted>**

*Service Name* <Up\_TcpAccepted>

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

)

*Syntax* void <Up\_TxConfirmation> (

confirmed.

*Syntax* Std\_ReturnType <Up\_TcpAccepted> (

*Return value* Std\_ReturnType Result of operation

OwnerHeaderFileName

OwnerHeaderFileName

)

uint16 Length

<span id="page-97-2"></span>**[SWS\_TCPIP\_00225] Definition of configurable interface <Up\_TxConfirmation>** d

[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

Length Number of transmitted data bytes.

*Description* The TCP/IP stack calls this function after the data has been acknowledged by the peer for TCP.

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

<span id="page-97-3"></span>**[SWS\_TCPIP\_00226] Definition of configurable interface <Up\_TcpAccepted>** d

RemoteAddrPtr IP address and port of the remote host.

*Description* This service gets called if the stack put a socket into the listen mode before (as server) and a

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

98 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIp\\_SocketIdType](#page-57-1) SocketIdConnected, [const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr

<span id="page-97-4"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

Caveats: The upper layer might not be able to determine exactly which data bytes have been

SocketId Socket identifier of the related local socket resource which has been used at TcpIp\_Bind() SocketIdConnected Socket identifier of the local socket resource used for the established connection.

stack shall close the connection.

peer connected to it (as client). In detail: The TCP/IP stack calls this function after a socket was set into the listen state with TcpIp\_TcpListen() and a TCP connection is requested by the peer.

E\_OK upper layer accepts the established connection

E\_NOT\_OK upper layer refuses the established connection, TcpIp

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

<span id="page-98-0"></span>**8.7.3.3.5 <Up\_TcpConnected>**

*Service Name* <Up\_TcpConnected>

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

<span id="page-98-1"></span>**8.7.3.3.6 <Up\_CopyTxData>**

*Service Name* <Up\_CopyTxData>

*Sync/Async* Synchronous

*Parameters (inout)* None

)

*Syntax* void <Up\_TcpConnected> (

)

<span id="page-98-2"></span>**[SWS\_TCPIP\_00227] Definition of configurable interface <Up\_TcpConnected>** d

<span id="page-98-4"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId

preceeding TcpIp\_TcpConnect() call.

OwnerHeaderFileName

*Syntax* BufReq\_ReturnType <Up\_CopyTxData> (

uint8\* BufPtr, uint16 BufLength

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Description* This service gets called if the stack initiated a TCP connection before (as client) and the peer

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

<span id="page-98-3"></span>**[SWS\_TCPIP\_00228] Definition of configurable interface <Up\_CopyTxData>** d

<span id="page-98-5"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (out)* BufPtr Pointer to buffer for transmission data.

*Parameters (in)* SocketId Socket identifier of the related local socket resource. BufLength Length of provided data buffer.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

5

99 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

completely as requested.

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might

either close the socket or retry the transmit request)

(the server) acknowledged the connection set up. In detail: The TCP/IP stack calls this function after a socket was requested to connect with TcpIp\_TcpConnect() and a TCP connection is confirmed by the peer. The parameter value of SocketId equals the SocketId value of the

4 *Description* This service requests to copy data for transmission to the buffer indicated. This call is triggered

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

<span id="page-99-1"></span>**[SWS\_TCPIP\_00229] Definition of configurable interface <Up\_LocalIpAddrAs-**

controller 0).

State state of IP address assignment

*Description* This service gets called by the TCP/IP stack if an IP address assignment changes (i.e. new address assigned or assigned address becomes invalid). *Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

100 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIp\\_LocalAddrIdType](#page-57-0) IpAddrId, [TcpIp\\_IpAddrStateType](#page-58-2) State

Ip\_Transmit().

<span id="page-99-0"></span>**8.7.3.3.7 <Up\_LocalIpAddrAssignmentChg>**

*Service Name* <Up\_LocalIpAddrAssignmentChg>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

*Syntax* void <Up\_LocalIpAddrAssignmentChg> (

OwnerHeaderFileName

c*[\(SRS\\_Eth\\_00103\)](#page-21-16)*

**signmentChg>** d

*Parameters (in)*

OwnerHeaderFileName

by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData() may happen in the context of Tcp

IpAddrId IP address Identifier, representing an IP address specified in the

<span id="page-99-2"></span>TcpIp module configuraiton (e.g. static IPv4 address on EthIf

<span id="page-100-0"></span>**8.7.3.4 <Up\_IcmpMsgHandler>**

*Service Name* <Up\_IcmpMsgHandler>

*Syntax* void <Up\_IcmpMsgHandler> (

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TcpIp\_Externals.h

<span id="page-100-1"></span>**8.7.3.5 <Up\_DADAddressConflict>**

*Service Name* <Up\_DADAddressConflict>

)

*Service ID [hex]* 0x1e

*Syntax* void <Up\_DADAddressConflict> (

*Parameters (in)*

c*()*

**flict>** d

uint8 Ttl, uint8 Type, uint8 Code, uint16 DataLength, uint8\* DataPtr

d

**[SWS\_TCPIP\_00270] Definition of configurable interface <Up\_IcmpMsgHandler>**

LocalAddrId Local address identifier representing the local IP address and Eth

RemoteAddrPtr pointer to struct representing the address of the ICMP sender Ttl Time to live value of the received ICMPv4 message or Hop Limit value of the received ICMPv6 message. Type type field value of the reveived ICMP message (Note: the value of

message data) Code code field value of the received ICMP message

stack on reception of a ICMP message which is not handled by the TCP/IP stack.

DataPtr Pointer to the received ICMP message

DataLength length of ICMP message

*Description* By this API service the configured ICMP message handler function is called by the TCP/IP

**[SWS\_TCPIP\_91005] Definition of configurable interface <Up\_DADAddressCon-**

5

101 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIp\\_LocalAddrIdType](#page-57-0) IpAddrId, [const TcpIp\\_SockAddrType\\*](#page-56-0) IpAddrPtr, const uint8\* LocalPhysAddrPtr, const uint8\* RemotePhysAddrPtr

If controller where the ICMP message has been received.

the type field determines the format of the remaining ICMP

<span id="page-100-2"></span>[TcpIp\\_LocalAddrIdType](#page-57-0) LocalAddrId, [const TcpIp\\_SockAddrType\\*](#page-56-0) RemoteAddrPtr,

4

byte order.

byte order.

*Description* This API is called by TcpIp in case the Duplicate Address Detection (DAD) is enabled and

<span id="page-101-1"></span>**[SWS\_TcpIp\_00283]** dIf the optional [TcpIpDuplicateAddressDetectionConfig](#page-140-1) is defined and a duplicate IP address was found by the Duplicate Address Detection (DAD) algorithm, the TcpIp shall call the callout function specified by [TcpIpDupli](#page-140-2)[cateAddressDetectionCalloutName](#page-140-2).c*[\(SRS\\_Eth\\_00091,](#page-21-14) [SRS\\_BSW\\_00452\)](#page-20-13)*

**[SWS\_TCPIP\_91012] Definition of configurable interface <Up\_TlsGetCurrent**

detecting a duplicate IP Address.

IpAddrId IP address Identifier, representing an IP address specified in the TcpIp module configuration. IpAddrPtr Pointer to a struct where the conflicted IP address is stored. LocalPhysAddrPtr Pointer to the memory where the local physical address (MAC

RemotePhysAddrPtr Pointer to the memory where the remote physical address (MAC

address) related to the specified IP address is stored in network

address) related to the specified IP address is stored in network

E\_NOT\_OK: Time stamp can currently not be provided. Data in

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Return value* void –

*Available via* TcpIp\_Externals.h

<span id="page-101-0"></span>**8.7.3.6 <Up\_TlsGetCurrentTime>**

*Service Name* <Up\_TlsGetCurrentTime>

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* TcpIp\_Externals.h

)

*Syntax* Std\_ReturnType <Up\_TlsGetCurrentTime> (

client hello message.

<span id="page-101-2"></span>uint32\* CurrentTimeUtc

*Parameters (out)* CurrentTimeUtc Pointer to uint32 to provide the GMT Unix time value.

*Description* This function queries the current time. This information will be requested when assembling the

**[SWS\_TcpIp\_00330]** dIf the optional parameter [TcpIpTlsConnectionGetTime-](#page-206-2)[Func](#page-206-2) is defined the TLS\_CLIENT shall call the configured function to query the current

102 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

CurrentTimeUtc not valid.

*Return value* Std\_ReturnType E\_OK: Time stamp successfully provided.

*Parameters (in)*

c*()*

**Time>** d

c*()*

time. The value 0 indicates that no time is available. The value 0 is also transmitted if

**[SWS\_TcpIp\_00332]** dThe function [<Up\\_TlsGetCurrentTime>](#page-101-2)() shall provide the current UTC time. It is used to assemble the ClientHello handshake message. The time is provided in big endian format and follows either the GMT Unix time format or

<span id="page-102-1"></span>**[SWS\_TCPIP\_91013] Definition of configurable interface <Up\_TlsServerGetPsk**

<span id="page-102-2"></span>[TcpIp\\_TlsConnectionIdType](#page-62-2) TlsConnectionId,

TlsConnectionId Provides the TLS connection identifier. *Parameters (inout)* IdentityHintLengthPtr In: Provides the number of bytes available where identityHintPtr

*Parameters (out)* IdentityHintPtr Ptr to buffer that is used to store the IdentityHint information.

*Description* Queries the Identity hint for a pre-shared key ciphersuite. This information is transmitted by the TLS Server to provide its identification to the TLS client.

**[SWS\_TcpIp\_00333]** dIf the TLS\_SERVER selects a PSK ciphersuite from the offered ciphersuite list and [TcpIpTlsPresharedKeyIdentityHint](#page-233-0) is not defined but [<Up\\_TlsServerGetPskIdentityHint>](#page-102-2)() is defined, then this function shall be called when the TLS\_SERVER assembles the ServerKeyExchange message (according to RFC4279, Sect. 2) during the handshake to query the psk\_identity\_hint.c*()*

103 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

overwritten in identityHintPtr.

is invalid and shall not be used.

links to. Out: Provides the number of bytes that has been

E\_NOT\_OK: IdentityHint could not be provided. Data in the pointer

can be 0 (See IETF RFC 5246, section 7.4.1.2, gmt\_unix\_time for details).c*()*

*Syntax* Std\_ReturnType <Up\_TlsServerGetPskIdentityHint> ( [TcpIp\\_SocketIdType](#page-57-1) SocketId,

uint8\* IdentityHintPtr

*Return value* Std\_ReturnType E\_OK: IdentityHint successfully provided

uint16\* IdentityHintLengthPtr,

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

the function returns E\_NOT\_OK.c*()*

**IdentityHint>** d

<span id="page-102-0"></span>**8.7.3.7 <Up\_TlsServerGetPskIdentityHint>**

*Service Name* <Up\_TlsServerGetPskIdentityHint>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* TcpIp\_Externals.h

c*[\(SRS\\_Eth\\_00137\)](#page-22-8)*

<span id="page-103-0"></span>**8.7.3.8 <Up\_TlsClientGetPskIdentity >**

*Service Name* <Up\_TlsClientGetPskIdentity>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* TcpIp\_Externals.h

ClientKeyExchange message.c*()*

c*[\(SRS\\_Eth\\_00137\)](#page-22-8)*

*Syntax* Std\_ReturnType <Up\_TlsClientGetPskIdentity> (

uint32\* CsmKeyId

<span id="page-103-2"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

uint16 PskIdentityHintLength, const uint8\* PskIdentityHintPtr, uint16\* PskKeyIdentityLengthPtr, uint8\* PskKeyIdentityPtr,

**Identity>** d

*Parameters (in)*

<span id="page-103-1"></span>**[SWS\_TCPIP\_91014] Definition of configurable interface <Up\_TlsClientGetPsk**

[TcpIp\\_TlsConnectionIdType](#page-62-2) TlsConnectionId,

SocketId Socket identifier of the related local socket resource.

PskIdentityHintLength Provides the number of bytes available in identityHintPtr.

identity hint provided by the TLS server. The TLS client selects the pre-shared key and returns

Out: Provides the actual number of bytes that has been written to

E\_NOT\_OK: Pre-Shared key could not be selected. Key selection

PskIdentityHintPtr Pointer to the identity hint information from the server.

PskKeyIdentityPtr.

TlsConnectionId Provides the TLS connection identifier.

*Parameters (inout)* PskKeyIdentityLengthPtr In: Provides the number of bytes available in PskKeyIdentityPtr.

*Parameters (out)* PskKeyIdentityPtr Buffer that is used to store the pre-shared key identification. CsmKeyId Provides the identifier of a CSM key. *Return value* Std\_ReturnType E\_OK: Pre-Shared key selected properly. All output values are valid.

failed. *Description* This function is called on the TLS client side. It provides the key identification based on the

**[SWS\_TcpIp\_00334]** dIf the TLS\_CLIENT receives a selected PSK ciphersuite and [TcpIpTlsPresharedKeyIdentityHint](#page-233-0) or [TcpIpTlsPresharedKeyIdentity](#page-232-2) or [TcpIpTlsPresharedKeyCsmKeyRef](#page-235-0) is not defined but [<Up\\_TlsClientGetP](#page-103-2)[skIdentity>](#page-103-2)() is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message (according to RFC4279, Sect. 2). The function provides the pre-shared key and the psk\_identity which is provided in the

104 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

the key identification name and the CSM key reference.

<span id="page-104-0"></span>**8.7.3.9 <Up\_TlsServerGetPskIdentity>**

*Service Name* <Up\_TlsServerGetPskIdentity>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

c*[\(SRS\\_Eth\\_00137\)](#page-22-8)*

sage.c*()*

*Available via* TcpIp\_Externals.h

<span id="page-104-1"></span>**8.8 Service Interfaces**

No service interfaces provided.

*Syntax* Std\_ReturnType <Up\_TlsServerGetPskIdentity> (

uint32\* CsmKeyId

*Parameters (out)* CsmKeyId Provides the identifier of a CSM key.

<span id="page-104-3"></span>[TcpIp\\_SocketIdType](#page-57-1) SocketId,

uint16 PskKeyIdentityLength, const uint8\* PskKeyIdentityPtr,

**Identity>** d

*Parameters (in)*

<span id="page-104-2"></span>**[SWS\_TCPIP\_91015] Definition of configurable interface <Up\_TlsServerGetPsk**

[TcpIp\\_TlsConnectionIdType](#page-62-2) TlsConnectionId,

SocketId Socket identifier of the related local socket resource.

PskKeyIdentityLength Provides the number of bytes available in PskKeyIdentityPtr.

identification that was selected by the TLS client. The TLS server must provide a CsmKey

E\_NOT\_OK: Key identification or PSK key could not be identified.

PskKeyIdentityPtr Pointer to a buffer that provides the PSK key identification

TlsConnectionId Provides the TLS connection identifier.

information.

*Return value* Std\_ReturnType E\_OK: PSK key was identified and CsmKey reference provided properly.

*Description* This callback is used for the TLS server to provide the CSM key name according to the key

reference to a key that matches this key identification name.

**[SWS\_TcpIp\_00335]** dIf the TLS\_SERVER receives the ClientKeyExchange message during the handshake and [TcpIpTlsPresharedKeyIdentity](#page-232-2) or [TcpIpTlsPre](#page-235-0)[sharedKeyCsmKeyRef](#page-235-0) is not defined but [<Up\\_TlsServerGetPskIdentity>](#page-104-3)() is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message (according to RFC4279, Sect. 2). The function provides the pre-shared key and the psk\_identity which is provided in the ClientKeyExchange mes-

105 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

«module» :EthIf

EthIf\_MainFunctionRx()

<span id="page-105-0"></span>**9 Sequence diagrams**

«module» :SoAd

opt

opt TCP socket

loop each socket connection configured as 'client' connection

<span id="page-105-1"></span>**9.1 TCP Connection Setup - Client**

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SoHandleType\*\*)

TcpIp\_TcpConnect(Std\_ReturnType, TcpIp\_SocketIdType, const TcpIp\_SockAddrType\*)

Note: The following sequence charts showcase SoAd as upper layer of TcpIp. They

«module» :TcpIp

-- -

SoAd\_TcpConnected(TcpIp\_SocketIdType)

**Figure 9.1: TcpIp TCP connection Setup Client**

106 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

const uint8\*)

uint16\*\*)

const uint8\*)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

TcpIp\_MainFunction()

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

TcpIp\_MainFunction()

 

shall be understood as example for any other configurable upper layer module.

«module» :EthIf

 

 

EthIf\_MainFunctionRx()

EthIf\_MainFunctionRx()

<span id="page-106-0"></span>**9.2 TCP Connection Setup - Server**

loop each socket connection configured as 'listen' connection

«module» :SoAd

opt TCP socket

opt TCP socket

«module» :TcpIp

 

TcpIp\_MainFunction()

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

uint16, const uint8\*)

const uint8\*, uint16)

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

-- -

 

#\$

SoAd\_TcpAccepted(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_SocketIdType, TcpIp\_SockAddrType\*)

!"

**Figure 9.2: TcpIp TCP connection Setup Server**

107 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SocketIdType\*\*)

«module» :EthIf

EthIf\_MainFunctionRx()

«module» :TcpIp

> 

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

 

- - -

 -

 -

 

and decouple [TcpIp\\_RxIndication](#page-90-2)() from SoAd\_RxIndication().

**Figure 9.3: TcpIp Rx**

Note: Even it is not shown in the sequence diagram of section [section](#page-107-0) [9.3,](#page-107-0) TcpIp may decouple the data reception if required. E.g. for reassembling of incoming IP datagrams that are fragmented, TcpIp shall copy the received data to a TcpIp buffer

108 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

 

uint16\*\*)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

TcpIp\_MainFunction()

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

uint16, const uint8\*)

<span id="page-107-0"></span>**9.3 Reception**

«module» :SoAd

-

 

opt TCP socket

 

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType, uint8\*, uint16)

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

SoAd\_MainFunction()

«module» :EthIf

<span id="page-108-0"></span>**9.4 Transmission TCP**

«module» :SoAd

opt PDU header enabled AND begin of I-PDU

loop until all buffer segments filled OR no buffer space left

uint32, boolean)

TcpIp\_TcpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*,

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

 - 

 - 

alt data provision

«module» :TcpIp

 - 

 

 - 

uint16\*\*)

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

TcpIp\_MainFunction()

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

uint16, const uint8\*)

\$% - 

**Figure 9.4: TcpIp TCP Tx**

109 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

SoAd\_TxConfirmation(TcpIp\_SocketIdType, uint16)

 

-

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

 - 

AUTOSAR CP R23-11

 ! " #

 & -

 

'

«module» :EthIf

-

-

&-# -

&-# -

<span id="page-109-0"></span>**9.5 Transmission UDP**

«module» :SoAd

alt ARP/NDP cache [miss (entry does not exist)]

[hit (entry exists)]

alt data provision

-

-

 -

opt PDU header enabled AND begin of I-PDU

-

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

 -

 -

 

«module» :TcpIp

!" -

##

uint16\*\*)

-

 -

 -

opt TcpIpArpPacketQueueEnabled/TcpIpNdpPacketQueueEnabled set to TRUE

# ## -

-

uint16\*\*)

# -

uint16, const uint8\*)

## -

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

uint16, const uint8\*)

**Figure 9.5: TcpIp UDP Tx**

110 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

#! #

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

-

 -\$# -

-

TcpIp\_UdpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*, const TcpIp\_SockAddrType\*, uint16)

> - - !--

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

'!

# -##%

«module» :KeyM

<<MAC generation>>()

<<distribute master key to CSM jobs>>()

<<MAC verification>>()

<<key exchange step 2>>()

<<authentication>>()

<<MAC generation>>()

<<key exchange step 1>>()

KeyM\_GetCertificate(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertDataType\*\*): int

<span id="page-110-0"></span>**9.6 Connection setup for a TLS server**

<<received data to TLS>>()

<<TCP send request>>()

<<received data to TLS>>()

<<open TLS connection>>()

 

«module» TLS

  -- 

**Figure 9.6: TcpIp TLS server communication**

111 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIp

-

«module» TCP

- -- 

<<TCP send request>>()

<<received data to TLS>>()

AUTOSAR CP R23-11

«module» :Csm

---

-

---  

 

<span id="page-111-0"></span>**9.7 TLS connection assignment to socket**

TcpIp\_SoAdGetSocket()

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_ChangeParameter(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_ParamIdType, const uint8\*)

«module» :SoAd

opt SoAd assigns TLS connection

TcpIp

 

-

opt Port configuration for TLS connection

-



-

-



-

 -

  -

 

  -

 

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const uint8\*, uint16)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16, const uint8\*)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const uint8\*, uint16)

 -

-
-

**Figure 9.7: TcpIp TLS connection setup server**

112 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

 

-

 

 

<<received data to TLS>>()

-

 

  -

«module» TCP: TcpIp

-

-

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

 -

 -

«module» TLS

AUTOSAR CP R23-11

«module» :EthIf

<span id="page-112-0"></span>**10 Configuration specification**

<span id="page-112-1"></span>**10.1 How to read this chapter**

Tcp/Ip.

SWS\_BSWGeneral.

<span id="page-112-3"></span>**10.2.1 TcpIp**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-112-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-112-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-112-4"></span>**Figure 10.1: TcpIp**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

113 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+container

+container

TcpIpGeneral: EcucParamConfContainerDef

TcpIpConfig: EcucParamConfContainerDef

intend to leave Chapter [10.1](#page-112-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-295-0) specifies published information of the module Tcp/Ip.

<span id="page-112-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-23-0) and Chapter [8.](#page-55-0)

TcpIp: EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_TcpIp\_00001]**

**Description** Configuration of the TcpIp (TCP/IP stack) module.

**Module Name** TcpIp

**Post-Build Variant Support** true

**Included Containers**

TcpIpGeneral: EcucParamConfContainerDef

**Container Name Multiplicity Scope / Dependency**

+parameter

+parameter

[TcpIpConfig](#page-127-1) 1 This container contains the configuration parameters and sub

[TcpIpGeneral](#page-114-3) 1 This container is a subcontainer of TcpIp and specifies the

TcpIpDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = INF

min = 0 max = 65535

min = 0 max = 65535

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

+parameter

TcpIpMainFunctionPeriod: EcucFloatParamDef

> TcpIpTcpSocketMax: EcucIntegerParamDef

> TcpIpUdpSocketMax: EcucIntegerParamDef

TcpIpScalabilityClass:

TcpIpIpV4General: EcucParamConfContainerDef

TcpIpResetIpAssignmentApi: EcucBooleanParamDef

TcpIpGetAndResetMeasurementDataApi: EcucBooleanParamDef

**Figure 10.2: TcpIpGeneral**

114 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false TcpIpSecurityEventRefs:

+subContainer

+parameter

+parameter

EcucEnumerationParamDef SC1:

+parameter

+parameter

+parameter

+parameter

+literal

+literal

containers of the AUTOSAR TcpIp module.

general configuration parameters of the TCP/IP stack.

TcpIpBufferMemory: EcucIntegerParamDef

TcpIpVersionInfoApi: EcucBooleanParamDef defaultValue = false

EcucEnumerationLiteralDef

SC3: EcucEnumerationLiteralDef

> TcpIpIpV6General: EcucParamConfContainerDef

> > TcpIpDhcpServerEnabled: EcucBooleanParamDef

TcpIpEnableSecurityEventReporting: EcucBooleanParamDef

+literal

TcpIpUdpEnabled: EcucBooleanParamDef

TcpIpTcpEnabled: EcucBooleanParamDef

min = 0 max = 4294967295

AUTOSAR CP R23-11

SC2: EcucEnumerationLiteralDef

<span id="page-114-0"></span>**10.2.2 TcpIpGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpGeneral](#page-114-3)

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00004] Parameter Name** TcpIpDevErrorDetect **Parent Container** [TcpIpGeneral](#page-114-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00183] Parameter Name** TcpIpDhcpServerEnabled

**Type** EcucBooleanParamDef

<span id="page-114-1"></span>Server.

**Value Configuration Class Pre-compile time** X All Variants

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00002]**

**SWS Item [ECUC\_TcpIp\_00016] Parameter Name** TcpIpBufferMemory **Parent Container** [TcpIpGeneral](#page-114-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** This container is a subcontainer of TcpIp and specifies the general configuration

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-114-2"></span>**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol)

5

115 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-114-3"></span>parameters of the TCP/IP stack.

**Description** Memory size in bytes reserved for TCP/IP buffers.

**Container Name** TcpIpGeneral **Parent Container** [TcpIp](#page-112-4)

<span id="page-115-1"></span>4

**Link time** – **Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

<span id="page-115-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Post-build time** –

116 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

false: reporting is disabled. **Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parent Container** [TcpIpGeneral](#page-114-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [TcpIpGeneral](#page-114-3)

**Scope / Dependency** scope: local

**Parent Container** [TcpIpGeneral](#page-114-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00319]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00217]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00013] Parameter Name** TcpIpMainFunctionPeriod

**Type** EcucFloatParamDef

**Description** Period of TcpIp\_MainFunction in [s].

**Parameter Name** TcpIpGetAndResetMeasurementDataApi

**Description** Enables / Disables the Get and Reset Measurement Data API

**Parameter Name** TcpIpEnableSecurityEventReporting

**SWS Item [ECUC\_TcpIp\_00182] Parameter Name** TcpIpResetIpAssignmentApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00169] Parameter Name** TcpIpScalabilityClass **Parent Container** [TcpIpGeneral](#page-114-3)

**Type** EcucEnumerationParamDef

**Description** Enables/disables the API TcpIp\_ResetIpAssignment of a DHCP-client.

**Link time** –

**Post-build time** –

according to the scalability classes.

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disabled (FALSE) support of TCP (Transmission Control Protocol).

**Link time** –

**Post-build time** –

5

117 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Description** In order to customize the TcpIp Stack to the specific needs of the user it can be scaled

**Pre-compile time** X All Variants

SC1 IPv4 - In-Vehicle and Diagnostic Communication SC2 IPv6 - In-Vehicle and Diagnostic Communication

Diagnostic Communication

SC3 IPv4 and IPv6 (Dual Stack) - In-Vehicle and

<span id="page-116-1"></span><span id="page-116-0"></span>**Pre-compile time** X All Variants

**Parent Container** [TcpIpGeneral](#page-114-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** –

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00008] Parameter Name** TcpIpTcpEnabled **Parent Container** [TcpIpGeneral](#page-114-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00014] Parameter Name** TcpIpTcpSocketMax **Parent Container** [TcpIpGeneral](#page-114-3)

**Description** Maximum number of TCP sockets

**Value Configuration Class**

**Range**

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Enables (TRUE) or disabled (FALSE) support of UDP (User Datagram Protocol)

**Link time** –

**Post-build time** –

**Post-build time** –

5

118 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00009] Parameter Name** TcpIpUdpEnabled **Parent Container** [TcpIpGeneral](#page-114-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00015] Parameter Name** TcpIpUdpSocketMax **Parent Container** [TcpIpGeneral](#page-114-3)

**Type** EcucIntegerParamDef

**Description** Maximum number of UDP sockets.

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00005] Parameter Name** TcpIpVersionInfoApi **Parent Container** [TcpIpGeneral](#page-114-3)

**Type** EcucBooleanParamDef

**Description** If true the TcpIp\_GetVersionInfo API is available.

**Value Configuration Class Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

general configuration parameters of the TCP/IP stack for IPv4

general configuration parameters of the TCP/IP stack for IPv6.

the security events that the TcpIp module shall report to the IdsM in case the coresponding security related event occurs (and if TcpIpEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

<span id="page-118-1"></span>**Tags:** atp.Status=draft

4

**Link time** – **Post-build time** –

[TcpIpIpV4General](#page-118-1) 1 This container is a subcontainer of TcpIp and specifies the

[TcpIpIpV6General](#page-120-1) 1 This container is a subcontainer of TcpIp and specifies the

**Description** This container is a subcontainer of TcpIp and specifies the general configuration parameters of the TCP/IP stack for IPv4

**Description** Enables (TRUE) or disables (FALSE) support of ARP (Address Resolution Protocol).

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the Auto-IP (automatic private IP addressing)

5

119 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

[TcpIpSecurityEventRefs](#page-123-1) 0..1 Container for the references to IdsMEvent elements representing

**Scope / Dependency** scope: local

<span id="page-118-0"></span>**10.2.3 TcpIpIpV4General**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00163] Container Name** TcpIpIpV4General **Parent Container** [TcpIpGeneral](#page-114-3)

**SWS Item [ECUC\_TcpIp\_00006] Parameter Name** TcpIpArpEnabled **Parent Container** [TcpIpIpV4General](#page-118-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00011] Parameter Name** TcpIpAutoIpEnabled **Parent Container** [TcpIpIpV4General](#page-118-1)

sub-module.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

4

**Description** Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disabled (FALSE) support of ICMP (Internet Control Message

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) support of IPv4 (Internet Protocol version 4).

**Link time** –

**Post-build time** –

5

120 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00010] Parameter Name** TcpIpDhcpClientEnabled **Parent Container** [TcpIpIpV4General](#page-118-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00007] Parameter Name** TcpIpIcmpEnabled **Parent Container** [TcpIpIpV4General](#page-118-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00088] Parameter Name** TcpIpIpV4Enabled **Parent Container** [TcpIpIpV4General](#page-118-1)

**Type** EcucBooleanParamDef

Client.

Protocol).

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the discovery of the maximum transmission unit on a path according to IETF RfC 1191.

**Link time** –

<span id="page-120-1"></span>**Post-build time** –

**Description** This container is a subcontainer of TcpIp and specifies the general configuration parameters of the TCP/IP stack for IPv6.

121 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-120-0"></span>**10.2.4 TcpIpIpV6General**

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00012]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00164] Container Name** TcpIpIpV6General **Parent Container** [TcpIpGeneral](#page-114-3)

**Parent Container** [TcpIpIpV4General](#page-118-1)

**Parameter Name** TcpIpPathMtuDiscoveryEnabled

**SWS Item [ECUC\_TcpIp\_00018]**

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpIpV4General](#page-118-1)

**Parameter Name** TcpIpLocalAddrIpv4EntriesMax

**Description** Maximum number of LocalAddr table entries for IPv4.

**SWS Item [ECUC\_TcpIp\_00093] Parameter Name** TcpIpDhcpV6ClientEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00089] Parameter Name** TcpIpIpV6Enabled **Parent Container** [TcpIpIpV6General](#page-120-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00090]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00017]**

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpIpV6General](#page-120-1)

**Parameter Name** TcpIpLocalAddrIpv6EntriesMax

**Parent Container** [TcpIpIpV6General](#page-120-1)

**Parameter Name** TcpIpIpV6PathMtuDiscoveryEnabled

to IETF RFC 1981.

**Description** Maximum number of LocalAddr table entries for IPv6.

**Description** Enables (TRUE) or disables (FALSE) the DHCPv6 (Dynamic Host Configuration

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) support of IPv6 (Internet Protocol version 6).

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) Path MTU Discovery support for IPv6 according

**Link time** –

**Post-build time** –

5

122 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Protocol for IPv6) Client.

**Parent Container** [TcpIpIpV6General](#page-120-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) support of Address Resoultion and Neighbor

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) support of Prefix and Router Discovery via NDP.

**Link time** –

**Post-build time** –

123 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Unreachability Detetion via NDP.

**Parameter Name** TcpIpNdpAddressResolutionUnrechabilityDetectionEnabled

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00091]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00092]**

**Type** EcucBooleanParamDef

**Parent Container** [TcpIpIpV6General](#page-120-1)

**Parameter Name** TcpIpNdpPrefixAndRouterDiscoveryEnabled

**Parent Container** [TcpIpIpV6General](#page-120-1)

**Value Configuration Class**

TcpIpSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

TcpIpGeneral:

SEV\_ARP\_IP\_ADDR\_CONFLICT: EcucReferenceDef

EcucBooleanParamDef defaultValue = false

> SEV\_TCP\_DROP\_INV\_PORT: EcucReferenceDef

+reference +destination

+reference +destination

SEV\_UDP\_DROP\_INV\_PORT: EcucReferenceDef

SEV\_IPV4\_DROP\_INV\_ADDR: EcucReferenceDef

SEV\_IPV6\_DROP\_INV\_ADDR: EcucReferenceDef

**Figure 10.3: TcpIpSecurityEventRefs**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

124 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcucParamConfContainerDef TcpIpEnableSecurityEventReporting:

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

security events. **Tags:** atp.Status=draft

<span id="page-123-0"></span>**10.2.5 TcpIpSecurityEventRefs**

**Parent Container** [TcpIpGeneral](#page-114-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00320] Container Name** TcpIpSecurityEventRefs

+reference

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

+destination

<span id="page-123-1"></span>that the TcpIp module shall report to the IdsM in case the coresponding security related event occurs (and if TcpIpEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

+destination

+destination

**SWS Item [ECUC\_TcpIp\_00321]**

**Parent Container** [TcpIpSecurityEventRefs](#page-123-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_TcpIp\_00325]**

**Parameter Name** SEV\_IPV6\_DROP\_INV\_ADDR **Parent Container** [TcpIpSecurityEventRefs](#page-123-1)

**Type** Symbolic name reference to IdsMEvent

**Description** Dropped datagram because of invalid IPV6 address.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00324]**

**Parameter Name** SEV\_IPV4\_DROP\_INV\_ADDR **Parent Container** [TcpIpSecurityEventRefs](#page-123-1)

**Type** Symbolic name reference to IdsMEvent

**Description** Dropped datagram because of invalid IPV4 address.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_ARP\_IP\_ADDR\_CONFLICT

**Type** Symbolic name reference to IdsMEvent

**Description** Received local IP address in ARP reply for different MAC. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

125 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

126 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Dropped UDP packet because of invalid destination UDP-Port. **Tags:** atp.Status=draft

**Description** Dropped TCP packet because of invalid destination TCP-Port. **Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_TcpIp\_00323] Parameter Name** SEV\_UDP\_DROP\_INV\_PORT **Parent Container** [TcpIpSecurityEventRefs](#page-123-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00322] Parameter Name** SEV\_TCP\_DROP\_INV\_PORT **Parent Container** [TcpIpSecurityEventRefs](#page-123-1)

**Type** Symbolic name reference to IdsMEvent

**Type** Symbolic name reference to IdsMEvent

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TcpIpDuplicateAddressDetectionCalloutName: EcucFunctionNameDef

+parameter

TcpIpConfig: EcucParamConfContainerDef

> TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpUdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpSocketOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDuplicateAddressDetectionConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: TcpIpConfig**

127 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-127-0"></span>**10.2.6 TcpIpConfig**

**Configuration Parameters**

[TcpIpDuplicateAddressDetection](#page-140-1)

**Included Containers**

[Config](#page-140-1)

**SWS Item [ECUC\_TcpIp\_00003]**

**Description** This container contains the configuration parameters and sub containers of the

[TcpIpCtrl](#page-128-1) 1..\* Specifies the EthIf controller used for IP communication. [TcpIpDhcpServerConfig](#page-137-1) 0..\* Specifies the configuration parameters of the DHCP Server

[TcpIpIpConfig](#page-141-1) 0..1 Specifies the configuration parameters of the IP (Internet

[TcpIpLocalAddr](#page-180-1) 1..\* Specifies the local IP (Internet Protocol) addresses used for IP

[TcpIpNvmBlock](#page-185-2) 0..1 Configuration of optional usage of Nvm in case the TcpIp module

[TcpIpSocketOwnerConfig](#page-188-3) 1 Specifies the upper layer modules of TcpIp using the socket API. [TcpIpTcpConfig](#page-194-1) 0..1 Specifies the configuration parameters of the TCP (Transmission

[TcpIpTlsConfig](#page-203-2) 0..1 Specifies the configuration parameters of the TLS (Transport

128 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIpUdpConfig](#page-202-1) 0..1 Specifies the configuration parameters of the UDP (User

sub-module.

0..1 Specifies the DAD callout function.

Protocol) sub-module

Control Protocol) sub-module.

Layer Security) sub module.

Datagram Protocol) sub-module

requires non volatile memory in the Ecu to store information (e.g.

IP Address received via DHCP and shall be stored).

communication.

<span id="page-127-1"></span>AUTOSAR TcpIp module.

**Container Name Multiplicity Scope / Dependency**

[TcpIpIpSecConfigSet](#page-236-1) 0..\* Specifies the IPsec configuration.

[TcpIpPhysAddrConfig](#page-186-2) 0..1 Specifies the physical address configuration.

**Container Name** TcpIpConfig **Parent Container** [TcpIp](#page-112-4)

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> EthIfCtrlIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpEthIfCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

**SWS Item [ECUC\_TcpIp\_00021]**

**SWS Item [ECUC\_TcpIp\_00081] Parameter Name** TcpIpIpFramePrioDefault

**Type** EcucIntegerParamDef

**Container Name** TcpIpCtrl **Parent Container** [TcpIpConfig](#page-127-1)

**Parent Container** [TcpIpCtrl](#page-128-1)

**Multiplicity** 0..1

**Range** 0 .. 7

+reference

<span id="page-128-0"></span>**10.2.7 TcpIpCtrl**

**Configuration Parameters**

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-128-1"></span>**Figure 10.5: TcpIpCtrl**

**Description** Specifies the default value for the priority for all outgoing frames. Note: the value can

5

129 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

optional parameter is not available, 0 is used as default priority.

be changed for each socket individually via TcpIp\_ChangeParameter() service. If this

+choice

+choice

TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

TcpIpIpFramePrioDefault: EcucIntegerParamDef

TcpIpDhcpServerConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+parameter

+reference

+destination

**Description** Specifies the EthIf controller used for IP communication.

TcpIpIpVXCtrl: EcucChoiceContainerDef

> TcpIpIpSecConfigSetRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

4

**Description** Reference to a TcpIpDhcpServerConfig which shall be used for this controller setting

**Description** Reference to EthIf controller where the IP address shall be assigned.

**Description** Reference to set of SDP entries which shall be used for IPsec.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

130 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpCtrl](#page-128-1)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpCtrl](#page-128-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpCtrl](#page-128-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_TcpIp\_00315] Parameter Name** TcpIpIpSecConfigSetRef

**Type** Reference to [TcpIpIpSecConfigSet](#page-236-1)

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00041] Parameter Name** TcpIpEthIfCtrlRef

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00195] Parameter Name** TcpIpDhcpServerConfigRef

(VLAN).

**Type** Reference to [TcpIpDhcpServerConfig](#page-137-1)

**Type** Symbolic name reference to EthIfController

**Multiplicity Configuration Class**

**Value Configuration Class**

4

[TcpIpIpVXCtrl](#page-130-1) 1 Specifies whether this controller is an Internet Protocol version 4

**Description** Specifies whether this controller is an Internet Protocol version 4 (IPv4) or Internet Protocol version 6 (IPv4) instance.

[TcpIpIpV4Ctrl](#page-131-1) 0..1 Specifies an Internet Protocol version 4 (IPv4) instance. [TcpIpIpV6Ctrl](#page-134-1) 0..1 Specifies an Internet Protocol version 6 (IPv6) instance.

131 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-130-1"></span>(IPv4) or Internet Protocol version 6 (IPv4) instance.

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Included Containers**

<span id="page-130-0"></span>**10.2.8 TcpIpIpVXCtrl**

**Container Choices**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00094]**

**Choice Container Name** TcpIpIpVXCtrl **Parent Container** [TcpIpCtrl](#page-128-1)

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+parameter

+parameter

TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV4PathMtuTimeout: EcucFloatParamDef min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV4PathMtuEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-131-0"></span>**10.2.9 TcpIpIpV4Ctrl**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00166]**

**SWS Item [ECUC\_TcpIp\_00097] Parameter Name** TcpIpArpConfigRef **Parent Container** [TcpIpIpV4Ctrl](#page-131-1)

**Type** Reference to [TcpIpArpConfig](#page-143-4)

**Container Name** TcpIpIpV4Ctrl **Parent Container** [TcpIpIpVXCtrl](#page-130-1) TcpIpArpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpAutoIpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpFragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpDhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV4MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-131-1"></span>**Figure 10.6: TcpIpIpV4Ctrl**

**Description** Reference to ARP configuration for this IPv4 instance. (Multiple IPv4 instances may

**Link time** –

5

132 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

use the same configuration container but will operate independently)

+subContainer

**Description** Specifies an Internet Protocol version 4 (IPv4) instance.

**Multiplicity Configuration Class Pre-compile time** X All Variants

+reference

+reference

+reference

+reference

4

**Description** Reference to AutoIp configuration for this IPv4 instance. (Multiple IPv4 instances may

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to DHCP configuration for this IPv4 instance. (Multiple IPv4 instances may

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to Fragmentation configuration for this IPv4 instance. (Multiple IPv4

5

133 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

instances may use the same configuration container but will operate independently)

use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV4Ctrl](#page-131-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV4Ctrl](#page-131-1)

**Multiplicity** 0..1

**SWS Item [ECUC\_TcpIp\_00099] Parameter Name** TcpIpFragmentationConfigRef

**Type** Reference to [TcpIpIpFragmentationConfig](#page-148-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00100] Parameter Name** TcpIpDhcpConfigRef **Parent Container** [TcpIpIpV4Ctrl](#page-131-1)

**Type** Reference to [TcpIpDhcpConfig](#page-146-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00098] Parameter Name** TcpIpAutoIpConfigRef

**Type** Reference to [TcpIpAutoIpConfig](#page-145-1)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[TcpIpIpV4MtuConfig](#page-133-1) 1 This container specifies the Maximum Transmission Unit

**Description** This container specifies the Maximum Transmission Unit parameters for this IPv4

**Description** If enabled the IPv4 processes incoming ICMPv4 "Packet Too Big" messages and stores a MTU value for each destination address.

**Link time** –

**Post-build time** –

**Description** If this value is >0 the IpV4 will reset the MTU value stored for each destination after n

5

134 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

seconds. see [RFC1191 6.3. Purging stale PMTU information] Default: 600 seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

parameters for this IPv4 instance.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-133-0"></span>**10.2.10 TcpIpIpV4MtuConfig**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00209] Container Name** TcpIpIpV4MtuConfig **Parent Container** [TcpIpIpV4Ctrl](#page-131-1)

**SWS Item [ECUC\_TcpIp\_00211] Parameter Name** TcpIpIpV4PathMtuEnabled **Parent Container** [TcpIpIpV4MtuConfig](#page-133-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00210] Parameter Name** TcpIpIpV4PathMtuTimeout **Parent Container** [TcpIpIpV4MtuConfig](#page-133-1)

(10 minutes)

**Container Name Multiplicity Scope / Dependency**

<span id="page-133-1"></span>instance.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

TcpIpIpV6PathMtuTimeout: EcucFloatParamDef min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+destination

+destination

+destination

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpIpV6PathMtuEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

4

**Link time** –

**Post-build time** –

TcpIpIpV6DhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6NdpConfigRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

+reference

+subContainer

**Description** Specifies an Internet Protocol version 6 (IPv6) instance.

TcpIpIpV6FragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-134-1"></span>**Figure 10.7: TcpIpIpV6Ctrl**

135 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Type** EcucFloatParamDef

**Range** [1 .. 86400] **Default value** 600 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-134-0"></span>**10.2.11 TcpIpIpV6Ctrl**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00096]**

**Container Name** TcpIpIpV6Ctrl **Parent Container** [TcpIpIpVXCtrl](#page-130-1)

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_TcpIp\_00101] Parameter Name** TcpIpIpV6DhcpConfigRef

**Type** Reference to [TcpIpDhcpV6Config](#page-152-1)

**Description** Reference to DHCPv6 configuration. (Multiple IPv6 instances may use the same

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to IPv6 Fragmentation Configuration. (Multiple IPv6 instances may use the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

136 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Reference to Neighbor Discovery Protocol Configuration. (Multiple IPv6 instances may

use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [TcpIpIpV6Ctrl](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV6Ctrl](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV6Ctrl](#page-134-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00102] Parameter Name** TcpIpIpV6NdpConfigRef

**Type** Reference to [TcpIpNdpConfig](#page-163-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00103]**

**Parameter Name** TcpIpIpV6FragmentationConfigRef

**Type** Reference to [TcpIpIpV6FragmentationConfig](#page-159-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-136-0"></span>**10.2.12 TcpIpIpV6MtuConfig**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00104] Container Name** TcpIpIpV6MtuConfig **Parent Container** [TcpIpIpV6Ctrl](#page-134-1)

**SWS Item [ECUC\_TcpIp\_00107] Parameter Name** TcpIpIpV6PathMtuEnabled **Parent Container** [TcpIpIpV6MtuConfig](#page-136-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00105] Parameter Name** TcpIpIpV6PathMtuTimeout **Parent Container** [TcpIpIpV6MtuConfig](#page-136-1)

**Type** EcucFloatParamDef

**Range** [1 .. 86400] **Default value** 600 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

(10 minutes)

**Container Name Multiplicity Scope / Dependency**

<span id="page-136-1"></span>instance.

[TcpIpIpV6MtuConfig](#page-136-1) 1 This container specifies the Maximum Transmission Unit

**Description** This container specifies the Maximum Transmission Unit parameters for this IPv6

**Description** If enabled the IPv6 processes incoming ICMPv6 "Packet Too Big" messages and stores a MTU value for each destination address.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** If this value is >0 the IpV6 will reset the MTU value stored for each destination after n

**Link time** –

**Post-build time** –

137 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

parameters for this IPv6 instance.

See RFC1981 "Path MTU Discovery for IP version 6" for details about PathMTU.

seconds. see [RFC1981 5.3. Purging stale PMTU information] Default: 600 seconds

EthIfSwitchIdx: EcucIntegerParamDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthSwtPortIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+destination

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

TcpIpDhcpEthIfSwitchRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true TcpIpDhcpNetmask: EcucIntegerParamDef

+destination +reference

TcpIpDhcpDefaultRouter: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpSwitchPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpDhcpAddressLowerBound: EcucStringParamDef

TcpIpDhcpAddressUpperBound: EcucStringParamDef

**Figure 10.8: TcpIpDhcpServer**

**Description** Specifies the configuration parameters of the DHCP Server sub-module.

<span id="page-137-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

138 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+parameter

+parameter

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpAddressAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-137-0"></span>**10.2.13 TcpIpDhcpServerConfig**

**Parent Container** [TcpIpConfig](#page-127-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00187] Container Name** TcpIpDhcpServerConfig

**SWS Item [ECUC\_TcpIp\_00190] Parameter Name** TcpIpDhcpDefaultRouter **Parent Container** [TcpIpDhcpServerConfig](#page-137-1)

**Type** EcucStringParamDef

**Description** IP address of default router (gateway).

+subContainer

4

**Description** Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation, i.e.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

of significant bits defining the network number or prefix of an IP address.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Optional in case the Dhcp server is operating without an Ethernet switch.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

[TcpIpDhcpAddressAssignment](#page-139-1) 0..\* Defines a Ethernet Switch port based IP address assignment.

139 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6) that describes the number

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 128 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00188] Parameter Name** TcpIpDhcpEthIfSwitchRef **Parent Container** [TcpIpDhcpServerConfig](#page-137-1)

**Description** Reference to EthIfSwitch representation.

**Type** Symbolic name reference to EthIfSwitch

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_TcpIp\_00189] Parameter Name** TcpIpDhcpNetmask **Parent Container** [TcpIpDhcpServerConfig](#page-137-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-139-0"></span>**10.2.14 TcpIpDhcpAddressAssignment**

**SWS Item [ECUC\_TcpIp\_00191]**

**SWS Item [ECUC\_TcpIp\_00193]**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00194]**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00192] Parameter Name** TcpIpDhcpSwitchPortRef **Parent Container** [TcpIpDhcpAddressAssignment](#page-139-1) **Description** Reference to Ethernet Switch port.

**Parameter Name** TcpIpDhcpAddressUpperBound **Parent Container** [TcpIpDhcpAddressAssignment](#page-139-1)

**Parameter Name** TcpIpDhcpAddressLowerBound **Parent Container** [TcpIpDhcpAddressAssignment](#page-139-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** TcpIpDhcpAddressAssignment **Parent Container** [TcpIpDhcpServerConfig](#page-137-1)

**Description** Defines a Ethernet Switch port based IP address assignment.

<span id="page-139-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Optional in case the Dhcp server is operating without an Ethernet switch.

5

140 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The lower bound IP address which shall be assigned. If lower bound and upper bound are identical exactly this IP address shall be assigned.

**Description** The upper bound IP address which shall be assigned. If lower bound and upper bound are identical exactly this IP address shall be assigned.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Type** Symbolic name reference to EthSwtPort

<span id="page-140-0"></span>**10.2.15 TcpIpDuplicateAddressDetectionConfig**

**Container Name** TcpIpDuplicateAddressDetectionConfig

**Parameter Name** TcpIpDuplicateAddressDetectionCalloutName **Parent Container** [TcpIpDuplicateAddressDetectionConfig](#page-140-1)

<span id="page-140-2"></span><span id="page-140-1"></span>Conflict>.

**Description** This parameter defines the name of the DAD callout function <Up\_DADAddress

**Link time** –

**Post-build time** –

141 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Description** Specifies the DAD callout function.

**SWS Item [ECUC\_TcpIp\_00214]**

**SWS Item [ECUC\_TcpIp\_00216]**

**Type** EcucFunctionNameDef

**Parent Container** [TcpIpConfig](#page-127-1)

TcpIpIpV4Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-141-1"></span>**Figure 10.9: TcpIpIpConfig**

**Description** Specifies the configuration parameters of the IP (Internet Protocol) sub-module

[TcpIpIpV4Config](#page-142-1) 0..1 Specifies the configuration parameters of the IPv4 (Internet

[TcpIpIpV6Config](#page-151-1) 0..1 Specifies the configuration parameters of the IPv6 (Internet

Protocol version 4) sub-module.

Protocol version 6) sub-module.

+subContainer

+subContainer

+subContainer

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Figure 10.10: TcpIpV4Config**

142 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

+subContainer

TcpIpIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-141-0"></span>**10.2.16 TcpIpIpConfig**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00022]**

**Container Name Multiplicity Scope / Dependency**

TcpIpIpV4Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** TcpIpIpConfig **Parent Container** [TcpIpConfig](#page-127-1)

<span id="page-142-0"></span>**10.2.17 TcpIpIpV4Config**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00095] Container Name** TcpIpIpV4Config **Parent Container** [TcpIpIpConfig](#page-141-1)

**Description** Specifies the configuration parameters of the IPv4 (Internet Protocol version 4)

[TcpIpArpConfig](#page-143-4) 0..\* Specifies the configuration parameters of the ARP (Address

[TcpIpDhcpConfig](#page-146-3) 0..\* Specifies the configuration parameters of the DHCPv4.

[TcpIpIcmpConfig](#page-146-4) 0..1 Specifies the configuration parameters of the ICMP (Internet

[TcpIpIpFragmentationConfig](#page-148-1) 0..\* Specifies the configuration parameters of IPv4 packet

[TcpIpAutoIpConfig](#page-145-1) 0..\* Specifies the configuration parameters of the Auto-IP (automatic

Resolution Protocol) sub-module.

private IP addressing) sub-module.

Control Message Protocol) sub-module.

TcpIpArpTableSizeMax: EcucIntegerParamDef

TcpIpArpTableEntryTimeout: EcucFloatParamDef

TcpIpArpNumGratuitousARPonStartup: EcucIntegerParamDef

TcpIpArpPacketQueueEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

> TcpIpArpRequestTimeout: EcucFloatParamDef

TcpIpArpDefensiveProcessing: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

different IPv4 instances.

fragmentation/reassembly.

different IPv4 instances.

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.11: TcpIpArpConfig**

143 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

min = 0 max = 65535

min = 0 max = INF

min = 0 max = 255

> min = 0 max = INF defaultValue = 1

This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

<span id="page-142-1"></span>sub-module.

**Container Name Multiplicity Scope / Dependency**

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-143-0"></span>**10.2.18 TcpIpArpConfig**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00023] Container Name** TcpIpArpConfig **Parent Container** [TcpIpIpV4Config](#page-142-1)

**SWS Item [ECUC\_TcpIp\_00326] Parameter Name** TcpIpArpDefensiveProcessing

**Type** EcucBooleanParamDef

**Parent Container** [TcpIpArpConfig](#page-143-4)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpArpConfig](#page-143-4)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpArpConfig](#page-143-4)

**SWS Item [ECUC\_TcpIp\_00170]**

**Parameter Name** TcpIpArpPacketQueueEnabled

**SWS Item [ECUC\_TcpIp\_00054]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpArpNumGratuitousARPonStartup

<span id="page-143-2"></span>new IP address.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Specifies the configuration parameters of the ARP (Address Resolution Protocol)

**Description** If enabled the ARP shall only process ARP replies which are received in reaction to a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the number of gratuitous ARP replies which shall be sent on assignment of a

**Description** Enables (TRUE) or disables (FALSE) support of the ARP Packet Queue according to

<span id="page-143-3"></span>5

144 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IETF RFC 1122, section 2.3.2.2.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

specified in IETF RFC 826.

<span id="page-143-1"></span>previously transmitted ARP request as well as skipping updates to the ARP table based on received Gratuitous ARP packets. If disabled all ARP packets shall be processed as

<span id="page-143-4"></span>sub-module.

4

**Link time** –

**Post-build time** –

**Description** Specifies a timeout in seconds for the validity of ARP requests. After the transmission

no delay between ARP requests is enforced.

**Description** Timeout in seconds after which an unused ARP entry is removed.

<span id="page-144-2"></span>of an ARP request the TcpIp shall skip the transmission of any further ARP requests to the same destination within a duration of TcpIpArpRequestTimeout seconds. (IETF RFC 1122, section 2.3.2.1) The value for this parameter shall be an integral multiple of TcpIpMainFunctionPeriod or 0. If this parameter set to 0 this features is disabled and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-144-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-144-0"></span>5

145 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpArpConfig](#page-143-4)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** 1 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpArpConfig](#page-143-4)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_TcpIp\_00052] Parameter Name** TcpIpArpTableSizeMax **Parent Container** [TcpIpArpConfig](#page-143-4)

**Type** EcucIntegerParamDef

**Description** Maximum number of entries in the ARP table.

**SWS Item [ECUC\_TcpIp\_00053] Parameter Name** TcpIpArpTableEntryTimeout

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00218] Parameter Name** TcpIpArpRequestTimeout

VARIANT-POST-BUILD

4

**Post-build time** –

+parameter

**Figure 10.12: TcpIpAutoIpConfig**

**Description** Specifies the configuration parameters of the Auto-IP (automatic private IP addressing)

**Description** The time in seconds Auto-IP waits at startup, before beginning with ARP probing. This

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

> min = 0 max = INF

TcpIpAutoIpInitTimeout: EcucFloatParamDef

delay is used to give DHCP time to acquire a lease in case a DHCP server is present.

TcpIpDhcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+subContainer

**Figure 10.13: TcpIpDhcpConfig**

146 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-145-0"></span>**10.2.19 TcpIpAutoIpConfig**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00028] Container Name** TcpIpAutoIpConfig **Parent Container** [TcpIpIpV4Config](#page-142-1)

**SWS Item [ECUC\_TcpIp\_00074] Parameter Name** TcpIpAutoIpInitTimeout **Parent Container** [TcpIpAutoIpConfig](#page-145-1)

**Type** EcucFloatParamDef

TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-145-1"></span>sub-module.

TcpIpIpV4Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

TcpIpIcmpMsgHandlerName: EcucFunctionNameDef

+parameter

<span id="page-146-3"></span>This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

<span id="page-146-0"></span>**10.2.20 TcpIpDhcpConfig**

**Configuration Parameters**

**No Included Containers**

TcpIpIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-146-1"></span>**10.2.21 TcpIpIcmpConfig**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00024] Container Name** TcpIpIcmpConfig **Parent Container** [TcpIpIpV4Config](#page-142-1)

**SWS Item [ECUC\_TcpIp\_00213] Parameter Name** TcpIpIcmpEchoReplyEnabled

**Type** EcucBooleanParamDef

**Parent Container** [TcpIpIcmpConfig](#page-146-4)

**Multiplicity** 1

**Default value** false

**SWS Item [ECUC\_TcpIp\_00167] Container Name** TcpIpDhcpConfig **Parent Container** [TcpIpIpV4Config](#page-142-1)

**Description** Specifies the configuration parameters of the DHCPv4.

required for different IPv4 instances.

min = 1 max = 255

TcpIpIcmpTtl: EcucIntegerParamDef

TcpIpIcmpMsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIcmpEchoReplyEnabled: EcucBooleanParamDef defaultValue = false

**Figure 10.14: TcpIpIcmpConfig**

**Description** Specifies the configuration parameters of the ICMP (Internet Control Message

**Description** Enables or disables transmission of ICMP echo reply message in case of a ICMP echo

<span id="page-146-2"></span>5

147 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-146-4"></span>Protocol) sub-module.

reception.

+parameter

+subContainer

+parameter

4

**Link time** –

**Post-build time** –

[TcpIpIcmpMsgHandler](#page-147-1) 0..1 This container is a subcontainer of TcpIpIcmpConfig and

**Description** This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration parameters for the ICMP message handler.

**Description** This parameter defines the name of the ICMP message handler function <Up\_Icmp

5

148 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

MsgHandler>.

<span id="page-147-1"></span>handler.

**Description** Default Time-to-live value of outgoing ICMP packets.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

specifies the configuration parameters for the ICMP message

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIcmpTtl **Parent Container** [TcpIpIcmpConfig](#page-146-4)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-147-0"></span>**10.2.22 TcpIpIcmpMsgHandler**

**SWS Item [ECUC\_TcpIp\_00056] Container Name** TcpIpIcmpMsgHandler **Parent Container** [TcpIpIcmpConfig](#page-146-4)

**SWS Item [ECUC\_TcpIp\_00057] Parameter Name** TcpIpIcmpMsgHandlerName **Parent Container** [TcpIpIcmpMsgHandler](#page-147-1)

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_TcpIp\_00055]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

VARIANT-POST-BUILD

TcpIpIpFragmentationRxEnabled: EcucBooleanParamDef defaultValue = false

> TcpIpIpNumFragments: EcucIntegerParamDef

TcpIpIpReassTimeout: EcucFloatParamDef

TcpIpIpNumReassDgrams: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 3 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-148-1"></span>This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

that are fragmented according to IETF RFC 815 (IP Datagram Reassembly Algorithms).

+parameter

**Figure 10.15: TcpIpIpFragmentationConfig**

**Description** Specifies the configuration parameters of IPv4 packet fragmentation/reassembly.

**Description** Enables (TRUE) or disables (FALSE) support for reassembling of incoming datagrams

5

149 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

required for different IPv4 instances.

+parameter

+parameter

+parameter

4

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-148-0"></span>**10.2.23 TcpIpIpFragmentationConfig**

**SWS Item [ECUC\_TcpIp\_00108] Container Name** TcpIpIpFragmentationConfig

**SWS Item [ECUC\_TcpIp\_00077]**

**Parameter Name** TcpIpIpFragmentationRxEnabled **Parent Container** [TcpIpIpFragmentationConfig](#page-148-1)

**Parent Container** [TcpIpIpV4Config](#page-142-1)

**Configuration Parameters**

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

**Link time** –

**Post-build time** –

**Description** Specifies the maximum number of IP fragments per datagram. Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is TRUE.

dependency: TcpIpIpFragmentationRxEnabled

**Description** Specifies the maximum number of fragmented IP datagrams that can be reassembled

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

in parallel. Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

150 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 3 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**SWS Item [ECUC\_TcpIp\_00080] Parameter Name** TcpIpIpNumReassDgrams **Parent Container** [TcpIpIpFragmentationConfig](#page-148-1)

**Type** EcucIntegerParamDef

TRUE.

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00078] Parameter Name** TcpIpIpNumFragments **Parent Container** [TcpIpIpFragmentationConfig](#page-148-1)

**Type** EcucIntegerParamDef

TcpIpIpV6ConfigExtHeaderFilterEntry: EcucIntegerParamDef

> min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

4

dependency: TcpIpIpFragmentationRxEnabled

**Description** Specifies the timeout in [s] after which an incomplete datagram gets discarded. Note:

dependency: TcpIpIpFragmentationRxEnabled

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpIpV6ConfigExtHeaderFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.16: TcpIpV6Config**

151 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

this parameter is only relevant if TcpIpIpFragmentationRxEnabled is TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

TcpIpIpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Range** [0 .. INF] **Default value** 60 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00079] Parameter Name** TcpIpIpReassTimeout **Parent Container** [TcpIpIpFragmentationConfig](#page-148-1)

**Type** EcucFloatParamDef

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

Control Message Protocol for IPv6) sub-module.

extension headers, i.e. frames containing IPv6 extension headers not listed here shall be silently dropped.

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

<span id="page-151-0"></span>**10.2.24 TcpIpIpV6Config**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00168] Container Name** TcpIpIpV6Config **Parent Container** [TcpIpIpConfig](#page-141-1)

**Description** Specifies the configuration parameters of the IPv6 (Internet Protocol version 6)

[TcpIpDhcpV6Config](#page-152-1) 0..\* Specifies the configuration parameters of the DHCPv6.

[TcpIpIcmpV6Config](#page-155-1) 1 Specifies the configuration parameters of the ICMPv6 (Internet

[TcpIpIpV6ConfigExtHeaderFilter](#page-158-1) 0..\* This container describes the white list for the filtering of IPv6

[TcpIpIpV6FragmentationConfig](#page-159-1) 0..\* Specifies the configuration parameters of IPv6 packet

[TcpIpNdpConfig](#page-163-1) 0..\* Specifies the configuration parameters of the Neighbor

152 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

different IPv6 instances.

fragmentation/reassembly.

different IPv6 instances.

different IPv6 instances.

Discovery Protocol for IPv6

<span id="page-151-1"></span>sub-module.

**Container Name Multiplicity Scope / Dependency**

TcpIpDhcpV6CnfDelayMax: EcucFloatParamDef min = 0 max = 100 defaultValue = 1 TcpIpDhcpV6CnfDelayMin: EcucFloatParamDef min = 0 max = 100 defaultValue = 0 TcpIpDhcpV6InfDelayMax: EcucFloatParamDef min = 0 max = 100 defaultValue = 1

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.17: TcpIpDhcpV6Config**

+parameter

TcpIpDhcpV6InfDelayMin: EcucFloatParamDef min = 0 max = 100 defaultValue = 0

TcpIpDhcpV6SolDelayMax: EcucFloatParamDef min = 0 max = 100 defaultValue = 1

TcpIpDhcpV6SolDelayMin: EcucFloatParamDef min = 0 max = 100 defaultValue = 0

<span id="page-152-1"></span>This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

than the previous minimum delay value a random delay will be chosen from the interval.

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-152-0"></span>**10.2.25 TcpIpDhcpV6Config**

**Configuration Parameters**

**Multiplicity** 1

**Range** [0 .. 100] **Default value** 1

**SWS Item [ECUC\_TcpIp\_00110] Container Name** TcpIpDhcpV6Config **Parent Container** [TcpIpIpV6Config](#page-151-1)

**SWS Item [ECUC\_TcpIp\_00116] Parameter Name** TcpIpDhcpV6CnfDelayMax **Parent Container** [TcpIpDhcpV6Config](#page-152-1)

**Type** EcucFloatParamDef

**Description** Specifies the configuration parameters of the DHCPv6.

required for different IPv6 instances.

**Description** Maximum delay (s) before sending the first Confirm message. If this value is bigger

5

153 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maximum delay (s) before sending the first Information Request message. If this value

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Minimum delay (s) before the first Information Request message will be sent.

**Link time** –

5

154 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

is bigger than the previous minimum delay value a random delay will be chosen from

**Description** Minimum delay (s) before the first Confirm message will be sent.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** [0 .. 100] **Default value** 0 **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00119] Parameter Name** TcpIpDhcpV6InfDelayMin **Parent Container** [TcpIpDhcpV6Config](#page-152-1)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_TcpIp\_00118] Parameter Name** TcpIpDhcpV6InfDelayMax **Parent Container** [TcpIpDhcpV6Config](#page-152-1)

**Type** EcucFloatParamDef

the interval.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00117] Parameter Name** TcpIpDhcpV6CnfDelayMin **Parent Container** [TcpIpDhcpV6Config](#page-152-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

4

**Description** Maximum delay (s) before sending the first Solicit message. If this value is bigger than

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

155 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Minimum delay (s) before the first Solicit message will be sent.

the previous minimum delay value a random delay will be chosen from the interval.

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. 100] **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00121] Parameter Name** TcpIpDhcpV6SolDelayMin **Parent Container** [TcpIpDhcpV6Config](#page-152-1)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_TcpIp\_00120] Parameter Name** TcpIpDhcpV6SolDelayMax **Parent Container** [TcpIpDhcpV6Config](#page-152-1)

**Type** EcucFloatParamDef

TcpIpIcmpV6EchoReplyAvoidFragmentation: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

TcpIpIcmpV6MsgHandlerName: EcucFunctionNameDef

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-155-0"></span>**10.2.26 TcpIpIcmpV6Config**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00113] Container Name** TcpIpIcmpV6Config **Parent Container** [TcpIpIpV6Config](#page-151-1)

**SWS Item [ECUC\_TcpIp\_00212]**

**Parent Container** [TcpIpIcmpV6Config](#page-155-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIcmpV6EchoReplyAvoidFragmentation

TcpIpIcmpV6EchoReplyEnabled: EcucBooleanParamDef defaultValue = false

TcpIpIcmpV6MsgParameterProblemEnabled: EcucBooleanParamDef

TcpIpIcmpV6MsgDestinationUnreachableEnabled: EcucBooleanParamDef

defaultValue = true

min = 1 max = 255

+subContainer

+parameter

+parameter

+parameter

+parameter

TcpIpIcmpV6HopLimit: EcucIntegerParamDef

TcpIpIcmpV6MsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.18: TcpIpIcmpV6Config**

**Description** Specifies the configuration parameters of the ICMPv6 (Internet Control Message

**Description** If enabled, the stack will respond only to incoming ICMPv6 Echo Requests (Pings) that

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

156 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

fit the MTU of the respective interface, i.e. can be transmitted without IPv6 fragmentation. Only relevant if TcpIpIcmpV6EchoReplyEnabled is enabled.

<span id="page-155-1"></span>Protocol for IPv6) sub-module.

<span id="page-156-0"></span>4

dependency: TcpIpIcmpV6EchoReplyEnabled

**Description** If enabled, the stack will respond to incoming ICMPv6 Echo Requests (Pings).

**Link time** –

**Post-build time** –

**Description** Default Hop-Limit value of outgoing ICMPv6 packets.

**Parameter Name** TcpIpIcmpV6MsgDestinationUnreachableEnabled

**Description** Dis/Enables transmission of Destination Unreachable Messages

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

157 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00153]**

**Parent Container** [TcpIpIcmpV6Config](#page-155-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00151]**

**Parent Container** [TcpIpIcmpV6Config](#page-155-1)

**Parameter Name** TcpIpIcmpV6MsgParameterProblemEnabled

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00149]**

**Parent Container** [TcpIpIcmpV6Config](#page-155-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00152] Parameter Name** TcpIpIcmpV6HopLimit **Parent Container** [TcpIpIcmpV6Config](#page-155-1)

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIcmpV6EchoReplyEnabled

4 **Description** If enabled an ICMPv6 parameter problem message will be sent if a received packet has

**Pre-compile time** X All Variants

[RFC8200 4. IPv6 Extension Headers]

**Link time** –

**Post-build time** –

[TcpIpIcmpV6MsgHandler](#page-157-1) 0..1 This container is a subcontainer of TcpIpIcmpConfig and

**Description** This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration parameters for the ICMPv6 message handler.

**Description** This parameter defines the name of the ICMP message handler function <Up\_Icmp

**Post-build time** –

158 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-157-1"></span>handler.

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-157-0"></span>**10.2.27 TcpIpIcmpV6MsgHandler**

**SWS Item [ECUC\_TcpIp\_00154] Container Name** TcpIpIcmpV6MsgHandler **Parent Container** [TcpIpIcmpV6Config](#page-155-1)

**SWS Item [ECUC\_TcpIp\_00156]**

**Type** EcucFunctionNameDef

**Parameter Name** TcpIpIcmpV6MsgHandlerName **Parent Container** [TcpIpIcmpV6MsgHandler](#page-157-1)

MsgHandler>.

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

been dropped due to unknown options or headers that are found in the packet.

specifies the configuration parameters for the ICMPv6 message

<span id="page-158-0"></span>**10.2.28 TcpIpIpV6ConfigExtHeaderFilter**

**SWS Item [ECUC\_TcpIp\_00198]**

**SWS Item [ECUC\_TcpIp\_00199]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpV6ConfigExtHeaderFilterEntry **Parent Container** [TcpIpIpV6ConfigExtHeaderFilter](#page-158-1)

**Description** IPv6 Extension Header type allowed by this filter.

**Parent Container** [TcpIpIpV6Config](#page-151-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1..\*

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Container Name** TcpIpIpV6ConfigExtHeaderFilter

**Description** This container describes the white list for the filtering of IPv6 extension headers, i.e.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

159 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-158-2"></span><span id="page-158-1"></span>frames containing IPv6 extension headers not listed here shall be silently dropped.

TcpIpIpV6ReassemblyTimeout: EcucFloatParamDef min = 0.001 max = 100 defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6ReassemblySegmentCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferSize: EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferCount: EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferSize: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 255

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 defaultValue = 5 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.19: TcpIpIpV6FragmentationConfig**

**Description** Specifies the configuration parameters of IPv6 packet fragmentation/reassembly.

5

160 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

required for different IPv6 instances.

+parameter

min = 1 max = 1000 defaultValue = 2 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-159-1"></span>This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-159-0"></span>**10.2.29 TcpIpIpV6FragmentationConfig**

**SWS Item [ECUC\_TcpIp\_00114]**

**SWS Item [ECUC\_TcpIp\_00157]**

**Parameter Name** TcpIpIpV6ReassemblyBufferCount **Parent Container** [TcpIpIpV6FragmentationConfig](#page-159-1)

**Parent Container** [TcpIpIpV6Config](#page-151-1)

**Configuration Parameters**

**Container Name** TcpIpIpV6FragmentationConfig

4 **Description** Number of buffers that can be used for fragment reassembly. In case of a reassembly

A value of 0 disables fragment reassembly.

MTU (i.e., down to 1280 octets)."

**Link time** –

**Post-build time** –

MTU (i.e., down to 1280 octets)."

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the maximum number of consecutive data segments that can be managed in

5

161 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** [RFC8200 5. Packet Size Issues] "A node must be able to accept a fragmented packet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

that, after reassembly, is as large as 1500 octets. A node is permitted to accept fragmented packets that reassemble to more than 1500 octets."the measured path

each reassembly buffer. If all fragments are received in order, only one segment will be

To deal with fragments received out of order this value should be configured bigger

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Range** 0 .. 255 **Default value** 255 **Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** 1500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_TcpIp\_00158]**

**Type** EcucIntegerParamDef

**Range** 1500 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_TcpIp\_00160]**

**Parameter Name** TcpIpIpV6ReassemblySegmentCount **Parent Container** [TcpIpIpV6FragmentationConfig](#page-159-1)

needed.

than 1.

**Parameter Name** TcpIpIpV6ReassemblyBufferSize **Parent Container** [TcpIpIpV6FragmentationConfig](#page-159-1)

specified "Fragment Reassembly Timeout" has been exceeded.

**Pre-compile time** X All Variants

error or if not all fragments are received in time this buffer will be blocked until the

[RFC8200 5. Packet Size Issues] "In order to send a packet larger than a path's MTU, a node may use the IPv6 Fragment header to fragment the packet at the source and have it reassembled at the destination(s). However, the use of such fragmentation is discouraged in any application that is able to adjust its packets to fit the measured path

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

split-up the packet into fragments. see "Enable Fragment Reassembly"

**Link time** –

5

162 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Description** These buffers will be used if the IpV6 receives packets from the upper layer that do not fit into the MTU and thus must be fragmented. A value of 0 disables tx fragmentation.

If the upper layer transmits packets that do not fit into the link or path MTU, the IpV6 will

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** [RFC8200 4.5 Fragment Header] Default: 60 seconds

**Type** EcucIntegerParamDef

**Range** 1 .. 255 **Default value** 5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 60 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 1000 **Default value** 2 **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00161]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpV6TxFragmentBufferCount **Parent Container** [TcpIpIpV6FragmentationConfig](#page-159-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00159] Parameter Name** TcpIpIpV6ReassemblyTimeout **Parent Container** [TcpIpIpV6FragmentationConfig](#page-159-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 100]

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TcpIpNdpSlaacConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpNdpArNudConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpNdpPrefixRouterDiscoveryConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

+subContainer

+subContainer

+subContainer

**Figure 10.20: TcpIpNdpConfig**

163 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 1500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_TcpIp\_00162]**

**Type** EcucIntegerParamDef

**Range** 1500 .. 65535

**Scope / Dependency** scope: local

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Parameter Name** TcpIpIpV6TxFragmentBufferSize **Parent Container** [TcpIpIpV6FragmentationConfig](#page-159-1) **Description** Size of each fragment tx buffer in bytes

<span id="page-163-0"></span>**10.2.30 TcpIpNdpConfig**

**Configuration Parameters**

[TcpIpNdpPrefixRouterDiscovery](#page-171-1)

**Included Containers**

[Config](#page-171-1)

**SWS Item [ECUC\_TcpIp\_00112] Container Name** TcpIpNdpConfig **Parent Container** [TcpIpIpV6Config](#page-151-1)

**Description** Specifies the configuration parameters of the Neighbor Discovery Protocol for IPv6

required for different IPv6 instances.

[TcpIpNdpArNudConfig](#page-165-1) 0..1 Specifies the configuration parameters for NDP Address

[TcpIpNdpSlaacConfig](#page-176-1) 0..1 Specifies the configuration parameters for StateLess Address

164 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Container Name Multiplicity Scope / Dependency**

<span id="page-163-1"></span>This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

Resolution and Neighbor Unreachability Detection.

0..1 Specifies the configuration parameters for NDP Prefix and

Router Discovery.

AutoConfiguration.

TcpIpNdpMaxNeighborCacheSize: EcucIntegerParamDef

TcpIpNdpDefaultReachableTime: EcucFloatParamDef

TcpIpNdpDefaultRetransTimer: EcucFloatParamDef

TcpIpNdpNumUnicastSolicitations: EcucIntegerParamDef

TcpIpNdpDefensiveProcessing: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpNdpNumMulticastSolicitations: EcucIntegerParamDef

TcpIpNdpDelayFirstProbeTime: EcucFloatParamDef

TcpIpNdpMinRandomFactor: EcucIntegerParamDef

TcpIpNdpMaxRandomFactor: EcucIntegerParamDef

TcpIpNdpNeighborUnreachabilityDetectionEnabled: EcucBooleanParamDef

TcpIpNdpRandomReachableTimeEnabled: EcucBooleanParamDef

TcpIpNdpPacketQueueEnabled: EcucBooleanParamDef

min = 1 max = 254 defaultValue = 5

min = 0 max = 120 defaultValue = 30

min = 0 max = 60 defaultValue = 1

min = 0 max = 255 defaultValue = 3

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 defaultValue = 3

min = 0 max = 60 defaultValue = 5

min = 0 max = 100 defaultValue = 5

min = 0 max = 100 defaultValue = 15

+parameter

+parameter

+parameter

+parameter

**Figure 10.21: TcpIpNdpArNudConfig**

165 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

+parameter

+parameter

defaultValue = true

defaultValue = true

defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpNdpArNudConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-165-0"></span>**10.2.31 TcpIpNdpArNudConfig**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 120] **Default value** 30 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 60] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00165] Parameter Name** TcpIpNdpDefaultRetransTimer **Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_TcpIp\_00123] Container Name** TcpIpNdpArNudConfig **Parent Container** [TcpIpNdpConfig](#page-163-1)

**SWS Item [ECUC\_TcpIp\_00130]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucFloatParamDef

**Parameter Name** TcpIpNdpDefaultReachableTime

**Description** Specifies the configuration parameters for NDP Address Resolution and Neighbor

**Description** Configuration of the ReachableTime (s) specified in [RFC4861 6.3.2. Host Variables].

Default: REACHABLE\_TIME = 30 seconds

**Link time** –

**Post-build time** –

**Description** Configures the default value (s) for the RetransTimer variable specified in [RFC4861

based on received Router Advertisements. Default: RETRANS\_TIMER = 1 second

**Link time** –

**Post-build time** –

166 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

6.3.2. Host Variables].

reconfigured based on received Router Advertisements.

**Pre-compile time** X All Variants

"The time a neighbor is considered reachable after receiving a reachability

If "TcpIpNdpDynamicReachableTimeEnabled" is checked, this value may be

"The time between retransmissions of Neighbor Solicitation messages to a neighbor when resolving the address or when probing the reachability of a neighbor."

If "TcpIpNdpDynamicRetransTimeEnabled" is checked, this value may be reconfigured

<span id="page-165-1"></span>Unreachability Detection.

confirmation."

**SWS Item [ECUC\_TcpIp\_00201]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00133]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucFloatParamDef

**Parameter Name** TcpIpNdpDelayFirstProbeTime

**Description** Delay before sending the first NUD probe in (s).

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 60] **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 254 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00129]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpMaxNeighborCacheSize

**Description** Maximum number of entries in the neighbor cache.

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpDefensiveProcessing

**Description** If enabled the NDP shall only process Neighbor Advertisements which are received in

[RFC4861 7.2.5. Receipt of Neighbor Advertisements]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[RFC4861 7.3.3. Node Behavior]

**Link time** –

<span id="page-166-2"></span>**Post-build time** –

<span id="page-166-1"></span>[RFC4861 5.1. Conceptual Data Structures]

**Link time** –

**Post-build time** –

167 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Default: DELAY\_FIRST\_PROBE\_TIME = 5 seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-166-0"></span>reaction to a previously transmitted Neighbor Solicitation as well as skipping updates to the Neighbor Cache based on received Neighbor Solicitations. If disabled all Neighbor Advertisements and Solicitations shall be processed as specified in RFC4861.

**SWS Item [ECUC\_TcpIp\_00135] Parameter Name** TcpIpNdpMaxRandomFactor **Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** 15 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00136]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00134] Parameter Name** TcpIpNdpMinRandomFactor **Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucIntegerParamDef

**Description** Maximum random factor used for randomization

**Description** Minimum random factor used for randomization

**Parameter Name** TcpIpNdpNeighborUnreachabilityDetectionEnabled

[RFC4861 10. Protocol Constants]

**Link time** –

**Post-build time** –

[RFC4861 10. Protocol Constants]

Default: 5 (MIN\_RANDOM\_FACTOR = 0.5)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

168 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Neighbor Unreachability Detection is used to remove unused entries from the neighbor

**Pre-compile time** X All Variants

cache. This feature is a basic feature of NDP and should be turned on.

**Pre-compile time** X All Variants

Default: 15 (MAX\_RANDOM\_FACTOR = 1.5)

**Pre-compile time** X All Variants

**SWS Item [ECUC\_TcpIp\_00132]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00171]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpPacketQueueEnabled

**SWS Item [ECUC\_TcpIp\_00131]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpNumUnicastSolicitations

**Parameter Name** TcpIpNdpNumMulticastSolicitations

resolution.

**Description** Maximum number of multicast solicitations that will be sent when performing address

[RFC4861 7.2.2. Sending Neighbor Solicitations] Default: MAX\_MULTICAST\_SOLICIT = 3

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) support of a NDP Packet Queue according to

**Link time** –

**Post-build time** –

169 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-168-0"></span>IETF RFC 4861, section 7.2.2.

**Link time** –

**Post-build time** –

**Description** Maximum number of unicast solicitations that will be sent when performig Neighbor

Unreachability Detection. [RFC4861 7.3.3. Node Behavior] Default: MAX\_UNICAST\_SOLICIT = 3

**SWS Item [ECUC\_TcpIp\_00137]**

**Parent Container** [TcpIpNdpArNudConfig](#page-165-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Parameter Name** TcpIpNdpRandomReachableTimeEnabled

**Description** If enabled the value of ReachableTime will be multiplied with a random value between

nodes from transmitting at exactly the same time [RFC4861 6.3.2. Host Variables / ReachableTime]

**Link time** –

**Post-build time** –

170 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

MIN\_RANDOM\_FACTOR and MAX\_RANDOM\_FACTOR in order to prevent multiple

TcpIpNdpDestinationCacheSize: EcucIntegerParamDef

EcucIntegerParamDef

TcpIpNdpMaxRtrSolicitations: EcucIntegerParamDef

EcucFloatParamDef

TcpIpNdpDynamicReachableTimeEnabled: EcucBooleanParamDef

> TcpIpNdpDynamicMtuEnabled: EcucBooleanParamDef

defaultValue = true

defaultValue = false

TcpIpNdpPrefixList: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpNdpPrefixListEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.22: TcpIpNdpPrefixRouterDiscoveryConfig**

171 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

defaultValue = 5 TcpIpNdpPrefixListSize:

+parameter

TcpIpNdpDefaultRouterListSize: defaultValue = 5

+parameter

TcpIpNdpRtrSolicitationInterval: defaultValue = 1

+parameter

+parameter

+parameter

min = 1 max = 254

min = 2 max = 254 defaultValue = 2

min = 0 max = 255 defaultValue = 3

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

min = 0.001 max = 60 defaultValue = 4

TcpIpNdpPrefixRouterDiscoveryConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

EcucIntegerParamDef

TcpIpNdpRndRtrSolicitationDelayEnabled: EcucBooleanParamDef

TcpIpNdpMaxRtrSolicitationDelay: EcucFloatParamDef

TcpIpNdpDynamicRetransTimeEnabled: EcucBooleanParamDef defaultValue = true

TcpIpNdpDynamicHopLimitEnabled: EcucBooleanParamDef

TcpIpNdpPrefixListEntryPrefixLength: EcucIntegerParamDef

TcpIpNdpPrefixListEntryPrefixAddress: EcucStringParamDef

min = 0 max = 128

+parameter

+parameter

defaultValue = true

min = 1 max = 254

defaultValue = true

min = 0.001 max = 60

<span id="page-171-0"></span>**10.2.32 TcpIpNdpPrefixRouterDiscoveryConfig**

**Container Name** TcpIpNdpPrefixRouterDiscoveryConfig

**Description** Specifies the configuration parameters for NDP Prefix and Router Discovery.

<span id="page-171-1"></span>[RFC4861 5.1. Conceptual Data Structures]

**Link time** –

**Post-build time** –

[RFC4861 5.1. Conceptual Data Structures]

**Link time** –

**Post-build time** –

**Description** If enabled the default hop limit may be reconfigured based on received Router

5

172 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

[RFC4861 6.3.4. Processing Received Router Advertisements]

**SWS Item [ECUC\_TcpIp\_00124]**

**SWS Item [ECUC\_TcpIp\_00139]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpDefaultRouterListSize **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1) **Description** Maximum number of default router entries.

**Parent Container** [TcpIpNdpConfig](#page-163-1)

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 254 **Default value** 2 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 254 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true

**SWS Item [ECUC\_TcpIp\_00147]**

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpDynamicHopLimitEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

Advertisements.

**SWS Item [ECUC\_TcpIp\_00138]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpDestinationCacheSize **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

**Description** Maximum number of entries in the destination cache.

4

**Link time** –

**Post-build time** –

**Description** Allow dynamic reconfiguration of link MTU via Router Advertisements.

**Link time** –

**Post-build time** –

**Description** If enabled the default Reachable Time value may be reconfigured based on received

**Link time** –

**Post-build time** –

**Description** If enabled the default Retransmit Timer value may be reconfigured based on received

5

173 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[RFC4861 6.3.4. Processing Received Router Advertisements]

[RFC4861 6.3.4. Processing Received Router Advertisements]

**Pre-compile time** X All Variants

[RFC4861 4.6.4. MTU]

Router Advertisements.

Router Advertisements.

Default: Enabled

Default: Enabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00148] Parameter Name** TcpIpNdpDynamicMtuEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00146]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00145]**

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpDynamicRetransTimeEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

**Parameter Name** TcpIpNdpDynamicReachableTimeEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** Maximum delay before the first Router Solicitation will be sent after interface

**Link time** –

**Post-build time** –

**Description** Maximum number of Router Solicitations that will be sent before the first Router Advertisement has been received.

[RFC4861 6.3.7. Sending Router Solicitations]

**Link time** –

**Post-build time** –

[RFC4861 5.1. Conceptual Data Structures]

5

174 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Default: MAX\_RTR\_SOLICITATIONS = 3 transmissions

**Pre-compile time** X All Variants

[RFC4861 6.3.7. Sending Router Solicitations]

Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

**Pre-compile time** X All Variants

0 = No Router Solicitations will be sent. This has no impact on handling Router

initialization in (s).

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_TcpIp\_00140] Parameter Name** TcpIpNdpPrefixListSize

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

**Description** Maximum number of entries in the on-link prefix list.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00142] Parameter Name** TcpIpNdpMaxRtrSolicitations

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

Advertisements.

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00143]**

**Type** EcucFloatParamDef **Range** [0.001 .. 60]

**Parameter Name** TcpIpNdpMaxRtrSolicitationDelay **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Description** If enabled the first router solicitation will be delayed randomly from [0...MAX\_RTR\_

**Link time** –

**Post-build time** –

[RFC4861 6.3.7. Sending Router Solicitations]

**Link time** –

**Post-build time** –

[TcpIpNdpPrefixList](#page-175-2) 0..1 Specifies a list of prefixes to be treated as "on-link" according to

175 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IETF RFC 4861 Section 5.1.

Default: RTR\_SOLICITATION\_INTERVAL = 4 seconds

**Pre-compile time** X All Variants

MAX\_RTR\_SOLICITATION\_DELAY milliseconds. [RFC4861 6.3.7. Sending Router Solicitations]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

SOLICITATION\_DELAY]. Otherwise the first router solicitation will be sent after exactly

**Type** EcucIntegerParamDef

**Range** 1 .. 254 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 4 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00141]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00144]**

**Type** EcucFloatParamDef **Range** [0.001 .. 60]

**Parameter Name** TcpIpNdpRtrSolicitationInterval **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

**Parameter Name** TcpIpNdpRndRtrSolicitationDelayEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

Default: Enabled

**Description** Interval between consecutive Router Solicitations in (s).

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

<span id="page-175-0"></span>**10.2.33 TcpIpNdpPrefixList**

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Range** 0 .. 128 **Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00205] Container Name** TcpIpNdpPrefixList

<span id="page-175-1"></span>**10.2.34 TcpIpNdpPrefixListEntry**

**SWS Item [ECUC\_TcpIp\_00206] Container Name** TcpIpNdpPrefixListEntry **Parent Container** [TcpIpNdpPrefixList](#page-175-2)

**SWS Item [ECUC\_TcpIp\_00208]**

**Parent Container** [TcpIpNdpPrefixListEntry](#page-175-3)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00207]**

**Parent Container** [TcpIpNdpPrefixListEntry](#page-175-3)

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpPrefixListEntryPrefixLength

**Description** The number of leading bits in the Prefix that are valid.

**Description** Single entry in the prefix list.

**Parameter Name** TcpIpNdpPrefixListEntryPrefixAddress

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-171-1)

<span id="page-175-3"></span><span id="page-175-2"></span>Section 5.1.

**Container Name Multiplicity Scope / Dependency** [TcpIpNdpPrefixListEntry](#page-175-3) 1..\* Single entry in the prefix list.

**Description** Specifies a list of prefixes to be treated as "on-link" according to IETF RFC 4861

**Description** The prefix of an IP address. This prefix can be used for on-link determination.

**Link time** –

**Post-build time** –

5

176 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-176-0"></span>**10.2.35 TcpIpNdpSlaacConfig**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 254 **Default value** 1 **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00122] Container Name** TcpIpNdpSlaacConfig **Parent Container** [TcpIpNdpConfig](#page-163-1)

**SWS Item [ECUC\_TcpIp\_00128]**

**Parent Container** [TcpIpNdpSlaacConfig](#page-176-1)

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpSlaacDadNumberOfTransmissions

TcpIpNdpSlaacConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Pre-compile time** X All Variants

TcpIpNdpSlaacDadRetransmissionDelay: EcucFloatParamDef

TcpIpNdpSlaacOptimisticDadEnabled: EcucBooleanParamDef defaultValue = false

TcpIpNdpSlaacDelayEnabled: EcucBooleanParamDef defaultValue = false

TcpIpNdpSlaacDadNumberOfTransmissions: EcucIntegerParamDef

min = 0 max = 10 defaultValue = 1

+parameter

+parameter

<span id="page-176-1"></span>**Figure 10.23: TcpIpNdpSlaacConfig**

**Description** Specifies the configuration parameters for StateLess Address AutoConfiguration.

**Description** Number of Neighbor Solicitations that have to be unanswered in order to set an

[RFC4861 5.1. Node Configuration Variables] Default: DupAddrDetectTransmits = 1 Setting this value to 0 turns off DAD.

5

177 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

autoconfigurated address to PREFERRED (usable) state.

+parameter

+parameter

min = 0 max = 254 defaultValue = 1

4

**Link time** –

**Post-build time** –

**Description** Sets the maximum value for the address configuration delay (s).

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 10] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00125] Parameter Name** TcpIpNdpSlaacDelayEnabled **Parent Container** [TcpIpNdpSlaacConfig](#page-176-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00126]**

**Parent Container** [TcpIpNdpSlaacConfig](#page-176-1)

**Parameter Name** TcpIpNdpSlaacOptimisticDadEnabled

**SWS Item [ECUC\_TcpIp\_00127]**

**Parent Container** [TcpIpNdpSlaacConfig](#page-176-1)

**Type** EcucFloatParamDef

**Parameter Name** TcpIpNdpSlaacDadRetransmissionDelay

**Pre-compile time** X All Variants

should be the same as MAX\_RTR\_SOLICITATION\_DELAY. Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** If enabled transmission of the first DAD Neighbor Solicitation will be delayed by a random value from [0...MAX\_DAD\_DELAY].

Default: True

According to [RFC4861 5.4.2. Sending Neighbor Solicitation Messages] this value

"This serves to alleviate congestion when many nodes start up on the link at the same time, such as after a power failure, and may help to avoid race conditions when more

"The delay will avoid similar congestion when multiple nodes are going to configure

than one node is trying to solicit for the same address at the same time."

addresses by receiving the same single multicast router advertisement."

[RFC4861 5.4.2. Sending Neighbor Solicitation Messages]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enable Optimistic Duplicate Address Detection (DAD) according to RFC4429.

5

178 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**Link time** –

**Post-build time** –

179 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

TCPIP\_UNICAST: EcucEnumerationLiteralDef

TCPIP\_MULTICAST: EcucEnumerationLiteralDef

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> TcpIpStaticIpAddress: EcucStringParamDef

TcpIpNetmask: EcucIntegerParamDef

TcpIpDefaultRouter: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpIpV6ConfigExtHeaderFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+destination

TCPIP\_AF\_INET6: EcucEnumerationLiteralDef

TCPIP\_AF\_INET: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpAddrId: EcucIntegerParamDef

TcpIpDomainType: EcucEnumerationParamDef

TcpIpAddressType: EcucEnumerationParamDef

> TcpIpCtrlRef: EcucReferenceDef

TcpIpAddrAssignment: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpStaticIpAddressConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+reference

+subContainer

+parameter

+parameter

TcpIpLocalAddrIPv6ExtHeaderFilterRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

**Figure 10.24: TcpIpLocalAddr**

180 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 0 max = 65535 withAuto = true symbolicNameValue = true AUTOSAR CP R23-11

TCPIP\_ANYCAST: EcucEnumerationLiteralDef

+literal

<span id="page-180-0"></span>**10.2.36 TcpIpLocalAddr**

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpAddrId **Parent Container** [TcpIpLocalAddr](#page-180-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_TcpIp\_00030] Parameter Name** TcpIpDomainType **Parent Container** [TcpIpLocalAddr](#page-180-1) **Description** Address family.

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00029]**

**Description** IP address table identifier assigned by TCP/IP stack.

withAuto = true

**Range** TCPIP\_AF\_INET IPv4 address

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00020] Container Name** TcpIpLocalAddr **Parent Container** [TcpIpConfig](#page-127-1)

**SWS Item [ECUC\_TcpIp\_00031] Parameter Name** TcpIpAddressType **Parent Container** [TcpIpLocalAddr](#page-180-1) **Description** Address type.

**Type** EcucEnumerationParamDef

**Description** Specifies the local IP (Internet Protocol) addresses used for IP communication.

<span id="page-180-1"></span>TCPIP\_ANYCAST Anycast address TCPIP\_MULTICAST Multicast address.

TCPIP\_UNICAST Unicast address

**Pre-compile time** X All Variants

TCPIP\_AF\_INET6 IPv6 address

5

181 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-180-2"></span>**Post-build time** X VARIANT-POST-BUILD

4

**Description** Reference to a TcpIpCtrl specifying the EthIf Controller where the IP address shall be

**Description** Reference to a set of IPv6 Extension Headers which are allowed for this local IPv6

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpCtrlRef **Parent Container** [TcpIpLocalAddr](#page-180-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpLocalAddr](#page-180-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00032]**

**Type** Reference to [TcpIpCtrl](#page-128-1)

**SWS Item [ECUC\_TcpIp\_00200]**

**Parameter Name** TcpIpLocalAddrIPv6ExtHeaderFilterRef

TCPIP\_AF\_INET6.

**Scope / Dependency** dependency: only relevant if TcpIpDomainType = TCPIP\_AF\_INET6

[TcpIpAddrAssignment](#page-182-1) 1..\* This container is a subcontainer of TcpIpLocalAddr and specifies

[TcpIpStaticIpAddressConfig](#page-183-1) 0..1 This container is a subcontainer of TcpIpLocalAddr and specifies

182 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Type** Reference to [TcpIpIpV6ConfigExtHeaderFilter](#page-158-1)

**Container Name Multiplicity Scope / Dependency**

assigned.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-181-1"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-181-0"></span>address. Note: this parameter is only relevant if the related TcpIpDomainType is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

the assignment policy for the IP address.

a static IP address including directly related parameters.

<span id="page-182-0"></span>**10.2.37 TcpIpAddrAssignment**

**Configuration Parameters**

**Range**

**Range**

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00033] Container Name** TcpIpAddrAssignment **Parent Container** [TcpIpLocalAddr](#page-180-1)

**SWS Item [ECUC\_TcpIp\_00186] Parameter Name** TcpIpAssignmentLifetime **Parent Container** [TcpIpAddrAssignment](#page-182-1)

**Type** EcucEnumerationParamDef

**Default value** [TCPIP\\_FORGET](#page-182-3)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00035] Parameter Name** TcpIpAssignmentMethod **Parent Container** [TcpIpAddrAssignment](#page-182-1)

**Description** Method of address assignment

**Type** EcucEnumerationParamDef

**Description** This container is a subcontainer of TcpIpLocalAddr and specifies the assignment policy

If TcpIpAssignmentMethod = TCPIP\_STATIC then TcpIpAssignmentLifetime shall be

<span id="page-182-3"></span>TCPIP\_FORGET After a dynamic IP address has been assigned

TCPIP\_STORE After a dynamic IP address has been assigned

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-182-2"></span>**Post-build time** X VARIANT-POST-BUILD

TCPIP\_DHCP Dynamic Assigned IP Address using DHCP TCPIP\_IPV6\_ROUTER Dynamic Configured IPv6 Address by Router Advertisement

TCPIP\_LINKLOCAL Linklocal IPv4/IPv6 Address Assignment TCPIP\_LINKLOCAL\_DOIP Linklocal IPv4/IPv6 Address Assignment using DoIP Parameters

TCPIP\_STATIC Static Assigned IP Address

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

183 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

just use it for this link-up time.

store the address persistently.

<span id="page-182-1"></span>for the IP address.

**Description** Defines the lifetime of a dynamically fetched IP address.

omitted.

**SWS Item [ECUC\_TcpIp\_00037] Parameter Name** TcpIpAssignmentPriority **Parent Container** [TcpIpAddrAssignment](#page-182-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-183-0"></span>**10.2.38 TcpIpStaticIpAddressConfig**

**Parent Container** [TcpIpLocalAddr](#page-180-1)

**SWS Item [ECUC\_TcpIp\_00034] Container Name** TcpIpStaticIpAddressConfig

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_TcpIp\_00036] Parameter Name** TcpIpAssignmentTrigger **Parent Container** [TcpIpAddrAssignment](#page-182-1)

**Description** Trigger of address assignment.

**Type** EcucEnumerationParamDef

**Description** Priority of assignment (1 is highest). If a new address from an assignment method with

assignment method with a lower priority.

a higher priority is available, it overwrites the IP address previously assigned by an

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-183-2"></span>**Post-build time** X VARIANT-POST-BUILD

TCPIP\_AUTOMATIC Assignment shall be initiated automatically by TCP/IP stack.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-183-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Description** This container is a subcontainer of TcpIpLocalAddr and specifies a static IP address including directly related parameters.

184 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TCPIP\_MANUAL Assignment shall be initiated manually via TcpIp\_

RequestIpAddrAssignment().

**SWS Item [ECUC\_TcpIp\_00040] Parameter Name** TcpIpDefaultRouter

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 128 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** –

**SWS Item [ECUC\_TcpIp\_00038] Parameter Name** TcpIpStaticIpAddress **Parent Container** [TcpIpStaticIpAddressConfig](#page-183-1)

**Type** EcucStringParamDef

**SWS Item [ECUC\_TcpIp\_00039] Parameter Name** TcpIpNetmask

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpStaticIpAddressConfig](#page-183-1)

**Value Configuration Class**

**Parent Container** [TcpIpStaticIpAddressConfig](#page-183-1)

**Description** IP address of default router (gateway)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

of significant bits defining the network number or prefix of an IP address.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Static IP Address. To specify any IP address for a certain EthIfCtrl, "ANY" has to be set as wildcard. See TcpIp\_Bind() for more details.

5

185 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6) that describes the number

**Description** Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation, i.e.

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

min = 2 max = 65535

VARIANT-POST-BUILD

VARIANT-POST-BUILD

+parameter

<span id="page-185-2"></span><span id="page-185-1"></span>memory in the Ecu to store information (e.g. IP Address received via DHCP and shall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+destination

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

**Figure 10.25: TcpIpNvm**

**Description** Configuration of optional usage of Nvm in case the TcpIp module requires non volatile

**Post-build time** –

**Description** Reference to the Nvm block description in the Nvm module configuration.

**Post-build time** –

186 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

TcpIpConfig: EcucParamConfContainerDef

<span id="page-185-0"></span>**10.2.39 TcpIpNvmBlock**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

TcpIpNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**SWS Item [ECUC\_TcpIp\_00184] Container Name** TcpIpNvmBlock **Parent Container** [TcpIpConfig](#page-127-1)

**SWS Item [ECUC\_TcpIp\_00185] Parameter Name** TcpIpNvmBlockDescriptorRef

**Parent Container** [TcpIpNvmBlock](#page-185-2)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

be stored).

**Type** Symbolic name reference to NvMBlockDescriptor

+reference

**Value Configuration Class**

**No Included Containers**

EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-186-0"></span>**10.2.40 TcpIpPhysAddrConfig**

**Parent Container** [TcpIpConfig](#page-127-1)

<span id="page-186-1"></span>**10.2.41 TcpIpPhysAddrChgHandler**

**SWS Item [ECUC\_TcpIp\_00084] Container Name** TcpIpPhysAddrChgHandler **Parent Container** [TcpIpPhysAddrConfig](#page-186-2)

**SWS Item [ECUC\_TcpIp\_00086]**

**Type** EcucFunctionNameDef

**Parameter Name** TcpIpPhysAddrChgHandlerName **Parent Container** [TcpIpPhysAddrChgHandler](#page-186-3)

AddrTableChg.

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00083] Container Name** TcpIpPhysAddrConfig

TcpIpPhysAddrChgHandler: EcucParamConfContainerDef lowerMultiplicity = 0

**Figure 10.26: TcpIpPhysAddrConfig**

[TcpIpPhysAddrChgHandler](#page-186-3) 0..1 This container is a subcontainer of TcpIpPhysAddrConfig and

**Description** This container is a subcontainer of TcpIpPhysAddrConfig and specifies the

**Description** This parameter defines the name of the physical address change function <Up>\_Phys

5

187 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-186-3"></span>change handler.

configuration parameters for physical address change handler.

+subContainer

**Description** Specifies the physical address configuration.

**Container Name Multiplicity Scope / Dependency**

upperMultiplicity = 1 TcpIpPhysAddrChgHandlerName:

+parameter

<span id="page-186-2"></span>specifies the configuration parameters for physical address

CDD: EcucEnumerationLiteralDef

SOAD: EcucEnumerationLiteralDef

+literal

+literal

4

TcpIpSocketOwnerUpperLayerType: EcucEnumerationParamDef

TcpIpSocketOwnerTcpIpEventName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerRxIndicationName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerHeaderFileName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerTxConfirmationName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerTcpAcceptedName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerTcpConnectedName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerCopyTxDataName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpSocketOwnerId: EcucIntegerParamDef

**Figure 10.27: TcpIpSocketOwnerConfig**

188 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpSocketOwnerLocalIpAddrAssignmentChgName: EcucStringParamDef

**Link time** –

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

TcpIpSocketOwner: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Pre-compile time** X All Variants

<span id="page-188-3"></span><span id="page-188-2"></span>and specifies an upper layer of TcpIp that uses the socket API.

<span id="page-188-0"></span>**10.2.42 TcpIpSocketOwnerConfig**

**Parent Container** [TcpIpConfig](#page-127-1)

<span id="page-188-1"></span>**10.2.43 TcpIpSocketOwner**

**SWS Item [ECUC\_TcpIp\_00173] Container Name** TcpIpSocketOwner **Parent Container** [TcpIpSocketOwnerConfig](#page-188-3)

**SWS Item [ECUC\_TcpIp\_00180]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00175]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Parameter Name** TcpIpSocketOwnerHeaderFileName

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** TcpIpSocketOwnerCopyTxDataName

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00172] Container Name** TcpIpSocketOwnerConfig

**Description** Specifies the upper layer modules of TcpIp using the socket API.

[TcpIpSocketOwner](#page-188-2) 1..\* This container is a subcontainer of TcpIpSocketOwnerConfig

**Description** This container is a subcontainer of TcpIpSocketOwnerConfig and specifies an upper layer of TcpIp that uses the socket API.

**Description** This parameter defines the name of the <Up\_CopyTxData> function of the TcpIpSocket

UpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

5

189 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Owner module. The function name shall only be configurable if TcpIpSocketOwner

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Container Name Multiplicity Scope / Dependency**

VARIANT-POST-BUILD

4 **Description** This parameter specifies the name of the header file containing the definition of the Tcp

TcpIpSocketOwnerUpperLayerType is set to CDD.

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines the name of the <Up\_LocalIpAddrAssignmentChg> function of

SocketOwnerUpperLayerType is set to CDD.

**Post-build time** –

5

190 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

the TcpIpSocketOwner module. The function name shall only be configurable if TcpIp

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** TcpIpSocketOwnerLocalIpAddrAssignmentChgName

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00181]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Type** EcucStringParamDef

**Value Configuration Class**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00316] Parameter Name** TcpIpSocketOwnerId **Parent Container** [TcpIpSocketOwner](#page-188-2)

**Description** This value specifies the ID of the socket user.

IpSocketOwner module functions. The header file name shall only be configurable if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

dependency: TcpIpSocketOwnerUpperLayerType

**Description** This parameter defines the name of the <Up\_RxIndication> function of the TcpIpSocket

UpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

**Description** This parameter defines the name of the <Up\_TcpAccepted> function of the TcpIp

OwnerUpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

**Description** This parameter defines the name of the <Up\_TcpConnected> function of the TcpIp

5

191 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

OwnerUpperLayerType is set to CDD.

Owner module. The function name shall only be configurable if TcpIpSocketOwner

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

SocketOwner module. The function name shall only be configurable if TcpIpSocket

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

SocketOwner module. The function name shall only be configurable if TcpIpSocket

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00176]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00178]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00179]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** –

**Parameter Name** TcpIpSocketOwnerTcpConnectedName

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** TcpIpSocketOwnerTcpAcceptedName

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** TcpIpSocketOwnerRxIndicationName

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

dependency: TcpIpSocketOwnerUpperLayerType

**Description** This parameter defines the name of the <Up\_TcpIpEvent> function of the TcpIpSocket

UpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

**Description** This parameter defines the name of the <Up\_TxConfirmation> function of the TcpIp

OwnerUpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-191-0"></span>5

192 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Owner module. The function name shall only be configurable if TcpIpSocketOwner

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

SocketOwner module. The function name shall only be configurable if TcpIpSocket

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00197]**

**Type** EcucFunctionNameDef

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00177]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00174]**

**Parent Container** [TcpIpSocketOwner](#page-188-2)

**Parameter Name** TcpIpSocketOwnerUpperLayerType

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** TcpIpSocketOwnerTxConfirmationName

**Value Configuration Class**

**Parameter Name** TcpIpSocketOwnerTcpIpEventName

**Value Configuration Class**

4

SOAD Socket Adaptor

193 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This parameter specifies the type of the upper layer module.

**Range** CDD Complex Driver

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Type** EcucEnumerationParamDef

TcpIpTcpSlowStartEnabled: EcucBooleanParamDef

TcpIpTcpFastRetransmitEnabled: EcucBooleanParamDef

min = 0

min = 0 max = INF

min = 0.001 max = INF lowerMultiplicity = 0

min = 0 max = INF

min = 1 max = 255

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTcpSynMaxRtx: EcucIntegerParamDef

TcpIpTcpFinWait2Timeout: EcucFloatParamDef

TcpIpTcpRetransmissionTimeout: EcucFloatParamDef

TcpIpTcpKeepAliveInterval: EcucFloatParamDef

TcpIpTcpKeepAliveEnabled: EcucBooleanParamDef defaultValue = false

TcpIpTcpConfigOptionFilterId: EcucIntegerParamDef

TcpIpTcpConfigOptionFilterEntry: EcucIntegerParamDef

TcpIpTcpNagleEnabled: EcucBooleanParamDef

TcpIpTcpCongestionAvoidanceEnabled: EcucBooleanParamDef

> TcpIpTcpFastRecoveryEnabled: EcucBooleanParamDef

TcpIpDelayedAckTimeout: EcucFloatParamDef

EcucFloatParamDef

TcpIpTcpMsl: EcucFloatParamDef

TcpIpTcpKeepAliveProbesMax: EcucIntegerParamDef

TcpIpTcpReceiveWindowMax: EcucIntegerParamDef

> TcpIpTcpKeepAliveTime: EcucFloatParamDef

TcpIpTcpConfigOptionFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.28: TcpIpTcpConfig**

194 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 0 max = INF

min = 0 max = 0.5 defaultValue = 0.5

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

min = 0 max = 65535

min = 0 max = INF defaultValue = 7200

+parameter

+subContainer

TcpIpTcpSynReceivedTimeout: max = 255

+parameter

+parameter

+parameter

+parameter

upperMultiplicity = 1 TcpIpTcpMaxRtx: EcucIntegerParamDef

max = 65535 TcpIpTcpTtl: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-194-0"></span>**10.2.44 TcpIpTcpConfig**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00025] Container Name** TcpIpTcpConfig **Parent Container** [TcpIpConfig](#page-127-1)

**SWS Item [ECUC\_TcpIp\_00318] Parameter Name** TcpIpDelayedAckTimeout

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. 0.5] **Default value** 0.5 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00061]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00063]**

**Type** EcucBooleanParamDef

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Parameter Name** TcpIpTcpFastRecoveryEnabled

RFC 5681.

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** TcpIpTcpCongestionAvoidanceEnabled

**Description** Specifies the configuration parameters of the TCP (Transmission Control Protocol)

**Description** The maximal time an acknowledgment is delayed for transmission in seconds.For

**Description** Enables (TRUE) or disables (FALSE) support of TCP congestion avoidance algorithm

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) support of TCP Fast Recovery according to IETF

5

195 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

according to IETF RFC 5681.

further details, see also IETF RfC 1122 section 4.2.3.2.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-194-1"></span>sub-module.

4

**Description** Enables (TRUE) or disables (FALSE) support of TCP Fast Retransmission according to

**Link time** –

**Post-build time** –

**Description** Timeout in [s] to receive a FIN from the remote node (after this node has initiated

termination request from the remote TCP.

**Description** Enables (TRUE) or disables (FALSE) TCP Keep Alive Probes according to IETF RFC

**Link time** –

**Post-build time** –

196 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

1122 chapter 4.2.3.6

**Pre-compile time** X All Variants

connection termination), i.e. maximum time waiting in FINWAIT-2 for a connection

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00062]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00066] Parameter Name** TcpIpTcpFinWait2Timeout

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucFloatParamDef

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00082] Parameter Name** TcpIpTcpKeepAliveEnabled

**Type** EcucBooleanParamDef

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** TcpIpTcpFastRetransmitEnabled

IETF RFC 5681.

**SWS Item [ECUC\_TcpIp\_00070] Parameter Name** TcpIpTcpKeepAliveInterval

**Description** Specifies the interval in [s] between subsequent keepalive probes.

dependency: TcpIpTcpKeepAliveEnabled

**Description** Maximum number of times that a TCP Keep Alive is retransmitted before the

dependency: TcpIpTcpKeepAliveEnabled

**Description** Specifies the time in [s] between the last data packet sent (simple ACKs are not

connection is closed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

considered data) and the first keepalive probe. Note: Setting this configuration parameter to a value smaller or equal to the value of TcpIpMainFunctionPeriod results

in the transmission of keep alive probes within every MainFunction cycle.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

197 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00071] Parameter Name** TcpIpTcpKeepAliveProbesMax

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00087] Parameter Name** TcpIpTcpKeepAliveTime

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 7200 **Post-Build Variant Value** true

4

<span id="page-197-0"></span>dependency: TcpIpTcpKeepAliveEnabled

**Description** Maximum number of times that a TCP segment is retransmitted before the TCP

connection is closed. This parameter is only valid if TcpIpTcpRetransmissionTimeout is

configured. Note: This parameter also applies for FIN retransmissions.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

RFC 1122 (chapter 4.2.3.4 When to Send Data). If enabled the Nagle's algorithm is activated per default for all TCP sockets, but can be deactivated via TcpIp\_Change

the remote node received the acknowledgment to its connection termination request.)

**Description** Maximum segment lifetime in [s]. (Note: TIME-WAIT = 2 x TcpIpTcpMsl - to ensure that

**Description** Enables (TRUE) or disables (FALSE) support of Nagle's algorithm according to IETF

**Link time** –

**Post-build time** –

5

198 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

Parameter() API.

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_TcpIp\_00069] Parameter Name** TcpIpTcpMaxRtx **Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_TcpIp\_00067]**

**Type** EcucFloatParamDef

**Parameter Name** TcpIpTcpMsl **Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00059] Parameter Name** TcpIpTcpNagleEnabled **Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** dependency: TcpIpTcpRetransmissionTimeout

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-198-1"></span>disabled or set to INF, no TCP segments shall be retransmitted. Value can be overwritten by TcpIp\_ChangeParameter() API for a particular connection.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Timeout in [s] before an unacknowledged TCP segment is sent again. If the timeout is

**Description** Defines if the SACK (selective acknowledgement) mechanism shall be supported

**Link time** –

**Post-build time** –

199 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-198-0"></span>according to IETF RFC 2018. **Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00073] Parameter Name** TcpIpTcpReceiveWindowMax

**Type** EcucIntegerParamDef

**Description** Default value of maximum receive window in bytes.

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00068]**

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00327] Parameter Name** TcpIpTcpSackEnabled **Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Parameter Name** TcpIpTcpRetransmissionTimeout

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00060] Parameter Name** TcpIpTcpSlowStartEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00064] Parameter Name** TcpIpTcpSynMaxRtx **Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucIntegerParamDef

**Description** Enables (TRUE) or disables (FALSE) support of TCP slow start algorithm according to

**Link time** –

**Post-build time** –

**Description** Maximum number of times that a TCP SYN is retransmitted. Note: SYN will be retried

TcpRetransmissionTimeout has been expired.

**Description** Timeout in [s] to complete a remotely initiated TCP connection establishment, i.e.

200 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

after TcpIpTcpRetransmissionTimeout. The connection will be dropped if no matching connection request has been received after the last TCP SYN has been sent and TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

maximum time waiting in SYN-RECEIVED for a confirming connection request acknowledgment after having both received and sent a connection request.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

IETF RFC 5681.

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00065] Parameter Name** TcpIpTcpSynReceivedTimeout

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00072]**

**Type** EcucIntegerParamDef

**Description** Default Time-to-live value of outgoing TCP packets.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Defines if the TCP window scale option and mechanism shall be supported according

**Pre-compile time** X All Variants

shall be silently dropped.

options, i.e. segments containing TCP options not listed here

<span id="page-200-0"></span>to IETF RFC 7323, chapter 2. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[TcpIpTcpConfigOptionFilter](#page-201-2) 0..\* This container describes the white list for the filtering of TCP

201 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpTcpTtl **Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 14 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00328]**

**Type** EcucBooleanParamDef

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpWindowScaleOptionEnabled

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_TcpIp\_00329] Parameter Name** TcpIpTcpWindowScale **Parent Container** [TcpIpTcpConfig](#page-194-1)

**Type** EcucIntegerParamDef

**Description** Defines the TCP window scale.

<span id="page-200-1"></span>**Tags:** atp.Status=draft

<span id="page-201-0"></span>**10.2.45 TcpIpTcpConfigOptionFilter**

**Parent Container** [TcpIpTcpConfig](#page-194-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00203] Parameter Name** TcpIpTcpConfigOptionFilterId **Parent Container** [TcpIpTcpConfigOptionFilter](#page-201-2)

**Description** Identification of the TCP option filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00202] Container Name** TcpIpTcpConfigOptionFilter

**SWS Item [ECUC\_TcpIp\_00204]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTcpConfigOptionFilterEntry **Parent Container** [TcpIpTcpConfigOptionFilter](#page-201-2)

**Description** TCP option kind allowed by this filter.

**Description** This container describes the white list for the filtering of TCP options, i.e. segments

<span id="page-201-2"></span><span id="page-201-1"></span>containing TCP options not listed here shall be silently dropped.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

202 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpUdpTtl: EcucIntegerParamDef

min = 1 max = 255

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

203 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

**Figure 10.29: TcpIpUdpConfig**

**Description** Specifies the configuration parameters of the UDP (User Datagram Protocol)

<span id="page-202-1"></span>sub-module

**Description** Default Time-to-live value of outgoing UDP packets.

TcpIpUdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-202-0"></span>**10.2.46 TcpIpUdpConfig**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_TcpIp\_00026] Container Name** TcpIpUdpConfig **Parent Container** [TcpIpConfig](#page-127-1)

**SWS Item [ECUC\_TcpIp\_00075]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpUdpTtl **Parent Container** [TcpIpUdpConfig](#page-202-1)

**Multiplicity** 1

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

CsmJobId: EcucIntegerParamDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

+destination

TcpIpTlsCsmRandomGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.30: TcpIpTlsConfig**

**Description** Specifies the configuration parameters of the TLS (Transport Layer Security) sub

**Description** Defines the max. number of TLS connections that can be opened at the same time.

**Link time** –

**Post-build time** –

204 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

TcpIpTlsMaxConnections: EcucIntegerParamDef min = 1 max = 65535

+reference

+subContainer

+subContainer

+subContainer

<span id="page-203-2"></span><span id="page-203-1"></span>module.

+parameter

TcpIpConfig: EcucParamConfContainerDef

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-203-0"></span>**10.2.47 TcpIpTlsConfig**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00219] Container Name** TcpIpTlsConfig **Parent Container** [TcpIpConfig](#page-127-1)

**SWS Item [ECUC\_TcpIp\_00220] Parameter Name** TcpIpTlsMaxConnections

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpTlsConfig](#page-203-2)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

+subContainer

**SWS Item [ECUC\_TcpIp\_00221]**

**Parent Container** [TcpIpTlsConfig](#page-203-2)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-204-0"></span>**10.2.48 TcpIpTlsConnectionGroup**

**Parent Container** [TcpIpTlsConfig](#page-203-2)

**Configuration Parameters**

**No Included Containers**

**SWS Item [ECUC\_TcpIp\_00224] Container Name** TcpIpTlsConnectionGroup

**Parameter Name** TcpIpTlsCsmRandomGenerateJobRef

**Type** Symbolic name reference to CsmJob

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to a CSM job to generate a random value.

<span id="page-204-2"></span>**Pre-compile time** X All Variants

ciphersuites used by TLS.

<span id="page-204-1"></span>can be used at a time.

ConnectionGroup. The intention of a TLS connection group is to share resources among TLS connections collected in a group, because only one connection of a group

belong to a TlsConnectionGroup. The intention of a TLS connection group is to share resources among TLS connections collected in a group, because only one connection of a group

**Link time** –

**Post-build time** –

[TcpIpTlsCiphersuites](#page-212-2) 1 This container provides the information about supported

[TcpIpTlsConnection](#page-206-1) 1..\* This container defines the properties of a TLS connection [TcpIpTlsConnectionGroup](#page-204-1) 0..\* This optional container is used to collect all TlsConnections that

**Description** This optional container is used to collect all TlsConnections that belong to a Tls

205 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

can be used at a time.

TLS\_CLIENT: EcucEnumerationLiteralDef

+literal

+literal

TLS\_SERVER: EcucEnumerationLiteralDef

> TcpIpStaticIpAddressConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+destination

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsConnectionId: EcucIntegerParamDef

TcpIpTlsConnectionType: EcucEnumerationParamDef

TcpIpTlsMaxFragmentLength: EcucIntegerParamDef

TcpIpTlsPortAssignment: EcucIntegerParamDef

TcpIpTlsIpAddressAssignment: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false TcpIpTlsConnectionGetTimeFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnectionGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.31: TcpIpTlsConnection**

206 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpTlsConnectionCiphersuiteWorkerRef: EcucReferenceDef

> TcpIpTlsCertificateIdentityRef: EcucReferenceDef

TcpIpTlsConnectionPskIdentityRef: EcucReferenceDef

TcpIpTlsUseClientAuthenticationRequest: EcucBooleanParamDef

TcpIpTlsUseExtensionRecordSizeLimit: EcucBooleanParamDef

min = 1 max = 16384

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+reference

+reference

+reference

+reference

+parameter

+parameter

+parameter

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

<span id="page-206-0"></span>**10.2.49 TcpIpTlsConnection**

**Configuration Parameters**

<span id="page-206-1"></span>**SWS Item [ECUC\_TcpIp\_00223] Container Name** TcpIpTlsConnection **Parent Container** [TcpIpTlsConfig](#page-203-2)

**SWS Item [ECUC\_TcpIp\_00232]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00226] Parameter Name** TcpIpTlsConnectionType **Parent Container** [TcpIpTlsConnection](#page-206-1)

**SWS Item [ECUC\_TcpIp\_00225] Parameter Name** TcpIpTlsConnectionId **Parent Container** [TcpIpTlsConnection](#page-206-1)

gapless.

**Description** Specifies if the TLS connection is a server or a client.

**Value Configuration Class**

**Parameter Name** TcpIpTlsConnectionGetTimeFunc

**Description** This container defines the properties of a TLS connection

**Description** Defines the function name for the Up\_TlsGetCurrentTimeStamp() callback.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Identifier of the connection. The set of configured identifiers shall be consecutive and

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

207 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-206-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This definition is needed if a connection specific time shall be provided

with the client hello message. If not present, the time will be set to 0.

4

**Pre-compile time** X All Variants

TLS\_SERVER –

**Link time** –

**Post-build time** –

**Description** Specifies the max length in bytes of a TLS fragment that is sent as a block. If ISO

**Link time** –

**Post-build time** –

**Description** Specifies the port address that is used for TLS communication.

<span id="page-207-1"></span>15118-2 shall be supported, the range is 512 .. 16384.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-207-0"></span>5

208 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 16384

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00230]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Parameter Name** TcpIpTlsUseClientAuthenticationRequest

**SWS Item [ECUC\_TcpIp\_00285] Parameter Name** TcpIpTlsPortAssignment **Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00227] Parameter Name** TcpIpTlsMaxFragmentLength

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Type** EcucEnumerationParamDef

**Range** TLS\_CLIENT –

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: TcpIpTlsUseExtensionRecordSizeLimit is set to FALSE

**Description** Defines if client authentication shall be applied for this TLS connection.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-208-1"></span>Can be omitted on TLS\_CLIENT side.

**Description** Defines if the optional extension status\_request\_v2 shall be supported.

**Link time** –

**Post-build time** –

**Description** Defines if the optional extension for max\_fragment\_length shall be supported.

**Link time** –

**Post-build time** –

209 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-208-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Scope / Dependency** dependency: Informs the TLS\_SERVER that a client authentication shall be requested.

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00334]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00332]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTlsUseExtensionMaxFragmentLength

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsUseExtensionCertificateStatusRequest

**SWS Item [ECUC\_TcpIp\_00231]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00333]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00235] Parameter Name** TcpIpTlsCertificateIdentityRef

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** Reference to [TcpIpTlsCertificateIdentity](#page-229-2)

**Parameter Name** TcpIpTlsUseExtensionTrustedCAKeys

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsUseExtensionRecordSizeLimit

**Description** Defines if the security extension for record\_size\_limit shall be supported as defined in

**Link time** –

**Post-build time** –

**Description** Defines if the optional extension for trusted\_ca\_keys shall be supported

**Link time** –

**Post-build time** –

**Description** References the container that contains the certificate and identity information.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

210 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

identification is not used.

<span id="page-209-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: There shall be only one TlsCertificateIdentity reference if server name

<span id="page-209-0"></span>IETF RFC 8449, chapter 4.1.

**SWS Item [ECUC\_TcpIp\_00234]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00236]**

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Parameter Name** TcpIpTlsConnectionPskIdentityRef

**Type** Reference to [TcpIpTlsPskIdentity](#page-232-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00233] Parameter Name** TcpIpTlsConnectionGroupRef

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** TcpIpTlsConnectionCiphersuiteWorkerRef

data.

**Type** Reference to [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Description** Assigns the TLS connection to a connection group.

**Type** Reference to [TcpIpTlsConnectionGroup](#page-204-1)

**Description** References the container that contains the jobs and keys to process the application

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** References the container that contains information about pre-shared keys.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

211 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

version and/or ifit is used for the TLS server or client.

TLS connection shall be assigned automatically to a socket.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Contains additional information about the endpoint IP address information. If this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

212 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

dependency: A reference to PskIdentity container is only useful if at least one CiphersuiteDefinition is referenced offering a PSK ciphersuite. Multiplicity might be reduced to 1 to provide a unique PSK identification depending on the TLS protocol

reference is present, the IP address of the connecting socket shall also be checked if a

dependency: If this item is not present but TcpIpTlsPortAssignment is defined, then IP address information is not relevant for the TLS connection assignment. If TcpIpTlsPort Assignment is not defined this item has no affect and shall not be defined, too.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00229] Parameter Name** TcpIpTlsIpAddressAssignment

**Parent Container** [TcpIpTlsConnection](#page-206-1)

**Type** Reference to [TcpIpStaticIpAddressConfig](#page-183-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+parameter

+parameter

<span id="page-212-2"></span>**Figure 10.32: TcpIpTlsCiphersuites**

**Description** This container provides the information about supported ciphersuites used by TLS.

**Description** This optional parameter specifies the name of a callout function that is used when a

<span id="page-212-1"></span>5

213 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

actions based on the received certificate.

**Tags:** atp.Status=draft

+subContainer

+subContainer

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsRootCertUpdateCalloutFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsRootCertUpdateCalloutHeaderFile: EcucStringParamDef

new, valid, root certificate is received during a TLS handshake. Can be used to perform

lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsCiphersuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-212-0"></span>**10.2.50 TcpIpTlsCiphersuites**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00222] Container Name** TcpIpTlsCiphersuites **Parent Container** [TcpIpTlsConfig](#page-203-2)

**SWS Item [ECUC\_TcpIp\_00330]**

**Parent Container** [TcpIpTlsCiphersuites](#page-212-2)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** –

**Parameter Name** TcpIpTlsRootCertUpdateCalloutFunction

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This optional parameter specifies the name of the header file containing the definition

<span id="page-213-0"></span>for the function specified in TcpIpTlsRootCertUpdateCalloutFunction.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

for ciphersuites.

data transmission and reception.

the ciphersuite and involved certificates.

handshake. It contains the appropriate references to jobs and keys of the CSM to perform the key exchange cryptographic for

pre-shared keys. It is used during the handshake to negotiate pre-shared keys between a client and a server. Note: The callbacks for pre-shared keys are an alternative to the static definition. The callbacks allow to define the associated keys at runtime if pre-shared keys are used but no static definition is available. The container definition is used for static configuration.

used by TLS.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[TcpIpTlsCertificateIdentity](#page-229-2) 1..\* This container provides information about the certificates used

[TcpIpTlsCiphersuiteDefinition](#page-214-1) 1..\* This container provides the static information of a ciphersuite

[TcpIpTlsCiphersuiteWorker](#page-218-1) 1..\* This container provides the jobs and keys necessary for TLS

[TcpIpTlsHandshake](#page-223-1) 1..\* This container provides information that is needed to process a

[TcpIpTlsPskIdentity](#page-232-1) 0..\* This container provides information about static definition of

214 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00331]**

**Parent Container** [TcpIpTlsCiphersuites](#page-212-2)

**Type** EcucStringParamDef

**Parameter Name** TcpIpTlsRootCertUpdateCalloutHeaderFile

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

TLS\_VERSION\_V12: EcucEnumerationLiteralDef

TLS\_VERSION\_V13: EcucEnumerationLiteralDef

<span id="page-214-1"></span>+literal

+literal

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteId: EcucIntegerParamDef

TcpIpTlsCiphersuitePriority: EcucIntegerParamDef

TcpIpTlsCiphersuiteName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsUsePresharedKeys: EcucBooleanParamDef defaultValue = false

defaultValue = false

TcpIpTlsUseAEADCipher: EcucBooleanParamDef defaultValue = false

TcpIpTlsVersion: EcucEnumerationParamDef

**Figure 10.33: TcpipTlsCiphersuiteDefinition**

**Description** This container provides the static information of a ciphersuite used by TLS.

**Description** ID that represents the ciphersuite according to IETF, e.g. RFC4492, Sect. 6, RFC8446, Appendix B.4 or RFC5246, Appendix A.5.

5

215 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpTlsUseSecurityExtensionForceEncryptThenMac: EcucBooleanParamDef

min = 0 max = 65535

min = 1 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-214-0"></span>**10.2.51 TcpIpTlsCiphersuiteDefinition**

**SWS Item [ECUC\_TcpIp\_00237] Container Name** TcpIpTlsCiphersuiteDefinition

**Parent Container** [TcpIpTlsCiphersuites](#page-212-2)

**SWS Item [ECUC\_TcpIp\_00242] Parameter Name** TcpIpTlsCiphersuiteId **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

+parameter

4

**Description** Provides a verbal name for the ciphersuite. The name should be the one defined in the

1.2) or TLS\_AES\_128\_GCM\_SHA256 (TLS 1.3)

**Link time** –

**Post-build time** –

**Description** Defines the priority of the cipher. The higher the number the lower the priority.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

216 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Specifies if the ciphersuite supports AEAD for data en-/decryption.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

respective RFC, e.g. TLS\_ECDHE\_ECDSA\_WITH\_AES\_128\_CBC\_SHA256 (TLS

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00247] Parameter Name** TcpIpTlsUseAEADCipher **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00244] Parameter Name** TcpIpTlsCiphersuiteName **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00243] Parameter Name** TcpIpTlsCiphersuitePriority **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

**SWS Item [ECUC\_TcpIp\_00245] Parameter Name** TcpIpTlsUsePresharedKeys **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00246]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_TcpIp\_00248] Parameter Name** TcpIpTlsVersion

**Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Type** EcucEnumerationParamDef

**Range** TLS\_VERSION\_V12 –

**Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Defines if this ciphersuite uses pre-shared keys. If so, additional configuration or

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

TLS\_VERSION\_V13 –

**Link time** –

**Post-build time** –

217 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Declares the TLS version that this ciphersuite shall be used for.

**Description** Defines if the security extension according to IETF RFC 7366 shall be supported. This is useful for ciphersuites using CBC mode.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpTlsUseSecurityExtensionForceEncryptThenMac

<span id="page-216-0"></span>callbacks will be used for pre-shared key negotiation.

**Pre-compile time** X All Variants

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from Csm)

TcpIpTlsCipherAEADCipherKeyLength: EcucIntegerParamDef

> min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsConnectionHandshakeRef: EcucReferenceDef

TcpIpTlsCiphersuiteDefinitionRef: EcucReferenceDef

TcpIpTlsCipherCsmEncryptJobRef: EcucReferenceDef

TcpIpTlsCipherCsmDecryptJobRef: EcucReferenceDef

TcpIpTlsCipherCsmMacGenerateJobRef: EcucReferenceDef

TcpIpTlsCipherCsmEncryptKeyRef: EcucReferenceDef

TcpIpTlsCipherCsmMacVerifyJobRef: EcucReferenceDef

TcpIpTlsCipherCsmDecryptKeyRef: EcucReferenceDef

TcpIpTlsCipherCsmMacGenerateKeyRef: EcucReferenceDef

TcpIpTlsCipherCsmMacVerifyKeyRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherEncryptKeyLength: EcucIntegerParamDef

> TcpIpTlsCipherMacKeyLength: EcucIntegerParamDef

**Figure 10.34: TcpIpTlsCiphersuiteWorker**

218 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

<span id="page-218-0"></span>**10.2.52 TcpIpTlsCiphersuiteWorker**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00253]**

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTlsCipherEncryptKeyLength **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**SWS Item [ECUC\_TcpIp\_00238] Container Name** TcpIpTlsCiphersuiteWorker **Parent Container** [TcpIpTlsCiphersuites](#page-212-2)

**SWS Item [ECUC\_TcpIp\_00254]**

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

<span id="page-218-1"></span>reception.

**Parameter Name** TcpIpTlsCipherAEADCipherKeyLength

**Description** This container provides the jobs and keys necessary for TLS data transmission and

**Description** Defines the key length for en- / decryption with authentication data (AEAD).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the key length used for en- or decryption. The key length is valid for (symmetric) encryption and decryption.

**Link time** –

**Post-build time** –

219 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

AEADCipher is set to TRUE.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This value shall only be set if the cipher uses AEAD. If such a worker is selected, then Csm\_AEADEncrypt() and Csm\_AEADDecrypt() shall be used and AEAD shall be supported. Required to be set when TcpIpTlsCipherDefinition/TcpIpTls

**SWS Item [ECUC\_TcpIp\_00257] Parameter Name** TcpIpTlsCipherMacKeyLength **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00251]**

**Parameter Name** TcpIpTlsCipherCsmEncryptJobRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Type** Symbolic name reference to CsmJob

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00256]**

**Parameter Name** TcpIpTlsCipherCsmDecryptKeyRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Type** Symbolic name reference to CsmKey

operation

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00255]**

**Parameter Name** TcpIpTlsCipherCsmDecryptJobRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Type** Symbolic name reference to CsmJob

**Description** Specifies the length of the MAC key

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM key associated to the CSM job that performs the data decryption

**Link time** –

**Post-build time** –

5

220 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Reference to a CSM job to perform the data encryption operation

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to a CSM job to perform the data decryption operation

4

**Description** Reference to a CSM key associated to the CSM job that performs the data encryption

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM key associated to the CSM job that performs the MAC generate

**Link time** –

**Post-build time** –

5

221 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Reference to a CSM job to perform the MAC verify operation

**Pre-compile time** X All Variants

**Description** Reference to a CSM job to perform the MAC generate operation

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00260]**

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00259]**

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00258]**

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00252]**

**Parameter Name** TcpIpTlsCipherCsmEncryptKeyRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCipherCsmMacGenerateJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCipherCsmMacGenerateKeyRef

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCipherCsmMacVerifyJobRef

operation

operation

4

**Link time** –

**Post-build time** –

**Description** Reference to a CSM key associated to the CSM job that performs the MAC verify

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** References the container that contains the jobs and keys for handshake operation.

**Link time** –

**Post-build time** –

5

222 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

to choose the next unused during the handshake.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Referencing multiple handshake containers allow to share them between workers and

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00249]**

**Parameter Name** TcpIpTlsConnectionHandshakeRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Type** Reference to [TcpIpTlsHandshake](#page-223-1)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00250]**

**Parameter Name** TcpIpTlsCiphersuiteDefinitionRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Description** Reference to a ciphersuite definition container

**Type** Reference to [TcpIpTlsCiphersuiteDefinition](#page-214-1)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00261]**

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-218-1)

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCipherCsmMacVerifyKeyRef

**Type** Symbolic name reference to CsmKey

operation

4

TcpIpTlsCsmPrfMacJobRef: EcucReferenceDef

TcpIpTlsCsmHashVerifyJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeCalcPubValJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeCalcSecretJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef: EcucReferenceDef

+reference +destination

TcpIpTlsCsmKeyExchangeEncryptJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeDecryptJobRef: EcucReferenceDef

**Figure 10.35: TcpIpTlsHandshake**

223 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Link time** – **Post-build time** –

> lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

> lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

> lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCsmPRFSupportType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Scope / Dependency** scope: local

**No Included Containers**

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R23-11

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+destination

+destination

+destination

(from Csm)

TLS\_PRF\_CSM\_NO\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT: EcucEnumerationLiteralDef

> TLS\_PRF\_CSM\_FULL\_SUPPORT: EcucEnumerationLiteralDef

> > TLS\_PRF\_NO\_SUPPORT: EcucEnumerationLiteralDef

<span id="page-223-0"></span>**10.2.53 TcpIpTlsHandshake**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_TcpIp\_00239] Container Name** TcpIpTlsHandshake **Parent Container** [TcpIpTlsCiphersuites](#page-212-2)

**SWS Item [ECUC\_TcpIp\_00264] Parameter Name** TcpIpTlsCsmPRFSupportType

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00267]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**SWS Item [ECUC\_TcpIp\_00265]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmHashVerifyJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCsmKeyExchangeCalcPubValJobRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Specifies how the CSM job supports the PRF operation.

SUPPORT

TLS\_PRF\_CSM\_FULL\_

TLS\_PRF\_CSM\_INOUT\_ REDIRECT\_SUPPORT

TLS\_PRF\_CSM\_NO\_SUPPORT –

TLS\_PRF\_NO\_SUPPORT –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-223-2"></span>**Post-build time** –

**Description** Reference to a CSM job to perform the hash operation for the whole handshake.

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform the DH Key Exchange algorithm operation

5

224 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This container provides information that is needed to process a handshake. It contains

cryptographic for the ciphersuite and involved certificates.

<span id="page-223-1"></span>the appropriate references to jobs and keys of the CSM to perform the key exchange

<span id="page-223-3"></span>–

–

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform the Key Exchange algorithm operation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform data decryption, e.g. with RSA key exchange

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

225 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-224-0"></span>dependency: Only required if asynchronous job is used for key exchange calculation.

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00276]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmKeyExchangeDecryptJobRef

**Type** Symbolic name reference to CsmJob

operation.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00269]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmKeyExchangeCalcSecretJobRef

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Symbolic name reference to CsmJob

**SWS Item [ECUC\_TcpIp\_00277]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_TcpIp\_00275]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmKeyExchangeEncryptKeyRef

**Type** Symbolic name reference to CsmKey

<span id="page-225-1"></span>operation.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00274]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmKeyExchangeEncryptJobRef

**Type** Symbolic name reference to CsmJob

<span id="page-225-0"></span>operation.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** TcpIpTlsCsmKeyExchangeDecryptKeyRef

**Type** Symbolic name reference to CsmKey

<span id="page-225-2"></span>operation.

**Description** Reference to a CSM key to perform data decryption, e.g. with RSA, used for exchange

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform data encryption, e.g. with RSA key exchange

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

226 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Description** Reference to a CSM key to perform data encryption, e.g. with RSA, used for exchange

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-226-0"></span>4

**Link time** – **Post-build time** –

**Description** Reference to a CSM key used for Diffie Hellman (DH) key exchange operation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform signature generation for DH operation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM key to perform signature generation for DH operation

**Link time** –

<span id="page-226-1"></span>5

227 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00271]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Type** Symbolic name reference to CsmKey

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00270]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00268]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmKeyExchangeKeyRef

**Type** Symbolic name reference to CsmKey

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform signature verification for DH operation

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-227-0"></span>**Post-build time** –

**Description** Reference to a CSM key to perform signature verification for DH operation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is the reference to the master key that is calculated during the session.

<span id="page-227-1"></span>5

228 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00266]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmMasterSecretKeyRef

**Type** Symbolic name reference to CsmKey

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00273]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00272]**

**Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureVerifyKeyRef

**Type** Symbolic name reference to CsmKey

**Type** Symbolic name reference to CsmJob

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-228-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM key associated to the CSM job that performs the PRF hash

**Link time** –

**Post-build time** –

229 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Reference to a CSM job to perform the PRF hash operation

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00263] Parameter Name** TcpIpTlsCsmPrfMacKeyRef **Parent Container** [TcpIpTlsHandshake](#page-223-1)

**SWS Item [ECUC\_TcpIp\_00262] Parameter Name** TcpIpTlsCsmPrfMacJobRef **Parent Container** [TcpIpTlsHandshake](#page-223-1)

**Type** Symbolic name reference to CsmJob

<span id="page-228-1"></span>operation

**Type** Symbolic name reference to CsmKey

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+destination

+destination

(from KeyM)

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsTrustedCAList: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-229-0"></span>**10.2.54 TcpIpTlsCertificateIdentity**

**SWS Item [ECUC\_TcpIp\_00240] Container Name** TcpIpTlsCertificateIdentity **Parent Container** [TcpIpTlsCiphersuites](#page-212-2)

**SWS Item [ECUC\_TcpIp\_00278]**

**Type** EcucStringParamDef

**Parameter Name** TcpIpTlsServerNameIdentification **Parent Container** [TcpIpTlsCertificateIdentity](#page-229-2)

+subContainer

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

TcpIpTlsServerNameIdentification: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpTlsTrustedCAListEntry: EcucReferenceDef

+reference +destination

<span id="page-229-2"></span>requiresSymbolicNameValue = true

**Figure 10.36: TcpIpTlsCertificateIdentity**

lowerMultiplicity = 0 upperMultiplicity = \*

**Description** This container provides information about the certificates used for ciphersuites.

**Description** Defines a server identification name. If present, the name will be added as an

**Link time** –

**Post-build time** –

5

230 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

for the name to identify the server certificate.

**Pre-compile time** X All Variants

<span id="page-229-1"></span>extension with the "TLS client hello" handshake message. The TLS server will check

TcpIpTlsCipherKeyMLocalCertificate: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsCipherKeyMRemoteCertificate: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

<span id="page-230-0"></span>4

**Link time** –

**Post-build time** –

**Description** Reference to a KeyM certificate used to address the local certificate.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to KeyM certificate container to reference the remote certificate.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

231 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00287]**

**Parent Container** [TcpIpTlsCertificateIdentity](#page-229-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00286]**

**Parent Container** [TcpIpTlsCertificateIdentity](#page-229-2)

**Parameter Name** TcpIpTlsCipherKeyMLocalCertificate

**Type** Symbolic name reference to KeyMCertificate

<span id="page-230-1"></span>authentication.

**Parameter Name** TcpIpTlsCipherKeyMRemoteCertificate

**Type** Symbolic name reference to KeyMCertificate

can be omitted.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required if TcpIpTlsConnectionType is TLS\_SERVER. Also required if TcpIpTlsConnectionType is TLS\_CLIENT and the server requests a bidirectional

dependency: This optional parameter is needed by the TLS\_CLIENT and is used to verify the certificate provided by the TLS\_SERVER. It is also required by the TLS\_ SERVER if bidirectional authentication will be requested. Otherwise, this parameter

dependency: Only needed if server name authentication is used.

whose names are sent in the client's ClientHello message, if \*TcpIpTlsUseExtensionTrustedCAKeys\* is set to TRUE.

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

TRUE.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** Symbolic name reference to KeyMCertificate

**SWS Item [ECUC\_TcpIp\_00335] Container Name** TcpIpTlsTrustedCAList **Parent Container** [TcpIpTlsCertificateIdentity](#page-229-2)

**SWS Item [ECUC\_TcpIp\_00336] Parameter Name** TcpIpTlsTrustedCAListEntry **Parent Container** [TcpIpTlsTrustedCAList](#page-231-0)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

[TcpIpTlsTrustedCAList](#page-231-0) 0..1 This container contains references to trusted CA certificates,

**Description** This container contains references to trusted CA certificates, whose names are sent in

**Link time** –

<span id="page-231-1"></span>**Post-build time** –

**Description** Reference to a KeyM certificate of a root CA. The list is sent by the TLS client in the Client Hello's trusted\_ca\_keys extension

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

232 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-231-0"></span>**Tags:** atp.Status=draft

the client's ClientHello message, if \*TcpIpTlsUseExtensionTrustedCAKeys\* is set to

TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsPresharedKeyIdentityHint: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPresharedKeyIdentity: EcucStringParamDef lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-232-0"></span>**10.2.55 TcpIpTlsPskIdentity**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00241] Container Name** TcpIpTlsPskIdentity **Parent Container** [TcpIpTlsCiphersuites](#page-212-2)

**SWS Item [ECUC\_TcpIp\_00284] Parameter Name** TcpIpTlsPresharedKeyIdentity

**Parent Container** [TcpIpTlsPskIdentity](#page-232-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false TcpIpTlsPskGetClientKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPskGetServerKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPskGetKeyIdentityHintFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.37: TcpIpTlsPskIdentity**

**Description** This container provides information about static definition of pre-shared keys. It is used

**Description** This item provides the key identification. The TLS client selects the pre-shared key

5

233 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

name back to the server.

<span id="page-232-1"></span>during the handshake to negotiate pre-shared keys between a client and a server. Note: The callbacks for pre-shared keys are an alternative to the static definition. The callbacks allow to define the associated keys at runtime if pre-shared keys are used but no static definition is available. The container definition is used for static configuration.

<span id="page-232-2"></span>based on the identification hint provided by the server and returns the key identification

TcpIpTlsPresharedKeyCsmKeyRef: EcucReferenceDef

+reference +destination

upperMultiplicity = 1 CsmKey:

AUTOSAR CP R23-11

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from Csm)

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 (from Csm)

+parameter

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Provides the identity hint for a pre-shared key. This information is transmitted by the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-233-1"></span>ciphersuite defines pre-shared key but this parameter is not present.

information to select the pre-shared key.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the function name for the Up\_TlsClientGetPskIdentity() callback.

**Link time** –

**Post-build time** –

**Link time** –

5

234 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The callback function < Up\_TlsClientGetPskIdentity> is used if the

TLS Server to provide its identification to the TLS client. The TLS client uses the same

dependency: The callback function <Up\_TlsServerGetPskIdentityHint> is used if the

<span id="page-233-0"></span>ciphersuite defines pre-shared key but this parameter is not present.

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00279]**

**Parent Container** [TcpIpTlsPskIdentity](#page-232-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00281]**

**Parent Container** [TcpIpTlsPskIdentity](#page-232-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** TcpIpTlsPskGetClientKeyIdentityFunc

**Value Configuration Class**

**Parameter Name** TcpIpTlsPresharedKeyIdentityHint

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-234-0"></span>4

callback function will be used to query the key identification.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

callback function will be used to query the key identification.

235 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-234-1"></span>case, the callback function will be used to query the key identity hint.

dependency: This definition is needed if a pre-shared key ciphersuite is used and Tcp IpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the

dependency: This definition is needed if a pre-shared key ciphersuite is used and Tcp IpTlsPresharedKeyGetKeyIdentityHint configuration parameter is not present. In this

dependency: This definition is needed if a pre-shared key ciphersuite is used and Tcp IpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the

**Post-build time** –

**Description** Defines the function name for the Up\_TlsServerGetPskIdentityHint() callback.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the function name for the Up\_TlsServerGetPskIdentity () callback.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00283]**

**Parent Container** [TcpIpTlsPskIdentity](#page-232-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00282]**

**Parent Container** [TcpIpTlsPskIdentity](#page-232-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** TcpIpTlsPskGetServerKeyIdentityFunc

**Value Configuration Class**

**Parameter Name** TcpIpTlsPskGetKeyIdentityHintFunc

**SWS Item [ECUC\_TcpIp\_00280]**

**Parent Container** [TcpIpTlsPskIdentity](#page-232-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** TcpIpTlsPresharedKeyCsmKeyRef

**Type** Symbolic name reference to CsmKey

<span id="page-235-0"></span>operation

**Description** Reference to a CSM key associated to the CSM job that performs the PRF hash

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

parameter is not present.

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+parameter

+subContainer

+subContainer

+subContainer

**Figure 10.38: TcpIpIpSecConfig**

236 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

+parameter

+parameter

dependency: Callback <Up\_Tls[Server|Client]GetPskIdentity> is used instead if this

TcpIpRemoteDeviceNum: EcucIntegerParamDef min = 1

TcpIpIpSecSpdCalloutFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpSecCalloutHeaderFile: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpSecAuditEventCalloutFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSpdEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-236-0"></span>**10.2.56 TcpIpIpSecConfigSet**

**Parent Container** [TcpIpConfig](#page-127-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00291] Parameter Name** TcpIpIpSecCalloutHeaderFile

**Parent Container** [TcpIpIpSecConfigSet](#page-236-1)

**Type** EcucStringParamDef

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00288] Container Name** TcpIpIpSecConfigSet

**SWS Item [ECUC\_TcpIp\_00292]**

**Parent Container** [TcpIpIpSecConfigSet](#page-236-1)

**Type** EcucFunctionNameDef

**Description** Specifies the IPsec configuration.

**Parameter Name** TcpIpIpSecAuditEventCalloutFunction

<span id="page-236-1"></span>auditable event.

**Description** This parameter specifies the name of a callout function that will be called for each

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter specifies the name of the header file containing the definition for the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

237 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

functions specified in TcpIpIpSecSpdCalloutFunction and TcpIpIpSecAuditEvent

**SWS Item [ECUC\_TcpIp\_00290]**

**Parent Container** [TcpIpIpSecConfigSet](#page-236-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00289] Parameter Name** TcpIpRemoteDeviceNum **Parent Container** [TcpIpIpSecConfigSet](#page-236-1)

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Value Configuration Class**

**Parameter Name** TcpIpIpSecSpdCalloutFunction

**Description** This parameter specifies the name of a callout function that shall be called for each Rx/

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

in the Crypto module.

in the Crypto module.

transforms. This container is used to configure supported algorithms for ESP. The transform algorithm must be configured

transforms. This container is used to configure supported algorithms for AH. The transform algorithm must be configured

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Amount of remote clients which will negotiate a Security Association (SA).

**Link time** –

**Post-build time** –

[TcpIpEncryptionAlgorithm](#page-238-1) 0..\* Container for configuration of supported encryption algorithm

[TcpIpIntegrityAlgorithm](#page-242-1) 1..\* Container for configuration of supported integrity algorithm

238 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIpSpdEntry](#page-246-1) 1..\* Entry of the Security Policy Database (SPD).

Tx messag, after the IPsec has processed all corresponding SPD entries and has determined the policy. The callout function allows it to override the applied policy.

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

CsmJobId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

TcpIpEncryptionTransformIdentifier: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES

+destination

+destination

lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpCsmEncryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+parameter

+reference

+reference

TcpIpCsmDecryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.39: TcpIpEncryptionAlgorithm**

**Description** Container for configuration of supported encryption algorithm transforms. This

must be configured in the Crypto module.

**Link time** –

**Post-build time** –

**Description** Encryption algorithm transform identifier. Parameter values are defined as per IETF

5

239 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-238-1"></span>container is used to configure supported algorithms for ESP. The transform algorithm

–

TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpEncryptionTransformJobPair: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-238-0"></span>**10.2.57 TcpIpEncryptionAlgorithm**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

**SWS Item [ECUC\_TcpIp\_00317] Container Name** TcpIpEncryptionAlgorithm **Parent Container** [TcpIpIpSecConfigSet](#page-236-1)

**SWS Item [ECUC\_TcpIp\_00311]**

**Parent Container** [TcpIpEncryptionAlgorithm](#page-238-1)

**Type** EcucEnumerationParamDef **Range** TCPIP\_IPSEC\_TRANSFORM\_

**Parameter Name** TcpIpEncryptionTransformIdentifier

RFC 7296 3.3.2

ENCR\_3DES

+subContainer

4

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

–

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_AES\_CCM\_12

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_AES\_CCM\_16

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_AES\_CCM\_8\_IIV

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_AES\_GCM\_12

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_AES\_GCM\_16

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_AES\_GCM\_16\_IIV

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_CAMELLIA\_CBC

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_CAMELLIA\_CCM\_12

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_CAMELLIA\_CCM\_16

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_CAMELLIA\_CCM\_8

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_CAMELLIA\_CTR

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_CHACHA20\_POLY1305

TCPIP\_IPSEC\_TRANSFORM\_ ENCR\_CHACHA20\_POLY1305\_II

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_

5

240 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ENCR\_CAST

<span id="page-239-0"></span>ENCR\_DES

ENCR\_DES\_IV32

ENCR\_DES\_IV64

ENCR\_IDEA

ENCR\_NULL

ENCR\_RC5

**Default value** [TCPIP\\_IPSEC\\_TRANSFORM\\_ENCR\\_DES](#page-239-0)

**Post-Build Variant Multiplicity** false

ENCR\_AES\_GCM\_8

ENCR\_BLOWFISH

ENCR\_3IDEA

ENCR\_AES\_CBC

ENCR\_AES\_CCM\_8

ENCR\_AES\_CTR

for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to be configured for each

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[TcpIpEncryptionTransformJobPair](#page-240-1) 1..\* Container for storing the CSM integrity transform job references

**Description** Container for storing the CSM integrity transform job references for performing

be configured for each Integrity Algorithm.

**Link time** –

**Post-build time** –

**Description** The referenced Csm job is used for the execution of the CsmMacVerify primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

241 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-240-1"></span>Integrity Algorithm.

authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to

needed for this transform. Must be a valid decryption job of the parent type.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

<span id="page-240-0"></span>**10.2.58 TcpIpEncryptionTransformJobPair**

**Container Name** TcpIpEncryptionTransformJobPair **Parent Container** [TcpIpEncryptionAlgorithm](#page-238-1)

**SWS Item [ECUC\_TcpIp\_00312]**

**SWS Item [ECUC\_TcpIp\_00314] Parameter Name** TcpIpCsmDecryptJobRef

**Parent Container** [TcpIpEncryptionTransformJobPair](#page-240-1)

**Type** Symbolic name reference to CsmJob

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00313] Parameter Name** TcpIpCsmEncryptJobRef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Parent Container** [TcpIpEncryptionTransformJobPair](#page-240-1)

**Type** Symbolic name reference to CsmJob

**Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

+parameter

+subContainer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = \*

needed for this transform. Must be a valid encryption job of the parent type.

CsmJob: EcucParamConfContainerDef

+destination +destination

TcpIpCsmGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

TcpIpIntegrityTransformIdentifier: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA2\_256\_128

> TcpIpIntegrityTransformJobPair: EcucParamConfContainerDef

> > (from Csm)

lowerMultiplicity = 1 upperMultiplicity = \*

+reference

TcpIpCsmVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

> min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

**Figure 10.40: TcpIpIntegrityAlgorithm**

242 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

CsmJobId: EcucIntegerParamDef

<span id="page-242-0"></span>**10.2.59 TcpIpIntegrityAlgorithm**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_TcpIp\_00294] Container Name** TcpIpIntegrityAlgorithm **Parent Container** [TcpIpIpSecConfigSet](#page-236-1)

**SWS Item [ECUC\_TcpIp\_00307]**

**Parent Container** [TcpIpIntegrityAlgorithm](#page-242-1)

**Type** EcucEnumerationParamDef

**Parameter Name** TcpIpIntegrityTransformIdentifier

7296 3.3.2

**Description** Container for configuration of supported integrity algorithm transforms. This container

**Description** Integrity algorithm transform identifier. Parameter values are defined as per IETF RFC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_128\_GMAC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_192\_GMAC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_256\_GMAC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_CMAC\_96

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_XCBC\_96

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_MD5\_128

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_MD5\_96

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA1\_160

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA1\_96

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA2\_256\_128

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA2\_384\_192

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA2\_512\_256

TCPIP\_IPSEC\_TRANSFORM\_

5

243 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

AUTH\_KPDK\_MD5

**Default value** [TCPIP\\_IPSEC\\_TRANSFORM\\_AUTH\\_HMAC\\_SHA2\\_256\\_128](#page-242-2)

AUTH\_DES\_MAC

**Pre-compile time** X All Variants

configured in the Crypto module.

**Link time** –

**Post-build time** –

<span id="page-242-1"></span>is used to configure supported algorithms for AH. The transform algorithm must be

–

–

–

–

–

–

–

–

–

–

<span id="page-242-2"></span>–

–

–

–

for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to be configured for each

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[TcpIpIntegrityTransformJobPair](#page-243-1) 1..\* Container for storing the CSM integrity transform job references

**Description** Container for storing the CSM integrity transform job references for performing

be configured for each Integrity Algorithm.

**Link time** –

**Post-build time** –

**Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

244 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-243-1"></span>Integrity Algorithm.

authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to

needed for this transform. Must be a valid MAC generate job of the parent type.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-243-0"></span>**10.2.60 TcpIpIntegrityTransformJobPair**

**SWS Item [ECUC\_TcpIp\_00308]**

**SWS Item [ECUC\_TcpIp\_00309] Parameter Name** TcpIpCsmGenerateJobRef **Parent Container** [TcpIpIntegrityTransformJobPair](#page-243-1)

**Type** Symbolic name reference to CsmJob

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Container Name** TcpIpIntegrityTransformJobPair **Parent Container** [TcpIpIntegrityAlgorithm](#page-242-1)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_TcpIp\_00310] Parameter Name** TcpIpCsmVerifyJobRef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIntegrityTransformJobPair](#page-243-1)

**Type** Symbolic name reference to CsmJob

**Description** The referenced Csm job is used for the execution of the CsmMacVerify primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

245 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

needed for this transform. Must be a valid MAC verify job of the parent type.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TCPIP\_IPSEC\_POLICY\_PROTECT: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_POLICY\_BYPASS: EcucEnumerationLiteralDef

+literal

+literal

TcpIpLocalPortRangeStart: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> EcucStringParamDef lowerMultiplicity = 0

EcucEnumerationLiteralDef TCPIP\_PROTOCOL\_UDP: EcucEnumerationLiteralDef TCPIP\_PROTOCOL\_ANY: EcucEnumerationLiteralDef

TCPIP\_PROTOCOL\_ICMP: EcucEnumerationLiteralDef

upperMultiplicity = 1 TcpIpRemIpAddrEnd:

+parameter

+literal

+literal

**Figure 10.41: TcpIpSpdEntry**

246 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+literal

+literal

+parameter

+parameter

+literal

+literal

upperMultiplicity = 1 TcpIpLocalIpAddrStart:

TcpIpRemPortRangeEnd: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSpdEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpProtocol: EcucEnumerationParamDef

lowerMultiplicity = 1

+parameter

TcpIpIpSecPolicy: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> TcpIpIpSecPriority: EcucIntegerParamDef min = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

> > EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpRemIpAddrStart: EcucStringParamDef lowerMultiplicity = 0

upperMultiplicity = 1 TCPIP\_PROTOCOL\_TCP:

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpIpSecHeaderType: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_HDR\_AH AUTOSAR CP R23-11

TCPIP\_IPSEC\_POLICY\_DISCARD: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_HDR\_ESP: EcucEnumerationLiteralDef

TcpIpLocalPortRangeEnd: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0

> TcpIpLocalIpAddrEnd: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> > EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 TcpIpRemPortRangeStart:

+parameter

TCPIP\_IPSEC\_HDR\_AH: EcucEnumerationLiteralDef

+literal

+literal

+literal

TCPIP\_IPSEC\_HDR\_NONE: EcucEnumerationLiteralDef

+parameter

+parameter

TCPIP\_IPSEC\_POLICY\_OPTIONAL: EcucEnumerationLiteralDef

<span id="page-246-0"></span>**10.2.61 TcpIpSpdEntry**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**Range**

**SWS Item [ECUC\_TcpIp\_00293] Container Name** TcpIpSpdEntry **Parent Container** [TcpIpIpSecConfigSet](#page-236-1)

**SWS Item [ECUC\_TcpIp\_00297] Parameter Name** TcpIpIpSecHeaderType

**Type** EcucEnumerationParamDef

**Default value** [TCPIP\\_IPSEC\\_HDR\\_AH](#page-246-2)

**Parent Container** [TcpIpSpdEntry](#page-246-1)

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_TcpIp\_00295] Parameter Name** TcpIpIpSecPolicy **Parent Container** [TcpIpSpdEntry](#page-246-1)

**Description** Policy for usage of IPsec.

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Entry of the Security Policy Database (SPD).

**Description** Header type specifying the IPsec security mechanism.

<span id="page-246-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-246-2"></span>TCPIP\_IPSEC\_HDR\_AH – TCPIP\_IPSEC\_HDR\_ESP –

TCPIP\_IPSEC\_HDR\_NONE –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

TCPIP\_IPSEC\_POLICY\_

TCPIP\_IPSEC\_POLICY\_

TCPIP\_IPSEC\_POLICY\_

TCPIP\_IPSEC\_POLICY\_

5

247 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

BYPASS

DISCARD

OPTIONAL

PROTECT

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

–

–

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Priority of the SPD entry. The processing of entries is based on priority, starting with

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** –

**SWS Item [ECUC\_TcpIp\_00300] Parameter Name** TcpIpLocalIpAddrStart **Parent Container** [TcpIpSpdEntry](#page-246-1)

**Type** EcucStringParamDef

**Description** Start value of the local IP address range.

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00296] Parameter Name** TcpIpIpSecPriority **Parent Container** [TcpIpSpdEntry](#page-246-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**SWS Item [ECUC\_TcpIp\_00301] Parameter Name** TcpIpLocalIpAddrEnd **Parent Container** [TcpIpSpdEntry](#page-246-1)

**Type** EcucStringParamDef

**Description** End value of the remote IP address range.

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-247-0"></span>the highest priority "0". The first matching SPD entry defines the policy.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

248 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

249 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpSpdEntry](#page-246-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [TcpIpSpdEntry](#page-246-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00298] Parameter Name** TcpIpLocalPortRangeStart

**Type** EcucIntegerParamDef

**Description** Start value of the local port range.

**SWS Item [ECUC\_TcpIp\_00299] Parameter Name** TcpIpLocalPortRangeEnd

**Type** EcucIntegerParamDef

**Description** End value of the local port range.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00306]**

**Type** EcucEnumerationParamDef

**Description** Relevant IP protocol. Note: As specified in IETF Rfc 4301 section 6, ICMP error

TCPIP\_PROTOCOL\_ANY – TCPIP\_PROTOCOL\_ICMP – TCPIP\_PROTOCOL\_TCP –

TCPIP\_PROTOCOL\_UDP –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

applies to ICMP non-error messages. (Echo reply/response).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

250 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

messages will always be BYPASSed. The policy for TCPIP\_PROTOCOL\_ICMP only

**Parameter Name** TcpIpProtocol **Parent Container** [TcpIpSpdEntry](#page-246-1)

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** –

**SWS Item [ECUC\_TcpIp\_00302] Parameter Name** TcpIpRemIpAddrStart **Parent Container** [TcpIpSpdEntry](#page-246-1)

**Type** EcucStringParamDef

**Description** Start value of the remote IP address range.

**Value Configuration Class**

**SWS Item [ECUC\_TcpIp\_00303] Parameter Name** TcpIpRemIpAddrEnd **Parent Container** [TcpIpSpdEntry](#page-246-1)

**Type** EcucStringParamDef

**Description** End value of the remote IP address range.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

251 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpSpdEntry](#page-246-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [TcpIpSpdEntry](#page-246-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_TcpIp\_00304] Parameter Name** TcpIpRemPortRangeStart

**Type** EcucIntegerParamDef

**Description** Start value of the remote port range.

**SWS Item [ECUC\_TcpIp\_00305] Parameter Name** TcpIpRemPortRangeEnd

**Type** EcucIntegerParamDef

**Description** End value of the remote port range.

**Multiplicity Configuration Class**

**Value Configuration Class**

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

+destination

+destination

+destination

TcpIpSocketOwner: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIp)

IKEGeneral: EcucParamConfContainerDef

IKEConnections: EcucParamConfContainerDef

IKETransforms: EcucParamConfContainerDef

IKECertificates: EcucParamConfContainerDef

+container

<span id="page-251-1"></span>**Figure 10.42: IKE**

+container

+container

+container

IKE: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-251-0"></span>**10.2.62 IKE**

**Included Containers**

**SWS Item [ECUC\_IKE\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Description** Description for the Internet Key Exchange.

**Container Name Multiplicity Scope / Dependency**

[IKEGeneral](#page-252-1) 1 General module settings.

+reference

+reference

+parameter

+reference

+subContainer

[IKECertificates](#page-292-1) 1 Container for configuration of IKE certificates. [IKEConnections](#page-259-1) 1 Container for configuration of IKE connections.

[IKETransforms](#page-277-1) 1 Container for configuration of IKE transforms.

IKEVersionInfoApi: EcucBooleanParamDef defaultValue = false

IKERandomJobRef: EcucReferenceDef requiresSymbolicNameValue = true

IKETcpIpSocketOwner: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.43: IKEGeneral**

252 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEMessageFormat: EcucParamConfContainerDef

IKEHashJobRef: EcucReferenceDef requiresSymbolicNameValue = true

**Module Name** IKE

**Post-Build Variant Support** false

IKEGeneral: EcucParamConfContainerDef

<span id="page-252-0"></span>**10.2.63 IKEGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00010] Parameter Name** IKERandomJobRef **Parent Container** [IKEGeneral](#page-252-1)

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00009] Parameter Name** IKEHashJobRef **Parent Container** [IKEGeneral](#page-252-1)

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmJob

**SWS Item [ECUC\_IKE\_00002]**

**SWS Item [ECUC\_IKE\_00008] Parameter Name** IKEVersionInfoApi **Parent Container** [IKEGeneral](#page-252-1)

**Type** EcucBooleanParamDef

**Description** General module settings.

**Description** Pre-processor switch to enable and disable availability of the API IKE\_GetVersionInfo(). • True: API IKE\_GetVersionInfo() is available. • False: API IKE\_GetVersionInfo() is not available.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

253 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Key Info element needed for the encoding of the certification authorities.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced crypto job is used to calculate the SHA-1 hash of the Subject Public

**Description** The referenced crypto job is used for random number generation.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-252-1"></span>**Container Name** IKEGeneral **Parent Container** [IKE](#page-251-1)

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

structures memory is statically allocated. Use the parameters in this container to minimize the used memory. But, configuring too

low maximum values might result in unsuccessful deserializations of received IKE messages.

<span id="page-253-1"></span>statically allocated. Use the parameters in this container to minimize the used memory. But, configuring too low maximum values might result in unsuccessful deserializations

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[IKEMessageFormat](#page-253-1) 1 In order to deserialize the byte stream of IKE messages to data

**Description** In order to deserialize the byte stream of IKE messages to data structures memory is

**Link time** –

**Post-build time** –

5

254 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

of received IKE messages.

**Scope / Dependency** scope: local

**Parent Container** [IKEGeneral](#page-252-1)

**Scope / Dependency** scope: local

<span id="page-253-0"></span>**10.2.64 IKEMessageFormat**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IKE\_00012] Container Name** IKEMessageFormat

**SWS Item [ECUC\_IKE\_00014]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Parameter Name** IKEMaxAttributesPerTransform

**Parent Container** [IKEGeneral](#page-252-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00011] Parameter Name** IKETcpIpSocketOwner

**Description** The ID of the socket user.

**Type** Symbolic name reference to [TcpIpSocketOwner](#page-188-2)

**Container Name Multiplicity Scope / Dependency**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of Certificate payloads an IKE message may contain.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of Certificate Request payloads an IKE message may contain.

**Link time** –

**Post-build time** –

5

255 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Description** The maximum number of attributes a transform may contain.

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 4 **Default value** 4 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Range** 1 .. 4 **Default value** 4 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00021]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxCertreqPayloadsPerMessage

**SWS Item [ECUC\_IKE\_00020]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxCertPayloadsPerMessage

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

**Description** The maximum number of Delete payloads an IKE message may contain.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum size of incoming IKE\_INIT messages.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00024] Parameter Name** IKEMaxInitMessageSize **Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Range** 256 .. 3000 **Default value** 512 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00023] Parameter Name** IKEMaxNonceSize **Parent Container** [IKEMessageFormat](#page-253-1)

**SWS Item [ECUC\_IKE\_00022]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxDeletePayloadsPerMessage

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum size of incoming nonces. Must be be at least 32 bytes and at least half

5

256 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

the key size of the largest configured pseudorandom function (PRF).

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

257 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of Notify payloads an IKE message may contain.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of payloads an IKE message may contain.

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 32 .. 512 **Default value** 64 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 10 **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Range** 1 .. 20 **Default value** 20 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00018]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxPayloadsPerMessage

**SWS Item [ECUC\_IKE\_00019]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxNotifyPayloadsPerMessage

**Type** EcucIntegerParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of traffic selectors a Traffic Selector payload may contain.

5

258 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of SPIs a Delete payload may contain.

**Link time** – **Post-build time** –

**Description** The maximum number of proposals a SA payload may contain.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 5 **Default value** 5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_IKE\_00016]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxTrafficSelectorsPerTsPayload

**SWS Item [ECUC\_IKE\_00017]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxSpisPerDeletePayload

**SWS Item [ECUC\_IKE\_00015]**

**Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxProposalsPerSaPayload

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of transforms a proposal may contain.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

259 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 1 .. 5 **Default value** 5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00013] Parameter Name** IKEMaxTransformsPerProp **Parent Container** [IKEMessageFormat](#page-253-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

IKEConnections:

<span id="page-259-0"></span>**10.2.65 IKEConnections**

**Parent Container** [IKE](#page-251-1)

**Multiplicity** 1

**Range** [1 .. 60] **Default value** 30 **Post-Build Variant Multiplicity** false

**Configuration Parameters**

**SWS Item [ECUC\_IKE\_00003] Container Name** IKEConnections

**SWS Item [ECUC\_IKE\_00055] Parameter Name** IKEConnectionTimeout **Parent Container** [IKEConnections](#page-259-1)

**Type** EcucFloatParamDef

**Description** Container for configuration of IKE connections.

EcucParamConfContainerDef IKEMaxNumFragments:

+parameter

+subContainer

**Description** Timeout for etsablishing a connection in order to handle a "half open" state.

5

260 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

+parameter

+parameter

EcucIntegerParamDef min = 1 max = 10

EcucIntegerParamDef min = 0 max = 255

IKERetransmitBase: EcucFloatParamDef min = 1 max = 2

EcucFloatParamDef min = 0.1 max = 60

IKEConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-259-1"></span>**Figure 10.44: IKEConnections**

defaultValue = 3 IKEFragmentSize:

+parameter

defaultValue = 1280 IKERetransmitTries:

defaultValue = 10 IKELocalPort:

+parameter

defaultValue = 1.3 IKERetransmitTimeout:

defaultValue = 0.5 IKEConnectionTimeout:

defaultValue = 1.5 IKEReassemblingTimeout:

+parameter

+parameter

EcucIntegerParamDef min = 576 max = 4096

EcucIntegerParamDef min = 0 max = 65535 defaultValue = 500

EcucFloatParamDef min = 1 max = 60

> EcucFloatParamDef min = 1 max = 60 defaultValue = 30

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum size of IKE fragment messages when fragmentation is used. The

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

261 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

resulting buffer size for subsequent fragment messages is (Number of Fragments \* Fragment Size). This fragment size is the maximum IP datagram size, used for both RX

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00049] Parameter Name** IKEFragmentSize **Parent Container** [IKEConnections](#page-259-1)

**Type** EcucIntegerParamDef

**Range** 576 .. 4096 **Default value** 1280 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535 **Default value** 500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00051] Parameter Name** IKELocalPort **Parent Container** [IKEConnections](#page-259-1)

**Type** EcucIntegerParamDef

**Description** The local port is the UDP port to listen to.

and TX.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00048] Parameter Name** IKEMaxNumFragments **Parent Container** [IKEConnections](#page-259-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 10 **Default value** 3 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00054] Parameter Name** IKEReassemblingTimeout

**Type** EcucFloatParamDef

**Parent Container** [IKEConnections](#page-259-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0.1 .. 60] **Default value** 0.5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** [1 .. 2] **Default value** 1.3

**SWS Item [ECUC\_IKE\_00052] Parameter Name** IKERetransmitBase **Parent Container** [IKEConnections](#page-259-1)

**Type** EcucFloatParamDef

**Description** The maximum number of fragment messages into which the an IKE message might be

Used for both RX and TX and affects size of TX buffer.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The timeout for reassembling a fragmented message. All fragments of a message must

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The base used for calculation of the exponantioal back-off of the retransmit timeouts.

5

262 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

divided. If this value is set to 1, fragmentation is not supported. The resulting buffer size for subsequent fragment messages is (Number of Fragments \* Fragment Size).

be received within this interval, Otherwise all so far received fragments are discarded.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

263 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[IKEConnection](#page-264-1) 1..\* Container for configuration of IKE connection.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum number of retransmits of a request before giving up.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [1 .. 60] **Default value** 1.5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 255 **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IKE\_00050] Parameter Name** IKERetransmitTries **Parent Container** [IKEConnections](#page-259-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_IKE\_00053] Parameter Name** IKERetransmitTimeout **Parent Container** [IKEConnections](#page-259-1)

**Type** EcucFloatParamDef

**Description** The initial retransmit timeout.

**Multiplicity Configuration Class**

**Value Configuration Class**

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIp)

IKECertificate: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 65534

IKEChildSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

IKEIkeSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKESignatureAuthenticationVariant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from Csm)

IKEConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKERemotePort: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 500

+parameter

+parameter

+parameter

IKERemoteAddress: EcucStringParamDef

> EcucFloatParamDef min = 0 max = 1000000000

IKEIkeMarginTime: EcucFloatParamDef min = 10 max = 1000000000 defaultValue = 600

IKETcpIpLocalAddressRef: EcucReferenceDef requiresSymbolicNameValue = true

IKETrustAnchorCertificateRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IKESession: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> IKEECUPreSharedKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

IKERemotePreSharedKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.45: IKEConnection**

264 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEECUCertificateRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+reference

+reference

+subContainer

+reference

IKEAutostart: EcucBooleanParamDef defaultValue = true

IKEConnectionId: EcucIntegerParamDef min = 0 max = 4294967295

> EcucFloatParamDef min = 0 max = 1000000000 defaultValue = 86400

> > +destination

+destination

+destination

+subContainer

+subContainer

+destination

+subContainer

IKEDpdDelay: defaultValue = 0

+parameter

+parameter

defaultValue = 30 IKEIkeLifetime:

+parameter

<span id="page-264-0"></span>**10.2.66 IKEConnection**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00060] Parameter Name** IKEConnectionId **Parent Container** [IKEConnection](#page-264-1)

**Description** Identifier of the connection.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IKE\_00056] Container Name** IKEConnection **Parent Container** [IKEConnections](#page-259-1)

**SWS Item [ECUC\_IKE\_00058] Parameter Name** IKEAutostart **Parent Container** [IKEConnection](#page-264-1)

**Type** EcucBooleanParamDef

**Description** Container for configuration of IKE connection.

the module.

<span id="page-264-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** If enabled, IKE wil automatically initiate an IKE SA on this connection after start-up of

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

265 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**SWS Item [ECUC\_IKE\_00063] Parameter Name** IKEDpdDelay **Parent Container** [IKEConnection](#page-264-1)

**Type** EcucFloatParamDef **Range** [0 .. 1000000000]

**Multiplicity** 1

**Default value** 30 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** 86400 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 600 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00065] Parameter Name** IKEIkeMarginTime **Parent Container** [IKEConnection](#page-264-1)

**Type** EcucFloatParamDef **Range** [10 .. 1000000000]

**SWS Item [ECUC\_IKE\_00064] Parameter Name** IKEIkeLifetime **Parent Container** [IKEConnection](#page-264-1)

**Type** EcucFloatParamDef **Range** [0 .. 1000000000]

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Specifies the interval in which Dead Peer Detection (DPD) packets shall be sent in the

absence of other traffic Set to 0 to disable sending DPD packets.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the time after which an IKE SA is terminated. Set to 0 if IKE SA never expires.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies how many seconds before expiry an IKE SA should be renegotiated.

5

266 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The remote address is the IP address of the ECU which a IKE connection shall be established with, e.g. 192.168.50.101.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The remote port is the UDP port of the ECU which a IKE connection shall be

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

267 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

established with.

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535 **Default value** 500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00057] Parameter Name** IKERemotePort **Parent Container** [IKEConnection](#page-264-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00059] Parameter Name** IKERemoteAddress **Parent Container** [IKEConnection](#page-264-1)

**Type** EcucStringParamDef

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_IKE\_00067] Parameter Name** IKEECUCertificateRef **Parent Container** [IKEConnection](#page-264-1)

**Type** Reference to [IKECertificate](#page-294-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00088] Parameter Name** IKEECUPreSharedKeyRef

**Description** The ECU's pre-shared key.

**Type** Symbolic name reference to CsmKey

**Parent Container** [IKEConnection](#page-264-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00089]**

**Parent Container** [IKEConnection](#page-264-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** IKERemotePreSharedKeyRef

**Type** Symbolic name reference to CsmKey

connection setup.

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** The ECU certificate is the end-entity certificate. The referenced certificate is the ECU

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced key is the key which is used to identify the remote ECU during the IKE

**Link time** –

**Post-build time** –

**Link time** –

5

268 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

connection setup.

certificate which cortains the public key used for authentication during the IKE

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

trusted Certification Authorities during the IKE connection setup.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced certificate is the Trust Anchor certificate which is used to identify the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

269 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[IKESession](#page-269-1) 1..255 Container for configuration of IKE session.

**Description** IP address table identifier assigned by TCP/IP stack.

**Type** Symbolic name reference to [TcpIpLocalAddr](#page-180-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00066] Parameter Name** IKETcpIpLocalAddressRef

**Parent Container** [IKEConnection](#page-264-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00068]**

**Parent Container** [IKEConnection](#page-264-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Parameter Name** IKETrustAnchorCertificateRef

**Type** Reference to [IKECertificate](#page-294-1)

**Container Name Multiplicity Scope / Dependency**

<span id="page-269-0"></span>**10.2.67 IKESession**

**SWS Item [ECUC\_IKE\_00069]**

**Description** Container for configuration of IKE session.

**Container Name Multiplicity Scope / Dependency**

+parameter

+parameter

+reference

<span id="page-269-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[IKEChildSaProposal](#page-270-1) 1..65536 Container for configuration of IKE Authentication Header (AH) or

[IKEIkeSaProposal](#page-272-1) 1..\* Container for configuration of IKE IKE Security Association

Proposals.

Proposal. [IKESignatureAuthenticationVariant](#page-274-1) 1..\* Defining variants for the IKEv2 Authentication Method "Digitial Signature".

> IKESecurityProtocol: EcucEnumerationParamDef defaultValue = IKE\_PROTOCOL\_AH

IKEUseExtendedSequenceNumbers: EcucBooleanParamDef defaultValue = true

+destination +reference

**Figure 10.46: IKEChildSaProposal**

270 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEIntegTransformRef: EcucReferenceDef

IKEEncrTransformRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

Encapsulating Security Payload (ESP) Security Association

+literal

+literal

IKE\_PROTOCOL\_AH: EcucEnumerationLiteralDef

IKE\_PROTOCOL\_ESP: EcucEnumerationLiteralDef

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIpIpSec) TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from TcpIpIpSec)

+destination

**Container Name** IKESession **Parent Container** [IKEConnection](#page-264-1)

> IKEChildSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

<span id="page-270-0"></span>**10.2.68 IKEChildSaProposal**

**SWS Item [ECUC\_IKE\_00070] Container Name** IKEChildSaProposal

**SWS Item [ECUC\_IKE\_00074] Parameter Name** IKESecurityProtocol **Parent Container** [IKEChildSaProposal](#page-270-1)

**Type** EcucEnumerationParamDef

**Default value** [IKE\\_PROTOCOL\\_AH](#page-270-2)

**Range** IKE\_PROTOCOL\_AH –

**Description** Container for configuration of IKE Authentication Header (AH) or Encapsulating

**Link time** –

**Post-build time** –

<span id="page-270-2"></span>IKE\_PROTOCOL\_ESP –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Whether this Child SA should use Extended Sequence Numbers (ESN), i.e., 64-Bit instead of 32-Bit sequence numbers.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

271 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The security protocol (i.e., AH or ESP) to be used for this Child SA.

<span id="page-270-1"></span>Security Payload (ESP) Security Association Proposals.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [IKESession](#page-269-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00075]**

**Parent Container** [IKEChildSaProposal](#page-270-1)

**Type** EcucBooleanParamDef

**Parameter Name** IKEUseExtendedSequenceNumbers

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

4

Leave empty for AH and ESP in authentication-only mode.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

272 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The referenced Integrity Algorithm is added to this proposal.

**Description** The referenced Encryption Algorithm is added to this proposal.

**Type** Reference to [TcpIpEncryptionAlgorithm](#page-238-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00076] Parameter Name** IKEIntegTransformRef **Parent Container** [IKEChildSaProposal](#page-270-1)

**Type** Reference to [TcpIpIntegrityAlgorithm](#page-242-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00077] Parameter Name** IKEEncrTransformRef **Parent Container** [IKEChildSaProposal](#page-270-1)

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

IKEIkeSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-272-0"></span>**10.2.69 IKEIkeSaProposal**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**SWS Item [ECUC\_IKE\_00071] Container Name** IKEIkeSaProposal **Parent Container** [IKESession](#page-269-1)

**SWS Item [ECUC\_IKE\_00082] Parameter Name** IKEDhTransformRef **Parent Container** [IKEIkeSaProposal](#page-272-1)

**Type** Reference to [IKEDhTransform](#page-280-1)

IKEEncrTransformRef: EcucReferenceDef

IKEPrfTransformRef: EcucReferenceDef

+reference

+reference

**Description** Container for configuration of IKE IKE Security Association Proposal.

**Link time** –

**Post-build time** –

**Description** The referenced Diffie-Hellman Group Transform is added to this proposal.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

273 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+reference

IKEIntegTransformRef: EcucReferenceDef

+reference +destination

IKEDhTransformRef: EcucReferenceDef

**Figure 10.47: IKEIkeSaProposal**

<span id="page-272-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_IKE\_00079] Parameter Name** IKEEncrTransformRef **Parent Container** [IKEIkeSaProposal](#page-272-1)

**Type** Reference to [IKEEncrTransform](#page-283-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00080] Parameter Name** IKEPrfTransformRef **Parent Container** [IKEIkeSaProposal](#page-272-1)

**Type** Reference to [IKEPrfTransform](#page-290-1)

**SWS Item [ECUC\_IKE\_00081] Parameter Name** IKEIntegTransformRef **Parent Container** [IKEIkeSaProposal](#page-272-1)

**Type** Reference to [IKEIntegTransform](#page-287-1)

**Description** The referenced Encryption Algorithm Transform is added to this proposal.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced Integrity Algorithm Transform is added to this proposal.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced Pseudorandom Function Transform is added to this proposal.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

274 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IKE\_SIGNATURE\_RSA\_ENCRYPTION: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_RSASSA\_PSS: EcucEnumerationLiteralDef

> IKE\_HASH\_ALGO\_SHA1: EcucEnumerationLiteralDef

IKE\_HASH\_ALGO\_SHA2\_256: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

+destination

+destination

IKE\_HASH\_ALGO\_SHA2\_384: EcucEnumerationLiteralDef

IKE\_HASH\_ALGO\_SHA2\_512: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_ECDSA: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_DSA: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**No Included Containers**

IKESignatureAuthenticationVariant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKESignatureAlgorithm: EcucEnumerationParamDef defaultValue = IKE\_SIGNATURE\_ECDSA

IKEHashAlgorithm: EcucEnumerationParamDef defaultValue = IKE\_HASH\_ALGO\_SHA1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

<span id="page-274-0"></span>**10.2.70 IKESignatureAuthenticationVariant**

**Container Name** IKESignatureAuthenticationVariant

**SWS Item [ECUC\_IKE\_00072]**

**Parent Container** [IKESession](#page-269-1)

**Post-Build Variant Multiplicity** false

+reference

+parameter

IKESignatureLength: EcucIntegerParamDef min = 64 max = 1024 defaultValue = 96

> IKESignatureGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

> IKESignatureVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

**Description** Defining variants for the IKEv2 Authentication Method "Digitial Signature".

**Link time** –

<span id="page-274-1"></span>5

275 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Figure 10.48: IKESignatureAuthenticationVariant**

4

**Post-build time** –

<span id="page-275-0"></span>IKE\_HASH\_ALGO\_SHA1 – IKE\_HASH\_ALGO\_SHA2\_256 – IKE\_HASH\_ALGO\_SHA2\_384 –

IKE\_HASH\_ALGO\_SHA2\_512 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

IKE\_SIGNATURE\_DSA – IKE\_SIGNATURE\_ECDSA – IKE\_SIGNATURE\_RSASSA\_PSS –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

276 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Signature Algorithm. Please adapt to the referenced Csm jobs.

IKE\_SIGNATURE\_RSA\_

ENCRYPTION

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-275-1"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Pre-hashing Algorithm. Please adapt to the referenced Csm jobs.

**Configuration Parameters**

**Range**

**Range**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00083] Parameter Name** IKESignatureAlgorithm

**Parent Container** [IKESignatureAuthenticationVariant](#page-274-1)

**Type** EcucEnumerationParamDef

**Default value** [IKE\\_SIGNATURE\\_ECDSA](#page-275-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IKE\_00084] Parameter Name** IKEHashAlgorithm

**Parent Container** [IKESignatureAuthenticationVariant](#page-274-1)

**Type** EcucEnumerationParamDef

**Default value** [IKE\\_HASH\\_ALGO\\_SHA1](#page-275-0)

**SWS Item [ECUC\_IKE\_00085] Parameter Name** IKESignatureLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 64 .. 1024 **Default value** 96 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00087] Parameter Name** IKESignatureVerifyJobRef

**Parent Container** [IKESignatureAuthenticationVariant](#page-274-1)

**Type** Symbolic name reference to CsmJob

**SWS Item [ECUC\_IKE\_00086]**

**Parameter Name** IKESignatureGenerateJobRef **Parent Container** [IKESignatureAuthenticationVariant](#page-274-1)

**Type** Symbolic name reference to CsmJob

**Parent Container** [IKESignatureAuthenticationVariant](#page-274-1)

**Description** The length of a signature generated by the configured generation job and verified by

E.g. 64 for ECDSA-256 or 96 for ECDSA-386.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced Csm job is used for the execution of the CsmSignatureGenerate primitive needed for this transform.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced Csm job is used for the execution of the CsmSignatureVerify primitive

5

277 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

needed for this transform.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the configured verification job.

4

**Pre-compile time** X All Variants

+subContainer

+subContainer

+subContainer

<span id="page-277-1"></span>**Figure 10.49: IKETransforms**

[IKEDhTransform](#page-280-1) 1..\* Container for configuration of Diffie-Hellman Group Transform. [IKEEncrTransform](#page-283-1) 1..\* Container for configuration of Encryption Algorithm Transform. [IKEIntegTransform](#page-287-1) 1..\* Container for configuration of Integrity Algorithm Transform. [IKEPrfTransform](#page-290-1) 1..\* Container for configuration of Pseudorandom Function

Transform.

278 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

IKETransforms: EcucParamConfContainerDef

**Value Configuration Class**

**No Included Containers**

<span id="page-277-0"></span>**10.2.71 IKETransforms**

**Parent Container** [IKE](#page-251-1)

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_IKE\_00004] Container Name** IKETransforms

**Description** Container for configuration of IKE transforms.

**Container Name Multiplicity Scope / Dependency**

**Scope / Dependency** scope: local

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from Csm)

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 (from Csm)

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_DH\_256\_BIT\_RANDOM\_ECP\_GROUP

IKEKeyRef: EcucReferenceDef requiresSymbolicNameValue = true +reference +destination

+parameter +parameter

**Figure 10.50: IKEDhTransform**

279 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKE\_TRANSFORM\_DH\_768\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_1536\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_3072\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_4096\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_256\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_192\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_224\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_384\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_521\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKETransformId: EcucEnumerationParamDef

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP\_WITH\_160\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_WITH\_224\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_WITH\_256\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

**Figure 10.51: IKEEDhTransformIKETransformId**

280 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+literal

IKE\_TRANSFORM\_DH\_6144\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_8192\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP224R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP256R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP384R1: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

IKE\_TRANSFORM\_DH\_BRAINPOOLP512R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_CURVE25519: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_CURVE448: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-280-0"></span>**10.2.72 IKEDhTransform**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_IKE\_00028] Container Name** IKEDhTransform **Parent Container** [IKETransforms](#page-277-1)

**SWS Item [ECUC\_IKE\_00038] Parameter Name** IKETransformId **Parent Container** [IKEDhTransform](#page-280-1)

**Description** Diffie-Hellman Group Transform ID.

**Type** EcucEnumerationParamDef

**Description** Container for configuration of Diffie-Hellman Group Transform.

**Link time** –

**Post-build time** –

IKE\_TRANSFORM\_DH\_1024\_

IKE\_TRANSFORM\_DH\_1024\_ BIT\_MODP\_GROUP\_ WITH\_160\_BIT\_PRIME\_ ORDER\_SUBGROUP

IKE\_TRANSFORM\_DH\_1536\_

IKE\_TRANSFORM\_DH\_192\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_2048\_

IKE\_TRANSFORM\_DH\_2048\_ BIT\_MODP\_GROUP\_ WITH\_224\_BIT\_PRIME\_ ORDER\_SUBGROUP

IKE\_TRANSFORM\_DH\_2048\_ BIT\_MODP\_GROUP\_ WITH\_256\_BIT\_PRIME\_ ORDER\_SUBGROUP

IKE\_TRANSFORM\_DH\_224\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_256\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_3072\_

IKE\_TRANSFORM\_DH\_384\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_4096\_

IKE\_TRANSFORM\_DH\_521\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_6144\_

5

281 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

<span id="page-280-1"></span>**Pre-compile time** X All Variants

–

–

–

–

–

–

–

–

<span id="page-280-2"></span>–

–

–

–

–

–

4

–

–

–

–

–

–

–

–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced Csm key is used for the execution of key management functions

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

282 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

needed for this transform.

IKE\_TRANSFORM\_DH\_768\_ BIT\_MODP\_GROUP

IKE\_TRANSFORM\_DH\_8192\_

BIT\_MODP\_GROUP

IKE\_TRANSFORM\_DH\_ BRAINPOOLP224R1

IKE\_TRANSFORM\_DH\_ BRAINPOOLP256R1

IKE\_TRANSFORM\_DH\_ BRAINPOOLP384R1

IKE\_TRANSFORM\_DH\_ BRAINPOOLP512R1

IKE\_TRANSFORM\_DH\_

IKE\_TRANSFORM\_DH\_

**Default value** [IKE\\_TRANSFORM\\_DH\\_256\\_BIT\\_RANDOM\\_ECP\\_GROUP](#page-280-2)

CURVE25519

CURVE448

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEKeyRef **Parent Container** [IKEDhTransform](#page-280-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00039]**

**Type** Symbolic name reference to CsmKey

**Multiplicity Configuration Class**

**Value Configuration Class**

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

CsmJobId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+destination

+destination

IKEDecryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

IKEEncryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

IKEKeyLength: EcucIntegerParamDef min = 0 max = 255 defaultValue = 16

+parameter +parameter

**Figure 10.52: IKEEncrTransform**

283 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

+reference

+reference

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_ENCR\_AES\_CBC

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKE\_TRANSFORM\_ENCR\_DES\_IV64: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_CBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_DES: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_3DES: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_RC5: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_IDEA: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAST: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_BLOWFISH: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_3IDEA: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_DES\_IV32: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_16: EcucEnumerationLiteralDef

IKETransformId: EcucEnumerationParamDef

+parameter

+literal +literal

+literal +literal

**Figure 10.53: IKEEncrTransformIKETransformId**

<span id="page-283-1"></span>5

284 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKE\_TRANSFORM\_ENCR\_AES\_CTR: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CHACHA20\_POLY1305: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CTR: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_8: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_12: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_16: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_8: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_12: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_16: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_8: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_12: EcucEnumerationLiteralDef

<span id="page-283-0"></span>**10.2.73 IKEEncrTransform**

**SWS Item [ECUC\_IKE\_00025] Container Name** IKEEncrTransform **Parent Container** [IKETransforms](#page-277-1)

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

–

–

–

–

–

–

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

IKE\_TRANSFORM\_ENCR\_3DES –

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

5

285 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKE\_TRANSFORM\_ ENCR\_3IDEA

**Description** Container for configuration of Encryption Algorithm Transform.

**Description** The key length of the encryption algorithm in bytes.

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_IKE\_00030] Parameter Name** IKEKeyLength **Parent Container** [IKEEncrTransform](#page-283-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 16 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_IKE\_00029] Parameter Name** IKETransformId **Parent Container** [IKEEncrTransform](#page-283-1)

**Description** Encryption Algorithm Transform ID.

<span id="page-284-0"></span>CBC

CCM\_12

CCM\_16

CCM\_8

GCM\_12

GCM\_16

CTR

**Type** EcucEnumerationParamDef

**Configuration Parameters**

4

–

–

–

–

–

–

–

–

–

–

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_

IKE\_TRANSFORM\_ENCR\_

IKE\_TRANSFORM\_ENCR\_ CAMELLIA\_CCM\_12

IKE\_TRANSFORM\_ENCR\_ CAMELLIA\_CCM\_16

IKE\_TRANSFORM\_ENCR\_ CAMELLIA\_CCM\_8

IKE\_TRANSFORM\_ENCR\_

IKE\_TRANSFORM\_ENCR\_ CHACHA20\_POLY1305

IKE\_TRANSFORM\_ENCR\_CAST –

IKE\_TRANSFORM\_ENCR\_DES – IKE\_TRANSFORM\_ENCR\_DES\_

IKE\_TRANSFORM\_ENCR\_IDEA – IKE\_TRANSFORM\_ENCR\_RC5 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

286 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

for this transform.

**Type** Symbolic name reference to CsmJob

**Description** The referenced Csm job is used for the execution of the CsmDecrypt primitive needed

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IKE\_TRANSFORM\_ENCR\_DES\_

GCM\_8

BLOWFISH

CAMELLIA\_CBC

CAMELLIA\_CTR

IV32

IV64

**Default value** [IKE\\_TRANSFORM\\_ENCR\\_AES\\_CBC](#page-284-0)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00032] Parameter Name** IKEDecryptJobRef **Parent Container** [IKEEncrTransform](#page-283-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** The referenced Csm job is used for the execution of the CsmEncrypt primitive needed

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

287 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

for this transform.

**Type** Symbolic name reference to CsmJob

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00031] Parameter Name** IKEEncryptJobRef **Parent Container** [IKEEncrTransform](#page-283-1)

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_96: EcucEnumerationLiteralDef

+destination

+destination

IKEGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+reference

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.54: IKEIntegTransform**

<span id="page-287-1"></span>5

288 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+literal

+literal

+literal

IKEVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

> IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_DES\_MAC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_KPDK\_MD5: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_AES\_XCBC\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_128: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_160: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_256\_128: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_384\_192: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_512\_256: EcucEnumerationLiteralDef

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

<span id="page-287-0"></span>**10.2.74 IKEIntegTransform**

**SWS Item [ECUC\_IKE\_00027] Container Name** IKEIntegTransform **Parent Container** [IKETransforms](#page-277-1)

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96 AUTOSAR CP R23-11

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

4

**Link time** –

**Post-build time** –

IKE\_TRANSFORM\_AUTH\_AES\_

IKE\_TRANSFORM\_AUTH\_AES\_

IKE\_TRANSFORM\_AUTH\_DES\_

IKE\_TRANSFORM\_AUTH\_

IKE\_TRANSFORM\_AUTH\_

IKE\_TRANSFORM\_AUTH\_ HMAC\_SHA1\_160

IKE\_TRANSFORM\_AUTH\_

IKE\_TRANSFORM\_AUTH\_ HMAC\_SHA2\_256\_128

IKE\_TRANSFORM\_AUTH\_ HMAC\_SHA2\_384\_192

IKE\_TRANSFORM\_AUTH\_ HMAC\_SHA2\_512\_256

IKE\_TRANSFORM\_AUTH\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

289 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

HMAC\_MD5\_128

HMAC\_MD5\_96

HMAC\_SHA1\_96

KPDK\_MD5

**Default value** [IKE\\_TRANSFORM\\_AUTH\\_AES\\_CMAC\\_96](#page-288-0)

**Pre-compile time** X All Variants

–

–

–

–

–

–

–

–

–

–

–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Container for configuration of Integrity Algorithm Transform.

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_IKE\_00037] Parameter Name** IKETransformId **Parent Container** [IKEIntegTransform](#page-287-1)

**Description** Integrity Algorithm Transform ID.

<span id="page-288-0"></span>CMAC\_96

XCBC\_96

MAC

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00036] Parameter Name** IKEGenerateJobRef **Parent Container** [IKEIntegTransform](#page-287-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Range**

4 **Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced Csm job is used for the execution of the CsmMacVerify primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

290 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

needed for this transform.

needed for this transform.

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00035] Parameter Name** IKEVerifyJobRef **Parent Container** [IKEIntegTransform](#page-287-1)

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256

+parameter

<span id="page-290-0"></span>**10.2.75 IKEPrfTransform**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IKE\_00026] Container Name** IKEPrfTransform **Parent Container** [IKETransforms](#page-277-1)

**SWS Item [ECUC\_IKE\_00033] Parameter Name** IKETransformId **Parent Container** [IKEPrfTransform](#page-290-1)

(from Csm)

IKE\_TRANSFORM\_PRF\_HMAC\_MD5: EcucEnumerationLiteralDef

+destination

IKEJobRef: EcucReferenceDef requiresSymbolicNameValue = true

> IKE\_TRANSFORM\_PRF\_HMAC\_SHA1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_TIGER: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_AES128\_XCBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_384: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.55: IKEPrfTransform**

<span id="page-290-1"></span>**Pre-compile time** X All Variants

**Description** Container for configuration of Pseudorandom Function Transform.

**Link time** –

**Post-build time** –

5

291 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_512: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_AES128\_CMAC: EcucEnumerationLiteralDef

4

–

–

–

–

–

–

–

–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IKE\_TRANSFORM\_PRF\_

IKE\_TRANSFORM\_PRF\_

IKE\_TRANSFORM\_PRF\_HMAC\_

IKE\_TRANSFORM\_PRF\_HMAC\_

IKE\_TRANSFORM\_PRF\_HMAC\_

IKE\_TRANSFORM\_PRF\_HMAC\_

IKE\_TRANSFORM\_PRF\_HMAC\_

IKE\_TRANSFORM\_PRF\_HMAC\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

292 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

needed for this transform.

AES128\_CMAC

AES128\_XCBC

MD5

SHA1

<span id="page-291-0"></span>SHA2\_256

SHA2\_384

SHA2\_512

TIGER

**Default value** [IKE\\_TRANSFORM\\_PRF\\_HMAC\\_SHA2\\_256](#page-291-0)

**Description** Pseudorandom Function Transform ID.

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEJobRef **Parent Container** [IKEPrfTransform](#page-290-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00034]**

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

AUTOSAR CP R23-11

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 (from Csm)

IKEIssuerCertificateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

KEIdentityCertificateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+parameter

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+destination

+reference

IKECertificateBufferRef: EcucReferenceDef lowerMultiplicity = 2 upperMultiplicity = 2 requiresSymbolicNameValue = true

> IKECertificate: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 65534

> > +destination

<span id="page-292-1"></span>**Figure 10.56: IKECertificates**

**Description** The maximum length of the public key in a certificate. Choose 64 for ECDSA-256, 96

5

293 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEMaxSubjectNameSize: EcucIntegerParamDef min = 32 max = 1024 defaultValue = 256

+subContainer

IKEMaxPublicKeyLength: EcucIntegerParamDef min = 64 max = 4096 defaultValue = 96

+parameter

+parameter

+reference

IKECertificates: EcucParamConfContainerDef

<span id="page-292-0"></span>**10.2.76 IKECertificates**

**Parent Container** [IKE](#page-251-1)

**Multiplicity** 1

**Configuration Parameters**

**SWS Item [ECUC\_IKE\_00005] Container Name** IKECertificates

**SWS Item [ECUC\_IKE\_00042] Parameter Name** IKEMaxPublicKeyLength

**Type** EcucIntegerParamDef

**Parent Container** [IKECertificates](#page-292-1)

**Description** Container for configuration of IKE certificates.

for ECDSA-384, etc.

(from Csm)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The maximum size of the Subject Name field in certificates.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced keys are used as buffers for temporarily storing the peer certificates.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

294 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Range** 64 .. 4096 **Default value** 96 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00041] Parameter Name** IKEMaxSubjectNameSize

**Type** EcucIntegerParamDef

**Parent Container** [IKECertificates](#page-292-1)

**Range** 32 .. 1024 **Default value** 256 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 2

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IKE\_00043] Parameter Name** IKECertificateBufferRef **Parent Container** [IKECertificates](#page-292-1)

**Type** Symbolic name reference to CsmKey

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

certificate. Use this container to configure a valid chain of certificates. The top-level certificate must be a self-signed

<span id="page-294-1"></span>container to configure a valid chain of certificates. The top-level certificate must be a

identifiy the certificate authority (CA) which is the issuer of the Identity Certificate. The

**Included Containers**

<span id="page-294-0"></span>**10.2.77 IKECertificate**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IKE\_00044] Container Name** IKECertificate **Parent Container** [IKECertificates](#page-292-1)

**SWS Item [ECUC\_IKE\_00045] Parameter Name** IKEIssuerCertificateRef

**Type** Reference to [IKECertificate](#page-294-1)

**Parent Container** [IKECertificate](#page-294-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IKECertificate](#page-294-1)

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_IKE\_00046] Parameter Name** KEIdentityCertificateRef

**Type** Symbolic name reference to CsmKey

**Container Name Multiplicity Scope / Dependency**

[IKECertificate](#page-294-1) 2..65534 Container for configuration of an identity certificate and its issuer

**Description** Container for configuration of an identity certificate and its issuer certificate. Use this

**Link time** –

**Post-build time** –

**Description** The referenced certificate is the Issuer Certificate. The Issuer Certificate is used to

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The referenced key is the Identity Certificate which is used to identifiy an entity and to associate that identiy with a public key.

5

295 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

associated public key is used for verification of the certificate.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

self-signed certificate.

certificate.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

296 of 296 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-295-0"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants