• Minor corrections and clarifications

• Error reporting scenarios update in

• DoIP - Trace links from AP to CP

• Description update of TCP retransmissions handling

• Interpretation update of [\[SWS\\_TcpIp\\_00077\]](#page-61-0)

• Editorial changes

Charging Interface

• Editorial changes

5

1 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• ARP defensive processing

• Transition OFFLINE to ONLINE

• Add [TcpIp\\_IsConnectionReady](#page-108-0)()

• Minor corrections and clarifications

• Extension of Security Events for TcpIp

• Adaptations for LSduR as lower layer

• Minor corrections and clarifications

• Wildcards descriptions improvement

• Introduction of IND, TCP window scale option, TCP SACK and TLS updates for

**Document Title** Specification of TCP/IP Stack

**Document Change History**

TcpIp

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 617

• Introduction of IdsM (DRAFT)

• Editorial changes

published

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

• TcpIp generic upper layer support (CDD)

• Introduction of IPsec

• Minor corrections and clarifications

• Minor corrections and clarifications

• Changed Document Status from Final to

• Introduction of Transport Layer Security -

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

2 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Clarifications and corrections of

• Added control functions for ARP

• Clarifications and corrections of

• Removed chapter(s) on change

requirements

requirements

• Editorial changes

documentation

• Editorial changes

4

Administration • Initial Release

3 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

AUTOSAR Release Management

AUTOSAR Release Management

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

[6 Requirements Tracing](#page-21-0) 22

[7 Functional specification](#page-24-0) 25

5 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[7.1 System Scalability](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Background & Rationale](#page-24-2) . . . . . . . . . . . . . . . . . . . . 25 [7.1.2 Requirements](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2 Internet Protocol Version 4](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.1 Internet Protocol \(IPv4\)](#page-26-2) . . . . . . . . . . . . . . . . . . . . . 27 [7.2.2 Address Resolution Protocol \(ARP\)](#page-27-0) . . . . . . . . . . . . . . 28 [7.2.3 Dynamic Configuration of IPv4 Link-Local Addresses \(Auto-IP\)](#page-29-0) 30 [7.2.4 Internet Control Message Protocol \(ICMPv4\)](#page-29-1) . . . . . . . . . 30 [7.3 Internet Protocol Version 6](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.1 Internet Protocol \(IPv6\)](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [7.3.2 Internet Control Message Protocol \(ICMPv6\)](#page-31-0) . . . . . . . . . 32 [7.3.3 Neighbor Discovery Protocol \(NDP\)](#page-32-0) . . . . . . . . . . . . . . 33 [7.4 Internet Protocol Security \(IPsec\)](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [7.5 IP Based Protocols](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.5.1 Local Address Table](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [7.5.2 User Datagram Protocol \(UDP\)](#page-35-0) . . . . . . . . . . . . . . . . . 36 [7.5.3 Transmission Control Protocol \(TCP\)](#page-35-1) . . . . . . . . . . . . . 36 [7.5.4 Transport Layer Security \(TLS\)](#page-36-0) . . . . . . . . . . . . . . . . . 37 [7.5.5 Dynamic Host Configuration Protocol](#page-45-0) . . . . . . . . . . . . . 46

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2 Applicability to car domains](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19

[5.1 LSduR](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2 EthIf](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3 EthSM](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.4 Socket Adaptor](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.5 KeyM](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6 CSM](#page-19-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.7 File structure](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.7.1 Code file structure](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.8 Version check](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

**Contents**

[7.5.5.1 Dynamic Host Configuration Protocol \(DHCPv4\)](#page-46-0) . . 47 [7.5.5.2 Dynamic Host Configuration Protocol \(DHCPv6\)](#page-46-1) . . 47

[7.6 Message Reception](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7 Message Transmission](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.8 State handling](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.8.1 State handling of PDUs](#page-58-1) . . . . . . . . . . . . . . . . . . . . . 59 [7.8.2 TCP/IP Stack state handling](#page-59-0) . . . . . . . . . . . . . . . . . . 60 [7.9 Error Classification](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.9.1 Development Errors](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [7.9.2 Runtime Errors](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.9.3 Production Errors](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.9.4 Extended Production Errors](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [7.10 Version checking](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.11 Security Events](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[8 API specification](#page-71-0) 72

6 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[8.1 Imported types](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2 Type definitions](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3 Symbol definitions](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.4 Function definitions](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.4.1 General](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.4.1.1 TcpIp\\_Init](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.4.1.2 TcpIp\\_GetVersionInfo](#page-81-0) . . . . . . . . . . . . . . . . . 82 [8.4.2 Core Communication Control](#page-82-0) . . . . . . . . . . . . . . . . . . 83 [8.4.2.1 TcpIp\\_Close](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [8.4.2.2 TcpIp\\_Bind](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [8.4.2.3 TcpIp\\_TcpConnect](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [8.4.2.4 TcpIp\\_TcpListen](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [8.4.2.5 TcpIp\\_TcpReceived](#page-86-0) . . . . . . . . . . . . . . . . . . 87 [8.4.2.6 TcpIp\\_RequestComMode](#page-86-1) . . . . . . . . . . . . . . . 87 [8.4.3 Extended Communication Control and Information](#page-88-0) . . . . . . 89 [8.4.3.1 TcpIp\\_RequestIpAddrAssignment](#page-88-1) . . . . . . . . . . 89 [8.4.3.2 TcpIp\\_ReleaseIpAddrAssignment](#page-90-0) . . . . . . . . . . . 91 [8.4.3.3 TcpIp\\_ResetIpAssignment](#page-90-1) . . . . . . . . . . . . . . . 91 [8.4.3.4 TcpIp\\_IcmpTransmit](#page-91-0) . . . . . . . . . . . . . . . . . . 92 [8.4.3.5 TcpIp\\_IcmpV6Transmit](#page-92-0) . . . . . . . . . . . . . . . . . 93 [8.4.3.6 TcpIp\\_DhcpReadOption](#page-93-0) . . . . . . . . . . . . . . . . 94 [8.4.3.7 TcpIp\\_DhcpV6ReadOption](#page-95-0) . . . . . . . . . . . . . . 96 [8.4.3.8 TcpIp\\_DhcpWriteOption](#page-96-0) . . . . . . . . . . . . . . . . 97 [8.4.3.9 TcpIp\\_DhcpV6WriteOption](#page-98-0) . . . . . . . . . . . . . . 99 [8.4.3.10 TcpIp\\_ChangeParameter](#page-99-0) . . . . . . . . . . . . . . . 100 [8.4.3.11 TcpIp\\_GetIpAddr](#page-100-0) . . . . . . . . . . . . . . . . . . . . 101 [8.4.3.12 TcpIp\\_GetPhysAddr](#page-101-0) . . . . . . . . . . . . . . . . . . 102 [8.4.3.13 TcpIp\\_GetRemotePhysAddr](#page-101-1) . . . . . . . . . . . . . . 102 [8.4.3.14 TcpIp\\_GetCtrlIdx](#page-103-0) . . . . . . . . . . . . . . . . . . . . 104 [8.4.3.15 TcpIp\\_GetArpCacheEntries](#page-103-1) . . . . . . . . . . . . . . 104

[8.4.3.16 TcpIp\\_GetNdpCacheEntries](#page-104-0) . . . . . . . . . . . . . . 105 [8.4.3.17 TcpIp\\_GetAndResetMeasurementData](#page-105-0) . . . . . . . 106 [8.4.3.18 TcpIp\\_IsConnectionReady](#page-108-1) . . . . . . . . . . . . . . . 109 [8.4.4 Transmission](#page-108-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.4.4.1 TcpIp\\_UdpTransmit](#page-108-3) . . . . . . . . . . . . . . . . . . . 109 [8.4.4.2 TcpIp\\_TcpTransmit](#page-110-0) . . . . . . . . . . . . . . . . . . . 111

> [8.7.3.3.1 <Up\\_RxIndication>](#page-120-0) . . . . . . . . . . . . . . . 121 [8.7.3.3.2 <Up\\_TcpIpEvent>](#page-120-1) . . . . . . . . . . . . . . . . 121 [8.7.3.3.3 <Up\\_TxConfirmation>](#page-121-0) . . . . . . . . . . . . . . 122 [8.7.3.3.4 <Up\\_TcpAccepted>](#page-122-0) . . . . . . . . . . . . . . . 123 [8.7.3.3.5 <Up\\_TcpConnected>](#page-122-1) . . . . . . . . . . . . . . 123 [8.7.3.3.6 <Up\\_CopyTxData>](#page-123-0) . . . . . . . . . . . . . . . 124 [8.7.3.3.7 <Up\\_LocalIpAddrAssignmentChg>](#page-124-0) . . . . . . 125

[8.7.3.4 <Up\\_IcmpMsgHandler>](#page-124-1) . . . . . . . . . . . . . . . . 125 [8.7.3.5 <Up\\_DADAddressConflict>](#page-125-0) . . . . . . . . . . . . . . 126 [8.7.3.6 <Up\\_TlsGetCurrentTime>](#page-126-0) . . . . . . . . . . . . . . . 127 [8.7.3.7 <Up\\_TlsServerGetPskIdentityHint>](#page-127-0) . . . . . . . . . . 128 [8.7.3.8 <Up\\_TlsClientGetPskIdentity >](#page-128-0) . . . . . . . . . . . . 129 [8.7.3.9 <Up\\_TlsServerGetPskIdentity>](#page-129-0) . . . . . . . . . . . . 130

[8.8 Service Interfaces](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130

[9.1 TCP Connection Setup - Client](#page-130-1) . . . . . . . . . . . . . . . . . . . . . . 131 [9.2 TCP Connection Setup - Server](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . 132 [9.3 Reception](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [9.4 Transmission TCP](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [9.5 Transmission UDP](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [9.6 Connection setup for a TLS server](#page-135-0) . . . . . . . . . . . . . . . . . . . . 136 [9.7 TLS connection assignment to socket](#page-136-0) . . . . . . . . . . . . . . . . . . . 137

[9 Sequence diagrams](#page-130-0) 131

[10 Configuration specification](#page-137-0) 138

7 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[10.1 How to read this chapter](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [10.2 Containers and configuration parameters](#page-137-2) . . . . . . . . . . . . . . . . . 138

[8.5 Callback notifications](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.5.1 TcpIp\\_RxIndication](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . 112 [8.5.2 TcpIp\\_TriggerTransmit](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . 113 [8.5.3 TcpIp\\_TxConfirmation](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [8.6 Scheduled functions](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.6.1 Terms and definitions](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . 115 [8.6.2 TcpIp\\_MainFunction](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . 116 [8.7 Expected interfaces](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.7.1 Mandatory interfaces](#page-115-2) . . . . . . . . . . . . . . . . . . . . . . 116 [8.7.2 Optional interfaces](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.7.3 Configurable interfaces](#page-117-0) . . . . . . . . . . . . . . . . . . . . . 118 [8.7.3.1 TcpIp\\_<Up>GetSocket](#page-118-0) . . . . . . . . . . . . . . . . . 119 [8.7.3.2 <Up\\_PhysAddrTableChg>](#page-119-0) . . . . . . . . . . . . . . . 120 [8.7.3.3 SocketOwner functions](#page-119-1) . . . . . . . . . . . . . . . . . 120

[10.2.1 TcpIp](#page-137-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [10.2.2 TcpIpGeneral](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [10.2.3 TcpIpIpV4General](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.2.4 TcpIpIpV6General](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . 149 [10.2.5 TcpIpSecurityEventRefs](#page-153-0) . . . . . . . . . . . . . . . . . . . . . 154 [10.2.6 TcpIpConfig](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [10.2.7 TcpIpCtrl](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [10.2.8 TcpIpCtrlRxPdu](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.2.9 TcpIpCtrlTxPdu](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . . . 165 [10.2.10 TcpIpIpVXCtrl](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [10.2.11 TcpIpIpV4Ctrl](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [10.2.12 TcpIpIpV4MtuConfig](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . 170 [10.2.13 TcpIpIpV6Ctrl](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.2.14 TcpIpIpV6MtuConfig](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . 174 [10.2.15 TcpIpDhcpServerConfig](#page-175-0) . . . . . . . . . . . . . . . . . . . . . 176 [10.2.16 TcpIpDhcpAddressAssignment](#page-177-0) . . . . . . . . . . . . . . . . . 178 [10.2.17 TcpIpDuplicateAddressDetectionConfig](#page-179-0) . . . . . . . . . . . . 180 [10.2.18 TcpIpIpConfig](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [10.2.19 TcpIpIpV4Config](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . 182 [10.2.20 TcpIpArpConfig](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . . . . 184 [10.2.21 TcpIpAutoIpConfig](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . 187 [10.2.22 TcpIpDhcpConfig](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . 188 [10.2.23 TcpIpIcmpConfig](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . . 189 [10.2.24 TcpIpIcmpMsgHandler](#page-189-0) . . . . . . . . . . . . . . . . . . . . . 190 [10.2.25 TcpIpIpFragmentationConfig](#page-190-0) . . . . . . . . . . . . . . . . . . 191 [10.2.26 TcpIpIpV6Config](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . . 194 [10.2.27 TcpIpDhcpV6Config](#page-195-0) . . . . . . . . . . . . . . . . . . . . . . . 196 [10.2.28 TcpIpIcmpV6Config](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . 199 [10.2.29 TcpIpIcmpV6MsgHandler](#page-201-0) . . . . . . . . . . . . . . . . . . . . 202 [10.2.30 TcpIpIpV6ConfigExtHeaderFilter](#page-201-1) . . . . . . . . . . . . . . . . 202 [10.2.31 TcpIpIpV6FragmentationConfig](#page-203-0) . . . . . . . . . . . . . . . . . 204 [10.2.32 TcpIpNdpConfig](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . . 208 [10.2.33 TcpIpNdpArNudConfig](#page-210-0) . . . . . . . . . . . . . . . . . . . . . 211 [10.2.34 TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-0) . . . . . . . . . . . . 219 [10.2.35 TcpIpNdpPrefixList](#page-223-0) . . . . . . . . . . . . . . . . . . . . . . . 224 [10.2.36 TcpIpNdpPrefixListEntry](#page-224-0) . . . . . . . . . . . . . . . . . . . . 225 [10.2.37 TcpIpNdpSlaacConfig](#page-226-0) . . . . . . . . . . . . . . . . . . . . . . 227 [10.2.38 TcpIpLocalAddr](#page-229-0) . . . . . . . . . . . . . . . . . . . . . . . . . 230 [10.2.39 TcpIpAddrAssignment](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . 234 [10.2.40 TcpIpStaticIpAddressConfig](#page-236-0) . . . . . . . . . . . . . . . . . . 237 [10.2.41 TcpIpNvmBlock](#page-238-0) . . . . . . . . . . . . . . . . . . . . . . . . . 239 [10.2.42 TcpIpPhysAddrConfig](#page-239-0) . . . . . . . . . . . . . . . . . . . . . . 240 [10.2.43 TcpIpPhysAddrChgHandler](#page-239-1) . . . . . . . . . . . . . . . . . . . 240 [10.2.44 TcpIpSocketOwnerConfig](#page-241-0) . . . . . . . . . . . . . . . . . . . . 242 [10.2.45 TcpIpSocketOwner](#page-242-0) . . . . . . . . . . . . . . . . . . . . . . . 243 [10.2.46 TcpIpTcpConfig](#page-249-0) . . . . . . . . . . . . . . . . . . . . . . . . . 250

8 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[10.2.47 TcpIpTcpConfigOptionFilter](#page-259-0) . . . . . . . . . . . . . . . . . . . 260 [10.2.48 TcpIpUdpConfig](#page-261-0) . . . . . . . . . . . . . . . . . . . . . . . . . 262 [10.2.49 TcpIpTlsConfig](#page-262-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 263 [10.2.50 TcpIpTlsConnectionGroup](#page-264-0) . . . . . . . . . . . . . . . . . . . 265 [10.2.51 TcpIpTlsConnection](#page-266-0) . . . . . . . . . . . . . . . . . . . . . . . 267 [10.2.52 TcpIpTlsCiphersuites](#page-274-0) . . . . . . . . . . . . . . . . . . . . . . 275 [10.2.53 TcpIpTlsCiphersuiteDefinition](#page-277-0) . . . . . . . . . . . . . . . . . . 278 [10.2.54 TcpIpTlsCiphersuiteWorker](#page-282-0) . . . . . . . . . . . . . . . . . . . 283 [10.2.55 TcpIpTlsHandshake](#page-289-0) . . . . . . . . . . . . . . . . . . . . . . . 290 [10.2.56 TcpIpTlsCertificateIdentity](#page-297-0) . . . . . . . . . . . . . . . . . . . 298 [10.2.57 TcpIpTlsPskIdentity](#page-301-0) . . . . . . . . . . . . . . . . . . . . . . . 302 [10.2.58 TcpIpIpSecConfigSet](#page-305-0) . . . . . . . . . . . . . . . . . . . . . . 306 [10.2.59 TcpIpEncryptionAlgorithm](#page-308-0) . . . . . . . . . . . . . . . . . . . . 309 [10.2.60 TcpIpEncryptionTransformJobPair](#page-310-0) . . . . . . . . . . . . . . . 311 [10.2.61 TcpIpIntegrityAlgorithm](#page-312-0) . . . . . . . . . . . . . . . . . . . . . 313 [10.2.62 TcpIpIntegrityTransformJobPair](#page-314-0) . . . . . . . . . . . . . . . . 315 [10.2.63 TcpIpSpdEntry](#page-317-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 318 [10.2.64 IKE](#page-323-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 324 [10.2.65 IKEGeneral](#page-324-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 325 [10.2.66 IKEMessageFormat](#page-326-0) . . . . . . . . . . . . . . . . . . . . . . . 327 [10.2.67 IKEConnections](#page-334-0) . . . . . . . . . . . . . . . . . . . . . . . . . 335 [10.2.68 IKEConnection](#page-340-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 341 [10.2.69 IKESession](#page-346-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 347 [10.2.70 IKEChildSaProposal](#page-347-0) . . . . . . . . . . . . . . . . . . . . . . . 348 [10.2.71 IKEIkeSaProposal](#page-350-0) . . . . . . . . . . . . . . . . . . . . . . . . 351 [10.2.72 IKESignatureAuthenticationVariant](#page-353-0) . . . . . . . . . . . . . . . 354 [10.2.73 IKETransforms](#page-357-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 358 [10.2.74 IKEDhTransform](#page-360-0) . . . . . . . . . . . . . . . . . . . . . . . . . 361 [10.2.75 IKEEncrTransform](#page-363-0) . . . . . . . . . . . . . . . . . . . . . . . . 364 [10.2.76 IKEIntegTransform](#page-367-0) . . . . . . . . . . . . . . . . . . . . . . . . 368 [10.2.77 IKEPrfTransform](#page-370-0) . . . . . . . . . . . . . . . . . . . . . . . . . 371 [10.2.78 IKECertificates](#page-373-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 374 [10.2.79 IKECertificate](#page-375-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 376 [10.3 Published Information](#page-377-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 378

[A Change history of AUTOSAR traceable items](#page-378-0) 379

9 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[lease R24-11](#page-378-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 379 [A.1.1 Added Specification Items in R24-11](#page-378-2) . . . . . . . . . . . . . . 379 [A.1.2 Changed Specification Items in R24-11](#page-378-3) . . . . . . . . . . . . 379 [A.1.3 Deleted Specification Items in R24-11](#page-378-4) . . . . . . . . . . . . . 379 [A.1.4 Added Constraints in R24-11](#page-379-0) . . . . . . . . . . . . . . . . . . 380 [A.1.5 Changed Constraints in R24-11](#page-379-1) . . . . . . . . . . . . . . . . 380 [A.1.6 Deleted Constraints in R24-11](#page-379-2) . . . . . . . . . . . . . . . . . 380

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-378-1)

<span id="page-9-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module TCP/IP.

LSduR with the Ethernet Interface (EthIf) module.

This specification describes the functionality, API and the configuration for the AU-

The AUTOSAR TCP/IP module offers functionality to send and receive Internet Protocol data. The TCP/IP Stack (TcpIp) is located between the Socket Adaptor (SoAd) and Linklayer SDU Routing Module (LSduR). The TcpIp module exchange L-SDUs via the

**Figure 1.1: Extended AUTOSAR Communication Stack**

10 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

11 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-3"></span>[2] Layered Software Architecture

<span id="page-11-2"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-4"></span>[3] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-11-5"></span>[4] Specification of Linklayer Sdu Routing Module

<span id="page-11-7"></span>[6] General Specification of Basic Software Modules

<span id="page-11-8"></span>[7] Requirements on Ethernet Support in AUTOSAR

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-11-13"></span>[12] Dynamic Configuration of IPv4 Link-Local Addresses

<span id="page-11-14"></span>[13] Requirements for Internet Hosts - Communication Layers

<span id="page-11-15"></span>[14] An Ethernet Address Resolution Protocol: Or Converting Network Protocol Addresses to 48.bit Ethernet Address for Transmission on Ethernet Hardware

12 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-11-16"></span>[15] A Standard for the Transmission of IP Datagrams over Ethernet Networks

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-11-10"></span>[9] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_KeyManager

AUTOSAR\_FO\_RS\_IPsecProtocol

<https://rfc-editor.org/rfc/rfc3927.txt>

<https://rfc-editor.org/rfc/rfc1122.txt>

<https://rfc-editor.org/rfc/rfc826.txt>

<https://rfc-editor.org/rfc/rfc791.txt>

<span id="page-11-17"></span>[16] Internet Protocol

<https://www.rfc-editor.org/info/rfc894>

AUTOSAR\_CP\_SWS\_LSduRouter

AUTOSAR\_CP\_SWS\_SocketAdaptor

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-6"></span>[5] Specification of Socket Adaptor

AUTOSAR\_CP\_RS\_Ethernet

<span id="page-11-11"></span>[10] Specification of Key Manager

<span id="page-11-12"></span>[11] Requirements on IPsec Protocol

<span id="page-11-9"></span>[8] Specification of ECU Configuration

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

13 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-12-9"></span>[26] Internet Protocol, Version 6 (IPv6) Specification <https://www.rfc-editor.org/info/rfc8200>

<span id="page-12-11"></span>[28] Transmission of IPv6 Packets over Ethernet Networks

<span id="page-12-12"></span>[29] Default Address Selection for Internet Protocol Version 6 (IPv6)

<span id="page-12-2"></span>[19] Host Extensions for IP Multicasting

<span id="page-12-3"></span>[20] Internet Control Message Protocol <https://rfc-editor.org/rfc/rfc792.txt>

Aggregation Plan

<span id="page-12-4"></span>[21] Path MTU Discovery

<span id="page-12-6"></span>[23] User Datagram Protocol

<span id="page-12-8"></span>[25] TCP Congestion Control

<span id="page-12-7"></span>[24] Transmission Control Protocol

<span id="page-12-1"></span>[18] Classless Inter-domain Routing (CIDR): The Internet Address Assignment and

<span id="page-13-0"></span>[35] Internet Control Message Protocol (ICMPv6) for the Internet Protocol Version 6

<span id="page-13-3"></span>[38] The Dynamic Host Configuration Protocol (DHCP) Client Fully Qualified Domain

<span id="page-13-4"></span>[39] The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified

<span id="page-13-7"></span>[42] IPv6 Subnet Model: The Relationship between Links and Subnet Prefixes

<span id="page-13-9"></span>[44] Definition of the Differentiated Services Field (DS Field) in the IPv4 and IPv6

<span id="page-13-11"></span>[46] Elliptic Curve Cryptography (ECC) Cipher Suites for Transport Layer Security

<span id="page-13-12"></span>[47] Recommendations for Secure Use of Transport Layer Security (TLS) and Data-

<span id="page-13-14"></span>[49] Encrypt-then-MAC for Transport Layer Security (TLS) and Datagram Transport

14 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

<https://tools.ietf.org/html/rfc8446>

<span id="page-14-0"></span>[51] Record Size Limit Extension for TLS <https://tools.ietf.org/html/rfc8449>

<span id="page-14-5"></span>[55] RFC 4302, IP Authentication Header

<span id="page-14-2"></span>[53] Dynamic Host Configuration Protocol for IPv6 (DHCPv6)

<span id="page-14-4"></span><span id="page-14-3"></span>[54] RFC 4301, Security Architecture for the Internet Protocol

[57] RFC 7296, Internet Key Exchange Protocol Version 2 (IKEv2)

Interpretation (DOI) for Internet Security Association

<span id="page-14-6"></span>[56] RFC 4303, IP Encapsulating Security Payload (ESP)

Parameters

[ters.xhtml](https://www.iana.org/assignments/bootp-dhcp-parameters/bootp-dhcp-parameters.xhtml)

(AH)

(IKE) Peers

ESP and AH

curity Payload (ESP)

Encapsulating Security Payload (ESP)

<https://www.rfc-editor.org/info/rfc7383>

<span id="page-14-17"></span><span id="page-14-16"></span>[67] RFC 6379, Suite B Cryptographic Suites for IPsec

Internet Key Exchange Protocol Version 2 (IKEv2)

(IKEv2)

<span id="page-14-1"></span>[52] Dynamic Host Configuration Protocol (DHCP) and Bootstrap Protocol (BOOTP)

[https://www.iana.org/assignments/bootp-dhcp-parameters/bootp-dhcp-parame-](https://www.iana.org/assignments/bootp-dhcp-parameters/bootp-dhcp-parameters.xhtml)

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

15 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-14-18"></span>[69] Internet Key Exchange Protocol Version 2 (IKEv2) Message Fragmentation

<span id="page-14-14"></span><span id="page-14-13"></span>[64] RFC 4494, The AES-CMAC-96 Algorithm and Its Use with IPsec

<span id="page-15-1"></span>[70] ISO 13400-2:2019 – Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Re-

AUTOSAR provides a Specification of Layered Software Architecture [\[2\]](#page-11-3), which is also

AUTOSAR provides a Specification of Linklayer SDU Routing Module (LSduR) [\[4\]](#page-11-5).

AUTOSAR provides a Specification of ECU Configuration [\[8\]](#page-11-9), which is also valid for

16 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

AUTOSAR provides a Specification of Basis Software Mode Manager [\[3\]](#page-11-4).

AUTOSAR provides a General Specification for Basic Software modules [\[6\]](#page-11-7).

AUTOSAR provides a Specification of Crypto Service Manager [\[9\]](#page-11-10).

AUTOSAR provides a Specification of Socket Adaptor [\[5\]](#page-11-6).

AUTOSAR provides a Specification of Key Manager [\[10\]](#page-11-11).

AUTOSAR provides a Specification of IPsecProtocol [\[11\]](#page-11-12).

AUTOSAR provides a Specification of Ethernet [\[7\]](#page-11-8).

lease 2019-12)

valid for TcpIp.

TcpIp.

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

IETF RFC 793 [\[24\]](#page-12-7).

<span id="page-15-0"></span>**3.2 Related specification**

<https://www.iso.org/standard/74785.html>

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

IETF RFC 4301 [\[54\]](#page-14-3).

IANA DHCP Options [\[52\]](#page-14-1).

IANA DHCPv6 Options [\[53\]](#page-14-2).

17 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

18 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

19 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

The Linklayer SDU Router is the lower layer module of the Tcp/Ip module regarding the data path (e.g. transmission/reception of PDUs). Supported MetaDataItemTypes

The Ethernet Interface is the lower layer module of the Tcp/Ip module regarding the control path (e.g. setting the local physical address of an Ethernet controller via the

The Ethernet State Manager controls the communication mode of the Tcp/Ip module by requesting communication modes from the Tcp/Ip module. Tcp/Ip notifies the EthSM

The Key Manager module provides operations for certificate handling for the TLS and

The crypto service manager allows to perform crypto job and key operations used by

20 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

EthIf (EthIf\_SetPhysAddr)), and ultimately via LSduR also for the data path.

The Socket Adaptor is the upper layer module of the Tcp/Ip module.

<span id="page-19-1"></span>**5.1 LSduR**

<span id="page-19-2"></span>**5.2 EthIf**

<span id="page-19-3"></span>**5.3 EthSM**

<span id="page-19-5"></span>**5.5 KeyM**

<span id="page-19-6"></span>**5.6 CSM**

IPsec sub module.

the TLS and IPsec sub module.

are provided/consumed by EthIf.

about communication mode changes.

<span id="page-19-4"></span>**5.4 Socket Adaptor**

<span id="page-20-0"></span>**5.7 File structure**

<span id="page-20-1"></span>**5.7.1 Code file structure**

<span id="page-20-2"></span>**5.8 Version check**

For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral.

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

21 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-21-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [Chapter](#page-11-0) [3](#page-11-0) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_TcpIp\\_00353\]](#page-33-1)

[\[SWS\\_TcpIp\\_00355\]](#page-33-2)

[\[SWS\\_TcpIp\\_00355\]](#page-33-2)

[\[SWS\\_TcpIp\\_00355\]](#page-33-2)

[\[SWS\\_TcpIp\\_00356\]](#page-33-3)

[\[SWS\\_TcpIp\\_00353\]](#page-33-1)

[\[SWS\\_TcpIp\\_00357\]](#page-34-2)

[\[SWS\\_TcpIp\\_00357\]](#page-34-2)

[\[SWS\\_TcpIp\\_00356\]](#page-33-3)

[\[SWS\\_TcpIp\\_00358\]](#page-34-3)

[\[SWS\\_TcpIp\\_00396\]](#page-70-1)

[\[SWS\\_TcpIp\\_00147\]](#page-84-1)

[\[SWS\\_TcpIp\\_00254\]](#page-84-2)

[\[SWS\\_TcpIp\\_00382\]](#page-68-0) [\[SWS\\_TcpIp\\_00383\]](#page-68-1) [\[SWS\\_TcpIp\\_00384\]](#page-68-2) [\[SWS\\_TcpIp\\_00385\]](#page-68-3) [\[SWS\\_TcpIp\\_00386\]](#page-68-4) [\[SWS\\_TcpIp\\_00387\]](#page-68-5) [\[SWS\\_TcpIp\\_00388\]](#page-69-0) [\[SWS\\_TcpIp\\_00389\]](#page-70-0) [\[SWS\\_TcpIp\\_00394\]](#page-69-1) [\[SWS\\_TcpIp\\_00395\]](#page-69-2)

[\[SWS\\_TcpIp\\_00277\]](#page-29-3) [\[SWS\\_TcpIp\\_00297\]](#page-29-4)

[\[SWS\\_TcpIp\\_00279\]](#page-50-1) [\[SWS\\_TcpIp\\_00280\]](#page-54-0)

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

<span id="page-21-14"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_TcpIp\\_00361\]](#page-67-3) [\[SWS\\_TcpIp\\_00362\]](#page-67-4)

<span id="page-21-13"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_TcpIp\\_00282\]](#page-66-1) [\[SWS\\_TcpIp\\_00283\]](#page-126-1)

5

22 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-21-2"></span>**[RS\_IPSEC\_00004]** The Internet Key Exchange (IKEv2)

<span id="page-21-4"></span>**[RS\_IPSEC\_00010]** IKEv2 shall support periodic

<span id="page-21-5"></span>**[RS\_IPSEC\_00011]** IKEv2 shall support a seamless

<span id="page-21-6"></span>**[RS\_IPSEC\_00013]** IKEv2 shall support dead peer detection

<span id="page-21-7"></span>**[RS\_IPSEC\_00014]** IKEv2 shall support authentication

<span id="page-21-3"></span>**[RS\_IPSEC\_00021]** All algorithms which are classified as

<span id="page-21-9"></span>**[RS\_IPSEC\_00022]** IPsec's Security Policy Database

ranges

BYPASS

<span id="page-21-8"></span>**[RS\_IPSEC\_00025]** IPsec's Peer Authorization Database

with X.509v3

negotiations

<span id="page-21-10"></span>**[RS\_IPSEC\_00023]** IPsec's Security Policy Database

<span id="page-21-11"></span>**[RS\_IPSEC\_00027]** It shall be possible to define the

<span id="page-21-15"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-21-1"></span>**[SRS\_Eth\_00016]** ICMPv4 shall be implemented

<span id="page-21-16"></span>**[SRS\_Eth\_00045]** TCPIP automatic IP address

<span id="page-21-12"></span>**[SRS\_Eth\_00019]** TCP and UDP related requirement

implemented

assignment

digital signatures

supported by IKEv2

[\[SWS\\_TCPIP\\_00020\]](#page-96-1) [\[SWS\\_TCPIP\\_00190\]](#page-98-1) [\[SWS\\_TcpIp\\_00243\]](#page-97-0) [\[SWS\\_TcpIp\\_00244\]](#page-97-1) [\[SWS\\_TcpIp\\_00245\]](#page-97-2) [\[SWS\\_TcpIp\\_00246\]](#page-97-3) [\[SWS\\_TcpIp\\_00247\]](#page-97-4) [\[SWS\\_TcpIp\\_00248\]](#page-98-2) [\[SWS\\_TcpIp\\_00249\]](#page-98-3) [\[SWS\\_TcpIp\\_00250\]](#page-99-1) [\[SWS\\_TcpIp\\_00251\]](#page-99-2) [\[SWS\\_TcpIp\\_00252\]](#page-99-3)

[\[SWS\\_TCPIP\\_00040\]](#page-93-1) [\[SWS\\_TCPIP\\_00189\]](#page-95-1) [\[SWS\\_TcpIp\\_00233\]](#page-94-0) [\[SWS\\_TcpIp\\_00234\]](#page-94-1) [\[SWS\\_TcpIp\\_00235\]](#page-94-2) [\[SWS\\_TcpIp\\_00236\]](#page-94-3) [\[SWS\\_TcpIp\\_00237\]](#page-94-4) [\[SWS\\_TcpIp\\_00238\]](#page-95-2) [\[SWS\\_TcpIp\\_00239\]](#page-95-3) [\[SWS\\_TcpIp\\_00240\]](#page-96-2) [\[SWS\\_TcpIp\\_00241\]](#page-96-3) [\[SWS\\_TcpIp\\_00242\]](#page-96-4)

[\[SWS\\_TcpIp\\_00216\]](#page-91-1) [\[SWS\\_TcpIp\\_00217\]](#page-91-2) [\[SWS\\_TcpIp\\_00218\]](#page-45-2) [\[SWS\\_TcpIp\\_00219\]](#page-34-4)

[\[SWS\\_TcpIp\\_00164\]](#page-32-1) [\[SWS\\_TcpIp\\_00263\]](#page-32-2) [\[SWS\\_TcpIp\\_00264\]](#page-32-3) [\[SWS\\_TcpIp\\_00281\]](#page-32-4)

[\[SWS\\_TcpIp\\_00282\]](#page-66-1) [\[SWS\\_TcpIp\\_00283\]](#page-126-1)

[\[SWS\\_TcpIp\\_00162\]](#page-31-1) [\[SWS\\_TcpIp\\_00269\]](#page-31-2)

[\[SWS\\_TcpIp\\_00267\]](#page-54-1) [\[SWS\\_TcpIp\\_00268\]](#page-54-2)

[\[SWS\\_TcpIp\\_00278\]](#page-31-3) [\[SWS\\_TcpIp\\_00298\]](#page-31-4)

[\[SWS\\_TCPIP\\_00018\]](#page-118-1) [\[SWS\\_TCPIP\\_00223\]](#page-120-2) [\[SWS\\_TCPIP\\_00224\]](#page-120-3) [\[SWS\\_TCPIP\\_00225\]](#page-121-1) [\[SWS\\_TCPIP\\_00226\]](#page-122-2) [\[SWS\\_TCPIP\\_00227\]](#page-122-3) [\[SWS\\_TCPIP\\_00228\]](#page-123-1) [\[SWS\\_TCPIP\\_00229\]](#page-124-2) [\[SWS\\_TcpIp\\_00220\]](#page-119-2) [\[SWS\\_TcpIp\\_00221\]](#page-119-3)

[\[SWS\\_TcpIp\\_00260\]](#page-48-0) [\[SWS\\_TcpIp\\_00261\]](#page-32-5) [\[SWS\\_TcpIp\\_00262\]](#page-32-6) [\[SWS\\_TcpIp\\_00266\]](#page-49-0) [\[SWS\\_TcpIp\\_00370\]](#page-28-0) [\[SWS\\_TcpIp\\_00371\]](#page-28-1)

[\[SWS\\_TCPIP\\_00255\]](#page-64-1) [\[SWS\\_TcpIp\\_00256\]](#page-65-0) [\[SWS\\_TcpIp\\_00257\]](#page-65-1) [\[SWS\\_TcpIp\\_00258\]](#page-65-2)

[\[SWS\\_TcpIp\\_00284\]](#page-106-0) [\[SWS\\_TcpIp\\_00286\]](#page-106-1) [\[SWS\\_TcpIp\\_00287\]](#page-106-2) [\[SWS\\_TcpIp\\_00288\]](#page-106-3) [\[SWS\\_TcpIp\\_00289\]](#page-107-0) [\[SWS\\_TcpIp\\_00290\]](#page-107-1) [\[SWS\\_TcpIp\\_00291\]](#page-107-2) [\[SWS\\_TcpIp\\_00292\]](#page-107-3) [\[SWS\\_TcpIp\\_00293\]](#page-107-4) [\[SWS\\_TcpIp\\_00294\]](#page-107-5) [\[SWS\\_TcpIp\\_00295\]](#page-106-4) [\[SWS\\_TcpIp\\_00296\]](#page-50-2)

[\[SWS\\_TcpIp\\_00222\]](#page-118-2)

[\[SWS\\_TcpIp\\_00063\]](#page-36-1)

[\[SWS\\_TcpIp\\_00265\]](#page-33-4)

[\[SWS\\_TcpIp\\_00259\]](#page-65-3)

[\[SWS\\_TcpIp\\_00311\]](#page-41-0)

5

23 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

<span id="page-22-5"></span>**[SRS\_Eth\_00087]** Semi-Static Auto-Configuration [\[SWS\\_TcpIp\\_00058\]](#page-46-2) [\[SWS\\_TcpIp\\_00201\]](#page-45-1)

<span id="page-22-8"></span>**[SRS\_Eth\_00088]** DHCP Server [\[SWS\\_TcpIp\\_00058\]](#page-46-2) [\[SWS\\_TcpIp\\_00200\]](#page-45-3)

**Requirement Description Satisfied by**

received DHCP options field

shall be implemented according to

Detection (DAD) for IPv6 shall be implemented according to IETF RFC

shall be implemented according to

shall be implemented according to

algorithm according to IETF RFC 896

Subnet Prefixes shall be considered according to IETF RFC 5942

report relevant runtime errors from

measurement counter values

communication patterns

the used protocols

according to IETF RFC 4443

<span id="page-22-14"></span>**[SRS\_Eth\_00065]** An API shall be available to fill DHCP options field

<span id="page-22-13"></span>**[SRS\_Eth\_00066]** An API shall be available to read any

<span id="page-22-3"></span>**[SRS\_Eth\_00090]** The Neighbor Discovery Protocol

<span id="page-22-12"></span>**[SRS\_Eth\_00091]** The Optimistic Duplicate Address

4429

<span id="page-22-1"></span>**[SRS\_Eth\_00092]** The IPv6 Addressing Architecture

<span id="page-22-10"></span>**[SRS\_Eth\_00097]** The Path MTU Discovery for IPv6

<span id="page-22-2"></span>**[SRS\_Eth\_00098]** ICMPv6 shall be implemented

<span id="page-22-6"></span>**[SRS\_Eth\_00109]** TCP shall support the Nagle

<span id="page-22-4"></span>**[SRS\_Eth\_00110]** The Relationship between Links and

<span id="page-22-11"></span>**[SRS\_Eth\_00112]** Ethernet-related BSW modules shall

<span id="page-22-9"></span>**[SRS\_Eth\_00129]** The TCPIP shall support access to

<span id="page-22-7"></span>**[SRS\_Eth\_00134]** Configuration of ciphersuites for TLS connections

<span id="page-22-0"></span>**[SRS\_Eth\_00111]** Robustness against unexpected

<span id="page-22-15"></span>**[SRS\_Eth\_00103]** TcpIp shall support generic upper layers

IETF RFC 4861

IETF RFC 4291

IETF RFC 1981

4

[\[SWS\\_TcpIp\\_00326\]](#page-45-4)

[\[SWS\\_TcpIp\\_00327\]](#page-45-5)

[\[SWS\\_TcpIp\\_00304\]](#page-38-0)

[\[SWS\\_TcpIp\\_00325\]](#page-44-0)

[\[SWS\\_TcpIp\\_00352\]](#page-33-5)

[\[SWS\\_TcpIp\\_00352\]](#page-33-5)

[\[SWS\\_TcpIp\\_00352\]](#page-33-5)

[\[SWS\\_TcpIp\\_00352\]](#page-33-5)

[\[SWS\\_TcpIp\\_00401\]](#page-56-0) [\[SWS\\_TcpIp\\_00402\]](#page-57-0) [\[SWS\\_TcpIp\\_00403\]](#page-57-1) [\[SWS\\_TcpIp\\_00404\]](#page-57-2) [\[SWS\\_TcpIp\\_00405\]](#page-58-2) [\[SWS\\_TcpIp\\_00406\]](#page-58-3) [\[SWS\\_TcpIp\\_00407\]](#page-59-1) [\[SWS\\_TcpIp\\_00408\]](#page-59-2) [\[SWS\\_TcpIp\\_00409\]](#page-59-3) [\[SWS\\_TcpIp\\_00410\]](#page-59-4) [\[SWS\\_TcpIp\\_00411\]](#page-47-1) [\[SWS\\_TcpIp\\_00412\]](#page-47-2) [\[SWS\\_TcpIp\\_00413\]](#page-66-2) [\[SWS\\_TcpIp\\_00414\]](#page-66-3) [\[SWS\\_TcpIp\\_00415\]](#page-112-1) [\[SWS\\_TcpIp\\_00416\]](#page-113-1) [\[SWS\\_TcpIp\\_00417\]](#page-113-2) [\[SWS\\_TcpIp\\_00418\]](#page-113-3) [\[SWS\\_TcpIp\\_00419\]](#page-114-2) [\[SWS\\_TcpIp\\_00420\]](#page-114-3)

[\[SWS\\_TCPIP\\_91013\]](#page-127-1) [\[SWS\\_TCPIP\\_91014\]](#page-128-1) [\[SWS\\_TCPIP\\_91015\]](#page-129-2) [\[SWS\\_TcpIp\\_00325\]](#page-44-0)

[\[SWS\\_TcpIp\\_00300\]](#page-37-0) [\[SWS\\_TcpIp\\_00302\]](#page-37-1)

**Requirement Description Satisfied by**

can be opened in parallel shall be

possible using custom software.

requirements as defined in IETF RFC 5246 for version 1.2 or higher

cryptography as defined in IETF RFC

pre-shared keys as defined in IETF

implemented according to IETF RFC

shall be implemented according to

(ESP) shall be implemented according to IETF RFC 4303

Protocol shall be implemented according to IETF RFC 7296

**Table 6.1: Requirements Tracing**

24 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

based communication

Internet Protocol shall be

<span id="page-23-8"></span>**[SRS\_Eth\_00135]** The number of TLS connections that

<span id="page-23-9"></span>**[SRS\_Eth\_00136]** The size of a TLS fragment length

<span id="page-23-4"></span>**[SRS\_Eth\_00138]** TLS shall support at least basic

<span id="page-23-5"></span>**[SRS\_Eth\_00139]** TLS shall support elliptic curve

<span id="page-23-6"></span>**[SRS\_Eth\_00141]** TLS shall support the use of

4492

<span id="page-23-0"></span>**[SRS\_Eth\_00142]** The Security Architecture for the

4301

<span id="page-23-1"></span>**[SRS\_Eth\_00143]** The IP Authentication Header (AH)

<span id="page-23-2"></span>**[SRS\_Eth\_00144]** IP Encapsulating Security Payload

<span id="page-23-3"></span>**[SRS\_Eth\_00145]** The Internet Key Exchange (IKEv2)

<span id="page-23-10"></span>**[SRS\_Eth\_00187]** The TcpIp module shall support PDU

IETF RFC 4302

RFC 4279

<span id="page-23-7"></span>**[SRS\_Eth\_00137]** PSK Identity to PSK mapping shall be

configurable

shall be configurable

<span id="page-24-0"></span>**7 Functional specification**

Figure [7.1](#page-24-3) provides an architecture overview of the AUTOSAR TCP/IP stack. The TCP/IP stack consists of the sub modules within the red box. Furthermore the interac-

<span id="page-24-3"></span>**Figure 7.1: TCP/IP Architecture Overview**

**[SWS\_TcpIp\_00052]** dThe TCP/IP stack shall consist of sub modules implementing

The TcpIp module supports a variety of different use case, not all of them are required by each user. In order to achieve a scalable TcpIp Stack the protocols shall be grouped

25 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

specific functionalities defined in the subchapters below.c

IPv4 - In-Vehicle and Diagnostic Communication

<span id="page-24-1"></span>**7.1 System Scalability**

• **Scalability Class 1:**

• **Scalability Class 2:**

<span id="page-24-2"></span>**7.1.1 Background & Rationale**

according to the following scalability classes:

tion with other AUTOSAR modules (beside Dem and Det) is shown.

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

26 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• **Scalability Class 3:**

**Security Features Group:**

• TLS

• IPsec

<span id="page-26-0"></span>**7.1.2 Requirements**

Scalability Classes, column Scalability Class 1.c

Scalability Classes, column Scalability Class 2.c

<span id="page-26-1"></span>**7.2 Internet Protocol Version 4**

IETF RFC 791 (Internet Protocol of version 4).c

according to IETF RFC 4632, section 3.1.c

<span id="page-26-2"></span>**7.2.1 Internet Protocol (IPv4)**

delivery protocol.

cording to IETF RFC 894.c

Figure 3: TcpIp Scalability Classes, column Scalability Class 3.c

The following features are available for Scalability Classes 1, 2 and 3.

**[SWS\_TcpIp\_00148]** dThe TcpIp module for IPv4 - In-Vehicle and Diagnostic Communication (Scalability class 1) shall support the features listed in Figure 3: TcpIp

**[SWS\_TcpIp\_00149]** dThe TcpIp module for IPv6 - In-Vehicle and Diagnostic Communication (Scalability class 2) shall support the features listed in Figure 3: TcpIp

**[SWS\_TcpIp\_00150]** dThe TcpIp module for IPv4 and IPv6 (Dual Stack) - In-Vehicle and Diagnostic Communication (Scalability class 3) shall support the features listed in

The Internet Protocol (IP) is the main protocol of the TCP/IP stack and is responsible for delivering datagrams from a source host identified by the source address to one or multiple destination hosts identified by the destination address. IP hides the underlying physical network interface, is an unreliable, best-effort, and connectionless packet

**[SWS\_TcpIp\_00053]** dThe TcpIp shall implement the Internet Protocol as defined in

**[SWS\_TcpIp\_00095]** dThe TcpIp shall encapsulate IP packets in Ethernet frames ac-

**[SWS\_TcpIp\_00096]** dThe TcpIp shall support the identification of the network an IP address belongs to, by using a network mask (prefix) in addition to the IP address

27 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**[SWS\_TcpIp\_00102]** dThe TcpIp shall fulfill the Internet Protocol related requirements specified by IETF RFC 1122, section 3.2.1.1 (Version number), 3.2.1.2 (Checksum),

**[SWS\_TcpIp\_00097]** dThe TcpIp shall be able to transmit IP datagrams to a group of hosts identified by a single IP destination address (multicast address) according to

**[SWS\_TcpIp\_00098]** dThe TcpIp shall be able to receive multicast IP datagrams identified by a single IP destination address (multicast address) according to IETF RFC

**[SWS\_TcpIp\_00054]** dThe TcpIp shall be able to reassemble incoming datagrams that are fragmented according to IETF RFC 815 (IP Datagram Reassembly Algorithms).c

**[SWS\_TcpIp\_00231]** dThe TcpIp shall fragment oversized IPv4 frames before transmission according to the description in IETF 791 Section Fragmentation and Reassem-

**[SWS\_TcpIp\_00055]** dThe TcpIp shall discover the maximum transmission unit (MTU)

**[SWS\_TcpIp\_00056]** dThe TcpIp shall implement the Address Resolution Protocol

**[SWS\_TcpIp\_00090]** dThe TcpIp shall limit the number of ARP table (address resolution cache) entries to the number specified by the configuration parameter [TcpI-](#page-185-0)

**[SWS\_TcpIp\_00091]** dThe TcpIp shall remove entries of the ARP table if they are not used for the timeout specified by the configuration parameter [TcpIpArpTableEn](#page-185-1)[tryTimeout](#page-185-1). If [TcpIpArpTableEntryTimeout](#page-185-1) is set to INF, the TcpIp module

**[SWS\_TcpIp\_00092]** dIf [TcpIpArpDefensiveProcessing](#page-183-1) is set to FALSE, the TcpIp shall use the information from each received IP packet to update the ARP ta-

28 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

3.2.1.3 (Addressing), 3.2.1.7 (TTL), and 3.3.2 (Reassembly).c

1112, section 4 and 7.2 (excluding the requirement for IGMP).c

for a path as defined in IETF RFC 1191 (Path MTU Discovery).c

<span id="page-27-0"></span>**7.2.2 Address Resolution Protocol (ARP)**

shall never remove entries from the ARP table.c

ble in addition to received ARP packets.c

(ARP) as defined in IETF RFC 826.c

[pArpTableSizeMax](#page-185-0).c

IETF RFC 1112, section 4, 6.2, and 6.4.c

bly.c

**[SWS\_TcpIp\_00142]** dThe TcpIp shall call [Up\\_PhysAddrTableChg](#page-119-4)() directly after

• If TcpIp adds a new entry or updates an existing one, the parameter valid shall be set to TRUE and the parameters IpAddrPtr and PhysAddrPtr shall be set ac-

• In case TcpIp removes an entry, valid shall be set to FALSE and the parameters

IpAddrPtr and PhysAddrPtr shall be set according to the removed entry.

**[SWS\_TcpIp\_00350]** dAfter the transmission of an ARP request the TcpIp shall skip the transmission of any further ARP requests to the same destination within a duration of [TcpIpArpRequestTimeout](#page-184-0) seconds, according to the mechanism to prevent ARP

**[SWS\_TcpIp\_00351]** dThe TcpIp shall process received ARP packets either directly within the context of the [TcpIp\\_RxIndication](#page-111-2)() or the first subsequent [TcpIp\\_-](#page-115-3)

**[SWS\_TcpIp\_00093]** dOn assignment of a new IP address the TcpIp shall send a configurable number ([TcpIpArpNumGratuitousARPonStartup](#page-184-1)) of gratuitous ARP replies according to IETF RFC 2002, section 4.6, second indent. These announcements shall be timed according to IETF RFC 5227 section 2.3. Announcing an Ad-

dIf [TcpIpArpDefensiveProcessing](#page-183-1) is set to TRUE, the ARP shall silently discard all received ARP packets that have not been requested by a previously transmitted

dIf [TcpIpArpDefensiveProcessing](#page-183-1) is set to TRUE, the ARP shall skip the update

29 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

of the ARP table upon processing received Gratuitous ARP packets.c

flooding described in IETF RFC 1122, section 2.3.2.1 ARP Cache Validation.c

each ARP table change:

[MainFunction](#page-115-3)().c

<span id="page-28-0"></span>**[SWS\_TcpIp\_00370]**

<span id="page-28-1"></span>**[SWS\_TcpIp\_00371]**

ARP request.c

*Upstream requirements:* [SRS\\_Eth\\_00111](#page-22-0)

*Upstream requirements:* [SRS\\_Eth\\_00111](#page-22-0)

dress.c

c

cording to the new or updated entry.

<span id="page-29-0"></span>**7.2.3 Dynamic Configuration of IPv4 Link-Local Addresses (Auto-IP)**

<span id="page-29-1"></span>**7.2.4 Internet Control Message Protocol (ICMPv4)**

(Internet Control Message Protocol in version 4).c

[TcpIpIcmpEchoReplyEnabled](#page-188-1) is set to TRUE.c

*Upstream requirements:* [SRS\\_Eth\\_00016](#page-21-1)

*Upstream requirements:* [SRS\\_Eth\\_00016](#page-21-1)

[dler](#page-124-3)() is not called for this message.

<span id="page-29-2"></span>**7.3 Internet Protocol Version 6**

the Solicitation message.c

Local Addresses).c

<span id="page-29-3"></span>**[SWS\_TcpIp\_00277]**

<span id="page-29-4"></span>**[SWS\_TcpIp\_00297]**

directly.c

**[SWS\_TcpIp\_00057]** dThe TcpIp shall support the dynamic configuration of IPv4 Link Local addresses as defined in IETF RFC 3927 (Dynamic Configuration of IPv4 Link-

**[SWS\_TcpIp\_00059]** dThe TcpIp shall support the transmission and reception of Internet Control Message Protocol (ICMPv4) messages as defined in IETF RFC 792

dThe TcpIp shall only reply to ICMPv4 Echo Request Messages if they are valid and

dIf a [TcpIpIcmpMsgHandler](#page-189-1) is configured, the TcpIp shall call the respective [Up\\_-](#page-124-3) [IcmpMsgHandler](#page-124-3)() if an ICMPv4 message is received and not handled by the TcpIp

Note: For example, if the TcpIp replies to an ICMP echo request [Up\\_IcmpMsgHan-](#page-124-3)

**[SWS\_TcpIp\_00376]** dTcpIp shall process a received Inverse Neighbor Discovery (IND) Solicitation message and respond with an Advertisement message, as described in IETF RFC 3122. The neighbor cache shall be updated with the values provided in

**[SWS\_TcpIp\_00377]** dTLS shall be able to process X.509 v3 certificates and X.509

30 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

v2 certificate revocation list (CRL) profiles, as described in IETF RFC 5280.c

**[SWS\_TcpIp\_00378]** dIf [TcpIpTcpWindowScaleOptionEnabled](#page-259-1) is set to TRUE, the TCP window scale option (WSopt) and mechanism shall be supported according to IETF RFC 7323, chapter 2. The value given by [TcpIpTcpWindowScale](#page-258-0) shall be the value transmitted in SYN message and the limiting factor when replying with SYN-

**[SWS\_TcpIp\_00153]** dThe TcpIp shall support the frame format for transmission of IPv6 packets and the method of forming IPv6 link-local addresses and statelessly autoconfigured addresses on Ethernet networks as defined in IETF RFC 2464 (Transmis-

**[SWS\_TcpIp\_00154]** dThe TcpIp shall support the source address selection algorithm as defined in IETF RFC 6724 (Default Address Selection for Internet Protocol Version

**[SWS\_TcpIp\_00156]** dThe TcpIp shall support the IETF RFC 5095 (Deprecation of Type 0 Routing Headers in IPv6). The functionality provided by IPv6's Type 0 Routing Header can be exploited in order to achieve traffic amplification over a remote path for the purposes of generating denial-of-service traffic. This document updates the IPv6 specification to deprecate the use of IPv6 Type 0 Routing Headers, in light of this

**[SWS\_TcpIp\_00157]** dThe TcpIp shall support the section 5.1. Node Configuration Variables, section 5.3. Creation of Link-Local Addresses, section 5.4, Duplicate Address Detection, section 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency of the IETF RFC 4862 (IPv6 Stateless Address Autoconfiguration).c

**[SWS\_TcpIp\_00158]** dThe TcpIp shall support the Path MTU Discovery for IPv6 as defined in IETF RFC 1981 (Path MTU Discovery for IP version 6). If the max. MTU is

**[SWS\_TcpIp\_00159]** dThe TcpIp shall support the Duplicate Address Detection as defined in IETF RFC 4429 (Optimistic Duplicate Address Detection (DAD) for IPv6).c

**[SWS\_TcpIp\_00160]** dThe TcpIp shall support the basic IPv6 header and the initially defined IPv6 extension headers and options as defined in IETF RFC 8200 (Internet

31 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

used, the Path MTU Discovery shall not try to increase the value.c

6 (IPv6)). Only section 5 Source Address Selection shall be supported.c

ACK message.c

security concern.c

<span id="page-30-0"></span>**7.3.1 Internet Protocol (IPv6)**

Protocol, Version 6 (IPv6) Specification).c

sion of IPv6 Packets over Ethernet Networks).c

**[SWS\_TcpIp\_00161]** dThe TcpIp shall support the reception and reassembly of fragmented IPv6 frames according to IETF RFC 8200 Section 4.5 Fragment Header.c

**[SWS\_TcpIp\_00155]** dThe TcpIp shall support the section 4, first paragraph of the IETF RFC 5722 (Handling of Overlapping IPv6 Fragments). The IETF RFC 5722 demonstrates the security issues associated with allowing overlapping fragments and updates the IPv6 specification to explicitly forbid overlapping fragments (transmission

**[SWS\_TcpIp\_00232]** dThe TcpIp shall fragment oversized IPv6 frames before trans-

dThe TcpIp shall support the section 2, IPv6 Addressing of IETF RFC 4291 (IP Version 6 Addressing Architecture) excluding Section 2.6. Anycast Addresses. Section 2.8 A Node's Required Addresses shall be limited to the node requirements for host only.c

dThe TcpIp shall support the Section 2.6. Anycast Addresses of IETF RFC 4291 (IP

**[SWS\_TcpIp\_00163]** dThe TcpIp shall support the Internet Control Message Protocol Version 6 as defined in IETF RFC 4443 (Internet Control Message Protocol (ICMPv6)

dThe TcpIp shall only reply to ICMPv6 Echo Request Messages if they are valid and

dIf a [TcpIpIcmpV6MsgHandler](#page-201-2) is configured, the TcpIp shall call the respective [Up\\_IcmpMsgHandler](#page-124-3)() if an ICMPv6 message is received and not handled by the

32 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

mission according to IETF RFC 8200 Section 4.5 Fragment Header.c

and reception).c

<span id="page-31-1"></span>**[SWS\_TcpIp\_00162]**

<span id="page-31-2"></span>**[SWS\_TcpIp\_00269]**

<span id="page-31-3"></span>**[SWS\_TcpIp\_00278]**

<span id="page-31-4"></span>**[SWS\_TcpIp\_00298]**

TcpIp directly.c

*Upstream requirements:* [SRS\\_Eth\\_00092](#page-22-1)

*Upstream requirements:* [SRS\\_Eth\\_00092](#page-22-1)

Version 6 Addressing Architecture).c

*Upstream requirements:* [SRS\\_Eth\\_00098](#page-22-2)

*Upstream requirements:* [SRS\\_Eth\\_00098](#page-22-2)

<span id="page-31-0"></span>**7.3.2 Internet Control Message Protocol (ICMPv6)**

for the Internet Protocol Version 6 (IPv6) Specification).c

[TcpIpIcmpV6EchoReplyEnabled](#page-199-0) is set to TRUE.c

Note: For example, if the TcpIp replies to an ICMPv6 echo request [Up\\_IcmpMsgHan-](#page-124-3)

dThe TcpIp shall support the Neighbor Discovery protocol for IP Version 6 as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) except the sections 4.5 Redirect Message Format, 6.2. Router Specification, 7.2.8. Proxy Neighbor Advertise-

dThe TcpIp shall support the handling of redirect messages as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) Section 8.3. Host Specification.c

dIf [TcpIpNdpDefensiveProcessing](#page-211-0) is set to TRUE, the NDP shall silently discard all received Neighbor Advertisements that have not been requested by a previously

dIf [TcpIpNdpDefensiveProcessing](#page-211-0) is set to TRUE, the NDP shall skip the update

dThe TcpIp shall limit the number of neighbor cache entries to the number specified by the configuration parameter [TcpIpNdpMaxNeighborCacheSize](#page-212-0) ([\[ECUC\\_-](#page-212-1)

dIn case the neighbor cache is full and a new entry shall be added, the TcpIp shall drop

33 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

of the Neighbor Cache upon processing received Neighbor Solicitations.c

[dler](#page-124-3)() is not called for this message.

*Upstream requirements:* [SRS\\_Eth\\_00090](#page-22-3)

*Upstream requirements:* [SRS\\_Eth\\_00090](#page-22-3)

*Upstream requirements:* [SRS\\_Eth\\_00111](#page-22-0)

*Upstream requirements:* [SRS\\_Eth\\_00111](#page-22-0)

*Upstream requirements:* [SRS\\_Eth\\_00090](#page-22-3)

*Upstream requirements:* [SRS\\_Eth\\_00090](#page-22-3)

the oldest entry to be able to add the new entryc

transmitted Neighbor Solicitation.c

ments and 8. Redirect Function.c

<span id="page-32-1"></span>**[SWS\_TcpIp\_00164]**

<span id="page-32-4"></span>**[SWS\_TcpIp\_00281]**

<span id="page-32-5"></span>**[SWS\_TcpIp\_00261]**

<span id="page-32-6"></span>**[SWS\_TcpIp\_00262]**

<span id="page-32-2"></span>**[SWS\_TcpIp\_00263]**

<span id="page-32-3"></span>**[SWS\_TcpIp\_00264]**

[TcpIp\\_00129\]](#page-212-1))c

<span id="page-32-0"></span>**7.3.3 Neighbor Discovery Protocol (NDP)**

<span id="page-33-4"></span>**[SWS\_TcpIp\_00265]**

<span id="page-33-5"></span>**[SWS\_TcpIp\_00352]**

<span id="page-33-1"></span>**[SWS\_TcpIp\_00353]**

<span id="page-33-2"></span>**[SWS\_TcpIp\_00355]**

<span id="page-33-3"></span>**[SWS\_TcpIp\_00356]**

[cate](#page-375-1)".c

(strongswan.org) is used as reference.

the container "[IKEConnections](#page-334-1)".c

[\[11\]](#page-11-12).c

6 "Updates to RFC 4861".c

*Upstream requirements:* [SRS\\_Eth\\_00110](#page-22-4)

dThe TcpIp shall adhere to the rules defined in IETF RFC 5942 - Section 4 "Host Rules" and shall use the updated definition of "on-link" according to IETF RFC 5942 - Section

**[SWS\_TcpIp\_00165]** dIf a packet shall be transmitted to a remote host and the link layer address does not exist in the Neighbor Cache, the TcpIp shall queue this packet according to IETF RFC 4861, section 7.2.2. Sending Neighbor Solicitations, 5th para-

*Upstream requirements:* [SRS\\_Eth\\_00142,](#page-23-0) [SRS\\_Eth\\_00143,](#page-23-1) [SRS\\_Eth\\_00144,](#page-23-2) [SRS\\_Eth\\_00145](#page-23-3)

dTcpIp shall support IPsec according to AUTOSAR foundation RS\_IPsecProtocol

dIKEv2 shall be implemented according to IETF RFC 7296 and [\[RS\\_IPSEC\\_00021\]](#page-21-3) with the limitations defined in [\[RS\\_IPSEC\\_00004\]](#page-21-2). IKEv1 shall not be supported.c

Note: To ensure that IKEv2 is interoperable with the IETF IPsec standards in general and resolve any ambiguities, the open source IPsec implementation strongSwan

dThe general IKEv2 connection configuration, e.g. connection lifetime and re-keying / re-authentication timeouts, dead peer detection, may be configured via the settings in

dThe IKEv2 certificates used for for authentication with other IKEv2 nodes may be configured via the settings in the container "[IKECertificates](#page-373-1)" and "[IKECertifi-](#page-375-1)

34 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Upstream requirements:* [RS\\_IPSEC\\_00010,](#page-21-4) [RS\\_IPSEC\\_00011,](#page-21-5) [RS\\_IPSEC\\_00013](#page-21-6)

graph and transmit the packet when the address has been resolved.c

<span id="page-33-0"></span>**7.4 Internet Protocol Security (IPsec)**

*Upstream requirements:* [RS\\_IPSEC\\_00004,](#page-21-2) [RS\\_IPSEC\\_00021](#page-21-3)

*Upstream requirements:* [RS\\_IPSEC\\_00014,](#page-21-7) [RS\\_IPSEC\\_00025](#page-21-8)

<span id="page-34-2"></span>**[SWS\_TcpIp\_00357]**

<span id="page-34-3"></span>**[SWS\_TcpIp\_00358]**

*Upstream requirements:* [RS\\_IPSEC\\_00022,](#page-21-9) [RS\\_IPSEC\\_00023](#page-21-10)

container [TcpIpLocalAddr](#page-230-0) (including its subcontainers).c

be executed, disregarding all lower priority rules.c

*Upstream requirements:* [RS\\_IPSEC\\_00027](#page-21-11)

container "[IKEIkeSaProposal](#page-350-1)".c

<span id="page-34-0"></span>**7.5 IP Based Protocols**

<span id="page-34-1"></span>**7.5.1 Local Address Table**

parameter [TcpIpAddrId](#page-231-0).

[TcpIp\\_Bind](#page-83-1)().c

<span id="page-34-4"></span>**[SWS\_TcpIp\_00219]**

[questIpAddrAssignment](#page-88-2)().c

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-22-5)

store the new address in the NvMBlock.c

dThe security policy database, which defines which connections shall be protected by IPsec and by which protections, may be configured via the settings in the container ["](#page-317-1) [TcpIpSpdEntry](#page-317-1)" and "[TcpIpIpSecPriority](#page-318-0)". The IpSecPriority is used to establish the order in which the SpdEntries are checked. The first successful rule match will

dThe priority of proposed algorithms for IKEv2 handshakes may be configured in the

**[SWS\_TcpIp\_00099]** dThe TcpIp shall maintain a table of local IP addresses, which can be assigned to an EthIf controller during runtime according to the configuration

Note: Each entry of the local IP address table is uniquely identified by the configuration

**[SWS\_TcpIp\_00100]** dIn case no [TcpIpStaticIpAddressConfig](#page-236-1) is provided, the TcpIp shall enable to specify a multicast IP address during runtime via [TcpIp\\_Re-](#page-88-2)

**[SWS\_TcpIp\_00130]** dThe Local IP address used for a socket is specified via

dIf a [TcpIpAddrAssignment](#page-233-1) configured with TCPIP\_STORE is started, TcpIp shall check the NvMBlock (see [\[ECUC\\_TcpIp\\_00184\]](#page-238-1)) for a valid IP address. If a valid address is present, TcpIp shall assign this address as if it was a static address. If no valid address is present, TcpIp shall start the respective IP address assignment method related to the [TcpIpAddrAssignment](#page-233-1). Once the procedure is complete, TcpIp shall

35 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-35-0"></span>**7.5.2 User Datagram Protocol (UDP)**

(Invalid Addresses).c

as defined in IETF RFC 768 (User Datagram Protocol).c

<span id="page-35-1"></span>**7.5.3 Transmission Control Protocol (TCP)**

Strategies in TCP as defined in ETF RFC 1122:

• 4.2.3.2 When to Send an ACK Segment

• 4.2.3.3 When to Send a Window Update

<span id="page-35-2"></span>**[SWS\_TcpIp\_00390] TCP retransmission handling**

• 4.2.3.4 When to Send Data.

c

*Status:* DRAFT

**[SWS\_TcpIp\_00060]** dThe TcpIp shall implement the User Datagram Protocol (UDP)

**[SWS\_TcpIp\_00103]** dThe TcpIp shall fulfill the UDP related requirements specified by IETF RFC 1122, section 4.1.3.1 (Ports), 4.1.3.4 (UDP Checksums), and 4.1.3.6

**[SWS\_TcpIp\_00373]** dIf [TcpIpTcpSackEnabled](#page-256-0) is set to TRUE, the Selective Acknowledgement (SACK) mechanism shall be supported according to IETF RFC 2018.

**[SWS\_TcpIp\_00061]** dThe TcpIp shall implement the Transmission Control Protocol

<span id="page-35-4"></span>**[SWS\_TcpIp\_00104]** dThe TcpIp shall fulfill the TCP related requirements specified by IETF RFC 1122, section 4.2.2.3 (Window Size), 4.2.2.5 (TCP Options), 4.2.2.6 (MSS), 4.2.2.7 (Checksum), 4.2.2.9 (Initial sequence number selection), 4.2.2.10 (Simultaneous Open Attempts), 4.2.2.11 (Recovery from Old Duplicate SYN), 4.2.2.13 (Closing a Connection, excluding "half-duplex close"), 4.2.2.16 (Managing the Window), 4.2.2.17 (Probing Zero Windows), 4.2.2.18 (Passive OPEN Calls), 4.2.2.19 (TTL), 4.2.3.2 (delayed ACK), 4.2.3.6 (TCP Keep Alive), and 4.2.3.10 (Remote Address Validation).c

<span id="page-35-3"></span>**[SWS\_TcpIp\_00062]** dThe TcpIp shall support the Window and Acknowledgment

dThe TcpIp shall support the Retransmission Strategy with clamped exponential back[o](#page-256-1)ff with base 2 in TCP by using the configuration parameters [TcpIpTcpRetransmis-](#page-256-1)

36 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

If enabled, the SACK option shall be sent in the TCP handshakec

(TCP) as defined in IETF RFC 793 (Transmission Control Protocol)c

[sionTimeout](#page-256-1), [TcpIpTcpMaxRetransmissionTimeout](#page-253-0) and [TcpIpTcpMaxRtx](#page-254-0)

while excluding Jacobson's and Karn's algorithm for measuring round time trip (RTT)

dThe TcpIp shall implement the Nagle Algorithm as defined in IETF RFC 1122: 4.2.3.4

**[SWS\_TcpIp\_00064]** dThe TcpIp shall implement the congestion control strategies slow-start, congestion avoidance, fast retransmit and fast recovery as defined in IETF

**[SWS\_TcpIp\_00168]** dThe TcpIp shall support the specific algorithm for responding to partial acknowledgments as defined in IETF RFC 6582 (The NewReno Modification to TCP's Fast Recovery Algorithm).The modification shall only be used if the Fast

**[SWS\_TcpIp\_00374]** dTcpIp shall be able to process the BasicOCSPResponse according to IETF RFC 6960, section 4.2.1, sent by a TLS server in the CertificateStatus

**[SWS\_TcpIp\_00375]** dIf the parameter [TcpIpTlsRootCertUpdateCalloutFunc](#page-275-0)[tion](#page-275-0) is enabled, the callout function, provided in it's value and defined in the header file given by [TcpIpTlsRootCertUpdateCalloutHeaderFile](#page-276-0), shall be called once

**[SWS\_TcpIp\_00379]** dIf [TcpIpTlsUseExtensionMaxFragmentLength](#page-270-0) is set to TRUE then the max\_fragment\_length extension shall be used to negotiate the max. fragment length between TLS server and client according to IETF RFC 6066, chapter 4. If [TcpIpTlsUseExtensionRecordSizeLimit](#page-270-1) is set to TRUE, this extension

37 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

a new, valid, root certificate is received during TLS handshake.c

must not be sent and must be ignored on reception.c

as defined in ETF RFC 1122:

<span id="page-36-1"></span>**[SWS\_TcpIp\_00063]**

When to Send Data.c

handshake message.c

RFC 5681.c

• 4.2.2.15 Retransmission Timeout

*Upstream requirements:* [SRS\\_Eth\\_00109](#page-22-6)

• 4.2.3.1 Retransmission Timeout Calculation

Recovery strategy of IETF RFC 5681 is enabled.c

<span id="page-36-0"></span>**7.5.4 Transport Layer Security (TLS)**

and calculation of the retransmission timeout (RTO) from it.c

**[SWS\_TcpIp\_00380]** dIf [TcpIpTlsUseExtensionTrustedCAKeys](#page-271-0) is set to TRUE then the TLS client shall transmit the elements of [TcpIpTlsTrustedCAList](#page-299-0) in its ClientHello message using the trusted\_ca\_keys extension according to IETF RFC 6066, chapter 6. Each element of [TcpIpTlsTrustedCAList](#page-299-0) represents a KeyM

**[SWS\_TcpIp\_00381]** dIf [TcpIpTlsUseExtensionCertificateStatusRequest](#page-269-0) is set to TRUE the status\_request\_v2 extension shall be supported according to IETF RFC 6961. The TLS Client shall transmit a CertificateStatusRequest containing the elements of [TcpIpTlsUseExtensionTrustedCAKeys](#page-271-0) in its ClientHello message. If [TcpIpTlsUseExtensionTrustedCAKeys](#page-271-0) contains more than one element, the

dTcpIp shall support the Transport Layer Security for TCP communication according to

At least those parts from IETF RFC5246 need to be implemented that are required for a basic and compatible interoperability with other nodes without any optional extensions.

**[SWS\_TcpIp\_00301]** dFurther recommendation according to IETF RFC 7525 for a

dTLS connection requests with TLS version lower than 1.2 (IETF RFC5246) shall be disregarded respectively rejected with an alert. Thus, no backward compatibility handling to TLS versions lower than TLS 1.2 as described in IETF RFC5246, App. E shall

**[SWS\_TcpIp\_00346]** dIf the TLS connection references TlsCiphersuiteDefinition of type TLS\_VERSION\_V13, then TLS V1.3 shall be the preferred protocol version. Only if this fails and ciphersuites for TLS V1.2 are also assigned to the TLS connection, then

Info: If the TLS connection does not contain ciphersuites for TLS V1.3, then the hand-

**[SWS\_TcpIp\_00303]** dSession renegotiation shall be discarded by AUTOSAR TLS

38 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

root certificate and is referenced by [TcpIpTlsTrustedCAListEntry](#page-300-0).c

CertificateStatusRequest shall be of type ocsp\_multi.c

<span id="page-37-0"></span>**[SWS\_TcpIp\_00300]**

<span id="page-37-1"></span>**[SWS\_TcpIp\_00302]**

implementation.c

*Upstream requirements:* [SRS\\_Eth\\_00138](#page-23-4)

*Upstream requirements:* [SRS\\_Eth\\_00138](#page-23-4)

be implemented or supported.c

IETF RFC5246, at least chapters 7 and 8.c

secure TLS implementation shall be considered.c

a downgrade operation to TLS V1.2 shall be allowed.c

shake shall be initiated indicating TLS V1.2 protocol.

The KeyExchange algorithms as described in section 7.4.7 and section 8 of IETF RFC5246 depend on the ciphersuites. The necessary CSM jobs for key exchange

dIf ciphersuites for TLS include support for elliptic curves then mandatory parts of IETF

At least, the corresponding Key Exchange algorithms according to section 2 of IETF RFC 4492 have to be implemented such as ECDHE. Extensions according to section 5 only have to be supported if certificates with respective elliptic curve parameters are

<span id="page-38-1"></span>**[SWS\_TcpIp\_00329]** dThe TLS implementation must support at least one ciphersuite that corresponds to the DoIP specification ISO13400-2 so that an upper layer is able

**[SWS\_TcpIp\_00305]** dThe TLS connection shall have a configuration parameter that defines if the socket is used for TLS client or TLS server communication from the node's

**[SWS\_TcpIp\_00306]** dA TLS connection that is used for TLS server requires a refer-

In the configuration, TLS connections can be collected in [TcpIpTlsConnection-](#page-264-1)[Group](#page-264-1). If one TLS connection in a group is already active, another TLS connection of the same group shall not be activated. In other words, only one TLS connection of a group shall be active at the same time. This allows to define exclusive resources for a TLS connection group and resources for TLS connections in the same group can be

**[SWS\_TcpIp\_00315]** dA TLS Server shall request client authentication if the selected TLS connection is configured accordingly (i.e. the config parameter [TcpIpTlsUse-](#page-269-1)[ClientAuthenticationRequest](#page-269-1) is set to TRUE). In this case, a local certificate with its private key is also required for a TLS client and shall be provided to the server

**[SWS\_TcpIp\_00349]** dIf [TcpIpTlsUseExtensionRecordSizeLimit](#page-270-1) is set to TRUE then the record\_size\_limit extension shall be used to negotiate the max. fragment length between TLS server and client according to IETF RFC 8449, chapter 4.1.c

39 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

are therefore referenced in the ciphersuite configuration.

to connect such a socket to a diagnostic communication.c

ence to a local certificate with its private key.c

on demand during the TLS handshake.c

<span id="page-38-0"></span>**[SWS\_TcpIp\_00304]**

expected to be used.

perspective.c

shared.

*Upstream requirements:* [SRS\\_Eth\\_00139](#page-23-5)

RFC 4492 shall be supported accordingly.c

The assignment of TLS connections to TCP sockets is either based on static configuration (static TLS connection assignment) or done dynamically by means of an API call

**[SWS\_TcpIp\_00307]** dIn dynamic TLS connection assignment a TLS connection shall be assigned to a TCP socket through a function call to [TcpIp\\_ChangeParameter](#page-99-4)() with the ParameterId TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT. The ParameterValue of the function provides a reference to a TLS connection for this socket.c

Note: A typical approach to dynamically assign a TLS connection to a socket is during the channel set-up before a socket connection has been established. However, it shall also be possible to perform this operation after the socket connection has been established. This might be useful starting with plain text communication and later on switching to TLS encrypted communication to accomplish for e.g. a STARTTLS opera-

**[SWS\_TcpIp\_00337]** dFor dynamic TLS connection assignment via [TcpIp\\_-](#page-99-4) [ChangeParameter](#page-99-4)(), the call to [TcpIp\\_ChangeParameter](#page-99-4)() shall initiate the TLS

• a TLS Server shall wait for a ClientHello as the next message on this socket.

• after that TcpIp shall no longer pass on plain messages to upper or lower layer

The successful completion of the TLS handshake is signaled according to

**[SWS\_TcpIp\_00308]** dFor static TLS connection assignment a port and optionally an address is defined for at least one TLS connection, TCP shall check during TCP SYN (either reception or transmission of SYN) if a port assignment is available for any TLS connection and if this TLS connection is not in use. If so, the TCP shall check the ports

**[SWS\_TcpIp\_00343]** dFor static TLS connection assignment the TCP client shall check its remote port configuration when the SYN frame will be transmitted. If the TLS port configuration matches it shall assign the corresponding TLS connection to

Note: This approach rules out use cases where one client uses different TLS settings (including not using TLS at all) for different local sockets when connecting to the same

40 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

and automatically assign this TLS connection to the socket if a port matches.c

• a TLS Client shall start sending a ClientHello message.

(dynamic TLS connection assignment).

tion.

c

handshake as follows:

[\[SWS\\_TcpIp\\_00345\]](#page-40-0).

the socket.c

but pass it on to TLS.

remote listening socket. However, having one client connecting to the same remote listening socket via different local sockets using different TLS settings is deemed an

**[SWS\_TcpIp\_00344]** dFor static TLS connection assignment the TCP server shall check its local port configuration when the SYN frame is received. If the TLS port configuration matches it shall assign the corresponding TLS connection to the socket.c

Note: This approach rules out use cases where one server uses different TLS settings (including not using TLS at all) for different remote sockets but the same local listening socket. However, having one server using different TLS settings for different clients with the same listening socket is deemed an exotic use case and is thus deliberately

**[SWS\_TcpIp\_00336]** dFor static TLS connection assignment the TCP client shall initiate the TLS handshake if a TLS connection is assigned to the socket after the SYN

**[SWS\_TcpIp\_00309]** dFor static TLS connection assignment at the TCP client the interface [<Up\\_TcpConnected>](#page-122-4) shall not be called after sending the ACK of the SYN to the server. Instead, this function shall be called after the TLS handshake has been

**[SWS\_TcpIp\_00328]** dFor static TLS connection the TCP server shall expect a TLS handshake after the ACK for the SYN has been received. All incoming messages for

**[SWS\_TcpIp\_00310]** dFor static TLS connection assignment at the TCP server side the interface [<Up\\_TcpAccepted>](#page-122-5) shall not be called after the ACK has been received. Instead, this function shall be called after the TLS handshake has been finished suc-

<span id="page-40-0"></span>**[SWS\_TcpIp\_00345]** dFor both dynamic and static TLS connection assignment, the socket owner shall be informed with [<Up\\_TcpIpEvent>](#page-120-4)() and the event type TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED if an event callback is defined for a socket owner and the TLS handshake has been finished successfully. For static TLS connection assignment the call to [<Up\\_TcpIpEvent>](#page-120-4) and the event type TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED shall take place after the call to [<Up\\_TcpAc-](#page-122-5)

41 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

exotic use case and is thus deliberately not supported.

ACK has been transmitted successfully.c

this socket shall further be passed on to TLS.c

[cepted>](#page-122-5)/[<Up\\_TcpConnected>](#page-122-4).c

not supported.

finished successfully.c

cessfully.c

<span id="page-41-0"></span>**[SWS\_TcpIp\_00311]**

handshake.c

reference.c

handshake.

*Upstream requirements:* [SRS\\_Eth\\_00134](#page-22-7)

with the function KeyM\_GetCertificate().c

dA TLS server shall select the locally assigned ciphersuite with the highest priority that matches with one of the received ciphersuites. The local certificate that was assigned to this combination of TLS connection and TLS ciphersuite shall be provided during the

**[SWS\_TcpIp\_00316]** dThe TLS SERVER shall provide the certificate referenced by [TcpIpTlsConnection](#page-266-1)/ [TcpIpTlsCipherKeyMLocalCertificate](#page-298-0) through the server\_certificate message. The certificate shall be requested from the Key Manager

**[SWS\_TcpIp\_00338]** dIf a certificate is received with the certificate or certificateVerify handshake message of TLS it shall be provided to the Key Manager using the function KeyM\_SetCertificate() with the reference [TcpIpTlsCipherKeyMRemote-](#page-299-1)[Certificate](#page-299-1) of [TcpIpTlsConnection](#page-266-1). Afterwards, the certificate is verified using the function KeyM\_VerifyCertificate() or, if more than one certificate has been received with the handshake message, with the function KeyM\_VerifyCertificateChain(). This function also uses the [TcpIpTlsCipherKeyMRemoteCertificate](#page-299-1)

The TLS module uses CSM jobs that are assigned to the ciphersuite to perform the cryptographic operations. The key material will be negotiated and loaded during the

Note: CSM jobs can run synchronously or asynchronously. If a job shall run in asynchronous or synchronous mode depends on its configuration. For asynchronous jobs a callback is needed which are not defined in this document. They are vendor specific

**[SWS\_TcpIp\_00339]** dTLS shall use the CSM job referenced by [TcpIpTlsCsmRan](#page-263-0)[domGenerateJobRef](#page-263-0) referenced by [TcpIpTlsHandshake](#page-289-1) and referenced in the [TcpIpTlsConnection](#page-266-1) to generate random values. The system outside the TLS is

**[SWS\_TcpIp\_00340]** dAfter selection of the ciphersuite the assigned [TcpIpTl](#page-289-1)[sHandshake](#page-289-1) of the TLS connection will provide all necessary references to CSM jobs

Info: Not all CSM jobs referenced in the [TcpIpTlsHandshake](#page-289-1) container are required. Which of the jobs and keys configured for a TLS handshake are needed for operation mainly depends on the ciphersuite and its associated certificate. They must be preconfigured and assigned accordingly. It also depends on the TLS type if it is a TLS Server or a TLS Client, which ciphersuites are assigned to the TLS connections and

42 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

and shall be configured accordingly in the CSM as documented.

responsible to collect entropy to seed the RNG if needed.c

and keys necessary to accomplish the key exchange algorithms.c

which public key type is contained in the certificate, i.e. if it is an ECC or RSA public

The following table provides an overview of jobs and keys for CSM that needs to be

A ciphersuite that references RSA provides [TcpIpTlsCsmKeyExchangeEncryp](#page-292-0)[tJobRef](#page-292-0) for the TLS client to encrypt the pre-master secret. First, the TLS client verifies the received certificate, will take the public key and copy it into the CSM key location referenced by [TcpIpTlsCsmKeyExchangeEncryptKeyRef](#page-293-0). Then encrypts the pre-master secret and send it to the TLS server. The Server uses [TcpIpTlsCsmKeyExchangeDecryptJobRef](#page-291-0) to decrypt the pre-master secret. The job either references statically the private key or, if [TcpIpTlsConnec](#page-266-1)[tion](#page-266-1)/ [TcpIpTlsCipherKeyMLocalCertificate](#page-298-0)/ KeyMCertPrivateKeyStorageCryptoKeyRef/ KeyMCryptoKeyCsmKeyTargetRef is available, copy this key

A ciphersuite references ECDHE\_ECDSA and the used certificate contains appropriate ECC keys, ECDSA capable in this case. The server generates DH-parameter

43 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Job type RSA ECC TcpIpTlsCsmPrfMac[Job|Key]Ref C/S C/S TcpIpTlsCsmHashVerifyJobRef C/S C/S TcpIpTlsCsmMasterSecretKeyRef C/S C/S TcpIpTlsCsmKeyExchangeCalcPubValJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeKeyRef - C/S<sup>2</sup> TcpIpTlsCsmKeyExchangeCalcSecretJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeSignatureGenerate[Job|Key]Ref - S/B TcpIpTlsCsmKeyExchangeSignatureVerify[Job|Key]Ref - C/B TcpIpTlsCsmKeyExchangeEncrypt[Job|Key]Ref C/B - TcpIpTlsCsmKeyExchangeDecrypt[Job|Key]Ref S/B -

key.

configured for the handshake operation:

C: TLS Client implementation

S: TLS Server implementation

**Example #1:**

**Example #2:**

B: Additionally required if client authentication is activated.

<sup>1</sup> Reference is used for asynchronous DH(E) operation.

<sup>2</sup> Reference is used for synchronous DH(E) operation.

The following examples can be used as a guideline.

into [TcpIpTlsCsmKeyExchangeDecryptKeyRef](#page-292-1).

using the crypto job Csm\_KeyExchangeCalcPubVal() using the reference to [TcpIpTlsCsmKeyExchangeKeyRef](#page-293-1) and signs the result using [TcpIpTlsHand](#page-289-1)[shake](#page-289-1)/ [TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef](#page-294-0) holding a reference to the certificate private key. If the key is not statically assigned to the job it must be copied accordingly (see Example #1). The resulting data is sent to the TLS client, who verifies the certificate and uses the key of the certificate to verify the provided ECDSA signature from the server using [TcpIpTlsHandshake](#page-289-1)/ [TcpIpTlsC](#page-295-0)[smKeyExchangeSignatureVerifyKeyRef](#page-295-0). Afterwards, if successful, calculates its own DH parameter and provides this to the server. Both, TLS client and server will

then calculate the pre-master secret using Csm\_KeyExchangeCalcSecret().

The selected ciphersuite defines a pre-shared key according to IETF RFC 4279. The server provides the psk\_identity\_hint in the ServerKeyExchange message. This can either be derived from the [TcpIpTlsPskIdentity](#page-301-1)/ [TcpIpTlsPresharedKeyIden](#page-302-0)[tityHint](#page-302-0) or, if not specified, it can be queried from the user callback [TcpIpTlsP](#page-303-0)[skGetKeyIdentityHintFunc](#page-303-0). The TLS client uses the hint to select a pre-shared key that is known by both the TLS Client and this TLS Server. If one key can uniquely be identified with the identity hint, then the [TcpIpTlsPskIdentity](#page-301-1) configuration can be used as an alternative to the callback functions. In this case, the selected key can be determined by [TcpIpTlsPresharedKeyIdentityHint](#page-302-0) and the [TcpIpTl](#page-301-2)[sPresharedKeyIdentity](#page-301-2) with [TcpIpTlsPresharedKeyCsmKeyRef](#page-304-0) can be used further. A more flexible solution provides the usage of the callback [TcpIpTlsPskGet-](#page-302-1)[ClientKeyIdentityFunc](#page-302-1) that allows the selection of a key with its identity at runtime. After the key and its identity has been selected on the client side, the psk\_identity will be provided back to the TLS server through the ClientKeyExchange message. On the TLS server side, the corresponding key can be identified in the same way, either through the static configuration of [TcpIpTlsPskIdentity](#page-301-1)/ [TcpIpTlsPreshared-](#page-301-2)[KeyIdentity](#page-301-2) or can be queried through a callback function determined by [TcpIpTl](#page-303-1)[sPskGetServerKeyIdentityFunc](#page-303-1) on server side. After the key has been selected, the master secret can be determined with the corresponding CSM jobs that are allo-

**[SWS\_TcpIp\_00341]** dTLS shall use [TcpIpTlsHandshake](#page-289-1) /[TcpIpTlsC](#page-290-0)[smHashVerifyJobRef](#page-290-0) to calculate the hash over the handshake messages

**[SWS\_TcpIp\_00347]** dTLS shall use [TcpIpTlsCsmPrfMacJobRef](#page-296-0) to calculate the master secret. The configuration item [TcpIpTlsCsmPRFSupportType](#page-289-2) shall specify

If [TcpIpTlsCsmPRFSupportType](#page-289-2) is set to TLS\_PRF\_CSM\_NO\_SUPPORT then [TcpIpTlsCsmPrfMacJobRef](#page-296-0) references a job for MAC generation. If it

44 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Example #3:**

cated in the [TcpIpTlsHandshake](#page-289-1) container.

which is provided with the finish handshake message.c

how the CSM job supports the generation of the master secret.c

is set to TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT, then the re-direction support mentioned below shall be used. If the configuration is set to TLS\_PRF\_CSM\_FULL\_SUPPORT then the CSM job will generate the master secret completely on its own. The TLS just need to call the job and the master secret will be available in the element ID #1 of [TcpIpTlsCsmMasterSecretKeyRef](#page-295-1). A key

It is recommended to use input and output re-direction for the [TcpIpTlsCsmPrf-](#page-296-0)[MacJobRef](#page-296-0), that was introduced in CSM with AUTOSAR V4.4. This allows to leave the master secret and intermediate results of the calculation within the crypto driver (e.g. in HSM). The key elements of [TcpIpTlsCsmPrfMacKeyRef](#page-296-1) is used for input and [TcpIpTlsCsmMasterSecretKeyRef](#page-295-1) as output reference for this job. Csm\_KeyElementSet() is used for initial value settings, Csm\_KeyCopy() and Csm\_- KeyElementCopyPartial() are used to set-up the input values for the job operation. Csm\_KeyElementCopyPartial() is finally used to distribute the master secret results to the [TcpIpTlsCiphersuiteWorker](#page-282-1) key references that are used by the

**[SWS\_TcpIp\_00312]** dIf [TcpIpTlsServerNameIdentification](#page-298-1) is configured for a TLS connection the configured name shall be added to the Client Hello message as

**[SWS\_TcpIp\_00313]** dIf a TLS server receives a ClientHello message that contains a server name identification with length greater than 0 the server shall search in [TcpIpTlsCertificateIdentity](#page-297-1) for a matching identity reference and shall pro-

**[SWS\_TcpIp\_00314]** dThe time stamp information that is contained in the ClientHello message shall be provided through the configured [TcpIpTlsConnectionGetTime-](#page-266-2)

dIf a ciphersuite is used for pre-shared keys and [TcpIpTlsUsePresharedKeys](#page-279-0) is set to TRUE, callback functions shall provide the necessary information on the TLS client and the TLS server side to select the pre-shared keys according to IETF RFC 4279. The callbacks are used to provide the identity hint and eventually the key identification during the handshake. The callback functions are used to select the CSM key that is used for further processing. Alternatively, if callback functions are not configured, the

45 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

static parameter configuration from [TcpIpTlsPskIdentity](#page-301-1) can be used.c

vide the certificate that is located in this container during the handshake.c

distribution to the worker jobs must be done in any case.

worker jobs during application data transmission.

*Upstream requirements:* [SRS\\_Eth\\_00141,](#page-23-6) [SRS\\_Eth\\_00137](#page-23-7)

the server name identification (SNI).c

[Func](#page-266-2) callout function.c

<span id="page-44-0"></span>**[SWS\_TcpIp\_00325]**

<span id="page-45-4"></span>**[SWS\_TcpIp\_00326]**

<span id="page-45-5"></span>**[SWS\_TcpIp\_00327]**

<span id="page-45-3"></span>**[SWS\_TcpIp\_00200]**

<span id="page-45-1"></span>**[SWS\_TcpIp\_00201]**

<span id="page-45-2"></span>**[SWS\_TcpIp\_00218]**

(see [\[ECUC\\_TcpIp\\_00183\]](#page-141-1))c

too.c

*Upstream requirements:* [SRS\\_Eth\\_00135](#page-23-8)

*Upstream requirements:* [SRS\\_Eth\\_00136](#page-23-9)

<span id="page-45-0"></span>**7.5.5 Dynamic Host Configuration Protocol**

*Upstream requirements:* [SRS\\_Eth\\_00088](#page-22-8)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-22-5)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-22-5)

ration for the related [TcpIpCtrl](#page-161-0).c

[ment](#page-177-1) related to the same port.c

in [TcpIpTlsMaxConnections](#page-263-1).c

dTLS shall be able to open and maintain a maximum number of connections as defined

dTCP data streams shall be segmented by TLS into fragments. The maximum size of a fragment shall be used as configured in [TcpIpTlsMaxFragmentLength](#page-268-0). A TCP

**[SWS\_TcpIp\_00348]** dOn reception of a TLS "close\_notify" message the TLS connection shall be closed and all security related resources shall be destroyed. It shall not be possible to perform further plain text communication through TCP on this socket after the TLS connection was closed. Thus, it is recommended to close the TCP socket,

dThe server part of the Dynamic Host Configuration Protocol shall be pre compile time configurable ON/OFF by the configuration parameter [TcpIpDhcpServerEnabled](#page-141-0)

dThe server part of the Dynamic Host Configuration Protocol shall respond to client requests by assigning an available IP address according to the DHCP server configu-

dIf the configuration contains [TcpIpDhcpAddressAssignment](#page-177-1) that refer to specific ports of an Ethernet Switch, DHCP server shall identify the port the request was received from, by calling EthIf\_GetPortMacAddr() with the MAC address of the DHCP client and choose an available IP address of the [TcpIpDhcpAddressAssign-](#page-177-1)

46 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

socket must be able to transmit at least such a fragment within one segment.c

<span id="page-46-0"></span>**7.5.5.1 Dynamic Host Configuration Protocol (DHCPv4)**

dThe TcpIp shall implement the client and the server part of the Dynamic Host Configuration Protocol (DHCPv4) for the dynamic configuration of IPv4 addresses as defined

**[SWS\_TcpIp\_00152]** dThe TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv4 Client requirements as defined in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4 (DHCPv4) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 2 The Client FQDN Option and section 3 DHCP Client Behavior shall be supported.

**[SWS\_TcpIp\_00166]** dThe TcpIp shall support the client part of the Dynamic Host Configuration Protocol for IPv6 (DHCPv6) which enables DHCP servers to pass configuration parameters such as IPv6 network addresses to IPv6 nodes as defined in IETF RFC 3315 (Dynamic Host Configuration Protocol for IPv6 (DHCPv6)).Due to the fact that only the client functionality shall be supported, the following sections shall not

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-22-5) [SRS\\_Eth\\_00088](#page-22-8)

Sub-Section 3.2, 3.3, 3.5 shall not be supported.c

in IETF RFC 2131 (Dynamic Host Configuration Protocol).c

<span id="page-46-1"></span>**7.5.5.2 Dynamic Host Configuration Protocol (DHCPv6)**

• Section 12. Management of Temporary Addresses

• Section 22.5. Identity Association for Temporary Addresses Option

**[SWS\_TcpIp\_00167]** dThe TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv6 Client requirements as defined in IETF RFC 4704 (The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only sec-

47 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• Section 21. Authentication of DHCP Messages

• Section 22.11. Authentication Option

• Section 22.14. Rapid Commit Option

<span id="page-46-2"></span>**[SWS\_TcpIp\_00058]**

be supported:

c

• Relay Agent Behavior

• Server Behavior

tion 4 DHCPv6 Client FQDN Option and section 5 DHCPv6 Client Behavior shall be

dIf the packet is received, the TcpIp module shall derive the frame type (EthIfFrameType) and the EthIfCtrl (EthIfController) configured in EthIf via the PDU that is

dIf the packet is received, the TcpIp module shall consume meta data items PduInfoPtr.MetaDataPtr configured at the [TcpIpCtrlRxPdu](#page-163-1) that corresponds to the

• ETHERNET\_MAC\_64 indicating the Physical source address (MAC address in net-

<span id="page-47-3"></span>**[SWS\_TcpIp\_CONSTR\_00001] Reception PDU constraint for keeping the local**

dEach [TcpIpCtrlRxPdu](#page-163-1) shall refer to global PDU that has KeepLocalPduBuffer

**[SWS\_TcpIp\_00169]** dThe TcpIp IP-layer shall map received IP datagrams to an entry

The local address table mapping is successfully if ALL of the following conditions are

1. The receiving interface matches the interface assigned to the local address table

2. The destination IP address contained in the IP header matches the currently

48 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

assigned IP address of the local address table entry.

referenced by the [TcpIpCtrlRxPdu](#page-163-1) which is identified by the given [RxPduId](#page-111-3).c

<span id="page-47-2"></span>**[SWS\_TcpIp\_00412] Reception parameters derived from meta data items**

supported. Sub-Section 5.1, 5.2, 5.4 shall not be supported.c

<span id="page-47-1"></span>**[SWS\_TcpIp\_00411] Reception parameters derived from PDU**

<span id="page-47-0"></span>**7.6 Message Reception**

*Status:* DRAFT

*Status:* DRAFT

work byte order)

c

**buffer**

fulfilled:

*Status:* DRAFT

set to FALSE.c

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

given [RxPduId](#page-111-3) in the following order:

in the local address table ([TcpIpAddrId](#page-231-0)).

entry (EthIfCtrl).

• BROADCAST\_8 indicating a broadcast frame

All IP datagrams which cannot be mapped to an entry in the local address table shall be silently discarded. All successfully mapped IP datagrams shall be forwarded to the

**[SWS\_TcpIp\_00359]** dIf IPsec is has been configured, all received IP datagrams shall

The IP datagram is only forwarded to the upper layer if it contains a valid Authentication header as per IETF RFC 4302. Otherwise the IP Datagram shall be

The IP datagram is forwarded to the upper layer without any IPSec processing.

dAll IP datagrams mapped to an IPv6 entry in the local address table, configured with the optional [TcpIpLocalAddrIPv6ExtHeaderFilterRef](#page-232-0) ([\[ECUC\\_TcpIp\\_00200\]](#page-232-1)), that contains at least one IPv6 extension header not listed in the referenced [TcpIp-](#page-202-0)[IpV6ConfigExtHeaderFilter](#page-202-0) ([\[ECUC\\_TcpIp\\_00198\]](#page-201-3)) shall be silently discarded. If the Ipv6 entry in the local address table is not configured with the optional [TcpIpLo-](#page-232-0)

**[SWS\_TcpIp\_00170]** dThe TcpIp UDP-layer shall map received UDP datagrams to sockets based on the destination port as contained in the UDP protocol header and the local address ([TcpIpAddrId](#page-231-0)). The local address ([TcpIpAddrId](#page-231-0)) matches if ANY of

• The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl

is identical to the EthIfCtrl used in the local address ([TcpIpAddrId](#page-231-0))

The socket is bound to a local address and the EthIfCtrl is identical to the EthIfCtrl used in the local address ([TcpIpAddrId](#page-231-0)) and the received local address ([TcpI-](#page-231-0)

49 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

The IP datagram shall be dropped without any IPSec processing.

[calAddrIPv6ExtHeaderFilterRef](#page-232-0), then this frame shall be processed.c

• The socket is bound to the local address ([TcpIpAddrId](#page-231-0))

• The socket is bound to TCPIP\_LOCALADDRID\_ANY

be mapped to a Security Policy entry and processed as below:

1. **TCPIP\_IPSEC\_POLICY\_PROTECT:**

2. **TCPIP\_IPSEC\_POLICY\_BYPASS:**

3. **TCPIP\_IPSEC\_POLICY\_DISCARD:**

*Upstream requirements:* [SRS\\_Eth\\_00111](#page-22-0)

the following conditions is fulfilled:

[pAddrId](#page-231-0)) is a broadcast address.c

dropped and optional callback invoked.

upper layer protocol.c

<span id="page-48-0"></span>**[SWS\_TcpIp\_00260]**

c

**[SWS\_TcpIp\_00171]** dFor received UDP datagrams where the local address ([TcpI](#page-231-0)[pAddrId](#page-231-0)) is a broadcast or multicast address, all matching sockets shall receive the

Note: A socket may either be explicitly bound to a local IP address by using [TcpIp\\_-](#page-83-1) [Bind](#page-83-1)() or implicitly as part of [TcpIp\\_UdpTransmit](#page-108-4)() (if it is called without a previous

<span id="page-49-1"></span>**[SWS\_TcpIp\_00172]** dThe TcpIp TCP-layer shall map received TCP datagrams to sockets based on the destination port as contained in the TCP protocol header and the local address ([TcpIpAddrId](#page-231-0)). The local address ([TcpIpAddrId](#page-231-0)) matches if ANY of

• The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl

**[SWS\_TcpIp\_00173]** dSockets with established TCP connections shall match source port, source IP address, destination port and destination IP address as contained in the protocol headers additionally to the generic TCP mapping criteria described in

**[SWS\_TcpIp\_00174]** dReceived TCP datagrams where the local address ([TcpIpAd-](#page-231-0)

dIf the filtering of TCP options has been enabled on a socket via [TcpIp\\_ChangePa](#page-99-4)[rameter](#page-99-4)(), the TcpIp shall check received segments against the allowed list of options ([\[ECUC\\_TcpIp\\_00202\]](#page-259-2) [TcpIpTcpConfigOptionFilter](#page-259-3)) and if it contains at least

**[SWS\_TcpIp\_00203]** dFor receptions the TcpIp Module shall ignore the protocol checksum fields of frames with respect to the configuration of the Ethernet Controller

• for IPv4 frames if IPv4 checksum verification in hardware is enabled, i.e. EthC-

• for ICMP frames if ICMP checksum verification in hardware is enabled, i.e. EthC-

50 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• The socket is bound to a unicast local address ([TcpIpAddrId](#page-231-0))

is identical to the used in the local address ([TcpIpAddrId](#page-231-0))

[drId](#page-231-0)) is a broadcast or multicast address, shall be silently discarded.c

one TCP option not listed the segment shall be silently discarded.c

trlEnableOffloadChecksumIPv4 is set to TRUE

trlEnableOffloadChecksumICMP is set to TRUE

• The socket is bound to TCPIP\_LOCALADDRID\_ANY

incoming message.c

call of [TcpIp\\_Bind](#page-83-1)()).

[\[SWS\\_TcpIp\\_00172\]](#page-49-1).c

<span id="page-49-0"></span>**[SWS\_TcpIp\_00266]**

according to the following list:

*Upstream requirements:* [SRS\\_Eth\\_00111](#page-22-0)

c

the following conditions is fulfilled:

• for TCP frames if TCP checksum verification in hardware is enabled, i.e. EthC-

• for UDP frames if UDP checksum verification in hardware is enabled, i.e. EthC-

In all other cases, the TcpIp module shall treat frames with mismatching checksums

dFor receptions the TcpIp Module shall accept UDP datagrams containing a zero checksum only on sockets that have been configured accordingly (i.e. [TcpIp\\_-](#page-99-4) [ChangeParameter](#page-99-4)() has been called with TCPIP\_PARAMID\_UDP\_CHECKSUM set to

dIf the measurement data is enabled (see [TcpIpGetAndResetMeasurement-](#page-142-0)[DataApi](#page-142-0)), TcpIp shall increment the corresponding measurement data whenever a

• If a TCP datagram is accepted and the socket is assigned to a TLS connection,

• If a received TLS application message was successfully processed and verified, the data contents should be passed back to TCP to further provide it to the configured upper layer. This provides full transparency of data reception to the upper

• If message reception is passed on to TLS but cannot be processed, because a TLS connection has not yet been established or the message cannot be authen-

• After TLS has processed a message and all data has been consumed completey, TCP should be notified to release all related resources for this message, regard-

**[SWS\_TcpIp\_00175]** dIf data is transmitted using a socket which is bound to an IPv4 Unicast local address ([TcpIpAddrId](#page-231-0)) the TcpIp shall use the IP address assigned to

51 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ticated and/or decrypted correctly, the message should be dropped.

The following guidelines are recommended for TLS data handling:

TCP should pass the data to TLS for further processing.

less if the message was processed successfully or not.

trlEnableOffloadChecksumTCP is set to TRUE

trlEnableOffloadChecksumUDP is set to TRUE

according the related protocol specification.c

*Upstream requirements:* [SRS\\_Eth\\_00019](#page-21-12)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

received datagram is discarded.c

<span id="page-50-0"></span>**7.7 Message Transmission**

<span id="page-50-1"></span>**[SWS\_TcpIp\_00279]**

<span id="page-50-2"></span>**[SWS\_TcpIp\_00296]**

layer.

FALSE).c

the local address ([TcpIpAddrId](#page-231-0)) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address ([TcpI-](#page-231-0)

**[SWS\_TcpIp\_00176]** dIf data is transmitted using an IPv4 socket which is bound to a local address ([TcpIpAddrId](#page-231-0)) using the wildcard "ANY", then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-231-0)), which is of type IPv4 Unicast and assigned to the same EthIfCtrl, as the bound local address ([TcpIpAddrId](#page-231-0))

**[SWS\_TcpIp\_00177]** dIf data is transmitted using an IPv4 socket which is bound to TCPIP\_LOCALADDRID\_ANY, then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-231-0)), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast local

**[SWS\_TcpIp\_00178]** dIf data is transmitted using an IPv4 UDP socket which is bound to a local address ([TcpIpAddrId](#page-231-0)) of type Multicast, then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-231-0)), which is of type IPv4 Unicast and assigned to the same EthIfCtrl, as the bound local address ([TcpIpAddrId](#page-231-0))

**[SWS\_TcpIp\_00179]** dIf data is transmitted using an IPv4 UDP socket which is bound to a local address ([TcpIpAddrId](#page-231-0)) of type Broadcast, then the TcpIp shall use the IP address of the configured local address ([TcpIpAddrId](#page-231-0)), which is of type IPv4 Unicast and assigned to the same EthIfCtrl, as the bound local address ([TcpIpAddrId](#page-231-0))

**[SWS\_TcpIp\_00180]** dIf data is transmitted using an IPv4 UDP socket which is not bound, then the TcpIp uses the IP address of the configured local address ([TcpIpAd](#page-231-0)[drId](#page-231-0)), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast local address ([TcpIpAd-](#page-231-0)

**[SWS\_TcpIp\_00181]** dIf data is transmitted using a socket which is bound to an IPv6 Unicast local address ([TcpIpAddrId](#page-231-0)) the TcpIp shall use the IP address assigned to local address ([TcpIpAddrId](#page-231-0)) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address ([TcpIpAddrId](#page-231-0))

**[SWS\_TcpIp\_00182]** dIf data is transmitted using an IPv6 socket which is bound to a local address ([TcpIpAddrId](#page-231-0)) using the wildcard "ANY", the TcpIp shall select the

52 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[pAddrId](#page-231-0)) is mapped to.c

as source IP address in the IP datagram header.c

address ([TcpIpAddrId](#page-231-0)) of EthIfCtrl = 0 is selected.c

as source IP address in the IP datagram header.c

as source IP address in the IP datagram header.c

[drId](#page-231-0)) of EthIfCtrl = 0 is selected.c

is mapped to.c

source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses ([TcpIpAddrId](#page-231-0)) on the

**[SWS\_TcpIp\_00183]** dIf data is transmitted using an IPv6 socket which is bound to TCPIP\_LOCALADDRID\_ANY, the TcpIp shall select the interface that has a local address ([TcpIpAddrId](#page-231-0)) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6).c

**[SWS\_TcpIp\_00184]** dIf data is transmitted using an IPv6 UDP socket which is bound to a local address ([TcpIpAddrId](#page-231-0)) of type Multicast, the TcpIp - shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses ([TcpIpAddrId](#page-231-0)) on the

**[SWS\_TcpIp\_00185]** dIf data is transmitted using an IPv6 UDP socket which is not bound, the TcpIp shall select the interface that has a local address ([TcpIpAddrId](#page-231-0)) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in

**[SWS\_TcpIp\_00101]** dThe TcpIp shall choose the correct next hop for each datagram it sends according to IETF RFC 1122, section 3.3.1.1. (IPv4) and IETF RFC4861

<span id="page-52-0"></span>**[SWS\_TcpIp\_00191]** dIf the parameter [TcpIpArpPacketQueueEnabled](#page-184-2) is set to TRUE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 1122, section 2.3.2.2 and accept the

**[SWS\_TcpIp\_00192]** dIf the parameter [TcpIpArpPacketQueueEnabled](#page-184-2) is set to FALSE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address resolu-

<span id="page-52-1"></span>**[SWS\_TcpIp\_00193]** dIf the parameter [TcpIpNdpPacketQueueEnabled](#page-215-0) is set to TRUE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address

53 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

same EthIfCtrl as the bound local address ([TcpIpAddrId](#page-231-0)) only.c

same EthIfCtrl as the bound local address ([TcpIpAddrId](#page-231-0)) only.c

section 5 of IETF RFC 6724 (Default Address Selection for IPv6).c

section 5.2. Conceptual Sending Algorithm (IPv6).c

tion but reject the transmission request with E\_NOT\_OK.c

transmission request with E\_OK.c

resolution and queue this packet according to IETF RFC 4861, section 7.2.2 and accept

**[SWS\_TcpIp\_00194]** dIf the parameter [TcpIpNdpPacketQueueEnabled](#page-215-0) is set to FALSE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address

dIf [TcpIp\\_ChangeParameter](#page-99-4)() is called with the parameter TCPIP\_PARAMID\_TCP\_RETRANSMIT\_TIMEOUT, it shall override the [TcpIpTcpRe-](#page-256-1)

dIf [TcpIp\\_ChangeParameter](#page-99-4)() is called with the parameter TCPIP\_PARAMID\_TCP\_MAX\_RETRANSMIT\_TIMEOUT, it shall override the

dIf [TcpIp\\_ChangeParameter](#page-99-4)() is called with the parameter TCPIP\_PARAMID\_TCP\_MAXRTX, it shall override the [TcpIpTcpMaxRtx](#page-254-0) value

<span id="page-53-3"></span>**[SWS\_TcpIp\_00202]** dAfter the maximum retries configured via [\[ECUC\\_TcpIp\\_00069\]](#page-254-1)

[\[SWS\\_TcpIp\\_00391\]](#page-53-1), [\[ECUC\\_TcpIp\\_00340\]](#page-253-1) and [\[SWS\\_TcpIp\\_00392\]](#page-53-2) or

**[SWS\_TcpIp\_00204]** dFor transmissions the TcpIp Module shall skip the calculation of the protocol checksums and fill the field with the value 0 for frames with respect to

• for IPv4 frames if IPv4 checksum calculation in hardware is enabled, i.e. EthC-

54 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• either the clamped exponential backoff if enabled via [\[ECUC\\_TcpIp\\_00068\]](#page-256-2),

resolution but reject the transmission request with E\_NOT\_OK.c

<span id="page-53-2"></span>**[SWS\_TcpIp\_00392] TCP maximum retransmission time change**

[TcpIpTcpMaxRetransmissionTimeout](#page-253-0) value for a given socket.c

and [\[SWS\\_TcpIp\\_00393\]](#page-53-0) are transmitted, the timer according to

• static via [\[ECUC\\_TcpIp\\_00068\]](#page-256-2) and [\[SWS\\_TcpIp\\_00391\]](#page-53-1)

shall be restarted the last time before the TCP connection is closed.c

the configuration of the Ethernet Controller according the following list:

trlEnableOffloadChecksumIPv4 is set to TRUE

<span id="page-53-0"></span>**[SWS\_TcpIp\_00393] TCP maximum number of retransmissions change**

<span id="page-53-1"></span>**[SWS\_TcpIp\_00391] TCP retransmission time change**

[transmissionTimeout](#page-256-1) value for a given socket.c

the transmission request with E\_OK.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

for a given socket.c

• for not fragmented ICMP frames if ICMP checksum calculation in hardware is

• for TCP frames if TCP checksum calculation in hardware is enabled, EthCtr-

• for not fragmented UDP frames if UDP checksum calculation in hardware is en-

In all other cases, the TcpIp module shall calculate the checksum according the related

dFor transmissions the TcpIp Module shall skip the calculation of the UDP protocol checksum and use the value zero instead, on sockets that have been configured accordingly (i.e. [TcpIp\\_ChangeParameter](#page-99-4)() has been called with

dPer default or if [TcpIp\\_ChangeParameter](#page-99-4)() with ParameterId set to TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to TRUE has been called for a socket, the maximum size for outbound datagrams from this socket shall be

dIf [TcpIp\\_ChangeParameter](#page-99-4)() with ParameterId set to TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to FALSE has been called for a socket, the maximum size for outbound datagrams from this socket is be determined

**[SWS\_TcpIp\_00320]** dIf transmission is requested from upper layer to TCP and the connection is configured for TLS but the handshake has not yet been started or com-

**[SWS\_TcpIp\_00360]** dIf IPSec is has been configured, each IP datagram to be sent

55 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Authentication header as per IETF RFC 4302 shall be inserted after the IP

by TcpIp shall be mapped to a Security Policy entry and processed as following:

pleted, the message transmission request shall return E\_NOT\_OK.c

enabled, EthCtrlEnableOffloadChecksumICMP is set to TRUE

abled, EthCtrlEnableOffloadChecksumUDP is set to TRUE

lEnableOffloadChecksumTCP is set to TRUE

protocol specification.c

<span id="page-54-0"></span>**[SWS\_TcpIp\_00280]**

<span id="page-54-1"></span>**[SWS\_TcpIp\_00267]**

<span id="page-54-2"></span>**[SWS\_TcpIp\_00268]**

by the static configuration.c

header.

*Upstream requirements:* [SRS\\_Eth\\_00019](#page-21-12)

*Upstream requirements:* [SRS\\_Eth\\_00097](#page-22-10)

determined by the Path MTU discovery.c

*Upstream requirements:* [SRS\\_Eth\\_00097](#page-22-10)

• **TCPIP\_IPSEC\_POLICY\_PROTECT:**

TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).c

• **TCPIP\_IPSEC\_POLICY\_BYPASS:**

• **TCPIP\_IPSEC\_POLICY\_DISCARD:**

The IP datagram shall be dropped.

sociation is configured, the module shall:

sociation is not configured, the module shall:

c

The IP datagram is transmitted without any IPSec processing.

• check if socket exists and is bound to an assigned local address.

• check if socket exists and is bound to an assigned local address.

• check if a security association is established for this socket.

If all checks are successful, the function shall return TCPIP\_E\_OK.c

If all checks are successful, the function shall return TCPIP\_E\_OK.c

resolution (if not already started) and return TCPIP\_E\_PENDING.c

a security association is configured but not established:

TCPIP\_E\_PENDING.

TCPIP\_E\_NOT\_OK.

return TCPIP\_E\_PENDING.

**[SWS\_TcpIp\_00363]** dIf [TcpIp\\_IsConnectionReady](#page-108-0)() is called and a security as-

• check if the provided remote address has a corresponding physical address.

**[SWS\_TcpIp\_00365]** dIf [TcpIp\\_IsConnectionReady](#page-108-0)() is called and a security as-

• check if the provided remote address has a corresponding physical address.

**[SWS\_TcpIp\_00366]** dIf [TcpIp\\_IsConnectionReady](#page-108-0)() is called and the socket is not bound to an assigned local address, the function shall return TCPIP\_E\_NOT\_OK.c

**[SWS\_TcpIp\_00367]** dIf [TcpIp\\_IsConnectionReady](#page-108-0)() is called and the provided remote address has no corresponding physical address, TcpIp shall start the address

**[SWS\_TcpIp\_00368]** dIf [TcpIp\\_IsConnectionReady](#page-108-0)() is called and for the socket

• If the security association establishment is in progress, TcpIp shall return

• If the security association establishment is not started and the security association allows to initiate the secure connection, TcpIp shall start establishment and

• If the security association establishment is not started and the security association does not allow to initiate the secure connection, TcpIp shall return

56 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

The transmission request towards the LSduR could be performed either with direct data provision or with indirect data provision. With direct data provision, the data for transmission is forwarded in one single call via the LSduR to the lower layer. The lower layer is responsible to transfer the data to a transmit buffer. With indirect data provision, a transmission request is forwarded to the lower layer with data pointer set to NULL\_PTR and data length set to length of data to be transmitted. The data pointer set to NULL\_PTR indicated the lower layer to initiate the transmission by calling the TriggerTransmit function via the LSduR. In context of the [TcpIp\\_TriggerTransmit](#page-112-2), data is copied from the upper layer to the given data pointer to the lower layer. Both approaches perform a transmission. The usage of the approaches is implementation specific. The following recommendations are guidelines, but do not force an implemen-

• If [TcpIp\\_UdpTransmit](#page-108-4)() with [DataPtr](#page-109-0) set to NULL\_PTR, then use LS-

• If [TcpIp\\_UdpTransmit](#page-108-4)() with [DataPtr](#page-109-0) set to data pointer, then use LS-

• If TcpIp segment which resides in [TcpIpBufferMemory](#page-140-0) where the buffer is split,

• If TcpIp segment which resides in [TcpIpBufferMemory](#page-140-0) where the buffer is a

then use LSduR\_TcpIpTransmit() with data pointer set to NULL\_PTR

linear buffer, then use LSduR\_TcpIpTransmit() with data pointer set

dIf there is a transmission request and a direct data provision is used to forward the given data to LSduR with the given data length, then the TcpIp module shall call LS-

• TxPduId equal to the PDU id that is referenced by the used [TcpIpCtrlTxPdu](#page-165-0)

• PduInfoPtr.MetaDataPtr equal to the pointer of the created MetaDataItem configured at the [TcpIpCtrlTxPdu](#page-165-0) that corresponds to the given TxPduId.

57 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-56-0"></span>**[SWS\_TcpIp\_00401] Transmission request with direct data provision**

duR\_TcpIpTransmit() with data pointer set to NULL\_PTR

duR\_TcpIpTransmit() with data pointer set

duR\_TcpIpTransmit() with the following arguments:

• PduInfoPtr.SduDataPtr equal to the data pointer

• PduInfoPtr.SduLength equal to the data length

c

c

tation to follow this:

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

<span id="page-57-0"></span>**[SWS\_TcpIp\_00402] Transmission request with indirect data provision**

dIf there is a transmission request and an indirect data provision is used to forward the given data to LSduR with the given data length, then the TcpIp module shall call

• TxPduId equal to the PDU id that is referenced by the used [TcpIpCtrlTxPdu](#page-165-0)

• PduInfoPtr.MetaDataPtr equal to the pointer of the created MetaDataItem configured at the [TcpIpCtrlTxPdu](#page-165-0) that corresponds to the given TxPduId.

dIf the TcpIp module provides headers necessary for the transmission through PduIn-

• LISTELEM\_PTR equal to the pointer of the created instance of type ListElem-

**–** create an instance of type ListElemStructType and set NextLis-

**–** set DataPtr to address of the created header and DataLength to the

• PRIORITY\_8 equal to the value of [TcpIpIpFramePrioDefault](#page-161-1) or to the value

dIf the TcpIp module provides headers necessary for the transmission through PduIn-

58 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• ETHERNET\_MAC\_64 equal to the Physical destination address (MAC address in

<span id="page-57-2"></span>**[SWS\_TcpIp\_00404] Meta data handling while not containing headers**

foPtr.SduDataPtr then MetaDataItem shall be set in the following order:

foPtr.MetaDataPtr then MetaDataItem shall be set in the following order:

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

network byte order)

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

• LISTELEM\_PTR equal to NULL\_PTR

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

StructType in the following order:

tElemPtr to NULL\_PTR

length of the created header

if changed by [TcpIp\\_ChangeParameter](#page-99-4)()

c

c

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

LSduR\_TcpIpTransmit() with the following arguments:

• PduInfoPtr.SduDataPtr equal to NULL\_PTR

• PduInfoPtr.SduLength equal to the data length

<span id="page-57-1"></span>**[SWS\_TcpIp\_00403] Meta data handling while containing headers**

• ETHERNET\_MAC\_64 equal to the destination MAC address

• PRIORITY\_8 equal to the value of [TcpIpIpFramePrioDefault](#page-161-1) or to the value

Note: The [TcpIp\\_TriggerTransmit](#page-112-2)() should be called for each [TcpIpCtrlTx-](#page-165-0)[Pdu](#page-165-0) where the TcpIp module successfully requested a transmission with indirect data

<span id="page-58-2"></span>**[SWS\_TcpIp\_00405] Data provision for transmission request with indirect data**

dIf the [TcpIp\\_TriggerTransmit](#page-112-2)() is called and the TcpIp module requested a transmission with indirect data provision for a specific [TcpIpCtrlTxPdu](#page-165-0), and given [TxP](#page-112-3)[duId](#page-112-3) is in state PDU\_IN\_USE then the TcpIp module shall provide the data (copy the payload and add the headers) to the given PduInfoPtr.SduDataPtr and update

Note: The [TcpIp\\_TxConfirmation](#page-113-4)() should be called for each [TcpIpCtrlTxPdu](#page-165-0) where the TcpIp module successfully requested a transmission with either indirect or

PDUs are used to transfer data across the layers in the AUTOSAR communication stack. Each [TcpIpCtrl](#page-161-0) references a list of [TcpIpCtrlRxPdu](#page-163-1) and [TcpIpCtrlTx-](#page-165-0)[Pdu](#page-165-0) to interchange data with the lower layer. The TcpIp module requests data trans-

dThe TcpIp module shall maintain a separate state for each transmission PDU used by the TcpIp module ([TcpIpCtrlTxPdu](#page-165-0)) and distinguish at least the states in

59 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

mission via PDUs and is indicated for data reception via PDUs.

<span id="page-58-3"></span>**[SWS\_TcpIp\_00406] Transmission PDU states usage**

if changed by [TcpIp\\_ChangeParameter](#page-99-4)()

c

provision.

**provision**

*Status:* DRAFT

PduInfoPtr.SduLength.c

direct data provision.

<span id="page-58-0"></span>**7.8 State handling**

<span id="page-58-1"></span>**7.8.1 State handling of PDUs**

*Status:* DRAFT

[\[SWS\\_TcpIp\\_00407\]](#page-59-1).c

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

<span id="page-59-1"></span>**[SWS\_TcpIp\_00407] Transmission PDU states description**

<span id="page-59-2"></span>**[SWS\_TcpIp\_00408] Starting transmission request**

<span id="page-59-3"></span>**[SWS\_TcpIp\_00409] Finishing transmission request**

<span id="page-59-4"></span>**[SWS\_TcpIp\_00410] Aborting transmission request**

the state of the affected PDU back to PDU\_AVAILABLE.c

PDU\_AVAILABLE PDU for a specific transmission is available and ready to be used (PDU resources are released) PDU\_IN\_USE PDU for a specific transmission is not available and is already used (PDU resources are valid)

dThe TcpIp module shall request transmission only on PDU in state PDU\_AVAILABLE, allocate PDU resources and necessary buffer depending on the transmission type (see [\[SWS\\_TcpIp\\_00401\]](#page-56-0), [\[SWS\\_TcpIp\\_00402\]](#page-57-0), [\[SWS\\_TcpIp\\_00403\]](#page-57-1), [\[SWS\\_TcpIp\\_00404\]](#page-57-2)), enter the state PDU\_IN\_USE and call

dIf the transmission confirmation [TcpIp\\_TxConfirmation](#page-113-4)() is called on PDU in state PDU\_IN\_USE, the TcpIp module shall release all PDU resources and enter the state

dIf the TcpIp module requested to transmit data and the LSduR\_TcpIpTransmit() returned E\_NOT\_OK, then the TcpIp module shall release all PDU resources and set

**[SWS\_TcpIp\_00083]** dThe TcpIp module shall maintain a separate state for each EthIf controller used by the TcpIp module, store the latest state request and distinguish at least the following states: TCPIP\_STATE\_OFFLINE, TCPIP\_STATE\_STARTUP, TCPIP\_STATE\_ONLINE, TCPIP\_STATE\_ONHOLD, and TCPIP\_STATE\_SHUTDOWN.c

60 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Status:* DRAFT

d

c

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

**PDU state PDU state behavior**

*Status:* DRAFT

LSduR\_TcpIpTransmit().c

*Status:* DRAFT

*Status:* DRAFT

PDU\_AVAILABLE.c

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

<span id="page-59-0"></span>**7.8.2 TCP/IP Stack state handling**

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

**[SWS\_TcpIp\_00136]** dThe TcpIp module shall initiate according actions to achieve the

**[SWS\_TcpIp\_00084]** dAfter each transition the TcpIp module shall report the new state

<span id="page-60-0"></span>**[SWS\_TcpIp\_00075]** dIf TCPIP\_STATE\_ONLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_OFFLINE for that EthIf controller, the TcpIp

• enable all IP address assignments according to the configured assignment methods ([TcpIpAssignmentMethod](#page-234-0)) and triggers ([TcpIpAssignmentTrig](#page-235-0)[ger](#page-235-0)) for that EthIf controller. (Note: If the assignment trigger is configured to TCPIP\_MANUAL no assignment is actually performed but initiation by the upper

**[SWS\_TcpIp\_00127]** dIn case multiple IP address assignment methods are configured and a new address from an assignment method with a higher priority (1 is highest) becomes available, TcpIp shall use the new IP address and release the IP address

**[SWS\_TcpIp\_00088]** dIf TCPIP\_STATE\_OFFLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller, the TcpIp

**[SWS\_TcpIp\_00085]** dIf at least one IP address has been successfully assigned to an EthIf controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller, the TcpIp module shall enter the state TCPIP\_STATE\_ONLINE for the EthIf

Note: After successfully assignment of an IP address to the EthIf controller the upper layer module will be notified via [<Up\\_LocalIpAddrAssignmentChg>](#page-124-4)() with State

61 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• enter the state TCPIP\_STATE\_STARTUP for the EthIf controller.

previously assigned by an assignment method with a lower priority.c

• abort all ongoing IP address assignment actions appropriate and

• enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.

requested state if the stored state request is not the active state.c

to EthSM via EthSM\_TcpIpModeIndication().c

module shall

module shall

controller.c

TCPIP\_IPADDR\_STATE\_ASSIGNED.

c

c

layer enabled) and

**[SWS\_TcpIp\_00076]** dIf TCPIP\_STATE\_ONHOLD is requested for an EthIf controller and the current state is TCPIP\_STATE\_ONLINE for that EthIf controller, the TcpIp mod-

• notify the upper layer via [<Up\\_LocalIpAddrAssignmentChg>](#page-124-4)() with State TCPIP\_IPADDR\_STATE\_ONHOLD for all assigned IP addresses of the related

• deactivate the communication within the TcpIp module for the related EthIf con-

**[SWS\_TcpIp\_00086]** dIf TCPIP\_STATE\_ONLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_ONHOLD for that EthIf controller, the TcpIp mod-

• reactivate the communication within the TcpIp module for the related EthIf con-

• call [<Up\\_LocalIpAddrAssignmentChg>](#page-124-4)() with State TCPIP\_IPADDR\_STATE\_ASSIGNED for all assigned IP addresses of the

<span id="page-61-0"></span>**[SWS\_TcpIp\_00077] An offline request for an online state** dIf TCPIP\_STATE\_OFFLINE is requested or all assigned IP addresses have been released for an EthIf controller and the current state is TCPIP\_STATE\_ONLINE for

• call [<Up\\_LocalIpAddrAssignmentChg>](#page-124-4)() with state TCPIP\_IPADDR\_STATE\_UNASSIGNED for all assigned IP addresses of the

• deactivate the communication (requests from and to the upper layer) within the

• in regards to [\[SWS\\_TcpIp\\_00072\]](#page-87-0) request releasing related resources, i.e. any socket using the EthIf controller shall start closing procedure (TCP) or be closed (UDP) and after sockets are closed, any IP address assigned to the EthIf con-

• in case no EthIf controller is assigned any more, all unbound sockets shall be

62 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• enter the state TCPIP\_STATE\_SHUTDOWN for the EthIf controller.

• enter the state TCPIP\_STATE\_ONHOLD for the EthIf controller.

• enter the state TCPIP\_STATE\_ONLINE for the EthIf controller.

ule shall

c

c

ule shall

troller,

related EthIf controller, and

that EthIf controller, the TcpIp module shall

TcpIp module for the related EthIf controller,

related EthIf controller,

troller shall be unassigned,

released as well, and

EthIf controller, and

troller, and

<span id="page-62-0"></span>**[SWS\_TcpIp\_00397] An offline request for an onhold state** dIf TCPIP\_STATE\_OFFLINE is requested or all assigned IP addresses have been released for an EthIf controller and the current state is TCPIP\_STATE\_ONHOLD for

• call [<Up\\_LocalIpAddrAssignmentChg>](#page-124-4)() with state TCPIP\_IPADDR\_STATE\_UNASSIGNED for all assigned IP addresses of the

• in regards to [\[SWS\\_TcpIp\\_00072\]](#page-87-0) and [\[SWS\\_TcpIp\\_00074\]](#page-87-1) request releasing related resources, i.e. any socket using the EthIf controller shall be closed and thereafter any IP address assigned to the EthIf controller shall be unassigned,

• in case no EthIf controller is assigned any more, all unbound sockets shall be

<span id="page-62-1"></span>**[SWS\_TcpIp\_00398] TCP sockets immediate release in an onhold state** dIf TCPIP\_STATE\_OFFLINE is requested and the current state of that EthIf controller is TCPIP\_STATE\_ONHOLD, the TcpIp module shall in regards to [\[SWS\\_TcpIp\\_00074\]](#page-87-1)

<span id="page-62-2"></span>**[SWS\_TcpIp\_00399] TCP sockets release with handshake in an online state** dIf TCPIP\_STATE\_OFFLINE is requested, the current state of that EthIf controller is TCPIP\_STATE\_ONLINE and TCP sockets are in one of the states SYN-RECEIVED, FIN-WAIT-1, FIN-WAIT-2, LAST-ACK, TIME-WAIT, CLOSING, CLOSE-WAIT or ESTABLISHED, the TcpIp module shall release TCP sockets with handshake as de-

<span id="page-62-3"></span>**[SWS\_TcpIp\_00400] TCP sockets immediate release in an online state** dIf TCPIP\_STATE\_OFFLINE is requested, the current state of that EthIf controller is TCPIP\_STATE\_ONLINE and TCP sockets are in the state SYN-SENT or LISTEN, the TcpIp module shall immediately release TCP sockets without handshake as defined in

**[SWS\_TcpIp\_00372]** dIf TCPIP\_STATE\_ONLINE is requested and the current state of

• immediately finish releasing all related resources stated in [\[SWS\\_TcpIp\\_00077\]](#page-61-0),

• TCP connections shall be aborted and the ones that are still in one of the states (SYN-RECEIVED, CLOSE-WAIT, FIN-WAIT-1, FIN-WAIT-2) shall transmit a

63 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

an EthIf controller is TCPIP\_STATE\_SHUTDOWN, then TcpIp module shall

• enter the state TCPIP\_STATE\_SHUTDOWN for the EthIf controller.

immediately release TCP sockets without any transmission.c

that EthIf controller, the TcpIp module shall

related EthIf controller,

released as well, and

fined in IETF RFC 793.c

IETF RFC 793.c

c

c

RST-segment to inform a remote host as soon as possible that the connection

• enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller without indication

• after all resources have been released and state TCPIP\_STATE\_OFFLINE was entered, start assigning the resources according to the requirement

<span id="page-63-2"></span>**[SWS\_TcpIp\_00087]** dIf the current state of an EthIf controller is TCPIP\_STATE\_SHUTDOWN and all related resources have been released (i.e. socket closed which leads to unassignment of IP address assigned to that EthIf controller), the TcpIp module shall enter the state TCPIP\_STATE\_OFFLINE for the

**[SWS\_TcpIp\_00094]** dThe TcpIp module shall only accept new TCP connections if

**[SWS\_TcpIp\_00144]** dThe TcpIp module shall indicate events related to sockets to the upper layer module by using the [<Up\\_TcpIpEvent>](#page-120-4) API and the following events: TCPIP\_TCP\_RESET, TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_FIN\_RECEIVED

Section "Error Handling" of the document [\[6\]](#page-11-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

The following table lists development error IDs the Tcp/Ip shall use for reporting of

64 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

the related EthIf controller is in state TCPIP\_STATE\_ONLINE.c

was closed,

EthIf controller.c

BSW modules.

and TCPIP\_UDP\_CLOSED.c

<span id="page-63-0"></span>**7.9 Error Classification**

the respective subsections below.

development errors to the Default Error Tracer:

<span id="page-63-1"></span>**7.9.1 Development Errors**

c

this state to the EthSM,

[\[SWS\\_TcpIp\\_00075\]](#page-60-0).

<span id="page-64-2"></span>**[SWS\_TCPIP\_00042] Definiton of development errors in module TcpIp** d

API service called with NULL pointer TCPIP\_E\_PARAM\_POINTER 0x02 Invalid argument TCPIP\_E\_INV\_ARG 0x03 No buffer space available TCPIP\_E\_NOBUFS 0x04 Message too long TCPIP\_E\_MSGSIZE 0x07 Protocol wrong type for socket TCPIP\_E\_PROTOTYPE 0x08 Address already in use TCPIP\_E\_ADDRINUSE 0x09 Can't assign requested address TCPIP\_E\_ADDRNOTAVAIL 0x0A Socket is already connected TCPIP\_E\_ISCONN 0x0B Socket is not connected TCPIP\_E\_NOTCONN 0x0C Protocol not available TCPIP\_E\_NOPROTOOPT 0x0D Address family not supported by protocol family TCPIP\_E\_AFNOSUPPORT 0x0E Invalid configuration set selection TCPIP\_E\_INIT\_FAILED 0x0F TriggerTransmit was called for an unexpected PDU TCPIP\_E\_PDU\_DATA\_FAILED 0x10 An API was called with an unknown PDU ID TCPIP\_E\_INVALID\_PDU\_SDU\_ID 0x11

The following table lists runtime error IDs the Tcp/Ip shall use for reporting of runtime

*Type of error Related error code Error value* Operation timed out TCPIP\_E\_TIMEDOUT 0x01 Connection refused TCPIP\_E\_CONNREFUSED 0x02 No route to host TCPIP\_E\_HOSTUNREACH 0x03 Path does not support frame size TCPIP\_E\_PACKETTOBIG 0x04 Duplicate IP Address detected TCPIP\_E\_DADCONFLICT 0x05

FAILED

65 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TCPIP\_E\_TX\_QUEUE\_OVERRUN 0x06

0x07

<span id="page-64-1"></span>**[SWS\_TCPIP\_00255] Definiton of runtime errors in module TcpIp**

Internal transmission processing aborted TCPIP\_E\_TX\_INTERNAL\_PROCESSING\_

Error code as specified by SWS\_BSW\_00243, if any API service (except TcpIp\_GetVersionInfo and TcpIp\_MainFunction) is called before the AUTOSAR TcpIp module was initialized with Tcp

Ip\_Init.

c

d

c

request queue

<span id="page-64-0"></span>**7.9.2 Runtime Errors**

errors to the Default Error Tracer:

*Upstream requirements:* [SRS\\_Eth\\_00112](#page-22-11)

A message could not be stored in the transmission

*Type of error Related error code Error value*

TCPIP\_E\_UNINIT 0x01

<span id="page-65-0"></span>**[SWS\_TcpIp\_00256]**

response.

<span id="page-65-1"></span>**[SWS\_TcpIp\_00257]**

<span id="page-65-2"></span>**[SWS\_TcpIp\_00258]**

<span id="page-65-3"></span>**[SWS\_TcpIp\_00259]**

c

c

c

*Upstream requirements:* [SRS\\_Eth\\_00112](#page-22-11)

*Upstream requirements:* [SRS\\_Eth\\_00112](#page-22-11)

*Upstream requirements:* [SRS\\_Eth\\_00112](#page-22-11)

*Upstream requirements:* [SRS\\_Eth\\_00112](#page-22-11)

dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(

• TcpIp module has sent a SYN to establish a connection but did not receive any

• An established idle TCP connection is closed because the peer is no longer present, i.e. keep-alive timer runs out and peer does not respond to keep-alive

• An established TCP connection is closed because the peer does not respond, i.e. the maximum number of retransmissions has been sent without acknowl-

dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(

because the peer doesn't provide a service at the requested protocol.

cause the peer doesn't provide a service at the requested port.

• An ICMP message Destination Unreachable/Protocol Unreachable is received

• An ICMP message Destination Unreachable/Port Unreachable is received be-

dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(

dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(

66 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• An ICMP message Destination Unreachable is received because the network or

probes according to IETF RFC 1122 chapter 4.2.3.6 TCP Keep-Alives.

TCPIP\_E\_TIMEDOUT) if one of the following conditions applies:

edgement, according to [\[SWS\\_TcpIp\\_00202\]](#page-53-3).

TCPIP\_E\_CONNREFUSED) if one of the following conditions applies:

TCPIP\_E\_HOSTUNREACH) if one of the following conditions applies:

host is unreachable or there is no route to the destination.

TCPIP\_E\_PACKETTOBIG) if one of the following conditions applies:

• An ICMP message Destination Unreachable/ Fragmentation needed but DF bit set is received because the network can't forward an oversized frame since the

dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(

dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError(

dThe TcpIp shall report the runtime error by calling Det\_ReportRuntimeError( TCPIP\_E\_TX\_INTERNAL\_PROCESSING\_FAILED) if one of the following conditions

• A transmission processing is requested from LSduR\_TcpIpTransmit() and

67 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

• A transmission processing is aborted because the message could not be stored

• A duplicate IP address was found by the Duplicate Address Detection (DAD)

DF (don't fragment) Flag is set.

*Upstream requirements:* [SRS\\_Eth\\_00091,](#page-22-12) [SRS\\_BSW\\_00452](#page-21-13)

TCPIP\_E\_DADCONFLICT) if one of the following conditions applies:

<span id="page-66-2"></span>**[SWS\_TcpIp\_00413] Error report for transmission request queue**

TCPIP\_E\_TX\_QUEUE\_OVERRUN) if one of the following conditions applies:

<span id="page-66-3"></span>**[SWS\_TcpIp\_00414] Error report for aborting the transmission request**

c

c

c

applies:

c

<span id="page-66-1"></span>**[SWS\_TcpIp\_00282]**

algorithm.

*Status:* DRAFT

*Status:* DRAFT

then aborted.

<span id="page-66-0"></span>**7.9.3 Production Errors**

There are no production errors.

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

in the transmission request queue.

<span id="page-67-0"></span>**7.9.4 Extended Production Errors**

<span id="page-67-1"></span>**7.10 Version checking**

<span id="page-67-2"></span>**7.11 Security Events**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

ule together with their trigger conditions.

*Status:* DRAFT

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

<span id="page-67-4"></span>**[SWS\_TcpIp\_00362] Security events for TcpIp**

<span id="page-67-3"></span>**[SWS\_TcpIp\_00361]**

There are no extended production errors.

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

the IdsM via the interfaces defined in AUTOSAR\_SWS\_BSWGeneral.c

dIf security event reporting has been enabled for the TcpIp module ([TcpIpEnableSe](#page-142-1)[curityEventReporting](#page-142-1) = true) the respective security events shall be reported to

The following table lists the security events which are standardized for the TcpIp mod-

*Name Description ID* SEV\_ARP\_IP\_ADDR\_CONFLICT Received local IP address in ARP reply for different MAC. 10

TCP-Port.

UDP-Port.

SEV\_IPV4\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV4 address. 13 SEV\_IPV6\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV6 address. 14

SEV\_TLS\_CONNECTION\_ESTABLISHED A TLS connection was successfully established. 91 SEV\_TLS\_CONNECTION\_CLOSED A TLS connection was closed normally. 92

68 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

received or generated) by TLS.

SEV\_TCP\_DROP\_INV\_PORT Dropped TCP packet because of invalid destination

SEV\_UDP\_DROP\_INV\_PORT Dropped UDP packet because of invalid destination

SEV\_TLS\_ERROR An alert message (warning or fatal) was detected (either

AUTOSAR CP R24-11

11

12

90

<span id="page-68-0"></span>**[SWS\_TcpIp\_00382] ARP conflict IdsM reporting**

raise SEV\_ARP\_IP\_ADDR\_CONFLICT to the IdsM.c

<span id="page-68-1"></span>**[SWS\_TcpIp\_00383] TCP invalid port IdsM reporting**

<span id="page-68-2"></span>**[SWS\_TcpIp\_00384] UDP invalid port IdsM reporting**

<span id="page-68-3"></span>**[SWS\_TcpIp\_00385] IPv4 invalid address IdsM reporting**

<span id="page-68-4"></span>**[SWS\_TcpIp\_00386] IPv6 invalid address IdsM reporting**

dUpon reception of a local IP address in ARP reply for a different MAC, TcpIp shall

dUpon dropping of a TCP packet due to invalid destination TCP-Port, TcpIp shall raise

dUpon dropping of a UDP packet due to invalid destination UDP-Port, TcpIp shall raise

dUpon dropping a datagram due to invalid IPv4 address, TcpIp shall raise

dUpon dropping a datagram due to invalid IPv6 address, TcpIp shall raise

dUpon an alert message being detected (either received or generated) by TLS, TcpIp

69 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

shall raise SEV\_TLS\_ERROR to the IdsM.c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

SEV\_IPV4\_DROP\_INV\_ADDR to the IdsM.c

SEV\_IPV6\_DROP\_INV\_ADDR to the IdsM.c

<span id="page-68-5"></span>**[SWS\_TcpIp\_00387] TLS error IdsM reporting**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

SEV\_UDP\_DROP\_INV\_PORT to the IdsM.c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

SEV\_TCP\_DROP\_INV\_PORT to the IdsM.c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

<span id="page-69-1"></span>**[SWS\_TcpIp\_00394] Security event context data definition: SEV\_TLS\_ERROR**

*Description* An alert message (warning or fatal) was detected (either received or generated) by TLS.

ReasonForFailure uint8 Alert message as described in the the Alert Protocol in

SourceIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

DestinationIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

dUpon a TLS connection being successfully established, TcpIp shall raise

<span id="page-69-2"></span>**[SWS\_TcpIp\_00395] Security event context data definition: SEV\_TLS\_CONNEC-**

TLSVersion uint16 Version as defined in RFC5246, RFC8446

<span id="page-69-0"></span>**[SWS\_TcpIp\_00388] TLS established connection IdsM reporting**

SEV\_TLS\_CONNECTION\_ESTABLISHED to the IdsM.c

*SEV Name SEV\_TLS\_CONNECTION\_ESTABLISHED*

*Description* A TLS connection was successfully established.

*Context Data Data Type Allowed Values*

TLSVersion uint16 Version as defined in RFC5246, RFC8446

SourceIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

5

70 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

- RFC5246 for TLS Version 1.2 - RFC8446 for TLS Version 1.3

- 0x0303 for TLS Version 1.2 - 0x0304 for TLS Version 1.3

- 0x0303 for TLS Version 1.2 - 0x0304 for TLS Version 1.3

as specified in RFC 4291 Section 2.5.5.2

as specified in RFC 4291 Section 2.5.5.2

as specified in RFC 4291 Section 2.5.5.2

*Status:* DRAFT

*ID* 90

*Context Data Version* 1

SourcePort uint16

DestinationPort uint16

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

**TION\_ESTABLISHED**

*ID* 91

*Context Data Version* 1

SourcePort uint16

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

d

c

d

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

*SEV Name SEV\_TLS\_ERROR*

*Context Data Data Type Allowed Values*

as specified in RFC 4291 Section 2.5.5.2

4

DestinationIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

dUpon a TLS connection being closed normally (via close\_notify(0) or user\_canceled(90)), TcpIp shall raise SEV\_TLS\_CONNECTION\_CLOSED to the

<span id="page-70-1"></span>**[SWS\_TcpIp\_00396] Security event context data definition: SEV\_TLS\_CONNEC-**

user\_canceled(90)

- 0x0303 for TLS Version 1.2 - 0x0304 for TLS Version 1.3

as specified in RFC 4291 Section 2.5.5.2

as specified in RFC 4291 Section 2.5.5.2

*SEV Name SEV\_TLS\_CONNECTION\_ESTABLISHED*

<span id="page-70-0"></span>**[SWS\_TcpIp\_00389] TLS closed connection IdsM reporting**

DestinationPort uint16

*Status:* DRAFT

*Status:* DRAFT

*ID* 92

*Context Data Version* 1

SourcePort uint16

DestinationPort uint16

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

*SEV Name SEV\_TLS\_CONNECTION\_CLOSED*

*Description* A TLS connection was closed normally.

*Context Data Data Type Allowed Values* ReasonForClosure uint8 close\_notify(0)

TLSVersion uint16 Version as defined in RFC5246, RFC8446

SourceIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

DestinationIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

71 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Upstream requirements:* [RS\\_Ids\\_00810](#page-21-14)

c

IdsM.c

d

c

**TION\_CLOSED**

<span id="page-71-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

<span id="page-71-4"></span>**[SWS\_TCPIP\_00008] Definition of imported datatypes of module TcpIp** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth Eth\_GeneralTypes.h Eth\_FilterActionType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType KeyM KeyM.h KeyM\_CertDataType

Std Std\_Types.h Std\_ReturnType

<span id="page-71-3"></span>implementation specific *Type* –

*Description* Configuration data structure of the TcpIp module.

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_Dem\_Type.h Dem\_EventStatusType

Rte\_KeyM\_Type.h KeyM\_CertificateIdType

Std\_Types.h Std\_VersionInfoType

**[SWS\_TCPIP\_00067] Definition of datatype TcpIp\_ConfigType** d

specific.

72 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Comment* The content of the configuration data structure is implementation

<span id="page-71-1"></span>**8.1 Imported types**

<span id="page-71-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* TcpIp.h

*Elements*

c

*Name* TcpIp\_ConfigType

Comtype

c

**[SWS\_TCPIP\_00009] Definition of datatype TcpIp\_DomainType** d

*Range* TCPIP\_AF\_INET 0x02 Use IPv4

**[SWS\_TCPIP\_00010] Definition of datatype TcpIp\_ProtocolType** d

**[SWS\_TCPIP\_00012] Definition of datatype TcpIp\_SockAddrType** d

*Type* [TcpIp\\_DomainType](#page-72-0)

from this structure via a cast to the specific struct type.)

**[SWS\_TCPIP\_00013] Definition of datatype TcpIp\_SockAddrInetType** d

*Type* [TcpIp\\_DomainType](#page-72-0)

*Type* uint16 *Comment* port number

*Comment* This is the code for the address format of this address

*Comment* This is the code for the address format of this address

5

73 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Description* Generic structure used by APIs to specify an IP address. (A specific address type can be derived

<span id="page-72-2"></span>TCPIP\_IPPROTO\_UDP 0x11 Use UDP

*Range* TCPIP\_IPPROTO\_TCP 0x06 Use TCP

<span id="page-72-0"></span>TCPIP\_AF\_INET6 0x1c Use IPv6

*Name* TcpIp\_DomainType

*Description* TcpIp address families.

*Name* TcpIp\_ProtocolType *Kind* Enumeration

*Name* TcpIp\_SockAddrType

*Name* TcpIp\_SockAddrInetType

domain

port

addr

<span id="page-72-1"></span>domain

*Description* Protocol type used by a socket.

*Kind* Type *Derived from* uint16

*Available via* TcpIp.h

*Available via* TcpIp.h

*Kind* Structure

*Available via* TcpIp.h

*Kind* Structure

c

c

c

*Elements*

*Elements*

4

*Comment* IPv4 address in network byte order *Description* This structure defines an IPv4 address type which can be derived from the generic address

**[SWS\_TCPIP\_00014] Definition of datatype TcpIp\_SockAddrInet6Type** d

*Comment* This is the code for the address format of this address

*Type* [TcpIp\\_DomainType](#page-72-0)

*Type* uint16 *Comment* port number

*Size* 4

<span id="page-73-0"></span>configured in the TcpIp module.

uint16 –

structure via cast.

*Type* Array of uint32

*Comment* IPv6 address in network byte order *Description* This structure defines a IPv6 address type which can be derived from the generic address

**[SWS\_TCPIP\_00030] Definition of datatype TcpIp\_LocalAddrIdType** d

**[SWS\_TCPIP\_00038] Definition of datatype TcpIp\_SocketIdType** d

*Description* Address identification type for unique identification of a local IP address and EthIf Controller

<span id="page-73-1"></span>5

74 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Type* Array of uint32

*Size* 1

structure via cast.

*Available via* TcpIp.h

*Kind* Structure

*Available via* TcpIp.h

*Kind* Type *Derived from* uint8

*Available via* TcpIp.h

*Kind* Type

*Name* TcpIp\_LocalAddrIdType

*Name* TcpIp\_SocketIdType

*Derived from Basetype Variation*

*Name* TcpIp\_SockAddrInet6Type

domain

port

addr

c

c

c

*Elements*

controller is ONLINE, i.e. communication via at least one IP address is possible.

controller is ONHOLD, i.e. no communication is currently possible (e.g. link down).

controller is OFFLINE, i.e. no communication

controller is STARTUP, i.e. IP address assignment in progress or ready for manual start, communication is currently not possible.

controller is SHUTDOWN, i.e. release of resources using the EthIf controller, release

4

<span id="page-74-0"></span>TCPIP\_STATE\_ONLINE – TCP/IP stack state for a specific EthIf

TCPIP\_STATE\_ONHOLD – TCP/IP stack state for a specific EthIf

TCPIP\_STATE\_OFFLINE – TCP/IP stack state for a specific EthIf

TCPIP\_STATE\_STARTUP – TCP/IP stack state for a specific EthIf

is possible.

– TCP/IP stack state for a specific EthIf

<span id="page-74-1"></span>– local IP address is assigned

– local IP address is unassigned

– local IP address is assigned, but cannot be

used as the network is not active

of IP address assignment.

*Description* Socket identifier type for unique identification of a TcpIp stack socket. TCPIP\_SOCKETID\_

uint8 –

*Available via* TcpIp.h

*Name* TcpIp\_StateType *Kind* Enumeration

*Available via* TcpIp.h

*Name* TcpIp\_IpAddrStateType

*Kind* Enumeration

*Available via* TcpIp.h

TCPIP\_STATE\_ SHUTDOWN

*Description* Specifies the TcpIp state for a specific EthIf controller.

TCPIP\_IPADDR\_STATE\_

TCPIP\_IPADDR\_STATE\_

TCPIP\_IPADDR\_STATE\_

*Description* Specifies the state of local IP address assignment

ASSIGNED

ONHOLD

UNASSIGNED

**[SWS\_TCPIP\_00082] Definition of datatype TcpIp\_IpAddrStateType** d

75 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

c

*Range*

c

*Range*

c

INVALID shall specify an invalid socket handle.

**[SWS\_TCPIP\_00073] Definition of datatype TcpIp\_StateType** d

all related resources have been released.

TCP socket and all related resources have

connection, TCP socket is still valid.

been released.

been released.

<span id="page-75-0"></span>– Static configured IPv4/IPv6 address.

– Linklocal IPv4/IPv6 address assignment using DoIP parameters.

– Dynamic configured IPv4/IPv6 address by

– Linklocal IPv4/IPv6 address assignment.

– Dynamic configured IPv4/IPv6 address by Router Advertisement.

– All configured TcpIpAssignmentMethods with

TcpIpAssignmentTrigger set to TCPIP\_

DHCP.

MANUAL

0x05 TLS handshake successfully established, TLS connection available.

0x03 A FIN signal was received on the TCP

**[SWS\_TCPIP\_00031] Definition of datatype TcpIp\_EventType** d

<span id="page-75-4"></span>TCPIP\_TCP\_RESET 0x01 TCP connection was reset, TCP socket and

TCPIP\_TCP\_CLOSED 0x02 TCP connection was closed successfully,

TCPIP\_UDP\_CLOSED 0x04 UDP socket and all related resources have

**[SWS\_TCPIP\_00065] Definition of datatype TcpIp\_IpAddrAssignmentType** d

*Name* TcpIp\_EventType *Kind* Enumeration

*Range*

c

*Range*

c

TCPIP\_TCP\_FIN\_ RECEIVED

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

**[SWS\_TCPIP\_00066] Definition of datatype TcpIp\_ReturnType** d

*Range* TCPIP\_E\_OK – operation completed successfully.

<span id="page-75-3"></span><span id="page-75-2"></span><span id="page-75-1"></span>TCPIP\_E\_NOT\_OK – operation failed. 5

76 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ROUTER

*Available via* TcpIp.h

*Kind* Enumeration

*Available via* TcpIp.h

*Name* TcpIp\_ReturnType *Kind* Enumeration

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

RFC 2474. [uint8]

<span id="page-76-2"></span>– operation failed because of an ARP/NDP cache miss.

<span id="page-76-0"></span>0x00 Specifies the maximum TCP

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

0x07 Specifies the interval in [s]

0x09 Specifies if the Path MTU

TCPIP\_PARAMID\_TTL 0x04 Specifies the time to live value for

TCPIP\_PARAMID\_DSCP 0x0b The 6-bit Differentiated Service

5

77 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[uint16]

[uint8]

4

TCPIP\_E\_PENDING – operation in progress

TCPIP\_E\_PHYS\_ADDR\_

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_TIME

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_PROBES\_

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_INTERVAL

TCPIP\_PARAMID\_TCP\_ OPTIONFILTER

TCPIP\_PARAMID\_ PATHMTU\_ENABLE

TCPIP\_PARAMID\_ FLOWLABEL

MAX

RXWND\_MAX

NAGLE

KEEPALIVE

TCPIP\_PARAMID\_ FRAMEPRIO

<span id="page-76-3"></span>**[SWS\_TCPIP\_00126] Definition of datatype TcpIp\_ParamIdType** d

<span id="page-76-1"></span>MISS

*Description* TcpIp specific return type.

*Name* TcpIp\_ParamIdType

*Available via* TcpIp.h

*Kind* Type *Derived from* uint8

c

*Range*

0x0c 0x0c Specifies if UDP checksum

0x0d 0x0d is used to assign a TLS

0x0e Initial TCP Retransmission

socket.

0x0f Specifies the maximum number of

0x10 Maximal TCP Retransmission

0x80 Start of vendor specific range of

4

TCPIP\_PARAMID\_UDP\_

TCPIP\_PARAMID\_TLS\_ CONNECTION\_ ASSIGNMENT

TCPIP\_PARAMID\_TCP\_ RETRANSMIT\_TIMEOUT

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_ MAX\_RETRANSMIT\_

TCPIP\_PARAMID\_ VENDOR\_SPECIFIC

*Description* Type for the specification of all supported Parameter IDs and their data types.

**[SWS\_TCPIP\_91004] Definition of datatype TcpIp\_ArpCacheEntryType** d

*Comment* IPv4 address in network byte order

*Comment* physical address in network byte order

78 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Comment* state of the address entry (TCPIP\_ARP\_ENTRY\_STATIC, TCPIP\_

ARP\_ENTRY\_VALID, TCPIP\_ARP\_ENTRY\_STALE)

*Type* Array of uint32

*Type* Array of uint8

*Size* 1

*Size* 6

*Type* uint8

MAXRTX

TIMEOUT

*Name* TcpIp\_ArpCacheEntryType

<span id="page-77-0"></span>InetAddr

PhysAddr

State

*Description* TcpIp\_ArpCacheEntries elements type

*Available via* TcpIp.h

*Kind* Structure

*Available via* TcpIp.h

c

c

*Elements*

CHECKSUM

AUTOSAR CP R24-11

handling shall be enabled (TRUE) or skipped (FALSE) on the related

connection reference to a TCP

unacknowledged segment is retransmitted (overrides TcpIpTcp RetransmissionTimeout (ECUC\_

unacknowledged segment is retransmitted (overrides TcpIpTcp MaxRetransmissionTimeout (ECUC\_TcpIp\_00340))

parameter IDs. [vendor specific]

socket. [boolean]

timeout before an

TcpIp\_00068))

TCP retransmissions

timeout before an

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

**[SWS\_TCPIP\_91003] Definition of datatype TcpIp\_NdpCacheEntryType** d

*Comment* IPv6 address in network byte order

*Comment* physical address in network byte order

**[SWS\_TCPIP\_91010] Definition of datatype TcpIp\_MeasurementIdxType** d

*Comment* state of the address entry (TCPIP\_NDP\_ENTRY\_STATIC, TCPIP\_

TCPIP\_MEAS\_DROP\_TCP 0x01 Measurement index of dropped

TCPIP\_MEAS\_DROP\_UDP 0x02 Measurement index of dropped

TCPIP\_MEAS\_DROP\_IPV4 0x03 Measurement index of dropped

TCPIP\_MEAS\_DROP\_IPV6 0x04 Measurement index of dropped

TCPIP\_MEAS\_ALL 0xFF represents all measurement

79 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-78-1"></span>NDP\_ENTRY\_VALID, TCPIP\_NDP\_ENTRY\_STALE)

*Type* Array of uint32

*Type* Array of uint8

*Size* 4

*Size* 6

*Type* uint8

*Name* TcpIp\_NdpCacheEntryType

<span id="page-78-0"></span>Inet6Addr

PhysAddr

State

*Name* TcpIp\_MeasurementIdxType

*Description* TcpIp\_NdpCacheEntries elements type

TCPIP\_MEAS\_ RESERVED\_1

TCPIP\_MEAS\_ RESERVED\_2

TCPIP\_MEAS\_ RESERVED\_3

*Description* Index to select specific measurement data

*Kind* Structure

*Available via* TcpIp.h

*Kind* Type *Derived from* uint8

*Available via* TcpIp.h

*Elements*

c

*Range*

c

**[SWS\_TCPIP\_91011] Definition of datatype TcpIp\_TlsConnectionIdType** d

*Description* TLS connection identifier type for unique identification of a TLS connection. TCPIP\_

**[SWS\_TCPIP\_00133] Definition of symbol TCPIP\_IPADDR\_ANY** d

**[SWS\_TCPIP\_00132] Definition of symbol TCPIP\_IP6ADDR\_ANY** d

**[SWS\_TCPIP\_00134] Definition of symbol TCPIP\_PORT\_ANY** d

*Value* implementation specific, defines the value used as wildcard for all IP6 address parts

5

80 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Value* implementation specific, defines the value used as wildcard

TLSCONNECTIONID\_INVALID shall specify an invalid TLS connection handle.

<span id="page-79-1"></span>*Basetype Variation*

uint16 –

uint8 –

*Name* TcpIp\_TlsConnectionIdType

*Kind* Type

*Available via* TcpIp.h

<span id="page-79-0"></span>**8.3 Symbol definitions**

*Name* TCPIP\_IPADDR\_ANY

*Description* IP address wildcard.

*Name* TCPIP\_IP6ADDR\_ANY

*Description* IP6 address wildcard.

*Name* TCPIP\_PORT\_ANY

*Value* Zero (0) is used as wildcard

*Kind* Symbol *Base Type* uint32

*Available via* TcpIp.

*Kind* Symbol *Base Type* uint32

*Available via* TcpIp.h

*Kind* Symbol *Base Type* uint16

*Derived from*

c

c

c

4

**[SWS\_TCPIP\_00135] Definition of symbol TCPIP\_LOCALADDRID\_ANY** d

*Value* implementation specific, defines the value used as wildcard

This is a list of functions provided for upper layer modules.

**[SWS\_TCPIP\_00002] Definition of API function TcpIp\_Init** d

instance for further processing.

[const TcpIp\\_ConfigType\\*](#page-71-3) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration data of the TcpIp module

*Description* This service initializes the TCP/IP Stack. TcpIp\_Init may not block the start-up process for an

81 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

indefinite amount of time. Caveats: The call of this service is mandatory before using the TcpIp

*Description* Port wildcard. *Available via* TcpIp.h

*Kind* Symbol

*Available via* TcpIp.h

*Name* TCPIP\_LOCALADDRID\_ANY

*Base Type* [TcpIp\\_LocalAddrIdType](#page-73-0)

*Description* LocalAddrId wildcard.

<span id="page-80-0"></span>**8.4 Function definitions**

<span id="page-80-1"></span>**8.4.1 General**

<span id="page-80-2"></span>**8.4.1.1 TcpIp\_Init**

*Service Name* TcpIp\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void TcpIp\_Init (

)

*Return value* void None

c

c

<span id="page-81-0"></span>**8.4.1.2 TcpIp\_GetVersionInfo**

*Service Name* TcpIp\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

*Available via* TcpIp.h

• Module Id

• Vendor Id

TCPIP\_VERSION\_INFO\_APIc

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void TcpIp\_GetVersionInfo (

)

*Description* Returns the version information.

**[SWS\_TCPIP\_00004] Definition of API function TcpIp\_GetVersionInfo** d

<span id="page-81-1"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_TcpIp\_00005]** dThe function [TcpIp\\_GetVersionInfo](#page-81-1)() shall return the ver-

**[SWS\_TcpIp\_00006]** dThe function [TcpIp\\_GetVersionInfo](#page-81-1)() shall be pre compile time configurable On/Off by the configuration parameter:

82 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

sion information of this module. The version information includes:

• Vendor specific version numbers (BSW00407).

<span id="page-82-0"></span>**8.4.2 Core Communication Control**

*Syntax* Std\_ReturnType TcpIp\_Close (

resources.

)

boolean Abort

**[SWS\_TCPIP\_00017] Definition of API function TcpIp\_Close** d

<span id="page-82-2"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

for the socket specified by [SocketId](#page-82-3) in case it is a TCP socket:

RST-Segment and releasing all related resources.

*Parameters (in)* SocketId Socket handle identifying the local socket resource.

resources.

*Description* By this API service the TCP/IP stack is requested to close the socket and release all related

**[SWS\_TcpIp\_00109]** dThe service [TcpIp\\_Close](#page-82-2)() shall perform the following actions

(a) **abort = FALSE:** the connection shall be terminated after performing a regular connection termination handshake and releasing all related resources.

(b) **abort = TRUE:** connection shall immediately be terminated by sending a

2. if the socket is in the Listen state, the Listen state shall be left immediately and

**[SWS\_TcpIp\_00110]** dThe service [TcpIp\\_Close](#page-82-2)() shall release all related resources

Note: The upper layer will be notified via [<Up\\_TcpIpEvent>](#page-120-4)(TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_RESET or TCPIP\_UDP\_CLOSED) after the socket and all related re-

83 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

immediately for the socket specified by [SocketId](#page-82-3) in case it is a UDP socket .c

<span id="page-82-3"></span>Abort TRUE: connection will immediately be terminated by sending a

RST-Segment and releasing all related resources. FALSE: connection will be terminated after performing a regular connection termination handshake and releasing all related

E\_NOT\_OK: The request has not been accepted.

<span id="page-82-1"></span>**8.4.2.1 TcpIp\_Close**

*Service Name* TcpIp\_Close

*Sync/Async* Asynchronous

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

1. if the connection is active and

related resources shall be released.

c

c

sources have been released. After this call the [SocketId](#page-82-3) is invalid until allocated

**[SWS\_TCPIP\_00015] Definition of API function TcpIp\_Bind** d

uint16\* PortPtr

*Return value* Std\_ReturnType Result of operation

resource.

<span id="page-83-1"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId, [TcpIp\\_LocalAddrIdType](#page-73-0) LocalAddrId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

<span id="page-83-3"></span><span id="page-83-2"></span>LocalAddrId IP address identifier representing the local IP address and EthIf controller to bind the socket to.

has to be specified as LocalAddrId.

incoming packet has no effect then.

the parameter to the chosen value.

E\_OK The request has been accepted

transmission.

LocalAddrId. *Parameters (inout)* PortPtr Pointer to memory where the local port to which the socket shall

use) *Description* By this API service the TCP/IP stack is requested to bind a UDP or TCP socket to a local

**[SWS\_TcpIp\_00111]** dThe service [TcpIp\\_Bind](#page-83-1)() shall bind the socket specified by parameter [SocketId](#page-83-2) to the local resource specified by parameters [LocalAddrId](#page-83-3)

84 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Note: to listen to all EthIf controller, TCPIP\_LOCALADDRID\_ANY

In case the socket shall be used as client socket, the IP address and EthIf controller represented by LocalAddrId is used for

Note: for an automatic selection of the Local IP address and EthIf Controller, TCPIP\_LOCALADDRID\_ANY has to be specified as

be bound is specified. In case the parameter is specified as TCPIP\_PORT\_ANY, the TCP/IP stack shall choose the local port automatically from the range 49152 to 65535 and shall update

E\_NOT\_OK The request has not been accepted (e.g. address in

Note: to listen on any IP addresss of a EthIf controller, the configuration parameter TcpIpStaticIpAddress referenced by LocalAddrId must be set to "ANY". The remote IP address of an

again with [TcpIp\\_GetSocket](#page-118-3)().

*Service Name* TcpIp\_Bind

*Service ID [hex]* 0x05

*Parameters (out)* None

*Available via* TcpIp.h

c

and PortPtr.c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType TcpIp\_Bind (

)

<span id="page-83-0"></span>**8.4.2.2 TcpIp\_Bind**

Note: Sockets that shall be switched in a listening state later on must be bound to a local resource. Optionally this API can be used to specify the local IP address and port

**[SWS\_TcpIp\_00146]** d[TcpIp\\_Bind](#page-83-1)() shall check if there is another socket already bound to the same port, protocol and local address and if that is the case refuse the request and return E\_NOT\_OK. If development error detection is enabled, the service [TcpIp\\_Bind](#page-83-1)() shall also raise the development error code TCPIP\_E\_ADDRINUSE.c

dIf development error detection is enabled: [TcpIp\\_Bind](#page-83-1)() shall check if the parameter [LocalAddrId](#page-83-3) is valid. If the check fails, [TcpIp\\_Bind](#page-83-1)() shall refuse the request and

d[TcpIp\\_Bind](#page-83-1)() shall check if the local address specified by [LocalAddrId](#page-83-3) is as-

used by later calls of [TcpIp\\_TcpConnect](#page-84-3)() or [TcpIp\\_UdpTransmit](#page-108-4)().

raise the development error code TCPIP\_E\_ADDRNOTAVAIL instead.c

signed and if that is not the case refuse the request and return E\_NOT\_OKc

**[SWS\_TCPIP\_00022] Definition of API function TcpIp\_TcpConnect** d

<span id="page-84-3"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Description* By this API service the TCP/IP stack is requested to establish a TCP connection to the

85 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-84-5"></span><span id="page-84-4"></span>RemoteAddrPtr IP address and port of the remote host to connect to.

remoteAddrPtr found.

E\_NOT\_OK: The request has not been accepted, e.g. connection is already established or no route to destination specified by

[const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr

<span id="page-84-1"></span>**[SWS\_TcpIp\_00147]**

<span id="page-84-2"></span>**[SWS\_TcpIp\_00254]**

<span id="page-84-0"></span>**8.4.2.3 TcpIp\_TcpConnect**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c

*Sync/Async* Asynchronous

*Service Name* TcpIp\_TcpConnect

)

*Syntax* Std\_ReturnType TcpIp\_TcpConnect (

configured peer.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-21-15)

*Upstream requirements:* [SRS\\_Eth\\_00045](#page-21-16)

**[SWS\_TcpIp\_00112]** dThe service [TcpIp\\_TcpConnect](#page-84-3)() shall establish a TCP connection between the local socket specified by parameter [SocketId](#page-84-4) and the remote

**[SWS\_TcpIp\_00129]** dIf development error detection is enabled and the parameter [RemoteAddrPtr](#page-84-5) equals NULL\_PTR, the [TcpIp\\_TcpConnect](#page-84-3)() function shall raise

socket specified with parameter [RemoteAddrPtr](#page-84-5).c

*Syntax* Std\_ReturnType TcpIp\_TcpListen (

socket identifier.

)

<span id="page-85-0"></span>**8.4.2.4 TcpIp\_TcpListen**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c

tions).c

[nels](#page-85-3).c

*Service Name* TcpIp\_TcpListen

*Sync/Async* Asynchronous

the development error code TCPIP\_E\_PARAM\_POINTER.c

**[SWS\_TCPIP\_00023] Definition of API function TcpIp\_TcpListen** d

<span id="page-85-1"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

<span id="page-85-3"></span><span id="page-85-2"></span>MaxChannels Maximum number of new parallel connections established on this

configured to be a server socket.

E\_NOT\_OK: The request has not been accepted, the socket is not

listen connection.

*Description* By this API service the TCP/IP stack is requested to listen on the TCP socket specified by the

**[SWS\_TcpIp\_00113]** dThe service [TcpIp\\_TcpListen](#page-85-1)() shall put the socket specified by [SocketId](#page-85-2) to the listen state (i.e. local socket is listening for incoming connec-

**[SWS\_TcpIp\_00114]** dTcpIp shall derive a separate socket from the listen socket to establish a new connection from an incoming connection request on the listen socket and limit the number of new parallel connections to the value specified by [MaxChan-](#page-85-3)

86 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

uint16 MaxChannels

<span id="page-86-0"></span>**8.4.2.5 TcpIp\_TcpReceived**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

consumed bytes specified by [Length](#page-86-4).c

<span id="page-86-1"></span>**8.4.2.6 TcpIp\_RequestComMode**

*Service Name* TcpIp\_RequestComMode

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-86-5"></span>)

*Syntax* Std\_ReturnType TcpIp\_RequestComMode ( uint8 CtrlIdx, [TcpIp\\_StateType](#page-74-0) State

c

*Sync/Async* Asynchronous

*Service Name* TcpIp\_TcpReceived

)

*Syntax* Std\_ReturnType TcpIp\_TcpReceived (

uint32 Length

**[SWS\_TCPIP\_00024] Definition of API function TcpIp\_TcpReceived** d

<span id="page-86-2"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Description* By this API service the reception of socket data is confirmed to the TCP/IP stack.

**[SWS\_TcpIp\_00115]** dThe service [TcpIp\\_TcpReceived](#page-86-2)() shall increase the TCP receive window of the socket specified by [SocketId](#page-86-3) considering the number of finally

**[SWS\_TCPIP\_00070] Definition of API function TcpIp\_RequestComMode** d

State Requested TcpIp state.

5

87 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

CtrlIdx EthIf controller index to identify the communication network where the TcpIp state is requested.

<span id="page-86-4"></span><span id="page-86-3"></span>Length Number of bytes finally consumed by the upper layer.

E\_NOT\_OK: The request has not been accepted

4

**[SWS\_TcpIp\_00071]** dIf TCPIP\_STATE\_ONLINE is requested, the TcpIp module shall initiate activation of the TcpIp communication on the related EthIf controller (e.g. start IP-Address assignment according to the configured IP address assignment policy for

<span id="page-87-0"></span>**[SWS\_TcpIp\_00072]** dIf TCPIP\_STATE\_OFFLINE is requested, the TcpIp module shall initiate deactivation of the TcpIp communication on the related EthIf controller

<span id="page-87-1"></span>**[SWS\_TcpIp\_00074]** dIf TCPIP\_STATE\_ONHOLD is requested, the TcpIp module shall set the TcpIp communication to on hold, i.e. new transmit requests shall not be ac-

**[SWS\_TcpIp\_00089]** dIf TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN is requested as state the function [TcpIp\\_RequestComMode](#page-86-5)() shall abort with E\_NOT\_OK and report TCPIP\_E\_INV\_ARG if development error detection is enabled.c

Note: According to [\[SWS\\_TcpIp\\_00075\]](#page-60-0) and [\[SWS\\_TcpIp\\_00077\]](#page-61-0) TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN are intermediate states arising from requesting TCPIP\_STATE\_OFFLINE or TCPIP\_STATE\_ONLINE. Re-

88 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Description* By this API service the TCP/IP stack is requested to change the TcpIp state of the communication network identified by EthIf controller index.

E\_NOT\_OK: Service denied

*Return value* Std\_ReturnType E\_OK: Service accepted

(e.g. close all sockets using the specified EthIf controller).c

cepted, but sockets and assigned IP addresses shall be kept.c

questing these intermediate states is not useful.

*Available via* TcpIp.h

the EthIf controller).c

c

<span id="page-88-0"></span>**8.4.3 Extended Communication Control and Information**

*Syntax* Std\_ReturnType TcpIp\_RequestIpAddrAssignment (

uint8 Netmask,

<span id="page-88-2"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalAddrId, [TcpIp\\_IpAddrAssignmentType](#page-75-0) Type,

[const TcpIp\\_SockAddrType\\*](#page-72-1) LocalIpAddrPtr,

[const TcpIp\\_SockAddrType\\*](#page-72-1) DefaultRouterPtr

<span id="page-88-3"></span>LocalAddrId IP address index specifying the IP address for which an assignment shall be initiated. Type Type of IP address assignment which shall be initiated LocalIpAddrPtr Pointer to structure containing the IP address which shall be

NULL\_PTR otherwise.

<span id="page-88-6"></span>STATIC.

*Description* By this API service the local IP address assignment for the IP address specified by LocalAddrId

**[SWS\_TcpIp\_00116]** dThe service [TcpIp\\_RequestIpAddrAssignment](#page-88-2)() shall initiate the local IP address assignment according to the IP address table entry specified

**[SWS\_TcpIp\_00079]** dIn case [TcpIp\\_RequestIpAddrAssignment](#page-88-2)() is called with parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC and no [TcpIp-](#page-236-1)[StaticIpAddressConfig](#page-236-1) container is configured for the [TcpIpLocalAddr](#page-230-0) specified by parameter [LocalAddrId](#page-88-3), TcpIp shall assign the IP address, netmask and [d](#page-88-6)efault router specified by parameter [LocalIpAddrPtr](#page-88-4), [Netmask](#page-88-5) and [Default-](#page-88-6)

89 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Return value* Std\_ReturnType E\_OK: The request has been accepted

shall be initiated.

by [LocalAddrId](#page-88-3) using the method specified by Type.c

<span id="page-88-5"></span>Netmask Network mask of IPv4 address or address prefix of IPv6 address

DefaultRouterPtr Pointer to structure containing the IP address of the default router

E\_NOT\_OK: The request has not been accepted

<span id="page-88-4"></span>assigned to the EthIf controller indirectly specified via LocalAddr Id. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

in CIDR Notation. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_

(gateway) which shall be assigned. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ ASSIGNMENT\_STATIC, can be set to NULL\_PTR otherwise.

**[SWS\_TCPIP\_00037] Definition of API function TcpIp\_RequestIpAddrAssign-**

<span id="page-88-1"></span>**8.4.3.1 TcpIp\_RequestIpAddrAssignment**

*Service Name* TcpIp\_RequestIpAddrAssignment

)

*Service ID [hex]* 0x0A

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

**ment** d

[RouterPtr](#page-88-6) as soon as TCPIP\_STATE\_ONLINE is requested or immediately if already

**[SWS\_TcpIp\_00080]** dIn case a multicast address is assigned, TcpIp shall derive the related physical address from the multicast IP address and add the derived address to the Eth MAC address filter by calling EthIf\_UpdatePhysAddrFilter() with action

**[SWS\_TcpIp\_00299]** dIn case [TcpIp\\_RequestIpAddrAssignment](#page-88-2)() is called with parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_ALL, the IP address assignment for the IP address table entry specified by [LocalAddrId](#page-88-3) shall be initiated for all configured [TcpIpAssignmentMethod](#page-234-0) with [TcpIpAssignmentTrigger](#page-235-0) set to

**[SWS\_TcpIp\_00195]** dIf [TcpIp\\_RequestIpAddrAssignment](#page-88-2)() is called for a [Lo](#page-88-3)[calAddrId](#page-88-3) configured with [TcpIpAssignmentTrigger](#page-235-0) set to TCPIP\_MANUAL,

**[SWS\_TcpIp\_00196]** dIf [TcpIp\\_ReleaseIpAddrAssignment](#page-90-2) is called for a [Lo](#page-90-3)[calAddrId](#page-90-3) configured with [TcpIpAssignmentTrigger](#page-235-0) set to TCPIP\_MANUAL,

**[SWS\_TcpIp\_00197]** d[TcpIpAddrAssignment](#page-233-1) configured with [TcpIpAssign-](#page-235-0)

**[SWS\_TcpIp\_00198]** dIf [TcpIp\\_RequestIpAddrAssignment](#page-88-2)() is called for a [Lo](#page-88-3)[calAddrId](#page-88-3) configured with [TcpIpAssignmentTrigger](#page-235-0) set to TCPIP\_AUTOMATIC,

**[SWS\_TcpIp\_00199]** dIf [TcpIp\\_ReleaseIpAddrAssignment](#page-90-2)() is called for a [Lo](#page-90-3)[calAddrId](#page-90-3) configured with [TcpIpAssignmentTrigger](#page-235-0) set to TCPIP\_AUTOMATIC,

90 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIp shall consider the related assignment as available.c

TcpIp shall consider the related assignment as unavailable.c

TcpIp shall reject the request and return E\_NOT\_OK.c

TcpIp shall reject the request and return E\_NOT\_OK.c

[mentTrigger](#page-235-0) set to TCPIP\_AUTOMATIC shall always be available.c

requested.c

TCPIP\_MANUAL.c

set to ETH\_ADD\_TO\_FILTER.c

<span id="page-90-0"></span>**8.4.3.2 TcpIp\_ReleaseIpAddrAssignment**

*Service Name* TcpIp\_ReleaseIpAddrAssignment

)

*Service ID [hex]* 0x0B

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-90-1"></span>**8.4.3.3 TcpIp\_ResetIpAssignment**

*Service Name* TcpIp\_ResetIpAssignment

*Service ID [hex]* 0x1b

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType TcpIp\_ResetIpAssignment (

<span id="page-90-4"></span>void )

*Return value* Std\_ReturnType E\_OK: success

*Description* Resets all learned IP-addresses to invalid values.

by [LocalAddrId](#page-90-3).c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType TcpIp\_ReleaseIpAddrAssignment (

*Return value* Std\_ReturnType E\_OK: The request has been accepted

shall be released.

[TcpIp\\_LocalAddrIdType](#page-73-0) LocalAddrId

*Parameters (in)* LocalAddrId IP address index specifying the IP address for which an

*Description* By this API service the local IP address assignment for the IP address specified by LocalAddrId

**[SWS\_TcpIp\_00117]** dThe service [TcpIp\\_ReleaseIpAddrAssignment](#page-90-2)() shall release the local IP address assignment related to the IP address table entry specified

**[SWS\_TCPIP\_00215] Definition of API function TcpIp\_ResetIpAssignment** d

5

91 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-90-3"></span><span id="page-90-2"></span>assignment shall be released.

E\_NOT\_OK: The request has not been accepted

E\_NOT\_OK: switch port could not be initialized

d

c

**[SWS\_TCPIP\_00078] Definition of API function TcpIp\_ReleaseIpAddrAssignment**

4

dThe service [TcpIp\\_ResetIpAssignment](#page-90-4)() shall reset all persistently stored IP addresses in the NvMBlock (see [[\[ECUC\\_TcpIp\\_00184\]](#page-238-1)]) to invalid values (e.g. to

Note: The next time the [TcpIpAddrAssignment](#page-233-1) configured with TCPIP\_STORE are started, the related address assignment method are started to obtain new IP ad-

dThe service [TcpIp\\_ResetIpAssignment](#page-90-4)() shall be pre compile time configurable On/Off by the configuration parameter: [TcpIpResetIpAssignmentApi](#page-143-0) (see

**[SWS\_TCPIP\_00039] Definition of API function TcpIp\_IcmpTransmit** d

<span id="page-91-3"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalIpAddrId, [const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr,

<span id="page-91-4"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-91-5"></span>message.

5

92 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

RemoteAddrPtr pointer to struct representing the remote address

controller which shall be used for transmission of the ICMP

*Available via* TcpIp.h

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-22-5)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-22-5)

0.0.0.0 for IPv4 addresses).c

<span id="page-91-1"></span>**[SWS\_TcpIp\_00216]**

<span id="page-91-2"></span>**[SWS\_TcpIp\_00217]**

[\[ECUC\\_TcpIp\\_00182\]](#page-143-1)).c

<span id="page-91-0"></span>**8.4.3.4 TcpIp\_IcmpTransmit**

*Service Name* TcpIp\_IcmpTransmit

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

)

*Syntax* Std\_ReturnType TcpIp\_IcmpTransmit (

uint8 Ttl, uint8 Type, uint8 Code, uint16 DataLength, const uint8\* DataPtr

c

dresses.

4

<span id="page-92-3"></span>DataLength length of ICMP message

*Description* By this API service the TCP/IP stack sends an ICMP message according to the specified

**[SWS\_TcpIp\_00118]** dThe service [TcpIp\\_IcmpTransmit](#page-91-3)() shall (a) construct an ICMP message according to the parameters [Type](#page-92-1), [Code](#page-92-2), [DataLength](#page-92-3) and [DataPtr](#page-92-4) and (b) transmit the ICMP message using the local IP address and EthIf controller specified by [LocalIpAddrId](#page-91-4) to the destination specified by [RemoteAddrPtr](#page-91-5) using

**[SWS\_TCPIP\_00187] Definition of API function TcpIp\_IcmpV6Transmit** d

<span id="page-92-5"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalIpAddrId, [const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr,

<span id="page-92-6"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-92-7"></span>message.

5

93 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

RemoteAddrPtr pointer to struct representing the remote address

controller which shall be used for transmission of the ICMPv6

*Return value* Std\_ReturnType Result of operation

parameters.

a time to live value according to the parameter Ttl.c

*Syntax* Std\_ReturnType TcpIp\_IcmpV6Transmit (

uint8 HopLimit, uint8 Type, uint8 Code, uint16 DataLength, const uint8\* DataPtr

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-92-0"></span>**8.4.3.5 TcpIp\_IcmpV6Transmit**

*Service Name* TcpIp\_IcmpV6Transmit

)

*Service ID [hex]* 0x18

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

<span id="page-92-2"></span>message data) Code code field value to be used in the ICMP message

Ttl Time to live value to be used for the ICMP message. If 0 is

<span id="page-92-4"></span>DataPtr Pointer to data which shall be sent as ICMP message data

<span id="page-92-1"></span>specified the default value shall be used. Type type field value to be used in the ICMP message (Note: the value

of the type field determines the format of the remaining ICMP

E\_OK The ICMP message has been sent successfully E\_NOT\_OK The ICMP message was not sent.

4

<span id="page-93-4"></span>DataLength length of ICMPv6 message

*Description* By this API service the TCP/IP stack sends an ICMPv6 message according to the specified

**[SWS\_TcpIp\_00230]** dThe service [TcpIp\\_IcmpV6Transmit](#page-92-5)() shall (a) construct an ICMPv6 message according to the parameters [Type](#page-93-2), [Code](#page-93-3), [DataLength](#page-93-4) and [Dat](#page-93-5)[aPtr](#page-93-5) and (b) transmit the ICMPv6 message using the local IP address and EthIf controller specified by [LocalIpAddrId](#page-92-6) to the destination specified by [RemoteAddrPtr](#page-92-7)

*Return value* Std\_ReturnType Result of operation

using a Hop Limit value according to the parameter [HopLimit](#page-93-6).c

<span id="page-93-1"></span>**[SWS\_TCPIP\_00040] Definition of API function TcpIp\_DhcpReadOption**

<span id="page-93-7"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalIpAddrId,

<span id="page-93-8"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-93-9"></span>Option DHCP option (note: according to IANA DHCP Options)

5

94 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

controller for which the DHCP option shall be read.

parameters.

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-93-0"></span>**8.4.3.6 TcpIp\_DhcpReadOption**

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Service Name* TcpIp\_DhcpReadOption

)

*Service ID [hex]* 0x0D *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

*Syntax* Std\_ReturnType TcpIp\_DhcpReadOption (

uint8 Option, uint8\* DataLength, uint8\* DataPtr

c

d

<span id="page-93-6"></span>HopLimit Hop Limit value to be used for the ICMPv6 message. If 0 is

<span id="page-93-3"></span>ICMPv6 message data) Code code field value to be used in the ICMPv6 message

<span id="page-93-2"></span>Type type field value to be used in the ICMPv6 message. (Note: the

<span id="page-93-5"></span>DataPtr Pointer to data which shall be sent as ICMPv6 message data

specified the default value shall be used.

value of the type field determines the format of the remaining

E\_OK: The ICMPv6 message has been sent successfully E\_NOT\_OK: The ICMPv6 message was not sent.

<span id="page-94-5"></span>buffer. Will be overwritten with the length of the actual data.

E\_OK requested data retrieved successfully. E\_NOT\_OK requested data could not be retrieved.

4 *Parameters (inout)* DataLength As input parameter, contains the length of the provided data

*Description* By this API service the TCP/IP stack retrieves DHCP option data identified by parameter option

dIf development error detection is enabled: [TcpIp\\_DhcpReadOption](#page-93-7)() shall check if the parameter [LocalIpAddrId](#page-93-8) is valid. If the check fails, [TcpIp\\_DhcpReadOp-](#page-93-7)

dIf development error detection is enabled: [TcpIp\\_DhcpReadOption](#page-93-7)() shall check if the parameter [Option](#page-93-9) is valid. If the check fails, [TcpIp\\_DhcpReadOption](#page-93-7)() shall

dIf development error detection is enabled: [TcpIp\\_DhcpReadOption](#page-93-7)() shall check if the parameter [DataLength](#page-94-5) is valid (i.e. the buffer is large enough for the requested option). If the check fails, [TcpIp\\_DhcpReadOption](#page-93-7)() shall raise the development

dIf the requested option has been set for the address specified by [LocalIpAddrId](#page-93-8), [TcpIp\\_DhcpReadOption](#page-93-7)() shall copy this option into the buffer provided by [Dat](#page-94-6)[aPtr](#page-94-6), set the parameter [DataLength](#page-94-5) to the length of the option and return E\_OK.c

dIf the requested option has not been set for the address specified by [LocalI](#page-93-8)[pAddrId](#page-93-8), [TcpIp\\_DhcpReadOption](#page-93-7)() shall set the parameter [DataLength](#page-94-5) to zero,

95 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

leave the buffer provided by [DataPtr](#page-94-6) unchanged and return E\_OK.c

*Parameters (out)* DataPtr Pointer to memory containing DHCP option data

<span id="page-94-6"></span>for already received DHCP options.

[tion](#page-93-7)() shall raise the development error TCPIP\_E\_INV\_ARG.c

*Return value* Std\_ReturnType Result of operation

*Available via* TcpIp.h

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

raise the development error TCPIP\_E\_INV\_ARG.c

<span id="page-94-0"></span>**[SWS\_TcpIp\_00233]**

<span id="page-94-1"></span>**[SWS\_TcpIp\_00234]**

<span id="page-94-2"></span>**[SWS\_TcpIp\_00235]**

error TCPIP\_E\_INV\_ARG.c

<span id="page-94-3"></span>**[SWS\_TcpIp\_00236]**

<span id="page-94-4"></span>**[SWS\_TcpIp\_00237]**

c

<span id="page-95-0"></span>**8.4.3.7 TcpIp\_DhcpV6ReadOption**

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Service Name* TcpIp\_DhcpV6ReadOption

)

*Service ID [hex]* 0x19

*Available via* TcpIp.h

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

shall raise the development error TCPIP\_E\_INV\_ARG.c

<span id="page-95-2"></span>**[SWS\_TcpIp\_00238]**

<span id="page-95-3"></span>**[SWS\_TcpIp\_00239]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType TcpIp\_DhcpV6ReadOption (

uint16 Option, uint16\* DataLength, uint8\* DataPtr

*Return value* Std\_ReturnType Result of operation

d

c

<span id="page-95-1"></span>**[SWS\_TCPIP\_00189] Definition of API function TcpIp\_DhcpV6ReadOption**

<span id="page-95-4"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalIpAddrId,

*Parameters (inout)* DataLength As input parameter, contains the length of the provided data

*Description* By this API service the TCP/IP stack retrieves DHCPv6 option data identified by parameter

dIf development error detection is enabled: [TcpIp\\_DhcpV6ReadOption](#page-95-4)() shall check if the parameter [LocalIpAddrId](#page-95-5) is valid. If the check fails, [TcpIp\\_-](#page-95-4)

dIf development error detection is enabled: [TcpIp\\_DhcpV6ReadOption](#page-95-4)() shall check if the parameter [Option](#page-95-6) is valid. If the check fails, [TcpIp\\_DhcpV6ReadOption](#page-95-4)()

96 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[DhcpV6ReadOption](#page-95-4)() shall raise the development error TCPIP\_E\_INV\_ARG.c

*Parameters (out)* DataPtr Pointer to memory containing DHCPv6 option data

option for already received DHCPv6 options.

<span id="page-95-5"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-95-8"></span><span id="page-95-7"></span><span id="page-95-6"></span>Option DHCP option (note: according to IANA DHCP[v6] Options)

controller for which the DHCPv6 option shall be read.

E\_OK: requested data retrieved successfully. E\_NOT\_OK: requested data could not be retrieved.

buffer. Will be overwritten with the length of the actual data.

<span id="page-96-2"></span>**[SWS\_TcpIp\_00240]**

error TCPIP\_E\_INV\_ARG.c

<span id="page-96-3"></span>**[SWS\_TcpIp\_00241]**

<span id="page-96-4"></span>**[SWS\_TcpIp\_00242]**

d

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

*Upstream requirements:* [SRS\\_Eth\\_00066](#page-22-13)

<span id="page-96-0"></span>**8.4.3.8 TcpIp\_DhcpWriteOption**

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Service Name* TcpIp\_DhcpWriteOption

*Service ID [hex]* 0x0E *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Parameters (in)*

)

*Syntax* Std\_ReturnType TcpIp\_DhcpWriteOption (

uint8 Option, uint8 DataLength, const uint8\* DataPtr

dIf development error detection is enabled: [TcpIp\\_DhcpV6ReadOption](#page-95-4)() shall check if the parameter [DataLength](#page-95-7) is valid (i.e. the buffer is large enough for the requested option). If the check fails, [TcpIp\\_DhcpV6ReadOption](#page-95-4)() shall raise the development

dIf the requested option has been set for the address specified by [LocalIpAddrId](#page-95-5), [TcpIp\\_DhcpV6ReadOption](#page-95-4)() shall copy this option into the buffer provided by [Dat](#page-95-8)[aPtr](#page-95-8), set the parameter [DataLength](#page-95-7) to the length of the option and return E\_OK.c

dIf the requested option has not been set for the address specified by [LocalIpAd](#page-95-5)[drId](#page-95-5), [TcpIp\\_DhcpV6ReadOption](#page-95-4)() shall set the parameter [DataLength](#page-95-7) to zero,

leave the buffer provided by [DataPtr](#page-95-8) unchanged and return E\_OK.c

<span id="page-96-1"></span>**[SWS\_TCPIP\_00020] Definition of API function TcpIp\_DhcpWriteOption**

<span id="page-96-5"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalIpAddrId,

<span id="page-96-8"></span>DataLength length of DHCP option data

5

97 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-96-6"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-96-7"></span>Option DHCP option (note: according to IANA DHCP Options)

<span id="page-96-9"></span>DataPtr Pointer to memory containing DHCP option data

controller for which the DHCP option shall be written.

4

*Description* By this API service the TCP/IP stack writes the DHCP option data identified by parameter

dIf development error detection is enabled: [TcpIp\\_DhcpWriteOption](#page-96-5)() shall check if the parameter [LocalIpAddrId](#page-96-6) is valid. If the check fails, [TcpIp\\_DhcpWriteOp-](#page-96-5)

dIf development error detection is enabled: [TcpIp\\_DhcpWriteOption](#page-96-5)() shall check if the parameter [Option](#page-96-7) is valid. If the check fails, [TcpIp\\_DhcpWriteOption](#page-96-5)() shall

dIf development error detection is enabled: [TcpIp\\_DhcpWriteOption](#page-96-5)() shall check if the parameter [DataLength](#page-96-8) is valid (i.e. the length of the provided option is not larger than supported by the protocol). If the check fails, [TcpIp\\_DhcpWriteOption](#page-96-5)() shall

dIf the length indicated by [DataLength](#page-96-8) is larger than zero [TcpIp\\_DhcpWriteOp](#page-96-5)[tion](#page-96-5)() shall set the option identified by [Option](#page-96-7) to the value provided by [DataPtr](#page-96-9)

dIf the length indicated by [DataLength](#page-96-8) is equal to zero [TcpIp\\_DhcpWriteOption](#page-96-5)() shall unset the option identified by [Option](#page-96-7) for the address specified by [LocalIpAd-](#page-96-6)

98 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

internally for the address specified by [LocalIpAddrId](#page-96-6) and return E\_OK.c

E\_OK no error occured.

E\_NOT\_OK DHCP option data could not be written.

*Parameters (out)* None

*Available via* TcpIp.h

<span id="page-97-0"></span>**[SWS\_TcpIp\_00243]**

<span id="page-97-1"></span>**[SWS\_TcpIp\_00244]**

<span id="page-97-2"></span>**[SWS\_TcpIp\_00245]**

<span id="page-97-3"></span>**[SWS\_TcpIp\_00246]**

<span id="page-97-4"></span>**[SWS\_TcpIp\_00247]**

[drId](#page-96-6) and return E\_OK.c

c

*Return value* Std\_ReturnType Result of operation

[tion](#page-96-5)() shall raise the development error TCPIP\_E\_INV\_ARG.c

option.

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

raise the development error TCPIP\_E\_INV\_ARG.c

raise the development error TCPIP\_E\_INV\_ARG.c

<span id="page-98-0"></span>**8.4.3.9 TcpIp\_DhcpV6WriteOption**

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Service Name* TcpIp\_DhcpV6WriteOption

)

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-98-2"></span>**[SWS\_TcpIp\_00248]**

<span id="page-98-3"></span>**[SWS\_TcpIp\_00249]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType TcpIp\_DhcpV6WriteOption (

uint16 Option, uint16 DataLength, const uint8\* DataPtr

*Return value* Std\_ReturnType Result of operation

option.

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

d

c

<span id="page-98-1"></span>**[SWS\_TCPIP\_00190] Definition of API function TcpIp\_DhcpV6WriteOption**

<span id="page-98-4"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalIpAddrId,

<span id="page-98-7"></span>DataLength length of DHCPv6 option data

*Description* By this API service the TCP/IP stack writes the DHCPv6 option data identified by parameter

dIf development error detection is enabled: [TcpIp\\_DhcpV6WriteOption](#page-98-4)() shall check if the parameter [LocalIpAddrId](#page-98-5) is valid. If the check fails, [TcpIp\\_-](#page-98-4) [DhcpV6WriteOption](#page-98-4)() shall raise the development error TCPIP\_E\_INV\_ARG.c

dIf development error detection is enabled: [TcpIp\\_DhcpV6WriteOption](#page-98-4)() shall check if the parameter [Option](#page-98-6) is valid. If the check fails, [TcpIp\\_-](#page-98-4) [DhcpV6WriteOption](#page-98-4)() shall raise the development error TCPIP\_E\_INV\_ARG.c

99 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-98-5"></span>LocalIpAddrId IP address identifier representing the local IP address and EthIf

<span id="page-98-6"></span>Option DHCP option (note: according to IANA DHCP[v6] Options

<span id="page-98-8"></span>DataPtr Pointer to memory containing DHCPv6 option data

E\_OK: no error occured.

controller for which the DHCPv6 option shall be written.

E\_NOT\_OK: DHCPv6 option data could not be written.

<span id="page-99-1"></span>**[SWS\_TcpIp\_00250]**

<span id="page-99-2"></span>**[SWS\_TcpIp\_00251]**

<span id="page-99-3"></span>**[SWS\_TcpIp\_00252]**

return E\_OK.c

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

*Upstream requirements:* [SRS\\_Eth\\_00065](#page-22-14)

<span id="page-99-0"></span>**8.4.3.10 TcpIp\_ChangeParameter**

*Service Name* TcpIp\_ChangeParameter

)

*Service ID [hex]* 0x0F

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

specified by [LocalIpAddrId](#page-98-5) and return E\_OK.c

*Syntax* Std\_ReturnType TcpIp\_ChangeParameter (

dIf development error detection is enabled: [TcpIp\\_DhcpV6WriteOption](#page-98-4)() shall check if the parameter [DataLength](#page-98-7) is valid (i.e. the length of the provided option is not larger than supported by the protocol). If the check fails, [TcpIp\\_-](#page-98-4) [DhcpV6WriteOption](#page-98-4)() shall raise the development error TCPIP\_E\_INV\_ARG.c

dIf the length indicated by [DataLength](#page-98-7) is larger than zero [TcpIp\\_-](#page-98-4) [DhcpV6WriteOption](#page-98-4)() shall set the option identified by [Option](#page-98-6) to the value provided by [DataPtr](#page-98-8) internally for the address specified by [LocalIpAddrId](#page-98-5) and

dIf the length indicated by [DataLength](#page-98-7) is equal to zero [TcpIp\\_-](#page-98-4) [DhcpV6WriteOption](#page-98-4)() shall unset the option identified by [Option](#page-98-6) for the address

**[SWS\_TCPIP\_00016] Definition of API function TcpIp\_ChangeParameter** d

<span id="page-99-7"></span>SocketId Socket identifier of the related local socket resource.

<span id="page-99-6"></span>ParameterValue Pointer to memory containing the new parameter value

E\_NOT\_OK: The parameter could not be changed.

<span id="page-99-5"></span>ParameterId Identifier of the parameter to be changed

<span id="page-99-4"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId, [TcpIp\\_ParamIdType](#page-76-0) ParameterId, const uint8\* ParameterValue

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The parameter has been changed successfully.

Nagle algorithm may be controlled by this API.

*Description* By this API service the TCP/IP stack is requested to change a parameter of a socket. E.g. the

5

100 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**[SWS\_TcpIp\_00119]** dThe service [TcpIp\\_ChangeParameter](#page-99-4)() shall change the parameter specified by [ParameterId](#page-99-5) with the value (casted to the respective data type)

**[SWS\_TCPIP\_00032] Definition of API function TcpIp\_GetIpAddr** d

<span id="page-100-1"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalAddrId, [TcpIp\\_SockAddrType\\*](#page-72-1) IpAddrPtr,

[TcpIp\\_SockAddrType\\*](#page-72-1) DefaultRouterPtr

*Parameters (in)* LocalAddrId Local address identifier referring to the local IP address which

shall be obtained.

shall not be used.

IpAddrPtr.

*Parameters (out)* NetmaskPtr Pointer to memory where Network mask of IPv4 address or

*Description* Obtains the local IP address actually used by LocalAddrId, the netmask and default router

**[SWS\_TcpIp\_00205]** d[TcpIp\\_GetIpAddr](#page-100-1)() shall refuse the request if the domain set in [IpAddrPtr](#page-100-2) does not match the [TcpIp\\_DomainType](#page-72-0) of the selected local address and return E\_NOT\_OK. If development error detection is enabled, the service [TcpIp\\_-](#page-100-1)

101 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[GetIpAddr](#page-100-1)() shall also raise the development error TCPIP\_E\_INV\_ARG.c

<span id="page-100-2"></span>IpAddrPtr Pointer to a struct where the IP address shall be stored. The

DefaultRouterPtr Pointer to struct where the IP address of the default router

E\_OK: The request was successful

struct member domain shall be set to the desired TcpIp\_Domain Type and it shall be ensured that the struct is large enough to store an address of the selected type (INET or INET6). Struct members not related to the IP address are of arbitrary value and

(gateway) is stored (struct member "port" is not used and of arbitrary value). The struct must be of the same type and size as

address prefix of IPv6 address in CIDR Notation is stored

AddrPtr and the local domain type do not match

E\_NOT\_OK: The request was not successful, e.g. domain in Ip

*Available via* TcpIp.h

<span id="page-100-0"></span>**8.4.3.11 TcpIp\_GetIpAddr**

*Service ID [hex]* 0x10

*Available via* TcpIp.h

c

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* TcpIp\_GetIpAddr

specified by [ParameterValue](#page-99-6) for the [SocketId](#page-99-7).c

*Syntax* Std\_ReturnType TcpIp\_GetIpAddr (

*Return value* Std\_ReturnType Result of operation

)

uint8\* NetmaskPtr,

c

**[SWS\_TcpIp\_00206]** d[TcpIp\\_GetIpAddr](#page-100-1)() shall refuse the request if the domain set in [IpAddrPtr](#page-100-2) does not match the domain set in DefaultRouterPtr and return E\_NOT\_OK. If development error detection is enabled, the service [TcpIp\\_GetI-](#page-100-1)

[pAddr](#page-100-1)() shall also raise the development error TCPIP\_E\_INV\_ARG.c

**[SWS\_TCPIP\_00033] Definition of API function TcpIp\_GetPhysAddr** d

[TcpIp\\_LocalAddrIdType](#page-73-0) LocalAddrId,

*Parameters (in)* LocalAddrId Local address identifier implicitely specifing the EthIf controller for

*Parameters (out)* PhysAddrPtr Pointer to the memory where the physical source address (MAC

*Description* Obtains the physical source address used by the EthIf controller implicitly specified via Local

**[SWS\_TCPIP\_00137] Definition of API function TcpIp\_GetRemotePhysAddr** d

[const TcpIp\\_SockAddrType\\*](#page-72-1) IpAddrPtr,

<span id="page-101-2"></span>5

102 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

which the physical address shall be obtained.

E\_NOT\_OK The request was not successful, e.g. no unique Ctrl

address) in network byte order is stored

E\_OK The request was successful

specified via IpAddrId.

<span id="page-101-0"></span>**8.4.3.12 TcpIp\_GetPhysAddr**

*Service Name* TcpIp\_GetPhysAddr

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* TcpIp.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType TcpIp\_GetPhysAddr (

*Return value* Std\_ReturnType Result of operation

AddrId.

<span id="page-101-1"></span>**8.4.3.13 TcpIp\_GetRemotePhysAddr**

*Service Name* TcpIp\_GetRemotePhysAddr

)

*Service ID [hex]* 0x16

*Syntax* [TcpIp\\_ReturnType](#page-75-1) TcpIp\_GetRemotePhysAddr ( uint8 CtrlIdx,

> uint8\* PhysAddrPtr, boolean initRes

uint8\* PhysAddrPtr

4

retrieved

*Parameters (out)* PhysAddrPtr Pointer to the memory where the physical address (MAC address)

*Return value* [TcpIp\\_ReturnType](#page-75-1) [TCPIP\\_E\\_OK](#page-75-2): specified IP address resolved, physical address

*Description* TcpIp\_GetRemotePhysAddr queries the IP/physical address translation table specified by Ctrl

**[SWS\_TcpIp\_00138]** d[TcpIp\\_GetRemotePhysAddr](#page-101-2)() shall lookup the physical address for the IP address specified by [IpAddrPtr](#page-102-0) at the IP/physical address translation

1. If the physical address is already known, [PhysAddrPtr](#page-102-2) shall be set to the related

(a) initiate an address resolution if parameter initRes is set to TRUE and

**[SWS\_TcpIp\_00139]** d[TcpIp\\_GetRemotePhysAddr](#page-101-2)() shall immediately return with TCPIP\_E\_NOT\_OK if it is called with an IP address that is not part of the same sub network as the local address currently assigned to the controller identified by [CtrlIdx](#page-102-1).c

103 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

specified IP address is initiated on the local network.

physical address and the function shall return with TCPIP\_E\_OK.

<span id="page-102-1"></span><span id="page-102-0"></span>CtrlIdx EthIf controller index to identify the related ARP/NDP table. IpAddrPtr specifies the IP address for which the physical address shall be

address is currently unknown.

provided via PhysAddrPtr

Idx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the

<span id="page-102-2"></span>initRes specifies if the address resolution shall be initiated (TRUE) or not

(FALSE) in case the physical address related to the specified IP

related to the specified IP address is stored in network byte order.

[TCPIP\\_E\\_PHYS\\_ADDR\\_MISS](#page-76-1): physical address currently unknown (address resolution initiated if initRes set to TRUE)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* TcpIp.h

2. Otherwise it shall

table related to the controller identified by [CtrlIdx](#page-102-1).

(b) return with TCPIP\_E\_PHYS\_ADDR\_MISS.

[PhysAddrPtr](#page-102-2) is not updated in this case.c

c

*Parameters (in)*

<span id="page-103-0"></span>**8.4.3.14 TcpIp\_GetCtrlIdx**

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Available via* TcpIp.h

related to [LocalAddrId](#page-103-3).c

*Service ID [hex]* 0x1d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-103-1"></span>**8.4.3.15 TcpIp\_GetArpCacheEntries**

*Service Name* TcpIp\_GetArpCacheEntries

)

*Syntax* Std\_ReturnType TcpIp\_GetArpCacheEntries ( uint8 ctrlIdx,

<span id="page-103-4"></span>uint32\* numberOfElements,

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* TcpIp\_GetCtrlIdx

*Syntax* Std\_ReturnType TcpIp\_GetCtrlIdx (

*Return value* Std\_ReturnType Result of operation

)

uint8\* CtrlIdxPtr

**[SWS\_TCPIP\_00140] Definition of API function TcpIp\_GetCtrlIdx** d

<span id="page-103-2"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalAddrId,

*Description* TcpIp\_GetCtrlIdx returns the index of the controller related to LocalAddrId.

*Parameters (in)* LocalAddrId Local address identifier implicitely specifing the EthIf controller

*Parameters (out)* CtrlIdxPtr Pointer to the memory where the index of the controller related to

**[SWS\_TcpIp\_00141]** d[TcpIp\\_GetCtrlIdx](#page-103-2)() shall return the index of the controller

**[SWS\_TCPIP\_91002] Definition of API function TcpIp\_GetArpCacheEntries** d

[TcpIp\\_ArpCacheEntryType\\*](#page-77-0) entryListPtr

*Parameters (in)* ctrlIdx EthIf controller index to identify the related ARP table.

*Parameters (inout)* numberOfElements In: Maximum number of entries that can be stored in output entry

*Parameters (out)* entryListPtr Pointer to memory where the list of cache entries shall be stored. 5

104 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-103-6"></span><span id="page-103-5"></span>ListPtr. Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

<span id="page-103-3"></span>that shall be returned.

LocalAddrId is stored

E\_OK the request was successful E\_NOT\_OK the request was not successful.

E\_NOT\_OK: physical address cache could not be read (i.e. no

IPv4 instance active on this controller)

controller specified by ctrlIdx into a user provided buffer. The function will copy all or numberOf Elements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_

4

*Description* Copies entries from the physical address cache of the IPv4 instance that is active on the EthIf

**[SWS\_TcpIp\_00271]** d[TcpIp\\_GetArpCacheEntries](#page-103-4)() shall only consider [en-](#page-103-5)

**[SWS\_TcpIp\_00272]** dIf [TcpIp\\_GetArpCacheEntries](#page-103-4)() is called with [numberO](#page-103-6)[fElements](#page-103-6) set to zero, TcpIp shall set the parameter [numberOfElements](#page-103-6) to the number of valid entries in the physical address cache related to ctrlIdx, leave the buffer

**[SWS\_TcpIp\_00273]** dIf the [numberOfElements](#page-103-6) is greater zero, [TcpIp\\_GetArp-](#page-103-4)[CacheEntries](#page-103-4)() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by [entryListPtr](#page-103-5), set the parameter [numberOfElements](#page-103-6) to the number of copied elements and return E\_OK.c

**[SWS\_TCPIP\_91001] Definition of API function TcpIp\_GetNdpCacheEntries** d

[TcpIp\\_NdpCacheEntryType\\*](#page-78-0) entryListPtr

*Parameters (in)* ctrlIdx EthIf controller index to identify the related NDP table.

*Parameters (inout)* numberOfElements In: Maximum number of entries that can be stored in output entry

*Parameters (out)* entryListPtr Pointer to memory where the list of cache entries shall be stored. 5

105 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-104-3"></span><span id="page-104-2"></span>ListPtr. Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

[tryListPtr](#page-103-5) set to NULL\_PTR as valid if [numberOfElements](#page-103-6) is set to zero.c

*Return value* Std\_ReturnType E\_OK: physical address cache could be read.

PTR in this case.

provided by [entryListPtr](#page-103-5) unchanged and return E\_OK.c

*Syntax* Std\_ReturnType TcpIp\_GetNdpCacheEntries ( uint8 ctrlIdx,

<span id="page-104-1"></span>uint32\* numberOfElements,

<span id="page-104-0"></span>**8.4.3.16 TcpIp\_GetNdpCacheEntries**

*Service Name* TcpIp\_GetNdpCacheEntries

)

*Service ID [hex]* 0x1c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* TcpIp.h

c

E\_NOT\_OK: physical address cache could not be read (i.e. no

IPv6 instance active on this controller)

controller specified by ctrlIdx into a user provided buffer. The function will copy all or numberOf Elements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_

4

*Description* Copies entries from the physical address cache of the IPv6 instance that is active on the EthIf

**[SWS\_TcpIp\_00274]** d[TcpIp\\_GetNdpCacheEntries](#page-104-1)() shall only consider [en-](#page-104-2)

**[SWS\_TcpIp\_00275]** dIf [TcpIp\\_GetNdpCacheEntries](#page-104-1)() is called with [numberO](#page-104-3)[fElements](#page-104-3) set to zero, TcpIp shall set the parameter [numberOfElements](#page-104-3) to the number of valid entries in the physical address cache related to ctrlIdx, leave the buffer

**[SWS\_TcpIp\_00276]** dIf the [numberOfElements](#page-104-3) is greater zero, [TcpIp\\_GetNd](#page-104-1)[pCacheEntries](#page-104-1)() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by [entryListPtr](#page-104-2), set the parameter [numberOfElements](#page-104-3) to the number of copied elements and return E\_OK.c

**[SWS\_TCPIP\_91006] Definition of API function TcpIp\_GetAndResetMeasurement**

[TcpIp\\_MeasurementIdxType](#page-78-1) MeasurementIdx,

*Parameters (out)* MeasurementDataPtr Reference to data buffer, where to copy measurement data 5

106 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-105-2"></span><span id="page-105-1"></span>Flag to trigger a reset of the measurement data

[tryListPtr](#page-104-2) set to NULL\_PTR as valid if [numberOfElements](#page-104-3) is set to zero.c

*Return value* Std\_ReturnType E\_OK: physical address cache could be read.

PTR in this case.

provided by [entryListPtr](#page-104-2) unchanged and return E\_OK.c

<span id="page-105-0"></span>**8.4.3.17 TcpIp\_GetAndResetMeasurementData**

*Service Name* TcpIp\_GetAndResetMeasurementData

)

*Service ID [hex]* 0x45

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType TcpIp\_GetAndResetMeasurementData (

*Parameters (in)* MeasurementIdx Data index of measurement data

MeasurementReset

<span id="page-105-3"></span>Needed

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

*Available via* TcpIp.h

c

**Data** d

4

dThe function [TcpIp\\_GetAndResetMeasurementData](#page-105-1)() shall be pre compile time configurable On/Off by the configuration parameter: [TcpIpGetAndResetMeasure-](#page-142-0)

d[TcpIp\\_GetAndResetMeasurementData](#page-105-1)() shall accept [MeasurementDataPtr](#page-105-2)

d[TcpIp\\_GetAndResetMeasurementData](#page-105-1)() shall return measurement data for se-

dFor measurement index TCPIP\_MEAS\_DROP\_TCP [TcpIp\\_GetAndResetMeasure](#page-105-1)[mentData](#page-105-1)() shall return the number of all TCP datagrams which cannot be mapped to

dFor measurement index TCPIP\_MEAS\_DROP\_UDP [TcpIp\\_GetAndResetMeasure](#page-105-1)[mentData](#page-105-1)() shall return the number of all UDP datagrams which cannot be mapped

107 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

set to NULL\_PTR. In this case the measurement data shall not be copied.c

*Description* Allows to read and reset detailed measurement data for diagnostic purposes. Get all

E\_NOT\_OK: failed

MeasurementIdx's at once is not supported. TCPIP\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for MeasurementDataPtr in this

*Return value* Std\_ReturnType E\_OK: successful

case.

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Available via* TcpIp.h

<span id="page-106-0"></span>**[SWS\_TcpIp\_00284]**

[mentDataApi](#page-142-0).c

<span id="page-106-4"></span>**[SWS\_TcpIp\_00295]**

<span id="page-106-1"></span>**[SWS\_TcpIp\_00286]**

<span id="page-106-2"></span>**[SWS\_TcpIp\_00287]**

a valid local IP/Port.c

<span id="page-106-3"></span>**[SWS\_TcpIp\_00288]**

to a valid local IP/Port.c

lected measurement index.c

c

<span id="page-107-0"></span>**[SWS\_TcpIp\_00289]**

invalid IP address.c

<span id="page-107-1"></span>**[SWS\_TcpIp\_00290]**

invalid IP address.c

<span id="page-107-2"></span>**[SWS\_TcpIp\_00291]**

<span id="page-107-3"></span>**[SWS\_TcpIp\_00292]**

<span id="page-107-4"></span>**[SWS\_TcpIp\_00293]**

TCPIP\_MEAS\_ALL.c

<span id="page-107-5"></span>**[SWS\_TcpIp\_00294]**

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

measurement index is not supported.c

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

after measurement data has been read.c

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

*Upstream requirements:* [SRS\\_Eth\\_00129](#page-22-9)

dAll measurement data which counts data shall not overrun.c

dFor measurement index TCPIP\_MEAS\_DROP\_IPV4 [TcpIp\\_GetAndResetMea](#page-105-1)[surementData](#page-105-1)() shall return the number of all dropped IPv4 datagrams, caused by

dFor measurement index TCPIP\_MEAS\_DROP\_IPV6 [TcpIp\\_GetAndResetMea](#page-105-1)[surementData](#page-105-1)() shall return the number of all dropped IPv6 datagrams, caused by

d[TcpIp\\_GetAndResetMeasurementData](#page-105-1)() shall return E\_NOT\_OK if the requested

d[TcpIp\\_GetAndResetMeasurementData](#page-105-1)() shall additionally reset the measurement data to 0 if the [MeasurementResetNeeded](#page-105-3) is true. The reset shall be applied

d[TcpIp\\_GetAndResetMeasurementData](#page-105-1)() shall reset all existing measurement data to 0, if [MeasurementResetNeeded](#page-105-3) is true and measurement index is set to

108 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-108-1"></span>**8.4.3.18 TcpIp\_IsConnectionReady**

*Service Name* TcpIp\_IsConnectionReady

)

established.

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

<span id="page-108-2"></span>**8.4.4 Transmission**

<span id="page-108-3"></span>**8.4.4.1 TcpIp\_UdpTransmit**

*Service ID [hex]* 0x12

*Service Name* TcpIp\_UdpTransmit

)

*Syntax* Std\_ReturnType TcpIp\_UdpTransmit (

c

*Sync/Async* Synchronous

*Syntax* [TcpIp\\_ReturnType](#page-75-1) TcpIp\_IsConnectionReady (

<span id="page-108-0"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

shall raise the development error code TCPIP\_E\_PARAM\_POINTER.c

**[SWS\_TCPIP\_00025] Definition of API function TcpIp\_UdpTransmit** d

<span id="page-108-4"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId, const uint8\* DataPtr,

uint16 TotalLength

[const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr,

5

109 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Parameters (in)* SocketId Socket handle identifying the local socket resource.

*Return value* [TcpIp\\_ReturnType](#page-75-1) [TCPIP\\_E\\_OK](#page-75-2) - SocketId is ready for communication.

*Description* API allows to check if a communication over this socket is possible for a dedicated remote

**[SWS\_TcpIp\_00369]** dIf development error detection is enabled and the parameter [RemoteAddrPtr](#page-108-5) equals NULL\_PTR, the [TcpIp\\_IsConnectionReady](#page-108-0)() function

RemoteAddrPtr Pointer to the structure containing the requested remote IP

[TCPIP\\_E\\_NOT\\_OK](#page-75-3) - Request was rejected.

address. It includes that the socket is bound, a physical address is available for the requested remote address and if a security association is configured that a secured connection is already

[TCPIP\\_E\\_PENDING](#page-76-2) - Connection establishment in progress.

<span id="page-108-5"></span>address and port.

**[SWS\_TCPIP\_91016] Definition of API function TcpIp\_IsConnectionReady** d

[const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr

4

*Return value* Std\_ReturnType E\_OK: Request to transmit the UDP message has been accepted.

immediately performed with this function call by forwarding it to EthIf.

<span id="page-109-4"></span>**[SWS\_TcpIp\_00120]** dWith respect to [\[SWS\\_TcpIp\\_00191\]](#page-52-0) and [\[SWS\\_TcpIp\\_00193\]](#page-52-1), the service [TcpIp\\_UdpTransmit](#page-108-4)() shall immediately transmit [TotalLength](#page-109-1) data bytes via UDP and the socket specified by [SocketId](#page-109-2) to a remote socket specified by

Note: Transmission stated in [\[SWS\\_TcpIp\\_00120\]](#page-109-4) is done according to the sequence

**[SWS\_TcpIp\_00121]** d[DataPtr](#page-109-0) shall either point to a linear buffer of [TotalLength](#page-109-1) bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service [TcpIp\\_UdpTransmit](#page-108-4)() shall either use all data from the linear buffer if [DataPtr](#page-109-0) is not a NULL\_PTR, or retrieve [TotalLength](#page-109-1) data bytes from the upper layer by calling [<Up\\_CopyTxData>](#page-123-2)() one or multiple times in the context of this service

**[SWS\_TcpIp\_00122]** dThe service [TcpIp\\_UdpTransmit](#page-108-4)() shall select the local IP address and port for transmission if the socket specified by [SocketId](#page-109-2) has not been

110 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

bound to a local resource via a previous call to [TcpIp\\_Bind](#page-83-1)().c

*Description* This service transmits data via UDP to a remote node. The transmission of the data is

<span id="page-109-2"></span>SocketId Socket identifier of the related local socket resource.

<span id="page-109-3"></span>RemoteAddrPtr IP address and port of the remote host to transmit to.

<span id="page-109-1"></span>TotalLength indicates the payload size of the UDP datagram.

<span id="page-109-0"></span>DataPtr Pointer to a linear buffer of TotalLength bytes containing the data

to be transmitted. In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from upper layer via callback <Up>\_CopyTxData().

E\_NOT\_OK: UDP message could not be sent because of a

permanent error, e.g. message is too long.

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

[RemoteAddrPtr](#page-109-3).c

otherwise.c

diagram specified in section [Section](#page-134-0) [9.5.](#page-134-0)

*Parameters (in)*

c

<span id="page-110-0"></span>**8.4.4.2 TcpIp\_TcpTransmit**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* TcpIp.h

diagram specified in section [Section](#page-133-0) [9.4.](#page-133-0)

c

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* TcpIp\_TcpTransmit

)

*Syntax* Std\_ReturnType TcpIp\_TcpTransmit (

**[SWS\_TCPIP\_00050] Definition of API function TcpIp\_TcpTransmit** d

<span id="page-110-1"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId, const uint8\* DataPtr, uint32 AvailableLength, boolean ForceRetrieve

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

configuration parameter (e.g. Nagle algorithm) .

data is decoupled.

<span id="page-110-2"></span>SocketId Socket identifier of the related local socket resource.

new data if available).

<span id="page-110-5"></span>Data(). AvailableLength Available data for transmission in bytes.

*Description* This service requests transmission of data via TCP to a remote node. The transmission of the

<span id="page-110-3"></span>**[SWS\_TcpIp\_00123]** dThe service [TcpIp\\_TcpTransmit](#page-110-1)() shall transmit data via

Note: Transmission stated in [\[SWS\\_TcpIp\\_00123\]](#page-110-3) is done according to the sequence

**[SWS\_TcpIp\_00124]** d[DataPtr](#page-110-4) shall either point to a linear buffer of [Available-](#page-110-5)[Length](#page-110-5) bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service [TcpIp\\_TcpTransmit](#page-110-1)() shall either use all data from the linear buffer if [DataPtr](#page-110-4) is not a NULL\_PTR, or retrieve up to [AvailableLength](#page-110-5) data bytes

111 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TCP and the socket specified by [SocketId](#page-110-2) to the connected remote socket.c

<span id="page-110-4"></span>DataPtr Pointer to a linear buffer of AvailableLength bytes containing the

<span id="page-110-6"></span>ForceRetrieve This parameter is only valid if DataPtr is a NULL\_PTR. Indicates

data to be transmitted. In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from upper layer via callback <Up>\_CopyTx

how the TCP/IP stack retrieves data from upper layer if DataPtr is a NULL\_PTR. TRUE: the whole data indicated by availableLength shall be retrieved from the upper layer via one or multiple <Up>\_ CopyTxData() calls within the context of this transmit function. FALSE: The TCP/IP stack may retrieve up to availableLength data from the upper layer. It is allowed to retrieve less than availableLength bytes. Note: Not retrieved data will be provided by upper layer with the next call to TcpIp\_TcpTransmit (along with

E\_NOT\_OK: The request has not been accepted, e.g. due to a

lack of buffer space or the socket is not connected.

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive window) and

from the upper layer by calling [<Up\\_CopyTxData>](#page-123-2)() one or multiple times in the con-

**[SWS\_TcpIp\_00125]** dThe service [TcpIp\\_TcpTransmit](#page-110-1)() shall retrieve exactly [AvailableLength](#page-110-5) bytes from the upper layer if the parameter [DataPtr](#page-110-4) is a NULL\_PTR and [ForceRetrieve](#page-110-6) is TRUE. (If [DataPtr](#page-110-4) is a NULL\_PTR and [ForceRe-](#page-110-6)

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive win-

<span id="page-111-4"></span>**[SWS\_TCPIP\_00029] Definition of callback function TcpIp\_RxIndication** d

<span id="page-111-3"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

112 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[trieve](#page-110-6) is FALSE, TcpIp may retrieve less data then available).c

dow) and configuration parameter (e.g. Nagle algorithm).

This is a list of functions provided for other modules.

text of this service otherwise.c

<span id="page-111-0"></span>**8.5 Callback notifications**

*Service Name* TcpIp\_RxIndication

*Syntax* void TcpIp\_RxIndication (

)

<span id="page-111-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

<span id="page-111-1"></span>**8.5.1 TcpIp\_RxIndication**

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TcpIp.h

c

*Sync/Async* Synchronous

<span id="page-112-1"></span>**[SWS\_TcpIp\_00415] Error reporting for invalid reception PDU during packet re-**

dIf development error detection is enabled: [TcpIp\\_RxIndication](#page-111-2)() shall check if the parameter [RxPduId](#page-111-3) is valid. If the check fails, [TcpIp\\_RxIndication](#page-111-2)() shall refuse the request and raise the development error code TCPIP\_E\_INVALID\_PDU\_SDU\_ID

<span id="page-112-4"></span>**[SWS\_TCPIP\_91017] Definition of callback function TcpIp\_TriggerTransmit**

**ception**

instead.c

*Status:* DRAFT

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* TcpIp.h

*Sync/Async* Synchronous

d

c

*Status:* DRAFT

<span id="page-112-0"></span>**8.5.2 TcpIp\_TriggerTransmit**

*Service Name* TcpIp\_TriggerTransmit (draft)

<span id="page-112-3"></span><span id="page-112-2"></span>)

*Syntax* Std\_ReturnType TcpIp\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

113 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

<span id="page-113-1"></span>**[SWS\_TcpIp\_00416] Error reporting for invalid transmission PDU during trans-**

dIf development error detection is enabled: [TcpIp\\_TriggerTransmit](#page-112-2)() shall check if the parameter [TxPduId](#page-112-3) is valid. If the check fails, [TcpIp\\_Trig](#page-112-2)[gerTransmit](#page-112-2)() shall refuse the request and raise the development error code

<span id="page-113-2"></span>**[SWS\_TcpIp\_00417] Error reporting for indirect data provision during trigger**

dIf development error detection is enabled: [TcpIp\\_TriggerTransmit](#page-112-2)() shall check if the TcpIp module requested a transmission with indirect data provision for a specific [TxPduId](#page-112-3). If the check fails, [TcpIp\\_TriggerTransmit](#page-112-2)() shall refuse the request and

<span id="page-113-3"></span>**[SWS\_TcpIp\_00418] Error reporting for invalid transmission PDU state during**

dIf development error detection is enabled: [TcpIp\\_TriggerTransmit](#page-112-2)() shall check if the PDU is in state PDU\_IN\_USE for a specific [TxPduId](#page-112-3). If the check fails, [TcpIp\\_-](#page-112-2) [TriggerTransmit](#page-112-2)() shall refuse the request and raise the development error code

<span id="page-113-5"></span>**[SWS\_TCPIP\_91018] Definition of callback function TcpIp\_TxConfirmation**

<span id="page-113-4"></span>5

114 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

raise the development error code TCPIP\_E\_PDU\_DATA\_FAILED instead.c

**mission triggering**

**transmission**

*Status:* DRAFT

*Status:* DRAFT

**transmission triggering**

*Status:* DRAFT

<span id="page-113-0"></span>**8.5.3 TcpIp\_TxConfirmation**

*Status:* DRAFT

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

d

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

TCPIP\_E\_PDU\_DATA\_FAILED instead.c

*Service Name* TcpIp\_TxConfirmation (draft) *Syntax* void TcpIp\_TxConfirmation (

)

PduIdType TxPduId, Std\_ReturnType result

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

TCPIP\_E\_INVALID\_PDU\_SDU\_ID instead.c

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-114-2"></span>**[SWS\_TcpIp\_00419] Error reporting for invalid transmission PDU during trans-**

dIf development error detection is enabled: [TcpIp\\_TxConfirmation](#page-113-4)() shall check if the parameter [TxPduId](#page-114-4) is valid. If the check fails, [TcpIp\\_TxCon](#page-113-4)[firmation](#page-113-4)() shall refuse the request and raise the development error code

<span id="page-114-3"></span>**[SWS\_TcpIp\_00420] Error reporting for invalid PDU state during transmission**

dIf development error detection is enabled: [TcpIp\\_TxConfirmation](#page-113-4)() shall check if the the PDU is in state PDU\_IN\_USE for a specific [TxPduId](#page-114-4). If the check fails, [TcpIp\\_TxConfirmation](#page-113-4)() shall refuse the request and raise the development error

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral.

115 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

the PDU failed.

<span id="page-114-4"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

> failure to transmit a PDU. **Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TcpIp.h

**mission confirmation**

**confirmation**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-114-0"></span>**8.6 Scheduled functions**

<span id="page-114-1"></span>**8.6.1 Terms and definitions**

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

*Upstream requirements:* [SRS\\_Eth\\_00187](#page-23-10)

TCPIP\_E\_INVALID\_PDU\_SDU\_ID instead.c

code TCPIP\_E\_PDU\_DATA\_FAILED instead.c

c

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

actual TcpIp state (e.g. online, offline).

indexed controller

indexed controller.

<span id="page-115-0"></span>**8.6.2 TcpIp\_MainFunction**

*Service ID [hex]* 0x15

c

*Available via* SchM\_TcpIp.h

<span id="page-115-1"></span>**8.7 Expected interfaces**

<span id="page-115-2"></span>**8.7.1 Mandatory interfaces**

ality of the module.

**Ip** d

c

<span id="page-115-3"></span>*Service Name* TcpIp\_MainFunction

*Syntax* void TcpIp\_MainFunction ( void )

*Description* Schedules the TCP/IP stack. (Entry point for scheduling)

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-115-4"></span>**[SWS\_TCPIP\_00027] Definition of mandatory interfaces required by module Tcp**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

EthIf\_GetPhysAddr EthIf.h Obtains the physical source address used by the

EthIf\_SetPhysAddr EthIf.h Sets the physical source address used by the

EthSM\_TcpIpModeIndication EthSM\_TcpIp.h This service is called by the TcpIp to report the

116 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

LSduR\_TcpIpTransmit (draft) LSduR\_<module>.h Requests transmission of a PDU.

**[SWS\_TCPIP\_00026] Definition of scheduled function TcpIp\_MainFunction** d

and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext pointer

encryption and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext

decrypted plaintext in the memory location pointed

the memory location pointed by the result pointer.

same crypto driver. The keyElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset into the target key is also specified with

the key exchange and stores the public key in the memory location pointed by the public value pointer.

exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a key element in the same

and stores the MAC in the memory location pointed

memory location pointed by the result pointer.

location pointed by the result pointer.

calculation and stores the signature in the memory

and Tag pointer.

pointer and Tag pointer.

by the result pointer.

and stores the hash.

key to a target key.

this function.

key.

to by the MAC pointer.

generated with the given data.

generated with the given data.

<span id="page-116-0"></span>**8.7.2 Optional interfaces**

of the module.

**Ip** d

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-116-1"></span>**[SWS\_TCPIP\_00028] Definition of optional interfaces requested by module Tcp**

Csm\_AEADDecrypt Csm.h Uses the given data to perform an AEAD encryption

Csm\_AEADEncrypt Csm.h Uses the given input data to perform a AEAD

Csm\_Decrypt Csm.h Decrypts the given encrypted data and store the

Csm\_Encrypt Csm.h Encrypts the given data and store the ciphertext in

Csm\_Hash Csm.h Uses the given data to perform the hash calculation

Csm\_KeyElementCopy Csm.h This function shall copy a key elements from one

Csm\_KeyElementCopyPartial Csm.h Copies a key element to another key element in the

Csm\_KeyExchangeCalcPubVal Csm.h Calculates the public value of the current user for

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_RandomGenerate Csm.h Generate a random number and stores it in the

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

5

117 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Det\_ReportError Det.h Service to report development errors.

Csm\_KeyExchangeCalcSecret Csm.h Calculates the shared secret key for the key

*API Function Header File Description*

indexed controller filter. If the Ethernet Controller is not capable to do the filtering, the software has to do

security events with context data to the IdsM.

management module to temporarily store the

previously provided with KeyM\_SetCertificate() against already stored and provided certificates

against a list of certificates. It is a pre-requisite that the certificate that shall be checked has already been written with KeyM\_SetCertificate() and that the root certificate is either in the list or is already assigned to one of the other certificates.

4

this.

data

certificate.

security events to the IdsM. **Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

stored with other certificate IDs.

IdsM.h This API is the application interface to report

EthIf\_UpdatePhysAddrFilter EthIf.h Update the physical source address to/from the

IdsM\_SetSecurityEvent (obsolete) IdsM.h This API is the application interface to report

KeyM\_GetCertificate KeyM.h This function provides the DER encoded certificate

KeyM\_SetCertificate KeyM.h This function provides the certificate data to the key

KeyM\_VerifyCertificate KeyM.h This function verifies a certificate that was

KeyM\_VerifyCertificateChain KeyM.h This function performs a certificate verification

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

The ServiceID of the functions defined in this chapter are specified at the upper layer

118 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

<span id="page-117-0"></span>**8.7.3 Configurable interfaces**

module implementing the functions.

are not fixed because they are configurable.

Data (obsolete)

c

<span id="page-118-0"></span>**8.7.3.1 TcpIp\_<Up>GetSocket**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Service Name* TcpIp\_<Up>GetSocket

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* TcpIp.h

<span id="page-118-2"></span>**[SWS\_TcpIp\_00222]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType TcpIp\_<Up>GetSocket (

*Parameters (in)* Domain IP address family.

*Return value* Std\_ReturnType Result of operation

ment error TCPIP\_E\_AFNOSUPPORT if it is invalid.c

be assigned exclusively to the respective upper layer.c

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

<span id="page-118-3"></span>[TcpIp\\_DomainType](#page-72-0) Domain, [TcpIp\\_ProtocolType](#page-72-2) Protocol, [TcpIp\\_SocketIdType\\*](#page-73-1) SocketIdPtr

<span id="page-118-1"></span>**[SWS\_TCPIP\_00018] Definition of API function TcpIp\_<Up>GetSocket**

<span id="page-118-4"></span>Protocol Socket protocol as sub-family of parameter type.

value is E\_OK.

accepted incoming TCP connection also allocates a socket resource.

**[SWS\_TcpIp\_00128]** dIf development error detection is enabled, the service [TcpIp\\_-](#page-118-3) [GetSocket](#page-118-3)() shall check the parameter [Domain](#page-118-4) for being valid and raise the develop-

dFor each configured [TcpIpSocketOwner](#page-242-1) TcpIp shall provide a separate [TcpIp\\_-](#page-118-3) [GetSocket](#page-118-3)() API by replacing the tag <Up> with the short name of the [TcpIpSock](#page-242-1)[etOwner](#page-242-1) container. Sockets allocated by a dedicated [TcpIp\\_GetSocket](#page-118-3)() API shall

119 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

E\_OK The request has been accepted

This socket identifier must be provided for all further API calls which requires a SocketId. Note: SocketIdPtr is only valid if return

E\_NOT\_OK The request has not been accepted: no free socket

*Parameters (out)* SocketIdPtr Pointer to socket identifier representing the requested socket.

*Description* By this API service the TCP/IP stack is requested to allocate a new socket. Note: Each

<span id="page-119-0"></span>**8.7.3.2 <Up\_PhysAddrTableChg>**

*Service Name* <Up\_PhysAddrTableChg>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TcpIp\_Externals.h

<span id="page-119-1"></span>**8.7.3.3 SocketOwner functions**

following configurable interfaces.c

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

<span id="page-119-2"></span>**[SWS\_TcpIp\_00220]**

<span id="page-119-3"></span>**[SWS\_TcpIp\_00221]**

configurable interfaces.c

*Syntax* void <Up\_PhysAddrTableChg> (

<span id="page-119-4"></span>uint8 CtrlIdx,

boolean valid

specified by CtrlIdx.

**Chg>** d

*Parameters (in)*

c

**[SWS\_TCPIP\_00143] Definition of configurable interface <Up\_PhysAddrTable**

CtrlIdx EthIf controller index of the related ARP/NDP table.

entry

*Description* This API is called by TcpIp in case of a change in the ARP/NDP table related to the controller

dFor sockets related to a [TcpIpSocketOwner](#page-242-1) with [TcpIpSocketOwnerUpperLay](#page-247-0)[erType](#page-247-0) set to 'SOAD', TcpIp shall replace the tag <Up> with 'SoAd' for each of the

dFor sockets related to a [TcpIpSocketOwner](#page-242-1) with [TcpIpSocketOwnerUpperLay](#page-247-0)[erType](#page-247-0) set to 'CDD', TcpIp shall use the configured API names for each of the following

120 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IpAddrPtr specifies the IP address of the changed ARP/NDP table entry PhysAddrPtr specifies the physical address of the changed ARP/NDP table

valid specifies if the ARP/NDP table entry is added or changed (TRUE) or has been removed (FALSE)

[const TcpIp\\_SockAddrType\\*](#page-72-1) IpAddrPtr,

const uint8\* PhysAddrPtr,

<span id="page-120-0"></span>**8.7.3.3.1 <Up\_RxIndication>**

d

c

d

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Syntax* void <Up\_RxIndication> (

)

*Service Name* <Up\_RxIndication>

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-120-1"></span>**8.7.3.3.2 <Up\_TcpIpEvent>**

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Syntax* void <Up\_TcpIpEvent> (

)

*Service Name* <Up\_TcpIpEvent>

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

<span id="page-120-2"></span>**[SWS\_TCPIP\_00223] Definition of configurable interface <Up\_RxIndication>**

[const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr,

BufPtr Pointer to the received data.

*Description* The TCP/IP stack calls this primitive after the reception of data on a socket. The socket

<span id="page-120-3"></span>**[SWS\_TCPIP\_00224] Definition of configurable interface <Up\_TcpIpEvent>**

<span id="page-120-4"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId, [TcpIp\\_EventType](#page-75-4) Event

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

Event This parameter contains a description of the event just

encountered. 5

121 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

SocketId Socket identifier of the related local socket resource.

RemoteAddrPtr Pointer to memory containing IP address and port of the remote host which sent the data.

Length Data length of the received TCP segment or UDP datagram.

identifier along with configuration information determines which module is to be called.

[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

const uint8\* BufPtr, uint16 Length

OwnerHeaderFileName

4

*Description* This service gets called if the stack encounters a condition described by the values in Event. *Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

<span id="page-121-1"></span>**[SWS\_TCPIP\_00225] Definition of configurable interface <Up\_TxConfirmation>**

[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

Length Number of transmitted data bytes.

*Description* The TCP/IP stack calls this function after the data has been acknowledged by the peer for TCP.

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

122 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Caveats: The upper layer might not be able to determine exactly which data bytes have been

OwnerHeaderFileName

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-121-0"></span>**8.7.3.3.3 <Up\_TxConfirmation>**

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Service Name* <Up\_TxConfirmation>

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <Up\_TxConfirmation> (

confirmed.

OwnerHeaderFileName

)

uint16 Length

c

d

c

<span id="page-122-0"></span>**8.7.3.3.4 <Up\_TcpAccepted>**

d

c

d

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Service Name* <Up\_TcpAccepted>

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

<span id="page-122-1"></span>**8.7.3.3.5 <Up\_TcpConnected>**

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Service Name* <Up\_TcpConnected>

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void <Up\_TcpConnected> (

)

*Parameters (in)*

)

*Syntax* Std\_ReturnType <Up\_TcpAccepted> (

*Return value* Std\_ReturnType Result of operation

OwnerHeaderFileName

<span id="page-122-2"></span>**[SWS\_TCPIP\_00226] Definition of configurable interface <Up\_TcpAccepted>**

<span id="page-122-5"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

[TcpIp\\_SocketIdType](#page-73-1) SocketIdConnected, [const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr

RemoteAddrPtr IP address and port of the remote host.

*Description* This service gets called if the stack put a socket into the listen mode before (as server) and a

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

<span id="page-122-3"></span>**[SWS\_TCPIP\_00227] Definition of configurable interface <Up\_TcpConnected>**

<span id="page-122-4"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

5

123 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

SocketId Socket identifier of the related local socket resource which has been used at TcpIp\_Bind() SocketIdConnected Socket identifier of the local socket resource used for the established connection.

stack shall close the connection.

peer connected to it (as client). In detail: The TCP/IP stack calls this function after a socket was set into the listen state with TcpIp\_TcpListen() and a TCP connection is requested by the peer.

E\_OK upper layer accepts the established connection

E\_NOT\_OK upper layer refuses the established connection, TcpIp

4

*Description* This service gets called if the stack initiated a TCP connection before (as client) and the peer

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

<span id="page-123-1"></span>**[SWS\_TCPIP\_00228] Definition of configurable interface <Up\_CopyTxData>**

<span id="page-123-2"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters (out)* BufPtr Pointer to buffer for transmission data.

*Parameters (in)* SocketId Socket identifier of the related local socket resource. BufLength Length of provided data buffer.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

*Description* This service requests to copy data for transmission to the buffer indicated. This call is triggered

*Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

124 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

completely as requested.

by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData() may happen in the context of Tcp

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might

either close the socket or retry the transmit request)

preceeding TcpIp\_TcpConnect() call.

OwnerHeaderFileName

*Syntax* BufReq\_ReturnType <Up\_CopyTxData> (

Ip\_Transmit().

OwnerHeaderFileName

uint8\* BufPtr, uint16 BufLength

(the server) acknowledged the connection set up. In detail: The TCP/IP stack calls this function after a socket was requested to connect with TcpIp\_TcpConnect() and a TCP connection is confirmed by the peer. The parameter value of SocketId equals the SocketId value of the

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-123-0"></span>**8.7.3.3.6 <Up\_CopyTxData>**

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

)

*Service Name* <Up\_CopyTxData>

*Sync/Async* Synchronous

*Parameters (inout)* None

c

d

c

<span id="page-124-0"></span>**8.7.3.3.7 <Up\_LocalIpAddrAssignmentChg>**

*Upstream requirements:* [SRS\\_Eth\\_00103](#page-22-15)

*Service Name* <Up\_LocalIpAddrAssignmentChg>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-124-1"></span>**8.7.3.4 <Up\_IcmpMsgHandler>**

*Service Name* <Up\_IcmpMsgHandler>

*Syntax* void <Up\_IcmpMsgHandler> (

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

uint8 Ttl, uint8 Type, uint8 Code, uint16 DataLength, uint8\* DataPtr

*Syntax* void <Up\_LocalIpAddrAssignmentChg> (

OwnerHeaderFileName

**signmentChg>**

*Parameters (in)*

d

c

d

<span id="page-124-2"></span>**[SWS\_TCPIP\_00229] Definition of configurable interface <Up\_LocalIpAddrAs-**

IpAddrId IP address Identifier, representing an IP address specified in the

controller 0).

State state of IP address assignment

*Description* This service gets called by the TCP/IP stack if an IP address assignment changes (i.e. new address assigned or assigned address becomes invalid). *Available via* SoAd.h if the respective TcpIpSocketOwnerUpperLayerType is SOAD, otherwise TcpIpSocket

**[SWS\_TCPIP\_00270] Definition of configurable interface <Up\_IcmpMsgHandler>**

*Parameters (in)* LocalAddrId Local address identifier representing the local IP address and Eth

5

125 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-124-3"></span>[TcpIp\\_LocalAddrIdType](#page-73-0) LocalAddrId, [const TcpIp\\_SockAddrType\\*](#page-72-1) RemoteAddrPtr,

<span id="page-124-4"></span>TcpIp module configuraiton (e.g. static IPv4 address on EthIf

If controller where the ICMP message has been received.

[TcpIp\\_LocalAddrIdType](#page-73-0) IpAddrId, [TcpIp\\_IpAddrStateType](#page-74-1) State

4

DataLength length of ICMP message

*Description* By this API service the configured ICMP message handler function is called by the TCP/IP

**[SWS\_TCPIP\_91005] Definition of configurable interface <Up\_DADAddressCon-**

byte order.

byte order.

5

126 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IpAddrId IP address Identifier, representing an IP address specified in the TcpIp module configuration. IpAddrPtr Pointer to a struct where the conflicted IP address is stored. LocalPhysAddrPtr Pointer to the memory where the local physical address (MAC

RemotePhysAddrPtr Pointer to the memory where the remote physical address (MAC

address) related to the specified IP address is stored in network

address) related to the specified IP address is stored in network

[TcpIp\\_LocalAddrIdType](#page-73-0) IpAddrId, [const TcpIp\\_SockAddrType\\*](#page-72-1) IpAddrPtr, const uint8\* LocalPhysAddrPtr, const uint8\* RemotePhysAddrPtr

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

**flict>** d

*Available via* TcpIp\_Externals.h

<span id="page-125-0"></span>**8.7.3.5 <Up\_DADAddressConflict>**

*Service Name* <Up\_DADAddressConflict>

)

*Return value* void –

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void <Up\_DADAddressConflict> (

message data) Code code field value of the received ICMP message

stack on reception of a ICMP message which is not handled by the TCP/IP stack.

DataPtr Pointer to the received ICMP message

RemoteAddrPtr pointer to struct representing the address of the ICMP sender Ttl Time to live value of the received ICMPv4 message or Hop Limit value of the received ICMPv6 message. Type type field value of the reveived ICMP message (Note: the value of

the type field determines the format of the remaining ICMP

4 *Description* This API is called by TcpIp in case the Duplicate Address Detection (DAD) is enabled and

dIf the optional [TcpIpDuplicateAddressDetectionConfig](#page-179-1) is defined and a duplicate IP address was found by the Duplicate Address Detection (DAD) algorithm, the TcpIp shall call the callout function specified by [TcpIpDuplicateAddressDetec-](#page-180-1)

**[SWS\_TCPIP\_91012] Definition of configurable interface <Up\_TlsGetCurrent**

detecting a duplicate IP Address.

*Upstream requirements:* [SRS\\_Eth\\_00091,](#page-22-12) [SRS\\_BSW\\_00452](#page-21-13)

*Syntax* Std\_ReturnType <Up\_TlsGetCurrentTime> (

client hello message.

<span id="page-126-2"></span>uint32\* CurrentTimeUtc

*Parameters (out)* CurrentTimeUtc Pointer to uint32 to provide the GMT Unix time value.

*Description* This function queries the current time. This information will be requested when assembling the

**[SWS\_TcpIp\_00330]** dIf the optional parameter [TcpIpTlsConnectionGetTime-](#page-266-2)[Func](#page-266-2) is defined the TLS\_CLIENT shall call the configured function to query the current time. The value 0 indicates that no time is available. The value 0 is also transmitted if

**[SWS\_TcpIp\_00332]** dThe function [<Up\\_TlsGetCurrentTime>](#page-126-2)() shall provide the current UTC time. It is used to assemble the ClientHello handshake message. The

127 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

CurrentTimeUtc not valid.

E\_NOT\_OK: Time stamp can currently not be provided. Data in

*Return value* Std\_ReturnType E\_OK: Time stamp successfully provided.

*Available via* TcpIp\_Externals.h

<span id="page-126-0"></span>**8.7.3.6 <Up\_TlsGetCurrentTime>**

*Service Name* <Up\_TlsGetCurrentTime>

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* TcpIp\_Externals.h

the function returns E\_NOT\_OK.c

)

<span id="page-126-1"></span>**[SWS\_TcpIp\_00283]**

[tionCalloutName](#page-180-1).c

**Time>** d

c

c

time is provided in big endian format and follows either the GMT Unix time format or

<span id="page-127-1"></span>**[SWS\_TCPIP\_91013] Definition of configurable interface <Up\_TlsServerGetPsk**

<span id="page-127-2"></span>[TcpIp\\_TlsConnectionIdType](#page-79-1) TlsConnectionId,

TlsConnectionId Provides the TLS connection identifier. *Parameters (inout)* IdentityHintLengthPtr In: Provides the number of bytes available where identityHintPtr

*Parameters (out)* IdentityHintPtr Ptr to buffer that is used to store the IdentityHint information.

*Description* Queries the Identity hint for a pre-shared key ciphersuite. This information is transmitted by the TLS Server to provide its identification to the TLS client.

**[SWS\_TcpIp\_00333]** dIf the TLS\_SERVER selects a PSK ciphersuite from the offered ciphersuite list and [TcpIpTlsPresharedKeyIdentityHint](#page-302-0) is not defined but [<Up\\_TlsServerGetPskIdentityHint>](#page-127-2)() is defined, then this function shall be called when the TLS\_SERVER assembles the ServerKeyExchange message (accord-

128 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ing to RFC4279, Sect. 2) during the handshake to query the psk\_identity\_hint.c

overwritten in identityHintPtr.

is invalid and shall not be used.

links to. Out: Provides the number of bytes that has been

E\_NOT\_OK: IdentityHint could not be provided. Data in the pointer

can be 0 (See IETF RFC 5246, section 7.4.1.2, gmt\_unix\_time for details).c

<span id="page-127-0"></span>**8.7.3.7 <Up\_TlsServerGetPskIdentityHint>**

*Service Name* <Up\_TlsServerGetPskIdentityHint>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* TcpIp\_Externals.h

*Syntax* Std\_ReturnType <Up\_TlsServerGetPskIdentityHint> ( [TcpIp\\_SocketIdType](#page-73-1) SocketId,

uint8\* IdentityHintPtr

*Return value* Std\_ReturnType E\_OK: IdentityHint successfully provided

uint16\* IdentityHintLengthPtr,

*Parameters (in)* SocketId Socket identifier of the related local socket resource.

*Upstream requirements:* [SRS\\_Eth\\_00137](#page-23-7)

**IdentityHint>**

d

c

<span id="page-128-0"></span>**8.7.3.8 <Up\_TlsClientGetPskIdentity >**

*Upstream requirements:* [SRS\\_Eth\\_00137](#page-23-7)

*Service Name* <Up\_TlsClientGetPskIdentity>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* TcpIp\_Externals.h

ClientKeyExchange message.c

*Syntax* Std\_ReturnType <Up\_TlsClientGetPskIdentity> (

uint32\* CsmKeyId

<span id="page-128-2"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

uint16 PskIdentityHintLength, const uint8\* PskIdentityHintPtr, uint16\* PskKeyIdentityLengthPtr, uint8\* PskKeyIdentityPtr,

**Identity>**

*Parameters (in)*

d

c

<span id="page-128-1"></span>**[SWS\_TCPIP\_91014] Definition of configurable interface <Up\_TlsClientGetPsk**

[TcpIp\\_TlsConnectionIdType](#page-79-1) TlsConnectionId,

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

**[SWS\_TcpIp\_00334]** dIf the TLS\_CLIENT receives a selected PSK ciphersuite and [TcpIpTlsPresharedKeyIdentityHint](#page-302-0) or [TcpIpTlsPresharedKeyIdentity](#page-301-2) or [TcpIpTlsPresharedKeyCsmKeyRef](#page-304-0) is not defined but [<Up\\_TlsClientGetP](#page-128-2)[skIdentity>](#page-128-2)() is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message (according to RFC4279, Sect. 2). The function provides the pre-shared key and the psk\_identity which is provided in the

129 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

the key identification name and the CSM key reference.

<span id="page-129-0"></span>**8.7.3.9 <Up\_TlsServerGetPskIdentity>**

*Upstream requirements:* [SRS\\_Eth\\_00137](#page-23-7)

*Service Name* <Up\_TlsServerGetPskIdentity>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* TcpIp\_Externals.h

<span id="page-129-1"></span>**8.8 Service Interfaces**

No service interfaces provided.

*Syntax* Std\_ReturnType <Up\_TlsServerGetPskIdentity> (

uint32\* CsmKeyId

*Parameters (out)* CsmKeyId Provides the identifier of a CSM key.

<span id="page-129-3"></span>[TcpIp\\_SocketIdType](#page-73-1) SocketId,

uint16 PskKeyIdentityLength, const uint8\* PskKeyIdentityPtr,

**Identity>**

*Parameters (in)*

d

c

sage.c

<span id="page-129-2"></span>**[SWS\_TCPIP\_91015] Definition of configurable interface <Up\_TlsServerGetPsk**

[TcpIp\\_TlsConnectionIdType](#page-79-1) TlsConnectionId,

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

**[SWS\_TcpIp\_00335]** dIf the TLS\_SERVER receives the ClientKeyExchange message during the handshake and [TcpIpTlsPresharedKeyIdentity](#page-301-2) or [TcpIpTlsPre](#page-304-0)[sharedKeyCsmKeyRef](#page-304-0) is not defined but [<Up\\_TlsServerGetPskIdentity>](#page-129-3)() is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message (according to RFC4279, Sect. 2). The function provides the pre-shared key and the psk\_identity which is provided in the ClientKeyExchange mes-

130 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

«module» :EthIf

EthIf\_MainFunctionTx()

EthIf\_MainFunctionRx()

EthIf\_MainFunctionTx()

LSduR\_EthIfTxConfirmation()

EthIf\_Transmit()

LSduR\_EthIfRxIndication()

EthIf\_Transmit()

LSduR\_EthIfTxConfirmation()

<span id="page-130-0"></span>**9 Sequence diagrams**

«module» :SoAd

opt TCP socket

opt

<span id="page-130-1"></span>**9.1 TCP Connection Setup - Client**

loop each socket connection configured as 'client' connection

TcpIp\_SoAdGetSocket()

-

TcpIp\_TcpConnect()

TcpIp\_Bind()

---

-

SoAd\_TcpConnected(SoHandle)

 -

 -

 -

 -

Note: The following sequence charts showcase SoAd as upper layer of TcpIp. They

LSduR\_TcpIpTransmit()

TcpIp\_MainFunction()

TcpIp\_TxConfirmation()

TcpIp\_TxConfirmation()

**Figure 9.1: TcpIp TCP connection Setup Client**

131 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

LSduR\_TcpIpTransmit()

TcpIp\_MainFunction()

TcpIp\_RxIndication()

«module» LSduR

shall be understood as example for any other configurable upper layer module.

«module» :TcpIp

 - - -

 - 
-

<span id="page-131-0"></span>**9.2 TCP Connection Setup - Server**

loop each socket connection configured as 'listen' connection

TcpIp\_Bind()

TcpIp\_SoAdGetSocket()

TcpIp\_TcpListen()

---

SoAd\_TcpAccepted()

-

---

> -

 
-

 
-

 

 -

-

«module» :SoAd

opt TCP socket

opt TCP socket

«module» :TcpIp

 -!" #-

-\$-  -

TcpIp\_MainFunction()

LSduR\_TcpIpTransmit()

TcpIp\_RxIndication()

TcpIp\_TxConfirmation()

TcpIp\_RxIndication()

**Figure 9.2: TcpIp TCP connection Setup Server**

132 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

«module» LSduR

AUTOSAR CP R24-11

«module» :EthIf

-

EthIf\_Transmit()

LSduR\_EthIfTxConfirmation()

LSduR\_EthIfRxIndication()

LSduR\_EthIfRxIndication()

 -

 --

EthIf\_MainFunctionRx()

EthIf\_MainFunctionTx()

EthIf\_MainFunctionRx()

«module» :EthIf

LSduR\_EthIfRxIndication()

«module» LSduR

<span id="page-132-0"></span>**9.3 Reception**

«module» :SoAd

opt TCP socket

 

 

 

   

  «module» :TcpIp

 

 

TcpIp\_RxIndication()

-

- 

- 

 

 

 

 

SoAd\_MainFunction()

SoAd\_RxIndication()

TcpIp\_TcpReceived()

 

 

TcpIp\_MainFunction()

TcpIp\_TxConfirmation()

**Figure 9.3: TcpIp Rx**

Note: Even it is not shown in the sequence diagram of section [Section](#page-132-0) [9.3,](#page-132-0) TcpIp may decouple the data reception if required. E.g. for reassembling of incoming IP datagrams that are fragmented, TcpIp shall copy the received data to a TcpIp buffer

133 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

and decouple [TcpIp\\_RxIndication](#page-111-2)() from SoAd\_RxIndication().

LSduR\_TcpIpTransmit()

AUTOSAR CP R24-11

EthIf\_MainFunctionRx()

EthIf\_MainFunctionTx()

LSduR\_EthIfTxConfirmation()

EthIf\_Transmit()

«module» :EthIf

-

LSduR\_EthIfRxIndication()

EthIf\_Transmit()

LSduR\_EthIfTxConfirmation()

 

 

EthIf\_MainFunctionTx()

EthIf\_MainFunctionRx()

 -

% &

'

 -

<span id="page-133-0"></span>**9.4 Transmission TCP**

loop until all buffer segments filled OR no buffer space left

TcpIp\_TcpTransmit()

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

opt PDU header enabled AND begin of I-PDU

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

"

SoAd\_TxConfirmation()

 

«module» :TcpIp

 \$ 

)%

 -

 

# %

TcpIp\_MainFunction()

#

-

-

!  

TcpIp\_RxIndication()

**Figure 9.4: TcpIp TCP Tx**

134 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIp\_TxConfirmation()

LSduR\_TcpIpTransmit()

«module» LSduR

«module» :SoAd

alt data provision

-

(

 

 -

 

 -

 %)" -

«module» :EthIf

 

 

 

 ! 

 

 

 

EthIf\_MainFunctionTx()

EthIf\_Transmit()

LSduR\_EthIfTxConfirmation()

LSduR\_EthIfTriggerTransmit()

EthIf\_Transmit()

EthIf\_Transmit()

 

«module» LSduR

<span id="page-134-0"></span>**9.5 Transmission UDP**

opt PDU header enabled AND begin of I-PDU

SoAd\_CopyTxData()

%'"

TcpIp\_UdpTransmit()

 % 

«module» :TcpIp

-

" - # 

TcpIp\_UdpTransmit()

" 

 

 \$

opt TcpIpArpPacketQueueEnabled/TcpIpNdpPacketQueueEnabled set to TRUE

 

LSduR\_TcpIpTransmit()

LSduR\_TcpIpTransmit()

TcpIp\_TriggerTransmit()

LSduR\_TcpIpTransmit()

TcpIp\_TxConfirmation()

**Figure 9.5: TcpIp UDP Tx**

135 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

 

«module» :SoAd

alt ARP/NDP cache [miss (entry does not exist)]

[hit (entry exists)]

alt data provision

 ! 

! 

& 

 ! 

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

«module» :KeyM

<<MAC generation>>()

<<key exchange step 1>>()

KeyM\_GetCertificate()

<<authentication>>()

<<MAC generation>>()

<<key exchange step 2>>()

<<MAC verification>>()

<<distribute master key to CSM jobs>>()

<span id="page-135-0"></span>**9.6 Connection setup for a TLS server**

<<received data to TLS>>()

<<open TLS connection>>()

 

«module» TLS

  -- 

**Figure 9.6: TcpIp TLS server communication**

136 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIp

-

«module» TCP

- -- 

<<TCP send request>>()

<<received data to TLS>>()

<<received data to TLS>>()

<<TCP send request>>()

AUTOSAR CP R24-11

«module» :Csm

EthIf\_Transmit()

LSduR\_EthIfTxConfirmation()

LSduR\_EthIfRxIndication()

LSduR\_EthIfRxIndication()

EthIf\_MainFunctionRx()

EthIf\_MainFunctionTx()

EthIf\_MainFunctionRx()

«module» LSduR (from LSduR)

<span id="page-136-0"></span>**9.7 TLS connection assignment to socket**

«module» TCP: TcpIp

«module» :SoAd

opt SoAd assigns TLS connection

TcpIp\_Bind()

TcpIp\_ChangeParameter()

TcpIp\_TcpListen()

TcpIp\_SoAdGetSocket()

TcpIp

 

 

opt Port configuration for TLS connection

-

<<received data to TLS>>()

-

 -

 -

 

 

 

 

 - 

 

 

 

 

LSduR\_TcpIpTransmit()

TcpIp\_RxIndication()

TcpIp\_TxConfirmation()

TcpIp\_RxIndication()

**Figure 9.7: TcpIp TLS connection setup server**

137 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

«module» TLS

AUTOSAR CP R24-11

«module» :EthIf

<span id="page-137-0"></span>**10 Configuration specification**

<span id="page-137-1"></span>**10.1 How to read this chapter**

Tcp/Ip.

SWS\_BSWGeneral.

<span id="page-137-3"></span>**10.2.1 TcpIp**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-137-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-137-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-137-4"></span>**Figure 10.1: TcpIp**

+container

+container

TcpIpGeneral: EcucParamConfContainerDef

> TcpIpConfig: EcucParamConfContainerDef

intend to leave Chapter [10.1](#page-137-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-377-0) specifies published information of the module Tcp/Ip.

<span id="page-137-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_TcpIp\_00001] Definition of EcucModuleDef TcpIp** d

**Description** Configuration of the TcpIp (TCP/IP stack) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

138 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

of the parameters describe Chapter [7](#page-24-0) and Chapter [8.](#page-71-0)

TcpIp: EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

**Module Name** TcpIp

**Post-Build Variant Support** true

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

[TcpIpConfig](#page-159-1) 1 This container contains the configuration parameters and sub

139 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIpGeneral](#page-140-1) 1 This container is a subcontainer of TcpIp and specifies the

containers of the AUTOSAR TcpIp module.

general configuration parameters of the TCP/IP stack.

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

TcpIpBufferMemory: EcucIntegerParamDef

TcpIpGeneral: EcucParamConfContainerDef

TcpIpDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = INF

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535

TcpIpMainFunctionPeriod: EcucFloatParamDef

TcpIpTcpSocketMax: EcucIntegerParamDef

TcpIpUdpSocketMax: EcucIntegerParamDef

TcpIpScalabilityClass:

TcpIpIpV4General: EcucParamConfContainerDef

+subContainer

+parameter

+parameter

+parameter

+subContainer

<span id="page-139-0"></span>**10.2.2 TcpIpGeneral**

TcpIpResetIpAssignmentApi: EcucBooleanParamDef

TcpIpGetAndResetMeasurementDataApi: EcucBooleanParamDef

**Figure 10.2: TcpIpGeneral**

**[ECUC\_TcpIp\_00002] Definition of EcucParamConfContainerDef TcpIpGeneral** d

140 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false TcpIpSecurityEventRefs:

+parameter

+parameter

EcucEnumerationParamDef SC1:

+literal

+parameter

+parameter

+parameter

+parameter

+literal

+subContainer

AUTOSAR CP R24-11

SC2: EcucEnumerationLiteralDef

**Container Name** TcpIpGeneral **Parent Container** [TcpIp](#page-137-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Description** This container is a subcontainer of TcpIp and specifies the general configuration

[TcpIpIpV4General](#page-145-5) 1 This container is a subcontainer of TcpIp and specifies the

[TcpIpIpV6General](#page-149-0) 1 This container is a subcontainer of TcpIp and specifies the

[TcpIpSecurityEventRefs](#page-153-1) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-140-2"></span>**[ECUC\_TcpIp\_00016] Definition of EcucIntegerParamDef TcpIpBufferMemory** d

5

141 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

general configuration parameters of the TCP/IP stack for IPv4

general configuration parameters of the TCP/IP stack for IPv6.

the security events that the TcpIp module shall report to the IdsM in case the coresponding security related event occurs (and if TcpIpEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

<span id="page-140-0"></span>**Tags:** atp.Status=draft

<span id="page-140-1"></span>parameters of the TCP/IP stack.

[TcpIpBufferMemory](#page-140-0) 1 [\[ECUC\\_TcpIp\\_00016\]](#page-140-2) [TcpIpDevErrorDetect](#page-141-2) 1 [\[ECUC\\_TcpIp\\_00004\]](#page-141-3) [TcpIpDhcpServerEnabled](#page-141-0) 1 [\[ECUC\\_TcpIp\\_00183\]](#page-141-1) [TcpIpEnableSecurityEventReporting](#page-142-1) 1 [\[ECUC\\_TcpIp\\_00319\]](#page-142-2) [TcpIpGetAndResetMeasurementDataApi](#page-142-0) 1 [\[ECUC\\_TcpIp\\_00217\]](#page-142-3) [TcpIpMainFunctionPeriod](#page-142-4) 1 [\[ECUC\\_TcpIp\\_00013\]](#page-142-5) [TcpIpResetIpAssignmentApi](#page-143-0) 1 [\[ECUC\\_TcpIp\\_00182\]](#page-143-1) [TcpIpScalabilityClass](#page-143-2) 1 [\[ECUC\\_TcpIp\\_00169\]](#page-143-3) [TcpIpTcpEnabled](#page-144-0) 1 [\[ECUC\\_TcpIp\\_00008\]](#page-144-1) [TcpIpTcpSocketMax](#page-144-2) 1 [\[ECUC\\_TcpIp\\_00014\]](#page-144-3) [TcpIpUdpEnabled](#page-144-4) 1 [\[ECUC\\_TcpIp\\_00009\]](#page-144-5) [TcpIpUdpSocketMax](#page-145-1) 1 [\[ECUC\\_TcpIp\\_00015\]](#page-145-2) [TcpIpVersionInfoApi](#page-145-3) 1 [\[ECUC\\_TcpIp\\_00005\]](#page-145-4)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Description** Memory size in bytes reserved for TCP/IP buffers.

**Parameter Name** TcpIpBufferMemory **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** –

VARIANT-POST-BUILD

4

<span id="page-141-3"></span>**[ECUC\_TcpIp\_00004] Definition of EcucBooleanParamDef TcpIpDevErrorDetect**

<span id="page-141-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-141-1"></span>**[ECUC\_TcpIp\_00183] Definition of EcucBooleanParamDef TcpIpDhcpServerEn-**

**Description** Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol)

**Link time** –

**Post-build time** –

142 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpDevErrorDetect **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpDhcpServerEnabled

**Type** EcucBooleanParamDef

<span id="page-141-0"></span>Server.

**Parent Container** [TcpIpGeneral](#page-140-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

c

**abled** d

<span id="page-142-2"></span>**[ECUC\_TcpIp\_00319] Definition of EcucBooleanParamDef TcpIpEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

<span id="page-142-3"></span>**[ECUC\_TcpIp\_00217] Definition of EcucBooleanParamDef TcpIpGetAndReset**

<span id="page-142-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-142-5"></span>**[ECUC\_TcpIp\_00013] Definition of EcucFloatParamDef TcpIpMainFunctionPe-**

<span id="page-142-4"></span>5

143 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-142-1"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Parameter Name** TcpIpEnableSecurityEventReporting

**Parameter Name** TcpIpGetAndResetMeasurementDataApi

**Description** Enables / Disables the Get and Reset Measurement Data API

**Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**MeasurementDataApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [TcpIpGeneral](#page-140-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpMainFunctionPeriod

**Description** Period of TcpIp\_MainFunction in [s].

**Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**EventReporting** *Status:* DRAFT

d

c

c

**riod** d

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Enables/disables the API TcpIp\_ResetIpAssignment of a DHCP-client.

**Link time** –

**Post-build time** –

<span id="page-143-3"></span>**[ECUC\_TcpIp\_00169] Definition of EcucEnumerationParamDef TcpIpScalability**

**Description** In order to customize the TcpIp Stack to the specific needs of the user it can be scaled

**Pre-compile time** X All Variants

SC1 IPv4 - In-Vehicle and Diagnostic Communication SC2 IPv6 - In-Vehicle and Diagnostic Communication

Diagnostic Communication

SC3 IPv4 and IPv6 (Dual Stack) - In-Vehicle and

<span id="page-143-2"></span>according to the scalability classes.

**Link time** –

**Post-build time** –

144 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-143-1"></span>**[ECUC\_TcpIp\_00182] Definition of EcucBooleanParamDef TcpIpResetIpAssign-**

<span id="page-143-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpGeneral](#page-140-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** –

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** TcpIpResetIpAssignmentApi

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpScalabilityClass **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

c

c

**Class** d

**Range**

c

**mentApi** d

<span id="page-144-1"></span>**[ECUC\_TcpIp\_00008] Definition of EcucBooleanParamDef TcpIpTcpEnabled** d

**Description** Enables (TRUE) or disabled (FALSE) support of TCP (Transmission Control Protocol).

**Link time** –

<span id="page-144-2"></span>**Post-build time** –

<span id="page-144-3"></span>**[ECUC\_TcpIp\_00014] Definition of EcucIntegerParamDef TcpIpTcpSocketMax** d

**Pre-compile time** X All Variants

**Link time** –

<span id="page-144-4"></span>**Post-build time** –

<span id="page-144-5"></span>**[ECUC\_TcpIp\_00009] Definition of EcucBooleanParamDef TcpIpUdpEnabled** d

**Description** Enables (TRUE) or disabled (FALSE) support of UDP (User Datagram Protocol)

**Link time** –

**Post-build time** –

145 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-144-0"></span>**Pre-compile time** X All Variants

**Parameter Name** TcpIpTcpEnabled **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpUdpEnabled **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpSocketMax **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucIntegerParamDef

**Description** Maximum number of TCP sockets

**Value Configuration Class**

c

c

c

<span id="page-145-2"></span>**[ECUC\_TcpIp\_00015] Definition of EcucIntegerParamDef TcpIpUdpSocketMax** d

<span id="page-145-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-145-4"></span>**[ECUC\_TcpIp\_00005] Definition of EcucBooleanParamDef TcpIpVersionInfoApi**

<span id="page-145-3"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-145-5"></span>**Post-build time** –

**[ECUC\_TcpIp\_00163] Definition of EcucParamConfContainerDef TcpIpIp**

**Description** This container is a subcontainer of TcpIp and specifies the general configuration parameters of the TCP/IP stack for IPv4

146 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpUdpSocketMax **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

<span id="page-145-0"></span>**10.2.3 TcpIpIpV4General**

**V4General** d

**Configuration Parameters**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** TcpIpIpV4General **Parent Container** [TcpIpGeneral](#page-140-1)

**Value Configuration Class**

c

d

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpVersionInfoApi **Parent Container** [TcpIpGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Description** If true the TcpIp\_GetVersionInfo API is available.

**Description** Maximum number of UDP sockets.

**Included Parameters**

**No Included Containers**

**Parameter Name** TcpIpArpEnabled **Parent Container** [TcpIpIpV4General](#page-145-5)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpAutoIpEnabled **Parent Container** [TcpIpIpV4General](#page-145-5)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

c

**Parameter Name Multiplicity ECUC ID**

[TcpIpArpEnabled](#page-146-0) 1 [\[ECUC\\_TcpIp\\_00006\]](#page-146-1) [TcpIpAutoIpEnabled](#page-146-2) 1 [\[ECUC\\_TcpIp\\_00011\]](#page-146-3) [TcpIpDhcpClientEnabled](#page-147-0) 1 [\[ECUC\\_TcpIp\\_00010\]](#page-147-1) [TcpIpIcmpEnabled](#page-147-2) 1 [\[ECUC\\_TcpIp\\_00007\]](#page-147-3) [TcpIpIpV4Enabled](#page-147-4) 1 [\[ECUC\\_TcpIp\\_00088\]](#page-147-5) [TcpIpLocalAddrIpv4EntriesMax](#page-148-1) 1 [\[ECUC\\_TcpIp\\_00018\]](#page-148-2) [TcpIpPathMtuDiscoveryEnabled](#page-148-3) 1 [\[ECUC\\_TcpIp\\_00012\]](#page-148-4)

<span id="page-146-1"></span>**[ECUC\_TcpIp\_00006] Definition of EcucBooleanParamDef TcpIpArpEnabled** d

**Description** Enables (TRUE) or disables (FALSE) support of ARP (Address Resolution Protocol).

**Link time** –

**Post-build time** –

<span id="page-146-3"></span>**[ECUC\_TcpIp\_00011] Definition of EcucBooleanParamDef TcpIpAutoIpEnabled** d

**Description** Enables (TRUE) or disables (FALSE) the Auto-IP (automatic private IP addressing)

**Link time** –

**Post-build time** –

147 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-146-2"></span>sub-module.

<span id="page-146-0"></span>**Pre-compile time** X All Variants

<span id="page-147-1"></span>**[ECUC\_TcpIp\_00010] Definition of EcucBooleanParamDef TcpIpDhcpClientEn-**

**Description** Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol)

**Link time** –

**Post-build time** –

<span id="page-147-3"></span>**[ECUC\_TcpIp\_00007] Definition of EcucBooleanParamDef TcpIpIcmpEnabled** d

**Description** Enables (TRUE) or disabled (FALSE) support of ICMP (Internet Control Message

**Link time** –

<span id="page-147-4"></span>**Post-build time** –

<span id="page-147-5"></span>**[ECUC\_TcpIp\_00088] Definition of EcucBooleanParamDef TcpIpIpV4Enabled** d

**Description** Enables (TRUE) or disables (FALSE) support of IPv4 (Internet Protocol version 4).

**Link time** –

**Post-build time** –

5

148 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**abled** d

c

c

**Parameter Name** TcpIpDhcpClientEnabled **Parent Container** [TcpIpIpV4General](#page-145-5)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpV4Enabled **Parent Container** [TcpIpIpV4General](#page-145-5)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIcmpEnabled **Parent Container** [TcpIpIpV4General](#page-145-5)

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-147-0"></span>Client.

<span id="page-147-2"></span>Protocol).

<span id="page-148-1"></span>4

<span id="page-148-2"></span>**[ECUC\_TcpIp\_00018] Definition of EcucIntegerParamDef TcpIpLocalAddr**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-148-4"></span>**[ECUC\_TcpIp\_00012] Definition of EcucBooleanParamDef TcpIpPathMtuDiscov-**

**Description** Enables (TRUE) or disables (FALSE) the discovery of the maximum transmission unit on a path according to IETF RfC 1191.

**Link time** –

**Post-build time** –

**[ECUC\_TcpIp\_00164] Definition of EcucParamConfContainerDef TcpIpIp**

149 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-148-3"></span>**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** TcpIpLocalAddrIpv4EntriesMax

**Parameter Name** TcpIpPathMtuDiscoveryEnabled

**Parent Container** [TcpIpIpV4General](#page-145-5)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-148-0"></span>**10.2.4 TcpIpIpV6General**

**V6General** d

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Maximum number of LocalAddr table entries for IPv4.

**Parent Container** [TcpIpIpV4General](#page-145-5)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**eryEnabled** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**Ipv4EntriesMax** d

<span id="page-149-0"></span>1 [\[ECUC\\_TcpIp\\_00091\]](#page-151-1)

**Container Name** TcpIpIpV6General **Parent Container** [TcpIpGeneral](#page-140-1)

[TcpIpNdpAddressResolutionUnrechabilityDetection](#page-151-0)

**Parameter Name** TcpIpDhcpV6ClientEnabled

**Parent Container** [TcpIpIpV6General](#page-149-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpV6Enabled **Parent Container** [TcpIpIpV6General](#page-149-0)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[Enabled](#page-151-0)

**Enabled** d

c

c

**Description** This container is a subcontainer of TcpIp and specifies the general configuration parameters of the TCP/IP stack for IPv6.

**Parameter Name Multiplicity ECUC ID**

[TcpIpDhcpV6ClientEnabled](#page-149-1) 1 [\[ECUC\\_TcpIp\\_00093\]](#page-149-2) [TcpIpIpV6Enabled](#page-149-3) 1 [\[ECUC\\_TcpIp\\_00089\]](#page-149-4) [TcpIpIpV6PathMtuDiscoveryEnabled](#page-150-0) 1 [\[ECUC\\_TcpIp\\_00090\]](#page-150-1) [TcpIpLocalAddrIpv6EntriesMax](#page-150-2) 1 [\[ECUC\\_TcpIp\\_00017\]](#page-150-3)

[TcpIpNdpPrefixAndRouterDiscoveryEnabled](#page-151-2) 1 [\[ECUC\\_TcpIp\\_00092\]](#page-151-3)

<span id="page-149-2"></span>**[ECUC\_TcpIp\_00093] Definition of EcucBooleanParamDef TcpIpDhcpV6Client**

**Description** Enables (TRUE) or disables (FALSE) the DHCPv6 (Dynamic Host Configuration

**Link time** –

**Post-build time** –

<span id="page-149-4"></span>**[ECUC\_TcpIp\_00089] Definition of EcucBooleanParamDef TcpIpIpV6Enabled** d

**Description** Enables (TRUE) or disables (FALSE) support of IPv6 (Internet Protocol version 6).

<span id="page-149-3"></span>5

150 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-149-1"></span>Protocol for IPv6) Client.

4

<span id="page-150-1"></span>**[ECUC\_TcpIp\_00090] Definition of EcucBooleanParamDef TcpIpIpV6PathMtuDis-**

**Description** Enables (TRUE) or disables (FALSE) Path MTU Discovery support for IPv6 according

**Link time** –

<span id="page-150-2"></span>**Post-build time** –

<span id="page-150-3"></span>**[ECUC\_TcpIp\_00017] Definition of EcucIntegerParamDef TcpIpLocalAddr**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

151 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV6General](#page-149-0)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpLocalAddrIpv6EntriesMax

**Description** Maximum number of LocalAddr table entries for IPv6.

**Parent Container** [TcpIpIpV6General](#page-149-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Ipv6EntriesMax** d

**Parameter Name** TcpIpIpV6PathMtuDiscoveryEnabled

<span id="page-150-0"></span>to IETF RFC 1981.

**Value Configuration Class**

**coveryEnabled** d

c

c

c

<span id="page-151-1"></span>**[ECUC\_TcpIp\_00091] Definition of EcucBooleanParamDef TcpIpNdpAddress**

**Description** Enables (TRUE) or disables (FALSE) support of Address Resoultion and Neighbor

**Link time** –

**Post-build time** –

<span id="page-151-3"></span>**[ECUC\_TcpIp\_00092] Definition of EcucBooleanParamDef TcpIpNdpPrefixAnd**

**Description** Enables (TRUE) or disables (FALSE) support of Prefix and Router Discovery via NDP.

**Link time** –

**Post-build time** –

152 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-151-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-151-0"></span>Unreachability Detetion via NDP.

**Parameter Name** TcpIpNdpAddressResolutionUnrechabilityDetectionEnabled

**ResolutionUnrechabilityDetectionEnabled** d

**Parent Container** [TcpIpIpV6General](#page-149-0)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpPrefixAndRouterDiscoveryEnabled

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**RouterDiscoveryEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV6General](#page-149-0)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

TcpIpSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

TcpIpGeneral:

SEV\_ARP\_IP\_ADDR\_CONFLICT: EcucReferenceDef

EcucBooleanParamDef defaultValue = false

> SEV\_TCP\_DROP\_INV\_PORT: EcucReferenceDef

> SEV\_UDP\_DROP\_INV\_PORT: EcucReferenceDef

> SEV\_IPV4\_DROP\_INV\_ADDR: EcucReferenceDef

> SEV\_IPV6\_DROP\_INV\_ADDR: EcucReferenceDef

+reference +destination

+destination +reference

SEV\_TLS\_ERROR: EcucReferenceDef

SEV\_TLS\_CONNECTION\_ESTABLISHED: EcucReferenceDef

SEV\_TLS\_CONNECTION\_CLOSED: EcucReferenceDef

**Figure 10.3: TcpIpSecurityEventRefs**

153 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcucParamConfContainerDef TcpIpEnableSecurityEventReporting:

+parameter

+reference

+reference

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

+destination

+destination

+destination

+destination

+destination

+destination

<span id="page-153-0"></span>**10.2.5 TcpIpSecurityEventRefs**

**Container Name** TcpIpSecurityEventRefs

**Parent Container** [TcpIpGeneral](#page-140-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**EventRefs**

d

*Status:* DRAFT

<span id="page-153-2"></span>**[ECUC\_TcpIp\_00320] Definition of EcucParamConfContainerDef TcpIpSecurity**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

[SEV\\_ARP\\_IP\\_ADDR\\_CONFLICT](#page-154-0) 0..1 [\[ECUC\\_TcpIp\\_00321\]](#page-154-1) [SEV\\_IPV4\\_DROP\\_INV\\_ADDR](#page-154-2) 0..1 [\[ECUC\\_TcpIp\\_00324\]](#page-154-3) [SEV\\_IPV6\\_DROP\\_INV\\_ADDR](#page-155-0) 0..1 [\[ECUC\\_TcpIp\\_00325\]](#page-155-1) [SEV\\_TCP\\_DROP\\_INV\\_PORT](#page-155-2) 0..1 [\[ECUC\\_TcpIp\\_00322\]](#page-155-3) [SEV\\_TLS\\_CONNECTION\\_CLOSED](#page-156-0) 0..1 [\[ECUC\\_TcpIp\\_00339\]](#page-156-1) [SEV\\_TLS\\_CONNECTION\\_ESTABLISHED](#page-156-2) 0..1 [\[ECUC\\_TcpIp\\_00338\]](#page-156-3) [SEV\\_TLS\\_ERROR](#page-157-0) 0..1 [\[ECUC\\_TcpIp\\_00337\]](#page-157-1) [SEV\\_UDP\\_DROP\\_INV\\_PORT](#page-157-2) 0..1 [\[ECUC\\_TcpIp\\_00323\]](#page-157-3)

154 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-153-1"></span>that the TcpIp module shall report to the IdsM in case the coresponding security related event occurs (and if TcpIpEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

<span id="page-154-1"></span>**[ECUC\_TcpIp\_00321] Definition of EcucReferenceDef SEV\_ARP\_IP\_ADDR\_**

<span id="page-154-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-154-3"></span>**[ECUC\_TcpIp\_00324] Definition of EcucReferenceDef SEV\_IPV4\_DROP\_INV\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

155 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**CONFLICT**

d

c

d

c

**ADDR**

*Status:* DRAFT

*Status:* DRAFT

**Parameter Name** SEV\_ARP\_IP\_ADDR\_CONFLICT

**Type** Symbolic name reference to IdsMEvent

**Description** Received local IP address in ARP reply for different MAC. **Tags:** atp.Status=draft

**Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_IPV4\_DROP\_INV\_ADDR **Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Type** Symbolic name reference to IdsMEvent

**Description** Dropped datagram because of invalid IPV4 address.

<span id="page-154-2"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-155-1"></span>**[ECUC\_TcpIp\_00325] Definition of EcucReferenceDef SEV\_IPV6\_DROP\_INV\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-155-3"></span>**[ECUC\_TcpIp\_00322] Definition of EcucReferenceDef SEV\_TCP\_DROP\_INV\_**

<span id="page-155-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

156 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**ADDR**

d

c

d

c

**PORT**

*Status:* DRAFT

*Status:* DRAFT

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_TCP\_DROP\_INV\_PORT **Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Type** Symbolic name reference to IdsMEvent

**Description** Dropped TCP packet because of invalid destination TCP-Port. **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_IPV6\_DROP\_INV\_ADDR **Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Type** Symbolic name reference to IdsMEvent

**Description** Dropped datagram because of invalid IPV6 address.

<span id="page-155-0"></span>**Tags:** atp.Status=draft

<span id="page-156-1"></span>**[ECUC\_TcpIp\_00339] Definition of EcucReferenceDef SEV\_TLS\_CONNECTION\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-156-3"></span>**[ECUC\_TcpIp\_00338] Definition of EcucReferenceDef SEV\_TLS\_CONNECTION\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

157 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**CLOSED**

d

c

d

c

*Status:* DRAFT

**Parameter Name** SEV\_TLS\_CONNECTION\_CLOSED

**Description** A TLS connection was closed normally.

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_TLS\_CONNECTION\_ESTABLISHED

**Type** Symbolic name reference to IdsMEvent

**Description** A TLS connection was successfully established.

<span id="page-156-2"></span>**Tags:** atp.Status=draft

**Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-156-0"></span>**Tags:** atp.Status=draft

**Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**ESTABLISHED** *Status:* DRAFT

<span id="page-157-1"></span>**[ECUC\_TcpIp\_00337] Definition of EcucReferenceDef SEV\_TLS\_ERROR**

**Description** An alert message was detected (either received or generated) by TLS.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Dropped UDP packet because of invalid destination UDP-Port. **Tags:** atp.Status=draft

<span id="page-157-3"></span>**[ECUC\_TcpIp\_00323] Definition of EcucReferenceDef SEV\_UDP\_DROP\_INV\_**

<span id="page-157-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

158 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-157-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

*Status:* DRAFT

**Parameter Name** SEV\_TLS\_ERROR **Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_UDP\_DROP\_INV\_PORT **Parent Container** [TcpIpSecurityEventRefs](#page-153-1)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

d

c

**PORT**

*Status:* DRAFT

TcpIpDuplicateAddressDetectionCalloutName: EcucFunctionNameDef

+parameter

TcpIpConfig: EcucParamConfContainerDef

> TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpUdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDuplicateAddressDetectionConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: TcpIpConfig**

159 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**[ECUC\_TcpIp\_00003] Definition of EcucParamConfContainerDef TcpIpConfig** d

**Description** This container contains the configuration parameters and sub containers of the

[TcpIpCtrl](#page-161-0) 1..\* Specifies the EthIf controller used for IP communication. [TcpIpDhcpServerConfig](#page-175-1) 0..\* Specifies the configuration parameters of the DHCP Server

[TcpIpIpConfig](#page-180-2) 0..1 Specifies the configuration parameters of the IP (Internet

[TcpIpLocalAddr](#page-230-0) 1..\* Specifies the local IP (Internet Protocol) addresses used for IP

[TcpIpNvmBlock](#page-238-2) 0..1 Configuration of optional usage of Nvm in case the TcpIp module

[TcpIpSocketOwnerConfig](#page-242-2) 1 Specifies the upper layer modules of TcpIp using the socket API. [TcpIpTcpConfig](#page-249-1) 0..1 Specifies the configuration parameters of the TCP (Transmission

[TcpIpTlsConfig](#page-262-1) 0..1 Specifies the configuration parameters of the TLS (Transport

160 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[TcpIpUdpConfig](#page-261-1) 0..1 Specifies the configuration parameters of the UDP (User

sub-module.

0..1 Specifies the DAD callout function.

Protocol) sub-module

Control Protocol) sub-module.

Layer Security) sub module.

Datagram Protocol) sub-module

requires non volatile memory in the Ecu to store information (e.g.

IP Address received via DHCP and shall be stored).

communication.

<span id="page-159-1"></span>AUTOSAR TcpIp module.

**Container Name Multiplicity Scope / Dependency**

[TcpIpIpSecConfigSet](#page-305-1) 0..\* Specifies the IPsec configuration.

[TcpIpPhysAddrConfig](#page-239-2) 0..1 Specifies the physical address configuration.

<span id="page-159-0"></span>**10.2.6 TcpIpConfig**

**Configuration Parameters**

**No Included Parameters**

[TcpIpDuplicateAddressDetection](#page-179-1)

**Included Containers**

[Config](#page-179-1)

c

**Container Name** TcpIpConfig **Parent Container** [TcpIp](#page-137-4)

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> EthIfCtrlIdx: EcucIntegerParamDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0 max = 255 withAuto = true symbolicNameValue = true

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpEthIfCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

<span id="page-160-0"></span>**10.2.7 TcpIpCtrl**

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.5: TcpIpCtrl**

<span id="page-160-1"></span>**[ECUC\_TcpIp\_00021] Definition of EcucParamConfContainerDef TcpIpCtrl** d

161 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpIpFramePrioDefault: EcucIntegerParamDef

TcpIpDhcpServerConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpCtrlTxPduRef: EcucReferenceDef

+destination

TcpIpCtrlTxPduId: EcucIntegerParamDef

TcpIpCtrlRxPduRef: EcucReferenceDef

TcpIpCtrlRxPduId: EcucIntegerParamDef

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+choice

+choice

+destination

+parameter

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 7 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+subContainer

+reference

+subContainer

+subContainer

TcpIpIpVXCtrl: EcucChoiceContainerDef

TcpIpIpSecConfigSetRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpCtrlTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpCtrlRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

<span id="page-161-0"></span>**Container Name** TcpIpCtrl **Parent Container** [TcpIpConfig](#page-159-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**fault** d

**Description** Specifies the EthIf controller used for IP communication.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpIpFramePrioDefault

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpCtrl](#page-161-0)

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

[TcpIpIpFramePrioDefault](#page-161-1) 0..1 [\[ECUC\\_TcpIp\\_00081\]](#page-161-2) [TcpIpDhcpServerConfigRef](#page-162-0) 0..1 [\[ECUC\\_TcpIp\\_00195\]](#page-162-1) [TcpIpEthIfCtrlRef](#page-162-2) 1 [\[ECUC\\_TcpIp\\_00041\]](#page-162-3) [TcpIpIpSecConfigSetRef](#page-162-4) 0..1 [\[ECUC\\_TcpIp\\_00315\]](#page-162-5)

[TcpIpCtrlRxPdu](#page-163-1) 1..\* PDU used for reception of Ethernet frames.

[TcpIpCtrlTxPdu](#page-165-0) 1..\* PDU used for transmission of Ethernet frames.

Supported MetaDataItemTypes: • ETHERNET\_MAC\_64 • BROADCAST\_8 **Tags:** atp.Status=draft

Supported MetaDataItemTypes: • ETHERNET\_MAC\_64

(IPv4) or Internet Protocol version 6 (IPv4) instance.

<span id="page-161-1"></span>be changed for each socket individually via TcpIp\_ChangeParameter() service. If this

• PRIORITY\_8 • LISTELEM\_PTR **Tags:** atp.Status=draft

[TcpIpIpVXCtrl](#page-166-1) 1 Specifies whether this controller is an Internet Protocol version 4

<span id="page-161-2"></span>**[ECUC\_TcpIp\_00081] Definition of EcucIntegerParamDef TcpIpIpFramePrioDe-**

**Description** Specifies the default value for the priority for all outgoing frames. Note: the value can

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

162 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

optional parameter is not available, 0 is used as default priority.

**Link time** X VARIANT-LINK-TIME

4

<span id="page-162-1"></span>**[ECUC\_TcpIp\_00195] Definition of EcucReferenceDef TcpIpDhcpServerConfig**

**Description** Reference to a TcpIpDhcpServerConfig which shall be used for this controller setting

<span id="page-162-3"></span>**[ECUC\_TcpIp\_00041] Definition of EcucReferenceDef TcpIpEthIfCtrlRef** d

**Description** Reference to EthIf controller where the IP address shall be assigned.

**Description** Reference to set of SDP entries which shall be used for IPsec.

**Type** Symbolic name reference to EthIfController

**Value Configuration Class**

c

c

c

**Ref** d

**Scope / Dependency** scope: local

**Parent Container** [TcpIpCtrl](#page-161-0)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpEthIfCtrlRef

**Parent Container** [TcpIpCtrl](#page-161-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpCtrl](#page-161-0)

**Parameter Name** TcpIpIpSecConfigSetRef

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** TcpIpDhcpServerConfigRef

<span id="page-162-0"></span>(VLAN).

**Type** Reference to [TcpIpDhcpServerConfig](#page-175-1)

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-5"></span>**[ECUC\_TcpIp\_00315] Definition of EcucReferenceDef TcpIpIpSecConfigSetRef** d

<span id="page-162-4"></span>5

163 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-163-2"></span>**[ECUC\_TcpIp\_00344] Definition of EcucParamConfContainerDef TcpIpCtrlRxPdu**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** TcpIpCtrlRxPdu **Parent Container** [TcpIpCtrl](#page-161-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** PDU used for reception of Ethernet frames.

<span id="page-163-1"></span>Supported MetaDataItemTypes: • ETHERNET\_MAC\_64 • BROADCAST\_8 **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[TcpIpCtrlRxPduId](#page-164-1) 1 [\[ECUC\\_TcpIp\\_00345\]](#page-164-2) [TcpIpCtrlRxPduRef](#page-164-3) 1 [\[ECUC\\_TcpIp\\_00346\]](#page-164-4)

164 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

**Multiplicity Configuration Class**

<span id="page-163-0"></span>**10.2.8 TcpIpCtrlRxPdu**

*Status:* DRAFT

**Value Configuration Class**

c

d

**Type** Reference to [TcpIpIpSecConfigSet](#page-305-1)

<span id="page-164-2"></span>**[ECUC\_TcpIp\_00345] Definition of EcucIntegerParamDef TcpIpCtrlRxPduId**

**Description** The PDU identifier used for RxIndication from LSduR. **Tags:** atp.Status=draft

withAuto = true

<span id="page-164-3"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-164-4"></span>**[ECUC\_TcpIp\_00346] Definition of EcucReferenceDef TcpIpCtrlRxPduRef**

**Link time** –

**Post-build time** –

<span id="page-164-5"></span>**[ECUC\_TcpIp\_00341] Definition of EcucParamConfContainerDef TcpIpCtrlTxPdu**

165 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-164-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** TcpIpCtrlRxPduId **Parent Container** [TcpIpCtrlRxPdu](#page-163-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** TcpIpCtrlRxPduRef **Parent Container** [TcpIpCtrlRxPdu](#page-163-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

<span id="page-164-0"></span>**10.2.9 TcpIpCtrlTxPdu**

*Status:* DRAFT

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

d

c

d

c

d

**Container Name** TcpIpCtrlTxPdu **Parent Container** [TcpIpCtrl](#page-161-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** TcpIpCtrlTxPduId **Parent Container** [TcpIpCtrlTxPdu](#page-165-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

c

d

c

**Description** PDU used for transmission of Ethernet frames.

• PRIORITY\_8 • LISTELEM\_PTR **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** The PDU identifier used for TxConfirmation from LSduR. **Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

166 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-165-1"></span>**Pre-compile time** X All Variants

<span id="page-165-0"></span>Supported MetaDataItemTypes: • ETHERNET\_MAC\_64

**Link time** –

**Post-build time** –

[TcpIpCtrlTxPduId](#page-165-1) 1 [\[ECUC\\_TcpIp\\_00342\]](#page-165-2) [TcpIpCtrlTxPduRef](#page-166-2) 1 [\[ECUC\\_TcpIp\\_00343\]](#page-166-3)

<span id="page-165-2"></span>**[ECUC\_TcpIp\_00342] Definition of EcucIntegerParamDef TcpIpCtrlTxPduId**

**Pre-compile time** X All Variants

<span id="page-166-3"></span>**[ECUC\_TcpIp\_00343] Definition of EcucReferenceDef TcpIpCtrlTxPduRef**

**Link time** –

<span id="page-166-1"></span>**Post-build time** –

**[ECUC\_TcpIp\_00094] Definition of EcucChoiceContainerDef TcpIpIpVXCtrl** d

**Description** Specifies whether this controller is an Internet Protocol version 4 (IPv4) or Internet Protocol version 6 (IPv4) instance.

[TcpIpIpV4Ctrl](#page-167-1) 0..1 Specifies an Internet Protocol version 4 (IPv4) instance. [TcpIpIpV6Ctrl](#page-171-1) 0..1 Specifies an Internet Protocol version 6 (IPv6) instance.

167 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-166-2"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** TcpIpCtrlTxPduRef **Parent Container** [TcpIpCtrlTxPdu](#page-165-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Choice Container Name** TcpIpIpVXCtrl **Parent Container** [TcpIpCtrl](#page-161-0)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Value Configuration Class**

<span id="page-166-0"></span>**10.2.10 TcpIpIpVXCtrl**

**No Included Parameters**

**Container Choices**

c

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

d

c

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+parameter

+parameter

+destination

TcpIpIpV4PathMtuTimeout: EcucFloatParamDef min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV4PathMtuEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-167-0"></span>**10.2.11 TcpIpIpV4Ctrl**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** TcpIpIpV4Ctrl **Parent Container** [TcpIpIpVXCtrl](#page-166-1) TcpIpArpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpAutoIpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

TcpIpFragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpDhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV4MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-167-1"></span>**Figure 10.6: TcpIpIpV4Ctrl**

**[ECUC\_TcpIp\_00166] Definition of EcucParamConfContainerDef TcpIpIpV4Ctrl** d

+subContainer

**Description** Specifies an Internet Protocol version 4 (IPv4) instance.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[TcpIpArpConfigRef](#page-168-0) 0..1 [\[ECUC\\_TcpIp\\_00097\]](#page-168-1) [TcpIpAutoIpConfigRef](#page-168-2) 0..1 [\[ECUC\\_TcpIp\\_00098\]](#page-168-3) [TcpIpDhcpConfigRef](#page-169-1) 0..1 [\[ECUC\\_TcpIp\\_00100\]](#page-169-2) [TcpIpFragmentationConfigRef](#page-169-3) 0..1 [\[ECUC\\_TcpIp\\_00099\]](#page-169-4)

[TcpIpIpV4MtuConfig](#page-170-0) 1 This container specifies the Maximum Transmission Unit

168 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

parameters for this IPv4 instance.

+reference

+reference

+reference

<span id="page-168-1"></span>**[ECUC\_TcpIp\_00097] Definition of EcucReferenceDef TcpIpArpConfigRef** d

**Description** Reference to ARP configuration for this IPv4 instance. (Multiple IPv4 instances may

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-168-3"></span>**[ECUC\_TcpIp\_00098] Definition of EcucReferenceDef TcpIpAutoIpConfigRef** d

**Description** Reference to AutoIp configuration for this IPv4 instance. (Multiple IPv4 instances may

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

169 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-168-2"></span>use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-168-0"></span>use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpArpConfigRef **Parent Container** [TcpIpIpV4Ctrl](#page-167-1)

**Type** Reference to [TcpIpArpConfig](#page-183-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpAutoIpConfigRef

**Type** Reference to [TcpIpAutoIpConfig](#page-186-1)

**Parent Container** [TcpIpIpV4Ctrl](#page-167-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-169-2"></span>**[ECUC\_TcpIp\_00100] Definition of EcucReferenceDef TcpIpDhcpConfigRef** d

**Description** Reference to DHCP configuration for this IPv4 instance. (Multiple IPv4 instances may

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-169-4"></span>**[ECUC\_TcpIp\_00099] Definition of EcucReferenceDef TcpIpFragmentationCon-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-169-3"></span>instances may use the same configuration container but will operate independently)

**Description** Reference to Fragmentation configuration for this IPv4 instance. (Multiple IPv4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_TcpIp\_00209] Definition of EcucParamConfContainerDef TcpIpIpV4Mtu**

170 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-169-1"></span>use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpDhcpConfigRef **Parent Container** [TcpIpIpV4Ctrl](#page-167-1)

**Type** Reference to [TcpIpDhcpConfig](#page-187-1)

**Parameter Name** TcpIpFragmentationConfigRef

**Type** Reference to [TcpIpIpFragmentationConfig](#page-190-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV4Ctrl](#page-167-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-169-0"></span>**10.2.12 TcpIpIpV4MtuConfig**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Config** d

**figRef** d

**Container Name** TcpIpIpV4MtuConfig **Parent Container** [TcpIpIpV4Ctrl](#page-167-1)

**Parameter Name** TcpIpIpV4PathMtuEnabled **Parent Container** [TcpIpIpV4MtuConfig](#page-170-0)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIpV4PathMtuTimeout **Parent Container** [TcpIpIpV4MtuConfig](#page-170-0)

**Type** EcucFloatParamDef

**Range** [1 .. 86400] **Default value** 600 **Post-Build Variant Value** false

(10 minutes)

**Value Configuration Class Pre-compile time** X All Variants

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**out** d

**abled** d

<span id="page-170-0"></span>instance.

**Parameter Name Multiplicity ECUC ID**

[TcpIpIpV4PathMtuEnabled](#page-170-1) 1 [\[ECUC\\_TcpIp\\_00211\]](#page-170-2) [TcpIpIpV4PathMtuTimeout](#page-170-3) 1 [\[ECUC\\_TcpIp\\_00210\]](#page-170-4)

**Description** This container specifies the Maximum Transmission Unit parameters for this IPv4

<span id="page-170-2"></span>**[ECUC\_TcpIp\_00211] Definition of EcucBooleanParamDef TcpIpIpV4PathMtuEn-**

**Description** If enabled the IPv4 processes incoming ICMPv4 "Packet Too Big" messages and stores a MTU value for each destination address.

**Link time** –

**Post-build time** –

<span id="page-170-4"></span>**[ECUC\_TcpIp\_00210] Definition of EcucFloatParamDef TcpIpIpV4PathMtuTime-**

**Description** If this value is >0 the IpV4 will reset the MTU value stored for each destination after n

5

171 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-170-3"></span>seconds. see [RFC1191 6.3. Purging stale PMTU information] Default: 600 seconds

<span id="page-170-1"></span>**Pre-compile time** X All Variants

TcpIpIpV6PathMtuTimeout: EcucFloatParamDef min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+parameter

+parameter

+destination

+destination

TcpIpIpV6PathMtuEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

4

TcpIpIpV6DhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+subContainer

**Description** Specifies an Internet Protocol version 6 (IPv6) instance.

**Parameter Name Multiplicity ECUC ID**

[TcpIpIpV6DhcpConfigRef](#page-172-0) 0..1 [\[ECUC\\_TcpIp\\_00101\]](#page-172-1) [TcpIpIpV6FragmentationConfigRef](#page-172-2) 0..1 [\[ECUC\\_TcpIp\\_00103\]](#page-172-3) [TcpIpIpV6NdpConfigRef](#page-173-1) 1 [\[ECUC\\_TcpIp\\_00102\]](#page-173-2)

TcpIpIpV6NdpConfigRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV6FragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-171-1"></span>**Figure 10.7: TcpIpIpV6Ctrl**

**[ECUC\_TcpIp\_00096] Definition of EcucParamConfContainerDef TcpIpIpV6Ctrl** d

172 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-171-0"></span>**10.2.13 TcpIpIpV6Ctrl**

**Configuration Parameters**

**Included Parameters**

**Container Name** TcpIpIpV6Ctrl **Parent Container** [TcpIpIpVXCtrl](#page-166-1)

c

**Included Containers**

c

d

c

c

**ConfigRef** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpIpV6DhcpConfigRef

**Type** Reference to [TcpIpDhcpV6Config](#page-195-1)

**Parameter Name** TcpIpIpV6FragmentationConfigRef

**Type** Reference to [TcpIpIpV6FragmentationConfig](#page-203-1)

**Parent Container** [TcpIpIpV6Ctrl](#page-171-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIpV6Ctrl](#page-171-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

[TcpIpIpV6MtuConfig](#page-173-3) 1 This container specifies the Maximum Transmission Unit

<span id="page-172-1"></span>**[ECUC\_TcpIp\_00101] Definition of EcucReferenceDef TcpIpIpV6DhcpConfigRef**

**Description** Reference to DHCPv6 configuration. (Multiple IPv6 instances may use the same

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-172-3"></span>**[ECUC\_TcpIp\_00103] Definition of EcucReferenceDef TcpIpIpV6Fragmentation**

**Description** Reference to IPv6 Fragmentation Configuration. (Multiple IPv6 instances may use the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

173 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-172-2"></span>same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-172-0"></span>configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

parameters for this IPv6 instance.

<span id="page-173-2"></span>**[ECUC\_TcpIp\_00102] Definition of EcucReferenceDef TcpIpIpV6NdpConfigRef** d

**Description** Reference to Neighbor Discovery Protocol Configuration. (Multiple IPv6 instances may

**Link time** –

**Post-build time** –

**[ECUC\_TcpIp\_00104] Definition of EcucParamConfContainerDef TcpIpIpV6Mtu**

**Description** This container specifies the Maximum Transmission Unit parameters for this IPv6

<span id="page-173-5"></span>**[ECUC\_TcpIp\_00107] Definition of EcucBooleanParamDef TcpIpIpV6PathMtuEn-**

**Description** If enabled the IPv6 processes incoming ICMPv6 "Packet Too Big" messages and stores a MTU value for each destination address.

<span id="page-173-4"></span>5

174 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

See RFC1981 "Path MTU Discovery for IP version 6" for details about PathMTU.

<span id="page-173-1"></span>use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Parameter Name** TcpIpIpV6NdpConfigRef

**Type** Reference to [TcpIpNdpConfig](#page-208-0)

**Parent Container** [TcpIpIpV6Ctrl](#page-171-1)

**Multiplicity** 1

**Value Configuration Class**

c

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**abled** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-173-0"></span>**10.2.14 TcpIpIpV6MtuConfig**

**Container Name** TcpIpIpV6MtuConfig **Parent Container** [TcpIpIpV6Ctrl](#page-171-1)

**Parameter Name** TcpIpIpV6PathMtuEnabled **Parent Container** [TcpIpIpV6MtuConfig](#page-173-3)

<span id="page-173-3"></span>instance.

**Parameter Name Multiplicity ECUC ID**

[TcpIpIpV6PathMtuEnabled](#page-173-4) 1 [\[ECUC\\_TcpIp\\_00107\]](#page-173-5) [TcpIpIpV6PathMtuTimeout](#page-174-0) 1 [\[ECUC\\_TcpIp\\_00105\]](#page-174-1)

4

**Link time** –

**Post-build time** –

<span id="page-174-1"></span>**[ECUC\_TcpIp\_00105] Definition of EcucFloatParamDef TcpIpIpV6PathMtuTime-**

**Description** If this value is >0 the IpV6 will reset the MTU value stored for each destination after n

**Link time** –

**Post-build time** –

175 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-174-0"></span>seconds. see [RFC1981 5.3. Purging stale PMTU information] Default: 600 seconds

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Value Configuration Class**

c

c

**out** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIpV6PathMtuTimeout **Parent Container** [TcpIpIpV6MtuConfig](#page-173-3)

**Type** EcucFloatParamDef

**Range** [1 .. 86400] **Default value** 600 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

(10 minutes)

EthIfSwitchIdx: EcucIntegerParamDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthSwtPortIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+destination

+destination

TcpIpDhcpEthIfSwitchRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true TcpIpDhcpNetmask: EcucIntegerParamDef

TcpIpDhcpDefaultRouter: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpSwitchPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpDhcpAddressLowerBound: EcucStringParamDef

TcpIpDhcpAddressUpperBound: EcucStringParamDef

**Figure 10.8: TcpIpDhcpServer**

**[ECUC\_TcpIp\_00187] Definition of EcucParamConfContainerDef TcpIpDhcp**

<span id="page-175-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the configuration parameters of the DHCP Server sub-module.

**Parameter Name Multiplicity ECUC ID**

[TcpIpDhcpDefaultRouter](#page-176-0) 0..1 [\[ECUC\\_TcpIp\\_00190\]](#page-176-1) [TcpIpDhcpNetmask](#page-176-2) 0..1 [\[ECUC\\_TcpIp\\_00189\]](#page-176-3) [TcpIpDhcpEthIfSwitchRef](#page-177-2) 0..1 [\[ECUC\\_TcpIp\\_00188\]](#page-177-3)

176 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+parameter

+parameter

+reference

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpAddressAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-175-0"></span>**10.2.15 TcpIpDhcpServerConfig**

**Parent Container** [TcpIpConfig](#page-159-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Container Name** TcpIpDhcpServerConfig

**ServerConfig** d

+subContainer

**Included Containers**

c

c

**Router** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpDhcpDefaultRouter **Parent Container** [TcpIpDhcpServerConfig](#page-175-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpDhcpNetmask **Parent Container** [TcpIpDhcpServerConfig](#page-175-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 128 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Value Configuration Class**

**Description** IP address of default router (gateway).

[TcpIpDhcpAddressAssignment](#page-177-1) 0..\* Defines a Ethernet Switch port based IP address assignment.

<span id="page-176-1"></span>**[ECUC\_TcpIp\_00190] Definition of EcucStringParamDef TcpIpDhcpDefault**

<span id="page-176-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-176-2"></span>decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6) that describes the number

of significant bits defining the network number or prefix of an IP address.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

177 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-176-3"></span>**[ECUC\_TcpIp\_00189] Definition of EcucIntegerParamDef TcpIpDhcpNetmask** d

**Description** Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation, i.e.

4

<span id="page-177-3"></span>**[ECUC\_TcpIp\_00188] Definition of EcucReferenceDef TcpIpDhcpEthIfSwitchRef**

<span id="page-177-2"></span>Optional in case the Dhcp server is operating without an Ethernet switch.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-177-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_TcpIp\_00191] Definition of EcucParamConfContainerDef TcpIpDhcpAd-**

**Description** Defines a Ethernet Switch port based IP address assignment.

**Parameter Name Multiplicity ECUC ID**

[TcpIpDhcpAddressLowerBound](#page-178-0) 1 [\[ECUC\\_TcpIp\\_00193\]](#page-178-1) [TcpIpDhcpAddressUpperBound](#page-178-2) 1 [\[ECUC\\_TcpIp\\_00194\]](#page-178-3) [TcpIpDhcpSwitchPortRef](#page-179-2) 0..1 [\[ECUC\\_TcpIp\\_00192\]](#page-179-3)

178 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-177-0"></span>**10.2.16 TcpIpDhcpAddressAssignment**

**Container Name** TcpIpDhcpAddressAssignment **Parent Container** [TcpIpDhcpServerConfig](#page-175-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**dressAssignment** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Parameter Name** TcpIpDhcpEthIfSwitchRef **Parent Container** [TcpIpDhcpServerConfig](#page-175-1)

**Description** Reference to EthIfSwitch representation.

**Type** Symbolic name reference to EthIfSwitch

c

d

c

<span id="page-178-1"></span>**[ECUC\_TcpIp\_00193] Definition of EcucStringParamDef TcpIpDhcpAddress**

**Description** The lower bound IP address which shall be assigned. If lower bound and upper bound are identical exactly this IP address shall be assigned.

<span id="page-178-3"></span>**[ECUC\_TcpIp\_00194] Definition of EcucStringParamDef TcpIpDhcpAddressUp-**

**Description** The upper bound IP address which shall be assigned. If lower bound and upper bound are identical exactly this IP address shall be assigned.

179 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-178-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-178-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**No Included Containers**

**LowerBound** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** TcpIpDhcpAddressLowerBound **Parent Container** [TcpIpDhcpAddressAssignment](#page-177-1)

**Parameter Name** TcpIpDhcpAddressUpperBound **Parent Container** [TcpIpDhcpAddressAssignment](#page-177-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

c

c

c

**perBound** d

<span id="page-179-3"></span>**[ECUC\_TcpIp\_00192] Definition of EcucReferenceDef TcpIpDhcpSwitchPortRef**

<span id="page-179-2"></span>Optional in case the Dhcp server is operating without an Ethernet switch.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-179-1"></span>**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_TcpIp\_00214] Definition of EcucParamConfContainerDef TcpIpDuplicate**

180 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpDhcpSwitchPortRef **Parent Container** [TcpIpDhcpAddressAssignment](#page-177-1) **Description** Reference to Ethernet Switch port.

**Type** Symbolic name reference to EthSwtPort

<span id="page-179-0"></span>**10.2.17 TcpIpDuplicateAddressDetectionConfig**

**Container Name** TcpIpDuplicateAddressDetectionConfig

**Parameter Name Multiplicity ECUC ID**

[TcpIpDuplicateAddressDetectionCalloutName](#page-180-1) 1 [\[ECUC\\_TcpIp\\_00216\]](#page-180-3)

**Description** Specifies the DAD callout function.

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**AddressDetectionConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parent Container** [TcpIpConfig](#page-159-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

<span id="page-180-3"></span>**[ECUC\_TcpIp\_00216] Definition of EcucFunctionNameDef TcpIpDuplicateAd-**

**Pre-compile time** X All Variants

+subContainer

+subContainer

<span id="page-180-2"></span>**Figure 10.9: TcpIpIpConfig**

**[ECUC\_TcpIp\_00022] Definition of EcucParamConfContainerDef TcpIpIpConfig**

181 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the IP (Internet Protocol) sub-module

TcpIpIpV4Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** This parameter defines the name of the DAD callout function <Up\_DADAddress

**Link time** –

**Post-build time** –

**dressDetectionCalloutName** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-180-0"></span>**10.2.18 TcpIpIpConfig**

**Configuration Parameters**

**No Included Parameters**

**Container Name** TcpIpIpConfig **Parent Container** [TcpIpConfig](#page-159-1)

**Scope / Dependency**

c

d

**Type** EcucFunctionNameDef

**Parameter Name** TcpIpDuplicateAddressDetectionCalloutName **Parent Container** [TcpIpDuplicateAddressDetectionConfig](#page-179-1)

<span id="page-180-1"></span>Conflict>.

TcpIpIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Included Containers**

<span id="page-181-0"></span>**10.2.19 TcpIpIpV4Config**

**Container Name** TcpIpIpV4Config **Parent Container** [TcpIpIpConfig](#page-180-2)

**V4Config** d

**Configuration Parameters**

**No Included Parameters**

c

**Container Name Multiplicity Scope / Dependency**

TcpIpIpV4Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

[TcpIpIpV4Config](#page-181-1) 0..1 Specifies the configuration parameters of the IPv4 (Internet

[TcpIpIpV6Config](#page-193-1) 0..1 Specifies the configuration parameters of the IPv6 (Internet

Protocol version 4) sub-module.

Protocol version 6) sub-module.

+subContainer

+subContainer

+subContainer

**Figure 10.10: TcpIpV4Config**

**[ECUC\_TcpIp\_00095] Definition of EcucParamConfContainerDef TcpIpIp**

182 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the IPv4 (Internet Protocol version 4)

<span id="page-181-1"></span>sub-module.

+subContainer

+subContainer

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

[TcpIpArpConfig](#page-183-2) 0..\* Specifies the configuration parameters of the ARP (Address

[TcpIpDhcpConfig](#page-187-1) 0..\* Specifies the configuration parameters of the DHCPv4.

[TcpIpIcmpConfig](#page-188-2) 0..1 Specifies the configuration parameters of the ICMP (Internet

[TcpIpIpFragmentationConfig](#page-190-1) 0..\* Specifies the configuration parameters of IPv4 packet

[TcpIpAutoIpConfig](#page-186-1) 0..\* Specifies the configuration parameters of the Auto-IP (automatic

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

min = 0 max = 65535

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.11: TcpIpArpConfig**

183 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

min = 0 max = 255

> min = 0 max = INF defaultValue = 1

This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

<span id="page-183-0"></span>**10.2.20 TcpIpArpConfig**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Processing** d

**Container Name** TcpIpArpConfig **Parent Container** [TcpIpIpV4Config](#page-181-1)

**Parameter Name** TcpIpArpDefensiveProcessing

**Parent Container** [TcpIpArpConfig](#page-183-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

c

**[ECUC\_TcpIp\_00023] Definition of EcucParamConfContainerDef TcpIpArpConfig**

**Description** Specifies the configuration parameters of the ARP (Address Resolution Protocol)

<span id="page-183-3"></span>**[ECUC\_TcpIp\_00326] Definition of EcucBooleanParamDef TcpIpArpDefensive**

**Description** If enabled the ARP shall only process ARP replies which are received in reaction to a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

184 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

specified in IETF RFC 826.

<span id="page-183-1"></span>previously transmitted ARP request as well as skipping updates to the ARP table based on received Gratuitous ARP packets. If disabled all ARP packets shall be processed as

<span id="page-183-2"></span>sub-module.

**Parameter Name Multiplicity ECUC ID**

[TcpIpArpDefensiveProcessing](#page-183-1) 0..1 [\[ECUC\\_TcpIp\\_00326\]](#page-183-3) [TcpIpArpNumGratuitousARPonStartup](#page-184-1) 1 [\[ECUC\\_TcpIp\\_00054\]](#page-184-3) [TcpIpArpPacketQueueEnabled](#page-184-2) 1 [\[ECUC\\_TcpIp\\_00170\]](#page-184-4) [TcpIpArpRequestTimeout](#page-184-0) 1 [\[ECUC\\_TcpIp\\_00218\]](#page-184-5) [TcpIpArpTableEntryTimeout](#page-185-1) 1 [\[ECUC\\_TcpIp\\_00053\]](#page-185-2) [TcpIpArpTableSizeMax](#page-185-0) 1 [\[ECUC\\_TcpIp\\_00052\]](#page-185-3)

<span id="page-184-3"></span>**[ECUC\_TcpIp\_00054] Definition of EcucIntegerParamDef TcpIpArpNumGratu-**

**Description** Specifies the number of gratuitous ARP replies which shall be sent on assignment of a

<span id="page-184-4"></span>**[ECUC\_TcpIp\_00170] Definition of EcucBooleanParamDef TcpIpArpPacket**

**Description** Enables (TRUE) or disables (FALSE) support of the ARP Packet Queue according to

**Pre-compile time** X All Variants

<span id="page-184-2"></span>IETF RFC 1122, section 2.3.2.2.

**Link time** –

**Post-build time** –

<span id="page-184-5"></span>**[ECUC\_TcpIp\_00218] Definition of EcucFloatParamDef TcpIpArpRequestTime-**

**Description** Specifies a timeout in seconds for the validity of ARP requests. After the transmission

no delay between ARP requests is enforced. 5

185 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-184-0"></span>of an ARP request the TcpIp shall skip the transmission of any further ARP requests to the same destination within a duration of TcpIpArpRequestTimeout seconds. (IETF RFC 1122, section 2.3.2.1) The value for this parameter shall be an integral multiple of TcpIpMainFunctionPeriod or 0. If this parameter set to 0 this features is disabled and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**itousARPonStartup** d

**Value Configuration Class**

**QueueEnabled** d

c

c

**out** d

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpArpConfig](#page-183-2)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpArpRequestTimeout

**Parent Container** [TcpIpArpConfig](#page-183-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpArpPacketQueueEnabled

**Parameter Name** TcpIpArpNumGratuitousARPonStartup

<span id="page-184-1"></span>new IP address.

**Parent Container** [TcpIpArpConfig](#page-183-2)

**Type** EcucIntegerParamDef

4

<span id="page-185-2"></span>**[ECUC\_TcpIp\_00053] Definition of EcucFloatParamDef TcpIpArpTableEntry**

<span id="page-185-3"></span>**[ECUC\_TcpIp\_00052] Definition of EcucIntegerParamDef TcpIpArpTableSizeMax**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

186 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Timeout in seconds after which an unused ARP entry is removed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-185-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-185-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Value Configuration Class**

c

c

d

c

**Timeout** d

**Range** [0 .. INF[ **Default value** 1 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpArpTableEntryTimeout

**Parent Container** [TcpIpArpConfig](#page-183-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpArpTableSizeMax **Parent Container** [TcpIpArpConfig](#page-183-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Description** Maximum number of entries in the ARP table.

**Type** EcucFloatParamDef

TcpIpAutoIpInitTimeout: EcucFloatParamDef

min = 0 max = INF

+parameter

**Figure 10.12: TcpIpAutoIpConfig**

**[ECUC\_TcpIp\_00028] Definition of EcucParamConfContainerDef TcpIpAutoIp**

**Description** Specifies the configuration parameters of the Auto-IP (automatic private IP addressing)

<span id="page-186-3"></span>**[ECUC\_TcpIp\_00074] Definition of EcucFloatParamDef TcpIpAutoIpInitTimeout** d

**Description** The time in seconds Auto-IP waits at startup, before beginning with ARP probing. This

187 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-186-2"></span>delay is used to give DHCP time to acquire a lease in case a DHCP server is present.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-186-0"></span>**10.2.21 TcpIpAutoIpConfig**

**Container Name** TcpIpAutoIpConfig **Parent Container** [TcpIpIpV4Config](#page-181-1)

**Parameter Name** TcpIpAutoIpInitTimeout **Parent Container** [TcpIpAutoIpConfig](#page-186-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-186-1"></span>sub-module.

**Parameter Name Multiplicity ECUC ID**

[TcpIpAutoIpInitTimeout](#page-186-2) 1 [\[ECUC\\_TcpIp\\_00074\]](#page-186-3)

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

TcpIpIcmpMsgHandlerName: EcucFunctionNameDef

+parameter

TcpIpDhcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-187-1"></span>This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

+subContainer

**Figure 10.13: TcpIpDhcpConfig**

**[ECUC\_TcpIp\_00167] Definition of EcucParamConfContainerDef TcpIpDhcpCon-**

TcpIpIcmpTtl: EcucIntegerParamDef

TcpIpIcmpMsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIcmpEchoReplyEnabled: EcucBooleanParamDef defaultValue = false

**Figure 10.14: TcpIpIcmpConfig**

188 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 1 max = 255

+subContainer

+parameter

+parameter

TcpIpIpV4Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Specifies the configuration parameters of the DHCPv4.

required for different IPv4 instances.

<span id="page-187-0"></span>**10.2.22 TcpIpDhcpConfig**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

TcpIpIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** TcpIpDhcpConfig **Parent Container** [TcpIpIpV4Config](#page-181-1)

**fig** d

c

specifies the configuration parameters for the ICMP message

<span id="page-188-0"></span>**10.2.23 TcpIpIcmpConfig**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Enabled** d

**Container Name** TcpIpIcmpConfig **Parent Container** [TcpIpIpV4Config](#page-181-1)

**fig** d

**[ECUC\_TcpIp\_00024] Definition of EcucParamConfContainerDef TcpIpIcmpCon-**

**Description** Specifies the configuration parameters of the ICMP (Internet Control Message

<span id="page-188-2"></span>Protocol) sub-module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpIcmpEchoReplyEnabled

reception.

**Parent Container** [TcpIpIcmpConfig](#page-188-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[TcpIpIcmpEchoReplyEnabled](#page-188-1) 1 [\[ECUC\\_TcpIp\\_00213\]](#page-188-3) [TcpIpIcmpTtl](#page-189-2) 1 [\[ECUC\\_TcpIp\\_00055\]](#page-189-3)

[TcpIpIcmpMsgHandler](#page-189-1) 0..1 This container is a subcontainer of TcpIpIcmpConfig and

<span id="page-188-1"></span>handler.

<span id="page-188-3"></span>**[ECUC\_TcpIp\_00213] Definition of EcucBooleanParamDef TcpIpIcmpEchoReply**

**Description** Enables or disables transmission of ICMP echo reply message in case of a ICMP echo

**Link time** –

**Post-build time** –

189 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-189-3"></span>**[ECUC\_TcpIp\_00055] Definition of EcucIntegerParamDef TcpIpIcmpTtl** d

<span id="page-189-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-189-1"></span>**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_TcpIp\_00056] Definition of EcucParamConfContainerDef TcpIpIcmpMsg**

**Description** This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration parameters for the ICMP message handler.

<span id="page-189-5"></span>**[ECUC\_TcpIp\_00057] Definition of EcucFunctionNameDef TcpIpIcmpMsgHan-**

**Description** This parameter defines the name of the ICMP message handler function <Up\_Icmp

<span id="page-189-4"></span>5

190 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

MsgHandler>.

[TcpIpIcmpMsgHandlerName](#page-189-4) 1 [\[ECUC\\_TcpIp\\_00057\]](#page-189-5)

**Description** Default Time-to-live value of outgoing ICMP packets.

**Parameter Name** TcpIpIcmpTtl **Parent Container** [TcpIpIcmpConfig](#page-188-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

**Handler** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**dlerName** d

c

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-189-0"></span>**10.2.24 TcpIpIcmpMsgHandler**

**Container Name** TcpIpIcmpMsgHandler **Parent Container** [TcpIpIcmpConfig](#page-188-2)

**Parameter Name** TcpIpIcmpMsgHandlerName **Parent Container** [TcpIpIcmpMsgHandler](#page-189-1)

VARIANT-POST-BUILD

TcpIpIpFragmentationRxEnabled: EcucBooleanParamDef defaultValue = false

> TcpIpIpNumFragments: EcucIntegerParamDef

TcpIpIpReassTimeout: EcucFloatParamDef

TcpIpIpNumReassDgrams: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 3 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-190-1"></span>This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

+parameter

**Figure 10.15: TcpIpIpFragmentationConfig**

**[ECUC\_TcpIp\_00108] Definition of EcucParamConfContainerDef TcpIpIpFrag-**

**Description** Specifies the configuration parameters of IPv4 packet fragmentation/reassembly.

191 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

required for different IPv4 instances.

+parameter

+parameter

+parameter

4

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** EcucFunctionNameDef

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-190-0"></span>**10.2.25 TcpIpIpFragmentationConfig**

**Container Name** TcpIpIpFragmentationConfig

**Parent Container** [TcpIpIpV4Config](#page-181-1)

**mentationConfig** d

**Configuration Parameters**

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Value Configuration Class**

c

**Included Parameters**

**No Included Containers**

**RxEnabled** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** TcpIpIpFragmentationRxEnabled **Parent Container** [TcpIpIpFragmentationConfig](#page-190-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIpNumFragments **Parent Container** [TcpIpIpFragmentationConfig](#page-190-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

[TcpIpIpFragmentationRxEnabled](#page-191-0) 1 [\[ECUC\\_TcpIp\\_00077\]](#page-191-1) [TcpIpIpNumFragments](#page-191-2) 0..1 [\[ECUC\\_TcpIp\\_00078\]](#page-191-3) [TcpIpIpNumReassDgrams](#page-192-0) 0..1 [\[ECUC\\_TcpIp\\_00080\]](#page-192-1) [TcpIpIpReassTimeout](#page-192-2) 0..1 [\[ECUC\\_TcpIp\\_00079\]](#page-192-3)

<span id="page-191-1"></span>**[ECUC\_TcpIp\_00077] Definition of EcucBooleanParamDef TcpIpIpFragmentation**

**Description** Enables (TRUE) or disables (FALSE) support for reassembling of incoming datagrams

**Link time** –

<span id="page-191-2"></span>**Post-build time** –

<span id="page-191-3"></span>**[ECUC\_TcpIp\_00078] Definition of EcucIntegerParamDef TcpIpIpNumFragments**

**Description** Specifies the maximum number of IP fragments per datagram. Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is TRUE.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

192 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X All Variants

<span id="page-191-0"></span>that are fragmented according to IETF RFC 815 (IP Datagram Reassembly Algorithms).

4

dependency: TcpIpIpFragmentationRxEnabled

<span id="page-192-1"></span>**[ECUC\_TcpIp\_00080] Definition of EcucIntegerParamDef TcpIpIpNumReass**

**Description** Specifies the maximum number of fragmented IP datagrams that can be reassembled

dependency: TcpIpIpFragmentationRxEnabled

<span id="page-192-3"></span>**[ECUC\_TcpIp\_00079] Definition of EcucFloatParamDef TcpIpIpReassTimeout** d

**Description** Specifies the timeout in [s] after which an incomplete datagram gets discarded. Note:

5

193 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 3 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpReassTimeout **Parent Container** [TcpIpIpFragmentationConfig](#page-190-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** [0 .. INF] **Default value** 60 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** TcpIpIpNumReassDgrams **Parent Container** [TcpIpIpFragmentationConfig](#page-190-1)

**Type** EcucIntegerParamDef

TRUE.

c

c

**Dgrams** d

**Post-build time** X VARIANT-POST-BUILD

<span id="page-192-0"></span>in parallel. Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-192-2"></span>this parameter is only relevant if TcpIpIpFragmentationRxEnabled is TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TcpIpIpV6ConfigExtHeaderFilterEntry: EcucIntegerParamDef

> min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

4

dependency: TcpIpIpFragmentationRxEnabled

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6ConfigExtHeaderFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.16: TcpIpV6Config**

**[ECUC\_TcpIp\_00168] Definition of EcucParamConfContainerDef TcpIpIp**

194 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the IPv6 (Internet Protocol version 6)

+subContainer

<span id="page-193-1"></span>sub-module.

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Value Configuration Class**

TcpIpIpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-193-0"></span>**10.2.26 TcpIpIpV6Config**

**Container Name** TcpIpIpV6Config **Parent Container** [TcpIpIpConfig](#page-180-2)

**V6Config** d

**Configuration Parameters**

**No Included Parameters**

c

**Scope / Dependency** scope: local

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

Control Message Protocol for IPv6) sub-module.

extension headers, i.e. frames containing IPv6 extension headers not listed here shall be silently dropped.

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

> TcpIpDhcpV6CnfDelayMax: EcucFloatParamDef min = 0 max = 100 defaultValue = 1 TcpIpDhcpV6CnfDelayMin: EcucFloatParamDef min = 0 max = 100 defaultValue = 0 TcpIpDhcpV6InfDelayMax: EcucFloatParamDef min = 0 max = 100 defaultValue = 1

TcpIpDhcpV6InfDelayMin: EcucFloatParamDef min = 0 max = 100 defaultValue = 0

+parameter

+parameter

+parameter

**Figure 10.17: TcpIpDhcpV6Config**

195 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpDhcpV6SolDelayMax: EcucFloatParamDef min = 0 max = 100 defaultValue = 1

TcpIpDhcpV6SolDelayMin: EcucFloatParamDef min = 0 max = 100 defaultValue = 0

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

[TcpIpDhcpV6Config](#page-195-1) 0..\* Specifies the configuration parameters of the DHCPv6.

[TcpIpIcmpV6Config](#page-198-1) 1 Specifies the configuration parameters of the ICMPv6 (Internet

[TcpIpIpV6ConfigExtHeaderFilter](#page-202-0) 0..\* This container describes the white list for the filtering of IPv6

[TcpIpIpV6FragmentationConfig](#page-203-1) 0..\* Specifies the configuration parameters of IPv6 packet

[TcpIpNdpConfig](#page-208-0) 0..\* Specifies the configuration parameters of the Neighbor

different IPv6 instances.

fragmentation/reassembly.

different IPv6 instances.

different IPv6 instances.

+parameter

+parameter

+parameter

Discovery Protocol for IPv6

<span id="page-195-0"></span>**10.2.27 TcpIpDhcpV6Config**

**Container Name** TcpIpDhcpV6Config **Parent Container** [TcpIpIpV6Config](#page-193-1)

**Parameter Name** TcpIpDhcpV6CnfDelayMax **Parent Container** [TcpIpDhcpV6Config](#page-195-1)

**Type** EcucFloatParamDef

**Description** Specifies the configuration parameters of the DHCPv6.

**Parameter Name Multiplicity ECUC ID**

required for different IPv6 instances.

[TcpIpDhcpV6CnfDelayMax](#page-195-2) 1 [\[ECUC\\_TcpIp\\_00116\]](#page-195-3) [TcpIpDhcpV6CnfDelayMin](#page-196-0) 1 [\[ECUC\\_TcpIp\\_00117\]](#page-196-1) [TcpIpDhcpV6InfDelayMax](#page-196-2) 1 [\[ECUC\\_TcpIp\\_00118\]](#page-196-3) [TcpIpDhcpV6InfDelayMin](#page-196-4) 1 [\[ECUC\\_TcpIp\\_00119\]](#page-196-5) [TcpIpDhcpV6SolDelayMax](#page-197-0) 1 [\[ECUC\\_TcpIp\\_00120\]](#page-197-1) [TcpIpDhcpV6SolDelayMin](#page-197-2) 1 [\[ECUC\\_TcpIp\\_00121\]](#page-197-3)

<span id="page-195-3"></span>**[ECUC\_TcpIp\_00116] Definition of EcucFloatParamDef TcpIpDhcpV6CnfDelay**

**Description** Maximum delay (s) before sending the first Confirm message. If this value is bigger

**Link time** –

**Post-build time** –

196 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**V6Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Max** d

**[ECUC\_TcpIp\_00110] Definition of EcucParamConfContainerDef TcpIpDhcp**

<span id="page-195-1"></span>This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

<span id="page-195-2"></span>than the previous minimum delay value a random delay will be chosen from the interval.

<span id="page-196-1"></span>**[ECUC\_TcpIp\_00117] Definition of EcucFloatParamDef TcpIpDhcpV6CnfDelay**

<span id="page-196-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-196-3"></span>**[ECUC\_TcpIp\_00118] Definition of EcucFloatParamDef TcpIpDhcpV6InfDelay**

**Description** Maximum delay (s) before sending the first Information Request message. If this value

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Minimum delay (s) before the first Information Request message will be sent.

<span id="page-196-5"></span>**[ECUC\_TcpIp\_00119] Definition of EcucFloatParamDef TcpIpDhcpV6InfDelayMin**

<span id="page-196-4"></span>5

197 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-196-2"></span>is bigger than the previous minimum delay value a random delay will be chosen from

**Description** Minimum delay (s) before the first Confirm message will be sent.

**Min** d

c

c

d

**Max** d

**Parameter Name** TcpIpDhcpV6CnfDelayMin **Parent Container** [TcpIpDhcpV6Config](#page-195-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** [0 .. 100]

**Parameter Name** TcpIpDhcpV6InfDelayMin **Parent Container** [TcpIpDhcpV6Config](#page-195-1)

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDhcpV6InfDelayMax **Parent Container** [TcpIpDhcpV6Config](#page-195-1)

**Type** EcucFloatParamDef

the interval.

4

<span id="page-197-1"></span>**[ECUC\_TcpIp\_00120] Definition of EcucFloatParamDef TcpIpDhcpV6SolDelay**

**Description** Maximum delay (s) before sending the first Solicit message. If this value is bigger than

**Pre-compile time** X All Variants

**Link time** –

<span id="page-197-2"></span>**Post-build time** –

**Description** Minimum delay (s) before the first Solicit message will be sent.

<span id="page-197-3"></span>**[ECUC\_TcpIp\_00121] Definition of EcucFloatParamDef TcpIpDhcpV6SolDelay**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

198 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-197-0"></span>the previous minimum delay value a random delay will be chosen from the interval.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** 0 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpDhcpV6SolDelayMin **Parent Container** [TcpIpDhcpV6Config](#page-195-1)

**Type** EcucFloatParamDef

**Scope / Dependency** scope: local

**Parameter Name** TcpIpDhcpV6SolDelayMax **Parent Container** [TcpIpDhcpV6Config](#page-195-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

c

c

c

**Min** d

**Max** d

TcpIpIcmpV6EchoReplyAvoidFragmentation: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIcmpV6MsgHandlerName: EcucFunctionNameDef

specifies the configuration parameters for the ICMPv6 message

+parameter

+parameter

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-198-0"></span>**10.2.28 TcpIpIcmpV6Config**

**Container Name** TcpIpIcmpV6Config **Parent Container** [TcpIpIpV6Config](#page-193-1)

**V6Config** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

TcpIpIcmpV6EchoReplyEnabled: EcucBooleanParamDef defaultValue = false

TcpIpIcmpV6MsgParameterProblemEnabled: EcucBooleanParamDef

TcpIpIcmpV6MsgDestinationUnreachableEnabled: EcucBooleanParamDef

defaultValue = true

min = 1 max = 255

+parameter

+parameter

+parameter

+parameter

+subContainer

TcpIpIcmpV6HopLimit: EcucIntegerParamDef

TcpIpIcmpV6MsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.18: TcpIpIcmpV6Config**

**[ECUC\_TcpIp\_00113] Definition of EcucParamConfContainerDef TcpIpIcmp**

**Description** Specifies the configuration parameters of the ICMPv6 (Internet Control Message

<span id="page-198-1"></span>Protocol for IPv6) sub-module.

[TcpIpIcmpV6EchoReplyAvoidFragmentation](#page-199-1) 1 [\[ECUC\\_TcpIp\\_00212\]](#page-199-2) [TcpIpIcmpV6EchoReplyEnabled](#page-199-0) 1 [\[ECUC\\_TcpIp\\_00149\]](#page-199-3) [TcpIpIcmpV6HopLimit](#page-199-4) 1 [\[ECUC\\_TcpIp\\_00152\]](#page-199-5) [TcpIpIcmpV6MsgDestinationUnreachableEnabled](#page-200-0) 1 [\[ECUC\\_TcpIp\\_00153\]](#page-200-1) [TcpIpIcmpV6MsgParameterProblemEnabled](#page-200-2) 1 [\[ECUC\\_TcpIp\\_00151\]](#page-200-3)

[TcpIpIcmpV6MsgHandler](#page-201-2) 0..1 This container is a subcontainer of TcpIpIcmpConfig and

handler.

199 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-199-2"></span>**[ECUC\_TcpIp\_00212] Definition of EcucBooleanParamDef TcpIpIcmpV6EchoRe-**

**Description** If enabled, the stack will respond only to incoming ICMPv6 Echo Requests (Pings) that

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-199-0"></span>dependency: TcpIpIcmpV6EchoReplyEnabled

<span id="page-199-3"></span>**[ECUC\_TcpIp\_00149] Definition of EcucBooleanParamDef TcpIpIcmpV6EchoRe-**

**Pre-compile time** X All Variants

**Description** If enabled, the stack will respond to incoming ICMPv6 Echo Requests (Pings).

**Link time** –

**Post-build time** –

<span id="page-199-5"></span>**[ECUC\_TcpIp\_00152] Definition of EcucIntegerParamDef TcpIpIcmpV6HopLimit**

<span id="page-199-4"></span>5

200 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-199-1"></span>fit the MTU of the respective interface, i.e. can be transmitted without IPv6 fragmentation. Only relevant if TcpIpIcmpV6EchoReplyEnabled is enabled.

**Parameter Name** TcpIpIcmpV6EchoReplyAvoidFragmentation

c

c

c

d

**plyEnabled** d

**plyAvoidFragmentation** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIcmpV6Config](#page-198-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIcmpV6EchoReplyEnabled

**Parent Container** [TcpIpIcmpV6Config](#page-198-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIcmpV6HopLimit **Parent Container** [TcpIpIcmpV6Config](#page-198-1)

**Multiplicity** 1

**Description** Default Hop-Limit value of outgoing ICMPv6 packets.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

<span id="page-200-1"></span>**[ECUC\_TcpIp\_00153] Definition of EcucBooleanParamDef TcpIpIcmpV6MsgDes-**

<span id="page-200-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-200-3"></span>**[ECUC\_TcpIp\_00151] Definition of EcucBooleanParamDef TcpIpIcmpV6MsgPa-**

**Description** If enabled an ICMPv6 parameter problem message will be sent if a received packet has

**Pre-compile time** X All Variants

[RFC8200 4. IPv6 Extension Headers]

**Link time** –

**Post-build time** –

201 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-200-2"></span>been dropped due to unknown options or headers that are found in the packet.

**Parameter Name** TcpIpIcmpV6MsgDestinationUnreachableEnabled

**Parameter Name** TcpIpIcmpV6MsgParameterProblemEnabled

**Description** Dis/Enables transmission of Destination Unreachable Messages

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**tinationUnreachableEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**rameterProblemEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [TcpIpIcmpV6Config](#page-198-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Parent Container** [TcpIpIcmpV6Config](#page-198-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

c

<span id="page-201-0"></span>**10.2.29 TcpIpIcmpV6MsgHandler**

<span id="page-201-2"></span>**Container Name** TcpIpIcmpV6MsgHandler **Parent Container** [TcpIpIcmpV6Config](#page-198-1)

**Parameter Name** TcpIpIcmpV6MsgHandlerName **Parent Container** [TcpIpIcmpV6MsgHandler](#page-201-2)

**Type** EcucFunctionNameDef

<span id="page-201-4"></span>MsgHandler>.

**V6MsgHandler** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**V6ConfigExtHeaderFilter** d

**Scope / Dependency** scope: local

<span id="page-201-1"></span>**10.2.30 TcpIpIpV6ConfigExtHeaderFilter**

**Value Configuration Class**

**dlerName** d

c

c

**[ECUC\_TcpIp\_00154] Definition of EcucParamConfContainerDef TcpIpIcmp**

**Description** This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration parameters for the ICMPv6 message handler.

<span id="page-201-5"></span>**[ECUC\_TcpIp\_00156] Definition of EcucFunctionNameDef TcpIpIcmpV6MsgHan-**

**Description** This parameter defines the name of the ICMP message handler function <Up\_Icmp

**Post-build time** –

<span id="page-201-3"></span>**[ECUC\_TcpIp\_00198] Definition of EcucParamConfContainerDef TcpIpIp**

202 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[TcpIpIcmpV6MsgHandlerName](#page-201-4) 1 [\[ECUC\\_TcpIp\\_00156\]](#page-201-5)

**Container Name** TcpIpIpV6ConfigExtHeaderFilter

**Parameter Name** TcpIpIpV6ConfigExtHeaderFilterEntry **Parent Container** [TcpIpIpV6ConfigExtHeaderFilter](#page-202-0)

**Description** IPv6 Extension Header type allowed by this filter.

**Description** This container describes the white list for the filtering of IPv6 extension headers, i.e.

<span id="page-202-2"></span>**[ECUC\_TcpIp\_00199] Definition of EcucIntegerParamDef TcpIpIpV6ConfigExt**

<span id="page-202-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

203 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

[TcpIpIpV6ConfigExtHeaderFilterEntry](#page-202-1) 1..\* [\[ECUC\\_TcpIp\\_00199\]](#page-202-2)

<span id="page-202-0"></span>frames containing IPv6 extension headers not listed here shall be silently dropped.

**Parent Container** [TcpIpIpV6Config](#page-193-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**HeaderFilterEntry** d

**Value Configuration Class**

**Multiplicity** 1..\*

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

c

c

TcpIpIpV6ReassemblyTimeout: EcucFloatParamDef min = 0.001 max = 100 defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6ReassemblySegmentCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferSize: EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferCount: EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferSize: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 255

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 1 max = 255 defaultValue = 5 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 1000 defaultValue = 2 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

**Figure 10.19: TcpIpIpV6FragmentationConfig**

**[ECUC\_TcpIp\_00114] Definition of EcucParamConfContainerDef TcpIpIp**

**Description** Specifies the configuration parameters of IPv6 packet fragmentation/reassembly.

204 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

required for different IPv6 instances.

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-203-1"></span>This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-203-0"></span>**10.2.31 TcpIpIpV6FragmentationConfig**

**Container Name** TcpIpIpV6FragmentationConfig

**Parent Container** [TcpIpIpV6Config](#page-193-1)

**V6FragmentationConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**BufferCount** d

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**BufferSize** d

c

**Range** 0 .. 255 **Default value** 255 **Post-Build Variant Value** false

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpV6ReassemblyBufferSize **Parent Container** [TcpIpIpV6FragmentationConfig](#page-203-1)

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** TcpIpIpV6ReassemblyBufferCount **Parent Container** [TcpIpIpV6FragmentationConfig](#page-203-1)

[TcpIpIpV6ReassemblyBufferCount](#page-204-0) 1 [\[ECUC\\_TcpIp\\_00157\]](#page-204-1) [TcpIpIpV6ReassemblyBufferSize](#page-204-2) 0..1 [\[ECUC\\_TcpIp\\_00158\]](#page-204-3) [TcpIpIpV6ReassemblySegmentCount](#page-205-0) 0..1 [\[ECUC\\_TcpIp\\_00160\]](#page-205-1) [TcpIpIpV6ReassemblyTimeout](#page-206-0) 0..1 [\[ECUC\\_TcpIp\\_00159\]](#page-206-1) [TcpIpIpV6TxFragmentBufferCount](#page-206-2) 1 [\[ECUC\\_TcpIp\\_00161\]](#page-206-3) [TcpIpIpV6TxFragmentBufferSize](#page-207-1) 0..1 [\[ECUC\\_TcpIp\\_00162\]](#page-207-2)

<span id="page-204-1"></span>**[ECUC\_TcpIp\_00157] Definition of EcucIntegerParamDef TcpIpIpV6Reassembly**

**Description** Number of buffers that can be used for fragment reassembly. In case of a reassembly

A value of 0 disables fragment reassembly.

MTU (i.e., down to 1280 octets)."

**Link time** –

**Post-build time** –

<span id="page-204-3"></span>**[ECUC\_TcpIp\_00158] Definition of EcucIntegerParamDef TcpIpIpV6Reassembly**

**Description** [RFC8200 5. Packet Size Issues] "A node must be able to accept a fragmented packet

<span id="page-204-2"></span>5

205 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

MTU (i.e., down to 1280 octets)."

that, after reassembly, is as large as 1500 octets. A node is permitted to accept fragmented packets that reassemble to more than 1500 octets."the measured path

specified "Fragment Reassembly Timeout" has been exceeded.

**Pre-compile time** X All Variants

<span id="page-204-0"></span>error or if not all fragments are received in time this buffer will be blocked until the

[RFC8200 5. Packet Size Issues] "In order to send a packet larger than a path's MTU, a node may use the IPv6 Fragment header to fragment the packet at the source and have it reassembled at the destination(s). However, the use of such fragmentation is discouraged in any application that is able to adjust its packets to fit the measured path

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-205-1"></span>**[ECUC\_TcpIp\_00160] Definition of EcucIntegerParamDef TcpIpIpV6Reassembly**

**Description** Specifies the maximum number of consecutive data segments that can be managed in

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

206 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-205-0"></span>each reassembly buffer. If all fragments are received in order, only one segment will be

To deal with fragments received out of order this value should be configured bigger

**Multiplicity** 0..1

**Default value** 1500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SegmentCount** d

c

**Type** EcucIntegerParamDef

**Range** 1500 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 1 .. 255 **Default value** 5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpV6ReassemblySegmentCount **Parent Container** [TcpIpIpV6FragmentationConfig](#page-203-1)

needed.

than 1.

<span id="page-206-1"></span>**[ECUC\_TcpIp\_00159] Definition of EcucFloatParamDef TcpIpIpV6Reassembly**

<span id="page-206-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-206-3"></span>**[ECUC\_TcpIp\_00161] Definition of EcucIntegerParamDef TcpIpIpV6TxFragment**

**Description** These buffers will be used if the IpV6 receives packets from the upper layer that do not fit into the MTU and thus must be fragmented. A value of 0 disables tx fragmentation.

**Pre-compile time** X All Variants

split-up the packet into fragments. see "Enable Fragment Reassembly"

**Link time** –

**Post-build time** –

207 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-206-2"></span>If the upper layer transmits packets that do not fit into the link or path MTU, the IpV6 will

**Timeout** d

**Parameter Name** TcpIpIpV6ReassemblyTimeout **Parent Container** [TcpIpIpV6FragmentationConfig](#page-203-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 100]

**Multiplicity** 0..1

**Default value** 60 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 1000 **Default value** 2 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpV6TxFragmentBufferCount **Parent Container** [TcpIpIpV6FragmentationConfig](#page-203-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**BufferCount** d

c

c

**Description** [RFC8200 4.5 Fragment Header] Default: 60 seconds

<span id="page-207-2"></span>**[ECUC\_TcpIp\_00162] Definition of EcucIntegerParamDef TcpIpIpV6TxFragment**

<span id="page-207-1"></span>**Pre-compile time** X All Variants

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

**Figure 10.20: TcpIpNdpConfig**

**[ECUC\_TcpIp\_00112] Definition of EcucParamConfContainerDef TcpIpNdpCon-**

208 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

**BufferSize** d

**Multiplicity** 0..1

**Default value** 1500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

<span id="page-207-0"></span>**10.2.32 TcpIpNdpConfig**

**fig** d

**Value Configuration Class**

c

**Parameter Name** TcpIpIpV6TxFragmentBufferSize **Parent Container** [TcpIpIpV6FragmentationConfig](#page-203-1) **Description** Size of each fragment tx buffer in bytes

**Type** EcucIntegerParamDef

**Range** 1500 .. 65535

**Scope / Dependency** scope: local

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** TcpIpNdpConfig **Parent Container** [TcpIpIpV6Config](#page-193-1)

**Configuration Parameters**

**No Included Parameters**

[TcpIpNdpPrefixRouterDiscovery](#page-218-1)

**Included Containers**

[Config](#page-218-1)

c

**Description** Specifies the configuration parameters of the Neighbor Discovery Protocol for IPv6

required for different IPv6 instances.

[TcpIpNdpArNudConfig](#page-210-1) 0..1 Specifies the configuration parameters for NDP Address

[TcpIpNdpSlaacConfig](#page-226-1) 0..1 Specifies the configuration parameters for StateLess Address

209 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Container Name Multiplicity Scope / Dependency**

<span id="page-208-0"></span>This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are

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

+parameter

min = 0 max = 255 defaultValue = 3

min = 0 max = 60 defaultValue = 5

min = 0 max = 100 defaultValue = 5

min = 0 max = 100 defaultValue = 15

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.21: TcpIpNdpArNudConfig**

210 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

defaultValue = true

defaultValue = true

defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpNdpArNudConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-210-0"></span>**10.2.33 TcpIpNdpArNudConfig**

**Container Name** TcpIpNdpArNudConfig **Parent Container** [TcpIpNdpConfig](#page-208-0)

**Parameter Name** TcpIpNdpDefaultReachableTime

confirmation."

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** [0 .. 120] **Default value** 30 **Post-Build Variant Value** false

**NudConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ableTime** d

c

**[ECUC\_TcpIp\_00123] Definition of EcucParamConfContainerDef TcpIpNdpAr**

**Description** Specifies the configuration parameters for NDP Address Resolution and Neighbor

<span id="page-210-3"></span>**[ECUC\_TcpIp\_00130] Definition of EcucFloatParamDef TcpIpNdpDefaultReach-**

**Description** Configuration of the ReachableTime (s) specified in [RFC4861 6.3.2. Host Variables].

Default: REACHABLE\_TIME = 30 seconds

5

211 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

reconfigured based on received Router Advertisements.

<span id="page-210-2"></span>"The time a neighbor is considered reachable after receiving a reachability

If "TcpIpNdpDynamicReachableTimeEnabled" is checked, this value may be

<span id="page-210-1"></span>Unreachability Detection.

**Parameter Name Multiplicity ECUC ID**

[TcpIpNdpDefaultReachableTime](#page-210-2) 1 [\[ECUC\\_TcpIp\\_00130\]](#page-210-3) [TcpIpNdpDefaultRetransTimer](#page-211-1) 1 [\[ECUC\\_TcpIp\\_00165\]](#page-211-2) [TcpIpNdpDefensiveProcessing](#page-211-0) 1 [\[ECUC\\_TcpIp\\_00201\]](#page-211-3) [TcpIpNdpDelayFirstProbeTime](#page-212-2) 1 [\[ECUC\\_TcpIp\\_00133\]](#page-212-3) [TcpIpNdpMaxNeighborCacheSize](#page-212-0) 1 [\[ECUC\\_TcpIp\\_00129\]](#page-212-1) [TcpIpNdpMaxRandomFactor](#page-213-0) 1 [\[ECUC\\_TcpIp\\_00135\]](#page-213-1) [TcpIpNdpMinRandomFactor](#page-213-2) 1 [\[ECUC\\_TcpIp\\_00134\]](#page-213-3) [TcpIpNdpNeighborUnreachabilityDetectionEnabled](#page-214-0) 1 [\[ECUC\\_TcpIp\\_00136\]](#page-214-1) [TcpIpNdpNumMulticastSolicitations](#page-214-2) 1 [\[ECUC\\_TcpIp\\_00132\]](#page-214-3) [TcpIpNdpNumUnicastSolicitations](#page-215-1) 1 [\[ECUC\\_TcpIp\\_00131\]](#page-215-2) [TcpIpNdpPacketQueueEnabled](#page-215-0) 1 [\[ECUC\\_TcpIp\\_00171\]](#page-215-3) [TcpIpNdpRandomReachableTimeEnabled](#page-216-0) 1 [\[ECUC\\_TcpIp\\_00137\]](#page-216-1)

4

<span id="page-211-2"></span>**[ECUC\_TcpIp\_00165] Definition of EcucFloatParamDef TcpIpNdpDefaultRetrans**

**Description** Configures the default value (s) for the RetransTimer variable specified in [RFC4861

based on received Router Advertisements. Default: RETRANS\_TIMER = 1 second

**Link time** –

**Post-build time** –

<span id="page-211-3"></span>**[ECUC\_TcpIp\_00201] Definition of EcucBooleanParamDef TcpIpNdpDefensive**

**Description** If enabled the NDP shall only process Neighbor Advertisements which are received in

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

212 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[RFC4861 7.2.5. Receipt of Neighbor Advertisements]

**Pre-compile time** X All Variants

"The time between retransmissions of Neighbor Solicitation messages to a neighbor when resolving the address or when probing the reachability of a neighbor."

If "TcpIpNdpDynamicRetransTimeEnabled" is checked, this value may be reconfigured

<span id="page-211-0"></span>reaction to a previously transmitted Neighbor Solicitation as well as skipping updates to the Neighbor Cache based on received Neighbor Solicitations. If disabled all Neighbor Advertisements and Solicitations shall be processed as specified in RFC4861.

<span id="page-211-1"></span>6.3.2. Host Variables].

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**Timer** d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Processing** d

**Range** [0 .. 60] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpDefensiveProcessing

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Type** EcucFloatParamDef

**Parameter Name** TcpIpNdpDefaultRetransTimer **Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Pre-compile time** X All Variants

4

<span id="page-212-3"></span>**[ECUC\_TcpIp\_00133] Definition of EcucFloatParamDef TcpIpNdpDelayFirst**

Default: DELAY\_FIRST\_PROBE\_TIME = 5 seconds

**Pre-compile time** X All Variants

**Post-build time** –

<span id="page-212-2"></span>[RFC4861 7.3.3. Node Behavior]

**Link time** –

**Post-build time** –

<span id="page-212-1"></span>**[ECUC\_TcpIp\_00129] Definition of EcucIntegerParamDef TcpIpNdpMaxNeighbor**

<span id="page-212-0"></span>[RFC4861 5.1. Conceptual Data Structures]

**Link time** –

**Post-build time** –

213 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpDelayFirstProbeTime

**Description** Delay before sending the first NUD probe in (s).

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 60] **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpMaxNeighborCacheSize

**Description** Maximum number of entries in the neighbor cache.

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 254 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**CacheSize** d

**ProbeTime** d

<span id="page-213-1"></span>**[ECUC\_TcpIp\_00135] Definition of EcucIntegerParamDef TcpIpNdpMaxRandom**

<span id="page-213-0"></span>[RFC4861 10. Protocol Constants]

**Link time** –

**Post-build time** –

<span id="page-213-2"></span>[RFC4861 10. Protocol Constants]

Default: 5 (MIN\_RANDOM\_FACTOR = 0.5)

**Link time** –

**Post-build time** –

214 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-213-3"></span>**[ECUC\_TcpIp\_00134] Definition of EcucIntegerParamDef TcpIpNdpMinRandom**

Default: 15 (MAX\_RANDOM\_FACTOR = 1.5)

**Pre-compile time** X All Variants

**Factor** d

c

c

**Factor** d

**Parameter Name** TcpIpNdpMaxRandomFactor **Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** 15 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpMinRandomFactor **Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucIntegerParamDef

**Description** Minimum random factor used for randomization

**Description** Maximum random factor used for randomization

<span id="page-214-1"></span>**[ECUC\_TcpIp\_00136] Definition of EcucBooleanParamDef TcpIpNdpNeighbor**

**Description** Neighbor Unreachability Detection is used to remove unused entries from the neighbor

**Link time** –

**Post-build time** –

<span id="page-214-3"></span>**[ECUC\_TcpIp\_00132] Definition of EcucIntegerParamDef TcpIpNdpNumMulticast**

**Description** Maximum number of multicast solicitations that will be sent when performing address

[RFC4861 7.2.2. Sending Neighbor Solicitations] Default: MAX\_MULTICAST\_SOLICIT = 3

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

215 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-214-0"></span>cache. This feature is a basic feature of NDP and should be turned on.

**Parameter Name** TcpIpNdpNeighborUnreachabilityDetectionEnabled

**UnreachabilityDetectionEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Solicitations** d

c

c

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpNumMulticastSolicitations

<span id="page-214-2"></span>resolution.

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-215-2"></span>**[ECUC\_TcpIp\_00131] Definition of EcucIntegerParamDef TcpIpNdpNumUnicast**

**Description** Maximum number of unicast solicitations that will be sent when performig Neighbor

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-215-3"></span>**[ECUC\_TcpIp\_00171] Definition of EcucBooleanParamDef TcpIpNdpPacket**

**Description** Enables (TRUE) or disables (FALSE) support of a NDP Packet Queue according to

**Link time** –

**Post-build time** –

216 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-215-0"></span>IETF RFC 4861, section 7.2.2.

<span id="page-215-1"></span>Unreachability Detection. [RFC4861 7.3.3. Node Behavior] Default: MAX\_UNICAST\_SOLICIT = 3

**Solicitations** d

**Parameter Name** TcpIpNdpNumUnicastSolicitations

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**QueueEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpPacketQueueEnabled

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucBooleanParamDef

<span id="page-216-1"></span>**[ECUC\_TcpIp\_00137] Definition of EcucBooleanParamDef TcpIpNdpRandom**

**Description** If enabled the value of ReachableTime will be multiplied with a random value between

nodes from transmitting at exactly the same time [RFC4861 6.3.2. Host Variables / ReachableTime]

**Link time** –

**Post-build time** –

217 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-216-0"></span>MIN\_RANDOM\_FACTOR and MAX\_RANDOM\_FACTOR in order to prevent multiple

**ReachableTimeEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Parameter Name** TcpIpNdpRandomReachableTimeEnabled

**Parent Container** [TcpIpNdpArNudConfig](#page-210-1)

**Type** EcucBooleanParamDef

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

218 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

+subContainer

+parameter

+parameter

+parameter

defaultValue = 5 TcpIpNdpPrefixListSize:

+parameter

TcpIpNdpDefaultRouterListSize: defaultValue = 5

+parameter

TcpIpNdpRtrSolicitationInterval: defaultValue = 1

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 254

min = 2 max = 254 defaultValue = 2

+parameter

+parameter

+parameter

min = 0 max = 255 defaultValue = 3

min = 0.001 max = 60 defaultValue = 4

TcpIpNdpPrefixRouterDiscoveryConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R24-11

EcucIntegerParamDef

TcpIpNdpRndRtrSolicitationDelayEnabled: EcucBooleanParamDef

TcpIpNdpMaxRtrSolicitationDelay: EcucFloatParamDef

TcpIpNdpDynamicRetransTimeEnabled: EcucBooleanParamDef defaultValue = true

TcpIpNdpDynamicHopLimitEnabled: EcucBooleanParamDef

TcpIpNdpPrefixListEntryPrefixLength: EcucIntegerParamDef

TcpIpNdpPrefixListEntryPrefixAddress: EcucStringParamDef

min = 0 max = 128

defaultValue = true

min = 1 max = 254

defaultValue = true

min = 0.001 max = 60

<span id="page-218-0"></span>**10.2.34 TcpIpNdpPrefixRouterDiscoveryConfig**

<span id="page-218-1"></span>**Container Name** TcpIpNdpPrefixRouterDiscoveryConfig

**RouterDiscoveryConfig** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**RouterListSize** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 254 **Default value** 2 **Post-Build Variant Value** false

c

**Parent Container** [TcpIpNdpConfig](#page-208-0)

**[ECUC\_TcpIp\_00124] Definition of EcucParamConfContainerDef TcpIpNdpPrefix**

**Description** Specifies the configuration parameters for NDP Prefix and Router Discovery.

[TcpIpNdpDefaultRouterListSize](#page-218-2) 1 [\[ECUC\\_TcpIp\\_00139\]](#page-218-3) [TcpIpNdpDestinationCacheSize](#page-219-0) 1 [\[ECUC\\_TcpIp\\_00138\]](#page-219-1) [TcpIpNdpDynamicHopLimitEnabled](#page-219-2) 1 [\[ECUC\\_TcpIp\\_00147\]](#page-219-3) [TcpIpNdpDynamicMtuEnabled](#page-220-0) 1 [\[ECUC\\_TcpIp\\_00148\]](#page-220-1) [TcpIpNdpDynamicReachableTimeEnabled](#page-220-2) 1 [\[ECUC\\_TcpIp\\_00146\]](#page-220-3) [TcpIpNdpDynamicRetransTimeEnabled](#page-221-0) 1 [\[ECUC\\_TcpIp\\_00145\]](#page-221-1) [TcpIpNdpMaxRtrSolicitationDelay](#page-221-2) 1 [\[ECUC\\_TcpIp\\_00143\]](#page-221-3) [TcpIpNdpMaxRtrSolicitations](#page-222-0) 1 [\[ECUC\\_TcpIp\\_00142\]](#page-222-1) [TcpIpNdpPrefixListSize](#page-222-2) 1 [\[ECUC\\_TcpIp\\_00140\]](#page-222-3) [TcpIpNdpRndRtrSolicitationDelayEnabled](#page-223-1) 1 [\[ECUC\\_TcpIp\\_00141\]](#page-223-2) [TcpIpNdpRtrSolicitationInterval](#page-223-3) 1 [\[ECUC\\_TcpIp\\_00144\]](#page-223-4)

[TcpIpNdpPrefixList](#page-224-1) 0..1 Specifies a list of prefixes to be treated as "on-link" according to

<span id="page-218-3"></span>**[ECUC\_TcpIp\_00139] Definition of EcucIntegerParamDef TcpIpNdpDefault**

[RFC4861 5.1. Conceptual Data Structures]

**Link time** –

**Post-build time** –

5

219 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-218-2"></span>IETF RFC 4861 Section 5.1.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpNdpDefaultRouterListSize **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1) **Description** Maximum number of default router entries.

**Type** EcucIntegerParamDef

<span id="page-219-0"></span>4

<span id="page-219-1"></span>**[ECUC\_TcpIp\_00138] Definition of EcucIntegerParamDef TcpIpNdpDestination**

[RFC4861 5.1. Conceptual Data Structures]

**Link time** –

**Post-build time** –

**Description** If enabled the default hop limit may be reconfigured based on received Router

**Link time** –

**Post-build time** –

220 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-219-3"></span>**[ECUC\_TcpIp\_00147] Definition of EcucBooleanParamDef TcpIpNdpDynamic**

[RFC4861 6.3.4. Processing Received Router Advertisements]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**HopLimitEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 1 .. 254 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpDestinationCacheSize **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

**Parameter Name** TcpIpNdpDynamicHopLimitEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

**Type** EcucBooleanParamDef

<span id="page-219-2"></span>Advertisements.

**Type** EcucIntegerParamDef

**Description** Maximum number of entries in the destination cache.

c

c

c

**CacheSize** d

<span id="page-220-1"></span>**[ECUC\_TcpIp\_00148] Definition of EcucBooleanParamDef TcpIpNdpDynamicMtu**

**Pre-compile time** X All Variants

**Description** Allow dynamic reconfiguration of link MTU via Router Advertisements.

**Link time** –

**Post-build time** –

<span id="page-220-3"></span>**[ECUC\_TcpIp\_00146] Definition of EcucBooleanParamDef TcpIpNdpDynamic**

**Description** If enabled the default Reachable Time value may be reconfigured based on received

**Link time** –

**Post-build time** –

221 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[RFC4861 6.3.4. Processing Received Router Advertisements]

**Pre-compile time** X All Variants

<span id="page-220-0"></span>[RFC4861 4.6.4. MTU]

**Enabled** d

c

c

**Parameter Name** TcpIpNdpDynamicMtuEnabled

**Type** EcucBooleanParamDef

**Multiplicity** 1

**ReachableTimeEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

**Parameter Name** TcpIpNdpDynamicReachableTimeEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

<span id="page-220-2"></span>Router Advertisements.

Default: Enabled

<span id="page-221-1"></span>**[ECUC\_TcpIp\_00145] Definition of EcucBooleanParamDef TcpIpNdpDynamicRe-**

**Description** If enabled the default Retransmit Timer value may be reconfigured based on received

[RFC4861 6.3.4. Processing Received Router Advertisements]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Maximum delay before the first Router Solicitation will be sent after interface

**Link time** –

**Post-build time** –

222 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[RFC4861 6.3.7. Sending Router Solicitations]

Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

**Pre-compile time** X All Variants

<span id="page-221-2"></span>initialization in (s).

<span id="page-221-3"></span>**[ECUC\_TcpIp\_00143] Definition of EcucFloatParamDef TcpIpNdpMaxRtrSolicita-**

<span id="page-221-0"></span>Router Advertisements.

Default: Enabled

**Parameter Name** TcpIpNdpDynamicRetransTimeEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

**transTimeEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucFloatParamDef **Range** [0.001 .. 60]

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**tionDelay** d

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpMaxRtrSolicitationDelay **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

<span id="page-222-1"></span>**[ECUC\_TcpIp\_00142] Definition of EcucIntegerParamDef TcpIpNdpMaxRtrSolic-**

<span id="page-222-0"></span>0 = No Router Solicitations will be sent. This has no impact on handling Router

**Description** Maximum number of Router Solicitations that will be sent before the first Router Advertisement has been received.

[RFC4861 6.3.7. Sending Router Solicitations]

**Link time** –

**Post-build time** –

<span id="page-222-3"></span>**[ECUC\_TcpIp\_00140] Definition of EcucIntegerParamDef TcpIpNdpPrefixListSize**

<span id="page-222-2"></span>[RFC4861 5.1. Conceptual Data Structures]

**Link time** –

**Post-build time** –

223 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

Default: MAX\_RTR\_SOLICITATIONS = 3 transmissions

**Pre-compile time** X All Variants

**itations** d

**Parameter Name** TcpIpNdpMaxRtrSolicitations

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 254 **Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpPrefixListSize

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

**Description** Maximum number of entries in the on-link prefix list.

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

Advertisements.

<span id="page-223-2"></span>**[ECUC\_TcpIp\_00141] Definition of EcucBooleanParamDef TcpIpNdpRndRtrSo-**

**Description** If enabled the first router solicitation will be delayed randomly from [0...MAX\_RTR\_

**Link time** –

**Post-build time** –

<span id="page-223-4"></span>**[ECUC\_TcpIp\_00144] Definition of EcucFloatParamDef TcpIpNdpRtrSolicitation**

<span id="page-223-3"></span>[RFC4861 6.3.7. Sending Router Solicitations]

**Link time** –

**Post-build time** –

**[ECUC\_TcpIp\_00205] Definition of EcucParamConfContainerDef TcpIpNdpPrefix**

224 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Default: RTR\_SOLICITATION\_INTERVAL = 4 seconds

**Pre-compile time** X All Variants

MAX\_RTR\_SOLICITATION\_DELAY milliseconds. [RFC4861 6.3.7. Sending Router Solicitations]

**Pre-compile time** X All Variants

<span id="page-223-1"></span>SOLICITATION\_DELAY]. Otherwise the first router solicitation will be sent after exactly

**licitationDelayEnabled** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 4 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-223-0"></span>**10.2.35 TcpIpNdpPrefixList**

**Value Configuration Class**

**Type** EcucFloatParamDef **Range** [0.001 .. 60]

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**List** d

**Interval** d

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpRtrSolicitationInterval **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

**Parameter Name** TcpIpNdpRndRtrSolicitationDelayEnabled **Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

Default: Enabled

**Description** Interval between consecutive Router Solicitations in (s).

**Container Name** TcpIpNdpPrefixList

<span id="page-224-0"></span>**10.2.36 TcpIpNdpPrefixListEntry**

<span id="page-224-2"></span>**Container Name** TcpIpNdpPrefixListEntry **Parent Container** [TcpIpNdpPrefixList](#page-224-1)

**Description** Single entry in the prefix list.

**Parameter Name** TcpIpNdpPrefixListEntryPrefixAddress

**Parent Container** [TcpIpNdpPrefixListEntry](#page-224-2)

**Type** EcucStringParamDef

**Parameter Name Multiplicity ECUC ID**

[TcpIpNdpPrefixListEntryPrefixAddress](#page-224-3) 1 [\[ECUC\\_TcpIp\\_00208\]](#page-224-4) [TcpIpNdpPrefixListEntryPrefixLength](#page-225-0) 1 [\[ECUC\\_TcpIp\\_00207\]](#page-225-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ListEntry** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**tryPrefixAddress** d

**Multiplicity** 1

**Default value** –

c

c

**Parent Container** [TcpIpNdpPrefixRouterDiscoveryConfig](#page-218-1)

<span id="page-224-1"></span>Section 5.1.

**Container Name Multiplicity Scope / Dependency** [TcpIpNdpPrefixListEntry](#page-224-2) 1..\* Single entry in the prefix list.

**Description** Specifies a list of prefixes to be treated as "on-link" according to IETF RFC 4861

**[ECUC\_TcpIp\_00206] Definition of EcucParamConfContainerDef TcpIpNdpPrefix**

<span id="page-224-4"></span>**[ECUC\_TcpIp\_00208] Definition of EcucStringParamDef TcpIpNdpPrefixListEn-**

<span id="page-224-3"></span>5

225 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The prefix of an IP address. This prefix can be used for on-link determination.

4

<span id="page-225-1"></span>**[ECUC\_TcpIp\_00207] Definition of EcucIntegerParamDef TcpIpNdpPrefixListEn-**

**Pre-compile time** X All Variants

TcpIpNdpSlaacDadRetransmissionDelay: EcucFloatParamDef

TcpIpNdpSlaacOptimisticDadEnabled: EcucBooleanParamDef defaultValue = false

TcpIpNdpSlaacDelayEnabled: EcucBooleanParamDef defaultValue = false

TcpIpNdpSlaacDadNumberOfTransmissions: EcucIntegerParamDef

min = 0 max = 10 defaultValue = 1

min = 0 max = 254 defaultValue = 1

**Link time** –

**Post-build time** –

+parameter

+parameter

+parameter

+parameter

**Figure 10.23: TcpIpNdpSlaacConfig**

226 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Link time** –

<span id="page-225-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpPrefixListEntryPrefixLength

TcpIpNdpSlaacConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** The number of leading bits in the Prefix that are valid.

**Parent Container** [TcpIpNdpPrefixListEntry](#page-224-2)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**tryPrefixLength** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 128 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

<span id="page-226-0"></span>**10.2.37 TcpIpNdpSlaacConfig**

<span id="page-226-1"></span>**Container Name** TcpIpNdpSlaacConfig **Parent Container** [TcpIpNdpConfig](#page-208-0)

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**NumberOfTransmissions** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**[ECUC\_TcpIp\_00122] Definition of EcucParamConfContainerDef TcpIpNdpSlaac**

**Description** Specifies the configuration parameters for StateLess Address AutoConfiguration.

<span id="page-226-3"></span>**[ECUC\_TcpIp\_00128] Definition of EcucIntegerParamDef TcpIpNdpSlaacDad**

<span id="page-226-2"></span>autoconfigurated address to PREFERRED (usable) state.

**Pre-compile time** X All Variants

**Description** Number of Neighbor Solicitations that have to be unanswered in order to set an

**Link time** –

**Post-build time** –

227 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[RFC4861 5.1. Node Configuration Variables] Default: DupAddrDetectTransmits = 1 Setting this value to 0 turns off DAD.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** TcpIpNdpSlaacDadNumberOfTransmissions

**Parent Container** [TcpIpNdpSlaacConfig](#page-226-1)

**Type** EcucIntegerParamDef

[TcpIpNdpSlaacDadNumberOfTransmissions](#page-226-2) 1 [\[ECUC\\_TcpIp\\_00128\]](#page-226-3) [TcpIpNdpSlaacDadRetransmissionDelay](#page-227-0) 1 [\[ECUC\\_TcpIp\\_00127\]](#page-227-1) [TcpIpNdpSlaacDelayEnabled](#page-227-2) 1 [\[ECUC\\_TcpIp\\_00125\]](#page-227-3) [TcpIpNdpSlaacOptimisticDadEnabled](#page-228-0) 1 [\[ECUC\\_TcpIp\\_00126\]](#page-228-1)

<span id="page-227-1"></span>**[ECUC\_TcpIp\_00127] Definition of EcucFloatParamDef TcpIpNdpSlaacDadRe-**

should be the same as MAX\_RTR\_SOLICITATION\_DELAY. Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-227-3"></span>**[ECUC\_TcpIp\_00125] Definition of EcucBooleanParamDef TcpIpNdpSlaacDelay**

**Description** If enabled transmission of the first DAD Neighbor Solicitation will be delayed by a random value from [0...MAX\_DAD\_DELAY].

<span id="page-227-0"></span>According to [RFC4861 5.4.2. Sending Neighbor Solicitation Messages] this value

<span id="page-227-2"></span>"This serves to alleviate congestion when many nodes start up on the link at the same time, such as after a power failure, and may help to avoid race conditions when more

"The delay will avoid similar congestion when multiple nodes are going to configure

than one node is trying to solicit for the same address at the same time."

addresses by receiving the same single multicast router advertisement."

[RFC4861 5.4.2. Sending Neighbor Solicitation Messages]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

228 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpNdpSlaacDadRetransmissionDelay

**Description** Sets the maximum value for the address configuration delay (s).

**Parent Container** [TcpIpNdpSlaacConfig](#page-226-1)

**Type** EcucFloatParamDef

**transmissionDelay** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Enabled** d

**Range** [0 .. 10] **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpSlaacDelayEnabled **Parent Container** [TcpIpNdpSlaacConfig](#page-226-1)

**Type** EcucBooleanParamDef

Default: True

<span id="page-228-1"></span>**[ECUC\_TcpIp\_00126] Definition of EcucBooleanParamDef TcpIpNdpSlaacOpti-**

<span id="page-228-0"></span>**Pre-compile time** X All Variants

**Description** Enable Optimistic Duplicate Address Detection (DAD) according to RFC4429.

**Link time** –

**Post-build time** –

229 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**misticDadEnabled** d

**Value Configuration Class**

c

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpSlaacOptimisticDadEnabled

**Parent Container** [TcpIpNdpSlaacConfig](#page-226-1)

**Type** EcucBooleanParamDef

TCPIP\_UNICAST: EcucEnumerationLiteralDef

TCPIP\_MULTICAST: EcucEnumerationLiteralDef

+literal

+destination

+literal

+literal

+literal

+parameter

+parameter

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> TcpIpStaticIpAddress: EcucStringParamDef

> TcpIpNetmask: EcucIntegerParamDef

TcpIpDefaultRouter: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

TcpIpIpV6ConfigExtHeaderFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

TCPIP\_AF\_INET6: EcucEnumerationLiteralDef

TCPIP\_AF\_INET: EcucEnumerationLiteralDef

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpAddrId: EcucIntegerParamDef

TcpIpDomainType: EcucEnumerationParamDef

TcpIpAddressType: EcucEnumerationParamDef

> TcpIpCtrlRef: EcucReferenceDef

TcpIpAddrAssignment: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpStaticIpAddressConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +parameter

TcpIpLocalAddrIPv6ExtHeaderFilterRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.24: TcpIpLocalAddr**

**[ECUC\_TcpIp\_00020] Definition of EcucParamConfContainerDef TcpIpLocal**

230 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+reference

<span id="page-229-0"></span>**10.2.38 TcpIpLocalAddr**

**Addr** d

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+subContainer

+reference

+parameter

AUTOSAR CP R24-11

TCPIP\_ANYCAST: EcucEnumerationLiteralDef

+literal

<span id="page-230-0"></span>**Container Name** TcpIpLocalAddr **Parent Container** [TcpIpConfig](#page-159-1)

**Parameter Name** TcpIpAddressType **Parent Container** [TcpIpLocalAddr](#page-230-0) **Description** Address type.

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Type** d

**Range**

c

**Description** Specifies the local IP (Internet Protocol) addresses used for IP communication.

[TcpIpAddrAssignment](#page-233-1) 1..\* This container is a subcontainer of TcpIpLocalAddr and specifies

[TcpIpStaticIpAddressConfig](#page-236-1) 0..1 This container is a subcontainer of TcpIpLocalAddr and specifies

<span id="page-230-2"></span>**[ECUC\_TcpIp\_00031] Definition of EcucEnumerationParamDef TcpIpAddress**

<span id="page-230-1"></span>TCPIP\_ANYCAST Anycast address TCPIP\_MULTICAST Multicast address.

TCPIP\_UNICAST Unicast address

231 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

the assignment policy for the IP address.

a static IP address including directly related parameters.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[TcpIpAddressType](#page-230-1) 1 [\[ECUC\\_TcpIp\\_00031\]](#page-230-2) [TcpIpAddrId](#page-231-0) 1 [\[ECUC\\_TcpIp\\_00029\]](#page-231-1) [TcpIpDomainType](#page-231-2) 1 [\[ECUC\\_TcpIp\\_00030\]](#page-231-3) [TcpIpCtrlRef](#page-231-4) 1 [\[ECUC\\_TcpIp\\_00032\]](#page-231-5) [TcpIpLocalAddrIPv6ExtHeaderFilterRef](#page-232-0) 0..1 [\[ECUC\\_TcpIp\\_00200\]](#page-232-1)

<span id="page-231-1"></span>**[ECUC\_TcpIp\_00029] Definition of EcucIntegerParamDef TcpIpAddrId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-231-3"></span>**[ECUC\_TcpIp\_00030] Definition of EcucEnumerationParamDef TcpIpDomain**

<span id="page-231-2"></span>TCPIP\_AF\_INET6 IPv6 address

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

<span id="page-231-0"></span>**Pre-compile time** X All Variants

**Description** IP address table identifier assigned by TCP/IP stack.

withAuto = true

**Range** TCPIP\_AF\_INET IPv4 address

<span id="page-231-4"></span>assigned.

<span id="page-231-5"></span>**[ECUC\_TcpIp\_00032] Definition of EcucReferenceDef TcpIpCtrlRef** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Reference to a TcpIpCtrl specifying the EthIf Controller where the IP address shall be

5

232 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpAddrId **Parent Container** [TcpIpLocalAddr](#page-230-0)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** TcpIpDomainType **Parent Container** [TcpIpLocalAddr](#page-230-0) **Description** Address family.

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpCtrlRef **Parent Container** [TcpIpLocalAddr](#page-230-0)

**Type** Reference to [TcpIpCtrl](#page-161-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Type** d

<span id="page-232-0"></span>4

<span id="page-232-1"></span>**[ECUC\_TcpIp\_00200] Definition of EcucReferenceDef TcpIpLocalAddrIPv6Ext**

**Description** Reference to a set of IPv6 Extension Headers which are allowed for this local IPv6

**Scope / Dependency** scope: local

**Parent Container** [TcpIpLocalAddr](#page-230-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** TcpIpLocalAddrIPv6ExtHeaderFilterRef

TCPIP\_AF\_INET6.

**Scope / Dependency** dependency: only relevant if TcpIpDomainType = TCPIP\_AF\_INET6

233 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Type** Reference to [TcpIpIpV6ConfigExtHeaderFilter](#page-202-0)

c

c

**HeaderFilterRef** d

**Post-build time** X VARIANT-POST-BUILD

address. Note: this parameter is only relevant if the related TcpIpDomainType is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TCPIP\_STATIC: EcucEnumerationLiteralDef

TCPIP\_LINKLOCAL: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

TCPIP\_IPV6\_ROUTER: EcucEnumerationLiteralDef

TCPIP\_LINKLOCAL\_DOIP: EcucEnumerationLiteralDef

TCPIP\_MANUAL: EcucEnumerationLiteralDef

TCPIP\_AUTOMATIC: EcucEnumerationLiteralDef

+literal

+literal

TCPIP\_FORGET: EcucEnumerationLiteralDef

TCPIP\_STORE: EcucEnumerationLiteralDef

TCPIP\_DHCP: EcucEnumerationLiteralDef

TcpIpAddrAssignment: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-233-0"></span>**10.2.39 TcpIpAddrAssignment**

**Container Name** TcpIpAddrAssignment **Parent Container** [TcpIpLocalAddr](#page-230-0)

**signment** d

**Configuration Parameters**

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> TcpIpAssignmentMethod: EcucEnumerationParamDef

> TcpIpAssignmentTrigger: EcucEnumerationParamDef

> > TcpIpAssignmentPriority: EcucIntegerParamDef

TcpIpAssignmentLifetime: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = TCPIP\_FORGET

**Figure 10.25: TcpIpAddrAssignment**

**[ECUC\_TcpIp\_00033] Definition of EcucParamConfContainerDef TcpIpAddrAs-**

**Description** This container is a subcontainer of TcpIpLocalAddr and specifies the assignment policy

234 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 1 max = 4

+parameter

+parameter

+parameter

<span id="page-233-1"></span>for the IP address.

+parameter

**Included Parameters**

**No Included Containers**

**Parameter Name** TcpIpAssignmentLifetime **Parent Container** [TcpIpAddrAssignment](#page-233-1)

**Type** EcucEnumerationParamDef

**Default value** [TCPIP\\_FORGET](#page-234-4)

**Scope / Dependency** scope: local

**Parameter Name** TcpIpAssignmentMethod **Parent Container** [TcpIpAddrAssignment](#page-233-1)

**Description** Method of address assignment

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

c

**Lifetime** d

**Range**

c

**Method** d

**Range**

**Parameter Name Multiplicity ECUC ID**

**Description** Defines the lifetime of a dynamically fetched IP address.

omitted.

[TcpIpAssignmentLifetime](#page-234-1) 0..1 [\[ECUC\\_TcpIp\\_00186\]](#page-234-2) [TcpIpAssignmentMethod](#page-234-0) 1 [\[ECUC\\_TcpIp\\_00035\]](#page-234-3) [TcpIpAssignmentPriority](#page-235-1) 1 [\[ECUC\\_TcpIp\\_00037\]](#page-235-2) [TcpIpAssignmentTrigger](#page-235-0) 1 [\[ECUC\\_TcpIp\\_00036\]](#page-235-3)

<span id="page-234-2"></span>**[ECUC\_TcpIp\_00186] Definition of EcucEnumerationParamDef TcpIpAssignment**

<span id="page-234-1"></span>If TcpIpAssignmentMethod = TCPIP\_STATIC then TcpIpAssignmentLifetime shall be

<span id="page-234-4"></span>TCPIP\_FORGET After a dynamic IP address has been assigned

TCPIP\_STORE After a dynamic IP address has been assigned

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-234-0"></span>TCPIP\_DHCP Dynamic Assigned IP Address using DHCP TCPIP\_IPV6\_ROUTER Dynamic Configured IPv6 Address by Router Advertisement

TCPIP\_LINKLOCAL Linklocal IPv4/IPv6 Address Assignment

<span id="page-234-3"></span>**[ECUC\_TcpIp\_00035] Definition of EcucEnumerationParamDef TcpIpAssignment**

5

235 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

just use it for this link-up time.

store the address persistently.

4

<span id="page-235-2"></span>**[ECUC\_TcpIp\_00037] Definition of EcucIntegerParamDef TcpIpAssignmentPrior-**

**Description** Priority of assignment (1 is highest). If a new address from an assignment method with

<span id="page-235-3"></span>**[ECUC\_TcpIp\_00036] Definition of EcucEnumerationParamDef TcpIpAssignment**

assignment method with a lower priority.

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 4 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** TcpIpAssignmentTrigger **Parent Container** [TcpIpAddrAssignment](#page-233-1)

**Description** Trigger of address assignment.

**Type** EcucEnumerationParamDef

**Scope / Dependency** scope: local

**Parameter Name** TcpIpAssignmentPriority **Parent Container** [TcpIpAddrAssignment](#page-233-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

**ity** d

c

**Trigger** d

**Range**

TCPIP\_STATIC Static Assigned IP Address

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TCPIP\_LINKLOCAL\_DOIP Linklocal IPv4/IPv6 Address Assignment using DoIP Parameters

<span id="page-235-1"></span>a higher priority is available, it overwrites the IP address previously assigned by an

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-235-0"></span>TCPIP\_AUTOMATIC Assignment shall be initiated automatically by TCP/IP stack.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

236 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TCPIP\_MANUAL Assignment shall be initiated manually via TcpIp\_

RequestIpAddrAssignment().

<span id="page-236-1"></span>4

**[ECUC\_TcpIp\_00034] Definition of EcucParamConfContainerDef TcpIpStaticIp**

**Description** This container is a subcontainer of TcpIpLocalAddr and specifies a static IP address including directly related parameters.

<span id="page-236-3"></span>**[ECUC\_TcpIp\_00040] Definition of EcucStringParamDef TcpIpDefaultRouter** d

<span id="page-236-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

237 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

[TcpIpDefaultRouter](#page-236-2) 0..1 [\[ECUC\\_TcpIp\\_00040\]](#page-236-3) [TcpIpNetmask](#page-237-0) 0..1 [\[ECUC\\_TcpIp\\_00039\]](#page-237-1) [TcpIpStaticIpAddress](#page-237-2) 1 [\[ECUC\\_TcpIp\\_00038\]](#page-237-3)

**Scope / Dependency** scope: local

<span id="page-236-0"></span>**10.2.40 TcpIpStaticIpAddressConfig**

**Parent Container** [TcpIpLocalAddr](#page-230-0)

**Parameter Name** TcpIpDefaultRouter

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [TcpIpStaticIpAddressConfig](#page-236-1)

**Description** IP address of default router (gateway)

**Container Name** TcpIpStaticIpAddressConfig

c

**AddressConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

4

**Description** Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation, i.e.

<span id="page-237-3"></span>**[ECUC\_TcpIp\_00038] Definition of EcucStringParamDef TcpIpStaticIpAddress** d

**Description** Static IP Address. To specify any IP address for a certain EthIfCtrl, "ANY" has to be set as wildcard. See TcpIp\_Bind() for more details.

238 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-237-0"></span>decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6) that describes the number

of significant bits defining the network number or prefix of an IP address.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-237-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-237-1"></span>**[ECUC\_TcpIp\_00039] Definition of EcucIntegerParamDef TcpIpNetmask** d

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNetmask

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 128 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpStaticIpAddress **Parent Container** [TcpIpStaticIpAddressConfig](#page-236-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parent Container** [TcpIpStaticIpAddressConfig](#page-236-1)

**Type** EcucIntegerParamDef

c

c

c

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

min = 2 max = 65535

VARIANT-POST-BUILD

+parameter

<span id="page-238-2"></span>memory in the Ecu to store information (e.g. IP Address received via DHCP and shall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

TcpIpConfig: EcucParamConfContainerDef

<span id="page-238-0"></span>**10.2.41 TcpIpNvmBlock**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

d

c

**Ref** d

TcpIpNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**Container Name** TcpIpNvmBlock **Parent Container** [TcpIpConfig](#page-159-1)

+reference

TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

**Figure 10.26: TcpIpNvm**

<span id="page-238-1"></span>**[ECUC\_TcpIp\_00184] Definition of EcucParamConfContainerDef TcpIpNvmBlock**

**Description** Configuration of optional usage of Nvm in case the TcpIp module requires non volatile

<span id="page-238-4"></span>**[ECUC\_TcpIp\_00185] Definition of EcucReferenceDef TcpIpNvmBlockDescriptor**

<span id="page-238-3"></span>5

239 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Post-build time** –

[TcpIpNvmBlockDescriptorRef](#page-238-3) 1 [\[ECUC\\_TcpIp\\_00185\]](#page-238-4)

**Description** Reference to the Nvm block description in the Nvm module configuration.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

+destination

be stored).

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** TcpIpNvmBlockDescriptorRef

**Type** Symbolic name reference to NvMBlockDescriptor

**Parent Container** [TcpIpNvmBlock](#page-238-2)

**Multiplicity** 1

+subContainer

VARIANT-POST-BUILD

EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

4

**Post-build time** –

TcpIpPhysAddrChgHandler: EcucParamConfContainerDef lowerMultiplicity = 0

**Figure 10.27: TcpIpPhysAddrConfig**

**[ECUC\_TcpIp\_00083] Definition of EcucParamConfContainerDef TcpIpPhysAddr**

[TcpIpPhysAddrChgHandler](#page-240-0) 0..1 This container is a subcontainer of TcpIpPhysAddrConfig and

**[ECUC\_TcpIp\_00084] Definition of EcucParamConfContainerDef TcpIpPhysAddr**

240 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

change handler.

+subContainer

**Scope / Dependency** scope: ECU

TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-239-0"></span>**10.2.42 TcpIpPhysAddrConfig**

**Container Name** TcpIpPhysAddrConfig

**Description** Specifies the physical address configuration.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [TcpIpConfig](#page-159-1)

<span id="page-239-1"></span>**10.2.43 TcpIpPhysAddrChgHandler**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ChgHandler** d

c

c

**Config** d

**Link time** X VARIANT-LINK-TIME,

upperMultiplicity = 1 TcpIpPhysAddrChgHandlerName:

+parameter

<span id="page-239-2"></span>specifies the configuration parameters for physical address

**Container Name** TcpIpPhysAddrChgHandler **Parent Container** [TcpIpPhysAddrConfig](#page-239-2)

**Parameter Name** TcpIpPhysAddrChgHandlerName **Parent Container** [TcpIpPhysAddrChgHandler](#page-240-0)

**Type** EcucFunctionNameDef

<span id="page-240-1"></span>AddrTableChg.

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**HandlerName** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

**Description** This container is a subcontainer of TcpIpPhysAddrConfig and specifies the

[TcpIpPhysAddrChgHandlerName](#page-240-1) 1 [\[ECUC\\_TcpIp\\_00086\]](#page-240-2)

<span id="page-240-2"></span>**[ECUC\_TcpIp\_00086] Definition of EcucFunctionNameDef TcpIpPhysAddrChg**

**Description** This parameter defines the name of the physical address change function <Up>\_Phys

**Link time** –

**Post-build time** –

241 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-240-0"></span>configuration parameters for physical address change handler.

CDD: EcucEnumerationLiteralDef

+literal

+literal

SOAD: EcucEnumerationLiteralDef

TcpIpSocketOwner: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpSocketOwnerUpperLayerType: EcucEnumerationParamDef

TcpIpSocketOwnerTcpIpEventName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerRxIndicationName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerHeaderFileName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerTxConfirmationName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerTcpAcceptedName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerTcpConnectedName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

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

<span id="page-241-0"></span>**10.2.44 TcpIpSocketOwnerConfig**

**OwnerConfig** d

TcpIpSocketOwnerCopyTxDataName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 symbolicNameValue = true

TcpIpSocketOwnerId: EcucIntegerParamDef

**Figure 10.28: TcpIpSocketOwnerConfig**

**[ECUC\_TcpIp\_00172] Definition of EcucParamConfContainerDef TcpIpSocket**

242 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpSocketOwnerLocalIpAddrAssignmentChgName: EcucStringParamDef

<span id="page-242-2"></span><span id="page-242-1"></span>and specifies an upper layer of TcpIp that uses the socket API.

**Container Name** TcpIpSocketOwnerConfig

**Description** Specifies the upper layer modules of TcpIp using the socket API.

[TcpIpSocketOwner](#page-242-1) 1..\* This container is a subcontainer of TcpIpSocketOwnerConfig

**[ECUC\_TcpIp\_00173] Definition of EcucParamConfContainerDef TcpIpSocket**

**Description** This container is a subcontainer of TcpIpSocketOwnerConfig and specifies an upper layer of TcpIp that uses the socket API.

243 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

[TcpIpSocketOwnerCopyTxDataName](#page-243-0) 0..1 [\[ECUC\\_TcpIp\\_00180\]](#page-243-1) [TcpIpSocketOwnerHeaderFileName](#page-243-2) 0..1 [\[ECUC\\_TcpIp\\_00175\]](#page-243-3) [TcpIpSocketOwnerId](#page-243-4) 1 [\[ECUC\\_TcpIp\\_00316\]](#page-243-5) [TcpIpSocketOwnerLocalIpAddrAssignmentChgName](#page-244-0) 0..1 [\[ECUC\\_TcpIp\\_00181\]](#page-244-1) [TcpIpSocketOwnerRxIndicationName](#page-244-2) 0..1 [\[ECUC\\_TcpIp\\_00176\]](#page-244-3) [TcpIpSocketOwnerTcpAcceptedName](#page-245-0) 0..1 [\[ECUC\\_TcpIp\\_00178\]](#page-245-1) [TcpIpSocketOwnerTcpConnectedName](#page-245-2) 0..1 [\[ECUC\\_TcpIp\\_00179\]](#page-245-3) [TcpIpSocketOwnerTcpIpEventName](#page-246-0) 0..1 [\[ECUC\\_TcpIp\\_00197\]](#page-246-1) [TcpIpSocketOwnerTxConfirmationName](#page-246-2) 0..1 [\[ECUC\\_TcpIp\\_00177\]](#page-246-3) [TcpIpSocketOwnerUpperLayerType](#page-247-0) 1 [\[ECUC\\_TcpIp\\_00174\]](#page-247-1)

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [TcpIpConfig](#page-159-1)

<span id="page-242-0"></span>**10.2.45 TcpIpSocketOwner**

**Container Name** TcpIpSocketOwner **Parent Container** [TcpIpSocketOwnerConfig](#page-242-2)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Owner** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-243-1"></span>**[ECUC\_TcpIp\_00180] Definition of EcucStringParamDef TcpIpSocketOwnerCopy**

**Description** This parameter defines the name of the <Up\_CopyTxData> function of the TcpIpSocket

UpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-243-3"></span>**[ECUC\_TcpIp\_00175] Definition of EcucStringParamDef TcpIpSocketOwner**

**Description** This parameter specifies the name of the header file containing the definition of the Tcp

TcpIpSocketOwnerUpperLayerType is set to CDD.

**Post-build time** –

<span id="page-243-5"></span>**[ECUC\_TcpIp\_00316] Definition of EcucIntegerParamDef TcpIpSocketOwnerId** d

<span id="page-243-4"></span>5

244 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-243-0"></span>Owner module. The function name shall only be configurable if TcpIpSocketOwner

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-243-2"></span>IpSocketOwner module functions. The header file name shall only be configurable if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** TcpIpSocketOwnerCopyTxDataName

**Parameter Name** TcpIpSocketOwnerHeaderFileName

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** TcpIpSocketOwnerId **Parent Container** [TcpIpSocketOwner](#page-242-1)

**Description** This value specifies the ID of the socket user.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**HeaderFileName** d

c

c

**TxDataName** d

4

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Parameter Name** TcpIpSocketOwnerLocalIpAddrAssignmentChgName

<span id="page-244-1"></span>**[ECUC\_TcpIp\_00181] Definition of EcucStringParamDef TcpIpSocketOwnerLo-**

**Description** This parameter defines the name of the <Up\_LocalIpAddrAssignmentChg> function of

SocketOwnerUpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-244-3"></span>**[ECUC\_TcpIp\_00176] Definition of EcucStringParamDef TcpIpSocketOwnerRxIn-**

**Description** This parameter defines the name of the <Up\_RxIndication> function of the TcpIpSocket

<span id="page-244-2"></span>5

245 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

UpperLayerType is set to CDD.

the TcpIpSocketOwner module. The function name shall only be configurable if TcpIp

<span id="page-244-0"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Owner module. The function name shall only be configurable if TcpIpSocketOwner

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**calIpAddrAssignmentChgName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**dicationName** d

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** TcpIpSocketOwnerRxIndicationName

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

<span id="page-245-0"></span>VARIANT-POST-BUILD

<span id="page-245-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-245-1"></span>**[ECUC\_TcpIp\_00178] Definition of EcucStringParamDef TcpIpSocketOwnerTcp**

**Description** This parameter defines the name of the <Up\_TcpAccepted> function of the TcpIp

OwnerUpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-245-3"></span>**[ECUC\_TcpIp\_00179] Definition of EcucStringParamDef TcpIpSocketOwnerTcp**

**Description** This parameter defines the name of the <Up\_TcpConnected> function of the TcpIp

OwnerUpperLayerType is set to CDD.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

246 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Post-build time** –

**Value Configuration Class**

**AcceptedName** d

c

c

**Scope / Dependency** scope: local

**Parameter Name** TcpIpSocketOwnerTcpAcceptedName

**Parameter Name** TcpIpSocketOwnerTcpConnectedName

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**ConnectedName** d

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

SocketOwner module. The function name shall only be configurable if TcpIpSocket

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

SocketOwner module. The function name shall only be configurable if TcpIpSocket

**Link time** X VARIANT-LINK-TIME,

4

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-246-1"></span>**[ECUC\_TcpIp\_00197] Definition of EcucFunctionNameDef TcpIpSocketOwner**

**Description** This parameter defines the name of the <Up\_TcpIpEvent> function of the TcpIpSocket

UpperLayerType is set to CDD.

**Post-build time** –

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-246-3"></span>**[ECUC\_TcpIp\_00177] Definition of EcucStringParamDef TcpIpSocketOwnerTx**

**Description** This parameter defines the name of the <Up\_TxConfirmation> function of the TcpIp

OwnerUpperLayerType is set to CDD.

**Post-build time** –

5

247 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-246-0"></span>Owner module. The function name shall only be configurable if TcpIpSocketOwner

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

SocketOwner module. The function name shall only be configurable if TcpIpSocket

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-246-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** TcpIpSocketOwnerTcpIpEventName

**Parameter Name** TcpIpSocketOwnerTxConfirmationName

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**ConfirmationName** d

**TcpIpEventName** d

c

c

<span id="page-247-0"></span>4

dependency: TcpIpSocketOwnerUpperLayerType

<span id="page-247-1"></span>**[ECUC\_TcpIp\_00174] Definition of EcucEnumerationParamDef TcpIpSocket**

SOAD Socket Adaptor

**Post-build time** –

248 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parameter Name** TcpIpSocketOwnerUpperLayerType

**Description** This parameter specifies the type of the upper layer module.

**Range** CDD Complex Driver

**Parent Container** [TcpIpSocketOwner](#page-242-1)

**Type** EcucEnumerationParamDef

**OwnerUpperLayerType** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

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

EcucIntegerParamDef

TcpIpTcpKeepAliveProbesMax: EcucIntegerParamDef

TcpIpTcpReceiveWindowMax: EcucIntegerParamDef

> TcpIpTcpKeepAliveTime: EcucFloatParamDef

TcpIpTcpConfigOptionFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.29: TcpIpTcpConfig**

249 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

+subContainer

+parameter

TcpIpTcpSynReceivedTimeout: max = 255

+parameter

+parameter

upperMultiplicity = 1 TcpIpTcpMaxRtx:

+parameter

+parameter

max = 65535 TcpIpTcpTtl: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-249-0"></span>**10.2.46 TcpIpTcpConfig**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** TcpIpTcpConfig **Parent Container** [TcpIpConfig](#page-159-1)

**fig** d

**[ECUC\_TcpIp\_00025] Definition of EcucParamConfContainerDef TcpIpTcpCon-**

**Description** Specifies the configuration parameters of the TCP (Transmission Control Protocol)

<span id="page-249-1"></span>sub-module.

**Container Name Multiplicity Scope / Dependency**

[TcpIpTcpConfigOptionFilter](#page-259-3) 0..\* This container describes the white list for the filtering of TCP

250 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

shall be silently dropped.

options, i.e. segments containing TCP options not listed here

**Parameter Name Multiplicity ECUC ID**

[TcpIpDelayedAckTimeout](#page-250-0) 1 [\[ECUC\\_TcpIp\\_00318\]](#page-250-1) [TcpIpTcpCongestionAvoidanceEnabled](#page-250-2) 1 [\[ECUC\\_TcpIp\\_00061\]](#page-250-3) [TcpIpTcpFastRecoveryEnabled](#page-250-4) 1 [\[ECUC\\_TcpIp\\_00063\]](#page-250-5) [TcpIpTcpFastRetransmitEnabled](#page-251-0) 1 [\[ECUC\\_TcpIp\\_00062\]](#page-251-1) [TcpIpTcpFinWait2Timeout](#page-251-2) 1 [\[ECUC\\_TcpIp\\_00066\]](#page-251-3) [TcpIpTcpKeepAliveEnabled](#page-252-0) 1 [\[ECUC\\_TcpIp\\_00082\]](#page-252-1) [TcpIpTcpKeepAliveInterval](#page-252-2) 1 [\[ECUC\\_TcpIp\\_00070\]](#page-252-3) [TcpIpTcpKeepAliveProbesMax](#page-252-4) 1 [\[ECUC\\_TcpIp\\_00071\]](#page-252-5) [TcpIpTcpKeepAliveTime](#page-253-2) 1 [\[ECUC\\_TcpIp\\_00087\]](#page-253-3) [TcpIpTcpMaxRetransmissionTimeout](#page-253-0) 0..1 [\[ECUC\\_TcpIp\\_00340\]](#page-253-1) [TcpIpTcpMaxRtx](#page-254-0) 0..1 [\[ECUC\\_TcpIp\\_00069\]](#page-254-1) [TcpIpTcpMsl](#page-254-2) 1 [\[ECUC\\_TcpIp\\_00067\]](#page-254-3) [TcpIpTcpNagleEnabled](#page-255-0) 1 [\[ECUC\\_TcpIp\\_00059\]](#page-255-1) [TcpIpTcpReceiveWindowMax](#page-255-2) 1 [\[ECUC\\_TcpIp\\_00073\]](#page-255-3) [TcpIpTcpRetransmissionTimeout](#page-256-1) 0..1 [\[ECUC\\_TcpIp\\_00068\]](#page-256-2) [TcpIpTcpSackEnabled](#page-256-0) 1 [\[ECUC\\_TcpIp\\_00327\]](#page-256-3) [TcpIpTcpSlowStartEnabled](#page-257-0) 1 [\[ECUC\\_TcpIp\\_00060\]](#page-257-1) [TcpIpTcpSynMaxRtx](#page-257-2) 1 [\[ECUC\\_TcpIp\\_00064\]](#page-257-3) [TcpIpTcpSynReceivedTimeout](#page-257-4) 1 [\[ECUC\\_TcpIp\\_00065\]](#page-257-5) [TcpIpTcpTtl](#page-258-1) 1 [\[ECUC\\_TcpIp\\_00072\]](#page-258-2) [TcpIpTcpWindowScale](#page-258-0) 1 [\[ECUC\\_TcpIp\\_00329\]](#page-258-3) [TcpIpTcpWindowScaleOptionEnabled](#page-259-1) 1 [\[ECUC\\_TcpIp\\_00328\]](#page-259-4)

<span id="page-250-1"></span>**[ECUC\_TcpIp\_00318] Definition of EcucFloatParamDef TcpIpDelayedAckTime-**

**Description** The maximal time an acknowledgment is delayed for transmission in seconds.For

<span id="page-250-0"></span>further details, see also IETF RfC 1122 section 4.2.3.2.

<span id="page-250-3"></span>**[ECUC\_TcpIp\_00061] Definition of EcucBooleanParamDef TcpIpTcpCongestion**

**Description** Enables (TRUE) or disables (FALSE) support of TCP congestion avoidance algorithm

**Link time** –

**Post-build time** –

<span id="page-250-5"></span>**[ECUC\_TcpIp\_00063] Definition of EcucBooleanParamDef TcpIpTcpFastRecov-**

**Description** Enables (TRUE) or disables (FALSE) support of TCP Fast Recovery according to IETF

<span id="page-250-4"></span>5

251 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-250-2"></span>according to IETF RFC 5681.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**out** d

c

c

**Parameter Name** TcpIpDelayedAckTimeout

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**AvoidanceEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**eryEnabled** d

**Range** ]0 .. 0.5] **Default value** 0.5 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTcpFastRecoveryEnabled

RFC 5681.

**Parameter Name** TcpIpTcpCongestionAvoidanceEnabled

4

<span id="page-251-1"></span>**[ECUC\_TcpIp\_00062] Definition of EcucBooleanParamDef TcpIpTcpFastRetrans-**

**Description** Enables (TRUE) or disables (FALSE) support of TCP Fast Retransmission according to

**Link time** –

**Post-build time** –

<span id="page-251-3"></span>**[ECUC\_TcpIp\_00066] Definition of EcucFloatParamDef TcpIpTcpFin**

**Description** Timeout in [s] to receive a FIN from the remote node (after this node has initiated

termination request from the remote TCP.

252 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-251-2"></span>connection termination), i.e. maximum time waiting in FINWAIT-2 for a connection

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTcpFinWait2Timeout

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Wait2Timeout** d

**Parameter Name** TcpIpTcpFastRetransmitEnabled

<span id="page-251-0"></span>IETF RFC 5681.

**Value Configuration Class**

**mitEnabled** d

c

c

c

<span id="page-252-1"></span>**[ECUC\_TcpIp\_00082] Definition of EcucBooleanParamDef TcpIpTcpKeepAlive**

**Description** Enables (TRUE) or disables (FALSE) TCP Keep Alive Probes according to IETF RFC

**Link time** –

<span id="page-252-2"></span>**Post-build time** –

**Description** Specifies the interval in [s] between subsequent keepalive probes.

dependency: TcpIpTcpKeepAliveEnabled

**Description** Maximum number of times that a TCP Keep Alive is retransmitted before the

connection is closed.

<span id="page-252-5"></span>**[ECUC\_TcpIp\_00071] Definition of EcucIntegerParamDef TcpIpTcpKeepAlive**

<span id="page-252-4"></span>5

253 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-252-3"></span>**[ECUC\_TcpIp\_00070] Definition of EcucFloatParamDef TcpIpTcpKeepAliveInter-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

<span id="page-252-0"></span>1122 chapter 4.2.3.6

**Enabled** d

c

c

**ProbesMax** d

**val** d

**Parameter Name** TcpIpTcpKeepAliveEnabled

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTcpKeepAliveInterval

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpKeepAliveProbesMax

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 65535

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

dependency: TcpIpTcpKeepAliveEnabled

**Description** Specifies the time in [s] between the last data packet sent (simple ACKs are not

dependency: TcpIpTcpKeepAliveEnabled

**Description** Maximum value (clamp) of clamped exponential backoff timeout in [s] before an

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

clamped exponential backoff shall not be used.

5

254 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-253-1"></span>**[ECUC\_TcpIp\_00340] Definition of EcucFloatParamDef TcpIpTcpMaxRetrans-**

<span id="page-253-3"></span>**[ECUC\_TcpIp\_00087] Definition of EcucFloatParamDef TcpIpTcpKeepAliveTime**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-253-2"></span>considered data) and the first keepalive probe. Note: Setting this configuration parameter to a value smaller or equal to the value of TcpIpMainFunctionPeriod results

in the transmission of keep alive probes within every MainFunction cycle.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-253-0"></span>unacknowledged TCP segment is sent again. If the timeout is disabled or set to INF,

**Link time** X VARIANT-LINK-TIME

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpKeepAliveTime

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**missionTimeout** d

**Range** [0 .. INF] **Default value** 7200 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Parameter Name** TcpIpTcpMaxRetransmissionTimeout

**Value Configuration Class**

c

d

c

4

dependency: TcpIpTcpRetransmissionTimeout

<span id="page-254-1"></span>**[ECUC\_TcpIp\_00069] Definition of EcucIntegerParamDef TcpIpTcpMaxRtx** d

**Description** Maximum number of times that a TCP segment is retransmitted before the TCP

for FIN retransmissions.

<span id="page-254-3"></span>**[ECUC\_TcpIp\_00067] Definition of EcucFloatParamDef TcpIpTcpMsl** d

**Description** Maximum segment lifetime in [s]. (Note: TIME-WAIT = 2 x TcpIpTcpMsl - to ensure that

255 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Scope / Dependency** dependency: TcpIpTcpRetransmissionTimeout

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpMaxRtx **Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Parameter Name** TcpIpTcpMsl **Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-254-0"></span>connection is closed. This parameter is only valid if TcpIpTcpRetransmissionTimeout/ TcpIpTcpMaxRetransmissionTimeout is configured. Note: This parameter also applies

<span id="page-254-2"></span>the remote node received the acknowledgment to its connection termination request.)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-255-1"></span>**[ECUC\_TcpIp\_00059] Definition of EcucBooleanParamDef TcpIpTcpNagleEn-**

**Description** Enables (TRUE) or disables (FALSE) support of Nagle's algorithm according to IETF

**Link time** –

<span id="page-255-2"></span>**Post-build time** –

<span id="page-255-3"></span>**[ECUC\_TcpIp\_00073] Definition of EcucIntegerParamDef TcpIpTcpReceiveWin-**

256 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

Parameter() API.

<span id="page-255-0"></span>RFC 1122 (chapter 4.2.3.4 When to Send Data). If enabled the Nagle's algorithm is activated per default for all TCP sockets, but can be deactivated via TcpIp\_Change

**abled** d

c

c

**dowMax** d

**Parameter Name** TcpIpTcpNagleEnabled **Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTcpReceiveWindowMax

**Description** Default value of maximum receive window in bytes.

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-256-2"></span>**[ECUC\_TcpIp\_00068] Definition of EcucFloatParamDef TcpIpTcpRetransmission**

**Description** Timeout in [s] before an unacknowledged TCP segment is sent again. If the timeout is

retransmission before the next valid acknowledgment arrives.

<span id="page-256-1"></span>disabled or set to INF, no TCP segments shall be retransmitted. Value can be overwritten by TcpIp\_ChangeParameter() API for a particular connection. If TcpIpTcp MaxRetransmissionTimeout is enabled then TcpIpTcpRetransmissionTimeout or value overwritten by TcpIp\_ChangeParameter() API is considered as initial value for first

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: TcpIpTcpMaxRetransmissionTimeout

<span id="page-256-3"></span>**[ECUC\_TcpIp\_00327] Definition of EcucBooleanParamDef TcpIpTcpSackEn-**

**Description** Defines if the SACK (selective acknowledgement) mechanism shall be supported

**Link time** –

**Post-build time** –

257 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-256-0"></span>according to IETF RFC 2018. **Tags:** atp.Status=draft

**Parameter Name** TcpIpTcpRetransmissionTimeout

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpSackEnabled **Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

d

c

**abled**

*Status:* DRAFT

**Timeout** d

<span id="page-257-1"></span>**[ECUC\_TcpIp\_00060] Definition of EcucBooleanParamDef TcpIpTcpSlowStart**

**Description** Enables (TRUE) or disables (FALSE) support of TCP slow start algorithm according to

**Link time** –

**Post-build time** –

<span id="page-257-3"></span>**[ECUC\_TcpIp\_00064] Definition of EcucIntegerParamDef TcpIpTcpSynMaxRtx** d

**Description** Maximum number of times that a TCP SYN is retransmitted. Note: SYN will be retried

<span id="page-257-5"></span>**[ECUC\_TcpIp\_00065] Definition of EcucFloatParamDef TcpIpTcpSynReceived**

**Description** Timeout in [s] to complete a remotely initiated TCP connection establishment, i.e.

<span id="page-257-4"></span>5

258 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

RetransmissionTimeout has been expired.

<span id="page-257-2"></span>after TcpIpTcpRetransmissionTimeout/TcpIpTcpMaxRetransmissionTimeout. The connection will be dropped if no matching connection request has been received after the last TCP SYN has been sent and TcpIpTcpRetransmissionTimeout/TcpIpTcpMax

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

maximum time waiting in SYN-RECEIVED for a confirming connection request acknowledgment after having both received and sent a connection request.

**Pre-compile time** X All Variants

**Enabled** d

c

c

**Timeout** d

**Parameter Name** TcpIpTcpSlowStartEnabled

**Type** EcucBooleanParamDef

<span id="page-257-0"></span>IETF RFC 5681.

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpSynReceivedTimeout

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpSynMaxRtx **Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

4

<span id="page-258-2"></span>**[ECUC\_TcpIp\_00072] Definition of EcucIntegerParamDef TcpIpTcpTtl** d

**Description** Default Time-to-live value of outgoing TCP packets.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-258-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-258-3"></span>**[ECUC\_TcpIp\_00329] Definition of EcucIntegerParamDef TcpIpTcpWindowScale**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

259 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Type** EcucFloatParamDef

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpTtl **Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpWindowScale **Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 14 **Default value** – **Post-Build Variant Value** false

**Description** Defines the TCP window scale.

<span id="page-258-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

c

c

d

4

<span id="page-259-4"></span>**[ECUC\_TcpIp\_00328] Definition of EcucBooleanParamDef TcpIpTcpWindow**

**Description** Defines if the TCP window scale option and mechanism shall be supported according

**Pre-compile time** X All Variants

<span id="page-259-1"></span>to IETF RFC 7323, chapter 2. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

<span id="page-259-2"></span>**[ECUC\_TcpIp\_00202] Definition of EcucParamConfContainerDef TcpIpTcpCon-**

**Description** This container describes the white list for the filtering of TCP options, i.e. segments

**Parameter Name Multiplicity ECUC ID**

[TcpIpTcpConfigOptionFilterEntry](#page-260-0) 0..\* [\[ECUC\\_TcpIp\\_00204\]](#page-260-1) [TcpIpTcpConfigOptionFilterId](#page-260-2) 1 [\[ECUC\\_TcpIp\\_00203\]](#page-260-3)

260 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-259-3"></span>containing TCP options not listed here shall be silently dropped.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**figOptionFilter** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-259-0"></span>**10.2.47 TcpIpTcpConfigOptionFilter**

**Parent Container** [TcpIpTcpConfig](#page-249-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Container Name** TcpIpTcpConfigOptionFilter

**Parameter Name** TcpIpTcpWindowScaleOptionEnabled

**ScaleOptionEnabled**

*Status:* DRAFT

c

d

c

<span id="page-260-1"></span>**[ECUC\_TcpIp\_00204] Definition of EcucIntegerParamDef TcpIpTcpConfigOption**

<span id="page-260-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-260-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-260-3"></span>**[ECUC\_TcpIp\_00203] Definition of EcucIntegerParamDef TcpIpTcpConfigOption**

261 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**No Included Containers**

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpConfigOptionFilterId **Parent Container** [TcpIpTcpConfigOptionFilter](#page-259-3)

**Description** Identification of the TCP option filter.

**Parameter Name** TcpIpTcpConfigOptionFilterEntry **Parent Container** [TcpIpTcpConfigOptionFilter](#page-259-3)

**Type** EcucIntegerParamDef

**Description** TCP option kind allowed by this filter.

**FilterEntry** d

c

c

c

**FilterId** d

TcpIpUdpTtl: EcucIntegerParamDef

min = 1 max = 255

+parameter

**Figure 10.30: TcpIpUdpConfig**

**[ECUC\_TcpIp\_00026] Definition of EcucParamConfContainerDef TcpIpUdpCon-**

**Description** Specifies the configuration parameters of the UDP (User Datagram Protocol)

<span id="page-261-1"></span>sub-module

**Parameter Name Multiplicity ECUC ID**

**Description** Default Time-to-live value of outgoing UDP packets.

[TcpIpUdpTtl](#page-261-2) 1 [\[ECUC\\_TcpIp\\_00075\]](#page-261-3)

<span id="page-261-3"></span>**[ECUC\_TcpIp\_00075] Definition of EcucIntegerParamDef TcpIpUdpTtl** d

<span id="page-261-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

262 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpUdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-261-0"></span>**10.2.48 TcpIpUdpConfig**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** TcpIpUdpConfig **Parent Container** [TcpIpConfig](#page-159-1)

**Parameter Name** TcpIpUdpTtl **Parent Container** [TcpIpUdpConfig](#page-261-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**fig** d

c

c

CsmJobId: EcucIntegerParamDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

+destination

TcpIpTlsCsmRandomGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.31: TcpIpTlsConfig**

**[ECUC\_TcpIp\_00219] Definition of EcucParamConfContainerDef TcpIpTlsConfig**

**Description** Specifies the configuration parameters of the TLS (Transport Layer Security) sub

+subContainer

+subContainer

<span id="page-262-1"></span>module.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[TcpIpTlsMaxConnections](#page-263-1) 1 [\[ECUC\\_TcpIp\\_00220\]](#page-263-2) [TcpIpTlsCsmRandomGenerateJobRef](#page-263-0) 1 [\[ECUC\\_TcpIp\\_00221\]](#page-263-3)

[TcpIpTlsCiphersuites](#page-274-1) 1 This container provides the information about supported

[TcpIpTlsConnection](#page-266-1) 1..\* This container defines the properties of a TLS connection 5

263 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ciphersuites used by TLS.

+subContainer

+parameter

+reference

TcpIpTlsMaxConnections: EcucIntegerParamDef min = 1 max = 65535

TcpIpConfig: EcucParamConfContainerDef

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-262-0"></span>**10.2.49 TcpIpTlsConfig**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** TcpIpTlsConfig **Parent Container** [TcpIpConfig](#page-159-1)

d

+subContainer

belong to a TlsConnectionGroup. The intention of a TLS connection group is to share resources among TLS connections collected in a group, because only one connection of a group

4

[TcpIpTlsConnectionGroup](#page-264-1) 0..\* This optional container is used to collect all TlsConnections that

<span id="page-263-2"></span>**[ECUC\_TcpIp\_00220] Definition of EcucIntegerParamDef TcpIpTlsMaxConnec-**

**Description** Defines the max. number of TLS connections that can be opened at the same time.

**Link time** –

**Post-build time** –

<span id="page-263-3"></span>**[ECUC\_TcpIp\_00221] Definition of EcucReferenceDef TcpIpTlsCsmRandomGen-**

<span id="page-263-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

264 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-263-1"></span>can be used at a time.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpTlsMaxConnections

**Type** EcucIntegerParamDef

**Parent Container** [TcpIpTlsConfig](#page-262-1)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTlsConfig](#page-262-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsCsmRandomGenerateJobRef

**Type** Symbolic name reference to CsmJob

**Description** Reference to a CSM job to generate a random value.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**erateJobRef** d

**Included Containers**

c

c

c

**tions** d

<span id="page-264-0"></span>**10.2.50 TcpIpTlsConnectionGroup**

**Parent Container** [TcpIpTlsConfig](#page-262-1)

**Container Name** TcpIpTlsConnectionGroup

**nectionGroup** d

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

c

**[ECUC\_TcpIp\_00224] Definition of EcucParamConfContainerDef TcpIpTlsCon-**

265 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-264-1"></span>ConnectionGroup. The intention of a TLS connection group is to share resources among TLS connections collected in a group, because only one connection of a group

**Description** This optional container is used to collect all TlsConnections that belong to a Tls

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

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsConnectionId: EcucIntegerParamDef

TcpIpTlsConnectionType: EcucEnumerationParamDef

TcpIpTlsMaxFragmentLength: EcucIntegerParamDef

TcpIpTlsPortAssignment: EcucIntegerParamDef

TcpIpTlsIpAddressAssignment: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false TcpIpTlsConnectionGetTimeFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+reference

+reference

+parameter

+parameter

+reference

TcpIpTlsConnectionGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.32: TcpIpTlsConnection**

266 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpTlsConnectionCiphersuiteWorkerRef: EcucReferenceDef

> TcpIpTlsCertificateIdentityRef: EcucReferenceDef

+reference +destination

TcpIpTlsConnectionPskIdentityRef: EcucReferenceDef

TcpIpTlsUseClientAuthenticationRequest: EcucBooleanParamDef

TcpIpTlsUseExtensionRecordSizeLimit: EcucBooleanParamDef

min = 1 max = 16384

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

<span id="page-266-0"></span>**10.2.51 TcpIpTlsConnection**

<span id="page-266-1"></span>**Container Name** TcpIpTlsConnection **Parent Container** [TcpIpTlsConfig](#page-262-1)

**nection** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**GetTimeFunc** d

**Parameter Name** TcpIpTlsConnectionGetTimeFunc

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

c

**[ECUC\_TcpIp\_00223] Definition of EcucParamConfContainerDef TcpIpTlsCon-**

<span id="page-266-3"></span>**[ECUC\_TcpIp\_00232] Definition of EcucFunctionNameDef TcpIpTlsConnection**

<span id="page-266-2"></span>5

267 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Defines the function name for the Up\_TlsGetCurrentTimeStamp() callback.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** This container defines the properties of a TLS connection

**Parameter Name Multiplicity ECUC ID**

[TcpIpTlsConnectionGetTimeFunc](#page-266-2) 0..1 [\[ECUC\\_TcpIp\\_00232\]](#page-266-3) [TcpIpTlsConnectionId](#page-267-0) 1 [\[ECUC\\_TcpIp\\_00225\]](#page-267-1) [TcpIpTlsConnectionType](#page-267-2) 1 [\[ECUC\\_TcpIp\\_00226\]](#page-267-3) [TcpIpTlsMaxFragmentLength](#page-268-0) 1 [\[ECUC\\_TcpIp\\_00227\]](#page-268-1) [TcpIpTlsPortAssignment](#page-268-2) 0..1 [\[ECUC\\_TcpIp\\_00285\]](#page-268-3) [TcpIpTlsUseClientAuthenticationRequest](#page-269-1) 0..1 [\[ECUC\\_TcpIp\\_00230\]](#page-269-2) [TcpIpTlsUseExtensionCertificateStatusRequest](#page-269-0) 1 [\[ECUC\\_TcpIp\\_00334\]](#page-269-3) [TcpIpTlsUseExtensionMaxFragmentLength](#page-270-0) 1 [\[ECUC\\_TcpIp\\_00332\]](#page-270-2) [TcpIpTlsUseExtensionRecordSizeLimit](#page-270-1) 1 [\[ECUC\\_TcpIp\\_00231\]](#page-270-3) [TcpIpTlsUseExtensionTrustedCAKeys](#page-271-0) 1 [\[ECUC\\_TcpIp\\_00333\]](#page-271-1) [TcpIpTlsCertificateIdentityRef](#page-271-2) 1..\* [\[ECUC\\_TcpIp\\_00235\]](#page-271-3) [TcpIpTlsConnectionCiphersuiteWorkerRef](#page-272-0) 1..\* [\[ECUC\\_TcpIp\\_00234\]](#page-272-1) [TcpIpTlsConnectionGroupRef](#page-272-2) 0..1 [\[ECUC\\_TcpIp\\_00233\]](#page-272-3) [TcpIpTlsConnectionPskIdentityRef](#page-273-0) 0..\* [\[ECUC\\_TcpIp\\_00236\]](#page-273-1) [TcpIpTlsIpAddressAssignment](#page-273-2) 0..1 [\[ECUC\\_TcpIp\\_00229\]](#page-273-3)

4

<span id="page-267-1"></span>**[ECUC\_TcpIp\_00225] Definition of EcucIntegerParamDef TcpIpTlsConnectionId**

**Description** Identifier of the connection. The set of configured identifiers shall be consecutive and

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-267-2"></span>TLS\_SERVER –

**Link time** –

**Post-build time** –

268 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-267-3"></span>**[ECUC\_TcpIp\_00226] Definition of EcucEnumerationParamDef TcpIpTlsConnec-**

**Pre-compile time** X All Variants

dependency: This definition is needed if a connection specific time shall be provided

with the client hello message. If not present, the time will be set to 0.

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

d

c

c

**tionType** d

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsConnectionId **Parent Container** [TcpIpTlsConnection](#page-266-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsConnectionType **Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucEnumerationParamDef

**Range** TLS\_CLIENT –

**Description** Specifies if the TLS connection is a server or a client.

<span id="page-267-0"></span>gapless.

<span id="page-268-1"></span>**[ECUC\_TcpIp\_00227] Definition of EcucIntegerParamDef TcpIpTlsMaxFragment**

**Description** Specifies the max length in bytes of a TLS fragment that is sent as a block. If ISO

**Link time** –

<span id="page-268-2"></span>**Post-build time** –

**Description** Specifies the port address that is used for TLS communication.

<span id="page-268-3"></span>**[ECUC\_TcpIp\_00285] Definition of EcucIntegerParamDef TcpIpTlsPortAssign-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

269 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-268-0"></span>15118-2 shall be supported, the range is 512 .. 16384.

**Pre-compile time** X All Variants

**Length** d

c

c

**ment** d

**Parameter Name** TcpIpTlsMaxFragmentLength

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucIntegerParamDef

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

**Parameter Name** TcpIpTlsPortAssignment **Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucIntegerParamDef

<span id="page-269-2"></span>**[ECUC\_TcpIp\_00230] Definition of EcucBooleanParamDef TcpIpTlsUseClientAu-**

<span id="page-269-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Defines if client authentication shall be applied for this TLS connection.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Can be omitted on TLS\_CLIENT side.

**Description** Defines if the optional extension status\_request\_v2 shall be supported.

**Link time** –

**Post-build time** –

270 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-269-0"></span>**Tags:** atp.Status=draft

**Parameter Name** TcpIpTlsUseExtensionCertificateStatusRequest

**Scope / Dependency** dependency: Informs the TLS\_SERVER that a client authentication shall be requested.

<span id="page-269-3"></span>**[ECUC\_TcpIp\_00334] Definition of EcucBooleanParamDef TcpIpTlsUseExten-**

**Pre-compile time** X All Variants

**thenticationRequest** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**sionCertificateStatusRequest**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**Parameter Name** TcpIpTlsUseClientAuthenticationRequest

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucBooleanParamDef

<span id="page-270-2"></span>**[ECUC\_TcpIp\_00332] Definition of EcucBooleanParamDef TcpIpTlsUseExten-**

**Description** Defines if the optional extension for max\_fragment\_length shall be supported.

**Link time** –

**Post-build time** –

<span id="page-270-3"></span>**[ECUC\_TcpIp\_00231] Definition of EcucBooleanParamDef TcpIpTlsUseExten-**

**Description** Defines if the security extension for record\_size\_limit shall be supported as defined in

**Link time** –

**Post-build time** –

271 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-270-1"></span>IETF RFC 8449, chapter 4.1.

**Pre-compile time** X All Variants

dependency: TcpIpTlsUseExtensionRecordSizeLimit is set to FALSE

<span id="page-270-0"></span>**Tags:** atp.Status=draft

**sionMaxFragmentLength**

**Multiplicity** 1

**Value Configuration Class**

**sionRecordSizeLimit** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsUseExtensionMaxFragmentLength

**Parameter Name** TcpIpTlsUseExtensionRecordSizeLimit

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucBooleanParamDef

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucBooleanParamDef

*Status:* DRAFT

d

c

c

<span id="page-271-1"></span>**[ECUC\_TcpIp\_00333] Definition of EcucBooleanParamDef TcpIpTlsUseExten-**

**Pre-compile time** X All Variants

**Description** Defines if the optional extension for trusted\_ca\_keys shall be supported

**Link time** –

**Post-build time** –

**Description** References the container that contains the certificate and identity information.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

272 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

identification is not used.

<span id="page-271-3"></span>**[ECUC\_TcpIp\_00235] Definition of EcucReferenceDef TcpIpTlsCertificateIdentity**

<span id="page-271-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: There shall be only one TlsCertificateIdentity reference if server name

<span id="page-271-0"></span>**Tags:** atp.Status=draft

**sionTrustedCAKeys**

**Parameter Name** TcpIpTlsUseExtensionTrustedCAKeys

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTlsCertificateIdentityRef

**Type** Reference to [TcpIpTlsCertificateIdentity](#page-297-1)

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

d

c

c

**Ref** d

<span id="page-272-1"></span>**[ECUC\_TcpIp\_00234] Definition of EcucReferenceDef TcpIpTlsConnectionCi-**

**Description** References the container that contains the jobs and keys to process the application

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-272-3"></span>**[ECUC\_TcpIp\_00233] Definition of EcucReferenceDef TcpIpTlsConnectionGroup**

<span id="page-272-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

273 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpTlsConnectionCiphersuiteWorkerRef

<span id="page-272-0"></span>data.

**Type** Reference to [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**phersuiteWorkerRef** d

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsConnectionGroupRef

**Description** Assigns the TLS connection to a connection group.

**Type** Reference to [TcpIpTlsConnectionGroup](#page-264-1)

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

<span id="page-273-1"></span>**[ECUC\_TcpIp\_00236] Definition of EcucReferenceDef TcpIpTlsConnectionPsk**

<span id="page-273-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

version and/or ifit is used for the TLS server or client.

<span id="page-273-3"></span>**[ECUC\_TcpIp\_00229] Definition of EcucReferenceDef TcpIpTlsIpAddressAssign-**

**Description** Contains additional information about the endpoint IP address information. If this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

274 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TLS connection shall be assigned automatically to a socket.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: A reference to PskIdentity container is only useful if at least one CiphersuiteDefinition is referenced offering a PSK ciphersuite. Multiplicity might be reduced to 1 to provide a unique PSK identification depending on the TLS protocol

<span id="page-273-2"></span>reference is present, the IP address of the connecting socket shall also be checked if a

dependency: If this item is not present but TcpIpTlsPortAssignment is defined, then IP address information is not relevant for the TLS connection assignment. If TcpIpTlsPort Assignment is not defined this item has no affect and shall not be defined, too.

**Description** References the container that contains information about pre-shared keys.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** TcpIpTlsConnectionPskIdentityRef

**Type** Reference to [TcpIpTlsPskIdentity](#page-301-1)

**Parameter Name** TcpIpTlsIpAddressAssignment

**Type** Reference to [TcpIpStaticIpAddressConfig](#page-236-1)

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [TcpIpTlsConnection](#page-266-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**ment** d

**IdentityRef** d

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

<span id="page-274-1"></span>**Figure 10.33: TcpIpTlsCiphersuites**

**[ECUC\_TcpIp\_00222] Definition of EcucParamConfContainerDef TcpIpTlsCi-**

**Description** This container provides the information about supported ciphersuites used by TLS.

275 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

[TcpIpTlsRootCertUpdateCalloutFunction](#page-275-0) 0..1 [\[ECUC\\_TcpIp\\_00330\]](#page-275-1) [TcpIpTlsRootCertUpdateCalloutHeaderFile](#page-276-0) 0..1 [\[ECUC\\_TcpIp\\_00331\]](#page-276-1)

+parameter

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsRootCertUpdateCalloutFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsRootCertUpdateCalloutHeaderFile: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsCiphersuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-274-0"></span>**10.2.52 TcpIpTlsCiphersuites**

**Container Name** TcpIpTlsCiphersuites **Parent Container** [TcpIpTlsConfig](#page-262-1)

**phersuites** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

c

**dateCalloutFunction**

*Status:* DRAFT

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpTlsRootCertUpdateCalloutFunction

**Parent Container** [TcpIpTlsCiphersuites](#page-274-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

[TcpIpTlsCertificateIdentity](#page-297-1) 1..\* This container provides information about the certificates used

[TcpIpTlsCiphersuiteDefinition](#page-277-1) 1..\* This container provides the static information of a ciphersuite

[TcpIpTlsCiphersuiteWorker](#page-282-1) 1..\* This container provides the jobs and keys necessary for TLS

[TcpIpTlsHandshake](#page-289-1) 1..\* This container provides information that is needed to process a

[TcpIpTlsPskIdentity](#page-301-1) 0..\* This container provides information about static definition of

<span id="page-275-1"></span>**[ECUC\_TcpIp\_00330] Definition of EcucFunctionNameDef TcpIpTlsRootCertUp-**

**Description** This optional parameter specifies the name of a callout function that is used when a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

actions based on the received certificate.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

276 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Tags:** atp.Status=draft

for ciphersuites.

data transmission and reception.

the ciphersuite and involved certificates.

<span id="page-275-0"></span>new, valid, root certificate is received during a TLS handshake. Can be used to perform

handshake. It contains the appropriate references to jobs and keys of the CSM to perform the key exchange cryptographic for

pre-shared keys. It is used during the handshake to negotiate pre-shared keys between a client and a server. Note: The callbacks for pre-shared keys are an alternative to the static definition. The callbacks allow to define the associated keys at runtime if pre-shared keys are used but no static definition is available. The container definition is used for static configuration.

used by TLS.

<span id="page-276-1"></span>**[ECUC\_TcpIp\_00331] Definition of EcucStringParamDef TcpIpTlsRootCertUp-**

**Description** This optional parameter specifies the name of the header file containing the definition

<span id="page-276-0"></span>for the function specified in TcpIpTlsRootCertUpdateCalloutFunction.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

277 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpTlsRootCertUpdateCalloutHeaderFile

**Tags:** atp.Status=draft

**Parent Container** [TcpIpTlsCiphersuites](#page-274-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**dateCalloutHeaderFile**

*Status:* DRAFT

d

c

TLS\_VERSION\_V12: EcucEnumerationLiteralDef

TLS\_VERSION\_V13: EcucEnumerationLiteralDef

+literal

+literal

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteId: EcucIntegerParamDef

TcpIpTlsCiphersuitePriority: EcucIntegerParamDef

TcpIpTlsCiphersuiteName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsUsePresharedKeys: EcucBooleanParamDef defaultValue = false

defaultValue = false

TcpIpTlsUseAEADCipher: EcucBooleanParamDef defaultValue = false

TcpIpTlsVersion: EcucEnumerationParamDef

**Figure 10.34: TcpipTlsCiphersuiteDefinition**

**[ECUC\_TcpIp\_00237] Definition of EcucParamConfContainerDef TcpIpTlsCi-**

<span id="page-277-1"></span>5

278 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** This container provides the static information of a ciphersuite used by TLS.

[TcpIpTlsCiphersuiteId](#page-278-0) 1 [\[ECUC\\_TcpIp\\_00242\]](#page-278-1) [TcpIpTlsCiphersuiteName](#page-278-2) 0..1 [\[ECUC\\_TcpIp\\_00244\]](#page-278-3) [TcpIpTlsCiphersuitePriority](#page-279-1) 1 [\[ECUC\\_TcpIp\\_00243\]](#page-279-2) [TcpIpTlsUseAEADCipher](#page-279-3) 1 [\[ECUC\\_TcpIp\\_00247\]](#page-279-4) [TcpIpTlsUsePresharedKeys](#page-279-0) 1 [\[ECUC\\_TcpIp\\_00245\]](#page-279-5)

**Parameter Name Multiplicity ECUC ID**

TcpIpTlsUseSecurityExtensionForceEncryptThenMac: EcucBooleanParamDef

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-277-0"></span>**10.2.53 TcpIpTlsCiphersuiteDefinition**

**Container Name** TcpIpTlsCiphersuiteDefinition

**Parent Container** [TcpIpTlsCiphersuites](#page-274-1)

**phersuiteDefinition** d

**Configuration Parameters**

**Included Parameters**

min = 1 max = 65535

4

<span id="page-278-1"></span>**[ECUC\_TcpIp\_00242] Definition of EcucIntegerParamDef TcpIpTlsCiphersuiteId**

**Description** ID that represents the ciphersuite according to IETF, e.g. RFC4492, Sect. 6, RFC8446, Appendix B.4 or RFC5246, Appendix A.5.

<span id="page-278-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-278-3"></span>**[ECUC\_TcpIp\_00244] Definition of EcucStringParamDef TcpIpTlsCiphersuite**

**Description** Provides a verbal name for the ciphersuite. The name should be the one defined in the

**Pre-compile time** X All Variants

or TLS\_AES\_128\_GCM\_SHA256 (TLS 1.3)

**Link time** –

**Post-build time** –

279 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-278-2"></span>respective RFC, e.g. TLS\_ECDHE\_ECDSA\_WITH\_AES\_128\_CBC\_SHA256 (TLS 1.2)

**Parameter Name Multiplicity ECUC ID**

[TcpIpTlsUseSecurityExtensionForceEncryptThenMac](#page-280-0) 1 [\[ECUC\\_TcpIp\\_00246\]](#page-280-1) [TcpIpTlsVersion](#page-280-2) 1 [\[ECUC\\_TcpIp\\_00248\]](#page-280-3)

**Included Parameters**

**No Included Containers**

**Parameter Name** TcpIpTlsCiphersuiteId **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-277-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** TcpIpTlsCiphersuiteName **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-277-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

c

d

c

c

**Name** d

<span id="page-279-2"></span>**[ECUC\_TcpIp\_00243] Definition of EcucIntegerParamDef TcpIpTlsCiphersuite**

<span id="page-279-1"></span>**Pre-compile time** X All Variants

**Description** Defines the priority of the cipher. The higher the number the lower the priority.

**Link time** –

**Post-build time** –

**Description** Specifies if the ciphersuite supports AEAD for data en-/decryption.

**Link time** –

**Post-build time** –

<span id="page-279-5"></span>**[ECUC\_TcpIp\_00245] Definition of EcucBooleanParamDef TcpIpTlsUsePre-**

**Description** Defines if this ciphersuite uses pre-shared keys. If so, additional configuration or

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-279-0"></span>callbacks will be used for pre-shared key negotiation.

5

280 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-279-4"></span>**[ECUC\_TcpIp\_00247] Definition of EcucBooleanParamDef TcpIpTlsUseAEADCi-**

<span id="page-279-3"></span>**Pre-compile time** X All Variants

**Priority** d

c

c

**pher** d

**Parameter Name** TcpIpTlsCiphersuitePriority **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-277-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**sharedKeys** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsUseAEADCipher **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-277-1)

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTlsUsePresharedKeys **Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-277-1)

**Type** EcucBooleanParamDef

<span id="page-280-0"></span>4

<span id="page-280-1"></span>**[ECUC\_TcpIp\_00246] Definition of EcucBooleanParamDef TcpIpTlsUseSecurity**

**Description** Defines if the security extension according to IETF RFC 7366 shall be supported. This is useful for ciphersuites using CBC mode.

**Link time** –

**Post-build time** –

**Description** Declares the TLS version that this ciphersuite shall be used for.

<span id="page-280-2"></span>TLS\_VERSION\_V13 –

**Link time** –

**Post-build time** –

281 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-280-3"></span>**[ECUC\_TcpIp\_00248] Definition of EcucEnumerationParamDef TcpIpTlsVersion**

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Parameter Name** TcpIpTlsUseSecurityExtensionForceEncryptThenMac

**Scope / Dependency** scope: local

**ExtensionForceEncryptThenMac** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsVersion

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-277-1)

**Type** EcucEnumerationParamDef

**Range** TLS\_VERSION\_V12 –

**Parent Container** [TcpIpTlsCiphersuiteDefinition](#page-277-1)

**Type** EcucBooleanParamDef

c

c

d

c

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+destination

+destination

(from Csm)

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from Csm)

TcpIpTlsCipherAEADCipherKeyLength: EcucIntegerParamDef

> min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

+destination

+parameter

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

TcpIpTlsCipherEncryptKeyLength: EcucIntegerParamDef

> TcpIpTlsCipherMacKeyLength: EcucIntegerParamDef

**Figure 10.35: TcpIpTlsCiphersuiteWorker**

282 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

<span id="page-282-0"></span>**10.2.54 TcpIpTlsCiphersuiteWorker**

**Container Name** TcpIpTlsCiphersuiteWorker **Parent Container** [TcpIpTlsCiphersuites](#page-274-1)

<span id="page-282-1"></span>reception.

**Parameter Name** TcpIpTlsCipherAEADCipherKeyLength

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** EcucIntegerParamDef

**Parameter Name Multiplicity ECUC ID**

[TcpIpTlsCipherAEADCipherKeyLength](#page-282-2) 0..1 [\[ECUC\\_TcpIp\\_00254\]](#page-282-3) [TcpIpTlsCipherEncryptKeyLength](#page-283-0) 0..1 [\[ECUC\\_TcpIp\\_00253\]](#page-283-1) [TcpIpTlsCipherMacKeyLength](#page-283-2) 0..1 [\[ECUC\\_TcpIp\\_00257\]](#page-283-3) [TcpIpTlsCipherCsmDecryptJobRef](#page-284-0) 0..1 [\[ECUC\\_TcpIp\\_00255\]](#page-284-1) [TcpIpTlsCipherCsmDecryptKeyRef](#page-284-2) 0..1 [\[ECUC\\_TcpIp\\_00256\]](#page-284-3) [TcpIpTlsCipherCsmEncryptJobRef](#page-284-4) 0..1 [\[ECUC\\_TcpIp\\_00251\]](#page-284-5) [TcpIpTlsCipherCsmEncryptKeyRef](#page-285-0) 0..1 [\[ECUC\\_TcpIp\\_00252\]](#page-285-1) [TcpIpTlsCipherCsmMacGenerateJobRef](#page-285-2) 1 [\[ECUC\\_TcpIp\\_00258\]](#page-285-3) [TcpIpTlsCipherCsmMacGenerateKeyRef](#page-285-4) 1 [\[ECUC\\_TcpIp\\_00259\]](#page-285-5) [TcpIpTlsCipherCsmMacVerifyJobRef](#page-286-0) 1 [\[ECUC\\_TcpIp\\_00260\]](#page-286-1) [TcpIpTlsCipherCsmMacVerifyKeyRef](#page-286-2) 1 [\[ECUC\\_TcpIp\\_00261\]](#page-286-3) [TcpIpTlsCiphersuiteDefinitionRef](#page-286-4) 1 [\[ECUC\\_TcpIp\\_00250\]](#page-286-5) [TcpIpTlsConnectionHandshakeRef](#page-287-0) 1..\* [\[ECUC\\_TcpIp\\_00249\]](#page-287-1)

**phersuiteWorker** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**CipherKeyLength** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range** 1 .. 65535

c

**[ECUC\_TcpIp\_00238] Definition of EcucParamConfContainerDef TcpIpTlsCi-**

**Description** This container provides the jobs and keys necessary for TLS data transmission and

<span id="page-282-3"></span>**[ECUC\_TcpIp\_00254] Definition of EcucIntegerParamDef TcpIpTlsCipherAEAD-**

**Pre-compile time** X All Variants

**Description** Defines the key length for en- / decryption with authentication data (AEAD).

**Link time** –

**Post-build time** –

<span id="page-282-2"></span>5

283 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

<span id="page-283-1"></span>**[ECUC\_TcpIp\_00253] Definition of EcucIntegerParamDef TcpIpTlsCipherEncrypt**

**Pre-compile time** X All Variants

**Description** Defines the key length used for en- or decryption. The key length is valid for (symmetric) encryption and decryption.

**Link time** –

<span id="page-283-2"></span>**Post-build time** –

<span id="page-283-3"></span>**[ECUC\_TcpIp\_00257] Definition of EcucIntegerParamDef TcpIpTlsCipherMacKey**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

284 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Link time** –

**Post-build time** –

<span id="page-283-0"></span>AEADCipher is set to TRUE.

**Value Configuration Class**

c

c

c

**Length** d

**KeyLength** d

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsCipherMacKeyLength **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** EcucIntegerParamDef

**Description** Specifies the length of the MAC key

**Parameter Name** TcpIpTlsCipherEncryptKeyLength **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

dependency: This value shall only be set if the cipher uses AEAD. If such a worker is selected, then Csm\_AEADEncrypt() and Csm\_AEADDecrypt() shall be used and AEAD shall be supported. Required to be set when TcpIpTlsCipherDefinition/TcpIpTls

<span id="page-284-1"></span>**[ECUC\_TcpIp\_00255] Definition of EcucReferenceDef TcpIpTlsCipherCsmDe-**

<span id="page-284-0"></span>**Pre-compile time** X All Variants

**Description** Reference to a CSM job to perform the data decryption operation

**Link time** –

**Post-build time** –

<span id="page-284-3"></span>**[ECUC\_TcpIp\_00256] Definition of EcucReferenceDef TcpIpTlsCipherCsmDe-**

**Description** Reference to a CSM key associated to the CSM job that performs the data decryption

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform the data encryption operation

**Link time** –

**Post-build time** –

285 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-284-5"></span>**[ECUC\_TcpIp\_00251] Definition of EcucReferenceDef TcpIpTlsCipherCsmEn-**

<span id="page-284-4"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpTlsCipherCsmDecryptJobRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCipherCsmDecryptKeyRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCipherCsmEncryptJobRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** Symbolic name reference to CsmJob

<span id="page-284-2"></span>operation

**cryptJobRef** d

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**cryptJobRef** d

**Scope / Dependency** scope: local

**Value Configuration Class**

**cryptKeyRef** d

c

c

c

<span id="page-285-1"></span>**[ECUC\_TcpIp\_00252] Definition of EcucReferenceDef TcpIpTlsCipherCsmEn-**

**Description** Reference to a CSM key associated to the CSM job that performs the data encryption

**Link time** –

**Post-build time** –

<span id="page-285-3"></span>**[ECUC\_TcpIp\_00258] Definition of EcucReferenceDef TcpIpTlsCipherCsmMac**

<span id="page-285-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpTlsCipherCsmEncryptKeyRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCipherCsmMacGenerateJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCipherCsmMacGenerateKeyRef

**Type** Symbolic name reference to CsmKey

operation

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Description** Reference to a CSM job to perform the MAC generate operation

**Link time** –

**Post-build time** –

<span id="page-285-5"></span>**[ECUC\_TcpIp\_00259] Definition of EcucReferenceDef TcpIpTlsCipherCsmMac**

**Description** Reference to a CSM key associated to the CSM job that performs the MAC generate

**Link time** –

**Post-build time** –

<span id="page-285-4"></span>5

286 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

<span id="page-285-0"></span>operation

**cryptKeyRef** d

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**GenerateJobRef** d

**Value Configuration Class**

**GenerateKeyRef** d

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

<span id="page-286-0"></span>4

<span id="page-286-1"></span>**[ECUC\_TcpIp\_00260] Definition of EcucReferenceDef TcpIpTlsCipherCsmMac**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-286-3"></span>**[ECUC\_TcpIp\_00261] Definition of EcucReferenceDef TcpIpTlsCipherCsmMac**

**Description** Reference to a CSM key associated to the CSM job that performs the MAC verify

**Link time** –

**Post-build time** –

<span id="page-286-5"></span>**[ECUC\_TcpIp\_00250] Definition of EcucReferenceDef TcpIpTlsCiphersuiteDefi-**

<span id="page-286-4"></span>5

287 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsCipherCsmMacVerifyJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCipherCsmMacVerifyKeyRef

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCiphersuiteDefinitionRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Description** Reference to a ciphersuite definition container

**Type** Reference to [TcpIpTlsCiphersuiteDefinition](#page-277-1)

<span id="page-286-2"></span>operation

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Description** Reference to a CSM job to perform the MAC verify operation

**Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

c

c

c

**nitionRef** d

**VerifyJobRef** d

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**VerifyKeyRef** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

<span id="page-287-1"></span>**[ECUC\_TcpIp\_00249] Definition of EcucReferenceDef TcpIpTlsConnectionHand-**

**Description** References the container that contains the jobs and keys for handshake operation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

288 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

to choose the next unused during the handshake.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-287-0"></span>Referencing multiple handshake containers allow to share them between workers and

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsConnectionHandshakeRef **Parent Container** [TcpIpTlsCiphersuiteWorker](#page-282-1)

**Type** Reference to [TcpIpTlsHandshake](#page-289-1)

**Value Configuration Class**

c

c

**shakeRef** d

TcpIpTlsCsmPrfMacJobRef: EcucReferenceDef

TcpIpTlsCsmHashVerifyJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeCalcPubValJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeCalcSecretJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef: EcucReferenceDef

+reference +destination

TcpIpTlsCsmKeyExchangeEncryptJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeDecryptJobRef: EcucReferenceDef

**Figure 10.36: TcpIpTlsHandshake**

289 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCsmPRFSupportType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R24-11

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

TLS\_PRF\_CSM\_NO\_SUPPORT: EcucEnumerationLiteralDef

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+literal

+literal

+literal

+literal

TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT: EcucEnumerationLiteralDef

> TLS\_PRF\_CSM\_FULL\_SUPPORT: EcucEnumerationLiteralDef

> > TLS\_PRF\_NO\_SUPPORT: EcucEnumerationLiteralDef

<span id="page-289-0"></span>**10.2.55 TcpIpTlsHandshake**

**Container Name** TcpIpTlsHandshake **Parent Container** [TcpIpTlsCiphersuites](#page-274-1)

**shake** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**PRFSupportType** d

**Parameter Name** TcpIpTlsCsmPRFSupportType

**Type** EcucEnumerationParamDef **Range** TLS\_PRF\_CSM\_FULL\_

**Description** Specifies how the CSM job supports the PRF operation.

SUPPORT

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity** 0..1

c

**[ECUC\_TcpIp\_00239] Definition of EcucParamConfContainerDef TcpIpTlsHand-**

**Description** This container provides information that is needed to process a handshake. It contains

<span id="page-289-3"></span>**[ECUC\_TcpIp\_00264] Definition of EcucEnumerationParamDef TcpIpTlsCsm**

5

290 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-289-2"></span>–

**Parameter Name Multiplicity ECUC ID**

[TcpIpTlsCsmPRFSupportType](#page-289-2) 0..1 [\[ECUC\\_TcpIp\\_00264\]](#page-289-3) [TcpIpTlsCsmHashVerifyJobRef](#page-290-0) 1 [\[ECUC\\_TcpIp\\_00265\]](#page-290-1) [TcpIpTlsCsmKeyExchangeCalcPubValJobRef](#page-290-2) 0..1 [\[ECUC\\_TcpIp\\_00267\]](#page-290-3) [TcpIpTlsCsmKeyExchangeCalcSecretJobRef](#page-291-1) 0..1 [\[ECUC\\_TcpIp\\_00269\]](#page-291-2) [TcpIpTlsCsmKeyExchangeDecryptJobRef](#page-291-0) 0..1 [\[ECUC\\_TcpIp\\_00276\]](#page-291-3) [TcpIpTlsCsmKeyExchangeDecryptKeyRef](#page-292-1) 0..1 [\[ECUC\\_TcpIp\\_00277\]](#page-292-2) [TcpIpTlsCsmKeyExchangeEncryptJobRef](#page-292-0) 0..1 [\[ECUC\\_TcpIp\\_00274\]](#page-292-3) [TcpIpTlsCsmKeyExchangeEncryptKeyRef](#page-293-0) 0..1 [\[ECUC\\_TcpIp\\_00275\]](#page-293-2) [TcpIpTlsCsmKeyExchangeKeyRef](#page-293-1) 0..1 [\[ECUC\\_TcpIp\\_00268\]](#page-293-3) [TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef](#page-294-1) 0..1 [\[ECUC\\_TcpIp\\_00270\]](#page-294-2) [TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef](#page-294-0) 0..1 [\[ECUC\\_TcpIp\\_00271\]](#page-294-3) [TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef](#page-294-4) 0..1 [\[ECUC\\_TcpIp\\_00272\]](#page-294-5) [TcpIpTlsCsmKeyExchangeSignatureVerifyKeyRef](#page-295-0) 0..1 [\[ECUC\\_TcpIp\\_00273\]](#page-295-2) [TcpIpTlsCsmMasterSecretKeyRef](#page-295-1) 0..1 [\[ECUC\\_TcpIp\\_00266\]](#page-295-3) [TcpIpTlsCsmPrfMacJobRef](#page-296-0) 1 [\[ECUC\\_TcpIp\\_00262\]](#page-296-2) [TcpIpTlsCsmPrfMacKeyRef](#page-296-1) 1 [\[ECUC\\_TcpIp\\_00263\]](#page-296-3)

cryptographic for the ciphersuite and involved certificates.

<span id="page-289-1"></span>the appropriate references to jobs and keys of the CSM to perform the key exchange

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TLS\_PRF\_CSM\_NO\_SUPPORT – TLS\_PRF\_NO\_SUPPORT –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-290-1"></span>**[ECUC\_TcpIp\_00265] Definition of EcucReferenceDef TcpIpTlsCsmHashVerify**

**Description** Reference to a CSM job to perform the hash operation for the whole handshake.

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform the DH Key Exchange algorithm operation

**Link time** –

**Post-build time** –

<span id="page-290-2"></span>5

291 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-290-3"></span>**[ECUC\_TcpIp\_00267] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

**Pre-compile time** X All Variants

<span id="page-290-0"></span>**Pre-compile time** X All Variants

–

TLS\_PRF\_CSM\_INOUT\_ REDIRECT\_SUPPORT

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsCsmHashVerifyJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCsmKeyExchangeCalcPubValJobRef

**Type** Symbolic name reference to CsmJob

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**changeCalcPubValJobRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**JobRef** d

<span id="page-291-1"></span>4

<span id="page-291-2"></span>**[ECUC\_TcpIp\_00269] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only required if asynchronous job is used for key exchange calculation.

**Link time** – **Post-build time** –

**Description** Reference to a CSM job to perform the Key Exchange algorithm operation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-291-3"></span>**[ECUC\_TcpIp\_00276] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

**Description** Reference to a CSM job to perform data decryption, e.g. with RSA key exchange

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

292 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Parameter Name** TcpIpTlsCsmKeyExchangeCalcSecretJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCsmKeyExchangeDecryptJobRef

**Type** Symbolic name reference to CsmJob

<span id="page-291-0"></span>operation.

**changeCalcSecretJobRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity Configuration Class**

**changeDecryptJobRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-292-2"></span>**[ECUC\_TcpIp\_00277] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

**Description** Reference to a CSM key to perform data decryption, e.g. with RSA, used for exchange

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-292-3"></span>**[ECUC\_TcpIp\_00274] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

**Description** Reference to a CSM job to perform data encryption, e.g. with RSA key exchange

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

293 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**changeDecryptKeyRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity Configuration Class**

**changeEncryptJobRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Parameter Name** TcpIpTlsCsmKeyExchangeDecryptKeyRef

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCsmKeyExchangeEncryptJobRef

**Type** Symbolic name reference to CsmJob

<span id="page-292-0"></span>operation.

<span id="page-292-1"></span>operation.

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

<span id="page-293-2"></span>**[ECUC\_TcpIp\_00275] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

**Description** Reference to a CSM key to perform data encryption, e.g. with RSA, used for exchange

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-293-3"></span>**[ECUC\_TcpIp\_00268] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

<span id="page-293-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to a CSM key used for Diffie Hellman (DH) key exchange operation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

294 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**changeEncryptKeyRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**changeKeyRef** d

c

c

**Parameter Name** TcpIpTlsCsmKeyExchangeEncryptKeyRef

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCsmKeyExchangeKeyRef

**Type** Symbolic name reference to CsmKey

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-293-0"></span>operation.

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

<span id="page-294-2"></span>**[ECUC\_TcpIp\_00270] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

<span id="page-294-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to a CSM job to perform signature generation for DH operation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM key to perform signature generation for DH operation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform signature verification for DH operation

<span id="page-294-5"></span>**[ECUC\_TcpIp\_00272] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

<span id="page-294-4"></span>5

295 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-294-3"></span>**[ECUC\_TcpIp\_00271] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

<span id="page-294-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef

**changeSignatureGenerateJobRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**changeSignatureGenerateKeyRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**changeSignatureVerifyJobRef** d

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Type** Symbolic name reference to CsmKey

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Type** Symbolic name reference to CsmJob

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM key to perform signature verification for DH operation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is the reference to the master key that is calculated during the session.

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-295-3"></span>**[ECUC\_TcpIp\_00266] Definition of EcucReferenceDef TcpIpTlsCsmMasterSecret**

<span id="page-295-1"></span>5

296 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-295-2"></span>**[ECUC\_TcpIp\_00273] Definition of EcucReferenceDef TcpIpTlsCsmKeyEx-**

<span id="page-295-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**changeSignatureVerifyKeyRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**KeyRef** d

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureVerifyKeyRef

**Type** Symbolic name reference to CsmKey

**Parameter Name** TcpIpTlsCsmMasterSecretKeyRef

**Type** Symbolic name reference to CsmKey

**Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

4

<span id="page-296-2"></span>**[ECUC\_TcpIp\_00262] Definition of EcucReferenceDef TcpIpTlsCsmPrfMacJob**

<span id="page-296-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-296-3"></span>**[ECUC\_TcpIp\_00263] Definition of EcucReferenceDef TcpIpTlsCsmPrfMacKey**

**Description** Reference to a CSM key associated to the CSM job that performs the PRF hash

**Link time** –

**Post-build time** –

297 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job to perform the PRF hash operation

**Value Configuration Class**

c

c

c

**Ref** d

**Ref** d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsCsmPrfMacJobRef **Parent Container** [TcpIpTlsHandshake](#page-289-1)

**Parameter Name** TcpIpTlsCsmPrfMacKeyRef **Parent Container** [TcpIpTlsHandshake](#page-289-1)

<span id="page-296-1"></span>operation

**Type** Symbolic name reference to CsmKey

**Type** Symbolic name reference to CsmJob

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+destination

+destination

+destination

whose names are sent in the client's ClientHello message, if \*TcpIpTlsUseExtensionTrustedCAKeys\* is set to TRUE.

(from KeyM)

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsTrustedCAList: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-297-0"></span>**10.2.56 TcpIpTlsCertificateIdentity**

**Container Name** TcpIpTlsCertificateIdentity **Parent Container** [TcpIpTlsCiphersuites](#page-274-1)

+subContainer

**cateIdentity** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

TcpIpTlsServerNameIdentification: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpTlsTrustedCAListEntry: EcucReferenceDef

<span id="page-297-1"></span>requiresSymbolicNameValue = true

**Figure 10.37: TcpIpTlsCertificateIdentity**

**[ECUC\_TcpIp\_00240] Definition of EcucParamConfContainerDef TcpIpTlsCertifi-**

**Description** This container provides information about the certificates used for ciphersuites.

[TcpIpTlsTrustedCAList](#page-299-0) 0..1 This container contains references to trusted CA certificates,

298 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[TcpIpTlsServerNameIdentification](#page-298-1) 0..1 [\[ECUC\\_TcpIp\\_00278\]](#page-298-2) [TcpIpTlsCipherKeyMLocalCertificate](#page-298-0) 0..1 [\[ECUC\\_TcpIp\\_00286\]](#page-298-3) [TcpIpTlsCipherKeyMRemoteCertificate](#page-299-1) 0..1 [\[ECUC\\_TcpIp\\_00287\]](#page-299-2)

lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsCipherKeyMLocalCertificate: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsCipherKeyMRemoteCertificate: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-298-2"></span>**[ECUC\_TcpIp\_00278] Definition of EcucStringParamDef TcpIpTlsServerName**

<span id="page-298-1"></span>extension with the "TLS client hello" handshake message. The TLS server will check

**Description** Defines a server identification name. If present, the name will be added as an

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a KeyM certificate used to address the local certificate.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

299 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-298-3"></span>**[ECUC\_TcpIp\_00286] Definition of EcucReferenceDef TcpIpTlsCipherKeyMLocal**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required if TcpIpTlsConnectionType is TLS\_SERVER. Also required if TcpIpTlsConnectionType is TLS\_CLIENT and the server requests a bidirectional

for the name to identify the server certificate.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-298-0"></span>dependency: Only needed if server name authentication is used.

**Identification** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsCipherKeyMLocalCertificate

**Type** Symbolic name reference to KeyMCertificate

authentication.

**Parent Container** [TcpIpTlsCertificateIdentity](#page-297-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Certificate** d

**Type** EcucStringParamDef

**Parameter Name** TcpIpTlsServerNameIdentification **Parent Container** [TcpIpTlsCertificateIdentity](#page-297-1)

<span id="page-299-2"></span>**[ECUC\_TcpIp\_00287] Definition of EcucReferenceDef TcpIpTlsCipherKeyMRe-**

<span id="page-299-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This optional parameter is needed by the TLS\_CLIENT and is used to verify the certificate provided by the TLS\_SERVER. It is also required by the TLS\_ SERVER if bidirectional authentication will be requested. Otherwise, this parameter

<span id="page-299-0"></span>the client's ClientHello message, if \*TcpIpTlsUseExtensionTrustedCAKeys\* is set to

**Description** Reference to KeyM certificate container to reference the remote certificate.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_TcpIp\_00335] Definition of EcucParamConfContainerDef TcpIpTls**

**Description** This container contains references to trusted CA certificates, whose names are sent in

**Link time** –

**Post-build time** –

[TcpIpTlsTrustedCAListEntry](#page-300-0) 0..\* [\[ECUC\\_TcpIp\\_00336\]](#page-300-1)

300 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Parameter Name** TcpIpTlsCipherKeyMRemoteCertificate

**Type** Symbolic name reference to KeyMCertificate

can be omitted.

**Parent Container** [TcpIpTlsCertificateIdentity](#page-297-1)

**moteCertificate** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** TcpIpTlsTrustedCAList **Parent Container** [TcpIpTlsCertificateIdentity](#page-297-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

TRUE.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Multiplicity Configuration Class**

**Value Configuration Class**

**TrustedCAList** *Status:* DRAFT

c

d

c

<span id="page-300-1"></span>**[ECUC\_TcpIp\_00336] Definition of EcucReferenceDef TcpIpTlsTrustedCAListEn-**

**Description** Reference to a KeyM certificate of a root CA. The list is sent by the TLS client in the Client Hello's trusted\_ca\_keys extension

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

TcpIpTlsPresharedKeyIdentityHint: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPresharedKeyIdentity: EcucStringParamDef lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsPskGetClientKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPskGetServerKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPskGetKeyIdentityHintFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.38: TcpIpTlsPskIdentity**

301 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpTlsPresharedKeyCsmKeyRef: EcucReferenceDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

upperMultiplicity = 1 CsmKey:

<span id="page-300-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to KeyMCertificate

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

**try**

d

c

*Status:* DRAFT

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Parameter Name** TcpIpTlsTrustedCAListEntry **Parent Container** [TcpIpTlsTrustedCAList](#page-299-0)

AUTOSAR CP R24-11

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from Csm)

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 (from Csm)

+parameter

+destination

<span id="page-301-0"></span>**10.2.57 TcpIpTlsPskIdentity**

**Container Name** TcpIpTlsPskIdentity **Parent Container** [TcpIpTlsCiphersuites](#page-274-1)

**Parameter Name** TcpIpTlsPresharedKeyIdentity

**Parent Container** [TcpIpTlsPskIdentity](#page-301-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Identity** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Identity** d

**[ECUC\_TcpIp\_00241] Definition of EcucParamConfContainerDef TcpIpTlsPsk**

**Description** This container provides information about static definition of pre-shared keys. It is used

<span id="page-301-3"></span>**[ECUC\_TcpIp\_00284] Definition of EcucStringParamDef TcpIpTlsPresharedKey**

**Description** This item provides the key identification. The TLS client selects the pre-shared key

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

302 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

name back to the server.

**Parameter Name Multiplicity ECUC ID**

[TcpIpTlsPresharedKeyIdentity](#page-301-2) 0..1 [\[ECUC\\_TcpIp\\_00284\]](#page-301-3) [TcpIpTlsPresharedKeyIdentityHint](#page-302-0) 0..1 [\[ECUC\\_TcpIp\\_00279\]](#page-302-2) [TcpIpTlsPskGetClientKeyIdentityFunc](#page-302-1) 0..1 [\[ECUC\\_TcpIp\\_00281\]](#page-302-3) [TcpIpTlsPskGetKeyIdentityHintFunc](#page-303-0) 0..1 [\[ECUC\\_TcpIp\\_00283\]](#page-303-2) [TcpIpTlsPskGetServerKeyIdentityFunc](#page-303-1) 0..1 [\[ECUC\\_TcpIp\\_00282\]](#page-303-3) [TcpIpTlsPresharedKeyCsmKeyRef](#page-304-0) 0..1 [\[ECUC\\_TcpIp\\_00280\]](#page-304-1)

<span id="page-301-1"></span>during the handshake to negotiate pre-shared keys between a client and a server. Note: The callbacks for pre-shared keys are an alternative to the static definition. The callbacks allow to define the associated keys at runtime if pre-shared keys are used but no static definition is available. The container definition is used for static configuration.

<span id="page-301-2"></span>based on the identification hint provided by the server and returns the key identification

4

<span id="page-302-2"></span>**[ECUC\_TcpIp\_00279] Definition of EcucStringParamDef TcpIpTlsPresharedKey**

**Description** Provides the identity hint for a pre-shared key. This information is transmitted by the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ciphersuite defines pre-shared key but this parameter is not present.

information to select the pre-shared key.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-302-3"></span>**[ECUC\_TcpIp\_00281] Definition of EcucFunctionNameDef TcpIpTlsPskGetClient**

**Description** Defines the function name for the Up\_TlsClientGetPskIdentity() callback.

**Link time** –

<span id="page-302-1"></span>5

303 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Multiplicity Configuration Class Pre-compile time** X All Variants

dependency: The callback function < Up\_TlsClientGetPskIdentity> is used if the

<span id="page-302-0"></span>TLS Server to provide its identification to the TLS client. The TLS client uses the same

dependency: The callback function <Up\_TlsServerGetPskIdentityHint> is used if the

ciphersuite defines pre-shared key but this parameter is not present.

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsPresharedKeyIdentityHint

**Parent Container** [TcpIpTlsPskIdentity](#page-301-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsPskGetClientKeyIdentityFunc

**Parent Container** [TcpIpTlsPskIdentity](#page-301-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Value Configuration Class**

**KeyIdentityFunc** d

c

c

**IdentityHint** d

4

**Pre-compile time** X All Variants

<span id="page-303-0"></span>callback function will be used to query the key identification.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

case, the callback function will be used to query the key identity hint.

dependency: This definition is needed if a pre-shared key ciphersuite is used and Tcp IpTlsPresharedKeyGetKeyIdentityHint configuration parameter is not present. In this

<span id="page-303-2"></span>**[ECUC\_TcpIp\_00283] Definition of EcucFunctionNameDef TcpIpTlsPskGetKey**

**Description** Defines the function name for the Up\_TlsServerGetPskIdentityHint() callback.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-303-3"></span>**[ECUC\_TcpIp\_00282] Definition of EcucFunctionNameDef TcpIpTlsPskGet**

<span id="page-303-1"></span>5

304 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** Defines the function name for the Up\_TlsServerGetPskIdentity () callback.

dependency: This definition is needed if a pre-shared key ciphersuite is used and Tcp IpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**IdentityHintFunc** d

c

c

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsPskGetKeyIdentityHintFunc

**Parameter Name** TcpIpTlsPskGetServerKeyIdentityFunc

**Parent Container** [TcpIpTlsPskIdentity](#page-301-1)

**Type** EcucFunctionNameDef

**Parent Container** [TcpIpTlsPskIdentity](#page-301-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**ServerKeyIdentityFunc** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

callback function will be used to query the key identification.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Callback <Up\_Tls[Server|Client]GetPskIdentity> is used instead if this

<span id="page-304-1"></span>**[ECUC\_TcpIp\_00280] Definition of EcucReferenceDef TcpIpTlsPresharedKey**

**Description** Reference to a CSM key associated to the CSM job that performs the PRF hash

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

305 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

parameter is not present.

dependency: This definition is needed if a pre-shared key ciphersuite is used and Tcp IpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsPresharedKeyCsmKeyRef

**Type** Symbolic name reference to CsmKey

<span id="page-304-0"></span>operation

**Parent Container** [TcpIpTlsPskIdentity](#page-301-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**CsmKeyRef** d

TcpIpRemoteDeviceNum: EcucIntegerParamDef min = 1

TcpIpIpSecSpdCalloutFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpSecCalloutHeaderFile: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

+parameter

+parameter

+parameter

+subContainer

<span id="page-305-1"></span>**Figure 10.39: TcpIpIpSecConfig**

**[ECUC\_TcpIp\_00288] Definition of EcucParamConfContainerDef TcpIpIpSec**

306 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

TcpIpIpSecAuditEventCalloutFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSpdEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-305-0"></span>**10.2.58 TcpIpIpSecConfigSet**

**Container Name** TcpIpIpSecConfigSet

**Description** Specifies the IPsec configuration.

**Parameter Name Multiplicity ECUC ID**

[TcpIpIpSecAuditEventCalloutFunction](#page-306-0) 0..1 [\[ECUC\\_TcpIp\\_00292\]](#page-306-1) [TcpIpIpSecCalloutHeaderFile](#page-306-2) 0..1 [\[ECUC\\_TcpIp\\_00291\]](#page-306-3) [TcpIpIpSecSpdCalloutFunction](#page-307-0) 0..1 [\[ECUC\\_TcpIp\\_00290\]](#page-307-1) [TcpIpRemoteDeviceNum](#page-307-2) 1 [\[ECUC\\_TcpIp\\_00289\]](#page-307-3)

**Parent Container** [TcpIpConfig](#page-159-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**ConfigSet** d

transforms. This container is used to configure supported algorithms for ESP. The transform algorithm must be configured

transforms. This container is used to configure supported algorithms for AH. The transform algorithm must be configured

**Included Containers**

**CalloutFunction** d

c

c

**HeaderFile** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpIpSecAuditEventCalloutFunction

auditable event.

**Parent Container** [TcpIpIpSecConfigSet](#page-305-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpSecCalloutHeaderFile

**Parent Container** [TcpIpIpSecConfigSet](#page-305-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**Value Configuration Class**

[TcpIpEncryptionAlgorithm](#page-308-1) 0..\* Container for configuration of supported encryption algorithm

[TcpIpIntegrityAlgorithm](#page-313-0) 1..\* Container for configuration of supported integrity algorithm

<span id="page-306-1"></span>**[ECUC\_TcpIp\_00292] Definition of EcucFunctionNameDef TcpIpIpSecAuditEvent**

**Description** This parameter specifies the name of a callout function that will be called for each

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-306-3"></span>**[ECUC\_TcpIp\_00291] Definition of EcucStringParamDef TcpIpIpSecCallout**

**Description** This parameter specifies the name of the header file containing the definition for the

<span id="page-306-2"></span>5

307 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

functions specified in TcpIpIpSecSpdCalloutFunction and TcpIpIpSecAuditEvent

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

[TcpIpSpdEntry](#page-317-1) 1..\* Entry of the Security Policy Database (SPD).

in the Crypto module.

<span id="page-306-0"></span>in the Crypto module.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-307-1"></span>**[ECUC\_TcpIp\_00290] Definition of EcucFunctionNameDef TcpIpIpSecSpdCallout**

**Description** This parameter specifies the name of a callout function that shall be called for each Rx/

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Amount of remote clients which will negotiate a Security Association (SA).

<span id="page-307-3"></span>**[ECUC\_TcpIp\_00289] Definition of EcucIntegerParamDef TcpIpRemoteDevice**

<span id="page-307-2"></span>5

308 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-307-0"></span>Tx messag, after the IPsec has processed all corresponding SPD entries and has determined the policy. The callout function allows it to override the applied policy.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpSecSpdCalloutFunction

**Parent Container** [TcpIpIpSecConfigSet](#page-305-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** –

**Parameter Name** TcpIpRemoteDeviceNum **Parent Container** [TcpIpIpSecConfigSet](#page-305-1)

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Num** d

**Function** d

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

CsmJobId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

4

**Link time** –

**Post-build time** –

+parameter

+reference

**Pre-compile time** X All Variants

TcpIpCsmEncryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpCsmDecryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.40: TcpIpEncryptionAlgorithm**

**[ECUC\_TcpIp\_00317] Definition of EcucParamConfContainerDef TcpIpEncryp-**

<span id="page-308-1"></span>container is used to configure supported algorithms for ESP. The transform algorithm

**Description** Container for configuration of supported encryption algorithm transforms. This

must be configured in the Crypto module.

**Link time** –

**Post-build time** –

5

309 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

+reference +destination

TcpIpEncryptionTransformIdentifier: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES

+destination

lowerMultiplicity = 1 upperMultiplicity = 1

**Post-Build Variant Value** false

TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpEncryptionTransformJobPair: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-308-0"></span>**10.2.59 TcpIpEncryptionAlgorithm**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Container Name** TcpIpEncryptionAlgorithm **Parent Container** [TcpIpIpSecConfigSet](#page-305-1)

**tionAlgorithm** d

+subContainer

**Scope / Dependency** scope: local

**Value Configuration Class**

c

for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to be configured for each

4

[TcpIpEncryptionTransformJobPair](#page-310-1) 1..\* Container for storing the CSM integrity transform job references

<span id="page-309-1"></span>**[ECUC\_TcpIp\_00311] Definition of EcucEnumerationParamDef TcpIpEncryption**

**Description** Encryption algorithm transform identifier. Parameter values are defined as per IETF

TCPIP\_IPSEC\_TRANSFORM\_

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

5

310 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ENCR\_AES\_GCM\_8

ENCR\_BLOWFISH

Integrity Algorithm.

<span id="page-309-0"></span>–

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

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpEncryptionTransformIdentifier

RFC 7296 3.3.2

ENCR\_3DES

ENCR\_3IDEA

ENCR\_AES\_CBC

ENCR\_AES\_CCM\_8

ENCR\_AES\_CTR

**Parent Container** [TcpIpEncryptionAlgorithm](#page-308-1)

**Type** EcucEnumerationParamDef

[TcpIpEncryptionTransformIdentifier](#page-309-0) 1 [\[ECUC\\_TcpIp\\_00311\]](#page-309-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**TransformIdentifier** d

**Multiplicity** 1

c

**Range**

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

<span id="page-310-1"></span>authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to

**Pre-compile time** X All Variants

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

**Link time** –

**Post-build time** –

**[ECUC\_TcpIp\_00312] Definition of EcucParamConfContainerDef TcpIpEncryp-**

**Description** Container for storing the CSM integrity transform job references for performing

be configured for each Integrity Algorithm. 5

311 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

ENCR\_CAST

<span id="page-310-2"></span>ENCR\_DES

ENCR\_DES\_IV32

ENCR\_DES\_IV64

ENCR\_IDEA

ENCR\_NULL

ENCR\_RC5

**Default value** [TCPIP\\_IPSEC\\_TRANSFORM\\_ENCR\\_DES](#page-310-2)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-310-0"></span>**10.2.60 TcpIpEncryptionTransformJobPair**

**Container Name** TcpIpEncryptionTransformJobPair **Parent Container** [TcpIpEncryptionAlgorithm](#page-308-1)

**Value Configuration Class**

**tionTransformJobPair** d

c

4

<span id="page-311-1"></span>**[ECUC\_TcpIp\_00314] Definition of EcucReferenceDef TcpIpCsmDecryptJobRef**

**Description** The referenced Csm job is used for the execution of the CsmMacVerify primitive

**Link time** –

**Post-build time** –

<span id="page-311-3"></span>**[ECUC\_TcpIp\_00313] Definition of EcucReferenceDef TcpIpCsmEncryptJobRef**

**Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Link time** –

**Post-build time** –

5

312 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-311-0"></span>needed for this transform. Must be a valid decryption job of the parent type.

<span id="page-311-2"></span>needed for this transform. Must be a valid encryption job of the parent type.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[TcpIpCsmDecryptJobRef](#page-311-0) 1 [\[ECUC\\_TcpIp\\_00314\]](#page-311-1) [TcpIpCsmEncryptJobRef](#page-311-2) 1 [\[ECUC\\_TcpIp\\_00313\]](#page-311-3)

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false

**Parameter Name** TcpIpCsmDecryptJobRef

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpCsmEncryptJobRef

**Parent Container** [TcpIpEncryptionTransformJobPair](#page-310-1)

**Type** Symbolic name reference to CsmJob

**Parent Container** [TcpIpEncryptionTransformJobPair](#page-310-1)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

d

4

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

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

**Figure 10.41: TcpIpIntegrityAlgorithm**

**[ECUC\_TcpIp\_00294] Definition of EcucParamConfContainerDef TcpIpIntegrity**

313 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+parameter

CsmJobId: EcucIntegerParamDef

**Scope / Dependency** scope: local

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-312-0"></span>**10.2.61 TcpIpIntegrityAlgorithm**

**Algorithm** d

c

**Container Name** TcpIpIntegrityAlgorithm **Parent Container** [TcpIpIpSecConfigSet](#page-305-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**TransformIdentifier** d

**Multiplicity** 1

c

**Range**

**Description** Container for configuration of supported integrity algorithm transforms. This container

**Pre-compile time** X All Variants

configured in the Crypto module.

[TcpIpIntegrityTransformIdentifier](#page-313-1) 1 [\[ECUC\\_TcpIp\\_00307\]](#page-313-2)

[TcpIpIntegrityTransformJobPair](#page-314-1) 1..\* Container for storing the CSM integrity transform job references

<span id="page-313-2"></span>**[ECUC\_TcpIp\_00307] Definition of EcucEnumerationParamDef TcpIpIntegrity**

**Description** Integrity algorithm transform identifier. Parameter values are defined as per IETF RFC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_128\_GMAC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_192\_GMAC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_256\_GMAC

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_CMAC\_96

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_AES\_XCBC\_96

TCPIP\_IPSEC\_TRANSFORM\_

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_MD5\_128

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_MD5\_96

5

314 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

AUTH\_DES\_MAC

Integrity Algorithm.

<span id="page-313-1"></span>–

–

–

–

–

–

–

–

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** TcpIpIntegrityTransformIdentifier

7296 3.3.2

**Parent Container** [TcpIpIntegrityAlgorithm](#page-313-0)

**Type** EcucEnumerationParamDef

**Link time** –

**Post-build time** –

<span id="page-313-0"></span>is used to configure supported algorithms for AH. The transform algorithm must be

for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to be configured for each

4

–

–

<span id="page-314-2"></span>–

–

–

–

<span id="page-314-1"></span>authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to

**Pre-compile time** X All Variants

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA1\_160

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA1\_96

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA2\_256\_128

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA2\_384\_192

TCPIP\_IPSEC\_TRANSFORM\_ AUTH\_HMAC\_SHA2\_512\_256

TCPIP\_IPSEC\_TRANSFORM\_

**Link time** –

**Post-build time** –

**[ECUC\_TcpIp\_00308] Definition of EcucParamConfContainerDef TcpIpIntegrity**

**Description** Container for storing the CSM integrity transform job references for performing

be configured for each Integrity Algorithm.

**Link time** –

**Post-build time** –

[TcpIpCsmGenerateJobRef](#page-315-0) 1 [\[ECUC\\_TcpIp\\_00309\]](#page-315-1) [TcpIpCsmVerifyJobRef](#page-315-2) 1 [\[ECUC\\_TcpIp\\_00310\]](#page-315-3)

315 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

AUTH\_KPDK\_MD5

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-314-0"></span>**10.2.62 TcpIpIntegrityTransformJobPair**

**Container Name** TcpIpIntegrityTransformJobPair **Parent Container** [TcpIpIntegrityAlgorithm](#page-313-0)

**Value Configuration Class**

**TransformJobPair** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Default value** [TCPIP\\_IPSEC\\_TRANSFORM\\_AUTH\\_HMAC\\_SHA2\\_256\\_128](#page-314-2)

<span id="page-315-1"></span>**[ECUC\_TcpIp\_00309] Definition of EcucReferenceDef TcpIpCsmGenerateJobRef**

**Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Link time** –

**Post-build time** –

<span id="page-315-3"></span>**[ECUC\_TcpIp\_00310] Definition of EcucReferenceDef TcpIpCsmVerifyJobRef** d

**Description** The referenced Csm job is used for the execution of the CsmMacVerify primitive

**Link time** –

**Post-build time** –

316 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-315-0"></span>needed for this transform. Must be a valid MAC generate job of the parent type.

<span id="page-315-2"></span>needed for this transform. Must be a valid MAC verify job of the parent type.

**Pre-compile time** X All Variants

**Parameter Name** TcpIpCsmGenerateJobRef **Parent Container** [TcpIpIntegrityTransformJobPair](#page-314-1)

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpCsmVerifyJobRef

**Parent Container** [TcpIpIntegrityTransformJobPair](#page-314-1)

**Type** Symbolic name reference to CsmJob

d

c

c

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

+parameter

+parameter

+literal

+literal

+literal

+literal

**Figure 10.42: TcpIpSpdEntry**

317 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

upperMultiplicity = 1 TcpIpLocalIpAddrStart:

TcpIpRemPortRangeEnd: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSpdEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpProtocol: EcucEnumerationParamDef

lowerMultiplicity = 1

+parameter

TcpIpIpSecPolicy: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpIpSecPriority: EcucIntegerParamDef min = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

> EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpRemIpAddrStart: EcucStringParamDef lowerMultiplicity = 0

upperMultiplicity = 1 TCPIP\_PROTOCOL\_TCP:

lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpSecHeaderType: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_HDR\_AH AUTOSAR CP R24-11

TCPIP\_IPSEC\_POLICY\_DISCARD: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_HDR\_ESP: EcucEnumerationLiteralDef

TcpIpLocalPortRangeEnd: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0

> TcpIpLocalIpAddrEnd: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 TcpIpRemPortRangeStart:

+parameter

+parameter

+parameter

TCPIP\_IPSEC\_HDR\_AH: EcucEnumerationLiteralDef

+literal

+literal

+literal

TCPIP\_IPSEC\_HDR\_NONE: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_POLICY\_OPTIONAL: EcucEnumerationLiteralDef

<span id="page-317-0"></span>**10.2.63 TcpIpSpdEntry**

**Container Name** TcpIpSpdEntry **Parent Container** [TcpIpIpSecConfigSet](#page-305-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**HeaderType** d

**Range**

**Parameter Name** TcpIpIpSecHeaderType

**Type** EcucEnumerationParamDef

**Default value** [TCPIP\\_IPSEC\\_HDR\\_AH](#page-317-4)

**Description** Header type specifying the IPsec security mechanism.

**Parent Container** [TcpIpSpdEntry](#page-317-1)

**Multiplicity** 1

c

**Description** Entry of the Security Policy Database (SPD).

**Parameter Name Multiplicity ECUC ID**

d

**[ECUC\_TcpIp\_00293] Definition of EcucParamConfContainerDef TcpIpSpdEntry**

<span id="page-317-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[TcpIpIpSecHeaderType](#page-317-2) 1 [\[ECUC\\_TcpIp\\_00297\]](#page-317-3) [TcpIpIpSecPolicy](#page-318-1) 1 [\[ECUC\\_TcpIp\\_00295\]](#page-318-2) [TcpIpIpSecPriority](#page-318-0) 1 [\[ECUC\\_TcpIp\\_00296\]](#page-318-3) [TcpIpLocalIpAddrEnd](#page-319-0) 0..1 [\[ECUC\\_TcpIp\\_00301\]](#page-319-1) [TcpIpLocalIpAddrStart](#page-319-2) 0..1 [\[ECUC\\_TcpIp\\_00300\]](#page-319-3) [TcpIpLocalPortRangeEnd](#page-320-0) 0..1 [\[ECUC\\_TcpIp\\_00299\]](#page-320-1) [TcpIpLocalPortRangeStart](#page-320-2) 0..1 [\[ECUC\\_TcpIp\\_00298\]](#page-320-3) [TcpIpProtocol](#page-321-0) 1 [\[ECUC\\_TcpIp\\_00306\]](#page-321-1) [TcpIpRemIpAddrEnd](#page-321-2) 0..1 [\[ECUC\\_TcpIp\\_00303\]](#page-321-3) [TcpIpRemIpAddrStart](#page-321-4) 0..1 [\[ECUC\\_TcpIp\\_00302\]](#page-321-5) [TcpIpRemPortRangeEnd](#page-322-0) 0..1 [\[ECUC\\_TcpIp\\_00305\]](#page-322-1) [TcpIpRemPortRangeStart](#page-322-2) 0..1 [\[ECUC\\_TcpIp\\_00304\]](#page-322-3)

<span id="page-317-3"></span>**[ECUC\_TcpIp\_00297] Definition of EcucEnumerationParamDef TcpIpIpSec**

<span id="page-317-2"></span>TCPIP\_IPSEC\_HDR\_AH – TCPIP\_IPSEC\_HDR\_ESP –

TCPIP\_IPSEC\_HDR\_NONE –

<span id="page-317-4"></span>5

318 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

<span id="page-318-2"></span>**[ECUC\_TcpIp\_00295] Definition of EcucEnumerationParamDef TcpIpIpSecPolicy**

–

–

–

–

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-318-1"></span>TCPIP\_IPSEC\_POLICY\_

TCPIP\_IPSEC\_POLICY\_

TCPIP\_IPSEC\_POLICY\_

TCPIP\_IPSEC\_POLICY\_

**Link time** –

**Post-build time** –

<span id="page-318-3"></span>**[ECUC\_TcpIp\_00296] Definition of EcucIntegerParamDef TcpIpIpSecPriority** d

**Description** Priority of the SPD entry. The processing of entries is based on priority, starting with

319 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-318-0"></span>the highest priority "0". The first matching SPD entry defines the policy.

BYPASS

DISCARD

OPTIONAL

PROTECT

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpSecPolicy **Parent Container** [TcpIpSpdEntry](#page-317-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpSecPriority **Parent Container** [TcpIpSpdEntry](#page-317-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Policy for usage of IPsec.

**Type** EcucEnumerationParamDef

**Value Configuration Class**

c

d

**Range**

c

c

<span id="page-319-1"></span>**[ECUC\_TcpIp\_00301] Definition of EcucStringParamDef TcpIpLocalIpAddrEnd** d

<span id="page-319-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-319-2"></span>**Post-build time** –

<span id="page-319-3"></span>**[ECUC\_TcpIp\_00300] Definition of EcucStringParamDef TcpIpLocalIpAddrStart**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

320 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** TcpIpLocalIpAddrEnd **Parent Container** [TcpIpSpdEntry](#page-317-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpLocalIpAddrStart **Parent Container** [TcpIpSpdEntry](#page-317-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Start value of the local IP address range.

**Value Configuration Class**

c

d

c

**Description** End value of the remote IP address range.

<span id="page-320-1"></span>**[ECUC\_TcpIp\_00299] Definition of EcucIntegerParamDef TcpIpLocalPortRange**

<span id="page-320-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-320-2"></span>**Post-build time** –

<span id="page-320-3"></span>**[ECUC\_TcpIp\_00298] Definition of EcucIntegerParamDef TcpIpLocalPortRange**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

321 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**End** d

c

c

**Start** d

**Parameter Name** TcpIpLocalPortRangeEnd

**Type** EcucIntegerParamDef

**Description** End value of the local port range.

**Parent Container** [TcpIpSpdEntry](#page-317-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpLocalPortRangeStart

**Type** EcucIntegerParamDef

**Description** Start value of the local port range.

**Parent Container** [TcpIpSpdEntry](#page-317-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

<span id="page-321-1"></span>**[ECUC\_TcpIp\_00306] Definition of EcucEnumerationParamDef TcpIpProtocol** d

**Description** Relevant IP protocol. Note: As specified in IETF Rfc 4301 section 6, ICMP error

TCPIP\_PROTOCOL\_ANY – TCPIP\_PROTOCOL\_ICMP – TCPIP\_PROTOCOL\_TCP –

TCPIP\_PROTOCOL\_UDP –

**Link time** –

<span id="page-321-2"></span>**Post-build time** –

<span id="page-321-3"></span>**[ECUC\_TcpIp\_00303] Definition of EcucStringParamDef TcpIpRemIpAddrEnd** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-321-5"></span>**[ECUC\_TcpIp\_00302] Definition of EcucStringParamDef TcpIpRemIpAddrStart** d

<span id="page-321-4"></span>5

322 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

applies to ICMP non-error messages. (Echo reply/response).

**Pre-compile time** X All Variants

<span id="page-321-0"></span>messages will always be BYPASSed. The policy for TCPIP\_PROTOCOL\_ICMP only

**Parameter Name** TcpIpProtocol **Parent Container** [TcpIpSpdEntry](#page-317-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpRemIpAddrStart **Parent Container** [TcpIpSpdEntry](#page-317-1)

**Description** Start value of the remote IP address range.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpRemIpAddrEnd **Parent Container** [TcpIpSpdEntry](#page-317-1)

**Type** EcucStringParamDef

**Description** End value of the remote IP address range.

**Value Configuration Class**

**Range**

c

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-322-0"></span>**Post-build time** –

<span id="page-322-1"></span>**[ECUC\_TcpIp\_00305] Definition of EcucIntegerParamDef TcpIpRemPortRange**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-322-3"></span>**[ECUC\_TcpIp\_00304] Definition of EcucIntegerParamDef TcpIpRemPortRange**

<span id="page-322-2"></span>5

323 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** TcpIpRemPortRangeEnd

**Type** EcucIntegerParamDef

**Description** End value of the remote port range.

**Parent Container** [TcpIpSpdEntry](#page-317-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpRemPortRangeStart

**Description** Start value of the remote port range.

**Parent Container** [TcpIpSpdEntry](#page-317-1)

**Multiplicity** 0..1

**Value Configuration Class**

c

c

**Start** d

**End** d

**Type** EcucStringParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+container

+container

<span id="page-323-1"></span>**Figure 10.43: IKE**

+container

+container

IKEGeneral: EcucParamConfContainerDef

IKEConnections: EcucParamConfContainerDef

IKETransforms: EcucParamConfContainerDef

IKECertificates: EcucParamConfContainerDef

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

IKE: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**[ECUC\_IKE\_00001] Definition of EcucModuleDef IKE** d

**Description** Description for the Internet Key Exchange.

**Container Name Multiplicity Scope / Dependency**

[IKEGeneral](#page-324-1) 1 General module settings.

[IKECertificates](#page-373-1) 1 Container for configuration of IKE certificates. [IKEConnections](#page-334-1) 1 Container for configuration of IKE connections.

[IKETransforms](#page-357-1) 1 Container for configuration of IKE transforms.

324 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Supported Config Variants** VARIANT-PRE-COMPILE

**Type** EcucIntegerParamDef

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-323-0"></span>**10.2.64 IKE**

**Included Containers**

**Module Name** IKE

**Post-Build Variant Support** false

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

structures memory is statically allocated. Use the parameters in this container to minimize the used memory. But, configuring too

low maximum values might result in unsuccessful deserializations of received IKE messages.

(from Csm)

TcpIpSocketOwner: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIp)

c

IKEGeneral: EcucParamConfContainerDef

<span id="page-324-0"></span>**10.2.65 IKEGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** IKEGeneral **Parent Container** [IKE](#page-323-1)

**Description** General module settings.

IKEVersionInfoApi: EcucBooleanParamDef defaultValue = false

IKERandomJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

IKETcpIpSocketOwner: EcucReferenceDef requiresSymbolicNameValue = true

<span id="page-324-1"></span>**Figure 10.44: IKEGeneral**

IKEMessageFormat: EcucParamConfContainerDef

**[ECUC\_IKE\_00002] Definition of EcucParamConfContainerDef IKEGeneral** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[IKEVersionInfoApi](#page-325-0) 1 [\[ECUC\\_IKE\\_00008\]](#page-325-1) [IKEHashJobRef](#page-325-2) 1 [\[ECUC\\_IKE\\_00009\]](#page-325-3) [IKERandomJobRef](#page-325-4) 1 [\[ECUC\\_IKE\\_00010\]](#page-325-5) [IKETcpIpSocketOwner](#page-326-1) 1 [\[ECUC\\_IKE\\_00011\]](#page-326-2)

[IKEMessageFormat](#page-326-3) 1 In order to deserialize the byte stream of IKE messages to data

325 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

+reference

+parameter

+reference

IKEHashJobRef: EcucReferenceDef requiresSymbolicNameValue = true

<span id="page-325-1"></span>**[ECUC\_IKE\_00008] Definition of EcucBooleanParamDef IKEVersionInfoApi** d

**Description** Pre-processor switch to enable and disable availability of the API IKE\_GetVersionInfo(). • True: API IKE\_GetVersionInfo() is available. • False: API IKE\_GetVersionInfo() is not available.

<span id="page-325-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-325-3"></span>**[ECUC\_IKE\_00009] Definition of EcucReferenceDef IKEHashJobRef** d

**Description** The referenced crypto job is used to calculate the SHA-1 hash of the Subject Public

<span id="page-325-5"></span>**[ECUC\_IKE\_00010] Definition of EcucReferenceDef IKERandomJobRef** d

**Link time** –

**Post-build time** –

5

326 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-325-4"></span>**Pre-compile time** X All Variants

**Description** The referenced crypto job is used for random number generation.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-325-2"></span>Key Info element needed for the encoding of the certification authorities.

**Parameter Name** IKEVersionInfoApi **Parent Container** [IKEGeneral](#page-324-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEHashJobRef **Parent Container** [IKEGeneral](#page-324-1)

**Scope / Dependency** scope: local

**Parameter Name** IKERandomJobRef **Parent Container** [IKEGeneral](#page-324-1)

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

<span id="page-326-1"></span>4

**Link time** – **Post-build time** –

<span id="page-326-2"></span>**[ECUC\_IKE\_00011] Definition of EcucReferenceDef IKETcpIpSocketOwner** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_IKE\_00012] Definition of EcucParamConfContainerDef IKEMessageFor-**

**Description** In order to deserialize the byte stream of IKE messages to data structures memory is

**Link time** –

**Post-build time** –

327 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

of received IKE messages.

<span id="page-326-3"></span>statically allocated. Use the parameters in this container to minimize the used memory. But, configuring too low maximum values might result in unsuccessful deserializations

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [IKEGeneral](#page-324-1)

**Scope / Dependency** scope: local

<span id="page-326-0"></span>**10.2.66 IKEMessageFormat**

**Container Name** IKEMessageFormat

**Parent Container** [IKEGeneral](#page-324-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** IKETcpIpSocketOwner

**Description** The ID of the socket user.

**Type** Symbolic name reference to [TcpIpSocketOwner](#page-242-1)

c

c

**mat** d

**Included Parameters**

**No Included Containers**

**Parameter Name** IKEMaxAttributesPerTransform

**Description** The maximum number of attributes a transform may contain.

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Transform** d

c

c

**Parameter Name Multiplicity ECUC ID**

[IKEMaxAttributesPerTransform](#page-327-0) 1 [\[ECUC\\_IKE\\_00014\]](#page-327-1) [IKEMaxCertPayloadsPerMessage](#page-328-0) 1 [\[ECUC\\_IKE\\_00020\]](#page-328-1) [IKEMaxCertreqPayloadsPerMessage](#page-328-2) 1 [\[ECUC\\_IKE\\_00021\]](#page-328-3) [IKEMaxDeletePayloadsPerMessage](#page-329-0) 1 [\[ECUC\\_IKE\\_00022\]](#page-329-1) [IKEMaxInitMessageSize](#page-329-2) 1 [\[ECUC\\_IKE\\_00024\]](#page-329-3) [IKEMaxNonceSize](#page-330-0) 1 [\[ECUC\\_IKE\\_00023\]](#page-330-1) [IKEMaxNotifyPayloadsPerMessage](#page-330-2) 1 [\[ECUC\\_IKE\\_00019\]](#page-330-3) [IKEMaxPayloadsPerMessage](#page-331-0) 1 [\[ECUC\\_IKE\\_00018\]](#page-331-1) [IKEMaxProposalsPerSaPayload](#page-331-2) 1 [\[ECUC\\_IKE\\_00015\]](#page-331-3) [IKEMaxSpisPerDeletePayload](#page-332-0) 1 [\[ECUC\\_IKE\\_00017\]](#page-332-1) [IKEMaxTrafficSelectorsPerTsPayload](#page-332-2) 1 [\[ECUC\\_IKE\\_00016\]](#page-332-3) [IKEMaxTransformsPerProp](#page-333-0) 1 [\[ECUC\\_IKE\\_00013\]](#page-333-1)

<span id="page-327-1"></span>**[ECUC\_IKE\_00014] Definition of EcucIntegerParamDef IKEMaxAttributesPer**

<span id="page-327-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

328 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-328-1"></span>**[ECUC\_IKE\_00020] Definition of EcucIntegerParamDef IKEMaxCertPayloadsPer**

<span id="page-328-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The maximum number of Certificate payloads an IKE message may contain.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-328-2"></span>**Post-build time** –

<span id="page-328-3"></span>**[ECUC\_IKE\_00021] Definition of EcucIntegerParamDef IKEMaxCertreqPayloads**

**Description** The maximum number of Certificate Request payloads an IKE message may contain.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

329 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** IKEMaxCertPayloadsPerMessage

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**PerMessage** d

c

c

**Range** 1 .. 4 **Default value** 4 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEMaxCertreqPayloadsPerMessage

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 4 **Default value** 4 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Message** d

<span id="page-329-1"></span>**[ECUC\_IKE\_00022] Definition of EcucIntegerParamDef IKEMaxDeletePayloads**

<span id="page-329-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The maximum number of Delete payloads an IKE message may contain.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-329-2"></span>**Post-build time** –

<span id="page-329-3"></span>**[ECUC\_IKE\_00024] Definition of EcucIntegerParamDef IKEMaxInitMessageSize**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

330 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name** IKEMaxDeletePayloadsPerMessage

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** IKEMaxInitMessageSize **Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Range** 256 .. 3000 **Default value** 512 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** The maximum size of incoming IKE\_INIT messages.

**PerMessage** d

<span id="page-330-1"></span>**[ECUC\_IKE\_00023] Definition of EcucIntegerParamDef IKEMaxNonceSize** d

**Description** The maximum size of incoming nonces. Must be be at least 32 bytes and at least half

<span id="page-330-0"></span>the key size of the largest configured pseudorandom function (PRF).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-330-2"></span>**Post-build time** –

**Description** The maximum number of Notify payloads an IKE message may contain.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

331 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-330-3"></span>**[ECUC\_IKE\_00019] Definition of EcucIntegerParamDef IKEMaxNotifyPayloads**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** IKEMaxNonceSize **Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**PerMessage** d

c

c

**Range** 32 .. 512 **Default value** 64 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEMaxNotifyPayloadsPerMessage

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 10 **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-331-1"></span>**[ECUC\_IKE\_00018] Definition of EcucIntegerParamDef IKEMaxPayloadsPerMes-**

<span id="page-331-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-331-2"></span>**Post-build time** –

**Description** The maximum number of proposals a SA payload may contain.

<span id="page-331-3"></span>**[ECUC\_IKE\_00015] Definition of EcucIntegerParamDef IKEMaxProposalsPerSa**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

332 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The maximum number of payloads an IKE message may contain.

**Parameter Name** IKEMaxPayloadsPerMessage

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Payload** d

**Range** 1 .. 20 **Default value** 20 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEMaxProposalsPerSaPayload

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 5 **Default value** 5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**sage** d

<span id="page-332-1"></span>**[ECUC\_IKE\_00017] Definition of EcucIntegerParamDef IKEMaxSpisPerDelete**

<span id="page-332-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-332-2"></span>**Post-build time** –

<span id="page-332-3"></span>**[ECUC\_IKE\_00016] Definition of EcucIntegerParamDef IKEMaxTrafficSelectors**

**Description** The maximum number of traffic selectors a Traffic Selector payload may contain.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

333 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The maximum number of SPIs a Delete payload may contain.

**Payload** d

**Parameter Name** IKEMaxSpisPerDeletePayload

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**PerTsPayload** d

c

c

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEMaxTrafficSelectorsPerTsPayload

**Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 2 **Default value** 2 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-333-1"></span>**[ECUC\_IKE\_00013] Definition of EcucIntegerParamDef IKEMaxTransformsPer**

<span id="page-333-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

EcucIntegerParamDef min = 1 max = 10

EcucIntegerParamDef min = 0 max = 255

IKERetransmitBase: EcucFloatParamDef min = 1 max = 2

EcucFloatParamDef min = 0.1 max = 60

IKEConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.45: IKEConnections**

334 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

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

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

EcucParamConfContainerDef IKEMaxNumFragments:

+parameter

+parameter

+parameter

+parameter

+subContainer

**Description** The maximum number of transforms a proposal may contain.

**Prop** d

**Parameter Name** IKEMaxTransformsPerProp **Parent Container** [IKEMessageFormat](#page-326-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 1 .. 5 **Default value** 5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

IKEConnections:

<span id="page-334-0"></span>**10.2.67 IKEConnections**

<span id="page-334-1"></span>**Container Name** IKEConnections

**Description** Container for configuration of IKE connections.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IKEConnectionTimeout **Parent Container** [IKEConnections](#page-334-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [1 .. 60] **Default value** 30 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name Multiplicity ECUC ID**

[IKEConnectionTimeout](#page-334-2) 1 [\[ECUC\\_IKE\\_00055\]](#page-334-3) [IKEFragmentSize](#page-335-0) 1 [\[ECUC\\_IKE\\_00049\]](#page-335-1) [IKELocalPort](#page-335-2) 1 [\[ECUC\\_IKE\\_00051\]](#page-335-3) [IKEMaxNumFragments](#page-336-0) 1 [\[ECUC\\_IKE\\_00048\]](#page-336-1) [IKEReassemblingTimeout](#page-336-2) 1 [\[ECUC\\_IKE\\_00054\]](#page-336-3) [IKERetransmitBase](#page-337-0) 1 [\[ECUC\\_IKE\\_00052\]](#page-337-1) [IKERetransmitTimeout](#page-337-2) 1 [\[ECUC\\_IKE\\_00053\]](#page-337-3) [IKERetransmitTries](#page-337-4) 1 [\[ECUC\\_IKE\\_00050\]](#page-337-5)

[IKEConnection](#page-340-1) 1..\* Container for configuration of IKE connection.

<span id="page-334-3"></span>**[ECUC\_IKE\_00055] Definition of EcucFloatParamDef IKEConnectionTimeout** d

<span id="page-334-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Timeout for etsablishing a connection in order to handle a "half open" state.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

335 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parent Container** [IKE](#page-323-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

d

**[ECUC\_IKE\_00003] Definition of EcucParamConfContainerDef IKEConnections**

<span id="page-335-1"></span>**[ECUC\_IKE\_00049] Definition of EcucIntegerParamDef IKEFragmentSize** d

**Description** The maximum size of IKE fragment messages when fragmentation is used. The

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-335-2"></span>**Post-build time** –

<span id="page-335-3"></span>**[ECUC\_IKE\_00051] Definition of EcucIntegerParamDef IKELocalPort** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

336 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-335-0"></span>resulting buffer size for subsequent fragment messages is (Number of Fragments \* Fragment Size). This fragment size is the maximum IP datagram size, used for both RX

**Parameter Name** IKEFragmentSize **Parent Container** [IKEConnections](#page-334-1)

**Type** EcucIntegerParamDef

**Range** 576 .. 4096 **Default value** 1280 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKELocalPort **Parent Container** [IKEConnections](#page-334-1)

**Range** 0 .. 65535 **Default value** 500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** The local port is the UDP port to listen to.

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

and TX.

<span id="page-336-1"></span>**[ECUC\_IKE\_00048] Definition of EcucIntegerParamDef IKEMaxNumFragments** d

**Description** The maximum number of fragment messages into which the an IKE message might be

Used for both RX and TX and affects size of TX buffer.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-336-3"></span>**[ECUC\_IKE\_00054] Definition of EcucFloatParamDef IKEReassemblingTimeout**

**Description** The timeout for reassembling a fragmented message. All fragments of a message must

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

337 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-336-2"></span>be received within this interval, Otherwise all so far received fragments are discarded.

<span id="page-336-0"></span>divided. If this value is set to 1, fragmentation is not supported. The resulting buffer size for subsequent fragment messages is (Number of Fragments \* Fragment Size).

**Parameter Name** IKEMaxNumFragments **Parent Container** [IKEConnections](#page-334-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Range** 1 .. 10 **Default value** 3 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEReassemblingTimeout

**Parent Container** [IKEConnections](#page-334-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0.1 .. 60] **Default value** 0.5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-337-1"></span>**[ECUC\_IKE\_00052] Definition of EcucFloatParamDef IKERetransmitBase** d

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-337-2"></span>**Post-build time** –

<span id="page-337-3"></span>**[ECUC\_IKE\_00053] Definition of EcucFloatParamDef IKERetransmitTimeout** d

**Description** The base used for calculation of the exponantioal back-off of the retransmit timeouts.

<span id="page-337-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-337-5"></span>**[ECUC\_IKE\_00050] Definition of EcucIntegerParamDef IKERetransmitTries** d

<span id="page-337-4"></span>5

338 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The maximum number of retransmits of a request before giving up.

**Parameter Name** IKERetransmitBase **Parent Container** [IKEConnections](#page-334-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Range** [1 .. 2] **Default value** 1.3 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [1 .. 60] **Default value** 1.5 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKERetransmitTries **Parent Container** [IKEConnections](#page-334-1)

**Parameter Name** IKERetransmitTimeout **Parent Container** [IKEConnections](#page-334-1)

**Type** EcucFloatParamDef

**Description** The initial retransmit timeout.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

339 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIp)

IKECertificate: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 65534

IKEChildSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

IKEIkeSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKESignatureAuthenticationVariant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from Csm)

IKEConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKERemotePort: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 500

IKERemoteAddress: EcucStringParamDef

+parameter

+parameter

+parameter

+reference

+reference

+reference

+parameter

+subContainer

+reference

+reference

EcucFloatParamDef min = 0 max = 1000000000

IKEIkeMarginTime: EcucFloatParamDef min = 10 max = 1000000000 defaultValue = 600

IKETcpIpLocalAddressRef: EcucReferenceDef requiresSymbolicNameValue = true

IKETrustAnchorCertificateRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IKESession: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> IKEECUPreSharedKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> IKERemotePreSharedKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.46: IKEConnection**

340 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEECUCertificateRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IKEAutostart: EcucBooleanParamDef defaultValue = true

IKEConnectionId: EcucIntegerParamDef min = 0 max = 4294967295

> EcucFloatParamDef min = 0 max = 1000000000 defaultValue = 86400

> > +destination

+subContainer

+subContainer

+destination

+destination

+destination

+destination

+subContainer

IKEDpdDelay: defaultValue = 0

+parameter

+parameter

defaultValue = 30 IKEIkeLifetime:

+parameter

<span id="page-340-0"></span>**10.2.68 IKEConnection**

**Container Name** IKEConnection **Parent Container** [IKEConnections](#page-334-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Parameter Name** IKEAutostart **Parent Container** [IKEConnection](#page-340-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

c

**Description** Container for configuration of IKE connection.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-340-2"></span>the module.

**Multiplicity Configuration Class Pre-compile time** X All Variants

[IKESession](#page-346-1) 1..255 Container for configuration of IKE session.

<span id="page-340-3"></span>**[ECUC\_IKE\_00058] Definition of EcucBooleanParamDef IKEAutostart** d

**Description** If enabled, IKE wil automatically initiate an IKE SA on this connection after start-up of

5

341 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[IKEAutostart](#page-340-2) 1 [\[ECUC\\_IKE\\_00058\]](#page-340-3) [IKEConnectionId](#page-341-0) 1 [\[ECUC\\_IKE\\_00060\]](#page-341-1) [IKEDpdDelay](#page-341-2) 1 [\[ECUC\\_IKE\\_00063\]](#page-341-3) [IKEIkeLifetime](#page-342-0) 1 [\[ECUC\\_IKE\\_00064\]](#page-342-1) [IKEIkeMarginTime](#page-342-2) 1 [\[ECUC\\_IKE\\_00065\]](#page-342-3) [IKERemoteAddress](#page-343-0) 1 [\[ECUC\\_IKE\\_00059\]](#page-343-1) [IKERemotePort](#page-343-2) 1 [\[ECUC\\_IKE\\_00057\]](#page-343-3) [IKEECUCertificateRef](#page-344-0) 0..1 [\[ECUC\\_IKE\\_00067\]](#page-344-1) [IKEECUPreSharedKeyRef](#page-344-2) 0..1 [\[ECUC\\_IKE\\_00088\]](#page-344-3) [IKERemotePreSharedKeyRef](#page-344-4) 0..1 [\[ECUC\\_IKE\\_00089\]](#page-344-5) [IKETcpIpLocalAddressRef](#page-345-0) 1 [\[ECUC\\_IKE\\_00066\]](#page-345-1) [IKETrustAnchorCertificateRef](#page-345-2) 0..1 [\[ECUC\\_IKE\\_00068\]](#page-345-3)

**[ECUC\_IKE\_00056] Definition of EcucParamConfContainerDef IKEConnection** d

**Link time** –

**Post-build time** –

<span id="page-340-1"></span>**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

<span id="page-341-0"></span>**Post-build time** –

<span id="page-341-1"></span>**[ECUC\_IKE\_00060] Definition of EcucIntegerParamDef IKEConnectionId** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the interval in which Dead Peer Detection (DPD) packets shall be sent in the

<span id="page-341-2"></span>absence of other traffic Set to 0 to disable sending DPD packets.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

342 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-341-3"></span>**[ECUC\_IKE\_00063] Definition of EcucFloatParamDef IKEDpdDelay** d

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Parameter Name** IKEConnectionId **Parent Container** [IKEConnection](#page-340-1)

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEDpdDelay **Parent Container** [IKEConnection](#page-340-1)

**Type** EcucFloatParamDef **Range** [0 .. 1000000000]

**Multiplicity** 1

**Default value** 30 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Identifier of the connection.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

4

**Description** Specifies the time after which an IKE SA is terminated. Set to 0 if IKE SA never expires.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-342-2"></span>**Post-build time** –

<span id="page-342-3"></span>**[ECUC\_IKE\_00065] Definition of EcucFloatParamDef IKEIkeMarginTime** d

**Description** Specifies how many seconds before expiry an IKE SA should be renegotiated.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

343 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-342-0"></span>**Link time** – **Post-build time** –

<span id="page-342-1"></span>**[ECUC\_IKE\_00064] Definition of EcucFloatParamDef IKEIkeLifetime** d

**Scope / Dependency** scope: local

**Parameter Name** IKEIkeLifetime **Parent Container** [IKEConnection](#page-340-1)

**Type** EcucFloatParamDef **Range** [0 .. 1000000000]

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** 86400 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEIkeMarginTime **Parent Container** [IKEConnection](#page-340-1)

**Type** EcucFloatParamDef **Range** [10 .. 1000000000]

**Multiplicity** 1

**Default value** 600 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-343-1"></span>**[ECUC\_IKE\_00059] Definition of EcucStringParamDef IKERemoteAddress** d

**Description** The remote address is the IP address of the ECU which a IKE connection shall be established with, e.g. 192.168.50.101.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-343-3"></span>**[ECUC\_IKE\_00057] Definition of EcucIntegerParamDef IKERemotePort** d

**Description** The remote port is the UDP port of the ECU which a IKE connection shall be

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

344 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-343-2"></span>established with.

<span id="page-343-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** IKERemoteAddress **Parent Container** [IKEConnection](#page-340-1)

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** IKERemotePort **Parent Container** [IKEConnection](#page-340-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535 **Default value** 500 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

<span id="page-344-1"></span>**[ECUC\_IKE\_00067] Definition of EcucReferenceDef IKEECUCertificateRef** d

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-344-2"></span>**Post-build time** –

<span id="page-344-3"></span>**[ECUC\_IKE\_00088] Definition of EcucReferenceDef IKEECUPreSharedKeyRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-344-5"></span>**[ECUC\_IKE\_00089] Definition of EcucReferenceDef IKERemotePreSharedKey**

**Description** The referenced key is the key which is used to identify the remote ECU during the IKE

<span id="page-344-4"></span>5

345 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

connection setup.

**Description** The ECU certificate is the end-entity certificate. The referenced certificate is the ECU

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-344-0"></span>certificate which cortains the public key used for authentication during the IKE

**Parameter Name** IKEECUCertificateRef **Parent Container** [IKEConnection](#page-340-1)

**Type** Reference to [IKECertificate](#page-375-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEECUPreSharedKeyRef

**Description** The ECU's pre-shared key.

**Type** Symbolic name reference to CsmKey

**Parent Container** [IKEConnection](#page-340-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IKEConnection](#page-340-1)

**Multiplicity** 0..1

**Parameter Name** IKERemotePreSharedKeyRef

connection setup.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-345-0"></span>**Post-build time** –

<span id="page-345-1"></span>**[ECUC\_IKE\_00066] Definition of EcucReferenceDef IKETcpIpLocalAddressRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-345-3"></span>**[ECUC\_IKE\_00068] Definition of EcucReferenceDef IKETrustAnchorCertificate**

**Description** The referenced certificate is the Trust Anchor certificate which is used to identify the

**Link time** –

**Post-build time** –

5

346 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-345-2"></span>trusted Certification Authorities during the IKE connection setup.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to CsmKey

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKETcpIpLocalAddressRef

**Description** IP address table identifier assigned by TCP/IP stack.

**Type** Symbolic name reference to [TcpIpLocalAddr](#page-230-0)

**Parent Container** [IKEConnection](#page-340-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IKEConnection](#page-340-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** IKETrustAnchorCertificateRef

**Type** Reference to [IKECertificate](#page-375-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

4

**Link time** –

**Post-build time** –

**[ECUC\_IKE\_00069] Definition of EcucParamConfContainerDef IKESession** d

**Link time** –

**Post-build time** –

[IKEChildSaProposal](#page-347-1) 1..65536 Container for configuration of IKE Authentication Header (AH) or

[IKEIkeSaProposal](#page-350-1) 1..\* Container for configuration of IKE IKE Security Association

Proposals.

Proposal. [IKESignatureAuthenticationVariant](#page-353-1) 1..\* Defining variants for the IKEv2 Authentication Method "Digitial Signature".

347 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

Encapsulating Security Payload (ESP) Security Association

<span id="page-346-1"></span>**Pre-compile time** X All Variants

**Value Configuration Class**

<span id="page-346-0"></span>**10.2.69 IKESession**

c

**Scope / Dependency** scope: local

**Container Name** IKESession **Parent Container** [IKEConnection](#page-340-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Description** Container for configuration of IKE session.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

IKE\_PROTOCOL\_AH: EcucEnumerationLiteralDef

IKE\_PROTOCOL\_ESP: EcucEnumerationLiteralDef

+literal

+literal

+destination

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from TcpIpIpSec) TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from TcpIpIpSec)

IKEChildSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

<span id="page-347-0"></span>**10.2.70 IKEChildSaProposal**

**Container Name** IKEChildSaProposal

**Parent Container** [IKESession](#page-346-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**posal** d

IKESecurityProtocol: EcucEnumerationParamDef defaultValue = IKE\_PROTOCOL\_AH

IKEUseExtendedSequenceNumbers: EcucBooleanParamDef defaultValue = true

+reference +destination

**Figure 10.47: IKEChildSaProposal**

**[ECUC\_IKE\_00070] Definition of EcucParamConfContainerDef IKEChildSaPro-**

<span id="page-347-1"></span>Security Payload (ESP) Security Association Proposals.

**Pre-compile time** X All Variants

**Description** Container for configuration of IKE Authentication Header (AH) or Encapsulating

**Link time** –

**Post-build time** –

348 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Parameter Name Multiplicity ECUC ID**

[IKESecurityProtocol](#page-348-0) 1 [\[ECUC\\_IKE\\_00074\]](#page-348-1) [IKEUseExtendedSequenceNumbers](#page-348-2) 1 [\[ECUC\\_IKE\\_00075\]](#page-348-3) [IKEEncrTransformRef](#page-349-0) 0..1 [\[ECUC\\_IKE\\_00077\]](#page-349-1) [IKEIntegTransformRef](#page-349-2) 1 [\[ECUC\\_IKE\\_00076\]](#page-349-3)

IKEIntegTransformRef: EcucReferenceDef

IKEEncrTransformRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

<span id="page-348-1"></span>**[ECUC\_IKE\_00074] Definition of EcucEnumerationParamDef IKESecurityProto-**

**Description** The security protocol (i.e., AH or ESP) to be used for this Child SA.

<span id="page-348-4"></span><span id="page-348-0"></span>IKE\_PROTOCOL\_ESP –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-348-2"></span>**Post-build time** –

<span id="page-348-3"></span>**[ECUC\_IKE\_00075] Definition of EcucBooleanParamDef IKEUseExtendedSe-**

**Description** Whether this Child SA should use Extended Sequence Numbers (ESN), i.e., 64-Bit instead of 32-Bit sequence numbers.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

349 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**col** d

c

c

**Parameter Name** IKESecurityProtocol **Parent Container** [IKEChildSaProposal](#page-347-1)

**Type** EcucEnumerationParamDef

**Default value** [IKE\\_PROTOCOL\\_AH](#page-348-4)

**Range** IKE\_PROTOCOL\_AH –

**Parameter Name** IKEUseExtendedSequenceNumbers

**Parent Container** [IKEChildSaProposal](#page-347-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**quenceNumbers** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-349-1"></span>**[ECUC\_IKE\_00077] Definition of EcucReferenceDef IKEEncrTransformRef** d

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-349-2"></span>**Post-build time** –

<span id="page-349-3"></span>**[ECUC\_IKE\_00076] Definition of EcucReferenceDef IKEIntegTransformRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

350 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The referenced Integrity Algorithm is added to this proposal.

<span id="page-349-0"></span>Leave empty for AH and ESP in authentication-only mode.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The referenced Encryption Algorithm is added to this proposal.

**Parameter Name** IKEEncrTransformRef **Parent Container** [IKEChildSaProposal](#page-347-1)

**Type** Reference to [TcpIpEncryptionAlgorithm](#page-308-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEIntegTransformRef **Parent Container** [IKEChildSaProposal](#page-347-1)

**Type** Reference to [TcpIpIntegrityAlgorithm](#page-313-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEIkeSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-350-0"></span>**10.2.71 IKEIkeSaProposal**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** IKEIkeSaProposal **Parent Container** [IKESession](#page-346-1)

d

c

IKEEncrTransformRef: EcucReferenceDef

+reference +destination

+reference +destination

IKEPrfTransformRef: EcucReferenceDef

IKEIntegTransformRef: EcucReferenceDef

+reference

IKEDhTransformRef: EcucReferenceDef

**Figure 10.48: IKEIkeSaProposal**

**[ECUC\_IKE\_00071] Definition of EcucParamConfContainerDef IKEIkeSaProposal**

<span id="page-350-1"></span>**Pre-compile time** X All Variants

**Description** Container for configuration of IKE IKE Security Association Proposal.

**Parameter Name Multiplicity ECUC ID**

[IKEDhTransformRef](#page-351-0) 1 [\[ECUC\\_IKE\\_00082\]](#page-351-1) [IKEEncrTransformRef](#page-351-2) 1 [\[ECUC\\_IKE\\_00079\]](#page-351-3) [IKEIntegTransformRef](#page-351-4) 1 [\[ECUC\\_IKE\\_00081\]](#page-351-5) [IKEPrfTransformRef](#page-352-0) 1 [\[ECUC\\_IKE\\_00080\]](#page-352-1)

**Link time** –

**Post-build time** –

351 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+reference +destination

<span id="page-351-1"></span>**[ECUC\_IKE\_00082] Definition of EcucReferenceDef IKEDhTransformRef** d

**Description** The referenced Diffie-Hellman Group Transform is added to this proposal.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-351-2"></span>**Post-build time** –

<span id="page-351-3"></span>**[ECUC\_IKE\_00079] Definition of EcucReferenceDef IKEEncrTransformRef** d

**Description** The referenced Encryption Algorithm Transform is added to this proposal.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-351-5"></span>**[ECUC\_IKE\_00081] Definition of EcucReferenceDef IKEIntegTransformRef** d

<span id="page-351-4"></span>5

352 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The referenced Integrity Algorithm Transform is added to this proposal.

<span id="page-351-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** IKEDhTransformRef **Parent Container** [IKEIkeSaProposal](#page-350-1)

**Type** Reference to [IKEDhTransform](#page-360-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Parameter Name** IKEIntegTransformRef **Parent Container** [IKEIkeSaProposal](#page-350-1)

**Type** Reference to [IKEIntegTransform](#page-368-0)

**Parameter Name** IKEEncrTransformRef **Parent Container** [IKEIkeSaProposal](#page-350-1)

**Type** Reference to [IKEEncrTransform](#page-364-0)

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-352-0"></span>**Post-build time** –

<span id="page-352-1"></span>**[ECUC\_IKE\_00080] Definition of EcucReferenceDef IKEPrfTransformRef** d

**Description** The referenced Pseudorandom Function Transform is added to this proposal.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

353 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEPrfTransformRef **Parent Container** [IKEIkeSaProposal](#page-350-1)

**Type** Reference to [IKEPrfTransform](#page-371-0)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

IKE\_SIGNATURE\_RSA\_ENCRYPTION: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_RSASSA\_PSS: EcucEnumerationLiteralDef

> IKE\_HASH\_ALGO\_SHA1: EcucEnumerationLiteralDef

IKE\_HASH\_ALGO\_SHA2\_256: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

(from Csm)

+destination

IKE\_HASH\_ALGO\_SHA2\_384: EcucEnumerationLiteralDef

IKE\_HASH\_ALGO\_SHA2\_512: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_ECDSA: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_DSA: EcucEnumerationLiteralDef

IKESignatureAuthenticationVariant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKESignatureAlgorithm: EcucEnumerationParamDef defaultValue = IKE\_SIGNATURE\_ECDSA

IKEHashAlgorithm: EcucEnumerationParamDef defaultValue = IKE\_HASH\_ALGO\_SHA1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

<span id="page-353-0"></span>**10.2.72 IKESignatureAuthenticationVariant**

**Container Name** IKESignatureAuthenticationVariant

**thenticationVariant** d

**Parent Container** [IKESession](#page-346-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

IKESignatureLength: EcucIntegerParamDef min = 64 max = 1024 defaultValue = 96

> IKESignatureGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

IKESignatureVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.49: IKESignatureAuthenticationVariant**

**[ECUC\_IKE\_00072] Definition of EcucParamConfContainerDef IKESignatureAu-**

**Pre-compile time** X All Variants

**Description** Defining variants for the IKEv2 Authentication Method "Digitial Signature".

**Link time** –

**Post-build time** –

<span id="page-353-1"></span>5

354 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

4

<span id="page-354-1"></span>**[ECUC\_IKE\_00084] Definition of EcucEnumerationParamDef IKEHashAlgorithm**

**Parameter Name Multiplicity ECUC ID**

[IKEHashAlgorithm](#page-354-0) 1 [\[ECUC\\_IKE\\_00084\]](#page-354-1) [IKESignatureAlgorithm](#page-355-0) 1 [\[ECUC\\_IKE\\_00083\]](#page-355-1) [IKESignatureLength](#page-355-2) 1 [\[ECUC\\_IKE\\_00085\]](#page-355-3) [IKESignatureGenerateJobRef](#page-356-0) 1 [\[ECUC\\_IKE\\_00086\]](#page-356-1) [IKESignatureVerifyJobRef](#page-356-2) 1 [\[ECUC\\_IKE\\_00087\]](#page-356-3)

**Description** Pre-hashing Algorithm. Please adapt to the referenced Csm jobs.

<span id="page-354-2"></span><span id="page-354-0"></span>IKE\_HASH\_ALGO\_SHA1 – IKE\_HASH\_ALGO\_SHA2\_256 – IKE\_HASH\_ALGO\_SHA2\_384 –

IKE\_HASH\_ALGO\_SHA2\_512 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

355 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** IKEHashAlgorithm

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [IKESignatureAuthenticationVariant](#page-353-1)

**Type** EcucEnumerationParamDef

**Default value** [IKE\\_HASH\\_ALGO\\_SHA1](#page-354-2)

c

d

**Range**

c

<span id="page-355-1"></span>**[ECUC\_IKE\_00083] Definition of EcucEnumerationParamDef IKESignatureAlgo-**

**rithm** d

**Range**

c

c

**Parameter Name** IKESignatureAlgorithm

**Type** EcucEnumerationParamDef

**Default value** [IKE\\_SIGNATURE\\_ECDSA](#page-355-4)

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKESignatureLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 64 .. 1024 **Default value** 96 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IKESignatureAuthenticationVariant](#page-353-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [IKESignatureAuthenticationVariant](#page-353-1)

**Description** Signature Algorithm. Please adapt to the referenced Csm jobs.

IKE\_SIGNATURE\_RSA\_

ENCRYPTION

<span id="page-355-0"></span>IKE\_SIGNATURE\_DSA – IKE\_SIGNATURE\_ECDSA – IKE\_SIGNATURE\_RSASSA\_PSS –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-355-3"></span>**[ECUC\_IKE\_00085] Definition of EcucIntegerParamDef IKESignatureLength** d

**Description** The length of a signature generated by the configured generation job and verified by

E.g. 64 for ECDSA-256 or 96 for ECDSA-386.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

356 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-355-2"></span>the configured verification job.

<span id="page-355-4"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-356-1"></span>**[ECUC\_IKE\_00086] Definition of EcucReferenceDef IKESignatureGenerateJob**

**Description** The referenced Csm job is used for the execution of the CsmSignatureGenerate primitive needed for this transform.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-356-3"></span>**[ECUC\_IKE\_00087] Definition of EcucReferenceDef IKESignatureVerifyJobRef** d

**Description** The referenced Csm job is used for the execution of the CsmSignatureVerify primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

357 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-356-2"></span>needed for this transform.

<span id="page-356-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** IKESignatureGenerateJobRef **Parent Container** [IKESignatureAuthenticationVariant](#page-353-1)

**Type** Symbolic name reference to CsmJob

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

**Parameter Name** IKESignatureVerifyJobRef

**Parent Container** [IKESignatureAuthenticationVariant](#page-353-1)

**Type** Symbolic name reference to CsmJob

**Ref** d

c

c

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

<span id="page-357-1"></span>**Figure 10.50: IKETransforms**

**[ECUC\_IKE\_00004] Definition of EcucParamConfContainerDef IKETransforms** d

[IKEDhTransform](#page-360-1) 1..\* Container for configuration of Diffie-Hellman Group Transform. [IKEEncrTransform](#page-364-0) 1..\* Container for configuration of Encryption Algorithm Transform. [IKEIntegTransform](#page-368-0) 1..\* Container for configuration of Integrity Algorithm Transform. [IKEPrfTransform](#page-371-0) 1..\* Container for configuration of Pseudorandom Function

Transform.

358 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+subContainer

+subContainer

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKETransforms: EcucParamConfContainerDef

<span id="page-357-0"></span>**10.2.73 IKETransforms**

**Container Name** IKETransforms

**Description** Container for configuration of IKE transforms.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [IKE](#page-323-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from Csm)

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 (from Csm)

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_DH\_256\_BIT\_RANDOM\_ECP\_GROUP

IKEKeyRef: EcucReferenceDef requiresSymbolicNameValue = true +reference +destination

+parameter +parameter

**Figure 10.51: IKEDhTransform**

359 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKE\_TRANSFORM\_DH\_768\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_1536\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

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

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP\_WITH\_160\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_WITH\_224\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_WITH\_256\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

**Figure 10.52: IKEEDhTransformIKETransformId**

360 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+literal

IKE\_TRANSFORM\_DH\_6144\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_8192\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP224R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP256R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP384R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP512R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_CURVE25519: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_CURVE448: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-360-0"></span>**10.2.74 IKEDhTransform**

**Container Name** IKEDhTransform **Parent Container** [IKETransforms](#page-357-1)

**Parameter Name** IKETransformId **Parent Container** [IKEDhTransform](#page-360-1)

**Multiplicity** 1

**Description** Diffie-Hellman Group Transform ID.

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

d

c

**Range**

**[ECUC\_IKE\_00028] Definition of EcucParamConfContainerDef IKEDhTransform**

<span id="page-360-1"></span>**Pre-compile time** X All Variants

**Description** Container for configuration of Diffie-Hellman Group Transform.

**Parameter Name Multiplicity ECUC ID**

[IKETransformId](#page-360-2) 1 [\[ECUC\\_IKE\\_00038\]](#page-360-3) [IKEKeyRef](#page-362-0) 1 [\[ECUC\\_IKE\\_00039\]](#page-362-1)

<span id="page-360-2"></span>IKE\_TRANSFORM\_DH\_1024\_

IKE\_TRANSFORM\_DH\_1024\_ BIT\_MODP\_GROUP\_ WITH\_160\_BIT\_PRIME\_ ORDER\_SUBGROUP

IKE\_TRANSFORM\_DH\_1536\_

IKE\_TRANSFORM\_DH\_192\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_2048\_

IKE\_TRANSFORM\_DH\_2048\_ BIT\_MODP\_GROUP\_ WITH\_224\_BIT\_PRIME\_ ORDER\_SUBGROUP

5

361 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

**Link time** –

**Post-build time** –

<span id="page-360-3"></span>**[ECUC\_IKE\_00038] Definition of EcucEnumerationParamDef IKETransformId** d

–

–

–

–

–

–

4

–

–

<span id="page-361-0"></span>–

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

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

362 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKE\_TRANSFORM\_DH\_2048\_ BIT\_MODP\_GROUP\_ WITH\_256\_BIT\_PRIME\_ ORDER\_SUBGROUP

IKE\_TRANSFORM\_DH\_224\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_256\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_3072\_

IKE\_TRANSFORM\_DH\_384\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_4096\_

IKE\_TRANSFORM\_DH\_521\_ BIT\_RANDOM\_ECP\_GROUP

IKE\_TRANSFORM\_DH\_6144\_

IKE\_TRANSFORM\_DH\_768\_ BIT\_MODP\_GROUP

IKE\_TRANSFORM\_DH\_8192\_

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

BIT\_MODP\_GROUP

IKE\_TRANSFORM\_DH\_ BRAINPOOLP224R1

IKE\_TRANSFORM\_DH\_ BRAINPOOLP256R1

IKE\_TRANSFORM\_DH\_ BRAINPOOLP384R1

IKE\_TRANSFORM\_DH\_ BRAINPOOLP512R1

IKE\_TRANSFORM\_DH\_

IKE\_TRANSFORM\_DH\_

**Default value** [IKE\\_TRANSFORM\\_DH\\_256\\_BIT\\_RANDOM\\_ECP\\_GROUP](#page-361-0)

CURVE25519

CURVE448

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

CsmJobId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

+destination

<span id="page-362-1"></span>**[ECUC\_IKE\_00039] Definition of EcucReferenceDef IKEKeyRef** d

<span id="page-362-0"></span>needed for this transform.

**Type** Symbolic name reference to CsmKey

**Description** The referenced Csm key is used for the execution of key management functions

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

+reference

+parameter

IKEKeyLength: EcucIntegerParamDef min = 0 max = 255 defaultValue = 16

**Figure 10.53: IKEEncrTransform**

363 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IKEDecryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

IKEEncryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

**Parameter Name** IKEKeyRef **Parent Container** [IKEDhTransform](#page-360-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_ENCR\_AES\_CBC

+parameter

IKE\_TRANSFORM\_ENCR\_DES\_IV64: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_CBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_DES: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_3DES: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_RC5: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_IDEA: EcucEnumerationLiteralDef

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

IKE\_TRANSFORM\_ENCR\_CAST: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_BLOWFISH: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_3IDEA: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_DES\_IV32: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_16: EcucEnumerationLiteralDef

IKETransformId: EcucEnumerationParamDef

+parameter

+literal +literal

**Figure 10.54: IKEEncrTransformIKETransformId**

**[ECUC\_IKE\_00025] Definition of EcucParamConfContainerDef IKEEncrTrans-**

364 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKE\_TRANSFORM\_ENCR\_AES\_CTR: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CHACHA20\_POLY1305: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CTR: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_8: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_12: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_16: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_8: EcucEnumerationLiteralDef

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

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_12: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_16: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_8: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_12: EcucEnumerationLiteralDef

<span id="page-363-0"></span>**10.2.75 IKEEncrTransform**

**form** d

**Container Name** IKEEncrTransform **Parent Container** [IKETransforms](#page-357-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** IKEKeyLength **Parent Container** [IKEEncrTransform](#page-364-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 16 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKETransformId **Parent Container** [IKEEncrTransform](#page-364-0)

**Description** Encryption Algorithm Transform ID.

c

c

**Description** Container for configuration of Encryption Algorithm Transform.

**Parameter Name Multiplicity ECUC ID**

[IKEKeyLength](#page-364-1) 1 [\[ECUC\\_IKE\\_00030\]](#page-364-2) [IKETransformId](#page-364-3) 1 [\[ECUC\\_IKE\\_00029\]](#page-364-4) [IKEDecryptJobRef](#page-366-0) 1 [\[ECUC\\_IKE\\_00032\]](#page-366-1) [IKEEncryptJobRef](#page-366-2) 1 [\[ECUC\\_IKE\\_00031\]](#page-366-3)

<span id="page-364-2"></span>**[ECUC\_IKE\_00030] Definition of EcucIntegerParamDef IKEKeyLength** d

<span id="page-364-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-364-4"></span>**[ECUC\_IKE\_00029] Definition of EcucEnumerationParamDef IKETransformId** d

<span id="page-364-3"></span>5

365 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Description** The key length of the encryption algorithm in bytes.

**Link time** –

**Post-build time** –

<span id="page-364-0"></span>**Pre-compile time** X All Variants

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

IKE\_TRANSFORM\_ENCR\_3DES –

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

IKE\_TRANSFORM\_ENCR\_AES\_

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

IKE\_TRANSFORM\_ENCR\_IDEA –

IKE\_TRANSFORM\_ENCR\_RC5 –

**Link time** –

**Post-build time** –

**Link time** –

5

366 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IKE\_TRANSFORM\_ENCR\_DES\_

IKE\_TRANSFORM\_ ENCR\_3IDEA

<span id="page-365-0"></span>CBC

CCM\_12

CCM\_16

CCM\_8

GCM\_12

GCM\_16

GCM\_8

BLOWFISH

CAMELLIA\_CBC

CAMELLIA\_CTR

IV32

IV64

**Default value** [IKE\\_TRANSFORM\\_ENCR\\_AES\\_CBC](#page-365-0)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

CTR

**Multiplicity** 1

**Range**

**Type** EcucEnumerationParamDef

4

**Description** The referenced Csm job is used for the execution of the CsmDecrypt primitive needed

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

<span id="page-366-1"></span>**[ECUC\_IKE\_00032] Definition of EcucReferenceDef IKEDecryptJobRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-366-3"></span>**[ECUC\_IKE\_00031] Definition of EcucReferenceDef IKEEncryptJobRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

367 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-366-2"></span>for this transform.

**Type** Symbolic name reference to CsmJob

**Description** The referenced Csm job is used for the execution of the CsmEncrypt primitive needed

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-366-0"></span>for this transform.

**Type** Symbolic name reference to CsmJob

**Scope / Dependency** scope: local

**Parameter Name** IKEDecryptJobRef **Parent Container** [IKEEncrTransform](#page-364-0)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEEncryptJobRef **Parent Container** [IKEEncrTransform](#page-364-0)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_96: EcucEnumerationLiteralDef

+destination

IKEGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

IKEVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

+literal

+literal

+literal

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_DES\_MAC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_KPDK\_MD5: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_AES\_XCBC\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_128: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_160: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_256\_128: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_384\_192: EcucEnumerationLiteralDef

+literal

+literal

**Figure 10.55: IKEIntegTransform**

**[ECUC\_IKE\_00027] Definition of EcucParamConfContainerDef IKEIntegTrans-**

368 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+literal

+literal

+literal

+literal

+literal

+literal

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_512\_256: EcucEnumerationLiteralDef

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

<span id="page-367-0"></span>**10.2.76 IKEIntegTransform**

**form** d

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96 AUTOSAR CP R24-11

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

**Container Name** IKEIntegTransform **Parent Container** [IKETransforms](#page-357-1)

**Parameter Name** IKETransformId **Parent Container** [IKEIntegTransform](#page-368-0)

**Multiplicity** 1

**Description** Integrity Algorithm Transform ID.

<span id="page-368-3"></span>CMAC\_96

XCBC\_96

MAC

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Range**

**Description** Container for configuration of Integrity Algorithm Transform.

**Parameter Name Multiplicity ECUC ID**

[IKETransformId](#page-368-1) 1 [\[ECUC\\_IKE\\_00037\]](#page-368-2) [IKEGenerateJobRef](#page-369-0) 1 [\[ECUC\\_IKE\\_00036\]](#page-369-1) [IKEVerifyJobRef](#page-369-2) 1 [\[ECUC\\_IKE\\_00035\]](#page-369-3)

<span id="page-368-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-368-2"></span>**[ECUC\_IKE\_00037] Definition of EcucEnumerationParamDef IKETransformId** d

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

<span id="page-368-1"></span>IKE\_TRANSFORM\_AUTH\_AES\_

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

5

369 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

HMAC\_MD5\_128

HMAC\_MD5\_96

HMAC\_SHA1\_96

KPDK\_MD5

**Default value** [IKE\\_TRANSFORM\\_AUTH\\_AES\\_CMAC\\_96](#page-368-3)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-369-1"></span>**[ECUC\_IKE\_00036] Definition of EcucReferenceDef IKEGenerateJobRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-369-3"></span>**[ECUC\_IKE\_00035] Definition of EcucReferenceDef IKEVerifyJobRef** d

<span id="page-369-2"></span>needed for this transform.

**Value Configuration Class Pre-compile time** X All Variants

**Description** The referenced Csm job is used for the execution of the CsmMacVerify primitive

**Link time** –

**Post-build time** –

5

370 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

<span id="page-369-0"></span>needed for this transform.

**Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEGenerateJobRef **Parent Container** [IKEIntegTransform](#page-368-0)

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEVerifyJobRef **Parent Container** [IKEIntegTransform](#page-368-0)

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

IKE\_TRANSFORM\_PRF\_HMAC\_MD5: EcucEnumerationLiteralDef

+destination

IKE\_TRANSFORM\_PRF\_HMAC\_SHA1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_TIGER: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_AES128\_XCBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_384: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_512: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_AES128\_CMAC: EcucEnumerationLiteralDef

4

IKEJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+literal

+literal

+literal

+literal

+literal

**Figure 10.56: IKEPrfTransform**

**[ECUC\_IKE\_00026] Definition of EcucParamConfContainerDef IKEPrfTransform**

371 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

+literal

+literal

+literal

**Link time** – **Post-build time** –

+reference

**Scope / Dependency** scope: local

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256

+parameter

<span id="page-370-0"></span>**10.2.77 IKEPrfTransform**

d

c

**Container Name** IKEPrfTransform **Parent Container** [IKETransforms](#page-357-1)

**Parameter Name** IKETransformId **Parent Container** [IKEPrfTransform](#page-371-0)

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Description** Pseudorandom Function Transform ID.

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Range**

**Description** Container for configuration of Pseudorandom Function Transform.

**Parameter Name Multiplicity ECUC ID**

[IKETransformId](#page-371-1) 1 [\[ECUC\\_IKE\\_00033\]](#page-371-2) [IKEJobRef](#page-372-0) 1 [\[ECUC\\_IKE\\_00034\]](#page-372-1)

<span id="page-371-1"></span>IKE\_TRANSFORM\_PRF\_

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

5

372 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

AES128\_CMAC

AES128\_XCBC

MD5

SHA1

<span id="page-371-3"></span>SHA2\_256

SHA2\_384

SHA2\_512

TIGER

**Default value** [IKE\\_TRANSFORM\\_PRF\\_HMAC\\_SHA2\\_256](#page-371-3)

**Link time** –

**Post-build time** –

<span id="page-371-2"></span>**[ECUC\_IKE\_00033] Definition of EcucEnumerationParamDef IKETransformId** d

–

–

–

–

–

–

–

–

**Pre-compile time** X All Variants

<span id="page-371-0"></span>**Pre-compile time** X All Variants

4

**Description** The referenced Csm job is used for the execution of the CsmMacGenerate primitive

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

373 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

<span id="page-372-1"></span>**[ECUC\_IKE\_00034] Definition of EcucReferenceDef IKEJobRef** d

<span id="page-372-0"></span>needed for this transform.

**Type** Symbolic name reference to CsmJob

**Scope / Dependency** scope: local

**Parameter Name** IKEJobRef **Parent Container** [IKEPrfTransform](#page-371-0)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

AUTOSAR CP R24-11

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 (from Csm)

IKEIssuerCertificateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

KEIdentityCertificateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+parameter

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+destination

+reference

+destination

IKECertificateBufferRef: EcucReferenceDef lowerMultiplicity = 2 upperMultiplicity = 2 requiresSymbolicNameValue = true

> IKECertificate: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 65534

> > +destination

<span id="page-373-1"></span>**Figure 10.57: IKECertificates**

**[ECUC\_IKE\_00005] Definition of EcucParamConfContainerDef IKECertificates** d

374 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

IKEMaxSubjectNameSize: EcucIntegerParamDef min = 32 max = 1024 defaultValue = 256

+subContainer

+reference

+parameter

+parameter

IKEMaxPublicKeyLength: EcucIntegerParamDef min = 64 max = 4096 defaultValue = 96

IKECertificates: EcucParamConfContainerDef

<span id="page-373-0"></span>**10.2.78 IKECertificates**

**Container Name** IKECertificates

**Description** Container for configuration of IKE certificates.

**Parameter Name Multiplicity ECUC ID**

[IKEMaxPublicKeyLength](#page-374-0) 1 [\[ECUC\\_IKE\\_00042\]](#page-374-1) [IKEMaxSubjectNameSize](#page-374-2) 1 [\[ECUC\\_IKE\\_00041\]](#page-374-3) [IKECertificateBufferRef](#page-375-2) 2 [\[ECUC\\_IKE\\_00043\]](#page-375-3)

**Parent Container** [IKE](#page-323-1)

**Configuration Parameters**

**Included Parameters**

(from Csm)

certificate. Use this container to configure a valid chain of certificates. The top-level certificate must be a self-signed

**Included Containers**

c

d

c

d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IKEMaxPublicKeyLength

**Type** EcucIntegerParamDef

**Parent Container** [IKECertificates](#page-373-1)

**Range** 64 .. 4096 **Default value** 96 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKEMaxSubjectNameSize

**Type** EcucIntegerParamDef

**Parent Container** [IKECertificates](#page-373-1)

**Range** 32 .. 1024 **Default value** 256 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

[IKECertificate](#page-375-1) 2..65534 Container for configuration of an identity certificate and its issuer

<span id="page-374-1"></span>**[ECUC\_IKE\_00042] Definition of EcucIntegerParamDef IKEMaxPublicKeyLength**

**Description** The maximum length of the public key in a certificate. Choose 64 for ECDSA-256, 96

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-374-2"></span>**Post-build time** –

**Description** The maximum size of the Subject Name field in certificates.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-374-3"></span>**[ECUC\_IKE\_00041] Definition of EcucIntegerParamDef IKEMaxSubjectNameSize**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

375 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-374-0"></span>for ECDSA-384, etc.

certificate.

<span id="page-375-2"></span>4

**Link time** – **Post-build time** –

<span id="page-375-3"></span>**[ECUC\_IKE\_00043] Definition of EcucReferenceDef IKECertificateBufferRef** d

**Description** The referenced keys are used as buffers for temporarily storing the peer certificates.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_IKE\_00044] Definition of EcucParamConfContainerDef IKECertificate** d

**Description** Container for configuration of an identity certificate and its issuer certificate. Use this

**Link time** –

**Post-build time** –

376 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

self-signed certificate.

**Parameter Name Multiplicity ECUC ID**

[IKEIssuerCertificateRef](#page-376-0) 1 [\[ECUC\\_IKE\\_00045\]](#page-376-1) [KEIdentityCertificateRef](#page-376-2) 1 [\[ECUC\\_IKE\\_00046\]](#page-376-3)

<span id="page-375-1"></span>container to configure a valid chain of certificates. The top-level certificate must be a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 2

**Multiplicity Configuration Class**

<span id="page-375-0"></span>**10.2.79 IKECertificate**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** IKECertificate **Parent Container** [IKECertificates](#page-373-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Parameter Name** IKECertificateBufferRef **Parent Container** [IKECertificates](#page-373-1)

**Type** Symbolic name reference to CsmKey

c

c

**No Included Containers**

**Parameter Name** IKEIssuerCertificateRef

**Type** Reference to [IKECertificate](#page-375-1)

**Parent Container** [IKECertificate](#page-375-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KEIdentityCertificateRef

**Type** Symbolic name reference to CsmKey

**Parent Container** [IKECertificate](#page-375-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-376-1"></span>**[ECUC\_IKE\_00045] Definition of EcucReferenceDef IKEIssuerCertificateRef** d

**Description** The referenced certificate is the Issuer Certificate. The Issuer Certificate is used to

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-376-2"></span>**Post-build time** –

<span id="page-376-3"></span>**[ECUC\_IKE\_00046] Definition of EcucReferenceDef KEIdentityCertificateRef** d

**Description** The referenced key is the Identity Certificate which is used to identifiy an entity and to associate that identiy with a public key.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

377 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

associated public key is used for verification of the certificate.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-376-0"></span>identifiy the certificate authority (CA) which is the issuer of the Identity Certificate. The

c

c

c

<span id="page-377-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

378 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-378-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

[\[SWS\\_TcpIp\\_00420\]](#page-114-3)

**TOSAR Release R24-11**

<span id="page-378-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-378-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-378-4"></span>**A.1.3 Deleted Specification Items in R24-11**

[SWS\_TcpIp\_00131] [SWS\_TcpIp\_00285]

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-378-1"></span>**A.1 Traceable item history of this document according to AU-**

[\[ECUC\\_TcpIp\\_00337\]](#page-157-1) [\[ECUC\\_TcpIp\\_00338\]](#page-156-3) [\[ECUC\\_TcpIp\\_00339\]](#page-156-1) [\[ECUC\\_TcpIp\\_-](#page-253-1) [00340\]](#page-253-1) [\[ECUC\\_TcpIp\\_00341\]](#page-164-5) [\[ECUC\\_TcpIp\\_00342\]](#page-165-2) [\[ECUC\\_TcpIp\\_00343\]](#page-166-3) [\[ECUC\\_-](#page-163-2) [TcpIp\\_00344\]](#page-163-2) [\[ECUC\\_TcpIp\\_00345\]](#page-164-2) [\[ECUC\\_TcpIp\\_00346\]](#page-164-4) [\[SWS\\_TCPIP\\_91017\]](#page-112-4) [\[SWS\\_TCPIP\\_91018\]](#page-113-5) [\[SWS\\_TcpIp\\_00382\]](#page-68-0) [\[SWS\\_TcpIp\\_00383\]](#page-68-1) [\[SWS\\_TcpIp\\_-](#page-68-2) [00384\]](#page-68-2) [\[SWS\\_TcpIp\\_00385\]](#page-68-3) [\[SWS\\_TcpIp\\_00386\]](#page-68-4) [\[SWS\\_TcpIp\\_00387\]](#page-68-5) [\[SWS\\_-](#page-69-0) [TcpIp\\_00388\]](#page-69-0) [\[SWS\\_TcpIp\\_00389\]](#page-70-0) [\[SWS\\_TcpIp\\_00390\]](#page-35-2) [\[SWS\\_TcpIp\\_00391\]](#page-53-1) [\[SWS\\_TcpIp\\_00392\]](#page-53-2) [\[SWS\\_TcpIp\\_00393\]](#page-53-0) [\[SWS\\_TcpIp\\_00394\]](#page-69-1) [\[SWS\\_TcpIp\\_00395\]](#page-69-2) [\[SWS\\_TcpIp\\_00396\]](#page-70-1) [\[SWS\\_TcpIp\\_00397\]](#page-62-0) [\[SWS\\_TcpIp\\_00398\]](#page-62-1) [\[SWS\\_TcpIp\\_00399\]](#page-62-2) [\[SWS\\_TcpIp\\_00400\]](#page-62-3) [\[SWS\\_TcpIp\\_00401\]](#page-56-0) [\[SWS\\_TcpIp\\_00402\]](#page-57-0) [\[SWS\\_TcpIp\\_00403\]](#page-57-1) [\[SWS\\_TcpIp\\_00404\]](#page-57-2) [\[SWS\\_TcpIp\\_00405\]](#page-58-2) [\[SWS\\_TcpIp\\_00406\]](#page-58-3) [\[SWS\\_TcpIp\\_00407\]](#page-59-1) [\[SWS\\_TcpIp\\_00408\]](#page-59-2) [\[SWS\\_TcpIp\\_00409\]](#page-59-3) [\[SWS\\_TcpIp\\_00410\]](#page-59-4) [\[SWS\\_TcpIp\\_00411\]](#page-47-1) [\[SWS\\_TcpIp\\_00412\]](#page-47-2) [\[SWS\\_TcpIp\\_00413\]](#page-66-2) [\[SWS\\_TcpIp\\_00414\]](#page-66-3) [\[SWS\\_TcpIp\\_00415\]](#page-112-1) [\[SWS\\_TcpIp\\_00416\]](#page-113-1) [\[SWS\\_TcpIp\\_00417\]](#page-113-2) [\[SWS\\_TcpIp\\_00418\]](#page-113-3) [\[SWS\\_TcpIp\\_00419\]](#page-114-2)

[\[ECUC\\_TcpIp\\_00014\]](#page-144-3) [\[ECUC\\_TcpIp\\_00015\]](#page-145-2) [\[ECUC\\_TcpIp\\_00017\]](#page-150-3) [\[ECUC\\_TcpIp\\_-](#page-148-2) [00018\]](#page-148-2) [\[ECUC\\_TcpIp\\_00021\]](#page-160-1) [\[ECUC\\_TcpIp\\_00037\]](#page-235-2) [\[ECUC\\_TcpIp\\_00052\]](#page-185-3) [\[ECUC\\_-](#page-257-3) [TcpIp\\_00064\]](#page-257-3) [\[ECUC\\_TcpIp\\_00068\]](#page-256-2) [\[ECUC\\_TcpIp\\_00069\]](#page-254-1) [\[ECUC\\_TcpIp\\_00174\]](#page-247-1) [\[ECUC\\_TcpIp\\_00295\]](#page-318-2) [\[ECUC\\_TcpIp\\_00297\]](#page-317-3) [\[ECUC\\_TcpIp\\_00306\]](#page-321-1) [\[ECUC\\_TcpIp\\_-](#page-313-2) [00307\]](#page-313-2) [\[ECUC\\_TcpIp\\_00309\]](#page-315-1) [\[ECUC\\_TcpIp\\_00310\]](#page-315-3) [\[ECUC\\_TcpIp\\_00311\]](#page-309-1) [\[ECUC\\_-](#page-311-3) [TcpIp\\_00313\]](#page-311-3) [\[ECUC\\_TcpIp\\_00314\]](#page-311-1) [\[ECUC\\_TcpIp\\_00316\]](#page-243-5) [\[ECUC\\_TcpIp\\_00320\]](#page-153-2) [\[SWS\\_TCPIP\\_00008\]](#page-71-4) [\[SWS\\_TCPIP\\_00027\]](#page-115-4) [\[SWS\\_TCPIP\\_00028\]](#page-116-1) [\[SWS\\_TCPIP\\_-](#page-111-4) [00029\]](#page-111-4) [\[SWS\\_TCPIP\\_00042\]](#page-64-2) [\[SWS\\_TCPIP\\_00126\]](#page-76-3) [\[SWS\\_TCPIP\\_00255\]](#page-64-1) [\[SWS\\_-](#page-35-3) [TcpIp\\_00062\]](#page-35-3) [\[SWS\\_TcpIp\\_00077\]](#page-61-0) [\[SWS\\_TcpIp\\_00087\]](#page-63-2) [\[SWS\\_TcpIp\\_00104\]](#page-35-4) [\[SWS\\_TcpIp\\_00202\]](#page-53-3) [\[SWS\\_TcpIp\\_00300\]](#page-37-0) [\[SWS\\_TcpIp\\_00329\]](#page-38-1) [\[SWS\\_TcpIp\\_00362\]](#page-67-4)

379 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-379-0"></span>**A.1.4 Added Constraints in R24-11**

<span id="page-379-1"></span>**A.1.5 Changed Constraints in R24-11**

<span id="page-379-2"></span>**A.1.6 Deleted Constraints in R24-11**

380 of 380 Document ID 617: AUTOSAR\_CP\_SWS\_TcpIp

[\[SWS\\_TcpIp\\_CONSTR\\_00001\]](#page-47-3)

none

none