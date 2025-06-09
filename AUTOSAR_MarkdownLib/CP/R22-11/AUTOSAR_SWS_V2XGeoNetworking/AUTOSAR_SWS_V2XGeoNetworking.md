Editorial changes to reflect the introduction of V2XDM

Scrubbing and editorial changes

 Added support for C2CCC BSP 1.3 Changed Document Status from

 Update ETSI EN 302 636-4-1 v1.3.1 Corrections on init and configuration

Corrections in Tx and Rx flows

prototype

Editorial changes

Final to published

Editorial changes

Editorial changes

Initial Release

Correction in V2xGn\_TxConfirmation

**Document Title** Specification of Vehicle-2-X

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 793

Geo Networking

1 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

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

2 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-4-0"></span>**1 Introduction and functional overview**

<span id="page-4-1"></span>assumed that the reader is familiar with this specification.

explained in sections [1.2](#page-5-0) and chapter [7](#page-15-0) of this document.

Software architecture [\[1\]](#page-7-10) is shown in [Figure 1.](#page-4-2)

stack within the AUTOSAR architecture.

**1.1 Architectural overview**

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X GeoNetworking (V2xGn).

The base for this document is the GeoNetworking specification [\[19\]](#page-8-0)[\[20\].](#page-8-1) It is

V2xGn together with Vehicle-2-X Facilities (V2xFac) [\[8\],](#page-7-3) Vehicle-2-X Basic Transport (V2xBtp) [\[9\],](#page-7-4) Vehicle-2-X Management (V2xM) [\[10\]](#page-7-5) , Vehicle-2-X Data Manager [\[26\]](#page-7-6) and AUTOSAR BSW modules Ethernet Interface (EthIf) [\[5\],](#page-7-7) Wireless Ethernet Driver (WEth) [\[11\]](#page-7-8) and Wireless Ethernet Transceiver Driver (WEthTrcv) [\[12\]](#page-7-9) forms the V2X

V2xGn provides services to and is dependent on the upper V2xBtp module and uses the services of and gets services from the lower EthIf module to realize its functions

Positioning of the V2xGn module within the AUTOSAR BSW and the Layered

<span id="page-4-2"></span>5 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Figure 1 – AUTOSAR BSW software architecture – V2xGn module scope**

<span id="page-5-0"></span>**1.2 Functional overview**

extensions for a specific ITS technology.

module.

The internal functionality of the V2xGn module should comply to the medium independent specification of the GeoNetworking protocol [\[19\]](#page-8-0) and the medium

dependent specification of the GeoNetworking protocol [\[20\],](#page-8-1) relying on ETSI ITS-G5 technology as medium. The module provides services to the upper V2xBtp module specified in [\[9\]](#page-7-4) and in order to provide its packet transport services, it relies on the lower EthIf module [\[5\].](#page-7-7) Vehicle-2-X specific data is also exchanged with the V2xM

GeoNetworking protocol is a set of network layer functionalities that enables ad hoc communication without infrastructure support using geographical positions of the communicating entities. It supports communication among individual Intelligent Transport System (ITS) station and distribution of packets in geographical areas. As GeoNetworking can be executed over different ITS technologies such as ITS-G5 and infrared, GeoNetworking specification consists of a standard for media-independent functionality [\[19\]](#page-8-0) which specifies all functions that are common to all ITS access technologies and one or more media-dependent specifications [\[20\]](#page-8-1) which includes

6 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

GN-SDU GeoNetworking Service Data Unit ITS Intelligent Transport System MAC Medium Access Control SHB Single Hop Broadcast

TSB Topologically Scoped Broadcast

contained in the AUTOSAR glossary [\[4\].](#page-7-11)

BTP Basic Transport Protocol CBF Contention-Based Forwarding

DET Default Error Tracer

GAC GeoAnycast GBC GeoBroadcast GN GeoNetworking

TC Traffic Class

*Abbreviation / Acronym:*

The following acronyms and abbreviations have a local scope and are therefore not

7 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-10"></span>[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-7-4"></span>[9] Specification of Vehicle-2-X Basic Transport AUTOSAR\_SWS\_V2XBasicTransport.pdf

<span id="page-7-5"></span>[10] Specification of Vehicle-2-X Management AUTOSAR\_SWS\_V2XManagement.pdf

<span id="page-7-8"></span>[11] Specification of Wireless Ethernet Driver

AUTOSAR\_SWS\_WirelessEthernetDriver.pdf

<span id="page-7-9"></span>[12] Specification of Wireless Ethernet Transceiver Driver

[13] Requirements on Vehicle-2-X communication AUTOSAR\_SRS\_V2XCommunications.pdf

<span id="page-7-6"></span>[26] Specification of Vehicle-2-X Data Manager AUTOSAR\_SWS\_V2XDataManager.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

ETSI EN 302 665 V1.1.1 (2010-09)

AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver.pdf

[14] Intelligent Transport Systems (ITS); Communications Architecture

AUTOSAR\_TR\_Glossary

<span id="page-7-7"></span>[5] Specification of Ethernet Interface

<span id="page-7-14"></span>[6] Specification of ECU State Manager

<span id="page-7-13"></span>[7] Specification of Default Error Tracer

<span id="page-7-3"></span>[8] Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-7-12"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents** 

<span id="page-7-11"></span>[4] Glossary

8 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

[15] Intelligent Transport Systems (ITS); Vehicular Communications;

[16] Intelligent Transport Systems (ITS); Vehicular Communications;

[17] Intelligent Transport Systems (ITS); Vehicular Communications

[18] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-8-0"></span>[19] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-8-1"></span>[20] Intelligent Transport Systems (ITS); Vehicular Communications;

between security entity and network and transport layer

between access layer and network and transport layer

http://standards.ieee.org/develop/regauth/ethertype/eth.txt

GeoNetworking; Part 5: Transport Protocols; Sub-part 1: Basic Transport

GeoNetworking Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 1: Media-Independent

GeoNetworking; Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 2: Media-dependent

[21] Intelligent Transport Systems (ITS); OSI cross-layer topics; Part 8: Interface

[22] Intelligent Transport Systems (ITS); OSI cross-layer topics; Part 10: Interface

<span id="page-8-3"></span>[24] Intelligent Transport Systems (ITS); Harmonized Channel Specifications for

Intelligent Transport Systems operating in the 5 GHz frequency band between

GeoNetworking Part 3: Network Architecture

GeoNetworking; Part 1: Requirements ETSI EN 302 636-1 V1.2.1 (2014-04)

GeoNetworking; Part 2: Scenarios ETSI EN 302 636-2 V1.2.1 (2013-11)

ETSI EN 302 636-3 V1.2.1 (2014-12)

ETSI EN 302 636-5-1 V2.1.1 (2017-08)

ETSI EN 302 636-4-1 V1.3.1 (2017-08)

ETSI TS 102 636-4-2 V1.1.1 (2013-10)

ETSI TS 102 723-10 V1.1.1 (2012-11)

C2CCC\_RS\_2037\_BSP\_Requirements.docx

access layer and network and transport layer

ETSI TS 102 724 V1.1.1 (2012-10)

Protocol

Functionality

functionalities for ITS-G5

ETSI TS 102 723-8

<span id="page-8-2"></span>[23] C2C-CC BSP Requirement

<span id="page-8-4"></span>[25] List of EtherTypes by IEEE

9 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-7-12) shall be considered as additional and

<span id="page-9-0"></span>**3.3 Related specification**

[\[3\]](#page-7-12) which is also valid for V2xGn.

required specification for V2xGn.

10 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-10-0"></span>**4 Constraints and assumptions**

in future releases of the AUTOSAR standard.

future releases of the AUTOSAR standard.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-3"></span>This specification is applicable to all car domains.

**4.3 Authorisation Tickets and Pseudonyms**

 The GeoNetworking protocol and therefore the V2xGn module requires a broadcast capable access layer in order to provide transmit services.

 Wireless Communication supports IEEE 802.11p only. Other 802.11 standards (e.g. for infrastructure networks and integration with TCP/IP) can be extended

The V2X modules follow the guidance regarding the Day-1 scenarios defined

communication as defined by ETSI. Extension to other regions are planned for

by the Basic System Standards Profile from Car-2-Car-Consortium. AUTOSAR R19-11 only focuses on the European version of car-to-car

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

<span id="page-10-1"></span>**4.1 Limitations**

11 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-11-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

**5.3 AUTOSAR Ethernet Interface (EthIf)**

<span id="page-11-3"></span>The EcuM [\[6\]](#page-7-14) is responsible for the initialization of V2xGn.

<span id="page-11-5"></span>The V2xBtp is the upper layer module of the V2xGn module.

**5.5 AUTOSAR Vehicle-2-X Management (V2xM)**

<span id="page-11-6"></span>are configured by the V2xM and are used by V2xGn.

**5.6 File structure**

<span id="page-11-7"></span>**5.6.1 Code file structure**

<span id="page-11-1"></span>modules use.

This section describes the relations of the V2xGn module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xGn module and the V2xGn services that these

<span id="page-11-2"></span>In development mode, the V2xGn module reports errors through DET [\[7\].](#page-7-13)

<span id="page-11-4"></span>The Ethernet Interface is the lower layer module of the V2xGn module.

**5.4 AUTOSAR Vehicle-2-X Basic Transport Protocol (V2xBtp)**

V2xM is used for interchange of Data with other V2X-Modules. Security mechanisms

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral* [\[3\].](#page-7-12)

12 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

SWS\_V2xGn\_00269, SWS\_V2xGn\_20169, SWS\_V2xGn\_20181, SWS\_V2xGn\_20260, SWS\_V2xGn\_20262, SWS\_V2xGn\_20263, SWS\_V2xGn\_20264, SWS\_V2xGn\_20265, SWS\_V2xGn\_20266, SWS\_V2xGn\_20267, SWS\_V2xGn\_20268, SWS\_V2xGn\_20270,

SWS\_V2xGn\_00026, SWS\_V2xGn\_20251

SWS\_V2xGn\_00012, SWS\_V2xGn\_20251

SWS\_V2xGn\_00028, SWS\_V2xGn\_00091, SWS\_V2xGn\_00112, SWS\_V2xGn\_00115

SWS\_V2xGn\_00078

SWS\_V2xGn\_20401

SWS\_V2xGn\_NA\_00003

SWS\_V2xGn\_00026

SWS\_V2xGn\_NA\_00003

SWS\_V2xGn\_NA\_00003

SWS\_V2xGn\_NA\_00004

SWS\_V2xGn\_NA\_00004

SWS\_V2xGn\_NA\_00004

SWS\_V2xGn\_NA\_00004

SWS\_V2xGn\_NA\_00004

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00345 BSW Modules shall support

SRS\_V2X\_00010 The implementation of the

SRS\_V2X\_00160 The V2X system shall use

entities

SRS\_V2X\_00161 The V2X system shall

SRS\_V2X\_00163 The ''verification'' of a

signature

SRS\_V2X\_00164 The V2X system shall only

SRS\_V2X\_00174 The V2X system shall

SRS\_V2X\_00176 The V2X system shall

SRS\_V2X\_00184 The V2X system shall allow

SRS\_V2X\_00189 The V2X system shall be

states

SRS\_V2X\_00190 The V2X system shall handle

manner

SRS\_V2X\_00193 The V2X system shall use

SRS\_V2X\_00207 The difference between

SRS\_V2X\_00214 The V2X system shall allow

pre-compile configuration

V2X system shall follow additional guidance given by C2C-CC requirements

end-to-end security for communication to external

on its Network layer

least cryptographic

support key origin

change pseudonyms

applications to block the pseudonym change

able to estimate vehicle

ITS time as time base

shall be estimated

vehicle states in a consistent

Station clock and time base

applications to deactivate transmission of CAMs

employ the security envelope

message shall comprise at

verification of the message's

forward verified messages

authentication for the new (long-term or pseudonym) public keys that are provided in certificate signing requests

**Requirement Description Satisfied by**

13 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

SWS\_V2xGn\_NA\_00001

SWS\_V2xGn\_NA\_00001

SWS\_V2xGn\_NA\_00001

SWS\_V2xGn\_20259

SWS\_V2xGn\_20266

SWS\_V2xGn\_NA\_00002

SWS\_V2xGn\_NA\_00002

SWS\_V2xGn\_NA\_00002

SWS\_V2xGn\_NA\_00001

SWS\_V2xGn\_NA\_00004

SWS\_V2xGn\_NA\_00003

SWS\_V2xGn\_NA\_00003

SWS\_V2xGn\_NA\_00003

SWS\_V2xGn\_20414, SWS\_V2xGn\_NA\_00001

SRS\_V2X\_00232 The V2X system shall

SRS\_V2X\_00242 The V2Xsystem shall

SRS\_V2X\_00245 The V2X system shall

SRS\_V2X\_00259 The V2X system shall

SRS\_V2X\_00279 The V2X system shall

areas

SRS\_V2X\_00291 The V2X system shall only

SRS\_V2X\_00301 The V2X system's Facility

SRS\_V2X\_00318 The V2X system's Facility

SRS\_V2X\_00322 The V2X system shall

SRS\_V2X\_00323 The V2X system shall

repetition

cooperate with tolling zone

manage CAM transmission in such a way, that no outdated CAM will be transmitted

stations in vicinity

support per-packet

DENM packets

postion and time

and path histories

shared media

frequencies

layer shall be ITS-G5

support services for confidentiality

envelope shall be generated depending on the message

end security envelope shall be generated using a private key corresponding to a valid

SRS\_V2X\_00412 The V2X system shall inform SWS\_V2xGn\_NA\_00003

authorization ticket (pseudonym certificate)

SRS\_V2X\_00391 The V2X system's access

compliant

SRS\_V2X\_00405 The V2X basic system shall

SRS\_V2X\_00406 The end-to-end security

type

SRS\_V2X\_00407 The signature in the end-to-

transmission power control

manage the life time of all

support circular, rectangular and ellipsoidal geographical

send messages with valid

Layer shall handle DENM

Layer shall generate traces

provide services to avoid channel congestion of the

provide mitigation techniques to avoid disturbing other services operating at nearby

14 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

SWS\_V2xGn\_NA\_00003

SWS\_V2xGn\_NA\_00001

SWS\_V2xGn\_NA\_00004

SWS\_V2xGn\_20416

SWS\_V2xGn\_NA\_00004

SWS\_V2xGn\_NA\_00002

SWS\_V2xGn\_NA\_00002

SWS\_V2xGn\_20250, SWS\_V2xGn\_20251, SWS\_V2xGn\_20252, SWS\_V2xGn\_20255, SWS\_V2xGn\_20258, SWS\_V2xGn\_20414,

the driver about the

the driver about the

provide services for communication to multiple, geographically scattered and

Networking Layer shall support addressing based on geographic coordinates

provide functionality for generating traces and path

service shall be compliant to ETSI Specification of Cooperative Awareness

service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service

movable entities

certificates SRS\_V2X\_00413 The V2X system shall inform

Certificates

SRS\_V2X\_00451 The V2X system's access

SRS\_V2X\_00511 The V2X system shall

SRS\_V2X\_00531 The V2X system's

SRS\_V2X\_00693 The V2X system shall

histories

SRS\_V2X\_00711 The V2X system's CA basic

Basic Service

SRS\_V2X\_00741 The V2X system's DEN basic

**Note:**

requirement has its origin:

and not inherited.

C2C-CC Basic System Profile

expiration of the pseudonym

expiration of the Long Term

layer shall be compliant to the ETSI Harmonized Channel Specifications

15 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

Requirement IDs within this document have an encoding to state where each

- SWS items starting with a leading 0 (SWS\_V2xGn\_0xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_V2xGn\_2xxxx) are inherited from

<span id="page-15-0"></span>**7 Functional specification**

**[SWS\_V2xGn\_00012]** ⌈ The V2xGn Module shall implement the GeoNetworking

**[SWS\_V2xGn\_20250]** ⌈ All default constants and parameters of the V2xGn module not defined or overwritten in the current document shall be set as specified in Annex

**[SWS\_V2xGn\_20251]** ⌈ The V2xGn module shall be implemented assuming the ETSI parameter itsGnSecurity is constantly set to ENABLED. ⌋ (SRS\_V2X\_00531,

**[SWS\_V2xGn\_20252]** ⌈ The V2xGn module shall only support anonymous address

**[SWS\_V2xGn\_20255]** ⌈ The V2xGn module shall support geo-areas areas of up to 80 km2. In consequence, the itsGnMaxGeoAreaSize shall have a value of 80. It is

**[SWS\_V2xGn\_20414]** ⌈ The V2xGn module shall be implemented with respect to the

**[SWS\_V2xGn\_00130]** ⌈ The V2xGn module shall get the pointer to the current time

**[SWS\_V2xGn\_20416]** ⌈ Packet repetition shall not be performed by V2xGn module and the corresponding steps in the packet handling procedures in [\[19\]](#page-8-0) clause 10.3

The parameter 'Maximum repetition time' of the service primitive GN-DATA.request is not applicable. Also, the GN protocol constant itsGnMinPacketRepetitionInterval is

configurable by the configuration option V2xGnItsGnMaxGeoAreaSize. ⌋

ETSI parameter itsGnIfType constantly set to ITS-G5. ⌋ (SRS\_V2X\_00531,

information via V2xM\_GetRefTimePtr within the V2xGn\_Init function. ⌋ ( )

**7.2 GeoNetworking Packet Structure and Format**

Protocol as defined in [\[19\],](#page-8-0) [\[20\]](#page-8-1) and [\[23\]](#page-8-2) unless specified otherwise in this

**[SWS\_V2xGn\_00013]** ⌈ The GeoNetworking Protocol shall support the

GeoNetworking related requirements specified in [\[23\]](#page-8-2) ⌋ ( )

<span id="page-15-1"></span>**7.1 General Functionality**

document.⌋ (SRS\_V2X\_00161)

H of [\[19\].](#page-8-0) ⌋ (SRS\_V2X\_00531)

(SRS\_V2X\_00531)

SRS\_V2X\_00391)

shall not be executed.

<span id="page-15-2"></span>not applicable.⌋ (SRS\_V2X\_00531)

and Beacon packet header.

⌋ ( )

SRS\_V2X\_00160, SRS\_V2X\_00161)

configuration mode. ⌋ (SRS\_V2X\_00531)

16 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**[SWS\_V2xGn\_00020]** ⌈ The GeoNetworking protocol shall only support the packet header types Single Hop Broadcast packet header, GeoBroadcast packet headers

**[SWS\_V2xGn\_20258]** ⌈ The V2xGn module shall set the LifeTime field of all SHB packets to 1 second. Consequently, the multiplier bit of the LT field shall be set to 1

**[SWS\_V2xGn\_20259]** ⌈ The V2xGn module shall set the LifeTime field of all GBC

**[SWS\_V2xGn\_00022]** ⌈ The V2xGn module shall update the local position and time

**[SWS\_V2xGn\_00023]** ⌈ The V2xGn module shall support GeoNetworking beaconing.

**[SWS\_V2xGn\_00269]** ⌈ The V2xGn module shall only send beacons if ego position

Maintainance. The scheduled function V2xGn\_MainFunction()shall be used for

**[SWS\_V2xGn\_00129]** ⌈ The V2xGn module shall get the current position and time

**[SWS\_V2xGn\_00026]** ⌈ The V2xGn module shall use security services provided by V2xM V2xM\_V2xGn\_ReqEncap and V2xM\_V2xGn\_ReqDecap.⌋ (SRS\_V2X\_00160,

**[SWS\_V2xGn\_00028]** ⌈ The V2xGn shall suspend transmission of messages and

clear transmit buffers when a pseudonym changes is in preparation. ⌋

information. The minimum update frequency is configured by the configuration parameter V2xGnItsGnMinUpdateFrequencyEPV. The scheduled function

The scheduled function V2xGn\_MainFunction()shall be used for the cyclic

V2xGn\_MainFunction()shall be used for the cyclic update. ⌋ ( )

is accurate enough to set the Position Accuracy Indicator (PAI) to 1. ⌋

**[SWS\_V2xGn\_00081]** ⌈ The V2xGn module shall support Location Table

<span id="page-16-2"></span>information via V2xM\_GetPositionAndTime within the MainFunction. ⌋ ( )

packets to the value of the maxPacketLifetime from the transmit parameters

itsGnMaxPacketLifetime, specified in [\[19\],](#page-8-0) Annex H. ⌋ (SRS\_V2X\_00259)

and the base bit of the LT field shall be set to 1. ⌋ (SRS\_V2X\_00531)

TxParams.The value of the LifeTime field shall not exceed the

<span id="page-16-0"></span>**7.3 GeoNetworking Protocol Operations**

the cyclic maintainance of the Location Table. ⌋ ( )

<span id="page-16-1"></span>**7.3.1 Network Management**

beaconing. ⌋ ( )

(SRS\_V2X\_00010)

**7.3.2 Security Mechanisms**

SRS\_V2X\_00164)

(SRS\_V2X\_00176)

17 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Note:** The V2xM will notify the V2xGn about pseudonym changes via

**[SWS\_V2xGn\_20266]** ⌈ The V2xGn module shall only support Area forwarding algorithms specified in [\[19\]](#page-8-0) Annex E.3. ⌋ (SRS\_V2X\_00010, SRS\_V2X\_00279)

**[SWS\_V2xGn\_20267]** ⌈ When forwarding packets, the V2xGn module shall use the

**[SWS\_V2xGn\_20169]** ⌈ The V2xGn module shall check the distance from the sender position - in the security envelope, if available - and forward only messages with a

<span id="page-17-1"></span>distance from the sender of equal or less than 6 km. ⌋ (SRS\_V2X\_00010)

V2xGn\_Transmit() to enable transmit requests from the V2xBtp Module. ⌋ ( )

The V2xGn module shall use EthIf\_ProvideTxBuffer to aquire a buffer within the Wireless Ethernet Driver for a V2X Packet to be transmitted. This has to be done

The V2xGn module shall provide transmission parameters to the Wireless Ethernet Driver for a V2X Packet to be transmitted via an API call to EthIf\_SetBufWTxParams.

EthIf\_Transmit() API provided by the EthIf Module. This has to be done during

**[SWS\_V2xGn\_00035]** ⌈ The V2xGn module shall transmits packets using the

**[SWS\_V2xGn\_00036]** ⌈ If the configuration parameter V2xGnTxConfirmation is enabled, the V2xGn module shall provide information about the status of the

**[SWS\_V2xGn\_20260]** ⌈ The V2xGn module shall buffer GBC packets when no neighbours are available (store-carry-forward) if the SCF bit of the TC (Traffic Class)

down to track the status of the packet) to the V2xBtp Module via the

transmission with an associated ID (generated by the V2xFac module and handed

**[SWS\_V2xGn\_00034]** ⌈ The V2xGn module shall provide the API

This has to be done during the V2xGn\_Transmit context. ⌋()

V2xGn\_V2xM\_PreparePseudonymChange, V2xGn\_V2xM\_CommitPseudonymChange and

DCC profile DP3 as defined in [\[24\].](#page-8-3) ⌋ (SRS\_V2X\_00010)

V2xGn\_V2xM\_AbortPseudonymChange.

<span id="page-17-0"></span>**7.4 Message Forwarding**

**7.5 Message Transmission**

during the V2xGn\_Transmit context. ⌋()

the V2xGn\_Transmit context. ⌋ ( )

V2xBtp\_TxConfirmation() callback.⌋ ( )

field of GBC packets is set to 1. ⌋ (SRS\_V2X\_00010)

**[SWS\_V2xGn\_00082]** ⌈

**[SWS\_V2xGn\_00083]** ⌈

18 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**[SWS\_V2xGn\_20262]** ⌈ The V2xGn module is not required to offload packets to another channel. Consequently, the channel offload bit of the TC (Traffic Class) field in the BTP frames to be sent should be set to 0. Value 1 will be ignored anyway.⌋

**[SWS\_V2xGn\_20263]** ⌈ The V2xGn module shall only use the DCC profiles specified in [SWS\_WEth\_20235]. Consequently, the DCC Profile ID bits of the TC (Traffic Class) field shall only use the DPID values defined in **[SWS\_WEth\_20235]**.

**[SWS\_V2xGn\_20264]** ⌈ The V2xGn shall set the itsGnIsMobile bit of the Flags field

**[SWS\_V2xGn\_20265]** ⌈ The V2xGn shall set the Maximum Hop Limit (MHL) field to

**[SWS\_V2xGn\_20270]** ⌈ All GeoNetworking frames sent by the V2xGn module shall use the EtherType value 0x8947 as listed by the IEEE Registration Authority at [\[25\].](#page-8-4) ⌋

**[SWS\_V2xGn\_20401]** ⌈ The GN Source Address shall be constructed as follows:

**[SWS\_V2xGn\_00128]** ⌈ The V2xGn module shall call V2xM\_GetGlobalTxParams that delivers own channel CBR information set in the GeoNetworking header to be

**[SWS\_V2xGn\_00038]** ⌈ The V2xGn module shall create a unique TransactionId for each received packet. This TransactionId is handed up to track the received packets

**[SWS\_V2xGn\_00039]** ⌈ The V2xGn module shall indicate received packets via the

**[SWS\_V2xGn\_00084]** ⌈ The V2xGn module shall get the reception status of a received packet during the V2xGn\_RxIndication() from the EthIf module with a

V2xBtp\_RxIndication() callback to the BTP module. ⌋ ( )

as specified in [\[19\]](#page-8-0) Annex A.2 and A.3. ⌋ (SRS\_V2X\_00010)

Set the field MID (bits 16 to 63) to the value of the MAC address.

 Set the field ST (bits 1 to 5) to the station type of the ITS-S. The station type in the GN source address shall be identical to the station type in CAMs/DENMs.

(SRS\_V2X\_00010)

⌋ (SRS\_V2X\_00010)

to 1. ⌋ (SRS\_V2X\_00010)

10. ⌋ (SRS\_V2X\_00010)

Set the field M (bit 0) to 0.

Set reserved bits 6 to 15 to 0.

and is used for verification on demand. ⌋ ( )

call to EthIf\_GetBufWRxParams(). ⌋ ( )

(SRS\_V2X\_00010)

⌋ (SRS\_V2X\_00010)

**7.6 Message Reception**

<span id="page-18-0"></span>transmitted. ⌋ ( )

19 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**[SWS\_V2xGn\_20268]** ⌈ The V2xGn module shall only use duplicate packet detection

**[SWS\_V2xGn\_20181]** ⌈ If the V2xGn module detects a collision of the least

significant 32 bit of the "Certificate digest" / "hashedId8" with the "Certificate digest" / "hashedId8" of another ITS station, it shall initiate a change of its authorization ticket (pseudonym) only if the certificate corresponding to the other "Certificate digest" / "hashedId8" is valid, and the current authorization ticket was selected according to rules defined in SWS\_V2xM\_00201 (that is to say no such collision has already triggered the change to the current authorization ticket). ⌋ (SRS\_V2X\_00010)

**[SWS\_V2xGn\_00127]** ⌈ The V2xGn module shall call V2xM\_SetGlobalRxParams

**[SWS\_V2xGn\_00131]** ⌈ The V2xGn module shall use V2xM\_CalcDistance when calculations of geographical distances are necessary for the V2xGn protocol

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types, which

Based on this foundation, the following section specifies particular errors arranged in

In case development error detection is enabled for the V2xGn module, the V2xGn module shall check API parameters for validity and report detected errors to the DET.

*Type of error Related error code Error value*

API service called with invalid parameter V2XGN\_E\_PARAM 0x01

API service called with invalid pointer V2XGN\_E\_PARAM\_POINTER 0x02

API service used without module initialization V2XGN\_E\_UNINIT 0x03

API service called with invalid configuration pointer V2XGN\_E\_INIT\_FAILED 0x04

with CBR information extracted from the GeoNetworking header. ⌋ ( )

<span id="page-19-0"></span>operations. ⌋ ( )

**7.7 Error classification**

may occur in BSW modules.

**7.7.1 Development Errors**

**[SWS\_V2xGn\_00134]** ⌈

**[SWS\_V2xGn\_00041]**⌈

**7.7.2 Runtime Errors**

There are no runtime errors.

⌋()

<span id="page-19-2"></span>⌋()

<span id="page-19-1"></span>the respective subsections below.

20 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-20-0"></span>**7.7.3 Transient Faults**

<span id="page-20-1"></span>There are no transient faults.

**7.7.4 Production Errors**

<span id="page-20-2"></span>There are no production errors.

**7.7.5 Extended Production Errors**

There are no extended production errors.

21 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-21-0"></span>**8 API specification**

<span id="page-21-1"></span>**8.1 Imported types** 

**[SWS\_V2xGn\_00042]**⌈

Eth

Std

V2x\_GeneralTypes

WEth

⌋()

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

Eth\_GeneralTypes.h Eth\_BufIdxType

Eth\_GeneralTypes.h Eth\_FrameType

Std\_Types.h Std\_ReturnType

V2x\_GeneralTypes.h V2x\_ChanType

Std\_Types.h Std\_VersionInfoType

Rte\_V2xM\_Type.h V2xM\_SecReportType

V2x\_GeneralTypes.h V2x\_GnAddressType

V2x\_GeneralTypes.h V2x\_GnAreaShapeType

V2x\_GeneralTypes.h V2x\_GnDestinationType

V2x\_GeneralTypes.h V2x\_GnTxResultType

V2x\_GeneralTypes.h V2x\_PseudonymType

V2x\_GeneralTypes.h V2x\_SecProfileType

V2x\_GeneralTypes.h V2x\_SecReturnType

V2x\_GeneralTypes.h V2x\_TrafficClassIdType

WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType

V2x\_GeneralTypes.h V2x\_GnDestinationAreaType

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType

V2x\_GeneralTypes.h V2x\_GnPacketTransportType

V2x\_GeneralTypes.h V2x\_GnUpperProtocolType

Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType

22 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

V2xBtp V2xBtp.h V2xBtp\_RxParamsType

<span id="page-22-0"></span>**8.2 Type definitions**

**[SWS\_V2xGn\_00063]**⌈

*Kind* Structure

*Elements*

<span id="page-22-1"></span>**8.2.1 V2xGn\_TxParamsType**

*Name* V2xGn\_TxParamsType

upperProtocol

transportType

destinationAddress

destinationArea

destinationType

secProfile

maxPacketLifetime

*Type* uint16

trafficClassId

*Type* V2x\_GnUpperProtocolType

*Type* V2x\_GnPacketTransportType

*Type* V2x\_GnDestinationAreaType

*Type* V2x\_GnDestinationType

*Type* V2x\_SecProfileType

*Type* V2x\_TrafficClassIdType

*Description* Structure containing parameters for the V2xGn\_Transmit() API.

used for this packet).

*Comment* Parameters depending on the security service.

*Type* V2x\_GnAddressType

*Comment* Specifies the packet transportation type

*Comment* Destination address for GeoUnicast packet

*Comment* Destination area for GeoBroadcast/GeoAnycast packet.

*Comment* Select which destination type (destinationAddress or destinationArea is

*Comment* The protocol which triggered the request. (e.g. BTP-A or BTP-B)

23 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

*Comment* Time a packet can be buffered until it reaches the destination.

*Comment* Set of parameter specifying the traffic class for the message.

*Available* 

<span id="page-23-0"></span>⌋()

*Syntax*

*via* V2xGn.h

<span id="page-23-1"></span>**8.3.1 V2xGn\_Init**

**[SWS\_V2xGn\_00068]**⌈

**8.3 Function definitions**

*Service Name* V2xGn\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* V2xGn.h

⌋()**[SWS\_V2xGn\_00133]** ⌈

**8.3.2 V2xGn\_GetVersionInfo**

*Service Name* V2xGn\_GetVersionInfo

)

**[SWS\_V2xGn\_00069]**⌈

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Syntax*

24 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

Std\_VersionInfoType\* VersionInfoPtr

If development error detection is enabled: The function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise

void V2xGn\_Init ( void\* CfgPtr

)

*Parameters (in)* CfgPtr Pointer to configuration set

void V2xGn\_GetVersionInfo (

*Description* Initializes the V2xGn module.

<span id="page-23-2"></span>the development error V2XGN\_E\_INIT\_FAILED. ⌋ ()

Pointer to where to store the version information of this

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* V2xGn.h

⌋()**[SWS\_V2xGn\_00090]** ⌈

**[SWS\_V2xGn\_00072]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

⌋()**[SWS\_V2xGn\_00091]** ⌈

)

*Syntax*

*Parameters* 

*Parameters* 

*Parameters (out)* VersionInfo

Ptr

module.

If development error detection is enabled: the function shall check the parameter

Std\_ReturnType V2xGn\_V2xM\_PreparePseudonymChange (

const V2x\_PseudonymType\* PseudonymPtr

*Parameters (in)* PseudonymPtr The Pseudonym provided by V2xM

*Return value* Std\_ReturnType E\_OK: operation successful

the change in every module using it.

VersionInfoPtr for being valid. If the check fails, the function shall raise the

*Description* Returns the version information of this module.

<span id="page-24-0"></span>development error V2XGN\_E\_PARAM\_POINTER. ⌋()

**8.3.3 V2xGn\_V2xM\_PreparePseudonymChange**

*Service Name* V2xGn\_V2xM\_PreparePseudonymChange

*Parameters* 

25 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

*Description* This function is called by the V2xM when a Pseudonym Change occurs to prepare

E\_NOT\_OK: operation failed

The function V2xGn\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the GeoNetworking Address being used for packet

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter

**Note**: This starts a module internal transaction for the pseudonym change. The

Std\_ReturnType V2xGn\_V2xM\_CommitPseudonymChange (

PseudonymPtr for being valid. If the check fails, the function shall raise the

actual pseudonym change becomes effective only after an API call to

*Return value* Std\_ReturnType E\_OK: operation successful

change and the change is to be committed.

specific part of the module's GeoNetworking Address. ⌋(SRS\_V2X\_00176)

transmission. ⌋(SRS\_V2X\_00176)

development error V2XGN\_E\_UNINIT. ⌋()

<span id="page-25-0"></span>V2xGn\_V2xM\_CommitPseudonymChange.

void

)

development error V2XGN\_E\_PARAM\_POINTER. ⌋()

**8.3.4 V2xGn\_V2xM\_CommitPseudonymChange**

*Service Name* V2xGn\_V2xM\_CommitPseudonymChange

**[SWS\_V2xGn\_00092]** ⌈

**[SWS\_V2xGn\_00093]** ⌈

**[SWS\_V2xGn\_00111]**⌈

*[hex]* 0x09

*Parameters (in)* None

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

⌋()**[SWS\_V2xGn\_00112]** ⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

26 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

The function V2xGn\_V2xM\_CommitPseudonymChange shall update the pseudonym

*Description* This function is called by the V2xM when all modules are OK with the pseudonym

E\_NOT\_OK: operation failed

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous preparation of the pseudonym via an API call to

Std\_ReturnType V2xGn\_V2xM\_AbortPseudonymChange (

E\_NOT\_OK: operation failed

**[SWS\_V2xGn\_00113]** ⌈

**[SWS\_V2xGn\_00126]**⌈

*[hex]* 0x0a

*Parameters (in)* None

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

⌋()**[SWS\_V2xGn\_00115]** ⌈

⌋(SRS\_V2X\_00176)

**[SWS\_V2xGn\_00116]** ⌈

development error V2XGN\_E\_UNINIT. ⌋()

V2xGn\_V2xM\_PreparePseudonymChange.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

development error V2XGN\_E\_UNINIT. ⌋()

<span id="page-26-0"></span>V2xGn\_V2xM\_PreparePseudonymChange.

void

)

**8.3.5 V2xGn\_V2xM\_AbortPseudonymChange**

*Service Name* V2xGn\_V2xM\_AbortPseudonymChange

*Return value* Std\_ReturnType E\_OK: operation successful

*Description* This function is called by the V2xM when not all modules are OK with the pseudonym change and the change is to be rolled back.

The function V2xGn\_V2xM\_AbortPseudonymChange shall set the state of the

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

module to the state before the pseudonym change has been prepared.

27 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

Note: The function requires previous preparation of the pseudonym via an API call to

<span id="page-27-0"></span>**8.3.6 V2xGn\_Transmit**

**[SWS\_V2xGn\_00070]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* V2x\_GnTx-

*Available via* V2xGn.h

⌋()**[SWS\_V2xGn\_00095]** ⌈

**[SWS\_V2xGn\_00096]** ⌈

**[SWS\_V2xGn\_00098]** ⌈

ResultType

development error V2XGN\_E\_UNINIT. ⌋()

*Description* Is called by V2x\_Btp to send a message.

The function V2xGn\_Transmit shall transmit a V2X Packet. ⌋()

*(in)*

*[hex]* 0x03

*Service Name* V2xGn\_Transmit

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

V2x\_GnTxResultType V2xGn\_Transmit (

TransactionId16 Transaction Id for the Packet

Length Length of the user data

TxParams Additional transmission parameters

Values specified in the Type could be returned. V2X\_GNTX\_ACCEPTED if no error occurred.

rejected due to maximum lifetime exceedance

rejected due to GeoArea exceeds max size

due to maximum length exceedance

unsupported Traffic Class ID

to unspecified reasons

V2X\_GNTX\_ACCEPTED transmit has been accepted

V2X\_GNTX\_E\_MAXSDUSIZEOVFL transmit has been rejected

V2X\_GNTX\_E\_MAXPACKETLIFETIME transmit has been

V2X\_GNTX\_E\_TCID transmit has been rejected due to

V2X\_GNTX\_E\_MAXGEOAREASIZE transmit has been

V2X\_GNTX\_E\_UNSPECIFIED transmit has been rejected due

const V2xGn\_TxParamsType\* TxParams,

uint16 TransactionId16,

uint16 Length

28 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

The function shall return V2X\_GNTX\_E\_MAXSDUSIZEOVFL if the call to

The function shall return V2X\_GNTX\_E\_MAXPACKETLIFETIME if the parameter

The function shall return V2X\_GNTX\_E\_TCID if the parameter TxParams.trafficClass

The function shall return V2X\_GNTX\_E\_MAXGEOAREASIZE if the parameter TxParams.destinationType is V2X\_GNDESTINATION\_AREA and the parameter

void V2xGn\_V2xM\_EncapConfirmation (

*Parameters (in)* TransactionId16 The TransactionId of the encapsulated packet

<span id="page-28-1"></span>**8.4.1 This is a list of functions provided for other modules.** 

uint16 TransactionId16

**V2xGn\_V2xM\_EncapConfirmation**

*Service Name* V2xGn\_V2xM\_EncapConfirmation

)

EthIf\_ProvideTxBuffer returns BUFREQ\_E\_OVFL. ⌋()

TxParams.maxPacketLifeTime is invalid. ⌋()

<span id="page-28-0"></span>TxParams.destinationArea is invalid. ⌋()

**8.4 Call-back notifications**

**[SWS\_V2xGn\_00099]** ⌈

**[SWS\_V2xGn\_00100]** ⌈

**[SWS\_V2xGn\_00101]** ⌈

**[SWS\_V2xGn\_00118]**⌈

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋()**[SWS\_V2xGn\_00119]** ⌈

**[SWS\_V2xGn\_00120]** ⌈

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Available via* V2xGn\_V2xM.h

by transmitting the packet to the lower layer. ⌋()

*Syntax*

is invalid. ⌋()

29 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

*Description* This function is called by the V2xM when an encapsulation has been finished.

The function V2xGn\_V2xM\_EncapConfirmation shall finalize the packet transmission

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous successful transmission request via the API

void V2xGn\_V2xM\_DecapConfirmation (

Id32 The TransactionId32 of the decapsulated packet

SspLength The length (in octets, up to 31) of the SSP bits

CertificateId The identification of the used for verification (by certificate

V2xM\_SecReportType SecReport,

uint32 TransactionId32,

SecReport The security report.

SspBits The SSP bits

received packet by proceeding with V2xGn protocol operations. ⌋()

hash)

ItsAid The numerical value of the ITS-AID

uint64 CertificateId,

uint32 ItsAid, uint8 SspLength, uint8\* SspBits

development error V2XGN\_E\_UNINIT. ⌋()

**8.4.2 V2xGn\_V2xM\_DecapConfirmation**

)

*Service Name* V2xGn\_V2xM\_DecapConfirmation

Transaction

<span id="page-29-0"></span>V2xGn\_Transmit.

*Syntax*

**[SWS\_V2xGn\_00122]**⌈

*Service ID [hex]* 0x0c

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋()**[SWS\_V2xGn\_00123]** ⌈

**[SWS\_V2xGn\_00124]** ⌈

*Available via* V2xGn\_V2xM.h

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

30 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

*Description* This function is called by the V2xM when a decapsulation has been finished.

The function V2xGn\_V2xM\_DecapConfirmation shall continue the processing of a

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous successful reception of a packet via the API

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

pointer to Physical source address (MAC address in network byte

void V2xGn\_RxIndication (

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr,

Interface

LenByte Length of received data.

*Description* Indicates the reception of an Ethernet frame

FrameType frame type of received Ethernet frame

Broadcast parameter to indicate a broadcast frame

header is not provided).

order) of received Ethernet frame

uint8 CtrlIdx,

uint8\* DataPtr, uint16 LenByte

development error V2XGN\_E\_UNINIT. ⌋()

<span id="page-30-0"></span>V2xGn\_RxIndication.

**[SWS\_V2xGn\_00071]**⌈

*Service ID [hex]* 0x04

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* V2xGn.h

⌋()**[SWS\_V2xGn\_00103]** ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.4.3 V2xGn\_RxIndication**

*Service Name* V2xGn\_RxIndication

)

Is

PhysAddr Ptr

31 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

The function V2xGn\_RxIndication shall get reception parameters of the Wireless

This is done to get access to the wireless specific reception parameters (e.g. the RSSI or the TransactionId32) of the packet that is not available through the

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

void V2xGn\_TxConfirmation (

Std\_ReturnType Result

uint8 CtrlIdx, uint8 BufIdx,

Interface

*Description* Confirms the transmission of an Ethernet frame

BufIdx Index of the buffer resource

Ethernet Driver for a V2X Packet received via an API call to

EthIf\_GetBufWRxParams. ⌋()

development error V2XGN\_E\_UNINIT. ⌋()

error V2XGN\_E\_PARAM\_POINTER. ⌋()

*Service Name* V2xGn\_TxConfirmation

)

Ctrl Idx

<span id="page-31-0"></span>**8.4.4 V2xGn\_TxConfirmation**

V2xGn\_RxIndication API.

**[SWS\_V2xGn\_00104]** ⌈

**[SWS\_V2xGn\_00105]** ⌈

**[SWS\_V2xGn\_00074]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* V2xGn.h

⌋()**[SWS\_V2xGn\_00107]** ⌈

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

32 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

Index of the Ethernet controller within the context of the Ethernet

Result Indicates if the PDU was transmitted successfully (E\_OK) or not.

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

*Description* Main function of the V2xGn module for periodical execution of protocol operations.

<span id="page-32-3"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core

*File Description*

development error V2XGN\_E\_UNINIT. ⌋()

<span id="page-32-0"></span>**8.5 Scheduled functions**

*Service Name* V2xGn\_MainFunction

)

*Available via* SchM\_V2xGn.h

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

*API Function Header* 

Params EthIf.h

Params EthIf.h

Params EthIf.h

**[SWS\_V2xGn\_00076]**⌈

EthIf\_GetBufWRx-

EthIf\_GetBufWTx-

EthIf\_ProvideTx-

EthIf\_SetBufWTx-

void

void V2xGn\_MainFunction (

<span id="page-32-1"></span>**8.5.1 V2xGn\_MainFunction**

**[SWS\_V2xGn\_00075]**⌈

*Service ID [hex]* 0x08

*Syntax*

<span id="page-32-2"></span>⌋()

33 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

belonging to one single packet.

belonging to one single packet.

Buffer EthIf.h Provides access to a transmit buffer of the specified Ethernet

controller.

Read out values related to the receive direction of the transceiver for a received packet. For example, this could be RSSI or Channel

Read out values related to the transmit direction of the transceiver for a transmitted packet. For example, this could be transaction ID

Set values related to the transmit direction of the transceiver for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel belonging to one single

packet.

V2xBtp\_CopyTx-

Indication V2xBtp.h

V2xM.h

V2xM\_ V2xGn.h

V2xM\_ V2xGn.h

V2xM\_ V2xGn.h

V2xM\_ V2xGn.h

*File Description*

Det\_ReportError Det.h Service to report development errors.

V2xBtp\_Rx-

V2xM\_Calc-

V2xM\_Get-

V2xM\_GetRef-

V2xM\_Trigger-Pseudonym-Change

V2xM\_V2xGn\_- GetGlobalTx-Params

V2xM\_V2xGn\_- ReqDecap

V2xM\_V2xGn\_- ReqEncap

V2xM\_V2xGn\_- SetGlobalRx-Params

**8.6.2 Optional Interfaces**

functionality of the module.

**[SWS\_V2xGn\_00077]**⌈

*API Function Header* 

Confirmation V2xBtp.h

V2xBtp\_Tx-

<span id="page-33-0"></span>⌋()

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit buffer

Networking packet.

PositionAndTime V2xM.h Provides the instantaneous position information.

TimePtr V2xM.h Provides a pointer to the time reference of the V2X-Stack.

Networking address conflict.

percentage for the specified channel

will be used to notify V2xGn of the result.

will be used to notify V2xGn of the result.

percentage for the specified channel

This chapter defines all external interfaces which are required to fulfill an optional

Data V2xBtp.h This API is called by the V2xGn module to request the V2xBtp

Distance V2xM.h Calculates the distance between two geographical points on earth

with the assumption that they are on elevation 0.

module to copy the transmission data to a specific location.

Via this API, the V2xBtp module gets the data (BTP-PDU), the Geo Networking parameters and the Transaction ID of a received Geo

This function is called by the V2xFac, V2xGn or another entity to change the Pseudonym used by the V2X-Stack, e.g. due to a Geo

This function is called by V2xGn to get the current channel busy

message. An asynchronous V2xGn\_V2xM\_DecapConfirmation call

This function is called by the V2xGn to decrypt and verify a

This function is called by the V2xGn to sign and/or encrypt a message. An asynchronous V2xGn\_V2xM\_EncapConfirmation call

This function is called by V2xGn to set the current channel busy

By this API primitive, the V2xBtp module gets an indication from the V2xGn module about the status of the transmission of the data (FAC-

34 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

PDU) with the associated ID.

⌋()

35 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

«module» V2xM

V2xBtp\_RxIndication(uint32, const V2xBtp\_RxParamsType\*, uint16, const uint8\*)

The following sequence diagrams show the interactions between the V2xGn module

Please note that the sequence diagrams are an extension for illustrational purposes to ease understanding of the specification and to support the functional specification

Note that all parameters and return types are left out to make the diagrams easier to

described in chapter [7](#page-15-0) and API specification described in chapter [8.](#page-21-0)

«module» V2xGn

alt Verification

[Verification on demand turned off]

uint8\*)

uint8\*\*, uint8\*\*)

[Event: Decapsulation Confirmation for Transaction]

[Event: Decapsulation Confirmation for Transaction]

V2xGn\_V2xM\_DecapConfirmation(uint32, V2xM\_SecReportType, uint64, uint32, uint8,

V2xM\_V2xGn\_ReqDecap(V2x\_SecReturnType, uint32, uint16, const uint8\*, uint16\*\*, uint8\*\*, V2x\_SecReportType\*\*, uint64\*\*, uint32\*\*,

<span id="page-35-0"></span>**9 Sequence diagrams**

and its adjacent modules.

<span id="page-35-1"></span>read and understand.

«module» EthIf

**9.1 V2xGn\_RxIndication**

const uint8\*, uint8\*, uint16)

EthIf\_GetBufWRxParams(Std\_ReturnType, uint8, const WEth\_BufWRxParamIdType\*, uint32\*\*, uint8)

V2xGn\_RxIndication(uint8, Eth\_FrameType, boolean,

36 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Figure 2 –V2xGn\_RxIndication**

AUTOSAR CP R22-11

«module» V2xBtp

«module» V2xM

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

<span id="page-36-0"></span>**9.2 V2xGn\_Transmit**

«module» V2xBtp

[BUFREQ\_E\_BUSY || BUFREQ\_E\_UNSPECIFIED]

uint8\*, uint16\*\*)

opt TxConfirmation

[TxConfirmation enabled within V2xGn]

V2xBtp\_TxConfirmation(uint16)

V2xBtp\_CopyTxData(Std\_ReturnType, uint16,

:V2X\_GNTX\_E\_ACCEPTED

:V2X\_GNTX\_E\_UNSPECIFIED

:V2X\_GNTX\_E\_MAXSDUSIZEOVFL

V2xGn\_Transmit(V2x\_GnTxResultType, uint16, const V2xGn\_TxParamsType\*, uint16)

alt BufReqReturnType [BUFREQ\_E\_OVFL]

[BUFREQ\_OK]

«module» V2xGn

uint16\*\*)

V2xGn\_V2xM\_EncapConfirmation(uint16)

WEth\_BufWTxParamIdType\*, const uint32\*, uint8)

boolean, uint16, const uint8\*)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType,

EthIf\_SetBufWTxParams(Std\_ReturnType, uint8, Eth\_BufIdxType, const

EthIf\_GetBufWTxParams(Std\_ReturnType, uint8, const WEth\_BufWTxParamIdType\*, uint32\*\*, uint8)

V2xGn\_TxConfirmation(uint8, uint8, Std\_ReturnType)

V2xM\_V2xGn\_ReqEncap(V2x\_SecReturnType, uint16, V2x\_SecProfileType, uint16, const uint8\*,

uint16\*\*, uint8\*\*)

37 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Figure 3 – V2xGn\_Transmit**

AUTOSAR CP R22-11

«module» EthIf

Update local GN Address()

Cleanup()

Checks / Cleanup()

«module» V2xGn

<span id="page-37-0"></span>**9.3 V2xGn\_V2xM\_UpdatePseudonym**

V2xGn\_V2xM\_AbortPseudonymChange(Std\_ReturnType)

«module» V2xGn

**Figure 4 – V2xGn\_V2xM\_UpdatePseudonym**

GeoNetworking Protocol Handling()

**Figure 5 – V2xGn\_MainFunction**

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*\*)

V2xGn\_V2xM\_CommitPseudonymChange(Std\_ReturnType)

V2xGn\_V2xM\_PreparePseudonymChange(Std\_ReturnType, const V2x\_PseudonymType\*)

«module» V2xM

alt Preparation state

[all preperations returned successfully with E\_OK]

[at least on preperation return was E\_NOT\_OK]

<span id="page-37-1"></span>**9.4 V2xGn\_MainFunction**

V2xGn\_MainFunction()

«module» SchM

38 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

AUTOSAR CP R22-11

E.g. save the pseudonym temporarily for the case of a rollback operation

> «module» V2xM

<span id="page-38-0"></span>**10 Configuration specification**

V2xGn.

**10.1.1 Variants**

⌋ (SRS\_BSW\_00345)

<span id="page-38-3"></span>**10.1.2 V2xGn**

**Included Containers**

V2xGnGeneral 1

Forwarding <sup>1</sup>

V2xGnBeacon-Service <sup>1</sup>

V2xGnPacket-

Chapter [10.1](#page-38-1) specifies the structure (containers) and the parameters of the module

<span id="page-38-1"></span>Chapter [0](#page-57-0) specifies additionally published information of the module V2xGn.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xGn\_00078]** ⌈ The V2xGn module only supports VARIANT-PRE-COMPILE

**Description** Configuration of the V2xGn (Vehicle-2-X Geo Networking) module.

the V2xGn module.

This container contains the GeoNetworking configuration

This container contains the GeoNetworking configuration

This container specifies the general configuration parameters of

parameters related to the beacon service.

parameters related to packet forwarding.

<span id="page-38-2"></span>meanings of the parameters are described in chapter [7](#page-15-0) and chapter [8.](#page-21-0)

**10.1Containers and configuration parameters**

**SWS Item** [ECUC\_V2xGn\_00001]

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** V2xGn

**Post-Build Variant Support** false

39 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

V2xGnPacketForwarding: EcucParamConfContainerDef

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xGn: EcucModuleDef

V2xGnBeaconService: EcucParamConfContainerDef

**Description** This container specifies the general configuration parameters of the V2xGn

+container +container +container

+module

upperMultiplicity = 1 lowerMultiplicity = 0

V2xGnGeneral: EcucParamConfContainerDef

<span id="page-39-0"></span>**10.1.3 V2xGnGeneral**

**Container Name** V2xGnGeneral

**Container** V2xGn

**Configuration Parameters**

**Multiplicity** 1

**Parent** 

**Description**

**SWS Item** [ECUC\_V2xGn\_00002]

module.

**SWS Item** [ECUC\_V2xGn\_00006]

**Parameter Name** V2xGnDevErrorDetect

OFF.

**Parent Container** V2xGnGeneral

40 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

 true: enabled (ON) false: disabled (OFF)

Switches the Default Error Tracer (Det) detection and notification ON or

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: shall be a multiple of the V2xGnMainFunctionPeriod

**Link time** --

**Post-build time** --

**Description** Location table maintenance: Lifetime of an entry in the location table in

**Link time** --

**Post-build time** --

**Type** EcucBooleanParamDef

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** V2xGnGeneral

**Type** EcucFloatParamDef

**Range** [0 .. 65535]

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 20

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**SWS Item** [ECUC\_V2xGn\_00016]

**Parameter Name** V2xGnItsGnLifetimeLocTE

[s]

**SWS Item** [ECUC\_V2xGn\_00009]

**Type** EcucIntegerParamDef

**Parent Container** V2xGnGeneral

**Parameter Name** V2xGnItsGnLocalGnAddr

**Description** 64bit GeoNetworking Address.

**Range** 0 .. 18446744073709551615

**Value Configuration** 

**Class**

41 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** V2xGnGeneral

**Multiplicity** 1

**Default value** 88

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Default value** 1398

**Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item** [ECUC\_V2xGn\_00013]

**Parameter Name** V2xGnItsGnMaxSduSize

**Type** EcucIntegerParamDef

**Description** Maximum size of GN-SDU in [Byte].

**Parent Container** V2xGnGeneral

**SWS Item** [ECUC\_V2xGn\_00014]

**Type** EcucIntegerParamDef

**Parameter Name** V2xGnItsGnMaxGeoNetworkingHeaderSize

**Description** Maximum size of GeoNetworking header in [Byte].

42 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**SWS Item** [ECUC\_V2xGn\_00011]

**Parent Container** V2xGnGeneral

**Type** EcucFloatParamDef

**Range** [0 .. 65535]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00012]

**Parameter Name** V2xGnItsGnPaiInterval

**Type** EcucIntegerParamDef

**Parent Container** V2xGnGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 100

**Default value** 80

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00008]

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Parameter Name** V2xGnItsGnMinUpdateFrequencyEPV

**Description** Minimum update frequency of ego position vector (EPV) in [s].

**Pre-compile time** X All Variants

dependency: shall be a multiple of the V2xGnMainFunctionPeriod

**Link time** --

**Post-build time** --

**Description** Distance related to the confidence interval for latitude and longitude [m].

Used to determine the PAI.

43 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parameter Name** V2xGnItsGnProtocolVersion

**Description** GeoNetworking protocol version as defined in Annex H of [14]

**Pre-compile time** X All Variants

GN packets that are not correctly verified and decrypted can be passed to the upper protocol entity

and decrypted are always dropped.

Received GN packets that are not correctly verified

for further processing.

**Link time** --

**Post-build time** --

**Parent Container** V2xGnGeneral

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00017]

**Type** EcucEnumerationParamDef

**Parent Container** V2xGnGeneral

**Multiplicity** 1

**Post-Build Variant Value** false

**Range**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00015]

**Parameter Name** V2xGnItsGnStationType

**Parameter Name** V2xGnItsGnSnDecapResultHandling

V2XGN\_NON\_ STRICT\_SEC\_ HANDLING

V2XGN\_STRICT\_ SEC\_HANDLING

**Link time** --

**Post-build time** --

**Description** Indicates the handling of the V2xM\_ReqDecap result code.

**Range** 0 .. 255

44 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Parent Container** V2xGnGeneral

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Range**

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Value** false

**Scope / Dependency** scope: local

**Parent Container** V2xGnGeneral

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[

**Default value** 0.001

**SWS Item** [ECUC\_V2xGn\_00018]

**Parameter Name** V2xGnMainFunctionPeriod

**Description** Station Type used in GeoNetworking protocol, RoadSideUnit (15) not

V2XFAC\_ST\_BUS --

V2XFAC\_ST\_CYCLIST --

V2XFAC\_ST\_HEAVYTRUCK --

V2XFAC\_ST\_LIGHTTRUCK --

V2XFAC\_ST\_MOPED --

V2XFAC\_ST\_MOTORCYCLE --

V2XFAC\_ST\_PASSENGERCAR --

V2XFAC\_ST\_PEDESTRIAN --

V2XFAC\_ST\_SPECIALVEHICLES --

V2XFAC\_ST\_TRAILER --

V2XFAC\_ST\_TRAM --

V2XFAC\_ST\_UNKNOWN --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

supported by AUTOSAR.

45 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Description** Specifies the period of main function V2xGn\_MainFunction in seconds. V2x

Gn does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

When enabled, transmission status information will be forwarded to the

**Pre-compile time** X All Variants

Enable/disables the API for reading the version information of the V2xGn

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

 true: enabled (ON) false: disable (OFF)

**Post-Build Variant** 

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_V2xGn\_00005]

**Parameter Name** V2xGnVersionInfoApi

Module.

**Parent Container** V2xGnGeneral

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 1

**Configuration** 

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00007]

**Parameter Name** V2xGnTxConfirmation

**Type** EcucBooleanParamDef

upper layer.

**Parent Container** V2xGnGeneral

46 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

 true: enabled (ON) false: disabled (OFF)

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This represents the reference to the Ethernet interface taken to transmit

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

the V2X-Packets to.

**Type** Symbolic name reference to EthIfController

**Type** EcucBooleanParamDef

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xGnEthIfRef

**Parent Container** V2xGnGeneral

**Multiplicity** 1

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**SWS Item** [ECUC\_V2xGn\_00019]

**Post-Build Variant** 

**Value Configuration** 

**Class**

47 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

V2xGnGeneral: EcucParamConfContainerDef

V2xGnVersionInfoApi: EcucBooleanParamDef defaultValue = false V2xGnDevErrorDetect: EcucBooleanParamDef defaultValue = false V2xGnTxConfirmation: EcucBooleanParamDef defaultValue = false V2xGnItsGnLocalGnAddr: EcucIntegerParamDef

min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

max = 18446744073709551615 defaultValue = 1 V2xGnItsGnProtocolVersion: EcucIntegerParamDef min = 0 max = 255 defaultValue = 1 V2xGnItsGnStationType: EcucEnumerationParamDef

V2xGnItsGnMaxSduSize: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 1398

> V2xGnItsGnLifetimeLocTE: EcucFloatParamDef

+parameter

V2xGnItsGnSnDecapResultHandling: EcucEnumerationParamDef

V2xGnMainFunctionPeriod: EcucFloatParamDef

V2xGnEthIfRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 0 max = 65535 defaultValue = 20

min = 0 max = INF defaultValue = 0.001

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

V2xGnItsGnMinUpdateFrequencyEPV: EcucFloatParamDef

V2XFAC\_ST\_UNKNOWN: EcucEnumerationLiteralDef

V2XFAC\_ST\_CYCLIST: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOTORCYCLE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

V2XFAC\_ST\_BUS: EcucEnumerationLiteralDef

V2XFAC\_ST\_HEAVYTRUCK: EcucEnumerationLiteralDef

+literal

+literal

+parameter

+literal

+literal

+literal

+literal

V2XFAC\_ST\_SPECIALVEHICLES: EcucEnumerationLiteralDef

V2xGnItsGnPaiInterval: EcucIntegerParamDef min = 0 max = 100 defaultValue = 80

+literal

+literal

+destination

V2xGnItsGnMaxGeoNetworkingHeaderSize: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 88 V2XFAC\_ST\_PEDESTRIAN: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOPED: EcucEnumerationLiteralDef

V2XFAC\_ST\_PASSENGERCAR: EcucEnumerationLiteralDef

V2XFAC\_ST\_LIGHTTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_TRAILER: EcucEnumerationLiteralDef

V2XFAC\_ST\_TRAM: EcucEnumerationLiteralDef

V2XGN\_NON\_STRICT\_SEC\_HANDLING: EcucEnumerationLiteralDef

> EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

V2XGN\_STRICT\_SEC\_HANDLING: EcucEnumerationLiteralDef

48 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-48-0"></span>**10.1.4 V2xGnBeaconService**

**SWS Item** [ECUC\_V2xGn\_00003]

**Name** V2xGnBeaconService

**SWS Item** [ECUC\_V2xGn\_00021]

**Container** V2xGnBeaconService

**Type** EcucFloatParamDef

**Range** [0.001 .. INF]

**Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_V2xGn\_00020]

**Parent Container** V2xGnBeaconService

the beacon service.

**Name** V2xGnItsGnBeaconServiceMaxJitter

**Container** V2xGn

**Configuration Parameters**

**Container** 

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** 0.75

**Variant Value** false

**Parent** 

**Parent** 

49 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Pre-compile time** X All Variants

**Description** This container contains the GeoNetworking configuration parameters related to

synchronization issues among GeoAdhoc routers.

**Link time** --

**Post-build time** --

**Parameter Name** V2xGnItsGnBeaconServiceRetransmitTimer

**Description** Duration of Beacon service retransmit timer [s].

Maximum beacon jitter [s]. The Jitter is used for the beacon retransmission. The actual jitter value is a random number between 0 and V2xGnItsGnBeaconService MaxJitter. The function introduces a random component for the timer to avoid

EcucFloatParamDef

V2xGnItsGnBeaconServiceMaxJitter: EcucFloatParamDef

**Pre-compile time** X All Variants

dependency: shall be a multiple of the V2xGnMainFunctionPeriod.

min = 0.001 max = INF defaultValue = 3

min = 0.001 max = INF

defaultValue = 0.75

**Link time** --

**Post-build time** --

EcucParamConfContainerDef V2xGnItsGnBeaconServiceRetransmitTimer:

+parameter

+parameter

**Type** EcucFloatParamDef

**Range** [0.001 .. INF]

**Scope / Dependency** scope: local

<span id="page-49-0"></span>**10.1.5 V2xGnPacketForwarding**

**SWS Item** [ECUC\_V2xGn\_00004]

**Name** V2xGnPacketForwarding

packet forwarding.

**SWS Item** [ECUC\_V2xGn\_00032]

**Container** 

**Container** V2xGn

**Configuration Parameters**

**Parent** 

**Default value** 3

**Value Configuration Class**

**No Included Containers**

V2xGnBeaconService:

**Post-Build Variant Value** false

50 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Description** This container contains the GeoNetworking configuration parameters related to

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parameter Name** V2xGnItsGnBcForwardingPacketBufferSize

**Description** Size of BC forwarding packet buffer [Byte].

**Parent Container** V2xGnPacketForwarding

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 1024000

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00029]

**Parameter Name** V2xGnItsGnCbfMaxTime

**Parent Container** V2xGnPacketForwarding

**Type** EcucFloatParamDef

packet buffer [s]

**Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Range** ]0 .. INF[

**Default value** 0.001

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00028]

**Parameter Name** V2xGnItsGnCbfMinTime

**Parent Container** V2xGnPacketForwarding

**Post-Build Variant** 

**Value Configuration** 

**Class**

51 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Description** Minimum duration a GeoNetworking packet shall be buffered in the CBF

**Link time** --

**Post-build time** --

**Description** Maximum duration a GeoNetworking packet shall be buffered in the CBF

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

packet buffer [s]

**Multiplicity** 1

**Range** ]0 .. INF[

**Default value** 0.001

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 256000

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00022]

**Parameter Name** V2xGnItsGnDefaultHopLimit

travels.

**Parent Container** V2xGnPacketForwarding

**Type** EcucIntegerParamDef

**Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**SWS Item** [ECUC\_V2xGn\_00033]

**Parent Container** V2xGnPacketForwarding

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

**Parameter Name** V2xGnItsGnCbfPacketBufferSize

**Description** Size of CBF packet buffer [Byte]

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Type** EcucFloatParamDef

52 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Description** Default hop limit indicating the maximum number of hops a packet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Range** 0 .. 255

**Default value** 10

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 60

**Post-Build Variant Value** false

**SWS Item** [ECUC\_V2xGn\_00024]

**Parent Container** V2xGnPacketForwarding

**Description** Default packet lifetime [s].

**Type** EcucFloatParamDef

**Range** [0 .. 6300]

**Parameter Name** V2xGnItsGnDefaultPacketLifetime

**Default value** 1000

**Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item** [ECUC\_V2xGn\_00030]

**Parent Container** V2xGnPacketForwarding

**Type** EcucIntegerParamDef

**Parameter Name** V2xGnItsGnDefaultMaxCommunicationRange

**Description** Default theoretical maximum communication range [m]

53 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Value Configuration Class Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0

**Value Configuration Class**

**Multiplicity** 1

**Default value** 8

**Multiplicity Configuration** 

**Class**

**Post-Build Variant Multiplicity** true

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00035]

**Parameter Name** V2xGnItsGnDplLength

**Type** EcucIntegerParamDef

**Parent Container** V2xGnPacketForwarding

[18])

**Range** 0 .. 255

**SWS Item** [ECUC\_V2xGn\_00034]

**Parent Container** V2xGnPacketForwarding

**Type** EcucIntegerParamDef

**Parameter Name** V2xGnItsGnDefaultTrafficClass

**Description** Forwarding: Default traffic class

54 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Link time** --

**Post-build time** --

**Description** Length of Duplicate Packet List (DPL) per source (clause A.2 of

Forwarding of GBC/GAC packet if GeoAdhoc router is located outside the

**Pre-compile time** X All Variants

Maximum size of the geographical area for a GBC and GAC packet [km2]. If the geographical area size exceeds the maximum value, the GeoNetworking packet

**Link time** --

**Post-build time** --

shall not be sent (source) and not be forwarded (forwarder).

**SWS Item** [ECUC\_V2xGn\_00031]

**Parent Container** V2xGnPacketForwarding

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00027]

**Container** V2xGnPacketForwarding

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

**Parameter Name** V2xGnItsGnMaxGeoAreaSize

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Multiplicity** 1

**Default value** 80

**Variant Value** false

**Parameter Name** V2xGnItsGnGeoAreaLineForwardingUsed

destination GeoArea.

 true: enabled (ON) false: disabled (OFF)

55 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Maximum packet data rate for a GeoAdhoc router [Byte/s]. If the mean (EMA) packet data rate a of a GeoAdhoc router exceeds the value, packets from this

GeoAdhoc router (source or sender) are not forwarded.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Dependency** scope: local

**SWS Item** [ECUC\_V2xGn\_00025]

**Parent Container** V2xGnPacketForwarding

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Default value** 100000

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 1

**Range** ]0 .. 1]

**Default value** 0.9

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_V2xGn\_00026]

**Parent Container** V2xGnPacketForwarding

**Type** EcucFloatParamDef

**Parameter Name** V2xGnItsGnMaxPacketDataRateEmaBeta

PDR in percent.

**Parameter Name** V2xGnItsGnMaxPacketDataRate

56 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Weight factor for the Exponential Moving Average of the packet data rate

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_V2xGn\_00023]

**Parent Container** V2xGnPacketForwarding

**Type** EcucFloatParamDef

**Range** [0 .. 6300]

**Scope / Dependency** scope: local

**Default value** 600

**Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Parameter Name** V2xGnItsGnMaxPacketLifetime

**Description** Upper limit of the maximum lifetime [s]

57 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-57-0"></span>V2xGnItsGnDefaultHopLimit: EcucIntegerParamDef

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

> V2xGnItsGnCbfPacketBufferSize: EcucIntegerParamDef

V2xGnItsGnDefaultTrafficClass: EcucIntegerParamDef

V2xGnItsGnDplLength: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 10

min = 0 max = 6300 defaultValue = 600

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 6300 defaultValue = 60

min = 0 max = 4294967295 defaultValue = 100000

defaultValue = 0.9 max = 1 min = 0

defaultValue = 80

min = 0 max = INF defaultValue = 0.001

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF defaultValue = 0.001

min = 0 max = 65535 defaultValue = 1000

min = 0

min = 0 defaultValue = 256000

min = 0 max = 255 defaultValue = 0

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535 defaultValue = 8 lowerMultiplicity = 1 upperMultiplicity = 1

defaultValue = false

defaultValue = 1024000

V2xGnPacketForwarding: EcucParamConfContainerDef

58 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-58-0"></span>**10.2Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[3\].](#page-7-12)

59 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking

<span id="page-59-0"></span>**11 Not applicable requirements**

SRS\_V2X\_00741, SRS\_V2X\_00301)

SRS\_V2X\_00323, SRS\_V2X\_00511)

SRS\_V2X\_00174)

SRS\_V2X\_00391, SRS\_V2X\_00232, SRS\_V2X\_00245)

**[SWS\_V2xGn\_NA\_00001]** ⌈ This requirement references all not applicable access layer requirements ⌋ (SRS\_V2X\_00451, SRS\_V2X\_00322, SRS\_V2X\_00242,

requirements ⌋ (SRS\_V2X\_00711, SRS\_V2X\_00291, SRS\_V2X\_00318,

requirements ⌋ (SRS\_V2X\_00405, SRS\_V2X\_00413, SRS\_V2X\_00163, SRS\_V2X\_00412, SRS\_V2X\_00407, SRS\_V2X\_00406, SRS\_V2X\_00184,

requirements from SRS V2X ⌋ (SRS\_V2X\_00190, SRS\_V2X\_00193,

**[SWS\_V2xGn\_NA\_00002]** ⌈ This requirement references all not applicable facility layer

**[SWS\_V2xGn\_NA\_00003]** ⌈ This requirement references all not applicable security

**[SWS\_V2xGn\_NA\_00004]** ⌈ This requirement references all not applicable other

SRS\_V2X\_00207, SRS\_V2X\_00214, SRS\_V2X\_00693, SRS\_V2X\_00189,

60 of 60 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking