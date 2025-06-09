Corrections on init and configuration Update to ETSI EN 302 636-5-1

**Document Title** Specification of Vehicle-2-X

**Document Change History**

V2.1.1

Editorial changes

Editorial changes

Initial Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 794

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Basic Transport

1 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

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

2 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

8.5.1 Mandatory Interfaces [............................................................................](#page-22-1) 23 8.5.2 Optional interfaces [................................................................................](#page-23-0) 24 8.5.3 [Configurable Interfaces.........................................................................](#page-23-1) 24

9 Sequence diagrams [..........................................................................................](#page-25-0) 26

10 [Configuration specification.............................................................................](#page-27-0) 28

11 Not applicable requirements [..........................................................................](#page-32-0) 33

10.1 How to read this chapter [..........................................................................](#page-27-1) 28 10.2 [Containers and configuration parameters](#page-27-2) ................................................ 28 10.2.1 Variants [.............................................................................................](#page-27-3) 28 10.2.2 [V2xBtp...............................................................................................](#page-27-4) 28 10.2.3 V2xBtpGeneral [..................................................................................](#page-28-0) 29 10.2.4 [V2xBtpRxIndicationFunction..............................................................](#page-29-0) 30 10.3 [Published Information...............................................................................](#page-31-0) 32

9.1 [Transmit Request / Transmit Confirmation](#page-25-1) .................................................. 26 9.2 Receive Indication [.......................................................................................](#page-26-0) 27

4 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

module" in this document).

<span id="page-4-1"></span>**1.1 Architectural overview**

architecture.

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X Basic Transport (called "V2xBtp

V2xBtp module together with Vehicle-2-X Facilities [\[8\]](#page-8-3) ( V2xFac), Vehicle-2-X

module Ethernet Interface (EthIf) [\[5\]](#page-8-5) forms the V2X stack within the AUTOSAR

The base for this document is the BTP specification [\[13\].](#page-8-6) It is assumed that the reader is familiar with this specification. This document will not redefine BTP functionality, but it will try to follow the same order as the BTP specification.

GeoNetworking [\[9\]](#page-8-4) (V2xGn), Vehicle-2-X Management (V2xM) and AUTOSAR BSW

V2xBtp module provides services to and is dependent on the upper V2xFac module and uses the services of and gets services from the lower V2xGn module to realize

its functionality explained in sections [1.2,](#page-5-0) [7.1,](#page-13-1) [7.2,](#page-13-2) [7.3](#page-13-3) of this document.

Software architecture [\[1\]](#page-8-7) is shown in [Figure](#page-4-2) 1 below.

Positioning of the V2xBtp module within the AUTOSAR BSW and the Layered

5 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-4-2"></span>**Figure 1 – AUTOSAR BSW software architecture – V2xBtp module scope**

V2xBtp module implements the BTP protocol specified in [\[13\],](#page-8-6) which is a lightweight

transport in the IP protocol suite but in the case of BTP, the GeoNetworking protocol transports the packets among the ITS stations and the BTP protocol delivers the

Upper layers can access the transport services provided by the V2xBtp module via the API primitive V2xBtp\_Transmit by supplying the necessary data. In order to provide its packet transport services, V2xBtp module relies on the services of the V2xGn module (i.e. calls V2XGn\_Transmit). V2xBtp module also provides services

for the V2xFac module by providing message receive notification, payload and Transaction ID (generated by the V2xGn module and used for verification on demand) of the BTP packet that is received from the peer BTP entity by calling V2xFac\_RxIndication. It also provides the callback V2xBtp\_RxIndication to the V2xGn module so that it can get message receive notification, payload and packet ID (generated by the V2xGn module and used for verification on demand) of the GN packet that is received from the peer GeoNetworking entity. V2xBtp module

can notify V2xFac module about the transmission status via the callback

transmission status via the callback V2xBtp\_TxConfirmation.

the V2xBtp module can be summarized as follows:

protocol entity.

services of the V2xGn module.

V2xFac\_TxConfirmation and can get notified by the V2xGn module about the

According to the explanations above and the specification in [\[13\],](#page-8-6) responsibilities of

and DENM from the cooperative awareness basic service [\[19\]](#page-9-4) and the

Multiplexes messages from different processes at the V2xFac Module, e.g. CAM

decentralized environmental notification basic service [\[20\]](#page-9-5) for the transmission of packets via the V2xGn module as well as de-multiplexing at the destination BTP

Accepting message transmit requests along with protocol control information from the upper layer (V2xFac module) and transmitting the data using the

Providing message receive notification, payload and Transaction ID of the received packet (generated by the V2xGn module and used for verification on demand) to the upper layer (i.e. V2xFac module) when a BTP packet is received.

V2xBtp module resides on top of the V2xGn module [\[9\],](#page-8-4) which implements the GeoNetworking protocol specified in [\[15\]](#page-9-1) and [\[16\]](#page-9-2) and below the V2xFac module specified in [\[8\].](#page-8-3) It multiplexes/demultiplexes messages from different processes at the V2xFac module and provides a connectionless, unreliable (i.e. packets can arrive out-of-order, appear duplicated or can be lost), end-to-end packet transport service similar to UDP [\[21\]](#page-9-3) in the ITS ad hoc network [\[12\].](#page-8-8) The design of BTP assumes that entities using the protocol are either tolerant against the unreliable packet transport or provide appropriate mechanisms for reliable communication themselves. It adopts the concept of ports from the IP suite and assigns well-known ports to specific ITS facilities layer protocols. The usage of ports is similar to the two-stage packet

<span id="page-5-0"></span>**1.2 Functional overview**

protocol that requires minimal processing.

packets to the entities at the ITS facilities layer.

6 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

V2xBtp can also notify the upper layer about the transmission status of sent

packets.

7 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

CAM Cooperative Awareness Message

ITS Intelligent Transport System

BTP-A BTP header type denoting interactive packet transport BTP-B BTP header type denoting non-interactive packet transport

DENM Decentralized Environmental Notification Message

contained in the AUTOSAR glossary [\[4\].](#page-8-9)

BTP Basic Transport Protocol

DET Default Error Tracer GN GeoNetworking

IP Internet Protocol PDU Protocol Data Unit UDP User Datagram Protocol

*Abbreviation / Acronym:*

The following acronyms and abbreviations have a local scope and are therefore not

8 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-7"></span>[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-8-4"></span>[9] Specification of Vehicle-2-X Geo Networking AUTOSAR\_SWS\_V2XGeoNetworking.pdf

[10] Specification of Module V2X Management AUTOSAR\_SWS\_V2XManagement.pdf

AUTOSAR\_SRS\_V2XCommunication.pdf

ETSI EN 302 665 V1.1.1 (2010-09)

ETSI EN 302 636-5-1 V2.1.1 (2017-08)

<span id="page-8-2"></span>**3.2 Related standards and norms**

Protocol

[11] Requirements on Vehicle-2-X communication

AUTOSAR\_TR\_Glossary

<span id="page-8-5"></span>[5] Specification of Ethernet Interface

<span id="page-8-12"></span>[6] Specification of ECU State Manager

<span id="page-8-11"></span>[7] Specification of Default Error Tracer

<span id="page-8-3"></span>[8] Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-10"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

<span id="page-8-9"></span>[4] Glossary

9 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

GeoNetworking; Port Numbers for the Basic Transport Protocol (BTP)

GeoNetworking; Part 5: Transport Protocols; Sub-part 1: Basic Transport

<span id="page-8-8"></span>[12] Intelligent Transport Systems (ITS); Communications Architecture

<span id="page-8-6"></span>[13] Intelligent Transport Systems (ITS); Vehicular Communications;

[14] Intelligent Transport Systems (ITS); Vehicular Communications;

ETSI TS 103 248 V1.1.1 (2016-11)

ETSI EN 302 636-4-1 V1.3.1 (2017-08)

ETSI TS 102 636-4-2 V1.1.1 (2013-10)

GeoNetworking; Part 1: Requirements

ETSI EN 302 636-1 (2014-04)

Basic Set of Applications;

Basic Set of Applications;

http://tools.ietf.org/html/rfc768

<span id="page-9-0"></span>**3.3 Related specification**

[\[3\]](#page-8-10) which is also valid for V2xBtp.

required specification for V2xBtp.

Service

<span id="page-9-3"></span>[21] IETF RFC 768

GeoNetworking; Part 2: Scenarios ETSI EN 302 636-2 (2013-11)

ETSI EN 302 637-2 V1.3.2 (2014-11)

ETSI EN 302 637-3 V1.2.2 (2014-11)

Functionality

functionalities for ITS-G5

<span id="page-9-1"></span>[15] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-9-2"></span>[16] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-9-6"></span>[17] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-9-7"></span>[18] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-9-4"></span>[19] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-9-5"></span>[20] Intelligent Transport Systems (ITS); Vehicular Communications;

Part 2: Specification of Cooperative Awareness Basic Service

Part 3: Specifications of Decentralized Environmental Notification Basic

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-8-10) shall be considered as additional and

GeoNetworking Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 1: Media-Independent

GeoNetworking; Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 2: Media-dependent

10 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

future releases of the AUTOSAR standard.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

The V2X modules follow the guidance regarding the Day-1 scenarios defined

communication as defined by ETSI. Extension to other regions are planned for

by the Basic System Standards Profile from Car-2-Car-Consortium. AUTOSAR R4.3.0 only focuses on the European version of car-to-car

<span id="page-10-1"></span>**4.1 Limitations**

11 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

**5.3 AUTOSAR V2xFac (Vehicle-2-X Facilities)**

<span id="page-11-2"></span>Det\_ReportError function of the DET Module [\[7\].](#page-8-11)

In development mode, the V2xBtp module reports errors through the

The EcuM [\[6\]](#page-8-12) initializes the V2xBtp module by calling V2xBtp\_Init specified in

The API used by the V2xBtp module consists of notification services as basic agents

Module. The callback services called by the V2xBtp module are declared and placed

(V2xFac\_RxIndication, see **[SWS\_V2xBtp\_00015]**) and transmit confirmation (V2xFac\_TxConfirmation, see **[SWS\_V2xBtp\_00020]**) services for the V2xFac

The V2xBtp module assumes a transmit request primitive (V2xGn\_Transmit [\[9\],](#page-8-4)

The V2xBtp module provides notification services used by the V2xGn module. These callbacks called by the V2xGn module are declared and placed inside the V2xBtp module. These callbacks provide receive indication (V2xBtp\_RxIndication specified in [8.4.1,](#page-20-1) see **[SWS\_V2xBtp\_00016]**) and transmit confirmation (V2xBtp\_TxConfirmation specified in [8.4.2,](#page-21-0) see **[SWS\_V2xBtp\_00021]**)

for the transfer of BTP related data to the target upper layer namely the V2xFac

inside the V2xFac module. These callbacks provide receive indication

**5.4 AUTOSAR V2xGn (Vehicle-2-X GeoNetworking)**

see **[SWS\_V2xBtp\_00017]**) to be provided by the V2xGn module.

<span id="page-11-1"></span>modules use.

<span id="page-11-3"></span>[8.3.1.](#page-18-1)

<span id="page-11-4"></span>Module.

services for the V2xBtp module.

This section describes the relations of the V2xBtp module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xBtp module and the V2xBtp services that these

12 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

SWS\_V2xBtp\_00036

SWS\_V2xBtp\_00011, SWS\_V2xBtp\_20273, SWS\_V2xBtp\_20274

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00345 BSW Modules shall support pre-

**Note:**

requirement has its origin:

and not inherited.

C2C-CC Basic System Profile

compile configuration

compliant Basic Transport Protocol

SRS\_V2X\_00631 The V2X system shall support an ETSI

**Requirement Description Satisfied by**

Requirement IDs within this document have an encoding to state where each

- SWS items starting with a leading 0 (SWS\_V2xM\_0xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_V2xM\_2xxxx) are inherited from

13 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-13-0"></span>**7 Functional specification**

**[SWS\_V2xBtp\_00011]** ⌈ The V2xBtp module shall implement the Basic Transport Protocol (BTP) as specified in [\[13\],](#page-8-6) unless specified otherwise in this document ⌋

**[SWS\_V2xBtp\_00012]** ⌈ The BTP protocol shall meet the BTP related requirements

**[SWS\_V2xBtp\_00013]** ⌈ The V2xBtp Module shall encapsulate the payload from the V2xFac module with a BTP B header only as specified in [\[13\]](#page-8-6) chapter 6 with the

**[SWS\_V2xBtp\_00015]** ⌈ The V2xBtp module shall call V2xFac\_RxIndication() callback of the V2xFac module to pass the payload, the GeoNetworking parameters,

demand) of a received packet to the V2xFac module. This callback shall be triggered by the V2xBtp module once a BTP packet is received from the peer BTP entity. ⌋ ( )

**[SWS\_V2xBtp\_00016]** ⌈ The V2xBtp module shall get the data (BTP packet), the GeoNetworking parameters and the Transaction ID (generated by the V2xGn module and used for verification on demand) of a received GeoNetworking packet via the V2xBtp\_RxIndication() callback. This callback shall be triggered by the V2xGn

V2xBtp\_Transmit() to service transmit requests from the V2xFac module. ⌋ ( )

**[SWS\_V2xBtp\_00018]** ⌈ Source protocol operations when V2xBtp\_Transmit()is

**[SWS\_V2xBtp\_00019]** ⌈ The V2xBtp module transmits BTP packets to a peer BTP entity using the V2xGn\_Transmit() API provided by the V2xGn module. The parameters for V2xGn\_Transmit() shall be set according to [\[13\]](#page-8-6) chapter 8.2. The parameters are provided to the V2xBtp module by the V2xFac module with a call to

Transaction ID (generated by the V2xGn Module and used for verification on

<span id="page-13-3"></span>module once a GN packet is received from the peer GN entity. ⌋ ( )

**[SWS\_V2xBtp\_00017]** ⌈ The V2xBtp module shall provide the API

triggered shall be as specified in [\[13\]](#page-8-6) chapter 8.2. ⌋ ( )

specified in [\[17\]](#page-9-6) and support the scenarios specified in [\[18\].](#page-9-7) ⌋ ( )

<span id="page-13-2"></span>header format and structure as specified in chapter 7. ⌋ ( )

<span id="page-13-1"></span>**7.1 General Functionality**

**7.2 Message Reception**

**7.3 Message Transmission**

V2xBtp\_Transmit(). ⌋ ( )

(SRS\_V2X\_00631)

14 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

**[SWS\_V2xBtp\_00020]** ⌈ The V2xBtp module shall provide information about the status of the transmission of the data with the associated Transaction ID (generated by the V2xFac module and handed down to track the status of the packet) to the

V2xFac Module via the V2xFac\_TxConfirmation() callback.⌋ ( )

**[SWS\_V2xBtp\_20273]** ⌈ The V2xBtp module shall employ BTP-B headers.

The V2xBtp module shall set the destination port info field to the value 0. ⌋

<span id="page-14-1"></span>and related error code. For development errors, a value is defined.

*Type of error Related error code Value [hex]*

V2xBtp initialization failed V2XBTP\_E\_INIT\_FAILED 0x04

This chapter lists and classifies all errors that can be detected within this software module. Each error is classified according to relevance (development / production)

**[SWS\_V2xBtp\_00023]** The following table lists development errors that shall be distinguished by the V2xBtp module. V2xBtp shall report them to the DET, if

V2XBTP\_E\_PARAM 0x01

V2XBTP\_E\_PARAM\_POINTER 0x02

V2XBTP\_E\_UNINIT 0x03

field. ⌋ (SRS\_V2X\_00631)

**[SWS\_V2xBtp\_20274]** ⌈

**7.4 Error classification**

**7.4.1 Development Errors**

API service called with invalid

API service called with invalid

<span id="page-14-2"></span>**7.4.2 Runtime Errors**

**7.4.3 Transient Faults**

<span id="page-14-3"></span>There are no runtime errors.

<span id="page-14-4"></span>There are no transient faults.

**7.4.4 Production Errors**

<span id="page-14-5"></span>There are no production errors.

**7.4.5 Extended Production Errors**

There are no extended production errors.

API service used without module

⌈

parameter

initialization

pointer

⌋ ( )

development error detection is enabled.

<span id="page-14-0"></span>(SRS\_V2X\_00631)

Consequently, the GeoNetworking common header shall use a value of 2 for the NH

15 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

«optional»

«optional»

«mandatory»

<span id="page-15-0"></span>**8 API specification**

V2xBtp\_Types

V2xBtp\_Init

V2Btp\_GetVersionInfo

V2xBtp\_RxIndication

«realize»

«realize»

«realize»

In this chapter all types included from the following files are listed:

V2xFac V2xFac.h V2xFac\_RxParamsType V2xGn V2xGn.h V2xGn\_TxParamsType V2x\_GeneralTypes Rte\_V2xM\_Type.h V2xM\_SecReportType

StandardTypes.h Std\_VersionInfoType

V2x\_GeneralTypes.h V2x\_GnAddressType

V2x\_GeneralTypes.h V2x\_GnTxResultType V2x\_GeneralTypes.h V2x\_GnUpperProtocolType

V2x\_GeneralTypes.h V2x\_SecProfileType V2x\_GeneralTypes.h V2x\_TrafficClassIdType

V2x\_GeneralTypes.h V2x\_GnDestinationAreaType V2x\_GeneralTypes.h V2x\_GnDestinationType

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType V2x\_GeneralTypes.h V2x\_GnPacketTransportType

*Module Header File Imported Type* Std\_Types StandardTypes.h Std\_ReturnType

«realize»

«realize»

«realize»

V2xBtp\_TxConfirmation

V2xBtp\_Transmit

V2xBtp\_CopyTxData

<span id="page-15-1"></span>**8.1 Imported types** 

**[SWS\_V2xBtp\_00024]** ⌈

⌋ ()

16 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

«module» V2xBtp

«realize» «mandatory»

AUTOSAR CP Release 4.4.0

Det\_ReportError

V2xFac\_TxConfirmation

V2xGn\_Transmit

V2xFac\_RxIndication

<User>\_RxIndication

«configurable»

<span id="page-16-0"></span>**8.2 Type definitions**

+ destinationPort: uint16

+ certificateId: uint64

+ remHopLimit: uint8 + remPacketLifetime: uint16

+ SspBits: uint8[4] + SspLength: uint8

+ maxPacketLifetime: uint16 + secProfile: V2x\_SecProfileType + trafficClassId: V2x\_TrafficClassIdType + transportType: V2x\_GnPacketTransportType + upperProtocol: V2x\_GnUpperProtocolType

«structure» V2xBtp\_Types::V2xBtp\_TxParamsType + destinationAddress: V2x\_GnAddressType + destinationArea: V2x\_GnDestinationAreaType

+ destinationType: V2x\_GnDestinationType

«structure» V2xBtp\_Types::V2xBtp\_RxParamsType

+ sourcePositionVector: V2x\_GnLongPositionVectorType

+ destinationAddress: V2x\_GnAddressType + destinationArea: V2x\_GnDestinationAreaType + destinationType: V2x\_GnDestinationType + packetTransportType: V2x\_GnPacketTransportType

+ securityReport: V2xM\_SecReportType

+ trafficClass: V2x\_TrafficClassIdType + upperProtocol: V2x\_GnUpperProtocolType

<span id="page-16-1"></span>**8.2.1 V2xBtp\_TxParamsType**

*Name:* V2xBtp\_TxParamsType

**[SWS\_V2xBtp\_00027]** ⌈

*Type:* Structure

17 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

*Element:* V2x\_GnUpperProtocolType upperProtocol Specifies whether the BTP

uint16 destinationPort Identifies the protocol entity

V2x\_GnPacketTransportType transportType Packet transport type

V2x\_GnAddressType destinationAddress Destination address for

V2x\_GnDestinationAreaType destinationArea Destination area for

AUTOSAR CP Release 4.4.0

is interactive (BTP-A) or non-interactive (BTP-B).

at the ITS facilities layer at the destination of a BTP

packet.

(GeoUnicast,

GeoBroadcast, GeoAnycast).

GeoUnicast.

SingleHopBroadcast, TopologyScopedBroadcast,

V2x\_GnDestinationType destinationType Select which destination

V2x\_SecProfileType secProfile Security Profile Information

uint16 maxPacketLifetime Maximum tolerable time in

V2x\_TrafficClassIdType trafficClassId Traffic class id for the

passed to the transmit request function (i.e. V2xBtp\_Transmit defined in 8.3.3) by the

V2x\_GnPacketTransportType packetTransportType Packet transport type of

V2x\_GnAddressType destinationAddress Destination address for

V2x\_GnDestinationType destinationType Select which destination

V2x\_GnLongPositionVectorType sourcePositionVector Geographical position for

V2xM\_SecReportType securityReport Result information from the

uint64 certificateId Identification of source

V2x\_GnDestinationAreaType destinationArea Destination area for

*Description:* Structure containing BTP and GeoNetworking related parameters that should be

*Element:* V2x\_GnUpperProtocolType upperProtocol The protocol entity that

V2xFac module.

*Available via:* V2xBtp.h

**[SWS\_V2xBtp\_00028]** ⌈

*Type:* Structure

**8.2.2 V2xBtp\_RxParamsType**

*Name:* V2xBtp\_RxParamsType

<span id="page-17-0"></span>⌋ ()

18 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

this packet).

message.

GeoBroadcast/GeoAnycast

type (destinationAddress or destinationArea is used for

(Determines the security service to invoke).

[s] a GeoNetworking packet can be buffered until it reaches its destination.

> processes the service primitive (BTP-A, BTP-B).

the received packet.

GeoUnicast packet

for this packet).

through the

layers.

packet.

GeoBroadcast/GeoAnycast

type (destinationAddress or destinationArea is used

the source of the received GeoNetworking packet.

security operations for decryption and verification. This parameter is supplied by the V2xM module and forwarded up to the ITS Facilities layer passing

GeoNetworking and BTP

certificate, for example the certificate hash. This parameter is supplied by

uint8[4] SspBits Sender permissions. uint8 SspLength Sender permissions length V2x\_TrafficClassIdType trafficClass Traffic class, with which

uint16 remPacketLifetime Remaining lifetime of the

uint8 remHopLimit Remaining hop limit of the

This structure should be passed to the V2xBtp module from the V2xGn Module when the

*Description:*Structure containing BTP and GeoNetworking parameters related to a received BTP packet.

V2xGn module receives a GN packet from the peer GeoNetworking entity.

*Available via:*

<span id="page-18-0"></span>⌋ ()

V2xBtp.h

**8.3 Function definitions**

*Syntax:* void V2xBtp\_Init(

)

None

*Description:* Initializes the V2xBtp module.

void\* CfgPtr

*Parameters (in):* CfgPtr Pointer to configuration set

the development error V2XBTP\_E\_INIT\_FAILED. ⌋()

<span id="page-18-1"></span>**8.3.1 V2xBtp\_Init**

**[SWS\_V2xBtp\_00029]** ⌈ *Service name:* V2xBtp\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Available via:* V2xBtp.h

**[SWS\_V2xBtp\_00059]** ⌈

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

19 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise

AUTOSAR CP Release 4.4.0

layers.

source.

packet.

packet in [s].

the V2xM and forwarded up to the ITS Facilities layer passing through the GeoNetworking and BTP

the GeoNetworking packet was generated by the

<span id="page-19-0"></span>**8.3.2 V2xBtp\_GetVersionInfo**

*Service name:* V2Btp\_GetVersionInfo

)

None

*Syntax:* void V2Btp\_GetVersionInfo(

*Description:* Returns the version information of this module.

<span id="page-19-1"></span>development error V2XBTP\_E\_PARAM\_POINTER. ⌋()

*Syntax:* Std\_ReturnType V2xBtp\_Transmit(

uint16 Length,

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out):* VersionInfoPtr Pointer to where to store the version information of this module.

If development error detection is enabled: the function shall check the parameter

const V2xBtp\_TxParamsType\* TransmitParams,

TransactionId16 ID identifying the payload to be transmitted. This ID is generated

TransmitParamsStructure containing all the BTP and GeoNetworking parameters

E\_NOT\_OK: Transmit request has not been accepted.

by the V2xFac module and is used later to indicate the status of the transmission of the message having this ID to the V2xFac

*Reentrancy:* Non Reentrant for the same Transaction Id, reentrant for different Transaction Id

used for the transmit request.

Length Length of the data pointed by DataPtr. DataPtr Payload of the BTP packet to be transmitted

VersionInfoPtr for being valid. If the check fails, the function shall raise the

uint16 TransactionId16,

module.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

const uint8\* DataPtr

**[SWS\_V2xBtp\_00030]** ⌈

*Service ID[hex]:* 0x02

*Return value:* None

*Available via:* V2xBtp.h

**[SWS\_V2xBtp\_00041]** ⌈

**8.3.3 V2xBtp\_Transmit**

**[SWS\_V2xBtp\_00031]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Available via:* V2xBtp.h

*Parameters (in):*

*Parameters (inout):*

*Service name:* V2xBtp\_Transmit

)

None

peer BTP entity.

*Sync/Async:* Asynchronous

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

20 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

*Description:* This API is called by the V2xFac module to request sending a BTP-PDU to the

If development error detection is enabled: the function shall check that the service V2xBtp\_Init was previously called. If the check fails, the function shall raise the development error V2XBTP\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TransmitParams for being valid. If the check fails, the function shall raise the development error V2XBTP\_E\_PARAM\_POINTER otherwise (if DET is disabled)

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

error V2XBTP\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

uint32 TransactionId32,

demand.

const uint8\* DataPtr

uint16 Length,

const V2xBtp\_RxParamsType\* ReceiveParams,

TransactionId32 ID of the received packet. This ID is created in the V2xGn module

ReceiveParams Structure containing all the BTP and GeoNetworking parameters

DataPtr Payload of the received GeoNetworking packet (BTP-PDU).

parameters and the Transaction ID of a received GeoNetworking packet.

and handed up in the protocol stack to be used for verification on

*Reentrancy:* Non Reentrant for the same Transaction Id, reentrant for different Transaction Id

of a received BTP packet. Length Length of the data pointed by dataPtr.

⌋ ()

**[SWS\_V2xBtp\_00042]** ⌈

**[SWS\_V2xBtp\_00043]** ⌈

return E\_NOT\_OK. ⌋()

**[SWS\_V2xBtp\_00044]** ⌈

**8.4 Call-back notifications**

*Service name:* V2xBtp\_RxIndication

)

None

*Syntax:* void V2xBtp\_RxIndication(

<span id="page-20-1"></span>**8.4.1 V2xBtp\_RxIndication**

**[SWS\_V2xBtp\_00032]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None *Return value:* None

*Available via:* V2xBtp.h

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

E\_NOT\_OK. ⌋()

<span id="page-20-0"></span>E\_NOT\_OK. ⌋()

21 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

*Description:* Via this API, the V2xBtp module gets the data (BTP-PDU), the GeoNetworking

If development error detection is enabled: the function shall check that the service V2xBtp\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

**[SWS\_V2xBtp\_00046]** ⌈

**[SWS\_V2xBtp\_00047]** ⌈

**[SWS\_V2xBtp\_00048]** ⌈

**[SWS\_V2xBtp\_00033]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

*Available via:* V2xBtp.h

**[SWS\_V2xBtp\_00050]** ⌈

**8.4.3 V2xBtp\_CopyTxData**

*Service name:* V2xBtp\_CopyTxData

**[SWS\_V2xBtp\_00052]** ⌈

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

development error V2XBTP\_E\_UNINIT. ⌋()

<span id="page-21-0"></span>error V2XBTP\_E\_PARAM\_POINTER. ⌋()

*Service name:* V2xBtp\_TxConfirmation

)

None

associated ID.

<span id="page-21-1"></span>development error V2XBTP\_E\_UNINIT. ⌋()

*Syntax:* Std\_ReturnType V2xBtp\_CopyTxData(

uint8\* DestPtr, uint16\* Length

uint16 TransactionId16,

*Syntax:* void V2xBtp\_TxConfirmation(

uint16 TransactionId16

*Parameters (in):* TransactionId16 ID identifying the payload (i.e. FAC-PDU) which is confirmed.

*Description:* By this API primitive, the V2xBtp module gets an indication from the V2xGn

If development error detection is enabled: the function shall check that the service V2xBtp\_Init was previously called. If the check fails, the function shall raise the

module about the status of the transmission of the data (FAC-PDU) with the

**8.4.2 V2xBtp\_TxConfirmation**

development error V2XBTP\_E\_PARAM\_POINTER. ⌋()

22 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

TransactionId16 ID identifying the payload to be transmitted. This ID is used to get

DestPtr Pointer to the buffer where the BTP module shall copy the data

Length In direction: Maximum length available for data to be copied. Out direction: The actual length of the copied data.

E\_NOT\_OK: Length does not match

*Description:* This API is called by the V2xGn module to request the V2xBtp module to copy the

If development error detection is enabled: the function shall check that the service V2xBtp\_Init was previously called. If the check fails, the function shall raise the development error V2XBTP\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter DestPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter Length for being valid (Pointer is not NULL\_PTR and value matches to data length).

V2XBTP\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

error V2XBTP\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

If the check fails, the function shall raise the development error

TransactionId16 via the API V2xBtp\_Transmit.

*API function Header Description*

Note: The function requires previous transmission request for the given

the respective transmit data (BTP header and payload from the

)

*Reentrancy:* Reentrant for different TransactionId16

V2xBtp module)

to.

transmission data to a specific location.

*Return value:* Std\_ReturnType E\_OK: Data has been copied

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Available via:* V2xBtp.h

**[SWS\_V2xBtp\_00053]** ⌈

**[SWS\_V2xBtp\_00054]** ⌈

**[SWS\_V2xBtp\_00057]** ⌈

<span id="page-22-0"></span>**8.5 Expected Interfaces**

<span id="page-22-1"></span>**8.5.1 Mandatory Interfaces**

**[SWS\_V2xBtp\_00034]** ⌈

the module.

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

23 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill the core functionality of

the data and the GeoNetworking parameters of a received

that the V2X message with a certain ID was send

*File*

*File*

Det\_ReportError Det.h Service to report development errors.

uint32 TransactionId32,

demand.

const uint8\* DataPtr

uint16 Length,

<span id="page-23-0"></span>⌋ ()

<span id="page-23-1"></span>⌋ ()

**8.5.2 Optional interfaces**

**[SWS\_V2xBtp\_00035]** ⌈

*API function Header* 

**8.5.3 Configurable Interfaces**

**8.5.3.1 <User>\_RxIndication**

*Service name:* <User>\_RxIndication

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

*Available via:* configurable

*Syntax:* void <User>\_RxIndication(

**[SWS\_V2xBtp\_00056]** ⌈

of the module.

V2xGn\_Transmit V2xGn.h Is called by V2x\_Btp to send a message.

V2xFac\_RxIndication V2xFac.h This API primitive is called by the V2xBtp module providing

This chapter defines all interfaces which are required to fulfill an optional functionality

*Description*

successfully.

V2xFac\_TxConfirmation V2xFac.h By this API primitive the V2xFac module gets a confirmation

const V2xBtp\_RxParamsType\* ReceiveParams,

TransactionId32 ID of the received packet. This ID is created in the V2xGn module

ReceiveParams Structure containing all the BTP and GeoNetworking parameters

DataPtr Payload of the received GeoNetworking packet (BTP packet).

GeoNetworking parameters and the Transaction ID of a received BTP packet.

and handed up in the protocol stack to be used for verification on

BTP packet to V2xFac module.

24 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

*Description:* Via this API, the BTP upper layer modules gets the data (BTP-SDU), the

of a received BTP packet. Length Length of the data pointed by dataPtr.

**[SWS\_V2xBtp\_00058]** ⌈

V2xBtpRxIndicationFunction. ⌋()

The callback function shall be configurable by the configuration parameter:

25 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

The following sequence diagrams show the interactions between the V2xBtp module

Please note that the sequence diagrams are an extension for illustrational purposes to ease understanding of the specification and to support the functional specification

Note that all parameters and return types are left out to make the diagrams easier to

[Figure 2](#page-25-2) shows transmission of an ITS-FPDU from the V2xFac module to V2xGn module using V2xBtp\_Transmit. When V2xBtp gets a transmission request from the upper V2xFac module, it will validate the input parameters, construct a BTP packet by adding a BTP header to the payload it received from the V2xFac module (i.e. ITS-FPDU), then calls V2xGn\_Transmit to request sending a GeoNetworking packet setting the parameters for V2xGn\_Transmit as specified in [\[13\]](#page-8-6) clause 8.2. The transmission status of the sent packets can be indicated to the upper layers via the TxConfirmation callbacks in the respective module by specifying the transaction

ID of the packet for which a confirmation is being communicated and the

«module» V2xBtp

and its lower and upper modules (V2xGn and V2xFac respectively).

described in chapter [7](#page-13-0) and API specification described in chapter [8.](#page-15-0)

**9.1 Transmit Request / Transmit Confirmation**

<span id="page-25-0"></span>**9 Sequence diagrams**

corresponding confirmation result.

<span id="page-25-2"></span>opt: V2xFac\_TxConfirmation

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const

«module» V2xFac

uint8\*)

<span id="page-25-1"></span>read and understand.

26 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

**Figure 2 – Transmission request to V2xBtp**

AUTOSAR CP Release 4.4.0

«module» V2xGn

V2xGn\_Transmit(V2x\_GnTxResultType, uint16, const V2xGn\_TxParamsType\*, uint16)

opt: V2xBtp\_TxConfirmation()

<span id="page-26-0"></span>**9.2 Receive Indication**

RxIndication primitives.

V2xBtp\_RxIndication(uint32, const

<span id="page-26-1"></span>V2xBtp\_RxParamsType\*, uint16, const uint8\*)

«module» V2xGn

As shown in [Figure 3,](#page-26-1) the reception of a BTP packet is indicated to the V2xBtp module by the V2xGn module by via a call to V2xBtp\_RxIndication. V2xBtp module then calls the corresponding receive indication of the V2xFac module to signal a reception to the upper layer. Packet payload, GeoNetworking related

parameters pertaining to the received packet and a handle to be used for verification on demand is the information that is passed to the upper layers through the use of

> «module» V2xBtp

> > uint8\*)

**Figure 3 – Receive Indication to V2xBtp**

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const

27 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» V2xFac

<span id="page-27-0"></span>**10 Configuration specification**

guarantee comprehension

**10.1 How to read this chapter**

**10.2.1.1 VARIANT-PRE-COMPILE**

*SWS Item* **ECUC\_V2xBtp\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

<span id="page-27-4"></span>COMPILE⌋ (SRS\_BSW\_00345)

*Module Name V2xBtp*

*Post-Build Variant Support* false

V2xBtpRxIndicationFunction 1..\*

**10.2 Containers and configuration parameters**

V2xBtp.

**10.2.1 Variants**

**10.2.2 V2xBtp**

*Included Containers* 

In general, this chapter defines configuration parameters and their clustering into

Chapter [10.2](#page-27-2) specifies the structure (containers) and the parameters of the module

<span id="page-27-2"></span>For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\].](#page-8-10)

<span id="page-27-1"></span>Chapter [0](#page-30-0) specifies additionally published information of the module V2xBtp.

The following chapters summarize all configuration parameters. The detailed

<span id="page-27-3"></span>meanings of the parameters are described in chapter [7](#page-13-0) and chapter [8.](#page-15-0)

Currently one configuration variant is defined for the V2xBtp module:

**[SWS\_V2xBtp\_00036]** ⌈ The V2xBtp module only supports VARIANT-PRE-

*Module Description* Configuration of the V2xBtp (Vehicle-2-X Basic Transport) module.

containers. In order to support the specification, section [10.1](#page-27-1) describes fundamentals. It also specifies a template (table) that should be used for the parameter specification. We intend to leave section [10.1](#page-27-1) in the specification to

28 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

V2xBtpGeneral 1 This container contains the general configuration parameters

of the Vehicle-2-X Basic Transport.

test vehicles, but not in production vehicles.

This container contains the RxIndication functions for V2xBtp upper layers. You can configure more than one container in

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xBtp: EcucModuleDef

+module

*SWS Item* **ECUC\_V2xBtp\_00002 :** 

*SWS Item* **ECUC\_V2xBtp\_00005 :**  *Name* V2xBtpDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xBtp\_00004 :**  *Name* V2xBtpVersionInfoApi *Parent Container* V2xBtpGeneral

OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* V2xBtpGeneral

*Parent Container* V2xBtpGeneral

V2xBtpRxIndicationFunction: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*Description* This container contains the general configuration parameters of the

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

Vehicle-2-X Basic Transport.

 true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

+container

upperMultiplicity = 1 lowerMultiplicity = 0

V2xBtpGeneral: EcucParamConfContainerDef

<span id="page-28-0"></span>**10.2.3 V2xBtpGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

+container

29 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

*Description* Enable/disables the API for reading the version information of the V2xBtp

 true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

+parameter

+parameter

This container contains the RxIndication functions for V2xBtp upper layers. You can configure more than one container in test vehicles, but not in

definition of the V2xBtpRxIndicationFunction module functions.

Module.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucBooleanParamDef

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

V2xBtpGeneral: EcucParamConfContainerDef

<span id="page-29-0"></span>**10.2.4 V2xBtpRxIndicationFunction**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*SWS Item* **ECUC\_V2xBtp\_00009 :**  *Container Name* V2xBtpRxIndicationFunction

*SWS Item* **ECUC\_V2xBtp\_00008 :**  *Name* V2xBtpCddHeaderFile *Parent Container* V2xBtpRxIndicationFunction

*Type* EcucStringParamDef

production vehicles.

30 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

*Description* This parameter specifies the name of the header file containing the

AUTOSAR CP Release 4.4.0

V2xBtpVersionInfoApi: EcucBooleanParamDef

defaultValue = false

V2xBtpDevErrorDetect: EcucBooleanParamDef

defaultValue = false

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

<span id="page-30-0"></span>*No Included Containers* 

V2xBtpRxIndicationFunction: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*SWS Item* **ECUC\_V2xBtp\_00006 :**  *Name* V2xBtpDestinationPort *Parent Container* V2xBtpRxIndicationFunction

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xBtp\_00007 :** 

*Type* EcucFunctionNameDef

*Name* V2xBtpRxIndicationFunctionName *Parent Container* V2xBtpRxIndicationFunction

*Value Configuration Class Pre-compile time* X All Variants

*Description* Destination port for the <User>\_RxIndication function.

*Description* Name of the <User>\_RxIndication callback function.

*Value Configuration Class Pre-compile time* X All Variants

+parameter

+parameter

+parameter

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

31 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

V2xBtpRxIndicationFunctionName: EcucFunctionNameDef

V2xBtpDestinationPort: EcucIntegerParamDef

V2xBtpCddHeaderFile: EcucStringParamDef

min = 0 max = 65535 defaultValue = 0

32 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -

<span id="page-31-0"></span>**10.3Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[3\].](#page-8-10)

<span id="page-32-0"></span>**11 Not applicable requirements**

33 of 33 Document ID 794: AUTOSAR\_SWS\_V2XBasicTransport - AUTOSAR confidential -