**Document Title** Specification of Vehicle-2-X

**Document Change History**

Editorial changes

Initial Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

**Document Identification No** 793

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Geo Networking

1 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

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

2 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

<span id="page-4-1"></span>assumed that the reader is familiar with this specification.

explained in sections [1.2](#page-5-0) and chapter [7](#page-15-0) of this document.

Software architecture [\[1\]](#page-7-9) is shown in [Figure 1.](#page-4-2)

AUTOSAR architecture.

**1.1 Architectural overview**

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X GeoNetworking (V2xGn).

The base for this document is the GeoNetworking specification [\[18\]\[19\].](#page-8-1) It is

V2xGn together with Vehicle-2-X Facilities (V2xFac) [\[8\],](#page-7-3) Vehicle-2-X Basic Transport (V2xBtp) [\[9\],](#page-7-4) Vehicle-2-X Management (V2xM) [\[10\]](#page-7-5) and AUTOSAR BSW modules Ethernet Interface (EthIf) [\[5\],](#page-7-6) Wireless Ethernet Driver (WEth) [\[11\]](#page-7-7) and Wireless Ethernet Transceiver Driver (WEthTrcv) [\[12\]](#page-7-8) forms the V2X stack within the

V2xGn provides services to and is dependent on the upper V2xBtp module and uses the services of and gets services from the lower EthIf module to realize its functions

Positioning of the V2xGn module within the AUTOSAR BSW and the Layered

5 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-4-2"></span>**Figure 1 – AUTOSAR BSW software architecture – V2xGn module scope**

<span id="page-5-0"></span>**1.2 Functional overview**

extensions for a specific ITS technology.

module.

The internal functionality of the V2xGn module should comply to the medium independent specification of the GeoNetworking protocol [\[18\]](#page-8-1) and the medium

dependent specification of the GeoNetworking protocol [\[19\],](#page-8-2) relying on ETSI ITS-G5 technology as medium. The module provides services to the upper V2xBtp module specified in [\[9\]](#page-7-4) and in order to provide its packet transport services, it relies on the lower EthIf module [\[5\].](#page-7-6) Vehicle-2-X specific data is also exchanged with the V2xM

GeoNetworking protocol is a set of network layer functionalities that enables ad hoc communication without infrastructure support using geographical positions of the communicating entities. It supports communication among individual Intelligent Transport System (ITS) station and distribution of packets in geographical areas. As GeoNetworking can be executed over different ITS technologies such as ITS-G5 and infrared, GeoNetworking specification consists of a standard for media-independent functionality [\[18\]](#page-8-1) which specifies all functions that are common to all ITS access technologies and one or more media-dependent specifications [\[19\]](#page-8-2) which includes

6 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

GN-SDU GeoNetworking Service Data Unit ITS Intelligent Transport System MAC Medium Access Control SHB Single Hop Broadcast

TSB Topologically Scoped Broadcast

contained in the AUTOSAR glossary [\[4\].](#page-7-10)

BTP Basic Transport Protocol CBF Contention-Based Forwarding

DET Default Error Tracer

GAC GeoAnycast GBC GeoBroadcast GN GeoNetworking

TC Traffic Class

*Abbreviation / Acronym:*

The following acronyms and abbreviations have a local scope and are therefore not

7 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-9"></span>[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-7-4"></span>[9] Specification of Vehicle-2-X Basic Transport AUTOSAR\_SWS\_V2XBasicTransport.pdf

<span id="page-7-5"></span>[10] Specification of Vehicle-2-X Management AUTOSAR\_SWS\_V2XManagement.pdf

<span id="page-7-7"></span>[11] Specification of Wireless Ethernet Driver AUTOSAR\_SWS\_WirelessEthernetDriver.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

ETSI EN 302 665 V1.1.1 (2010-09)

GeoNetworking; Part 1: Requirements ETSI EN 302 636-1 V1.2.1 (2014-04)

<span id="page-7-8"></span>[12] Specification of Wireless Ethernet Transceiver Driver AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver.pdf

[13] Intelligent Transport Systems (ITS); Communications Architecture

[14] Intelligent Transport Systems (ITS); Vehicular Communications;

AUTOSAR\_TR\_Glossary

<span id="page-7-6"></span>[5] Specification of Ethernet Interface

<span id="page-7-13"></span>[6] Specification of ECU State Manager

<span id="page-7-12"></span>[7] Specification of Default Error Tracer

<span id="page-7-3"></span>[8] Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-7-11"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents** 

<span id="page-7-10"></span>[4] Glossary

8 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

[15] Intelligent Transport Systems (ITS); Vehicular Communications;

[16] Intelligent Transport Systems (ITS); Vehicular Communications

[17] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-8-1"></span>[18] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-8-2"></span>[19] Intelligent Transport Systems (ITS); Vehicular Communications;

between security entity and network and transport layer

between access layer and network and transport layer

http://standards.ieee.org/develop/regauth/ethertype/eth.txt

GeoNetworking; Part 5: Transport Protocols; Sub-part 1: Basic Transport

GeoNetworking Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 1: Media-Independent

GeoNetworking; Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 2: Media-dependent

[20] Intelligent Transport Systems (ITS); OSI cross-layer topics; Part 8: Interface

[21] Intelligent Transport Systems (ITS); OSI cross-layer topics; Part 10: Interface

<span id="page-8-4"></span>[23] Intelligent Transport Systems (ITS); Harmonized Channel Specifications for

Intelligent Transport Systems operating in the 5 GHz frequency band between

GeoNetworking Part 3: Network Architecture

GeoNetworking; Part 2: Scenarios ETSI EN 302 636-2 V1.2.1 (2013-11)

ETSI EN 302 636-3 V1.2.1 (2014-12)

ETSI EN 302 636-5-1 V1.2.1 (2014-08)

ETSI EN 302 636-4-1 V1.2.1 (2014-07)

ETSI TS 102 636-4-2 V1.1.1 (2013-10)

ETSI TS 102 723-10 V1.1.1 (2012-11)

C2CCC\_RS\_2037\_BSP\_Requirements.docx

access layer and network and transport layer

ETSI TS 102 724 V1.1.1 (2012-10)

Protocol

Functionality

functionalities for ITS-G5

ETSI TS 102 723-8

<span id="page-8-3"></span>[22] C2C-CC BSP Requirement

<span id="page-8-5"></span>[24] List of EtherTypes by IEEE

<span id="page-8-0"></span>**3.3 Related specification**

[\[3\]](#page-7-11) which is also valid for V2xGn.

required specification for V2xGn.

9 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

Thus, the specification SWS BSW General [\[3\]](#page-7-11) shall be considered as additional and

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

<span id="page-9-0"></span>**4 Constraints and assumptions**

in future releases of the AUTOSAR standard.

future releases of the AUTOSAR standard.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

 The GeoNetworking protocol and therefore the V2xGn module requires a broadcast capable access layer in order to provide transmit services.

 Wireless Communication supports IEEE 802.11p only. Other 802.11 standards (e.g. for infrastructure networks and integration with TCP/IP) can be extended

The V2X modules follow the guidance regarding the Day-1 scenarios defined

communication as defined by ETSI. Extension to other regions are planned for

by the Basic System Standards Profile from Car-2-Car-Consortium. AUTOSAR R4.3.0 only focuses on the European version of car-to-car

<span id="page-9-1"></span>**4.1 Limitations**

10 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

**5.3 AUTOSAR Ethernet Interface (EthIf)**

<span id="page-10-3"></span>The EcuM [\[6\]](#page-7-13) is responsible for the initialization of V2xGn.

<span id="page-10-5"></span>The V2xBtp is the upper layer module of the V2xGn module.

**5.5 AUTOSAR Vehicle-2-X Management (V2xM)**

<span id="page-10-6"></span>are configure for the V2xM and are used by V2xGn.

**5.6 File structure**

<span id="page-10-7"></span>**5.6.1 Code file structure**

**5.6.2 Header file structure**

<span id="page-10-1"></span>modules use.

This section describes the relations of the V2xGn module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xGn module and the V2xGn services that these

<span id="page-10-2"></span>In development mode, the V2xGn module reports errors through DET [\[7\].](#page-7-12)

<span id="page-10-4"></span>The Ethernet Interface is the lower layer module of the V2xGn module.

**5.4 AUTOSAR Vehicle-2-X Basic Transport Protocol (V2xBtp)**

V2xM is used for interchange of Data with other V2X-Modules. Security mechanisms

<span id="page-10-8"></span>For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral* [\[3\].](#page-7-11)

**[SWS\_V2xGn\_00001]** ⌈ The implementation header files shall include *V2x\_GeneralTypes.h*. ⌋ (SRS\_BSW\_00301, SRS\_BSW\_00456)

[Figure 2](#page-11-0) shows the include hierarchy of the V2xGn module.

11 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

**[SWS\_V2xGn\_00006]** ⌈ Generic type definitions of the V2xGn module which are described in section [8.2](#page-20-2) shall be located in the header file V2xGn\_Types.h. ⌋ ( )

12 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-11-0"></span>**Figure 2 – Code and header file structure of the V2xGn Module**

SWS\_V2xGn\_20169, SWS\_V2xGn\_20181, SWS\_V2xGn\_20260, SWS\_V2xGn\_20262, SWS\_V2xGn\_20263, SWS\_V2xGn\_20264, SWS\_V2xGn\_20265, SWS\_V2xGn\_20266, SWS\_V2xGn\_20267, SWS\_V2xGn\_20268, SWS\_V2xGn\_20269, SWS\_V2xGn\_20270,

SWS\_V2xGn\_00026, SWS\_V2xGn\_20251

SWS\_V2xGn\_00012, SWS\_V2xGn\_20251

SWS\_V2xGn\_00028, SWS\_V2xGn\_00091, SWS\_V2xGn\_00112, SWS\_V2xGn\_00115

SWS\_V2xGn\_00001

SWS\_V2xGn\_00078

SWS\_V2xGn\_00001

SWS\_V2xGn\_20401

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_00026

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_NA\_4

SWS\_V2xGn\_NA\_4

SWS\_V2xGn\_NA\_4

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00345 BSW Modules shall support

BSW Modules

SRS\_BSW\_00456 - A Header file shall be

SRS\_V2X\_00010 The implementation of the

SRS\_V2X\_00160 The V2X system shall use

entities

SRS\_V2X\_00163 The ''verification'' of a

SRS\_V2X\_00164 The V2X system shall only

SRS\_V2X\_00174 The V2X system shall support

SRS\_V2X\_00176 The V2X system shall change pseudonyms

SRS\_V2X\_00184 The V2X system shall allow

SRS\_V2X\_00189 The V2X system shall be able

SRS\_V2X\_00190 The V2X system shall handle

SRS\_V2X\_00193 The V2X system shall use ITS time as time base

manner

signing requests

SRS\_V2X\_00161 The V2X system shall employ

Network layer

**Requirement Description Satisfied by**

Modules shall only import the

defined in order to harmonize

necessary information

pre-compile configuration

V2X system shall follow additional guidance given by C2C-CC requirements

end-to-end security for communication to external

the security envelope on its

message shall comprise at least cryptographic verification of the message's signature

forward verified messages

key origin authentication for the new (long-term or pseudonym) public keys that are provided in certificate

applications to block the pseudonym change

to estimate vehicle states

vehicle states in a consistent

SRS\_V2X\_00207 The difference between SWS\_V2xGn\_NA\_4

13 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

SWS\_V2xGn\_NA\_4

SWS\_V2xGn\_NA\_1

SWS\_V2xGn\_NA\_1

SWS\_V2xGn\_NA\_1

SWS\_V2xGn\_NA\_1

SWS\_V2xGn\_20259

SWS\_V2xGn\_NA\_2

SWS\_V2xGn\_NA\_2

SWS\_V2xGn\_NA\_2

SWS\_V2xGn\_NA\_1

SWS\_V2xGn\_NA\_4

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_20414, SWS\_V2xGn\_NA\_1

Station clock and time base

applications to deactivate transmission of CAMs

cooperate with tolling zone

CAM generation such that no CAM messages will be

per-packet transmission

the life time of all DENM

send messages with valid

Layer shall handle DENM

Layer shall generate traces

services to avoid channel congestion of the shared

mitigation techniques to avoid disturbing other services operating at nearby

shall be estimated

stations in vicinity

shall be configurable

SRS\_V2X\_00214 The V2X system shall allow

SRS\_V2X\_00232 The V2X system shall

SRS\_V2X\_00239 The V2X DCC mechanism

SRS\_V2X\_00242 The V2X system shall manage

dropped

SRS\_V2X\_00245 The V2X system shall support

power control

postion and time

and path histories

SRS\_V2X\_00259 The V2X system shall manage

packets

SRS\_V2X\_00291 The V2X system shall only

SRS\_V2X\_00301 The V2X system's Facility

SRS\_V2X\_00318 The V2X system's Facility

media

repetition

SRS\_V2X\_00322 The V2X system shall provide

SRS\_V2X\_00323 The V2X system shall provide

frequencies

layer shall be ITS-G5

support services for confidentiality

envelope shall be generated depending on the message

end security envelope shall be generated using a private key corresponding to a valid

SRS\_V2X\_00391 The V2X system's access

compliant

SRS\_V2X\_00405 The V2X basic system shall

SRS\_V2X\_00406 The end-to-end security

type

SRS\_V2X\_00407 The signature in the end-to-

14 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

SWS\_V2xGn\_20250, SWS\_V2xGn\_20251, SWS\_V2xGn\_20252, SWS\_V2xGn\_20255, SWS\_V2xGn\_20258, SWS\_V2xGn\_20414,

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_NA\_3

SWS\_V2xGn\_NA\_1

SWS\_V2xGn\_NA\_4

SWS\_V2xGn\_20415

SWS\_V2xGn\_NA\_4

SWS\_V2xGn\_NA\_2

SWS\_V2xGn\_NA\_2

authorization ticket (pseudonym certificate)

the driver about the expiration of the pseudonym certificates

the driver about the expiration of the Long Term Certificates

layer shall be compliant to the ETSI Harmonized Channel

services for communication to multiple, geographically scattered and movable entities

SRS\_V2X\_00412 The V2X system shall inform

SRS\_V2X\_00413 The V2X system shall inform

SRS\_V2X\_00451 The V2X system's access

Specifications

SRS\_V2X\_00511 The V2X system shall provide

SRS\_V2X\_00531 The V2X system's Networking

SRS\_V2X\_00693 The V2X system shall provide

SRS\_V2X\_00711 The V2X system's CA basic

Service

**Note:**

requirement has its origin:

and not inherited.

C2C-CC Basic System Profile

SRS\_V2X\_00741 The V2X system's DEN basic

Layer shall support addressing based on geographic coordinates

functionality for generating traces and path histories

service shall be compliant to

Cooperative Awareness Basic

service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service

ETSI Specification of

15 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

Requirement IDs within this document have an encoding to state where each

- SWS items starting with a leading 0 (SWS\_V2xM\_0xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_V2xM\_2xxxx) are inherited from

<span id="page-15-0"></span>**7 Functional specification**

**[SWS\_V2xGn\_00012]** ⌈ The V2xGn Module shall implement the GeoNetworking

**[SWS\_V2xGn\_20250]** ⌈ All default constants and parameters of the V2xGn module not defined or overwritten in the current document shall be set as specified in Annex

**[SWS\_V2xGn\_20251]** ⌈ The V2xGn module shall be implemented assuming the ETSI parameter itsGnSecurity is constantly set to ENABLED. ⌋ (SRS\_V2X\_00531,

**[SWS\_V2xGn\_20252]** ⌈ The V2xGn module shall only support anonymous address

**[SWS\_V2xGn\_20255]** ⌈ The V2xGn module shall support geo-areas areas of up to 80 km2. In consequence, the itsGnMaxGeoAreaSize shall have a value of 80. It is

**[SWS\_V2xGn\_20414]** ⌈ The V2xGn module shall be implemented with respect to the

**[SWS\_V2xGn\_00130]** ⌈ The V2xGn module shall get the pointer to the current time

**[SWS\_V2xGn\_00020]** ⌈ The GeoNetworking protocol shall only support the packet header types Single Hop Broadcast packet header, GeoBroadcast packet headers

**[SWS\_V2xGn\_20258]** ⌈ The V2xGn module shall set the LifeTime field of all SHB packets to 1 second. Consequently, the multiplier bit of the LT field shall be set to 1

**[SWS\_V2xGn\_20259]** ⌈ The V2xGn module shall set the LifeTime field of all GBC

packets to the value of the maxPacketLifetime from the transmit parameters

and the base bit of the LT field shall be set to 1. ⌋ (SRS\_V2X\_00531)

configurable by the configuration option V2xGnItsGnMaxGeoAreaSize. ⌋

ETSI parameter itsGnIfType constantly set to ITS-G5. ⌋ (SRS\_V2X\_00531,

<span id="page-15-2"></span>information via V2xM\_GetRefTimePtr within the V2xGn\_Init function. ⌋ ( )

**7.2 GeoNetworking Packet Structure and Format**

Protocol as defined in [\[18\],](#page-8-1) [\[19\]](#page-8-2) and [\[22\]](#page-8-3) unless specified otherwise in this

**[SWS\_V2xGn\_00013]** ⌈ The GeoNetworking Protocol shall support the

GeoNetworking related requirements specified in [\[22\]](#page-8-3) ⌋ ( )

<span id="page-15-1"></span>**7.1 General Functionality**

document.⌋ (SRS\_V2X\_00161)

G of [\[18\].](#page-8-1) ⌋ (SRS\_V2X\_00531)

(SRS\_V2X\_00531)

SRS\_V2X\_00391)

and Beacon packet header.

⌋ ( )

SRS\_V2X\_00160, SRS\_V2X\_00161)

configuration mode. ⌋ (SRS\_V2X\_00531)

16 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

TxParams.The value of the LifeTime field shall not exceed the

**7.3 GeoNetworking Protocol Operations**

<span id="page-16-0"></span>(SRS\_V2X\_00531)

beaconing. ⌋ ( )

<span id="page-16-1"></span>**7.3.1 Network Management**

<span id="page-16-2"></span>**7.3.2 Security Mechanisms**

SRS\_V2X\_00164)

(SRS\_V2X\_00176)

itsGnMaxPacketLifetime, specified in [\[18\],](#page-8-1) Annex G. ⌋ (SRS\_V2X\_00259)

**[SWS\_V2xGn\_20415]** ⌈ itsGnMinPacketRepetitionInterval is not applicable (N/A). ⌋

**[SWS\_V2xGn\_00022]** ⌈ The V2xGn module shall update the local position and time

**[SWS\_V2xGn\_00023]** ⌈ The V2xGn module shall support GeoNetworking beaconing.

information. The minimum update frequency is configured by the configuration parameter V2xGnItsGnMinUpdateFrequencyLPV. The scheduled function

The scheduled function V2xGn\_MainFunction()shall be used for the cyclic

**[SWS\_V2xGn\_20269]** ⌈ The V2xGn module shall only send beacons with the

Maintainance. The scheduled function V2xGn\_MainFunction()shall be used for

**[SWS\_V2xGn\_00129]** ⌈ The V2xGn module shall get the current position and time

**[SWS\_V2xGn\_00026]** ⌈ The V2xGn module shall use security services provided by V2xM V2xM\_V2xGn\_ReqEncap and V2xM\_V2xGn\_ReqDecap.⌋ (SRS\_V2X\_00160,

**[SWS\_V2xGn\_00028]** ⌈ The V2xGn shall suspend transmission of messages and

clear transmit buffers when a pseudonym changes is in preparation. ⌋

**Note:** The V2xM will notify the V2xGn about pseudonym changes via

**[SWS\_V2xGn\_00081]** ⌈ The V2xGn module shall support Location Table

information via V2xM\_GetPositionAndTime within the MainFunction. ⌋ ( )

V2xGn\_MainFunction()shall be used for the cyclic update. ⌋ ( )

Position Accuracy Indicator (PAI) set to 1. ⌋ (SRS\_V2X\_00010)

the cyclic maintainance of the Location Table. ⌋ ( )

V2xGn\_V2xM\_PreparePseudonymChange, V2xGn\_V2xM\_CommitPseudonymChange and

V2xGn\_V2xM\_AbortPseudonymChange.

17 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-17-0"></span>**7.4 Message Forwarding**

**7.5 Message Transmission**

during the V2xGn\_Transmit context. ⌋()

the V2xGn\_Transmit context. ⌋ ( )

V2xBtp\_TxConfirmation() callback.⌋ ( )

should be set to 0. ⌋ (SRS\_V2X\_00010)

⌋ (SRS\_V2X\_00010)

**[SWS\_V2xGn\_00082]** ⌈

**[SWS\_V2xGn\_00083]** ⌈

**[SWS\_V2xGn\_20266]** ⌈ The V2xGn module shall only support GeoBroadcast

**[SWS\_V2xGn\_20267]** ⌈ When forwarding packets, the V2xGn module shall use the

**[SWS\_V2xGn\_20169]** ⌈ The V2xGn module shall check the distance from the sender position - in the security envelope, if available - and forward only messages with a

forwarding algorithms specified in [\[18\]](#page-8-1) Annex E.3. ⌋ (SRS\_V2X\_00010)

<span id="page-17-1"></span>distance from the sender of equal or less than 6 km. ⌋ (SRS\_V2X\_00010)

V2xGn\_Transmit() to enable transmit requests from the V2xBtp Module. ⌋ ( )

The V2xGn module shall use EthIf\_ProvideTxBuffer to aquire a buffer within the Wireless Ethernet Driver for a V2X Packet to be transmitted. This has to be done

The V2xGn module shall provide transmission parameters to the Wireless Ethernet Driver for a V2X Packet to be transmitted via an API call to EthIf\_SetBufWTxParams.

EthIf\_Transmit() API provided by the EthIf Module. This has to be done during

**[SWS\_V2xGn\_00035]** ⌈ The V2xGn module shall transmits packets using the

**[SWS\_V2xGn\_00036]** ⌈ If the configuration parameter V2xGnTxConfirmation is enabled, the V2xGn module shall provide information about the status of the

**[SWS\_V2xGn\_20260]** ⌈ The V2xGn module shall buffer GBC packets when no neighbours are available (store-carry-forward). Consequently, the SCF bit of the TC

**[SWS\_V2xGn\_20262]** ⌈ The V2xGn module is not required to offload packets to another channel. Consequently, the channel offload bit of the TC (Traffic Class) field

(Traffic Class) field of GBC packets shall be set to 1. ⌋ (SRS\_V2X\_00010)

down to track the status of the packet) to the V2xBtp Module via the

transmission with an associated ID (generated by the V2xFac module and handed

**[SWS\_V2xGn\_00034]** ⌈ The V2xGn module shall provide the API

This has to be done during the V2xGn\_Transmit context. ⌋()

DCC profile DP3 as defined in [\[23\].](#page-8-4) ⌋ (SRS\_V2X\_00010)

18 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

**[SWS\_V2xGn\_20263]** ⌈ The V2xGn module shall only use the DCC profiles specified in [SWS\_WEth\_20235]. Consequently, the DCC Profile ID bits of the TC (Traffic Class) field shall only use the DPID values defined in **[SWS\_WEth\_20235]**.

**[SWS\_V2xGn\_20264]** ⌈ The V2xGn shall set the itsGnIsMobile bit of the Flags field

**[SWS\_V2xGn\_20265]** ⌈ The V2xGn shall set the Maximum Hop Limit (MHL) field to

**[SWS\_V2xGn\_20270]** ⌈ All GeoNetworking frames sent by the V2xGn module shall use the EtherType value 0x8947 as listed by the IEEE Registration Authority at [\[24\].](#page-8-5) ⌋

**[SWS\_V2xGn\_20401]** ⌈ The GN Source Address shall be constructed as follows:

**[SWS\_V2xGn\_00128]** ⌈ The V2xGn module shall call V2xM\_GetGlobalTxParams that delivers own channel CBR information set in the GeoNetworking header to be

**[SWS\_V2xGn\_00038]** ⌈ The V2xGn module shall create a unique TransactionId for each received packet. This TransactionId is handed up to track the received packets

**[SWS\_V2xGn\_00039]** ⌈ The V2xGn module shall indicate received packets via the

**[SWS\_V2xGn\_20268]** ⌈ The V2xGn module shall only use duplicate packet detection

significant 32 bit of the pseudonym identifier of type HashedId8 with the pseudonym identifier of another ITS station, it shall change the pseudonym if the certificate

**[SWS\_V2xGn\_00127]** ⌈ The V2xGn module shall call V2xM\_SetGlobalRxParams

**[SWS\_V2xGn\_00084]** ⌈ The V2xGn module shall get the reception status of a received packet during the V2xGn\_RxIndication() from the EthIf module with a

**[SWS\_V2xGn\_20181]** ⌈ If the V2xGn module detects a collision of the least

corresponding to the other pseudonym ID is valid. ⌋ (SRS\_V2X\_00010)

with CBR information extracted from the GeoNetworking header. ⌋ ( )

V2xBtp\_RxIndication() callback to the BTP module. ⌋ ( )

as specified in [\[18\]](#page-8-1) Annex A.2 and A.3. ⌋ (SRS\_V2X\_00010)

Set the field MID (bits 16 to 63) to the value of the MAC address.

 Set the field ST (bits 1 to 5) to the station type of the ITS-S. The station type in the GN source address shall be identical to the station type in CAMs/DENMs.

to 1. ⌋ (SRS\_V2X\_00010)

10. ⌋ (SRS\_V2X\_00010)

Set the field M (bit 0) to 0.

Set all bits of the field SCC (bits 6 to 15) to 0.

(SRS\_V2X\_00010)

⌋ (SRS\_V2X\_00010)

**7.6 Message Reception**

and is used for verification on demand. ⌋ ( )

call to EthIf\_GetBufWRxParams(). ⌋ ( )

<span id="page-18-0"></span>transmitted. ⌋ ( )

19 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

**[SWS\_V2xGn\_00131]** ⌈ The V2xGn module shall use V2xM\_CalcDistance when calculations of geographical distances are necessary for the V2xGn protocol

This chapter lists and classifies all errors that can be detected within this software module. Each error is classified according to relevance (development / production)

**[SWS\_V2xGn\_00041]** The following table lists development errors that shall be distinguished by the V2xGn module. V2xGn shall report them to the DET, if

V2XGN\_E\_PARAM 0x01

V2XGN\_E\_PARAM\_POINTER 0x02

V2XGN\_E\_UNINIT 0x03

V2XGN\_E\_INIT\_FAILED 0x04

*Type of error Related error code Value [hex]*

<span id="page-19-1"></span>and related error code. For development errors, a value is defined.

operations. ⌋ ( )

⌈

parameter

pointer

⌋ ( )

<span id="page-19-0"></span>**7.7 Error classification**

**7.7.1 Development Errors**

API service called with invalid

API service called with invalid

API service called with invalid

<span id="page-19-2"></span>**7.7.2 Runtime Errors**

**7.7.3 Transient Faults**

<span id="page-19-3"></span>There are no runtime errors.

<span id="page-19-4"></span>There are no transient faults.

**7.7.4 Production Errors**

<span id="page-19-5"></span>There are no production errors.

**7.7.5 Extended Production Errors**

There are no extended production errors.

API service used without module initialization

configuration pointer

development error detection is enabled.

20 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-20-0"></span>**8 API specification**

<span id="page-20-1"></span>**8.1 Imported types** 

**[SWS\_V2xGn\_00042]** ⌈

*Module Imported Type* ComStack\_Types BufReq\_ReturnType Eth\_GeneralTypes Eth\_BufIdxType

Std\_Types Std\_ReturnType

V2x\_GeneralTypes V2x\_ChanType

V2xBtp V2xBtp\_RxParamsType

WEth\_GeneralTypes WEth\_BufWRxParamIdType

**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 V2xGn\_ConfigType**

*Type:* Structure

**8.2.2 V2xGn\_TxParamsType**

*Name:* V2xGn\_TxParamsType

**[SWS\_V2xGn\_00063]** ⌈

*Type:* Structure

*Name:* V2xGn\_ConfigType

*Range:* implementation

specific

**[SWS\_V2xGn\_00043]** ⌈

<span id="page-20-2"></span>⌋ ()

<span id="page-20-4"></span>⌋ ()

Eth\_FrameType

Std\_VersionInfoType

V2x\_GnAddressType

V2x\_GnTxResultType V2x\_GnUpperProtocolType V2x\_PseudonymType V2x\_SecProfileType V2x\_SecReportType V2x\_SecReturnType V2x\_TrafficClassIdType

V2x\_GnDestinationAreaType V2x\_GnDestinationType

WEth\_BufWTxParamIdType

*Description:* Configuration data structure of the V2xGn module.

V2x\_GnLocalPositionVectorType V2x\_GnPacketTransportType

In this chapter all types included from the following files are listed:

21 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Element:* V2x\_GnUpperProtocolType upperProtocol The protocol which

implementation specific.

The content of the configuration data structure is

V2x\_GnPacketTransportType transportType Specifies the packet

V2x\_GnDestinationAreaType destinationArea Destination area for

V2x\_GnAddressType destinationAddress Destination address for

V2x\_GnDestinationType destinationType Select which destination

V2x\_SecProfileType secProfile Parameters depending on

uint16 maxPacketLifetime Time a packet can be

V2x\_TrafficClassIdType trafficClassId Set of parameter

<span id="page-21-0"></span>*Description:* Structure containing parameters for the V2xGn\_Transmit() API.

**8.3** ⌋ **() Function definitions**

*Syntax:* void V2xGn\_Init(

)

None

*Description:* Initializes the V2xGn module.

void

<span id="page-21-1"></span>**8.3.1 V2xGn\_Init**

**[SWS\_V2xGn\_00068]** ⌈ *Service name:* V2xGn\_Init

*Service ID[hex]:* 0x01

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_V2xGn\_00069]** ⌈

*Service ID[hex]:* 0x02

*Sync/Async:* Synchronous

*Parameters (inout):*

<span id="page-21-2"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.2 V2xGn\_GetVersionInfo**

*Service name:* V2xGn\_GetVersionInfo

)

*Syntax:* void V2xGn\_GetVersionInfo(

22 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

Std\_VersionInfoType\* VersionInfoPtr

AUTOSAR CP Release 4.3.1

BTP-A or BTP-B)

transportation type

GeoUnicast packet

for this packet).

destination.

for the message.

the security service.

packet.

triggered the request. (e.g.

GeoBroadcast/GeoAnycast

type (destinationAddress or destinationArea is used

buffered until it reaches the

specifying the traffic class

*Reentrancy:* Reentrant *Parameters (in):* None

*Return value:* None

⌋ () **[SWS\_V2xGn\_00090]** ⌈

**[SWS\_V2xGn\_00072]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

⌋ () **[SWS\_V2xGn\_00091]** ⌈

**[SWS\_V2xGn\_00092]** ⌈

**[SWS\_V2xGn\_00093]** ⌈

return E\_NOT\_OK. ⌋()

V2xGn\_V2xM\_CommitPseudonymChange.

E\_NOT\_OK. ⌋()

transmission. ⌋(SRS\_V2X\_00176)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

None

*Description:* Returns the version information of this module.

<span id="page-22-0"></span>development error V2XGN\_E\_PARAM\_POINTER. ⌋()

**8.3.3 V2xGn\_V2xM\_PreparePseudonymChange**

*Service name:* V2xGn\_V2xM\_PreparePseudonymChange

*Parameters (out):* VersionInfoPtr Pointer to where to store the version information of this module.

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

*Syntax:* Std\_ReturnType V2xGn\_V2xM\_PreparePseudonymChange(

*Parameters (in):* PseudonymPtr The Pseudonym provided by V2xM

*Return value:* Std\_ReturnType E\_OK: operation successful

the change in every module using it.

const V2x\_PseudonymType\* PseudonymPtr

*Description:* This function is called by the V2xM when a Pseudonym Change occurs to prepare

The function V2xGn\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the GeoNetworking Address being used for packet

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the development error V2XGN\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter

development error V2XGN\_E\_PARAM\_POINTER otherwise (if DET is disabled)

**Note**: This starts a module internal transaction for the pseudonym change. The

PseudonymPtr for being valid. If the check fails, the function shall raise the

actual pseudonym change becomes effective only after an API call to

E\_NOT\_OK: operation failed

*Parameters (inout):*

23 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

E\_NOT\_OK: operation failed

E\_NOT\_OK: operation failed

<span id="page-23-0"></span>**8.3.4 V2xGn\_V2xM\_CommitPseudonymChange**

*Service name:* V2xGn\_V2xM\_CommitPseudonymChange

void

)

None

<span id="page-23-1"></span>V2xGn\_V2xM\_PreparePseudonymChange.

**8.3.5 V2xGn\_V2xM\_AbortPseudonymChange**

*Service name:* V2xGn\_V2xM\_AbortPseudonymChange

void

)

None

*Syntax:* Std\_ReturnType V2xGn\_V2xM\_CommitPseudonymChange(

*Return value:* Std\_ReturnType E\_OK: operation successful

change and the change is to be committed.

specific part of the module's GeoNetworking Address. ⌋(SRS\_V2X\_00176)

*Syntax:* Std\_ReturnType V2xGn\_V2xM\_AbortPseudonymChange(

*Return value:* Std\_ReturnType E\_OK: operation successful

*Description:* This function is called by the V2xM when all modules are OK with the pseudonym

The function V2xGn\_V2xM\_CommitPseudonymChange shall update the pseudonym

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the development error V2XGN\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

**[SWS\_V2xGn\_00111]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):* None

*Parameters (out):* None

⌋ () **[SWS\_V2xGn\_00112]** ⌈

**[SWS\_V2xGn\_00113]** ⌈

**[SWS\_V2xGn\_00126]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (in):* None

*Parameters (out):* None

⌋ () **[SWS\_V2xGn\_00115]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

E\_NOT\_OK. ⌋()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

24 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Description:* This function is called by the V2xM when not all modules are OK with the pseudonym change and the change is to be rolled back.

The function V2xGn\_V2xM\_AbortPseudonymChange shall set the state of the

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the development error V2XGN\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

const V2xGn\_TxParamsType\* TxParams,

V2x\_GnTxResultType Values specified in the Type could be returned.

unsupported Traffic Class ID

due to unspecified reasons

V2X\_GNTX\_ACCEPTED if no error occurred.

rejected due to maximum length exceedance

rejected due to maximum lifetime exceedance

rejected due to GeoArea exceeds max size

V2X\_GNTX\_ACCEPTED transmit has been accepted V2X\_GNTX\_E\_MAXSDUSIZEOVFL transmit has been

V2X\_GNTX\_E\_MAXPACKETLIFETIME transmit has been

V2X\_GNTX\_E\_TCID transmit has been rejected due to

V2X\_GNTX\_E\_MAXGEOAREASIZE transmit has been

V2X\_GNTX\_E\_UNSPECIFIED transmit has been rejected

TransactionId16 Transaction Id for the Packet TxParams Additional transmission parameters

Length Length of the user data

module to the state before the pseudonym change has been prepared.

⌋(SRS\_V2X\_00176)

E\_NOT\_OK. ⌋()

**[SWS\_V2xGn\_00116]** ⌈

**8.3.6 V2xGn\_Transmit**

**[SWS\_V2xGn\_00070]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

⌋ () **[SWS\_V2xGn\_00095]** ⌈

**[SWS\_V2xGn\_00096]** ⌈

V2X\_GNTX\_E\_UNSPECIFIED. ⌋()

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Service name:* V2xGn\_Transmit

)

None

*Description:* Is called by V2x\_Btp to send a message.

The function V2xGn\_Transmit shall transmit a V2X Packet. ⌋()

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

<span id="page-24-0"></span>V2xGn\_V2xM\_PreparePseudonymChange.

*Syntax:* V2x\_GnTxResultType V2xGn\_Transmit(

uint16 Length

uint16 TransactionId16,

25 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the development error V2XGN\_E\_UNINIT otherwise (if DET is disabled) return

**[SWS\_V2xGn\_00098]** ⌈

**[SWS\_V2xGn\_00099]** ⌈

**[SWS\_V2xGn\_00100]** ⌈

**[SWS\_V2xGn\_00101]** ⌈

**[SWS\_V2xGn\_00118]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None *Return value:* None

⌋ () **[SWS\_V2xGn\_00119]** ⌈

**[SWS\_V2xGn\_00120]** ⌈

*Parameters (inout):*

is invalid. ⌋()

The function shall return V2X\_GNTX\_E\_MAXSDUSIZEOVFL if the call to

The function shall return V2X\_GNTX\_E\_MAXPACKETLIFETIME if the parameter

The function shall return V2X\_GNTX\_E\_TCID if the parameter TxParams.trafficClass

The function shall return V2X\_GNTX\_E\_MAXGEOAREASIZE if the parameter TxParams.destinationType is V2X\_GNDESTINATION\_AREA and the parameter

This is a list of functions provided for other modules. The function prototypes of the

<span id="page-25-1"></span>callback functions shall be provided in the file V2xGn\_Cbk.h.

*Syntax:* void V2xGn\_V2xM\_EncapConfirmation(

uint16 TransactionId16

*Parameters (in):* TransactionId16 The TransactionId of the encapsulated packet

*Description:* This function is called by the V2xM when an encapsulation has been finished.

The function V2xGn\_V2xM\_EncapConfirmation shall finalize the packet transmission

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

EthIf\_ProvideTxBuffer returns BUFREQ\_E\_OVFL. ⌋()

TxParams.maxPacketLifeTime is invalid. ⌋()

<span id="page-25-0"></span>TxParams.destinationArea is invalid. ⌋()

**8.4.1 V2xGn\_V2xM\_EncapConfirmation**

)

None

by transmitting the packet to the lower layer. ⌋()

development error V2XGN\_E\_UNINIT. ⌋()

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* V2xGn\_V2xM\_EncapConfirmation

**8.4 Call-back notifications**

26 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

Note: The function requires previous successful transmission request via the API

TransactionId32 The TransactionId32 of the decapsulated packet

SspLength The length (in octets, up to 31) of the SSP bits

ItsAid The numerical value of the ITS-AID

*Description:* This function is called by the V2xM when a decapsulation has been finished.

The function V2xGn\_V2xM\_DecapConfirmation shall continue the processing of a

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous successful reception of a packet via the API

CertificateId The identification of the used for verification (by certificate hash)

<span id="page-26-0"></span>V2xGn\_Transmit.

**[SWS\_V2xGn\_00122]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None *Return value:* None

⌋ () **[SWS\_V2xGn\_00123]** ⌈

**[SWS\_V2xGn\_00124]** ⌈

<span id="page-26-1"></span>V2xGn\_RxIndication.

**8.4.3 V2xGn\_RxIndication**

*Service name:* V2xGn\_RxIndication

*Syntax:* void V2xGn\_RxIndication(

uint8 CtrlIdx,

uint8\* DataPtr, uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr,

**[SWS\_V2xGn\_00071]** ⌈

*Parameters (in):*

*Parameters (inout):*

**8.4.2 V2xGn\_V2xM\_DecapConfirmation**

)

None

development error V2XGN\_E\_UNINIT. ⌋()

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* V2xGn\_V2xM\_DecapConfirmation

*Syntax:* void V2xGn\_V2xM\_DecapConfirmation(

uint32 ItsAid, uint8 SspLength, uint8\* SspBits

uint32 TransactionId32, V2x\_SecReportType SecReport,

uint64 CertificateId,

SecReport The security report.

received packet by proceeding with V2xGn protocol operations. ⌋()

SspBits The SSP bits

27 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtr pointer to Physical source address (MAC address in network byte

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

)

None

development error V2XGN\_E\_UNINIT. ⌋()

<span id="page-27-0"></span>error V2XGN\_E\_PARAM\_POINTER. ⌋()

*Service name:* V2xGn\_TxConfirmation

)

None

*Syntax:* void V2xGn\_TxConfirmation(

uint8 CtrlIdx, uint8 BufIdx

BufIdx Index of the buffer resource

**8.4.4 V2xGn\_TxConfirmation**

Interface

LenByte Length of received data.

*Description:* Indicates the reception of an Ethernet frame

Ethernet Driver for a V2X Packet received via an API call to

FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

header is not provided).

The function V2xGn\_RxIndication shall get reception parameters of the Wireless

This is done to get access to the wireless specific reception parameters (e.g. the RSSI or the TransactionId32) of the packet that is not available through the

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

order) of received Ethernet frame

*Service ID[hex]:* 0x04

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

⌋ () **[SWS\_V2xGn\_00103]** ⌈

EthIf\_GetBufWRxParams. ⌋()

V2xGn\_RxIndication API.

**[SWS\_V2xGn\_00104]** ⌈

**[SWS\_V2xGn\_00105]** ⌈

**[SWS\_V2xGn\_00074]** ⌈

*Service ID[hex]:* 0x07

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

28 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Parameters (in):* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Parameters (out):* None *Return value:* None

⌋ () **[SWS\_V2xGn\_00107]** ⌈

development error V2XGN\_E\_UNINIT. ⌋()

<span id="page-28-0"></span>**8.5 Scheduled functions**

*Service name:* V2xGn\_MainFunction

)

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

*API function Description*

**[SWS\_V2xGn\_00076]** ⌈

*Syntax:* void V2xGn\_MainFunction( void

<span id="page-28-1"></span>**8.5.1 V2xGn\_MainFunction**

**[SWS\_V2xGn\_00075]** ⌈

*Service ID[hex]:* 0x08

<span id="page-28-2"></span>⌋ ()

*Description:* Confirms the transmission of an Ethernet frame

If development error detection is enabled: the function shall check that the service V2xGn\_Init was previously called. If the check fails, the function shall raise the

*Description:* Main function of the V2xGn module for periodical execution of protocol operations.

<span id="page-28-3"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core

EthIf\_GetBufWRxParams Read out values related to the receive direction of the transceiver

belonging to one single packet. EthIf\_GetBufWTxParams Read out values related to the transmit direction of the transceiver

belonging to one single packet. EthIf\_ProvideTxBuffer Provides access to a transmit buffer of the specified Ethernet

EthIf\_SetBufWTxParams Set values related to the transmit direction of the transceiver for a

EthIf\_Transmit Triggers transmission of a previously filled transmit buffer V2xBtp\_RxIndication Via this API, the V2xBtp module gets the data (BTP-PDU), the

GeoNetworking packet.

controller.

packet.

for a received packet. For example, this could be RSSI or Channel

for a transmitted packet. For example, this could be transaction ID

specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel belonging to one single

GeoNetworking parameters and the Transaction ID of a received

29 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

V2xM\_CalcDistance Calculates the distance between two geographical points on earth

with the assumption that they are on elevation 0.

change the Pseudonym used by the V2X-Stack, e.g. due to a

message. An asynchronous V2xGn\_V2xM\_DecapConfirmation call

message. An asynchronous V2xGn\_V2xM\_EncapConfirmation call

V2xGn module about the status of the transmission of the data (FAC-

V2xM\_GetPositionAndTime Provides the instantaneous position information.

<span id="page-29-0"></span>⌋ ()

⌋ ()

**8.6.2 Optional Interfaces**

functionality of the module.

*API function Description*

Det\_ReportError Service to report development errors.

**[SWS\_V2xGn\_00077]** ⌈

V2xM\_GetRefTimePtr Provides a pointer to the time reference of the V2X-Stack.

V2xM\_V2xGn\_ReqDecap This function is called by the V2xGn to decrypt and verify a

V2xM\_V2xGn\_ReqEncap This function is called by the V2xGn to sign and/or encrypt a

This chapter defines all external interfaces which are required to fulfill an optional

V2xBtp\_TxConfirmation By this API primitive, the V2xBtp module gets an indication from the

PDU) with the associated ID.

V2xM\_V2xGn\_SetGlobalRxParams This function is called by V2xGn to set the current channel busy

V2xM\_TriggerPseudonymChange This function is called by the V2xFac, V2xGn or another entity to

GeoNetworking address conflict. V2xM\_V2xGn\_GetGlobalTxParams This function is called by V2xGn to get the current channel busy

percentage for the specified channel

will be used to notify V2xGn of the result.

will be used to notify V2xGn of the result.

percentage for the specified channel

30 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

«module» V2xM

V2xBtp\_RxIndication(uint32, const V2xBtp\_RxParamsType\*, uint16, const uint8\*)

The following sequence diagrams show the interactions between the V2xGn module

Please note that the sequence diagrams are an extension for illustrational purposes to ease understanding of the specification and to support the functional specification

Note that all parameters and return types are left out to make the diagrams easier to

described in chapter [7](#page-15-0) and API specification described in chapter [8.](#page-20-0)

«module» V2xGn

alt Verification

[Verification on demand turned off]

uint8\*)

V2xM\_V2xGn\_ReqDecap(V2x\_SecReturnType, uint32, uint16, const uint8\*, uint16\*, uint8\*, V2x\_SecReportType\*, uint64\*, uint32\*, uint8\*,

<span id="page-30-0"></span>**9 Sequence diagrams**

and its adjacent modules.

<span id="page-30-1"></span>read and understand.

LenByte: uint16)

«module» EthIf

**9.1 V2xGn\_RxIndication**

V2xGn\_RxIndication(CtrlIdx: uint8, FrameType: Eth\_FrameType, IsBroadcast: boolean, PhysAddrPtr: const uint8\*, DataPtr: uint8\*,

EthIf\_GetBufWRxParams(Std\_ReturnType, uint8, const WEth\_BufWRxParamIdType\*, uint32\*, uint8)

31 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

**Figure 3 –V2xGn\_RxIndication**

AUTOSAR CP Release 4.3.1

«module» V2xBtp

«module» V2xM

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

EthIf\_SetBufWTxParams(Std\_ReturnType, uint8, Eth\_BufIdxType, const WEth\_BufWTxParamIdType\*, const

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16, const uint8\*)

V2xGn\_TxConfirmation(CtrlIdx: uint8, BufIdx: uint8) EthIf\_GetBufWTxParams(Std\_ReturnType, uint8, const WEth\_BufWTxParamIdType\*, uint32\*, uint8)

V2xM\_V2xGn\_ReqEncap(V2x\_SecReturnType, uint16, V2x\_SecProfileType, uint16, const uint8\*,

uint16\*, uint8\*)

uint32\*, uint8)

<span id="page-31-0"></span>**9.2 V2xGn\_Transmit**

«module» V2xBtp

V2xGn\_Transmit(V2x\_GnTxResultType, uint16, const V2xGn\_TxParamsType\*, uint16)

:V2X\_GNTX\_E\_MAXSDUSIZEOVFL

:V2X\_GNTX\_E\_UNSPECIFIED

:V2X\_GNTX\_E\_ACCEPTED

V2xBtp\_TxConfirmation(uint16)

[BUFREQ\_E\_BUSY || BUFREQ\_E\_UNSPECIFIED]

opt TxConfirmation

[TxConfirmation enabled within V2xGn]

alt BufReqReturnType [BUFREQ\_E\_OVFL]

[BUFREQ\_OK]

«module» V2xGn

32 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

**Figure 4 – V2xGn\_Transmit**

AUTOSAR CP Release 4.3.1

«module» EthIf

Checks / Cleanup()

Update local GN Address()

Cleanup()

V2xM\_GetPositionAndTime(Std\_ReturnType, V2x\_GnLocalPositionVectorType\*)

GeoNetworking Protocol Handling()

«module» V2xGn

<span id="page-32-0"></span>**9.3 V2xGn\_V2xM\_UpdatePseudonym**

V2xGn\_V2xM\_PreparePseudonymChange(Std\_ReturnType, const V2x\_PseudonymType\*)

V2xGn\_V2xM\_CommitPseudonymChange(Std\_ReturnType)

V2xGn\_V2xM\_AbortPseudonymChange(Std\_ReturnType)

«module» V2xGn

V2xGn\_MainFunction()

«module» V2xM

alt Preparation state

[all preperations returned successfully with E\_OK]

[at least on preperation return was E\_NOT\_OK]

<span id="page-32-1"></span>**Figure 5 – V2xGn\_V2xM\_UpdatePseudonym**

«module» SchM

**9.4 V2xGn\_MainFunction**

33 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

**Figure 6 – V2xGn\_MainFunction**

AUTOSAR CP Release 4.3.1

E.g. save the pseudonym temporarily for the case of a rollback operation

> «module» V2xM

<span id="page-33-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_V2xGn\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_V2xGn\_00002 :** 

module.

*Container Name* V2xGnGeneral

*Container Name Multiplicity Scope / Dependency* 

*Module Name V2xGn*

*Post-Build Variant Support* false

**10.1Containers and configuration parameters**

V2xGn.

**10.1.1 Variants**

**10.1.2 V2xGn**

<span id="page-33-4"></span>**10.1.3 V2xGn**

*Included Containers* 

<span id="page-33-5"></span>**10.1.4 V2xGnGeneral**

<span id="page-33-6"></span>**10.1.5 V2xGnGeneral**

*Configuration Parameters* 

<span id="page-33-3"></span>⌋ (SRS\_BSW\_00345)

Chapter [10.1](#page-33-1) specifies the structure (containers) and the parameters of the module

<span id="page-33-1"></span>Chapter [10.2](#page-43-0) specifies additionally published information of the module V2xGn.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xGn\_00078]** ⌈ The V2xGn module only supports VARIANT-PRE-COMPILE

*Module Description* Configuration of the V2xGn (Vehicle-2-X Geo Networking) module.

V2xGnBeaconService 1 This container contains the GeoNetworking configuration

V2xGnPacketForwarding 1 This container contains the GeoNetworking configuration

V2xGnGeneral 1 This container specifies the general configuration parameters of the V2xGn module.

parameters related to the beacon service.

parameters related to packet forwarding.

<span id="page-33-2"></span>meanings of the parameters are described in chapter [7](#page-15-0) and chapter [8.](#page-20-0)

34 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Description* This container specifies the general configuration parameters of the V2xGn

*SWS Item* **ECUC\_V2xGn\_00006 :**  *Name* V2xGnDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xGn\_00016 :**  *Name* V2xGnItsGnLifetimeLocTE

OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

 true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnMaxGeoNetworkingHeaderSize

*Description* Maximum size of GeoNetworking header in [Byte].

*Description* Location table maintenance: Lifetime of an entry in the location table in [s]

dependency: shall be a multiple of the V2xGnMainFunctionPeriod

*Parent Container* V2xGnGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* 20 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 88

*Range* 0 ..

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Range* [0 .. 65535]

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Range* 0 .. 65535

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00009 :**  *Name* V2xGnItsGnLocalGnAddr

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xGn\_00014 :** 

*Type* EcucIntegerParamDef

*Description* 64bit GeoNetworking Address.

35 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 100 *Default value* 80 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Range* 0 .. 65535 *Default value* 1398 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Range* [0 .. 65535]

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00012 :**  *Name* V2xGnItsGnPaiInterval

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xGn\_00008 :**  *Name* V2xGnItsGnProtocolVersion

*Type* EcucIntegerParamDef

*Description* GeoNetworking protocol version

*SWS Item* **ECUC\_V2xGn\_00013 :**  *Name* V2xGnItsGnMaxSduSize

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xGn\_00011 :** 

*Name* V2xGnItsGnMinUpdateFrequencyLPV

*Description* Maximum size of GN-SDU in [Byte].

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Minimum update frequency of local position vector (LPV) in [s].

*Link time* -- *Post-build time* --

Used to determine the PAI.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Distance related to the confidence interval for latitude and longitude [m].

dependency: shall be a multiple of the V2xGnMainFunctionPeriod

36 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

*Multiplicity* 1

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

*SWS Item* **ECUC\_V2xGn\_00017 :** 

*Type* EcucEnumerationParamDef

scope: local

AUTOSAR.

scope: local

*Range* V2XFAC\_ST\_BUS --

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_V2xGn\_00015 :**  *Name* V2xGnItsGnStationType

*Parent Container* V2xGnGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* V2xGnItsGnSnDecapResultHandling

*Value Configuration Class Pre-compile time* X All Variants

*Description* Indicates the handling of the V2xM\_ReqDecap result code.

*Link time* -- *Post-build time* --

*Range* V2XGN\_NON\_STRICT\_SEC\_HANDLING GN packets that are not

V2XGN\_STRICT\_SEC\_HANDLING Received GN packets that are

*Pre-compile time* X All Variants

*Description* Station Type used in GeoNetworking protocol, RoadSideUnit (15) not supported by

*Link time* -- *Post-build time* --

V2XFAC\_ST\_CYCLIST -- V2XFAC\_ST\_HEAVYTRUCK -- V2XFAC\_ST\_LIGHTTRUCK -- V2XFAC\_ST\_MOPED -- V2XFAC\_ST\_MOTORCYCLE -- V2XFAC\_ST\_PASSENGERCAR -- V2XFAC\_ST\_PEDESTRIAN -- V2XFAC\_ST\_SPECIALVEHICLES -- V2XFAC\_ST\_TRAILER -- V2XFAC\_ST\_TRAM -- V2XFAC\_ST\_UNKNOWN --

37 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

AUTOSAR CP Release 4.3.1

correctly verified and decrypted can be passed to the upper protocol entity for further

not correctly verified and decrypted are always dropped.

processing.

*SWS Item* **ECUC\_V2xGn\_00018 :**  *Name* V2xGnMainFunctionPeriod

*Description* Specifies the period of main function V2xGn\_MainFunction in seconds.

*Description* When enabled, transmission status information will be forwarded to the

V2xGn does not require this information but the BSW scheduler.

*Parent Container* V2xGnGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00007 :**  *Name* V2xGnTxConfirmation

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xGn\_00005 :**  *Name* V2xGnVersionInfoApi *Parent Container* V2xGnGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xGn\_00019 :** 

Module.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

upper layer.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

> true: enabled (ON) false: disable (OFF)

*Link time* -- *Post-build time* --

> true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

*Description* Enable/disables the API for reading the version information of the V2xGn

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* V2xGnEthIfRef *Parent Container* V2xGnGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Range* ]0 .. INF[ *Default value* 0.001 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xGnGeneral

38 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Description* This represents the reference to the Ethernet interface taken to transmit

the V2X-Packets to.

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This container contains the GeoNetworking configuration parameters

retransmission. The actual jitter value is a random number between 0 and V2xGnItsGnBeaconServiceMaxJitter. The function introduces a random

component for the timer to avoid synchronization issues among

related to the beacon service.

*Description* Maximum beacon jitter [s]. The Jitter is used for the beacon

*Link time* -- *Post-build time* --

GeoAdhoc routers.

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnBeaconServiceRetransmitTimer

*Description* Duration of Beacon service retransmit timer [s].

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

<span id="page-38-0"></span>**10.1.6 V2xGnBeaconService**

<span id="page-38-1"></span>**10.1.7 V2xGnBeaconService**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* 0.75 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 3 *Post-Build Variant Value* false

*SWS Item* **ECUC\_V2xGn\_00003 :**  *Container Name* V2xGnBeaconService

*SWS Item* **ECUC\_V2xGn\_00021 :** 

*Parent Container* V2xGnBeaconService

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00020 :** 

*Parent Container* V2xGnBeaconService

*Type* EcucFloatParamDef

*Range* [0.001 .. INF]

*Scope / Dependency* scope: local

*Range* [0.001 .. INF]

*Scope / Dependency* scope: local

*Name* V2xGnItsGnBeaconServiceMaxJitter

*Scope / Dependency* scope: local

39 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Link time* -- *Post-build time* --

dependency: shall be a multiple of the V2xGnMainFunctionPeriod.

*Description* This container contains the GeoNetworking configuration parameters

related to packet forwarding.

18446744073709551615

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnBcForwardingPacketBufferSize

*Description* Size of BC forwarding packet buffer [Byte].

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255

*Range* 0 ..

*Default value* 256000 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 ..

*Default value* 1024000 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-39-0"></span>**10.1.8 V2xGnPacketForwarding**

<span id="page-39-1"></span>**10.1.9 V2xGnPacketForwarding**

*SWS Item* **ECUC\_V2xGn\_00004 :**  *Container Name* V2xGnPacketForwarding

*SWS Item* **ECUC\_V2xGn\_00032 :** 

*Parent Container* V2xGnPacketForwarding

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xGn\_00033 :** 

*Parent Container* V2xGnPacketForwarding *Description* Size of CBF packet buffer [Byte]

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xGn\_00022 :**  *Name* V2xGnItsGnDefaultHopLimit *Parent Container* V2xGnPacketForwarding

*Type* EcucIntegerParamDef

*Name* V2xGnItsGnCbfPacketBufferSize

40 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Description* Default hop limit indicating the maximum number of hops a packet travels.

*Default value* 10 *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* 60 *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Range* 0 .. 65535 *Default value* 1000 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* [0 .. 6300]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xGn\_00030 :** 

*Parent Container* V2xGnPacketForwarding

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xGn\_00024 :** 

*Parent Container* V2xGnPacketForwarding *Description* Default packet lifetime [s].

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00034 :**

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_V2xGn\_00031 :** 

*Parent Container* V2xGnPacketForwarding

*Name* V2xGnItsGnDefaultTrafficClass *Parent Container* V2xGnPacketForwarding *Description* Forwarding: Default traffic class

*Name* V2xGnItsGnDefaultPacketLifetime

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnDefaultMaxCommunicationRange

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnGeoAreaLineForwardingUsed

destination GeoArea.

*Description* Default theoretical maximum communication range [m]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

41 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Description* Forwarding of GBC/GAC packet if GeoAdhoc router is located outside the

 true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

*Description* Maximum duration a GeoBroadcast packet shall be buffered in the CBF

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnGeoBroadcastCbfMaxTime

packet buffer [s]

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnGeoBroadcastCbfMinTime

packet buffer [s]

*Value Configuration Class Pre-compile time* X All Variants

(forwarder).

18446744073709551615

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Minimum duration a GeoBroadcast packet shall be buffered in the CBF

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 ..

*Default value* 80 *Post-Build Variant Value* false

*Range* ]0 .. INF[ *Default value* 0.001 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[ *Default value* 0.001 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xGn\_00029 :** 

*Parent Container* V2xGnPacketForwarding

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00028 :** 

*Parent Container* V2xGnPacketForwarding

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00027 :**  *Name* V2xGnItsGnMaxGeoAreaSize *Parent Container* V2xGnPacketForwarding

*Type* EcucIntegerParamDef

42 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

*Description* Maximum size of the geographical area for a GBC and GAC packet [km2].

If the geographical area size exceeds the maximum value, the

GeoNetworking packet shall not be sent (source) and not be forwarded

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnMaxPacketDataRateEmaBeta

PDR in percent.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Weight factor for the Exponential Moving Average of the packet data rate

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Range* ]0 .. 1] *Default value* 0.9 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* [0 .. 6300] *Default value* 600 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* 100000 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xGn\_00025 :** 

*Parent Container* V2xGnPacketForwarding

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_V2xGn\_00026 :** 

*Parent Container* V2xGnPacketForwarding

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xGn\_00023 :** 

*Type* EcucFloatParamDef

*Name* V2xGnItsGnMaxPacketLifetime *Parent Container* V2xGnPacketForwarding

*Description* Upper limit of the maximum lifetime [s]

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xGnItsGnMaxPacketDataRate

*Link time* -- *Post-build time* --

*Description* Maximum packet data rate for a GeoAdhoc router [Byte/s]. If the mean

(EMA) packet data rate a of a GeoAdhoc router exceeds the value, packets from this GeoAdhoc router (source or sender) are not forwarded.

43 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-43-0"></span>**10.2 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[3\].](#page-7-11)

44 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -

<span id="page-44-0"></span>**11 Not applicable requirements**

SRS\_V2X\_00741, SRS\_V2X\_00301)

SRS\_V2X\_00323, SRS\_V2X\_00511)

SRS\_V2X\_00174)

**[SWS\_V2xGn\_NA\_1]** ⌈ This requirement references all not applicable access layer

**[SWS\_V2xGn\_NA\_2]** ⌈ This requirement references all not applicable facility layer

requirements ⌋ (SRS\_V2X\_00451, SRS\_V2X\_00322, SRS\_V2X\_00242, SRS\_V2X\_00391, SRS\_V2X\_00232, SRS\_V2X\_00245, SRS\_V2X\_00239)

requirements ⌋ (SRS\_V2X\_00711, SRS\_V2X\_00291, SRS\_V2X\_00318,

**[SWS\_V2xGn\_NA\_3]** ⌈ This requirement references all not applicable security requirements ⌋ (SRS\_V2X\_00405, SRS\_V2X\_00413, SRS\_V2X\_00163, SRS\_V2X\_00412, SRS\_V2X\_00407, SRS\_V2X\_00406, SRS\_V2X\_00184,

**[SWS\_V2xGn\_NA\_4]** ⌈ This requirement references all not applicable other requirements from SRS V2X ⌋ (SRS\_V2X\_00190, SRS\_V2X\_00193,

SRS\_V2X\_00207, SRS\_V2X\_00214, SRS\_V2X\_00693, SRS\_V2X\_00189,

45 of 45 Document ID 793: AUTOSAR\_SWS\_V2XGeoNetworking - AUTOSAR confidential -