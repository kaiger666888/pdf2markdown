Introduction of Security Event

 Added limitations for checking SomeIP protocol header. Added state switch in context of SoAd\_ReleaseRemoteAddr()

 Support for selectable PDU reception paths for multiple

Final to published

editorial changes

requirements Editorial changes

transmission

communication

requirements

 Introduction of reliable TxConfirmations

Rollout of Runtime Errors

Support for decoupled data

Optimization for Client/Server

Clarifications and corrections of

instances of the same Sd service Changed Document Status from

 Introduction of Transport Layer Security - TLS (DRAFT)

minor corrections / clarifications /

Clarifications and corrections of

reporting

1 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

**Document Change History**

**Date Release Changed by Change Description**

**Document Title** Specification of Socket

Adaptor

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

**Document Identification No** 416

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Clarifications and corrections of

Introduction of IPv6 for in-vehicle

 Support for Service Migration of Service Discovery Clients

Clarifications and corrections of

 TP API: Harmonization of ChangeParameter function Clarifications and corrections of

(SpecificRoutingGroup Handling) SoAd\_RequestIpAddrAssignment

requirements and sequence charts

requirements and sequence charts

requirements and sequence charts

TP API: NotifResultType replaced

Clarifications and corrections of

Removed chapter(s) on change

 APIs for SWS TCP/IP module interaction added/updated Functionality to trigger IPdus for sending has been added DoIP functionality removed

Rectify inconsistencies in

ComStack Harmonization.

API for IP address change

Allow full handling of TCP

notification

connections

synchronicity and reentrancy Adjust parameter multiplicity New traceability mechanism

Allow for Post-Build Configuration

requirements Editorial changes

communication

API extension

Editorial changes

Editorial changes

documentation

by Std\_ReturnType

2 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Initial Release Revision

3 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

**Document Change History**

**Date Release Changed by Change Description**

Administration

2010-02-02 3.1.4 AUTOSAR

4 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

8 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-7-0"></span>**1 Introduction and functional overview**

Basic Software module Socket Adaptor (SoAd).

concepts implemented here.

TCP/IP world.

information purposes.

between AUTOSAR R4.0.3 and AUTOSAR R4.1.1.

This document specifies the functionality, API and the configuration of the AUTOSAR

The TCP/IP concept of data transmission, particularly using Ethernet as the physical layer, has been established as a de-facto standard in the computing and telecommunication environments. The addressing of applications, logical addressing of end points and physical addressing are all covered in a layered suite of protocols and number assignments. Dynamic configuration and routing are at the core of the

AUTOSAR follows a concept of static communication relations pre-determined at compile time and rigid during run-time. The data transmitted is considered just as

The Socket Adaptor module aims at bridging the gap between these two concepts. By establishing a pre-determined configuration that includes the information required for AUTOSAR and leaving some items open to be updated during run-time the conflicting concepts are leveraged. Furthermore the SoAd decouples the call-back based software architecture from the socket based communication handling in the

The main purpose of the SoAd module is to create an interface between an AUTOSAR communication service module using PDUs (e.g. PDU Router) and a socket based TCP/IP stack. It will map I-PDU IDs to socket connections and vice versa. The TCP/IP protocol stack is specified in TcpIp SWS as shown in [Figure 1.](#page-8-0) The internal functional structure of the TCP/IP stack is shown schematically for

The SoAd Module, and thereby the Ethernet communication stack, was first introduced in AUTOSAR R4.0.1, some major conceptual changes have been applied

pre-determined as the source and sink that it needs to travel from and to.

9 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-8-0"></span>**Figure 1: Extended AUTOSAR Communication Stack.**

10 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

DHCPv4 Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMPv4 Internet Control Message Protocol

IETF Internet Engineering Task Force

TCP Transmission Control Protocol

UdpNm AUTOSAR UDP Network Management

sink/consumer of a PDU.

IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 NDP Neighbor Discovery Protocol

TLS Transport Layer Security TP Transport Protocol UDP User Datagram Protocol

DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol Version 6

ICMPv6 Internet Control Message Protocol for Internet Protocol Version 6

TCP/IP A family of communication protocols used in computer networks

The SoAd serves as a (De)Multiplexer between different PDU sources/suppliers and the TCP/IP stack as well as between the TCP/IP stack and different PDU sinks/consumers. The term AUTOSAR connector refers to a source/supplier or

A socket connection which uses TCP as transport protocol (choice container

A socket connection which uses UDP as transport protocol (choice container

SoAdSocketProtocol contains a SoAdSocketTcp subcontainer).

SoAdSocketProtocol contains a SoAdSocketUdp subcontainer).

*IF-PDU* An IF-PDU is a PDU which is sent/received via the IF-API of the SoAd *TP-PDU* An TP-PDU is a PDU which is send/received via the TP-API of the SoAd

ARP Address Resolution Protocol DEM Diagnostic Event Manager DET Default Error Tracer

HTTP HyperText Transfer Protocol

DoIP Diagnostics over IP

IP Internet Protocol

Sd Service Discovery

*Term: Description:*

*AUTOSAR Connector*

*TCP socket connection*

*UDP socket connection*

*Abbreviation /* 

*Acronym:*

11 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-10-0"></span>**3 Related documentation**

[1] Layered Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of ECU Configuration

[5] Specification of BSW Scheduler

[9] Requirements on Ethernet

[10] List of Basic Software Modules

<span id="page-10-2"></span>[12] Specification of PDU Router

[13] Specification of TCP/IP Stack AUTOSAR\_SWS\_TCPIP.pdf

<span id="page-10-4"></span>[14] Specification of Module XCP AUTOSAR\_SWS\_XCP.pdf

<span id="page-10-6"></span>[15] Specification of Diagnostics over IP AUTOSAR\_SWS\_DoIP.pdf

[6] Specification of Default Error Tracer

[3] Specification of Communication Stack Types

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_BSW\_Scheduler.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_SWS\_UDPNetworkManagement.pdf

[7] Basic Software Module Description Template

<span id="page-10-3"></span>[8] Specification of UDP Network Management

AUTOSAR\_SRS\_Ethernet.pdf

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_SWS\_ServiceDiscovery.pdf

<span id="page-10-5"></span>[11] Specification of Service Discovery

<span id="page-10-1"></span>**3.1 Input documents** 

12 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

AUTOSAR provides a General Specification on Basic Software modules [\[16\]](#page-11-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-11-2"></span>[16] General Specification of Basic Software Modules

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_PRS\_SOMEIPProtocol.pdf

BSW General), which is also valid for Socket Adaptor.

required specification for Socket Adaptor.

<span id="page-11-3"></span>[17] SOME/IP Protocol Specification

<span id="page-11-0"></span>**3.2 Related standards and norms**

[1] IETF RFC 4702

[2] IETF RFC 4704

<http://tools.ietf.org/html/rfc4702>

<span id="page-11-1"></span><http://tools.ietf.org/html/rfc4704>

**3.3 Related specification**

13 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-12-0"></span>**4 Constraints and assumptions**

responsible for managing the used port numbers.

Version on dedicated routing paths.

SOAD\_E\_INV\_PDUHEADER\_ID is raised.

<span id="page-12-2"></span>**4.2 Applicability to car domains**

No restrictions.

reach an unacceptably high percentage.

The transmission of data using TCP/IP over Ethernet requires about 60 bytes of header information. This implies that for small messages the header overhead may

To avoid further protocol overhead, the use of a single socket connection per PDU is described here. However, this solution is very resource intensive, particularly if many small PDUs are to be transmitted. One solution described here as an option is to add a small PDU header, containing an ID and length information. This enables transmission of multiple PDUs via one socket connection. Additionaly a resource

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementers responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

SOME/IP Protocol Specification [\[17\]](#page-11-3) specifies to check Protocol Version prior to the

SOME/IP Protocol Specification [\[17\]](#page-11-3) specifies to check Interface Version prior to the

performs routing to configured Message IDs independent of the contained Interface

SOME/IP Protocol Specification [\[17\]](#page-11-3) specifies to check Service ID and Method ID to

SoAd checks the SOME/IP message ID (header ID in this document) which is a combination of service ID and method ID. If the ID is not valid the module is not

check of Service ID and Method ID to be valid. SoAd does not check Protocol Version. Independent of future version It will always interpret the first 4 bytes as message ID (header ID in this document) and the second 4 bytes as payload length.

check of Method ID to be valid. SoAd does not check Interface Version. SoAd

be valid. Invalid IDs shall be responded with corresponding error codes.

capable to respond with corresponding error codes. Instead, runtime error

This specification does not prescribe a certain physical layer or data rate.

conservation scheme is included in this specification as an option.

<span id="page-12-1"></span>**4.1 Limitations**

14 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-13-0"></span>**5 Dependencies on other modules**

**5.1 AUTOSAR TCP/IP Stack**

**5.2 Generic Upper Layer**

wants to use.

the SoAd services used:

<span id="page-13-3"></span>**5.3 File structure**

<span id="page-13-4"></span>**5.3.1 Code file structure**

<span id="page-13-5"></span>**5.4 Version check**

<span id="page-13-1"></span>from other modules and how other modules will call the SoAd.

<span id="page-13-2"></span>one of the possible upper layer modules of the TcpIp module.

 PDU Router (PduR) [\[12\]:](#page-10-2) IF-PDU and TP-PDU API UDP Network Management (UdpNm) [\[8\]:](#page-10-3) IF-PDU API

Service Discovery (Sd) [\[11\]:](#page-10-5) IF-PDU API, Control API [\(8.3.4\)](#page-59-0)

XCP on Ethernet (Xcp) [\[14\]](#page-10-4) : IF-PDU API

This section outlines relations between the SoAd and related AUTOSAR basic software modules. It contains brief descriptions of the services required by the SoAd

The TcpIp module implements the main protocols of the TCP/IP protocol family (TCP, UDP, TLS, IPv4, ARP, ICMP, DHCP, IPv6, NDP, ICMPv6, DHCPv6) and provides dynamic, socket based communication via Ethernet. The SoAd module is

The SoAd module provides a generic upper layer support, i.e. the SoAd offers its services to any upper layer which conforms to the SoAd generic upper layer API/configuration. Each upper layer of the SoAd may specify which kind of service it

In the AUTOSAR architecture a number of SoAd upper layer modules are already defined. The following list specifies these module and provides a rough description of

Diagnostics over IP (DoIP) [\[15\]:](#page-10-6) IF-PDU and TP-PDU API, Control API [\(8.3.4\)](#page-59-0)

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

15 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-14-0"></span>**6 Requirements traceability**

horizontal interfaces

compiler dependent.

supported platforms.

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW

demands

SRS\_BSW\_00172 The scheduling strategy that

used in the system

drivers or modules

human beings

RS\_Ids\_00810 Basic SW security events SWS\_SoAd\_00763

Abstraction Layer (MCAL) may not have hard coded

modules above the µC Abstraction Layer (MCAL) shall not be processor and

all Basic SW Modules shall be documented for a defined configuration for all

AUTOSAR Basic SW module shall be readable for

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex

tested by a function defined in a common API in the

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

**Requirement Description Satisfied by**

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00732, SWS\_SoAd\_00744

16 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00309 All AUTOSAR Basic

keyword

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00321 The version numbers of

service routine

specific rules

SRS\_BSW\_00325 The runtime of interrupt

kept short

SRS\_BSW\_00328 All AUTOSAR Basic

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00335 Status values naming convention

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00341 Module documentation shall

able to shutdown

development errors

or not

Modules shall be compiler and platform independent

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const

shall separate the interrupt frame definition from the

AUTOSAR Basic Software Modules shall be enumerated according

service routines and functions that are running in interrupt context shall be

Software Modules shall avoid the duplication of code

macros instead of functions where source code is used

shall strictly separate error and status information

shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

contains all needed

and runtime is critical

17 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

informations SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00375 Basic Software Modules

reasons

SRS\_BSW\_00410 Compiler switches shall

SRS\_BSW\_00413 An index-based accessing

SRS\_BSW\_00415 Interfaces which are

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00423 BSW modules with

Template

SRS\_BSW\_00424 BSW module main

wait state

SRS\_BSW\_00425 The BSW module

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be

template

SRS\_BSW\_00432 Modules should have

SRS\_Eth\_00058 SoAd shall support generic upper layers

BSW modules

configurable

fully operational.

have defined values

different instances of BSW drivers shall be in place

shall report wake-up

of the instances of BSW modules shall be done

provided exclusively for one module shall be separated into a dedicated header file

be initialized shall be

the SW-C shall report error events only after the DEM is

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

description template shall provide means to model the defined trigger conditions of

data consistency of data which is shared between

defined and documented in the BSW module description

SRS\_BSW\_00429 Access to OS is restricted SWS\_SoAd\_00296

separate main processing functions for read/receive and write/transmit data path

schedulable objects

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00296

SWS\_SoAd\_00741

SWS\_SoAd\_00532, SWS\_SoAd\_00694, SWS\_SoAd\_00695, SWS\_SoAd\_00742, SWS\_SoAd\_00743, SWS\_SoAd\_00745,

SWS\_SoAd\_00546, SWS\_SoAd\_00547, SWS\_SoAd\_00548, SWS\_SoAd\_00549, SWS\_SoAd\_00550, SWS\_SoAd\_00683, SWS\_SoAd\_00684, SWS\_SoAd\_00685, SWS\_SoAd\_00690, SWS\_SoAd\_00691, SWS\_SoAd\_00696, SWS\_SoAd\_00697, SWS\_SoAd\_00734, SWS\_SoAd\_00735,

SWS\_SoAd\_00738, SWS\_SoAd\_00739,

SWS\_SoAd\_00748, SWS\_SoAd\_00749, SWS\_SoAd\_00750, SWS\_SoAd\_00751, SWS\_SoAd\_00752, SWS\_SoAd\_00753, SWS\_SoAd\_00754, SWS\_SoAd\_00755, SWS\_SoAd\_00756, SWS\_SoAd\_00757,

SWS\_SoAd\_00746, SWS\_SoAd\_00762

SWS\_SoAd\_00736, SWS\_SoAd\_00747

SWS\_SoAd\_00740

SWS\_SoAd\_00758

18 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SRS\_Eth\_00085 Robustness aganist the

SRS\_Eth\_00116 The Socket Adaptor shall

datagram

SRS\_Eth\_00124 The SoAd shall implement

remote nodes

counter values

SRS\_Eth\_00131 The SoAd shall support

change of logical addresses

implement a mechanism to transmit multiple PDUs within the same UDP

mechanisms to share the same PDU pair for the reception from and transmission to multiple

access to measurement

19 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

For the abstraction of the TCP/IP communication SoAd defines socket connections. A SoAd socket connection specifies a connection between a local socket (i.e. local address identifier and local port) and a remote socket (i.e. remote IP address and port), as well as connection parameters like transport protocol, usage of the SoAd PDU Header, buffer requirements, connection setup, transport protocol related parameters and so on. Each socket connection can be identified by a unique identifier (SoConId). For the simultaneous support of multiple communication partners per local socket, socket connections with identical connection parameters

data integrity (using checksums), byte order and completeness.

can be grouped to socket connection groups.

<span id="page-18-0"></span>**7 Functional specification**

layers of the SoAd (PDU Fan-out).

<span id="page-18-1"></span>Order (Endianness) within a PDU.

**7.1 Socket Connections**

The SoAd enables PDU-based communication via the TCP/IP network. Therefore AUTOSAR I-PDUs are mapped to socket connections which are configured and maintained by SoAd. To use a socket connection for more than one I-PDU a SoAd PDU Header can optionally be added in front of each I-PDU. A message acceptance policy is specified to define which TCP connections and UDP datagrams from remote nodes are accepted. Socket connections can be opened automatically or manually via a request from the upper layer. For disconnection and recovery of a socket connection a policy is defined. An upper layer of the SoAd can use the IF-API as well as the TP-API for transmission and reception of PDUs.To selectively enable/disable the routing of PDUs from or to socket connections PDU routing groups are defined and can be controlled by the upper layer of the SoAd. An IF-PDU can also be forwarded to multiple socket connections or a message received from a socket connection can be forwarded as different IF-PDUs to the same or different upper

Note: The SoAd Module does not provide any means for adaption of the Bit- or Byte-

KSF

The TCP/IP communication is based on internet sockets. An internet socket is the endpoint of a communication link which is identified by the tuple IP address and port. Depending on the transport protocol sockets are separated in UDP sockets for connection-less communication via the User Datagram Protocol (UDP) and TCP sockets for connection-oriented communication via the Transmission Control Protocol (TCP). TCP is based on point-to-point communication relations. A broadcast or multicast is not possible in TCP. TCP requires for one party to establish the connection and for the other to accept the incoming request. Two stations may establish multiple connections with each other, each will be handled by a different socket and need to differ at least in one of the port numbers used. In TCP all messages sent from a source to a sink are considered a continuous stream of consecutive bytes with preserved order. An acknowledgement scheme is in place to preserve the byte order spanning all messages. Messages are retransmitted by the source if the sink does not acknowledge reception within a certain time. TCP ensures

20 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

(2) Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-21-0)

[SWS\_SoAd\_00588]⌈ SoAd shall store a request to open or close a socket connection when called with SoAd\_OpenSoCon() and SoAd\_CloseSoCon() respectively, but handle the request only in the SoAd\_MainFunction() respecting

[SWS\_SoAd\_00743] ⌈SoAd shall lock the remote address during the following

(f) pending transmissions initiated via SoAd\_IfRoutingGroupTransmit() or

[SWS\_SoAd\_00589]⌈ In the SoAd\_MainFunction(), SoAd shall try to open each

implicitly requested when SoAdSocketAutomaticSoConSetup is TRUE

(2) Open is either (a) explicitly requested by a previous SoAd\_OpenSoCon() call which has not been revoked by a following SoAd\_CloseSoCon() call or (b)

(3) remote address is set (either specified by configuration or set via the function

(4) local IP address is assigned, i.e. SoAd\_LocalIpAddrAssignmentChg() has been called with the related LocalAddrId and TCPIP\_IPADDR\_STATE\_-

[SWS\_SoAd\_00590]⌈SoAd shall perform the following actions within SoAd\_MainFunction() to open either a UDP socket connection which is part of a socket connection group containing a single socket connection (i.e. there is only one socket connection in the socket connection group configuration container) or a TCP

(1) Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the TcpIp\_DomainType implicitly specified by SoAdSocketLocalAddressRef, and the protocol type specified by

(3) Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by SoAdSocketLocalAddressRef and

<span id="page-19-0"></span>A locked remote address can't be modified by upper layers.⌋ (SRS\_Eth\_00085)

(a) TCP socket connections not in state SOAD\_SOCON\_OFFLINE,

the connection setup and shutdown policy.⌋()

(c) pending receptions of TP-PDUs,

(e) pending transmissions of the nPdu feature,

SoAd\_IfSpecificRoutingGroupTransmit().

socket connection which fulfills all of the following criterias: (1) No TcpIp socket is assigned to the socket connection

socket connection with SoAdSocketTcpInitiate set to TRUE:

local port specified by SoAdSocketLocalPort.

situations:

(b) active receptions,

(d) active transmissions,

**7.1.1 Socket Connection Open**

SoAd\_SetRemoteAddr())

ASSIGNED as State.

SoAdSocketProtocol.

⌋()

(4) In case of a TCP socket initiate the TCP connection by calling

[SWS\_SoAd\_00638]⌈ SoAd shall perform the following actions within SoAd\_MainFunction() to open a TCP socket connection with SoAdSocketTcpIni-

> (a) Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the TcpIp\_DomainType implicitly specified by SoAdSocketLocalAddressRef, and the protocol type

(b) Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-21-0) (c) Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by SoAdSocketLocalAddressRef

(e) Activate the socket connection to accept connections from remote nodes (f) Listen for a remote connection requests on the Listen-Socket by calling TcpIp\_TcpListen() with MaxChannels set to the number of socket

(a) Activate the socket connection to accept connections from remote nodes

Note: all socket connections of a TCP socket connection group (and SoAdSocket-TcpInitiate set to FALSE) share one TcpIp socket for incoming connection requests ("Listen-Socket"), but use a separate TcpIp socket created by the TcpIp module and provided via SoAd\_TcpAccepted() after the connection has been establishment.

[SWS\_SoAd\_00639]⌈ SoAd shall perform the following actions within SoAd\_MainFunction() to open a UDP socket connection which is part of a socket connection group containing multiple socket connections (i.e. there is more than one

(a) Get an appropriate socket from TcpIp by calling TcpIp\_SoAdGetSocket() with the domain type implicitly specified by SoAdSocketLocalAddressRef, and the protocol type specified by

(b) Change the socket specific parameters according to [\[SWS\\_SoAd\\_00689\]](#page-21-0) (c) Bind the socket to the local address and port by calling TcpIp\_Bind() with the local address identifier specified by SoAdSocketLocalAddressRef

(e) Activate the socket connection for communication via the shared UDP

socket connection in the socket connection group configuration container): (1) In case no UDP socket is assigned to the socket connection group:

and local port specified by SoAdSocketLocalPort. (d) Assign the UDP socket to the socket connection group

socket of the socket connection group

SoAdSocketProtocol.

connections that are part of the TCP socket connection group (2) In case the Listen-Socket is already assigned to the socket connection:

(1) In case no Listen-Socket is assigned to the socket connection:

and local port specified by SoAdSocketLocalPort. (d) Assign the Listen-Socket to the socket connection group

specified by SoAdSocketProtocol.

TcpIp\_TcpConnect().

⌋()

⌋()

tiate set to FALSE:

21 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

(2) In case the UDP socket is already assigned to the socket connection group:

22 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

(a) Activate the socket connection for communication via the shared UDP socket of

Note: all socket connections of a UDP socket connection group share the same

<span id="page-21-0"></span>[SWS\_SoAd\_00689]⌈ In case socket related parameters shall be changed as part of allocating a new socket, SoAd shall change the parameters according to the configuration of the associated socket connection by calling TcpIp\_ChangeParameter() with ParameterId and ParameterValue for each

(1) In case of a TCP socket: TCPIP\_PARAMID\_TCP\_RXWND\_MAX and the value specified by SoAdSocketTpRxBufferMin if the optional parameter is

(2) TCPIP\_PARAMID\_FRAMEPRIO and the value specified by

(3) In case of a TCP socket: TCPIP\_PARAMID\_TCP\_NAGLE and the value 0x01 if the related optional parameter SoAdSocketTcpNoDelay is set to

(4) In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE and the value

(5) In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_TIME and the value specified by SoAdSocketTcpKeepAliveTime if the optional

(6) In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_PROBES\_MAX and the value specified by SoAdSocketTcpKeepAliveProbesMax if the optional parameter

(7) In case of a TCP socket: TCPIP\_PARAMID\_TCP\_KEEPALIVE\_INTERVAL and the value specified by SoAdSocketTcpKeepAliveInterval if the optional

(8) In case of a TCP socket: TCPIP\_PARAMID\_TCP\_OPTIONFILTER and the value of TcpIpTcpConfigOptionFilterId specified in TcpIpTcpConfigOptionFilter referenced by SoAdSocketTCPOptionFilterRef if

(9) TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value specified by

(10) TCPIP\_PARAMID\_FLOWLABEL and the value specified by

(11) TCPIP\_PARAMID\_DSCP and the value specified by SoAdSocketDifferentiatedServicesField if the optional parameter is enabled. (12) In case of a UDP socket: TCPIP\_PARAMID\_UDP\_CHECKSUM and the

(13) In case of a TCP socket: If SoAdSocketTcpTlsConnectionRef is defined the function shall be called with the parameter ID TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT and the value from this reference as the parameter value to assign a TLS connection to this

SoAdSocketPathMTUEnable if the optional parameter is enabled.

SoAdSocketFlowLabel if the optional parameter is enabled.

value of SoAdSocketUDPChecksumEnabled. ()

SoAdSocketFramePriority if the optional parameter is enabled

FALSE or 0x00 if the parameter is set to TRUE.

specified by SoAdSocketTcpKeepAlive

the socket connection group

related clause as specified below:

parameter is enabled

parameter is enabled.⌋

the optional parameter is enabled.

is enabled

socket.

enabled

⌋()

TcpIp socket.

23 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00591]⌈ Within SoAd\_MainFunction() and after successfully performing the open actions, SoAd shall change the state of the socket connection to SOAD\_SOCON\_ONLINE in case of a UDP socket and either SoAdSocketUdpListenOnly is set to TRUE or a remote address is set by a value that

[SWS\_SoAd\_00686]⌈ Within SoAd\_MainFunction() and after successfully performing the open actions, SoAd shall change the state of the socket connection to

(2) a UDP socket connection that is configured with a remote address containing

<span id="page-22-0"></span>[SWS\_SoAd\_00592]⌈ Within SoAd\_RxIndication() and before analyzing or forwarding of any message data, SoAd shall (a) overwrite the remote address parts specified with wildcards (e.g. remote IP address set to TCPIP\_IPADDR\_ANY) with the related source address parts of the received message and (b) change the state of the socket connection to SOAD\_SOCON\_ONLINE in case all of the following

(6) Received message is accepted according to the message acceptance policy

[SWS\_SoAd\_00593]⌈ Within SoAd\_TcpConnected() SoAd shall change the state of the socket connection to SOAD\_SOCON\_ONLINE in case all of the following

[SWS\_SoAd\_00594]⌈ At SoAd\_TcpAccepted(), SoAd shall perform the following actions if the TCP SoAdSocketConnectionGroup related to SocketId has

(1) choose one of the socket connections using the best match algorithm (see [\[SWS\\_SoAd\\_00680\]\)](#page-39-2), and either proceed with the selected socket connection or skip further processing and return with E\_NOT\_OK if no match can be

(2) overwrite the remote address parts specified with wildcards (e.g. remote IP address set to TCPIP\_IPADDR\_ANY) with the related source address parts of

(1) Current connection state is not SOAD\_SOCON\_ONLINE

(4) SoAdSocketMsgAcceptanceFilterEnabled is set to TRUE

(1) Current connection state is not SOAD\_SOCON\_ONLINE

(3) SoAdSocketUdpListenOnly is set to FALSE

(3) SoAdSocketTcpInitiate is set to TRUE

SoAdSocketTcpInitiate set to FALSE:

(5) Remote address is set, but contains wildcards

does not contain any wildcards.⌋()

wildcards.⌋()

conditions are true:

conditions are true:

found

(2) TCP socket

⌋()

⌋()

(2) UDP socket

SOAD\_SOCON\_RECONNECT in case of (1) a TCP socket connection or

the received message if the remote address set for the socket connection

(3) assign the TcpIp socket used for the established connection and provided as

(4) change the state of this socket connection to SOAD\_SOCON\_ONLINE and

[SWS\_SoAd\_00636]⌈At SoAd\_TcpAccepted(), SoAd shall perform the following actions if the TCP SoAdSocketConnectionGroup related to SocketId has both SoAdSocketTcpInitiate and SoAdSocketMsgAcceptanceFilterEnabled set to FALSE

(1) assign the TcpIp socket used for the established connection and provided as

(2) change the state of the socket connection to SOAD\_SOCON\_ONLINE and

[SWS\_SoAd\_00595]⌈ For socket connection with PDU Header mode disabled (SoAdPduHeaderEnable = FALSE) and an upper layer with TP-API, SoAd shall call <Up>\_[SoAd][Tp]StartOfReception() with TpSduLength = 0 at the end of the

[SWS\_SoAd\_00604]⌈ In the SoAd\_MainFunction(), SoAd shall close each socket

(3) No upper layer requested to keep the socket connection open at the time of the SoAd\_CloseSoCon() call (i.e. SoAd\_CloseSoCon() has been called as often as SoAd\_OpenSoCon()) or SoAd\_CloseSoCon() has been called with

[SWS\_SoAd\_00637]⌈ SoAd shall perform the following actions within

(1) Terminate active TP sessions (if any) and notify the upper layer about the

(2) Disable further transmission or reception for this socket connection, i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages

(2) Close is explicitly requested by a previous SoAd\_CloseSoCon() call

parameter SocketIdConnected to the chosen socket connection,

and is not online (i.e. current connection state not SOAD\_SOCON\_ONLINE):

parameter SocketIdConnected to the socket connection and

contains wildcards

return E\_OK

return E\_OK.

<span id="page-23-0"></span>connection setup.⌋()

**7.1.2 Socket Connection Close**

abort set to TRUE.

shall simply be discarded. (3) Close related TcpIp sockets

termination

connection which fulfills all of the following criteria:

SoAd\_MainFunction() to close a socket connection:

(1) Current connection state is not SOAD\_SOCON\_OFFLINE

⌋()

⌋()

⌋()

24 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

(4) Change the state of the socket connection to SOAD\_SOCON\_OFFLINE if closing of the socket connection results from a SoAd\_CloseSoCon() request

[SWS\_SoAd\_00640]⌈ To notify the upper layer about the termination of an active TP transmission on closing a socket connection within SoAd\_MainFunction(), SoAd

(1) E\_OK if disconnect is caused by SoAd\_CloseSoCon() and all data was

[SWS\_SoAd\_00641]⌈ To notify the upper layer about the termination of an active TP reception on closing a socket connection within SoAd\_MainFunction(), SoAd

(1) E\_OK if disconnection is caused by SoAd\_CloseSoCon() and all received data

[SWS\_SoAd\_00642]⌈ To close related TcpIp sockets on closing a socket connection

(a) Close the related socket by calling TcpIp\_CloseSocket() with parameter abort set to the same value as provided by SoAd\_CloseSoCon()or set to FALSE in case closing was not initiated by

(b) If all socket connections of a TCP socket connection group have been closed by SoAd\_CloseSoCon(): Close the related Listen-Socket by calling TcpIp\_CloseSocket() with parameter abort set to the same value as provided by SoAd\_CloseSoCon()or set to FALSE in case

(a) If the socket connection is NOT part of a socket connection group (i.e. there is only one socket connection in the socket connection group configuration container): Close the related socket by calling TcpIp\_CloseSocket() with parameter abort set to the same value as provided by SoAd\_CloseSoCon()or set to FALSE in case closing was

(b) If all socket connections of a UDP socket connection group have been closed by SoAd\_CloseSoCon(): Close the related UDP socket by calling TcpIp\_CloseSocket() with parameter abort set to the same value as provided by SoAd\_CloseSoCon()or set to FALSE in case

shall call <Up>\_[SoAd][Tp]RxIndication()with parameter result set to

within SoAd\_MainFunction(), SoAd shall perform the following actions:

closing was not initiated by SoAd\_CloseSoCon().

closing was not initiated by SoAd\_CloseSoCon().

not initiated by SoAd\_CloseSoCon().

was correctly delivered to the upper layer, and

shall call <Up>\_[SoAd][Tp]TxConfirmation() with parameter result set to

or to SOAD\_SOCON\_RECONNECT otherwise.

correctly transmitted, and (2) E\_NOT\_OK for any other cause.

(2) E\_NOT\_OK for any other cause.

(1) In case of a TCP socket connection:

SoAd\_CloseSoCon().

(2) In case of a UDP socket connection:

⌋()

⌋()

⌋()

25 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

26 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

Comment: Open request (4) will be executed after close

Rational: To clearly separate two communication

[SWS\_SoAd\_00643]⌈ Within SoAd\_TcpIpEvent() with Event set to

(1) remove the assignment of the TcpIp socket identified by SocketId from the

(2) close all socket connections of the related socket connection group that are in SOAD\_SOCON\_ONLINE (i.e. perform the specified closing actions with the

[SWS\_SoAd\_00645]⌈ Within SoAd\_TcpIpEvent() with Event set to TCPIP\_TCP\_CLOSED for a Listen-Socket, SoAd shall remove the assignment of the TcpIp socket identified by SocketId from the related TCP socket connection group.⌋()

[SWS\_SoAd\_00646]⌈ Within SoAd\_TcpIpEvent() with Event set to

(1) remove the assignment of the TcpIp socket identified by SocketId from the

(2) close the socket connection if it is in SOAD\_SOCON\_ONLINE (i.e. perform the specified closing actions with the exception of closing related TcpIp socket). ⌋()

[SWS\_SoAd\_00688]⌈ Within SoAd\_TcpIpEvent() with Event set to TCPIP\_TCP\_FIN\_RECEIVED SoAd shall close the related socket by calling

The Requirements describe in Chapters 7.1.1 and 7.1.2

⌋()

TCPIP\_UDP\_CLOSED, SoAd shall

related socket connection and

Scenario 1:

2: Main - ONLINE

5: Main - OFFLINE 6: Main - ONLINE

request (3) has been

sessions, close has to win

1: Open

3: Close 4: Open

executed.

related UDP socket connection group and

exception of closing related TcpIp sockets)⌋()

TCPIP\_TCP\_CLOSED or TCPIP\_TCP\_RESET, SoAd shall

<span id="page-25-0"></span>TcpIp\_Close() with parameter abort set FALSE.⌋()

**7.1.3 Socket Connection Open/Close Sequence Remarks**

shall lead to the following intended behavior:

27 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

against open, i.e. open request (4) shall not revoke

Comment: Close request (5) revokes open request (4) and

[SWS\_SoAd\_00597]⌈ Each time a socket connection state changes, SoAd shall notify the upper layer of a socket connection state change with the configured upper layer notification function <Up>\_SoConModeChg() and the new state if SoAdSocketSoConModeChgNotification is set to TRUE for the socket connection.⌋()

[SWS\_SoAd\_00741]⌈Each time a socket connection state changes, SoAd shall notify the upper layer specified by SoAdSocketSoConModeChgNotifUpperLayerRef with the configured upper layer notification function <Up>\_SoConModeChg() and the new state if the optional reference is set for the socket connection.⌋

[SWS\_SoAd\_00598]⌈ Each time the IP address assignment related to a socket connection changes, SoAd shall notify the upper layer of the IP address assignment change with the configured upper layer notification function <Up>\_LocalIpAddrAssignmentChg() and the new address state if SoAdSocketIpAddrAssignmentChgNotification is set to TRUE for the socket

Rational: there is no need for the communication

the close request (3)

Scenario 2:

2: Main - ONLINE

8: Main - OFFLINE 9: Main, no change

(7) revokes (6)

<span id="page-26-0"></span>**7.1.4 Notifications**

(SRS\_Eth\_00058)

connection.⌋()

session as the upper layer

revoked it before it was ever active

1: Open

3: Close 4: Open 5: Close 6: Open 7: Close

28 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00542]⌈ In case of a TCP socket connection the SoAd shall call TcpIp\_TcpTransmit() with SocketId specified in the SocketConnection, the PDU

For the transmission of an upper layer module PDU via an UDP or TCP socket, the SoAd configuration specifies a PDU route which is linked to a socket connection. A PDU route (SoAdPduRoute, SoAdPduRouteDest) describes the route from an upper layer module of the SoAd to the related socket of the TcpIp stack which is described by the socket connection (SoAdSocketConnection, SoAdSocketConnectionGroup). The upper layer module of the SoAd may use the Interface (IF) API or the Transport

[SWS\_SoAd\_00539]⌈ For the transmission of a PDU requested by an upper layer

(1) Identify the related socket connection and PDU route by using the TxPduId

(2) Call the related TcpIp transmit function depending on the connection type if the PDU length > 0 or SoAdPduHeaderEnable is TRUE, otherwise SoAd shall

[SWS\_SoAd\_00738]⌈If development error detection is enabled: In case of a transmit request for a SoAdPduRoute that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16 and the contained SoAdPduRouteDest refers to a socket connection group, SoAd shall raise the development error SOAD\_E\_INV\_METADATA, if the socket connection identified by PduInfoType.MetaDataPtr is not part of the socket connection group of the related

[SWS\_SoAd\_00739]⌈In case of a transmit request for a SoAdPduRoute that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16 and the contained SoAdPduRouteDest refers to a socket connection group, SoAd shall only perform the transmission on the socket connection identified by PduInfoType.MetaDataPtr instead of the whole group.⌋

[SWS\_SoAd\_00540]⌈ In case of a UDP socket connection the SoAd shall (if not specified otherwise) call TcpIp\_UdpTransmit() with SocketId and remote address specified in the SocketConnection and the PDU length specified in the

<span id="page-27-1"></span>Protocol (TP) API for the transmit request and data provision respectively.

<span id="page-27-0"></span>**7.2 PDU Transmission**

**7.2.1 PDU Transmission via IF-API**

provided at SoAd\_IfTransmit().

SoAdPduRouteDest.⌋ (SRS\_Eth\_00124)

SoAd\_IfTransmit()call as TotalLength.⌋()

(SRS\_Eth\_00124)

Skip further processing and return with E\_NOT\_OK.

using the IF-API, the SoAd shall

⌋()

29 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00547]⌈ In case the nPdu feature is used for a socket connection and TriggerMode is set to TRIGGER\_NEVER for the actual PDU (SoAdPduRouteDest),

length specified in the SoAd\_IfTransmit() call, as AvailableLength and

Note: TxPduId identifies a SoAdPduRoute in the SoAd configuration which contains one or more SoAdPduRouteDest container which references to a

[SWS\_SoAd\_00543]⌈ The TcpIp module will retrieve the PDU data within the context of the TcpIp transmit call by using SoAd\_CopyTxData() where the SoAd shall copy

[SWS\_SoAd\_00731]⌈ If SoAd\_IfTransmit was called with PduInfoPtr->SduDataPtr set to NULL\_PTR, SoAd shall use <Up>\_[SoAd][If]TriggerTransmit>() to

[SWS\_SoAd\_00544]⌈ In case of a UDP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][If]TxConfirmation>()) with result set to E\_OK within the next SoAd\_MainFunction() after the latest TcpIp\_UdpTransmit() call returning

[SWS\_SoAd\_00545]⌈ In case of a TCP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][If]TxConfirmation>()) with result set to E\_OK within the SoAd\_TxConfirmation() callback function after all PDU data (from one or

Note: there is only a single confirmation even in case of multiple transmit requests for the same PDU, i.e. in case a further transmit is requested for the same PDU on a TCP socket connection before the last request is completed, there is no separate

[SWS\_SoAd\_00546]⌈ In case SoAdTxUdpTriggerMode is set to TRIGGER\_NEVER for any PDU route (SoAdPduRouteDest) related to a socket connection and all upper layers belonging to the related socket connection have SoAdTxUpperLayerType set to "IF", SoAd shall use the nPdu feature for this socket connection.⌋

<span id="page-28-0"></span>confirmation for the last request, but only a final confirmation for all PDU data.

multiple transmit requests) have been confirmed for transmission.⌋()

**7.2.2 PDU Transmission via IF-API and nPduUdpTxBuffer**

(the requested part of) the PDU to the memory specified by parameter BufPtr.⌋()

ForceRetrieve set to TRUE.⌋()

retrieve the PDU data from the upper layer.⌋()

SoAdSocketConnection

successfully.⌋()

(SRS\_Eth\_00116)

30 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00690]⌈ SoAd shall preserve the order of PDUs transmitted via a socket connection that uses the nPdu feature. Pdus collected on the sender side first shall be extracted and indicated to the receivers on the receiving side first as

SoAd shall store the PDU for the socket connection (instead of calling

[SWS\_SoAd\_00747] ⌈In case the nPdu feature is used for a socket connection and the related PDU parameter SoAdTxPduCollectionSemantics is set to SOAD\_COLLECT\_LAST\_IS\_BEST, SoAd shall only store the transmission request instead of the PDU data. When SoAd needs to provide the PDU data, SoAd shall retrieve the data from the upper layer by calling

[SWS\_SoAd\_00734]⌈ In case the nPdu feature is used for a socket connection, the related PDU parameter SoAdTxPduCollectionSemantics is set to SOAD\_COLLECT\_LAST\_IS\_BEST and the upper layer doesn't provide all the requested data via <Up>\_[SoAd][If]TriggerTransmit() in the context of SoAd\_CopyTxData, SoAd shall abort the transmission and return E\_NOT\_OK.⌋

[SWS\_SoAd\_00548]⌈ In case the nPdu feature is used for a socket connection and TriggerMode is set to TRIGGER\_ALWAYS for the current PDU (SoAdPduRouteDest) and the resulting PDU data and headers don't exceed SoAdSocketnPduUdpTxBufferMin, SoAd shall transmit all PDUs stored for the socket connection (if any) and the current PDU by calling TcpIp\_UdpTransmit().⌋

[SWS\_SoAd\_00685]⌈ In case the nPdu feature is used for a socket connection and TriggerMode is set to TRIGGER\_ALWAYS for the current PDU (SoAdPduRouteDest) and the resulting PDU data and headers would exceed SoAdSocketnPduUdpTxBufferMin, SoAd shall first transmit all PDUs stored for the socket connection (if any) by calling TcpIp\_UdpTransmit() and then the current

[SWS\_SoAd\_00549]⌈In case the nPdu feature is used for a socket connection and TriggerMode is set to TRIGGER\_NEVER for the current PDU (SoAdPduRouteDest) and the resulting PDU data and headers would exceed SoAdSocketnPduUdpTxBufferMin, SoAd shall first transmit all PDUs stored for the socket connection by calling TcpIp\_UdpTransmit() and then store the PDU for

PDU by calling TcpIp\_UdpTransmit() once more.⌋ (SRS\_Eth\_00116)

the socket connection.⌋ (SRS\_Eth\_00116)

well.⌋(SRS\_Eth\_00116)

TcpIp\_UdpTransmit()).⌋ (SRS\_Eth\_00116)

(SRS\_Eth\_00116)

(SRS\_Eth\_00116)

<Up>\_[SoAd][If]TriggerTransmit().⌋ (SRS\_Eth\_00116)

31 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00691]⌈ In case the nPdu feature is used for a socket connection and and all PDUs are configured with SoAdTxPduCollectionSemantics set to SOAD\_COLLECT\_QUEUED, SoAd shall transmit all PDUs individually, also PDUs

[SWS\_SoAd\_00735]⌈ In case the nPdu feature is used for a socket connection and all PDUs are configured with SoAdTxPduCollectionSemantics set to SOAD\_COLLECT\_LAST\_IS\_BEST, SoAd shall only transmit the last instance of each PDU with the same PduId in the sequence their first instances were requested

[SWS\_SoAd\_00736]⌈SoAd shall reject configurations in which the transmit properties (see SoAdTxPduCollectionSemantics) of the PDUs which are assigned to a socket connection are mixed. Furthermore all socket connnections of a socket connection group shall either be refered solely by PDUs with SOAD\_COLLECT\_LAST\_IS\_BEST or solely by PDUs with SOAD\_COLLECT\_QUEUED semantic.⌋ (SRS\_Eth\_00116)

[SWS\_SoAd\_00696]⌈ SoAd shall maintain a nPdu specific timer for each socket

[SWS\_SoAd\_00550]⌈ Within SoAd\_MainFunction() SoAd shall transmit all PDUs stored for a socket connection (if any) by calling TcpIp\_UdpTransmit() if the

[SWS\_SoAd\_00697]⌈ If a PDU with TriggerMode set to TRIGGER\_NEVER with a specific SoAdTxUdpTriggerTimeout get buffered SoAd shall set the nPdu specific timer to the value of SoAdTxUdpTriggerTimeout if the timer is not running or if it

[SWS\_SoAd\_00683]⌈ If a PDU with TriggerMode set to TRIGGER\_NEVER without a specific SoAdTxUdpTriggerTimeout get buffered SoAd shall set the the nPdu specific timer to the value of SoAdSocketUdpTriggerTimeout if the timer is not running or if it is lower than the current nPdu specific timer value.⌋ (SRS\_Eth\_00116)

[SWS\_SoAd\_00684]⌈ SoAd shall stop the nPdu specific timer when the PDUs stored

[SWS\_SoAd\_00737]⌈ For all PDUs that have been stored for a socket connection using the nPdu feature, SoAd shall call the upper layer with the related transmit confirmation function (<Up>\_[SoAd][If]TxConfirmation>()) within the context

is lower than the current nPdu specific timer value. ⌋(SRS\_Eth\_00116)

for the socket connection have been sent⌋ (SRS\_Eth\_00116)

of the SoAd\_MainFunction() and with result set to

with the same PduId.⌋(SRS\_Eth\_00116)

for transmission.⌋ (SRS\_Eth\_00116)

connection using the nPdu feature.⌋(SRS\_Eth\_00116)

nPdu specific timer expired.⌋(SRS\_Eth\_00116)

32 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

(3) Store the TP transmission request for further processing in the SoAd\_Main-

(1) E\_OK if the related TcpIp\_UdpTransmit() call was successful,

<span id="page-31-0"></span>**7.2.3 PDU Transmission via IfRoutingGroupTransmit API**

reason.⌋()

SoAd\_MainFunction().⌋()

SoAd\_MainFunction().⌋()

⌋()

⌋()

TriggerTransmit()and

<Up>\_[SoAd][If]-TriggerTransmit().⌋()

provided at SoAd\_TpTransmit().

<span id="page-31-1"></span>**7.2.4 PDU Transmission via TP-API**

using the TP-API, the SoAd shall

Function().

(2) E\_NOT\_OK if the transmission was not successful or cancelled for any other

[SWS\_SoAd\_00662]⌈ At SoAd\_IfRoutingGroupTransmit() SoAd shall store a trigger transmit request for each SoAdPduRouteDest that contains a reference to the routing group identified by the parameter id for transmission in the

[SWS\_SoAd\_00720]⌈ At SoAd\_IfSpecificRoutingGroupTransmit() SoAd shall store a trigger transmit request for each SoAdPduRouteDest that contains a reference to the routing group identified by the parameter id for transmission on the socket connection identified by the parameter SoConId in the

[SWS\_SoAd\_00665]⌈ In the SoAd\_MainFunction() the SoAd shall check for pending triggered transmit request for SoAdPduRouteDest and identify all related IF-

(1) retrieve the data from the related upper layer by calling <Up>\_[SoAd][If]-

[SWS\_SoAd\_00728]⌈ To trigger PDU data from an upper layer SoAd shall set PduInfoType.SduDataPtr to the location of the buffer where the data shall be copied, set PduInfoType.SduDataLength to the length of this buffer and then call

[SWS\_SoAd\_00551]⌈ For the transmission of a PDU requested by an upper layer

(1) Skip further processing and return with E\_NOT\_OK if the PDU length is 0. (2) Identify the related socket connection and PDU route by using the TxPduId

PDUs. For each identified IF-PDU SoAd shall process as specified below:

(2) transmit the data via the related socket connection.

33 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

The TcpIp module will retrieve PDU data from SoAd within the context of the TcpIp

Note: TxPduId identifies a SoAdPduRoute in the SoAd configuration which contains one or more SoAdPduRouteDest container which references to a

[SWS\_SoAd\_00552]⌈ In the SoAd\_MainFunction() the SoAd shall check for pending TP transmission requests and process a pending request as specified

(1) Query the available amount of data at the upper layer by calling the configurable callback function <Up>\_[SoAd][Tp]CopyTxData() with

(2) Depending on the connection type: retrieve data and call the related TcpIp

(1) retrieve all available data from the upper layer to a SoAd TP transmit buffer via the configurable callback function <Up>\_[SoAd][Tp]CopyTxData() with PduInfoType.SduLength set to the value returned by availableDataPtr of the

(2) call TcpIp\_UdpTransmit() with SocketId and remote address specified in the SocketConnection and the PDU length specified in the SoAd\_TpTransmit() call as TotalLength after all data have been successfully retrieved within one or multiple SoAd main function execution

Note: The required TP buffer size for a socket connection can be derived from the

[SWS\_SoAd\_00652]⌈ If <Up>\_[SoAd][Tp]CopyTxData() return with BUFREQ\_E\_NOT\_OK for a UDP socket connection, SoAd shall immediately terminate the TP transmit session and notify the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][Tp]TxConfirmation>()) with E\_NOT\_OK as result. (Note: the related socket connection is not closed in this

[SWS\_SoAd\_00554]⌈ In case of a TCP socket connection the SoAd shall call TcpIp\_TcpTransmit() with SocketId specified in the SocketConnection, the PDU length set to the value returned by availableDataPtr of the previous call to <Up>\_[SoAd][Tp]CopyTxData() as AvailableLength and ForceRetrieve set to

[SWS\_SoAd\_00553]⌈ In case of a UDP socket connection the SoAd shall

SoAdSocketConnection

PduInfoType.SduLength = 0.

transmit function.

previous call and

length of the related TP PDU(s).

transmit call by using SoAd\_CopyTxData().

cycles.

below:

⌋()

⌋()

case.)⌋()

FALSE.⌋()

34 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00555]⌈ In case of a UDP socket connection the SoAd shall copy (the requested part of) the PDU from the SoAd TP transmit buffer to the memory specified

[SWS\_SoAd\_00556]⌈ In case of a TCP socket connection the SoAd shall forward the request to the related upper layer by calling <Up>\_[SoAd][Tp]CopyTxData() to copy (the requested part of) the PDU to the memory specified by parameter BufPtr

[SWS\_SoAd\_00651]⌈ If <Up>\_[SoAd][Tp]CopyTxData() return with BUFREQ\_E\_NOT\_OK for a TCP socket connection, SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) and

[SWS\_SoAd\_00557]⌈ In case of a UDP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][Tp]TxConfirmation>()) and E\_OK as result within the SoAd\_MainFunction() after TcpIp\_UdpTransmit() returns with TCPIP\_OK.⌋()

[SWS\_SoAd\_00667]⌈ In case of a TCP socket connection configured with SoAdSocketTcpImmediateTpTxConfirmation set to TRUE the SoAd shall call the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][Tp]TxConfirmation>()) and E\_OK as result within the

[SWS\_SoAd\_00670]⌈ In case of a TCP socket connection the SoAd shall call the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][Tp]TxConfirmation>()) and E\_NOT\_OK as result within the SoAd\_MainFunction() after TcpIp\_TcpTransmit() returns with

[SWS\_SoAd\_00558]⌈ In case of a TCP socket connection configured with SoAdSocketTcpImmediateTpTxConfirmation set to FALSE the SoAd shall call the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][Tp]TxConfirmation>()) and E\_OK as result within the SoAd\_TxConfirmation() callback function after all TP PDU data have been

SoAd\_MainFunction() after TcpIp\_TcpTransmit() returns E\_OK.⌋()

(b) close the socket connection in the next SoAd\_MainFunction().⌋()

by parameter BufPtr within SoAd\_CopyTxData().

within SoAd\_CopyTxData().

⌋()

⌋()

E\_NOT\_OK.⌋()

confirmed for transmission.⌋()

35 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00657]⌈In case more than one socket connection belongs to a UDP socket connection group, a UDP socket is shared between all socket connections of

Note: SoAd\_TpTransmit() for a new TP session with the same PDU can be called

**[**SWS\_SoAd\_00197**]**⌈ In case PDU header option is enabled (SoAdPduHeader-Enable is TRUE) for a socket connection and PDU transmission, SoAd shall insert the PDU Header with the configured HeaderId and the actual PDU length directly before the PDU data, i.e. TcpIp\_UdpTransmit() or TcpIp\_TcpTransmit() shall be called with a TotalLength or AvailableLength increased by the PDU Header length, the PDU Header shall be copied before the PDU data to a SoAd UDP transmit buffer (if any) and a memory specified by TcpIp within

**[**SWS\_SoAd\_00198**]** ⌈The SoAd PDU header shall consist of a 4 byte ID field for unique identification of the PDU at the receiver and a 4 byte length field specifying

For the reception of a PDU via an UDP or TCP socket, the SoAd configuration specifies a socket route which refers to a socket connection. A socket route (SoAdSocketRoute, SoAdSocketRouteDest) describes the route from an UDP or TCP socket of the TcpIp stack (which is described by the socket connection (SoAdSocketConnection, SoAdSocketConnectionGroup)) to the related upper layer

The upper layer module of the SoAd may use the Interface (IF) API or the Transport

[SWS\_SoAd\_00562]⌈ For the reception of a message from an UDP or TCP socket and forwarding of the received data as PDU to the related upper layer the SoAd shall (1) Identify the related socket connection and socket routes by using the SocketId

(4) Skip further processing if PDU length is 0 and (SoAdPduHeaderEnable is

(5) Call the upper layer type related reception functions of the configured upper layer module depending on the SoAdRxUpperLayerType specified in

(2) Filter messages according to the message acceptance policy

<span id="page-34-0"></span>within <Up>\_[SoAd][Tp]TxConfirmation>().

SoAd\_CopyTxData() requesting the begin of the PDU data.

<span id="page-34-1"></span>the data length of the PDU. Both in BigEndian byte order.⌋ ( )

**7.3 PDU Header option**

**7.4 PDU Reception**

module of the SoAd.

Protocol (TP) API for PDU reception.

provided at SoAd\_RxIndication()

FALSE or SoAdRxUpperLayerType is TP)

(3) Convert the message into a PDU

SocketRouteDest configuration

⌋ ( )

⌋()

36 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00565]⌈ SoAd shall process TP- and IF-PDUs independently and within

the group and the related socket connection shall be selected according to the best

[SWS\_SoAd\_00563]⌈ In case PDU header option is disabled (SoAdPduHeader-Enable is FALSE) for a socket connection, SoAd shall convert the received UDP or TCP message 1:1 into a PDU within SoAd\_RxIndication(), i.e. each TCP

[SWS\_SoAd\_00709]⌈ If SoAdSocketUdpStrictHeaderLenCheckEnabled is enabled SoAd shall check if the length of the received UDP message does match the accumulated length of all PDUs including their PDU headers prior to forwarding any data to an upper layer. If the their lengths are different SoAd shall silently drop the

[SWS\_SoAd\_00559]⌈ In case PDU header option is enabled (SoAdPduHeaderEnable is TRUE) for a socket connection, SoAd shall convert the

(1) assemble the PDU Header into a SoAd receive buffer if it is fragmented in

(3) select the related socket route according to the received PDU Header ID (SoAdRxPduHeaderId); if no socket route can be found, simply discard the

(4) use the length field of the PDU Header to identify the length of the actual PDU and the start of the next PDU to proceed with (2) until the end of the message is reached. If the remainder is smaller than a PDU Header or the indicated length within the header SoAd shall stop processing and ignore the rest of the message.

[SWS\_SoAd\_00710]⌈ In case no valid PDU data was forwarded to an upper layer and the remote address of the socket connection was overwritten according to [\[SWS\\_SoAd\\_00592\]](#page-22-0) in context of the same SoAd\_RxIndication(), SoAd shall revert the remote address change and set the state of the socket connection back to

[SWS\_SoAd\_00564]⌈ In case of a TCP socket connection the SoAd shall confirm the reception of all data either forwarded to the upper layer or finally handled by SoAd (e.g. discarded data or processed PDU Header) by calling TcpIp\_TcpReceived()

within SoAd\_RxIndication() or SoAd\_MainFunction() respectively.⌋()

each type according to the received order per socket connection.⌋()

message into a PDU within SoAd\_RxIndication() according to the following:

PDU and raise the runtime error SOAD\_E\_INV\_PDUHEADER\_ID.

match algorithm (see [\[SWS\\_SoAd\\_00680\]\)](#page-39-2).⌋()

whole message without forwarding any data.⌋()

(2) extract the PDU Header from the received message

multiple TCP segments

SOAD\_SOCON\_RECONNECT.⌋()

⌋()

segment and UDP message forms a separate PDU.⌋()

37 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

Note: an ongoing TP reception on a socket connection blocks further TP receptions

[SWS\_SoAd\_00566]⌈ SoAd shall preserve the order of received data when using a

[SWS\_SoAd\_00693]⌈ Whenever a PDU or a part of a PDU is received, that has to be stored in a SoAd receive buffer, is larger than the remaining available buffer size

[SWS\_SoAd\_00758] ⌈If the measurement data is enabled (see SoAdGetAndResetMeasurementDataApi), SoAd shall increment the corresponding

[SWS\_SoAd\_00567]⌈ SoAd shall perform the following further actions within the SoAd\_RxIndication() function for reception of a PDU to an upper layer using the

(1) assemble all data of a fragmented IF-PDU into a SoAd receive buffer if PDU

(2) call <Up>\_[SoAd][If]RxIndication() of the related upper layer module (with RxPduId set to the ID specified by the upper layer module for the PDU

Note: IF-PDU fragmentation is only supported for TCP socket connections with PDU Header mode enabled as UDP does not guarantee the message order and TCP

[SWS\_SoAd\_00740]⌈ In case of a reception related to a SoAdSocketRouteDest, that refers to a global PDU structure configured with a MetaDataItem of the type SOCKET\_CONNECTION\_ID\_16, which is contained in a SoAdSocketRoute that refers to a socket connection group, SoAd shall use PduInfoType.MetaDataPtr to provide the socket connection identifier (SoConId) where the PDU was received with

referenced by SoAdRxPduRef) for each completely received PDU

segments are considered as separate PDUs if PDU Header mode is disabled.

<Up>\_[SoAd][If]RxIndication().⌋ (SRS\_Eth\_00124)

(3) dispatch the next IF-PDU (if any) if PDU Header mode is used

measurement data whenever a received PDU is discarded.⌋ (SRS\_Eth\_00131)

on the same socket connection, but does not block any reception of IF-PDUs.

SoAd shall shall raise the runtime error SOAD\_E\_NOBUFS.⌋()

SoAd receive buffer ⌋().

<span id="page-36-0"></span>**7.4.1 PDU Reception via IF-API**

Header is used

IF-API:

⌋()

38 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

Note: SoAd will call <User\_SoAdTp>RxIndication with E\_NOT\_OK in case the socket

<span id="page-37-0"></span>**7.4.2 PDU Reception via TP-API (PDU Header disabled)**

PduInfoType.SduLength = 0.

SoAd\_MainFunction()

connection

processing.

RxData()

with PDU Header mode disabled:

PduInfoType.SduLength = 0.

⌋()

⌋()

with PDU Header mode disabled to an upper layer using the TP-API:

[SWS\_SoAd\_00568]⌈ SoAd shall perform the following further actions within the SoAd\_RxIndication() function for reception of a PDU from a socket connection

(1) if the SoAd receive buffer does not contain any TP data for this socket

(a) Query the available amount of data at the upper layer by calling the configurable callback function <Up>\_[SoAd][Tp]CopyRxData() with

(b) If not all data can be processed (i.e. forwarded to an upper layer or stored in a SoAd receive buffer), discard all received data and skip further

(c) Copy all received data which can be accepted by the upper layer module determined at (a) to the upper layer by calling <Up>\_[SoAd][Tp]Copy-

(d) Copy all remaining data (i.e. data which are received but not delivered to the upper layer) to a SoAd receive buffer for later processing by

(2) if the SoAd receive buffer already contains TP data for this socket connection and is able to store all (newley) received data: copy all received data to the

[SWS\_SoAd\_00569]⌈ In the SoAd\_MainFunction() the SoAd shall process as specified below if the SoAd receive buffer contains TP data for a socket connection

(1) Query the available amount of data at the upper layer by calling the configurable callback function <Up>\_[SoAd][Tp]CopyRxData() with

(2) Copy all data belonging to this socket connection from the SoAd receive buffer which can be accepted by the upper layer module determined at (1) to the

[SWS\_SoAd\_00570]⌈ If <Up>\_[SoAd][Tp]StartOfReception()or <Up>\_[SoAd][Tp]CopyRxData() return with BUFREQ\_E\_NOT\_OK for a socket connection with PDU Header mode disabled, SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) and

SoAd receive buffer for later processing by SoAd\_MainFunction()

upper layer by calling <Up>\_[SoAd][Tp]CopyRxData()

(b) close the socket connection in the next SoAd\_MainFunction().⌋()

connection is disconnected while an active TP reception.

39 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-38-0"></span>**7.4.3 PDU Reception via TP-API (PDU Header enabled)**

upper layer.

and skip further processing

StartOfReception())

SoAd\_MainFunction()

simply discard all data of the PDU.⌋()

⌋()

processing by SoAd\_MainFunction()

with PDU Header mode enabled to an upper layer using the TP-API:

(1) if no TP reception is in progress for the related socket connection

[SWS\_SoAd\_00571]⌈ SoAd shall perform the following further actions within the SoAd\_RxIndication() function for reception of a PDU from a socket connection

(a) After reception of a complete PDU Header, call <Up>\_[SoAd][Tp]StartOfReception() of the related upper layer module with RxPduId set to the ID specified by the upper layer module for the PDU referenced by SoAdRxPduRef, set TpSduLength to the length specified in the PDU Header, and set PduInfoType.SduDataPtr and PduInfoType.SduLength to provide already received PDU data to the

(b) if not all data can be processed (i.e. forwarded to an upper layer or stored in a SoAd receive buffer), discard all received data, call <Up>\_[SoAd][Tp]RxIndication()with the same RxPduId as used at <Up>\_[SoAd][Tp]StartOfReception() and result set to E\_NOT\_OK

(c) call <Up>\_[SoAd][Tp]CopyRxData() of the related upper layer module with the same RxPduId as used at <Up>\_[SoAd][Tp]StartOf-Reception() and PduInfoType.SduDataPtr pointing to the PDU data provided by SoAd\_RxIndication() and PduInfoType.SduLength set to minimum of the received PDU data and the available receive buffer in the upper layer module specified by bufferSizePtr at <Up>\_[SoAd][Tp]-

(d) call <Up>\_[SoAd][Tp]RxIndication() if the complete PDU has been forwarded to the upper layer, otherwise copy all received data which could not be forwarded to the upper layer to a SoAd receive buffer for later

(2) if a TP reception is in progress for the related socket connection and the related SoAd receive buffer is able to store all received data: copy all received data to the related SoAd receive buffer for later processing by

[SWS\_SoAd\_00572]⌈ If <Up>\_[SoAd][Tp]StartOfReception() does not return BUFREQ\_OK for a socket connection with PDU Header mode enabled, SoAd shall

Note: <Up>\_[SoAd][Tp]RxIndication() will not be called for a PDU when

[SWS\_SoAd\_00573]⌈ If <Up>\_[SoAd][Tp]CopyRxData() does not return BUFREQ\_OK for a socket connection with PDU Header mode enabled, SoAd shall terminate the TP receive session, simply discard all data of the PDU and call

<Up>\_[SoAd][Tp]StartOfReception() does not return BUFREQ\_OK.

<Up>\_[SoAd][Tp]RxIndication() with E\_NOT\_OK.⌋()

40 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

Note: If SoAdSocketMsgAcceptanceFilterEnabled is TRUE and the remote address is not specified by the configuration or not yet set via SoAd\_SetRemoteAddr() no

[SWS\_SoAd\_00524]⌈If SoAdSocketMsgAcceptanceFilterEnabled is TRUE, SoAd shall only accept TCP connections or UDP datagrams from remote nodes with a source address that matches the remote address specified in the socket connection (either via configuration parameters SoAdSocketRemoteIpAddress and

SoAdSocketRemotePort or set online with SoAd\_SetRemoteAddr() API).⌋()

[SWS\_SoAd\_00574]⌈ In the SoAd\_Mainfunction() the SoAd shall process as specified below if a TP reception is in progress for a socket connection with PDU

(1) Query the available amount of data at the upper layer by calling the configurable callback function <Up>\_[SoAd][Tp]CopyRxData() with

(2) Copy all data belonging to this socket connection from the SoAd receive buffer which can be accepted by the upper layer module determined at (1) to the

(3) call <Up>\_[SoAd][Tp]RxIndication() if the complete PDU has been

<span id="page-39-2"></span>[SWS\_SoAd\_00680]⌈SoAd shall use the following best match algorithm to select a socket connection of a socket connection group based on a provided (specific)

(1) socket connections that have no (specific or wildcard) remote address set shall

(2) the remote address of the remaining socket connections shall be compared with the provided remote address and the socket connection with the best match according to the following ordered list (item listed earlier has higher priority

forwarded to the upper layer and dispatch the next TP-PDU (if any)

upper layer by calling <Up>\_[SoAd][Tp]CopyRxData()

Header mode enabled:

<span id="page-39-0"></span>⌋()

<span id="page-39-1"></span>⌋()

PduInfoType.SduLength = 0.

**7.5 Best Match Algorithm**

towards items listed later) shall be selected:

(b) IP address match (and wildcard set for port) (c) Port match (and wildcard set for IP address) (d) Wildcards are used for both IP address and port

(e) No match (i.e. no socket connections can be selected)

(a) IP address and port match

**7.6 Message Acceptance Policy**

message is accepted via the socket connection.

remote address:

be ignored

41 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00576]⌈ If SoAd\_TpCancelReceive() or SoAd\_TpCancelTransmit() is called for a PDU where TP reception or TP transmission is not in progress,

SoAd shall ignore the request and return E\_NOT\_OK.⌋()

[SWS\_SoAd\_00525]⌈A remote address matches if both IP address and port match. The IP addresses match if they are identical or if the specified IP address is set to TCPIP\_IPADDR\_ANY (TCPIP\_IP6ADDR\_ANY). The port matches if they are

[SWS\_SoAd\_00582]⌈ For a UDP socket connection of type automatic (i.e. configuration parameter SoAdSocketAutomaticSoConSetup set to TRUE) which uses a wildcard in the configured remote address (i.e. an ANY-String for IP address or port), SoAd shall (a) change the state of the socket connection to SOAD\_SOCON\_RECONNECT and (b) reset the remote address to the configured remote address after a PDU transmission, directly before the related transmit confirmation function is called (or would be called if such a function is not

[SWS\_SoAd\_00644]⌈ For a TCP socket connection of type automatic (i.e. configuration parameter SoAdSocketAutomaticSoConSetup set to TRUE) which uses a wildcard in the configured remote address (i.e. an ANY-String for IP address or port), SoAd shall (a) disable further transmission or reception for this socket connection (i.e. new transmit requests shall be rejected with E\_NOT\_OK and received messages shall simply be discarded) after a PDU transmission, directly before the related transmit confirmation function is called (or would be called if such a function is not configured) and (b) close the socket connection in the next

[SWS\_SoAd\_00527]⌈SoAd shall reset the remote address to the configured remote address (or unset the remote address in case no remote address has been configured) within SoAd\_MainFunction() when a socket connection is closed.⌋()

[SWS\_SoAd\_00635]⌈ If SoAdSocketMsgAcceptanceFilterEnabled is FALSE, SoAd

[SWS\_SoAd\_00575]⌈ SoAd shall store a cancellation request when called with SoAd\_TpCancelReceive() and SoAd\_TpCancelTransmit(), but handle the request only in the SoAd\_MainFunction() respecting the connection loss and

<span id="page-40-0"></span>shall accept all TCP connection or UDP datagrams from remote nodes.⌋()

identical or if the specified port is set to TCPIP\_PORT\_ANY.⌋()

configured).⌋()

SoAd\_MainFunction().⌋()

**7.7 TP PDU Cancelation**

recovery policy. ⌋()

42 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00762]⌈ If the function SoAd\_ReleaseRemoteAddr() resets the remote address of a socket connection to a configured remote address containing wildcards and socket connection is in mode SOAD\_SOCON\_ONLINE, SoAd shall change the

<span id="page-41-0"></span>**7.8 Disconnection and recovery**

transmission.⌋()

reception.⌋()

SoAdSocketTcpInitiate.⌋()

(SRS\_Eth\_00085)

[SWS\_SoAd\_00577]⌈ Within SoAd\_MainFunction(), SoAd shall close the socket connection for any communication cancelation request related to an active TP

[SWS\_SoAd\_00581]⌈ Within SoAd\_MainFunction(), SoAd shall close the socket connection for any communication cancelation request related to an active TP

[SWS\_SoAd\_00586]⌈ SoAd shall automatically reestablish a socket connection which is in the connection state SOAD\_SOCON\_RECONNECT within SoAd\_MainFunction() - independent of the configuration parameter SoAdSocket-AutomaticSoConSetup, i.e. connection shall be reestablished even if the parameter is set to FALSE. Reconnection shall be done by considering configuration parameter

[SWS\_SoAd\_00587]⌈ SoAd shall return E\_NOT\_OK for TP-PDU Tx requests

[SWS\_SoAd\_00694]⌈ If a UDP socket connection is configured with a SoAdSocketUdpAliveSupervisionTimeout and the remote address was overwritten, as described in [\[SWS\\_SoAd\\_00592\],](#page-22-0) the alive supervision timer for this socket connection shall be started with the value specified by the configuration

[SWS\_SoAd\_00742] ⌈If a UDP socket connection is configured with a SoAdSocketUdpAliveSupervisionTimeout and a datagram is received that passes the message acceptance filter, the timer shall be restarted with the value specified by the configuration parameter SoAdSocketUdpAliveSupervisionTimeout.⌋

[SWS\_SoAd\_00695]⌈ If a UDP socket connection is configured with a SoAdSocketUdpAliveSupervisionTimeout, the alive supervision timer runs out

(a) change the state of the socket connection to SOAD\_SOCON\_RECONNECT,

(c) reset the remote address to the configured remote address at

and the remote address was not set by the upper layer, SoAd shall

(b) deactive the alive supervision timer and

SoAd\_MainFunction().⌋(SRS\_Eth\_00085)

parameter SoAdSocketUdpAliveSupervisionTimeout.⌋ (SRS\_Eth\_00085)

received at SoAd\_TpTransmit() within connection reestablishment.⌋()

43 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00761] ⌈If SoAd\_EnableSpecificRouting() is called with SoConId belonging to a SocketConnectionGroup and for a SoAdRoutingGroup that

them as if they were separate SoAdRoutingGroups. ⌋ ()

mode of the socket connection to SOAD\_SOCON\_RECONNECT.⌋(

To selectively enable/disable the routing of PDUs from or to socket connections

[SWS\_SoAd\_00601]⌈ SoAd shall maintain the state of each configured routing group and activate or deactivate the state at initialization depending on the configuration

[SWS\_SoAd\_00721]⌈ For RoutingGroups that are referenced by a SoAdPduRouteDest that refers to a SocketConnectionGroup SoAd shall maintain independent states for each SocketConnection that is part of the referenced SocketConnectionGroup and handle them as if they were separate

[SWS\_SoAd\_00560]⌈ If SoAd\_IfTransmit() is called with TxPduId specifying a SoAdPduRouteDest which belongs only to inactive RoutingGroups, SoAd shall always skip the transmission for this SoAdPduRouteDest and shall consider the transmission as successful unless all SoAdPduRouteDest of a SoAdPduRoute belong only to inactive RoutingGroups. In the latter case SoAd shall return

[SWS\_SoAd\_00561]⌈ If SoAd\_TpTransmit() is called with TxPduId specifying a SoAdPduRouteDest which belongs only to inactive RoutingGroups, SoAd shall always skip the transmission for this SoAdPduRouteDest and shall consider the transmission as successful unless all SoAdPduRouteDest of a SoAdPduRoute belong only to inactive RoutingGroups. In the latter case SoAd shall return

[SWS\_SoAd\_00600]⌈ If a PDU is received according to SoAdSocketRouteDest

which belongs only to inactive RoutingGroups, SoAd shall simply discard the PDU.⌋()

[SWS\_SoAd\_00760] ⌈For SoAdRoutingGroups that are referenced by a SoAdSocketRouteDest that belongs to a SoAdSocketRoute referring to a SocketConnectionGroup, SoAd shall maintain independent states for each socket connection that is part of the referenced SoAdSocketConnectionGroup and handle

routing groups are defined and can be controlled by the upper layer of the SoAd.

<span id="page-42-0"></span>SRS\_Eth\_00085)

RoutingGroups.⌋()

E\_NOT\_OK.⌋()

E\_NOT\_OK.⌋()

**7.9 Routing Groups**

parameter SoAdRoutingGroupIsEnabledAtInit.⌋()

44 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

as well as buffers for data which can (or should) not be forwarded to TcpIp.⌋()

[SWS\_SoAd\_00505]⌈The SoAd shall provide sufficient buffers to store received data which can't be forwarded to the upper layer within the context of SoAd\_RxIndication

is referenced by a SoAdSocketRouteDest that belongs to a SoAdSocketRoute referring to the same SocketConnectionGroup and that contains more than one SoAdSocketRouteDest, SoAd shall only enable the independent state for the socket

(1) the same SoAdSocketRouteDest is not active for any other socket connection of the same SocketConnectionGroup (i.e. SoAdSocketRouteDest is not already

(2) no SoAdRoutingGroup is enabled on the socket connection which is referenced by another SoAdSocketRouteDest of the same SoAdSocketRoute (i.e. the socket connection is not mapped to another SoAdSocketRouteDest of the same

Note: activation/deactivation of a routing group only affects new PDUs, i.e. PDUs which are already in an active reception or transmission process by an upper layer (e.g. long TP-PDU which is received via a multiple CopyRxData calls) are not

[SWS\_SoAd\_00602]⌈ SoAd shall support more than one SoAdPduRouteDest per SoAdPduRoute for upper layers of If-type, i.e. a single IF-PDU can be transmitted via

[SWS\_SoAd\_00722]⌈ SoAd shall handle SoAdPduRoutes with SoAdPduRouteDests refering to a SocketConnectionGroup as if they were separate SoAdPduRouteDests

[SWS\_SoAd\_00648]⌈ If a transmit request on any of multiple socket connections

[SWS\_SoAd\_00647]⌈ In case of multiple socket connections, SoAd shall call the upper layer with the configured transmit confirmation function (<Up>\_[SoAd][If]TxConfirmation>()) with result set to E\_OK only once after

returns E\_NOT\_OK, SoAd shall return E\_NOT\_OK at SoAd\_IfTransmit().⌋()

mapped to another socket connection) and

Otherwise, E\_NOT\_OK shall be returned. ⌋ ()

refering to each SocketConnection of this Group.⌋()

<span id="page-43-1"></span>transmission on all related socket connections succeded.⌋()

connection if:

<span id="page-43-0"></span>affected.

**7.10PDU fan-out**

multiple socket connections.⌋()

**7.11Buffer handling**

SoAdSocketRoute).

45 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00599]⌈ The SoAd shall provide sufficient buffers to store data which temporarily can't be forwarded to TcpIp, e.g. SoAd UDP TP transmit buffers or

UdpTxBuffer, nPduUdpTxBuffer.⌋()

46 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

The following table lists development error IDs the SoAd shall use for reporting of

This section describes how the SoAd module has to manage the error classes that

For further details regarding the error classification please refer to Chapter 7.2. "Error

[SWS\_SoAd\_00763]⌈ If security event reporting has been enabled for the SoAd module (SoAdEnableSecurityEventReporting = true) the respective security events shall be reported to the IdsM via the interfaces defined in

The following table lists the security events which are standardized for the

*Name Description ID*

SoAd dropped a PDU. The PDU violates stack configuration and was received via a TCP socket. <sup>5</sup>

SoAd dropped a PDU. The PDU violates stack configuration and was received via a UDP socket. <sup>6</sup>

SoAd dropped a message. The message contains at least one PDU which violates stack configuration and was received via a UDP socket. The violation relates to the length of the PDUs compared to the overall

SoAd received a UDP message which violates stack configuration and was dropped. No suitable socket connection matching to configuration

SoAd rejected a TCP connection. The connection request violates stack configuration. <sup>9</sup>

<span id="page-45-0"></span>**7.12Security Events**

**[SWS\_SoAd\_00764]**⌈

SOAD\_SEV\_DROP\_ PDU\_RX\_TCP

SOAD\_SEV\_DROP\_ PDU\_RX\_UDP

SOAD\_SEV\_DROP\_ MSG\_RX\_UDP\_

SOAD\_SEV\_DROP\_ MSG\_RX\_UDP\_

**7.13Error classification**

**7.13.1 Development Errors**

**[SWS\_SoAd\_00101]**⌈

LENGTH

SOCKET

⌋()

SOAD\_SEV\_ REJECTED\_TCP\_ CONNECTION

AUTOSAR\_SWS\_BSWGeneral [\[16\].](#page-11-2)⌋(RS\_Ids\_00810)

length of the message.

<span id="page-45-1"></span>Context data is not provided by the SoAdmodule for the security events.

<span id="page-45-2"></span>Handling" in the *General Specification of Basic Software Modules* [\[16\].](#page-11-2)

was found.

may occur during the life cycle of this basic software.

development errors to the Default Error Tracer:

SoAdmodule together with their trigger conditions:

AUTOSAR CP R20-11

7

8

47 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

*Type of error Related error code Error value*

API service called before initializing the module SOAD\_E\_UNINIT 0x01

API service called with NULL pointer SOAD\_E\_PARAM\_POINTER 0x02

Invalid argument SOAD\_E\_INV\_ARG 0x03

Invalid PDU ID SOAD\_E\_INV\_PDUID 0x06

Invalid socket address SOAD\_E\_INV\_SOCKETID 0x07

Invalid configuration set selection SOAD\_E\_INIT\_FAILED 0x08

Invalid meta data SOAD\_E\_INV\_METADATA 0x09

The following table lists runtime error IDs the SoAd shall use for reporting of runtime

*Type of error Related error code Error value*

No buffer space available SOAD\_E\_NOBUFS 0x04

Unknown PduHeader ID SOAD\_E\_INV\_PDUHEADER\_ID 0x05

<span id="page-46-0"></span>⌋()

<span id="page-46-1"></span>⌋()

**7.13.2 Runtime Errors**

**[SWS\_SoAd\_00759]**⌈

**7.13.3 Transient Faults**

<span id="page-46-2"></span>There are no transient faults.

**7.13.4 Production Errors**

<span id="page-46-3"></span>There are no production errors.

**7.14 Version checking**

**7.13.5 Extended Production Errors**

<span id="page-46-4"></span>There are no extended production errors.

errors to the Default Error Tracer:

48 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

49 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-48-0"></span>**8 API specification**

The following types shall be imported by the SoAd from the modules given:

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TPParameterType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_IpAddrAssignmentType

TcpIp.h TcpIp\_IpAddrStateType

TcpIp.h TcpIp\_LocalAddrIdType

TcpIp.h TcpIp\_ParamIdType

TcpIp.h TcpIp\_ProtocolType

TcpIp.h TcpIp\_ReturnType

TcpIp.h TcpIp\_SockAddrType

TcpIp.h TcpIp\_SocketIdType

TcpIp.h TcpIp\_StateType

TcpIp.h TcpIp\_EventType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

*Module Header File Imported Type*

<span id="page-48-1"></span>**8.1 Imported types**

**[SWS\_SoAd\_00503]**⌈

ComStack\_Types

Std

TcpIp

⌋()

50 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-49-0"></span>**8.2 Type definitions**

<span id="page-49-1"></span>**8.2.1 SoAd\_SoConIdType**

*Name* SoAd\_SoConIdType

*Basetype Variation*

*Range* 0..<SoAdSoConMax> 0..<SoAdSoConMax> Zero-based integer number

specified by configuration parameter SoAdSoConMax.

*Description* type to specify the state of a SoAd socket connection.

SoCon identifier type for unique identification of a SoAd socket connection. The size of this type depends on the maximum number of socket connections which is

SOAD\_SOCON\_ONLINE -- --

SOAD\_SOCON\_RECONNECT -- --

SOAD\_SOCON\_OFFLINE -- --

uint16 --

uint8 --

**[SWS\_SoAd\_00518]**⌈

*Kind* Type

*Derived from*

*Description*

*Available* 

<span id="page-49-2"></span>⌋()

*Range*

<span id="page-49-3"></span>⌋()

*via* SoAd.h

**[SWS\_SoAd\_00512]**⌈

**8.2.2 SoAd\_SoConModeType**

*Kind* Enumeration

*Available via* SoAd.h

**[SWS\_SoAd\_00519]**⌈

*Kind* Type

**8.2.3 SoAd\_RoutingGroupIdType**

*Name* SoAd\_RoutingGroupIdType

*Name* SoAd\_SoConModeType

51 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

TCP 0x01 Measurement index of dropped PDUs caused by

SOAD\_MEAS\_DROP\_ 0x02 Measurement index of dropped PDUs caused by

invalid destination TCP-Port

*Derived from*

*Description*

*Available* 

*Elements*

*Available* 

⌋()

<span id="page-50-0"></span>⌋()

*via* SoAd.h

**8.2.4 SoAd\_ConfigType**

*Name* SoAd\_ConfigType

implementation specific

specific.

*Description* Configuration data structure of the SoAd module.

*Type* --

<span id="page-50-1"></span>**8.2.5 SoAd\_MeasurementIdxType**

*Name* SoAd\_MeasurementIdxType

SOAD\_MEAS\_DROP\_

**[SWS\_SoAd\_00210]**⌈

*Kind* Structure

*via* SoAd.h

**[SWS\_SoAd\_91010]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Basetype Variation*

configuration parameter SoAdRoutingGroupMax.

0..<SoAdRoutingGroup

RoutingGroup identifier type for unique identification of a SoAd routing group. The size of this type depends on the maximum number of routing groups which is specified by

*Comment* The content of the configuration data structure is implementation

Max>

uint16 --

uint8 --

*Range* 0..<SoAdRoutingGroup Max>

AUTOSAR CP R20-11

Zero-based integer

number

52 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

UDP invalid destination UDP-Port

0x7F reserved by AUTOSAR

EF Vendor specific range

SOAD\_MEAS\_ALL 0xFF represents all measurement indexes

FE reserved by AUTOSAR (future use)

0x03-

0x80-0x

0xF0-0x

SOAD\_MEAS\_ RESERVED\_1

SOAD\_MEAS\_ RESERVED\_2

SOAD\_MEAS\_ RESERVED\_3

*Available* 

⌋()

*via* SoAd.h

*Description* Index to select specific measurement data

53 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Parameters (in)* SoAdConfigPtr Pointer to the configuration data of the SoAd module.

const SoAd\_ConfigType\* SoAdConfigPtr

<span id="page-52-0"></span>**8.3 Function definitions**

**8.3.1.1 SoAd\_GetVersionInfo**

*Service Name* SoAd\_GetVersionInfo

)

*Description* Returns the version information.

void SoAd\_Init (

void SoAd\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_SoAd\_00096]**⌈

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* SoAd.h

**8.3.1.2 SoAd\_Init**

**[SWS\_SoAd\_00093]**⌈

*Service Name* SoAd\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

<span id="page-52-1"></span>**8.3.1 General**

*Syntax*

⌋()

*Syntax*

54 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

SoAd\_Init shall store the access to the configuration structure for subsequent API

[SWS\_SoAd\_00723]⌈ SoAd\_Init() initializes all global variables of a Socket Adaptor instance and puts all socket connections into the state

If development error detection is enabled: SoAd\_Init() shall check the parameter SoAdConfigPtr for containing a valid configuration. If the check fails,

SoAd\_Init() shall raise the development error SOAD\_E\_INIT\_FAILED. ⌋ ( )

Std\_ReturnType SoAd\_IfTransmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

PduIdType TxPduId,

*Parameters (out)* None

*Return value* None

*Available via* SoAd.h

SOAD\_SOCON\_OFFLINE.⌋()

**[**SWS\_SoAd\_00216**]** ⌈

<span id="page-53-0"></span>**8.3.2 Normal Operation**

**8.3.2.1 SoAd\_IfTransmit**

*Service Name* SoAd\_IfTransmit

)

**[SWS\_SoAd\_00091]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

**[**SWS\_SoAd\_00211**]** ⌈

⌋()

calls. ⌋ ( )

*Description* Initializes the Socket Adaptor.

E\_OK: Transmit request has been accepted.

If development error detection is enabled: SoAd\_IfTransmit() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_IfTransmit()

If development error detection is enabled: SoAd\_IfTransmit() shall check parameter TxPduId for being valid. If the check fails, SoAd\_IfTransmit() shall

[SWS\_SoAd\_00732]⌈ SoAd shall only consider PduInfoPtr->SduDataPtr set to NULL\_PTR as valid if SoAdIfTriggerTransmit is set to TRUE for the respective upper

[SWS\_SoAd\_00653]⌈ The service SoAd\_IfTransmit() shall skip the transmit request and return E\_NOT\_OK if there is already an IF or TP transmission ongoing

Note: An IF transmission is considered as ongoing until SoAd\_IfTransmit returns. A TP transmission is considered as ongoing until SoAd calls

Std\_ReturnType SoAd\_IfRoutingGroupTransmit (

SoAd\_RoutingGroupIdType id

E\_NOT\_OK: Transmit request has not been accepted.

55 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*(in)* id routing group identifier indirectly specifying PDUs to be transmitted

(after requesting the newest data from the related upper layer).

*Return value* Std\_Return-

*Available via* SoAd.h

**[**SWS\_SoAd\_00213**]** ⌈

**[**SWS\_SoAd\_00214**]** ⌈

layer.⌋ (SRS\_BSW\_00337)

<Up>\_[SoAd][Tp]TxConfirmation.

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

**[SWS\_SoAd\_00656]**⌈

*[hex]* 0x1D

*Syntax*

*Service ID* 

*Parameters* 

**8.3.2.2 SoAd\_IfRoutingGroupTransmit**

*Service Name* SoAd\_IfRoutingGroupTransmit

⌋()

Type

*Description* Requests transmission of a PDU.

shall raise the development error SOAD\_E\_UNINIT.⌋ ( )

raise the development error SOAD\_E\_INV\_PDUID.⌋ ( )

on the related socket identified by TxPduId.⌋()

56 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

the PDUs shall be transmitted

id routing group identifier indirectly specifying PDUs to be transmitted

SoConId socket connection index specifying the socket connection on which

(after requesting the newest data from the related upper layer).

Std\_ReturnType SoAd\_IfSpecificRoutingGroupTransmit (

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* SoAd.h

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00711]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x1f

ReturnType

raise the development error SOAD\_E\_UNINIT.⌋()

**8.3.2.3 SoAd\_IfSpecificRoutingGroupTransmit**

*Service Name* SoAd\_IfSpecificRoutingGroupTransmit

 SoAd\_RoutingGroupIdType id, SoAd\_SoConIdType SoConId

Result of operation

requesting the data from the related upper layer.

E\_OK The request was successful

[SWS\_SoAd\_00661]⌈ If development error detection is enabled: SoAd\_IfRoutingGroupTransmit() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_IfRoutingGroupTransmit() shall

[SWS\_SoAd\_00658]⌈ If development error detection is enabled: SoAd\_IfRoutingGroupTransmit() shall check parameter id for being valid (i.e. id refers a routing group that has configuration parameter SoAdRoutingGroupTxTriggerable set to TRUE). If the check fails, SoAd\_IfRoutingGroupTransmit() shall raise the development error

*Description* Triggers the transmission of all If-TxPDUs identified by the parameter id after

E\_NOT\_OK The request was not successful.

57 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

Std\_ReturnType SoAd\_TpTransmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

PduIdType TxPduId,

E\_OK The request was successful.

[SWS\_SoAd\_00712]⌈ If development error detection is enabled: SoAd\_IfSpecificRoutingGroupTransmit() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_IfSpecificRoutingGroupTransmit() shall raise the development error

[SWS\_SoAd\_00713]⌈ If development error detection is enabled: SoAd\_IfSpecificRoutingGroupTransmit() shall check parameter id for being valid (i.e. id refers a routing group that has configuration parameter SoAdRoutingGroupTxTriggerable set to TRUE). If the check fails, SoAd\_IfSpecificRoutingGroupTransmit() shall raise the development error

E\_NOT\_OK The request was not successful.

Triggers the transmission of all If-TxPDUs identified by the parameter id on the socket connection specified by SoConId after requesting the data from the related

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00105]**⌈

*Service ID [hex]* 0x53

*Parameters* None

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax*

**8.3.2.4 SoAd\_TpTransmit**

*Service Name* SoAd\_TpTransmit

)

*Return value* Std\_Return-

Type

upper layer.

E\_OK: Transmit request has been accepted.

If development error detection is enabled: SoAd\_TpTransmit() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_TpTransmit()

If development error detection is enabled: SoAd\_TpTransmit() shall check parameter TxPduId for being valid. If the check fails, SoAd\_TpTransmit() shall

[SWS\_SoAd\_00650]⌈ The service SoAd\_TpTransmit() shall skip the transmit request and return E\_NOT\_OK if there is already an IF or TP transmission ongoing

Note: No TxConfirmation is required when SoAd\_TpTransmit() failed.

Std\_ReturnType SoAd\_TpCancelTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

E\_NOT\_OK: Transmit request has not been accepted.

58 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*(inout)*

⌋()

*Parameters (out)* None

*Available via* SoAd.h

**[**SWS\_SoAd\_00224**]** ⌈

**[**SWS\_SoAd\_00237**]** ⌈

*Return value* Std\_Return-

Type

*Description* Requests transmission of a PDU.

shall raise the development error SOAD\_E\_UNINIT. ⌋ ( )

raise the development error SOAD\_E\_INV\_PDUID. ⌋ ( )

on the related socket identified by TxPduId.⌋()

<span id="page-57-0"></span>**8.3.3 Transmit/Receive Cancelation API**

**8.3.3.1 SoAd\_TpCancelTransmit**

*Service Name* SoAd\_TpCancelTransmit

)

PduIdType TxPduId

**[SWS\_SoAd\_00522]**⌈

*Service ID [hex]* 0x54

*Sync/Async* Synchronous

*Syntax*

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

[SWS\_SoAd\_00605]⌈ If development error detection is enabled: SoAd\_TpCancelTransmit() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_TpCancelTransmit() shall raise the

[SWS\_SoAd\_00606]⌈ If development error detection is enabled: SoAd\_TpCancelTransmit() shall check parameter TxPduId for being valid. If the check fails, SoAd\_TpCancelTransmit() shall raise the development error

Std\_ReturnType SoAd\_TpCancelReceive (

module.

communication module.

59 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

destination module.

E\_OK: Cancellation was executed successfully by the

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SoAd.h

SOAD\_E\_INV\_PDUID.⌋()

**[SWS\_SoAd\_00521]**⌈

*Service ID [hex]* 0x4c

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

**8.3.3.2 SoAd\_TpCancelReceive**

*Service Name* SoAd\_TpCancelReceive

)

PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

Type

development error SOAD\_E\_UNINIT.⌋()

E\_NOT\_OK: Cancellation was rejected by the destination

module.

Std\_ReturnType SoAd\_GetSoConId (

SoAd\_SoConIdType\* SoConIdPtr

PduIdType TxPduId,

transport protocol module.

*Available via* SoAd.h

<span id="page-59-0"></span>SOAD\_E\_INV\_PDUID.⌋()

**8.3.4.1 SoAd\_GetSoConId**

*Service Name* SoAd\_GetSoConId

)

**[SWS\_SoAd\_00509]**⌈

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

Type

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

development error SOAD\_E\_UNINIT.⌋()

**8.3.4 Information and Control API**

⌋()

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer

[SWS\_SoAd\_00607]⌈ If development error detection is enabled: SoAd\_TpCancelReceive() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_TpCancelReceive() shall raise the

[SWS\_SoAd\_00608]⌈ If development error detection is enabled: SoAd\_TpCancelReceive() shall check parameter RxPduId for being valid. If the check fails, SoAd\_TpCancelReceive() shall raise the development error

60 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*(out)* SoConIdPtr Pointer to memory receiving the socket connection index asked for.

E\_OK The request was successful

E\_NOT\_OK The request was not successful

Result of operation

*Parameters (in)* TxPduId Transmit PduId specifying the SoAd socket connection for which

the socket connection index shall be returned.

61 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

E\_OK The request was successful

E\_NOT\_OK The request was not successful.

*Parameters (in)* SoConId socket connection index specifying the socket connection which

shall be opened

Result of operation

*Description* This service opens the socket connection specified by SoConId.

*Description* Returns socket connection index related to the specified TxPduId.

[SWS\_SoAd\_00609]⌈ If development error detection is enabled: SoAd\_GetSoConId() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_GetSoConId() shall raise the development error

[SWS\_SoAd\_00724]⌈ In case SoAd\_GetSoConId() is called with a TxPduId related to a SoAdPduRoute with a fan-out (i.e. multiple SoAdPduRouteDest specified), SoAd\_GetSoConId() shall skip further processings and return

[SWS\_SoAd\_00610]⌈ If development error detection is enabled: SoAd\_GetSoConId() shall check parameter TxPduId for being valid. If the check fails, SoAd\_GetSoConId() shall raise the development error

> Std\_ReturnType SoAd\_OpenSoCon ( SoAd\_SoConIdType SoConId

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

E\_NOT\_OK.⌋()

SOAD\_E\_INV\_PDUID.⌋()

**[SWS\_SoAd\_00510]**⌈

*Service ID [hex]* 0x08

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

**8.3.4.2 SoAd\_OpenSoCon**

*Service Name* SoAd\_OpenSoCon

)

⌋()

62 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

E\_NOT\_OK The request was not successful.

E\_OK The request was successful

SoConId socket connection index specifying the socket connection which shall

TRUE: socket connection will immediately be terminated. FALSE: socket connection will be terminated if no other upper layer is using

[SWS\_SoAd\_00615]⌈ If development error detection is enabled: SoAd\_OpenSoCon() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_OpenSoCon() shall raise the development error

[SWS\_SoAd\_00611]⌈ If development error detection is enabled: SoAd\_OpenSoCon() shall check parameter SoConId for being valid. If the check fails, SoAd\_OpenSoCon() shall raise the development error SOAD\_E\_INV\_ARG.⌋()

[SWS\_SoAd\_00528]⌈ If development error detection is enabled: In case SoAd\_OpenSoCon() is called for a socket connection with configuration parameter SoAdSocketAutomaticSoConSetup set to "TRUE" the development error

> Std\_ReturnType SoAd\_CloseSoCon ( SoAd\_SoConIdType SoConId,

> > be closed

this socket connection.

Result of operation

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG shall be raised.⌋()

**8.3.4.3 SoAd\_CloseSoCon**

*Service Name* SoAd\_CloseSoCon

)

*Sync/Async* Asynchronous

abort

Std\_- Return-Type

*Reentrancy* Reentrant

boolean abort

**[SWS\_SoAd\_00511]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x09

⌋()

63 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

socket connection index specifying the socket connection for which the

Ptr Pointer to memory where the socket connection state shall be stored.

*Description* This service closes the socket connection specified by SoConId.

[SWS\_SoAd\_00616]⌈ If development error detection is enabled: SoAd\_CloseSoCon() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_CloseSoCon() shall raise the development error

[SWS\_SoAd\_00612]⌈ If development error detection is enabled: SoAd\_CloseSoCon() shall check parameter SoConId for being valid. If the check fails, SoAd\_CloseSoCon() shall raise the development error SOAD\_E\_INV\_ARG.⌋()

[SWS\_SoAd\_00529]⌈ If development error detection is enabled: In case SoAd\_CloseSoCon() is called for a socket connection with configuration parameter SoAdSocketAutomaticSoConSetup set to "TRUE" the development error

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG shall be raised.⌋()

**8.3.4.4 SoAd\_GetSoConMode**

*Service Name* SoAd\_GetSoConMode

)

Id

Mode

void SoAd\_GetSoConMode ( SoAd\_SoConIdType SoConId, SoAd\_SoConModeType\* ModePtr

state shall be returned.

*Description* Returns current state of the socket connection specified by SoConId.

**[SWS\_SoAd\_91001]**⌈

*Service ID [hex]* 0x22

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* SoCon

*(inout)* None

*Return value* None

*Available via* SoAd.h

*Parameters* 

*Parameters* 

*(out)*

*Syntax*

⌋()

64 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

E\_OK: The request has been accepted

*Description* By this API service the local IP address assignment which shall be used for the

socket connection specified by SoConId is initiated.

E\_NOT\_OK: The request has not been accepted

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* SoAd.h

*(in)*

*[hex]* 0x0A

**8.3.4.5 SoAd\_RequestIpAddrAssignment**

*Name* SoAd\_RequestIpAddrAssignment

uint8 Netmask,

SoAd\_SoConIdType SoConId,

TcpIp\_IpAddrAssignmentType Type,

Std\_ReturnType SoAd\_RequestIpAddrAssignment (

const TcpIp\_SockAddrType\* LocalIpAddrPtr,

const TcpIp\_SockAddrType\* DefaultRouterPtr

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

Type Type of IP address assignment which shall be initiated.

IP address shall be set

SoConId Socket connection index specifying the socket connection for which the

the EthIf controller indirectly specified via SoConId. Note: This parameter is only used in case the parameter Type is set to TCPIP\_ IPADDR\_ASSIGNMENT\_STATIC, can be set to NULL\_PTR otherwise.

Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC.

STATIC, can be set to NULL\_PTR otherwise.

Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation. Note: This parameter is only used in case the parameter

Pointer to structure containing the IP address of the default router (gateway) which shall be assigned. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_

Pointer to structure containing the IP address which shall be assigned to

**[SWS\_SoAd\_00520]**⌈

)

*Sync/Async* Asynchronous

LocalIp AddrPtr

Netmask

Default RouterPtr

Std\_- Return-Type

65 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00618]⌈ If development error detection is enabled: SoAd\_ReleaseIpAddrAssignment() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_ReleaseIpAddrAssignment()

[SWS\_SoAd\_00613]⌈ If development error detection is enabled: SoAd\_RequestIpAddrAssignment() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_RequestIpAddrAssignment()

[SWS\_SoAd\_00617]⌈ If development error detection is enabled, SoAd\_RequestIpAddrAssignment() shall check parameter SoConId for being valid. If the check fails, SoAd\_RequestIpAddrAssignment() shall raise the

Std\_ReturnType SoAd\_ReleaseIpAddrAssignment (

*Parameters (in)* SoConId socket connection index specifying the socket connection for

*Description* By this API service the local IP address assignment used for the socket connection specified by SoConId is released.

which the IP address shall be released

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

shall raise the development error SOAD\_E\_UNINIT.⌋()

development error SOAD\_E\_INV\_ARG.⌋()

**8.3.4.6 SoAd\_ReleaseIpAddrAssignment**

*Service Name* SoAd\_ReleaseIpAddrAssignment

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

SoAd\_SoConIdType SoConId

**[SWS\_SoAd\_00536]**⌈

*Service ID [hex]* 0x0B

*(inout)* None

*(out)* None

*Available via* SoAd.h

*Return value* Std\_Return-

Type

shall raise the development error SOAD\_E\_UNINIT.⌋()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

⌋()

66 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00621]⌈ If development error detection is enabled: SoAd\_GetLocalAddr() shall check that the service SoAd\_Init was previously

[SWS\_SoAd\_00619]⌈ If development error detection is enabled: SoAd\_ReleaseIpAddrAssignment() shall check parameter SoConId for being valid. If the check fails, SoAd\_ReleaseIpAddrAssignment() shall raise the

Std\_ReturnType SoAd\_GetLocalAddr (

TcpIp\_SockAddrType\* LocalAddrPtr,

(INET or INET6).

Result of operation

E\_OK The request was successful

TcpIp\_SockAddrType\* DefaultRouterPtr

*(in)* SoConId socket connection index representing the SoAd socket connection for

which the actual local IP address shall be obtained.

Pointer to a struct where the local address (IP address and port) is stored. The struct member domain shall be set by the caller of the API to the desired TcpIp\_DomainType and it shall be ensured by the caller that the struct is large enough to store an address of the selected type

Pointer to struct where the IP address of the default router (gateway) is stored (struct member "port" is not used and of arbitrary value). The

Pointer to memory where Network mask of IPv4 address or address

struct must be of the same type and size as LocalAddrPtr.

prefix of IPv6 address in CIDR Notation is stored

E\_NOT\_OK The request was not successful.

*Description* Retrieves the local address (IP address and port) actually used for the SoAd socket connection specified by SoConId, the netmask and default router

SoAd\_SoConIdType SoConId,

uint8\* NetmaskPtr,

development error SOAD\_E\_INV\_ARG.⌋()

**8.3.4.7 SoAd\_GetLocalAddr**

*Name* SoAd\_GetLocalAddr

)

*Sync/Async* Synchronous

LocalAddr Ptr

Default RouterPtr

Netmask Ptr

Std\_- Return-Type

*Reentrancy* Reentrant

**[SWS\_SoAd\_00506]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* SoAd.h

*(out)*

⌋()

*[hex]* 0x0C

67 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00623]⌈ If development error detection is enabled: SoAd\_GetPhysAddr() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_GetPhysAddr() shall raise the development error

address) in network byte order is stored

E\_NOT\_OK The request was not successful.

E\_OK The request was successful

*Description* Retrieves the physical source address of the EthIf controller used by the SoAd

called. If the check fails, SoAd\_GetLocalAddr() shall raise the development error

[SWS\_SoAd\_00620]⌈ If development error detection is enabled: SoAd\_GetLocalAddr() shall check parameter SoConId for being valid. If the check fails, SoAd\_GetLocalAddr() shall raise the development error

> socket connection index representing the SoAd socket connection for which the physical source address of the related EthIf controller shall

Pointer to the memory where the physical source address (MAC

Std\_ReturnType SoAd\_GetPhysAddr (

SoAd\_SoConIdType SoConId,

be obtained.

Result of operation

socket connection specified by SoConId.

uint8\* PhysAddrPtr

SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00507]**⌈

*[hex]* 0x0D

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* SoConId

*(inout)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

PhysAddr Ptr

Std\_- Return-Type

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

⌋()

**8.3.4.8 SoAd\_GetPhysAddr**

*Service Name* SoAd\_GetPhysAddr

)

68 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00660]⌈ If development error detection is enabled: SoAd\_GetRemoteAddr() shall check parameter SoConId for being valid. If the check fails, SoAd\_GetRemoteAddr() shall raise the development error

[SWS\_SoAd\_00622]⌈ If development error detection is enabled: SoAd\_GetPhysAddr() shall check parameter SoConId for being valid. If the check fails, SoAd\_GetPhysAddr() shall raise the development error

Std\_ReturnType SoAd\_GetRemoteAddr (

*(in)* SoConId socket connection index representing the SoAd socket connection

*(out)* IpAddrPtr Pointer to a struct where the retrieved remote address (IP address

E\_OK The request was successful

*Description* Retrieves the remote address (IP address and port) actually used for the SoAd

[SWS\_SoAd\_00659]⌈ If development error detection is enabled: SoAd\_GetRemoteAddr() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_GetRemoteAddr() shall raise the development error

E\_NOT\_OK The request was not successful.

and port) is stored.

Result of operation

socket connection specified by SoConId

for which the actually specified remote address shall be obtained.

 SoAd\_SoConIdType SoConId, TcpIp\_SockAddrType\* IpAddrPtr

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00655]**⌈

*[hex]* 0x1C

*(inout)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG.⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

**8.3.4.9 SoAd\_GetRemoteAddr**

*Service Name* SoAd\_GetRemoteAddr

)

Std\_- Return-Type

69 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

Route or the other way around specified by a SocketRoute.

*(in)* id routing group identifier specifying the routing group to be

Result of operation

E\_OK The request was successful

Enables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a Pdu

E\_NOT\_OK The request was not successful.

enabled

[SWS\_SoAd\_00666]⌈ SoAd\_GetRemoteAddr() shall immediately return

E\_NOT\_OK if the remote address of the socket connection specified by parameter

[SWS\_SoAd\_00664]⌈At SoAd\_GetRemoteAddr() SoAd shall retrieve the remote address (IP address and port) actually used for the socket connection specified by

[SWS\_SoAd\_00698]⌈ SoAd\_GetRemoteAddr() shall refuse the request if the domain set in IpAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service SoAd\_GetRemoteAddr() shall also raise the development error

Std\_ReturnType SoAd\_EnableRouting (

SoAd\_RoutingGroupIdType id

SoConId is not set.⌋()

parameter SoConId.⌋()

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00516]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*[hex]* 0x0E

**8.3.4.10 SoAd\_EnableRouting**

*Name* SoAd\_EnableRouting

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

70 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00624]⌈ If development error detection is enabled: SoAd\_EnableRouting() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_EnableRouting() shall raise the development error

[SWS\_SoAd\_00625]⌈ If development error detection is enabled: SoAd\_EnableRouting() shall check parameter id for being valid. If the check fails, SoAd\_EnableRouting() shall raise the development error

Std\_ReturnType SoAd\_EnableSpecificRouting (

id routing group identifier specifying the routing group to be enabled

SoConId socket connection index specifying the socket connection on which

the routing group shall be enabled

E\_OK The request was successful.

*Description* Enables routing of a group of PDUs in the SoAd related to the RoutingGroup

E\_NOT\_OK The request was not successful.

specified by parameter id only on the socket connection identified by SoConId.

 SoAd\_RoutingGroupIdType id, SoAd\_SoConIdType SoConId

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00714]**⌈

*[hex]* 0x20

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* SoAd.h

*Return value* Std\_Return-

Type

*(in)*

⌋()

**8.3.4.11 SoAd\_EnableSpecificRouting**

*Service Name* SoAd\_EnableSpecificRouting

)

⌋()

71 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00627]⌈ If development error detection is enabled: SoAd\_DisableRouting() shall check that the service SoAd\_Init was previously

[SWS\_SoAd\_00715]⌈ If development error detection is enabled: SoAd\_EnableSpecificRouting() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_EnableSpecificRouting() shall raise

[SWS\_SoAd\_00716]⌈ If development error detection is enabled: SoAd\_EnableSpecificRouting() shall check parameter id for being valid. If the check fails, SoAd\_EnableSpecificRouting() shall raise the development error

Std\_ReturnType SoAd\_DisableRouting (

*(in)* id routing group identifier specifying the routing group to be

Result of operation

E\_OK The request was successful

Disables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute

E\_NOT\_OK The request was not successful.

disabled

or the other way around specified by a SocketRoute.

SoAd\_RoutingGroupIdType id

the development error SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00517]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* SoAd.h

*Return value* Std\_ReturnType

*[hex]* 0x0F

**8.3.4.12 SoAd\_DisableRouting**

*Name* SoAd\_DisableRouting

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

72 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00718]⌈ If development error detection is enabled: SoAd\_DisableSpecificRouting() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_DisableSpecificRouting() shall

called. If the check fails, SoAd\_DisableRouting() shall raise the development

[SWS\_SoAd\_00626]⌈ If development error detection is enabled: SoAd\_DisableRouting() shall check parameter id for being valid. If the check fails, SoAd\_DisableRouting() shall raise the development error

Std\_ReturnType SoAd\_DisableSpecificRouting (

id routing group identifier specifying the routing group to be disabled

SoConId socket connection index specifying the socket connection on which

the routing group shall be disabled

E\_OK The request was successful.

*Description* Disables routing of a group of PDUs in the SoAd related to the RoutingGroup

E\_NOT\_OK The request was not successful.

specified by parameter id only on the socket connection identified by SoConId.

 SoAd\_RoutingGroupIdType id, SoAd\_SoConIdType SoConId

error SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00717]**⌈

*[hex]* 0x21

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* SoAd.h

*Return value* Std\_Return-

Type

raise the development error SOAD\_E\_UNINIT.⌋()

*(in)*

⌋()

**8.3.4.13 SoAd\_DisableSpecificRouting**

*Service Name* SoAd\_DisableSpecificRouting

)

73 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00531]⌈ If development error detection is enabled and SoConId refers to a socket connection with configuration parameter SoAdSocketAutomatic-

[SWS\_SoAd\_00628]⌈ If development error detection is enabled: SoAd\_SetRemoteAddr() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_SetRemoteAddr() shall raise the development error

[SWS\_SoAd\_00719]⌈ If development error detection is enabled: SoAd\_DisableSpecificRouting() shall check parameter id for being valid. If the check fails, SoAd\_DisableSpecificRouting() shall raise the development

Std\_ReturnType SoAd\_SetRemoteAddr (

const TcpIp\_SockAddrType\* RemoteAddrPtr

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

SoConId socket connection index specifying the socket connection for which the remote address shall be set

Ptr Struct containint the IP address and port to be set.

E\_OK: The request has been accepted

*Description* By this API service the remote address (IP address and port) of the specified

socket connection shall be set.

E\_NOT\_OK: The request has not been accepted

SoAd\_SoConIdType SoConId,

error SOAD\_E\_INV\_ARG.⌋()

**8.3.4.14 SoAd\_SetRemoteAddr**

*Service Name* SoAd\_SetRemoteAddr

)

RemoteAddr

**[SWS\_SoAd\_00515]**⌈

*Service ID [hex]* 0x10

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Syntax*

74 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SoConId Index of any socket connection that is part of the SoAdSocket

RemoteAddrPtr Pointer to the structure containing the requested remote IP

SoConSetup set to TRUE, the function SoAd\_SetRemoteAddr() shall raise the

[SWS\_SoAd\_00532]⌈ The function SoAd\_SetRemoteAddr() shall only proceed if SoConId refers to a socket connection which is not currently locked by the SoAd. If it is locked, the request shall be rejected and E\_NOT\_OK shall be returned.⌋(

[SWS\_SoAd\_00533]⌈ The function SoAd\_SetRemoteAddr() shall set the remote address of the socket connection referred by parameter SoConId according to the IP

[SWS\_SoAd\_00687]⌈ If the function SoAd\_SetRemoteAddr() is used to set the remote address of a socket connection that is in the mode SOAD\_SOCON\_ONLINE to a value that contains wildcards, SoAd shall change the mode of the socket

[SWS\_SoAd\_00699]⌈ SoAd\_SetRemoteAddr() shall refuse the request if the domain set in RemoteAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service SoAd\_SetRemoteAddr() shall

Std\_ReturnType SoAd\_SetUniqueRemoteAddr (

 const TcpIp\_SockAddrType\* RemoteAddrPtr, SoAd\_SoConIdType\* AssignedSoConIdPtr

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

ConnectionGroup.

address and port.

address and port specified by parameter RemoteAddrPtr.⌋()

connection to SOAD\_SOCON\_RECONNECT.⌋()

also raise the development error SOAD\_E\_INV\_ARG.⌋()

SoAd\_SoConIdType SoConId,

**8.3.4.15 SoAd\_SetUniqueRemoteAddr**

*Name* SoAd\_SetUniqueRemoteAddr

**[SWS\_SoAd\_00671]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x1e

development error SOAD\_E\_INV\_ARG.⌋()

SRS\_Eth\_00085)

Pointer to the SoAd\_SoConIdType where the index of the socket connection configured with the remote address (RemoteAddrPtr)

E\_NOT\_OK: The request was rejected, AssignedSoConIdPtr

75 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Parameters* 

*Description*

⌋()

*Return value* Std\_Return-

*Available via* SoAd.h

error SOAD\_E\_UNINIT.⌋()

SOAD\_E\_INV\_ARG⌋()

(4) return E\_OK.

wildcard and/or port wildcard.⌋()

E\_OK.⌋()

Type

AssignedSo ConIdPtr

SocketConnectionGroup.

shall be stored.

remains unchanged.

E\_OK: The request was accepted.

[SWS\_SoAd\_00672]⌈If development error detection is enabled: SoAd\_SetUnique-RemoteAddr() shall check that the service SoAd\_Init() was previously called. If the check fails, SoAd\_SetUniqueRemoteAddr() shall raise the development

[SWS\_SoAd\_00673]⌈If development error detection is enabled: SoAd\_SetUnique-RemoteAddr() shall check parameter SoConId for being valid. If the check fails, SoAd\_SetUniqueRemoteAddr() shall raise the development error

[SWS\_SoAd\_00675]⌈ The function SoAd\_SetUniqueRemoteAddr() shall check if one of the socket connections of the socket connection group, identified by SoConId, is already configured with the address specified by RemoteAddrPtr. In this case, it shall return the socket connection index via AssignedSoConIdPtr and return

[SWS\_SoAd\_00676]⌈If no socket connection is already configured with the address

(3) set AssignedSoConIdPtr to the index of the chosen socket connection and

A socket connection is "unused" if its actual remote address has an IP address

[SWS\_SoAd\_00678]⌈ SoAd\_SetUniqueRemoteAddr() shall reject the request and return E\_NOT\_OK if there are no unused socket connections within the socket

(1) choose an unused socket connection using the best match algorithm

specified by RemoteAddrPtr, SoAd\_SetUniqueRemoteAddr() shall:

(2) set it to the remote address specified by RemoteAddrPtr

described in [\[SWS\\_SoAd\\_00680\]](#page-39-2)

connection group identified by SoConId.⌋()

This API service shall either return the socket connection index of the SoAdSocket ConnectionGroup where the specified remote address (IP address and port) is set or assign the remote address to an unused socket connection from the same SoAd

*(out)*

76 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00745] ⌈The function SoAd\_ReleaseRemoteAddr() shall only immediately proceed if the SoConId refers to a socket connection which is not

[SWS\_SoAd\_00744] ⌈If development error detection is enabled and SoConId refers to a socket connection with configuration parameter SoAdSocketAutomaticSoConSetup set to TRUE, the function SoAd\_ReleaseRemoteAddr() shall raise the development error

[SWS\_SoAd\_00700]⌈ SoAd\_SetUniqueRemoteAddr() shall refuse the request if the domain set in RemoteAddrPtr does not match the TcpIp\_DomainType of the local address related to the socket connection identified by SoConId and return E\_NOT\_OK. If development error detection is enabled, the service SoAd\_SetUniqueRemoteAddr() shall also raise the development error

SOAD\_E\_INV\_ARG.⌋()

**[SWS\_SoAd\_00733]**⌈

*[hex]* 0x23

*(inout)* None

*(out)* None

*Return value* None

*Available via* SoAd.h

setting.

SOAD\_E\_INV\_ARG.⌋ (SRS\_BSW\_00337)

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

**8.3.4.16 SoAd\_ReleaseRemoteAddr**

*Service Name* SoAd\_ReleaseRemoteAddr

)

void SoAd\_ReleaseRemoteAddr ( SoAd\_SoConIdType SoConId

released.

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*(in)* SoConId Index of the socket connection for which the remote address shall be

By this API service the remote address (IP address and port) of the specified socket connection shall be released, i.e. set back to the configured remote address

77 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00730]⌈ SoAd\_TpChangeParameter() shall always reject requests

currently locked by the SoAd. If it is locked, the request shall be postponed to the SoAd\_MainFunction() and executed once the lock is released.⌋

[SWS\_SoAd\_00746] ⌈The function SoAd\_ReleaseRemoteAddr() shall reset the remote address of the socket connection referred by parameter SoConId to the

Note: The intention is to roll back to a wildcard configuration after it was set via

Std\_ReturnType SoAd\_TpChangeParameter (

id Identification of the PDU which the parameter change shall

E\_OK: The parameter was changed successfully. E\_NOT\_OK: The parameter change was rejected.

TPParameterType parameter,

affect.

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

configured remote address setting.⌋ (SRS\_Eth\_00085)

PduIdType id,

uint16 value

(SRS\_Eth\_00085)

SoAd\_UniqueRemoteAddr().

**[SWS\_SoAd\_00508]**⌈

*Service ID [hex]* 0x4b

*(inout)* None

*Parameters (out)* None

*Available via* SoAd.h

by returning E\_NOT\_OK.⌋()

*Return value* Std\_Return-

Type

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.3.4.17 SoAd\_TpChangeParameter**

*Service Name* SoAd\_TpChangeParameter

)

78 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

**8.3.4.18 SoAd\_ReadDhcpHostNameOption**

SoAd\_SoConIdType SoConId,

Std\_ReturnType SoAd\_ReadDhcpHostNameOption (

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

the hostname shall be read

RFC 4704 will be copied to.

[SWS\_SoAd\_00701]⌈ If development error detection is enabled:

[SWS\_SoAd\_00702]⌈ If development error detection is enabled:

raise the development error SOAD\_E\_UNINIT.⌋()

development error SOAD\_E\_INV\_ARG.⌋()

*(in)* SoConId socket connection index specifying the socket connection for which

*(inout)* length As input parameter, contains the length of the provided data buffer.

E\_OK: The request has been accepted

*Description* By this API service an upper layer of the SoAd can read the currently configured

SoAd\_ReadDhcpHostNameOption() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_ReadDhcpHostNameOption() shall

SoAd\_ReadDhcpHostNameOption() shall check parameter SoConId for being valid. If the check fails, SoAd\_ReadDhcpHostNameOption() shall raise the

[SWS\_SoAd\_00703]⌈ The service SoAd\_ReadDhcpHostNameOption() shall forward the call to TcpIp\_DhcpReadOption() with the parameter Option set to the option code 81 according to IETF RFC 4702, if the socket connection identified

E\_NOT\_OK: The request has not been accepted

hostname, i.e. FQDN option in the DHCP submodule of the TCP/IP stack.

Will be overwritten with the length of the actual data.

Pointer to provided memory buffer the hostname, i.e. the Fully Qualified Domain Name (FQDN) according to IETF RFC 4702/IETF

*Service Name* SoAd\_ReadDhcpHostNameOption

 uint8\* length, uint8\* data

**[SWS\_SoAd\_00681]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(out)* data

*Available via* SoAd.h

Std\_- Return-Type

*[hex]* 0x1A

*Sync/Async* Synchronous

79 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

E\_OK: The request has been accepted

*Description* By this API service an upper layer of the SoAd can set the hostname, i.e. FQDN

option in the DHCP submodule of the TCP/IP stack.

E\_NOT\_OK: The request has not been accepted

by SoConId is related to a local address of the TcpIp\_DomainType

by SoConId is related to a local address of the TcpIp\_DomainType

SoAd\_SoConIdType SoConId,

**8.3.4.19 SoAd\_WriteDhcpHostNameOption**

*Service Name* SoAd\_WriteDhcpHostNameOption

 uint8 length, const uint8\* data

[SWS\_SoAd\_00704]⌈ The service SoAd\_ReadDhcpHostNameOption() shall

forward the call to TcpIp\_DhcpV6ReadOption() with the parameter Option set to the option code 39 according to IETF RFC 4704, if the socket connection identified

Std\_ReturnType SoAd\_WriteDhcpHostNameOption (

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

length Length of hostname to be set.

the hostname shall be changed

SoConId socket connection index specifying the socket connection for which

data Pointer to memory containing the hostname, i.e. the Fully Qualified

Domain Name (FQDN) according to IETF RFC 4702/IETF RFC 4704.

TCPIP\_AF\_INET.⌋()

TCPIP\_AF\_INET6.⌋()

**[SWS\_SoAd\_00679]**⌈

*[hex]* 0x1B

*Sync/Async* Synchronous

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* SoAd.h

Std\_- Return-Type

*(in)*

80 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

MeasurementIdx Data index of measurement data

MeasurementResetNeeded Flag to trigger a reset of the measurement data

[SWS\_SoAd\_00705]⌈ If development error detection is enabled: SoAd\_WriteDhcpHostNameOption() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_WriteDhcpHostNameOption() shall

[SWS\_SoAd\_00706]⌈ If development error detection is enabled: SoAd\_WriteDhcpHostNameOption() shall check parameter SoConId for being valid. If the check fails, SoAd\_WriteDhcpHostNameOption() shall raise the

[SWS\_SoAd\_00707]⌈ The service SoAd\_WriteDhcpHostNameOption() shall forward the call to TcpIp\_DhcpWriteOption() with the parameter Option set to the option code 81 according to IETF RFC 4702, if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType

[SWS\_SoAd\_00708]⌈ The service SoAd\_WriteDhcpHostNameOption() shall forward the call to TcpIp\_DhcpV6WriteOption() with the parameter Option set to the option code 39 according to IETF RFC 4704, if the socket connection identified by SoConId is related to a local address of the TcpIp\_DomainType

Std\_ReturnType SoAd\_GetAndResetMeasurementData (

SoAd\_MeasurementIdxType MeasurementIdx,

 boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

raise the development error SOAD\_E\_UNINIT.⌋()

**8.3.4.20 SoAd\_GetAndResetMeasurementData**

*Name* SoAd\_GetAndResetMeasurementData

development error SOAD\_E\_INV\_ARG.⌋()

TCPIP\_AF\_INET.⌋()

TCPIP\_AF\_INET6.⌋()

**[SWS\_SoAd\_00010]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x45

81 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

[SWS\_SoAd\_00754] ⌈All measurement data which counts data shall not overrun.⌋

*(out)* MeasurementDataPtr Reference to data buffer, where to copy

*Return value* Std\_ReturnType E\_OK: successful

MeasurementDataPtr in this case.

SoAdGetAndResetMeasurementDataApi.⌋ (SRS\_Eth\_00131)

measurement data for selected measurement index.⌋ (SRS\_Eth\_00131)

measurement data

E\_NOT\_OK: failed

Allows to read and reset detailed measurement data for diagnostic purposes. Get all MeasurementIdx's at once is not supported. SOAD\_MEAS\_ALL shall only be used to

reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for

[SWS\_SoAd\_00757] ⌈The function SoAd\_GetAndResetMeasurementData() shall be pre compile time configurable On/Off by the configuration parameter:

[SWS\_SoAd\_00748] ⌈SoAd\_GetAndResetMeasurementData() shall return

[SWS\_SoAd\_00749] ⌈For measurement index SOAD\_MEAS\_DROP\_TCP SoAd\_GetAndResetMeasurementData() shall return the number of dropped

[SWS\_SoAd\_00750] ⌈For measurement index SOAD\_MEAS\_DROP\_UDP SoAd\_GetAndResetMeasurementData() shall return the number of dropped

[SWS\_SoAd\_00751] ⌈SoAd\_GetAndResetMeasurementData() shall return

E\_NOT\_OK if the requested measurement index is not supported.⌋

[SWS\_SoAd\_00752] ⌈SoAd\_GetAndResetMeasurementData() shall additionally reset the measurement data to 0 if the MeasurementResetNeeded is true. The reset

[SWS\_SoAd\_00753] ⌈SoAd\_GetAndResetMeasurementData() shall reset all existing measurement data to 0, if MeasurementResetNeeded is true and

shall be applied after measurement data has been read.⌋ (SRS\_Eth\_00131)

measurement index is set to SOAD\_MEAS\_ALL.⌋ (SRS\_Eth\_00131)

*Parameters* 

*Description*

⌋()

*Available via* SoAd.h

TCP-Port PDUs.⌋ (SRS\_Eth\_00131)

UDP-Port PDUs.⌋ (SRS\_Eth\_00131)

(SRS\_Eth\_00131)

(SRS\_Eth\_00131)

82 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

host which sent the data.

SocketId Socket identifier of the related local socket resource.

Pointer to memory containing IP address and port of the remote

[SWS\_SoAd\_00755] ⌈SoAd\_GetAndResetMeasurementData() shall accept MeasurementDataPtr set to NULL\_PTR. In this case the measurement data shall not

[SWS\_SoAd\_00756] ⌈If development error detection is enabled: SoAd\_GetAndResetMeasurementData() shall check that the service SoAd\_Init() was previously called. If the check fails, SoAd\_GetAndResetMeasurementData() shall raise the development error

In AUTOSAR, the functions a module provides to layers which are placed below the module in the AUTOSAR software layer model, are called 'call-back functions'. Generally, a software entity A (SoAd), which, in order to be informed about some event C in software entity B (TCP/IP stack), is registered as interested in event C at software entity B by calling a register mechanism B provides, and is called by entity B if event C occurs. In AUTOSAR the Call-back is usually implicitly registered by

<span id="page-81-1"></span>The following services of the SoAd are called by the TCP/IP Stack.

void SoAd\_RxIndication (

const uint8\* BufPtr,

uint16 Length

RemoteAddr

Ptr

TcpIp\_SocketIdType SocketId,

const TcpIp\_SockAddrType\* RemoteAddrPtr,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

BufPtr Pointer to the received data.

be copied.⌋ (SRS\_Eth\_00131)

SOAD\_E\_UNINIT.⌋ (SRS\_Eth\_00131)

<span id="page-81-0"></span>**8.4 Call-back notifications**

configuration.

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x12

*Sync/Async* Synchronous

**8.4.1 SoAd\_RxIndication**

*Service Name* SoAd\_RxIndication

)

**[SWS\_SoAd\_00097]**⌈

Length Data length of the received TCP segment or UDP datagram.

The TCP/IP stack calls this primitive after the reception of data on a socket. The socket identifier along with configuration information determines which module is to

If development error detection is enabled: SoAd\_RxIndication() shall check that the service SoAd\_Init was previously called. If the check fails,

If development error detection is enabled: SoAd\_RxIndication() shall check parameter SocketId for being valid. If the check fails, SoAd\_RxIndication()

If development error detection is enabled: SoAd\_RxIndication() shall check parameter RemoteAddrPtr for being valid. If the check fails, SoAd\_RxIndication() shall raise the development error SOAD\_E\_INV\_ARG. ⌋ ( )

shall raise the development error SOAD\_E\_INV\_SOCKETID. ⌋ ( )

BufReq\_ReturnType SoAd\_CopyTxData ( TcpIp\_SocketIdType SocketId,

SoAd\_RxIndication() shall raise the development error SOAD\_E\_UNINIT. ⌋ ( )

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* SoAd.h

**[**SWS\_SoAd\_00264**]** ⌈

**[**SWS\_SoAd\_00267**]** ⌈

**[**SWS\_SoAd\_00268**]** ⌈

<span id="page-82-0"></span>**8.4.2 SoAd\_CopyTxData**

*Service Name* SoAd\_CopyTxData

)

 uint8\* BufPtr, uint16 BufLength

**[SWS\_SoAd\_00523]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x13

*Sync/Async* Synchronous

be called.

83 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Parameters* SocketId Socket identifier of the related local socket resource.

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might

either close the socket or retry the transmit request)

[SWS\_SoAd\_00632]⌈ If development error detection is enabled: SoAd\_CopyTxData() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_CopyTxData() shall raise the development error

[SWS\_SoAd\_00633]⌈ If development error detection is enabled: SoAd\_CopyTxData() shall check parameter SocketId for being valid. If the check fails, SoAd\_CopyTxData() shall raise the development error

This service requests to copy data for transmission to the buffer indicated. This call is triggered by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData() may

84 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SocketId Socket identifier of the related local socket resource.

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

Length Number of transmitted data bytes.

*(in)* BufLength Length of provided data buffer.

*(out)* BufPtr Pointer to buffer for transmission data.

as requested.

happen in the context of TcpIp\_Transmit().

void SoAd\_TxConfirmation ( TcpIp\_SocketIdType SocketId,

uint16 Length

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*Return value* BufReq\_-

*Available via* SoAd.h

SOAD\_E\_UNINIT.⌋()

<span id="page-83-0"></span>SOAD\_E\_INV\_SOCKETID. ⌋()

**8.4.3 SoAd\_TxConfirmation**

*Service Name* SoAd\_TxConfirmation

)

**[SWS\_SoAd\_00098]**⌈

*Service ID [hex]* 0x14

*(inout)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

ReturnType

The TCP/IP stack calls this function after the data has been acknowledged by the

Caveats: The upper layer might not be able to determine exactly which data

If development error detection is enabled: SoAd\_TxConfirmation() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_TxConfirmation() shall raise the development error SOAD\_E\_UNINIT. ⌋ (

If development error detection is enabled: SoAd\_TxConfirmation() shall check parameter SocketId for being valid. If the check fails, SoAd\_TxConfirmation()

If development error detection is enabled: SoAd\_TxConfirmation() shall check parameter Length for being valid. If the check fails, SoAd\_TxConfirmation()

85 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*(in)* SocketId Socket identifier of the related local socket resource which has been used at TcpIp\_Bind()

*Parameters* 

*Description*

⌋()

)

*(out)* None

*Return value* None

*Available via* SoAd.h

**[**SWS\_SoAd\_00269**]** ⌈

**[**SWS\_SoAd\_00270**]** ⌈

**[**SWS\_SoAd\_00271**]** ⌈

**8.4.4 SoAd\_TcpAccepted**

*Name* SoAd\_TcpAccepted

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_SoAd\_00099]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x15

peer for TCP.

bytes have been confirmed.

shall raise the development error SOAD\_E\_INV\_SOCKETID. ⌋ ( )

Std\_ReturnType SoAd\_TcpAccepted ( TcpIp\_SocketIdType SocketId,

 TcpIp\_SocketIdType SocketIdConnected, const TcpIp\_SockAddrType\* RemoteAddrPtr

<span id="page-84-0"></span>shall raise the development error SOAD\_E\_INV\_ARG. ⌋ ( )

Socket identifier of the local socket resource used for the

E\_OK upper layer accepts the established connection E\_NOT\_OK upper layer refuses the established connection,

TcpIp stack shall close the connection.

This service gets called if the stack put a socket into the listen mode before (as server) and a peer connected to it (as client). In detail: The TCP/IP stack calls this function after a socket was set into the listen state with TcpIp\_TcpListen() and a TCP

If development error detection is enabled: SoAd\_TcpAccepted() shall check that the service SoAd\_Init was previously called. If the check fails,

If development error detection is enabled: SoAd\_TcpAccepted() shall check parameter SocketId for being valid. If the check fails, SoAd\_TcpAccepted() shall

SoAd\_TcpAccepted() shall raise the development error SOAD\_E\_UNINIT. ⌋ ( )

established connection.

RemoteAddrPtr IP address and port of the remote host.

Result of operation

connection is requested by the peer.

<span id="page-85-0"></span>raise the development error SOAD\_E\_INV\_SOCKETID. ⌋ ( )

void SoAd\_TcpConnected ( TcpIp\_SocketIdType SocketId

86 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*(in)* SocketId Socket identifier of the related local socket resource.

SocketId Connected

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* SoAd.h

**[**SWS\_SoAd\_00272**]** ⌈

**[**SWS\_SoAd\_00273**]** ⌈

**[SWS\_SoAd\_00100]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x16

**8.4.5 SoAd\_TcpConnected**

*Name* SoAd\_TcpConnected

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

This service gets called if the stack initiated a TCP connection before (as client) and the peer (the server) acknowledged the connection set up. In detail: The TCP/IP stack calls this function after a socket was requested to connect with TcpIp\_Tcp Connect() and a TCP connection is confirmed by the peer. The parameter value of SocketId equals the SocketId value of the preceeding TcpIp\_TcpConnect() call.

If development error detection is enabled: SoAd\_TcpConnected() shall check that the service SoAd\_Init was previously called. If the check fails,

If development error detection is enabled: SoAd\_TcpConnected() shall check parameter SocketId for being valid. If the check fails, SoAd\_TcpConnected()

<span id="page-86-0"></span>shall raise the development error SOAD\_E\_INV\_SOCKETID. ⌋ ( )

void SoAd\_TcpIpEvent (

TcpIp\_EventType Event

TcpIp\_SocketIdType SocketId,

SoAd\_TcpConnected() shall raise the development error SOAD\_E\_UNINIT. ⌋ ( )

87 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SocketId Socket identifier of the related local socket resource.

Event This parameter contains a description of the event just encountered.

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* SoAd.h

**[**SWS\_SoAd\_00274**]** ⌈

**[**SWS\_SoAd\_00275**]** ⌈

**8.4.6 SoAd\_TcpIpEvent**

*Service Name* SoAd\_TcpIpEvent

)

**[SWS\_SoAd\_00146]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Parameters (out)* None

*Return value* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

88 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* This service gets called by the TCP/IP stack if an IP address assignment changes (i.e. new address assigned or assigned address becomes invalid).

IP address Identifier, representing an IP address specified in the TcpIp module configuraiton (e.g. static IPv4 address on EthIf controller 0).

*Description* This service gets called if the stack encounters a condition described by the

If development error detection is enabled: SoAd\_TcpIpEvent() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_TcpIpEvent()

If development error detection is enabled: SoAd\_TcpIpEvent() shall check parameter SocketId for being valid. If the check fails, SoAd\_TcpIpEvent() shall

If development error detection is enabled: SoAd\_TcpIpEvent() shall check parameter Event for being valid. If the check fails, SoAd\_TcpIpEvent() shall raise

> void SoAd\_LocalIpAddrAssignmentChg ( TcpIp\_LocalAddrIdType IpAddrId, TcpIp\_IpAddrStateType State

State state of IP address assignment

values in Event.

shall raise the development error SOAD\_E\_UNINIT. ⌋ ( )

raise the development error SOAD\_E\_INV\_SOCKETID. ⌋ ( )

<span id="page-87-0"></span>the development error SOAD\_E\_INV\_ARG. ⌋ ( )

**8.4.7 SoAd\_LocalIpAddrAssignmentChg**

*Service Name* SoAd\_LocalIpAddrAssignmentChg

*Available via* SoAd.h

⌋() **[**SWS\_SoAd\_00276**]**⌈

**[**SWS\_SoAd\_00277**]**⌈

**[**SWS\_SoAd\_00278**]**⌈

**[SWS\_SoAd\_00209]**⌈

*[hex]* 0x18

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

IpAddr Id

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*(in)*

89 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

The call period of the SoAd\_MainFunction() shall be determined by configuration

The main function for scheduling the SoAd (Entry point for scheduling) shall be called

If development error detection is enabled: SoAd\_LocalIpAddrAssignmentChg() shall check that the service SoAd\_Init was previously called. If the check fails, SoAd\_LocalIpAddrAssignmentChg() shall raise the development error

[SWS\_SoAd\_00729]⌈ If SoAd\_LocalIpAddrAssignmentChg() is called with the parameter IpAddrId set to a local address which is not referenced by any SoAdSocketConnectionGroup, SoAd shall ignore the notification and return without

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

<span id="page-88-2"></span>For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

void SoAd\_MainFunction (

*Description* Schedules the Socket Adaptor. (Entry point for scheduling)

by the Schedule Manager according to the configured call period. ⌋ ( )

*Available via* SoAd.h

SOAD\_E\_UNINIT. ⌋ ( )

<span id="page-88-0"></span>any further action.⌋()

<span id="page-88-1"></span>reentrant.

*Syntax*

**8.5 Scheduled functions**

**8.5.1 Terms and definitions**

**8.5.2 SoAd\_MainFunction**

*Service Name* SoAd\_MainFunction

 void )

parameter SOAD\_MAINFUNCTION\_PERIOD. ⌋ ( )

**[SWS\_SoAd\_00121]**⌈

*Service ID [hex]* 0x19

⌋() **[**SWS\_SoAd\_00131**]** ⌈

**[**SWS\_SoAd\_00176**]** ⌈

*Available via* SchM\_SoAd.h

⌋() **[**SWS\_SoAd\_00279**]** ⌈

90 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

specified by LocalAddrId shall be initiated.

<span id="page-89-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_SoAd\_00504]**⌈

*API Function Header* 

Det\_Report-

TcpIp\_Change-

TcpIp\_GetCtrl-

TcpIp\_GetIp-

TcpIp\_Get-

TcpIp\_Get-RemotePhys-

Addr

TcpIp\_-

TcpIp\_- RequestCom-

Mode

TcpIp\_- RequestIp-Addr-Assignment

ReleaseIpAddr-Assignment

Parameter TcpIp.h

functionality of the SoAd module.

*File Description*

this API.

Id.

TcpIp.h

and default router

<span id="page-89-1"></span>In this chapter all interfaces required by the SoAd from other modules are listed.

This chapter defines all interfaces which are required by the SoAd to fulfill the core

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

TcpIp\_Close TcpIp.h By this API service the TCP/IP stack is requested to close the socket and release all related resources.

Idx TcpIp.h TcpIp\_GetCtrlIdx returns the index of the controller related to LocalAddr

Addr TcpIp.h Obtains the local IP address actually used by LocalAddrId, the netmask

specified IP address is initiated on the local network.

specified by LocalAddrId shall be released.

TcpIp.h By this API service the local IP address assignment for the IP address

TcpIp.h By this API service the TCP/IP stack is requested to change the TcpIp

TcpIp.h By this API service the local IP address assignment for the IP address

state of the communication network identified by EthIf controller index.

PhysAddr TcpIp.h Obtains the physical source address used by the EthIf controller implicitly specified via LocalAddrId.

TcpIp\_Bind TcpIp.h By this API service the TCP/IP stack is requested to bind a UDP or TCP

By this API service the TCP/IP stack is requested to change a parameter of a socket. E.g. the Nagle algorithm may be controlled by

TcpIp\_GetRemotePhysAddr queries the IP/physical address translation table specified by CtrlIdx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the

this callout shall be called.

socket to a local resource.

By this API service the TCP/IP stack is requested to allocate a new socket. Note: Each accepted incoming TCP connection also allocates a

This service requests transmission of data via TCP to a remote node.

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive window) and configuration parameter (e.g. Nagle algorithm) .

This service transmits data via UDP to a remote node. The transmission of the data is immediately performed with this function call by forwarding

91 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

is written to the position indicated by availableDataPtr.

position indicated by bufferSizePtr.

TcpIp\_SoAd-

TcpIp\_Tcp-

TcpIp\_Tcp-

TcpIp\_Tcp-

TcpIp\_Tcp-

TcpIp\_Udp-

⌋()

GetSocket TcpIp.h

Transmit TcpIp.h

Transmit TcpIp.h

<span id="page-90-0"></span>**8.6.2 Optional Interfaces**

[SWS\_SoAd\_00692]⌈**[]**⌈

*API Function Header* 

Det\_Report-

IdsM\_Set-

IdsM\_Set-SecurityEvent-WithContext-

PduR\_SoAd-TpCopyRx-Data

PduR\_SoAd-TpCopyTx-Data

Data

functionality of the SoAd module.

PduR\_ SoAd.h

PduR\_ SoAd.h

*File Description*

Error Det.h Service to report development errors.

data to the IdsM.

socket resource.

IP stack.

it to EthIf.

Connect TcpIp.h By this API service the TCP/IP stack is requested to establish a TCP connection to the configured peer.

Listen TcpIp.h By this API service the TCP/IP stack is requested to listen on the TCP socket specified by the socket identifier.

Received TcpIp.h By this API service the reception of socket data is confirmed to the TCP/

The transmission of the data is decoupled.

This chapter defines all interfaces which are required by the SoAd to fulfill an optional

SecurityEvent IdsM.h This API is the application interface to report security events to the IdsM.

IdsM.h This API is the application interface to report security events with context

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data

92 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

ReadOption TcpIp.h By this API service the TCP/IP stack retrieves DHCP option data

V6ReadOption TcpIp.h By this API service the TCP/IP stack retrieves DHCPv6 option data

V6WriteOption TcpIp.h By this API service the TCP/IP stack writes the DHCPv6 option data

WriteOption TcpIp.h By this API service the TCP/IP stack writes the DHCP option data identified by parameter option.

In this chapter all interfaces are listed where the target function could be configured. The target function is a call-back function implemented by an upper layer module. The function names contain a tag <Up> that is replaced with the module name abbreviation of the concrete upper layer module and two configurable infix [SoAd]

[SWS\_SoAd\_00538]⌈ For each configurable interface SoAd shall determine the function name by replacing the tag <Up> with the module name abbreviation of the related upper layer module (as specified in the SoAdBSWModules container using the SoAdBswModuleRef reference parameter) and using the two infix according to

The ServiceID of the functions defined in this chapter are specified at the upper layer

the configuration parameters SoAdUseCallerInfix and SoAdUseTypeInfix.⌋()

void <Up>\_[SoAd][If]RxIndication (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

const PduInfoType\* PduInfoPtr

identified by parameter option.

identified by parameter option for already received DHCP options.

identified by parameter option for already received DHCPv6 options.

TcpIp\_Dhcp-

TcpIp\_Dhcp-

TcpIp\_Dhcp-

TcpIp\_Dhcp-

and [If] or [Tp].

**8.6.3 Configurable interfaces**

module implementing the functions.

**8.6.3.1 <Up>\_[SoAd][If]RxIndication**

*Service Name* <Up>\_[SoAd][If]RxIndication

)

RxPdu

Pdu InfoPtr

*Sync/Async* Synchronous

PduIdType RxPduId,

Id ID of the received PDU.

**[SWS\_SoAd\_00106]**⌈

*Syntax*

*Parameters* 

*(in)*

<span id="page-91-0"></span>⌋()⌋()

93 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

PDU.

**8.6.3.2 <Up>\_[SoAd][If]TriggerTransmit**

*Name* <Up>\_[SoAd][If]TriggerTransmit

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

Std\_ReturnType <Up>\_[SoAd][If]TriggerTransmit (

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

NOT\_OK without changing PduInfoPtr.

*Parameters* 

*Parameters* 

⌋()

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*Available via* <none>

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**[SWS\_SoAd\_00663]**⌈

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

94 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

**8.6.3.3 <Up>\_[SoAd][If]TxConfirmation**

*Service Name* <Up>\_[SoAd][If]TxConfirmation

)

*Sync/Async* Synchronous

 PduIdType TxPduId, Std\_ReturnType result

void <Up>\_[SoAd][If]TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

BufReq\_ReturnType <Up>\_[SoAd][Tp]StartOfReception (

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

**[SWS\_SoAd\_00107]**⌈

*Syntax*

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Service* 

*Syntax*

*Parameters* 

*(in)*

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**[SWS\_SoAd\_00138]**⌈

)

info

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**8.6.3.4 <Up>\_[SoAd][Tp]StartOfReception**

*Name* <Up>\_[SoAd][Tp]StartOfReception

PduIdType id,

 const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

95 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

case, the SduDataPtr may be a NULL\_PTR.

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

by bufferSizePtr.

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

aborted. bufferSizePtr remains unchanged.

maximum buffer size when invoked with TpSduLength equal to 0.

BufReq\_ReturnType <Up>\_[SoAd][Tp]CopyRxData (

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

TpSdu

buffer SizePtr

BufReq\_- Return-Type

**8.6.3.5 <Up>\_[SoAd][Tp]CopyRxData**

*Name* <Up>\_[SoAd][Tp]CopyRxData

PduIdType id,

 const PduInfoType\* info, PduLengthType\* bufferSizePtr

id Identification of the received I-PDU.

*Parameters* bufferSize Available receive buffer after data has been copied.

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*Available via* <none>

**[SWS\_SoAd\_00139]**⌈

)

info

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(out)*

*(inout)* None

96 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*(out)* Ptr

BufReq\_- Return-Type

**8.6.3.6 <Up>\_[SoAd][Tp]RxIndication**

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**[SWS\_SoAd\_00137]**⌈

**8.6.3.7 <Up>\_[SoAd][Tp]CopyTxData**

*Name* <Up>\_[SoAd][Tp]CopyTxData

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Service* 

*Service Name* <Up>\_[SoAd][Tp]TpRxIndication

PduIdType id,

Std\_ReturnType result

occurred.

BUFREQ\_OK: Data copied successfully

void <Up>\_[SoAd][Tp]TpRxIndication (

id Identification of the received I-PDU.

*Description* Called after an I-PDU has been received via the TP API, the result indicates

whether the transmission was successful or not.

*Syntax* BufReq\_ReturnType <Up>\_[SoAd][Tp]CopyTxData (

result Result of the reception.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

*Return value*

*Description*

⌋()

*Syntax*

*Available via* <none>

**[SWS\_SoAd\_00180]**⌈

97 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

this call later on. No data has been copied.

PduIdType id,

)

info

retry

available DataPtr

BufReq\_- Return-Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*Return value*

*Description*

*Available* 

*via* <none>

*(inout)* None

*(in)*

 const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

element.

id Identification of the transmitted I-PDU.

the SduDataPtr may be a NULL\_PTR.

bytes from the current data copy position.

size of the following CFs.

as requested.

data after transmission problems.

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

98 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

socket connection index specifying the socket connection with the

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

⌋()

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

⌋()

*Syntax*

*Parameters (in)*

**8.6.3.8 <Up>\_[SoAd][Tp]TxConfirmation**

*Service Name* <Up>\_[SoAd][Tp]TpTxConfirmation

PduIdType id,

Std\_ReturnType result

void <Up>\_[SoAd][Tp]TpTxConfirmation (

id Identification of the transmitted I-PDU.

result Result of the transmission of the I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

**[SWS\_SoAd\_00181]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**[SWS\_SoAd\_00514]**⌈

**8.6.3.9 <Up>\_SoConModeChg**

*Service Name* <Up>\_SoConModeChg

)

SoCon Id

*Sync/Async* Synchronous

void <Up>\_SoConModeChg ( SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

mode change.

Mode new socket connection mode

99 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* Notification about a SoAd socket connection state change, e.g. socket

void <Up>\_LocalIpAddrAssignmentChg (

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

address assigment has changed

State state of IP address assignment

SoConId socket connection index specifying the socket connection where the IP

This function gets called by the SoAd if an IP address assignment related to a socket connection changes (i.e. new address assigned or assigned address

 SoAd\_SoConIdType SoConId, TcpIp\_IpAddrStateType State

connection gets online

**8.6.3.10 <Up>\_LocalIpAddrAssignmentChg**

*Service Name* <Up>\_LocalIpAddrAssignmentChg

becomes invalid).

*Parameters* 

⌋()

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

*(in)*

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* <none>

**[SWS\_SoAd\_00513]**⌈

)

*Sync/Async* Synchronous

100 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-99-0"></span>**9 Sequence diagrams and Transition Tables**

«module» :SoAd

SoAd\_LocalIpAddrAssignmentChg(TcpIp\_LocalAddrIdType,

In case SoConSetup is set to automatic, set flag to open socket connection.

TcpIp\_IpAddrStateType)

<span id="page-99-1"></span>**9.1 Address – Assignment**

<Up>\_LocalIpAddrAssignmentChg(SoAd\_SoConIdType,

:UpperLayer of SoAd

TcpIp\_IpAddrStateType)

AUTOSAR CP R20-11

«module» :TcpIp

101 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-100-0"></span>**9.2 Socket Connection Setup – UDP**

102 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

set remote address in related socket connection according to message acceptance policy.

call <User\_SoConModeChg> before forwarding data to upper

layer

socket connection ready for transmission

«module» :SoAd

set flag to open socket connection

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType\*, uint8\*, uint16)

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SocketIdType\*\*)

SoAd\_MainFunction()

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

opt SoCon to open (request via API OR automatic) AND local IP address assigned AND (remote address set OR UdpListenOnly)

:UpperLayer of SoAd

opt manual open of socket connection

signalizes SOAD\_SOCON\_ONLINE

[TRUE]

[FALSE]

alt UdpListenOnly OR non-wildcard remote address set

SoAd\_SoConModeType)

opt (PDU header mode disabled) AND (upper Layer TP API)

SoAd\_SoConModeType)

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

<Up>\_SoConModeChg(SoAd\_SoConIdType,

<Up>\_SoConModeChg(SoAd\_SoConIdType,

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

signalizes SOAD\_SOCON\_ONLINE

SoAd\_SoConModeType)

PduLengthType\*)

opt message accepted according to message acceptance policy

opt (PDU header mode disabled) AND (upper Layer TP API)

<Up>\_SoConModeChg(SoAd\_SoConIdType,

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

opt (NOT UdpListenOnly) AND (wildcard remote address set)

signalizes SOAD\_SOCON\_RECONNECT

PduLengthType\*)

AUTOSAR CP R20-11

«module» :TcpIp

103 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-102-0"></span>**9.3 Socket Connection Setup – TCP**

«module» :TcpIp

TCP connection 3-way handshake completed

104 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SoAd\_TcpAccepted(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_SocketIdType, TcpIp\_SockAddrType\*)

SoAd\_TcpConnected(TcpIp\_SocketIdType)

socket connection ready for reception/transmission

call <User\_SoConModeChg> before forwarding data to upper layer

call <User\_SoConModeChg> before

«module» :SoAd

set flag to open socket connection

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_TcpConnect(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

const TcpIp\_SockAddrType\*)

SoAd\_MainFunction()

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType, TcpIp\_SocketIdType\*\*)

opt SoCon to open (request via API OR automatic) AND local IP address assigned AND remote address set

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

:UpperLayer of SoAd

opt manual open of socket connection

alt SoAdSocketTcpInitiate

signalizes SOAD\_SOCON\_RECONNECT

signalizes SOAD\_SOCON\_ONLINE

PduLengthType\*)

opt message accepted according to message acceptance policy

SoAd\_SoConModeType)

opt (PDU header mode disabled) AND (upper layer TP API)

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

<Up>\_SoConModeChg(SoAd\_SoConIdType,

opt (PDU header mode disabled) AND (upper layer TP API)

PduLengthType\*)

forwarding data to upper layer signalizes SOAD\_SOCON\_ONLINE

<Up>\_SoConModeChg(SoAd\_SoConIdType,

SoAd\_SoConModeType)

<Up>\_SoConModeChg(SoAd\_SoConIdType,

SoAd\_SoConModeType)

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

[TRUE]

[FALSE]

alt SoAdSocketTcpInitiate

[TRUE]

[FALSE]

«module» :TcpIp

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType, uint8\*, uint16)

105 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

opt PDU is fragmented into serveral segements

opt TCP socket connection AND (data delivered to UL OR PduHeader processed)

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

Release SoAd Rx buffer

<span id="page-104-0"></span>**9.4 Reception – Upper Layer If API**

loop while segments of a fragmented I-PDU are received

loop until all data of segment/datagram are processed opt Begin of PDU

opt message accepted according to message acceptance policy

opt End of PDU OR PDU header mode disabled

PduInfoType\*)

opt TCP socket connection

<Up>\_[SoAd][If]RxIndication(PduIdType,

«module» :UpperLayer ("IF") of SoAd

«module» :SoAd

Extract and store PDU header (if PDU header mode enabled) Get <User> and PDU ID from

Acquire SoAd Rx buffer and copy related data provided by SoAd\_RxIndication()

opt TCP SoCon AND PDU is fragmented into serveral segments

config

106 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-105-0"></span>**9.5 Reception – Upper Layer TP API**

107 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

«module» :UpperLayer ("TP") of SoAd

loop while segments of a fragmented I-PDU are received

copy data from SoAd Rx buffer

alt all data delivered to UL

opt PDU header mode enabled

Std\_ReturnType)

copy data from SoAd Rx buffer

opt data for upper layer available

to <UL>

to <UL>

[TRUE]

[FALSE]

loop until all data of segment/datagram are processed

opt message accepted according to message acceptance policy

opt (PDU header mode enabled) AND (begin of PDU)

PduLengthType\*\*)

<Up>\_[SoAd][Tp]CopyRxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, PduLengthType\*\*)

<Up>\_[SoAd][Tp]RxIndication(PduIdType,

<Up>\_[SoAd][Tp]StartOfReception(BufReq\_ReturnType, PduIdType, PduInfoType\*, PduLengthType,

«module» :SoAd

Extract and store PDU header (if PDU header mode enabled) Get <User> and PDU ID from config

> \* Query number of available bytes by using length = 0 if neccessary

available

\* call CopyRxData again if the last call indicates that more data can be received and more data are

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType\*, uint8\*, uint16)

Acquire a SoAd Rx buffer and copy all data received by SoAd\_RxInidcation() but not provided to UL.

> possibility to release SoAd Rx buffer fragment for data provided to UL

opt (all data provided to <UL>) AND (PDU header mode enabled)

<Up>\_[SoAd][Tp]RxIndication(PduIdType,

<Up>\_[SoAd][Tp]CopyRxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, PduLengthType\*\*)

Std\_ReturnType)

opt TCP socket connection AND data delivered to UL

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

\* Query number of available bytes by using length = 0 if neccessary

opt TCP socket connection AND (data delivered to UL OR PduHeader processed)

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

available

\* call CopyRxData again if the last call indicates that more data can be received and more data are

SoAd\_MainFunction()

«module» :TcpIp

108 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-107-0"></span>**9.6 Transmission – Upper Layer If API – TCP**

«module» :TcpIp

Acquire TcpIp Tx Buffer

Release TcpIp Tx Buffer

TcpIp\_MainFunction()

TcpIp\_MainFunction()

SoAd\_TxConfirmation(TcpIp\_SocketIdType, uint16)

Transmit TCP segment

Enqueue TCP segment

109 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

«module» :UpperLayer ("IF") of SoAd

SoAd\_IfTransmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

opt all data of PDU confirmed

<Up>\_[SoAd][If]TxConfirmation(PduIdType, Std\_ReturnType)

opt TCP ACK received

«module» :SoAd

loop until all Tx PDU data has been copied to TCP/IP buffer(s)

opt PDU header option enabled AND PDU Header not fully written

uint32, boolean)

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

TcpIp\_TcpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*,

Write PDU Header (resp. remaining part of)

Copy (part of) data from <UL> to TcpIp Tx Buffer

110 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-109-0"></span>**9.7 Transmission – Upper Layer If API – UDP**

SoAd\_IfTransmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

«module» :SoAd

loop until all Tx PDU data has been copied to TCP/IP buffer(s)

Write PDU Header (resp. remaining part of)

Copy (part of) data from <UL> to TcpIp Tx Buffer

opt PDU header option enabled AND PDU Header not fully written

TcpIp\_UdpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*, const TcpIp\_SockAddrType\*, uint16)

> SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

SoAd\_MainFunction()

«module» :UpperLayer ("IF") of SoAd

opt data transmitted successfully

<Up>\_[SoAd][If]TxConfirmation(PduIdType, Std\_ReturnType)

AUTOSAR CP R20-11

«module» :TcpIp

Transmit UDP datagram

111 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-110-0"></span>**9.8 Transmission – Upper Layer TP API**

112 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

opt UDP

SoAd\_TxConfirmation(TcpIp\_SocketIdType,

uint16)

Release TcpIp Tx Buffer

Transmit UDP datagram

Transmit TCP segment

opt TCP AND TCP segment ready for Tx

TcpIp\_MainFunction()

Enqueue TCP segment

opt TCP

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

TcpIp\_[ Tcp | Udp ]Transmit( ... )

«module» :UpperLayer ("TP") of SoAd

loop until all data is transmitted

Copy data from <UL> to TcpIp Tx Buffer

length = 0: Query number of available bytes

SoAd\_TpTransmit(Std\_ReturnType, PduIdType,

<Up>\_[SoAd][Tp]CopyTxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, RetryInfoType\*, PduLengthType\*\*)

const PduInfoType\*)

loop until all available Tx data has been copied to TCP/IP buffer(s)

<Up>\_[SoAd][Tp]CopyTxData(BufReq\_ReturnType, PduIdType, PduInfoType\*, RetryInfoType\*, PduLengthType\*\*)

opt TCP ACK received OR (UDP, whole PDU has been copied to TcpIp Tx Buffer)

opt UDP OR (TCP AND ImmediateTpTxConfirmation)

NotifResultType)

<Up>\_[SoAd][Tp]TxConfirmation(PduIdType,

opt (TCP AND ImmediateTpTxConfirmation) AND (all data of PDU confirmed)

<Up>\_[SoAd][Tp]TxConfirmation(PduIdType,

NotifResultType)

«module» :SoAd

SoAd\_MainFunction()

opt PDU header option enabled AND PDU Header not fully written Write PDU Header (resp. remaining part of)

«module» :TcpIp

Acquire TcpIp Tx Buffer

113 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-112-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

<span id="page-112-1"></span>Chapter [10.3](#page-154-0) specifies published information of module SoAd.

comprehension.

*SWS\_BSWGeneral.*

SoAd.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-112-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-112-1) in the specification to guarantee

Chapter [10.2](#page-113-0) specifies the structure (containers) and the parameters of module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

114 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-113-0"></span>**10.2 Containers and configuration parameters**

respective instances of the UdpNm.

<span id="page-113-1"></span>SoAdMainFunctionPeriod.⌋ ( )

*Module Name SoAd*

*Post-Build Variant Support* true

*SWS Item* **ECUC\_SoAd\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Description* Configuration of the SoAd (Socket Adaptor) module.

specific.

the module. ⌋ ( )

**10.2.1 SoAd**

*Included Containers* 

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters are divided into parameters used to enable features, parameters affecting all instances of the UdpNm and parameters affecting the

**[**SWS\_SoAd\_00001**]** ⌈All configuration items shall be located outside the kernel of

**[**SWS\_SoAd\_00208**]** ⌈All timing parameters given as EcucFloatParamDef in unit seconds in the configuration, shall be converted to integer multiples of the parameter

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

containers of the AUTOSAR SoAd module.

SoAdBswModules 0..\* Each container describes a specific BSW module that the SoAd shall interface to. SoAdConfig 1 This container contains the configuration parameters and sub

SoAdGeneral 1 This container contains all global configuration parameters of

SoAd.

SoAdGeneral: EcucParamConfContainerDef

SoAdBswModules: EcucParamConfContainerDef

SoAdConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

**Figure 2: SoAd container**

+container

115 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SoAd: EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

116 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-115-0"></span>**10.2.2 SoAdBswModules**

*Parent Container* SoAd

*Name* SoAdIf

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Configuration Parameters* 

*SWS Item* **ECUC\_SoAd\_00102 :**  *Container Name* SoAdBswModules

*SWS Item* **ECUC\_SoAd\_00104 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00145 :**  *Name* SoAdIfTriggerTransmit *Parent Container* SoAdBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00106 :**  *Name* SoAdIfTxConfirmation *Parent Container* SoAdBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00143 :** 

*Parent Container* SoAdBswModules

*Name* SoAdLocalIpAddrAssigmentChg

*Parent Container* SoAdBswModules

interface to.

PduR module).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies if the BSW module supports the TxConfirmation API or not. Value true means that the API is supported.

> *Link time* -- *Post-build time* --

*Description* Specifies if the BSW module supports the TriggerTransmit API or not. Value true means that the API is supported.

*Description* Each container describes a specific BSW module that the SoAd shall

*Description* Specifies if the BSW module supports the Communication Interface APIs

or not. Value true means that the APIs are supported. A module can have both Communication Interface APIs and Transport Protocol APIs (e.g. the

117 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Link time* -- *Post-build time* --

*Description* Specifies if SoAd shall use (TRUE) the infix "SoAd" when calling an upper

otherwise SoAd would call ABC\_IfRxIndication().

*Description* Specifies if the BSW module supports the LocalIpAddrAssigmentChg API or not. Value true means that the API is supported.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* SoAdTp

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00107 :**  *Name* SoAdSoConModeChg *Parent Container* SoAdBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00105 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00128 :**  *Name* SoAdUseCallerInfix *Parent Container* SoAdBswModules

*Type* EcucBooleanParamDef

*Parent Container* SoAdBswModules

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

module).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies if the BSW module supports the SoConModeChg API or not. Value true means that the API is supported.

*Description* Specifies if the BSW module supports the TransportProtocol APIs or not.

Value true means that the APIs are supported. A module can have both Communication Interface APIs and Transport Protocol APIs (e.g. the PduR

layer module function or not (FALSE). E.g. if SoAdUseCallerInfix is TRUE for the upper layer "ABC" then SoAd will call ABC\_SoAdIfRxIndication()

118 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*SWS Item* **ECUC\_SoAd\_00129 :**  *Name* SoAdUseTypeInfix *Parent Container* SoAdBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00124 :**  *Name* SoAdBswModuleRef *Parent Container* SoAdBswModules

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

parameter definition template).

selects one of them.

module\Socket Adaptor).

*Value Configuration Class Pre-compile time* X All Variants

defined in the corresponding SWS.

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ ECUC-MODULE-CONFIGURATION-VALUES ]

*Description* This is a reference to one BSW module's configuration (i.e. not the ECUC

configuration, what kind of upper layer he deals with. In case of a CDD SoAd expects UL-APIs in form of

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* Specifies if SoAd shall use (TRUE) the API type infix "Tp" or "If" when

calling an upper layer module function or not (FALSE). E.g. if

SoAdUseTypeInfix is TRUE for the upper layer "ABC" then SoAd will call ABC\_IfRxIndication(), otherwise SoAd would call ABC\_RxIndication().

Example, there could be several configurations of PduR and this reference

SoAd has to figure out from the structure of the referenced BSW module's

\_SoAd<If|Tp><function> and expects CDD Pdu configuration structures

according to the Ecu Configuration specification (chapter CDD

In case it is one of the standardized AUTOSAR BSW modules, the configuration structures and API names for interaction with SoAd are

119 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SoAdBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdIf: EcucBooleanParamDef

SoAdTp: EcucBooleanParamDef

SoAdIfTxConfirmation: EcucBooleanParamDef

SoAdSoConModeChg: EcucBooleanParamDef

SoAdLocalIpAddrAssigmentChg: EcucBooleanParamDef

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

SoAdUseCallerInfix: EcucBooleanParamDef defaultValue = true

SoAdUseTypeInfix: EcucBooleanParamDef defaultValue = true SoAdIfTriggerTransmit: EcucBooleanParamDef defaultValue = false

SoAdBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

**Figure 3: SoAd BswModules container**

AUTOSAR CP R20-11

Ecu Configuration Description Template

EcucModuleConfigurationValues

+destination

*ARElement*

120 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-119-0"></span>**10.2.3 SoAdGeneral**

*Parent Container* SoAd

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SoAdGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* SoAdGeneral

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_SoAd\_00003 :** 

*SWS Item* **ECUC\_SoAd\_00002 :**  *Name* SoAdDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00164 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00162 :** 

*Type* EcucBooleanParamDef

*Name* SoAdEnableSecurityEventReporting

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* SoAdGetAndResetMeasurementDataApi

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / Disables the Get and Reset Measurement Data API

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches the reporting of security events to the IdsM: - true: reporting is enabled. - false: reporting is disabled.

*Link time* -- *Post-build time* --

*Description* This container contains all global configuration parameters of SoAd.

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Container Name* SoAdGeneral

*Parent Container* SoAdGeneral

121 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*SWS Item* **ECUC\_SoAd\_00039 :**  *Name* SoAdIPv6AddressEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00062 :**  *Name* SoAdMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SoAd\_00127 :**  *Name* SoAdRoutingGroupMax

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SoAd\_00126 :**  *Name* SoAdSoConMax *Parent Container* SoAdGeneral

*Type* EcucIntegerParamDef

[s].

*Description* Allows for increased memory allocation to store IPv6 addresses.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

otherwise a uint16.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the maximum number of SoAd socket connections.

*Link time* -- *Post-build time* --

*Description* Specifies the maximum number of SoAd routing groups. Furthermore it

defines the platform type used for RoutingGroupIdType. If SoAdRoutingGroupMax is not greater than 256, a uint8 is used,

Furthermore it defines the platform type used for SoAd\_SoConIdType. If SoAdSoConMax is not greater than 256, a uint8 is used, otherwise uint16.

TRUE: Enables support for IPv6 addresses FALSE: Only IPv4 addresses are supported

*Description* Determines the frequency at which the SoAd\_MainFunction() is called in

*Parent Container* SoAdGeneral

*Scope / Dependency* scope: ECU

*Parent Container* SoAdGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 65535

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* SoAdGeneral

122 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

SoAdSecurityEventRefs 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00004 :**  *Name* SoAdVersionInfoApi *Parent Container* SoAdGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Activates the SoAd\_GetVersionInfo() API.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name MultiplicityScope / Dependency* 

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=draft

*Link time* -- *Post-build time* --

TRUE: Enables the SoAd\_GetVersionInfo() API. FALSE: SoAd\_GetVersionInfo() API is not included.

Container for the references to IdsMEvent elements

can be extended by vendor-specific security events.

representing the security events that the SoAd module shall report to the IdsM in case the coresponding security related event occurs (and if SoAdEnableSecurityEventReporting is set to "true"). The standardized security events in this container

123 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

coresponding security related event occurs (and if

SoAdDevErrorDetect: EcucBooleanParamDef

SoAdIPv6AddressEnabled: EcucBooleanParamDef

EcucBooleanParamDef

SoAdSecurityEventRefs: EcucParamConfContainerDef

**Figure 4: SoAd General container**

lowerMultiplicity = 0 upperMultiplicity = 1

max = INF SoAdSoConMax: EcucIntegerParamDef

max = 65535 SoAdGetAndResetMeasurementDataApi:

+parameter

+parameter

Container for the references to IdsMEvent elements representing the security events that the SoAd module shall report to the IdsM in case the

SoAdEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

+parameter

+parameter

defaultValue = false

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+subContainer

<span id="page-122-0"></span>**10.2.4 SoAdSecurityEventRefs**

*Parent Container* SoAdGeneral

*Description* 

*Class* 

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_SoAd\_00165 :**  *Container Name* SoAdSecurityEventRefs

security events.

atp.Status=draft

**Tags:**

SoAd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdGeneral: EcucParamConfContainerDef

+container

AUTOSAR CP R20-11

SoAdVersionInfoApi: EcucBooleanParamDef

SoAdMainFunctionPeriod: EcucFloatParamDef

SoAdRoutingGroupMax: EcucIntegerParamDef

SoAdEnableSecurityEventReporting: EcucBooleanParamDef

defaultValue = false

defaultValue = false

min = 0

min = 0

124 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Configuration Parameters* 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00166 :** 

*Parent Container* SoAdSecurityEventRefs

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_SoAd\_00169 :** 

*Parent Container* SoAdSecurityEventRefs

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_SoAd\_00168 :** 

*Parent Container* SoAdSecurityEventRefs

**Tags:**

*Name* SOAD\_SEV\_DROP\_MSG\_RX\_UDP\_LENGTH

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* SOAD\_SEV\_DROP\_MSG\_RX\_UDP\_SOCKET

atp.Status=draft

*Type* Symbolic name reference to [ IdsMEvent ]

dropped.

**Tags:**

*Name* SOAD\_SEV\_DROP\_PDU\_RX\_TCP

**Tags:**

atp.Status=draft

*Type* Symbolic name reference to [ IdsMEvent ]

*Type* Symbolic name reference to [ IdsMEvent ]

length of the message.

*Description* SoAd dropped a message. The message contains at least one PDU which

*Pre-compile time* X All Variants

*Description* SoAd received a UDP message which violates stack configuration and was

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* SoAd dropped a PDU. The PDU violates stack configuration and was

received via a TCP socket.

No suitable socket connection matching to configuration was found.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

violates stack configuration and was received via a UDP socket . The violation relates to the length of the PDUs compared to the overall

125 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_SoAd\_00170 :** 

*Parent Container* SoAdSecurityEventRefs

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_SoAd\_00167 :** 

*Parent Container* SoAdSecurityEventRefs

*Name* SOAD\_SEV\_DROP\_PDU\_RX\_UDP

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* SOAD\_SEV\_REJECTED\_TCP\_CONNECTION

configuration.

*Type* Symbolic name reference to [ IdsMEvent ]

atp.Status=draft

**Tags:**

*Type* Symbolic name reference to [ IdsMEvent ]

*Link time* -- *Post-build time* --

*Description* SoAd dropped a PDU. The PDU violates stack configuration and was

*Pre-compile time* X All Variants

*Description* SoAd rejected a TCP connection. The connection request violates stack

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

received via a UDP socket.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

126 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SOAD\_SEV\_DROP\_PDU\_RX\_TCP: EcucReferenceDef

SOAD\_SEV\_DROP\_PDU\_RX\_UDP: EcucReferenceDef

SOAD\_SEV\_DROP\_MSG\_RX\_UDP\_LENGTH: EcucReferenceDef

+reference +destination

SOAD\_SEV\_DROP\_MSG\_RX\_UDP\_SOCKET: EcucReferenceDef

SOAD\_SEV\_REJECTED\_TCP\_CONNECTION: EcucReferenceDef

**Figure 5: SoAd Security Events DRAFT**

+reference +destination

+reference +destination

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

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

SoAdGeneral:

AUTOSAR CP R20-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

*(from IdsM)*

Describes the path of a PDU from an upper layer of the SoAd to the socket in the TCP/IP stack for transmission. This PDU

Each container describes a specific routing group which can be enabled or disabled. A routing group consists of PDUs. Routing of PDUs can either be forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a SoAdPduRoute or the other way around

Specifies the configuration of a socket connection group, i.e. specifies the socket connections belonging to the group and the parameters which are common for all socket connections of the group. A socket connection specifies how data can be

received and transmited via a TCP or UDP socket.

Describes the path of a PDU from a socket in the TCP/IP stack to an upper layer of the SoAd after reception in the

can consume meta data items of type SOCKET\_CONNECTION\_ID\_16.

specified by a SoAdSocketRoute.

TCP/IP Stack.

127 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-126-0"></span>**10.2.5 SoAdConfig**

*SWS Item* **ECUC\_SoAd\_00103 :** 

*Container Name Multiplicity Scope / Dependency* 

1..\*

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR SoAd module.

*Container Name* SoAdConfig

*Parent Container* SoAd

SoAdPduRoute 0..\*

SoAdRoutingGroup 0..\*

SoAdSocketRoute 0..\*

SoAdSocketConnectionGrou

p

*Configuration Parameters* 

*Included Containers* 

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdPduRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

128 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

**Figure 6: SoAd Config container**

SoAdConfig: EcucParamConfContainerDef SoAdSocketConnectionGroup:

Specifies the configuration of a socket connection group, i.e. specifies the socket connections belonging to the group and the parameters which are common for all socket connections of the group. A socket connection specifies how data can be received and transmited via a TCP or UDP

129 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* The 6-bit Differentiated Service Field in the IP headers may be used for

packets that have not been classified.

<span id="page-128-0"></span>**10.2.6 SoAdSocketConnectionGroup**

*SWS Item* **ECUC\_SoAd\_00130 :** 

*SWS Item* **ECUC\_SoAd\_00131 :**  *Name* SoAdPduHeaderEnable *Parent Container* SoAdSocketConnectionGroup

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00110 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00158 :** 

*Type* EcucIntegerParamDef

*Parent Container* SoAdSocketConnectionGroup

*Name* SoAdSocketDifferentiatedServicesField

*Name* SoAdSocketAutomaticSoConSetup *Parent Container* SoAdSocketConnectionGroup

SoAd\_CloseSoCon().

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* SoAdConfig

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* true

*Multiplicity* 0..1

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Container Name* SoAdSocketConnectionGroup

socket.

connection.

*Description* Enables the transmission of the PDU header (ID, length) on this socket

FALSE: No SoAd PDU header is used

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

TRUE: add SoAd PDU header before PDU data

*Description* Specifies if the setup of the socket connection shall be done automatically

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

(TRUE) or manually (FALSE) via SoAd\_OpenSoCon() and

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

classifying network traffic. If not set a value of zero is used to indicate

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

label sequences of packets for which it requests special handling by the IPv6 routers, such as non-default quality of service. If not set a Flow Label

of zero is used to indicate packets that have not been labeled.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

default priority specified in the TcpIp module is used.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If IEEE 802.1Q VLAN Tags are used, the specified priority will be used in the VLAN Tag PCP filed. If this optional parameter is not available the

*Description* The 20-bit Flow Label field in the IPv6 header may be used by a source to

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

130 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* Specifies if the local IP address assignment change notification callback

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* SoAdSocketIpAddrAssignmentChgNotification

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_SoAd\_00157 :**  *Name* SoAdSocketFlowLabel

*Type* EcucIntegerParamDef

*Range* 0 .. 1048575

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00112 :** 

*Parent Container* SoAdSocketConnectionGroup

*SWS Item* **ECUC\_SoAd\_00138 :**  *Name* SoAdSocketFramePriority *Parent Container* SoAdSocketConnectionGroup

*Type* EcucIntegerParamDef

*Description* Specifies the priority of the Ethernet frame.

*Parent Container* SoAdSocketConnectionGroup

*Class* 

*Class* 

*Class* 

function of the upper layer shall be called if the assignment of the local IP

address used by this socket connection changes.

*Description* Local UDP or TCP port used for this connection. If this parameter set to 0 SoAd requests TcpIp to select an ephemeral port.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Note: if a wildcard is used in SoAdSocketRemoteAddress AND SoAdSocketUdpListenOnly is FALSE, this parameter must be TRUE. Note: if multiple SoAdSocketConnections are configured for one SoAdSocketConnectionGroup, this parameter must be TRUE.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: SoAdSocketRemoteAddress, SoAdSocketUdpListenOnly,

this optional parameter is not available the default behavior configured for

TcpIpIpV4PathMtuEnabled or TcpIpIpV6PathMtuEnabled is applied.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies if the message acceptance filter is enabled (TRUE) or not

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SoAdSocketConnectionGroup

*Multiplicity* 1

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* false

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00018 :**  *Name* SoAdSocketLocalPort

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SoAd\_00137 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00156 :**  *Name* SoAdSocketPathMTUEnable *Parent Container* SoAdSocketConnectionGroup

*Type* EcucBooleanParamDef

*Parent Container* SoAdSocketConnectionGroup

*Name* SoAdSocketMsgAcceptanceFilterEnabled

(FALSE).

*Parent Container* SoAdSocketConnectionGroup

131 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* Specifies if path MTU discovery shall be performed for this connection. If

the controller in the TcpIp module via the parameter

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: This parameter must not be set to TRUE if

upper layer shall be called in case of SoCon mode change.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

PDU Header if used) the SoAd shall at least be able to buffer for data reception via each socket connection of the socket connection group and

Note: in case of a TCP socket where PduHeaderMode is used and an upper layer with IF-API, the required buffer size can be determined

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Specifies if the SoCon mode change notification callback function of the

*Description* Specifies the amount of data in bytes (PDU data for the upper layer and

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

using an upper layer with TP.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Local IP address and interface used for this connection.

automatically.

TcpIpIpV4PathMtuEnabled or TcpIpIpV6PathMtuEnabled is set to FALSE.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

132 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00017 :**  *Name* SoAdSocketLocalAddressRef *Parent Container* SoAdSocketConnectionGroup

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00111 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00134 :**  *Name* SoAdSocketTpRxBufferMin *Parent Container* SoAdSocketConnectionGroup

*Type* EcucIntegerParamDef

*Parent Container* SoAdSocketConnectionGroup

*Name* SoAdSocketSoConModeChgNotification

*Class* 

133 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00161 :** 

*Parent Container* SoAdSocketConnectionGroup

*Type* Reference to [ SoAdBswModules ]

*Container Name Multiplicity Scope / Dependency* 

*Type* Symbolic name reference to [ TcpIpLocalAddr ]

*Name* SoAdSocketSoConModeChgNotifUpperLayerRef

connection).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

state changes (although it is not a direct upper layer of the socket

*Description* Reference to an additional upper layer that shall receive socket connection

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

group.

SoAdSocketConnection 1..\* Specifies the socket connection of the socket connection

SoAdSocketProtocol 1 Choice container: transport protocol for socket connection

group is either UDP or TCP

Specifies the socket connection (Id and remote address information). Note: Parameters which are common to all socket connections of a socket

> Container to specify the remote address (IP address and port) for a socket connection. If SoAdSocketRemoteAddress is not specified the remote address has to be set by the upper layer

connection group are specified directly at the group.

via SoAd\_SetRemoteAddr().

*Description* Socket connection identifier used as SoConId in the interaction with upper

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

134 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* Specifies the transport protocol and transport protocol specific parameters

SoAdSocketTcp 0..1 TCP is used as transport protocol for the socket connection

SoAdSocketUdp 0..1 UDP is used as transport protocol for the socket connection

used for the socket connections of the socket connection group.

group. Container contains TCP specific parameters.

group. Container contains UDP specific parameters.

<span id="page-133-0"></span>**10.2.7 SoAdSocketConnection**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Container Choices* 

*SWS Item* **ECUC\_SoAd\_00009 :**  *Container Name* SoAdSocketConnection *Parent Container* SoAdSocketConnectionGroup

*SWS Item* **ECUC\_SoAd\_00016 :** 

*Parent Container* SoAdSocketConnection

layers.

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Name* SoAdSocketId

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

SoAdSocketRemoteAddress 0..1

<span id="page-133-1"></span>**10.2.8 SoAdSocketProtocol**

*SWS Item* **ECUC\_SoAd\_00139 :**  *Choice container Name* SoAdSocketProtocol

*Parent Container* SoAdSocketConnectionGroup

*Container Name Multiplicity Scope / Dependency* 

135 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-134-0"></span>**10.2.9 SoAdSocketUdp**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00149 :** 

*Parent Container* SoAdSocketUdp

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. INF]

*Name* SoAdSocketUdpAliveSupervisionTimeout

connection group.

*SWS Item* **ECUC\_SoAd\_00140 :**  *Container Name* SoAdSocketUdp *Parent Container* SoAdSocketProtocol

*SWS Item* **ECUC\_SoAd\_00135 :** 

*Type* EcucIntegerParamDef

*Parent Container* SoAdSocketUdp

*Name* SoAdSocketnPduUdpTxBufferMin

*Description* Specifies that UDP is used as transport protocol for the socket connection

*Description* Specifies the amount of data in bytes (PDU data provided by the upper

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: SoAdTxUdpTriggerMode

*Description* Specifies the time in [s] a UDP socket connection remains in the mode

buffered for transmission of multiple PDUs per UDP.

group and parameters only related to UDP socket connections.

layer and PDU Header if used) the SoAd shall be able to buffer for data transmission via this socket connection in case the UDP message shall be

configured, the required buffer size can be determined automatically. This

Note: in case of a UDP socket and an upper layer with TP API is

optional parameter is only relevant if a nPduUdpTxBuffer is used.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SOAD\_SOCON\_ONLINE after the latest reception of a frame from the remote peer specified by the remote address. If this optional parameter is not enabled UDP Alive Supervision is deactivated for the related socket

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

136 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* Specifies the timeout in [s] a nPduUdpTxBuffer is waiting for a PDU with

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00159 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00024 :**  *Name* SoAdSocketUdpListenOnly

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00154 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00133 :** 

*Parent Container* SoAdSocketUdp

*Name* SoAdSocketUdpTriggerTimeout

*Parent Container* SoAdSocketUdp

*Parent Container* SoAdSocketUdp

*Parent Container* SoAdSocketUdp

*Name* SoAdSocketUdpChecksumEnabled

*Description* Specifies if UDP checksum calculation shall be enabled (TRUE) or skipped

*Description* Specifies if the socket connection group is only used for reception (TRUE)

or used for both reception and transmission (FALSE).

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

contained PDUs does not match the length of the whole message or not (FALSE). Shall only be set to TRUE if SoAdPduHeaderEnable is also set

TriggerMode = TRIGGER\_ALWAYS, i.e. when the timeout expires the nPduUdpTxBuffer is transmitted. Timer is reset after each UDP

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

applies a checksum mechanism itself.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: SoAdSocketProtocol

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: SoAdPduHeaderEnable

*Description* Specifies if UDP messages shall be dropped (TRUE) if the length of all

*Name* SoAdSocketUdpStrictHeaderLenCheckEnabled

to TRUE.

(FALSE) on the related socket. FALSE implies that the upper layer of the socket connection is either capable to handle malformed messages or

transmission. This optional parameter is only relevant if a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

nPduUdpTxBuffer is used.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: SoAdTxUdpTriggerMode

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*No Included Containers* 

*Type* EcucFloatParamDef

137 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

138 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies to use the keep-alive mechanism for this connection. It will not be

Note: This parameter must not be set to TRUE if TcpIpTcpKeepAliveEnabled is set to FALSE.

*Link time* X VARIANT-LINK-TIME

<span id="page-137-0"></span>**10.2.10 SoAdSocketTcp**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* SoAdSocketTcp

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SoAd\_00141 :**  *Container Name* SoAdSocketTcp *Parent Container* SoAdSocketProtocol

*SWS Item* **ECUC\_SoAd\_00147 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00022 :**  *Name* SoAdSocketTcpInitiate *Parent Container* SoAdSocketTcp

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00148 :**  *Name* SoAdSocketTcpKeepAlive

*Type* EcucBooleanParamDef

sockets.

*Parent Container* SoAdSocketTcp

*Name* SoAdSocketTcpImmediateTpTxConfirmation

accepted by TcpIp.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

defined for UDP sockets.

*Description* Specifies that TCP is used as transport protocol for the socket connection

*Description* If set to FALSE, SoAd notifies the TP upper layer via transmit confirmation

*Description* Specifies the initiator for this TCP connection. It will not be defined for UDP

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRUE: This TCP connection is initiated by this module.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRUE: This TCP connection will use the keep-alive mechanism. FALSE: This TCP connection will not use the keep-alive mechanism.

FALSE: This TCP connection is to be initiated in the listen mode.

group and parameters only related to TCP socket connections.

after a Tcp Ack has been received. If set to TRUE, SoAd notifies the TP upper layer via transmit confirmation immediately after transmit has been

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: TcpIpTcpKeepAliveEnabled

*Description* Specifies the interval in seconds between subsequent keepalive probes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: SoAdSocketTcpKeepAlive

*Description* Maximum number of times that TCP retransmits an individual data segment before aborting the connection.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

first keepalive probe.

dependency: SoAdSocketTcpKeepAlive

*Description* Specifies the time in seconds between the last data packet sent and the

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00152 :** 

*Parent Container* SoAdSocketTcp

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00151 :** 

*Type* EcucIntegerParamDef

*Parent Container* SoAdSocketTcp

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00153 :** 

*Parent Container* SoAdSocketTcp

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Range* [0 .. INF] *Default value* 7200 *Post-Build Variant Multiplicity* true

*Name* SoAdSocketTcpKeepAliveTime

*Name* SoAdSocketTcpKeepAliveProbesMax

*Name* SoAdSocketTcpKeepAliveInterval

139 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRUE: This TCP connection will NOT use congestion control. FALSE: This TCP connection will use congestion control.

TcpIp via the parameter TcpIpTcpNagleEnabled is applied.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If the optional parameter is not enabled, the default behavior configured for

Note: This parameter must not be set to FALSE if TcpIpTcpNagleEnabled

layer and PDU Header if used) the SoAd may queue for transmission via TCP at the TcpIp module for each socket connection of this socket

If the optional parameter is not enabled, the amount of data is not limited.

Rationale: prohibits that a socket connection consumes all available transmit buffers at the TcpIp and blocks transmissions via other socket

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: SoAdSocketTcpKeepAlive

*Description* Specifies not to use the congestion control mechanism for this connection.

It will not be defined for UDP sockets.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: TcpIpTcpNagleEnabled

*Description* Specifies the maximum amount of bytes (PDU data provided by the upper

is set to FALSE.

connection group.

connections.

140 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00023 :**  *Name* SoAdSocketTcpNoDelay

*Type* EcucBooleanParamDef

*Parent Container* SoAdSocketTcp

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00142 :**  *Name* SoAdSocketTcpTxQuota

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* SoAdSocketTcp

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

141 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ TcpIpTcpConfigOptionFilter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies which TCP option filter shall be applied on the related socket.

*Scope / Dependency* scope: local

*Parent Container* SoAdSocketTcp

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* 

*Class* 

*Class* 

*SWS Item* **ECUC\_SoAd\_00155 :** 

*SWS Item* **ECUC\_SoAd\_00163 :** 

*Parent Container* SoAdSocketTcp

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*No Included Containers* 

*Name* SoAdSocketTcpTlsConnectionRef

the parameter.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ TcpIpTlsConnection ]

*Name* SoAdSocketTCPOptionFilterRef

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

call Tcpip\_ChangeParameter with the reference to the TLS connection as

*Description* If set the TCP socket is assigned to a TLS connection. The SoAd need to

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

SoAdSocketTcpNoDelay: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcpTxQuota: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTcpKeepAliveProbesMax: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0

SoAdSocketTcpKeepAliveTime: EcucFloatParamDef min = 0 max = INF defaultValue = 7200 lowerMultiplicity = 0 upperMultiplicity = 1

142 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

+parameter

+parameter

SoAdSocketRemoteIpAddress: EcucStringParamDef

SoAdSocketRemotePort: EcucIntegerParamDef min = 0 max = 65535

+destination

SoAdBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdSocketTcpInitiate: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

SoAdSocketTcpImmediateTpTxConfirmation: EcucBooleanParamDef defaultValue = false

upperMultiplicity = 1 SoAdSocketTcpKeepAliveInterval:

+parameter

+parameter

+parameter

+parameter

SoAdSocketTcpKeepAlive: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

> EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketTCPOptionFilterRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SoAdSocketTcpTlsConnectionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpAddrId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

> SoAdSocketUdpListenOnly: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SoAdSocketnPduUdpTxBufferMin: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketUdpStrictHeaderLenCheckEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SoAdSocketUdpChecksumEnabled: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1 SoAdSocketSoConModeChgNotifUpperLayerRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

SoAdSocketId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

SoAdSocketMsgAcceptanceFilterEnabled: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

+choice

+choice

SoAdSocketDifferentiatedServicesField: EcucIntegerParamDef

> min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

SoAdSocketUdp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketRemoteAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

SoAdConfig: EcucParamConfContainerDef

SoAdSocketLocalAddressRef: EcucReferenceDef requiresSymbolicNameValue = true SoAdSocketLocalPort: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0

+parameter

+destination

+parameter

+parameter

SoAdSocketProtocol: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+parameter

+parameter

SoAdSocketTpRxBufferMin: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketFramePriority: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+parameter

+subContainer

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketFlowLabel: EcucIntegerParamDef min = 0 max = 1048575 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

SoAdSocketAutomaticSoConSetup: EcucBooleanParamDef defaultValue = true

SoAdPduHeaderEnable: EcucBooleanParamDef

> SoAdSocketSoConModeChgNotification: EcucBooleanParamDef defaultValue = false

> > SoAdSocketTcp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketPathMTUEnable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

SoAdSocketIpAddrAssignmentChgNotification: EcucBooleanParamDef defaultValue = false

AUTOSAR CP R20-11

TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTcpConfigOptionFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdSocketUdpAliveSupervisionTimeout: EcucFloatParamDef

SoAdSocketUdpTriggerTimeout: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+destination

+destination

143 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

**Figure 7: SoAd Socket Connection Group container**

address and port) for a socket connection.

*Description* IP address of remote node. The configured address must be of the same

SoAdSocketLocalAddressRef .

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: TcpIpDomainType

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

message acceptance policy for more details.

*Description* Remote UDP or TCP port used for this connection.

be set by the upper layer via SoAd\_SetRemoteAddr().

"ANY". See message acceptance policy for more details.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

To accept any remote port, set SoAdSocketRemotePort to 0. See

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Subcontainer of SoAdSocketConnection to specify the remote address (IP

If SoAdSocketRemoteAddress is not specified the remote address has to

TcpIpDomainType (i.e. IPv4 or IPv6) as the TcpIpLocalAddr referred by

To accept any remote IP address, set SoAdSocketRemoteIpAddress to

<span id="page-142-0"></span>**10.2.11 SoAdSocketRemoteAddress**

*SWS Item* **ECUC\_SoAd\_00113 :**  *Container Name* SoAdSocketRemoteAddress *Parent Container* SoAdSocketConnection

*SWS Item* **ECUC\_SoAd\_00019 :** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00020 :**  *Name* SoAdSocketRemotePort *Parent Container* SoAdSocketRemoteAddress

*Type* EcucIntegerParamDef

*Name* SoAdSocketRemoteIpAddress *Parent Container* SoAdSocketRemoteAddress

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

144 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-143-0"></span>**10.2.12 SoAdSocketRoute**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00035 :** 

*Parent Container* SoAdSocketRoute

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

*Scope / Dependency* scope: local

*Name* SoAdRxSocketConnOrSocketConnBundleRef

*Type* Choice reference to [ SoAdSocketConnection ,

*Container Name Multiplicity Scope / Dependency* 

SoAdSocketConnectionGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: SoAdRxUpperLayerType

SoAdSocketRouteDest 1..\* Container which specifies the socket route destination.

*Class* 

*SWS Item* **ECUC\_SoAd\_00008 :**  *Container Name* SoAdSocketRoute *Parent Container* SoAdConfig

*SWS Item* **ECUC\_SoAd\_00036 :**  *Name* SoAdRxPduHeaderId *Parent Container* SoAdSocketRoute

*Type* EcucIntegerParamDef *Range* 0 .. 4294967296

*Description* Describes the path of a PDU from a socket in the TCP/IP stack to an upper layer of the SoAd after reception in the TCP/IP Stack.

*Description* ID contained in the packet received on the TCP/IP connection if the PDU

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

related to a SoAdSocketConnection belonging to a

on which the PDU was received. The reference to a

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Choice Reference to a SocketConnection or to a SocketConnectionGroup

dependency: Parameter shall be configured for SoAdSocketRoute that is

SoAdSocketConnectionGroup with SoAdPduHeaderEnable set to TRUE.

SocketConnectionGroup shall only be used for upper layers with IF API.

header option is enabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SoAdRxPduRef: EcucReferenceDef

+destination

+destination

+subContainer

+reference

+parameter

+parameter

+reference

**Figure 8: SoAd Socket Route container**

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdRxUpperLayerType: EcucEnumerationParamDef

> SoAdRxPduId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 SoAdRxRoutingGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRxSocketConnOrSocketConnBundleRef: EcucChoiceReferenceDef

SoAdRxPduHeaderId: EcucIntegerParamDef min = 0 max = 4294967296 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketRouteDest: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+parameter

+reference

145 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SoAdSocketRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R20-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IF: EcucEnumerationLiteralDef

+literal

+literal

+destination

+destination

TP: EcucEnumerationLiteralDef

> SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Describes the upper layer destination PDU for a message received on a

Multiple socket route destinations in the SoAdSocketRoute can only be used for upper layers of interface type (IF) and only for SoAdSocketRoute referring a SocketConnectionGroup. In this case SoAdRoutingGroups shall be used to map each SoAdSocketRouteDest uniquely to different socket

TcpIp socket. This PDU can produce meta data items of type

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SOCKET\_CONNECTION\_ID\_16.

connections of the SocketConnectionGroup.

*Description* This unique identifier is used for a receive cancellation request from an

upper layer of the SoAd.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

146 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* Specifies the upper layer interface type (must be "IF" in case of multiple RxPdus).

TP TP interface

<span id="page-145-0"></span>**10.2.13 SoAdSocketRouteDest**

*Description* 

*Class* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Value* 

*Class* 

*Configuration* 

*Dependency* 

*SWS Item* **ECUC\_SoAd\_00115 :**  *Name* SoAdRxUpperLayerType *Parent Container* SoAdSocketRouteDest

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_SoAd\_00038 :** 

*Parent Container* SoAdSocketRouteDest

*Description* Reference to the global PDU structure

*Name* SoAdRxPduRef

*Range* IF If interface

*SWS Item* **ECUC\_SoAd\_00114 :**  *Container Name* SoAdSocketRouteDest *Parent Container* SoAdSocketRoute

*SWS Item* **ECUC\_SoAd\_00116 :** 

*Parent Container* SoAdSocketRouteDest

*Type* EcucIntegerParamDef

*Name* SoAdRxPduId

147 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_SoAd\_00117 :**  *Name* SoAdRxRoutingGroupRef *Parent Container* SoAdSocketRouteDest

*Type* Reference to [ SoAdRoutingGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: The same SoAdRoutingGroup shall not be referenced by

multiple SoAdSocketRouteDest of the same SoAdSocketRoute.

*Description* Reference to the routing group. Mandatory if the parent SoAdSocketRoute contains more than one SoAdSocketRouteDest."

<Up>\_[SoAd][If]TriggerTransmit just before

context of the SoAd\_IfTransmit API.

the transmission executes.

Describes the path of a PDU from an upper layer of the SoAd to the socket in the TCP/IP stack for transmission. This PDU can consume meta data

This parameter is only relevant if the PDU collection feature is enabled. Shall only be set to SOAD\_COLLECT\_LAST\_IS\_BEST if the related upper layer is configured

SOAD\_COLLECT\_QUEUED The PDU data will instantly be stored in the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: SoAdSocketnPduUdpTxBufferMin, SoAdIfTriggerTransmit

items of type SOCKET\_CONNECTION\_ID\_16.

*Description* Specifies if this PDU shall be collected using a queued or last-is-best semantics.

with SoAdIfTriggerTransmit set to TRUE.

*Description* Tx PDU ID of the PDU coming from the PDU Router.

*Value Configuration Class Pre-compile time* X All Variants

*Range* IF If Interface

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies the upper layer interface type (must be "IF" in case of multiple

*Range* SOAD\_COLLECT\_LAST\_IS\_BEST The PDU data will be fetched via

148 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

TP TP Interface

<span id="page-147-0"></span>**10.2.14 SoAdPduRoute**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*SWS Item* **ECUC\_SoAd\_00160 :** 

*Parent Container* SoAdPduRoute

*Description* 

*SWS Item* **ECUC\_SoAd\_00007 :**  *Container Name* SoAdPduRoute *Parent Container* SoAdConfig

*Name* SoAdTxPduCollectionSemantics

*Type* EcucEnumerationParamDef

*Default value* SOAD\_COLLECT\_QUEUED

scope: local

*SWS Item* **ECUC\_SoAd\_00031 :** 

*Name* SoAdTxPduId *Parent Container* SoAdPduRoute

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* SoAdPduRoute

*Multiplicity* 1

*SWS Item* **ECUC\_SoAd\_00118 :**  *Name* SoAdTxUpperLayerType

PduRoutes).

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

149 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Post-Build Variant Value* true

*Scope /* 

*Included Containers* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

scope: ECU

*SWS Item* **ECUC\_SoAd\_00030 :** 

*Type* Reference to [ Pdu ]

*Description* Reference to the global PDU structure

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SoAdPduRouteDest 1..\* Container which specifies the PDU route destination.

*Name* SoAdTxPduRef *Parent Container* SoAdPduRoute

*Value* 

*Class* 

*Configuration* 

*Dependency* 

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucEnumerationParamDef IF: EcucEnumerationLiteralDef

+destination

+reference

+parameter

**Figure 9: SoAd Pdu Route container**

+parameter

+literal

+parameter

+literal

+literal

SoAdTxSocketConnOrSocketConnBundleRef: EcucChoiceReferenceDef

TP: EcucEnumerationLiteralDef

SoAdTxPduHeaderId: EcucIntegerParamDef min = 0 max = 4294967296 lowerMultiplicity = 0 upperMultiplicity = 1

SoAdTxRoutingGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

SoAdTxUdpTriggerMode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdTxUdpTriggerTimeout: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

> SOAD\_COLLECT\_QUEUED: EcucEnumerationLiteralDef

SOAD\_COLLECT\_LAST\_IS\_BEST: EcucEnumerationLiteralDef

SoAdTxPduRef: EcucReferenceDef

+parameter

+reference

+parameter

+subContainer

SoAdTxUpperLayerType:

SoAdPduRouteDest: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> SoAdTxPduCollectionSemantics: EcucEnumerationParamDef defaultValue = SOAD\_COLLECT\_QUEUED

+parameter +literal

SoAdTxPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

150 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SoAdPduRoute: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R20-11

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

TRIGGER\_ALWAYS: EcucEnumerationLiteralDef

TRIGGER\_NEVER: EcucEnumerationLiteralDef

+literal

+literal

151 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-150-0"></span>**10.2.15 SoAdPduRouteDest**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00136 :**  *Name* SoAdTxUdpTriggerMode *Parent Container* SoAdPduRouteDest

*Type* EcucEnumerationParamDef

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*SWS Item* **ECUC\_SoAd\_00119 :**  *Container Name* SoAdPduRouteDest *Parent Container* SoAdPduRoute

*SWS Item* **ECUC\_SoAd\_00120 :**  *Name* SoAdTxPduHeaderId *Parent Container* SoAdPduRouteDest

*Type* EcucIntegerParamDef *Range* 0 .. 4294967296

*Description* Specifies the PDU route destination.

enabled.

*Description* ID to be sent on the TCP/IP connection if the PDU header option is

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies whether a PDU triggers the transmission of the nPduUdpTxBuffer.

This parameter is only relevant for UDP connections.

*Range* TRIGGER\_ALWAYS PDU triggers the transmission

SoAdTxUpperLayerType set to "IF".

upper layers belonging to the related socket connection have

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

related to a SoAdSocketConnection belonging to a

dependency: Parameter shall be configured for SoAdPduRouteDest that is

SoAdSocketConnectionGroup with SoAdPduHeaderEnable set to TRUE.

If this parameter is set to TRIGGER\_NEVER, SoAd shall use an nPduUdpTxBuffer for the related socket connection. nPduUdpTxBuffer can only be used for upper layers with IF API, i.e. this parameter shall only be set to TRIGGER\_NEVER if all

TRIGGER\_NEVER PDU does not trigger the transmission

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

152 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Description* Choice Reference to a SocketConnection or to a SocketConnectionGroup

on which the PDU is to be sent on. The reference to a

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SocketConnectionGroup shall only be used for upper layers with IF API.

*Scope /* 

scope: local

*SWS Item* **ECUC\_SoAd\_00150 :**  *Name* SoAdTxUdpTriggerTimeout

*Parent Container* SoAdPduRouteDest

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* true

*SWS Item* **ECUC\_SoAd\_00034 :** 

*Parent Container* SoAdPduRouteDest

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_SoAd\_00123 :**  *Name* SoAdTxRoutingGroupRef *Parent Container* SoAdPduRouteDest

*Description* Reference to the routing group.

*Type* Reference to [ SoAdRoutingGroup ]

dependency: SoAdSocketProtocol, SoAdTxUpperLayerType

*Description* Specifies the timeout in [s] the nPduUdpTxBuffer shall be transmitted at

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SoAdSocketConnectionGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* SoAdTxSocketConnOrSocketConnBundleRef

*Type* Choice reference to [ SoAdSocketConnection ,

dependency: SoAdTxUdpTriggerMode

the latest after this PDU is put into the buffer. This optional parameter is

only relevant if SoAdTxUdpTriggerMode is TRIGGER\_NEVER.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Dependency* 

*Class* 

*Class* 

153 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

*Scope / Dependency* scope: local

*No Included Containers* 

dependency: SoAdTxUpperLayerType

Each container describes a specific routing group which can be enabled or disabled. A routing group consists of PDUs. Routing of PDUs can either be forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a SoAdPduRoute or the other way around

specified by a SoAdSocketRoute.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* If set to true this routing group will be enabled after initializing the SoAd module (i.e. enabled in the SoAd\_Init function).

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

referenced by this routing group can be triggered via SoAd\_IfRoutingGroupTransmit (TRUE) or not (FALSE).

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies if the If-TxPDUs related to the PduRouteDest containers

*Link time* -- *Post-build time* --

154 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-153-0"></span>**10.2.16 SoAdRoutingGroup**

*Parent Container* SoAdConfig

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SoAd\_00122 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SoAd\_00146 :** 

*Type* EcucBooleanParamDef

*Parent Container* SoAdRoutingGroup

*Name* SoAdRoutingGroupTxTriggerable

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* SoAdRoutingGroup

*Name* SoAdRoutingGroupIsEnabledAtInit

*SWS Item* **ECUC\_SoAd\_00109 :**  *Container Name* SoAdRoutingGroup

*SWS Item* **ECUC\_SoAd\_00121 :**  *Name* SoAdRoutingGroupId *Parent Container* SoAdRoutingGroup

*Description* Unique ID of Routing Group

*Value Configuration Class Pre-compile time* X All Variants

SoAdRoutingGroupId: EcucIntegerParamDef

symbolicNameValue = true

SoAdRoutingGroupIsEnabledAtInit: EcucBooleanParamDef

SoAdRoutingGroupTxTriggerable: EcucBooleanParamDef

defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535

+parameter

+parameter

+parameter

<span id="page-154-0"></span>**Figure 10: SoAd Routing Group container**

155 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

SoAdRoutingGroup: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

156 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-155-0"></span>**10.3Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

157 of 157 Document ID 416: AUTOSAR\_SWS\_SocketAdaptor 

<span id="page-156-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_SoAd\_00296]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333,