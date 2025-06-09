Introduction of 10BASE-T1S

data line (DRAFT)

Introduction of Ipsec

Final to published

Editorial changes

requirements

Editorial changes

Editorial changes

communication

Support for Switch

(CDD)

Auto-Configuration

Support for Global Time

Introduction of Ethernet Wake on

Changed Document Status from

 Introduction of Transport Layer Security - TLS (DRAFT)

Improvements of switch related

Introduction of IPv6 for in-vehicle

Synchronization over Ethernet

TcpIp generic upper layer support

Control/Configuration, Semi-Static

 Introduction of testing and diagnostics features

(DRAFT)

Support in AUTOSAR

1 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**Document Change History**

**Document Title** Requirements on Ethernet

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 419

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

 Added support for ISO 13400-2 Updated Document Traceability

 Introduced IPv6 Protocol, VLAN Added support for SWS\_Service

 Added support for SWS\_TCPIP Added support for SWS\_DoIP

New traceability mechanism

Editorial changes

Editorial changes

Initial Release

Discovery

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

3 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

5.12.1 [SWS TCP/IP Protocol Stack................................................................55](#page-54-1) 5.12.2 [SWS Socket Adaptor \(SoAd\)...............................................................55](#page-54-2) 5.12.3 SWS Ethernet Interface (EthIf) [............................................................55](#page-54-3) 5.12.4 [SWS Ethernet Driver \(Eth\)...................................................................56](#page-55-0) 5.12.5 [SWS Ethernet Transceiver Driver \(EthTrcv\)](#page-55-1) .......................................56 5.12.6 [SWS Ethernet State Manager \(EthSM\)...............................................57](#page-56-0) 5.12.7 [SWS UDP Network Management \(UdpNm\)........................................57](#page-56-1)

6 [References...........................................................................................................58](#page-57-0)

6.1 Deliverables of AUTOSAR [...........................................................................58](#page-57-1) 6.2 Related standards and norms [......................................................................58](#page-57-2) 6.2.1 [IETF Requests For Comments \(RFCs\)...................................................58](#page-57-3)

5 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

This document is intended to list the general requirements resulting from concept UID

These will need to be implemented by the following software specifications:

<span id="page-5-0"></span>**1 Scope of Document**

 416 Socket Adaptor (SoAd) 417 Ethernet Interface (EthIf) 418 Diagnostics over IP (DoIP) 430 Ethernert Driver (Eth)

 616 Service Discovery (Sd) 617 Tcp/Ip Stack (TcpIp)

387 TCP/IP CommStack Extensions (TCP/IP).

 414 UDP Network Management (UdpNm) 415 Ethernet State Manager (EthSM)

431 Ethernet Transciever Driver (EthTrcv)

656 Ethernet Switch Driver (EthSwt)

6 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

<span id="page-6-0"></span>**2 Conventions to be used**

document are to be interpreted as:

of the specification.

specification.

Internet Engineering Task Force IETF).

specification due to legal issues.

choosing a different course.

feature the option provides.)

behavior described with this label.

the specification due to legal constraints.

specified in [7].

7 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-7-0"></span>**2.1 Acronyms and abbreviations**

DET Default Error Tracer

DoIP Diagnostics over IP

IP Internet Protocol

*Description:*

DHCP Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMP Internet Control Message Protocol

IETF Internet Engineering Task Force

SoAd AUTOSAR Socket Adaptor Module TCP Transmission Control Protocol

UdpNm AUTOSAR UDP Network Management Module

IPv4 Internet Protocol for Version 4 IPv6 Internet Protocol for Version 6 MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol

TLS Transport Layer Security UDP User Datagram Protocol

XCP eXtended Calibration Protocol

DHCPv4 Dynamic Host Configuration Protocol for Internet Protocol Version 4 DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol Version 6

ICMPv4 Internet Control Message Protocol for Internet Protocol Version 4 ICMPv6 Internet Control Message Protocol for Internet Protocol Version 6

TCP/IP A family of communication protocols used in computer networks

ARP Address Resolution Protocol COTS Commercial Of The Shelf DAD Duplicate Address Detection DEM Diagnostic Event Manager

HTTP HyperText Transfer Protocol

*Abbreviation /* 

*Acronym:*

8 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-8-0"></span>**3 Functional Overview**

and others.

<span id="page-8-1"></span>**3.1 TCP/IP Protocol Stack (TCPIP)**

<span id="page-8-2"></span>above represent the application at layer 7.

**3.2 SWS Socket Adaptor (SoAd)**

**3.3 SWS Diagnostics over IP (DoIP)**

**3.4 SWS Ethernet Interface (EthIf)**

The TCP/IP protocol stack (TCP/IP stack) is intended to handle layers 2 through 4 of the ISO/OSI layer model. This includes, but is not limited to protocols like IPv4, IPv6, DHCPv4, DHCPv6, ARP, NDP, TCP, UDP, ICMPv4, ICMPv6, TLS

In Terms of this model the SoAd and therefore the whole AUTOSAR COM stack

The SoAd is an adaptor layer, not only matching the AUTOSAR APIs to standard

The Ethernet Interface provides standardized interfaces to provide the communication with the Ethernet bus system of an ECU. The APIs are independent from the specific Ethernet Controllers and Transceivers and their access through the responsible Driver layer. The Ethernet Interface is conceptually able to access one or more Ethernet Drivers and Ethernet Transceiver Drivers via one uniform interface.

<span id="page-8-3"></span>socket APIs [\[9\],](#page-57-4) but also mapping PDU IDs to socket connections.

<span id="page-8-4"></span>The DoIP part of the SoAd implements the functionality required by [\[10\].](#page-57-5)

9 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

The Ethernet Driver offers uniform interfaces for the Ethernet Interface. The Ethernet

The Ethernet Transceiver Driver offers uniform interfaces for the Ethernet Interface. The Ethernet Transceiver Driver hides hardware specific details of the used Ethernet

Ethernet is a switched network and switches need to be integrated into AUTOSAR-

Ethernet Switch Driver provides an interface for managing and controlling a switch

The Ethernet State Manager offers uniform interfaces for the Communication

Manager (ComM). The Ethernet State Manager hides network specific details.

ECUs. These ECUs need to have the capability to configure Ethernet switches.

<span id="page-9-1"></span>Driver hides hardware specific details of the used Ethernet controller.

**3.6 SWS Ethernet Transceiver Driver (EthTrcv)**

**3.7 SWS Ethernet Switch Driver (EthSwt)**

**3.8 SWS Ethernet State Manager (EthSM)**

<span id="page-9-0"></span>**3.5 SWS Ethernet Driver (Eth)**

<span id="page-9-2"></span>transceiver.

<span id="page-9-3"></span>and its ports.

10 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-10-0"></span>**3.9 SWS UDP Network Management (UdpNm)**

**3.10SWS Service Discovery (Sd)**

<span id="page-10-1"></span>specific details.

The UDP Network Management offers uniform interfaces for the Network Management Interface (NmIf). The UDP Network Management hides network

Service Discovery serves primarily to determine the operational status of a service. A service may be comprised of any combination of SW-Cs and/or BSWs in an ECU. The BswM is used to aggregate the SW-Cs and BSWs status and trigger Sd when the required combination is available. Secondly Sd can also be used as a registration protocol for publish/subscribe communication paterns. In both cases Sd can transport addressing information in addition to the registration and avaialability information.

11 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

SRS\_Eth\_00053, SRS\_Eth\_00058, SRS\_Eth\_00103

SRS\_Eth\_00106, SRS\_Eth\_00107, SRS\_Eth\_00108,

SRS\_Eth\_00024, SRS\_Eth\_00026, SRS\_Eth\_00027, SRS\_Eth\_00028, SRS\_Eth\_00047, SRS\_Eth\_00080,

SRS\_Eth\_00001, SRS\_Eth\_00002, SRS\_Eth\_00004, SRS\_Eth\_00005, SRS\_Eth\_00006, SRS\_Eth\_00008, SRS\_Eth\_00009, SRS\_Eth\_00011, SRS\_Eth\_00012, SRS\_Eth\_00013, SRS\_Eth\_00029, SRS\_Eth\_00030, SRS\_Eth\_00031, SRS\_Eth\_00032, SRS\_Eth\_00033, SRS\_Eth\_00034, SRS\_Eth\_00035, SRS\_Eth\_00036, SRS\_Eth\_00037, SRS\_Eth\_00038, SRS\_Eth\_00039, SRS\_Eth\_00040, SRS\_Eth\_00041, SRS\_Eth\_00042, SRS\_Eth\_00043, SRS\_Eth\_00048, SRS\_Eth\_00049, SRS\_Eth\_00050, SRS\_Eth\_00051, SRS\_Eth\_00069, SRS\_Eth\_00070, SRS\_Eth\_00071, SRS\_Eth\_00072, SRS\_Eth\_00073, SRS\_Eth\_00074, SRS\_Eth\_00078, SRS\_Eth\_00087, SRS\_Eth\_00088, SRS\_Eth\_00105, SRS\_Eth\_00106, SRS\_Eth\_00107, SRS\_Eth\_00108, SRS\_Eth\_00114, SRS\_Eth\_00116, SRS\_Eth\_00117, SRS\_Eth\_00118, SRS\_Eth\_00119, SRS\_Eth\_00120, SRS\_Eth\_00121, SRS\_Eth\_00122, SRS\_Eth\_00123, SRS\_Eth\_00125, SRS\_Eth\_00126, SRS\_Eth\_00127, SRS\_Eth\_00128, SRS\_Eth\_00129, SRS\_Eth\_00131, SRS\_Eth\_00132, SRS\_Eth\_00146, SRS\_Eth\_00147, SRS\_Eth\_00148, SRS\_Eth\_00149, SRS\_Eth\_00150

SRS\_Eth\_00149, SRS\_Eth\_00150

SRS\_Eth\_00081, SRS\_Eth\_00104

SRS\_Eth\_00041, SRS\_Eth\_00043

SRS\_Eth\_00037, SRS\_Eth\_00042

SRS\_Eth\_00124

SRS\_Eth\_00056

SRS\_Eth\_00125

SRS\_Eth\_00116

<span id="page-11-0"></span>**4 Requirements Tracing**

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

RS\_BRF\_01104 AUTOSAR shall support

RS\_BRF\_01317 AUTOSAR shall support SOME/IP

RS\_BRF\_01440 AUTOSAR services shall

RS\_BRF\_01656 AUTOSAR communication

RS\_BRF\_01660 AUTOSAR communication

RS\_BRF\_01664 AUTOSAR communication

RS\_BRF\_01680 AUTOSAR communication

RS\_BRF\_01716 AUTOSAR communication

dynamically

RS\_BRF\_01776 AUTOSAR communication

functionality

shall support XCP

different networks

ECUs and buses

shall provide standardized

sleep and wake-up of

support system diagnostic

shall support distribution and synchronization of a Global Time across

shall support a state management of buses

shall support mechanism to keep a bus awake, and to be kept awake by a bus

shall support to aggregate multiple PDUs to one PDU

shall support Ethernet

**Requirement Description Satisfied by**

12 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

SRS\_Eth\_00115

SRS\_Eth\_00117

SRS\_Eth\_00145

SRS\_Eth\_00158, SRS\_Eth\_00159

SRS\_Eth\_00014, SRS\_Eth\_00015, SRS\_Eth\_00016, SRS\_Eth\_00017, SRS\_Eth\_00018, SRS\_Eth\_00019, SRS\_Eth\_00020, SRS\_Eth\_00021, SRS\_Eth\_00022, SRS\_Eth\_00045, SRS\_Eth\_00054, SRS\_Eth\_00055, SRS\_Eth\_00059, SRS\_Eth\_00061, SRS\_Eth\_00062, SRS\_Eth\_00065, SRS\_Eth\_00066, SRS\_Eth\_00067, SRS\_Eth\_00068, SRS\_Eth\_00077, SRS\_Eth\_00085, SRS\_Eth\_00088, SRS\_Eth\_00089, SRS\_Eth\_00090, SRS\_Eth\_00091, SRS\_Eth\_00092, SRS\_Eth\_00093, SRS\_Eth\_00094, SRS\_Eth\_00095, SRS\_Eth\_00096, SRS\_Eth\_00097, SRS\_Eth\_00098, SRS\_Eth\_00099, SRS\_Eth\_00100, SRS\_Eth\_00101, SRS\_Eth\_00102, SRS\_Eth\_00103, SRS\_Eth\_00109, SRS\_Eth\_00110, SRS\_Eth\_00111, SRS\_Eth\_00112, SRS\_Eth\_00113,

SRS\_Eth\_00142, SRS\_Eth\_00143, SRS\_Eth\_00144,

SRS\_Eth\_00108, SRS\_Eth\_00142, SRS\_Eth\_00143, SRS\_Eth\_00144, SRS\_Eth\_00145, SRS\_Eth\_00151, SRS\_Eth\_00152, SRS\_Eth\_00153, SRS\_Eth\_00154, SRS\_Eth\_00155, SRS\_Eth\_00156, SRS\_Eth\_00157,

RS\_BRF\_01784 AUTOSAR communication

RS\_BRF\_01920 AUTOSAR microcontroller

RS\_Main\_00280 AUTOSAR shall support

RS\_Main\_00430 AUTOSAR shall support

bus controllers

protocol stack

shall support the IP

abstraction shall provide access to communication

standardized automotive communication protocols

established automotive communication standards

13 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-13-0"></span>**5 Requirements Specification**

**[SRS\_Eth\_00053] SWS shall specify configuration**

of the functionality.

environments.

*Description:* The SWS documents shall include a configuration section to allow adaption

*Rationale:* The functionality needs to be adapted to different use-cases and

*Description:* The Ethernet-related BSW modules of the AUTOSAR communication stack

*Rationale:* ECUs can by configured for dynamic address assignment (e.g. DHCP) hence it is possible that ECUs change their addresses

**[SRS\_Eth\_00111] Robustness against unexpected communication patterns**

*Description:* The Ethernet-related BSW modules shall provide configuration options to

*Rationale:* This allows to define data policies and to drop all unexpected traffic, thereby

communication and the vulnerability to malicious attacks.

shall be able to handle the change of logical addresses of remote nodes.

restrict the processing of frames or PDUs that don't fulfill certain expected

reducing the processing overhead. This also limits the impact of faulty

**[SRS\_Eth\_00085] Robustness aganist the change of logical addresses**

<span id="page-13-1"></span>**5.1 General Requirements**

<span id="page-13-2"></span>**5.1.1 Configuration**

*Type:* New

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* New

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* Robustness

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01784)

properties.

⌋(RS\_BRF\_01784)

*Use Case:* DoIP, V2G, SD

⌋(RS\_BRF\_01056)

<span id="page-13-3"></span>**5.1.2 Operation**

⌈

⌈

⌈

14 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

information from the used protocols and report them to the Default Error

management messages. This interface shall mimic the API of interfaces in

**[SRS\_Eth\_00112] Ethernet-related BSW modules shall report relevant runtime** 

*Description:* The Ethernet-related BSW modules shall collect relevant runtime error

*Description:* The SoAd shall offer an interface API for UDP NM to send network

*Description:* The SoAd module shall offer a data path to the AUTOSAR XCP module.

*Rationale:* Exchange XCP frames between master and client

**[SRS\_Eth\_00058] SoAd shall support generic upper layers**

*Rationale:* This allows error handling and monitoring of erroneous behavior.

*Supporting Material:* [\[21\]](#page-58-0) IETF RFC 792; [\[15\]](#page-57-6) RFC 793; [\[17\]](#page-58-1) RFC 1122; [\[33\]](#page-58-2) RFC 4443

**errors from the used protocols**

*Use Case:* Error handling and monitoring

**[SRS\_Eth\_00055] SoAd shall support UDP NM**

Autosar.

**[SRS\_Eth\_00056] SoAd shall support XCP**

*Use Case:* Calibration and Measurement

Tracer module.

*Type:* Valid

*Dependencies:* --

<span id="page-14-0"></span>**5.1.3 AUTOSAR Interfaces**

*Type:* New

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01656)

*Supporting Material:* ASAM XCP

⌋(RS\_BRF\_01784)

⌋(RS\_BRF\_01784)

⌈

⌈

⌈

⌈

15 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

receive PDUs via socket connections, to control socket connections and to provide notification of socket connection and IP address assignment state

and receive data, to control sockets and to provide notification of sockets

the TCP/IP stack shall be determined by the configuration of the Socket

*Description:* The SoAd shall offer an interface API for a generic upper layer to send and

*Description:* The TcpIp shall offer a socket-based API for a generic upper layer to send

and IP address assignment state changes. *Rationale:* Simplifies adding of custom tesing module for TCP/IP protocol testing allowing a more flexible testing than only using SoAd.

*Use Case:* TCP/IP Protocol Testing during development and later phases

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01784, RS\_BRF\_01056)

<span id="page-15-0"></span>**5.2 Functional Requirement**

<span id="page-15-1"></span>**5.2.1 SWS TCP/IP Protocol Stack** 

**shall be implemented**

**[SRS\_Eth\_00054] TCPIP minimum functionality**

Adaptor.

**TCP/IP General Requirements**

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01784)

⌋(RS\_BRF\_01056)

⌈

⌈

⌈

changes. *Rationale:* Simplifies adding of additional upper layers

**[SRS\_Eth\_00103] TcpIp shall support generic upper layers**

*Use Case:* DoIP, V2G, DNS-SD

16 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00019] TCP and UDP related requirement specified in IETF RFC 1122** 

*Description:* If DoIP is not implemented, the minimum requirements on the functionality of

*Description:* TCP and UDP related requirements specified in IETF RFC 1122 shall be

**[SRS\_Eth\_00129] The TCPIP shall support access to measurement counter** 

*Description:* The TCPIP shall provide an optional API to access measurement counter

*Description:* The TCP/IP stack shall implement a mechanism to automatically configure

*Rationale:* This is necessary when no static IP-addresses are assigned to still allow for plug and play configuration of the TCP/IP stack.

*Description:* The TCP/IP stack shall implement a mechanism to assign labels and/or

*Rationale:* This allows network components like routers to differentiate the traffic based on this information and treat it appropriately.

service classes to the outbound traffic.

values, like for example the number of dropped datagrams

implement in the TCP/IP stack

*Type:* Valid

*Use Case:* IETF RFC 768, IETF RFC 793

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 1122

*Use Case:* Interface for diagnostics

**[SRS\_Eth\_00045] TCPIP automatic IP address assignment**

an IP addresses..

**[SRS\_Eth\_00115] TCPIP shall allow to categorize outbound IP traffic**

*Use Case:* Improved traffic forwarding algorithms, monitoring

*Supporting Material:* [\[39\]](#page-58-3) IETF RFC 2474, [\[40\]](#page-58-4) IETF RFC 6437

*Rationale:* --

*Dependencies:* --

**values**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

<span id="page-16-0"></span>**5.2.2 TCP/IP Internet Protocol**

*Type:* Valid

*Use Case:* --

⌋( RS\_BRF\_01784)

*Supporting Material:* [\[10\]](#page-57-5)

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01784)

*Dependencies:* [SRS\_Eth\_00002]

⌋(RS\_BRF\_01776)

⌋( RS\_BRF\_01784)

⌈

⌈

⌈

17 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-17-0"></span>**5.2.3 TCP/IP Sub Module: IPv4**

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 791;

*Dependencies:* [SRS\_Eth\_00014] *Supporting Material:* [\[10\];](#page-57-5) IETF RFC 826

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 3927

<span id="page-17-1"></span>**5.2.4 TCP/IP Sub Module: IPv6**

*Type:* Valid

*Type:* Valid

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01784)

*Rationale:* -- *Use Case:* --

⌋( RS\_BRF\_01784)

*Rationale:* -- *Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01784)

⌈

⌈

⌈

⌈

**[SRS\_Eth\_00014] IPv4 shall be implemented according to IETF RFC 791**

stack as stated in IETF RFC 791

**[SRS\_Eth\_00015] ARP shall be implemented according to IETF RFC 826**

*Description:* The Internet Protocol (IPv4) shall at least be implemented in the TCP/IP

*Description:* For DoIP the Address Resolution Protocol (ARP) shall at least be

**[SRS\_Eth\_00022] The dynamic configuration of IPv4 link-local addresses as** 

*Description:* For DoIP the dynamic configuration of IPv4 link-local addresses as specified

in IETF RFC 3927 shall be implemented in the TCP/IP stack

**specified in IETF RFC 3927 shall be implemented**

implemented in the TCP/IP stack as stated in IETF RFC 826

18 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00059] IPv6 shall be implemented according to IETF RFC 2460**

Limitation: the Authentication and Encapsulating Security Payload extension headers and other IPsec functionalities may not be supported. The handling

Limitation: The TcpIp shall limit the IETF RFC 2460 to support only the reception of IPv6 fragment header and forbid the transmission. IETF RFC 2460 section 5. Packet Size Issue discourage the use of IP Fragmentation and therefore it can be covered by IETF RFC #1981 Path MTU Discovery for

Extension: The Deprecation of Type 0 Routing Headers in IPv6 shall be

*Description:* Internet Protocol Version 6 (IPv6) shall at least be implemented in the TCP/IP stack as stated in IETF RFC 2460.

implemented as stated in IETF RFC 5095

of IPsec headers shall be tolerated

IP version 6).

*Use Case:* In-vehicle communication and diagnostics

**implemented according to IETF RFC 5095**

*Use Case:* In-vehicle communication and diagnostics

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 2460; IETF RFC 5095; IETF RFC 1981

as stated in IETF RFC 5095

**[SRS\_Eth\_00089] The Deprecation of Type 0 Routing Headers shall be** 

*Description:* The Deprecation of Type 0 Routing Headers in IPv6 shall be implemented

**[SRS\_Eth\_00090] The Neighbor Discovery Protocol shall be implemented** 

*Description:* The Neighbour Discovery Protocol shall be implemented in the TCP/IP stack

according to the host specification of IETF RFC 4861 unless stated

*Type:* Valid

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01784)

*Dependencies:* IETF RFC 2460 *Supporting Material:* [\[10\];](#page-57-5) IETF RFC 5095

**according to IETF RFC 4861**

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 4861

otherwise. *Rationale:* IETF RFC 4861 replaces the IETF RFC 2461 *Use Case:* In-vehicle communication and diagnostics

**considered according to IETF RFC 5942**

*Rationale:* --

⌋(RS\_BRF\_01784)

⌋( RS\_BRF\_01784)

⌈

⌈

⌈

19 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00110] The Relationship between Links and Subnet Prefixes shall be** 

use the definition of the relationship between links and subnet prefixes as

provide support for manual configuration of Prefix List entries as described in

*Description:* The Neighbour Discovery Protocol implemented in the TCP/IP stack shall

*Description:* The Neighbour Discovery Protocol implemented in the TCP/IP stack shall

**[SRS\_Eth\_00091] The Optimistic Duplicate Address Detection (DAD) for IPv6** 

*Description:* The Optimistic Duplicate Address Detection (DAD) for IPv6 shall at least be

**[SRS\_Eth\_00092] The IPv6 Addressing Architecture shall be implemented** 

implemented in the TCP/IP stack as stated in IETF RFC 4429.

**shall be implemented according to IETF RFC 4429**

stated in IETF RFC 5942.

**[SRS\_Eth\_00113] The Neighbour Discovery Protocol shall provide a** 

**configuration possibility for Prefix List entries**

IETF RFC 5942.

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

*Rationale:* IETF RFC 5942 updates IETF RFC 4861 *Use Case:* In-vehicle communication and diagnostics

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Dependencies:* IETF RFC 4861 *Supporting Material:* [\[10\];](#page-57-5) IETF RFC 4429

**according to IETF RFC 4291**

*Rationale:* --

⌋(RS\_BRF\_01784)

⌋(RS\_BRF\_01784)

⌋(RS\_BRF\_01784)

⌈

⌈

⌈

*Supporting Material:* [\[38\]](#page-58-5) IETF RFC 5942;

*Supporting Material:* [\[38\]](#page-58-5) IETF RFC 5942;

20 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

Limitation: Section 2.8 A Node's Required Addresses shall be limited to the

*Description:* The IPv6 Addressing Architecture shall at least be implemented in the TCP/IP stack as stated in IETF RFC 4291.

**[SRS\_Eth\_00093] The Transmission of IPv6 Packets shall be implemented** 

*Description:* The Transmission of IPv6 Packets over Ethernet Networks shall at least be

**[SRS\_Eth\_00094] The Default Address Selection for IPv6 shall be implemented** 

*Description:* The Default Address Selection for IPv6 shall at least be implemented in the TCP/IP stack as stated in IETF RFC 6724.

**[SRS\_Eth\_00095] The Handling of Overlapping IPv6 Fragments shall be** 

Limitation: Only Section 5. Source Address Selection shall be supported

implemented in the TCP/IP stack as stated in IETF RFC 2464.

node requirements for host only.

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

**implemented according to IETF RFC 5722**

*Type:* Valid

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* --

⌋(RS\_BRF\_01784)

⌋(RS\_BRF\_01784)

⌋(RS\_BRF\_01784)

⌈

⌈

⌈

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 4291

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 2464

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 6724

**according to IETF RFC 6724**

**according to IETF RFC 2464**

21 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The Handling of Overlapping IPv6 Fragments shall at least be implemented in the TCP/IP stack as stated in IETF RFC 5722.

*Rationale:* For security reason, the overlapping of IP Fragments is explicitly forbidden

**[SRS\_Eth\_00096] The Stateless Address Autoconfiguration for IPv6 shall be** 

*Description:* The Stateless Address Autoconfiguration for IPv6 shall at least be

**[SRS\_Eth\_00097] The Path MTU Discovery for IPv6 shall be implemented** 

*Description:* The Path MTU Discovery for IPv6 shall at least be implemented in the TCP/IP stack as stated in IETF RFC 1981. *Rationale:* If a packet exceeds the configured MTU size, the packet shall be discarded.

Limitation: Only section 4. Node Behavior, first paragraph shall be

implemented in the TCP/IP stack as stated in IETF RFC 4862. Limitation: Only the sections 5.1. Node Configuration Variables, 5.3. Creation of Link-Local Addresses, 5.4. Duplicate Address Detection, 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency

*Type:* Valid

⌋(RS\_BRF\_01784)

*Type:* Valid

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01784)

<span id="page-21-0"></span>**5.2.5 TCP/IP ICMP**

⌋(RS\_BRF\_01784)

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 4862

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 1981

**according to IETF RFC 1981**

⌈

⌈

⌈

*Dependencies:* IETF RFC 2460 *Supporting Material:* [\[10\];](#page-57-5) IETF RFC 5722

supported.

*Use Case:* In-vehicle communication and diagnostics

**implemented according to IETF RFC 4862**

shall be supported.

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

(transmission and reception).

22 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00061]An API shall be available to generate any ICMP message**

*Type:* Valid

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01784)

**ICMP message type**

<span id="page-22-0"></span>**5.2.1 TCP/IP Sub Module: ICMPv4**

*Dependencies:* [SRS\_Eth\_00014] *Supporting Material:* [\[10\];](#page-57-5) IETF RFC 792

<span id="page-22-1"></span>**5.2.2 TCP/IP Sub Module: ICMPv6**

*Supporting Material:* IETF RFC 4443

*Type:* Valid

*Rationale:* --

*Dependencies:* --

⌋(RS\_BRF\_01784)

*Type:* Valid

type

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01784)

⌈

⌈

⌈

*Rationale:*

⌋(RS\_BRF\_01784)

*Description:* An API Shall be available to generate any ICMP message

**[SRS\_Eth\_00062]A call-back function shall be configurable for any received** 

**[SRS\_Eth\_00016] ICMPv4 shall be implemented according to IETF RFC 792**

*Description:* For the Internet Control Message Protocol (ICMP) shall at least be

implemented in the TCP/IP stack as stated in IETF RFC 792

*Description:* A call-back function shall be configurable for any received ICMP message

23 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00098] ICMPv6 shall be implemented according to IETF RFC 4443**

*Description:* Internet Control Message Protocol (ICMPv6) for IPv6 shall at least be

implemented in the TCP/IP stack as stated in IETF RFC 4443

**[SRS\_Eth\_00017] TCP shall be implemented according to IETF RFC 793**

**[SRS\_Eth\_00099] Congestion Control strategies shall be implemented** 

*Description:* The Congestion control strategies shall at least be implemented in the TCP/IP stack as stated in IETF RFC 5681.

**[SRS\_Eth\_00100] The NewReno Modification shall be implemented according** 

*Description:* The NewReno Modification to TCP's Fast Recovery Algorithm shall at least

of IETF RFC 5681 is enabled.

*Use Case:* In-vehicle communication and diagnostics

be implemented in the TCP/IP stack as stated in IETF RFC 6582.

Limitation: The modification shall only be used if the Fast Recovery strategy

Retransmit and Fast Recovery shall be implemented.

Limitation: The strategies Slow-Start, Congestion Avoidance, Fast

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

*Description:* The Transmission Control Protocol (TCP) shall at least be implemented in the TCP/IP stack as stated in IETF RFC 793

<span id="page-23-0"></span>**5.2.3 TCP/IP TCP**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* --

⌋(RS\_BRF\_01784)

⌋( RS\_BRF\_01784)

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 793

**according to IETF RFC 5681**

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 5681

**to IETF RFC 6582**

*Dependencies:* IETF RFC 5681 *Supporting Material:* [\[10\];](#page-57-5) IETF RFC 6582

*Type:* Valid

*Rationale:* --

⌋(RS\_BRF\_01784)

**896**

⌈

⌈

⌈

⌈

*Rationale:*

24 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00109] TCP shall support the Nagle algorithm according to IETF RFC** 

*Description:* The "Congestion Control in IP/TCP Internetworks" aka Nagle algorithm shall

*Description:* It shall be configurable if a TCP socket uses TLS. The configuration also implies if the

*Use Case:* A tester that communicates over a specific port number shall be forced to use TLS.

⌋(*Uptrace*: *Link to RS\_Main:* RS\_Main\_01008, RS\_Main\_00190, RS\_Main\_00420)

*Description:* To limit the amount of crypto jobs that are necessary for TLS, AUTOSAR shall support

*Rationale:* Only those ciphersuites shall be offered for or by a dedicated TLS connection that are needed. This reduces the required resources within the ECU.

*Use Case:* The TLS server and client offer a number of ciphersuites so that the server depicts

**[SRS\_Eth\_00133] TCP sockets shall be assigned to TLS connections**

connection for this socket is for a TLS server or client.

**[SRS\_Eth\_00134] Configuration of ciphersuites for TLS connections**

the pre-configuration of a sub-set of ciphersuites.

**[SRS\_Eth\_00135] The number of TLS connections that can be opened in** 

*Use Case:* In-vehicle communication and diagnostics

be implemented in the TCP/IP stack as stated in IETF RFC 896.

*Type:* Valid

*Rationale:* --

*Dependencies:* --

⌋(RS\_BRF\_01784)

<span id="page-24-0"></span>**5.2.4 TCP/IP TLS**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

*Supporting Material:*

*Supporting Material:* [\[18\]](#page-58-6) IETF RFC 896;

*Rationale:* Dedicated sockets shall use TLS.

one for best practice.

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00161)*

**parallel shall be configurable**

--

--

25 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* An ECU may support more than one secure port for TLS communication. To

*Rationale:* Minimize resource consumption. Not all possible communication links are used at the

*Use Case:* Support of several TLS connections in parallel, e.g. external and internal diagnostic

*Description:* Data transmission over TCP/TLS is done on block basis. According to IETF, the

**[SRS\_Eth\_00137] PSK Identity to PSK mapping shall be possible using custom** 

*Description:* When using TLS with PSK, for the mapping on server side from PSK identity to stored

**[SRS\_Eth\_00136] The size of a TLS fragment length shall be configurable**

but meet the requirements of the communication partner.

amount of TLS connections shall be configurable.

determine the number of TLS connections that can be active at the same time, the

maximum size of such a block is 16kB. The size of such a block shall be configurable

key, custom OEM software shall be usable. Additional configurations for mapping PSK

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*RS\_Main\_00260)*

*Supporting Material:*

*Dependencies:* --

same time.

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00161)*

*Rationale:* Minimize resource consumption.

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00161)*

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00161)*

Identity to key can be provided. *Rationale:* Offer custom ways of handling PSK identities.

**IETF RFC 5246 for version 1.2 or higher**

tester

--

--

**software.**

--

*Rationale:* Support an IETF standard.

[\[41\]](#page-58-7) IETF RFC 5246

*Type:* Valid

26 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00190, RS\_Main\_00510, RS\_Main\_01008,* 

**[SRS\_Eth\_00138] TLS shall support at least basic requirements as defined in** 

*Description:* AUTOSAR shall support the standardized protocol for transport layer security for at

least version 1.2. Subsets are possible as long as security aspects are not violated.

**[SRS\_Eth\_00139] TLS shall support elliptic curve cryptography as defined in** 

*Description:* AUTOSAR shall support elliptic curve cryptography for transport layer security.

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00190, RS\_Main\_00510, RS\_Main\_01008,* 

**[SRS\_Eth\_00140] TLS for diagnostic communication (DoIP) shall support at** 

*Description:* The DoIP specification ISO13400-2 defines a list of ciphersuites. If a TLS connection

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00190, RS\_Main\_00510, RS\_Main\_01008,* 

**[SRS\_Eth\_00141] TLS shall support the use of pre-shared keys as defined in** 

*Description:* AUTOSAR shall support the standardized protocol for transport layer security using

⌋(*Uptrace*: *Link to RS\_Main: RS\_Main\_00190, RS\_Main\_00510, RS\_Main\_01008,* 

pre-shared keys. Subsets are possible as long as security aspects are not violated.

is used for diagnostic communication over TLS, at least one of the defined

**least one ciphersuite as defined in ISO13400-2.**

ciphersuites shall be supported.

**IETF RFC 4492**

*Rationale:* Support TLS with elliptic curve support.

[\[42\]](#page-59-0) IETF RFC 4492

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*RS\_Main\_00260)*

*Type:* Valid

*Use Case:* --

*RS\_Main\_00260)*

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*RS\_Main\_00260)*

<span id="page-26-0"></span>**5.2.5 TCP/IP UDP**

*Supporting Material:*

⌈

*Supporting Material:*

*Rationale:* Support ISO 13400-2

--

**IETF RFC 4279**

*Rationale:* Support an IETF standard.

[\[43\]](#page-59-1) IETF RFC 4279

*Dependencies:* ISO13400-2

*Supporting Material:*

27 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00018] UDP shall be implemented according to IETF RFC 768**

*Description:* The User Datagram Protocol (UDP) shall at least be implemented in the

TCP/IP stack as stated in IETF RFC 768

*Description:* An API shall be available to fill any DHCPv4 and DHCPv6 options field

**[SRS\_Eth\_00066]An API shall be available to read any received DHCP field**

*Description:* An API shall be available to read any received DHCPv4 and DHCPv6

*Description:* IP-addresses can be assigned depending on the port a DHCP request has

*Rationale:* DHCP server functionality is a standard feature in IP-networks and shall be

assign defined IP addresses on a port basis. *Use Case:* ECU without a predefined IP address can get an IP address assigned via

supported. In automotive networks a modification is necessary that allows to

**[SRS\_Eth\_00065]An API shall be available to fill DHCP field**

options field

*Type:* Valid

*Supporting Material:* [\[10\],](#page-57-5) IETF RFC 768

*Rationale:* -- *Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01784)

<span id="page-27-0"></span>**5.2.6 TCP/IP DHCP**

*Type:* Valid

*Type:* Valid

**[SRS\_Eth\_00088] DHCP Server**

*Name:* DHCP Server

*Functional Limits:* -- *Error Handling:* -- *Dependencies:* -- *Conflicts:* -- *Supporting Material:* --

⌋(*RS\_BRF\_01776, RS\_BRF\_01784*)

*Short Description:* Assignment of IP-addresses

been received.

DHCP.

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01784)

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01784)

⌈

⌈

⌈

28 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00020] DHCPv4 shall be implemented according to IETF RFC 2131**

**[SRS\_Eth\_00021] The DHCPv4 host name option shall be implemented**

stack as stated in IETF RFC 2132

*Description:* The Dynamic Host Configuration Protocol (DHCP) shall at least be

*Description:* The DHCPv4 host name option shall at least be implemented in the TCP/IP

**[SRS\_Eth\_00101] DHCPv4 shall be implemented according to IETF RFC 4702**

*Description:* The Fully Qualified Domain Name Option for Dynamic Host Configuration

Protocol for IPv4 shall at least be implemented in the TCP/IP stack as stated in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4

(DHCPv4) Client Fully Qualified Domain Name (FQDN) Option).

implemented in the TCP/IP stack as stated in IETF RFC 2131

<span id="page-28-0"></span>**5.2.7 TCP/IP Sub-Module: DHCPv4**

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 2131

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 2132

*Supporting Material:* [\[10\];](#page-57-5) IETF RFC 4702

<span id="page-28-1"></span>**5.2.8 TCP/IP Sub-Module: DHCPv6**

**according to IETF RFC 3315**

**according to IETF RFC 2132**

*Dependencies:* [SRS\_Eth\_00047]; SRS\_Eth\_00020

*Type:* Valid

*Type:* Valid

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Dependencies:*

⌋(RS\_BRF\_01784)

*Rationale:* -- *Use Case:* --

⌋( RS\_BRF\_01784)

*Rationale:* -- *Use Case:* --

*Dependencies:*

⌋( RS\_BRF\_01784)

⌈

⌈

⌈

⌈

29 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00067] The IPv6 stack shall implement DHCPv6 as a DHCPv6 client** 

least be implemented in the TCP/IP stack as stated in IETF RFC 3315 as

Limitation: The following sections shall not be implemented according to

• Section 22.5. Identity Association for Temporary Addresses

Qualified Domain Name (FQDN) Option shall at least be implemented in the

• Section 12. Management of Temporary Addresses • Section 21. Authentication of DHCP Messages

*Description:* The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) shall at

• Section 22.11. Authentication Option • Section 22.14. Rapid Commit Option

**[SRS\_Eth\_00102] The Client Fully Qualified Domain Name (FQDN) Option for** 

TCP/IP stack as stated in IETF RFC 4704.

*Description:* The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully

*Description:* The DNS Configuration Options for Dynamic Host Configuration Protocol for IPv6 shall be supported by IETF RFC 3646.

Limitation: Only the client behavior shall be supported

**IPv6 shall be implemented according to IETF RFC 4704**

**[SRS\_Eth\_00068] The DNS configuration options for DHCPv6 shall be** 

a DHCPv6 client.

Option

*Use Case:* In-vehicle communication and diagnostics

*Use Case:* In-vehicle communication and diagnostics

the "only Client" Use Case: • Relay Agent Behavior • Server Behavior

*Type:* Valid

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Rationale:* --

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01784)

<span id="page-29-0"></span>**5.2.9 TCP/IP IPsec**

⌋(RS\_BRF\_01784)

*Dependencies:* IETF RFC 3315 *Supporting Material:* IETF RFC 4704

**supported by IETF RFC 3646**

*Supporting Material:* IETF RFC 3646; IETF RFC 3315

**implemented according to IETF RFC 4301**

⌋( RS\_BRF\_01784)

⌈

⌈

*Supporting Material:* IETF RFC 3315

30 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00142] The Security Architecture for the Internet Protocol shall be** 

*Description:* The Security Architecture for the Internet Protocol shall be

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They

**[SRS\_Eth\_00143] The IP Authentication Header (AH) shall be implemented** 

*Description:* The IP Authentication Header (AH) shall be implemented in

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They

not be implemented

**[SRS\_Eth\_00144] IP Encapsulating Security Payload (ESP) shall be** 

*Description:* The IP Encapsulating Security Payload (ESP) shall be

**implemented according to IETF RFC 4303**

4303.

AUTOSAR *Use Case:* In-vehicle secure communication

*Supporting Material:* [\[46\]](#page-59-4) IETF RFC 4303

⌋(RS\_Main\_00280, RS\_Main\_00430)

AUTOSAR *Use Case:* In-vehicle secure communication

*Supporting Material:* [\[45\]](#page-59-3) IETF RFC 4302

⌋(RS\_Main\_00280, RS\_Main\_00430)

the TCP/IP stack as stated in IETF RFC 4302.

implemented in the TCP/IP stack as stated in IETF RFC

not be implemented, e.g. section 5.1.2, 7.1, 7.2

Limitation: Any sections related to tunnel mode, may or may

use these protocols; therefore, they need to be available inside

Limitation: Section 3.1.2, related to tunnel mode, may or may

use these protocols; therefore, they need to be available inside

implemented in the TCP/IP stack as stated in IETF RFC

Limitation: Any section related to tunnel mode, may or may

use these protocols; therefore, they need to be available inside

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* DRAFT

*Dependencies:* --

4301.

AUTOSAR *Use Case:* In-vehicle secure communication

*Supporting Material:* [\[44\]](#page-59-2) IETF RFC 4301

**according to IETF RFC 4302**

⌋(RS\_Main\_00280, RS\_Main\_00430)

31 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

not be implemented, e.g. section 3.1.2 *Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They

**[SRS\_Eth\_00145] The Internet Key Exchange (IKEv2) Protocol shall be** 

*Description:* The Security Architecture for the Internet Protocol shall be

*Rationale:* Ethernet is mostly used to connect to other AUTOSAR bus nodes. They

*Rationale:* An ECU might be connected to multiple IP networks for different use-cases

**[SRS\_Eth\_00002] The IP addresses as well as the method of acquisition shall** 

*Description:* The IP addresses as well as the method of acquisition shall be a

implemented in the TCP/IP stack as stated in IETF RFC

Limitation: Support is limited to scenario 1.1.2 'Endpoint-to-

use these protocols; therefore, they need to be available inside

**implemented according to IETF RFC 7296**

Endpoint Transport'

**[SRS\_Eth\_00004] The SoAd shall support a local multi-homed host**

*Description:* The SoAd shall support a local multi-homed host.

configurable item.

7296.

AUTOSAR *Use Case:* In-vehicle secure communication

*Supporting Material:* [\[47\]](#page-59-5) IETF RFC 7296

⌋(RS\_Main\_00280, RS\_Main\_00430)

<span id="page-31-0"></span>**5.3 SWS Socket Adaptor (SoAd)**

**be a configurable item.**

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Type:* Valid

**connections**

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

32 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00001] The initialisation the SoAd shall be able to establish all TCP** 

*Description:* The initialisation the SoAd shall be able to establish all TCP connections as

**[SRS\_Eth\_00009] Upon Shutdown the Socket Adaptor shall close all open TCP** 

*Description:* Upon Shutdown the Socket Adaptor shall close all open TCP connections.

**[SRS\_Eth\_00008] The Socket Adaptor shall immediately try to re-establish any** 

*Description:* The Socket Adaptor shall immediately try to re-establish any TCP connection

if it is lost. 'never give up' strategy

**predictable by analyzing the configuration information**

described in the configuration.

**[SRS\_Eth\_00005] Both UDP or TCP shall be usable**

*Description:* Both UDP or TCP shall be usable.

*Type:* Valid

*Type:* Valid

**connections**

*Type:* Valid

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

**TCP connection if it is lost**

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

⌈

⌈

⌈

⌈

33 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00011] The resources required for the socket connections shall be** 

*Description:* The resources required for the socket connections shall be predictable by

analyzing the configuration information.

**[SRS\_Eth\_00012] An API shall be offered where buffer memory is required**

*Description:* The Socket Adaptor, TcpIp,EthIf and Eth shall offer an API where buffer

*Description:* The Socket Adaptor, TcpIp, EthIf and Eth shall offer an API where the

**[SRS\_Eth\_00006] The Socket Adaptor shall be able to transfer data using TCP/IP without the introduction of additional protocol overhead**

*Description:* The Socket Adaptor shall be able to transfer data using TCP/IP without the introduction of additional protocol overhead. *Rationale:* The protocol overhead introduced by Ethernet and TCP/IP is so large, that additional overhead is considered harmful.

PDUs via Ethernet is optimized (i.e. reduced to a minimum)

memory for transmission and reception of AUTOSAR PDUs via Ethernet is

number of copy operations for transmission and reception of AUTOSAR

*Type:* Valid

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01776)

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

*Use Case:* AUTOSAR API

required

*Supporting Material:* AUTOSAR API will be able to satisfy this requirement!

**[SRS\_Eth\_00013] An API shall be offered for reduced copy operation**

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

⌈

⌈

⌈

⌈

34 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00048] SoAd shall implement a mechanism to bi-directionally route PDUs between an AUTOSAR connector and the TCP/IP stack**

*Description:* SoAd shall implement a mechanism to bi-directionally route PDUs between an AUTOSAR connector and the TCP/IP stack.

**[SRS\_Eth\_00049] SoAd shall implement an API towards higher layers, which is** 

*Description:* SoAd shall implement an API towards higher layers, which is equivalent to

*Rationale:* Higher layers shall not be aware of the underlining communication stack.

**[SRS\_Eth\_00050] SoAd shall implement an API towards higher layers, which is** 

*Description:* SoAd shall implement an API towards higher layers, which is equivalent to

*Rationale:* Higher layers shall not be aware of the underlining communication stack.

**[SRS\_Eth\_00051] The Socket Adaptor shall specify and be able to use a call-**

*Description* The Socket Adaptor shall specify and be able to use a call-back interface

*Rationale* the SoAd shall specify and be able to make use of a call-back interface,

*Use Case* Instead of a commercial of the shelf TCP/IP stack an optimized automotive TCP/IP stack shall be usable.

the API provided by transport layer modules like FrTP and CanTP.

that reduces the number of required copy actions to and from the TCP/IP stack (optimized parameter) and reduces the latency (call-back functions).

the API provided by interface modules like FrIf, CanIf and LinIf.

**equivalent to the API provided by interface modules**

**equivalent to the API provided by transport layer**

**back interface towards the TCP/IP stack**

towards the TCP/IP stack.

*Rationale:* This is necessary to allow communication

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* ⌋( RS\_BRF\_01776)

⌋( RS\_BRF\_01776)

⌋( RS\_BRF\_01776)

⌋( RS\_BRF\_01776)

⌈

⌈

⌈

⌈

35 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00069]The Socket Adaptor shall implement a mechanism to share multiple PDUs from/to the same or different upper modules**

be shared among multiple PDUs from/to the same or different upper layer

transmitted to more than one receiver using the same or a different socket connection and by which a received PDU shall be forwarded to more than one upper layer PDU using the same or a different socket connection to the same or a different upper layer module. (i.e. fan out to lower and upper layer,

*Description:* The SoAd shall implement a mechanism by which a socket connection can

**[SRS\_Eth\_00070]The Socket Adaptor shall implement a mechanism to transmit** 

*Description:* The SoAd shall implement a mechanism by which a PDU shall be

*Use Case:* Transmission of multiple COM-PDUs to the same remote node.

fan in from mulitple connections)

**[SRS\_Eth\_00116] The Socket Adaptor shall implement a mechanism to transmit multiple PDUs within the same UDP datagram**

*Description:* The SoAd shall implement a mechanism by which it shall be possible to transmit multiple PDUs within the same UDP datagram.

**[SRS\_Eth\_00071]The Socket Adaptor shall implement a mechanism to activate** 

**or deactivate an upper layer using a routing group**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01776, RS\_BRF\_01716)

*Rationale:* Improved bandwidth utilization *Use Case:* Efficient data transmission

⌋( RS\_BRF\_01776)

⌋( RS\_BRF\_01776)

⌈

⌈

⌈

modules. *Rationale:* Minimize resource consumption

**PDUs to more than one receiver** 

36 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

activated or deactivated by an upper layer during runtime. A routing group consist of a number of PDUs from the same or different socket connections which shall be blocked (i.e. not routed to or from the upper layer). A PDU

one single receive PDU for receptions as well as to one single transmit PDU for transmissions. Upon reception of such a PDU, the SoAd shall be able to provide additional information regarding the remote node to the upper layer. Upon transmission the SoAd shall be able to select one of the multiple possible targets based on additional information provided by the upper layer.

requested it, without explicit configuration of all possible data paths.

*Description:* The SoAd shall implement a mechanism by which a routing group can be

may only be part of a single routing group.

**[SRS\_Eth\_00124] The SoAd shall implement mechanisms to share the same** 

**PDU pair for the reception from and transmission to multiple remote** 

*Description:* The SoAd shall support configurations that relate multiple remote nodes to

*Rationale:* This allows to deliver the response data to the same remote node that

**[SRS\_Eth\_00131] The SoAd shall support access to measurement counter** 

*Description:* The SoAd shall provide an optional API to access measurement counter values, like for example the number of dropped PDUs

*Use Case:* Blocking of undesired notifications from a Publish/Subscribe Server

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

**nodes**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**values**

*Type:* Valid

*Use Case:* Interface for diagnostics

<span id="page-36-0"></span>**5.4 SWS Diagnostics over IP (DoIP)**

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01776)

⌋(RS\_BRF\_01317)

⌈

⌈

⌈

*Rationale:* Blocking of undesired messages

*Use Case:* Scalability of Client/Server Communication

37 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00047] DoIP shall be able to access the DHCP host name option.**

*Description:* The value used in the DHCP host name option shall be accessable and

*Description:* DoIP shall implement a mechanism to bi-directionally route DoIP messages between the vehicle networks and TCP sockets.

changeable by DoIP.

**[SRS\_Eth\_00024] DoIP messages shall be bi-directionally routed**

*Rationale:* This is necessary to allow DoIP communication

**[SRS\_Eth\_00025] Valid DoIP messages shall be recognized**

*Description:* DoIP shall provide a mechanism to recognize valid DoIP Messages

*Description:* DoIP shall provide a mechanism to identify a vehicle respective its DoIP

*Rationale:* This is necessary to determine the IP addresses of the DoIP entity

*Rationale:* This is necessary to ensure correct DoIP communication

**[SRS\_Eth\_00026] DoIP Vehicle Identification shall be provided**

**[SRS\_Eth\_00027] DoIP diagnostic message shall have a format**

messages *Rationale:* This is necessary to allow DoIP

entity in a network

*Type:* Valid

*Dependencies:* [SRS\_Eth\_00021]

*Rationale:* -- *Use Case:* --

*Supporting Material:* [\[10\]](#page-57-5)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

*Type:* Valid

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

⌋( RS\_BRF\_01440)

⌋( RS\_BRF\_01440)

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

⌋( RS\_BRF\_01440)

⌋( RS\_BRF\_01440)

⌋( RS\_BRF\_01440)

⌈

⌈

⌈

38 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* DoIP shall implement a message format to allow the routing of diagnostic

**[SRS\_Eth\_00028] Multiple DoIP sockets shall be allowed on a single port**

communication is disturbed

*Rationale:* This is necessary for the efficient use of socket communication

*Description:* DoIP shall implement a mechanism to allow the use and assignment of

**[SRS\_Eth\_00080] DoIP shall implement a mechanism to retrieve diagnostic** 

*Description:* DoIP shall implement a mechanism to retrieve the diagnostic power

**[SRS\_Eth\_00081]DoIP shall be able to dynamically maintain connection to** 

different testers as described in ISO 134000-2:2012

**[SRS\_Eth\_00082]DoIP shall implement a mechanism to retrieve Entity Status**

*Description:* DoIP shall implement a mechanism to retrieve the entity status

diagnostic capability information

*Description:* DoIP shall be able to dynamically maintain the connection to

diagnostic capability information.

*Rationale:* This is necessary to allow DoIP

*Rationale:* This is necessary to allow DoIP

*Rationale:* This is necessary to allow DoIP

multiple sockets on a single port, while ensuring that no active

mode of a DoIP Entity via a diagnostic power mode request as described in ISO 134000-2:2012. The service is needed to provide the tester with the

information of a DoIP Entity via an Entity status request as described in ISO 134000-2:2012. The service is needed to provide the tester with the

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

**power mode**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

**different testers**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

⌋( RS\_BRF\_01440)

⌋( RS\_BRF\_01440)

⌋( RS\_BRF\_01440)

⌋( RS\_BRF\_01440)

39 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00083]DoIP shall implement a mechanism to check if diagnostic** 

*Description:* DoIP shall implement a mechanism to check if the connected testers

shall be according to 13400-2:2012.

**[SRS\_Eth\_00084]DoIP shall implement routing activation mechanism**

*Description:* DoIP shall implement a mechanism to allow the selective activation

**[SRS\_Eth\_00104] DoIP shall support USDT and UUDT messages according to** 

*Description:* DoIP module shall support both the interface-API (for UUDT) and the transport layer API towards the PduR for USDT. *Rationale:* DoIP shall be able to route both USDT (Unacknowledged segmented data

transfer) and UUDT (Unacknowledged unsegmented data transfer)

activation mechanisms described in ISO 13400-2:2012

are still available to allow an efficient management of connections for

diagnostics from the DoIP entity point of view. The alive check mechanism

of diagnostics on all supported socket connections with the Routing

**testers are alive**

*Rationale:* This is necessary to allow DoIP

*Rationale:* This is necessary to allow DoIP

messages. *Use Case:* Routing of USDT and UUDT messages

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* [\[10\]](#page-57-5)

**ISO 14229-5**

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01440)

*Supporting Material:* ISO 14229

<span id="page-39-0"></span>**5.5 SWS Ethernet Interface (EthIf)**

**for interrupt or polling.**

⌋( RS\_BRF\_01440)

⌈

⌈

⌋( RS\_BRF\_01440)

40 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00031] The Ethernet Interface shall be pre-compile time configurable** 

mode. In interrupt mode received frames shall be reported from the driver.

In polling mode the main function shall check for received frames.

*Description:* The Ethernet Interface shall provide configuration for interrupt and polling

*Use Case* For low latency interrupt mode is crucial. On systems with high system load the polling mode reduces the system load

**[SRS\_Eth\_00032] The Ethernet Interface shall provide hardware configuration** 

*Description:* The Ethernet Interface shall provide hardware independent configuration

*Use Case* Exchanging the used Ethernet controller and transceiver shall be

**[SRS\_Eth\_00033] The Ethernet Interface shall provide indication for link state** 

*Description:* The Ethernet Interface shall provide indication for link state change of

*Use Case* Disconnection of the cable results in invalid IP address. Thus a valid IP

*Description:* The Ethernet Interface shall support VLAN tagging of Ethernet frames

according to IEEE 802.1Q, i.e. add/remove VLAN tag at transmission/reception of Ethernet frames. A VLAN shall appear as a separate EthIf controller to the upper layer. The VLAN identifier shall be specified via EthIf configuration; the VLAN priority shall be specified by the upper layer as part of the transmission request and ignored at reception.

assignment cycle has to be started.

**[SRS\_Eth\_00072]The Ethernet Interface shall provide VLAN support**

*Use Case* Separation of internal and external vehicle communication

transparent and only be reflected by replacing the used driver.

and initialization interface.

connected transceivers.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

⌈

⌈

⌈

**and intitialization.**

*Rationale* Hardware abstraction

*Rationale* Interface and interaction

*Rationale* Separation of logical networks

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

**change.**

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

**counter values**

*Type:* Valid

*Rationale* Interface and interaction

41 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00132] The Ethernet Interface shall support access to measurement** 

*Description:* The Ethernet Interface shall provide an optional API to access measurement

**[SRS\_Eth\_00156] The Ethernet Interface shall provide indication for a received** 

*Description:* OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet

*Use Case:* If an ECU acts as an communication slave on the communication channel, the ECU shall follow the communication requests of its communication master

<span id="page-41-1"></span>**[SRS\_Eth\_00157] The Ethernet Interface shall trigger requested modes for** 

*Use Case:* Wake-up of the Ethernet switched network, due to a PNC request.

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

**Ethernet hardware with wake-up capability even if the requested mode** 

*Description:* The Ethernet Interface shall re-trigger requested modes for Ethernet hardware with wake-up capability even if the requested mode has already been reached *Rationale:* An Ethernet switch network need to trigger wake-up and propagate the wake-up on

the whole network to signal connected ECUs about a communication request

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

configured as a communication slave.

define the sleep and wake-up capability over data line. The EthIf shall forward a received sleep request to EthSM to shut down the communication channel if it's

counter values, like for example the number of dropped frames

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* Interface for diagnostics

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**sleep request.**

*Rationale:* Interface and interaction

**has already been reached.**

⌋(RS\_BRF\_01776)

*Type:* Draft

*Dependencies: Supporting Material:*

⌋ (RS\_Main\_00430)

*Type:* Draft

⌋ (RS\_Main\_00430)

<span id="page-41-0"></span>**5.6 SWS Ethernet Driver (Eth)**

**for interrupt or polling.**

*Dependencies: Supporting Material:*

42 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00035] The Ethernet Driver shall be pre-compile time configurable** 

mode. In interrupt mode received frames shall be reported from the driver.

*Description:* The Ethernet Driver shall provide configuration for interrupt and polling

*Use Case* For low latency interrupt mode is crucial. On systems with high system load the polling mode reduces the system load

**[SRS\_Eth\_00036] The Ethernet Driver shall provide hardware configuration and** 

*Description:* The Ethernet Driver shall provide hardware independent configuration and

*Use Case* Exchanging the used Ethernet controller shall be transparent and only be

**[SRS\_Eth\_00073]The Ethernet Driver shall support to receive MAC broadcast** 

*Description:* The Ethernet driver shall support the configuration of the Ethernet controller to receive MAC broadcast frames.

**[SRS\_Eth\_00074]The Ethernet Driver shall support to receive MAC groupcast** 

*Description:* The Ethernet driver shall support the configuration of the Ethernet controller to receive MAC multicast frames.

reflected by replacing the used driver.

initialization interface.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

⌈

⌈

⌈

⌈

**intitialization.**

*Rationale* Hardware abstraction

*Rationale* Reception of frames by all nodes

*Rationale* Reception of frames by multiple nodes

**[SRS\_Eth\_00105] Support of time stamping in hardware**

*Use Case* Notification messages

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

**frames**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

**frames**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

*Use Case* ARP Request

43 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

stamping of Ethernet frames for time synchronized messages. This implementation has to be compatible as defined in["\[12\],](#page-57-7) ANNEX B.1.2 Time

If this granularity could be ensured less than 100% by the supported hardware an additional software solution within the driver might be needed. However, a 100% software solution, by using resources outside of the

values (such as number of received, transmitted and dropped frames, etc.)

*Description:* The Ethernet driver shall provide an implementation which allows time

Ethernet controller, e.g. own GPT etc., is not recommended.

measurement granularity".

for diagnostic analysis.

*Use Case:* GlobalTimeSynchronization

*Rationale:* Efficient implementation without hidden hardware ressources

**[SRS\_Eth\_00127] The Ethernet Driver shall provide statistic counter values**

**[SRS\_Eth\_00146] The Ethernet Driver shall provide 10BASE-T1S support**

*Description:* The Ethernet Driver shall support 10BASE-T1S compliant hardware

*Use Case* Support of ECUs which are connected via 10BASE-T1S compliant

*Description:* The Ethernet Driver shall provide interfaces to read out statistic counter

*Type:* New

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Dependencies:* --

*Type:* Draft

*Dependencies:* --

⌋(RS\_BRF\_01776)

⌋(RS\_BRF\_01776)

*Rationale* Hardware abstraction

*Supporting Material:* OPEN Alliance TC14

*Rationale* Hardware access

*Supporting Material:* OPEN Alliance TC14

hardware

**[SRS\_Eth\_00147] The Ethernet Driver shall support SPI**

*Description:* The Ethernet Driver shall support SPI interface

⌋(RS\_BRF\_01776)

*Use Case:* Diagnostics

⌋(RS\_BRF\_01776)

⌈

⌈

⌈

44 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Use Case* Support of ECUs which are using 10BASE-T1S compliant hardware

**[SRS\_Eth\_00148] The Ethernet Driver shall support MII**

*Description:* The Ethernet Driver shall support MII interface

<span id="page-44-0"></span>**5.7 SWS Ethernet Transceiver Driver (EthTrcv)**

**configuration and intitialization.**

*Rationale* Hardware abstraction

*Rationale* Interface and interaction

**standardized hardware features**

*Use Case* Support of ECUs which are using 10BASE-T1S compliant hardware

**[SRS\_Eth\_00039] The Ethernet Transceiver Driver shall provide hardware** 

configuration and initialization interface.

*Description:* The Ethernet Transceiver Driver shall provide hardware independent

*Use Case* Exchanging the used Ethernet transceiver shall be transparent and only be reflected by replacing the used driver.

**[SRS\_Eth\_00040] The Ethernet Transceiver Driver shall provide access to the** 

*Description:* The Ethernet Transceiver Driver shall provide access to the link state of

*Use Case* Disconnection of the cable results in invalid IP address. Thus a valid IP

assignment cycle has to be started.

**[SRS\_Eth\_00117] The Ethernet Transceiver Driver shall provide access to** 

connected transceivers.

⌈

⌈

⌈

⌈

*Type:* Draft

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

**link state.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01776)

⌋(RS\_BRF\_01776)

*Rationale* Hardware access

*Supporting Material:* OPEN Alliance TC14

45 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

hardware features such as signal quality measurement and physical layer

*Description:* The Ethernet Transceiver Driver shall provide access to standardized

**[SRS\_Eth\_00106] The Ethernet Transceiver Driver shall switch on/off wake up**

*Description:* The Ethernet Transceiver Driver shall enable and disable wake up

**[SRS\_Eth\_00107] The Ethernet Transceiver Driver shall support access to the** 

*Description:* The Ethernet Transceiver Driver shall provide access to the wake up

*Use Case* Different handling of the wake-up event (e.g. starting/non starting of

**[SRS\_Eth\_00108] The Ethernet Transceiver Driver shall be able to wake-up an** 

*Description:* The Ethernet stack shall be able to wake-up an Ethernet network if

*Supporting Material:* OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

*Rationale* Distinguish between wake-up by bus or other wake-up

supported by hardware. *Rationale* Support the Ethernet PHY's wake-up capabilities *Use Case* Wake up the Ethernet network actively on dataline

2017) ⌋(RS\_BRF\_01104, RS\_BRF\_01776, RS\_Main\_00430)

communication after a wake-up)

reason of connected transceivers if supported by the hardware.

functionality of connected transceivers if supported by the hardware.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

test modes.

**functionality at pre compile time.**

*Use Case* Wake up the ECU by bus

⌋(RS\_BRF\_01104, RS\_BRF\_01776)

**wake up reason.**

⌋(RS\_BRF\_01104, RS\_BRF\_01776)

**Ethernet network.**

*Type:* Draft

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale* Support the transceivers' wake-up capabilities

*Rationale* Hardware abstraction *Use Case* Diagnostics and monitoring

⌋(RS\_BRF\_01776, RS\_BRF\_01920)

46 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00151] The Ethernet Transceiver Driver shall support a controlled** 

*Description:* OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet

*Rationale:* OA TC10 compatible hardware provide sleep handling to put linked communication

*Use Case:* Used to set the Ethernet hardware in a sleep mode after network management has

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

finished the synchronous shut down of the communication.

**[SRS\_Eth\_00152] The Ethernet Transceiver Driver shall be able to react on** 

*Description:* OPEN ALLIANCE (OA) TC10 Sleep/Wake-up specification for Automotive Ethernet

*Use Case:* If an ECU acts as a communication slave on the communication channel, the ECU shall follow the communication requests of its communication master

**[SRS\_Eth\_00153] The Ethernet Transceiver Driver shall be able to configure the Ethernet hardware (PHY) according to the wake-up handling.**

provide a possibility to react on sleep request received from the link partner. *Rationale:* OA TC10 compatible hardware provide sleep handling to put linked communication

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

define the sleep and wake-up capability over data line. Therefore the EthTrcv shall

define the sleep capability over data line. Therefore the EthTrcv shall provide a possibility to trigger a sleep request to shut down the link with a confirmation of the

**link shutdown (sleep request)**

linked communication partner.

partner synchronous in a sleep mode

**sleep request received from the network.**

partner synchronous in a sleep mode

⌈

⌈

⌈

*Type:* Draft

*Dependencies: Supporting Material:*

⌋ (RS\_Main\_00430)

*Type:* Draft

*Dependencies: Supporting Material:*

⌋ (RS\_Main\_00430)

47 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* OPEN ALLIANCE(OA) TC10 Sleep/Wake-up specification for Automotive Ethernet

- Forward a remote received wake-up request - Forward a local received wake-up request - Enable / Disable wake-up request forwarding - Timing constraints regarding local wake-up request *Rationale:* OA TC10 compatible hardware provide wake-up forwarding to ensure a fast propagation of a wake-up request within an Ethernet switched network *Use Case:* An Ethernet switched network has to be configured regarding the wake-up forwarding

to ensure a fast propagation of a wake-up request

request of active communication request

regarding the wake-up handling:

**re-trigger a wake-up request.**

define the sleep and wake-up capability over data line. Therefore the Ethernet Transceiver Driver shall support a possibility to configure the Ethernet hardware

OPEN ALLIANCESleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

**[SRS\_Eth\_00154] The Ethernet Transceiver Driver shall provide a possibility to** 

*Description:* The Ethernet Transceiver Driver shall provide a possibility to re-trigger a wake-up

*Rationale:* An Ethernet switched network need to re-trigger a wake-up request to ensure

*Use Case:* Overcome error scenarios where disturbing pulse inhibit propagation of wake-up on

**[SRS\_Eth\_00155] The Ethernet Transceiver Driver shall provide a possibility to** 

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

reliability and availability of communication requests within an Ethernet switched network. Repeating a wake-up request could overcome error scenarios where the propagation of a wake-up request was inhibited due to disturbing pulse on the data

*Type:* Draft

*Dependencies: Supporting Material:*

⌈

⌈

⌋ (RS\_Main\_00430)

*Type:* Draft

*Dependencies: Supporting Material:*

⌋ (RS\_Main\_00430)

line.

data line

**re-trigger a sleep request.**

48 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* The Ethernet Transceiver Driver shall provide a possibility to re-trigger a sleep

*Rationale:* An ECU which is connected to an Ethernet switched network that uses OA TC10

connected ECU in an Ethernet switched network

request, if the sleep request was not accepted by the Ethernet hardware of the

compliant Ethernet hardware need to re-trigger a sleep request, if the Ethernet hardware of the connected ECU has not confirmed to transit to sleep mode. The ECU which initiated the sleep request, shall repeat the sleep request a configurable amount of time. If the repetitions of the sleep requests were not confirmed by the Ethernet hardware of the connected ECU, the ECU which initiate the sleep request shall shutdown the affected communication channel. This shall avoid to keep an ECU awake if the Ethernet hardware do not confirm a sleep request for some reasons

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

**[SRS\_Eth\_00149] The Ethernet Transceiver Driver shall provide 10BASE-T1S** 

*Description:* The Ethernet Transceiver Driver shall support 10BASE-T1S compliant

*Use Case* Support of ECUs which are connected via 10BASE-T1S compliant

**[SRS\_Eth\_00150] The Ethernet Transceiver Driver shall provide MII interface**

*Use Case* Support of ECUs which are using 10BASE-T1S compliant hardware

*Type:* Draft

*Dependencies: Supporting Material:*

⌈

⌈

⌋ (RS\_Main\_00430)

**support**

*Type:* Draft

*Dependencies:* --

*Type:* Draft

*Dependencies:* --

(error scenario)

*Use Case:* Overcome error scenarios where a sleep request

hardware.

hardware

*Description:* The Ethernet Driver shall support MII interface

(standalone transceiver)

*Rationale* Hardware abstraction

*Supporting Material:* OPEN Alliance TC14 ⌋( RS\_BRF\_01104, RS\_BRF\_01776)

*Rationale* Hardware abstraction

*Supporting Material:* OPEN Alliance TC14 ⌋( RS\_BRF\_01104, RS\_BRF\_01776)

49 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-49-0"></span>**5.8 SWS Ethernet Switch Driver (EthSwt)**

*Use Case* Access to Transceiver Driver

**[SRS\_Eth\_00119] Access to hardware status of ports**

**[SRS\_Eth\_00120] Hardware access via MII and/or SPI**

layer.

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01776)

⌋(RS\_BRF\_01776)

*Use Case* Access to ports

⌋(RS\_BRF\_01776)

**[SRS\_Eth\_00118] Transparent interface to underlying EthTrcv module(s)**

GetBaudRate, GetDuplexMode, etc.)

*Description:* Ethernet Switch Driver shall provide a transparent interface to underlying

*Rationale* Transceiver related interfaces like GetLinkState, GetBaudRate or

*Description:* The Ethernet Switch Driver shall provide the hardware status to the upper

*Rationale* To read for example the link state the Ethernet Switch Driver needs to

*Description:* Ethernet Switch Driver shall provide an interface for managing and

*Rationale* Automotive Ethernet networks can include managed switches with MII

controlling over SPI and/or MII.

*Use Case* Control Switch hardware with MII or SPI interface

**[SRS\_Eth\_00121] Configuration of forwarding rules**

provide interfaces to read the status of the connected port hardware.

and/or SPI interfaces. The Ethernet Switch Driver shall give access to the needed interfaces. For the management, i.e. control and configuration of these switches and their ports, such an interface has to be provided.

EthTrcv module(s) for transceiver related APIs (GetLinkState,

GetDuplexMode shall be accessible without the dedicated knowledge of the underlying hardware architecture of Switches and Transceivers.

50 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

rules like ARL tables, VLAN memberships, priority regenerations and

*Description:* Ethernet Switch Driver shall provide an interface to configure forwarding

*Rationale* Ethernet Switch Driver shall provide an interface to configure forwarding

*Description:* Ethernet Switch Driver shall be able to store configurations persistently. *Rationale* It shall be possible to store the Switch configuration in the non volatile

*Description:* Beside the possibility to statically configure a switch, switches are able to

*Rationale:* This Semi-static Auto-Configuration will be used in assembly and

first time or replaced by spare parts.

automatically learn certain parameters. This learning process should be executed at assembly time or after replacement of ECUs with spare parts. Therefore, a process needs to be defined which triggers the learning process in these scenarios and also allows a persistent storage of learned

maintenance situations where Ethernet components are connected for the

rules of the hardware.

**[SRS\_Eth\_00122] Persistent storage of configurations**

memory. *Use Case* Store Configuration persistently

**[SRS\_Eth\_00087] Semi-Static Auto-Configuration**

parameters.

**[SRS\_Eth\_00114] Ethernet Switch Filtering and Policing**

*Use Case* Ensure bandwidth for critical applications

*Use Case:* Necessary for each Ethernet-ECU

transmit schedulers and shapers.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(*RS\_BRF\_01776*)

⌋(*RS\_BRF\_01776*)

⌋(RS\_BRF\_01776)

⌋(RS\_BRF\_01776)

⌈

⌈

⌈

*Use Case* Control forwarding rules

51 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* Ethernet Switch Driver shall support all necessary configuration

*Rationale* These mechanisms can be used to avoid bursts, restrict babbling idiots

and to prevent denial of service attacks.

parameters to allow filtering and policing if supported by the hardware.

diagnostic functionalities like port mirroring, cable diagnostics and port

transceivers, the Ethernet Switch Driver shall provide interfaces to configure test modes and read diagnostic data from the switch and/or

for Ethernet frames regarding a switch port specific ingress and egress handling as well as providing a switch port specific timestamp, depending

particular for EthTSyn, which requires port specific information associated

ECU and the switch hardware independently, i.e. the reset of either one shall not require a restart of the other. To ensure the correct operation of the switch hardware, it shall be possible to verify the switch configuration

to a time synchronization or path-delay measurement frame.

monitoring depending on the possibilities of the used hardware.

**[SRS\_Eth\_00123] Testing and diagnostic of switch ports**

transceiver hardware.

*Use Case* Global time synchronization over Ethernet

hardware.

*Use Case* Continuous operation

*Use Case* Testing and Diagnostics

*Description:* The Ethernet Switch Driver shall provide interfaces to support testing and

*Rationale* To use diagnostic functionalities of switches and the connected

**[SRS\_Eth\_00125] The Ethernet Switch Driver shall support switch frame** 

*Description:* The Ethernet Switch Driver shall enable switch frame management control

on the possibilities of the used hardware. *Rationale* Switch frame management control is essential for upper layer modules, in

**[SRS\_Eth\_00126] Independent reset of host ECU and switch hardware**

*Description:* The Ethernet Switch Driver module shall allow to handle resets of the host

and to determine if a reconfiguration is required. *Rationale* This allows the continuous operation of the host ECU and the switch

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**management**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(*RS\_BRF\_01776, RS\_BRF\_01660*)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**values per port**

⌋(RS\_BRF\_01776)

⌋(RS\_BRF\_01776)

52 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00128] The Ethernet Switch Driver shall provide statistic counter** 

out statistic counter values (such as number of received, transmitted and

dropped frames, etc.) per individual port for diagnostic analysis.

*Description:* The Ethernet Switch Driver shall provide shall provide interfaces to read

*Description:* The Ethernet State Manager shall provide network independent

*Use Case* Exchanging the used network shall be transparent and only be reflected

**[SRS\_Eth\_00158] The Ethernet state manager shall trigger requested modes** 

**for Ethernet hardware with wake-up capability even if the requested** 

*Description:* The Ethernet State Manager shall re-trigger requested modes for an Ethernet network

*Rationale:* An Ethernet switch network need to trigger wake-up and propagate the wake-up on

*Use Case:* Wake-up of the Ethernet switched network, due to a PNC request.

with wake-up capability even if the requested mode has already been reached

the whole network to signal connected ECUs about a communication request

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

configuration and initialization interface.

by replacing the used State Manager.

⌈

⌈

⌈

⌈

*Type:* Valid

*Rationale* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

⌋ (RS\_Main\_00430)

*Supporting Material:*

*Dependencies:* [\[SRS\\_Eth\\_00157\]](#page-41-1)

<span id="page-52-0"></span>⌋(RS\_BRF\_01776)

*Use Case* Diagnostics

**5.9 SWS Ethernet State Manager (EthSM)**

**configuration and intitialization.**

**mode has already been reached.**

*Rationale* Hardware abstraction

⌋( RS\_BRF\_01776,RS\_BRF\_01664)

**[SRS\_Eth\_00043] The Ethernet State Manager shall provide network** 

53 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00159] The Ethernet state manager shall forward sleep requests indicated by the maintained Ethernet hardware that act as communication slaves to the responsible upper layer.**

*Description:* The Ethernet state manager shall forward sleep requests indicated by the maintained

*Rationale:* A communication channel that acts as a communication slave without wake-up

*Use Case:* Ethernet communication channels which use Ethernet hardware that support of OPEN

**[SRS\_Eth\_00037] The UDP Network Management shall provide an interface for** 

*Description:* The UDP Network Management shall provide an interface to send and receive network management information over UDP.

*Use Case* Exchanging the used network shall be transparent and only be reflected by replacing the used Network Management.

*Description:* The UDP Network Management shall match the functionality of CAN NM.

(i.e Including optional services such as Partial Networking)

**[SRS\_Eth\_00075]The UDP Network Management shall atleast provide the** 

**transmission of network management information.**

request shall be indicated directly to the ComM

<span id="page-53-0"></span>**5.10SWS UDP Network Management (UdpNm)**

Ethernet hardware that act as communication slaves to the responsible upper layer

capability could only be requested remotely (passive wake-up) by its corresponding communication master. If the used Ethernet hardware detect a sleep request, the

ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017) and do NOT using network management. Only single ECU which do NOT maintain an Ethernet switch could have a communication channels which act as communication slave.

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

*Type:* Draft

*Dependencies:* --

⌋ (RS\_Main\_00430)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**protocol**

*Rationale* Hardware abstraction

**functionality of CAN NM.**

*Rationale* Bus independence

<span id="page-53-1"></span>⌋( RS\_BRF\_01776,RS\_BRF\_01680)

**5.11SWS Service Discovery (Sd)**

*Use Case* Replacement of CAN by Ethernet and IP

⌋( RS\_BRF\_01776,RS\_BRF\_01680)

*Supporting Material:*

⌈

54 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00076]The APIs of the Service Discovery module shall support any** 

*Description:* The APIs of the Sd module shall encapsulate the use of any protocol on

*Rationale* The Sd functionality may be achieved with any number of different wire

**[SRS\_Eth\_00077]The TCP/IP stack shall be implemented as independent sub-**

*Description:* The TCP/IP stack shall be implemented as independent sub-modules.

**[SRS\_Eth\_00078]The SoAd module shall be the sole PDU interface to the** 

AUTOSAR modules.

**modules to the Ethernet hardware drivers.**

*Description:* SoAd module shall be the single PDU interface to the TCP/IP stack for

*Use Case:* PDU communication via Ethernet used by multiple AUTOSAR modules.

Single implementations of PDU to socket transformation

*Rationale:* The TCP/IP protocol suite is too large to be implemented in a monolithic

*Type:* Valid

*Use Case* -- *Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

the wire.

protocols.

<span id="page-54-0"></span>**5.12Non-Functional Requirements** 

block.

<span id="page-54-1"></span>**5.12.1 SWS TCP/IP Protocol Stack** 

<span id="page-54-2"></span>**5.12.2 SWS Socket Adaptor (SoAd)**

*Rationale:* Modular design

<span id="page-54-3"></span>**5.12.3 SWS Ethernet Interface (EthIf)**

**TCP/IP stack**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01776)

**modules.**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01784)

⌈

⌈

⌈

55 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

**[SRS\_Eth\_00029] Ethernet Interface shall be the single interface of all Ethernet** 

(i.e. TCP/IP module and Ethernet State Manager) to the lower layer Ethernet hardware drivers for each Ethernet controller (Ethernet Driver)

its upper layer modules (i.e. TCP/IP module and Ethernet State Manager).

*Description:* The Ethernet Interface shall be the single interface for all upper modules

*Use Case:* Multiple software modules shall transmit and receive data through multiple Ethernet connections in a uniform way.

**[SRS\_Eth\_00030] The Ethernet Interface shall be independent of the actual** 

*Description:* The Ethernet Interface shall provide a hardware independent interface to

*Use Case* Exchanging the used Ethernet controller and transceiver shall be

**[SRS\_Eth\_00034] An Ethernet Driver shall offer a hardware independent** 

Ethernet controllers of the same type

reflected by replacing the used driver.

**[SRS\_Eth\_00038] An Ethernet Transceiver Driver shall offer a hardware** 

*Description:* An Ethernet Driver shall offer a hardware independent interface for all

*Use Case* Exchanging the used Ethernet controller shall be transparent and only be

transparent and only be reflected by replacing the used driver.

and Ethernet transceiver (Ethernet Transceiver Driver).

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

**hardware.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

<span id="page-55-0"></span>**5.12.4 SWS Ethernet Driver (Eth)**

*Rationale* Hardware abstraction

**independent interface.**

<span id="page-55-1"></span>**5.12.5 SWS Ethernet Transceiver Driver (EthTrcv)**

**interface.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

⌈

⌈

⌈

*Rationale:* Interface and interaction

*Rationale* Portability and reusability

56 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

*Description:* An Ethernet Transceiver Driver shall offer a hardware independent interface for all Ethernet transceivers of the same type

*Use Case* Exchanging the used Ethernet transceiver shall be transparent and only be reflected by replacing the used driver.

**[SRS\_Eth\_00041] An Ethernet State Manager shall offer network independent** 

*Description:* An Ethernet State Manager shall offer network independent state handling.

*Use Case* Exchanging the used network shall be transparent and only be reflected by

**[SRS\_Eth\_00042] A UDP Network Management shall offer network independent** 

*Description:* A UDP Network Management shall offer network independent interface

*Use Case* Exchanging the used network shall be transparent and only be reflected by replacing the used Network Management.

replacing the used State Manager.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_01776)

**state handling**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**interface.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

*Rationale* Hardware abstraction

<span id="page-56-0"></span>**5.12.6 SWS Ethernet State Manager (EthSM)**

*Rationale* Hardware abstraction

⌋( RS\_BRF\_01776,RS\_BRF\_01664)

*Rationale* Hardware abstraction

⌋( RS\_BRF\_01776,RS\_BRF\_01680)

- Uninitialized - No Communication - Full Communication

<span id="page-56-1"></span>**5.12.7 SWS UDP Network Management (UdpNm)**

57 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-57-0"></span>**6 References** 

[1] Requirements on AUTOSAR Features AUTOSAR\_RS\_Features.pdf

<span id="page-57-1"></span>**6.1 Deliverables of AUTOSAR** 

[2] AUTOSAR Layered Architecture

[3] AUTOSAR UDP Network Management

[4] AUTOSAR Ethernet State Manager

[5] AUTOSAR Socket Adaptor

[6] AUTOSAR Ethernet Interface

[7] SoftwareComponentTemplate

<span id="page-57-2"></span>**6.2 Related standards and norms**

June 2012

e.V., 2003

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SWS\_UDPNetworkManagement.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

<http://www.opengroup.org/onlinepubs/000095399/>

<span id="page-57-5"></span>[10] ISO 13400-2 Diagnostic communication over Internet Protocol (DoIP)

[11] XCP, The Universal Measurement and Calibration Protocol Family, ASAM

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

[14] IETF RFC 791 Internet Protocol - DARPA Internet Program – Protocol

<span id="page-57-6"></span>[15] IETF RFC 793 Transmission Control Protocol - DARPA Internet Program

[13] ISO 14229, Road vehicles — Unified diagnostic services (UDS)

AUTOSAR\_SWS\_EthernetStateManager.pdf

AUTOSAR\_SWS\_SocketAdaptor.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

[8] IEC 7498-1, "The Basic Model", IEC Norm, 1994

<span id="page-57-4"></span>[9] IEEE Std. 1003.1™, 2004 Edition, "POSIX"

<span id="page-57-7"></span>[12] IEEE Standard 802.1AS™- 30 of March 2011

<span id="page-57-3"></span>**6.2.1 IETF Requests For Comments (RFCs)**

Specification (September 1981)

- Protocol Specification (September 1981)

[16] IETF RFC 768 User Datagram Protocol (August 1980)

58 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-58-1"></span>[17] IETF RFC 1122 Requirements for Internet Hosts - Communication Layers

<span id="page-58-6"></span>[18] RFC 896, "Congestion Control in IP/TCP Internetworks", (Nagle algorithm)

[19] IETF RFC 2131 Dynamic Host Configuration Protocol (March 1997)

[20] IETF RFC 826 An Ethernet Address Resolution Protocol (November

<span id="page-58-0"></span>[21] IETF RFC 792 Internet Control Message Protocol DARPA Internet

[24] IETF RFC 2460 Internet Protocol, Version 6 (IPv6) (December 1998) [25] IETF RFC 1981 Path MTU Discovery for IP version 6 (August 1996)

[26] IETF RFC 4291 IP Version 6 Addressing Architecture (February 2006) [27] IETF RFC 2464 Transmission of IPv6 Packets over Ethernet Networks

[28] IETF RFC 6724 Default Address Selection for Internet Protocol Version 6

[29] IETF RFC 5722 Handling of Overlapping IPv6 Fragments (December

[31] IETF RFC 4862 IPv6 Stateless Address Autoconfiguration (September

[32] IETF RFC 4429 Optimistic Duplicate Address Detection (DAD) for IPv6

[34] IETF RFC 4861 Neighbor Discovery for IP version 6 (September 2007)

[36] IETF RFC 4704 The Dynamic Host Configuration Protocol for IPv6

[37] IETF RFC 6582 The NewReno Modification to TCP's Fast Recovery

[35] IETF RFC 3315 Dynamic Host Configuration Protocol for IPv6 (DHCPv6)

(DHCPv6) Client Fully Qualified Domain Name (FQDN) Option (October 2006)

<span id="page-58-5"></span>[38] IETF RFC 5942 IPv6 Subnet Model: The Relationship between Links and

<span id="page-58-3"></span>[39] IETF RFC 2474 Definition of the Differentiated Services Field (DS Field) in

<span id="page-58-2"></span>[33] IETF RFC 4443 Internet Control Message Protocol (ICMPv6) (March 2006)

[30] IETF RFC 5095 Deprecation of Type 0 Routing Headers in IPv6

[22] IETF RFC 2132 DHCP Options and BOOTP Vendor Extensions (March

[23] IETF RFC 3927 Dynamic Configuration of IPv4 Link-Local Addresses (May

Program - Protocol Specification (September 1981)

(October 1989)

1982)

1997)

2005)

(December 1998)

(September 2012)

(December 2007)

2009)

2007)

(April 2006)

(July 2003)

Algorithm (April 2012)

Subnet Prefixes (July 2010)

the IPv4 and IPv6 Headers

<span id="page-58-4"></span>[40] IETF RFC 6437 IPv6 Flow Label Specification

59 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet

<span id="page-58-7"></span>[41] IETF RFC 5246 The Transport Layer Security (TLS) Protocol Version 1.2

<span id="page-59-0"></span>[42] IETF RFC 4492 Elliptic Curve Cryptography (ECC) Cipher Suites for

<span id="page-59-1"></span>[43] IETF RFC 4279 Pre-Shared Key Ciphersuites for Transport Layer Security

<span id="page-59-2"></span>[44] IETF RFC 4301 Security Architecture for the Internet Protocol

<span id="page-59-5"></span>[47] IETF RFC 7296 Internet Key Exchange Protocol Version 2 (IKEv2)

<span id="page-59-4"></span>[46] IETF RFC 4303 IP Encapsulating Security Payload (ESP)

Transport Layer Security (TLS)

<span id="page-59-3"></span>[45] IETF RFC 4302 IP Authentication Header

(TLS)

60 of 60 Document ID 419: AUTOSAR\_SRS\_Ethernet