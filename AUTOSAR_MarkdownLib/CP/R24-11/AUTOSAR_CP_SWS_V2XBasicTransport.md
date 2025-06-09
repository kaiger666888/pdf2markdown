**Document Title** Specification of Vehicle-2-X Basic Transport

**Document Change History**

• No content changes

<User>\_RxIndication()

V2xBtp\_GetVersionInfo

introduction of V2xDM

• Editorial Changes

• Editorial Changes

• Editorial Changes

published

5

1 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

• Editorial changes to reflect the

transaction ID

• Removal of Tx confirmation and

• Clarification of upper layer interface of

• Renamed V2Btp\_GetVersionInfo to

• Added support for C2CCC BSP 1.3

• Corrections on init and configuration

• Update to ETSI EN 302 636-5-1 V2.1.1

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 794

• Editorial Changes

• Initial Release

4

2 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-16-0) 17

4 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

[8.1 Imported types](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2 Type definitions](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.1 V2xBtp\\_TxParamsType](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.2 V2xBtp\\_RxParamsType](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [8.3 Function definitions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.1 V2xBtp\\_Init](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.2 V2xBtp\\_GetVersionInfo](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.3 V2xBtp\\_Transmit](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.4 Callback notifications](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.1 V2xBtp\\_RxIndication](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.2 V2xBtp\\_CopyTxData](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [8.5 Expected interfaces](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[7.1 General Functionality](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Message Reception](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Message Transmission](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Error Classification](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.1 Development Errors](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.2 Runtime Errors](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.3 Production Errors](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.4 Extended Production Errors](#page-15-2) . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 AUTOSAR DET \(Default Error Tracer\)](#page-11-1) . . . . . . . . . . . . . . . . . . . 12 [5.2 AUTOSAR EcuM \(Ecu State Manager\)](#page-11-2) . . . . . . . . . . . . . . . . . . . 12 [5.3 AUTOSAR V2xFac \(Vehicle-2-X Facilities\)](#page-11-3) . . . . . . . . . . . . . . . . . 12 [5.4 AUTOSAR V2xGn \(Vehicle-2-X GeoNetworking\)](#page-11-4) . . . . . . . . . . . . . 12

[1.1 Architectural overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Functional overview](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[8.5.1 Mandatory Interfaces](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5.2 Optional interfaces](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5.3 Configurable Interfaces](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [8.5.3.1 <User>\\_RxIndication](#page-24-1) . . . . . . . . . . . . . . . . . . . 25

[9 Sequence diagrams](#page-25-0) 26

[10 Configuration specification](#page-27-0) 28

[A History of Specification Items](#page-33-0) 34

[R24-11.](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.1.1 Added Specification Items in R24-11](#page-33-2) . . . . . . . . . . . . . . . 34 [A.1.2 Changed Specification Items in R24-11](#page-33-3) . . . . . . . . . . . . . 34 [A.1.3 Deleted Specification Items in R24-11](#page-33-4) . . . . . . . . . . . . . . 34

[R23-11.](#page-33-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.2.1 Added Specification Items in R23-11](#page-33-6) . . . . . . . . . . . . . . . 34 [A.2.2 Changed Specification Items in R23-11](#page-35-0) . . . . . . . . . . . . . 36 [A.2.3 Deleted Specification Items in R23-11](#page-35-1) . . . . . . . . . . . . . . 36

[R22-11.](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [A.3.1 Added Specification Items in R22-11](#page-36-1) . . . . . . . . . . . . . . . 37 [A.3.2 Changed Specification Items in R22-11](#page-38-0) . . . . . . . . . . . . . 39 [A.3.3 Deleted Specification Items in R22-11](#page-38-1) . . . . . . . . . . . . . . 39 [A.4 Constraint Item History of this document compared to AUTOSAR R22-11.3](#page-38-2)9 [A.4.1 Added Constraints in R22-11](#page-38-3) . . . . . . . . . . . . . . . . . . . 39 [A.4.2 Changed Constraints in R22-11](#page-38-4) . . . . . . . . . . . . . . . . . 39 [A.4.3 Deleted Constraints in R22-11](#page-38-5) . . . . . . . . . . . . . . . . . . 39

[A.1 Specification Item History of this document compared to AUTOSAR](#page-33-1)

[A.2 Specification Item History of this document compared to AUTOSAR](#page-33-5)

[A.3 Specification Item History of this document compared to AUTOSAR](#page-36-0)

5 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

[9.1 Transmit Request](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [9.2 Receive Indication](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[10.1 How to read this chapter](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [10.2 Containers and configuration parameters](#page-27-2) . . . . . . . . . . . . . . . . . . 28 [10.2.1 Variants](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [10.2.1.1 VARIANT-PRE-COMPILE](#page-27-4) . . . . . . . . . . . . . . . . 28 [10.2.2 V2xBtp](#page-27-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [10.2.3 V2xBtpGeneral](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [10.2.4 V2xBtpRxIndicationFunction](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [10.3 Published Information](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

<span id="page-5-0"></span>**1 Introduction and functional overview**

it will try to follow the same order as the BTP specification.

functionality explained in sections [1.2,](#page-6-0) [7.1,](#page-13-1) [7.2,](#page-13-2) [7.3](#page-14-0) of this document.

stack within the AUTOSAR architecture.

<span id="page-5-1"></span>**1.1 Architectural overview**

architecture is shown in the figure below.

document).

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X Basic Transport (called "V2xBtp module" in this

V2xBtp module together with Vehicle-2-X Facilities [\[1\]](#page-8-2) (V2xFac), Vehicle-2-X GeoNetworking [\[2\]](#page-8-3) (V2xGn), Vehicle-2-X Management [\[3\]](#page-8-4) (V2xM), Vehicle-2-X Data Manager [\[4\]](#page-8-5) (V2xDM) and AUTOSAR BSW module Ethernet Interface [\[5\]](#page-8-6) (EthIf) forms the V2X

The base for this document is the BTP specification [\[6\]](#page-8-7). It is assumed that the reader is familiar with this specification. This document will not redefine BTP functionality, but

V2xBtp module provides services to and is dependent on the upper V2xFac module and uses the services of and gets services from the lower V2xGn module to realize its

Positioning of the V2xBtp module within the AUTOSAR BSW and the Layered Software

**Figure 1.1: AUTOSAR BSW software architecture - V2xBtp module scope**

6 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

V2xBtp module implements the BTP protocol specified in [\[6\]](#page-8-7), which is a lightweight

V2xBtp module resides on top of the V2xGn module [\[2\]](#page-8-3), which implements the GeoNetworking protocol specified in [\[7\]](#page-8-8) and [\[8\]](#page-8-9) and below the V2xFac module specified in [\[1\]](#page-8-2). It multiplexes/demultiplexes messages from different processes at the V2xFac module and provides a connectionless, unreliable (i.e. packets can arrive out-of-order, appear duplicated or can be lost), end-to-end packet transport service similar to UDP [\[9\]](#page-8-10) in the ITS ad hoc network [\[10\]](#page-8-11). The design of BTP assumes that entities using the protocol are either tolerant against the unreliable packet transport or provide appropriate mechanisms for reliable communication themselves. It adopts the concept of ports from the IP suite and assigns well-known ports to specific ITS facilities layer protocols. The usage of ports is similar to the two-stage packet transport in the IP protocol suite but in the case of BTP, the GeoNetworking protocol transports the packets among the ITS stations and the BTP protocol delivers the packets to the entities at the ITS facilities

Upper layers can access the transport services provided by the V2xBtp module via the API primitive [V2xBtp\\_Transmit\(\)](#page-20-2) by supplying the necessary data. In order to provide its packet transport services, V2xBtp module relies on the services of the V2xGn module (i.e. calls V2XGn\_Transmit()). V2xBtp module also provides services for the V2xFac module by providing message receive notification and payload of the BTP packet that is received from the peer BTP entity by calling V2xFac\_RxIndication() (as described in [\[SWS\\_V2xBtp\\_00015\]](#page-13-3)). It also provides the callback [V2xBtp\\_RxIndi](#page-21-2)[cation\(\)](#page-21-2) to the V2xGn module so that it can get message receive notification and

payload of the GN packet that is received from the peer GeoNetworking entity.

According to the explanations above and the specification in [\[6\]](#page-8-7), responsibilities of the

• Multiplexes messages from different processes at the V2xFac Module, e.g. CAM and DENM from the cooperative awareness basic service [\[11\]](#page-8-12) and the decentralized environmental notification basic service [\[12\]](#page-8-13) for the transmission of packets via the V2xGn module as well as de-multiplexing at the destination BTP protocol

• Accepting message transmit requests along with protocol control information from the upper layer (V2xFac module) and transmitting the data using the ser-

• Providing message receive notification and payload of the received packet to the

7 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

upper layer (i.e. V2xFac module) when a BTP packet is received.

<span id="page-6-0"></span>**1.2 Functional overview**

layer.

entity.

protocol that requires minimal processing.

V2xBtp module can be summarized as follows:

vices of the V2xGn module.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

BTP Basic Transport Protocol

DET Default Error Tracer GN GeoNetworking

IP Internet Protocol PDU Protocol Data Unit UDP User Datagram Protocol

ITS Intelligent Transport System

CAM Cooperative Awareness Message

The glossary below includes acronyms and abbreviations relevant to the

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

V2XBasicTransport module that are not included in the Autosar Glossary [\[13\]](#page-8-14).

BTP-A BTP header type denoting interactive packet transport BTP-B BTP header type denoting non-interactive packet transport

DENM Decentralized Environmental Notification Message

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-2"></span>[1] Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-8-3"></span>[2] Specification of Vehicle-2-X Geo Networking AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-8-4"></span>[3] Specification of Vehicle-2-X Management AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-8-5"></span>[4] Specification of Vehicle-2-X Data Manager AUTOSAR\_CP\_SWS\_V2XDataManager

AUTOSAR\_CP\_SWS\_EthernetInterface

port Protocols; Sub-part 1: Basic Transport Protocols

munications; Sub-part 1: Media-Independent Functionality

<span id="page-8-6"></span>[5] Specification of Ethernet Interface

G5

tecture

<span id="page-8-14"></span>[13] Glossary

Basic Service

<span id="page-8-10"></span>[9] User Datagram Protocol

<https://rfc-editor.org/rfc/rfc768.txt>

mental Notification Basic Service

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-15"></span>[14] General Specification of Basic Software Modules

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-16"></span>[15] Specification of Default Error Tracer

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-7"></span>[6] EN 302 636-5-1 V2.1.1: Vehicular Communication; Geonetworking; Part 5: Trans-

<span id="page-8-8"></span>[7] EN 302 636-4-1 V1.3.1: Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

<span id="page-8-9"></span>[8] TS 102 636-4-2 V1.1.1: Intelligent Transport Systems (ITS); GeoNetworking; Part 4: Geographical addressing and forwarding for point-to-point and point-tomultipoint communications; Sub-part 2: Media-dependent functionalities for ITS-

<span id="page-8-11"></span>[10] EN 302 665 V1.1.1: Intelligent Transport Systems (ITS); Communications Archi-

<span id="page-8-12"></span>[11] EN 302 637-2 V1.4.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2: Specification of Cooperative Awareness

<span id="page-8-13"></span>[12] EN 302 637-3 V1.3.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of Decentralized Environ-

9 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-9-3"></span>[18] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-9-2"></span>[17] General Requirements on Basic Software Modules

<span id="page-9-4"></span>[19] TS 302 636-1 V1.2.1: Intelligent Transport Systems (ITS); GeoNetworking; Part

<span id="page-9-5"></span>[20] TS 302 636-2 V1.2.1: Intelligent Transport Systems (ITS); GeoNetworking; Part

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-8-15), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

<span id="page-9-1"></span>[16] Specification of ECU State Manager

AUTOSAR\_CP\_RS\_BSWGeneral

1: Requirements

<span id="page-9-0"></span>**3.2 Related specification**

quired specification for V2xBtp.

2: Scenarios

also valid for V2xBtp.

<span id="page-10-0"></span>**4 Constraints and assumptions**

releases of the AUTOSAR standard.

This specification is applicable to all car domains.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by

• AUTOSAR R19-11 only focuses on the European version of car-to-car communication as defined by ETSI. Extension to other regions are planned for future

11 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

the Basic System Standards Profile from Car-2-Car-Consortium.

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>**5.1 AUTOSAR DET (Default Error Tracer)**

<span id="page-11-2"></span>**5.2 AUTOSAR EcuM (Ecu State Manager)**

<span id="page-11-3"></span>**5.3 AUTOSAR V2xFac (Vehicle-2-X Facilities)**

[\[SWS\\_V2xBtp\\_00015\]](#page-13-3)) service for the V2xFac Module.

<span id="page-11-4"></span>**5.4 AUTOSAR V2xGn (Vehicle-2-X GeoNetworking)**

[\[SWS\\_V2xBtp\\_00017\]](#page-14-3)) to be provided by the V2xGn module.

[\[SWS\\_V2xBtp\\_00016\]](#page-13-4)) service for the V2xBtp module.

function of the DET Module [\[15\]](#page-8-16).

modules use.

[8.3.1.](#page-19-1)

This section describes the relations of the V2xBtp module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xBtp module and the V2xBtp services that these

In development mode, the V2xBtp module reports errors through the Det\_ReportError

The EcuM [\[16\]](#page-9-1) initializes the V2xBtp module by calling [V2xBtp\\_Init\(\)](#page-19-2) specified in

The API used by the V2xBtp module consists of a notification service as basic agent for the transfer of BTP related data to the target upper layer namely the V2xFac Module. The callback service called by the V2xBtp module is declared and placed inside the V2xFac module. This callback provides receive indication (V2xFac\_RxIndication, see

The V2xBtp module assumes a transmit request primitive (V2xGn\_Transmit [\[2\]](#page-8-3), see

The V2xBtp module provides a notification service used by the V2xGn module. The callback called by the V2xGn module is declared and placed inside the V2xBtp module. This callback provides receive indication (V2xBtp\_RxIndication specified in [8.4.1,](#page-21-1) see

12 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

[\[SWS\\_V2xBtp\\_00011\]](#page-13-5) [\[SWS\\_V2xBtp\\_20273\]](#page-14-4)

[\[SWS\\_V2xBtp\\_00036\]](#page-27-6)

[\[SWS\\_V2xBtp\\_20274\]](#page-14-5)

The following tables reference the requirements specified in [\[17\]](#page-9-2) and [\[18\]](#page-9-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

**Table 6.1: Requirements Tracing**

13 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-compile configuration

ETSI compliant Basic Transport

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-2"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-12-1"></span>**[SRS\_V2X\_00631]** The V2X system shall support an

Protocol

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 General Functionality**

*Upstream requirements:* [SRS\\_V2X\\_00631](#page-12-1)

in [\[6\]](#page-8-7), unless specified otherwise in this documentc

format and structure as specified in chapter 7.c

<span id="page-13-2"></span>**7.2 Message Reception**

V2xBtpRxIndicationFunctionName.

once a GN packet is received from the peer GN entity.c

dropped silently.c

specified in [\[19\]](#page-9-4) and support the scenarios specified in [\[20\]](#page-9-5).c

dThe V2xBtp module shall implement the Basic Transport Protocol (BTP) as specified

<span id="page-13-6"></span>**[SWS\_V2xBtp\_00012]** dThe BTP protocol shall meet the BTP related requirements

<span id="page-13-7"></span>**[SWS\_V2xBtp\_00013]** dThe V2xBtp Module shall encapsulate the payload from the V2xFac module with a BTP B header only as specified in [\[6\]](#page-8-7) chapter 6 with the header

<span id="page-13-3"></span>**[SWS\_V2xBtp\_00015]** dIf a packet received by the V2xBTP with a port number that matches a port number contained in one of the containers configured in [V2xBtpDestinationPort](#page-31-0), the V2xBtp module shall call the function with the corresponding name configured in this container [V2xBtpRxIndicationFunctionName](#page-31-1)

If no configuration item for [V2xBtpDestinationPort](#page-31-0) is found, the packet shall be

Note: To call the V2xFacilities, one container per BTP port should be configured with the function name V2xFac\_RxIndication added in the

<span id="page-13-4"></span>**[SWS\_V2xBtp\_00016]** dThe V2xBtp module shall get the data (BTP packet) and the GeoNetworking parameters of a received GeoNetworking packet via the [V2xBtp\\_-](#page-21-2) [RxIndication\(\)](#page-21-2) callback. This callback shall be triggered by the V2xGn module

14 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

to pass the payload and the GeoNetworking parameters to the V2xFac module.

<span id="page-13-5"></span>**[SWS\_V2xBtp\_00011]**

<span id="page-14-3"></span>**[SWS\_V2xBtp\_00017]** dThe V2xBtp module shall provide the API [V2xBtp\\_Trans-](#page-20-2)

<span id="page-14-6"></span>**[SWS\_V2xBtp\_00018]** dSource protocol operations when [V2xBtp\\_Transmit\(\)](#page-20-2) is

<span id="page-14-7"></span>**[SWS\_V2xBtp\_00019]** dThe V2xBtp module transmits BTP packets to a peer BTP entity using the V2xGn\_Transmit() API provided by the V2xGn module. The parameters for V2xGn\_Transmit() shall be set according to [\[6\]](#page-8-7) chapter 8.2. The parameters are provided to the V2xBtp module by the V2xFac module with a call to [V2xBtp\\_Trans-](#page-20-2)

dThe V2xBtp module shall employ BTP-B headers. Consequently, the GeoNetworking

Section "Error Handling" of the document [\[14\]](#page-8-15) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-14-8"></span>**[SWS\_V2xBtp\_00037]** dIn case development error detection is enabled for the BTP module, the BTP module shall check API parameters for validity and report detected

15 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

dThe V2xBtp module shall set the destination port info field to the value 0.c

[mit\(\)](#page-20-2) to service transmit requests from the V2xFac module.c

triggered shall be as specified in [\[6\]](#page-8-7) chapter 8.2.c

<span id="page-14-0"></span>**7.3 Message Transmission**

[mit\(\)](#page-20-2).c

<span id="page-14-4"></span>**[SWS\_V2xBtp\_20273]**

<span id="page-14-5"></span>**[SWS\_V2xBtp\_20274]**

BSW modules.

*Upstream requirements:* [SRS\\_V2X\\_00631](#page-12-1)

*Upstream requirements:* [SRS\\_V2X\\_00631](#page-12-1)

<span id="page-14-1"></span>**7.4 Error Classification**

the respective subsections below.

<span id="page-14-2"></span>**7.4.1 Development Errors**

errors to the DET.c

common header shall use a value of 2 for the NH field.c

<span id="page-15-6"></span>**[SWS\_V2xBtp\_00023] Definiton of development errors in module V2xBtp** d

c

<span id="page-15-0"></span>**7.4.2 Runtime Errors**

There are no runtime errors.

<span id="page-15-1"></span>**7.4.3 Production Errors**

There are no production errors.

<span id="page-15-2"></span>**7.4.4 Extended Production Errors**

There are no extended production errors.

<span id="page-15-5"></span><span id="page-15-4"></span><span id="page-15-3"></span>*Type of error Related error code Error value* API service called with invalid parameter V2XBTP\_E\_PARAM 0x01 API service called with invalid pointer V2XBTP\_E\_PARAM\_POINTER 0x02 API service used without module initialization V2XBTP\_E\_UNINIT 0x03 V2xBtp initialization failed V2XBTP\_E\_INIT\_FAILED 0x04

16 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

<span id="page-16-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-16-5"></span>**[SWS\_V2xBtp\_00024] Definition of imported datatypes of module V2xBtp** d

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType V2x\_GeneralTypes.h V2x\_GnPacketTransportType V2x\_GeneralTypes.h V2x\_GnTxResultType V2x\_GeneralTypes.h V2x\_GnUpperProtocolType V2x\_GeneralTypes.h V2x\_SecProfileType V2x\_GeneralTypes.h V2x\_SecReportType

V2x\_GeneralTypes.h V2x\_TrafficClassIdType

<span id="page-16-6"></span>**[SWS\_V2xBtp\_00027] Definition of datatype V2xBtp\_TxParamsType** d

*Type* V2x\_GnUpperProtocolType

<span id="page-16-4"></span>(BTP-B).

5

17 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

*Comment* Specifies whether the BTP is interactive (BTP-A) or non-interactive

V2xFac V2xFac.h V2xFac\_RxParamsType V2xGn V2xGn.h V2xGn\_TxParamsType

Std\_Types.h Std\_VersionInfoType V2x\_GeneralTypes.h V2x\_GnAddressType V2x\_GeneralTypes.h V2x\_GnAreaShapeType V2x\_GeneralTypes.h V2x\_GnDestinationAreaType V2x\_GeneralTypes.h V2x\_GnDestinationType

<span id="page-16-1"></span>**8.1 Imported types**

V2x\_GeneralTypes

c

<span id="page-16-2"></span>**8.2 Type definitions**

*Kind* Structure

*Elements*

<span id="page-16-3"></span>**8.2.1 V2xBtp\_TxParamsType**

*Name* V2xBtp\_TxParamsType

upperProtocol

destinationPort

*Type* uint16

4

of a BTP packet.

*Type* V2x\_GnPacketTransportType

*Comment* Destination address for GeoUnicast.

*Comment* Destination area for GeoBroadcast/GeoAnycast

is used for this packet).

*Type* V2x\_GnDestinationAreaType

*Type* V2x\_GnDestinationType

*Type* V2x\_SecProfileType

*Type* V2x\_TrafficClassIdType

*Comment* Traffic class id for the message.

<span id="page-17-2"></span>**[SWS\_V2xBtp\_00028] Definition of datatype V2xBtp\_RxParamsType** d

*Type* V2x\_GnUpperProtocolType

<span id="page-17-1"></span>BTP-B).

5

18 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

*Description* Structure containing BTP and GeoNetworking related parameters that should be passed to the

invoke).

*Type* V2x\_GnAddressType

transportType

destinationAddress

destinationArea

destinationType

secProfile

maxPacketLifetime

trafficClassId

*Available via* V2xBtp.h

<span id="page-17-0"></span>**8.2.2 V2xBtp\_RxParamsType**

*Name* V2xBtp\_RxParamsType

upperProtocol

packetTransportType

*Kind* Structure

*Elements*

c

*Type* uint16

*Comment* Identifies the protocol entity at the ITS facilities layer at the destination

*Comment* Packet transport type (GeoUnicast, SingleHopBroadcast, Topology ScopedBroadcast, GeoBroadcast, GeoAnycast).

*Comment* Select which destination type (destinationAddress or destinationArea

*Comment* Security Profile Information (Determines the security service to

*Comment* Maximum tolerable time in [s] a GeoNetworking packet can be buffered until it reaches its destination.

transmit request function (i.e. V2xBtp\_Transmit defined in 8.3.3) by the V2xFac module.

*Comment* The protocol entity that processes the service primitive (BTP-A,

4

*Comment* Packet transport type of the received packet.

*Comment* Destination address for GeoUnicast packet

*Comment* Destination area for GeoBroadcast/GeoAnycast packet.

is used for this packet).

*Comment* Select which destination type (destinationAddress or destinationArea

*Comment* Geographical position for the source of the received GeoNetworking

*Comment* Result information from the security operations for decryption and

*Comment* Identification of source certificate, for example the certificate hash.

*Comment* Traffic class, with which the GeoNetworking packet was generated by

*Comment* The numerical value of the ITS-AID (Application Identifer)

5

19 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

Networking and BTP layers.

verification. This parameter is supplied by the V2xM module and forwarded up to the ITS Facilities layer passing through the Geo

This parameter is supplied by the V2xM and forwarded up to the ITS Facilities layer passing through the GeoNetworking and BTP layers.

*Type* V2x\_GnPacketTransportType

*Type* V2x\_GnDestinationAreaType

*Type* V2x\_GnDestinationType

*Type* V2x\_SecReportType

*Type* uint64

*Size* 4

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint32

*Type* Array of uint8

*Comment* Sender permissions.

*Comment* Sender permissions length

the source.

*Comment* Remaining lifetime of the packet in [s].

*Comment* Remaining hop limit of the packet.

*Type* V2x\_TrafficClassIdType

*Type* V2x\_GnLongPositionVectorType

packet.

*Type* V2x\_GnAddressType

destinationAddress

destinationArea

destinationType

sourcePositionVector

securityReport

certificateId

sspBits

sspLength

trafficClass

remPacketLifetime

remHopLimit

itsAid

4 *Description* Structure containing BTP and GeoNetworking parameters related to a received BTP packet. This

<span id="page-19-4"></span>**[SWS\_V2xBtp\_00059]** dIf development error detection is enabled: the function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the

20 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

function shall raise the development error [V2XBTP\\_E\\_INIT\\_FAILED](#page-15-3).c

module receives a GN packet from the peer GeoNetworking entity.

<span id="page-19-3"></span>**[SWS\_V2xBtp\_00029] Definition of API function V2xBtp\_Init** d

<span id="page-19-2"></span>void\* CfgPtr

*Parameters (in)* CfgPtr Pointer to configuration set

*Available via* V2xBtp.h

<span id="page-19-0"></span>**8.3 Function definitions**

*Service Name* V2xBtp\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xBtp.h

*Syntax* void V2xBtp\_Init (

)

*Description* Initializes the V2xBtp module.

<span id="page-19-1"></span>**8.3.1 V2xBtp\_Init**

c

c

structure should be passed to the V2xBtp module from the V2xGn Module when the V2xGn

<span id="page-20-0"></span>**8.3.2 V2xBtp\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

<span id="page-20-1"></span>**8.3.3 V2xBtp\_Transmit**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* V2xBtp\_Transmit

*Syntax* Std\_ReturnType V2xBtp\_Transmit (

)

uint16 Length, const uint8\* DataPtr

c

*Available via* V2xBtp.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* V2xBtp\_GetVersionInfo

*Syntax* void V2xBtp\_GetVersionInfo (

*Description* Returns the version information of this module.

raise the development error [V2XBTP\\_E\\_PARAM\\_POINTER](#page-15-4).c

<span id="page-20-4"></span>**[SWS\_V2xBtp\_00031] Definition of API function V2xBtp\_Transmit** d

)

<span id="page-20-3"></span>**[SWS\_V2xBtp\_00030] Definition of API function V2xBtp\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-20-5"></span>**[SWS\_V2xBtp\_00041]** dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall

<span id="page-20-2"></span>[const V2xBtp\\_TxParamsType\\*](#page-16-4) TransmitParams,

Length Length of the data pointed by DataPtr.

5

21 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

DataPtr Payload of the BTP packet to be transmitted

TransmitParams Structure containing all the BTP and GeoNetworking parameters used for the transmit request.

E\_NOT\_OK: Transmit request has not been accepted.

4

*Description* This API is called by the V2xFac module to request sending a BTP-PDU to the peer BTP entity.

<span id="page-21-4"></span>**[SWS\_V2xBtp\_00042]** dIf development error detection is enabled: the function shall check that the service [V2xBtp\\_Init\(\)](#page-19-2) was previously called. If the check fails, the

<span id="page-21-5"></span>**[SWS\_V2xBtp\_00043]** dIf development error detection is enabled: the function shall check the parameter TransmitParams for being valid. If the check fails, the function

<span id="page-21-6"></span>**[SWS\_V2xBtp\_00044]** dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise

<span id="page-21-3"></span>**[SWS\_V2xBtp\_00032] Definition of callback function V2xBtp\_RxIndication** d

<span id="page-21-2"></span>[const V2xBtp\\_RxParamsType\\*](#page-17-1) ReceiveParams,

Length Length of the data pointed by dataPtr.

5

22 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

ReceiveParams Structure containing all the BTP and GeoNetworking parameters of a received BTP packet.

DataPtr Payload of the received GeoNetworking packet (BTP-PDU).

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

function shall raise the development error [V2XBTP\\_E\\_UNINIT](#page-15-5).c

shall raise the development error [V2XBTP\\_E\\_PARAM\\_POINTER](#page-15-4).c

the development error [V2XBTP\\_E\\_PARAM\\_POINTER](#page-15-4).c

<span id="page-21-0"></span>**8.4 Callback notifications**

*Service Name* V2xBtp\_RxIndication

*Syntax* void V2xBtp\_RxIndication (

)

uint16 Length, const uint8\* DataPtr

<span id="page-21-1"></span>**8.4.1 V2xBtp\_RxIndication**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* V2xBtp.h

c

4 *Description* Via this API, the V2xBtp module gets the data (BTP-PDU) and the GeoNetworking parameters

<span id="page-22-1"></span>**[SWS\_V2xBtp\_00046]** dIf development error detection is enabled: the function shall check that the service [V2xBtp\\_Init\(\)](#page-19-2) was previously called. If the check fails, the

<span id="page-22-2"></span>**[SWS\_V2xBtp\_00047]** dIf development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function

<span id="page-22-3"></span>**[SWS\_V2xBtp\_00048]** dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise

*Parameters (in)* DestPtr Pointer to the buffer where the BTP module shall copy the data to. *Parameters (inout)* Length In direction: Maximum length available for data to be copied. Out

*Description* This API is called by the V2xGn module to request the V2xBtp module to copy the transmission

23 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

direction: The actual length of the copied data.

E\_NOT\_OK: Length does not match

<span id="page-22-4"></span>**[SWS\_V2xBtp\_00052] Definition of API function V2xBtp\_CopyTxData** d

of a received GeoNetworking packet.

function shall raise the development error [V2XBTP\\_E\\_UNINIT](#page-15-5).c

shall raise the development error [V2XBTP\\_E\\_PARAM\\_POINTER](#page-15-4).c

the development error [V2XBTP\\_E\\_PARAM\\_POINTER](#page-15-4).c

*Syntax* Std\_ReturnType V2xBtp\_CopyTxData ( uint8\* DestPtr, uint16\* Length

*Return value* Std\_ReturnType E\_OK: Data has been copied

data to a specific location.

*Available via* V2xBtp.h

<span id="page-22-0"></span>**8.4.2 V2xBtp\_CopyTxData**

*Service ID [hex]* 0x06

*Parameters (out)* None

*Available via* V2xBtp.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* V2xBtp\_CopyTxData

)

c

providing the data and the GeoNetworking parameters of a received BTP packet to V2xFac

<span id="page-23-5"></span>**[SWS\_V2xBtp\_00053]** dIf development error detection is enabled: the function shall check that the service [V2xBtp\\_Init\(\)](#page-19-2) was previously called. If the check fails, the

<span id="page-23-6"></span>**[SWS\_V2xBtp\_00054]** dIf development error detection is enabled: the function shall check the parameter DestPtr for being valid. If the check fails, the function shall raise

<span id="page-23-7"></span>**[SWS\_V2xBtp\_00057]** dIf development error detection is enabled: the function shall check the parameter Length for being valid (Pointer is not NULL\_PTR and value matches to data length). If the check fails, the function shall raise the development

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-23-3"></span>**[SWS\_V2xBtp\_00034] Definition of mandatory interfaces required by module V2x**

V2xFac\_RxIndication V2xFac.h This API primitive is called by the V2xBtp module

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-23-4"></span>**[SWS\_V2xBtp\_00035] Definition of optional interfaces requested by module V2x**

24 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

Det\_ReportError Det.h Service to report development errors.

V2xGn\_Transmit V2xGn.h Is called by V2x\_Btp to send a message.

module.

function shall raise the development error [V2XBTP\\_E\\_UNINIT](#page-15-5).c

the development error [V2XBTP\\_E\\_PARAM\\_POINTER](#page-15-4).c

*API Function Header File Description*

*API Function Header File Description*

error [V2XBTP\\_E\\_PARAM\\_POINTER](#page-15-4).c

<span id="page-23-0"></span>**8.5 Expected interfaces**

<span id="page-23-1"></span>**8.5.1 Mandatory Interfaces**

<span id="page-23-2"></span>**8.5.2 Optional interfaces**

of the module.

**Btp** d

the module.

**Btp** d

c

<span id="page-24-2"></span>**[SWS\_V2xBtp\_00056] Definition of configurable interface <User>\_RxIndication** d

[const V2xBtp\\_RxParamsType\\*](#page-17-1) ReceiveParams,

Length Length of the data pointed by dataPtr.

*Description* Via this API, the BTP upper layer modules gets the data (BTP-SDU) and the GeoNetworking

<span id="page-24-3"></span>**[SWS\_V2xBtp\_00058]** dThe callback function shall be configurable by the configura-

25 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

parameters of a received BTP packet.

*Available via* Configuration parameter V2xBtpCddHeaderFile

tion container: [V2xBtpRxIndicationFunction](#page-30-1).c

ReceiveParams Structure containing all the BTP and GeoNetworking parameters of a received BTP packet.

DataPtr Payload of the received GeoNetworking packet (BTP packet).

c

<span id="page-24-0"></span>**8.5.3 Configurable Interfaces**

<span id="page-24-1"></span>**8.5.3.1 <User>\_RxIndication**

*Service Name* <User>\_RxIndication

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

c

*Syntax* void <User>\_RxIndication (

)

uint16 Length, const uint8\* DataPtr

«module» V2xGn

The following sequence diagrams show the interactions between the V2xBtp module

Please note that the sequence diagrams are an extension for illustrational purposes to ease understanding of the specification and to support the functional specification

Note that all parameters and return types are left out to make the diagrams easier to

Figure [9.1](#page-25-3) shows transmission of an ITS-FPDU from the V2xFac module to V2xGn module using [V2xBtp\\_Transmit\(\)](#page-20-2). When V2xBtp gets a transmission request from the upper V2xFac module, it will validate the input parameters, construct a BTP packet by adding a BTP header to the payload it received from the V2xFac module (i.e. ITS-FPDU), then calls V2xGn\_Transmit() to request sending a GeoNetworking packet set-

> «module» V2xBtp

<span id="page-25-3"></span>**Figure 9.1: Transmission request to V2xBtp**

As shown in Figure [9.2,](#page-26-0) the reception of a BTP packet is indicated to the V2xBtp module by the V2xGn module by via a call to [V2xBtp\\_RxIndication\(\)](#page-21-2). V2xBtp module then calls the corresponding receive indication of the V2xFac module to signal a reception to the upper layer. Packet payload, GeoNetworking related parameters pertaining to the received packet and a handle to be used for verification on demand is the information that is passed to the upper layers through the use of [V2xBtp\\_-](#page-21-2)

26 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

V2xGn\_Transmit(V2x\_GnTxResultType, const V2xGn\_TxParamsType\*, uint16)

and its lower and upper modules (V2xGn and V2xFac respectively).

described in chapter [7](#page-13-0) and API specification described in chapter [8.](#page-16-0)

ting the parameters for V2xGn\_Transmit() as specified in [\[6\]](#page-8-7) clause 8.2.

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

[RxIndication\(\)](#page-21-2) and V2xFac\_RxIndication() primitives.

<span id="page-25-0"></span>**9 Sequence diagrams**

read and understand.

<span id="page-25-1"></span>**9.1 Transmit Request**

«module» V2xFac

<span id="page-25-2"></span>**9.2 Receive Indication**

V2xFac\_RxIndication(const V2xFac\_RxParamsType\*,

uint16, const uint8\*)

«module» V2xFac

«module» V2xBtp

<span id="page-26-0"></span>**Figure 9.2: Receive Indication to V2xBtp**

27 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

«module» V2xGn

V2xBtp\_RxIndication(const

V2xBtp\_RxParamsType\*, uint16, const uint8\*)

<span id="page-27-0"></span>**10 Configuration specification**

<span id="page-27-1"></span>**10.1 How to read this chapter**

<span id="page-27-4"></span>**10.2.1.1 VARIANT-PRE-COMPILE**

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-12-2)

V2xBtp.

<span id="page-27-3"></span>**10.2.1 Variants**

<span id="page-27-6"></span>**[SWS\_V2xBtp\_00036]**

<span id="page-27-5"></span>**10.2.2 V2xBtp**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-27-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-27-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[14\]](#page-8-15).

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-27-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-32-0) specifies published information of the module V2xBtp.

<span id="page-27-2"></span>**10.2 Containers and configuration parameters**

Currently one configuration variant is defined for the V2xBtp module:

dThe V2xBtp module only supports VARIANT-PRE-COMPILEc

**[ECUC\_V2xBtp\_00001] Definition of EcucModuleDef V2xBtp** d

28 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-16-0)

**Module Name** V2xBtp

**Post-Build Variant Support** false

**Included Containers**

<span id="page-28-0"></span>**10.2.3 V2xBtpGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** V2xBtpGeneral **Parent Container** [V2xBtp](#page-28-2)

**eral** d

c

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the V2xBtp (Vehicle-2-X Basic Transport) module.

[V2xBtpGeneral](#page-28-1) 1 This container contains the general configuration parameters of

[V2xBtpRxIndicationFunction](#page-30-1) 1..\* This container contains the RxIndication functions for V2xBtp

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xBtp: EcucModuleDef

**Figure 10.1: ECU Configuration V2xBtp**

**[ECUC\_V2xBtp\_00002] Definition of EcucParamConfContainerDef V2xBtpGen-**

**Description** This container contains the general configuration parameters of the Vehicle-2-X Basic

29 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

+module

+container +container

upperMultiplicity = 1 lowerMultiplicity = 0

V2xBtpGeneral: EcucParamConfContainerDef

<span id="page-28-1"></span>Transport.

**Parameter Name Multiplicity ECUC ID**

[V2xBtpDevErrorDetect](#page-29-0) 1 [\[ECUC\\_V2xBtp\\_00005\]](#page-29-1) [V2xBtpVersionInfoApi](#page-29-2) 1 [\[ECUC\\_V2xBtp\\_00004\]](#page-29-3)

upper layers.

<span id="page-28-2"></span>the Vehicle-2-X Basic Transport.

V2xBtpRxIndicationFunction: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-29-1"></span>**[ECUC\_V2xBtp\_00005] Definition of EcucBooleanParamDef V2xBtpDevErrorDe-**

**Pre-compile time** X All Variants

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

**Link time** –

**Post-build time** –

<span id="page-29-3"></span>**[ECUC\_V2xBtp\_00004] Definition of EcucBooleanParamDef V2xBtpVersionInfo**

**Description** Enable/disables the API for reading the version information of the V2xBtp Module.

**Link time** –

**Post-build time** –

30 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

**Pre-compile time** X All Variants

<span id="page-29-2"></span>• true: enabled (ON) • false: disabled (OFF)

<span id="page-29-0"></span>• true: enabled (ON) • false: disabled (OFF)

**No Included Containers**

**Parameter Name** V2xBtpDevErrorDetect **Parent Container** [V2xBtpGeneral](#page-28-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xBtpVersionInfoApi **Parent Container** [V2xBtpGeneral](#page-28-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**Api** d

**tect** d

V2xBtpVersionInfoApi: EcucBooleanParamDef defaultValue = false

V2xBtpDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

**Figure 10.2: ECU Configuration V2xBtpGeneral**

**[ECUC\_V2xBtp\_00009] Definition of EcucParamConfContainerDef V2xBtpRxIn-**

<span id="page-30-1"></span>**Pre-compile time** X All Variants

**Description** This container contains the RxIndication functions for V2xBtp upper layers.

**Link time** –

**Post-build time** –

[V2xBtpCddHeaderFile](#page-30-2) 1 [\[ECUC\\_V2xBtp\\_00008\]](#page-30-3) [V2xBtpDestinationPort](#page-31-0) 1 [\[ECUC\\_V2xBtp\\_00006\]](#page-31-2) [V2xBtpRxIndicationFunctionName](#page-31-1) 1 [\[ECUC\\_V2xBtp\\_00007\]](#page-31-3)

<span id="page-30-3"></span>**[ECUC\_V2xBtp\_00008] Definition of EcucStringParamDef V2xBtpCddHeaderFile**

**Description** This parameter specifies the name of the header file containing the definition of the V2x BtpRxIndicationFunction module functions.

<span id="page-30-2"></span>5

31 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

**Parameter Name Multiplicity ECUC ID**

+parameter

V2xBtpGeneral: EcucParamConfContainerDef

<span id="page-30-0"></span>**10.2.4 V2xBtpRxIndicationFunction**

**Parent Container** [V2xBtp](#page-28-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

**Container Name** V2xBtpRxIndicationFunction

**Parameter Name** V2xBtpCddHeaderFile **Parent Container** [V2xBtpRxIndicationFunction](#page-30-1)

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** –

**dicationFunction** d

4

<span id="page-31-2"></span>**[ECUC\_V2xBtp\_00006] Definition of EcucIntegerParamDef V2xBtpDestination**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-31-1"></span>**Post-build time** –

<span id="page-31-3"></span>**[ECUC\_V2xBtp\_00007] Definition of EcucFunctionNameDef V2xBtpRxIndication**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

32 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

**Link time** –

<span id="page-31-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**FunctionName** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** V2xBtpRxIndicationFunctionName **Parent Container** [V2xBtpRxIndicationFunction](#page-30-1)

**Type** EcucFunctionNameDef

**Description** Name of the <User>\_RxIndication callback function.

**Scope / Dependency** scope: local

**Parameter Name** V2xBtpDestinationPort **Parent Container** [V2xBtpRxIndicationFunction](#page-30-1)

**Type** EcucIntegerParamDef

**Description** Destination port for the <User>\_RxIndication function.

**Value Configuration Class**

c

c

c

**Port** d

V2xBtpRxIndicationFunctionName: EcucFunctionNameDef

V2xBtpDestinationPort: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0

+parameter

+parameter

+parameter

**Figure 10.3: ECU Configuration V2xBtpRxIndicationFunction**

33 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

For details refer to the chapter 10.3 "Published Information" in [\[14\]](#page-8-15).

V2xBtpCddHeaderFile: EcucStringParamDef

V2xBtpRxIndicationFunction: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-32-0"></span>**10.3 Published Information**

<span id="page-33-0"></span>**A History of Specification Items**

appear as hyperlinks in the document.

**TOSAR R24-11.**

**TOSAR R23-11.**

**Number Heading**

[\[SWS\\_V2xBtp\\_-](#page-13-5)

[\[SWS\\_V2xBtp\\_-](#page-13-6)

[\[SWS\\_V2xBtp\\_-](#page-13-7)

[\[SWS\\_V2xBtp\\_-](#page-13-3)

[\[SWS\\_V2xBtp\\_-](#page-13-4)

[00011\]](#page-13-5)

[00012\]](#page-13-6)

[00013\]](#page-13-7)

[00015\]](#page-13-3)

[00016\]](#page-13-4)

none

none

none

<span id="page-33-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-33-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-33-4"></span>**A.1.3 Deleted Specification Items in R24-11**

<span id="page-33-6"></span>**A.2.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-33-1"></span>**A.1 Specification Item History of this document compared to AU-**

<span id="page-33-5"></span>**A.2 Specification Item History of this document compared to AU-**

5

34 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

4

Definiton of development errors in module V2xBtp

Definition of imported datatypes of module V2xBtp

Definition of datatype V2xBtp\_TxParamsType

Definition of datatype V2xBtp\_RxParamsType

Definition of API function V2xBtp\_GetVersionInfo

Definition of callback function V2xBtp\_RxIndication

Definition of mandatory interfaces in module V2xBtp

Definition of optional interfaces in module V2xBtp

5

35 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

Definition of API function V2xBtp\_Transmit

Definition of API function V2xBtp\_Init

**Number Heading**

[\[SWS\\_V2xBtp\\_-](#page-14-3)

[\[SWS\\_V2xBtp\\_-](#page-14-6)

[\[SWS\\_V2xBtp\\_-](#page-14-7)

[\[SWS\\_V2xBtp\\_-](#page-15-6)

[\[SWS\\_V2xBtp\\_-](#page-16-5)

[\[SWS\\_V2xBtp\\_-](#page-16-6)

[\[SWS\\_V2xBtp\\_-](#page-17-2)

[\[SWS\\_V2xBtp\\_-](#page-19-3)

[\[SWS\\_V2xBtp\\_-](#page-20-3)

[\[SWS\\_V2xBtp\\_-](#page-20-4)

[\[SWS\\_V2xBtp\\_-](#page-21-3)

[\[SWS\\_V2xBtp\\_-](#page-23-3)

[\[SWS\\_V2xBtp\\_-](#page-23-4)

[\[SWS\\_V2xBtp\\_-](#page-27-6)

[\[SWS\\_V2xBtp\\_-](#page-14-8)

[\[SWS\\_V2xBtp\\_-](#page-20-5)

[\[SWS\\_V2xBtp\\_-](#page-21-4)

[\[SWS\\_V2xBtp\\_-](#page-21-5)

[\[SWS\\_V2xBtp\\_-](#page-21-6)

[\[SWS\\_V2xBtp\\_-](#page-22-1)

[\[SWS\\_V2xBtp\\_-](#page-22-2)

[\[SWS\\_V2xBtp\\_-](#page-22-3)

[00017\]](#page-14-3)

[00018\]](#page-14-6)

[00019\]](#page-14-7)

[00023\]](#page-15-6)

[00024\]](#page-16-5)

[00027\]](#page-16-6)

[00028\]](#page-17-2)

[00029\]](#page-19-3)

[00030\]](#page-20-3)

[00031\]](#page-20-4)

[00032\]](#page-21-3)

[00034\]](#page-23-3)

[00035\]](#page-23-4)

[00036\]](#page-27-6)

[00037\]](#page-14-8)

[00041\]](#page-20-5)

[00042\]](#page-21-4)

[00043\]](#page-21-5)

[00044\]](#page-21-6)

[00046\]](#page-22-1)

[00047\]](#page-22-2)

[00048\]](#page-22-3)

4

Definition of configurable interface <User>\_RxIndication

**Table A.1: Added Specification Items in R23-11**

36 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

Definition of API function V2xBtp\_CopyTxData

**Number Heading**

[\[SWS\\_V2xBtp\\_-](#page-22-4)

[\[SWS\\_V2xBtp\\_-](#page-23-5)

[\[SWS\\_V2xBtp\\_-](#page-23-6)

[\[SWS\\_V2xBtp\\_-](#page-24-2)

[\[SWS\\_V2xBtp\\_-](#page-23-7)

[\[SWS\\_V2xBtp\\_-](#page-24-3)

[\[SWS\\_V2xBtp\\_-](#page-19-4)

[\[SWS\\_V2xBtp\\_-](#page-14-4)

[\[SWS\\_V2xBtp\\_-](#page-14-5)

<span id="page-35-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-35-1"></span>**A.2.3 Deleted Specification Items in R23-11**

[00052\]](#page-22-4)

[00053\]](#page-23-5)

[00054\]](#page-23-6)

[00056\]](#page-24-2)

[00057\]](#page-23-7)

[00058\]](#page-24-3)

[00059\]](#page-19-4)

[20273\]](#page-14-4)

[20274\]](#page-14-5)

none

none

<span id="page-36-0"></span>**A.3 Specification Item History of this document compared to AU-**

5

37 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

**TOSAR R22-11.**

**Number Heading**

[\[SWS\\_V2xBtp\\_-](#page-13-5)

[\[SWS\\_V2xBtp\\_-](#page-13-6)

[\[SWS\\_V2xBtp\\_-](#page-13-7)

[\[SWS\\_V2xBtp\\_-](#page-13-3)

[\[SWS\\_V2xBtp\\_-](#page-13-4)

[\[SWS\\_V2xBtp\\_-](#page-14-3)

[\[SWS\\_V2xBtp\\_-](#page-14-6)

[\[SWS\\_V2xBtp\\_-](#page-14-7)

[SWS\_V2xBtp\_-

[\[SWS\\_V2xBtp\\_-](#page-16-5)

[\[SWS\\_V2xBtp\\_-](#page-16-6)

[\[SWS\\_V2xBtp\\_-](#page-17-2)

[\[SWS\\_V2xBtp\\_-](#page-19-3)

[\[SWS\\_V2xBtp\\_-](#page-20-3)

[\[SWS\\_V2xBtp\\_-](#page-20-4)

[\[SWS\\_V2xBtp\\_-](#page-21-3)

[SWS\_V2xBtp\_-

[\[SWS\\_V2xBtp\\_-](#page-23-3)

[00011\]](#page-13-5)

[00012\]](#page-13-6)

[00013\]](#page-13-7)

[00015\]](#page-13-3)

[00016\]](#page-13-4)

[00017\]](#page-14-3)

[00018\]](#page-14-6)

[00019\]](#page-14-7)

00020]

[00024\]](#page-16-5)

[00027\]](#page-16-6)

[00028\]](#page-17-2)

[00029\]](#page-19-3)

[00030\]](#page-20-3)

[00031\]](#page-20-4)

[00032\]](#page-21-3)

00033]

[00034\]](#page-23-3)

<span id="page-36-1"></span>**A.3.1 Added Specification Items in R22-11**

4

**Table A.2: Added Specification Items in R22-11**

38 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

**Number Heading**

[\[SWS\\_V2xBtp\\_-](#page-23-4)

[\[SWS\\_V2xBtp\\_-](#page-27-6)

[\[SWS\\_V2xBtp\\_-](#page-14-8)

[\[SWS\\_V2xBtp\\_-](#page-20-5)

[\[SWS\\_V2xBtp\\_-](#page-21-4)

[\[SWS\\_V2xBtp\\_-](#page-21-5)

[\[SWS\\_V2xBtp\\_-](#page-21-6)

[\[SWS\\_V2xBtp\\_-](#page-22-1)

[\[SWS\\_V2xBtp\\_-](#page-22-2)

[\[SWS\\_V2xBtp\\_-](#page-22-3)

[SWS\_V2xBtp\_-

[\[SWS\\_V2xBtp\\_-](#page-22-4)

[\[SWS\\_V2xBtp\\_-](#page-23-5)

[\[SWS\\_V2xBtp\\_-](#page-23-6)

[\[SWS\\_V2xBtp\\_-](#page-24-2)

[\[SWS\\_V2xBtp\\_-](#page-23-7)

[\[SWS\\_V2xBtp\\_-](#page-24-3)

[\[SWS\\_V2xBtp\\_-](#page-19-4)

[\[SWS\\_V2xBtp\\_-](#page-14-4)

[\[SWS\\_V2xBtp\\_-](#page-14-5)

[00035\]](#page-23-4)

[00036\]](#page-27-6)

[00037\]](#page-14-8)

[00041\]](#page-20-5)

[00042\]](#page-21-4)

[00043\]](#page-21-5)

[00044\]](#page-21-6)

[00046\]](#page-22-1)

[00047\]](#page-22-2)

[00048\]](#page-22-3)

00050]

[00052\]](#page-22-4)

[00053\]](#page-23-5)

[00054\]](#page-23-6)

[00056\]](#page-24-2)

[00057\]](#page-23-7)

[00058\]](#page-24-3)

[00059\]](#page-19-4)

[20273\]](#page-14-4)

[20274\]](#page-14-5)

<span id="page-38-0"></span>**A.3.2 Changed Specification Items in R22-11**

<span id="page-38-1"></span>**A.3.3 Deleted Specification Items in R22-11**

**TOSAR R22-11.**

<span id="page-38-3"></span>**A.4.1 Added Constraints in R22-11**

<span id="page-38-4"></span>**A.4.2 Changed Constraints in R22-11**

<span id="page-38-5"></span>**A.4.3 Deleted Constraints in R22-11**

<span id="page-38-2"></span>**A.4 Constraint Item History of this document compared to AU-**

39 of 39 Document ID 794: AUTOSAR\_CP\_SWS\_V2XBasicTransport

none

none

none

none

none