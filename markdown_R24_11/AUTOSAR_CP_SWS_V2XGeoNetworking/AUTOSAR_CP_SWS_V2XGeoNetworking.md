• Adaptation to new lower interface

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

through L-SDU router

transaction ID

prototype

published

• Editorial Changes

• Editorial Changes

5

1 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Document Title** Specification of Vehicle-2-X Geo Networking

**Document Change History**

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

**Document Identification No** 793

• Editorial Changes

• Initial Release

4

2 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-26-0) 27

4 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[8.1 Imported types](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[7.1 General Functionality](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 GeoNetworking Packet Structure and Format](#page-16-0) . . . . . . . . . . . . . . . 17 [7.3 GeoNetworking Protocol Operations](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [7.3.1 Network Management](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.2 Security Mechanisms](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 Message Forwarding](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 Message Transmission](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6 Message Reception](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.7 State handling of PDUs](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8 Error Classification](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.8.1 Development Errors](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.8.2 Runtime Errors](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.8.3 Production Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.8.4 Extended Production Errors](#page-25-2) . . . . . . . . . . . . . . . . . . . . 26

[5.1 AUTOSAR DET \(Default Error Tracer\)](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [5.2 AUTOSAR EcuM \(Ecu State Manager\)](#page-12-2) . . . . . . . . . . . . . . . . . . . 13 [5.3 AUTOSAR Ethernet Interface \(EthIf\)](#page-12-3) . . . . . . . . . . . . . . . . . . . . 13 [5.4 AUTOSAR Linklayer Sdu Routing Module \(LSduR\)](#page-12-4) . . . . . . . . . . . . 13 [5.5 AUTOSAR Vehicle-2-X Basic Transport Protocol \(V2xBtp\)](#page-12-5) . . . . . . . . 13 [5.6 AUTOSAR Vehicle-2-X Management \(V2xM\)](#page-12-6) . . . . . . . . . . . . . . . 13 [5.7 File structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.7.1 Code file structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Authorisation Tickets and Pseudonyms](#page-11-3) . . . . . . . . . . . . . . . . . . . 12

[1.1 Architectural overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Functional overview](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[8.2 Type definitions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.1 V2xGn\\_TxParamsType](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [8.3 Function definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 V2xGn\\_Init](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.2 V2xGn\\_GetVersionInfo](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.3 V2xGn\\_V2xM\\_PreparePseudonymChange](#page-29-0) . . . . . . . . . . . 30 [8.3.4 V2xGn\\_V2xM\\_CommitPseudonymChange](#page-30-0) . . . . . . . . . . . 31 [8.3.5 V2xGn\\_V2xM\\_AbortPseudonymChange](#page-31-0) . . . . . . . . . . . . 32 [8.3.6 V2xGn\\_Transmit](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4 Callback notifications](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.1 V2xGn\\_V2xM\\_EncapConfirmation](#page-33-1) . . . . . . . . . . . . . . . . 34 [8.4.2 V2xGn\\_V2xM\\_DecapConfirmation](#page-34-0) . . . . . . . . . . . . . . . . 35 [8.4.3 V2xGn\\_RxIndication](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4.4 V2xGn\\_TxConfirmation](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [8.5 Scheduled functions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5.1 V2xGn\\_MainFunction](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6 Expected interfaces](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6.1 Mandatory Interfaces](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6.2 Optional Interfaces](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39

[9 Sequence diagrams](#page-40-0) 41

[10 Configuration specification](#page-43-0) 44

[A Not applicable requirements](#page-65-0) 66

[B History of Specification Items](#page-66-0) 67

5 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[R24-11.](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [B.1.1 Added Specification Items in R24-11](#page-66-2) . . . . . . . . . . . . . . . 67 [B.1.2 Changed Specification Items in R24-11](#page-67-0) . . . . . . . . . . . . . 68 [B.1.3 Deleted Specification Items in R24-11](#page-67-1) . . . . . . . . . . . . . . 68 [B.2 Constraint Item History of this document compared to AUTOSAR R24-11.6](#page-68-0)9

[B.1 Specification Item History of this document compared to AUTOSAR](#page-66-1)

[10.1 Containers and configuration parameters](#page-43-1) . . . . . . . . . . . . . . . . . . 44 [10.1.1 Variants](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.1.2 V2xGn](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.1.3 V2xGnGeneral](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.1.4 V2xGnBeaconService](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.5 V2xGnPacketForwarding](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [10.1.6 V2xGnConfig](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [10.1.7 V2xGnRxPdu](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.1.8 V2xGnTxPdu](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.2 Published Information](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[9.1 V2xGn\\_RxIndication](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.2 V2xGn\\_Transmit](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.3 V2xGn\\_V2xM\\_UpdatePseudonym](#page-41-1) . . . . . . . . . . . . . . . . . . . . . 42 [9.4 V2xGn\\_MainFunction](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[B.2.1 Added Constraints in R24-11](#page-68-1) . . . . . . . . . . . . . . . . . . . 69 [B.2.2 Changed Constraints in R24-11](#page-68-2) . . . . . . . . . . . . . . . . . 69 [B.2.3 Deleted Constraints in R24-11](#page-68-3) . . . . . . . . . . . . . . . . . . 69

[R23-11.](#page-68-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [B.3.1 Added Specification Items in R23-11](#page-68-5) . . . . . . . . . . . . . . . 69 [B.3.2 Changed Specification Items in R23-11](#page-71-0) . . . . . . . . . . . . . 72 [B.3.3 Deleted Specification Items in R23-11](#page-71-1) . . . . . . . . . . . . . . 72

[R22-11.](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [B.4.1 Added Specification Items in R22-11](#page-71-3) . . . . . . . . . . . . . . . 72 [B.4.2 Changed Specification Items in R22-11](#page-73-0) . . . . . . . . . . . . . 74 [B.4.3 Deleted Specification Items in R22-11](#page-74-0) . . . . . . . . . . . . . . 75 [B.5 Constraint Item History of this document compared to AUTOSAR R22-11.7](#page-74-1)5 [B.5.1 Added Constraints in R22-11](#page-74-2) . . . . . . . . . . . . . . . . . . . 75 [B.5.2 Changed Constraints in R22-11](#page-74-3) . . . . . . . . . . . . . . . . . 75 [B.5.3 Deleted Constraints in R22-11](#page-74-4) . . . . . . . . . . . . . . . . . . 75

[B.3 Specification Item History of this document compared to AUTOSAR](#page-68-4)

[B.4 Specification Item History of this document compared to AUTOSAR](#page-71-2)

6 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-6-0"></span>**1 Introduction and functional overview**

Basic Software module Vehicle-2-X GeoNetworking (V2xGn).

that the reader is familiar with this specification.

explained in section [1.2](#page-7-0) and chapter [7](#page-15-0) of this document.

<span id="page-6-1"></span>**1.1 Architectural overview**

architecture is shown in the figure below.

This specification specifies the functionality, API and the configuration of the AUTOSAR

V2xGn together with Vehicle-2-X Facilities (V2xFac) [\[1\]](#page-9-2), Vehicle-2-X Basic Transport (V2xBtp) [\[2\]](#page-9-3), Vehicle-2-X Management (V2xM) [\[3\]](#page-9-4) , Vehicle-2-X Data Manager [\[4\]](#page-9-5) and AUTOSAR BSW modules Ethernet Interface (EthIf) [\[5\]](#page-9-6), Linklayer Sdu Routing Module (LSduR) [\[6\]](#page-9-7), Wireless Ethernet Driver (WEth) [\[7\]](#page-9-8) and Wireless Ethernet Transceiver

The base for this document is the GeoNetworking specification [\[9\]](#page-9-10) [\[10\]](#page-9-11). It is assumed

V2xGn provides services to and is dependent on the upper V2xBtp module and uses the services of and gets services from the lower EthIf module to realize its functions

Positioning of the V2xGn module within the AUTOSAR BSW and the Layered Software

**Figure 1.1: AUTOSAR BSW software architecture - V2xGn module scope**

7 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

Driver (WEthTrcv) [\[8\]](#page-9-9) forms the V2X stack within the AUTOSAR architecture.

The internal functionality of the V2xGn module should comply to the medium independent specification of the GeoNetworking protocol [\[9\]](#page-9-10) and the medium dependent specification of the GeoNetworking protocol [\[10\]](#page-9-11), relying on ETSI ITS-G5 technology as medium. The module provides services to the upper V2xBtp module specified in [\[2\]](#page-9-3) and in order to provide its packet transport services, it relies on the lower EthIf module

GeoNetworking protocol is a set of network layer functionalities that enables ad hoc communication without infrastructure support using geographical positions of the communicating entities. It supports communication among individual Intelligent Transport System (ITS) station and distribution of packets in geographical areas. As GeoNetworking can be executed over different ITS technologies such as ITS-G5 and infrared, GeoNetworking specification consists of a standard for media-independent functionality [\[9\]](#page-9-10) which specifies all functions that are common to all ITS access technologies and one or more media-dependent specifications [\[10\]](#page-9-11) which includes extensions for a

8 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[\[5\]](#page-9-6). Vehicle-2-X specific data is also exchanged with the V2xM module.

<span id="page-7-0"></span>**1.2 Functional overview**

specific ITS technology.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

TC Traffic Class

BTP Basic Transport Protocol CBF Contention-Based Forwarding

GN-SDU GeoNetworking Service Data Unit ITS Intelligent Transport System MAC Medium Access Control SHB Single Hop Broadcast

TSB Topologically Scoped Broadcast

DET Default Error Tracer GAC GeoAnycast GBC GeoBroadcast GN GeoNetworking

The glossary below includes acronyms and abbreviations relevant to the

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

9 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xGeoNetworking module that are not included in the AUTOSAR glossary [\[11\]](#page-9-12).

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-2"></span>[1] Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-9-3"></span>[2] Specification of Vehicle-2-X Basic Transport AUTOSAR\_CP\_SWS\_V2XBasicTransport

<span id="page-9-4"></span>[3] Specification of Vehicle-2-X Management AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-9-5"></span>[4] Specification of Vehicle-2-X Data Manager AUTOSAR\_CP\_SWS\_V2XDataManager

AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-9-8"></span>[7] Specification of Wireless Ethernet Driver

<span id="page-9-7"></span>[6] Specification of Linklayer Sdu Routing Module

AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-9-9"></span>[8] Specification of Wireless Ethernet Transceiver Driver

AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

munications; Sub-part 1: Media-Independent Functionality

<span id="page-9-10"></span>[9] EN 302 636-4-1 V1.3.1: Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

<span id="page-9-11"></span>[10] TS 102 636-4-2 V1.1.1: Intelligent Transport Systems (ITS); GeoNetworking; Part 4: Geographical addressing and forwarding for point-to-point and point-tomultipoint communications; Sub-part 2: Media-dependent functionalities for ITS-

<span id="page-9-14"></span>[13] IEEE Part 11: Wireless LAN Medium Access Control (MAC) and Physical Layer (PHY) Specification. Amendment 6: Wireless Access in Vehicular Environments

10 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-9-16"></span><span id="page-9-15"></span>[14] Car 2 Car Communication Consortium; Basic System Profile release 1.3

<span id="page-9-6"></span>[5] Specification of Ethernet Interface

AUTOSAR\_FO\_TR\_Glossary

(IEEE STD 802.11p-2010).

[15] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-9-13"></span>[12] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

G5

<span id="page-9-12"></span>[11] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-1"></span>[16] Specification of ECU State Manager

AUTOSAR\_CP\_RS\_BSWGeneral

band

also valid for V2xGn.

<span id="page-10-5"></span>[20] List of EtherTypes by IEEE

<span id="page-10-0"></span>**3.2 Related specification**

quired specification for V2xGn.

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-10-3"></span>[18] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-10-2"></span>[17] General Requirements on Basic Software Modules

<http://standards.ieee.org/develop/regauth/ethertype/eth.txt>

<span id="page-10-4"></span>[19] TS 102 724 V1.1.1: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz frequency

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-9-13), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-11-3"></span>**4.3 Authorisation Tickets and Pseudonyms**

• The GeoNetworking protocol and therefore the V2xGn module requires a broad-

• Wireless Communication supports IEEE 802.11p only [\[13\]](#page-9-14). Other 802.11 standards (e.g. for infrastructure networks and integration with TCP/IP) can be ex-

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by

the Basic System Standards Profile from Car-2-Car-Consortium [\[14\]](#page-9-15).

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

12 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

cast capable access layer in order to provide transmit services.

tended in future releases of the AUTOSAR standard.

<span id="page-11-1"></span>**4.1 Limitations**

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 AUTOSAR DET (Default Error Tracer)**

<span id="page-12-2"></span>**5.2 AUTOSAR EcuM (Ecu State Manager)**

<span id="page-12-3"></span>**5.3 AUTOSAR Ethernet Interface (EthIf)**

The EcuM [\[16\]](#page-10-1) is responsible for the initialization of V2xGn.

modules use.

the data flow.

This section describes the relations of the V2xGn module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xGn module and the V2xGn services that these

In development mode, the V2xGn module reports errors through DET [\[15\]](#page-9-16).

The Ethernet Interface is the lower layer module of the V2xGn module.

<span id="page-12-4"></span>**5.4 AUTOSAR Linklayer Sdu Routing Module (LSduR)**

The V2xBtp is the upper layer module of the V2xGn module.

<span id="page-12-6"></span>**5.6 AUTOSAR Vehicle-2-X Management (V2xM)**

are configured by the V2xM and are used by V2xGn.

The Linklayer Sdu Routing Module is the lower layer module of the V2xGn module for

V2xM is used for interchange of Data with other V2X-Modules. Security mechanisms

13 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-12-5"></span>**5.5 AUTOSAR Vehicle-2-X Basic Transport Protocol (V2xBtp)**

For details refer to the chapter 5.1.6 "Code file structure" in "General Specification of

14 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-13-0"></span>**5.7 File structure**

<span id="page-13-1"></span>**5.7.1 Code file structure**

Basic Software Modules" [\[12\]](#page-9-13).

[\[SWS\\_V2xGn\\_00269\]](#page-17-1) [\[SWS\\_V2xGn\\_20169\]](#page-18-2) [\[SWS\\_V2xGn\\_20181\]](#page-23-1) [\[SWS\\_V2xGn\\_20260\]](#page-19-0) [\[SWS\\_V2xGn\\_20262\]](#page-19-1) [\[SWS\\_V2xGn\\_20263\]](#page-19-2) [\[SWS\\_V2xGn\\_20264\]](#page-19-3) [\[SWS\\_V2xGn\\_20265\]](#page-20-0) [\[SWS\\_V2xGn\\_20266\]](#page-18-3) [\[SWS\\_V2xGn\\_20267\]](#page-18-4) [\[SWS\\_V2xGn\\_20268\]](#page-23-2) [\[SWS\\_V2xGn\\_20270\]](#page-20-1)

[\[SWS\\_V2xGn\\_00026\]](#page-17-2) [\[SWS\\_V2xGn\\_20251\]](#page-15-2)

[\[SWS\\_V2xGn\\_00012\]](#page-15-3) [\[SWS\\_V2xGn\\_20251\]](#page-15-2)

[\[SWS\\_V2xGn\\_00028\]](#page-17-3) [\[SWS\\_V2xGn\\_00091\]](#page-29-1) [\[SWS\\_V2xGn\\_00112\]](#page-30-1) [\[SWS\\_V2xGn\\_00115\]](#page-31-1)

[\[SWS\\_V2xGn\\_20250\]](#page-15-5) [\[SWS\\_V2xGn\\_20251\]](#page-15-2) [\[SWS\\_V2xGn\\_20252\]](#page-15-6) [\[SWS\\_V2xGn\\_20255\]](#page-15-7) [\[SWS\\_V2xGn\\_20258\]](#page-16-4) [\[SWS\\_V2xGn\\_20414\]](#page-15-4)

[\[SWS\\_V2xGn\\_00136\]](#page-19-4) [\[SWS\\_V2xGn\\_00137\]](#page-20-3) [\[SWS\\_V2xGn\\_00138\]](#page-21-0) [\[SWS\\_V2xGn\\_00139\]](#page-21-1) [\[SWS\\_V2xGn\\_00140\]](#page-22-1) [\[SWS\\_V2xGn\\_00141\]](#page-22-2) [\[SWS\\_V2xGn\\_00143\]](#page-23-3) [\[SWS\\_V2xGn\\_00144\]](#page-24-2) [\[SWS\\_V2xGn\\_00145\]](#page-24-3) [\[SWS\\_V2xGn\\_00146\]](#page-24-4) [\[SWS\\_V2xGn\\_00147\]](#page-25-3) [\[SWS\\_V2xGn\\_00148\]](#page-33-2) [\[SWS\\_V2xGn\\_00149\]](#page-36-1) [\[SWS\\_V2xGn\\_00150\]](#page-37-4)

[\[SWS\\_V2xGn\\_00078\]](#page-43-4)

[\[SWS\\_V2xGn\\_20401\]](#page-20-2)

[\[SWS\\_V2xGn\\_00026\]](#page-17-2)

[\[SWS\\_V2xGn\\_20259\]](#page-16-3)

[\[SWS\\_V2xGn\\_20266\]](#page-18-3)

[\[SWS\\_V2xGn\\_20414\]](#page-15-4)

[\[SWS\\_V2xGn\\_20416\]](#page-16-5)

The following tables reference the requirements specified in [\[17\]](#page-10-2) and [\[18\]](#page-10-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-compile configuration

system shall follow additional guidance given by C2C-CC

security for communication to

life time of all DENM packets

circular, rectangular and ellipsoidal

shall support addressing based on

support PDU based communication

**Table 6.1: Requirements Tracing**

15 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

security envelope on its Network layer

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-11"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-14-6"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

requirements

<span id="page-14-3"></span>**[SRS\_V2X\_00160]** The V2X system shall use end-to-end

<span id="page-14-1"></span>**[SRS\_V2X\_00161]** The V2X system shall employ the

<span id="page-14-7"></span>**[SRS\_V2X\_00164]** The V2X system shall only forward

<span id="page-14-5"></span>**[SRS\_V2X\_00259]** The V2X system shall manage the

<span id="page-14-4"></span>**[SRS\_V2X\_00391]** The V2X system's access layer shall

<span id="page-14-2"></span>**[SRS\_V2X\_00531]** The V2X system's Networking Layer

<span id="page-14-10"></span>**[SRS\_V2X\_26011]** The V2X Geo Networking shall

<span id="page-14-8"></span>**[SRS\_V2X\_00176]** The V2X system shall change

<span id="page-14-9"></span>**[SRS\_V2X\_00279]** The V2X system shall support

external entities

verified messages

geographical areas

be ITS-G5 compliant

geographic coordinates

pseudonyms

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-1"></span>**7.1 General Functionality**

*Upstream requirements:* [SRS\\_V2X\\_00161](#page-14-1)

ing related requirements specified in [\[14\]](#page-9-15).c

*Upstream requirements:* [SRS\\_V2X\\_00531](#page-14-2)

rity is constantly set to ENABLED.c

*Upstream requirements:* [SRS\\_V2X\\_00531](#page-14-2)

*Upstream requirements:* [SRS\\_V2X\\_00531](#page-14-2)

tion option [V2xGnItsGnMaxGeoAreaSize](#page-58-0).c

*Upstream requirements:* [SRS\\_V2X\\_00531,](#page-14-2) [SRS\\_V2X\\_00391](#page-14-4)

information via V2xM\_GetRefTimePtr() within the [V2xGn\\_Init\(\)](#page-28-3).c

[\[10\]](#page-9-11), and [\[14\]](#page-9-15) unless specified otherwise in this document.c

in the current document shall be set as specified in Annex H of [\[9\]](#page-9-10).c

*Upstream requirements:* [SRS\\_V2X\\_00531,](#page-14-2) [SRS\\_V2X\\_00160,](#page-14-3) [SRS\\_V2X\\_00161](#page-14-1)

dThe V2xGn Module shall implement the GeoNetworking Protocol as defined in [\[9\]](#page-9-10),

<span id="page-15-8"></span>**[SWS\_V2xGn\_00013]** dThe GeoNetworking Protocol shall support the GeoNetwork-

dAll default constants and parameters of the V2xGn module not defined or overwritten

dThe V2xGn module shall be implemented assuming the ETSI parameter itsGnSecu-

dThe V2xGn module shall only support anonymous address configuration mode.c

dThe V2xGn module shall support geo-areas areas of up to 80 km2. In consequence, the itsGnMaxGeoAreaSize shall have a value of 80. It is configurable by the configura-

dThe V2xGn module shall be implemented with respect to the ETSI parameter itsG-

<span id="page-15-9"></span>**[SWS\_V2xGn\_00130]** dThe V2xGn module shall get the pointer to the current time

16 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-15-3"></span>**[SWS\_V2xGn\_00012]**

<span id="page-15-5"></span>**[SWS\_V2xGn\_20250]**

<span id="page-15-2"></span>**[SWS\_V2xGn\_20251]**

<span id="page-15-6"></span>**[SWS\_V2xGn\_20252]**

<span id="page-15-7"></span>**[SWS\_V2xGn\_20255]**

<span id="page-15-4"></span>**[SWS\_V2xGn\_20414]**

nIfType constantly set to ITS-G5.c

<span id="page-16-5"></span>**[SWS\_V2xGn\_20416]**

Beacon packet header.c

<span id="page-16-4"></span>**[SWS\_V2xGn\_20258]**

field shall be set to 1.c

<span id="page-16-3"></span>**[SWS\_V2xGn\_20259]**

*Upstream requirements:* [SRS\\_V2X\\_00531](#page-14-2)

*Upstream requirements:* [SRS\\_V2X\\_00259](#page-14-5)

<span id="page-16-2"></span>**7.3.1 Network Management**

<span id="page-16-1"></span>**7.3 GeoNetworking Protocol Operations**

[MainFunction\(\)](#page-37-5) shall be used for the cyclic update.c

applicable.c

*Upstream requirements:* [SRS\\_V2X\\_00531](#page-14-2)

dPacket repetition shall not be performed by V2xGn module and the corresponding

The parameter 'Maximum repetition time' of the service primitive GN-DATA.request is not applicable. Also, the GN protocol constant itsGnMinPacketRepetitionInterval is not

<span id="page-16-6"></span>**[SWS\_V2xGn\_00020]** dThe GeoNetworking protocol shall only support the packet header types Single Hop Broadcast packet header, GeoBroadcast packet headers and

dThe V2xGn module shall set the LifeTime field of all SHB packets to 1 second. Consequently, the multiplier bit of the LT field shall be set to 1 and the base bit of the LT

dThe V2xGn module shall set the LifeTime field of all GBC packets to the value of the [maxPacketLifetime](#page-27-2) from the transmit parameters [TxParams](#page-32-1).The value of the LifeTime field shall not exceed the itsGnMaxPacketLifetime, specified in [\[9\]](#page-9-10), Annex H.c

<span id="page-16-7"></span>**[SWS\_V2xGn\_00022]** dThe V2xGn module shall update the local position and time information. The minimum update frequency is configured by the configuration parameter [V2xGnItsGnMinUpdateFrequencyEPV](#page-47-0). The scheduled function [V2xGn\\_-](#page-37-5)

17 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

steps in the packet handling procedures in [\[9\]](#page-9-10) clause 10.3 shall not be executed.

<span id="page-16-0"></span>**7.2 GeoNetworking Packet Structure and Format**

<span id="page-17-4"></span>**[SWS\_V2xGn\_00023]** dThe V2xGn module shall support GeoNetworking beaconing. The scheduled function [V2xGn\\_MainFunction\(\)](#page-37-5) shall be used for the cyclic bea-

dThe V2xGn module shall only send beacons if ego position is accurate enough to set

<span id="page-17-5"></span>**[SWS\_V2xGn\_00081]** dThe V2xGn module shall support Location Table Maintainance. The scheduled function [V2xGn\\_MainFunction\(\)](#page-37-5) shall be used for the

<span id="page-17-6"></span>**[SWS\_V2xGn\_00129]** dThe V2xGn module shall get the current position and time

dThe V2xGn module shall use security services provided by V2xM

dThe V2xGn shall suspend transmission of messages and clear transmit buffers when

Note: The V2xM will notify the V2xGn about pseudonym changes via [V2xGn\\_V2xM\\_-](#page-29-2) [PreparePseudonymChange\(\)](#page-29-2), [V2xGn\\_V2xM\\_CommitPseudonymChange\(\)](#page-30-2) and

18 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

information via V2xM\_GetPositionAndTime() within the MainFunction.c

*Upstream requirements:* [SRS\\_V2X\\_00160,](#page-14-3) [SRS\\_V2X\\_00164](#page-14-7)

V2xM\_V2xGn\_ReqEncap() and V2xM\_V2xGn\_ReqDecap().c

coning.c

<span id="page-17-1"></span>**[SWS\_V2xGn\_00269]**

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

the Position Accuracy Indicator (PAI) to 1.c

cyclic maintainance of the Location Table.c

<span id="page-17-0"></span>**7.3.2 Security Mechanisms**

<span id="page-17-2"></span>**[SWS\_V2xGn\_00026]**

<span id="page-17-3"></span>**[SWS\_V2xGn\_00028]**

*Upstream requirements:* [SRS\\_V2X\\_00176](#page-14-8)

a pseudonym changes is in preparation.c

[V2xGn\\_V2xM\\_AbortPseudonymChange\(\)](#page-31-2).

<span id="page-18-0"></span>**7.4 Message Forwarding**

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

<span id="page-18-1"></span>**7.5 Message Transmission**

during the [V2xGn\\_Transmit\(\)](#page-32-2) context.c

[\(\)](#page-32-2) to enable transmit requests from the V2xBtp Module.c

*Upstream requirements:* [SRS\\_V2X\\_00010,](#page-14-6) [SRS\\_V2X\\_00279](#page-14-9)

dThe V2xGn module shall only support Area forwarding algorithms specified in [\[9\]](#page-9-10)

dWhen forwarding packets, the V2xGn module shall use the DCC profile DP3 as de-

dThe V2xGn module shall check the distance from the sender position - in the security envelope, if available - and forward only messages with a distance from the sender of

<span id="page-18-6"></span>**[SWS\_V2xGn\_00034]** dThe V2xGn module shall provide the API [V2xGn\\_Transmit](#page-32-2)

dThe V2xGn module shall use EthIf\_ProvideTxBuffer() to aquire a buffer within the Wireless Ethernet Driver for a V2X Packet to be transmitted. This has to be done

<span id="page-18-7"></span>**[SWS\_V2xGn\_00083]** dThe V2xGn module shall provide transmission parameters to the Wireless Ethernet Driver for a V2X Packet to be transmitted via an API call to EthIf\_SetBufWTxParams(). This has to be done during the [V2xGn\\_Transmit\(\)](#page-32-2) con-

19 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-18-3"></span>**[SWS\_V2xGn\_20266]**

<span id="page-18-4"></span>**[SWS\_V2xGn\_20267]**

<span id="page-18-2"></span>**[SWS\_V2xGn\_20169]**

equal or less than 6 km.c

<span id="page-18-5"></span>**[SWS\_V2xGn\_00082]** *Status:* OBSOLETE

text.c

Annex E.3.c

fined in [\[19\]](#page-10-4).c

dThe V2xGn module shall transmits packets using the EthIf\_Transmit() API provided by the EthIf Module. This has to be done during the [V2xGn\\_Transmit\(\)](#page-32-2) context.c

<span id="page-19-4"></span>**[SWS\_V2xGn\_00136] Usage of LSduR\_V2xGnTransmit() in context of [V2xGn\\_-](#page-32-2)**

dThe V2xGn module shall transmit packets using the LSduR\_V2xGnTransmit() API provided by the LSduR Module. This has to be done during the [V2xGn\\_Transmit\(\)](#page-32-2)

<span id="page-19-6"></span>**[SWS\_V2xGn\_00135]** dThe V2xGn module shall create a unique EncapReqId for each packet to be transmitted. This EncapReqId is used to track the result of each encapsulation request during which the packet to be transmitted is signed to authenticate the

dThe V2xGn module shall buffer GBC packets when no neighbours are available (store-carry-forward) if the SCF bit of the TC (Traffic Class) field of GBC packets is

dThe V2xGn module is not required to offload packets to another channel. Consequently, the channel offload bit of the TC (Traffic Class) field in the BTP frames to be

dThe V2xGn module shall only use the DCC profiles specified in [SWS\_WEth\_20235]. Consequently, the DCC Profile ID bits of the TC (Traffic Class) field shall only use the

20 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

*Replaces:* [SWS\\_V2xGn\\_00082,](#page-18-5) [SWS\\_V2xGn\\_00035](#page-19-5)

<span id="page-19-5"></span>**[SWS\_V2xGn\_00035]** *Status:* OBSOLETE

**[Transmit\(\)](#page-32-2)**

context.c

set to 1.c

*Use instead:* [SWS\\_V2xGn\\_00136](#page-19-4)

*Status:* DRAFT

transmitting ITS station.c

<span id="page-19-0"></span>**[SWS\_V2xGn\_20260]**

<span id="page-19-1"></span>**[SWS\_V2xGn\_20262]**

<span id="page-19-2"></span>**[SWS\_V2xGn\_20263]**

<span id="page-19-3"></span>**[SWS\_V2xGn\_20264]**

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

DPID values defined in [SWS\_WEth\_20235].c

sent should be set to 0. Value 1 will be ignored anyway.c

dThe V2xGn shall set the itsGnIsMobile bit of the Flags field to 1.c

<span id="page-20-0"></span>**[SWS\_V2xGn\_20265]**

<span id="page-20-1"></span>**[SWS\_V2xGn\_20270]**

<span id="page-20-2"></span>**[SWS\_V2xGn\_20401]**

c

transmitted.c

transmit buffer.

*Status:* DRAFT

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

LSduR\_V2XGnTransmit() with the following arguments:

• PduInfoPtr.SduDataPtr equal to the data pointer

• PduInfoPtr.SduLength equal to the data length

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

• Set the field M (bit 0) to 0.

• Set reserved bits 6 to 15 to 0.

dThe V2xGn shall set the Maximum Hop Limit (MHL) field to 10.c

0x8947 as listed by the IEEE Registration Authority at [\[20\]](#page-10-5).c

dThe GN Source Address shall be constructed as follows:

dAll GeoNetworking frames sent by the V2xGn module shall use the EtherType value

• Set the field ST (bits 1 to 5) to the station type of the ITS-S. The station type in the GN source address shall be identical to the station type in CAMs/DENMs.

<span id="page-20-4"></span>**[SWS\_V2xGn\_00128]** dThe V2xGn module shall call V2xM\_GetGlobalTxParams() that delivers own channel CBR information set in the GeoNetworking header to be

The transmission request towards the LSduR is performed with direct data provision. With direct data provision, the data for transmission is forwarded in one single call via the LSduR to the lower layer. The lower layer is responsible to transfer the data to a

dIf a transmission request need to be performed, then the V2xGn module shall call

• TxPduId equal to the PDU id that is referenced by the used [V2xGnTxPdu](#page-63-1)

21 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

• Set the field MID (bits 16 to 63) to the value of the MAC address.

<span id="page-20-3"></span>**[SWS\_V2xGn\_00137] Transmission request with direct data provision**

• PduInfoPtr.MetaDataPtr equal to the pointer of the created MetaDataItem

configured at the [V2xGnTxPdu](#page-63-1) that corresponds to the given TxPduId.

dIf the V2xGn module provides headers necessary for the transmission through PduInfoPtr.MetaDataPtr then MetaDataItem shall be set in the following order:

• LISTELEM\_PTR equal to the pointer of the created instance of type ListElem-

**–** create an instance of type ListElemStructType and set NextLis-

**–** set DataPtr to address of the created header and DataLength to the

<span id="page-21-0"></span>**[SWS\_V2xGn\_00138] Meta data handling while containing headers**

• ETHERNET\_MAC\_64 equal to the destination MAC address

• PRIORITY\_8 equal to the priority value used for this packet

• PRIORITY\_8 equal to the priority value used for this packet

<span id="page-21-1"></span>**[SWS\_V2xGn\_00139] Meta data handling while not containing headers**

dIf the V2xGn module provides headers necessary for the transmission through PduInfoPtr.SduDataPtr then MetaDataItem shall be set in the following order:

22 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

• ETHERNET\_MAC\_64 equal to the Physical destination address (MAC address in

c

c

c

*Status:* DRAFT

*Status:* DRAFT

network byte order)

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

• LISTELEM\_PTR equal to NULL\_PTR

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

StructType in the following order:

tElemPtr to NULL\_PTR

length of the created header

<span id="page-22-0"></span>**7.6 Message Reception**

*Status:* DRAFT

*Status:* DRAFT

[RxPduId](#page-35-1) in the following order:

work byte order)

c

**buffer**

FALSE.c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

• BROADCAST\_8 indicating a broadcast frame

V2xBtp\_RxIndication() callback to the BTP module.c

to EthIf\_GetBufWRxParams().c

<span id="page-22-1"></span>**[SWS\_V2xGn\_00140] Reception parameters derived from PDU**

dIf a packet is received, the V2xGn module shall derive the frame type (EthIfFrameType) and the EthIfCtrl (EthIfController) configured in EthIf via the PDU that is

dIf a packet is received, the V2xGn module shall consume meta data items PduInfoPtr.MetaDataPtr configured at the [V2xGnRxPdu](#page-62-1) that corresponds to the given

• ETHERNET\_MAC\_64 indicating the Physical source address (MAC address in net-

<span id="page-22-3"></span>**[SWS\_V2xGn\_CONSTR\_00142] Reception PDU constraint for keeping the local**

dEach [V2xGnRxPdu](#page-62-1) shall refer to global PDU that has KeepLocalPduBuffer set to

<span id="page-22-4"></span>**[SWS\_V2xGn\_00038]** dThe V2xGn module shall create a unique DecapReqId for each received packet. This DecapReqId is used to track the result of each decap-

<span id="page-22-5"></span>**[SWS\_V2xGn\_00039]** dThe V2xGn module shall indicate received packets via the

<span id="page-22-6"></span>**[SWS\_V2xGn\_00084]** dThe V2xGn module shall get the reception status of a received packet during the [V2xGn\\_RxIndication\(\)](#page-35-2) from the EthIf module with a call

23 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

sulation request during which the signature of the received packet is verified.c

referenced by the [V2xGnRxPdu](#page-62-1) which is identified by the given [RxPduId](#page-35-1).c

<span id="page-22-2"></span>**[SWS\_V2xGn\_00141] Reception parameters derived from meta data items**

<span id="page-23-2"></span>**[SWS\_V2xGn\_20268]**

<span id="page-23-1"></span>**[SWS\_V2xGn\_20181]**

authorization ticket).c

A.2 and A.3.c

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-14-6)

<span id="page-23-0"></span>**7.7 State handling of PDUs**

<span id="page-23-3"></span>**[SWS\_V2xGn\_00143] Transmission PDU states**

be used (PDU resources are released)

used (PDU resources are valid)

configured [V2xGnRxPdu](#page-62-1).

c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

dThe V2xGn module shall only use duplicate packet detection as specified in [\[9\]](#page-9-10) Annex

dIf the V2xGn module detects a collision of the least significant 32 bit of the "Certificate digest" / "hashedId8" with the "Certificate digest" / "hashedId8" of another ITS station, it shall initiate a change of its authorization ticket (pseudonym) only if the certificate corresponding to the other "Certificate digest" / "hashedId8" is valid, and the current authorization ticket was selected according to rules defined in [SWS\_V2xM\_- 00201] (that is to say no such collision has already triggered the change to the current

<span id="page-23-4"></span>**[SWS\_V2xGn\_00127]** dThe V2xGn module shall call V2xM\_SetGlobalRxParams()

<span id="page-23-5"></span>**[SWS\_V2xGn\_00131]** dThe V2xGn module shall use V2xM\_CalcDistance() when calculations of geographical distances are necessary for the V2xGn protocol operations.c

PDUs are used to transfer data across the layers in the AUTOSAR communication stack. The [V2xGnConfig](#page-61-1) references one [V2xGnRxPdu](#page-62-1) and one [V2xGnTxPdu](#page-63-1) to interchange data with the lower layer. The V2xGn module request data transmission via the configured [V2xGnTxPdu](#page-63-1), and the module is indicated for data reception via the

dThe V2xGn module shall maintain a separate state for each transmission PDU used by the V2xGn module ([V2xGnTxPdu](#page-63-1)) and distinguish at least the following states:

• PDU\_AVAILABLE : The PDU for a specific transmission is available and ready to

• PDU\_IN\_USE : The PDU for a specific transmission is not available and is already

24 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

with CBR information extracted from the GeoNetworking header.c

<span id="page-24-2"></span>**[SWS\_V2xGn\_00144] Starting transmission request**

<span id="page-24-3"></span>**[SWS\_V2xGn\_00145] Finishing transmission request**

<span id="page-24-4"></span>**[SWS\_V2xGn\_00146] Aborting transmission request**

the state of the affected PDU back to PDU\_AVAILABLE.c

dThe V2xGn module shall request transmission only on PDU in state PDU\_AVAILABLE, allocate PDU resources and necessary buffer depending on the transmission type (see [\[SWS\\_V2xGn\\_00137\]](#page-20-3), [\[SWS\\_V2xGn\\_00138\]](#page-21-0), [\[SWS\\_V2xGn\\_00139\]](#page-21-1)), enter the state PDU\_IN\_USE and call LSduR\_-

dIf the transmission confirmation [V2xGn\\_TxConfirmation](#page-36-2)() is called on PDU in state PDU\_IN\_USE, the V2xGn module shall release all PDU resources and enter the state

dIf the V2xGn module requested to transmit data and the LSduR\_V2XGnTransmit() returned E\_NOT\_OK, then the V2xGn module shall release all PDU resources and set

Section "Error Handling" of the document [\[12\]](#page-9-13) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-24-5"></span>**[SWS\_V2xGn\_00134]** dIn case development error detection is enabled for the V2xGn module, the V2xGn module shall check API parameters for validity and report detected

25 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-24-0"></span>**7.8 Error Classification**

the respective subsections below.

<span id="page-24-1"></span>**7.8.1 Development Errors**

errors to the DET.c

BSW modules.

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

V2XGnTransmit().c

PDU\_AVAILABLE.c

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

<span id="page-25-8"></span>**[SWS\_V2xGn\_00041] Definiton of development errors in module V2xGn** d

<span id="page-25-7"></span>**[SWS\_V2xGn\_91000] Definiton of runtime errors in module V2xGn**

Internal transmission processing aborted V2XGN\_E\_TX\_INTERNAL\_PROCESSING\_

*Type of error Related error code Error value*

FAILED

<span id="page-25-3"></span>**[SWS\_V2xGn\_00147] Error report for aborting the transmission request**

dThe V2xGn shall report the runtime error by calling Det\_ReportRuntimeError( V2XGN\_E\_TX\_INTERNAL\_PROCESSING\_FAILED) if one of the following conditions

• A transmission processing is requested from LSduR\_V2xGnTransmit() and

26 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

c

d

c

applies:

c

<span id="page-25-0"></span>**7.8.2 Runtime Errors**

*Status:* DRAFT

then aborted.

<span id="page-25-1"></span>**7.8.3 Production Errors**

There are no production errors.

<span id="page-25-2"></span>**7.8.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

*Status:* DRAFT

*Type of error Related error code Error value* API service called with invalid parameter V2XGN\_E\_PARAM 0x01 API service called with invalid pointer V2XGN\_E\_PARAM\_POINTER 0x02 API service used without module initialization V2XGN\_E\_UNINIT 0x03 API service called with invalid configuration pointer V2XGN\_E\_INIT\_FAILED 0x04

<span id="page-25-6"></span><span id="page-25-5"></span><span id="page-25-4"></span>AUTOSAR CP R24-11

0x01

<span id="page-26-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

V2x\_GeneralTypes.h V2x\_ChanType V2x\_GeneralTypes.h V2x\_GnAddressType V2x\_GeneralTypes.h V2x\_GnAreaShapeType V2x\_GeneralTypes.h V2x\_GnDestinationAreaType V2x\_GeneralTypes.h V2x\_GnDestinationType

Std\_Types.h Std\_VersionInfoType Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType V2x\_GeneralTypes.h V2x\_GnPacketTransportType V2x\_GeneralTypes.h V2x\_GnTxResultType V2x\_GeneralTypes.h V2x\_GnUpperProtocolType V2x\_GeneralTypes.h V2x\_PseudonymType V2x\_GeneralTypes.h V2x\_SecProfileType V2x\_GeneralTypes.h V2x\_SecReportType V2x\_GeneralTypes.h V2x\_SecReturnType

V2x\_GeneralTypes.h V2x\_TrafficClassIdType

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType

27 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xBtp V2xBtp.h V2xBtp\_RxParamsType WEth WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-26-2"></span>**[SWS\_V2xGn\_00042] Definition of imported datatypes of module V2xGn** d

<span id="page-26-1"></span>**8.1 Imported types**

Comtype

c

V2x\_GeneralTypes

<span id="page-27-0"></span>**8.2 Type definitions**

*Kind* Structure

*Elements*

<span id="page-27-1"></span>**8.2.1 V2xGn\_TxParamsType**

*Name* V2xGn\_TxParamsType

<span id="page-27-3"></span>upperProtocol

transportType

destinationAddress

<span id="page-27-6"></span>destinationArea

<span id="page-27-5"></span>destinationType

secProfile

maxPacketLifetime

<span id="page-27-4"></span>trafficClassId

*Available via* V2xGn.h

c

*Type* uint16

*Description* Structure containing parameters for the V2xGn\_Transmit() API.

<span id="page-27-7"></span>**[SWS\_V2xGn\_00063] Definition of datatype V2xGn\_TxParamsType** d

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

<span id="page-27-2"></span>is used for this packet).

*Comment* Parameters depending on the security service.

28 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

*Comment* Select which destination type (destinationAddress or destinationArea

*Comment* Time a packet can be buffered until it reaches the destination.

*Comment* Set of parameter specifying the traffic class for the message.

*Comment* The protocol which triggered the request. (e.g. BTP-A or BTP-B)

<span id="page-28-0"></span>**8.3 Function definitions**

*Service Name* V2xGn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xGn.h

<span id="page-28-2"></span>**8.3.2 V2xGn\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* V2xGn.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* V2xGn\_GetVersionInfo

*Syntax* void V2xGn\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-28-5"></span>)

c

c

*Syntax* void V2xGn\_Init (

<span id="page-28-4"></span>)

*Description* Initializes the V2xGn module.

<span id="page-28-6"></span>**[SWS\_V2xGn\_00068] Definition of API function V2xGn\_Init** d

<span id="page-28-3"></span>void\* CfgPtr

*Parameters (in)* CfgPtr Pointer to configuration set

<span id="page-28-8"></span>**[SWS\_V2xGn\_00133]** dIf development error detection is enabled: The function shall check the parameter [CfgPtr](#page-28-4) for containing a valid configuration. If the check fails, the

function shall raise the development error [V2XGN\\_E\\_INIT\\_FAILED](#page-25-4).c

<span id="page-28-7"></span>**[SWS\_V2xGn\_00069] Definition of API function V2xGn\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

29 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-28-1"></span>**8.3.1 V2xGn\_Init**

<span id="page-29-5"></span>**[SWS\_V2xGn\_00090]** dIf development error detection is enabled: the function shall check the parameter [VersionInfoPtr](#page-28-5) for being valid. If the check fails, the function

<span id="page-29-4"></span>**[SWS\_V2xGn\_00072] Definition of API function V2xGn\_V2xM\_Prepare**

E\_NOT\_OK: operation failed

<span id="page-29-2"></span>const V2x\_PseudonymType\* PseudonymPtr

*Description* This function is called by the V2xM when a Pseudonym Change occurs to prepare the change

dThe function [V2xGn\\_V2xM\\_PreparePseudonymChange\(\)](#page-29-2) shall prepare the setting of the pseudonym specific part of the GeoNetworking Address being used for packet

<span id="page-29-6"></span>**[SWS\_V2xGn\_00092]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-28-3) was previously called. If the check fails, the

<span id="page-29-7"></span>**[SWS\_V2xGn\_00093]** dIf development error detection is enabled: the function shall check the parameter [PseudonymPtr](#page-29-3) for being valid. If the check fails, the function

Note: This starts a module internal transaction for the pseudonym change. The actual pseudonym change becomes effective only after an API call to [V2xGn\\_V2xM\\_Com-](#page-30-2)

30 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

shall raise the development error [V2XGN\\_E\\_PARAM\\_POINTER](#page-25-5).c

*Syntax* Std\_ReturnType V2xGn\_V2xM\_PreparePseudonymChange (

*Parameters (in)* PseudonymPtr The Pseudonym provided by V2xM

*Return value* Std\_ReturnType E\_OK: operation successful

in every module using it.

function shall raise the development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

shall raise the development error [V2XGN\\_E\\_PARAM\\_POINTER](#page-25-5).c

<span id="page-29-0"></span>**8.3.3 V2xGn\_V2xM\_PreparePseudonymChange**

*Service Name* V2xGn\_V2xM\_PreparePseudonymChange

<span id="page-29-3"></span>)

**PseudonymChange** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

<span id="page-29-1"></span>**[SWS\_V2xGn\_00091]**

[mitPseudonymChange\(\)](#page-30-2).

transmission.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

*Upstream requirements:* [SRS\\_V2X\\_00176](#page-14-8)

<span id="page-30-0"></span>**8.3.4 V2xGn\_V2xM\_CommitPseudonymChange**

*Service Name* V2xGn\_V2xM\_CommitPseudonymChange

void )

*Syntax* Std\_ReturnType V2xGn\_V2xM\_CommitPseudonymChange (

*Return value* Std\_ReturnType E\_OK: operation successful

the change is to be committed.

pseudonym specific part of the module's GeoNetworking Address.c

function shall raise the development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

[V2xGn\\_V2xM\\_PreparePseudonymChange\(\)](#page-29-2).

**PseudonymChange** d

*Service ID [hex]* 0x09

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-30-1"></span>**[SWS\_V2xGn\_00112]**

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

*Upstream requirements:* [SRS\\_V2X\\_00176](#page-14-8)

<span id="page-30-3"></span>**[SWS\_V2xGn\_00111] Definition of API function V2xGn\_V2xM\_Commit**

*Description* This function is called by the V2xM when all modules are OK with the pseudonym change and

dThe function [V2xGn\\_V2xM\\_CommitPseudonymChange\(\)](#page-30-2) shall update the

<span id="page-30-4"></span>**[SWS\_V2xGn\_00113]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-28-3) was previously called. If the check fails, the

Note: The function requires previous preparation of the pseudonym via an API call to

31 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-30-2"></span>E\_NOT\_OK: operation failed

<span id="page-31-0"></span>**8.3.5 V2xGn\_V2xM\_AbortPseudonymChange**

*Service Name* V2xGn\_V2xM\_AbortPseudonymChange

<span id="page-31-2"></span>void )

*Syntax* Std\_ReturnType V2xGn\_V2xM\_AbortPseudonymChange (

*Return value* Std\_ReturnType E\_OK: operation successful

and the change is to be rolled back.

**Change** d

c

*Service ID [hex]* 0x0a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-31-1"></span>**[SWS\_V2xGn\_00115]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

*Upstream requirements:* [SRS\\_V2X\\_00176](#page-14-8)

<span id="page-31-4"></span>**[SWS\_V2xGn\_00126] Definition of API function V2xGn\_V2xM\_AbortPseudonym**

*Description* This function is called by the V2xM when not all modules are OK with the pseudonym change

dThe function [V2xGn\\_V2xM\\_AbortPseudonymChange\(\)](#page-31-2) shall set the state of the

<span id="page-31-3"></span>**[SWS\_V2xGn\_00116]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-28-3) was previously called. If the check fails, the

Note: The function requires previous preparation of the pseudonym via an API call to

32 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

module to the state before the pseudonym change has been prepared.c

function shall raise the development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

[V2xGn\\_V2xM\\_PreparePseudonymChange\(\)](#page-29-2).

E\_NOT\_OK: operation failed

<span id="page-32-0"></span>**8.3.6 V2xGn\_Transmit**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* V2xGn.h

<span id="page-32-3"></span>**[SWS\_V2xGn\_00098]** *Status:* OBSOLETE

c

Packet.c

*Service Name* V2xGn\_Transmit

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Description* Is called by V2x\_Btp to send a message.

function shall raise the development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

EthIf\_ProvideTxBuffer returns BUFREQ\_E\_OVFL.c

<span id="page-32-4"></span>**[SWS\_V2xGn\_00070] Definition of API function V2xGn\_Transmit** d

<span id="page-32-2"></span>[const V2xGn\\_TxParamsType\\*](#page-27-3) TxParams,

<span id="page-32-1"></span>Length Length of the user data

V2X\_GNTX\_ACCEPTED if no error occurred. V2X\_GNTX\_ACCEPTED transmit has been accepted

to maximum length exceedance

unsupported Traffic Class ID

to GeoArea exceeds max size

unspecified reasons

<span id="page-32-5"></span>**[SWS\_V2xGn\_00095]** dThe function [V2xGn\\_Transmit\(\)](#page-32-2) shall transmit a V2X

<span id="page-32-6"></span>**[SWS\_V2xGn\_00096]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-28-3) was previously called. If the check fails, the

dThe function shall return V2X\_GNTX\_E\_MAXSDUSIZEOVFL if the call to

33 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

due to maximum lifetime exceedance

V2X\_GNTX\_E\_MAXSDUSIZEOVFL transmit has been rejected due

V2X\_GNTX\_E\_MAXPACKETLIFETIME transmit has been rejected

V2X\_GNTX\_E\_MAXGEOAREASIZE transmit has been rejected due

V2X\_GNTX\_E\_UNSPECIFIED transmit has been rejected due to

V2X\_GNTX\_E\_TCID transmit has been rejected due to

*Return value* V2x\_GnTxResultType Values specified in the Type could be returned.

*Syntax* V2x\_GnTxResultType V2xGn\_Transmit (

uint16 Length

*Parameters (in)* TxParams Additional transmission parameters

<span id="page-33-2"></span>**[SWS\_V2xGn\_00148] Return value if LSduR\_V2xGnTransmit() reports**

dThe function shall return V2X\_GNTX\_E\_UNSPECIFIED if the call to LSduR\_-

<span id="page-33-4"></span>**[SWS\_V2xGn\_00099]** dThe function shall return V2X\_GNTX\_E\_MAXPACKETLIFE-

<span id="page-33-5"></span>**[SWS\_V2xGn\_00100]** dThe function shall return V2X\_GNTX\_E\_TCID if the parameter

<span id="page-33-6"></span>**[SWS\_V2xGn\_00101]** dThe function shall return V2X\_GNTX\_E\_MAXGEOAREASIZE if the parameter [TxParams](#page-32-1).[destinationType](#page-27-5) is V2X\_GNDESTINATION\_AREA and

<span id="page-33-7"></span>**[SWS\_V2xGn\_00118] Definition of callback function V2xGn\_V2xM\_EncapConfir-**

*Parameters (in)* EncapReqId Unique Id of the packet which has been encapsulated with the

34 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

*Description* This function is called by the V2xM when an encapsulation has been finished.

<span id="page-33-3"></span>signature of the transmitting ITS station

TIME if the parameter [TxParams](#page-32-1).[maxPacketLifetime](#page-27-2) is invalid.c

the parameter [TxParams](#page-32-1).[destinationArea](#page-27-6) is invalid.c

**E\_NOT\_OK**

**mation** d

c

*Status:* DRAFT

*Replaces:* [SWS\\_V2xGn\\_00098](#page-32-3) *Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

V2xGnTransmit() returns E\_NOT\_OK.c

[TxParams](#page-32-1).[trafficClassId](#page-27-4) is invalid.c

<span id="page-33-0"></span>**8.4 Callback notifications**

<span id="page-33-1"></span>**8.4.1 V2xGn\_V2xM\_EncapConfirmation**

*Service Name* V2xGn\_V2xM\_EncapConfirmation

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

*Syntax* void V2xGn\_V2xM\_EncapConfirmation (

uint16 EncapReqId

<span id="page-34-2"></span>**[SWS\_V2xGn\_00119]** dThe function [V2xGn\\_V2xM\\_EncapConfirmation\(\)](#page-33-3) shall fi-

<span id="page-34-3"></span>**[SWS\_V2xGn\_00120]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-28-3) was previously called. If the check fails, the

Note: The function requires previous successful transmission request via the API

<span id="page-34-4"></span>**[SWS\_V2xGn\_00122] Definition of callback function V2xGn\_V2xM\_DecapConfir-**

DecapReqId Unique Id of the received packet which has been decapsulated and which signature has been verified

CertificateId The identification of the used for verification (by certificate hash)

nalize the packet transmission by transmitting the packet to the lower layer.c

function shall raise the development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

[V2xGn\\_Transmit\(\)](#page-32-2).

**mation** d

<span id="page-34-0"></span>**8.4.2 V2xGn\_V2xM\_DecapConfirmation**

*Service Name* V2xGn\_V2xM\_DecapConfirmation

)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xGn\_V2xM.h

*Parameters (in)*

c

ations.c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void V2xGn\_V2xM\_DecapConfirmation (

<span id="page-34-1"></span>uint32 DecapReqId,

V2x\_SecReportType SecReport, uint64 CertificateId, uint32 ItsAid, uint8 SspLength, uint8\* SspBits

SecReport The security report.

SspBits The SSP bits

*Description* This function is called by the V2xM when a decapsulation has been finished.

ItsAid The numerical value of the ITS-AID

<span id="page-34-5"></span>**[SWS\_V2xGn\_00123]** dThe function [V2xGn\\_V2xM\\_DecapConfirmation\(\)](#page-34-1) shall continue the processing of a received packet by proceeding with V2xGn protocol oper-

35 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

SspLength The length (in octets, up to 31) of the SSP bits

<span id="page-35-7"></span>**[SWS\_V2xGn\_00124]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-28-3) was previously called. If the check fails, the

Note: The function requires previous successful reception of a packet via the API

<span id="page-35-4"></span>**[SWS\_V2xGn\_91001] Definition of callback function V2xGn\_RxIndication**

function shall raise the development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

<span id="page-35-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

that is not available through the [V2xGn\\_RxIndication\(\)](#page-35-2) API.

function shall raise the development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-35-5"></span>**[SWS\_V2xGn\_00103]** dThe function [V2xGn\\_RxIndication\(\)](#page-35-2) shall get reception parameters of the Wireless Ethernet Driver for a V2X Packet received via an API call

This is done to get access to the wireless specific reception parameters of the packet

<span id="page-35-6"></span>**[SWS\_V2xGn\_00104]** dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init\(\)](#page-28-3) was previously called. If the check fails, the

36 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-35-3"></span><span id="page-35-1"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

[V2xGn\\_RxIndication\(\)](#page-35-2).

<span id="page-35-0"></span>**8.4.3 V2xGn\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xGn.h

to EthIf\_GetBufWRxParams.c

*Sync/Async* Synchronous

*Service Name* V2xGn\_RxIndication (draft) *Syntax* void V2xGn\_RxIndication (

)

*Status:* DRAFT

d

c

dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

dIf development error detection is enabled: the function shall check the parameter [PduInfoPtr](#page-35-3) for being valid. If the check fails, the function shall raise the development

<span id="page-36-4"></span>**[SWS\_V2xGn\_91002] Definition of callback function V2xGn\_TxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

37 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-36-1"></span>**[SWS\_V2xGn\_00149] Development error handling for invalid [PduInfoPtr](#page-35-3)**

<span id="page-36-3"></span>**[SWS\_V2xGn\_00105]** *Status:* OBSOLETE

error [V2XGN\\_E\\_PARAM\\_POINTER](#page-25-5).c

error [V2XGN\\_E\\_PARAM\\_POINTER](#page-25-5).c

<span id="page-36-0"></span>**8.4.4 V2xGn\_TxConfirmation**

*Status:* DRAFT

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xGn.h

*Sync/Async* Synchronous

d

c

*Replaces:* [SWS\\_V2xGn\\_00105](#page-36-3) *Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

*Service Name* V2xGn\_TxConfirmation (draft) *Syntax* void V2xGn\_TxConfirmation (

)

<span id="page-36-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

> failure to transmit a PDU. **Tags:** atp.Status=draft

*Status:* DRAFT

<span id="page-37-4"></span>**[SWS\_V2xGn\_00150] Development Error handling if [V2xGn\\_TxConfirmation\(\)](#page-35-2)**

dIf development error detection is enabled: the function shall check that the service [V2xGn\\_Init](#page-28-3) was previously called. If the check fails, the function shall raise the

<span id="page-37-6"></span>**[SWS\_V2xGn\_00075] Definition of scheduled function V2xGn\_MainFunction** d

*Description* Main function of the V2xGn module for periodical execution of protocol operations.

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core func-

38 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**is indicated while V2XGn module is in uninitialized state**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_V2X\\_26011](#page-14-10)

development error [V2XGN\\_E\\_UNINIT](#page-25-6).c

<span id="page-37-0"></span>**8.5 Scheduled functions**

<span id="page-37-5"></span>*Service Name* V2xGn\_MainFunction

*Syntax* void V2xGn\_MainFunction ( void )

<span id="page-37-1"></span>**8.5.1 V2xGn\_MainFunction**

*Service ID [hex]* 0x08

c

*Available via* SchM\_V2xGn.h

<span id="page-37-2"></span>**8.6 Expected interfaces**

<span id="page-37-3"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

the transceiver for a received packet. For example, this could be RSSI or Channel belonging to one

transceiver for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel belonging to one single packet.

the V2xBtp module to copy the transmission data to

(BTP-PDU) and the GeoNetworking parameters of a

points on earth with the assumption that they are on

another entity to change the Pseudonym used by the V2X-Stack, e.g. due to a GeoNetworking

channel busy percentage for the specified channel

verify a message. An asynchronous V2xGn\_V2xM\_ DecapConfirmation call will be used to notify V2xGn

encrypt a message. An asynchronous V2xGn\_V2x M\_EncapConfirmation call will be used to notify V2x

channel busy percentage for the specified channel

the transceiver for a transmitted packet.

single packet.

a specific location.

elevation 0.

V2X-Stack.

address conflict.

of the result.

Gn of the result.

received GeoNetworking packet.

<span id="page-38-1"></span>**[SWS\_V2xGn\_00076] Definition of mandatory interfaces required by module V2x**

EthIf\_GetBufWRxParams EthIf.h Read out values related to the receive direction of

EthIf\_GetBufWTxParams EthIf.h Read out values related to the transmit direction of

EthIf\_SetBufWTxParams EthIf.h Set values related to the transmit direction of the

V2xBtp\_CopyTxData V2xBtp.h This API is called by the V2xGn module to request

V2xM\_CalcDistance V2xM.h Calculates the distance between two geographical

V2xM\_GetPositionAndTime V2xM.h Provides the instantaneous position information. V2xM\_GetRefTimePtr V2xM.h Provides a pointer to the time reference of the

V2xM\_TriggerPseudonymChange V2xM.h This function is called by the V2xFac, V2xGn or

V2xM\_V2xGn\_GetGlobalTxParams V2xM\_V2xGn.h This function is called by V2xGn to get the current

V2xM\_V2xGn\_ReqDecap V2xM\_V2xGn.h This function is called by the V2xGn to decrypt and

V2xM\_V2xGn\_ReqEncap V2xM\_V2xGn.h This function is called by the V2xGn to sign and/or

V2xM\_V2xGn\_SetGlobalRxParams V2xM\_V2xGn.h This function is called by V2xGn to set the current

This chapter defines all external interfaces which are required to fulfill an optional func-

39 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xBtp\_RxIndication V2xBtp.h Via this API, the V2xBtp module gets the data

LSduR\_V2xGnTransmit (draft) LSduR\_V2xGn.h Requests transmission of a PDU.

*API Function Header File Description*

**Gn** d

c

<span id="page-38-0"></span>**8.6.2 Optional Interfaces**

tionality of the module.

<span id="page-39-0"></span>**[SWS\_V2xGn\_00077] Definition of optional interfaces requested by module V2x**

40 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

**Gn** d

c

«module» V2xM

[Event: Decapsulation Confirmation for Transaction]

V2xBtp\_RxIndication()

V2xGn\_V2xM\_DecapConfirmation()

V2xM\_V2xGn\_ReqDecap()

The following sequence diagrams show the interactions between the V2xGn module

Please note that the sequence diagrams are an extension for illustrational purposes to ease understanding of the specification and to support the functional specification

Note that all parameters and return types are left out to make the diagrams easier to

«module» V2xGn

opt Verification on demand turned off

V2xGn\_RxIndication()

[Event: Decapsulation Confirmation for Transaction]

**Figure 9.1: GeoNetworking Packet Reception**

Note: Verification on demand is not anymore supported. The verification of each re-

41 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

described in chapter [7](#page-15-0) and API specification described in chapter [8.](#page-26-0)

«module» LSduR

EthIf\_GetBufWRxParams()

<span id="page-40-0"></span>**9 Sequence diagrams**

and its adjacent modules.

read and understand.

«module» EthIf

ceived packet is mandatory.

<span id="page-40-1"></span>**9.1 V2xGn\_RxIndication**

LSduR\_EthIfRxIndication()

AUTOSAR CP R24-11

«module» V2xBtp

LSduR\_EthIfTxConfirmation()

-- 

Update local GN Address()

Cleanup()

Checks / Cleanup()

 

 

 

EthIf\_Transmit()

«module» LSduR

EthIf\_SetBufWTxParams()

LSduR\_V2xGnTransmit()

V2xGn\_TxConfirmation()

«module» V2xGn

«module» V2xGn

**Figure 9.2: GeoNetworking Packet Transmission**

**Figure 9.3: V2x Pseudonym Update**

42 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xGn\_V2xM\_EncapConfirmation()

V2xM\_V2xGn\_ReqEncap()

<span id="page-41-0"></span>**9.2 V2xGn\_Transmit**

«module» V2xBtp

«module» V2xM

alt Preparation state

[all preperations returned successfully with E\_OK]

[at least on preperation return was E\_NOT\_OK]

«module» V2xM

V2xBtp\_CopyTxData() V2xGn\_Transmit()

<span id="page-41-1"></span>**9.3 V2xGn\_V2xM\_UpdatePseudonym**

V2xGn\_V2xM\_PreparePseudonymChange(Std\_ReturnType, const V2x\_PseudonymType\*)

V2xGn\_V2xM\_AbortPseudonymChange(Std\_ReturnType)

V2xGn\_V2xM\_CommitPseudonymChange(Std\_ReturnType)

AUTOSAR CP R24-11

«module» EthIf

<span id="page-42-0"></span>**9.4 V2xGn\_MainFunction**

«module» SchM

«module» V2xGn

V2xGn\_MainFunction()

GeoNetworking Protocol Handling()

**Figure 9.4: V2xGn Main Function**

43 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*\*)

AUTOSAR CP R24-11

«module» V2xM

<span id="page-43-0"></span>**10 Configuration specification**

<span id="page-43-1"></span>**10.1 Containers and configuration parameters**

dThe V2xGn module only supports VARIANT-PRE-COMPILE.c

<span id="page-43-6"></span>**[ECUC\_V2xGn\_00001] Definition of EcucModuleDef V2xGn** d

**Description** Configuration of the V2xGn (Vehicle-2-X Geo Networking) module.

[V2xGnBeaconService](#page-51-1) 1 This container contains the GeoNetworking configuration

[V2xGnConfig](#page-61-1) 1 This container contains the configuration parameters and sub

[V2xGnGeneral](#page-44-1) 1 This container specifies the general configuration parameters of

44 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[V2xGnPacketForwarding](#page-53-1) 1 This container contains the GeoNetworking configuration

<span id="page-43-5"></span>parameters related to the beacon service.

parameters related to packet forwarding.

containers of the V2xGn module.

**Tags:** atp.Status=draft

the V2xGn module.

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-26-0)

V2xGn.

<span id="page-43-2"></span>**10.1.1 Variants**

<span id="page-43-3"></span>**10.1.2 V2xGn**

**Included Containers**

c

<span id="page-43-4"></span>**[SWS\_V2xGn\_00078]**

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-14-11)

**Module Name** V2xGn

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

Chapter [10.1](#page-43-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

Chapter [10.2](#page-64-0) specifies additionally published information of the module V2xGn.

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

V2xGnRxPduRef: EcucReferenceDef V2xGnRxPduId: EcucIntegerParamDef

V2xGnTxPduRef: EcucReferenceDef

+destination

V2xGnTxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+reference

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

V2xGn: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

V2xGnConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-44-0"></span>**10.1.3 V2xGnGeneral**

**Configuration Parameters**

**Container Name** V2xGnGeneral **Parent Container** [V2xGn](#page-43-5)

d

V2xGnGeneral: EcucParamConfContainerDef

V2xGnBeaconService: EcucParamConfContainerDef

V2xGnPacketForwarding: EcucParamConfContainerDef

> V2xGnEthIfRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

V2xGnRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

V2xGnTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-44-1"></span>**Figure 10.1: V2xGeoNetworking**

<span id="page-44-2"></span>**[ECUC\_V2xGn\_00002] Definition of EcucParamConfContainerDef V2xGnGeneral**

**Description** This container specifies the general configuration parameters of the V2xGn module.

45 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

+subContainer

+subContainer

+container

+container

+container

**Included Parameters**

**No Included Containers**

**Parameter Name** V2xGnDevErrorDetect **Parent Container** [V2xGnGeneral](#page-44-1)

**Type** EcucBooleanParamDef

**Parameter Name** V2xGnItsGnLifetimeLocTE

**Parent Container** [V2xGnGeneral](#page-44-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**TE** d

**tect** d

**Parameter Name Multiplicity ECUC ID**

[V2xGnDevErrorDetect](#page-45-0) 1 [\[ECUC\\_V2xGn\\_00006\]](#page-45-1) [V2xGnItsGnLifetimeLocTE](#page-45-2) 1 [\[ECUC\\_V2xGn\\_00016\]](#page-45-3) [V2xGnItsGnLocalGnAddr](#page-46-0) 1 [\[ECUC\\_V2xGn\\_00009\]](#page-46-1) [V2xGnItsGnMaxGeoNetworkingHeaderSize](#page-46-2) 1 [\[ECUC\\_V2xGn\\_00014\]](#page-46-3) [V2xGnItsGnMaxSduSize](#page-47-1) 1 [\[ECUC\\_V2xGn\\_00013\]](#page-47-2) [V2xGnItsGnMinUpdateFrequencyEPV](#page-47-0) 1 [\[ECUC\\_V2xGn\\_00011\]](#page-47-3) [V2xGnItsGnPaiInterval](#page-47-4) 1 [\[ECUC\\_V2xGn\\_00012\]](#page-47-5) [V2xGnItsGnProtocolVersion](#page-48-0) 1 [\[ECUC\\_V2xGn\\_00008\]](#page-48-1) [V2xGnItsGnSnDecapResultHandling](#page-48-2) 1 [\[ECUC\\_V2xGn\\_00017\]](#page-48-3) [V2xGnItsGnStationType](#page-49-0) 1 [\[ECUC\\_V2xGn\\_00015\]](#page-49-1) [V2xGnMainFunctionPeriod](#page-49-2) 1 [\[ECUC\\_V2xGn\\_00018\]](#page-49-3) [V2xGnVersionInfoApi](#page-50-0) 1 [\[ECUC\\_V2xGn\\_00005\]](#page-50-1)

<span id="page-45-1"></span>**[ECUC\_V2xGn\_00006] Definition of EcucBooleanParamDef V2xGnDevErrorDe-**

**Pre-compile time** X All Variants

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

**Link time** –

**Post-build time** –

**Description** Location table maintenance: Lifetime of an entry in the location table in [s]

<span id="page-45-3"></span>**[ECUC\_V2xGn\_00016] Definition of EcucFloatParamDef V2xGnItsGnLifetimeLoc**

<span id="page-45-2"></span>5

46 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-45-0"></span>• true: enabled (ON) • false: disabled (OFF)

4

<span id="page-46-1"></span>**[ECUC\_V2xGn\_00009] Definition of EcucIntegerParamDef V2xGnItsGnLocalGn**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-46-2"></span>**Post-build time** –

<span id="page-46-3"></span>**[ECUC\_V2xGn\_00014] Definition of EcucIntegerParamDef V2xGnItsGnMaxGeo**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

47 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-46-0"></span>dependency: shall be a multiple of the V2xGnMainFunctionPeriod

**Range** [0 .. 65535]

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnLocalGnAddr

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** 64bit GeoNetworking Address.

**Parameter Name** V2xGnItsGnMaxGeoNetworkingHeaderSize

**Description** Maximum size of GeoNetworking header in [Byte].

**Parent Container** [V2xGnGeneral](#page-44-1)

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-44-1)

**Range** 0 .. 65535 **Default value** 88 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**NetworkingHeaderSize** d

**Multiplicity** 1

**Value Configuration Class**

**Value Configuration Class**

**Default value** 20 **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**Addr** d

<span id="page-47-2"></span>**[ECUC\_V2xGn\_00013] Definition of EcucIntegerParamDef V2xGnItsGnMaxSdu**

<span id="page-47-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-47-0"></span>**Post-build time** –

<span id="page-47-3"></span>**[ECUC\_V2xGn\_00011] Definition of EcucFloatParamDef V2xGnItsGnMinUpdate**

**Pre-compile time** X All Variants

dependency: shall be a multiple of the V2xGnMainFunctionPeriod

**Link time** –

**Post-build time** –

<span id="page-47-5"></span>**[ECUC\_V2xGn\_00012] Definition of EcucIntegerParamDef V2xGnItsGnPaiInter-**

**Description** Distance related to the confidence interval for latitude and longitude [m]. Used to

5

48 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-47-4"></span>determine the PAI.

**Size** d

c

c

**val** d

**Parameter Name** V2xGnItsGnMaxSduSize

**Type** EcucIntegerParamDef

**Description** Maximum size of GN-SDU in [Byte].

**Parameter Name** V2xGnItsGnMinUpdateFrequencyEPV

**Description** Minimum update frequency of ego position vector (EPV) in [s].

**Parent Container** [V2xGnGeneral](#page-44-1)

**Range** 0 .. 65535 **Default value** 1398 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-44-1)

**Range** [0 .. 65535]

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnPaiInterval **Parent Container** [V2xGnGeneral](#page-44-1)

**Type** EcucIntegerParamDef

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Range** 0 .. 100

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**FrequencyEPV** d

<span id="page-48-2"></span>GN packets that are not correctly verified and decrypted can be passed to the upper protocol

Received GN packets that are not correctly verified and decrypted are always dropped.

entity for further processing.

4

<span id="page-48-1"></span>**[ECUC\_V2xGn\_00008] Definition of EcucIntegerParamDef V2xGnItsGnProtocol**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-48-3"></span>**[ECUC\_V2xGn\_00017] Definition of EcucEnumerationParamDef V2xGnItsGnSn**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-48-0"></span>**Post-build time** –

**Description** GeoNetworking protocol version as defined in Annex H of [14]

**Pre-compile time** X All Variants

**Default value** 80 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnProtocolVersion

**Parent Container** [V2xGnGeneral](#page-44-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**DecapResultHandling** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnGeneral](#page-44-1)

**Parameter Name** V2xGnItsGnSnDecapResultHandling

**Type** EcucEnumerationParamDef

**Description** Indicates the handling of the V2xM\_ReqDecap result code.

HANDLING

HANDLING

V2XGN\_NON\_STRICT\_SEC\_

**Link time** –

**Post-build time** –

49 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2XGN\_STRICT\_SEC\_

**Value Configuration Class**

c

c

**Range**

c

**Version** d

<span id="page-49-1"></span>**[ECUC\_V2xGn\_00015] Definition of EcucEnumerationParamDef V2xGnItsGnSta-**

**Description** Station Type used in GeoNetworking protocol, RoadSideUnit (15) not supported by

–

V2XFAC\_ST\_BUS – V2XFAC\_ST\_CYCLIST – V2XFAC\_ST\_HEAVYTRUCK – V2XFAC\_ST\_LIGHTTRUCK – V2XFAC\_ST\_MOPED – V2XFAC\_ST\_MOTORCYCLE – V2XFAC\_ST\_PASSENGERCAR – V2XFAC\_ST\_PEDESTRIAN –

V2XFAC\_ST\_TRAILER – V2XFAC\_ST\_TRAM –

V2XFAC\_ST\_UNKNOWN –

**Link time** –

<span id="page-49-2"></span>**Post-build time** –

<span id="page-49-3"></span>**[ECUC\_V2xGn\_00018] Definition of EcucFloatParamDef V2xGnMainFunctionPe-**

**Description** Specifies the period of main function V2xGn\_MainFunction in seconds. V2xGn does not require this information but the BSW scheduler.

**Link time** –

**Post-build time** –

50 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**tionType** d

**Range**

c

c

**riod** d

**Parameter Name** V2xGnItsGnStationType

**Type** EcucEnumerationParamDef

<span id="page-49-0"></span>AUTOSAR.

V2XFAC\_ST\_ SPECIALVEHICLES

**Parent Container** [V2xGnGeneral](#page-44-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xGnMainFunctionPeriod

**Parent Container** [V2xGnGeneral](#page-44-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.001 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-50-1"></span>**[ECUC\_V2xGn\_00005] Definition of EcucBooleanParamDef V2xGnVersionInfo**

**Description** Enable/disables the API for reading the version information of the V2xGn Module.

**Link time** –

**Post-build time** –

51 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

<span id="page-50-0"></span>• true: enabled (ON) • false: disabled (OFF)

**Api** d

c

**Parameter Name** V2xGnVersionInfoApi **Parent Container** [V2xGnGeneral](#page-44-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

V2xGnItsGnLocalGnAddr: EcucIntegerParamDef

max = 18446744073709551615

V2xGnItsGnStationType: EcucEnumerationParamDef

EcucIntegerParamDef min = 0 max = 100 defaultValue = 80

> min = 0 max = 65535 defaultValue = 88

+literal

+literal

V2xGnItsGnMaxGeoNetworkingHeaderSize: EcucIntegerParamDef

> V2XGN\_NON\_STRICT\_SEC\_HANDLING: EcucEnumerationLiteralDef

V2XGN\_STRICT\_SEC\_HANDLING: EcucEnumerationLiteralDef

V2xGnDevErrorDetect: EcucBooleanParamDef defaultValue = false

min = 0

defaultValue = 1 V2xGnItsGnProtocolVersion:

+parameter

+parameter

max = 65535 V2xGnItsGnPaiInterval:

+parameter

+parameter

+parameter

V2xGnGeneral: EcucParamConfContainerDef

V2xGnVersionInfoApi: EcucBooleanParamDef defaultValue = false

EcucIntegerParamDef

V2xGnItsGnMinUpdateFrequencyEPV: EcucFloatParamDef

> V2xGnItsGnLifetimeLocTE: EcucFloatParamDef

V2xGnItsGnSnDecapResultHandling: EcucEnumerationParamDef

V2xGnMainFunctionPeriod: EcucFloatParamDef

**Figure 10.2: V2XGn\_General**

**[ECUC\_V2xGn\_00003] Definition of EcucParamConfContainerDef V2xGnBeacon**

**Description** This container contains the GeoNetworking configuration parameters related to the

52 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

V2xGnItsGnMaxSduSize: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 1398

min = 0 max = 255 defaultValue = 1

+parameter

+parameter

+parameter

+parameter

min = 0

min = 0 max = 65535 defaultValue = 20

min = 0 max = INF defaultValue = 0.001

+parameter

<span id="page-51-1"></span>beacon service.

<span id="page-51-0"></span>**10.1.4 V2xGnBeaconService**

**Parent Container** [V2xGn](#page-43-5)

**Configuration Parameters**

**Container Name** V2xGnBeaconService

**Service** d

+parameter

+parameter

**Included Parameters**

**No Included Containers**

**viceMaxJitter** d

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** V2xGnItsGnBeaconServiceMaxJitter

**Parameter Name** V2xGnItsGnBeaconServiceRetransmitTimer

**Description** Duration of Beacon service retransmit timer [s].

**Parent Container** [V2xGnBeaconService](#page-51-1)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Multiplicity** 1

**Default value** 0.75 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xGnBeaconService](#page-51-1)

**Type** EcucFloatParamDef **Range** [0.001 .. INF]

**Value Configuration Class**

**viceRetransmitTimer** d

**Multiplicity** 1

**Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

[V2xGnItsGnBeaconServiceMaxJitter](#page-52-0) 1 [\[ECUC\\_V2xGn\\_00021\]](#page-52-1) [V2xGnItsGnBeaconServiceRetransmitTimer](#page-52-2) 1 [\[ECUC\\_V2xGn\\_00020\]](#page-52-3)

<span id="page-52-1"></span>**[ECUC\_V2xGn\_00021] Definition of EcucFloatParamDef V2xGnItsGnBeaconSer-**

**Description** Maximum beacon jitter [s]. The Jitter is used for the beacon retransmission. The actual

**Pre-compile time** X All Variants

issues among GeoAdhoc routers.

**Link time** –

<span id="page-52-2"></span>**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_V2xGn\_00020] Definition of EcucFloatParamDef V2xGnItsGnBeaconSer-**

**Pre-compile time** X All Variants

dependency: shall be a multiple of the V2xGnMainFunctionPeriod.

**Link time** –

**Post-build time** –

53 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-52-0"></span>jitter value is a random number between 0 and V2xGnItsGnBeaconServiceMaxJitter. The function introduces a random component for the timer to avoid synchronization

EcucFloatParamDef

V2xGnItsGnBeaconServiceMaxJitter: EcucFloatParamDef

min = 0.001 max = INF defaultValue = 3

min = 0.001 max = INF defaultValue = 0.75

V2xGnBeaconService:

<span id="page-53-0"></span>**10.1.5 V2xGnPacketForwarding**

**Parent Container** [V2xGn](#page-43-5)

**Container Name** V2xGnPacketForwarding

<span id="page-53-1"></span>forwarding.

**Parameter Name Multiplicity ECUC ID**

[V2xGnItsGnBcForwardingPacketBufferSize](#page-54-0) 1 [\[ECUC\\_V2xGn\\_00032\]](#page-54-1) [V2xGnItsGnCbfMaxTime](#page-54-2) 1 [\[ECUC\\_V2xGn\\_00029\]](#page-54-3) [V2xGnItsGnCbfMinTime](#page-54-4) 1 [\[ECUC\\_V2xGn\\_00028\]](#page-54-5) [V2xGnItsGnCbfPacketBufferSize](#page-55-0) 1 [\[ECUC\\_V2xGn\\_00033\]](#page-55-1) [V2xGnItsGnDefaultHopLimit](#page-55-2) 1 [\[ECUC\\_V2xGn\\_00022\]](#page-55-3) [V2xGnItsGnDefaultMaxCommunicationRange](#page-56-0) 1 [\[ECUC\\_V2xGn\\_00030\]](#page-56-1) [V2xGnItsGnDefaultPacketLifetime](#page-56-2) 1 [\[ECUC\\_V2xGn\\_00024\]](#page-56-3) [V2xGnItsGnDefaultTrafficClass](#page-56-4) 1 [\[ECUC\\_V2xGn\\_00034\]](#page-56-5) [V2xGnItsGnDplLength](#page-57-0) 1 [\[ECUC\\_V2xGn\\_00035\]](#page-57-1) [V2xGnItsGnGeoAreaLineForwardingUsed](#page-57-2) 1 [\[ECUC\\_V2xGn\\_00031\]](#page-57-3) [V2xGnItsGnMaxGeoAreaSize](#page-58-0) 1 [\[ECUC\\_V2xGn\\_00027\]](#page-58-1) [V2xGnItsGnMaxPacketDataRate](#page-58-2) 1 [\[ECUC\\_V2xGn\\_00025\]](#page-58-3) [V2xGnItsGnMaxPacketDataRateEmaBeta](#page-58-4) 1 [\[ECUC\\_V2xGn\\_00026\]](#page-58-5) [V2xGnItsGnMaxPacketLifetime](#page-59-0) 1 [\[ECUC\\_V2xGn\\_00023\]](#page-59-1)

**Forwarding** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

EcucParamConfContainerDef V2xGnItsGnBeaconServiceRetransmitTimer:

+parameter

+parameter

**Figure 10.3: V2xGn\_BeaconService**

**[ECUC\_V2xGn\_00004] Definition of EcucParamConfContainerDef V2xGnPacket**

**Description** This container contains the GeoNetworking configuration parameters related to packet

54 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-54-1"></span>**[ECUC\_V2xGn\_00032] Definition of EcucIntegerParamDef V2xGnItsGnBcFor-**

<span id="page-54-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-54-3"></span>**[ECUC\_V2xGn\_00029] Definition of EcucFloatParamDef V2xGnItsGnCbfMax**

**Description** Maximum duration a GeoNetworking packet shall be buffered in the CBF packet buffer

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-54-5"></span>**[ECUC\_V2xGn\_00028] Definition of EcucFloatParamDef V2xGnItsGnCbfMinTime**

**Description** Minimum duration a GeoNetworking packet shall be buffered in the CBF packet buffer

<span id="page-54-4"></span>5

55 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**wardingPacketBufferSize** d

**Multiplicity** 1

**Value Configuration Class**

c

c

d

**Time** d

**Default value** 1024000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.001 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** ]0 .. INF[

**Parameter Name** V2xGnItsGnCbfMinTime **Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucFloatParamDef

[s]

**Parameter Name** V2xGnItsGnCbfMaxTime **Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucFloatParamDef

<span id="page-54-2"></span>[s]

**Parameter Name** V2xGnItsGnBcForwardingPacketBufferSize

**Description** Size of BC forwarding packet buffer [Byte].

**Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

4

<span id="page-55-1"></span>**[ECUC\_V2xGn\_00033] Definition of EcucIntegerParamDef V2xGnItsGnCbfPacket**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-55-2"></span>**Post-build time** –

**Description** Default hop limit indicating the maximum number of hops a packet travels.

**Link time** –

**Post-build time** –

56 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-55-3"></span>**[ECUC\_V2xGn\_00022] Definition of EcucIntegerParamDef V2xGnItsGnDefault**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-55-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Default value** 0.001 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** 256000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 10 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnDefaultHopLimit **Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucIntegerParamDef

**Parameter Name** V2xGnItsGnCbfPacketBufferSize **Parent Container** [V2xGnPacketForwarding](#page-53-1) **Description** Size of CBF packet buffer [Byte]

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

c

c

c

**HopLimit** d

**BufferSize** d

<span id="page-56-1"></span>**[ECUC\_V2xGn\_00030] Definition of EcucIntegerParamDef V2xGnItsGnDefault**

<span id="page-56-0"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-56-2"></span>**Post-build time** –

<span id="page-56-3"></span>**[ECUC\_V2xGn\_00024] Definition of EcucFloatParamDef V2xGnItsGnDefault**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-56-5"></span>**[ECUC\_V2xGn\_00034] Definition of EcucIntegerParamDef V2xGnItsGnDefault**

<span id="page-56-4"></span>5

57 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**MaxCommunicationRange** d

**Multiplicity** 1

**Value Configuration Class**

**PacketLifetime** d

**Multiplicity** 1

**Value Configuration Class**

**TrafficClass** d

c

c

**Range** 0 .. 65535 **Default value** 1000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnDefaultPacketLifetime

**Parent Container** [V2xGnPacketForwarding](#page-53-1) **Description** Default packet lifetime [s].

**Type** EcucFloatParamDef

**Range** [0 .. 6300] **Default value** 60 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255 **Default value** 0

**Parameter Name** V2xGnItsGnDefaultTrafficClass **Parent Container** [V2xGnPacketForwarding](#page-53-1) **Description** Forwarding: Default traffic class

**Type** EcucIntegerParamDef

**Parameter Name** V2xGnItsGnDefaultMaxCommunicationRange

**Description** Default theoretical maximum communication range [m]

**Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucIntegerParamDef

4

<span id="page-57-1"></span>**[ECUC\_V2xGn\_00035] Definition of EcucIntegerParamDef V2xGnItsGnDplLength**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-57-0"></span>**Post-build time** –

**Description** Length of Duplicate Packet List (DPL) per source (clause A.2 of [18])

**Link time** –

**Post-build time** –

<span id="page-57-3"></span>**[ECUC\_V2xGn\_00031] Definition of EcucBooleanParamDef V2xGnItsGnGeoArea**

**Description** Forwarding of GBC/GAC packet if GeoAdhoc router is located outside the destination

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

58 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 8 **Post-Build Variant Value** false

**Value Configuration Class**

**LineForwardingUsed** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnGeoAreaLineForwardingUsed

<span id="page-57-2"></span>GeoArea.

• true: enabled (ON) • false: disabled (OFF)

**Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnDplLength **Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

d

c

c

<span id="page-58-0"></span>geographical area size exceeds the maximum value, the GeoNetworking packet shall

<span id="page-58-2"></span>data rate a of a GeoAdhoc router exceeds the value, packets from this GeoAdhoc

<span id="page-58-1"></span>**[ECUC\_V2xGn\_00027] Definition of EcucIntegerParamDef V2xGnItsGnMaxGeo**

not be sent (source) and not be forwarded (forwarder).

**Pre-compile time** X All Variants

**Description** Maximum size of the geographical area for a GBC and GAC packet [km2]. If the

**Link time** –

**Post-build time** –

<span id="page-58-3"></span>**[ECUC\_V2xGn\_00025] Definition of EcucIntegerParamDef V2xGnItsGnMax**

**Description** Maximum packet data rate for a GeoAdhoc router [Byte/s]. If the mean (EMA) packet

**Pre-compile time** X All Variants

router (source or sender) are not forwarded.

**Link time** –

**Post-build time** –

<span id="page-58-5"></span>**[ECUC\_V2xGn\_00026] Definition of EcucFloatParamDef V2xGnItsGnMaxPacket**

**Description** Weight factor for the Exponential Moving Average of the packet data rate PDR in

<span id="page-58-4"></span>5

59 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**AreaSize** d

**Multiplicity** 1

**Default value** 80 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xGnItsGnMaxPacketDataRate **Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Parameter Name** V2xGnItsGnMaxPacketDataRateEmaBeta

percent.

**Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**PacketDataRate** d

**Multiplicity** 1

**Value Configuration Class**

**DataRateEmaBeta** d

**Multiplicity** 1

**Default value** 100000 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Parameter Name** V2xGnItsGnMaxGeoAreaSize **Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

4

**Link time** –

<span id="page-59-0"></span>**Post-build time** –

<span id="page-59-1"></span>**[ECUC\_V2xGn\_00023] Definition of EcucFloatParamDef V2xGnItsGnMaxPacket**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

60 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Type** EcucFloatParamDef

**Range** ]0 .. 1] **Default value** 0.9 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** V2xGnItsGnMaxPacketLifetime **Parent Container** [V2xGnPacketForwarding](#page-53-1)

**Type** EcucFloatParamDef

**Range** [0 .. 6300] **Default value** 600 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Upper limit of the maximum lifetime [s]

**Value Configuration Class**

c

c

**Lifetime** d

min = 0

min = 0 max = 65535 defaultValue = 8 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 0 max = 255 defaultValue = 0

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

61 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

min = 0 max = 255 defaultValue = 10

+parameter

+parameter

+parameter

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

defaultValue = 0.9 max = 1 min = 0

defaultValue = 80

min = 0 max = INF defaultValue = 0.001

min = 0 max = INF defaultValue = 0.001

min = 0 max = 65535 defaultValue = 1000

min = 0

+parameter

defaultValue = false

defaultValue = 1024000

V2xGnPacketForwarding: EcucParamConfContainerDef AUTOSAR CP R24-11

V2xGnItsGnCbfPacketBufferSize: EcucIntegerParamDef

> V2xGnItsGnDplLength: EcucIntegerParamDef

V2xGnItsGnDefaultTrafficClass: EcucIntegerParamDef

EthIf via LSduR. It consumes meta data items of the types

the EthIf via LSduR. It produces meta data items of the type

BROADCAST\_8 and ETHERNET\_MAC\_64.

<span id="page-61-4"></span>**[ECUC\_V2xGn\_00036] Definition of EcucParamConfContainerDef V2xGnConfig**

**Description** This container contains the configuration parameters and sub containers of the V2xGn

[V2xGnRxPdu](#page-62-1) 1 Represents the received PDU. This PDU is usually linked to the

[V2xGnTxPdu](#page-63-1) 1 Represents the transmitted PDU. This PDU is usually linked to

<span id="page-61-3"></span>**[ECUC\_V2xGn\_00019] Definition of EcucReferenceDef V2xGnEthIfRef** d

**Description** This represents the reference to the Ethernet interface taken to transmit the

**Link time** –

**Post-build time** –

62 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

<span id="page-61-2"></span>V2X-Packets to.

**Type** Symbolic name reference to EthIfController

**Tags:** atp.Status=draft

ETHERNET\_MAC\_64. **Tags:** atp.Status=draft

<span id="page-61-0"></span>**10.1.6 V2xGnConfig**

**Container Name** V2xGnConfig **Parent Container** [V2xGn](#page-43-5)

**Parameter Name** V2xGnEthIfRef **Parent Container** [V2xGnConfig](#page-61-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-61-1"></span>module.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[V2xGnEthIfRef](#page-61-2) 1 [\[ECUC\\_V2xGn\\_00019\]](#page-61-3)

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

d

c

c

<span id="page-62-4"></span>**[ECUC\_V2xGn\_00037] Definition of EcucParamConfContainerDef V2xGnRxPdu**

**Description** Represents the received PDU. This PDU is usually linked to the EthIf via LSduR. It

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** PDU identifier used for RxIndication from LSduR.

withAuto = true

<span id="page-62-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

63 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

[V2xGnRxPduId](#page-62-2) 1 [\[ECUC\\_V2xGn\\_00039\]](#page-62-3) [V2xGnRxPduRef](#page-63-2) 1 [\[ECUC\\_V2xGn\\_00038\]](#page-63-3)

<span id="page-62-3"></span>**[ECUC\_V2xGn\_00039] Definition of EcucIntegerParamDef V2xGnRxPduId**

<span id="page-62-1"></span>consumes meta data items of the types BROADCAST\_8 and ETHERNET\_MAC\_64.

<span id="page-62-0"></span>**10.1.7 V2xGnRxPdu**

**Container Name** V2xGnRxPdu **Parent Container** [V2xGnConfig](#page-61-1)

**Parameter Name** V2xGnRxPduId **Parent Container** [V2xGnRxPdu](#page-62-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

d

c

d

c

<span id="page-63-3"></span>**[ECUC\_V2xGn\_00038] Definition of EcucReferenceDef V2xGnRxPduRef**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-63-4"></span>**[ECUC\_V2xGn\_00040] Definition of EcucParamConfContainerDef V2xGnTxPdu**

**Description** Represents the transmitted PDU. This PDU is usually linked to the EthIf via LSduR. It

64 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[V2xGnTxPduId](#page-64-1) 1 [\[ECUC\\_V2xGn\\_00041\]](#page-64-2) [V2xGnTxPduRef](#page-64-3) 1 [\[ECUC\\_V2xGn\\_00042\]](#page-64-4)

<span id="page-63-1"></span>produces meta data items of the type ETHERNET\_MAC\_64.

<span id="page-63-2"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** V2xGnRxPduRef **Parent Container** [V2xGnRxPdu](#page-62-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** V2xGnTxPdu **Parent Container** [V2xGnConfig](#page-61-1)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-63-0"></span>**10.1.8 V2xGnTxPdu**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

d

c

d

c

<span id="page-64-2"></span>**[ECUC\_V2xGn\_00041] Definition of EcucIntegerParamDef V2xGnTxPduId**

**Description** PDU identifier used for TxConfirmation from LSduR.

withAuto = true

<span id="page-64-1"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-64-4"></span>**[ECUC\_V2xGn\_00042] Definition of EcucReferenceDef V2xGnTxPduRef**

<span id="page-64-3"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in the General Specification

65 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

*Status:* DRAFT

**Parameter Name** V2xGnTxPduId **Parent Container** [V2xGnTxPdu](#page-63-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** V2xGnTxPduRef **Parent Container** [V2xGnTxPdu](#page-63-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-64-0"></span>**10.2 Published Information**

on Basic Software modules [\[12\]](#page-9-13).

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

d

c

d

c

<span id="page-65-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_V2X\_00451, SRS\_V2X\_00322, SRS\_V2X\_00242, [SRS\\_V2X\\_-](#page-14-4) [00391,](#page-14-4) SRS\_V2X\_00232, SRS\_V2X\_00245

*Upstream requirements:* SRS\_V2X\_00711, SRS\_V2X\_00291, SRS\_V2X\_00318, SRS\_V2X\_-

*Upstream requirements:* SRS\_V2X\_00405, SRS\_V2X\_00413, SRS\_V2X\_00163, SRS\_V2X\_-

*Upstream requirements:* SRS\_V2X\_00190, SRS\_V2X\_00193, SRS\_V2X\_00207, SRS\_V2X\_-

dThis requirement references all not applicable other requirements from SRS V2Xc

66 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

00412, SRS\_V2X\_00407, SRS\_V2X\_00406, SRS\_V2X\_00184, SRS\_-

00214, SRS\_V2X\_00693, SRS\_V2X\_00189, SRS\_V2X\_00323, SRS\_-

dThis requirement references all not applicable access layer requirementsc

dThis requirement references all not applicable facility layer requirementsc

dThis requirement references all not applicable security requirementsc

00741, SRS\_V2X\_00301

V2X\_00174

V2X\_00511

<span id="page-65-1"></span>**[SWS\_V2xGn\_NA\_00001]**

<span id="page-65-2"></span>**[SWS\_V2xGn\_NA\_00002]**

<span id="page-65-3"></span>**[SWS\_V2xGn\_NA\_00003]**

<span id="page-65-4"></span>**[SWS\_V2xGn\_NA\_00004]**

<span id="page-66-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**TOSAR R24-11.**

**Number Heading**

[\[ECUC\\_V2xGn\\_-](#page-61-4)

[\[ECUC\\_V2xGn\\_-](#page-62-4)

[\[ECUC\\_V2xGn\\_-](#page-63-3)

[\[ECUC\\_V2xGn\\_-](#page-62-3)

[\[ECUC\\_V2xGn\\_-](#page-63-4)

[\[ECUC\\_V2xGn\\_-](#page-64-2)

[\[ECUC\\_V2xGn\\_-](#page-64-4)

[\[SWS\\_V2xGn\\_00150\]](#page-37-4)

[00036\]](#page-61-4)

[00037\]](#page-62-4)

[00038\]](#page-63-3)

[00039\]](#page-62-3)

[00040\]](#page-63-4)

[00041\]](#page-64-2)

[00042\]](#page-64-4)

<span id="page-66-2"></span>**B.1.1 Added Specification Items in R24-11**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-66-1"></span>**B.1 Specification Item History of this document compared to AU-**

Definition of EcucParamConfContainerDef V2xGnConfig

Definition of EcucParamConfContainerDef V2xGnRxPdu

Definition of EcucParamConfContainerDef V2xGnTxPdu

Definition of EcucReferenceDef V2xGnRxPduRef

Definition of EcucIntegerParamDef V2xGnRxPduId

Definition of EcucIntegerParamDef V2xGnTxPduId

Definition of EcucReferenceDef V2xGnTxPduRef

[\[SWS\\_V2xGn\\_00136\]](#page-19-4) Usage of LSduR\_V2xGnTransmit() in context of [V2xGn\\_Transmit\(\)](#page-32-2)

[\[SWS\\_V2xGn\\_00137\]](#page-20-3) Transmission request with direct data provision [\[SWS\\_V2xGn\\_00138\]](#page-21-0) Meta data handling while containing headers [\[SWS\\_V2xGn\\_00139\]](#page-21-1) Meta data handling while not containing headers

[\[SWS\\_V2xGn\\_00141\]](#page-22-2) Reception parameters derived from meta data items

[\[SWS\\_V2xGn\\_00147\]](#page-25-3) Error report for aborting the transmission request

[\[SWS\\_V2xGn\\_00149\]](#page-36-1) Development error handling for invalid [PduInfoPtr](#page-35-3)

[\[SWS\\_V2xGn\\_00148\]](#page-33-2) Return value if LSduR\_V2xGnTransmit() reports E\_NOT\_OK

while V2XGn module is in uninitialized state 5

67 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

Development Error handling if [V2xGn\\_TxConfirmation\(\)](#page-35-2) is indicated

[\[SWS\\_V2xGn\\_00140\]](#page-22-1) Reception parameters derived from PDU

[\[SWS\\_V2xGn\\_00143\]](#page-23-3) Transmission PDU states [\[SWS\\_V2xGn\\_00144\]](#page-24-2) Starting transmission request [\[SWS\\_V2xGn\\_00145\]](#page-24-3) Finishing transmission request [\[SWS\\_V2xGn\\_00146\]](#page-24-4) Aborting transmission request

4

**Table B.1: Added Specification Items in R24-11**

Definition of EcucParamConfContainerDef V2xGnGeneral

Definition of EcucReferenceDef V2xGnEthIfRef

**Table B.2: Changed Specification Items in R24-11**

**Table B.3: Deleted Specification Items in R24-11**

68 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[\[SWS\\_V2xGn\\_91000\]](#page-25-7) Definiton of runtime errors in module V2xGn

<span id="page-67-0"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-67-1"></span>**B.1.3 Deleted Specification Items in R24-11**

**Number Heading**

[\[SWS\\_V2xGn\\_91001\]](#page-35-4) Definition of callback function V2xGn\_RxIndication [\[SWS\\_V2xGn\\_91002\]](#page-36-4) Definition of callback function V2xGn\_TxConfirmation

Definition of EcucModuleDef V2xGn

[\[SWS\\_V2xGn\\_00076\]](#page-38-1) Definition of mandatory interfaces required by module V2xGn

[\[SWS\\_V2xGn\\_00042\]](#page-26-2) Definition of imported datatypes of module V2xGn

[SWS\_V2xGn\_00071] Definition of callback function V2xGn\_RxIndication

**Number Heading**

**Number Heading**

[\[ECUC\\_V2xGn\\_-](#page-43-6)

[\[ECUC\\_V2xGn\\_-](#page-44-2)

[\[ECUC\\_V2xGn\\_-](#page-61-3)

[\[SWS\\_V2xGn\\_00035\]](#page-19-5)

[\[SWS\\_V2xGn\\_00082\]](#page-18-5) [\[SWS\\_V2xGn\\_00098\]](#page-32-3) [\[SWS\\_V2xGn\\_00105\]](#page-36-3)

[00001\]](#page-43-6)

[00002\]](#page-44-2)

[00019\]](#page-61-3)

<span id="page-68-0"></span>**B.2 Constraint Item History of this document compared to AU-**

Reception PDU constraint for keeping the local buffer

**Table B.4: Added Constraints in R24-11**

<span id="page-68-4"></span>**B.3 Specification Item History of this document compared to AU-**

5

69 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**TOSAR R24-11.**

**Number Heading**

[\[SWS\\_-](#page-22-3) [V2xGn\\_-](#page-22-3) [CONSTR\\_-](#page-22-3) [00142\]](#page-22-3)

none

none

<span id="page-68-1"></span>**B.2.1 Added Constraints in R24-11**

<span id="page-68-2"></span>**B.2.2 Changed Constraints in R24-11**

<span id="page-68-3"></span>**B.2.3 Deleted Constraints in R24-11**

**TOSAR R23-11.**

**Number Heading**

[\[SWS\\_V2xGn\\_00012\]](#page-15-3) [\[SWS\\_V2xGn\\_00013\]](#page-15-8) [\[SWS\\_V2xGn\\_00020\]](#page-16-6) [\[SWS\\_V2xGn\\_00022\]](#page-16-7) [\[SWS\\_V2xGn\\_00023\]](#page-17-4) [\[SWS\\_V2xGn\\_00026\]](#page-17-2) [\[SWS\\_V2xGn\\_00028\]](#page-17-3) [\[SWS\\_V2xGn\\_00034\]](#page-18-6) [\[SWS\\_V2xGn\\_00035\]](#page-19-5) [\[SWS\\_V2xGn\\_00038\]](#page-22-4) [\[SWS\\_V2xGn\\_00039\]](#page-22-5)

<span id="page-68-5"></span>**B.3.1 Added Specification Items in R23-11**

4

[\[SWS\\_V2xGn\\_00041\]](#page-25-8) Definiton of development errors in module V2xGn [\[SWS\\_V2xGn\\_00042\]](#page-26-2) Definition of imported datatypes of module V2xGn [\[SWS\\_V2xGn\\_00063\]](#page-27-7) Definition of datatype V2xGn\_TxParamsType

[\[SWS\\_V2xGn\\_00069\]](#page-28-7) Definition of API function V2xGn\_GetVersionInfo

[SWS\_V2xGn\_00071] Definition of callback function V2xGn\_RxIndication

[\[SWS\\_V2xGn\\_00075\]](#page-37-6) Definition of scheduled function V2xGn\_MainFunction [\[SWS\\_V2xGn\\_00076\]](#page-38-1) Definition of mandatory interfaces in module V2xGn [\[SWS\\_V2xGn\\_00077\]](#page-39-0) Definition of optional interfaces in module V2xGn

[\[SWS\\_V2xGn\\_00072\]](#page-29-4) Definition of API function V2xGn\_V2xM\_PreparePseudonymChange

[\[SWS\\_V2xGn\\_00111\]](#page-30-3) Definition of API function V2xGn\_V2xM\_CommitPseudonymChange

[\[SWS\\_V2xGn\\_00118\]](#page-33-7) Definition of callback function V2xGn\_V2xM\_EncapConfirmation

[\[SWS\\_V2xGn\\_00122\]](#page-34-4) Definition of callback function V2xGn\_V2xM\_DecapConfirmation

5

70 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[\[SWS\\_V2xGn\\_00070\]](#page-32-4) Definition of API function V2xGn\_Transmit

[\[SWS\\_V2xGn\\_00068\]](#page-28-6) Definition of API function V2xGn\_Init

**Number Heading**

[\[SWS\\_V2xGn\\_00078\]](#page-43-4) [\[SWS\\_V2xGn\\_00081\]](#page-17-5) [\[SWS\\_V2xGn\\_00082\]](#page-18-5) [\[SWS\\_V2xGn\\_00083\]](#page-18-7) [\[SWS\\_V2xGn\\_00084\]](#page-22-6) [\[SWS\\_V2xGn\\_00090\]](#page-29-5) [\[SWS\\_V2xGn\\_00091\]](#page-29-1) [\[SWS\\_V2xGn\\_00092\]](#page-29-6) [\[SWS\\_V2xGn\\_00093\]](#page-29-7) [\[SWS\\_V2xGn\\_00095\]](#page-32-5) [\[SWS\\_V2xGn\\_00096\]](#page-32-6) [\[SWS\\_V2xGn\\_00098\]](#page-32-3) [\[SWS\\_V2xGn\\_00099\]](#page-33-4) [\[SWS\\_V2xGn\\_00100\]](#page-33-5) [\[SWS\\_V2xGn\\_00101\]](#page-33-6) [\[SWS\\_V2xGn\\_00103\]](#page-35-5) [\[SWS\\_V2xGn\\_00104\]](#page-35-6) [\[SWS\\_V2xGn\\_00105\]](#page-36-3)

[\[SWS\\_V2xGn\\_00112\]](#page-30-1) [\[SWS\\_V2xGn\\_00113\]](#page-30-4) [\[SWS\\_V2xGn\\_00115\]](#page-31-1) [\[SWS\\_V2xGn\\_00116\]](#page-31-3)

[\[SWS\\_V2xGn\\_00119\]](#page-34-2) [\[SWS\\_V2xGn\\_00120\]](#page-34-3)

[\[SWS\\_V2xGn\\_00123\]](#page-34-5)

4

5

71 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

[\[SWS\\_V2xGn\\_00126\]](#page-31-4) Definition of API function V2xGn\_V2xM\_AbortPseudonymChange

**Number Heading**

[\[SWS\\_V2xGn\\_00124\]](#page-35-7)

[\[SWS\\_V2xGn\\_00127\]](#page-23-4) [\[SWS\\_V2xGn\\_00128\]](#page-20-4) [\[SWS\\_V2xGn\\_00129\]](#page-17-6) [\[SWS\\_V2xGn\\_00130\]](#page-15-9) [\[SWS\\_V2xGn\\_00131\]](#page-23-5) [\[SWS\\_V2xGn\\_00133\]](#page-28-8) [\[SWS\\_V2xGn\\_00134\]](#page-24-5) [\[SWS\\_V2xGn\\_00135\]](#page-19-6) [\[SWS\\_V2xGn\\_00269\]](#page-17-1) [\[SWS\\_V2xGn\\_20169\]](#page-18-2) [\[SWS\\_V2xGn\\_20181\]](#page-23-1) [\[SWS\\_V2xGn\\_20250\]](#page-15-5) [\[SWS\\_V2xGn\\_20251\]](#page-15-2) [\[SWS\\_V2xGn\\_20252\]](#page-15-6) [\[SWS\\_V2xGn\\_20255\]](#page-15-7) [\[SWS\\_V2xGn\\_20258\]](#page-16-4) [\[SWS\\_V2xGn\\_20259\]](#page-16-3) [\[SWS\\_V2xGn\\_20260\]](#page-19-0) [\[SWS\\_V2xGn\\_20262\]](#page-19-1) [\[SWS\\_V2xGn\\_20263\]](#page-19-2) [\[SWS\\_V2xGn\\_20264\]](#page-19-3) [\[SWS\\_V2xGn\\_20265\]](#page-20-0) [\[SWS\\_V2xGn\\_20266\]](#page-18-3) [\[SWS\\_V2xGn\\_20267\]](#page-18-4) [\[SWS\\_V2xGn\\_20268\]](#page-23-2) [\[SWS\\_V2xGn\\_20270\]](#page-20-1) [\[SWS\\_V2xGn\\_20401\]](#page-20-2) [\[SWS\\_V2xGn\\_20414\]](#page-15-4) [\[SWS\\_V2xGn\\_20416\]](#page-16-5) [\[SWS\\_V2xGn\\_NA\\_-](#page-65-1)

[00001\]](#page-65-1)

[00002\]](#page-65-2)

[00003\]](#page-65-3)

[\[SWS\\_V2xGn\\_NA\\_-](#page-65-2)

[\[SWS\\_V2xGn\\_NA\\_-](#page-65-3)

4

**Table B.5: Added Specification Items in R23-11**

<span id="page-71-2"></span>**B.4 Specification Item History of this document compared to AU-**

5

72 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Number Heading**

<span id="page-71-0"></span>**B.3.2 Changed Specification Items in R23-11**

<span id="page-71-1"></span>**B.3.3 Deleted Specification Items in R23-11**

<span id="page-71-3"></span>**B.4.1 Added Specification Items in R22-11**

**TOSAR R22-11.**

**Number Heading**

[\[SWS\\_V2xGn\\_00012\]](#page-15-3) [\[SWS\\_V2xGn\\_00013\]](#page-15-8) [\[SWS\\_V2xGn\\_00020\]](#page-16-6) [\[SWS\\_V2xGn\\_00022\]](#page-16-7) [\[SWS\\_V2xGn\\_00023\]](#page-17-4) [\[SWS\\_V2xGn\\_00026\]](#page-17-2) [\[SWS\\_V2xGn\\_00028\]](#page-17-3) [\[SWS\\_V2xGn\\_00034\]](#page-18-6) [\[SWS\\_V2xGn\\_00035\]](#page-19-5) [SWS\_V2xGn\_00036] [\[SWS\\_V2xGn\\_00038\]](#page-22-4) [\[SWS\\_V2xGn\\_00039\]](#page-22-5) [\[SWS\\_V2xGn\\_00041\]](#page-25-8) [\[SWS\\_V2xGn\\_00042\]](#page-26-2) [\[SWS\\_V2xGn\\_00063\]](#page-27-7) [\[SWS\\_V2xGn\\_00068\]](#page-28-6) [\[SWS\\_V2xGn\\_00069\]](#page-28-7)

[\[SWS\\_V2xGn\\_NA\\_-](#page-65-4)

[00004\]](#page-65-4)

none

none

4

5

73 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Number Heading**

[\[SWS\\_V2xGn\\_00070\]](#page-32-4) [SWS\_V2xGn\_00071] [\[SWS\\_V2xGn\\_00072\]](#page-29-4) [SWS\_V2xGn\_00074] [\[SWS\\_V2xGn\\_00075\]](#page-37-6) [\[SWS\\_V2xGn\\_00076\]](#page-38-1) [\[SWS\\_V2xGn\\_00077\]](#page-39-0) [\[SWS\\_V2xGn\\_00078\]](#page-43-4) [\[SWS\\_V2xGn\\_00081\]](#page-17-5) [\[SWS\\_V2xGn\\_00082\]](#page-18-5) [\[SWS\\_V2xGn\\_00083\]](#page-18-7) [\[SWS\\_V2xGn\\_00084\]](#page-22-6) [\[SWS\\_V2xGn\\_00090\]](#page-29-5) [\[SWS\\_V2xGn\\_00091\]](#page-29-1) [\[SWS\\_V2xGn\\_00092\]](#page-29-6) [\[SWS\\_V2xGn\\_00093\]](#page-29-7) [\[SWS\\_V2xGn\\_00095\]](#page-32-5) [\[SWS\\_V2xGn\\_00096\]](#page-32-6) [\[SWS\\_V2xGn\\_00098\]](#page-32-3) [\[SWS\\_V2xGn\\_00099\]](#page-33-4) [\[SWS\\_V2xGn\\_00100\]](#page-33-5) [\[SWS\\_V2xGn\\_00101\]](#page-33-6) [\[SWS\\_V2xGn\\_00103\]](#page-35-5) [\[SWS\\_V2xGn\\_00104\]](#page-35-6) [\[SWS\\_V2xGn\\_00105\]](#page-36-3) [SWS\_V2xGn\_00107] [\[SWS\\_V2xGn\\_00111\]](#page-30-3) [\[SWS\\_V2xGn\\_00112\]](#page-30-1) [\[SWS\\_V2xGn\\_00113\]](#page-30-4) [\[SWS\\_V2xGn\\_00115\]](#page-31-1) [\[SWS\\_V2xGn\\_00116\]](#page-31-3) [\[SWS\\_V2xGn\\_00118\]](#page-33-7) [\[SWS\\_V2xGn\\_00119\]](#page-34-2) [\[SWS\\_V2xGn\\_00120\]](#page-34-3) [\[SWS\\_V2xGn\\_00122\]](#page-34-4) [\[SWS\\_V2xGn\\_00123\]](#page-34-5) [\[SWS\\_V2xGn\\_00124\]](#page-35-7) [\[SWS\\_V2xGn\\_00126\]](#page-31-4) [\[SWS\\_V2xGn\\_00127\]](#page-23-4)

4

**Table B.6: Added Specification Items in R22-11**

74 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

**Number Heading**

[\[SWS\\_V2xGn\\_00128\]](#page-20-4) [\[SWS\\_V2xGn\\_00129\]](#page-17-6) [\[SWS\\_V2xGn\\_00130\]](#page-15-9) [\[SWS\\_V2xGn\\_00131\]](#page-23-5) [\[SWS\\_V2xGn\\_00133\]](#page-28-8) [\[SWS\\_V2xGn\\_00134\]](#page-24-5) [\[SWS\\_V2xGn\\_00269\]](#page-17-1) [\[SWS\\_V2xGn\\_20169\]](#page-18-2) [\[SWS\\_V2xGn\\_20181\]](#page-23-1) [\[SWS\\_V2xGn\\_20250\]](#page-15-5) [\[SWS\\_V2xGn\\_20251\]](#page-15-2) [\[SWS\\_V2xGn\\_20252\]](#page-15-6) [\[SWS\\_V2xGn\\_20255\]](#page-15-7) [\[SWS\\_V2xGn\\_20258\]](#page-16-4) [\[SWS\\_V2xGn\\_20259\]](#page-16-3) [\[SWS\\_V2xGn\\_20260\]](#page-19-0) [\[SWS\\_V2xGn\\_20262\]](#page-19-1) [\[SWS\\_V2xGn\\_20263\]](#page-19-2) [\[SWS\\_V2xGn\\_20264\]](#page-19-3) [\[SWS\\_V2xGn\\_20265\]](#page-20-0) [\[SWS\\_V2xGn\\_20266\]](#page-18-3) [\[SWS\\_V2xGn\\_20267\]](#page-18-4) [\[SWS\\_V2xGn\\_20268\]](#page-23-2) [\[SWS\\_V2xGn\\_20270\]](#page-20-1) [\[SWS\\_V2xGn\\_20401\]](#page-20-2) [\[SWS\\_V2xGn\\_20414\]](#page-15-4) [\[SWS\\_V2xGn\\_20416\]](#page-16-5) [\[SWS\\_V2xGn\\_NA\\_-](#page-65-1)

[00001\]](#page-65-1)

[00002\]](#page-65-2)

[00003\]](#page-65-3)

[00004\]](#page-65-4)

none

[\[SWS\\_V2xGn\\_NA\\_-](#page-65-2)

[\[SWS\\_V2xGn\\_NA\\_-](#page-65-3)

[\[SWS\\_V2xGn\\_NA\\_-](#page-65-4)

<span id="page-73-0"></span>**B.4.2 Changed Specification Items in R22-11**

<span id="page-74-0"></span>**B.4.3 Deleted Specification Items in R22-11**

**TOSAR R22-11.**

<span id="page-74-2"></span>**B.5.1 Added Constraints in R22-11**

<span id="page-74-3"></span>**B.5.2 Changed Constraints in R22-11**

<span id="page-74-4"></span>**B.5.3 Deleted Constraints in R22-11**

<span id="page-74-1"></span>**B.5 Constraint Item History of this document compared to AU-**

75 of 75 Document ID 793: AUTOSAR\_CP\_SWS\_V2XGeoNetworking

none

none

none

none