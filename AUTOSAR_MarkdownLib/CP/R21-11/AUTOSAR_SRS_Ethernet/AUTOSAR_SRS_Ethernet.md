• Validation of 10BASE-T1S

• Introduction of 10BASE-T1S

data line (DRAFT)

• Introduction of Ipsec

Final to published

• Editorial changes

requirements

• Editorial changes

• Introduction of Ethernet Wake on

• Changed Document Status from

• Introduction of Transport Layer Security - TLS (DRAFT)

• Improvements of switch related

• Introduction of testing and diagnostics features • Editorial changes

• Validation of Ethernet Wake on data

Support in AUTOSAR

**Document Title** Requirements on Ethernet

**Document Change History**

line

(DRAFT)

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

**Document Identification No** 419

• Introduction of IPv6 for in-vehicle

Synchronization over Ethernet

Control/Configuration, Semi-Static

• TcpIp generic upper layer support

• Added support for ISO 13400-2 • Updated Document Traceability

• Introduced IPv6 Protocol, VLAN

SWS\_Service\_Discovery • Added support for SWS\_TCPIP • Added support for SWS\_DoIP

communication

• Support for Switch

• Editorial changes

• Added support for

• Editorial changes

Administration • New traceability mechanism

Administration • Initial Release

2 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

(CDD)

Auto-Configuration

• Support for Global Time

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-5-1) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 TCP/IP Protocol Stack \(TCPIP\)](#page-7-2) . . . . . . . . . . . . . . . . . 8 [4.1.2 SWS Socket Adaptor \(SoAd\)](#page-7-3) . . . . . . . . . . . . . . . . . . 8 [4.1.3 SWS Diagnostics over IP \(DoIP\)](#page-8-0) . . . . . . . . . . . . . . . . 9 [4.1.4 SWS Ethernet Interface \(EthIf\)](#page-8-1) . . . . . . . . . . . . . . . . . 9 [4.1.5 SWS Ethernet Driver \(Eth\)](#page-8-2) . . . . . . . . . . . . . . . . . . . 9 [4.1.6 SWS Ethernet Transceiver Driver \(EthTrcv\)](#page-8-3) . . . . . . . . . . 9 [4.1.7 SWS Ethernet Switch Driver \(EthSwt\)](#page-8-4) . . . . . . . . . . . . . 9 [4.1.8 SWS Ethernet State Manager \(EthSM\)](#page-8-5) . . . . . . . . . . . . 9 [4.1.9 SWS UDP Network Management \(UdpNm\)](#page-8-6) . . . . . . . . . . 9 [4.1.10 SWS Service Discovery \(Sd\)](#page-9-0) . . . . . . . . . . . . . . . . . . 10 [4.2 General Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Configuration](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Operation](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.3 AUTOSAR Interfaces](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3.1 SWS TCP/IP Protocol Stack](#page-11-1) . . . . . . . . . . . . . . . . . . 12 [4.3.1.1 TCP/IP General Requirements](#page-11-2) . . . . . . . . . . . . 12 [4.3.1.2 TCP/IP Internet Protocol](#page-12-0) . . . . . . . . . . . . . . . . 13 [4.3.1.3 TCP/IP Sub Module: IPv4](#page-13-0) . . . . . . . . . . . . . . . 14 [4.3.1.4 TCP/IP Sub Module: IPv6](#page-14-0) . . . . . . . . . . . . . . . 15 [4.3.1.5 TCP/IP ICMP](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [4.3.1.6 TCP/IP Sub Module: ICMPv4](#page-19-0) . . . . . . . . . . . . . 20 [4.3.1.7 TCP/IP Sub Module: ICMPv6](#page-19-1) . . . . . . . . . . . . . 20 [4.3.1.8 TCP/IP TCP](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . 20 [4.3.1.9 TCP/IP TLS](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3.1.10 TCP/IP UDP](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [4.3.1.11 TCP/IP DHCP](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [4.3.1.12 TCP/IP Sub-Module: DHCPv4](#page-25-0) . . . . . . . . . . . . 26 [4.3.1.13 TCP/IP Sub-Module: DHCPv6](#page-26-0) . . . . . . . . . . . . 27 [4.3.1.14 TCP/IP IPsec](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28

[4.4 SWS Socket Adaptor \(SoAd\)](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [4.5 SWS Diagnostics over IP \(DoIP\)](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [4.6 SWS Ethernet Interface \(EthIf\)](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [4.7 SWS Ethernet Driver \(Eth\)](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.8 SWS Ethernet Transceiver Driver \(EthTrcv\)](#page-43-0) . . . . . . . . . . . . . . . . 44

4 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

[2.1 Document Conventions](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

[4.9 SWS Ethernet Switch Driver \(EthSwt\)](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [4.10 SWS Ethernet State Manager \(EthSM\)](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [4.11 SWS UDP Network Management \(UdpNm\)](#page-53-0) . . . . . . . . . . . . . . . 54 [4.12 SWS Service Discovery \(Sd\)](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . 54 [4.13 Non-Functional Requirements \(Qualities\)](#page-54-0) . . . . . . . . . . . . . . . . . 55 [4.13.1 SWS TCP/IP Protocol Stack](#page-54-1) . . . . . . . . . . . . . . . . . . 55 [4.13.2 SWS Socket Adaptor \(SoAd\)](#page-54-2) . . . . . . . . . . . . . . . . . . 55 [4.13.3 SWS Ethernet Interface \(EthIf\)](#page-54-3) . . . . . . . . . . . . . . . . . 55 [4.13.4 SWS Ethernet Driver \(Eth\)](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [4.13.5 SWS Ethernet Transceiver Driver \(EthTrcv\)](#page-55-1) . . . . . . . . . . 56 [4.13.6 SWS Ethernet State Manager \(EthSM\)](#page-56-0) . . . . . . . . . . . . 57 [4.13.7 SWS UDP Network Management \(UdpNm\)](#page-56-1) . . . . . . . . . . 57

[5 Requirements Tracing](#page-57-0) 58

[6 References](#page-61-0) 62

5 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

This document is intended to list the general requirements resulting from concept UID

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

6 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

These will need to be implemented by the following software specifications:

<span id="page-5-0"></span>**1 Scope of Document**

• 416 Socket Adaptor (SoAd)

• 430 Ethernert Driver (Eth)

• 616 Service Discovery (Sd)

• 617 Tcp/Ip Stack (TcpIp)

• 417 Ethernet Interface (EthIf)

• 418 Diagnostics over IP (DoIP)

387 TCP/IP CommStack Extensions (TCP/IP).

• 415 Ethernet State Manager (EthSM)

• 414 UDP Network Management (UdpNm)

• 431 Ethernet Transciever Driver (EthTrcv)

• 656 Ethernet Switch Driver (EthSwt)

<span id="page-5-1"></span>**2 Conventions to be used**

document are to be interpreted as follows.

<span id="page-5-2"></span>**2.1 Document Conventions**

([\[1\]](#page-61-1)).

Traceability ([\[1\]](#page-61-1)).

force of these words.

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The glossary below includes acronyms and abbreviations relevant to SRS Ethernet

DHCPv4 Dynamic Host Configuration Protocol for Internet Protocol

DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol

5

7 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

Version 4

Version 6

an absolute requirement of the specification.

another vendor may omit the same item.

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-61-2).

Abbreviation / Acronym: Description:

DoIP Diagnostics over IP

ARP Address Resolution Protocol COTS Commercial Of The Shelf DAD Duplicate Address Detection DEM Diagnostic Event Manager DET Default Error Tracer

DHCP Dynamic Host Configuration Protocol

the specification.

different course.

this label.

provides.)

4

ICMPv4 Internet Control Message Protocol for Internet Protocol

ICMPv6 Internet Control Message Protocol for Internet Protocol

TCP/IP A family of communication protocols used in computer

This chapter describes all requirements driving the work to define the Requirements

The TCP/IP protocol stack (TCP/IP stack) is intended to handle layers 2 through 4 of the ISO/OSI layer model. This includes, but is not limited to protocols like IPv4, IPv6,

In Terms of this model the SoAd and therefore the whole AUTOSAR COM stack above

The SoAd is an adaptor layer, not only matching the AUTOSAR APIs to standard socket

8 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

DHCPv4, DHCPv6, ARP, NDP, TCP, UDP, ICMPv4, ICMPv6, TLS and others.

UdpNm AUTOSAR UDP Network Management Module

Version 4

Version 6

networks

Abbreviation / Acronym: Description:

HTTP HyperText Transfer Protocol

IANA Internet Assigned Numbers Authority ICMP Internet Control Message Protocol

IETF Internet Engineering Task Force

IPv4 Internet Protocol for Version 4 IPv6 Internet Protocol for Version 6 MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol SoAd AUTOSAR Socket Adaptor Module TCP Transmission Control Protocol

TLS Transport Layer Security UDP User Datagram Protocol

<span id="page-7-0"></span>**4 Requirements Specification**

on Ethernet Support in AUTOSAR.

<span id="page-7-1"></span>**4.1 Functional Overview**

<span id="page-7-2"></span>**4.1.1 TCP/IP Protocol Stack (TCPIP)**

represent the application at layer 7.

<span id="page-7-3"></span>**4.1.2 SWS Socket Adaptor (SoAd)**

APIs [\[3\]](#page-61-3), but also mapping PDU IDs to socket connections.

XCP eXtended Calibration Protocol

IP Internet Protocol

<span id="page-8-0"></span>**4.1.3 SWS Diagnostics over IP (DoIP)**

<span id="page-8-1"></span>**4.1.4 SWS Ethernet Interface (EthIf)**

<span id="page-8-2"></span>**4.1.5 SWS Ethernet Driver (Eth)**

transceiver.

its ports.

The DoIP part of the SoAd implements the functionality required by [\[4\]](#page-61-4).

Drivers and Ethernet Transceiver Drivers via one uniform interface.

Driver hides hardware specific details of the used Ethernet controller.

<span id="page-8-3"></span>**4.1.6 SWS Ethernet Transceiver Driver (EthTrcv)**

<span id="page-8-4"></span>**4.1.7 SWS Ethernet Switch Driver (EthSwt)**

<span id="page-8-5"></span>**4.1.8 SWS Ethernet State Manager (EthSM)**

<span id="page-8-6"></span>**4.1.9 SWS UDP Network Management (UdpNm)**

The Ethernet Interface provides standardized interfaces to provide the communication with the Ethernet bus system of an ECU. The APIs are independent from the specific Ethernet Controllers and Transceivers and their access through the responsible Driver layer. The Ethernet Interface is conceptually able to access one or more Ethernet

The Ethernet Driver offers uniform interfaces for the Ethernet Interface. The Ethernet

The Ethernet Transceiver Driver offers uniform interfaces for the Ethernet Interface. The Ethernet Transceiver Driver hides hardware specific details of the used Ethernet

Ethernet is a switched network and switches need to be integrated into AUTOSAR-

Ethernet Switch Driver provides an interface for managing and controlling a switch and

The Ethernet State Manager offers uniform interfaces for the Communication Manager

The UDP Network Management offers uniform interfaces for the Network Management

9 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

Interface (NmIf). The UDP Network Management hides network specific details.

(ComM). The Ethernet State Manager hides network specific details.

ECUs. These ECUs need to have the capability to configure Ethernet switches.

Service Discovery serves primarily to determine the operational status of a service. A service may be comprised of any combination of SW-Cs and/or BSWs in an ECU. The BswM is used to aggregate the SW-Cs and BSWs status and trigger Sd when the required combination is available. Secondly Sd can also be used as a registration protocol for publish/subscribe communication patterns. In both cases Sd can transport

addressing information in addition to the registration and availability information.

*Description:* The SWS documents shall include a configuration section to allow adaption of

*Rationale:* The functionality needs to be adapted to different use-cases and environments.

<span id="page-9-5"></span>**[SRS\_Eth\_00085] Robustness aganist the change of logical addresses** d

is possible that ECUs change their addresses

*Description:* The Ethernet-related BSW modules of the AUTOSAR communication stack

<span id="page-9-6"></span>**[SRS\_Eth\_00111] Robustness against unexpected communication patterns** d

10 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Rationale:* ECUs can by configured for dynamic address assignment (e.g. DHCP) hence it

shall be able to handle the change of logical addresses of remote nodes.

<span id="page-9-0"></span>**4.1.10 SWS Service Discovery (Sd)**

<span id="page-9-1"></span>**4.2 General Requirements**

–

*Use Case:* DoIP, V2G, SD

–

<span id="page-9-4"></span>**[SRS\_Eth\_00053] SWS shall specify configuration** d

the functionality.

<span id="page-9-2"></span>**4.2.1 Configuration**

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01056\)](#page-57-1)*

<span id="page-9-3"></span>**4.2.2 Operation**

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Supporting Material:*

*Supporting Material:*

The Ethernet-related BSW modules shall provide configuration options to restrict the processing of frames or PDUs that don't fulfill certain expected

This allows to define data policies and to drop all unexpected traffic, thereby reducing the processing overhead. This also limits the impact of faulty

communication and the vulnerability to malicious attacks.

<span id="page-10-3"></span>**[SRS\_Eth\_00112] Ethernet-related BSW modules shall report relevant runtime**

[\[5\]](#page-61-5) IETF RFC 792; [\[6\]](#page-61-6) RFC 793; [\[7\]](#page-61-7) RFC 1122; [\[8\]](#page-61-8) RFC 4443

The SoAd shall offer an interface API for UDP NM to send network

11 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

management messages. This interface shall mimic the API of interfaces in

*Rationale:* This allows error handling and monitoring of erroneous behavior.

The Ethernet-related BSW modules shall collect relevant runtime error

information from the used protocols and report them to the Default Error Tracer

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-10-0"></span>**4.2.3 AUTOSAR Interfaces**

*Use Case:* Robustness

–

**errors from the used protocols** d

module.

*Use Case:* Error handling and monitoring

<span id="page-10-2"></span>**[SRS\_Eth\_00055] SoAd shall support UDP NM** d

Autosar.

<span id="page-10-1"></span>**[SRS\_Eth\_00056] SoAd shall support XCP** d

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

properties.

*Description:* The SoAd module shall offer a data path to the AUTOSAR XCP module.

The SoAd shall offer an interface API for a generic upper layer to send and receive PDUs via socket connections, to control socket connections and to provide notification of socket connection and IP address assignment state

The TcpIp shall offer a socket-based API for a generic upper layer to send and receive data, to control sockets and to provide notification of sockets and IP

*Rationale:* Exchange XCP frames between master and client

<span id="page-11-3"></span>**[SRS\_Eth\_00058] SoAd shall support generic upper layers** d

<span id="page-11-4"></span>**[SRS\_Eth\_00103] TcpIp shall support generic upper layers** d

address assignment state changes.

a more flexible testing than only using SoAd. *Use Case:* TCP/IP Protocol Testing during development and later phases

*Rationale:* Simplifies adding of custom tesing module for TCP/IP protocol testing allowing

12 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Use Case:* Calibration and Measurement

ASAM XCP

changes.

*Use Case:* DoIP, V2G, DNS-SD

–

–

c*[\(RS\\_BRF\\_01784,](#page-59-0) [RS\\_BRF\\_01056\)](#page-57-1)*

<span id="page-11-0"></span>**4.3 Functional Requirements**

<span id="page-11-1"></span>**4.3.1 SWS TCP/IP Protocol Stack**

<span id="page-11-2"></span>**4.3.1.1 TCP/IP General Requirements**

<span id="page-11-5"></span>**[SRS\_Eth\_00054] TCPIP minimum functionality** d

*Rationale:* Simplifies adding of additional upper layers

*Dependencies:* –

c*[\(RS\\_BRF\\_01656\)](#page-57-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01056\)](#page-57-1)*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

If DoIP is not implemented, the minimum requirements on the functionality of the TCP/IP stack shall be determined by the configuration of the Socket

<span id="page-12-2"></span>**[SRS\_Eth\_00019] TCP and UDP related requirement specified in IETF RFC 1122**

<span id="page-12-1"></span>**[SRS\_Eth\_00129] The TCPIP shall support access to measurement counter val-**

13 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The TCPIP shall provide an optional API to access measurement counter values, like for example the number of dropped datagrams

*Description:* TCP and UDP related requirements specified in IETF RFC 1122 shall be

implement in the TCP/IP stack

<span id="page-12-3"></span>**[SRS\_Eth\_00045] TCPIP automatic IP address assignment** d

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Supporting Material:*

**ues** d

**shall be implemented** d

Adaptor.

*Use Case:* IETF RFC 768, IETF RFC 793

*Use Case:* Interface for diagnostics

–

<span id="page-12-0"></span>**4.3.1.2 TCP/IP Internet Protocol**

[\[7\]](#page-61-7) IETF RFC 1122

–

*Description:* The TCP/IP stack shall implement a mechanism to automatically configure an

*Rationale:* This is necessary when no static IP-addresses are assigned to still allow for plug and play configuration of the TCP/IP stack.

<span id="page-13-3"></span>**[SRS\_Eth\_00115] TCPIP shall allow to categorize outbound IP traffic** d

this information and treat it appropriately.

[\[10\]](#page-61-10) IETF RFC 2474; [\[11\]](#page-61-11) IETF RFC 6437

<span id="page-13-1"></span>**[SRS\_Eth\_00014] IPv4 shall be implemented according to IETF RFC 791** d

<span id="page-13-2"></span>**[SRS\_Eth\_00015] ARP shall be implemented according to IETF RFC 826** d

in the TCP/IP stack as stated in IETF RFC 826

*Description:* For DoIP the Address Resolution Protocol (ARP) shall at least be implemented

5

14 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The Internet Protocol (IPv4) shall at least be implemented in the TCP/IP stack

classes to the outbound traffic.

*Use Case:* Improved traffic forwarding algorithms, monitoring

as stated in IETF RFC 791

[\[12\]](#page-62-0) IETF RFC 791

*Description:* The TCP/IP stack shall implement a mechanism to assign labels and/or service

*Rationale:* This allows network components like routers to differentiate the traffic based on

IP addresses.

[\[9\]](#page-61-9) IEEE 802.1AS

*Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* –

*Supporting Material:*

<span id="page-13-0"></span>**4.3.1.3 TCP/IP Sub Module: IPv4**

*Supporting Material:*

*Supporting Material:*

*Dependencies:* [SRS\_Eth\_00002]

4

<span id="page-14-1"></span>**[SRS\_Eth\_00022] The dynamic configuration of IPv4 link-local addresses as**

*Description:* For DoIP the dynamic configuration of IPv4 link-local addresses as specified in IETF RFC 3927 shall be implemented in the TCP/IP stack

<span id="page-14-2"></span>**[SRS\_Eth\_00059] IPv6 shall be implemented according to IETF RFC 2460** d

stack as stated in IETF RFC 2460.

IPsec headers shall be tolerated

implemented as stated in IETF RFC 5095

Internet Protocol Version 6 (IPv6) shall at least be implemented in the TCP/IP

Limitation: the Authentication and Encapsulating Security Payload extension headers and other IPsec functionalities may not be supported. The handling of

reception of IPv6 fragment header and forbid the transmission. IETF RFC 2460 section 5. Packet Size Issue discourage the use of IP Fragmentation and therefore it can be covered by IETF RFC 1981 Path MTU Discovery for IP

Limitation: The TcpIp shall limit the IETF RFC 2460 to support only the

Extension: The Deprecation of Type 0 Routing Headers in IPv6 shall be

[\[15\]](#page-62-3) IETF RFC 2460; [\[16\]](#page-62-4) IETF RFC 5095; [\[17\]](#page-62-5) IETF RFC 1981

15 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-14-0"></span>**4.3.1.4 TCP/IP Sub Module: IPv6**

version 6.

*Use Case:* In-vehicle communication and diagnostics

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Supporting Material:*

*Supporting Material:*

*Dependencies:* [SRS\_Eth\_00014]

[\[13\]](#page-62-1) IETF RFC 826

**specified in IETF RFC 3927 shall be implemented** d

[\[14\]](#page-62-2) IETF RFC 3927

<span id="page-15-0"></span>**[SRS\_Eth\_00089] The Deprecation of Type 0 Routing Headers shall be imple-**

*Description:* The Deprecation of Type 0 Routing Headers in IPv6 shall be implemented as

<span id="page-15-1"></span>**[SRS\_Eth\_00090] The Neighbor Discovery Protocol shall be implemented ac-**

*Description:* The Neighbour Discovery Protocol shall be implemented in the TCP/IP stack

<span id="page-15-2"></span>**[SRS\_Eth\_00110] The Relationship between Links and Subnet Prefixes shall be**

<span id="page-15-3"></span>**[SRS\_Eth\_00113] The Neighbour Discovery Protocol shall provide a configura-**

16 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

according to the host specification of IETF RFC 4861 unless stated otherwise.

The Neighbour Discovery Protocol implemented in the TCP/IP stack shall use the definition of the relationship between links and subnet prefixes as stated in

**mented according to IETF RFC 5095** d

*Dependencies:* [\[15\]](#page-62-3) IETF RFC 2460

*Rationale:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**cording to IETF RFC 4861** d

*Supporting Material:*

stated in IETF RFC 5095

*Use Case:* In-vehicle communication and diagnostics

[\[16\]](#page-62-4) IETF RFC 5095

*Rationale:* IETF RFC 4861 replaces the IETF RFC 2461 *Use Case:* In-vehicle communication and diagnostics

[\[18\]](#page-62-6) IETF RFC 4861

**considered according to IETF RFC 5942** d

**tion possibility for Prefix List entries** d

IETF RFC 5942. *Rationale:* IETF RFC 5942 updates IETF RFC 4861 *Use Case:* In-vehicle communication and diagnostics

[\[19\]](#page-62-7) IETF RFC 5942;

The Neighbour Discovery Protocol implemented in the TCP/IP stack shall provide support for manual configuration of Prefix List entries as described in

<span id="page-16-0"></span>**[SRS\_Eth\_00091] The Optimistic Duplicate Address Detection (DAD) for IPv6**

<span id="page-16-1"></span>**[SRS\_Eth\_00092] The IPv6 Addressing Architecture shall be implemented ac-**

<span id="page-16-2"></span>**[SRS\_Eth\_00093] The Transmission of IPv6 Packets shall be implemented ac-**

17 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The Transmission of IPv6 Packets over Ethernet Networks shall at least be implemented in the TCP/IP stack as stated in IETF RFC 2464. 5

The IPv6 Addressing Architecture shall at least be implemented in the TCP/IP

Limitation: Section 2.8 A Node's Required Addresses shall be limited to the

*Description:* The Optimistic Duplicate Address Detection (DAD) for IPv6 shall at least be implemented in the TCP/IP stack as stated in IETF RFC 4429.

[\[20\]](#page-62-8) IETF RFC 4429; [\[18\]](#page-62-6) IETF RFC 4861

stack as stated in IETF RFC 4291.

node requirements for host only.

*Use Case:* In-vehicle communication and diagnostics

[\[21\]](#page-62-9) IETF RFC 4291

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**cording to IETF RFC 4291** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**cording to IETF RFC 2464** d

*Dependencies:* [\[18\]](#page-62-6) IETF RFC 4861

IETF RFC 5942.

*Use Case:* In-vehicle communication and diagnostics

[\[19\]](#page-62-7) IETF RFC 5942;

**shall be implemented according to IETF RFC 4429** d

*Use Case:* In-vehicle communication and diagnostics

4

<span id="page-17-0"></span>**[SRS\_Eth\_00094] The Default Address Selection for IPv6 shall be implemented**

<span id="page-17-1"></span>**[SRS\_Eth\_00095] The Handling of Overlapping IPv6 Fragments shall be imple-**

the TCP/IP stack as stated in IETF RFC 5722.

(transmission and reception).

*Use Case:* In-vehicle communication and diagnostics

[\[24\]](#page-62-12) IETF RFC 5722

*Rationale:* For security reason, the overlapping of IP Fragments is explicitly forbidden

<span id="page-17-2"></span>**[SRS\_Eth\_00096] The Stateless Address Autoconfiguration for IPv6 shall be im-**

18 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

TCP/IP stack as stated in IETF RFC 6724.

The Default Address Selection for IPv6 shall at least be implemented in the

Limitation: Only Section 5. Source Address Selection shall be supported

The Handling of Overlapping IPv6 Fragments shall at least be implemented in

Limitation: Only section 4. Node Behavior, first paragraph shall be supported.

*Use Case:* In-vehicle communication and diagnostics

[\[22\]](#page-62-10) IETF RFC 2464

*Use Case:* In-vehicle communication and diagnostics

[\[23\]](#page-62-11) IETF RFC 6724

**mented according to IETF RFC 5722** d

*Dependencies:* [\[15\]](#page-62-3) IETF RFC 2460

**plemented according to IETF RFC 4862** d

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**according to IETF RFC 6724** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

The Stateless Address Autoconfiguration for IPv6 shall at least be implemented

Limitation: Only the sections 5.1. Node Configuration Variables, 5.3. Creation of Link-Local Addresses, 5.4. Duplicate Address Detection, 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency shall be

in the TCP/IP stack as stated in IETF RFC 4862.

<span id="page-18-3"></span>**[SRS\_Eth\_00097] The Path MTU Discovery for IPv6 shall be implemented accord-**

*Description:* The Path MTU Discovery for IPv6 shall at least be implemented in the TCP/IP

*Rationale:* If a packet exceeds the configured MTU size, the packet shall be discarded.

<span id="page-18-1"></span>**[SRS\_Eth\_00061] An API shall be available to generate any ICMP message** d

<span id="page-18-2"></span>**[SRS\_Eth\_00062] A call-back function shall be configurable for any received**

19 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* An API Shall be available to generate any ICMP message

stack as stated in IETF RFC 1981.

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**ing to IETF RFC 1981** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-18-0"></span>**4.3.1.5 TCP/IP ICMP**

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**ICMP message type** d

–

*Supporting Material:*

*Supporting Material:*

supported.

*Use Case:* In-vehicle communication and diagnostics

[\[25\]](#page-62-13) IETF RFC 4862

*Use Case:* In-vehicle communication and diagnostics

[\[17\]](#page-62-5) IETF RFC 1981

*Description:* A call-back function shall be configurable for any received ICMP message type

<span id="page-19-3"></span>**[SRS\_Eth\_00016] ICMPv4 shall be implemented according to IETF RFC 792** d

implemented in the TCP/IP stack as stated in IETF RFC 792

<span id="page-19-5"></span>**[SRS\_Eth\_00098] ICMPv6 shall be implemented according to IETF RFC 4443** d

implemented in the TCP/IP stack as stated in IETF RFC 4443

*Description:* Internet Control Message Protocol (ICMPv6) for IPv6 shall at least be

<span id="page-19-4"></span>**[SRS\_Eth\_00017] TCP shall be implemented according to IETF RFC 793** d

20 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* For the Internet Control Message Protocol (ICMP) shall at least be

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

–

<span id="page-19-0"></span>**4.3.1.6 TCP/IP Sub Module: ICMPv4**

*Dependencies:* [SRS\_Eth\_00014]

<span id="page-19-1"></span>**4.3.1.7 TCP/IP Sub Module: ICMPv6**

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

[\[8\]](#page-61-8) IETF RFC 4443

[\[5\]](#page-61-5) IETF RFC 792

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-19-2"></span>**4.3.1.8 TCP/IP TCP**

*Supporting Material:*

*Description:* The Transmission Control Protocol (TCP) shall at least be implemented in the

<span id="page-20-0"></span>**[SRS\_Eth\_00099] Congestion Control strategies shall be implemented according**

<span id="page-20-1"></span>**[SRS\_Eth\_00100] The NewReno Modification shall be implemented according to**

implemented in the TCP/IP stack as stated in IETF RFC 6582.

<span id="page-20-2"></span>**[SRS\_Eth\_00109] TCP shall support the Nagle algorithm according to IETF RFC**

21 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

The Congestion control strategies shall at least be implemented in the TCP/IP

Limitation: The strategies Slow-Start, Congestion Avoidance, Fast Retransmit

The NewReno Modification to TCP's Fast Recovery Algorithm shall at least be

Limitation: The modification shall only be used if the Fast Recovery strategy of

TCP/IP stack as stated in IETF RFC 793

stack as stated in IETF RFC 5681.

*Use Case:* In-vehicle communication and diagnostics

[\[26\]](#page-62-14) IETF RFC 5681

IETF RFC 5681 is enabled.

*Use Case:* In-vehicle communication and diagnostics

[\[27\]](#page-62-15) IETF RFC 6582

and Fast Recovery shall be implemented.

*Use Case:* In-vehicle communication and diagnostics

[\[6\]](#page-61-6) IETF RFC 793

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**to IETF RFC 5681** d

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**IETF RFC 6582** d

*Rationale:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Dependencies:* [\[26\]](#page-62-14) IETF RFC 5681

*Description:*

*Supporting Material:*

**896** d

*Description:*

*Supporting Material:*

*Supporting Material:*

*Description:* The "Congestion Control in IP/TCP Internetworks" aka Nagle algorithm shall be implemented in the TCP/IP stack as stated in IETF RFC 896.

<span id="page-21-3"></span>**[SRS\_Eth\_00133] TCP sockets shall be assigned to TLS connections** d

<span id="page-21-1"></span>**[SRS\_Eth\_00134] Configuration of ciphersuites for TLS connections** d

*Description:* It shall be configurable if a TCP socket uses TLS. The configuration also

*Use Case:* A tester that communicates over a specific port number shall be forced to use

*Description:* To limit the amount of crypto jobs that are necessary for TLS, AUTOSAR shall support the pre-configuration of a sub-set of ciphersuites. *Rationale:* Only those ciphersuites shall be offered for or by a dedicated TLS connection

*Use Case:* The TLS server and client offer a number of ciphersuites so that the server

<span id="page-21-2"></span>**[SRS\_Eth\_00135] The number of TLS connections that can be opened in parallel**

22 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

that are needed. This reduces the required resources within the ECU.

implies if the connection for this socket is for a TLS server or client.

*Use Case:* In-vehicle communication and diagnostics

[\[28\]](#page-62-16) IETF RFC 896;

*Rationale:* Dedicated sockets shall use TLS.

c*[\(RS\\_Main\\_01008,](#page-61-12) [RS\\_Main\\_00190,](#page-60-0) [RS\\_Main\\_00420\)](#page-60-1)*

depicts one for best practice.

TLS.

–

–

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-21-0"></span>**4.3.1.9 TCP/IP TLS**

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-60-2)*

**shall be configurable** d

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

An ECU may support more than one secure port for TLS communication. To determine the number of TLS connections that can be active at the same time,

Data transmission over TCP/TLS is done on block basis. According to IETF, the

When using TLS with PSK, for the mapping on server side from PSK identity to stored key, custom OEM software shall be usable. Additional configurations for

maximum size of such a block is 16kB. The size of such a block shall be configurable but meet the requirements of the communication partner.

the amount of TLS connections shall be configurable.

*Use Case:* Support of several TLS connections in parallel, e.g. external and internal

<span id="page-22-0"></span>**[SRS\_Eth\_00136] The size of a TLS fragment length shall be configurable** d

<span id="page-22-1"></span>**[SRS\_Eth\_00137] PSK Identity to PSK mapping shall be possible using custom**

<span id="page-22-2"></span>**[SRS\_Eth\_00138] TLS shall support at least basic requirements as defined in**

23 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

mapping PSK Identity to key can be provided.

*Rationale:* Offer custom ways of handling PSK identities.

at the same time.

diagnostic tester

*Rationale:* Minimize resource consumption.

–

–

**IETF RFC 5246 for version 1.2 or higher** d

–

*Rationale:* Minimize resource consumption. Not all possible communication links are used

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**software.** d

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-60-2)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-60-2)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-60-2)*

AUTOSAR shall support the standardized protocol for transport layer security for at least version 1.2. Subsets are possible as long as security aspects are

*Description:*

*Supporting Material:*

**IETF RFC 4492** d

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

**IETF RFC 4279** d

*Description:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

not violated. *Rationale:* Support an IETF standard.

[\[29\]](#page-63-0) IETF RFC 5246

*Rationale:* Support TLS with elliptic curve support.

[\[30\]](#page-63-1) IETF RFC 4492

**one ciphersuite as defined in ISO13400-2.** d

not violated. *Rationale:* Support an IETF standard.

*Rationale:* Support ISO 13400-2

–

*Dependencies:* [\[4\]](#page-61-4) ISO13400-2

c*[\(RS\\_Main\\_00190,](#page-60-0) [RS\\_Main\\_00510,](#page-61-13) [RS\\_Main\\_01008,](#page-61-12) [RS\\_Main\\_00260\)](#page-60-3)*

c*[\(RS\\_Main\\_00190,](#page-60-0) [RS\\_Main\\_00510,](#page-61-13) [RS\\_Main\\_01008,](#page-61-12) [RS\\_Main\\_00260\)](#page-60-3)*

defined ciphersuites shall be supported.

c*[\(RS\\_Main\\_00190,](#page-60-0) [RS\\_Main\\_00510,](#page-61-13) [RS\\_Main\\_01008,](#page-61-12) [RS\\_Main\\_00260\)](#page-60-3)*

<span id="page-23-2"></span>**[SRS\_Eth\_00141] TLS shall support the use of pre-shared keys as defined in**

5

24 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

AUTOSAR shall support the standardized protocol for transport layer security using pre-shared keys. Subsets are possible as long as security aspects are

<span id="page-23-0"></span>**[SRS\_Eth\_00139] TLS shall support elliptic curve cryptography as defined in**

*Description:* AUTOSAR shall support elliptic curve cryptography for transport layer security.

<span id="page-23-1"></span>**[SRS\_Eth\_00140] TLS for diagnostic communication (DoIP) shall support at least**

The DoIP specification ISO13400-2 defines a list of ciphersuites. If a TLS connection is used for diagnostic communication over TLS, at least one of the

4

c*[\(RS\\_Main\\_00190,](#page-60-0) [RS\\_Main\\_00510,](#page-61-13) [RS\\_Main\\_01008,](#page-61-12) [RS\\_Main\\_00260\)](#page-60-3)*

<span id="page-24-2"></span>**[SRS\_Eth\_00018] UDP shall be implemented according to IETF RFC 768** d

<span id="page-24-3"></span>**[SRS\_Eth\_00065] An API shall be available to fill DHCP options field** d

*Description:* An API shall be available to fill any DHCPv4 and DHCPv6 options field

<span id="page-24-4"></span>**[SRS\_Eth\_00066] An API shall be available to read any received DHCP options**

*Description:* An API shall be available to read any received DHCPv4 and DHCPv6 options

5

25 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

IP stack as stated in IETF RFC 768

*Description:* The User Datagram Protocol (UDP) shall at least be implemented in the TCP/

*Use Case:* – *Dependencies:* –

<span id="page-24-0"></span>**4.3.1.10 TCP/IP UDP**

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-24-1"></span>**4.3.1.11 TCP/IP DHCP**

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Rationale:* – *Use Case:* –

–

field

*Supporting Material:*

**field** d

*Supporting Material:*

[\[31\]](#page-63-2) IETF RFC 4279

[\[32\]](#page-63-3) IETF RFC 768

*Supporting Material:*

4

*Description:* IP-addresses can be assigned depending on the port a DHCP request has

*Use Case:* ECU without a predefined IP address can get an IP address assigned via

<span id="page-25-2"></span>**[SRS\_Eth\_00020] DHCPv4 shall be implemented according to IETF RFC 2131** d

implemented in the TCP/IP stack as stated in IETF RFC 2131

<span id="page-25-3"></span>**[SRS\_Eth\_00021] The DHCPv4 host name option shall be implemented accord-**

*Description:* The DHCPv4 host name option shall at least be implemented in the TCP/IP

5

26 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

stack as stated in IETF RFC 2132

*Description:* The Dynamic Host Configuration Protocol (DHCP) shall at least be

assign defined IP addresses on a port basis.

DHCP server functionality is a standard feature in IP-networks and shall be supported. In automotive networks a modification is necessary that allows to

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Dependencies:* –

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**ing to IETF RFC 2132** d

*Rationale:* – *Use Case:* –

*Supporting Material:*

–

<span id="page-25-1"></span>**[SRS\_Eth\_00088] DHCP Server** d

been received.

DHCP.

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-25-0"></span>**4.3.1.12 TCP/IP Sub-Module: DHCPv4**

[\[33\]](#page-63-4) IETF RFC 2131

*Dependencies:* [SRS\_Eth\_00047]; SRS\_Eth\_00020

*Supporting Material:*

*Rationale:*

*Supporting Material:*

4

<span id="page-26-2"></span>**[SRS\_Eth\_00101] The Fully Qualified Domain Name (FQDN) Option for DHCPv4**

Client Fully Qualified Domain Name (FQDN) Option).

<span id="page-26-1"></span>**[SRS\_Eth\_00067] The IPv6 stack shall implement DHCPv6 as a DHCPv6 client**

• Section 12. Management of Temporary Addresses • Section 21. Authentication of DHCP Messages

27 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

• Section 22.11. Authentication Option • Section 22.14. Rapid Commit Option

The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) shall at least be implemented in the TCP/IP stack as stated in IETF RFC 3315 as a DHCPv6

Limitation: The following sections shall not be implemented according to the

• Section 22.5. Identity Association for Temporary Addresses Option

The Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv4 shall at least be implemented in the TCP/IP stack as stated in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4 (DHCPv4)

[\[34\]](#page-63-5) IETF RFC 2132

**shall be implemented according to IETF RFC 4702** d

[\[35\]](#page-63-6) IETF RFC 4702

<span id="page-26-0"></span>**4.3.1.13 TCP/IP Sub-Module: DHCPv6**

client.

"only Client" Use Case:

*Use Case:* In-vehicle communication and diagnostics

[\[36\]](#page-63-7) IETF RFC 3315

• Server Behavior

• Relay Agent Behavior

**according to IETF RFC 3315** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

*Supporting Material:*

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-27-2"></span>**[SRS\_Eth\_00102] The Client Fully Qualified Domain Name (FQDN) Option for**

Limitation: Only the client behavior shall be supported

<span id="page-27-1"></span>**[SRS\_Eth\_00068] The DNS configuration options for DHCPv6 shall be supported**

*Description:* The DNS Configuration Options for Dynamic Host Configuration Protocol for

<span id="page-27-3"></span>**[SRS\_Eth\_00142] The Security Architecture for the Internet Protocol shall be im-**

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

28 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

Limitation: Any sections related to tunnel mode, may or may not be

these protocols; therefore, they need to be available inside AUTOSAR

The Security Architecture for the Internet Protocol shall be implemented in the

IPv6 shall be supported by IETF RFC 3646.

[\[38\]](#page-63-9) IETF RFC 3646; [\[36\]](#page-63-7) IETF RFC 3315

TCP/IP stack as stated in IETF RFC 4301.

implemented, e.g. section 5.1.2, 7.1, 7.2

The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified Domain Name (FQDN) Option shall at least be implemented in the

**IPv6 shall be implemented according to IETF RFC 4704** d

*Use Case:* In-vehicle communication and diagnostics

[\[37\]](#page-63-8) IETF RFC 4704

TCP/IP stack as stated in IETF RFC 4704.

*Description:*

*Supporting Material:*

*Rationale:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

**by IETF RFC 3646** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

<span id="page-27-0"></span>**4.3.1.14 TCP/IP IPsec**

**plemented according to IETF RFC 4301** d

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-60-4) [RS\\_Main\\_00430\)](#page-60-5)*

[\[39\]](#page-63-10) IETF RFC 4301

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* [\[36\]](#page-63-7) IETF RFC 3315

<span id="page-28-0"></span>**[SRS\_Eth\_00143] The IP Authentication Header (AH) shall be implemented ac-**

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

<span id="page-28-1"></span>**[SRS\_Eth\_00144]**{DRAFT} **IP Encapsulating Security Payload (ESP) shall be im-**

TCP/IP stack as stated in IETF RFC 4303.

TCP/IP stack as stated in IETF RFC 7296.

implemented, e.g. section 3.1.2

The IP Encapsulating Security Payload (ESP) shall be implemented in the

Limitation: Any section related to tunnel mode, may or may not be

these protocols; therefore, they need to be available inside AUTOSAR

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

<span id="page-28-2"></span>**[SRS\_Eth\_00145] The Internet Key Exchange (IKEv2) Protocol shall be imple-**

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

29 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

The Security Architecture for the Internet Protocol shall be implemented in the

Limitation: Support is limited to scenario 1.1.2 'Endpoint-to-Endpoint Transport'

these protocols; therefore, they need to be available inside AUTOSAR

as stated in IETF RFC 4302.

implemented

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-60-4) [RS\\_Main\\_00430\)](#page-60-5)*

**plemented according to IETF RFC 4303** d

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-60-4) [RS\\_Main\\_00430\)](#page-60-5)*

**mented according to IETF RFC 7296** d

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-60-4) [RS\\_Main\\_00430\)](#page-60-5)*

[\[42\]](#page-63-13) IETF RFC 7296

[\[41\]](#page-63-12) IETF RFC 4303

[\[40\]](#page-63-11) IETF RFC 4302

The IP Authentication Header (AH) shall be implemented in the TCP/IP stack

Limitation: Section 3.1.2, related to tunnel mode, may or may not be

these protocols; therefore, they need to be available inside AUTOSAR

**cording to IETF RFC 4302** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

<span id="page-29-0"></span>**4.4 SWS Socket Adaptor (SoAd)**

–

item.

–

–

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**a configurable item.** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

**connections** d

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

<span id="page-29-3"></span>**[SRS\_Eth\_00004] The SoAd shall support a local multi-homed host** d

*Rationale:* An ECU might be connected to multiple IP networks for different use-cases

<span id="page-29-2"></span>**[SRS\_Eth\_00002] The IP addresses as well as the method of acquisition shall be**

*Description:* The IP addresses as well as the method of acquisition shall be a configurable

<span id="page-29-1"></span>**[SRS\_Eth\_00001] The initialization the SoAd shall be able to establish all TCP**

*Description:* The initialization the SoAd shall be able to establish all TCP connections as

5

30 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

described in the configuration.

<span id="page-29-4"></span>**[SRS\_Eth\_00005] Both UDP or TCP shall be usable** d

*Description:* Both UDP or TCP shall be usable.

*Description:* The SoAd shall support a local multi-homed host.

4

<span id="page-30-1"></span>**[SRS\_Eth\_00009] Upon Shutdown the Socket Adaptor shall close all open TCP**

<span id="page-30-0"></span>**[SRS\_Eth\_00008] The Socket Adaptor shall immediately try to re-establish any**

*Description:* The Socket Adaptor shall immediately try to re-establish any TCP connection if

<span id="page-30-2"></span>**[SRS\_Eth\_00011] The resources required for the socket connections shall be**

*Description:* The resources required for the socket connections shall be predictable by

<span id="page-30-3"></span>**[SRS\_Eth\_00012] An API shall be offered where buffer memory is required** d

31 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

analyzing the configuration information.

it is lost. 'never give up' strategy

**predictable by analyzing the configuration information** d

*Description:* Upon Shutdown the Socket Adaptor shall close all open TCP connections.

*Supporting Material:*

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Supporting Material:*

**connections** d

*Supporting Material:*

–

–

–

–

**TCP connection if it is lost** d

The Socket Adaptor, TcpIp,EthIf and Eth shall offer an API where buffer memory for transmission and reception of AUTOSAR PDUs via Ethernet is

The Socket Adaptor, TcpIp, EthIf and Eth shall offer an API where the number of copy operations for transmission and reception of AUTOSAR PDUs via

AUTOSAR API will be able to satisfy this requirement!

<span id="page-31-1"></span>**[SRS\_Eth\_00013] An API shall be offered for reduced copy operation** d

Ethernet is optimized (i.e. reduced to a minimum)

<span id="page-31-0"></span>**[SRS\_Eth\_00006] The Socket Adaptor shall be able to transfer data using TCP/IP**

*Description:* The Socket Adaptor shall be able to transfer data using TCP/IP without the

*Rationale:* The protocol overhead introduced by Ethernet and TCP/IP is so large, that

<span id="page-31-2"></span>**[SRS\_Eth\_00048] SoAd shall implement a mechanism to bi-directionally route**

*Description:* SoAd shall implement a mechanism to bi-directionally route PDUs between an

5

32 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

introduction of additional protocol overhead.

additional overhead is considered harmful.

**PDUs between an AUTOSAR connector and the TCP/IP stack** d

*Rationale:* This is necessary to allow communication

AUTOSAR connector and the TCP/IP stack.

**without the introduction of additional protocol overhead** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Use Case:* –

*Supporting Material:*

*Use Case:* AUTOSAR API

–

–

required

4

<span id="page-32-0"></span>**[SRS\_Eth\_00049] SoAd shall implement an API towards higher layers, which is**

*Description:* SoAd shall implement an API towards higher layers, which is equivalent to the API provided by interface modules like FrIf, CanIf and LinIf.

<span id="page-32-1"></span>**[SRS\_Eth\_00050] SoAd shall implement an API towards higher layers, which is**

*Description:* SoAd shall implement an API towards higher layers, which is equivalent to the API provided by transport layer modules like FrTP and CanTP.

<span id="page-32-2"></span>**[SRS\_Eth\_00051] The Socket Adaptor shall specify and be able to use a call-back**

the SoAd shall specify and be able to make use of a call-back interface, that reduces the number of required copy actions to and from the TCP/IP stack (optimized parameter) and reduces the latency (call-back functions).

*Description:* The Socket Adaptor shall specify and be able to use a call-back interface

*Use Case:* Instead of a commercial of the shelf TCP/IP stack an optimized automotive

33 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Rationale:* Higher layers shall not be aware of the underlining communication stack.

*Rationale:* Higher layers shall not be aware of the underlining communication stack.

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

–

–

–

**interface towards the TCP/IP stack** d

**equivalent to the API provided by interface modules** d

**equivalent to the API provided by transport layer** d

towards the TCP/IP stack.

TCP/IP stack shall be usable.

*Supporting Material:*

<span id="page-33-1"></span>**[SRS\_Eth\_00069] The Socket Adaptor shall implement a mechanism to share**

<span id="page-33-2"></span>**[SRS\_Eth\_00070] The Socket Adaptor shall implement a mechanism to transmit**

<span id="page-33-0"></span>**[SRS\_Eth\_00116] The Socket Adaptor shall implement a mechanism to transmit**

<span id="page-33-3"></span>**[SRS\_Eth\_00071] The Socket Adaptor shall implement a mechanism to activate**

34 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The SoAd shall implement a mechanism by which it shall be possible to transmit multiple PDUs within the same UDP datagram.

The SoAd shall implement a mechanism by which a socket connection can be

The SoAd shall implement a mechanism by which a PDU shall be transmitted to more than one receiver using the same or a different socket connection and by which a received PDU shall be forwarded to more than one upper layer PDU using the same or a different socket connection to the same or a different upper

layer module. (i.e. fan out to lower and upper layer, fan in from multiple

shared among multiple PDUs from/to the same or different upper layer

**multiple PDUs from/to the same or different upper modules** d

*Use Case:* Transmission of multiple COM-PDUs to the same remote node.

modules. *Rationale:* Minimize resource consumption

–

**PDUs to more than one receiver** d

–

connections)

**multiple PDUs within the same UDP datagram** d

**or deactivate an upper layer using a routing group** d

*Rationale:* Improved bandwidth utilization *Use Case:* Efficient data transmission

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01716\)](#page-57-3)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

The SoAd shall implement a mechanism by which a routing group can be activated or deactivated by an upper layer during runtime. A routing group consist of a number of PDUs from the same or different socket connections which shall be blocked (i.e. not routed to or from the upper layer). A PDU may

only be part of a single routing group.

*Use Case:* Blocking of undesired notifications from a Publish/Subscribe Server

<span id="page-34-0"></span>**[SRS\_Eth\_00124] The SoAd shall implement mechanisms to share the same PDU**

The SoAd shall support configurations that relate multiple remote nodes to one single receive PDU for receptions as well as to one single transmit PDU for transmissions. Upon reception of such a PDU, the SoAd shall be able to provide additional information regarding the remote node to the upper layer. Upon transmission the SoAd shall be able to select one of the multiple possible

targets based on additional information provided by the upper layer.

requested it, without explicit configuration of all possible data paths.

<span id="page-34-1"></span>**[SRS\_Eth\_00131] The SoAd shall support access to measurement counter val-**

35 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The SoAd shall provide an optional API to access measurement counter values, like for example the number of dropped PDUs

**pair for the reception from and transmission to multiple remote nodes** d

*Rationale:* This allows to deliver the response data to the same remote node that

*Use Case:* Scalability of Client/Server Communication

*Rationale:* Blocking of undesired messages

–

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**ues** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01317\)](#page-57-4)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

–

*Use Case:* Interface for diagnostics

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

<span id="page-35-0"></span>**4.5 SWS Diagnostics over IP (DoIP)**

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Dependencies:* [SRS\_Eth\_00021]

changeable by DoIP.

[\[4\]](#page-61-4) ISO13400-2

[\[4\]](#page-61-4) ISO13400-2

[\[4\]](#page-61-4) ISO13400-2

in a network

<span id="page-35-4"></span>**[SRS\_Eth\_00047] DoIP shall be able to access the DHCP host name option.** d

*Description:* The value used in the DHCP host name option shall be accessible and

<span id="page-35-1"></span>**[SRS\_Eth\_00024] DoIP messages shall be bi-directionally routed** d

*Rationale:* This is necessary to allow DoIP communication

<span id="page-35-2"></span>**[SRS\_Eth\_00025] Valid DoIP messages shall be recognized** d

*Rationale:* This is necessary to ensure correct DoIP communication

<span id="page-35-3"></span>**[SRS\_Eth\_00026] DoIP Vehicle Identification shall be provided** d

*Rationale:* This is necessary to determine the IP addresses of the DoIP entity

*Description:* DoIP shall provide a mechanism to identify a vehicle respective its DoIP entity

5

36 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* DoIP shall provide a mechanism to recognize valid DoIP Messages

*Description:* DoIP shall implement a mechanism to bi-directionally route DoIP messages between the vehicle networks and TCP sockets.

4

<span id="page-36-0"></span>**[SRS\_Eth\_00027] DoIP diagnostic message shall have a format** d

*Description:* DoIP shall implement a message format to allow the routing of diagnostic

<span id="page-36-1"></span>**[SRS\_Eth\_00028] Multiple DoIP sockets shall be allowed on a single port** d

<span id="page-36-2"></span>**[SRS\_Eth\_00080] DoIP shall implement a mechanism to retrieve diagnostic**

37 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

DoIP shall implement a mechanism to retrieve the diagnostic power

mode of a DoIP Entity via a diagnostic power mode request as described in ISO 13400-2:2012. The service is needed to provide the tester with the

*Rationale:* This is necessary for the efficient use of socket communication

diagnostic capability information.

DoIP shall implement a mechanism to allow the use and assignment of multiple

sockets on a single port, while ensuring that no active communication is

*Supporting Material:*

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

**power mode** d

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Supporting Material:*

*Description:*

*Supporting Material:*

[\[4\]](#page-61-4) ISO13400-2

messages *Rationale:* This is necessary to allow DoIP

[\[4\]](#page-61-4) ISO13400-2

disturbed

[\[4\]](#page-61-4) ISO13400-2

*Rationale:* This is necessary to allow DoIP

[\[4\]](#page-61-4) ISO13400-2

<span id="page-37-0"></span>**[SRS\_Eth\_00081] DoIP shall be able to dynamically maintain connection to dif-**

DoIP shall be able to dynamically maintain the connection to

<span id="page-37-1"></span>**[SRS\_Eth\_00082] DoIP shall implement a mechanism to retrieve Entity Status** d

<span id="page-37-2"></span>**[SRS\_Eth\_00083] DoIP shall implement a mechanism to check if diagnostic**

<span id="page-37-3"></span>**[SRS\_Eth\_00084] DoIP shall implement routing activation mechanism** d

mechanisms described in ISO 13400-2:2012

DoIP shall implement a mechanism to allow the selective activation of diagnostics on all supported socket connections with the Routing activation

5

38 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

DoIP shall implement a mechanism to retrieve the entity status information of a DoIP Entity via an Entity status request as described in ISO 13400-2:2012. The service is needed to provide the tester with the diagnostic capability information

DoIP shall implement a mechanism to check if the connected testers are still available to allow an efficient management of connections for diagnostics from the DoIP entity point of view. The alive check mechanism shall be according to

different testers as described in ISO 13400-2:2012

*Rationale:* This is necessary to allow DoIP

*Rationale:* This is necessary to allow DoIP

[\[4\]](#page-61-4) ISO13400-2

13400-2:2012. *Rationale:* This is necessary to allow DoIP

[\[4\]](#page-61-4) ISO13400-2

[\[4\]](#page-61-4) ISO13400-2

**ferent testers** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

**testers are alive** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Description:*

*Supporting Material:*

*Description:*

4

<span id="page-38-1"></span>**[SRS\_Eth\_00104] DoIP shall support USDT and UUDT messages according to**

*Description:* DoIP module shall support both the interface-API (for UUDT) and the transport

<span id="page-38-2"></span>**[SRS\_Eth\_00031] The Ethernet Interface shall be pre-compile time configurable**

polling mode the main function shall check for received frames.

*Use Case:* For low latency interrupt mode is crucial. On systems with high system load the

<span id="page-38-3"></span>**[SRS\_Eth\_00032] The Ethernet Interface shall provide hardware configuration**

39 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

polling mode reduces the system load

The Ethernet Interface shall provide configuration for interrupt and polling mode. In interrupt mode received frames shall be reported from the driver. In

transfer) and UUDT (Unacknowledged unsegmented data transfer) messages.

*Rationale:* DoIP shall be able to route both USDT (Unacknowledged segmented data

layer API towards the PduR for USDT.

*Rationale:* This is necessary to allow DoIP

[\[4\]](#page-61-4) ISO13400-2

*Use Case:* Routing of USDT and UUDT messages

[\[43\]](#page-63-14) ISO 14229-5

<span id="page-38-0"></span>**4.6 SWS Ethernet Interface (EthIf)**

*Rationale:* Interface and interaction

–

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-57-5)*

**for interrupt or polling.** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**and initialization.** d

**ISO 14229-5** d

*Supporting Material:*

*Description:* The Ethernet Interface shall provide hardware independent configuration and

*Use Case:* Exchanging the used Ethernet controller and transceiver shall be transparent and only be reflected by replacing the used driver.

<span id="page-39-0"></span>**[SRS\_Eth\_00033] The Ethernet Interface shall provide indication for link state**

*Description:* The Ethernet Interface shall provide indication for link state change of

*Use Case:* Disconnection of the cable results in invalid IP address. Thus a valid IP

<span id="page-39-1"></span>**[SRS\_Eth\_00072] The Ethernet Interface shall provide VLAN support** d

The Ethernet Interface shall support VLAN tagging of Ethernet frames

<span id="page-39-2"></span>**[SRS\_Eth\_00132] The Ethernet Interface shall support access to measurement**

40 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

according to IEEE 802.1Q, i.e. add/remove VLAN tag at transmission/reception of Ethernet frames. A VLAN shall appear as a separate EthIf controller to the upper layer. The VLAN identifier shall be specified via EthIf configuration; the VLAN priority shall be specified by the upper layer as part of the transmission

initialization interface.

connected transceivers.

assignment cycle has to be started.

request and ignored at reception.

*Use Case:* Separation of internal and external vehicle communication

*Rationale:* Hardware abstraction

–

*Rationale:* Interface and interaction

–

*Rationale:* Separation of logical networks

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**counter values** d

*Supporting Material:*

**change.** d

*Description:* The Ethernet Interface shall provide an optional API to access measurement counter values, like for example the number of dropped frames

<span id="page-40-2"></span>**[SRS\_Eth\_00156]**{DRAFT} **The Ethernet Interface shall provide indication for a**

channel if it's configured as a communication slave.

*Use Case:* If an ECU acts as an communication slave on the communication channel, the

<span id="page-40-3"></span>**[SRS\_Eth\_00157] The Ethernet Interface shall trigger requested modes for Ethernet hardware with wake-up capability even if the requested mode has already**

*Description:* The Ethernet Interface shall re-trigger requested modes for Ethernet hardware

<span id="page-40-1"></span>**[SRS\_Eth\_00035] The Ethernet Driver shall be pre-compile time configurable for**

41 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Use Case:* Wake-up of the Ethernet switched network, due to a PNC request.

OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep and wake-up capability over data line. The EthIf shall forward a received sleep request to EthSM to shut down the communication

ECU shall follow the communication requests of its communication master

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

with wake-up capability even if the requested mode has already been reached

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

An Ethernet switch network need to trigger wake-up and propagate the wake-up on the whole network to signal connected ECUs about a

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**received sleep request.** d

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

**been reached.** d

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

**interrupt or polling.** d

*Use Case:* Interface for diagnostics

–

*Rationale:* Interface and interaction

2017)

2017)

<span id="page-40-0"></span>**4.7 SWS Ethernet Driver (Eth)**

communication request

*Description:* The Ethernet Driver shall provide configuration for interrupt and polling mode.

*Use Case:* For low latency interrupt mode is crucial. On systems with high system load the

<span id="page-41-0"></span>**[SRS\_Eth\_00036] The Ethernet Driver shall provide hardware configuration and**

*Description:* The Ethernet Driver shall provide hardware independent configuration and

*Use Case:* Exchanging the used Ethernet controller shall be transparent and only be

<span id="page-41-1"></span>**[SRS\_Eth\_00073] The Ethernet Driver shall support to receive MAC broadcast**

*Description:* The Ethernet driver shall support the configuration of the Ethernet controller to

<span id="page-41-2"></span>**[SRS\_Eth\_00074] The Ethernet Driver shall support to receive MAC groupcast**

*Description:* The Ethernet driver shall support the configuration of the Ethernet controller to

5

42 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

reflected by replacing the used driver.

receive MAC broadcast frames.

receive MAC multicast frames.

*Rationale:* Reception of frames by multiple nodes

*Rationale:* Reception of frames by all nodes

*Use Case:* ARP Request

–

*Use Case:* Notification messages

polling mode reduces the system load

initialization interface.

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

**frames** d

*Supporting Material:*

**frames** d

**initialization.** d

–

*Rationale:* Hardware abstraction

–

*Supporting Material:*

In interrupt mode received frames shall be reported from the driver.

4

The Ethernet driver shall provide an implementation which allows time stamping of Ethernet frames for time synchronized messages. This

implementation has to be compatible as defined in "[\[9\]](#page-61-9), ANNEX B.1.2 Time

If this granularity could be ensured less than 100% by the supported hardware an additional software solution within the driver might be needed. However, a 100% software solution, by using resources outside of the Ethernet controller,

The Ethernet Driver shall provide interfaces to read out statistic counter values

(such as number of received, transmitted and dropped frames, etc.) for

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

–

*Use Case:* GlobalTimeSynchronization

diagnostic analysis.

–

<span id="page-42-0"></span>**[SRS\_Eth\_00105] Support of time stamping in hardware** d

measurement granularity".

e.g. own GPT etc., is not recommended. *Rationale:* Efficient implementation without hidden hardware resources

<span id="page-42-1"></span>**[SRS\_Eth\_00127] The Ethernet Driver shall provide statistic counter values** d

<span id="page-42-2"></span>**[SRS\_Eth\_00146] The Ethernet Driver shall provide 10BASE-T1S support** d

*Use Case:* Support of ECUs which are connected via 10BASE-T1S compliant hardware

5

43 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The Ethernet Driver shall support 10BASE-T1S compliant hardware

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

*Use Case:* Diagnostics

–

*Rationale:* Hardware abstraction

4

[\[45\]](#page-63-16) OPEN Alliance TC14

*Description:* The Ethernet Driver shall support SPI interface

[\[45\]](#page-63-16) OPEN Alliance TC14

<span id="page-43-3"></span>**[SRS\_Eth\_00148] The Ethernet Driver shall support MII** d

*Description:* The Ethernet Driver shall support MII interface

[\[45\]](#page-63-16) OPEN Alliance TC14

<span id="page-43-0"></span>**4.8 SWS Ethernet Transceiver Driver (EthTrcv)**

<span id="page-43-2"></span>**[SRS\_Eth\_00147]**{DRAFT} **The Ethernet Driver shall support SPI** d

*Use Case:* Support of ECUs which are using 10BASE-T1S compliant hardware

*Use Case:* Support of ECUs which are using 10BASE-T1S compliant hardware

<span id="page-43-1"></span>**[SRS\_Eth\_00039] The Ethernet Transceiver Driver shall provide hardware con-**

*Description:* The Ethernet Transceiver Driver shall provide hardware independent

*Use Case:* Exchanging the used Ethernet transceiver shall be transparent and only be

44 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

configuration and initialization interface.

reflected by replacing the used driver.

*Supporting Material:*

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Rationale:* Hardware access

*Rationale:* Hardware access

**figuration and initialization.** d

*Rationale:* Hardware abstraction

–

<span id="page-44-2"></span>**[SRS\_Eth\_00040] The Ethernet Transceiver Driver shall provide access to the**

<span id="page-44-3"></span>**[SRS\_Eth\_00117] The Ethernet Transceiver Driver shall provide access to stan-**

*Description:* The Ethernet Transceiver Driver shall provide access to standardized hardware

<span id="page-44-0"></span>**[SRS\_Eth\_00106] The Ethernet Transceiver Driver shall switch on/off wake up**

*Description:* The Ethernet Transceiver Driver shall enable and disable wake up functionality of connected transceivers if supported by the hardware.

<span id="page-44-1"></span>**[SRS\_Eth\_00107] The Ethernet Transceiver Driver shall support access to the**

45 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

features such as signal quality measurement and physical layer test modes.

*Description:* The Ethernet Transceiver Driver shall provide access to the link state of

*Use Case:* Disconnection of the cable results in invalid IP address. Thus a valid IP

connected transceivers.

assignment cycle has to be started.

*Rationale:* Interface and interaction

–

**dardized hardware features** d

*Rationale:* Hardware abstraction *Use Case:* Diagnostics and monitoring

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01920\)](#page-60-6)*

**functionality at pre compile time.** d

*Use Case:* Wake up the ECU by bus

–

c*[\(RS\\_BRF\\_01104,](#page-57-6) [RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* Support the transceivers' wake-up capabilities

**link state.** d

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

*Dependencies:* –

**wake up reason.** d

*Supporting Material:*

*Supporting Material:*

*Description:* The Ethernet Transceiver Driver shall provide access to the wake up reason of connected transceivers if supported by the hardware.

<span id="page-45-0"></span>**[SRS\_Eth\_00108] The Ethernet Transceiver Driver shall be able to wake-up an**

*Description:* The Ethernet stack shall be able to wake-up an Ethernet network if supported

<span id="page-45-1"></span>**[SRS\_Eth\_00151] The Ethernet Transceiver Driver shall support a controlled link**

*Use Case:* Used to set the Ethernet hardware in a sleep mode after network management has finished the synchronous shut down of the communication.

<span id="page-45-2"></span>**[SRS\_Eth\_00152]**{DRAFT} **The Ethernet Transceiver Driver shall be able to react**

46 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

confirmation of the linked communication partner.

*Rationale:* OA TC10 compatible hardware provide sleep handling to put linked communication partner synchronous in a sleep mode

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep capability over data line. Therefore the EthTrcv shall provide a possibility to trigger a sleep request to shut down the link with a

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

*Use Case:* Different handling of the wake-up event (e.g. starting/non starting of

*Rationale:* Distinguish between wake-up by bus or other wake-up

communication after a wake-up)

*Dependencies:* –

**Ethernet network.** d

*Dependencies:* –

**shutdown (sleep request)** d

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

–

c*[\(RS\\_BRF\\_01104,](#page-57-6) [RS\\_BRF\\_01776\)](#page-58-0)*

by hardware.

2017)

2017)

**on sleep request received from the network.** d

*Rationale:* Support the Ethernet PHY's wake-up capabilities *Use Case:* Wake up the Ethernet network actively on dataline

c*[\(RS\\_BRF\\_01104,](#page-57-6) [RS\\_BRF\\_01776,](#page-58-0) [RS\\_Main\\_00430\)](#page-60-5)*

*Supporting Material:*

OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep and wake-up capability over data line. Therefore the EthTrcv shall provide a possibility to react on sleep request received from the

ECU shall follow the communication requests of its communication master

OPEN ALLIANCE(OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep and wake-up capability over data line. Therefore the Ethernet Transceiver Driver shall support a possibility to configure the Ethernet

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

*Rationale:* OA TC10 compatible hardware provide sleep handling to put linked communication partner synchronous in a sleep mode

**Ethernet hardware (PHY) according to the wake-up handling.** d

hardware regarding the wake-up handling:

*Use Case:* If an ECU acts as a communication slave on the communication channel, the

<span id="page-46-0"></span>**[SRS\_Eth\_00153] The Ethernet Transceiver Driver shall be able to configure the**

• Forward a remote received wake-up request • Forward a local received wake-up request • Enable / Disable wake-up request forwarding

*Rationale:* OA TC10 compatible hardware provide wake-up forwarding to ensure a fast

*Use Case:* An Ethernet switched network has to be configured regarding the wake-up forwarding to ensure a fast propagation of a wake-up request

<span id="page-46-1"></span>**[SRS\_Eth\_00154] The Ethernet Transceiver Driver shall provide a possibility to**

*Description:* The Ethernet Transceiver Driver shall provide a possibility to re-trigger a wake-up request of active communication request

*Use Case:* Overcome error scenarios where disturbing pulse inhibit propagation of

5

47 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

disturbing pulse on the data line.

wake-up on data line

• Timing constraints regarding local wake-up request

propagation of a wake-up request within an Ethernet switched network

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

An Ethernet switched network need to re-trigger a wake-up request to ensure reliability and availability of communication requests within an Ethernet switched network. Repeating a wake-up request could overcome error scenarios where the propagation of a wake-up request was inhibited due to

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

link partner.

2017)

2017)

**re-trigger a wake-up request.** d

4

<span id="page-47-2"></span>**[SRS\_Eth\_00155] The Ethernet Transceiver Driver shall provide a possibility to**

not confirm a sleep request for some reasons (error scenario)

<span id="page-47-0"></span>**[SRS\_Eth\_00149] The Ethernet Transceiver Driver shall provide 10BASE-T1S**

*Description:* The Ethernet Transceiver Driver shall support 10BASE-T1S compliant

*Use Case:* Support of ECUs which are connected via 10BASE-T1S compliant hardware

<span id="page-47-1"></span>**[SRS\_Eth\_00150] The Ethernet Transceiver Driver shall provide MII interface** d

5

48 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Use Case:* Support of ECUs which are using 10BASE-T1S compliant hardware

connected ECU in an Ethernet switched network

*Use Case:* Overcome error scenarios where a sleep request

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

The Ethernet Transceiver Driver shall provide a possibility to re-trigger a sleep request, if the sleep request was not accepted by the Ethernet hardware of the

An ECU which is connected to an Ethernet switched network that uses OA TC10 compliant Ethernet hardware need to re-trigger a sleep request, if the Ethernet hardware of the connected ECU has not confirmed to transit to sleep mode. The ECU which initiated the sleep request, shall repeat the sleep request a configurable amount of time. If the repetitions of the sleep requests were not confirmed by the Ethernet hardware of the connected ECU, the ECU which initiate the sleep request shall shutdown the affected communication channel. This shall avoid to keep an ECU awake if the Ethernet hardware do

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**support** d

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

*Dependencies:* –

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

**re-trigger a sleep request.** d

2017)

2017)

hardware.

[\[45\]](#page-63-16) OPEN Alliance TC14

*Description:* The Ethernet Driver shall support MII interface

(standalone transceiver)

*Rationale:* Hardware abstraction

c*[\(RS\\_BRF\\_01104,](#page-57-6) [RS\\_BRF\\_01776\)](#page-58-0)*

*Rationale:* Hardware abstraction

4

<span id="page-48-1"></span>**[SRS\_Eth\_00118] Transparent interface to underlying EthTrcv module(s)** d

hardware architecture of Switches and Transceivers.

*Description:* The Ethernet Switch Driver shall provide the hardware status to the upper layer. *Rationale:* To read for example the link state the Ethernet Switch Driver needs to provide interfaces to read the status of the connected port hardware.

*Description:* Ethernet Switch Driver shall provide an interface for managing and controlling

switches and their ports, such an interface has to be provided. 5

49 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

Automotive Ethernet networks can include managed switches with MII and/or SPI interfaces. The Ethernet Switch Driver shall give access to the needed interfaces. For the management, i.e. control and configuration of these

Ethernet Switch Driver shall provide a transparent interface to underlying Eth Trcv module(s) for transceiver related APIs (GetLinkState, GetBaudRate, Get

Transceiver related interfaces like GetLinkState, GetBaudRate or GetDuplex Mode shall be accessible without the dedicated knowledge of the underlying

[\[45\]](#page-63-16) OPEN Alliance TC14

<span id="page-48-0"></span>**4.9 SWS Ethernet Switch Driver (EthSwt)**

DuplexMode, etc.)

<span id="page-48-2"></span>**[SRS\_Eth\_00119] Access to hardware status of ports** d

<span id="page-48-3"></span>**[SRS\_Eth\_00120] Hardware access via MII and/or SPI** d

over SPI and/or MII.

*Use Case:* Access to Transceiver Driver

–

*Use Case:* Access to ports

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01104,](#page-57-6) [RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Rationale:*

4

*Description:* Ethernet Switch Driver shall provide an interface to configure forwarding rules

*Description:* Ethernet Switch Driver shall be able to store configurations persistently.

*Rationale:* It shall be possible to store the Switch configuration in the non volatile memory.

5

50 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

Beside the possibility to statically configure a switch, switches are able to automatically learn certain parameters. This learning process should be executed at assembly time or after replacement of ECUs with spare parts. Therefore, a process needs to be defined which triggers the learning process in these scenarios and also allows a persistent storage of learned parameters.

This Semi-static Auto-Configuration will be used in assembly and maintenance situations where Ethernet components are connected for the first time or

Ethernet Switch Driver shall provide an interface to configure forwarding rules like ARL tables, VLAN memberships, priority regenerations and transmit

*Use Case:* Control Switch hardware with MII or SPI interface

<span id="page-49-1"></span>**[SRS\_Eth\_00121] Configuration of forwarding rules** d

schedulers and shapers.

<span id="page-49-2"></span>**[SRS\_Eth\_00122] Persistent storage of configurations** d

of the hardware.

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

–

*Use Case:* Control forwarding rules

–

*Use Case:* Store Configuration persistently

<span id="page-49-0"></span>**[SRS\_Eth\_00087] Semi-Static Auto-Configuration** d

replaced by spare parts.

*Use Case:* Necessary for each Ethernet-ECU

–

*Supporting Material:*

*Rationale:*

*Supporting Material:*

4

*Description:* Ethernet Switch Driver shall support all necessary configuration parameters to allow filtering and policing if supported by the hardware. *Rationale:* These mechanisms can be used to avoid bursts, restrict babbling idiots and to

> The Ethernet Switch Driver shall provide interfaces to support testing and diagnostic functionalities like port mirroring, cable diagnostics and port monitoring depending on the possibilities of the used hardware.

To use diagnostic functionalities of switches and the connected transceivers, the Ethernet Switch Driver shall provide interfaces to configure test modes and

The Ethernet Switch Driver shall enable switch frame management control for Ethernet frames regarding a switch port specific ingress and egress handling as well as providing a switch port specific timestamp, depending on the

Switch frame management control is essential for upper layer modules, in particular for EthTSyn, which requires port specific information associated to a

read diagnostic data from the switch and/or transceiver hardware.

<span id="page-50-0"></span>**[SRS\_Eth\_00125] The Ethernet Switch Driver shall support switch frame man-**

time synchronization or path-delay measurement frame.

5

51 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Supporting Material:*

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**agement** d

*Description:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

–

–

*Use Case:* Testing and Diagnostics

–

<span id="page-50-1"></span>**[SRS\_Eth\_00114] Ethernet Switch Filtering and Policing** d

prevent denial of service attacks.

<span id="page-50-2"></span>**[SRS\_Eth\_00123] Testing and diagnostic of switch ports** d

possibilities of the used hardware.

*Use Case:* Global time synchronization over Ethernet

*Use Case:* Ensure bandwidth for critical applications

4

The Ethernet Switch Driver module shall allow to handle resets of the host ECU and the switch hardware independently, i.e. the reset of either one shall not require a restart of the other. To ensure the correct operation of the switch hardware, it shall be possible to verify the switch configuration and to determine

<span id="page-51-2"></span>**[SRS\_Eth\_00126] Independent reset of host ECU and switch hardware** d

*Rationale:* This allows the continuous operation of the host ECU and the switch hardware.

<span id="page-51-3"></span>**[SRS\_Eth\_00128] The Ethernet Switch Driver shall provide statistic counter val-**

frames, etc.) per individual port for diagnostic analysis.

<span id="page-51-1"></span>**[SRS\_Eth\_00043] The Ethernet State Manager shall provide network configura-**

*Description:* The Ethernet State Manager shall provide network independent configuration

5

52 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

The Ethernet Switch Driver shall provide shall provide interfaces to read out statistic counter values (such as number of received, transmitted and dropped

if a reconfiguration is required.

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01660\)](#page-57-7)*

*Use Case:* Continuous operation

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**ues per port** d

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**tion and initialization.** d

*Use Case:* Diagnostics

–

<span id="page-51-0"></span>**4.10 SWS Ethernet State Manager (EthSM)**

and initialization interface.

4

<span id="page-52-0"></span>**[SRS\_Eth\_00158] The Ethernet state manager shall trigger requested modes for Ethernet hardware with wake-up capability even if the requested mode has al-**

<span id="page-52-1"></span>**[SRS\_Eth\_00159]**{DRAFT} **The Ethernet state manager shall forward sleep requests indicated by the maintained Ethernet hardware that act as communication**

The Ethernet State Manager shall re-trigger requested modes for an Ethernet network with wake-up capability even if the requested mode has already been

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

The Ethernet state manager shall forward sleep requests indicated by the maintained Ethernet hardware that act as communication slaves to the

capability could only be requested remotely (passive wake-up) by its

sleep request, the request shall be indicated directly to the ComM

53 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

A communication channel that acts as a communication slave without wake-up

corresponding communication master. If the used Ethernet hardware detect a

Ethernet communication channels which use Ethernet hardware that support of OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017) and do NOT using network management. Only single ECU which do NOT maintain an Ethernet switch could have a communication channels which act

[\[44\]](#page-63-15) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

An Ethernet switch network need to trigger wake-up and propagate the wake-up on the whole network to signal connected ECUs about a

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

replacing the used State Manager.

*Rationale:* Hardware abstraction

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01664\)](#page-57-8)*

reached

*Dependencies:* [SRS\_Eth\_00157]

2017)

**slaves to the responsible upper layer.** d

2017)

communication request

responsible upper layer

as communication slave.

*Use Case:* Wake-up of the Ethernet switched network, due to a PNC request.

*Dependencies:* –

**ready been reached.** d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

c*[\(RS\\_Main\\_00430\)](#page-60-5)*

<span id="page-53-0"></span>**4.11 SWS UDP Network Management (UdpNm)**

**transmission of network management information.** d

*Rationale:* Hardware abstraction

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01680\)](#page-57-9)*

*Rationale:* Bus independence

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01680\)](#page-57-9)*

<span id="page-53-1"></span>**4.12 SWS Service Discovery (Sd)**

wire.

–

protocols.

*Use Case:* Replacement of CAN by Ethernet and IP

*Dependencies:* –

**tionality of CAN NM.** d

*Dependencies:* –

*Supporting Material:*

**protocol** d

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Supporting Material:*

<span id="page-53-2"></span>**[SRS\_Eth\_00037] The UDP Network Management shall provide an interface for**

*Description:* The UDP Network Management shall provide an interface to send and receive

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

<span id="page-53-3"></span>**[SRS\_Eth\_00075] The UDP Network Management shall at least provide the func-**

*Description:* The UDP Network Management shall match the functionality of CAN NM. (i.e Including optional services such as Partial Networking)

<span id="page-53-4"></span>**[SRS\_Eth\_00076] The APIs of the Service Discovery module shall support any**

54 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The APIs of the Sd module shall encapsulate the use of any protocol on the

*Rationale:* The Sd functionality may be achieved with any number of different wire

network management information over UDP.

replacing the used Network Management.

<span id="page-54-0"></span>**4.13 Non-Functional Requirements (Qualities)**

<span id="page-54-6"></span>**[SRS\_Eth\_00077] The TCP/IP stack shall be implemented as independent sub-**

*Rationale:* The TCP/IP protocol suite is too large to be implemented in a monolithic block.

<span id="page-54-5"></span>**[SRS\_Eth\_00078] The SoAd module shall be the sole PDU interface to the TCP/**

*Description:* SoAd module shall be the single PDU interface to the TCP/IP stack for

Single implementations of PDU to socket transformation *Use Case:* PDU communication via Ethernet used by multiple AUTOSAR modules.

<span id="page-54-4"></span>**[SRS\_Eth\_00029] Ethernet Interface shall be the single interface of all Ethernet**

5

55 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

transceiver (Ethernet Transceiver Driver).

The Ethernet Interface shall be the single interface for all upper modules (i.e. TCP/IP module and Ethernet State Manager) to the lower layer Ethernet hardware drivers for each Ethernet controller (Ethernet Driver) and Ethernet

*Description:* The TCP/IP stack shall be implemented as independent sub-modules.

<span id="page-54-1"></span>**4.13.1 SWS TCP/IP Protocol Stack**

–

<span id="page-54-2"></span>**4.13.2 SWS Socket Adaptor (SoAd)**

–

<span id="page-54-3"></span>**4.13.3 SWS Ethernet Interface (EthIf)**

**modules to the Ethernet hardware drivers.** d

AUTOSAR modules.

Modular design

**modules.** d

*Supporting Material:*

**IP stack** d

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-59-0)*

4

<span id="page-55-2"></span>**[SRS\_Eth\_00030] The Ethernet Interface shall be independent of the actual hard-**

upper layer modules (i.e. TCP/IP module and Ethernet State Manager).

*Description:* The Ethernet Interface shall provide a hardware independent interface to its

*Use Case:* Exchanging the used Ethernet controller and transceiver shall be transparent and only be reflected by replacing the used driver.

<span id="page-55-3"></span>**[SRS\_Eth\_00034] An Ethernet Driver shall offer a hardware independent inter-**

*Description:* An Ethernet Driver shall offer a hardware independent interface for all Ethernet

<span id="page-55-4"></span>**[SRS\_Eth\_00038] An Ethernet Transceiver Driver shall offer a hardware indepen-**

56 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Use Case:* Exchanging the used Ethernet controller shall be transparent and only be

controllers of the same type

<span id="page-55-1"></span>**4.13.5 SWS Ethernet Transceiver Driver (EthTrcv)**

reflected by replacing the used driver.

*Use Case:* Multiple software modules shall transmit and receive data through multiple

Ethernet connections in a uniform way.

*Rationale:* Interface and interaction

–

*Rationale:* Portability and reusability

–

<span id="page-55-0"></span>**4.13.4 SWS Ethernet Driver (Eth)**

*Rationale:* Hardware abstraction

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**dent interface.** d

*Supporting Material:*

*Supporting Material:*

**face.** d

*Supporting Material:*

**ware.** d

*Description:* An Ethernet Transceiver Driver shall offer a hardware independent interface for

<span id="page-56-2"></span>**[SRS\_Eth\_00041] An Ethernet State Manager shall offer network independent**

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

<span id="page-56-3"></span>**[SRS\_Eth\_00042] A UDP Network Management shall offer network independent**

*Description:* A UDP Network Management shall offer network independent interface

replacing the used Network Management.

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

5

57 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

An Ethernet State Manager shall offer network independent state handling.

*Use Case:* Exchanging the used Ethernet transceiver shall be transparent and only be

all Ethernet transceivers of the same type

reflected by replacing the used driver.

*Rationale:* Hardware abstraction

–

<span id="page-56-0"></span>**4.13.6 SWS Ethernet State Manager (EthSM)**

- Uninitialized

*Rationale:* Hardware abstraction

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01664\)](#page-57-8)*

*Rationale:* Hardware abstraction

- No Communication - Full Communication

<span id="page-56-1"></span>**4.13.7 SWS UDP Network Management (UdpNm)**

replacing the used State Manager.

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-58-0)*

**state handling** d

*Description:*

*Supporting Material:*

**interface.** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

4

The following table references the features specified in [\[46\]](#page-63-17) and links to the fulfillments

**Feature Description Satisfied by**

<span id="page-57-4"></span>**[RS\_BRF\_01317]** AUTOSAR shall support SOME/IP [\[SRS\\_Eth\\_00124\]](#page-34-0)

<span id="page-57-2"></span>**[RS\_BRF\_01656]** AUTOSAR communication shall support XCP [\[SRS\\_Eth\\_00056\]](#page-10-1)

distribution and synchronization of a Global Time

mechanism to keep a bus awake, and to be kept

aggregate multiple PDUs to one PDU dynamically

58 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Supporting Material:*

of these.

–

c*[\(RS\\_BRF\\_01776,](#page-58-0) [RS\\_BRF\\_01680\)](#page-57-9)*

<span id="page-57-0"></span>**5 Requirements Tracing**

<span id="page-57-1"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall provide standardized interfaces

ECUs and buses

<span id="page-57-5"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support system diagnostic functionality

<span id="page-57-7"></span>**[RS\_BRF\_01660]** AUTOSAR communication shall support

<span id="page-57-9"></span>**[RS\_BRF\_01680]** AUTOSAR communication shall support

<span id="page-57-3"></span>**[RS\_BRF\_01716]** AUTOSAR communication shall support to

awake by a bus

across different networks

<span id="page-57-8"></span>**[RS\_BRF\_01664]** AUTOSAR communication shall support a state management of buses

<span id="page-57-6"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and wake-up of

AUTOSAR CP R21-11

[\[SRS\\_Eth\\_00053\]](#page-9-4) [\[SRS\\_Eth\\_00058\]](#page-11-3) [\[SRS\\_Eth\\_00103\]](#page-11-4)

[\[SRS\\_Eth\\_00106\]](#page-44-0) [\[SRS\\_Eth\\_00107\]](#page-44-1) [\[SRS\\_Eth\\_00108\]](#page-45-0) [\[SRS\\_Eth\\_00149\]](#page-47-0) [\[SRS\\_Eth\\_00150\]](#page-47-1)

[\[SRS\\_Eth\\_00024\]](#page-35-1) [\[SRS\\_Eth\\_00025\]](#page-35-2) [\[SRS\\_Eth\\_00026\]](#page-35-3) [\[SRS\\_Eth\\_00027\]](#page-36-0) [\[SRS\\_Eth\\_00028\]](#page-36-1) [\[SRS\\_Eth\\_00047\]](#page-35-4) [\[SRS\\_Eth\\_00080\]](#page-36-2) [\[SRS\\_Eth\\_00081\]](#page-37-0) [\[SRS\\_Eth\\_00082\]](#page-37-1) [\[SRS\\_Eth\\_00083\]](#page-37-2) [\[SRS\\_Eth\\_00084\]](#page-37-3) [\[SRS\\_Eth\\_00104\]](#page-38-1)

[\[SRS\\_Eth\\_00125\]](#page-50-0)

[\[SRS\\_Eth\\_00041\]](#page-56-2) [\[SRS\\_Eth\\_00043\]](#page-51-1)

[\[SRS\\_Eth\\_00037\]](#page-53-2) [\[SRS\\_Eth\\_00042\]](#page-56-3) [\[SRS\\_Eth\\_00075\]](#page-53-3)

[\[SRS\\_Eth\\_00116\]](#page-33-0)

<span id="page-58-0"></span>**[RS\_BRF\_01776]** AUTOSAR communication shall support Ethernet [\[SRS\\_Eth\\_00001\]](#page-29-1)

59 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

AUTOSAR CP R21-11

[\[SRS\\_Eth\\_00002\]](#page-29-2) [\[SRS\\_Eth\\_00004\]](#page-29-3) [\[SRS\\_Eth\\_00005\]](#page-29-4) [\[SRS\\_Eth\\_00006\]](#page-31-0) [\[SRS\\_Eth\\_00008\]](#page-30-0) [\[SRS\\_Eth\\_00009\]](#page-30-1) [\[SRS\\_Eth\\_00011\]](#page-30-2) [\[SRS\\_Eth\\_00012\]](#page-30-3) [\[SRS\\_Eth\\_00013\]](#page-31-1) [\[SRS\\_Eth\\_00029\]](#page-54-4) [\[SRS\\_Eth\\_00030\]](#page-55-2) [\[SRS\\_Eth\\_00031\]](#page-38-2) [\[SRS\\_Eth\\_00032\]](#page-38-3) [\[SRS\\_Eth\\_00033\]](#page-39-0) [\[SRS\\_Eth\\_00034\]](#page-55-3) [\[SRS\\_Eth\\_00035\]](#page-40-1) [\[SRS\\_Eth\\_00036\]](#page-41-0) [\[SRS\\_Eth\\_00037\]](#page-53-2) [\[SRS\\_Eth\\_00038\]](#page-55-4) [\[SRS\\_Eth\\_00039\]](#page-43-1) [\[SRS\\_Eth\\_00040\]](#page-44-2) [\[SRS\\_Eth\\_00041\]](#page-56-2) [\[SRS\\_Eth\\_00042\]](#page-56-3) [\[SRS\\_Eth\\_00043\]](#page-51-1) [\[SRS\\_Eth\\_00048\]](#page-31-2) [\[SRS\\_Eth\\_00049\]](#page-32-0) [\[SRS\\_Eth\\_00050\]](#page-32-1) [\[SRS\\_Eth\\_00051\]](#page-32-2) [\[SRS\\_Eth\\_00069\]](#page-33-1) [\[SRS\\_Eth\\_00070\]](#page-33-2) [\[SRS\\_Eth\\_00071\]](#page-33-3) [\[SRS\\_Eth\\_00072\]](#page-39-1) [\[SRS\\_Eth\\_00073\]](#page-41-1) [\[SRS\\_Eth\\_00074\]](#page-41-2) [\[SRS\\_Eth\\_00075\]](#page-53-3) [\[SRS\\_Eth\\_00076\]](#page-53-4) [\[SRS\\_Eth\\_00078\]](#page-54-5) [\[SRS\\_Eth\\_00087\]](#page-49-0) [\[SRS\\_Eth\\_00088\]](#page-25-1) [\[SRS\\_Eth\\_00105\]](#page-42-0) [\[SRS\\_Eth\\_00106\]](#page-44-0) [\[SRS\\_Eth\\_00107\]](#page-44-1) [\[SRS\\_Eth\\_00108\]](#page-45-0) [\[SRS\\_Eth\\_00114\]](#page-50-1) [\[SRS\\_Eth\\_00116\]](#page-33-0) [\[SRS\\_Eth\\_00117\]](#page-44-3) [\[SRS\\_Eth\\_00118\]](#page-48-1)

<span id="page-59-0"></span>**[RS\_BRF\_01784]** AUTOSAR communication shall support the IP

60 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

protocol stack

AUTOSAR CP R21-11

[\[SRS\\_Eth\\_00119\]](#page-48-2) [\[SRS\\_Eth\\_00120\]](#page-48-3) [\[SRS\\_Eth\\_00121\]](#page-49-1) [\[SRS\\_Eth\\_00122\]](#page-49-2) [\[SRS\\_Eth\\_00123\]](#page-50-2) [\[SRS\\_Eth\\_00125\]](#page-50-0) [\[SRS\\_Eth\\_00126\]](#page-51-2) [\[SRS\\_Eth\\_00127\]](#page-42-1) [\[SRS\\_Eth\\_00128\]](#page-51-3) [\[SRS\\_Eth\\_00129\]](#page-12-1) [\[SRS\\_Eth\\_00131\]](#page-34-1) [\[SRS\\_Eth\\_00132\]](#page-39-2) [\[SRS\\_Eth\\_00146\]](#page-42-2) [\[SRS\\_Eth\\_00147\]](#page-43-2) [\[SRS\\_Eth\\_00148\]](#page-43-3) [\[SRS\\_Eth\\_00149\]](#page-47-0) [\[SRS\\_Eth\\_00150\]](#page-47-1)

[\[SRS\\_Eth\\_00014\]](#page-13-1) [\[SRS\\_Eth\\_00015\]](#page-13-2) [\[SRS\\_Eth\\_00016\]](#page-19-3) [\[SRS\\_Eth\\_00017\]](#page-19-4) [\[SRS\\_Eth\\_00018\]](#page-24-2) [\[SRS\\_Eth\\_00019\]](#page-12-2) [\[SRS\\_Eth\\_00020\]](#page-25-2) [\[SRS\\_Eth\\_00021\]](#page-25-3) [\[SRS\\_Eth\\_00022\]](#page-14-1) [\[SRS\\_Eth\\_00045\]](#page-12-3) [\[SRS\\_Eth\\_00054\]](#page-11-5) [\[SRS\\_Eth\\_00055\]](#page-10-2) [\[SRS\\_Eth\\_00059\]](#page-14-2) [\[SRS\\_Eth\\_00061\]](#page-18-1) [\[SRS\\_Eth\\_00062\]](#page-18-2) [\[SRS\\_Eth\\_00065\]](#page-24-3) [\[SRS\\_Eth\\_00066\]](#page-24-4) [\[SRS\\_Eth\\_00067\]](#page-26-1) [\[SRS\\_Eth\\_00068\]](#page-27-1) [\[SRS\\_Eth\\_00077\]](#page-54-6) [\[SRS\\_Eth\\_00085\]](#page-9-5) [\[SRS\\_Eth\\_00088\]](#page-25-1) [\[SRS\\_Eth\\_00089\]](#page-15-0) [\[SRS\\_Eth\\_00090\]](#page-15-1)

<span id="page-60-6"></span>**[RS\_BRF\_01920]** AUTOSAR microcontroller abstraction shall

<span id="page-60-4"></span>**[RS\_Main\_00280]** Standardized Automotive Communication

<span id="page-60-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

basic software functionality

<span id="page-60-5"></span>**[RS\_Main\_00430]** AUTOSAR shall support established automotive communication standards

Protocols

provide access to communication bus controllers

<span id="page-60-2"></span>**[RS\_Main\_00161]** Unified Abstract Application Modeling [\[SRS\\_Eth\\_00134\]](#page-21-1)

<span id="page-60-0"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[SRS\\_Eth\\_00133\]](#page-21-3)

<span id="page-60-3"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[SRS\\_Eth\\_00138\]](#page-22-2)

standards and consolidate de-facto standards for

61 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

AUTOSAR CP R21-11

[\[SRS\\_Eth\\_00091\]](#page-16-0) [\[SRS\\_Eth\\_00092\]](#page-16-1) [\[SRS\\_Eth\\_00093\]](#page-16-2) [\[SRS\\_Eth\\_00094\]](#page-17-0) [\[SRS\\_Eth\\_00095\]](#page-17-1) [\[SRS\\_Eth\\_00096\]](#page-17-2) [\[SRS\\_Eth\\_00097\]](#page-18-3) [\[SRS\\_Eth\\_00098\]](#page-19-5) [\[SRS\\_Eth\\_00099\]](#page-20-0) [\[SRS\\_Eth\\_00100\]](#page-20-1) [\[SRS\\_Eth\\_00101\]](#page-26-2) [\[SRS\\_Eth\\_00102\]](#page-27-2) [\[SRS\\_Eth\\_00103\]](#page-11-4) [\[SRS\\_Eth\\_00109\]](#page-20-2) [\[SRS\\_Eth\\_00110\]](#page-15-2) [\[SRS\\_Eth\\_00111\]](#page-9-6) [\[SRS\\_Eth\\_00112\]](#page-10-3) [\[SRS\\_Eth\\_00113\]](#page-15-3) [\[SRS\\_Eth\\_00115\]](#page-13-3)

[\[SRS\\_Eth\\_00117\]](#page-44-3)

[\[SRS\\_Eth\\_00135\]](#page-21-2) [\[SRS\\_Eth\\_00136\]](#page-22-0) [\[SRS\\_Eth\\_00137\]](#page-22-1)

[\[SRS\\_Eth\\_00138\]](#page-22-2) [\[SRS\\_Eth\\_00139\]](#page-23-0) [\[SRS\\_Eth\\_00140\]](#page-23-1) [\[SRS\\_Eth\\_00141\]](#page-23-2)

[\[SRS\\_Eth\\_00139\]](#page-23-0) [\[SRS\\_Eth\\_00140\]](#page-23-1) [\[SRS\\_Eth\\_00141\]](#page-23-2)

[\[SRS\\_Eth\\_00142\]](#page-27-3) [\[SRS\\_Eth\\_00143\]](#page-28-0) [\[SRS\\_Eth\\_00144\]](#page-28-1) [\[SRS\\_Eth\\_00145\]](#page-28-2)

[\[SRS\\_Eth\\_00133\]](#page-21-3)

[\[SRS\\_Eth\\_00108\]](#page-45-0) [\[SRS\\_Eth\\_00142\]](#page-27-3) [\[SRS\\_Eth\\_00143\]](#page-28-0) [\[SRS\\_Eth\\_00144\]](#page-28-1) [\[SRS\\_Eth\\_00145\]](#page-28-2) [\[SRS\\_Eth\\_00151\]](#page-45-1) [\[SRS\\_Eth\\_00152\]](#page-45-2) [\[SRS\\_Eth\\_00153\]](#page-46-0) [\[SRS\\_Eth\\_00154\]](#page-46-1) [\[SRS\\_Eth\\_00155\]](#page-47-2) [\[SRS\\_Eth\\_00156\]](#page-40-2) [\[SRS\\_Eth\\_00157\]](#page-40-3) [\[SRS\\_Eth\\_00158\]](#page-52-0) [\[SRS\\_Eth\\_00159\]](#page-52-1)

<span id="page-61-13"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[SRS\\_Eth\\_00138\]](#page-22-2)

<span id="page-61-3"></span>[3] Standard for Information Technology–Portable Operating System Interface

<span id="page-61-4"></span>[4] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2:

<span id="page-61-8"></span>[8] Internet Control Message Protocol (ICMPv6) for the Internet Protocol Version 6

<span id="page-61-10"></span>[10] Definition of the Differentiated Services Field (DS Field) in the IPv4 and IPv6

62 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

<span id="page-61-12"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure communication with off-board entities

<span id="page-61-0"></span>**6 References**

<span id="page-61-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<http://www.iso.org>

(IPv6) Specification

Headers

<span id="page-61-9"></span>[9] IEEE Standard 802.1AS-30

<span id="page-61-11"></span>[11] IPv6 Flow Label Specification

<span id="page-61-5"></span>[5] Internet Control Message Protocol <https://rfc-editor.org/rfc/rfc792.txt>

<https://rfc-editor.org/rfc/rfc793.txt>

<https://rfc-editor.org/rfc/rfc1122.txt>

<https://rfc-editor.org/rfc/rfc4443.txt>

<https://rfc-editor.org/rfc/rfc2474.txt>

<span id="page-61-6"></span>[6] Transmission Control Protocol

AUTOSAR\_TPS\_StandardizationTemplate

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>

Network and transport layer requirements and services

<span id="page-61-7"></span>[7] Requirements for Internet Hosts - Communication Layers

**References**

<span id="page-61-2"></span>[2] Glossary

AUTOSAR CP R21-11

[\[SRS\\_Eth\\_00139\]](#page-23-0) [\[SRS\\_Eth\\_00140\]](#page-23-1) [\[SRS\\_Eth\\_00141\]](#page-23-2)

[\[SRS\\_Eth\\_00133\]](#page-21-3) [\[SRS\\_Eth\\_00138\]](#page-22-2) [\[SRS\\_Eth\\_00139\]](#page-23-0) [\[SRS\\_Eth\\_00140\]](#page-23-1) [\[SRS\\_Eth\\_00141\]](#page-23-2)

<https://rfc-editor.org/rfc/rfc6437.txt>

<https://rfc-editor.org/rfc/rfc791.txt>

<https://rfc-editor.org/rfc/rfc826.txt>

<https://rfc-editor.org/rfc/rfc3927.txt>

<https://rfc-editor.org/rfc/rfc2460.txt>

<https://rfc-editor.org/rfc/rfc5095.txt>

<span id="page-62-6"></span>[18] Neighbor Discovery for IP version 6 (IPv6) <https://rfc-editor.org/rfc/rfc4861.txt>

<https://rfc-editor.org/rfc/rfc5942.txt>

<https://rfc-editor.org/rfc/rfc4429.txt>

<https://rfc-editor.org/rfc/rfc2464.txt>

<https://rfc-editor.org/rfc/rfc6724.txt>

<span id="page-62-12"></span>[24] Handling of Overlapping IPv6 Fragments <https://rfc-editor.org/rfc/rfc5722.txt>

<span id="page-62-13"></span>[25] IPv6 Stateless Address Autoconfiguration <https://rfc-editor.org/rfc/rfc4862.txt>

<https://rfc-editor.org/rfc/rfc5681.txt>

<https://rfc-editor.org/rfc/rfc6582.txt>

<https://rfc-editor.org/rfc/rfc896.txt>

<span id="page-62-16"></span>[28] Congestion Control in IP/TCP Internetworks

<span id="page-62-14"></span>[26] TCP Congestion Control

<span id="page-62-9"></span>[21] IP Version 6 Addressing Architecture <https://rfc-editor.org/rfc/rfc4291.txt>

<span id="page-62-8"></span>[20] Optimistic Duplicate Address Detection (DAD) for IPv6

<span id="page-62-10"></span>[22] Transmission of IPv6 Packets over Ethernet Networks

<span id="page-62-11"></span>[23] Default Address Selection for Internet Protocol Version 6 (IPv6)

<span id="page-62-15"></span>[27] The NewReno Modification to TCP's Fast Recovery Algorithm

63 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-62-5"></span>[17] Path MTU Discovery for IP version 6 <https://rfc-editor.org/rfc/rfc1981.txt>

<span id="page-62-2"></span>[14] Dynamic Configuration of IPv4 Link-Local Addresses

<span id="page-62-3"></span>[15] Internet Protocol, Version 6 (IPv6) Specification

<span id="page-62-4"></span>[16] Deprecation of Type 0 Routing Headers in IPv6

<span id="page-62-1"></span>[13] An Ethernet Address Resolution Protocol: Or Converting Network Protocol Addresses to 48.bit Ethernet Address for Transmission on Ethernet Hardware

<span id="page-62-7"></span>[19] IPv6 Subnet Model: The Relationship between Links and Subnet Prefixes

<span id="page-62-0"></span>[12] Internet Protocol

<span id="page-63-0"></span>[29] The Transport Layer Security (TLS) Protocol Version 1.2

<span id="page-63-2"></span>[31] Pre-Shared Key Ciphersuites for Transport Layer Security (TLS)

<span id="page-63-1"></span>[30] Elliptic Curve Cryptography (ECC) Cipher Suites for Transport Layer Security

<span id="page-63-6"></span>[35] The Dynamic Host Configuration Protocol (DHCP) Client Fully Qualified Domain

<span id="page-63-8"></span>[37] The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified

<span id="page-63-9"></span>[38] DNS Configuration options for Dynamic Host Configuration Protocol for IPv6

[43] Road vehicles – Unified diagnostic services (UDS) – Part 5: Unified diagnostic

<span id="page-63-16"></span>[45] OPEN TC14 - Interoperability and Compliance Tests for 10BASE-T1S PHYs

64 of 64 Document ID 419: AUTOSAR\_SRS\_Ethernet

<https://rfc-editor.org/rfc/rfc5246.txt>

<https://rfc-editor.org/rfc/rfc4492.txt>

<https://rfc-editor.org/rfc/rfc4279.txt>

<https://rfc-editor.org/rfc/rfc768.txt>

<span id="page-63-4"></span>[33] Dynamic Host Configuration Protocol <https://rfc-editor.org/rfc/rfc2131.txt>

<https://rfc-editor.org/rfc/rfc2132.txt>

<https://rfc-editor.org/rfc/rfc4702.txt>

<https://rfc-editor.org/rfc/rfc3315.txt>

<https://rfc-editor.org/rfc/rfc3646.txt>

<span id="page-63-12"></span>[40] RFC 4302, IP Authentication Header

<span id="page-63-17"></span>[46] Requirements on AUTOSAR Features

AUTOSAR\_RS\_Features

Domain Name (FQDN) Option <https://rfc-editor.org/rfc/rfc4704.txt>

<span id="page-63-5"></span>[34] DHCP Options and BOOTP Vendor Extensions

<span id="page-63-7"></span>[36] Dynamic Host Configuration Protocol for IPv6 (DHCPv6)

<span id="page-63-11"></span><span id="page-63-10"></span>[39] RFC 4301, Security Architecture for the Internet Protocol

<span id="page-63-14"></span>[42] RFC 7296, Internet Key Exchange Protocol Version 2 (IKEv2)

services on Internet Protocol implementation (UDSonIP)

<span id="page-63-15"></span>[44] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-63-13"></span>[41] RFC 4303, IP Encapsulating Security Payload (ESP)

<span id="page-63-3"></span>[32] User Datagram Protocol

Name (FQDN) Option

(DHCPv6)

<http://www.iso.org>

(TLS)