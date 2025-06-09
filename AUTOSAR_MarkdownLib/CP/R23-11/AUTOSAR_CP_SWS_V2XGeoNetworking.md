• Removal of Tx confirmation and

• Editorial changes to reflect the

• Correction in V2xGn\_TxConfirmation

• Scrubbing and editorial Changes

• Added support for C2CCC BSP 1.3

• Update ETSI EN 302 636-4-1 v1.3.1

• Corrections on init and configuration

• Corrections in Tx and Rx flows

• Changed Document Status from Final to

introduction of V2xDM

transaction ID

prototype

published

• Editorial Changes

• Editorial Changes

• Editorial Changes

5

1 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Document Title** Specification of Vehicle-2-X Geo Networking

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

**Document Identification No** 793

4

2 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

• Initial Release

AUTOSAR Release Management

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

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

[8 API specification](#page-19-0) 20

4 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[7.1 General Functionality](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 GeoNetworking Packet Structure and Format](#page-13-2) . . . . . . . . . . . . . . . 14 [7.3 GeoNetworking Protocol Operations](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [7.3.1 Network Management](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3.2 Security Mechanisms](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Message Forwarding](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5 Message Transmission](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.6 Message Reception](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.7 Error Classification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.7.1 Development Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.7.2 Runtime Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.7.3 Transient Faults](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.7.4 Production Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7.5 Extended Production Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19

[5.1 AUTOSAR DET \(Default Error Tracer\)](#page-11-1) . . . . . . . . . . . . . . . . . . . 12 [5.2 AUTOSAR EcuM \(Ecu State Manager\)](#page-11-2) . . . . . . . . . . . . . . . . . . . 12 [5.3 AUTOSAR Ethernet Interface \(EthIf\)](#page-11-3) . . . . . . . . . . . . . . . . . . . . 12 [5.4 AUTOSAR Vehicle-2-X Basic Transport Protocol \(V2xBtp\)](#page-11-4) . . . . . . . . 12 [5.5 AUTOSAR Vehicle-2-X Management \(V2xM\)](#page-11-5) . . . . . . . . . . . . . . . 12 [5.6 File structure](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.6.1 Code file structure](#page-11-7) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Authorisation Tickets and Pseudonyms](#page-10-3) . . . . . . . . . . . . . . . . . . . 11

[1.1 Architectural overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Functional overview](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[8.2.1 V2xGn\\_TxParamsType](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [8.3 Function definitions](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.1 V2xGn\\_Init](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.2 V2xGn\\_GetVersionInfo](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.3 V2xGn\\_V2xM\\_PreparePseudonymChange](#page-22-0) . . . . . . . . . . . 23 [8.3.4 V2xGn\\_V2xM\\_CommitPseudonymChange](#page-22-1) . . . . . . . . . . . 23 [8.3.5 V2xGn\\_V2xM\\_AbortPseudonymChange](#page-23-0) . . . . . . . . . . . . 24 [8.3.6 V2xGn\\_Transmit](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4 Callback notifications](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.1 V2xGn\\_V2xM\\_EncapConfirmation](#page-25-1) . . . . . . . . . . . . . . . . 26 [8.4.2 V2xGn\\_V2xM\\_DecapConfirmation](#page-26-0) . . . . . . . . . . . . . . . . 27 [8.4.3 V2xGn\\_RxIndication](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5 Scheduled functions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.5.1 V2xGn\\_MainFunction](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6 Expected interfaces](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6.1 Mandatory Interfaces](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6.2 Optional Interfaces](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30

[9 Sequence diagrams](#page-30-0) 31

[10 Configuration specification](#page-33-0) 34

[A Not applicable requirements](#page-48-0) 49

5 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[10.1 Containers and configuration parameters](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [10.1.1 Variants](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.1.2 V2xGn](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.1.3 V2xGnGeneral](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [10.1.4 V2xGnBeaconService](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [10.1.5 V2xGnPacketForwarding](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [10.2 Published Information](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[9.1 V2xGn\\_RxIndication](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [9.2 V2xGn\\_Transmit](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.3 V2xGn\\_V2xM\\_UpdatePseudonym](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [9.4 V2xGn\\_MainFunction](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

<span id="page-5-0"></span>**1 Introduction and functional overview**

Basic Software module Vehicle-2-X GeoNetworking (V2xGn).

stack within the AUTOSAR architecture.

<span id="page-5-1"></span>**1.1 Architectural overview**

architecture is shown in the figure below.

that the reader is familiar with this specification.

explained in section [1.2](#page-6-0) and chapter [7](#page-13-0) of this document.

This specification specifies the functionality, API and the configuration of the AUTOSAR

V2xGn together with Vehicle-2-X Facilities (V2xFac) [\[1\]](#page-8-2), Vehicle-2-X Basic Transport (V2xBtp) [\[2\]](#page-8-3), Vehicle-2-X Management (V2xM) [\[3\]](#page-8-4) , Vehicle-2-X Data Manager [\[4\]](#page-8-5) and AUTOSAR BSW modules Ethernet Interface (EthIf) [\[5\]](#page-8-6), Wireless Ethernet Driver (WEth) [\[6\]](#page-8-7) and Wireless Ethernet Transceiver Driver (WEthTrcv) [\[7\]](#page-8-8) forms the V2X

The base for this document is the GeoNetworking specification [\[8\]](#page-8-9) [\[9\]](#page-8-10). It is assumed

V2xGn provides services to and is dependent on the upper V2xBtp module and uses the services of and gets services from the lower EthIf module to realize its functions

Positioning of the V2xGn module within the AUTOSAR BSW and the Layered Software

**Figure 1.1: AUTOSAR BSW software architecture - V2xGn module scope**

6 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

The internal functionality of the V2xGn module should comply to the medium independent specification of the GeoNetworking protocol [\[8\]](#page-8-9) and the medium dependent specification of the GeoNetworking protocol [\[9\]](#page-8-10), relying on ETSI ITS-G5 technology as medium. The module provides services to the upper V2xBtp module specified in [\[2\]](#page-8-3) and in order to provide its packet transport services, it relies on the lower EthIf module

GeoNetworking protocol is a set of network layer functionalities that enables ad hoc communication without infrastructure support using geographical positions of the communicating entities. It supports communication among individual Intelligent Transport System (ITS) station and distribution of packets in geographical areas. As GeoNetworking can be executed over different ITS technologies such as ITS-G5 and infrared, GeoNetworking specification consists of a standard for media-independent functionality [\[8\]](#page-8-9) which specifies all functions that are common to all ITS access technologies and one or more media-dependent specifications [\[9\]](#page-8-10) which includes extensions for a

7 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[\[5\]](#page-8-6). Vehicle-2-X specific data is also exchanged with the V2xM module.

<span id="page-6-0"></span>**1.2 Functional overview**

specific ITS technology.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

TC Traffic Class

BTP Basic Transport Protocol CBF Contention-Based Forwarding

GN-SDU GeoNetworking Service Data Unit ITS Intelligent Transport System MAC Medium Access Control SHB Single Hop Broadcast

TSB Topologically Scoped Broadcast

DET Default Error Tracer GAC GeoAnycast GBC GeoBroadcast GN GeoNetworking

The glossary below includes acronyms and abbreviations relevant to the

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xGeoNetworking module that are not included in the AUTOSAR glossary [\[10\]](#page-8-11).

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-2"></span>[1] Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-8-3"></span>[2] Specification of Vehicle-2-X Basic Transport AUTOSAR\_CP\_SWS\_V2XBasicTransport

<span id="page-8-4"></span>[3] Specification of Vehicle-2-X Management AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-8-5"></span>[4] Specification of Vehicle-2-X Data Manager AUTOSAR\_CP\_SWS\_V2XDataManager

AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-8-8"></span>[7] Specification of Wireless Ethernet Transceiver Driver

AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

munications; Sub-part 1:Media-Independent Functionality

<span id="page-8-9"></span>[8] EN 302 636-4-1 V1.3.1:Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

<span id="page-8-10"></span>[9] TS 102 636-4-2 V1.1.1:Intelligent Transport Systems (ITS); GeoNetworking; Part 4:Geographical addressing and forwarding for point-to-point and point-tomultipoint communications; Sub-part 2:Media-dependent functionalities for ITS-

<span id="page-8-13"></span>[12] IEEE Part 11:Wireless LAN Medium Access Control (MAC) and Physical Layer (PHY) Specification. Amendment 6:Wireless Access in Vehicular Environments

9 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-8-15"></span><span id="page-8-14"></span>[13] Car 2 Car Communication Consortium; Basic System Profile release 1.3

<span id="page-8-7"></span>[6] Specification of Wireless Ethernet Driver

<span id="page-8-6"></span>[5] Specification of Ethernet Interface

AUTOSAR\_FO\_TR\_Glossary

(IEEE STD 802.11p-2010).

[14] Specification of Default Error Tracer

<span id="page-8-16"></span>[15] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-8-12"></span>[11] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

G5

<span id="page-8-11"></span>[10] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-1"></span>[16] General Requirements on Basic Software Modules

<http://standards.ieee.org/develop/regauth/ethertype/eth.txt>

<span id="page-9-3"></span>[18] TS 102 724 V1.1.1:Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz frequency

AUTOSAR provides a General Specification on Basic Software modules [\[11\]](#page-8-12), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

AUTOSAR\_CP\_SRS\_BSWGeneral

band

also valid for V2xGn.

<span id="page-9-4"></span>[19] List of EtherTypes by IEEE

<span id="page-9-0"></span>**3.2 Related specification**

quired specification for V2xGn.

<span id="page-9-2"></span>[17] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-10-3"></span>**4.3 Authorisation Tickets and Pseudonyms**

• The GeoNetworking protocol and therefore the V2xGn module requires a broad-

• Wireless Communication supports IEEE 802.11p only [\[12\]](#page-8-13). Other 802.11 standards (e.g. for infrastructure networks and integration with TCP/IP) can be ex-

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by

the Basic System Standards Profile from Car-2-Car-Consortium [\[13\]](#page-8-14).

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

11 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

cast capable access layer in order to provide transmit services.

tended in future releases of the AUTOSAR standard.

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>**5.1 AUTOSAR DET (Default Error Tracer)**

<span id="page-11-2"></span>**5.2 AUTOSAR EcuM (Ecu State Manager)**

<span id="page-11-3"></span>**5.3 AUTOSAR Ethernet Interface (EthIf)**

The EcuM [\[15\]](#page-8-16) is responsible for the initialization of V2xGn.

The V2xBtp is the upper layer module of the V2xGn module.

<span id="page-11-5"></span>**5.5 AUTOSAR Vehicle-2-X Management (V2xM)**

are configured by the V2xM and are used by V2xGn.

<span id="page-11-6"></span>**5.6 File structure**

<span id="page-11-7"></span>**5.6.1 Code file structure**

Basic Software Modules" [\[11\]](#page-8-12).

modules use.

This section describes the relations of the V2xGn module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xGn module and the V2xGn services that these

In development mode, the V2xGn module reports errors through DET [\[14\]](#page-8-15).

The Ethernet Interface is the lower layer module of the V2xGn module.

<span id="page-11-4"></span>**5.4 AUTOSAR Vehicle-2-X Basic Transport Protocol (V2xBtp)**

V2xM is used for interchange of Data with other V2X-Modules. Security mechanisms

For details refer to the chapter 5.1.6 "Code file structure" in "General Specification of

12 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[\[SWS\\_V2xGn\\_00269\]](#page-14-3) [\[SWS\\_V2xGn\\_20169\]](#page-15-2) [\[SWS\\_V2xGn\\_20181\]](#page-16-1) [\[SWS\\_V2xGn\\_20260\]](#page-15-3) [\[SWS\\_V2xGn\\_20262\]](#page-15-4) [\[SWS\\_V2xGn\\_20263\]](#page-15-5) [\[SWS\\_V2xGn\\_20264\]](#page-16-2) [\[SWS\\_V2xGn\\_20265\]](#page-16-3) [\[SWS\\_V2xGn\\_20266\]](#page-15-6) [\[SWS\\_V2xGn\\_20267\]](#page-15-7) [\[SWS\\_V2xGn\\_20268\]](#page-16-4) [\[SWS\\_V2xGn\\_20270\]](#page-16-5)

[\[SWS\\_V2xGn\\_00026\]](#page-14-4) [\[SWS\\_V2xGn\\_20251\]](#page-13-3)

[\[SWS\\_V2xGn\\_00012\]](#page-13-4) [\[SWS\\_V2xGn\\_20251\]](#page-13-3)

[\[SWS\\_V2xGn\\_00028\]](#page-14-5) [\[SWS\\_V2xGn\\_00091\]](#page-22-2) [\[SWS\\_V2xGn\\_00112\]](#page-23-1) [\[SWS\\_V2xGn\\_00115\]](#page-24-1)

[\[SWS\\_V2xGn\\_20250\]](#page-13-6) [\[SWS\\_V2xGn\\_20251\]](#page-13-3) [\[SWS\\_V2xGn\\_20252\]](#page-13-7) [\[SWS\\_V2xGn\\_20255\]](#page-13-8) [\[SWS\\_V2xGn\\_20258\]](#page-14-7) [\[SWS\\_V2xGn\\_20414\]](#page-13-5)

[\[SWS\\_V2xGn\\_00078\]](#page-33-4)

[\[SWS\\_V2xGn\\_20401\]](#page-16-6)

[\[SWS\\_V2xGn\\_00026\]](#page-14-4)

[\[SWS\\_V2xGn\\_20259\]](#page-14-6)

[\[SWS\\_V2xGn\\_20266\]](#page-15-6)

[\[SWS\\_V2xGn\\_20414\]](#page-13-5)

[\[SWS\\_V2xGn\\_20416\]](#page-13-9)

The following tables reference the requirements specified in [\[16\]](#page-9-1) and [\[17\]](#page-9-2) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-compile configuration

system shall follow additional guidance given by C2C-CC

security for communication to

life time of all DENM packets

circular, rectangular and ellipsoidal

shall support addressing based on

**Table 6.1: RequirementsTracing**

13 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

security envelope on its Network layer

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-10"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-12-6"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

requirements

<span id="page-12-3"></span>**[SRS\_V2X\_00160]** The V2X system shall use end-to-end

<span id="page-12-1"></span>**[SRS\_V2X\_00161]** The V2X system shall employ the

<span id="page-12-7"></span>**[SRS\_V2X\_00164]** The V2X system shall only forward

<span id="page-12-5"></span>**[SRS\_V2X\_00259]** The V2X system shall manage the

<span id="page-12-4"></span>**[SRS\_V2X\_00391]** The V2X system's access layer shall

<span id="page-12-2"></span>**[SRS\_V2X\_00531]** The V2X system's Networking Layer

<span id="page-12-8"></span>**[SRS\_V2X\_00176]** The V2X system shall change

<span id="page-12-9"></span>**[SRS\_V2X\_00279]** The V2X system shall support

external entities

verified messages

geographical areas

be ITS-G5 compliant

geographic coordinates

pseudonyms

<span id="page-13-0"></span>**7 Functional specification**

related requirements specified in [\[13\]](#page-8-14).c*()*

configuration mode.c*[\(SRS\\_V2X\\_00531\)](#page-12-2)*

<span id="page-13-4"></span>**[SWS\_V2xGn\_00012]** dThe V2xGn Module shall implement the GeoNetworking Protocol as defined in [\[8\]](#page-8-9), [\[9\]](#page-8-10), and [\[13\]](#page-8-14) unless specified otherwise in this document.c*[\(SRS\\_-](#page-12-1)*

**[SWS\_V2xGn\_00013]** dThe GeoNetworking Protocol shall support the GeoNetworking

<span id="page-13-6"></span>**[SWS\_V2xGn\_20250]** dAll default constants and parameters of the V2xGn module not defined or overwritten in the current document shall be set as specified in Annex H of

<span id="page-13-3"></span>**[SWS\_V2xGn\_20251]** dThe V2xGn module shall be implemented assuming the ETSI parameter itsGnSecurity is constantly set to ENABLED.c*[\(SRS\\_V2X\\_00531,](#page-12-2) [SRS\\_-](#page-12-3)*

<span id="page-13-7"></span>**[SWS\_V2xGn\_20252]** dThe V2xGn module shall only support anonymous address

<span id="page-13-8"></span>**[SWS\_V2xGn\_20255]** dThe V2xGn module shall support geo-areas areas of up to 80 km2. In consequence, the itsGnMaxGeoAreaSize shall have a value of 80. It is configurable by the configuration option [V2xGnItsGnMaxGeoAreaSize](#page-44-0).c*[\(SRS\\_-](#page-12-2)*

<span id="page-13-5"></span>**[SWS\_V2xGn\_20414]** dThe V2xGn module shall be implemented with respect to the ETSI parameter itsGnIfType constantly set to ITS-G5.c*[\(SRS\\_V2X\\_00531,](#page-12-2) [SRS\\_V2X\\_-](#page-12-4)*

**[SWS\_V2xGn\_00130]** dThe V2xGn module shall get the pointer to the current time

<span id="page-13-9"></span>**[SWS\_V2xGn\_20416]** dPacket repetition shall not be performed by V2xGn module and the corresponding steps in the packet handling procedures in [\[8\]](#page-8-9) clause 10.3 shall not

The parameter 'Maximum repetition time' of the service primitive GN-DATA.request is not applicable. Also, the GN protocol constant itsGnMinPacketRepetitionInterval is not

**[SWS\_V2xGn\_00020]** dThe GeoNetworking protocol shall only support the packet header types Single Hop Broadcast packet header, GeoBroadcast packet headers and

14 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

information via V2xM\_GetRefTimePtr() within the [V2xGn\\_Init\(\).](#page-21-3)c*()*

<span id="page-13-2"></span>**7.2 GeoNetworking Packet Structure and Format**

<span id="page-13-1"></span>**7.1 General Functionality**

*[V2X\\_00161\)](#page-12-1)*

*[V2X\\_00531\)](#page-12-2)*

be executed.

applicable.c*[\(SRS\\_V2X\\_00531\)](#page-12-2)*

Beacon packet header.c*()*

*[00391\)](#page-12-4)*

[\[8\]](#page-8-9).c*[\(SRS\\_V2X\\_00531\)](#page-12-2)*

*[V2X\\_00160,](#page-12-3) [SRS\\_V2X\\_00161\)](#page-12-1)*

<span id="page-14-7"></span>**[SWS\_V2xGn\_20258]** dThe V2xGn module shall set the LifeTime field of all SHB packets to 1 second. Consequently, the multiplier bit of the LT field shall be set to 1 and the

<span id="page-14-6"></span>**[SWS\_V2xGn\_20259]** dThe V2xGn module shall set the LifeTime field of all GBC packets to the value of the [maxPacketLifetime](#page-20-2) from the transmit parameters [Tx-](#page-24-2)[Params](#page-24-2).The value of the LifeTime field shall not exceed the itsGnMaxPacketLifetime,

**[SWS\_V2xGn\_00022]** dThe V2xGn module shall update the local position and time information. The minimum update frequency is configured by the configuration parameter [V2xGnItsGnMinUpdateFrequencyEPV](#page-36-0). The scheduled function [V2xGn\\_Main-](#page-28-4)

**[SWS\_V2xGn\_00023]** dThe V2xGn module shall support GeoNetworking beaconing. The scheduled function [V2xGn\\_MainFunction\(\)](#page-28-4) shall be used for the cyclic beaconing.c

<span id="page-14-3"></span>**[SWS\_V2xGn\_00269]** dThe V2xGn module shall only send beacons if ego position is accurate enough to set the Position Accuracy Indicator (PAI) to 1.c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

**[SWS\_V2xGn\_00081]** dThe V2xGn module shall support Location Table Maintainance. The scheduled function [V2xGn\\_MainFunction\(\)](#page-28-4) shall be used for the cyclic

**[SWS\_V2xGn\_00129]** dThe V2xGn module shall get the current position and time in-

<span id="page-14-4"></span>**[SWS\_V2xGn\_00026]** dThe V2xGn module shall use security services provided by V2xM V2xM\_V2xGn\_ReqEncap() and V2xM\_V2xGn\_ReqDecap().c*[\(SRS\\_V2X\\_-](#page-12-3)*

<span id="page-14-5"></span>**[SWS\_V2xGn\_00028]** dThe V2xGn shall suspend transmission of messages and clear transmit buffers when a pseudonym changes is in preparation.c*[\(SRS\\_V2X\\_00176\)](#page-12-8)*

Note: The V2xM will notify the V2xGn about pseudonym changes via [V2xGn\\_-](#page-22-3) [V2xM\\_PreparePseudonymChange\(\),](#page-22-3) [V2xGn\\_V2xM\\_CommitPseudonymChange\(\)](#page-22-4)

15 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

formation via V2xM\_GetPositionAndTime() within the MainFunction.c*()*

base bit of the LT field shall be set to 1.c*[\(SRS\\_V2X\\_00531\)](#page-12-2)*

specified in [\[8\]](#page-8-9), Annex H.c*[\(SRS\\_V2X\\_00259\)](#page-12-5)*

<span id="page-14-1"></span>**7.3.1 Network Management**

*()*

<span id="page-14-0"></span>**7.3 GeoNetworking Protocol Operations**

[Function\(\)](#page-28-4) shall be used for the cyclic update.c*()*

maintainance of the Location Table.c*()*

and [V2xGn\\_V2xM\\_AbortPseudonymChange\(\).](#page-23-2)

<span id="page-14-2"></span>**7.3.2 Security Mechanisms**

*[00160,](#page-12-3) [SRS\\_V2X\\_00164\)](#page-12-7)*

<span id="page-15-6"></span>**[SWS\_V2xGn\_20266]** dThe V2xGn module shall only support Area forwarding algo-

<span id="page-15-7"></span>**[SWS\_V2xGn\_20267]** dWhen forwarding packets, the V2xGn module shall use the

<span id="page-15-2"></span>**[SWS\_V2xGn\_20169]** dThe V2xGn module shall check the distance from the sender position - in the security envelope, if available - and forward only messages with a

**[SWS\_V2xGn\_00034]** dThe V2xGn module shall provide the API [V2xGn\\_Transmit\(\)](#page-24-3) to

**[SWS\_V2xGn\_00082]** dThe V2xGn module shall use EthIf\_ProvideTxBuffer() to aquire a buffer within the Wireless Ethernet Driver for a V2X Packet to be transmitted. This

**[SWS\_V2xGn\_00083]** dThe V2xGn module shall provide transmission parameters to the Wireless Ethernet Driver for a V2X Packet to be transmitted via an API call to EthIf\_SetBufWTxParams(). This has to be done during the [V2xGn\\_Transmit\(\)](#page-24-3) context.c

**[SWS\_V2xGn\_00035]** dThe V2xGn module shall transmits packets using the EthIf\_Transmit() API provided by the EthIf Module. This has to be done during the

**[SWS\_V2xGn\_00135]** dThe V2xGn module shall create a unique EncapReqId for each packet to be transmitted. This EncapReqId is used to track the result of each encapsulation request during which the packet to be transmitted is signed to authenticate the

<span id="page-15-3"></span>**[SWS\_V2xGn\_20260]** dThe V2xGn module shall buffer GBC packets when no neighbours are available (store-carry-forward) if the SCF bit of the TC (Traffic Class) field of

<span id="page-15-4"></span>**[SWS\_V2xGn\_20262]** dThe V2xGn module is not required to offload packets to another channel. Consequently, the channel offload bit of the TC (Traffic Class) field in the BTP frames to be sent should be set to 0. Value 1 will be ignored anyway.c

<span id="page-15-5"></span>**[SWS\_V2xGn\_20263]** dThe V2xGn module shall only use the DCC profiles specified in [SWS\_WEth\_20235]. Consequently, the DCC Profile ID bits of the TC (Traffic Class) field shall only use the DPID values defined in [SWS\_WEth\_20235].c*[\(SRS\\_-](#page-12-6)*

16 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

rithms specified in [\[8\]](#page-8-9) Annex E.3.c*[\(SRS\\_V2X\\_00010,](#page-12-6) [SRS\\_V2X\\_00279\)](#page-12-9)*

distance from the sender of equal or less than 6 km.c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

DCC profile DP3 as defined in [\[18\]](#page-9-3).c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

enable transmit requests from the V2xBtp Module.c*()*

has to be done during the [V2xGn\\_Transmit\(\)](#page-24-3) context.c*()*

<span id="page-15-0"></span>**7.4 Message Forwarding**

<span id="page-15-1"></span>**7.5 Message Transmission**

[V2xGn\\_Transmit\(\)](#page-24-3) context.c*()*

transmitting ITS station.c*()*

*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

*[V2X\\_00010\)](#page-12-6)*

GBC packets is set to 1.c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

*()*

<span id="page-16-2"></span>**[SWS\_V2xGn\_20264]** dThe V2xGn shall set the itsGnIsMobile bit of the Flags field to

<span id="page-16-3"></span>**[SWS\_V2xGn\_20265]** dThe V2xGn shall set the Maximum Hop Limit (MHL) field to

<span id="page-16-5"></span>**[SWS\_V2xGn\_20270]** dAll GeoNetworking frames sent by the V2xGn module shall use the EtherType value 0x8947 as listed by the IEEE Registration Authority at [\[19\]](#page-9-4).c

• Set the field ST (bits 1 to 5) to the station type of the ITS-S. The station type in the GN source address shall be identical to the station type in CAMs/DENMs.

**[SWS\_V2xGn\_00128]** dThe V2xGn module shall call V2xM\_GetGlobalTxParams() that delivers own channel CBR information set in the GeoNetworking header to be

**[SWS\_V2xGn\_00038]** dThe V2xGn module shall create a unique DecapReqId for each received packet. This DecapReqId is used to track the result of each decapsulation

**[SWS\_V2xGn\_00039]** dThe V2xGn module shall indicate received packets via the

**[SWS\_V2xGn\_00084]** dThe V2xGn module shall get the reception status of a received packet during the [V2xGn\\_RxIndication\(\)](#page-27-1) from the EthIf module with a call to

<span id="page-16-4"></span>**[SWS\_V2xGn\_20268]** dThe V2xGn module shall only use duplicate packet detection

<span id="page-16-1"></span>**[SWS\_V2xGn\_20181]** dIf the V2xGn module detects a collision of the least significant 32 bit of the "Certificate digest" / "hashedId8" with the "Certificate digest" / "hashedId8" of another ITS station, it shall initiate a change of its authorization ticket (pseudonym) only if the certificate corresponding to the other "Certificate digest" / "hashedId8" is valid, and the current authorization ticket was selected according to rules defined in [SWS\_V2xM\_00201] (that is to say no such collision has already triggered the change

17 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-16-6"></span>**[SWS\_V2xGn\_20401]** dThe GN Source Address shall be constructed as follows:

• Set the field MID (bits 16 to 63) to the value of the MAC address.

request during which the signature of the received packet is verified.c*()*

V2xBtp\_RxIndication() callback to the BTP module.c*()*

as specified in [\[8\]](#page-8-9) Annex A.2 and A.3.c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

to the current authorization ticket).c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

1.c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

10.c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

• Set the field M (bit 0) to 0.

• Set reserved bits 6 to 15 to 0.

<span id="page-16-0"></span>**7.6 Message Reception**

EthIf\_GetBufWRxParams().c*()*

*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

c*[\(SRS\\_V2X\\_00010\)](#page-12-6)*

transmitted.c*()*

**[SWS\_V2xGn\_00127]** dThe V2xGn module shall call V2xM\_SetGlobalRxParams()

**[SWS\_V2xGn\_00131]** dThe V2xGn module shall use V2xM\_CalcDistance() when calculations of geographical distances are necessary for the V2xGn protocol operations.c

Section "Error Handling" of the document [\[11\]](#page-8-12) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_V2xGn\_00134]** dIn case development error detection is enabled for the V2xGn module, the V2xGn module shall check API parameters for validity and report detected

**[SWS\_V2xGn\_00041] Definiton of development errors in module V2xGn** d

<span id="page-17-6"></span><span id="page-17-5"></span><span id="page-17-4"></span>*Type of error Related error code Error value* API service called with invalid parameter V2XGN\_E\_PARAM 0x01 API service called with invalid pointer V2XGN\_E\_PARAM\_POINTER 0x02 API service used without module initialization V2XGN\_E\_UNINIT 0x03 API service called with invalid configuration pointer V2XGN\_E\_INIT\_FAILED 0x04

18 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

with CBR information extracted from the GeoNetworking header.c*()*

*()*

<span id="page-17-0"></span>**7.7 Error Classification**

the respective subsections below.

<span id="page-17-1"></span>**7.7.1 Development Errors**

errors to the DET.c*()*

<span id="page-17-2"></span>**7.7.2 Runtime Errors**

<span id="page-17-3"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

c*()*

BSW modules.

<span id="page-18-0"></span>**7.7.4 Production Errors**

There are no production errors.

<span id="page-18-1"></span>**7.7.5 Extended Production Errors**

There are no extended production errors.

19 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-19-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Eth\_GeneralTypes.h Eth\_FrameType

V2x\_GeneralTypes.h V2x\_ChanType V2x\_GeneralTypes.h V2x\_GnAddressType V2x\_GeneralTypes.h V2x\_GnAreaShapeType V2x\_GeneralTypes.h V2x\_GnDestinationAreaType V2x\_GeneralTypes.h V2x\_GnDestinationType

Std\_Types.h Std\_VersionInfoType Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType V2x\_GeneralTypes.h V2x\_GnPacketTransportType V2x\_GeneralTypes.h V2x\_GnTxResultType V2x\_GeneralTypes.h V2x\_GnUpperProtocolType V2x\_GeneralTypes.h V2x\_PseudonymType V2x\_GeneralTypes.h V2x\_SecProfileType V2x\_GeneralTypes.h V2x\_SecReportType V2x\_GeneralTypes.h V2x\_SecReturnType

V2x\_GeneralTypes.h V2x\_TrafficClassIdType

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType

20 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xBtp V2xBtp.h V2xBtp\_RxParamsType WEth WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h BufReq\_ReturnType Eth Eth\_GeneralTypes.h Eth\_BufIdxType

Std Std\_Types.h Std\_ReturnType

**[SWS\_V2xGn\_00042] Definition of imported datatypes of module V2xGn** d

<span id="page-19-1"></span>**8.1 Imported types**

V2x\_GeneralTypes

c*()*

<span id="page-20-0"></span>**8.2 Type definitions**

*Kind* Structure

*Elements*

<span id="page-20-1"></span>**8.2.1 V2xGn\_TxParamsType**

*Name* V2xGn\_TxParamsType

<span id="page-20-3"></span>upperProtocol

transportType

destinationAddress

<span id="page-20-6"></span>destinationArea

<span id="page-20-5"></span>destinationType

secProfile

maxPacketLifetime

<span id="page-20-4"></span>trafficClassId

*Available via* V2xGn.h

c*()*

*Type* uint16

*Description* Structure containing parameters for the V2xGn\_Transmit() API.

**[SWS\_V2xGn\_00063] Definition of datatype V2xGn\_TxParamsType** d

*Type* V2x\_GnUpperProtocolType

*Type* V2x\_GnPacketTransportType

*Type* V2x\_GnDestinationAreaType

*Type* V2x\_GnDestinationType

*Type* V2x\_SecProfileType

*Type* V2x\_TrafficClassIdType

*Type* V2x\_GnAddressType

*Comment* Specifies the packet transportation type

*Comment* Destination address for GeoUnicast packet

*Comment* Destination area for GeoBroadcast/GeoAnycast packet.

<span id="page-20-2"></span>is used for this packet).

*Comment* Parameters depending on the security service.

21 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

*Comment* Select which destination type (destinationAddress or destinationArea

*Comment* Time a packet can be buffered until it reaches the destination.

*Comment* Set of parameter specifying the traffic class for the message.

*Comment* The protocol which triggered the request. (e.g. BTP-A or BTP-B)

<span id="page-21-0"></span>**8.3 Function definitions**

*Service Name* V2xGn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xGn.h

<span id="page-21-2"></span>**8.3.2 V2xGn\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* V2xGn.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* V2xGn\_GetVersionInfo

*Syntax* void V2xGn\_GetVersionInfo (

*Description* Returns the version information of this module.

shall raise the development error [V2XGN\\_E\\_PARAM\\_POINTER](#page-17-5).c*()*

<span id="page-21-5"></span>)

c*()*

c*()*

*Syntax* void V2xGn\_Init (

<span id="page-21-4"></span>)

*Description* Initializes the V2xGn module.

**[SWS\_V2xGn\_00068] Definition of API function V2xGn\_Init** d

<span id="page-21-3"></span>void\* CfgPtr

*Parameters (in)* CfgPtr Pointer to configuration set

**[SWS\_V2xGn\_00133]** dIf development error detection is enabled: The function shall check the parameter [CfgPtr](#page-21-4) for containing a valid configuration. If the check fails, the

function shall raise the development error [V2XGN\\_E\\_INIT\\_FAILED](#page-17-4).c*()*

**[SWS\_V2xGn\_00069] Definition of API function V2xGn\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

**[SWS\_V2xGn\_00090]** dIf development error detection is enabled: the function shall check the parameter [VersionInfoPtr](#page-21-5) for being valid. If the check fails, the function

22 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-21-1"></span>**8.3.1 V2xGn\_Init**

<span id="page-22-0"></span>**8.3.3 V2xGn\_V2xM\_PreparePseudonymChange**

*Service Name* V2xGn\_V2xM\_PreparePseudonymChange

<span id="page-22-5"></span>)

*Syntax* Std\_ReturnType V2xGn\_V2xM\_PreparePseudonymChange (

*Parameters (in)* PseudonymPtr The Pseudonym provided by V2xM

*Return value* Std\_ReturnType E\_OK: operation successful

in every module using it.

dress being used for packet transmission.c*[\(SRS\\_V2X\\_00176\)](#page-12-8)*

shall raise the development error [V2XGN\\_E\\_PARAM\\_POINTER](#page-17-5).c*()*

*Syntax* Std\_ReturnType V2xGn\_V2xM\_CommitPseudonymChange (

shall raise the development error [V2XGN\\_E\\_UNINIT](#page-17-6).c*()*

<span id="page-22-1"></span>**8.3.4 V2xGn\_V2xM\_CommitPseudonymChange**

*Service Name* V2xGn\_V2xM\_CommitPseudonymChange

void )

**PseudonymChange** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

[mitPseudonymChange\(\).](#page-22-4)

**PseudonymChange** d

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

**[SWS\_V2xGn\_00072] Definition of API function V2xGn\_V2xM\_Prepare**

E\_NOT\_OK: operation failed

<span id="page-22-3"></span>const V2x\_PseudonymType\* PseudonymPtr

*Description* This function is called by the V2xM when a Pseudonym Change occurs to prepare the change

<span id="page-22-2"></span>**[SWS\_V2xGn\_00091]** dThe function [V2xGn\\_V2xM\\_PreparePseudonymChange\(\)](#page-22-3) shall prepare the setting of the pseudonym specific part of the GeoNetworking Ad-

**[SWS\_V2xGn\_00092]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-21-3) was previously called. If the check fails, the function

**[SWS\_V2xGn\_00093]** dIf development error detection is enabled: the function shall check the parameter [PseudonymPtr](#page-22-5) for being valid. If the check fails, the function

Note: This starts a module internal transaction for the pseudonym change. The actual pseudonym change becomes effective only after an API call to [V2xGn\\_V2xM\\_Com-](#page-22-4)

**[SWS\_V2xGn\_00111] Definition of API function V2xGn\_V2xM\_Commit**

<span id="page-22-4"></span>5

23 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

4

*Description* This function is called by the V2xM when all modules are OK with the pseudonym change and

<span id="page-23-1"></span>**[SWS\_V2xGn\_00112]** dThe function [V2xGn\\_V2xM\\_CommitPseudonymChange\(\)](#page-22-4) shall update the pseudonym specific part of the module's GeoNetworking Address.c

**[SWS\_V2xGn\_00113]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-21-3) was previously called. If the check fails, the function

Note: The function requires previous preparation of the pseudonym via an API call to

**[SWS\_V2xGn\_00126] Definition of API function V2xGn\_V2xM\_AbortPseudonym**

*Description* This function is called by the V2xM when not all modules are OK with the pseudonym change

24 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

E\_NOT\_OK: operation failed

E\_NOT\_OK: operation failed

*Return value* Std\_ReturnType E\_OK: operation successful

the change is to be committed.

shall raise the development error [V2XGN\\_E\\_UNINIT](#page-17-6).c*()*

[V2xGn\\_V2xM\\_PreparePseudonymChange\(\).](#page-22-3)

<span id="page-23-0"></span>**8.3.5 V2xGn\_V2xM\_AbortPseudonymChange**

*Service Name* V2xGn\_V2xM\_AbortPseudonymChange

<span id="page-23-2"></span>void )

*Syntax* Std\_ReturnType V2xGn\_V2xM\_AbortPseudonymChange (

*Return value* Std\_ReturnType E\_OK: operation successful

and the change is to be rolled back.

*Service ID [hex]* 0x09

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*[\(SRS\\_V2X\\_00176\)](#page-12-8)*

**Change** d

c*()*

*Service ID [hex]* 0x0a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

<span id="page-24-1"></span>**[SWS\_V2xGn\_00115]** dThe function [V2xGn\\_V2xM\\_AbortPseudonymChange\(\)](#page-23-2) shall set the state of the module to the state before the pseudonym change has been pre-

**[SWS\_V2xGn\_00116]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-21-3) was previously called. If the check fails, the function

Note: The function requires previous preparation of the pseudonym via an API call to

**[SWS\_V2xGn\_00070] Definition of API function V2xGn\_Transmit** d

<span id="page-24-3"></span>[const V2xGn\\_TxParamsType\\*](#page-20-3) TxParams,

<span id="page-24-2"></span>Length Length of the user data

V2X\_GNTX\_ACCEPTED if no error occurred. V2X\_GNTX\_ACCEPTED transmit has been accepted

to maximum length exceedance

unsupported Traffic Class ID

to GeoArea exceeds max size

unspecified reasons

**[SWS\_V2xGn\_00095]** dThe function [V2xGn\\_Transmit\(\)](#page-24-3) shall transmit a V2X Packet.c

**[SWS\_V2xGn\_00096]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-21-3) was previously called. If the check fails, the function

**[SWS\_V2xGn\_00098]** dThe function shall return V2X\_GNTX\_E\_MAXSDUSIZEOVFL if

25 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

due to maximum lifetime exceedance

V2X\_GNTX\_E\_MAXSDUSIZEOVFL transmit has been rejected due

V2X\_GNTX\_E\_MAXPACKETLIFETIME transmit has been rejected

V2X\_GNTX\_E\_MAXGEOAREASIZE transmit has been rejected due

V2X\_GNTX\_E\_UNSPECIFIED transmit has been rejected due to

V2X\_GNTX\_E\_TCID transmit has been rejected due to

*Return value* V2x\_GnTxResultType Values specified in the Type could be returned.

shall raise the development error [V2XGN\\_E\\_UNINIT](#page-17-6).c*()*

*Syntax* V2x\_GnTxResultType V2xGn\_Transmit (

uint16 Length

*Parameters (in)* TxParams Additional transmission parameters

[V2xGn\\_V2xM\\_PreparePseudonymChange\(\).](#page-22-3)

pared.c*[\(SRS\\_V2X\\_00176\)](#page-12-8)*

<span id="page-24-0"></span>**8.3.6 V2xGn\_Transmit**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* V2xGn.h

c*()*

*()*

*Service Name* V2xGn\_Transmit

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Description* Is called by V2x\_Btp to send a message.

shall raise the development error [V2XGN\\_E\\_UNINIT](#page-17-6).c*()*

the call to EthIf\_ProvideTxBuffer returns BUFREQ\_E\_OVFL.c*()*

**[SWS\_V2xGn\_00099]** dThe function shall return V2X\_GNTX\_E\_MAXPACKETLIFE-

**[SWS\_V2xGn\_00100]** dThe function shall return V2X\_GNTX\_E\_TCID if the parameter

**[SWS\_V2xGn\_00101]** dThe function shall return V2X\_GNTX\_E\_MAXGEOAREASIZE if the parameter [TxParams](#page-24-2).[destinationType](#page-20-5) is V2X\_GNDESTINATION\_AREA and

**[SWS\_V2xGn\_00118] Definition of callback function V2xGn\_V2xM\_EncapConfir-**

*Parameters (in)* EncapReqId Unique Id of the packet which has been encapsulated with the

**[SWS\_V2xGn\_00119]** dThe function [V2xGn\\_V2xM\\_EncapConfirmation\(\)](#page-25-2) shall finalize

**[SWS\_V2xGn\_00120]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-21-3) was previously called. If the check fails, the function

Note: The function requires previous successful transmission request via the API

26 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

*Description* This function is called by the V2xM when an encapsulation has been finished.

the packet transmission by transmitting the packet to the lower layer.c*()*

shall raise the development error [V2XGN\\_E\\_UNINIT](#page-17-6).c*()*

<span id="page-25-2"></span>signature of the transmitting ITS station

TIME if the parameter [TxParams](#page-24-2).[maxPacketLifetime](#page-20-2) is invalid.c*()*

the parameter [TxParams](#page-24-2).[destinationArea](#page-20-6) is invalid.c*()*

[TxParams](#page-24-2).[trafficClassId](#page-20-4) is invalid.c*()*

<span id="page-25-1"></span>**8.4.1 V2xGn\_V2xM\_EncapConfirmation**

*Service Name* V2xGn\_V2xM\_EncapConfirmation

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

[V2xGn\\_Transmit\(\).](#page-24-3)

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

*Syntax* void V2xGn\_V2xM\_EncapConfirmation (

uint16 EncapReqId

<span id="page-25-0"></span>**8.4 Callback notifications**

**mation** d

c*()*

<span id="page-26-0"></span>**8.4.2 V2xGn\_V2xM\_DecapConfirmation**

*Service Name* V2xGn\_V2xM\_DecapConfirmation

)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

[V2xGn\\_RxIndication\(\).](#page-27-1)

*Available via* V2xGn\_V2xM.h

*Parameters (in)*

c*()*

ations.c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void V2xGn\_V2xM\_DecapConfirmation (

<span id="page-26-1"></span>uint32 DecapReqId,

V2x\_SecReportType SecReport, uint64 CertificateId, uint32 ItsAid, uint8 SspLength, uint8\* SspBits

SecReport The security report.

SspBits The SSP bits

*Description* This function is called by the V2xM when a decapsulation has been finished.

shall raise the development error [V2XGN\\_E\\_UNINIT](#page-17-6).c*()*

ItsAid The numerical value of the ITS-AID

**[SWS\_V2xGn\_00123]** dThe function [V2xGn\\_V2xM\\_DecapConfirmation\(\)](#page-26-1) shall continue the processing of a received packet by proceeding with V2xGn protocol oper-

**[SWS\_V2xGn\_00124]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-21-3) was previously called. If the check fails, the function

Note: The function requires previous successful reception of a packet via the API

27 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

SspLength The length (in octets, up to 31) of the SSP bits

**mation** d

**[SWS\_V2xGn\_00122] Definition of callback function V2xGn\_V2xM\_DecapConfir-**

DecapReqId Unique Id of the received packet which has been decapsulated and which signature has been verified

CertificateId The identification of the used for verification (by certificate hash)

<span id="page-27-0"></span>**8.4.3 V2xGn\_RxIndication**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xGn.h

EthIf\_GetBufWRxParams.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* V2xGn\_RxIndication

*Syntax* void V2xGn\_RxIndication (

)

*Description* Indicates the reception of an Ethernet frame

that is not available through the [V2xGn\\_RxIndication\(\)](#page-27-1) API.

shall raise the development error [V2XGN\\_E\\_UNINIT](#page-17-6).c*()*

the development error [V2XGN\\_E\\_PARAM\\_POINTER](#page-17-5).c*()*

<span id="page-27-1"></span>uint8 CtrlIdx,

uint8\* DataPtr, uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr,

**[SWS\_V2xGn\_00071] Definition of callback function V2xGn\_RxIndication** d

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-27-2"></span>PhysAddrPtr pointer to Physical source address (MAC address in network byte order) of received Ethernet frame DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet header is not provided).

Interface FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

LenByte Length of received data.

**[SWS\_V2xGn\_00103]** dThe function [V2xGn\\_RxIndication\(\)](#page-27-1) shall get reception parameters of the Wireless Ethernet Driver for a V2X Packet received via an API call to

This is done to get access to the wireless specific reception parameters of the packet

**[SWS\_V2xGn\_00104]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-21-3) was previously called. If the check fails, the function

**[SWS\_V2xGn\_00105]** dIf development error detection is enabled: the function shall check the parameter [DataPtr](#page-27-2) for being valid. If the check fails, the function shall raise

28 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

the transceiver for a received packet. For example, this could be RSSI or Channel belonging to one

transceiver for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel belonging to one single packet.

the V2xBtp module to copy the transmission data to

(BTP-PDU) and the GeoNetworking parameters of a

the transceiver for a transmitted packet.

single packet.

Ethernet controller.

a specific location.

received GeoNetworking packet.

buffer

**[SWS\_V2xGn\_00075] Definition of scheduled function V2xGn\_MainFunction** d

*Description* Main function of the V2xGn module for periodical execution of protocol operations.

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core func-

**[SWS\_V2xGn\_00076] Definition of mandatory interfaces in module V2xGn** d

EthIf\_GetBufWRxParams EthIf.h Read out values related to the receive direction of

EthIf\_GetBufWTxParams EthIf.h Read out values related to the transmit direction of

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

EthIf\_SetBufWTxParams EthIf.h Set values related to the transmit direction of the

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit

V2xBtp\_CopyTxData V2xBtp.h This API is called by the V2xGn module to request

5

29 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xBtp\_RxIndication V2xBtp.h Via this API, the V2xBtp module gets the data

*API Function Header File Description*

<span id="page-28-0"></span>**8.5 Scheduled functions**

<span id="page-28-4"></span>*Service Name* V2xGn\_MainFunction

*Syntax* void V2xGn\_MainFunction ( void )

<span id="page-28-1"></span>**8.5.1 V2xGn\_MainFunction**

*Service ID [hex]* 0x08

c*()*

*Available via* SchM\_V2xGn.h

<span id="page-28-2"></span>**8.6 Expected interfaces**

<span id="page-28-3"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

points on earth with the assumption that they are on

another entity to change the Pseudonym used by the V2X-Stack, e.g. due to a GeoNetworking

channel busy percentage for the specified channel

verify a message. An asynchronous V2xGn\_V2xM\_ DecapConfirmation call will be used to notify V2xGn

encrypt a message. An asynchronous V2xGn\_V2x M\_EncapConfirmation call will be used to notify V2x

channel busy percentage for the specified channel

4

V2xM\_CalcDistance V2xM.h Calculates the distance between two geographical

V2xM\_GetPositionAndTime V2xM.h Provides the instantaneous position information. V2xM\_GetRefTimePtr V2xM.h Provides a pointer to the time reference of the

V2xM\_TriggerPseudonymChange V2xM.h This function is called by the V2xFac, V2xGn or

V2xM\_V2xGn\_GetGlobalTxParams V2xM\_V2xGn.h This function is called by V2xGn to get the current

V2xM\_V2xGn\_ReqDecap V2xM\_V2xGn.h This function is called by the V2xGn to decrypt and

V2xM\_V2xGn\_ReqEncap V2xM\_V2xGn.h This function is called by the V2xGn to sign and/or

V2xM\_V2xGn\_SetGlobalRxParams V2xM\_V2xGn.h This function is called by V2xGn to set the current

This chapter defines all external interfaces which are required to fulfill an optional func-

30 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**[SWS\_V2xGn\_00077] Definition of optional interfaces in module V2xGn** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

elevation 0.

V2X-Stack.

address conflict.

of the result.

Gn of the result.

*API Function Header File Description*

c*()*

c*()*

<span id="page-29-0"></span>**8.6.2 Optional Interfaces**

tionality of the module.

«module» V2xM

V2xM\_V2xGn\_ReqDecap(V2x\_SecReturnType, uint32,

[Event: Decapsulation Confirmation for Transaction]

[Event: Decapsulation Confirmation for Transaction]

**Figure 9.1: GeoNetworking Packet Reception**

Note: Verification on demand is not anymore supported. The verification of each received packet is mandatory. The sequence flow chart will be corrected accordingly in

31 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xGn\_V2xM\_DecapConfirmation(uint32, V2x\_SecReportType, uint64, uint32, uint8, uint8\*)

V2x\_SecReportType\*\*, uint64\*\*, uint32\*\*, uint8\*\*, uint8\*\*)

V2xBtp\_RxIndication(const V2xBtp\_RxParamsType\*, uint16, const uint8\*)

uint16, const uint8\*, uint16\*\*, uint8\*\*,

The following sequence diagrams show the interactions between the V2xGn module

Please note that the sequence diagrams are an extension for illustrational purposes to ease understanding of the specification and to support the functional specification

Note that all parameters and return types are left out to make the diagrams easier to

«module» V2xGn

alt Verification

EthIf\_GetBufWRxParams(Std\_ReturnType, uint8, const WEth\_BufWRxParamIdType\*, uint32\*\*, uint8)

V2xGn\_RxIndication(uint8, Eth\_FrameType, boolean,

[Verification on demand turned off]

described in chapter [7](#page-13-0) and API specification described in chapter [8.](#page-19-0)

<span id="page-30-0"></span>**9 Sequence diagrams**

and its adjacent modules.

read and understand.

«module» EthIf

the next release.

<span id="page-30-1"></span>**9.1 V2xGn\_RxIndication**

const uint8\*, uint8\*, uint16)

AUTOSAR CP R23-11

«module» V2xBtp

«module» V2xM

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8,

EthIf\_SetBufWTxParams(Std\_ReturnType, uint8, Eth\_BufIdxType, const

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType,

WEth\_BufWTxParamIdType\*, const uint32\*, uint8)

V2xM\_V2xGn\_ReqEncap(V2x\_SecReturnType, uint16, V2x\_SecProfileType, uint16, const uint8\*, uint16\*\*, uint8\*\*)

V2xGn\_V2xM\_EncapConfirmation(uint16)

boolean, uint16, const uint8\*)

**Figure 9.2: GeoNetworking Packet Transmission**

32 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

«module» V2xGn

V2xBtp\_CopyTxData(Std\_ReturnType, uint8\*, uint16\*\*)

V2xGn\_Transmit(V2x\_GnTxResultType, const V2xGn\_TxParamsType\*, uint16)

:V2X\_GNTX\_E\_MAXSDUSIZEOVFL

:V2X\_GNTX\_E\_UNSPECIFIED

:V2X\_GNTX\_E\_ACCEPTED

<span id="page-31-0"></span>**9.2 V2xGn\_Transmit**

alt BufReqReturnType [BUFREQ\_E\_OVFL]

[BUFREQ\_OK]

«module» V2xBtp

[BUFREQ\_E\_BUSY || BUFREQ\_E\_UNSPECIFIED]

AUTOSAR CP R23-11

«module» EthIf

«module» V2xGn

<span id="page-32-0"></span>**9.3 V2xGn\_V2xM\_UpdatePseudonym**

V2xGn\_V2xM\_AbortPseudonymChange(Std\_ReturnType)

«module» V2xGn

**Figure 9.3: V2x Pseudonym Update**

GeoNetworking Protocol Handling()

**Figure 9.4: V2xGn Main Function**

33 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*\*)

V2xGn\_V2xM\_CommitPseudonymChange(Std\_ReturnType)

V2xGn\_V2xM\_PreparePseudonymChange(Std\_ReturnType, const V2x\_PseudonymType\*)

«module» V2xM

alt Preparation state

[all preperations returned successfully with E\_OK]

[at least on preperation return was E\_NOT\_OK]

<span id="page-32-1"></span>**9.4 V2xGn\_MainFunction**

V2xGn\_MainFunction()

«module» SchM

AUTOSAR CP R23-11

 

 

 

«module» V2xM

 

--

Update local GN Address()

Cleanup()

Checks / Cleanup()

<span id="page-33-0"></span>**10 Configuration specification**

<span id="page-33-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-19-0)

**SWS Item [ECUC\_V2xGn\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** V2xGn

**Post-Build Variant Support** false

V2xGn.

<span id="page-33-2"></span>**10.1.1 Variants**

*[\(SRS\\_BSW\\_00345\)](#page-12-10)*

<span id="page-33-3"></span>**10.1.2 V2xGn**

**Included Containers**

Chapter [10.1](#page-33-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-33-4"></span>**[SWS\_V2xGn\_00078]** dThe V2xGn module only supports VARIANT-PRE-COMPILE.c

**Description** Configuration of the V2xGn (Vehicle-2-X Geo Networking) module.

[V2xGnBeaconService](#page-40-1) 1 This container contains the GeoNetworking configuration

[V2xGnPacketForwarding](#page-41-1) 1 This container contains the GeoNetworking configuration

[V2xGnGeneral](#page-34-1) 1 This container specifies the general configuration parameters of

34 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

the V2xGn module.

<span id="page-33-5"></span>parameters related to the beacon service.

parameters related to packet forwarding.

Chapter [10.2](#page-47-0) specifies additionally published information of the module V2xGn.

V2xGnPacketForwarding: EcucParamConfContainerDef

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xGn: EcucModuleDef

+module

V2xGnBeaconService: EcucParamConfContainerDef

<span id="page-34-1"></span>**Figure 10.1: V2xGeoNetworking**

**Description** This container specifies the general configuration parameters of the V2xGn module.

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

**Link time** –

**Post-build time** –

**Description** Location table maintenance: Lifetime of an entry in the location table in [s]

5

35 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

• true: enabled (ON) • false: disabled (OFF)

+container

+container +container

upperMultiplicity = 1 lowerMultiplicity = 0

V2xGnGeneral: EcucParamConfContainerDef

**SWS Item [ECUC\_V2xGn\_00002]**

**SWS Item [ECUC\_V2xGn\_00006] Parameter Name** V2xGnDevErrorDetect **Parent Container** [V2xGnGeneral](#page-34-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_V2xGn\_00016] Parameter Name** V2xGnItsGnLifetimeLocTE

**Container Name** V2xGnGeneral **Parent Container** [V2xGn](#page-33-5)

<span id="page-34-0"></span>**10.1.3 V2xGnGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**Range** [0 .. 65535]

**Type** EcucFloatParamDef

**Multiplicity** 1

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

5

36 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

dependency: shall be a multiple of the V2xGnMainFunctionPeriod

**Default value** 20 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**Range** 0 .. 65535 **Default value** 88 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**Range** 0 .. 65535 **Default value** 1398 **Post-Build Variant Value** false

**Multiplicity** 1

**SWS Item [ECUC\_V2xGn\_00013] Parameter Name** V2xGnItsGnMaxSduSize

**Type** EcucIntegerParamDef

**Description** Maximum size of GN-SDU in [Byte].

**Value Configuration Class Pre-compile time** X All Variants

**SWS Item [ECUC\_V2xGn\_00014]**

**Type** EcucIntegerParamDef

**Parameter Name** V2xGnItsGnMaxGeoNetworkingHeaderSize

**Description** Maximum size of GeoNetworking header in [Byte].

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_V2xGn\_00009] Parameter Name** V2xGnItsGnLocalGnAddr

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** 64bit GeoNetworking Address.

**Value Configuration Class**

<span id="page-36-0"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: shall be a multiple of the V2xGnMainFunctionPeriod

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Distance related to the confidence interval for latitude and longitude [m]. Used to

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

37 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Description** GeoNetworking protocol version as defined in Annex H of [14]

determine the PAI.

**Description** Minimum update frequency of ego position vector (EPV) in [s].

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**Range** [0 .. 65535]

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00012] Parameter Name** V2xGnItsGnPaiInterval **Parent Container** [V2xGnGeneral](#page-34-1)

**Type** EcucIntegerParamDef

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** 80 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00008] Parameter Name** V2xGnItsGnProtocolVersion

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_V2xGn\_00011]**

**Parameter Name** V2xGnItsGnMinUpdateFrequencyEPV

GN packets that are not correctly verified and decrypted can be passed to the upper protocol

Received GN packets that are not correctly verified and decrypted are always dropped.

entity for further processing.

**SWS Item [ECUC\_V2xGn\_00017]**

**Type** EcucEnumerationParamDef

**Parent Container** [V2xGnGeneral](#page-34-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-34-1)

**SWS Item [ECUC\_V2xGn\_00018] Parameter Name** V2xGnMainFunctionPeriod

**Value Configuration Class**

**SWS Item [ECUC\_V2xGn\_00015] Parameter Name** V2xGnItsGnStationType

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Range**

**Parameter Name** V2xGnItsGnSnDecapResultHandling

**Description** Indicates the handling of the V2xM\_ReqDecap result code.

HANDLING

HANDLING

AUTOSAR.

V2XFAC\_ST\_ SPECIALVEHICLES

V2XGN\_NON\_STRICT\_SEC\_

**Link time** –

**Post-build time** –

**Description** Station Type used in GeoNetworking protocol, RoadSideUnit (15) not supported by

V2XFAC\_ST\_BUS – V2XFAC\_ST\_CYCLIST – V2XFAC\_ST\_HEAVYTRUCK – V2XFAC\_ST\_LIGHTTRUCK – V2XFAC\_ST\_MOPED – V2XFAC\_ST\_MOTORCYCLE – V2XFAC\_ST\_PASSENGERCAR – V2XFAC\_ST\_PEDESTRIAN –

V2XFAC\_ST\_TRAILER – V2XFAC\_ST\_TRAM –

V2XFAC\_ST\_UNKNOWN –

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function V2xGn\_MainFunction in seconds. V2xGn does not require this information but the BSW scheduler. 5

38 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

V2XGN\_STRICT\_SEC\_

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enable/disables the API for reading the version information of the V2xGn Module.

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Ethernet interface taken to transmit the

**Link time** –

**Post-build time** –

39 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2X-Packets to.

**Type** Symbolic name reference to EthIfController

• true: enabled (ON) • false: disabled (OFF)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.001 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xGnEthIfRef **Parent Container** [V2xGnGeneral](#page-34-1)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00005] Parameter Name** V2xGnVersionInfoApi **Parent Container** [V2xGnGeneral](#page-34-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_V2xGn\_00019]**

**Type** EcucFloatParamDef

V2xGnItsGnLocalGnAddr: EcucIntegerParamDef

max = 18446744073709551615

V2xGnItsGnStationType: EcucEnumerationParamDef

EcucIntegerParamDef min = 0 max = 100 defaultValue = 80

> min = 0 max = 65535 defaultValue = 88

+destination

+literal

+literal

V2xGnItsGnMaxGeoNetworkingHeaderSize: EcucIntegerParamDef

> V2XGN\_NON\_STRICT\_SEC\_HANDLING: EcucEnumerationLiteralDef

> > EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

V2XGN\_STRICT\_SEC\_HANDLING: EcucEnumerationLiteralDef

V2xGnDevErrorDetect: EcucBooleanParamDef defaultValue = false

min = 0

defaultValue = 1 V2xGnItsGnProtocolVersion:

+parameter

+parameter

+parameter

max = 65535 V2xGnItsGnPaiInterval:

+parameter

+parameter

V2xGnGeneral: EcucParamConfContainerDef

V2xGnVersionInfoApi: EcucBooleanParamDef defaultValue = false

EcucIntegerParamDef

V2xGnItsGnMinUpdateFrequencyEPV: EcucFloatParamDef

> V2xGnItsGnLifetimeLocTE: EcucFloatParamDef

V2xGnItsGnSnDecapResultHandling: EcucEnumerationParamDef

V2xGnMainFunctionPeriod: EcucFloatParamDef

V2xGnEthIfRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.2: V2XGn\_General**

40 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xGnItsGnMaxSduSize: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 1398

min = 0 max = 255 defaultValue = 1

min = 0

min = 0 max = 65535 defaultValue = 20

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF defaultValue = 0.001

<span id="page-40-0"></span>**10.1.4 V2xGnBeaconService**

**Parent Container** [V2xGn](#page-33-5)

**Multiplicity** 1

**Default value** 0.75 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00020]**

**Parent Container** [V2xGnBeaconService](#page-40-1)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Parameter Name** V2xGnItsGnBeaconServiceRetransmitTimer

**Description** Duration of Beacon service retransmit timer [s].

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_V2xGn\_00003] Container Name** V2xGnBeaconService

**SWS Item [ECUC\_V2xGn\_00021]**

**Parent Container** [V2xGnBeaconService](#page-40-1)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Parameter Name** V2xGnItsGnBeaconServiceMaxJitter

**Description** This container contains the GeoNetworking configuration parameters related to the

**Description** Maximum beacon jitter [s]. The Jitter is used for the beacon retransmission. The actual

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: shall be a multiple of the V2xGnMainFunctionPeriod.

issues among GeoAdhoc routers.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

41 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

jitter value is a random number between 0 and V2xGnItsGnBeaconServiceMaxJitter. The function introduces a random component for the timer to avoid synchronization

<span id="page-40-1"></span>beacon service.

EcucFloatParamDef

V2xGnItsGnBeaconServiceMaxJitter: EcucFloatParamDef

min = 0.001 max = INF defaultValue = 3

min = 0.001 max = INF defaultValue = 0.75

V2xGnBeaconService:

<span id="page-41-0"></span>**10.1.5 V2xGnPacketForwarding**

**Parent Container** [V2xGn](#page-33-5)

**Multiplicity** 1

**Default value** 1024000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** 0.001 **Post-Build Variant Value** false

**SWS Item [ECUC\_V2xGn\_00029] Parameter Name** V2xGnItsGnCbfMaxTime **Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucFloatParamDef

[s]

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

42 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_V2xGn\_00004] Container Name** V2xGnPacketForwarding

**SWS Item [ECUC\_V2xGn\_00032]**

**Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

<span id="page-41-1"></span>forwarding.

**Parameter Name** V2xGnItsGnBcForwardingPacketBufferSize

**Description** Size of BC forwarding packet buffer [Byte].

EcucParamConfContainerDef V2xGnItsGnBeaconServiceRetransmitTimer:

+parameter

+parameter

**Figure 10.3: V2xGn\_BeaconService**

**Description** This container contains the GeoNetworking configuration parameters related to packet

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Maximum duration a GeoNetworking packet shall be buffered in the CBF packet buffer

4

**Description** Minimum duration a GeoNetworking packet shall be buffered in the CBF packet buffer

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Default hop limit indicating the maximum number of hops a packet travels.

**Link time** –

**Post-build time** –

43 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.001 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** 256000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 10 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00022] Parameter Name** V2xGnItsGnDefaultHopLimit **Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_V2xGn\_00033]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** V2xGnItsGnCbfPacketBufferSize **Parent Container** [V2xGnPacketForwarding](#page-41-1) **Description** Size of CBF packet buffer [Byte]

**SWS Item [ECUC\_V2xGn\_00028] Parameter Name** V2xGnItsGnCbfMinTime **Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucFloatParamDef

[s]

**SWS Item [ECUC\_V2xGn\_00030]**

**Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535 **Default value** 1000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_V2xGn\_00024]**

**Parent Container** [V2xGnPacketForwarding](#page-41-1) **Description** Default packet lifetime [s].

**Type** EcucFloatParamDef

**Range** [0 .. 6300] **Default value** 60 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00035] Parameter Name** V2xGnItsGnDplLength **Parent Container** [V2xGnPacketForwarding](#page-41-1)

**SWS Item [ECUC\_V2xGn\_00034] Parameter Name** V2xGnItsGnDefaultTrafficClass **Parent Container** [V2xGnPacketForwarding](#page-41-1) **Description** Forwarding: Default traffic class

**Type** EcucIntegerParamDef

**Parameter Name** V2xGnItsGnDefaultPacketLifetime

**Parameter Name** V2xGnItsGnDefaultMaxCommunicationRange

**Description** Default theoretical maximum communication range [m]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Length of Duplicate Packet List (DPL) per source (clause A.2 of [18])

5

44 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Forwarding of GBC/GAC packet if GeoAdhoc router is located outside the destination

**Pre-compile time** X All Variants

<span id="page-44-0"></span>geographical area size exceeds the maximum value, the GeoNetworking packet shall

**Link time** –

**Post-build time** –

**Description** Maximum size of the geographical area for a GBC and GAC packet [km2]. If the

**Link time** –

**Post-build time** –

5

45 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

not be sent (source) and not be forwarded (forwarder).

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** 8 **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** 80 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00025]**

**Parameter Name** V2xGnItsGnMaxPacketDataRate **Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xGn\_00031]**

**Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_V2xGn\_00027] Parameter Name** V2xGnItsGnMaxGeoAreaSize **Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** V2xGnItsGnGeoAreaLineForwardingUsed

GeoArea.

• true: enabled (ON) • false: disabled (OFF)

**Type** EcucIntegerParamDef

4 **Description** Maximum packet data rate for a GeoAdhoc router [Byte/s]. If the mean (EMA) packet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

router (source or sender) are not forwarded.

**Link time** –

**Post-build time** –

**Description** Weight factor for the Exponential Moving Average of the packet data rate PDR in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

46 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Multiplicity** 1

**Value Configuration Class**

**Default value** 100000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 1] **Default value** 0.9 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_V2xGn\_00023] Parameter Name** V2xGnItsGnMaxPacketLifetime **Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucFloatParamDef

**Range** [0 .. 6300] **Default value** 600 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Upper limit of the maximum lifetime [s]

**SWS Item [ECUC\_V2xGn\_00026]**

**Parent Container** [V2xGnPacketForwarding](#page-41-1)

**Type** EcucFloatParamDef

**Parameter Name** V2xGnItsGnMaxPacketDataRateEmaBeta

percent.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

data rate a of a GeoAdhoc router exceeds the value, packets from this GeoAdhoc

min = 0

+parameter

+parameter

min = 0 max = 65535 defaultValue = 8 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 defaultValue = 0

+parameter

defaultValue = 256000

V2xGnItsGnDefaultHopLimit: EcucIntegerParamDef

V2xGnItsGnMaxPacketLifetime: EcucFloatParamDef

V2xGnItsGnDefaultPacketLifetime: EcucFloatParamDef

V2xGnItsGnMaxPacketDataRate: EcucIntegerParamDef

V2xGnItsGnMaxPacketDataRateEmaBeta: EcucFloatParamDef

> V2xGnItsGnMaxGeoAreaSize: EcucIntegerParamDef

V2xGnItsGnCbfMinTime: EcucFloatParamDef

V2xGnItsGnCbfMaxTime: EcucFloatParamDef

V2xGnItsGnDefaultMaxCommunicationRange: EcucIntegerParamDef

V2xGnItsGnGeoAreaLineForwardingUsed: EcucBooleanParamDef

V2xGnItsGnBcForwardingPacketBufferSize: EcucIntegerParamDef

**Figure 10.4: V2xGn\_PacketForwarding**

47 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

min = 0 max = 255 defaultValue = 10

min = 0 max = 6300 defaultValue = 600

min = 0 max = 6300 defaultValue = 60

min = 0 max = 4294967295 defaultValue = 100000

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

+parameter

defaultValue = 0.9 max = 1 min = 0

defaultValue = 80

min = 0 max = INF defaultValue = 0.001

min = 0 max = INF defaultValue = 0.001

min = 0 max = 65535 defaultValue = 1000

min = 0

defaultValue = false

defaultValue = 1024000

V2xGnPacketForwarding: EcucParamConfContainerDef AUTOSAR CP R23-11

V2xGnItsGnCbfPacketBufferSize: EcucIntegerParamDef

V2xGnItsGnDplLength: EcucIntegerParamDef

V2xGnItsGnDefaultTrafficClass: EcucIntegerParamDef

For details refer to the chapter 10.3 "Published Information" in the General Specification

48 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-47-0"></span>**10.2 Published Information**

on Basic Software modules [\[11\]](#page-8-12).

<span id="page-48-0"></span>**A Not applicable requirements**

*[V2X\\_00391,](#page-12-4) SRS\_V2X\_00232, SRS\_V2X\_00245)*

*00741, SRS\_V2X\_00301)*

*V2X\_00511)*

**[SWS\_V2xGn\_NA\_00001]** dThis requirement references all not applicable access layer requirementsc*(SRS\_V2X\_00451, SRS\_V2X\_00322, SRS\_V2X\_00242, [SRS\\_-](#page-12-4)*

**[SWS\_V2xGn\_NA\_00002]** dThis requirement references all not applicable facility layer requirementsc*(SRS\_V2X\_00711, SRS\_V2X\_00291, SRS\_V2X\_00318, SRS\_V2X\_-*

**[SWS\_V2xGn\_NA\_00003]** dThis requirement references all not applicable security requirementsc*(SRS\_V2X\_00405, SRS\_V2X\_00413, SRS\_V2X\_00163, SRS\_V2X\_- 00412, SRS\_V2X\_00407, SRS\_V2X\_00406, SRS\_V2X\_00184, SRS\_V2X\_00174)*

**[SWS\_V2xGn\_NA\_00004]** dThis requirement references all not applicable other requirements from SRS V2Xc*(SRS\_V2X\_00190, SRS\_V2X\_00193, SRS\_V2X\_00207, SRS\_V2X\_00214, SRS\_V2X\_00693, SRS\_V2X\_00189, SRS\_V2X\_00323, SRS\_-*

49 of 49 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking