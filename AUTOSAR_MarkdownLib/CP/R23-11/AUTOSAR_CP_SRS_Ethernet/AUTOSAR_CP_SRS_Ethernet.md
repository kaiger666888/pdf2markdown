• Introduction of Secure SOME/IP-ACL

Communication with TSN: Parts 1 - 4

• Validation of Ethernet Wake on data line

• Introduction of 10BASE-T1S (DRAFT)

• Introduction of Ethernet Wake on data

• Changed Document Status from Final to

• Introduction of Transport Layer Security -

• Introduction of Deterministic

and 6 (DRAFT)

line (DRAFT)

published

TLS (DRAFT)

• Editorial changes

5

1 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

• Introduction of Ipsec

• Introduction of CAN XL

• Validation of 10BASE-T1S

Support in AUTOSAR

**Document Title** Requirements on Ethernet

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 419

• Improvements of switch related

• Introduction of IPv6 for in-vehicle

• Support for Global Time Synchronization

• TcpIp generic upper layer support (CDD)

Control/Configuration, Semi-Static

• Added support for ISO 13400-2

• Updated Document Traceability

• Introduced IPv6 Protocol, VLAN

• Added support for SWS\_TCPIP

• Added support for SWS\_DoIP

• New traceability mechanism

SWS\_Service\_Discovery

• Introduction of testing and diagnostics

requirements

• Editorial changes

• Editorial changes

communication

over Ethernet

• Support for Switch

Auto-Configuration

• Editorial changes

• Added support for

• Editorial changes

features

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration • Initial Release

2 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 TCP/IP Protocol Stack \(TCPIP\)](#page-9-2) . . . . . . . . . . . . . . . . . . 10 [4.1.2 SWS Socket Adaptor \(SoAd\)](#page-9-3) . . . . . . . . . . . . . . . . . . . 10 [4.1.3 SWS Diagnostics over IP \(DoIP\)](#page-9-4) . . . . . . . . . . . . . . . . . 10 [4.1.4 SWS Ethernet Interface \(EthIf\)](#page-9-5) . . . . . . . . . . . . . . . . . . 10 [4.1.5 SWS Ethernet Driver \(Eth\)](#page-9-6) . . . . . . . . . . . . . . . . . . . . 10 [4.1.6 SWS Ethernet Transceiver Driver \(EthTrcv\)](#page-10-0) . . . . . . . . . . . 11 [4.1.7 SWS Ethernet Switch Driver \(EthSwt\)](#page-10-1) . . . . . . . . . . . . . . 11 [4.1.8 SWS Ethernet State Manager \(EthSM\)](#page-10-2) . . . . . . . . . . . . . 11 [4.1.9 SWS UDP Network Management \(UdpNm\)](#page-10-3) . . . . . . . . . . . 11 [4.1.10 SWS Service Discovery \(Sd\)](#page-10-4) . . . . . . . . . . . . . . . . . . . 11 [4.2 General Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Configuration](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2 Operation](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.3 AUTOSAR Interfaces](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 Functional Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.1 SWS TCP/IP Protocol Stack](#page-13-1) . . . . . . . . . . . . . . . . . . . 14 [4.3.1.1 TCP/IP General Requirements](#page-13-2) . . . . . . . . . . . . . 14 [4.3.1.2 TCP/IP Internet Protocol](#page-14-0) . . . . . . . . . . . . . . . . . 15 [4.3.1.3 TCP/IP Sub Module: IPv4](#page-15-0) . . . . . . . . . . . . . . . . 16 [4.3.1.4 TCP/IP Sub Module: IPv6](#page-16-0) . . . . . . . . . . . . . . . . 17 [4.3.1.5 TCP/IP ICMP](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [4.3.1.6 TCP/IP Sub Module: ICMPv4](#page-20-1) . . . . . . . . . . . . . . 21 [4.3.1.7 TCP/IP Sub Module: ICMPv6](#page-21-0) . . . . . . . . . . . . . . 22 [4.3.1.8 TCP/IP TCP](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3.1.9 TCP/IP TLS](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.3.1.10 TCP/IP UDP](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [4.3.1.11 TCP/IP DHCP](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . 26 [4.3.1.12 TCP/IP Sub-Module: DHCPv4](#page-26-0) . . . . . . . . . . . . . 27 [4.3.1.13 TCP/IP Sub-Module: DHCPv6](#page-27-0) . . . . . . . . . . . . . 28 [4.3.1.14 TCP/IP IPsec](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30

[4.4 SWS Socket Adaptor \(SoAd\)](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.5 SWS Diagnostics over IP \(DoIP\)](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [4.6 SWS Ethernet Interface \(EthIf\)](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [4.7 SWS Ethernet Driver \(Eth\)](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [4.8 SWS Ethernet Transceiver Driver \(EthTrcv\)](#page-49-0) . . . . . . . . . . . . . . . . . 50

4 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[4.9 SWS Ethernet Switch Driver \(EthSwt\)](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [4.10 SWS Ethernet State Manager \(EthSM\)](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [4.11 SWS UDP Network Management \(UdpNm\)](#page-59-0) . . . . . . . . . . . . . . . . 60 [4.12 SWS Service Discovery \(Sd\)](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 [4.13 Non-Functional Requirements \(Qualities\)](#page-62-0) . . . . . . . . . . . . . . . . . . 63 [4.13.1 SWS TCP/IP Protocol Stack](#page-62-1) . . . . . . . . . . . . . . . . . . . 63 [4.13.2 SWS Socket Adaptor \(SoAd\)](#page-62-2) . . . . . . . . . . . . . . . . . . . 63 [4.13.3 SWS Ethernet Interface \(EthIf\)](#page-62-3) . . . . . . . . . . . . . . . . . . 63 [4.13.4 SWS Ethernet Driver \(Eth\)](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [4.13.5 SWS Ethernet Transceiver Driver \(EthTrcv\)](#page-64-0) . . . . . . . . . . . 65 [4.13.6 SWS Ethernet State Manager \(EthSM\)](#page-64-1) . . . . . . . . . . . . . 65 [4.13.7 SWS UDP Network Management \(UdpNm\)](#page-64-2) . . . . . . . . . . . 65

[5 Requirements Tracing](#page-66-0) 67

[6 References](#page-69-0) 70

[A Change history of AUTOSAR traceable items](#page-72-0) 73

[lease R23-11](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [A.1.1 Added Requirements in R23-11](#page-72-2) . . . . . . . . . . . . . . . . . 73 [A.1.2 Changed Requirements in R23-11](#page-73-0) . . . . . . . . . . . . . . . . 74 [A.1.3 Deleted Requirements in R23-11](#page-73-1) . . . . . . . . . . . . . . . . . 74

[lease R22-11](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [A.2.1 Added Requirements in R22-11](#page-73-3) . . . . . . . . . . . . . . . . . 74 [A.2.2 Changed Requirements in R22-11](#page-73-4) . . . . . . . . . . . . . . . . 74 [A.2.3 Deleted Requirements in R22-11](#page-73-5) . . . . . . . . . . . . . . . . . 74

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-72-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-73-2)

5 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

This document is intended to list the general requirements resulting from concept UID

6 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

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

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

7 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

<span id="page-6-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

<span id="page-6-1"></span>**2.1 Document Conventions**

([\[1\]](#page-69-1)).

Traceability ([\[1\]](#page-69-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

8 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

provides.)

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-69-2).

Abbreviation / Acronym: Description:

DoIP Diagnostics over IP

IP Internet Protocol

HTTP HyperText Transfer Protocol

ARP Address Resolution Protocol COTS Commercial Of The Shelf DAD Duplicate Address Detection DEM Diagnostic Event Manager DET Default Error Tracer

DHCP Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMP Internet Control Message Protocol

IETF Internet Engineering Task Force

IPv4 Internet Protocol for Version 4 IPv6 Internet Protocol for Version 6 MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol SoAd AUTOSAR Socket Adaptor Module TCP Transmission Control Protocol

TLS Transport Layer Security UDP User Datagram Protocol

XCP eXtended Calibration Protocol

The glossary below includes acronyms and abbreviations relevant to SRS Ethernet

DHCPv4 Dynamic Host Configuration Protocol for Internet Protocol

DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol

ICMPv4 Internet Control Message Protocol for Internet Protocol

ICMPv6 Internet Control Message Protocol for Internet Protocol

TCP/IP A family of communication protocols used in computer

9 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

UdpNm AUTOSAR UDP Network Management Module

Version 4

Version 6

Version 4

Version 6

networks

<span id="page-9-0"></span>**4 Requirements Specification**

on Ethernet Support in AUTOSAR.

<span id="page-9-1"></span>**4.1 Functional Overview**

<span id="page-9-2"></span>**4.1.1 TCP/IP Protocol Stack (TCPIP)**

represent the application at layer 7.

<span id="page-9-3"></span>**4.1.2 SWS Socket Adaptor (SoAd)**

<span id="page-9-4"></span>**4.1.3 SWS Diagnostics over IP (DoIP)**

<span id="page-9-5"></span>**4.1.4 SWS Ethernet Interface (EthIf)**

<span id="page-9-6"></span>**4.1.5 SWS Ethernet Driver (Eth)**

APIs [\[3\]](#page-69-3), but also mapping PDU IDs to socket connections.

The DoIP part of the SoAd implements the functionality required by [\[4\]](#page-69-4).

Drivers and Ethernet Transceiver Drivers via one uniform interface.

Driver hides hardware specific details of the used Ethernet controller.

This chapter describes all requirements driving the work to define the Requirements

The TCP/IP protocol stack (TCP/IP stack) is intended to handle layers 2 through 4 of the ISO/OSI layer model. This includes, but is not limited to protocols like IPv4, IPv6,

In Terms of this model the SoAd and therefore the whole AUTOSAR COM stack above

The SoAd is an adaptor layer, not only matching the AUTOSAR APIs to standard socket

The Ethernet Interface provides standardized interfaces to provide the communication with the Ethernet bus system of an ECU. The APIs are independent from the specific Ethernet Controllers and Transceivers and their access through the responsible Driver layer. The Ethernet Interface is conceptually able to access one or more Ethernet

The Ethernet Driver offers uniform interfaces for the Ethernet Interface. The Ethernet

10 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

DHCPv4, DHCPv6, ARP, NDP, TCP, UDP, ICMPv4, ICMPv6, TLS and others.

<span id="page-10-0"></span>**4.1.6 SWS Ethernet Transceiver Driver (EthTrcv)**

<span id="page-10-1"></span>**4.1.7 SWS Ethernet Switch Driver (EthSwt)**

<span id="page-10-2"></span>**4.1.8 SWS Ethernet State Manager (EthSM)**

<span id="page-10-3"></span>**4.1.9 SWS UDP Network Management (UdpNm)**

<span id="page-10-4"></span>**4.1.10 SWS Service Discovery (Sd)**

transceiver.

its ports.

The Ethernet Transceiver Driver offers uniform interfaces for the Ethernet Interface. The Ethernet Transceiver Driver hides hardware specific details of the used Ethernet

Ethernet is a switched network and switches need to be integrated into AUTOSAR-

Ethernet Switch Driver provides an interface for managing and controlling a switch and

The Ethernet State Manager offers uniform interfaces for the Communication Manager

The UDP Network Management offers uniform interfaces for the Network Management

Service Discovery serves primarily to determine the operational status of a service. A service may be comprised of any combination of SW-Cs and/or BSWs in an ECU. The BswM is used to aggregate the SW-Cs and BSWs status and trigger Sd when the required combination is available. Secondly Sd can also be used as a registration protocol for publish/subscribe communication patterns. In both cases Sd can transport

11 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

Interface (NmIf). The UDP Network Management hides network specific details.

addressing information in addition to the registration and availability information.

(ComM). The Ethernet State Manager hides network specific details.

ECUs. These ECUs need to have the capability to configure Ethernet switches.

<span id="page-11-0"></span>**4.2 General Requirements**

–

*Use Case:* DoIP, V2G, SD

*Use Case:* Robustness

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

–

properties.

<span id="page-11-3"></span>**[SRS\_Eth\_00053] SWS shall specify configuration** d

the functionality.

*Description:* The SWS documents shall include a configuration section to allow adaption of

*Rationale:* The functionality needs to be adapted to different use-cases and environments.

<span id="page-11-4"></span>**[SRS\_Eth\_00085] Robustness aganist the change of logical addresses** d

is possible that ECUs change their addresses

*Description:* The Ethernet-related BSW modules of the AUTOSAR communication stack

<span id="page-11-5"></span>**[SRS\_Eth\_00111] Robustness against unexpected communication patterns** d

communication and the vulnerability to malicious attacks.

12 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Rationale:* ECUs can by configured for dynamic address assignment (e.g. DHCP) hence it

shall be able to handle the change of logical addresses of remote nodes.

The Ethernet-related BSW modules shall provide configuration options to restrict the processing of frames or PDUs that don't fulfill certain expected

This allows to define data policies and to drop all unexpected traffic, thereby reducing the processing overhead. This also limits the impact of faulty

<span id="page-11-1"></span>**4.2.1 Configuration**

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01056\)](#page-66-1)*

<span id="page-11-2"></span>**4.2.2 Operation**

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

<span id="page-12-4"></span>**[SRS\_Eth\_00112] Ethernet-related BSW modules shall report relevant runtime**

[\[5\]](#page-69-5) IETF RFC 792; [\[6\]](#page-69-6) RFC 793; [\[7\]](#page-69-7) RFC 1122; [\[8\]](#page-69-8) RFC 4443

The SoAd shall offer an interface API for UDP NM to send network

*Description:* The SoAd module shall offer a data path to the AUTOSAR XCP module.

management messages. This interface shall mimic the API of interfaces in

The SoAd shall offer an interface API for a generic upper layer to send and receive PDUs via socket connections, to control socket connections and to provide notification of socket connection and IP address assignment state

5

13 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Rationale:* This allows error handling and monitoring of erroneous behavior.

The Ethernet-related BSW modules shall collect relevant runtime error

information from the used protocols and report them to the Default Error Tracer

**errors from the used protocols** d

module.

*Use Case:* Error handling and monitoring

<span id="page-12-3"></span>**[SRS\_Eth\_00055] SoAd shall support UDP NM** d

Autosar.

<span id="page-12-2"></span>**[SRS\_Eth\_00056] SoAd shall support XCP** d

*Use Case:* Calibration and Measurement

ASAM XCP

changes.

*Rationale:* Exchange XCP frames between master and client

<span id="page-12-1"></span>**[SRS\_Eth\_00058] SoAd shall support generic upper layers** d

–

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01656\)](#page-66-2)*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-12-0"></span>**4.2.3 AUTOSAR Interfaces**

4

*Rationale:* Simplifies adding of custom tesing module for TCP/IP protocol testing allowing

The TcpIp shall offer a socket-based API for a generic upper layer to send and receive data, to control sockets and to provide notification of sockets and IP

If DoIP is not implemented, the minimum requirements on the functionality of the TCP/IP stack shall be determined by the configuration of the Socket

14 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Rationale:* Simplifies adding of additional upper layers

<span id="page-13-3"></span>**[SRS\_Eth\_00103] TcpIp shall support generic upper layers** d

address assignment state changes.

a more flexible testing than only using SoAd. *Use Case:* TCP/IP Protocol Testing during development and later phases

*Use Case:* DoIP, V2G, DNS-SD

–

–

c*[\(RS\\_BRF\\_01784,](#page-67-0) [RS\\_BRF\\_01056\)](#page-66-1)*

<span id="page-13-0"></span>**4.3 Functional Requirements**

<span id="page-13-1"></span>**4.3.1 SWS TCP/IP Protocol Stack**

<span id="page-13-2"></span>**4.3.1.1 TCP/IP General Requirements**

Adaptor.

–

<span id="page-13-4"></span>**[SRS\_Eth\_00054] TCPIP minimum functionality** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01056\)](#page-66-1)*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-14-2"></span>**[SRS\_Eth\_00019] TCP and UDP related requirement specified in IETF RFC 1122**

<span id="page-14-1"></span>**[SRS\_Eth\_00129] The TCPIP shall support access to measurement counter val-**

*Description:* The TCPIP shall provide an optional API to access measurement counter values, like for example the number of dropped datagrams

*Description:* The TCP/IP stack shall implement a mechanism to automatically configure an

*Rationale:* This is necessary when no static IP-addresses are assigned to still allow for plug and play configuration of the TCP/IP stack.

15 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* TCP and UDP related requirements specified in IETF RFC 1122 shall be

implement in the TCP/IP stack

<span id="page-14-3"></span>**[SRS\_Eth\_00045] TCPIP automatic IP address assignment** d

*Use Case:* IETF RFC 768, IETF RFC 793

*Use Case:* Interface for diagnostics

–

<span id="page-14-0"></span>**4.3.1.2 TCP/IP Internet Protocol**

*Dependencies:* [SRS\_Eth\_00002]

IP addresses.

[\[9\]](#page-69-9) IEEE 802.1AS

[\[7\]](#page-69-7) IETF RFC 1122

**shall be implemented** d

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**ues** d

<span id="page-15-4"></span>**[SRS\_Eth\_00115] TCPIP shall allow to categorize outbound IP traffic** d

this information and treat it appropriately.

[\[10\]](#page-69-10) IETF RFC 2474; [\[11\]](#page-69-11) IETF RFC 6437

<span id="page-15-1"></span>**[SRS\_Eth\_00014] IPv4 shall be implemented according to IETF RFC 791** d

<span id="page-15-2"></span>**[SRS\_Eth\_00015] ARP shall be implemented according to IETF RFC 826** d

in the TCP/IP stack as stated in IETF RFC 826

*Description:* For DoIP the Address Resolution Protocol (ARP) shall at least be implemented

<span id="page-15-3"></span>**[SRS\_Eth\_00022] The dynamic configuration of IPv4 link-local addresses as**

*Description:* For DoIP the dynamic configuration of IPv4 link-local addresses as specified in IETF RFC 3927 shall be implemented in the TCP/IP stack

5

16 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* The Internet Protocol (IPv4) shall at least be implemented in the TCP/IP stack

classes to the outbound traffic.

*Use Case:* Improved traffic forwarding algorithms, monitoring

as stated in IETF RFC 791

[\[12\]](#page-69-12) IETF RFC 791

[\[13\]](#page-69-13) IETF RFC 826

**specified in IETF RFC 3927 shall be implemented** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* – *Use Case:* –

*Supporting Material:*

*Dependencies:* [SRS\_Eth\_00014]

*Supporting Material:*

<span id="page-15-0"></span>**4.3.1.3 TCP/IP Sub Module: IPv4**

*Supporting Material:*

*Description:* The TCP/IP stack shall implement a mechanism to assign labels and/or service

*Rationale:* This allows network components like routers to differentiate the traffic based on

4

<span id="page-16-1"></span>**[SRS\_Eth\_00059] IPv6 shall be implemented according to IETF RFC 2460** d

stack as stated in IETF RFC 2460.

IPsec headers shall be tolerated

implemented as stated in IETF RFC 5095

Internet Protocol Version 6 (IPv6) shall at least be implemented in the TCP/IP

Limitation: the Authentication and Encapsulating Security Payload extension headers and other IPsec functionalities may not be supported. The handling of

reception of IPv6 fragment header and forbid the transmission. IETF RFC 2460 section 5. Packet Size Issue discourage the use of IP Fragmentation and therefore it can be covered by IETF RFC 1981 Path MTU Discovery for IP

Limitation: The TcpIp shall limit the IETF RFC 2460 to support only the

Extension: The Deprecation of Type 0 Routing Headers in IPv6 shall be

[\[15\]](#page-69-15) IETF RFC 2460; [\[16\]](#page-69-16) IETF RFC 5095; [\[17\]](#page-70-0) IETF RFC 1981

<span id="page-16-2"></span>**[SRS\_Eth\_00089] The Deprecation of Type 0 Routing Headers shall be imple-**

*Description:* The Deprecation of Type 0 Routing Headers in IPv6 shall be implemented as

17 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-16-0"></span>**4.3.1.4 TCP/IP Sub Module: IPv6**

version 6.

**mented according to IETF RFC 5095** d

*Dependencies:* [\[15\]](#page-69-15) IETF RFC 2460

*Use Case:* In-vehicle communication and diagnostics

stated in IETF RFC 5095

*Use Case:* In-vehicle communication and diagnostics

[\[16\]](#page-69-16) IETF RFC 5095

[\[14\]](#page-69-14) IETF RFC 3927

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Supporting Material:*

<span id="page-17-0"></span>**[SRS\_Eth\_00090] The Neighbor Discovery Protocol shall be implemented ac-**

*Description:* The Neighbour Discovery Protocol shall be implemented in the TCP/IP stack

<span id="page-17-2"></span>**[SRS\_Eth\_00110] The Relationship between Links and Subnet Prefixes shall be**

<span id="page-17-3"></span>**[SRS\_Eth\_00113] The Neighbour Discovery Protocol shall provide a configura-**

<span id="page-17-1"></span>**[SRS\_Eth\_00091] The Optimistic Duplicate Address Detection (DAD) for IPv6**

*Description:* The Optimistic Duplicate Address Detection (DAD) for IPv6 shall at least be implemented in the TCP/IP stack as stated in IETF RFC 4429.

5

18 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The Neighbour Discovery Protocol implemented in the TCP/IP stack shall provide support for manual configuration of Prefix List entries as described in

*Rationale:* IETF RFC 4861 replaces the IETF RFC 2461 *Use Case:* In-vehicle communication and diagnostics

[\[18\]](#page-70-1) IETF RFC 4861

**considered according to IETF RFC 5942** d

**tion possibility for Prefix List entries** d

IETF RFC 5942.

*Use Case:* In-vehicle communication and diagnostics

[\[19\]](#page-70-2) IETF RFC 5942;

**shall be implemented according to IETF RFC 4429** d

IETF RFC 5942. *Rationale:* IETF RFC 5942 updates IETF RFC 4861 *Use Case:* In-vehicle communication and diagnostics

[\[19\]](#page-70-2) IETF RFC 5942;

according to the host specification of IETF RFC 4861 unless stated otherwise.

The Neighbour Discovery Protocol implemented in the TCP/IP stack shall use the definition of the relationship between links and subnet prefixes as stated in

**cording to IETF RFC 4861** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

4

<span id="page-18-0"></span>**[SRS\_Eth\_00092] The IPv6 Addressing Architecture shall be implemented ac-**

<span id="page-18-1"></span>**[SRS\_Eth\_00093] The Transmission of IPv6 Packets shall be implemented ac-**

<span id="page-18-2"></span>**[SRS\_Eth\_00094] The Default Address Selection for IPv6 shall be implemented**

19 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

TCP/IP stack as stated in IETF RFC 6724.

The Default Address Selection for IPv6 shall at least be implemented in the

Limitation: Only Section 5. Source Address Selection shall be supported

*Description:* The Transmission of IPv6 Packets over Ethernet Networks shall at least be implemented in the TCP/IP stack as stated in IETF RFC 2464.

The IPv6 Addressing Architecture shall at least be implemented in the TCP/IP

Limitation: Section 2.8 A Node's Required Addresses shall be limited to the

[\[20\]](#page-70-3) IETF RFC 4429; [\[18\]](#page-70-1) IETF RFC 4861

stack as stated in IETF RFC 4291.

node requirements for host only.

*Use Case:* In-vehicle communication and diagnostics

[\[21\]](#page-70-4) IETF RFC 4291

*Use Case:* In-vehicle communication and diagnostics

[\[22\]](#page-70-5) IETF RFC 2464

*Use Case:* In-vehicle communication and diagnostics

[\[23\]](#page-70-6) IETF RFC 6724

*Use Case:* In-vehicle communication and diagnostics

*Dependencies:* [\[18\]](#page-70-1) IETF RFC 4861

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

**according to IETF RFC 6724** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

**cording to IETF RFC 2464** d

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

**cording to IETF RFC 4291** d

<span id="page-19-0"></span>**[SRS\_Eth\_00095] The Handling of Overlapping IPv6 Fragments shall be imple-**

the TCP/IP stack as stated in IETF RFC 5722.

(transmission and reception).

*Use Case:* In-vehicle communication and diagnostics

[\[24\]](#page-70-7) IETF RFC 5722

*Rationale:* For security reason, the overlapping of IP Fragments is explicitly forbidden

<span id="page-19-1"></span>**[SRS\_Eth\_00096] The Stateless Address Autoconfiguration for IPv6 shall be im-**

<span id="page-19-2"></span>**[SRS\_Eth\_00097] The Path MTU Discovery for IPv6 shall be implemented accord-**

*Description:* The Path MTU Discovery for IPv6 shall at least be implemented in the TCP/IP

*Rationale:* If a packet exceeds the configured MTU size, the packet shall be discarded.

20 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

stack as stated in IETF RFC 1981.

in the TCP/IP stack as stated in IETF RFC 4862.

The Handling of Overlapping IPv6 Fragments shall at least be implemented in

Limitation: Only section 4. Node Behavior, first paragraph shall be supported.

The Stateless Address Autoconfiguration for IPv6 shall at least be implemented

Limitation: Only the sections 5.1. Node Configuration Variables, 5.3. Creation of Link-Local Addresses, 5.4. Duplicate Address Detection, 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency shall be

**mented according to IETF RFC 5722** d

*Dependencies:* [\[15\]](#page-69-15) IETF RFC 2460

**plemented according to IETF RFC 4862** d

supported.

*Use Case:* In-vehicle communication and diagnostics

[\[25\]](#page-70-8) IETF RFC 4862

*Use Case:* In-vehicle communication and diagnostics

[\[17\]](#page-70-0) IETF RFC 1981

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

**ing to IETF RFC 1981** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-20-3"></span>**[SRS\_Eth\_00061] An API shall be available to generate any ICMP message** d

<span id="page-20-4"></span>**[SRS\_Eth\_00062] A call-back function shall be configurable for any received**

*Description:* A call-back function shall be configurable for any received ICMP message type

<span id="page-20-2"></span>**[SRS\_Eth\_00016] ICMPv4 shall be implemented according to IETF RFC 792** d

implemented in the TCP/IP stack as stated in IETF RFC 792

21 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* For the Internet Control Message Protocol (ICMP) shall at least be

*Description:* An API Shall be available to generate any ICMP message

<span id="page-20-0"></span>**4.3.1.5 TCP/IP ICMP**

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

**ICMP message type** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

–

–

<span id="page-20-1"></span>**4.3.1.6 TCP/IP Sub Module: ICMPv4**

*Dependencies:* [SRS\_Eth\_00014]

*Use Case:* In-vehicle communication and diagnostics

[\[5\]](#page-69-5) IETF RFC 792

*Supporting Material:*

<span id="page-21-3"></span>**[SRS\_Eth\_00098] ICMPv6 shall be implemented according to IETF RFC 4443** d

implemented in the TCP/IP stack as stated in IETF RFC 4443

*Description:* Internet Control Message Protocol (ICMPv6) for IPv6 shall at least be

<span id="page-21-2"></span>**[SRS\_Eth\_00017] TCP shall be implemented according to IETF RFC 793** d

TCP/IP stack as stated in IETF RFC 793

stack as stated in IETF RFC 5681.

and Fast Recovery shall be implemented.

*Description:* The Transmission Control Protocol (TCP) shall at least be implemented in the

<span id="page-21-4"></span>**[SRS\_Eth\_00099] Congestion Control strategies shall be implemented according**

22 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The Congestion control strategies shall at least be implemented in the TCP/IP

Limitation: The strategies Slow-Start, Congestion Avoidance, Fast Retransmit

<span id="page-21-0"></span>**4.3.1.7 TCP/IP Sub Module: ICMPv6**

*Use Case:* In-vehicle communication and diagnostics

[\[8\]](#page-69-8) IETF RFC 4443

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

[\[26\]](#page-70-9) IETF RFC 5681

[\[6\]](#page-69-6) IETF RFC 793

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-21-1"></span>**4.3.1.8 TCP/IP TCP**

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

**to IETF RFC 5681** d

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

<span id="page-22-1"></span>**[SRS\_Eth\_00100] The NewReno Modification shall be implemented according to**

implemented in the TCP/IP stack as stated in IETF RFC 6582.

<span id="page-22-2"></span>**[SRS\_Eth\_00109] TCP shall support the Nagle algorithm according to IETF RFC**

*Description:* The "Congestion Control in IP/TCP Internetworks" aka Nagle algorithm shall be implemented in the TCP/IP stack as stated in IETF RFC 896.

<span id="page-22-3"></span>**[SRS\_Eth\_00133] TCP sockets shall be assigned to TLS connections** d

*Description:* It shall be configurable if a TCP socket uses TLS. The configuration also

*Use Case:* A tester that communicates over a specific port number shall be forced to use

23 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

implies if the connection for this socket is for a TLS server or client.

IETF RFC 5681 is enabled.

*Use Case:* In-vehicle communication and diagnostics

[\[27\]](#page-70-10) IETF RFC 6582

*Use Case:* In-vehicle communication and diagnostics

[\[28\]](#page-70-11) IETF RFC 896;

*Rationale:* Dedicated sockets shall use TLS.

c*[\(RS\\_Main\\_01008,](#page-68-0) [RS\\_Main\\_00190,](#page-67-1) [RS\\_Main\\_00420\)](#page-67-2)*

TLS.

–

The NewReno Modification to TCP's Fast Recovery Algorithm shall at least be

Limitation: The modification shall only be used if the Fast Recovery strategy of

**IETF RFC 6582** d

*Rationale:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-22-0"></span>**4.3.1.9 TCP/IP TLS**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Dependencies:* [\[26\]](#page-70-9) IETF RFC 5681

*Description:*

*Supporting Material:*

**896** d

<span id="page-23-0"></span>**[SRS\_Eth\_00134] Configuration of ciphersuites for TLS connections** d

depicts one for best practice.

at the same time.

diagnostic tester

*Rationale:* Minimize resource consumption.

–

–

*Dependencies:* –

c*[\(RS\\_Main\\_01008\)](#page-68-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_01008\)](#page-68-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_01008\)](#page-68-0)*

**shall be configurable** d

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:* To limit the amount of crypto jobs that are necessary for TLS, AUTOSAR shall support the pre-configuration of a sub-set of ciphersuites. *Rationale:* Only those ciphersuites shall be offered for or by a dedicated TLS connection

*Use Case:* The TLS server and client offer a number of ciphersuites so that the server

<span id="page-23-1"></span>**[SRS\_Eth\_00135] The number of TLS connections that can be opened in parallel**

the amount of TLS connections shall be configurable.

*Use Case:* Support of several TLS connections in parallel, e.g. external and internal

<span id="page-23-2"></span>**[SRS\_Eth\_00136] The size of a TLS fragment length shall be configurable** d

24 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Rationale:* Minimize resource consumption. Not all possible communication links are used

An ECU may support more than one secure port for TLS communication. To determine the number of TLS connections that can be active at the same time,

Data transmission over TCP/TLS is done on block basis. According to IETF, the

maximum size of such a block is 16kB. The size of such a block shall be configurable but meet the requirements of the communication partner.

that are needed. This reduces the required resources within the ECU.

<span id="page-24-3"></span>**[SRS\_Eth\_00137] PSK Identity to PSK mapping shall be possible using custom**

<span id="page-24-0"></span>**[SRS\_Eth\_00138] TLS shall support at least basic requirements as defined in**

<span id="page-24-1"></span>**[SRS\_Eth\_00139] TLS shall support elliptic curve cryptography as defined in**

*Description:* AUTOSAR shall support elliptic curve cryptography for transport layer security.

<span id="page-24-2"></span>**[SRS\_Eth\_00140] TLS for diagnostic communication (DoIP) shall support at least**

5

25 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The DoIP specification ISO13400-2 defines a list of ciphersuites. If a TLS connection is used for diagnostic communication over TLS, at least one of the

mapping PSK Identity to key can be provided.

c*[\(RS\\_Main\\_00190,](#page-67-1) [RS\\_Main\\_00510,](#page-68-1) [RS\\_Main\\_01008,](#page-68-0) [RS\\_Main\\_00260\)](#page-67-3)*

c*[\(RS\\_Main\\_00190,](#page-67-1) [RS\\_Main\\_00510,](#page-68-1) [RS\\_Main\\_01008,](#page-68-0) [RS\\_Main\\_00260\)](#page-67-3)*

defined ciphersuites shall be supported.

*Rationale:* Offer custom ways of handling PSK identities.

When using TLS with PSK, for the mapping on server side from PSK identity to stored key, custom OEM software shall be usable. Additional configurations for

AUTOSAR shall support the standardized protocol for transport layer security for at least version 1.2. Subsets are possible as long as security aspects are

**software.** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**IETF RFC 4492** d

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_01008\)](#page-68-0)*

*Use Case:* – *Dependencies:* –

–

**IETF RFC 5246 for version 1.2 or higher** d

not violated. *Rationale:* Support an IETF standard.

[\[29\]](#page-70-12) IETF RFC 5246

*Rationale:* Support TLS with elliptic curve support.

[\[30\]](#page-70-13) IETF RFC 4492

**one ciphersuite as defined in ISO13400-2.** d

*Rationale:* Support ISO 13400-2

4

<span id="page-25-4"></span>**[SRS\_Eth\_00141] TLS shall support the use of pre-shared keys as defined in**

AUTOSAR shall support the standardized protocol for transport layer security using pre-shared keys. Subsets are possible as long as security aspects are

c*[\(RS\\_Main\\_00190,](#page-67-1) [RS\\_Main\\_00510,](#page-68-1) [RS\\_Main\\_01008,](#page-68-0) [RS\\_Main\\_00260\)](#page-67-3)*

c*[\(RS\\_Main\\_00190,](#page-67-1) [RS\\_Main\\_00510,](#page-68-1) [RS\\_Main\\_01008,](#page-68-0) [RS\\_Main\\_00260\)](#page-67-3)*

<span id="page-25-2"></span>**[SRS\_Eth\_00018] UDP shall be implemented according to IETF RFC 768** d

<span id="page-25-3"></span>**[SRS\_Eth\_00065] An API shall be available to fill DHCP options field** d

*Description:* An API shall be available to fill any DHCPv4 and DHCPv6 options field

5

26 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

IP stack as stated in IETF RFC 768

*Description:* The User Datagram Protocol (UDP) shall at least be implemented in the TCP/

*Use Case:* –

*Supporting Material:*

**IETF RFC 4279** d

*Use Case:* – *Dependencies:* –

<span id="page-25-0"></span>**4.3.1.10 TCP/IP UDP**

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-25-1"></span>**4.3.1.11 TCP/IP DHCP**

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* [\[4\]](#page-69-4) ISO13400-2

–

not violated. *Rationale:* Support an IETF standard.

[\[31\]](#page-70-14) IETF RFC 4279

[\[32\]](#page-70-15) IETF RFC 768

4

<span id="page-26-3"></span>**[SRS\_Eth\_00066] An API shall be available to read any received DHCP options**

*Description:* An API shall be available to read any received DHCPv4 and DHCPv6 options

*Description:* IP-addresses can be assigned depending on the port a DHCP request has

*Use Case:* ECU without a predefined IP address can get an IP address assigned via

<span id="page-26-2"></span>**[SRS\_Eth\_00020] DHCPv4 shall be implemented according to IETF RFC 2131** d

implemented in the TCP/IP stack as stated in IETF RFC 2131

27 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* The Dynamic Host Configuration Protocol (DHCP) shall at least be

assign defined IP addresses on a port basis.

DHCP server functionality is a standard feature in IP-networks and shall be supported. In automotive networks a modification is necessary that allows to

*Supporting Material:*

**field** d

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Dependencies:* –

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

–

field

–

<span id="page-26-1"></span>**[SRS\_Eth\_00088] DHCP Server** d

been received.

DHCP.

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01784\)](#page-67-0)*

<span id="page-26-0"></span>**4.3.1.12 TCP/IP Sub-Module: DHCPv4**

[\[33\]](#page-70-16) IETF RFC 2131

<span id="page-27-1"></span>**[SRS\_Eth\_00021] The DHCPv4 host name option shall be implemented according**

<span id="page-27-3"></span>**[SRS\_Eth\_00101] The Fully Qualified Domain Name (FQDN) Option for DHCPv4**

Client Fully Qualified Domain Name (FQDN) Option).

<span id="page-27-2"></span>**[SRS\_Eth\_00067] The IPv6 stack shall implement DHCPv6 as a DHCPv6 client**

• Section 12. Management of Temporary Addresses • Section 21. Authentication of DHCP Messages

5

28 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

• Section 22.11. Authentication Option • Section 22.14. Rapid Commit Option

The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) shall at least be implemented in the TCP/IP stack as stated in IETF RFC 3315 as a DHCPv6

Limitation: The following sections shall not be implemented according to the

• Section 22.5. Identity Association for Temporary Addresses Option

The Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv4 shall at least be implemented in the TCP/IP stack as stated in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4 (DHCPv4)

*Description:* The DHCPv4 host name option shall at least be implemented in the TCP/IP

stack as stated in IETF RFC 2132

*Dependencies:* [SRS\_Eth\_00047]; SRS\_Eth\_00020

[\[34\]](#page-71-0) IETF RFC 2132

**shall be implemented according to IETF RFC 4702** d

[\[35\]](#page-71-1) IETF RFC 4702

<span id="page-27-0"></span>**4.3.1.13 TCP/IP Sub-Module: DHCPv6**

client.

"only Client" Use Case: • Relay Agent Behavior

• Server Behavior

**according to IETF RFC 3315** d

**to IETF RFC 2132** d

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

4

<span id="page-28-1"></span>**[SRS\_Eth\_00102] The Client Fully Qualified Domain Name (FQDN) Option for**

Limitation: Only the client behavior shall be supported

<span id="page-28-0"></span>**[SRS\_Eth\_00068] The DNS configuration options for DHCPv6 shall be supported**

*Description:* The DNS Configuration Options for Dynamic Host Configuration Protocol for

29 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

IPv6 shall be supported by IETF RFC 3646.

[\[38\]](#page-71-4) IETF RFC 3646; [\[36\]](#page-71-2) IETF RFC 3315

The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified Domain Name (FQDN) Option shall at least be implemented in the

*Use Case:* In-vehicle communication and diagnostics

[\[36\]](#page-71-2) IETF RFC 3315

**IPv6 shall be implemented according to IETF RFC 4704** d

*Use Case:* In-vehicle communication and diagnostics

[\[37\]](#page-71-3) IETF RFC 4704

TCP/IP stack as stated in IETF RFC 4704.

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

**by IETF RFC 3646** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

*Supporting Material:*

*Dependencies:* [\[36\]](#page-71-2) IETF RFC 3315

<span id="page-29-1"></span>**[SRS\_Eth\_00142] The Security Architecture for the Internet Protocol shall be**

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

<span id="page-29-2"></span>**[SRS\_Eth\_00143] The IP Authentication Header (AH) shall be implemented ac-**

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

<span id="page-29-3"></span>**[SRS\_Eth\_00144]**{DRAFT} **IP Encapsulating Security Payload (ESP) shall be im-**

TCP/IP stack as stated in IETF RFC 4303.

implemented, e.g. section 3.1.2

Limitation: Any sections related to tunnel mode, may or may not be

these protocols; therefore, they need to be available inside AUTOSAR

The IP Authentication Header (AH) shall be implemented in the TCP/IP stack

Limitation: Section 3.1.2, related to tunnel mode, may or may not be

these protocols; therefore, they need to be available inside AUTOSAR

The IP Encapsulating Security Payload (ESP) shall be implemented in the

Limitation: Any section related to tunnel mode, may or may not be

these protocols; therefore, they need to be available inside AUTOSAR

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

30 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

TCP/IP stack as stated in IETF RFC 4301.

implemented, e.g. section 5.1.2, 7.1, 7.2

The Security Architecture for the Internet Protocol shall be implemented in the

<span id="page-29-0"></span>**4.3.1.14 TCP/IP IPsec**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

**implemented according to IETF RFC 4301** d

*Use Case:* In-vehicle secure communication

implemented

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-67-4) [RS\\_Main\\_00430\)](#page-68-2)*

**plemented according to IETF RFC 4303** d

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-67-4) [RS\\_Main\\_00430\)](#page-68-2)*

[\[41\]](#page-71-7) IETF RFC 4303

[\[40\]](#page-71-6) IETF RFC 4302

c*[\(RS\\_Main\\_00280,](#page-67-4) [RS\\_Main\\_00430\)](#page-68-2)*

**cording to IETF RFC 4302** d

[\[39\]](#page-71-5) IETF RFC 4301

as stated in IETF RFC 4302.

<span id="page-30-3"></span>**[SRS\_Eth\_00145] The Internet Key Exchange (IKEv2) Protocol shall be imple-**

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They use

TCP/IP stack as stated in IETF RFC 7296.

<span id="page-30-2"></span>**[SRS\_Eth\_00004] The SoAd shall support a local multi-homed host** d

*Rationale:* An ECU might be connected to multiple IP networks for different use-cases

<span id="page-30-1"></span>**[SRS\_Eth\_00002] The IP addresses as well as the method of acquisition shall be**

*Description:* The IP addresses as well as the method of acquisition shall be a configurable

31 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* The SoAd shall support a local multi-homed host.

The Security Architecture for the Internet Protocol shall be implemented in the

Limitation: Support is limited to scenario 1.1.2 'Endpoint-to-Endpoint Transport'

these protocols; therefore, they need to be available inside AUTOSAR

**mented according to IETF RFC 7296** d

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-67-4) [RS\\_Main\\_00430\)](#page-68-2)*

–

item.

–

<span id="page-30-0"></span>**4.4 SWS Socket Adaptor (SoAd)**

[\[42\]](#page-71-8) IETF RFC 7296

*Description:*

*Supporting Material:*

*Dependencies:* –

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**a configurable item.** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Supporting Material:*

<span id="page-31-0"></span>**[SRS\_Eth\_00001] The initialization the SoAd shall be able to establish all TCP**

<span id="page-31-3"></span>**[SRS\_Eth\_00009] Upon Shutdown the Socket Adaptor shall close all open TCP**

<span id="page-31-2"></span>**[SRS\_Eth\_00008] The Socket Adaptor shall immediately try to re-establish any**

*Description:* The Socket Adaptor shall immediately try to re-establish any TCP connection if

32 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

it is lost. 'never give up' strategy

*Description:* Upon Shutdown the Socket Adaptor shall close all open TCP connections.

*Description:* The initialization the SoAd shall be able to establish all TCP connections as

described in the configuration.

<span id="page-31-1"></span>**[SRS\_Eth\_00005] Both UDP or TCP shall be usable** d

*Description:* Both UDP or TCP shall be usable.

**connections** d

*Supporting Material:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

**connections** d

*Supporting Material:*

–

–

–

–

**TCP connection if it is lost** d

<span id="page-32-1"></span>**[SRS\_Eth\_00011] The resources required for the socket connections shall be**

*Description:* The resources required for the socket connections shall be predictable by

<span id="page-32-2"></span>**[SRS\_Eth\_00012] An API shall be offered where buffer memory is required** d

AUTOSAR API will be able to satisfy this requirement!

<span id="page-32-3"></span>**[SRS\_Eth\_00013] An API shall be offered for reduced copy operation** d

Ethernet is optimized (i.e. reduced to a minimum)

<span id="page-32-0"></span>**[SRS\_Eth\_00006] The Socket Adaptor shall be able to transfer data using TCP/IP**

*Description:* The Socket Adaptor shall be able to transfer data using TCP/IP without the

*Rationale:* The protocol overhead introduced by Ethernet and TCP/IP is so large, that

5

33 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

introduction of additional protocol overhead.

additional overhead is considered harmful.

**without the introduction of additional protocol overhead** d

The Socket Adaptor, TcpIp,EthIf and Eth shall offer an API where buffer memory for transmission and reception of AUTOSAR PDUs via Ethernet is

The Socket Adaptor, TcpIp, EthIf and Eth shall offer an API where the number of copy operations for transmission and reception of AUTOSAR PDUs via

analyzing the configuration information.

**predictable by analyzing the configuration information** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Use Case:* – *Dependencies:* –

*Use Case:* AUTOSAR API

–

–

required

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

4

<span id="page-33-0"></span>**[SRS\_Eth\_00048] SoAd shall implement a mechanism to bi-directionally route**

*Description:* SoAd shall implement a mechanism to bi-directionally route PDUs between an

<span id="page-33-1"></span>**[SRS\_Eth\_00049] SoAd shall implement an API towards higher layers, which is**

*Description:* SoAd shall implement an API towards higher layers, which is equivalent to the API provided by interface modules like FrIf, CanIf and LinIf.

<span id="page-33-2"></span>**[SRS\_Eth\_00050] SoAd shall implement an API towards higher layers, which is**

*Description:* SoAd shall implement an API towards higher layers, which is equivalent to the API provided by transport layer modules like FrTP and CanTP.

34 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Rationale:* Higher layers shall not be aware of the underlining communication stack.

*Rationale:* Higher layers shall not be aware of the underlining communication stack.

**PDUs between an AUTOSAR connector and the TCP/IP stack** d

*Rationale:* This is necessary to allow communication

**equivalent to the API provided by interface modules** d

**equivalent to the API provided by transport layer** d

AUTOSAR connector and the TCP/IP stack.

*Supporting Material:*

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

–

–

–

–

<span id="page-34-0"></span>**[SRS\_Eth\_00051] The Socket Adaptor shall specify and be able to use a call-back**

the SoAd shall specify and be able to make use of a call-back interface, that reduces the number of required copy actions to and from the TCP/IP stack (optimized parameter) and reduces the latency (call-back functions).

The SoAd shall implement a mechanism by which a socket connection can be

The SoAd shall implement a mechanism by which a PDU shall be transmitted to more than one receiver using the same or a different socket connection and by which a received PDU shall be forwarded to more than one upper layer PDU using the same or a different socket connection to the same or a different upper

layer module. (i.e. fan out to lower and upper layer, fan in from multiple

shared among multiple PDUs from/to the same or different upper layer

*Description:* The Socket Adaptor shall specify and be able to use a call-back interface

*Use Case:* Instead of a commercial of the shelf TCP/IP stack an optimized automotive

<span id="page-34-1"></span>**[SRS\_Eth\_00069] The Socket Adaptor shall implement a mechanism to share**

<span id="page-34-2"></span>**[SRS\_Eth\_00070] The Socket Adaptor shall implement a mechanism to transmit**

35 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

**interface towards the TCP/IP stack** d

modules. *Rationale:* Minimize resource consumption

–

**PDUs to more than one receiver** d

–

connections)

*Rationale:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

towards the TCP/IP stack.

TCP/IP stack shall be usable.

**multiple PDUs from/to the same or different upper modules** d

*Use Case:* Transmission of multiple COM-PDUs to the same remote node.

<span id="page-35-1"></span>**[SRS\_Eth\_00116] The Socket Adaptor shall implement a mechanism to transmit**

<span id="page-35-2"></span>**[SRS\_Eth\_00071] The Socket Adaptor shall implement a mechanism to activate**

<span id="page-35-0"></span>**[SRS\_Eth\_00124] The SoAd shall implement mechanisms to share the same PDU**

The SoAd shall support configurations that relate multiple remote nodes to one single receive PDU for receptions as well as to one single transmit PDU for transmissions. Upon reception of such a PDU, the SoAd shall be able to provide additional information regarding the remote node to the upper layer. Upon transmission the SoAd shall be able to select one of the multiple possible

targets based on additional information provided by the upper layer.

requested it, without explicit configuration of all possible data paths.

36 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The SoAd shall implement a mechanism by which a routing group can be activated or deactivated by an upper layer during runtime. A routing group consist of a number of PDUs from the same or different socket connections which shall be blocked (i.e. not routed to or from the upper layer). A PDU may

*Description:* The SoAd shall implement a mechanism by which it shall be possible to transmit multiple PDUs within the same UDP datagram.

**multiple PDUs within the same UDP datagram** d

**or deactivate an upper layer using a routing group** d

*Rationale:* Blocking of undesired messages

–

–

only be part of a single routing group.

*Use Case:* Blocking of undesired notifications from a Publish/Subscribe Server

**pair for the reception from and transmission to multiple remote nodes** d

*Rationale:* This allows to deliver the response data to the same remote node that

*Use Case:* Scalability of Client/Server Communication

*Rationale:* Improved bandwidth utilization *Use Case:* Efficient data transmission

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01716\)](#page-66-4)*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01317\)](#page-66-5)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

<span id="page-36-4"></span>**[SRS\_Eth\_00131] The SoAd shall support access to measurement counter val-**

*Description:* The SoAd shall provide an optional API to access measurement counter values, like for example the number of dropped PDUs

<span id="page-36-3"></span>**[SRS\_Eth\_00047] DoIP shall be able to access the DHCP host name option.** d

*Description:* The value used in the DHCP host name option shall be accessible and

<span id="page-36-1"></span>**[SRS\_Eth\_00024] DoIP messages shall be bi-directionally routed** d

*Rationale:* This is necessary to allow DoIP communication

<span id="page-36-2"></span>**[SRS\_Eth\_00025] Valid DoIP messages shall be recognized** d

*Rationale:* This is necessary to ensure correct DoIP communication

*Description:* DoIP shall provide a mechanism to recognize valid DoIP Messages

5

37 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* DoIP shall implement a mechanism to bi-directionally route DoIP messages between the vehicle networks and TCP sockets.

**ues** d

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Dependencies:* [SRS\_Eth\_00021]

*Supporting Material:*

*Use Case:* Interface for diagnostics

–

<span id="page-36-0"></span>**4.5 SWS Diagnostics over IP (DoIP)**

changeable by DoIP.

[\[4\]](#page-69-4) ISO13400-2

[\[4\]](#page-69-4) ISO13400-2

4

*Description:* DoIP shall provide a mechanism to identify a vehicle respective its DoIP entity

<span id="page-37-0"></span>**[SRS\_Eth\_00026] DoIP Vehicle Identification shall be provided** d

<span id="page-37-1"></span>**[SRS\_Eth\_00027] DoIP diagnostic message shall have a format** d

*Description:* DoIP shall implement a message format to allow the routing of diagnostic

<span id="page-37-2"></span>**[SRS\_Eth\_00028] Multiple DoIP sockets shall be allowed on a single port** d

38 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Rationale:* This is necessary for the efficient use of socket communication

DoIP shall implement a mechanism to allow the use and assignment of multiple

sockets on a single port, while ensuring that no active communication is

*Rationale:* This is necessary to determine the IP addresses of the DoIP entity

*Supporting Material:*

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

[\[4\]](#page-69-4) ISO13400-2

in a network

[\[4\]](#page-69-4) ISO13400-2

messages *Rationale:* This is necessary to allow DoIP

[\[4\]](#page-69-4) ISO13400-2

disturbed

[\[4\]](#page-69-4) ISO13400-2

<span id="page-38-0"></span>**[SRS\_Eth\_00080] DoIP shall implement a mechanism to retrieve diagnostic**

<span id="page-38-1"></span>**[SRS\_Eth\_00081] DoIP shall be able to dynamically maintain connection to dif-**

DoIP shall be able to dynamically maintain the connection to

<span id="page-38-2"></span>**[SRS\_Eth\_00082] DoIP shall implement a mechanism to retrieve Entity Status** d

<span id="page-38-3"></span>**[SRS\_Eth\_00083] DoIP shall implement a mechanism to check if diagnostic**

5

39 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

DoIP shall implement a mechanism to retrieve the entity status information of a DoIP Entity via an Entity status request as described in ISO 13400-2:2012. The service is needed to provide the tester with the diagnostic capability information

DoIP shall implement a mechanism to check if the connected testers are still available to allow an efficient management of connections for diagnostics from the DoIP entity point of view. The alive check mechanism shall be according to

different testers as described in ISO 13400-2:2012

diagnostic capability information.

*Rationale:* This is necessary to allow DoIP

*Rationale:* This is necessary to allow DoIP

*Rationale:* This is necessary to allow DoIP

[\[4\]](#page-69-4) ISO13400-2

13400-2:2012.

[\[4\]](#page-69-4) ISO13400-2

[\[4\]](#page-69-4) ISO13400-2

DoIP shall implement a mechanism to retrieve the diagnostic power

mode of a DoIP Entity via a diagnostic power mode request as described in ISO 13400-2:2012. The service is needed to provide the tester with the

**power mode** d

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

**testers are alive** d

*Description:*

**ferent testers** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

4

<span id="page-39-1"></span>**[SRS\_Eth\_00084] DoIP shall implement routing activation mechanism** d

mechanisms described in ISO 13400-2:2012

DoIP shall implement a mechanism to allow the selective activation of diagnostics on all supported socket connections with the Routing activation

<span id="page-39-2"></span>**[SRS\_Eth\_00104] DoIP shall support USDT and UUDT messages according to**

*Description:* DoIP module shall support both the interface-API (for UUDT) and the transport

<span id="page-39-3"></span>**[SRS\_Eth\_00031] The Ethernet Interface shall be pre-compile time configurable**

polling mode the main function shall check for received frames.

5

40 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The Ethernet Interface shall provide configuration for interrupt and polling mode. In interrupt mode received frames shall be reported from the driver. In

transfer) and UUDT (Unacknowledged unsegmented data transfer) messages.

*Rationale:* DoIP shall be able to route both USDT (Unacknowledged segmented data

layer API towards the PduR for USDT.

*Rationale:* This is necessary to allow DoIP

*Rationale:* This is necessary to allow DoIP

[\[4\]](#page-69-4) ISO13400-2

*Use Case:* Routing of USDT and UUDT messages

[\[43\]](#page-71-9) ISO 14229-5

<span id="page-39-0"></span>**4.6 SWS Ethernet Interface (EthIf)**

*Rationale:* Interface and interaction

[\[4\]](#page-69-4) ISO13400-2

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01440\)](#page-66-6)*

**for interrupt or polling.** d

*Supporting Material:*

*Description:*

**ISO 14229-5** d

*Supporting Material:*

*Description:*

*Supporting Material:*

4 *Use Case:* For low latency interrupt mode is crucial. On systems with high system load the

<span id="page-40-0"></span>**[SRS\_Eth\_00032] The Ethernet Interface shall provide hardware configuration**

*Description:* The Ethernet Interface shall provide hardware independent configuration and

*Use Case:* Exchanging the used Ethernet controller and transceiver shall be transparent and only be reflected by replacing the used driver.

<span id="page-40-1"></span>**[SRS\_Eth\_00033] The Ethernet Interface shall provide indication for link state**

*Description:* The Ethernet Interface shall provide indication for link state change of

*Use Case:* Disconnection of the cable results in invalid IP address. Thus a valid IP

<span id="page-40-2"></span>**[SRS\_Eth\_00072] The Ethernet Interface shall provide VLAN support** d

The Ethernet Interface shall support VLAN tagging of Ethernet frames

5

41 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

according to IEEE 802.1Q, i.e. add/remove VLAN tag at transmission/reception of Ethernet frames. A VLAN shall appear as a separate EthIf controller to the upper layer. The VLAN identifier shall be specified via EthIf configuration; the VLAN priority shall be specified by the upper layer as part of the transmission

polling mode reduces the system load

initialization interface.

connected transceivers.

assignment cycle has to be started.

request and ignored at reception.

*Use Case:* Separation of internal and external vehicle communication

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**and initialization.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

**change.** d

–

*Rationale:* Hardware abstraction

–

*Rationale:* Interface and interaction

–

*Rationale:* Separation of logical networks

*Supporting Material:*

4

<span id="page-41-0"></span>**[SRS\_Eth\_00160]**{DRAFT} **The Ethernet Interface shall support the CAN XL driver**

*Description:* The Ethernet interface shall allow access to the CAN XL driver in parallel and similar to the Ethernet Driver and the Wireless Ethernet Driver.

*Dependencies:* Requires an extended CAN driver and CAN bus transceiver driver that support

[\[44\]](#page-71-10) CiA 611-1 CAN XL - Part 1: Definition of SDU types

<span id="page-41-1"></span>**[SRS\_Eth\_00132] The Ethernet Interface shall support access to measurement**

*Description:* The Ethernet Interface shall provide an optional API to access measurement counter values, like for example the number of dropped frames

<span id="page-41-2"></span>**[SRS\_Eth\_00156]**{DRAFT} **The Ethernet Interface shall provide indication for a**

channel if it's configured as a communication slave.

*Use Case:* If an ECU acts as an communication slave on the communication channel, the

42 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep and wake-up capability over data line. The EthIf shall forward a received sleep request to EthSM to shut down the communication

ECU shall follow the communication requests of its communication master

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

CAN XL allows native tunneling of Ethernet frames. The processing of CAN XL based Ethernet frames is identical to Ethernet frames that are handled by the

Transmit and receive Ethernet frames over CAN XL and handle them just like ordinary Ethernet frames in the upper layers, and handle CAN bus errors as

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01712\)](#page-66-7)*

**counter values** d

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**received sleep request.** d

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**as lower layer interface** d

–

Ethernet driver.

link state.

CAN XL.

*Use Case:* Interface for diagnostics

–

*Rationale:* Interface and interaction

2017)

<span id="page-42-1"></span>**[SRS\_Eth\_00157] The Ethernet Interface shall trigger requested modes for Ethernet hardware with wake-up capability even if the requested mode has already**

*Description:* The Ethernet Interface shall re-trigger requested modes for Ethernet hardware

<span id="page-42-0"></span>**[SRS\_Eth\_00169]**{DRAFT} **Ethernet Interface upper layer PDU based communi-**

*Use Case:* Wake-up of the Ethernet switched network, due to a PNC request.

communication request

upper layers.

network.

communicaton stack.

2017)

with wake-up capability even if the requested mode has already been reached

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

• The Ethernet Interface shall support PDU based communication with its

• The Ethernet Interface shall support the configuration of PDU-pools with

• The Ethernet Interface shall bridge from frame based communication of an

• The Ethernet Interface shall bridge from PDU based communication of the internal communicaton stack to a frame based communication of an Ethernet

• Support of reception forwarding to same upper layer with a small time period

multiple communication paths to the same destination module.

Ethernet network to a PDU based communication of the internal

Forwarding of Ethernet frames as PDUs enables harmonization of the communication stack in AUTOSAR, since all other communication stacks are

using PDUs for interaction with the upper layers.

43 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

• Interaction with the L-SDU router

of indications (e.g. 200us)

An Ethernet switch network need to trigger wake-up and propagate the wake-up on the whole network to signal connected ECUs about a

**been reached.** d

*Rationale:*

*Supporting Material:*

**cation** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

–

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

<span id="page-43-0"></span>**[SRS\_Eth\_00170]**{DRAFT} **Ethernet Interface scheduling a subset of ingress**

*Description:* The Ethernet Interface shall support the configuration of scheduling a subset of

<span id="page-43-1"></span>**[SRS\_Eth\_00175]**{DRAFT} **The Ethernet Interface shall support access to PTP**

<span id="page-43-2"></span>**[SRS\_Eth\_00176]**{DRAFT} **The Ethernet Interface shall support control of pulse**

44 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* The Ethernet Interface shall provide an optional API to control pulse per second signal generation of an Ethernet controller.

*Description:* The Ethernet Interface shall provide optional APIs to access PTP physical

This allows to handle best effort and low latency communication in the AUTOSAR stack. Best effort could be handled in the context of the mainfunction, while low latency could be handled on interrupt level.

ingress queues in its mainfunction.

*Use Case:* Support to handle low latency and best effort in parallel

clocks of an Ethernet controller.

[\[46\]](#page-71-12) IEEE 802.1AS 2020

**queues** d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**Physical Clocks** d

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Supporting Material:*

–

*Dependencies:* [\[SRS\\_Eth\\_00167\]](#page-48-0)

**per second signal generation** d

*Dependencies:* [\[SRS\\_Eth\\_00168\]](#page-48-1)

–

<span id="page-44-1"></span>**[SRS\_Eth\_00035] The Ethernet Driver shall be pre-compile time configurable for**

*Description:* The Ethernet Driver shall provide configuration for interrupt and polling mode.

*Use Case:* For low latency interrupt mode is crucial. On systems with high system load the

<span id="page-44-2"></span>**[SRS\_Eth\_00036] The Ethernet Driver shall provide hardware configuration and**

*Description:* The Ethernet Driver shall provide hardware independent configuration and

*Use Case:* Exchanging the used Ethernet controller shall be transparent and only be

<span id="page-44-3"></span>**[SRS\_Eth\_00073] The Ethernet Driver shall support to receive MAC broadcast**

*Description:* The Ethernet driver shall support the configuration of the Ethernet controller to

<span id="page-44-4"></span>**[SRS\_Eth\_00074] The Ethernet Driver shall support to receive MAC groupcast**

*Description:* The Ethernet driver shall support the configuration of the Ethernet controller to

5

45 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

reflected by replacing the used driver.

receive MAC broadcast frames.

receive MAC multicast frames.

*Rationale:* Reception of frames by multiple nodes

*Rationale:* Reception of frames by all nodes

*Use Case:* ARP Request

–

polling mode reduces the system load

initialization interface.

In interrupt mode received frames shall be reported from the driver.

<span id="page-44-0"></span>**4.7 SWS Ethernet Driver (Eth)**

–

*Rationale:* Hardware abstraction

–

**interrupt or polling.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

**frames** d

*Supporting Material:*

**frames** d

**initialization.** d

*Supporting Material:*

4

The Ethernet driver shall provide an implementation which allows time stamping of Ethernet frames for time synchronized messages. This

implementation has to be compatible as defined in "[\[9\]](#page-69-9), ANNEX B.1.2 Time

If this granularity could be ensured less than 100% by the supported hardware an additional software solution within the driver might be needed. However, a 100% software solution, by using resources outside of the Ethernet controller,

The Ethernet Driver shall provide interfaces to read out statistic counter values

(such as number of received, transmitted and dropped frames, etc.) for

*Use Case:* Notification messages

–

*Use Case:* GlobalTimeSynchronization

diagnostic analysis.

[\[47\]](#page-71-13) OPEN Alliance TC14

–

<span id="page-45-0"></span>**[SRS\_Eth\_00105] Support of time stamping in hardware** d

measurement granularity".

e.g. own GPT etc., is not recommended. *Rationale:* Efficient implementation without hidden hardware resources

<span id="page-45-1"></span>**[SRS\_Eth\_00127] The Ethernet Driver shall provide statistic counter values** d

<span id="page-45-2"></span>**[SRS\_Eth\_00146] The Ethernet Driver shall provide 10BASE-T1S support** d

*Use Case:* Support of ECUs which are connected via 10BASE-T1S compliant hardware

46 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* The Ethernet Driver shall support 10BASE-T1S compliant hardware

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Use Case:* Diagnostics

–

*Rationale:* Hardware abstraction

<span id="page-46-0"></span>**[SRS\_Eth\_00147]**{DRAFT} **The Ethernet Driver shall support SPI** d

*Use Case:* Support of ECUs which are using 10BASE-T1S compliant hardware

*Use Case:* Support of ECUs which are using 10BASE-T1S compliant hardware

<span id="page-46-2"></span>**[SRS\_Eth\_00171]**{DRAFT} **Ethernet Driver ingress and egress queues** d

The Ethernet Driver shall support to configure egress queues, such that Ethernet frames for transmission are sorted by priority. The Ethernet Driver shall support to configure ingress queues based on layer 2 Ethernet frame

A particular ingress configuration could be optimized, such that for particular applications dedicated ingress queues are used for communication. An ingress queue could be configured to hold specific Ethernet frames with specific

attributes: VLAN-ID, priority, Ether type, destination MAC address.

*Use Case:* Support of reception indications with a small time period (e.g. 200us), where the frames are processed by the same destination module

<span id="page-46-3"></span>**[SRS\_Eth\_00172]**{DRAFT} **Ethernet Driver hardware supported data transfer** d

*Rationale:* This could relax the CPU load if data with a large size needs to be transfered

*Use Case:* IEEE1722-based streams transmitted with a small period (e.g. 200us) and a

5

47 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* The Ethernet Drivers shall support hardware supported data transfer.

from the upper layer to the egress buffer

*Description:* The Ethernet Driver shall support SPI interface

[\[47\]](#page-71-13) OPEN Alliance TC14

<span id="page-46-1"></span>**[SRS\_Eth\_00148] The Ethernet Driver shall support MII** d

*Description:* The Ethernet Driver shall support MII interface

[\[47\]](#page-71-13) OPEN Alliance TC14

properties

large size of data

–

*Rationale:* Hardware access

*Rationale:* Hardware access

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

*Supporting Material:*

4

<span id="page-47-0"></span>**[SRS\_Eth\_00173]**{DRAFT} **Ethernet Driver transmission requests with direct data**

*Rationale:* Efficient way to provide data information and a transmission request in a single

*Use Case:* IEEE1722-based streams transmitted with a small period (e.g. 200us) and a

<span id="page-47-1"></span>**[SRS\_Eth\_00174]**{DRAFT} **Ethernet Driver ingress queue handling** d

precise clock with a specific frequency)

*Use Case:* IEEE1722-based streams continously received with a small period (e.g. 200us)

48 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The Ethernet Driver shall support transmission requests with direct data

• The upper layer initiates the transmission and directly provides all required data pointers and data length information within the transmission request.

The Ethernet Driver shall support the configuration of ingress queue handling.

The ingress queue handling depends on the traffic category (e.g. low latency, best effort) and the surrounding pre conditions (e.g. performance of hardware

• handle all ingress queues in interrupt mode or all ingress queues in polling

• handle a subset of ingress queues in polling mode for best effort traffic and a

subset of ingress queues in interrupt mode for low latency traffic

• polling is performed by an AUTOSAR basic software module (e.g. EthIf) • specific ingress queues are configured to handle specific traffic. A specific function for this specific ingress queue is needed. The scheduling of this function may be triggered by an CDD, based on external hardware unit (e.g.

*Supporting Material:*

**provision** d

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

–

*Supporting Material:*

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

–

provision.

call

–

Additional Information:

large size of data

Additional Information:

and a large size of data

mode.

platform, availability of resoures):

Ethernet Driver shall support a PTP physical clock of an Ethernet controller. The Ethernet driver shall support configuration of a PTP physical clock and

<span id="page-48-0"></span>**[SRS\_Eth\_00167] PTP Physical Clock Adjustment** d

[\[46\]](#page-71-12) IEEE 802.1AS 2020

Ethernet controller.

• credit-based shaper

[\[48\]](#page-71-14) IEEE Std 802.1Q

–

<span id="page-48-1"></span>**[SRS\_Eth\_00168] Pulse Per Second Signal Configuration** d

*Description:* Ethernet Driver shall support configuration of a pulse per second signal per

<span id="page-48-2"></span>**[SRS\_Eth\_00177]**{DRAFT} **Ethernet Driver Transmission Selection Algorithm** d

49 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

algorithm, at each egress queue of an egress port:

*Rationale:* Guaranteed Network Robustness and Latency for time Critical Traffic

• section "8.6.8 Transmission selection"

The Ethernet Driver shall support the following transmission selection

• section "5.28 End station requirements - Cyclic queueing and forwarding"

APIs to access the PTP physical clock.

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00286\)](#page-67-5)*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-49-0"></span>**4.8 SWS Ethernet Transceiver Driver (EthTrcv)**

**figuration and initialization.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**link state.** d

*Supporting Material:*

*Rationale:* Hardware abstraction

–

*Rationale:* Interface and interaction

–

*Rationale:* Hardware abstraction *Use Case:* Diagnostics and monitoring

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01920\)](#page-67-6)*

**dardized hardware features** d

<span id="page-49-1"></span>**[SRS\_Eth\_00039] The Ethernet Transceiver Driver shall provide hardware con-**

*Description:* The Ethernet Transceiver Driver shall provide hardware independent

*Use Case:* Exchanging the used Ethernet transceiver shall be transparent and only be

<span id="page-49-2"></span>**[SRS\_Eth\_00040] The Ethernet Transceiver Driver shall provide access to the**

<span id="page-49-3"></span>**[SRS\_Eth\_00117] The Ethernet Transceiver Driver shall provide access to stan-**

*Description:* The Ethernet Transceiver Driver shall provide access to standardized hardware

50 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

features such as signal quality measurement and physical layer test modes.

*Description:* The Ethernet Transceiver Driver shall provide access to the link state of

*Use Case:* Disconnection of the cable results in invalid IP address. Thus a valid IP

configuration and initialization interface.

reflected by replacing the used driver.

connected transceivers.

assignment cycle has to be started.

<span id="page-50-0"></span>**[SRS\_Eth\_00106] The Ethernet Transceiver Driver shall switch on/off wake up**

*Description:* The Ethernet Transceiver Driver shall enable and disable wake up functionality of connected transceivers if supported by the hardware.

<span id="page-50-1"></span>**[SRS\_Eth\_00107] The Ethernet Transceiver Driver shall support access to the**

*Description:* The Ethernet Transceiver Driver shall provide access to the wake up reason of connected transceivers if supported by the hardware.

<span id="page-50-2"></span>**[SRS\_Eth\_00108] The Ethernet Transceiver Driver shall be able to wake-up an**

*Description:* The Ethernet stack shall be able to wake-up an Ethernet network if supported

<span id="page-50-3"></span>**[SRS\_Eth\_00151] The Ethernet Transceiver Driver shall support a controlled link**

5

51 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

confirmation of the linked communication partner.

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep capability over data line. Therefore the EthTrcv shall provide a possibility to trigger a sleep request to shut down the link with a

*Use Case:* Different handling of the wake-up event (e.g. starting/non starting of

**functionality at pre compile time.** d

*Use Case:* Wake up the ECU by bus

–

c*[\(RS\\_BRF\\_01104,](#page-66-8) [RS\\_BRF\\_01776\)](#page-66-3)*

–

c*[\(RS\\_BRF\\_01104,](#page-66-8) [RS\\_BRF\\_01776\)](#page-66-3)*

by hardware.

2017)

*Rationale:* Support the Ethernet PHY's wake-up capabilities *Use Case:* Wake up the Ethernet network actively on dataline

c*[\(RS\\_BRF\\_01104,](#page-66-8) [RS\\_BRF\\_01776,](#page-66-3) [RS\\_Main\\_00430\)](#page-68-2)*

*Dependencies:* –

**wake up reason.** d

*Dependencies:* –

**Ethernet network.** d

*Dependencies:* –

**shutdown (sleep request)** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

*Rationale:* Support the transceivers' wake-up capabilities

*Rationale:* Distinguish between wake-up by bus or other wake-up

communication after a wake-up)

4

*Use Case:* Used to set the Ethernet hardware in a sleep mode after network management has finished the synchronous shut down of the communication.

<span id="page-51-0"></span>**[SRS\_Eth\_00152]**{DRAFT} **The Ethernet Transceiver Driver shall be able to react**

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep and wake-up capability over data line. Therefore the EthTrcv shall provide a possibility to react on sleep request received from the

ECU shall follow the communication requests of its communication master

OPEN ALLIANCE(OA) TC10 Sleep/Wake-up specification for Automotive Ethernet define the sleep and wake-up capability over data line. Therefore the Ethernet Transceiver Driver shall support a possibility to configure the Ethernet

propagation of a wake-up request within an Ethernet switched network

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

*Rationale:* OA TC10 compatible hardware provide sleep handling to put linked communication partner synchronous in a sleep mode

*Rationale:* OA TC10 compatible hardware provide sleep handling to put linked communication partner synchronous in a sleep mode

**Ethernet hardware (PHY) according to the wake-up handling.** d

hardware regarding the wake-up handling: • Forward a remote received wake-up request • Forward a local received wake-up request • Enable / Disable wake-up request forwarding

• Timing constraints regarding local wake-up request *Rationale:* OA TC10 compatible hardware provide wake-up forwarding to ensure a fast

*Use Case:* An Ethernet switched network has to be configured regarding the wake-up forwarding to ensure a fast propagation of a wake-up request

52 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Use Case:* If an ECU acts as a communication slave on the communication channel, the

<span id="page-51-1"></span>**[SRS\_Eth\_00153] The Ethernet Transceiver Driver shall be able to configure the**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

2017)

**on sleep request received from the network.** d

link partner.

2017)

2017)

<span id="page-52-1"></span>**[SRS\_Eth\_00154] The Ethernet Transceiver Driver shall provide a possibility to**

An Ethernet switched network need to re-trigger a wake-up request to ensure reliability and availability of communication requests within an Ethernet switched network. Repeating a wake-up request could overcome error scenarios where the propagation of a wake-up request was inhibited due to

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

The Ethernet Transceiver Driver shall provide a possibility to re-trigger a sleep request, if the sleep request was not accepted by the Ethernet hardware of the

An ECU which is connected to an Ethernet switched network that uses OA TC10 compliant Ethernet hardware need to re-trigger a sleep request, if the Ethernet hardware of the connected ECU has not confirmed to transit to sleep mode. The ECU which initiated the sleep request, shall repeat the sleep request a configurable amount of time. If the repetitions of the sleep requests were not confirmed by the Ethernet hardware of the connected ECU, the ECU which initiate the sleep request shall shutdown the affected communication channel. This shall avoid to keep an ECU awake if the Ethernet hardware do

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

*Description:* The Ethernet Transceiver Driver shall provide a possibility to re-trigger a wake-up request of active communication request

*Use Case:* Overcome error scenarios where disturbing pulse inhibit propagation of

connected ECU in an Ethernet switched network

<span id="page-52-2"></span>**[SRS\_Eth\_00155] The Ethernet Transceiver Driver shall provide a possibility to**

not confirm a sleep request for some reasons (error scenario)

<span id="page-52-0"></span>**[SRS\_Eth\_00149] The Ethernet Transceiver Driver shall provide 10BASE-T1S**

*Description:* The Ethernet Transceiver Driver shall support 10BASE-T1S compliant

*Use Case:* Support of ECUs which are connected via 10BASE-T1S compliant hardware

53 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

disturbing pulse on the data line.

*Use Case:* Overcome error scenarios where a sleep request

[\[47\]](#page-71-13) OPEN Alliance TC14

wake-up on data line

2017)

2017)

hardware.

*Rationale:* Hardware abstraction

c*[\(RS\\_BRF\\_01104,](#page-66-8) [RS\\_BRF\\_01776\)](#page-66-3)*

**re-trigger a wake-up request.** d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**support** d

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

*Dependencies:* –

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

**re-trigger a sleep request.** d

<span id="page-53-1"></span>**[SRS\_Eth\_00150] The Ethernet Transceiver Driver shall provide MII interface** d

*Use Case:* Support of ECUs which are using 10BASE-T1S compliant hardware

<span id="page-53-2"></span>**[SRS\_Eth\_00118] Transparent interface to underlying EthTrcv module(s)** d

hardware architecture of Switches and Transceivers.

*Description:* The Ethernet Switch Driver shall provide the hardware status to the upper layer. *Rationale:* To read for example the link state the Ethernet Switch Driver needs to provide interfaces to read the status of the connected port hardware.

54 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

Ethernet Switch Driver shall provide a transparent interface to underlying Eth Trcv module(s) for transceiver related APIs (GetLinkState, GetBaudRate, Get

Transceiver related interfaces like GetLinkState, GetBaudRate or GetDuplex Mode shall be accessible without the dedicated knowledge of the underlying

*Description:* The Ethernet Driver shall support MII interface

(standalone transceiver)

[\[47\]](#page-71-13) OPEN Alliance TC14

<span id="page-53-0"></span>**4.9 SWS Ethernet Switch Driver (EthSwt)**

DuplexMode, etc.)

<span id="page-53-3"></span>**[SRS\_Eth\_00119] Access to hardware status of ports** d

*Use Case:* Access to Transceiver Driver

–

*Use Case:* Access to ports

–

*Rationale:* Hardware abstraction

c*[\(RS\\_BRF\\_01104,](#page-66-8) [RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

<span id="page-54-1"></span>**[SRS\_Eth\_00120] Hardware access via MII and/or SPI** d

*Use Case:* Control Switch hardware with MII or SPI interface

<span id="page-54-2"></span>**[SRS\_Eth\_00122] Persistent storage of configurations** d

over SPI and/or MII.

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

–

*Use Case:* Store Configuration persistently

<span id="page-54-0"></span>**[SRS\_Eth\_00087] Semi-Static Auto-Configuration** d

replaced by spare parts.

*Use Case:* Necessary for each Ethernet-ECU

–

–

*Description:* Ethernet Switch Driver shall provide an interface for managing and controlling

switches and their ports, such an interface has to be provided.

*Description:* Ethernet Switch Driver shall be able to store configurations persistently.

*Rationale:* It shall be possible to store the Switch configuration in the non volatile memory.

55 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

Beside the possibility to statically configure a switch, switches are able to automatically learn certain parameters. This learning process should be executed at assembly time or after replacement of ECUs with spare parts. Therefore, a process needs to be defined which triggers the learning process in these scenarios and also allows a persistent storage of learned parameters.

This Semi-static Auto-Configuration will be used in assembly and maintenance situations where Ethernet components are connected for the first time or

Automotive Ethernet networks can include managed switches with MII and/or SPI interfaces. The Ethernet Switch Driver shall give access to the needed interfaces. For the management, i.e. control and configuration of these

<span id="page-55-1"></span>**[SRS\_Eth\_00121] Configuration of forwarding rules** d

performed by hardware.

<span id="page-55-2"></span>**[SRS\_Eth\_00114] Ethernet Switch Filtering and Policing** d

traffic/frames in the switch hardware.

critical Ethernet frames in the network

[\[48\]](#page-71-14) IEEE Std 802.1Q, section Qci 8.6

<span id="page-55-0"></span>**[SRS\_Eth\_00178]**{DRAFT} **Ethernet Switch Stream Identification** d

more granularity in bandwidth control

limit the entire class of traffic.

[\[49\]](#page-71-15) IEEE Std 802.1CB-2017

incoming Ethernet frames.

*Dependencies:* Per-Stream filtering and policing requires Stream Identification (see

prevent denial of service attacks.

[\[SRS\\_Eth\\_00178\]](#page-55-0))

shapers. *Use Case:* Control forwarding rules

–

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00286\)](#page-67-5)*

c*[\(RS\\_Main\\_00286\)](#page-67-5)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Description:* Ethernet Switch Driver shall support configuration of forwarding rules

Ethernet Switch Driver shall support configuration of forwarding rules like ARL tables, VLAN memberships, priority regenerations and transmit schedulers and

If supported by Ethernet switch hardware, the Ethernet Switch Driver shall support configuration of (per-stream) filtering and policing (PSFP) of Ethernet

If supported by Ethernet switch hardware, the Ethernet Switch Driver shall support configuration of the stream identification criteria in the Ethernet switch hardware, based on different protocol layers (e.g. the priority (PCP value) or the VLAN-ID or the destination MAC address and the priority (PCP value)) of

• MAC identification allows rate limiting of an individual stream which support

• The stream identification in combination with a filter and policer could rate

*Rationale:* These mechanisms can be used to avoid bursts, restrict babbling idiots and to

*Use Case:* Ensure reliable communication bandwidth for applications which transmit time

*Rationale:* Incoming Ethernet frames need to be inspected to support different kind of actions (e.g. drop a frame, rate limit a traffic class, etc.)

56 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

<span id="page-56-1"></span>**[SRS\_Eth\_00179]**{DRAFT} **Ethernet Switch Transmission Selection Algorithm** d

*Rationale:* Guaranteed Network Robustness and Latency for time Critical Traffic

[\[48\]](#page-71-14) IEEE Std 802.1Q, section 8.6.8 "Transmission selection"

<span id="page-56-2"></span>**[SRS\_Eth\_00180]**{DRAFT} **Ethernet Switch port scheduling of egress queues** d

*Rationale:* Guaranteed Network Robustness and Latency for time Critical Traffic

[\[48\]](#page-71-14) IEEE Std 802.1Q, section 8.6.8.1

<span id="page-56-0"></span>**[SRS\_Eth\_00123] Testing and diagnostic of switch ports** d

If supported by the switch hardware, the Ethernet Switch Driver shall support

The Ethernet Switch Driver shall provide interfaces to support testing and diagnostic functionalities like port mirroring, cable diagnostics and port monitoring depending on the possibilities of the used hardware.

To use diagnostic functionalities of switches and the connected transceivers, the Ethernet Switch Driver shall provide interfaces to configure test modes and

read diagnostic data from the switch and/or transceiver hardware.

5

57 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

configuration of the scheduling algorithm in the switch hardware as:

• credit-based shaper

• or strict priority

per egress queue

• strict priority

per egress port

*Use Case:* Audio and video streaming

*Use Case:* Testing and Diagnostics

• weighted round robin • deficit round robin

*Use Case:* Audio and video streaming

• asynchronous traffic shaping

• enhanced traffic shaping

If supported by the switch hardware, the Ethernet Switch Driver shall support configuration of the transmission selection algorithm in the switch hardware, as

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00286\)](#page-67-5)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_Main\\_00286\)](#page-67-5)*

*Dependencies:* –

4

<span id="page-57-0"></span>**[SRS\_Eth\_00125] The Ethernet Switch Driver shall support switch frame man-**

time synchronization or path-delay measurement frame.

<span id="page-57-1"></span>**[SRS\_Eth\_00126] Independent reset of host ECU and switch hardware** d

*Rationale:* This allows the continuous operation of the host ECU and the switch hardware.

<span id="page-57-2"></span>**[SRS\_Eth\_00128] The Ethernet Switch Driver shall provide statistic counter val-**

frames, etc.) per individual port for diagnostic analysis.

5

58 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The Ethernet Switch Driver shall provide shall provide interfaces to read out statistic counter values (such as number of received, transmitted and dropped

possibilities of the used hardware.

if a reconfiguration is required.

*Use Case:* Global time synchronization over Ethernet

The Ethernet Switch Driver shall enable switch frame management control for Ethernet frames regarding a switch port specific ingress and egress handling as well as providing a switch port specific timestamp, depending on the

Switch frame management control is essential for upper layer modules, in particular for EthTSyn, which requires port specific information associated to a

The Ethernet Switch Driver module shall allow to handle resets of the host ECU and the switch hardware independently, i.e. the reset of either one shall not require a restart of the other. To ensure the correct operation of the switch hardware, it shall be possible to verify the switch configuration and to determine

*Supporting Material:*

**agement** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**ues per port** d

*Description:*

*Rationale:* –

*Dependencies:* –

*Use Case:* Diagnostics

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

–

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01660\)](#page-66-9)*

*Use Case:* Continuous operation

–

4

<span id="page-58-1"></span>**[SRS\_Eth\_00043] The Ethernet State Manager shall provide network configura-**

*Description:* The Ethernet State Manager shall provide network independent configuration

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

<span id="page-58-2"></span>**[SRS\_Eth\_00158] The Ethernet state manager shall trigger requested modes for Ethernet hardware with wake-up capability even if the requested mode has al-**

<span id="page-58-3"></span>**[SRS\_Eth\_00159]**{DRAFT} **The Ethernet state manager shall forward sleep requests indicated by the maintained Ethernet hardware that act as communication**

5

59 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The Ethernet State Manager shall re-trigger requested modes for an Ethernet network with wake-up capability even if the requested mode has already been

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

The Ethernet state manager shall forward sleep requests indicated by the maintained Ethernet hardware that act as communication slaves to the

An Ethernet switch network need to trigger wake-up and propagate the wake-up on the whole network to signal connected ECUs about a

*Supporting Material:*

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**tion and initialization.** d

*Dependencies:* –

**ready been reached.** d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

–

*Rationale:* Hardware abstraction

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01664\)](#page-66-10)*

reached

*Dependencies:* [SRS\_Eth\_00157]

2017)

**slaves to the responsible upper layer.** d

communication request

responsible upper layer

*Use Case:* Wake-up of the Ethernet switched network, due to a PNC request.

<span id="page-58-0"></span>**4.10 SWS Ethernet State Manager (EthSM)**

and initialization interface.

replacing the used State Manager.

4

<span id="page-59-1"></span>**[SRS\_Eth\_00037] The UDP Network Management shall provide an interface for**

*Description:* The UDP Network Management shall provide an interface to send and receive

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

<span id="page-59-2"></span>**[SRS\_Eth\_00075] The UDP Network Management shall at least provide the func-**

*Description:* The UDP Network Management shall match the functionality of CAN NM. (i.e Including optional services such as Partial Networking)

60 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

network management information over UDP.

replacing the used Network Management.

as communication slave.

<span id="page-59-0"></span>**4.11 SWS UDP Network Management (UdpNm)**

**transmission of network management information.** d

2017)

*Rationale:* Hardware abstraction

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01680\)](#page-66-11)*

*Rationale:* Bus independence

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01680\)](#page-66-11)*

*Use Case:* Replacement of CAN by Ethernet and IP

A communication channel that acts as a communication slave without wake-up

corresponding communication master. If the used Ethernet hardware detect a

Ethernet communication channels which use Ethernet hardware that support of OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017) and do NOT using network management. Only single ECU which do NOT maintain an Ethernet switch could have a communication channels which act

[\[45\]](#page-71-11) OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

capability could only be requested remotely (passive wake-up) by its

sleep request, the request shall be indicated directly to the ComM

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00430\)](#page-68-2)*

*Dependencies:* –

**tionality of CAN NM.** d

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-60-1"></span>**[SRS\_Eth\_00076] The APIs of the Service Discovery module shall support any**

SOME/IP-SD client shall support accepting service offer only if the IP address in this service offer's endpoint option is listed in this service instance providers

SOME/IP-SD server shall support accepting SubscribeEventGroup request only if the IP address in this SubscribeEventGroup's endpoint option and the source IP address of this request's message is listed in this event service

SOME/IP server shall support accepting Method call request only if the source IP address of this request's message is listed in this Method service instance

5

61 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Description:* The APIs of the Sd module shall encapsulate the use of any protocol on the

*Rationale:* The Sd functionality may be achieved with any number of different wire

<span id="page-60-0"></span>**4.12 SWS Service Discovery (Sd)**

wire.

–

protocols.

<span id="page-60-2"></span>**[SRS\_Eth\_00161] Service Provider Check** d

<span id="page-60-3"></span>**[SRS\_Eth\_00162] Event Subscriber Check** d

instance consumers ACL.

<span id="page-60-4"></span>**[SRS\_Eth\_00163] Method Call Request Check** d

consumers ACL.

ACL.

–

–

**protocol** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-67-7)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-67-7)*

*Rationale:* –

4

*Description:* ACL policy enforcement enabling or disabling per service instance and ACL contents 'Remote IP address' shall be configurable.

*Description:* The IP addresses in the ACL shall be updatable at runtime per service instance.

*Description:* When a not-permitted access request is received and ACL security events

62 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

reporting is enabled, Then SOME/IP shall raise security event SEv to IdsM.

*Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-67-7)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-67-7)*

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_Main\\_00170\)](#page-67-7)*

*Rationale:* – *Use Case:* –

c*[\(RS\\_Main\\_00170\)](#page-67-7)*

*Supporting Material:*

*Dependencies:* IdsM module

–

*Supporting Material:*

*Supporting Material:*

–

–

<span id="page-61-1"></span>**[SRS\_Eth\_00165] ACL Update** d

–

<span id="page-61-2"></span>**[SRS\_Eth\_00166] Security Alerts Raising** d

<span id="page-61-0"></span>**[SRS\_Eth\_00164] ACL Policy Configuration** d

*Supporting Material:*

<span id="page-62-0"></span>**4.13 Non-Functional Requirements (Qualities)**

<span id="page-62-6"></span>**[SRS\_Eth\_00077] The TCP/IP stack shall be implemented as independent sub-**

*Rationale:* The TCP/IP protocol suite is too large to be implemented in a monolithic block.

<span id="page-62-5"></span>**[SRS\_Eth\_00078] The SoAd module shall be the sole PDU interface to the TCP/**

*Description:* SoAd module shall be the single PDU interface to the TCP/IP stack for

Single implementations of PDU to socket transformation *Use Case:* PDU communication via Ethernet used by multiple AUTOSAR modules.

<span id="page-62-4"></span>**[SRS\_Eth\_00029] Ethernet Interface shall be the single interface of all Ethernet**

5

63 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

transceiver (Ethernet Transceiver Driver).

The Ethernet Interface shall be the single interface for all upper modules (i.e. TCP/IP module and Ethernet State Manager) to the lower layer Ethernet hardware drivers for each Ethernet controller (Ethernet Driver) and Ethernet

*Description:* The TCP/IP stack shall be implemented as independent sub-modules.

<span id="page-62-1"></span>**4.13.1 SWS TCP/IP Protocol Stack**

–

<span id="page-62-2"></span>**4.13.2 SWS Socket Adaptor (SoAd)**

–

<span id="page-62-3"></span>**4.13.3 SWS Ethernet Interface (EthIf)**

*Rationale:* Interface and interaction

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

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01784\)](#page-67-0)*

4

<span id="page-63-1"></span>**[SRS\_Eth\_00030] The Ethernet Interface shall be independent of the actual hard-**

upper layer modules (i.e. TCP/IP module and Ethernet State Manager).

*Description:* The Ethernet Interface shall provide a hardware independent interface to its

*Use Case:* Exchanging the used Ethernet controller and transceiver shall be transparent and only be reflected by replacing the used driver.

<span id="page-63-2"></span>**[SRS\_Eth\_00034] An Ethernet Driver shall offer a hardware independent inter-**

*Description:* An Ethernet Driver shall offer a hardware independent interface for all Ethernet

64 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Use Case:* Exchanging the used Ethernet controller shall be transparent and only be

controllers of the same type

reflected by replacing the used driver.

*Use Case:* Multiple software modules shall transmit and receive data through multiple

Ethernet connections in a uniform way.

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

*Supporting Material:*

*Supporting Material:*

**face.** d

–

*Rationale:* Portability and reusability

–

<span id="page-63-0"></span>**4.13.4 SWS Ethernet Driver (Eth)**

*Rationale:* Hardware abstraction

–

*Supporting Material:*

**ware.** d

<span id="page-64-0"></span>**4.13.5 SWS Ethernet Transceiver Driver (EthTrcv)**

**dent interface.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01776\)](#page-66-3)*

**state handling** d

*Description:*

*Supporting Material:*

**interface.** d

*Dependencies:* –

*Supporting Material:*

*Rationale:* Hardware abstraction

–

<span id="page-64-1"></span>**4.13.6 SWS Ethernet State Manager (EthSM)**

- Uninitialized

*Rationale:* Hardware abstraction

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01664\)](#page-66-10)*

*Rationale:* Hardware abstraction

- No Communication - Full Communication

<span id="page-64-2"></span>**4.13.7 SWS UDP Network Management (UdpNm)**

replacing the used State Manager.

<span id="page-64-5"></span>**[SRS\_Eth\_00038] An Ethernet Transceiver Driver shall offer a hardware indepen-**

*Description:* An Ethernet Transceiver Driver shall offer a hardware independent interface for

<span id="page-64-3"></span>**[SRS\_Eth\_00041] An Ethernet State Manager shall offer network independent**

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

<span id="page-64-4"></span>**[SRS\_Eth\_00042] A UDP Network Management shall offer network independent**

*Description:* A UDP Network Management shall offer network independent interface

replacing the used Network Management.

*Use Case:* Exchanging the used network shall be transparent and only be reflected by

5

65 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

An Ethernet State Manager shall offer network independent state handling.

*Use Case:* Exchanging the used Ethernet transceiver shall be transparent and only be

all Ethernet transceivers of the same type

reflected by replacing the used driver.

4

66 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01776,](#page-66-3) [RS\\_BRF\\_01680\)](#page-66-11)*

*Supporting Material:*

[\[SRS\\_Eth\\_00053\]](#page-11-3) [\[SRS\\_Eth\\_00058\]](#page-12-1)

[\[SRS\\_Eth\\_00106\]](#page-50-0) [\[SRS\\_Eth\\_00107\]](#page-50-1) [\[SRS\\_Eth\\_00108\]](#page-50-2) [\[SRS\\_Eth\\_00149\]](#page-52-0)

[\[SRS\\_Eth\\_00024\]](#page-36-1) [\[SRS\\_Eth\\_00025\]](#page-36-2) [\[SRS\\_Eth\\_00026\]](#page-37-0) [\[SRS\\_Eth\\_00027\]](#page-37-1) [\[SRS\\_Eth\\_00028\]](#page-37-2) [\[SRS\\_Eth\\_00047\]](#page-36-3) [\[SRS\\_Eth\\_00080\]](#page-38-0) [\[SRS\\_Eth\\_00081\]](#page-38-1) [\[SRS\\_Eth\\_00082\]](#page-38-2) [\[SRS\\_Eth\\_00083\]](#page-38-3) [\[SRS\\_Eth\\_00084\]](#page-39-1) [\[SRS\\_Eth\\_00104\]](#page-39-2)

[\[SRS\\_Eth\\_00041\]](#page-64-3) [\[SRS\\_Eth\\_00043\]](#page-58-1)

[\[SRS\\_Eth\\_00037\]](#page-59-1) [\[SRS\\_Eth\\_00042\]](#page-64-4)

[\[SRS\\_Eth\\_00001\]](#page-31-0) [\[SRS\\_Eth\\_00002\]](#page-30-1) [\[SRS\\_Eth\\_00004\]](#page-30-2) [\[SRS\\_Eth\\_00005\]](#page-31-1) [\[SRS\\_Eth\\_00006\]](#page-32-0) [\[SRS\\_Eth\\_00008\]](#page-31-2) [\[SRS\\_Eth\\_00009\]](#page-31-3) [\[SRS\\_Eth\\_00011\]](#page-32-1) [\[SRS\\_Eth\\_00012\]](#page-32-2) [\[SRS\\_Eth\\_00013\]](#page-32-3) [\[SRS\\_Eth\\_00029\]](#page-62-4) [\[SRS\\_Eth\\_00030\]](#page-63-1) [\[SRS\\_Eth\\_00031\]](#page-39-3) [\[SRS\\_Eth\\_00032\]](#page-40-0) [\[SRS\\_Eth\\_00033\]](#page-40-1) [\[SRS\\_Eth\\_00034\]](#page-63-2) [\[SRS\\_Eth\\_00035\]](#page-44-1) [\[SRS\\_Eth\\_00036\]](#page-44-2) [\[SRS\\_Eth\\_00037\]](#page-59-1) [\[SRS\\_Eth\\_00038\]](#page-64-5) [\[SRS\\_Eth\\_00039\]](#page-49-1) [\[SRS\\_Eth\\_00040\]](#page-49-2) [\[SRS\\_Eth\\_00041\]](#page-64-3) [\[SRS\\_Eth\\_00042\]](#page-64-4) [\[SRS\\_Eth\\_00043\]](#page-58-1) [\[SRS\\_Eth\\_00048\]](#page-33-0) [\[SRS\\_Eth\\_00049\]](#page-33-1) [\[SRS\\_Eth\\_00050\]](#page-33-2) [\[SRS\\_Eth\\_00051\]](#page-34-0) [\[SRS\\_Eth\\_00069\]](#page-34-1) [\[SRS\\_Eth\\_00070\]](#page-34-2) [\[SRS\\_Eth\\_00071\]](#page-35-2) [\[SRS\\_Eth\\_00072\]](#page-40-2) [\[SRS\\_Eth\\_00073\]](#page-44-3) [\[SRS\\_Eth\\_00074\]](#page-44-4) [\[SRS\\_Eth\\_00075\]](#page-59-2) [\[SRS\\_Eth\\_00076\]](#page-60-1) [\[SRS\\_Eth\\_00078\]](#page-62-5) [\[SRS\\_Eth\\_00087\]](#page-54-0) [\[SRS\\_Eth\\_00088\]](#page-26-1) [\[SRS\\_Eth\\_00105\]](#page-45-0) [\[SRS\\_Eth\\_00106\]](#page-50-0) [\[SRS\\_Eth\\_00107\]](#page-50-1) [\[SRS\\_Eth\\_00108\]](#page-50-2) [\[SRS\\_Eth\\_00116\]](#page-35-1) [\[SRS\\_Eth\\_00117\]](#page-49-3) [\[SRS\\_Eth\\_00118\]](#page-53-2) [\[SRS\\_Eth\\_00119\]](#page-53-3)

5

[\[SRS\\_Eth\\_00103\]](#page-13-3)

[\[SRS\\_Eth\\_00150\]](#page-53-1)

[\[SRS\\_Eth\\_00056\]](#page-12-2)

[\[SRS\\_Eth\\_00125\]](#page-57-0)

[\[SRS\\_Eth\\_00075\]](#page-59-2)

[\[SRS\\_Eth\\_00160\]](#page-41-0)

[\[SRS\\_Eth\\_00116\]](#page-35-1)

The following table references the features specified in [\[50\]](#page-71-16) and links to the fulfillments

<span id="page-66-0"></span>**5 Requirements Tracing**

<span id="page-66-1"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-66-8"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-66-6"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support

<span id="page-66-2"></span>**[RS\_BRF\_01656]** AUTOSAR communication shall support XCP

<span id="page-66-9"></span>**[RS\_BRF\_01660]** AUTOSAR communication shall

<span id="page-66-10"></span>**[RS\_BRF\_01664]** AUTOSAR communication shall

<span id="page-66-11"></span>**[RS\_BRF\_01680]** AUTOSAR communication shall

<span id="page-66-7"></span>**[RS\_BRF\_01712]** AUTOSAR communication shall

<span id="page-66-4"></span>**[RS\_BRF\_01716]** AUTOSAR communication shall

<span id="page-66-3"></span>**[RS\_BRF\_01776]** AUTOSAR communication shall

by CAN FD

**Requirement Description Satisfied by**

provide standardized interfaces

wake-up of ECUs and buses

<span id="page-66-5"></span>**[RS\_BRF\_01317]** AUTOSAR shall support SOME/IP [\[SRS\\_Eth\\_00124\]](#page-35-0)

system diagnostic functionality

support distribution and synchronization of a Global Time across different networks

support a state management of buses

support mechanism to keep a bus awake, and to be kept awake by a bus

support the adaptable speed offered

support to aggregate multiple PDUs

5

67 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

to one PDU dynamically

support Ethernet

of these.

[\[SRS\\_Eth\\_00120\]](#page-54-1) [\[SRS\\_Eth\\_00121\]](#page-55-1) [\[SRS\\_Eth\\_00122\]](#page-54-2) [\[SRS\\_Eth\\_00123\]](#page-56-0) [\[SRS\\_Eth\\_00125\]](#page-57-0) [\[SRS\\_Eth\\_00126\]](#page-57-1) [\[SRS\\_Eth\\_00127\]](#page-45-1) [\[SRS\\_Eth\\_00128\]](#page-57-2) [\[SRS\\_Eth\\_00129\]](#page-14-1) [\[SRS\\_Eth\\_00131\]](#page-36-4) [\[SRS\\_Eth\\_00132\]](#page-41-1) [\[SRS\\_Eth\\_00146\]](#page-45-2) [\[SRS\\_Eth\\_00147\]](#page-46-0) [\[SRS\\_Eth\\_00148\]](#page-46-1) [\[SRS\\_Eth\\_00149\]](#page-52-0) [\[SRS\\_Eth\\_00150\]](#page-53-1) [\[SRS\\_Eth\\_00167\]](#page-48-0) [\[SRS\\_Eth\\_00168\]](#page-48-1) [\[SRS\\_Eth\\_00169\]](#page-42-0) [\[SRS\\_Eth\\_00170\]](#page-43-0) [\[SRS\\_Eth\\_00171\]](#page-46-2) [\[SRS\\_Eth\\_00172\]](#page-46-3) [\[SRS\\_Eth\\_00173\]](#page-47-0) [\[SRS\\_Eth\\_00174\]](#page-47-1) [\[SRS\\_Eth\\_00175\]](#page-43-1) [\[SRS\\_Eth\\_00176\]](#page-43-2)

[\[SRS\\_Eth\\_00014\]](#page-15-1) [\[SRS\\_Eth\\_00015\]](#page-15-2) [\[SRS\\_Eth\\_00016\]](#page-20-2) [\[SRS\\_Eth\\_00017\]](#page-21-2) [\[SRS\\_Eth\\_00018\]](#page-25-2) [\[SRS\\_Eth\\_00019\]](#page-14-2) [\[SRS\\_Eth\\_00020\]](#page-26-2) [\[SRS\\_Eth\\_00021\]](#page-27-1) [\[SRS\\_Eth\\_00022\]](#page-15-3) [\[SRS\\_Eth\\_00045\]](#page-14-3) [\[SRS\\_Eth\\_00054\]](#page-13-4) [\[SRS\\_Eth\\_00055\]](#page-12-3) [\[SRS\\_Eth\\_00059\]](#page-16-1) [\[SRS\\_Eth\\_00061\]](#page-20-3) [\[SRS\\_Eth\\_00062\]](#page-20-4) [\[SRS\\_Eth\\_00065\]](#page-25-3) [\[SRS\\_Eth\\_00066\]](#page-26-3) [\[SRS\\_Eth\\_00067\]](#page-27-2) [\[SRS\\_Eth\\_00068\]](#page-28-0) [\[SRS\\_Eth\\_00077\]](#page-62-6) [\[SRS\\_Eth\\_00085\]](#page-11-4) [\[SRS\\_Eth\\_00088\]](#page-26-1) [\[SRS\\_Eth\\_00089\]](#page-16-2) [\[SRS\\_Eth\\_00090\]](#page-17-0) [\[SRS\\_Eth\\_00091\]](#page-17-1) [\[SRS\\_Eth\\_00092\]](#page-18-0) [\[SRS\\_Eth\\_00093\]](#page-18-1) [\[SRS\\_Eth\\_00094\]](#page-18-2) [\[SRS\\_Eth\\_00095\]](#page-19-0) [\[SRS\\_Eth\\_00096\]](#page-19-1) [\[SRS\\_Eth\\_00097\]](#page-19-2) [\[SRS\\_Eth\\_00098\]](#page-21-3) [\[SRS\\_Eth\\_00099\]](#page-21-4) [\[SRS\\_Eth\\_00100\]](#page-22-1) [\[SRS\\_Eth\\_00101\]](#page-27-3) [\[SRS\\_Eth\\_00102\]](#page-28-1) [\[SRS\\_Eth\\_00103\]](#page-13-3) [\[SRS\\_Eth\\_00109\]](#page-22-2) [\[SRS\\_Eth\\_00110\]](#page-17-2) [\[SRS\\_Eth\\_00111\]](#page-11-5) [\[SRS\\_Eth\\_00112\]](#page-12-4) [\[SRS\\_Eth\\_00113\]](#page-17-3)

[\[SRS\\_Eth\\_00115\]](#page-15-4)

[\[SRS\\_Eth\\_00117\]](#page-49-3)

[\[SRS\\_Eth\\_00141\]](#page-25-4)

[\[SRS\\_Eth\\_00180\]](#page-56-2)

[\[SRS\\_Eth\\_00133\]](#page-22-3)

[\[SRS\\_Eth\\_00161\]](#page-60-2) [\[SRS\\_Eth\\_00162\]](#page-60-3) [\[SRS\\_Eth\\_00163\]](#page-60-4) [\[SRS\\_Eth\\_00164\]](#page-61-0) [\[SRS\\_Eth\\_00165\]](#page-61-1) [\[SRS\\_Eth\\_00166\]](#page-61-2)

[\[SRS\\_Eth\\_00139\]](#page-24-1) [\[SRS\\_Eth\\_00140\]](#page-24-2)

[\[SRS\\_Eth\\_00140\]](#page-24-2) [\[SRS\\_Eth\\_00141\]](#page-25-4)

[\[SRS\\_Eth\\_00142\]](#page-29-1) [\[SRS\\_Eth\\_00143\]](#page-29-2) [\[SRS\\_Eth\\_00144\]](#page-29-3) [\[SRS\\_Eth\\_00145\]](#page-30-3)

[\[SRS\\_Eth\\_00114\]](#page-55-2) [\[SRS\\_Eth\\_00177\]](#page-48-2) [\[SRS\\_Eth\\_00178\]](#page-55-0) [\[SRS\\_Eth\\_00179\]](#page-56-1)

4

4

**Requirement Description Satisfied by**

support the IP protocol stack

abstraction shall provide access to communication bus controllers

access to ECU data and services

Communication Protocols

software standards and consolidate de-facto standards for basic software

<span id="page-67-1"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[SRS\\_Eth\\_00133\]](#page-22-3) [\[SRS\\_Eth\\_00138\]](#page-24-0)

<span id="page-67-3"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[SRS\\_Eth\\_00138\]](#page-24-0) [\[SRS\\_Eth\\_00139\]](#page-24-1)

5

68 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

<span id="page-67-0"></span>**[RS\_BRF\_01784]** AUTOSAR communication shall

<span id="page-67-6"></span>**[RS\_BRF\_01920]** AUTOSAR microcontroller

<span id="page-67-4"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-67-5"></span>**[RS\_Main\_00286]** Time Sensitive Communication Support

<span id="page-67-2"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-67-7"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

[\[SRS\\_Eth\\_00108\]](#page-50-2) [\[SRS\\_Eth\\_00142\]](#page-29-1) [\[SRS\\_Eth\\_00143\]](#page-29-2) [\[SRS\\_Eth\\_00144\]](#page-29-3) [\[SRS\\_Eth\\_00145\]](#page-30-3) [\[SRS\\_Eth\\_00151\]](#page-50-3) [\[SRS\\_Eth\\_00152\]](#page-51-0) [\[SRS\\_Eth\\_00153\]](#page-51-1) [\[SRS\\_Eth\\_00154\]](#page-52-1) [\[SRS\\_Eth\\_00155\]](#page-52-2) [\[SRS\\_Eth\\_00156\]](#page-41-2) [\[SRS\\_Eth\\_00157\]](#page-42-1) [\[SRS\\_Eth\\_00158\]](#page-58-2) [\[SRS\\_Eth\\_00159\]](#page-58-3)

[\[SRS\\_Eth\\_00140\]](#page-24-2) [\[SRS\\_Eth\\_00141\]](#page-25-4)

[\[SRS\\_Eth\\_00133\]](#page-22-3) [\[SRS\\_Eth\\_00134\]](#page-23-0) [\[SRS\\_Eth\\_00135\]](#page-23-1) [\[SRS\\_Eth\\_00136\]](#page-23-2) [\[SRS\\_Eth\\_00137\]](#page-24-3) [\[SRS\\_Eth\\_00138\]](#page-24-0) [\[SRS\\_Eth\\_00139\]](#page-24-1) [\[SRS\\_Eth\\_00140\]](#page-24-2)

[\[SRS\\_Eth\\_00141\]](#page-25-4)

4

**Table 5.1: RequirementsTracing**

69 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

**Requirement Description Satisfied by**

automotive communication standards

communication with off-board entities

<span id="page-68-1"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[SRS\\_Eth\\_00138\]](#page-24-0) [\[SRS\\_Eth\\_00139\]](#page-24-1)

<span id="page-68-2"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-68-0"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

<span id="page-69-0"></span>**6 References**

<span id="page-69-2"></span>[2] Glossary

<span id="page-69-1"></span>[1] Standardization Template

<https://www.iso.org>

(IPv6) Specification

Headers

<span id="page-69-12"></span>[12] Internet Protocol

AUTOSAR\_FO\_TR\_Glossary

<span id="page-69-5"></span>[5] Internet Control Message Protocol <https://rfc-editor.org/rfc/rfc792.txt>

<https://rfc-editor.org/rfc/rfc793.txt>

<https://rfc-editor.org/rfc/rfc1122.txt>

<https://rfc-editor.org/rfc/rfc4443.txt>

<https://rfc-editor.org/rfc/rfc2474.txt>

<https://rfc-editor.org/rfc/rfc6437.txt>

<https://rfc-editor.org/rfc/rfc791.txt>

<https://rfc-editor.org/rfc/rfc826.txt>

<https://rfc-editor.org/rfc/rfc3927.txt>

<https://rfc-editor.org/rfc/rfc2460.txt>

<span id="page-69-14"></span>[14] Dynamic Configuration of IPv4 Link-Local Addresses

<span id="page-69-15"></span>[15] Internet Protocol, Version 6 (IPv6) Specification

<span id="page-69-16"></span>[16] Deprecation of Type 0 Routing Headers in IPv6

<span id="page-69-9"></span>[9] IEEE Standard 802.1AS-2011

<span id="page-69-11"></span>[11] IPv6 Flow Label Specification

<span id="page-69-6"></span>[6] Transmission Control Protocol

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-69-7"></span>[7] Requirements for Internet Hosts - Communication Layers

(POSIX(R)) Base Specifications, Issue 7

<span id="page-69-3"></span>[3] Standard for Information Technology–Portable Operating System Interface

<span id="page-69-4"></span>[4] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Release 2019-12)

<span id="page-69-8"></span>[8] Internet Control Message Protocol (ICMPv6) for the Internet Protocol Version 6

<span id="page-69-10"></span>[10] Definition of the Differentiated Services Field (DS Field) in the IPv4 and IPv6

<span id="page-69-13"></span>[13] An Ethernet Address Resolution Protocol:Or Converting Network Protocol Addresses to 48.bit Ethernet Address for Transmission on Ethernet Hardware

70 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

<https://rfc-editor.org/rfc/rfc5095.txt>

<span id="page-70-1"></span>[18] Neighbor Discovery for IP version 6 (IPv6) <https://rfc-editor.org/rfc/rfc4861.txt>

<https://rfc-editor.org/rfc/rfc5942.txt>

<https://rfc-editor.org/rfc/rfc4429.txt>

<https://rfc-editor.org/rfc/rfc2464.txt>

<https://rfc-editor.org/rfc/rfc6724.txt>

<span id="page-70-7"></span>[24] Handling of Overlapping IPv6 Fragments <https://rfc-editor.org/rfc/rfc5722.txt>

<span id="page-70-8"></span>[25] IPv6 Stateless Address Autoconfiguration <https://rfc-editor.org/rfc/rfc4862.txt>

<https://rfc-editor.org/rfc/rfc5681.txt>

<https://rfc-editor.org/rfc/rfc6582.txt>

<https://rfc-editor.org/rfc/rfc896.txt>

<https://rfc-editor.org/rfc/rfc5246.txt>

<https://rfc-editor.org/rfc/rfc4492.txt>

<https://rfc-editor.org/rfc/rfc4279.txt>

<https://rfc-editor.org/rfc/rfc768.txt>

<span id="page-70-16"></span>[33] Dynamic Host Configuration Protocol <https://rfc-editor.org/rfc/rfc2131.txt>

<span id="page-70-15"></span>[32] User Datagram Protocol

<span id="page-70-11"></span>[28] Congestion Control in IP/TCP Internetworks

<span id="page-70-9"></span>[26] TCP Congestion Control

(TLS)

<span id="page-70-4"></span>[21] IP Version 6 Addressing Architecture <https://rfc-editor.org/rfc/rfc4291.txt>

<span id="page-70-3"></span>[20] Optimistic Duplicate Address Detection (DAD) for IPv6

<span id="page-70-5"></span>[22] Transmission of IPv6 Packets over Ethernet Networks

<span id="page-70-6"></span>[23] Default Address Selection for Internet Protocol Version 6 (IPv6)

<span id="page-70-10"></span>[27] The NewReno Modification to TCP's Fast Recovery Algorithm

<span id="page-70-12"></span>[29] The Transport Layer Security (TLS) Protocol Version 1.2

<span id="page-70-14"></span>[31] Pre-Shared Key Ciphersuites for Transport Layer Security (TLS)

<span id="page-70-13"></span>[30] Elliptic Curve Cryptography (ECC) Cipher Suites for Transport Layer Security

71 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

<span id="page-70-2"></span>[19] IPv6 Subnet Model:The Relationship between Links and Subnet Prefixes

<span id="page-70-0"></span>[17] Path MTU Discovery for IP version 6 <https://rfc-editor.org/rfc/rfc1981.txt>

<span id="page-71-0"></span>[34] DHCP Options and BOOTP Vendor Extensions

<span id="page-71-2"></span>[36] Dynamic Host Configuration Protocol for IPv6 (DHCPv6)

<span id="page-71-6"></span><span id="page-71-5"></span>[39] RFC 4301, Security Architecture for the Internet Protocol

<span id="page-71-9"></span>[42] RFC 7296, Internet Key Exchange Protocol Version 2 (IKEv2)

services on Internet Protocol implementation (UDSonIP)

<span id="page-71-11"></span>[45] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<http://www.opensig.org/Automotive-Ethernet-Specifications/>

Frame Replication and Elimination for Reliability

<span id="page-71-8"></span>[41] RFC 4303, IP Encapsulating Security Payload (ESP)

<span id="page-71-1"></span>[35] The Dynamic Host Configuration Protocol (DHCP) Client Fully Qualified Domain

<span id="page-71-3"></span>[37] The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified

<span id="page-71-4"></span>[38] DNS Configuration options for Dynamic Host Configuration Protocol for IPv6

[43] Road vehicles – Unified diagnostic services (UDS) – Part 5:Unified diagnostic

<span id="page-71-10"></span>[44] CiA 611-1 version 1.0.0 (DSP) - CAN XL higher layer functions - Part 1:Definition

[47] OPEN TC14 - Interoperability and Compliance Tests for 10BASE-T1S PHYs

<span id="page-71-14"></span>[48] IEEE 802.1Q-2022 - IEEE Standard for Local and Metropolitan Area Network -

<span id="page-71-15"></span>[49] IEEE 802.1CB-2017 - IEEE Standard for Local and Metropolitan Area Network -

72 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

<https://rfc-editor.org/rfc/rfc2132.txt>

<https://rfc-editor.org/rfc/rfc4702.txt>

<https://rfc-editor.org/rfc/rfc3315.txt>

<https://rfc-editor.org/rfc/rfc3646.txt>

<span id="page-71-7"></span>[40] RFC 4302, IP Authentication Header

<https://www.iso.org>

of service data unit types <http://www.can-cia.org>

<span id="page-71-13"></span><span id="page-71-12"></span>[46] IEEE Standard 802.1AS-2020

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

<https://ieeexplore.ieee.org/>

<span id="page-71-16"></span>[50] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

Domain Name (FQDN) Option <https://rfc-editor.org/rfc/rfc4704.txt>

Name (FQDN) Option

(DHCPv6)

<span id="page-72-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R23-11**

<span id="page-72-2"></span>**A.1.1 Added Requirements in R23-11**

[\[SRS\\_Eth\\_00161\]](#page-60-2) Service Provider Check [\[SRS\\_Eth\\_00162\]](#page-60-3) Event Subscriber Check [\[SRS\\_Eth\\_00163\]](#page-60-4) Method Call Request Check [\[SRS\\_Eth\\_00164\]](#page-61-0) ACL Policy Configuration

[\[SRS\\_Eth\\_00166\]](#page-61-2) Security Alerts Raising

[\[SRS\\_Eth\\_00167\]](#page-48-0) PTP Physical Clock Adjustment

[\[SRS\\_Eth\\_00168\]](#page-48-1) Pulse Per Second Signal Configuration

[\[SRS\\_Eth\\_00171\]](#page-46-2) Ethernet Driver ingress and egress queues

[\[SRS\\_Eth\\_00174\]](#page-47-1) Ethernet Driver ingress queue handling

generation

[\[SRS\\_Eth\\_00178\]](#page-55-0) Ethernet Switch Stream Identification

[\[SRS\\_Eth\\_00172\]](#page-46-3) Ethernet Driver hardware supported data transfer

[\[SRS\\_Eth\\_00177\]](#page-48-2) Ethernet Driver Transmission Selection Algorithm

[\[SRS\\_Eth\\_00179\]](#page-56-1) Ethernet Switch Transmission Selection Algorithm [\[SRS\\_Eth\\_00180\]](#page-56-2) Ethernet Switch port scheduling of egress queues

[\[SRS\\_Eth\\_00169\]](#page-42-0) Ethernet Interface upper layer PDU based communication [\[SRS\\_Eth\\_00170\]](#page-43-0) Ethernet Interface scheduling a subset of ingress queues

[\[SRS\\_Eth\\_00173\]](#page-47-0) Ethernet Driver transmission requests with direct data provision

[\[SRS\\_Eth\\_00175\]](#page-43-1) The Ethernet Interface shall support access to PTP Physical Clocks

**Table A.1: Added Requirements in R23-11**

73 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

The Ethernet Interface shall support control of pulse per second signal

**Number Heading**

[\[SRS\\_Eth\\_00165\]](#page-61-1) ACL Update

[\[SRS\\_Eth\\_00176\]](#page-43-2)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-72-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-73-0"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-73-1"></span>**A.1.3 Deleted Requirements in R23-11**

**AUTOSAR Release R22-11**

interface

[\[SRS\\_Eth\\_00134\]](#page-23-0) Configuration of ciphersuites for TLS connections

[\[SRS\\_Eth\\_00136\]](#page-23-2) The size of a TLS fragment length shall be configurable

[\[SRS\\_Eth\\_00137\]](#page-24-3) PSK Identity to PSK mapping shall be possible using custom software.

**Table A.4: Changed Requirements in R22-11**

74 of 74 Document ID 419: AUTOSAR\_CP\_SRS\_Ethernet

configurable

<span id="page-73-3"></span>**A.2.1 Added Requirements in R22-11**

<span id="page-73-4"></span>**A.2.2 Changed Requirements in R22-11**

<span id="page-73-5"></span>**A.2.3 Deleted Requirements in R22-11**

**Number Heading**

**Number Heading**

[\[SRS\\_Eth\\_00160\]](#page-41-0)

[\[SRS\\_Eth\\_00135\]](#page-23-1)

none

[\[SRS\\_Eth\\_00114\]](#page-55-2) Ethernet Switch Filtering and Policing [\[SRS\\_Eth\\_00121\]](#page-55-1) Configuration of forwarding rules

**Table A.2: Changed Requirements in R23-11**

<span id="page-73-2"></span>**A.2 Traceable item history of this document according to**

**Table A.3: Added Requirements in R22-11**

The Ethernet Interface shall support the CAN XL driver as lower layer

The number of TLS connections that can be opened in parallel shall be

**Number Heading**

none