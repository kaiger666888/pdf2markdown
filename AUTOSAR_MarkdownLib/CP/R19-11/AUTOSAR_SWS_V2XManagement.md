Update referenced Documents

Changed Document Status from

Fixed position and time parameter

Editorial changes

Final to published

Header file clean-up

Editorial changes

Editorial changes

Initial Release

names

**Document Title** Specification of Vehicle-2-X

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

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

**Document Identification No** 796

Management

**Document Change History**

1 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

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

2 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

**Crypto Services**

Crypto Service Manager

**Crypto Drivers**

Crypto Driver

Crypto Interface

**Crypto Hardware Abstraction**

<span id="page-5-0"></span>**1 Introduction and functional overview**

of V2X protocol stack entities.

**1.1 Architectural overview**

below.

NvM

**System Services**

This document specifies the functionality, API and the configuration of the AUTOSAR

Management module together with the Vehicle-2-X Facilities (V2xFac), Vehicle-2-X Basic Transport Protocol (V2xBtp), the Vehicle-2-X GeoNetworking (V2xGn) and the communication driver layer forms the V2X stack within the AUTOSAR architecture.

V2xM is designed to be hardware independent. It controls and supports the services

The position of the V2xM module within the Layered Software Architecture is shown

Basic Software module Vehicle-2-X Management (V2xM). The Vehicle-2-X

<span id="page-5-1"></span>Note that figures in this document are not regarded as requirements.

**Wireless Comm. Drivers**

V2X GeoNetwork

V2X Basic TP

WEth

<span id="page-5-2"></span>Figure 1-1 – AUTOSAR BSW architecture - V2xM scope

**1.2 Functional overview**

**Wireless Comm. HW Abstraction**

WEthTrcv

**Off-board Communication Services**

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

V2X Facilities

6 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The V2xM module manages the operation of the V2X protocol stack. It does support the V2X protocol stack modules with a number of services and furthermore provide

**Communication HW Abstraction**

> Ethernet Interface

V2X Management

some Application interfaces to let applications control the V2X-Stack within the

Within the AUTOSAR architecture, the POTI service is a V2X Application within the Application layer. The V2xM module takes positional information from the POTI

A V2X Station has one identity that is used by every V2X module, that uses identity in its header information. For security and privacy reasons, the identity changes over time and travel distance. All modules that are using the identity shall be notified.

V2xM provides standardized security services to the V2X-Stack according to ETSI specification, this includes signing and verification of messages as described in [\[7\].](#page-8-3)

V2xM provides congestion control services for the V2X Stack, to provide the current

<span id="page-6-3"></span>The APIs shall be implemented using CSM services provided by AUTOSAR.

<span id="page-6-0"></span>limited range that the ETSI/C2C-CC Requirements left for applications..

<span id="page-6-1"></span>service and makes is available to the V2xFac and V2xGn modules [\[6\].](#page-8-2)

**1.2.1 Position and Time management (POTI)**

**1.2.4 Decentralized Congestion Control (DCC)**

V2X radio congestion state for a specific channel.

**1.2.2 Identity**

<span id="page-6-2"></span>**1.2.3 Security**

7 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

API Application Programming Interface

CAM Cooperative Awareness Message DCC Decentralized Congestion Control

EcuM Electronic Control Unit Manager ITS Intelligent Transport System

POTI Position and Time management

ECDSA Elliptic Curve Digital Signature Algorithm

DENM Decentralized Environmental Notification Messages

hashedID8 Calculated by first computing the SHA 256 hash of the Authorisation

Ticket, and then taking the least significant eight bytes from the hash

DEM Diagnostic Event Manager

BTP Basic Transport Protocol

LTC Long Term Certificate

VOD Verification on Demand

output

DET Default Error Tracer

BSW Basic Software

*Abbreviation / Acronym:*

8 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

ETSI EN 302 665 V1.1.1 (2010-09)

<span id="page-8-5"></span>[8] Specification of Default Error Tracer

<span id="page-8-6"></span>[9] Specification of ECU State Manager

AUTOSAR\_SWS\_ V2XFacilities.pdf

[12] Specification of Ethernet Interface

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

[10] Specification of Module Vehicle-2-X Facilities

AUTOSAR\_SWS\_ V2XBasicTransport.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

[13] Specification of Crypto Service Manager

[15] Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities.pdf

AUTOSAR\_SWS\_CryptoServiceManager.pdf

[14] Specification of Vehicle-2-X Geo Networking AUTOSAR\_SWS\_V2XGeoNetworking.pdf

[11] Specification of Module Vehicle-2-X Basic Transport

AUTOSAR\_TR\_Glossary

ETSI TS 102 890-3

ETSI TS 102 723-8

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

[5] Intelligent Transport Systems (ITS); Communications Architecture

<span id="page-8-3"></span>[7] Intelligent Transport Systems (ITS); OSI cross-layer topics; Part 8: Interface

<span id="page-8-2"></span>[6] Intelligent Transport System (ITS); Facilities layer function;

between security entity and network and transport layer

Part 3: Position and time facility specification"

<span id="page-8-1"></span>**3.1 Input documents** 

[4] Glossary

9 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

[16] Specification of Vehicle-2-X Basic Transport AUTOSAR\_SWS\_V2XBasicTransport.pdf

<span id="page-9-2"></span>[17] Specification of Module NVRAM Manager AUTOSAR\_SWS\_ NVRAMManager.pdf

<span id="page-9-0"></span>**3.2 Related standards and norms**

[21] ETSI TS 103 097 V1.3.1 (2017-10)

<span id="page-9-6"></span>[23] ETSI TS 102 894-2 V1.3.1 (2018-08)

<span id="page-9-7"></span>[24] ETSI EN 302 637-2 V1.4.1 (2019-04)

[26] ETSI EN 302 663 – V1.2.1 (2013-07)

<span id="page-9-5"></span>[27] ETSI TS 102 723-8 V1.1.1 (2016-04)

<span id="page-9-9"></span>[28] ETSI TS 102 687 v1.2.1 (2018-04)

<span id="page-9-8"></span><span id="page-9-1"></span>[29] ETSI EN 302 571 V2.1.1 (2017-02)

**3.3 Related specification**

[\[3\]](#page-8-4) which is also valid for V2xM.

required specification for V2xM.

[25] ETSI EN 302 636-4-1 V1.3.1 (2017-08)

<span id="page-9-10"></span>[22] C2C-CC BSP Requirement

[20] IEC 7498-1 The Basic Model, IEC Norm, 1994

C2CCC\_RS\_2037\_BSP\_Requirements.docx

December 2017

<span id="page-9-4"></span>[18] Certificate Policy for Deployment and Operation of European Cooperative

<span id="page-9-3"></span>[19] Security Policy & Governance Framework for Deployment and Operation of European Cooperative Intelligent Transport Systems (C-ITS), Release 1

Intelligent Transport Systems (C-ITS), Release 1.1 June 2018

10 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-8-4) shall be considered as additional and

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-10-3"></span>**4.3 Authorisation Tickets and Pseudonyms**

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-2"></span>No limitations.

11 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

**5.3 AUTOSAR CSM (Cryptographic Service Manager)**

<span id="page-11-3"></span>The EcuM [\[9\]](#page-8-6) initializes the V2xM module.

**5.4 AUTOSAR NvM (NVRAMManager)**

**5.5 AUTOSAR Math libraries (Mfl, Efx)**

**5.6 File structure**

<span id="page-11-7"></span>**5.6.1 Code file structure**

<span id="page-11-5"></span>(startup-time of the v2x stack) is stored and loaded by NvM.

<span id="page-11-6"></span>For mathematical calculations, the Mfl or the Efx library is needed.

<span id="page-11-2"></span>function of the DET Module, [\[8\].](#page-8-5)

<span id="page-11-1"></span>modules use.

<span id="page-11-4"></span>used.

This section describes the relations of the V2xM module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xM module and the V2xM services that these

In development mode, the V2xM module reports errors through the Det\_ReportError

The CSM module is used for cryptographic calculations, needed by the V2X-Stack to secure packets. Therefore, sign and verify and other services of the CSM are being

The NvM [\[17\]](#page-9-2) is used by V2xM to load certificates used for pseudonyms, signature generation and verification of V2X messages. Furthermore, the last ignition-time

12 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral* [\[3\].](#page-8-4)

SWS\_V2xM\_00191

SWS\_V2xM\_00118

SWS\_V2xM\_00163

SWS\_V2xM\_20182, SWS\_V2xM\_20183, SWS\_V2xM\_20191, SWS\_V2xM\_20192

SWS\_V2xM\_00130, SWS\_V2xM\_00199, SWS\_V2xM\_20170

SWS\_V2xM\_00199, SWS\_V2xM\_00200, SWS\_V2xM\_20180, SWS\_V2xM\_20411

SWS\_V2xM\_00005, SWS\_V2xM\_00099

SWS\_V2xM\_00095

SWS\_V2xM\_00126

SWS\_V2xM\_00113

SWS\_V2xM\_00176, SWS\_V2xM\_00177

SWS\_V2xM\_00188, SWS\_V2xM\_00189, SWS\_V2xM\_20238, SWS\_V2xM\_20240

SWS\_V2xM\_00038, SWS\_V2xM\_00074, SWS\_V2xM\_00135

<span id="page-12-0"></span>**6 Requirements traceability**

C2C-CC Basic System Profile

configuration

requirements

SRS\_BSW\_00345 BSW Modules shall support pre-compile

SRS\_BSW\_00457 Callback functions of Application software

SRS\_V2X\_00010 The implementation of the V2X system shall

SRS\_V2X\_00163 The ''verification'' of a message shall comprise

certificate signing requests

SRS\_V2X\_00184 The V2X system shall allow applications to block the pseudonym change

SRS\_V2X\_00190 The V2X system shall handle vehicle states in a consistent manner

SRS\_V2X\_00193 The V2X system shall use ITS time as time

SRS\_V2X\_00279 The V2X system shall support circular,

SRS\_V2X\_00280 The V2X system shall use high-accuracy

SRS\_V2X\_00406 The end-to-end security envelope shall be

SRS\_V2X\_00322 The V2X system shall provide services to avoid

coordinates

base

message's signature

SRS\_V2X\_00174 The V2X system shall support key origin

SRS\_BSW\_00414 Init functions shall have a pointer to a

requirement has its origin:

and not inherited.

Requirement IDs within this document have an encoding to state where each

**Requirement Description Satisfied by**

configuration structure as single parameter

components shall be invoked by the Basis SW

follow additional guidance given by C2C-CC

at least cryptographic verification of the

authentication for the new (long-term or pseudonym) public keys that are provided in

SRS\_V2X\_00176 The V2X system shall change pseudonyms SWS\_V2xM\_00201

rectangular and ellipsoidal geographical areas

methods to calculate the distance between two

channel congestion of the shared media

generated depending on the message type

- SWS items starting with a leading 0 (SWS\_V2xM\_0xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_V2xM\_2xxxx) are inherited from

**Note:**

13 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

SWS\_V2xM\_00074, SWS\_V2xM\_00135

SWS\_V2xM\_00095

SWS\_V2xM\_00095

SWS\_V2xM\_00035

SWS\_V2xM\_20293

SWS\_V2xM\_20177, SWS\_V2xM\_20179, SWS\_V2xM\_20402, SWS\_V2xM\_20409

SRS\_V2X\_00407 The signature in the end-to-end security

ticket (pseudonym certificate)

SRS\_V2X\_00412 The V2X system shall inform the driver about

SRS\_V2X\_00413 The V2X system shall inform the driver about

SRS\_V2X\_00531 The V2X system's Networking Layer shall

SRS\_V2X\_00711 The V2X system's CA basic service shall be

Awareness Basic Service

coordinates

SRS\_V2X\_10101 The V2X system shall follow the

envelope shall be generated using a private key corresponding to a valid authorization

the expiration of the pseudonym certificates

the expiration of the Long Term Certificates

support addressing based on geographic

recommendations of European Certificate Policy and of European Security Policy

compliant to ETSI Specification of Cooperative

14 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-14-0"></span>**7 Functional specification**

the internal states of the V2xM module.

respective configured EthIfController V2xMEthIfCtrlRef.

The function V2xM\_Init (refer to chapter 8.3.1) of the V2xM shall initialize

The function V2xM\_Init of the V2xM shall initialize the underlying MCAL/ECUAL modules WEth and WEthTrcv with a call to EthIf\_SetControllerMode with the

The Ethernet State Manager (EthSm) shall not be involved in the startup of the

Note: See [Figure 9-5](#page-59-0) for the initialization of the wireless communication stack

The Wireless Communication is active until the ECU hardware is being shut down or

reset. There are no means to stop the Vehicle-2-X wireless communication in

The V2xM module shall implement the identity management, also known as the

The V2xM module shall change all addresses and identifiers of other layers transmitted over the wireless communication media (such as StationId in

a consistent value is used in each layer of the V2X Stack.

pseudonym. Specific V2X modules shall be notified with the current identity to ensure

<span id="page-14-1"></span>**7.1 Startup behavior**

**[SWS\_V2xM\_00001]** ⌈

**[SWS\_V2xM\_00196]** ⌈

**[SWS\_V2xM\_00197]** ⌈

<span id="page-14-2"></span>MCAL/ECUAL modules.

**[SWS\_V2xM\_00198]** ⌈

**[SWS\_V2xM\_00004]** ⌈

**[SWS\_V2xM\_20182]** ⌈

user. ⌋ (SRS\_V2X\_00010)

advance.

<span id="page-14-3"></span>⌋ ()

⌋ ( )

wireless communication stack.

**7.2 Shutdown behavior**

**7.3 Identity management**

⌋ ()

⌋ ()

⌋ ()

15 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

CAM/DENM, GeoNetworking Source Address, MAC Source Address) when the used pseudonym changes. Those changes are necessary to ensure the privacy of the

Note: In V2xFac, the identity is represented in the Station Id, in V2xGn the identity is represented in the GeoNetworking address, in the Wireless Ethernet Driver the

All identifiers according to **[SWS\_V2xM\_20182]** (MAC Source Address, StationId in CAM/DENM, GN Source Address) shall be derived from the "Certificate digest" / "hashedId8". The required number of least significant bytes of the "Certificate digest"

The V2xM module shall provide a mechanism to permit V2X modules to inhibit the identity change for a duration of maximum 15 minutes (e.g. during DENM event) via

The V2xM shall not inhibit an identity change when the pseudonym identity expires (i.e. when the certificate that provides the current pseudonym expires within the period where the identity change inhibit was requested). ⌋ (SRS\_V2X\_00184)

The function V2xM\_Init shall initialize the identity management and provide an initial

The V2xM identity management shall initiate a first change of pseudonym during the

The second pseudonym change shall be performed at least 800 m from the last pseudonym change and randomly within an additional interval of 2 to 6 minutes. The third pseudonym change shall be performed after 15 kilometers ± 5 kilometers

Further pseudonym changes shall be performed every further 30 kilometers ± 5

V2xM shall use the pseudonym validity periods as defined by the Authorisation

In case that an V2xM module has no valid pseudonym certificates for signing

The V2xM\_MainFunction shall be used to initiate a change of the identity. ⌋ ( )

in [\[19\],](#page-9-3) clause 7.1.1, clause 7.1.2, and clause 7.1.3. ⌋ (SRS\_V2X\_00174)

Authority (AA) in conformance to the rules of the Root Certification Authority (RCA). ⌋

messages, it shall stop transmitting messages that use the security profiles specified

trip randomly in a range of 800 to 1500 meters from the start position.

identity is represented in the MAC address.

/ "hashedId8" shall be used as respective identifier.

an API call to V2xM\_LockPseudonymChange.

identity to the V2X protocol stack modules. ⌋ ( )

kilometers (randomly) ⌋ (SRS\_V2X\_00176)

**[SWS\_V2xM\_20183]** ⌈

⌋ (SRS\_V2X\_00010)

**[SWS\_V2xM\_00005]** ⌈

⌋ (SRS\_V2X\_00184)

**[SWS\_V2xM\_00099]** ⌈

**[SWS\_V2xM\_00006]** ⌈

**[SWS\_V2xM\_00201]** ⌈

**[SWS\_V2xM\_20180]** ⌈

**[SWS\_V2xM\_20411]** ⌈

**[SWS\_V2xM\_00008]** ⌈

(SRS\_V2X\_00174)

(randomly)

16 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Note: The V2xM\_MainFunction can also be used for software implementation

The V2xM shall initiate a change of the pseudonym within two phases. A first prepare

In the prepare phase, the desired API <Module>\_PreparePseudonymChange() shall

In the commit phase, the desired API <Module>\_CommitPseudonymChange() shall

In the abort phase, the desired API <Module>\_AbortPseudonymChange() shall be

The modules that shall be notified with the two phase pseudonym change by V2xM

The EthernetInterface and the Wireless Ethernet Driver do not support a two phase id change. Within the commit phase of the two phase pseudonym change, the API EthIf\_SetPhysAddr shall be called to initiate the pseudonym change within the

The maximum amount of pseudonyms per week shall be 100. ⌋ (SRS\_V2X\_00174)

vehicle's ignition is switched on except if the system gets restarted within a period of

The pseudonym change after turning on ignition shall be performed within a grace

Pseudonyms may be reused within their validity period. ⌋ (SRS\_V2X\_10101)

The pseudonym used by the V2xM module shall change every time when the

10 minutes, the pseudonym shall not be changed. ⌋ (SRS\_V2X\_10101)

phase and a second commit or abort phase. The second phase depends on the result of all called modules within the first phase. If the first phase was successful, the commit phase shall be initiated, if the first phase was unsuccessful, the abort

specific execution of cyclic tasks.

**[SWS\_V2xM\_00100]** ⌈

phase shall be initiated. ⌋ ( )

**[SWS\_V2xM\_00101]** ⌈

**[SWS\_V2xM\_00102]** ⌈

**[SWS\_V2xM\_00103]** ⌈

**[SWS\_V2xM\_00104]** ⌈

**[SWS\_V2xM\_00105]** ⌈

**[SWS\_V2xM\_00200]** ⌈

**[SWS\_V2xM\_20177]** ⌈

**[SWS\_V2xM\_20409]** ⌈

**[SWS\_V2xM\_20179]** ⌈

**[SWS\_V2xM\_20402]** ⌈

period. ⌋ (SRS\_V2X\_10101)

period of 1 minute. ⌋ (SRS\_V2X\_10101)

are V2xGn and V2xFac. ⌋ ( )

Wireless Ethernet Driver. ⌋ ( )

be called. ⌋ ( )

be called. ⌋ ( )

called. ⌋ ( )

17 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The pseudonym validity periods shall not be longer than one week + overlapping

<span id="page-17-0"></span>**7.4 Security**

⌋ ( )

**[SWS\_V2xM\_00009]** ⌈

**[SWS\_V2xM\_00175]** ⌈

**[SWS\_V2xM\_20170]** ⌈

(SRS\_V2X\_00163)

to sign messages.

**[SWS\_V2xM\_00199]** ⌈

**[SWS\_V2xM\_00135]** ⌈

**[SWS\_V2xM\_00136]** ⌈

**[SWS\_V2xM\_00130]** ⌈

<span id="page-17-1"></span>**7.5 Position and Time**

**[SWS\_V2xM\_20191]** ⌈

(SRS\_V2X\_00010)

SRS\_V2X\_00407)

18 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

WGS 84 shall be used as the reference coordinate system as defined in [\[23\].](#page-9-6) Altitude information shall be interpreted as height above WGS84 Ellipsoid. ⌋

The V2xM module shall provide the Encap and Decap services required by V2xGn

The V2xM shall disable CAM generation in case of unusable position (e.g. due to no position available, degenerated dead reckoning, time jitter/drift). This is done via a

The V2xM module shall use for sending messages digital signatures and certificates

Note: Additionally, [\[18\]](#page-9-4) requires implementation of the elliptic curve brainpool P256r1

Note: The "module private key" is a vehicle specific unique private key that could be generated randomly inside the HSM when the ECU is initialized in the first place

based on ECDSA that is specified in IEEE 1609.2 as mentioned in [\[19\].](#page-9-3) ⌋

The V2xM module shall support key origin authentication via the creation of a signature over internally generated public key(s), where public keys for Enrolment

Certificates shall be signed with the module private key and public keys for Pseudonym Certificates shall be signed with a previously registered Enrolment

The function V2xM\_V2xGn\_ReqEncap shall encapsulate the payload of the

GeoNetworking packet to be sent as defined in [\[27\]](#page-9-5) and [\[19\].](#page-9-3)⌋ (SRS\_V2X\_00406,

The function V2xM\_V2xGn\_ReqDecap shall decapsulate the payload of a received

The function V2xM\_V2xGn\_ReqDecap shall invoke CSM APIs for the verification of

Certificates private key. ⌋ (SRS\_V2X\_00163, SRS\_V2X\_00174)

GeoNetworking packet as defined in [\[27\]](#page-9-5) and [\[19\].](#page-9-3)⌋ ( )

the data given by SecuredDataPtr ⌋ (SRS\_V2X\_00163)

and Verification On Demand (VOD) by utilizing CSM.

call to V2xFac\_V2xM\_SetCaBsOperation. ⌋ ( )

Heading shall be interpreted as the direction of the horizontal velocity vector. The starting point of the velocity vector shall be the ITS Vehicle Reference Point as

The function V2xM\_GetPositionAndTime shall provide the currently known position

The function V2xM\_GetRefTimePtr shall provide an address pointer to 32 bit data

The function V2xM\_CalcHeadingTolerance shall calculate if the difference of two

The V2xM module shall use the following smoothing function of channel busy ratio

Where 'n' and 'n-1' are respectively the current and previous CBR sampling period as

The V2xM module shall use the reactive DCC algorithm outlined in Clause 5.3 of

**State** *CBR Packet rate (R) T~off~*

**Relaxed** < 30 % 20 Hz 50 ms **Active\_1** 30 % to 39 % 10 Hz 100 ms **Active\_2** 40 % to 49 % 5 Hz 200 ms **Active\_3** 50 % to 65 % 4 Hz 250 ms **Restricted** > 65 % 1 Hz 1000 ms

The table corresponds to Table A.2 in [\[28\]](#page-9-9) with an average T~on~ of 500 µs. ⌋

containing the current V2X Time, i.e. the TAI milliseconds from 2004-01-01

The function V2xM\_CalcDistance shall calculate the distance between two

defined in CAM specification [\[24\]](#page-9-7) B.19 ⌋ (SRS\_V2X\_00010)

00:00:00.000 modulo 2^32. ⌋ (SRS\_V2X\_00193)

<span id="page-18-0"></span>heading values are within a given tolerance value. ⌋ ( )

defined in [\[29\],](#page-9-8) and with CBR() function as also defined in [\[29\].](#page-9-8)

geographical points. ⌋ (SRS\_V2X\_00280)

**[SWS\_V2xM\_20192]** ⌈

**[SWS\_V2xM\_00121]** ⌈

**[SWS\_V2xM\_00126]** ⌈

**[SWS\_V2xM\_00177]** ⌈

**[SWS\_V2xM\_00179]** ⌈

**7.6 DCC Management**

CBR\_new = (CBR(n)+CBR(n-1))/2

**[SWS\_V2xM\_20240]** ⌈

⌋ (SRS\_V2X\_00322)

**[SWS\_V2xM\_20238]** ⌈

(SRS\_V2X\_00322)

**[SWS\_V2xM\_20293]** ⌈

(CBR) values:

[\[28\].](#page-9-9)

and time information. ⌋ ( )

19 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The parameter T\_GenCam\_Dcc (see [\[24\]\)](#page-9-7) shall be set to the value of the minimum time between two transmissions, T~off~, as given by the DCC Mechanism (see

The current state (restrictive, active sub-state, relaxed, see [SWS\_V2xM\_20238]) shall be set periodically to the WEthTrcv Module to allow message bursts within the

<span id="page-19-0"></span>The current transmission interval (see [SWS\_V2xM\_20238]) shall be set periodically to the WEthTrcv Module to allow triggering of transmit queues. ⌋ (SRS\_V2X\_00322)

*Type of error Related error code Value [hex]*

V2XM\_E\_UNINIT 0x04

API service called with wrong parameter V2XM\_E\_PARAM 0x01 API service called with invalid pointer V2XM\_E\_PARAM\_POINTER 0x02 V2xM initialization failed V2XM\_E\_INIT\_FAILED 0x03

SWS\_V2xM\_20238), and pushed to the V2xFac module via the V2xFac\_V2xM\_SetTGenCamDcc API. ⌋ (SRS\_V2X\_00711)

**[SWS\_V2xM\_00188]** ⌈

**[SWS\_V2xM\_00189]** ⌈

<span id="page-19-1"></span>**7.7 Error classification**

**7.7.1 Development Errors**

API function called before the V2xM module has been fully initialized

**7.7.2 Runtime Errors**

<span id="page-19-3"></span>There are no runtime errors.

**7.7.3 Transient Faults**

<span id="page-19-4"></span>There are no transient faults.

**7.7.4 Production Errors**

<span id="page-19-5"></span>There are no production errors.

**7.7.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_V2xM\_00031]**

⌈

<span id="page-19-2"></span>⌋ ( )

relaxed state. ⌋ (SRS\_V2X\_00322)

20 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-20-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Gpt.h Gpt\_ChannelType

Gpt.h Gpt\_ValueType

Rte\_NvM\_Type.h NvM\_BlockIdType

Rte\_NvM\_Type.h NvM\_RequestResultType

Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

Rte\_V2xM\_Type.h V2xM\_SecReportType

V2x\_GeneralTypes.h V2x\_PseudonymType

V2x\_GeneralTypes.h V2x\_SecProfileType

V2x\_GeneralTypes.h V2x\_SecReturnType

WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType

Std\_Types.h Std\_ReturnType

V2x\_GeneralTypes.h V2x\_ChanType

Rte\_StbM\_Type.h StbM\_TimeStampExtendedType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

Gpt.h Gpt\_PredefTimerType

*Module Header File Imported Type*

<span id="page-20-1"></span>**8.1 Imported types** 

**[SWS\_V2xM\_00033]**⌈

Csm

Gpt

NvM

StbM

Std

V2x\_GeneralTypes

WEth\_GeneralTypes

21 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-21-0"></span>⌋()

**8.2 Type definitions**

**8.2.1 V2xM\_ConfigType**

*Name* V2xM\_ConfigType

implementation specific

specific.

*Description* Configuration data structure of the V2xM module.

*Type* --

**8.2.2 V2x\_GnPacketTransportType**

*Name* V2x\_GnPacketTransportType

**[SWS\_V2xM\_00107]** ⌈

**[SWS\_V2xM\_00110]**⌈

*Kind* Structure

*via* V2xM.h

**[SWS\_V2xM\_00034]**⌈

*Kind* Enumeration

*via* V2x\_GeneralTypes.h

*Elements*

*Available* 

<span id="page-21-2"></span>⌋()

*Range*

*Available* 

<span id="page-21-1"></span>declarations. ⌋ ()

22 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description* Specifies the packet transport type for GeoNetworking packages. This is passed e.g.

via V2xFac and V2xBtp for the transmit path.

V2xM.h shall include V2x\_GeneralTypes.h for the inclusion of general V2X type

*Comment* The content of the configuration data structure is implementation

V2X\_GN\_GEOUNICAST 0x00 --

V2X\_GN\_GEOANYCAST 0x01 --

V2X\_GN\_GEOBROADCAST 0x02 --

V2X\_GN\_TSB 0x03 --

V2X\_GN\_SHB 0x04 --

V2X\_GN\_DESTINATION\_ADDRESS 0x00 --

V2X\_GN\_DESTINATION\_AREA 0x01 --

*Description* Specifies the destination type for GeoNetworking packages. This is passed e.g. via

V2xFac and V2xBtp for the transmit path.

<span id="page-22-0"></span>⌋()

*Range*

*Available* 

<span id="page-22-1"></span>⌋()

**8.2.3 V2x\_GnDestinationType**

*Name* V2x\_GnDestinationType

*via* V2x\_GeneralTypes.h

**8.2.4 V2x\_GnAddressType**

*Kind* Type

*Derived from* uint64

**8.2.5 V2x\_GnAreaShapeType**

*Kind* Enumeration

*Name* V2x\_GnAreaShapeType

*Name* V2x\_GnAddressType

*Available via* V2x\_GeneralTypes.h

*Description* The GeoNetworking address.

**[SWS\_V2xM\_00035]**⌈

<span id="page-22-2"></span>⌋(SRS\_V2X\_00531)

**[SWS\_V2xM\_00113]**⌈

*Range*

**[SWS\_V2xM\_00112]**⌈

*Kind* Enumeration

23 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description* Specifies the shape type for GeoNetworking Areas.

V2X\_GN\_SHAPE\_CIRCLE 0x00 --

V2X\_GN\_SHAPE\_RECT 0x01 --

V2X\_GN\_SHAPE\_ELLIPSE 0x02 --

*Available via* V2x\_GeneralTypes.h

**8.2.6 V2x\_GnDestinationAreaType**

*Name* V2x\_GnDestinationAreaType

latitude

longitude

distanceA

distanceB

angle

shape

*Available via* V2x\_GeneralTypes.h

**8.2.7 V2x\_GnTxResultType**

**[SWS\_V2xM\_00114]**⌈

*Type* sint32

*Type* sint32

*Type* uint16

*Type* uint16

*Type* uint16

*Description* Definition of the GeoNetworking destination area

*Type* V2x\_GnAreaShapeType

*Comment* Shape type of the geometric area

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Comment* Distance a of the geometric shape [meters]

*Comment* Distance b of the geometric shape [meters]

*Comment* Angle of the geometric shape [degrees from North]

<span id="page-23-0"></span>⌋(SRS\_V2X\_00279)

**[SWS\_V2xM\_00036]**⌈

*Elements*

<span id="page-23-1"></span>⌋()

*Kind* Structure

24 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

GeoNetworking transmit has been rejected due

GeoNetworking transmit has been rejected due

GeoNetworking transmit has been rejected due

GeoNetworking transmit has been rejected due

GeoNetworking transmit has been rejected due

Security Profile for other message types that

Security Profile for other message types that

Security Profile for other message types that

have to be signed and encrypted

to maximum length exceedance

to maximum lifetime exceedance

to unsupported Traffic Class ID

to GeoArea exceeds max size

to unspecified reasons

have to be signed

are signed externally

V2X\_GNTX\_ACCEPTED -- GeoNetworking transmit has been accepted

*Name* V2x\_GnTxResultType

V2X\_GNTX\_E\_

V2X\_GNTX\_E\_

V2X\_GNTX\_E\_

successfully.

*via* V2x\_GeneralTypes.h

**8.2.8 V2x\_SecProfileType**

*Name* V2x\_SecProfileType

*via* V2x\_GeneralTypes.h

V2X\_SECPROF\_OTHER\_

V2X\_SECPROF\_OTHER\_

V2X\_SECPROF\_OTHER\_

SIGNED --

SIGNED\_EXTERNAL --

SIGNED\_ENCRYPTED --

*Description* Used to describe the security service invoked by V2xM

**[SWS\_V2xM\_00038]**⌈

*Kind* Enumeration

MAXSDUSIZEOVFL --

MAXPACKETLIFETIME --

V2X\_GNTX\_E\_TCID --

MAXGEOAREASIZE --

V2X\_GNTX\_E\_UNSPECIFIED --

*Description* The result code used to specify if a V2xGn\_Transmit has been processed

V2X\_SECPROF\_CAM -- Cam Security Profile

V2X\_SECPROF\_DENM -- Denm Security Profile

*Kind* Enumeration

*Range*

*Available* 

<span id="page-24-0"></span>⌋()

*Range*

*Available* 

⌋(SRS\_V2X\_00406)

25 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Destination buffer too small for security operation data

<span id="page-25-0"></span>**8.2.9 V2x\_SecReturnType**

*Name* V2x\_SecReturnType

V2X\_E\_

*via* V2x\_GeneralTypes.h

**[SWS\_V2xM\_00039]**⌈

*Kind* Type

*from* uint16

*Derived* 

*Range*

<span id="page-25-2"></span>⌋()

V2X\_E\_BUF\_OVFL --

**8.2.10 V2x\_MaximumPacketLifetimeType**

*Name* V2x\_MaximumPacketLifetimeType

buffered.

**8.2.11 V2x\_TrafficClassIdType**

*Name* V2x\_TrafficClassIdType

**[SWS\_V2xM\_00043]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2x\_GeneralTypes.h

*Description* Used for return values of security related functions

V2X\_E\_OK -- Return with success

V2X\_E\_NOT\_OK -- Failure during operation

UNVERIFIED -- Message has not been verified. Used for VoD

output

**[SWS\_V2xM\_00115]**⌈

*Kind* Enumeration

*Range*

*Available* 

<span id="page-25-1"></span>⌋()

26 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

0..6300 -- Valid values

6301..uint16 Max Value -- Invalid

*Description* Specifies the maximum tolerable time (in seconds) a GeoNetworking packet can be

0..63 -- Valid values

64..uint8 Max Value -- Invalid

*Description* Requirements on packet transport coming from ITS Facilities layer

V2X\_SCH4 172 Service channel 4

V2X\_SCH3 174 Service channel 3

V2X\_SCH1 176 Service channel 1

V2X\_SCH2 178 Service channel 2

*Description* Specifies the channel type to use. Channels from ITS-G5A and ITS-G5B are used.

V2X\_CCH 180 Control channel

Values matching IEEE 802.11-2012 channel numbers.

*Range*

<span id="page-26-0"></span>⌋()

*Range*

*Available* 

<span id="page-26-1"></span>⌋()

*Range*

*Available via* V2x\_GeneralTypes.h

**8.2.12 V2x\_ChanType**

*Name* V2x\_ChanType

*via* V2x\_GeneralTypes.h

**[SWS\_V2xM\_00045]**⌈

*Kind* Enumeration

**8.2.13 V2x\_GnUpperProtocolType**

*Name* V2x\_GnUpperProtocolType

V2X\_ANY -- Unspecified

V2X\_IPV6 -- IPv6 header

*Description* Specifies the GeoNetworking payload.

*Available via* V2x\_GeneralTypes.h

*Kind* Enumeration

**[SWS\_V2xM\_00044]**⌈

27 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

V2X\_BTPA -- Transport protocol: BTP-A (for interactive packet transport).

V2X\_BTPB -- Transport protocol: BTP-B (for non-interactive packet transport).

<span id="page-27-0"></span>⌋()

*Elements*

⌋()

**8.2.14 V2x\_GnLongPositionVectorType**

*Name* V2x\_GnLongPositionVectorType

gnAddress

timestamp

latitude

longitude

pai

speed

heading

*Available via* V2x\_GeneralTypes.h

*Type* V2x\_GnAddressType

*Type* uint32

*Type* sint32

*Type* sint32

*Type* boolean

*Type* sint16

*Type* uint16

*Comment* Speed [1/100 m/s]

*Comment* Heading [1/10 degrees]

*Description* Position-related information as defined within [25] chapter 9.5.2.

*Comment* Timestamp [ms]

*Comment* GeoNetworking Address

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Comment* Positional accuracy indicator

**[SWS\_V2xM\_00046]**⌈

*Kind* Structure

28 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-28-0"></span>**8.2.15 V2x\_PseudonymType**

*Name* V2x\_PseudonymType

*via* V2x\_GeneralTypes.h

**8.3 Function definitions**

*Service Name* V2xM\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* V2xM.h

**[SWS\_V2xM\_00116]** ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_V2xM\_00057]**⌈

*Kind* Type

*from* uint64

*Derived* 

*Available* 

<span id="page-28-2"></span>modules.

*Syntax*

⌋()

**8.3.1 V2xM\_Init**

**[SWS\_V2xM\_00070]**⌈

<span id="page-28-1"></span>⌋()

29 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description* Pseudonym, derived from Pseudonym Certificates. The pseudonym is distributed to

This is a list of functions provided for upper layer modules and other V2X stack

void V2xM\_Init (

)

*Description* Initializes the V2xM module.

const void \* CfgPtr

*Parameters (in)* CfgPtr ConfigPtr Pointer to the selected configuration set.

different modules to support privacy within the V2X System to the outside world.

The function shall store the access to the configuration structure for subsequent API

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (in)* VersionInfoPtr Pointer to store the version information of this module.

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

The Configuration pointer configPtr shall always have a NULL\_PTR value⌋

void V2xM\_GetVersionInfo (

*Description* Provides the version information of this module.

<span id="page-29-1"></span>development error V2XM\_E\_PARAM\_POINTER. ⌋ ( )

**8.3.3 V2xM\_GetPositionAndTime**

*Service Name* V2xM\_GetPositionAndTime

)

calls. ⌋ ( )

*Syntax*

⌋()

**[SWS\_V2xM\_00118]** ⌈

**8.3.2 V2xM\_GetVersionInfo**

*Service Name* V2xM\_GetVersionInfo

)

<span id="page-29-0"></span>(SRS\_BSW\_00414)

**[SWS\_V2xM\_00071]**⌈

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* V2xM.h

**[SWS\_V2xM\_00120]** ⌈

**[SWS\_V2xM\_00072]**⌈

*Service ID [hex]* 0x03

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

30 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Std\_ReturnType V2xM\_GetPositionAndTime (

V2xM\_PositionAndTimeType\* Poti

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* Std\_Return-

*Available via* V2xM.h

**[SWS\_V2xM\_00122]** ⌈

**[SWS\_V2xM\_00123]** ⌈

**[SWS\_V2xM\_00125]**⌈

*Syntax*

<span id="page-30-0"></span>**8.3.4 V2xM\_GetRefTimePtr**

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* V2xM\_GetRefTimePtr

)

E\_NOT\_OK. ⌋ ( )

Type

*Parameters* 

⌋()

31 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

E\_NOT\_OK: request failed

*Parameters (out)* RefTimePtr Pointer to the current time information.

*Return value* Std\_ReturnType E\_OK: request successful

*Parameters (out)* Poti Current position and time information including positional error

E\_OK: request successful

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter Poti

Std\_ReturnType V2xM\_GetRefTimePtr (

const uint32\*\* RefTimePtr

for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋ ( )

E\_NOT\_OK: Time and/or position not available.

information.

*Description* Provides the instantaneous position information.

*Description* Provides a pointer to the time reference of the V2X-Stack.

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter RefTimePtr for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

V2x\_SecReturnType V2xM\_V2xGn\_ReqEncap (

V2x\_SecProfileType SecProfile, uint16 UnsecuredDataLength, const uint8\* UnsecuredDataPtr, uint16\* SecuredDataLength, uint8\* SecuredDataPtr

uint16 TransactionId16,

*Available via* V2xM.h

**[SWS\_V2xM\_00127]** ⌈

**[SWS\_V2xM\_00128]** ⌈

**[SWS\_V2xM\_00074]**⌈

**8.3.5 V2xM\_V2xGn\_ReqEncap**

*Name* V2xM\_V2xGn\_ReqEncap

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Transaction

Unsecured

Unsecured

SecuredData Length

E\_NOT\_OK. ⌋ ( )

⌋()

<span id="page-31-0"></span>⌋ ( )

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*(in)*

*[hex]* 0x06

32 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

SecProfile The security profile to use for encapsulation

DataLength The length of the data to use for encapsulation

DataPtr The pointer to the data to use for encapsulation

Id16 The request identifier that the client can use to match the response

the secured data SecuredDataPtr at output direction.

The length pointer containing the maximum length of secured data SecuredDataPtr at input direction. Shall contain the actual size of

V2X\_E\_BUF\_OVFL: SecuredDataLength is too small for security

SecuredData

ReturnType

the result.

*Available via* V2xM\_V2xGn.h

**[SWS\_V2xM\_00131]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00132]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00133]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00134]** ⌈

<span id="page-32-0"></span>V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00075]**⌈

*Syntax*

**8.3.6 V2xM\_V2xGn\_ReqDecap**

*Service Name* V2xM\_V2xGn\_ReqDecap

⌋(SRS\_V2X\_00406, SRS\_V2X\_00407)

*Parameters* 

*Description*

*(out)* None

*Return value* V2x\_Sec-

Ptr The pointer where the secured data shall be put.

V2X\_E\_OK: request successful V2X\_E\_NOT\_OK: request failed

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter UnsecuredDataPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter SecuredDataLength for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter SecuredDataPtr for being valid. If the check fails, the function shall raise the

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

This function is called by the V2xGn to sign and/or encrypt a message. An

asynchronous V2xGn\_V2xM\_EncapConfirmation call will be used to notify V2xGn of

operation result data

33 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

V2x\_SecReturnType V2xM\_V2xGn\_ReqDecap (

uint32 TransactionId32, uint16 SecuredDataLength, const uint8\* SecuredDataPtr,

uint16\* UnsecuredDataLength, uint8\* UnsecuredDataPtr,

uint64\* CertificateId,

uint32\* ItsAid, uint8\* SspLength, uint8\* SspBits

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Transaction

SecuredData

SecuredData

Unsecured DataLength

Unsecured

ReturnType

of the result.

SecReport The security report.

SspBits The SSP bits

ItsAid The numerical value of the ITS-AID

SspLength The length (in octets, up to 31) of the SSP bits

V2X\_E\_OK: request successful V2X\_E\_NOT\_OK: request failed

security operation result data

V2X\_E\_UNVERIFIED: VOD is being used

asynchronous V2xGn\_V2xM\_DecapConfirmation call will be used to notify V2xGn

This function is called by the V2xGn to decrypt and verify a message. An

V2X\_E\_BUF\_OVFL: UnsecuredDataLength is too small for

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*(out)* None

*Return value* V2x\_Sec-

*Available via* V2xM\_V2xGn.h

**[SWS\_V2xM\_00137]** ⌈

*(in)*

*[hex]* 0x07

V2xM\_SecReportType\* SecReport,

Id32 Transaction Id of the received Packet

Length The length of the data to decrypt and verify

Ptr The pointer to the data to decrypt and verify

used length (outgoing direction)

DataPtr The pointer where the decrypted /verified data shall be put

CertificateId The identification of the used for verification (by certificate hash)

The pointer to the data length of the unsecured data. Shall contain the maximum available length (incoming direction) and the actual

34 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter SecuredDataPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter UnsecuredDataLength for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter UnsecuredDataPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter SecReport for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter CertificateId for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter ItsAid for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return V2X\_E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter SspLength for being valid. If the check fails, the function shall raise the development

error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00138]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00139]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00140]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00183]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00184]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00185]** ⌈

**[SWS\_V2xM\_00186]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00187]** ⌈

⌋ ( )

35 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter Ssp

for being valid. If the check fails, the function shall raise the development error

V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return V2X\_E\_NOT\_OK.

Std\_ReturnType V2xM\_TriggerPseudonymChange (

*Return value* Std\_ReturnType E\_OK: request successful

and update the identity of the V2X-Stack to the adjacent modules. ⌋ ( )

*Description* This function is called by the V2xFac, V2xGn or another entity to change the

The function V2xM\_TriggerPseudonymChange shall trigger the pseudonym change

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

[SWS\_V2xM\_00144]⌈ If the pseudonym change is locked E\_NOT\_OK shall be

E\_NOT\_OK: request failed

Pseudonym used by the V2X-Stack, e.g. due to a GeoNetworking address conflict.

**8.3.7 V2xM\_TriggerPseudonymChange**

*Service Name* V2xM\_TriggerPseudonymChange

void

)

<span id="page-35-0"></span>⌋ ( )

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

**[SWS\_V2xM\_00077]**⌈

*[hex]* 0x08

*(in)* None

*(inout)* None

*(out)* None

*Available via* V2xM.h

**[SWS\_V2xM\_00142]** ⌈

**[SWS\_V2xM\_00143]** ⌈

E\_NOT\_OK. ⌋ ( )

returned ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

36 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

E\_NOT\_OK: request failed

<span id="page-36-0"></span>**8.3.8 V2xM\_LockPseudonymChange**

*Service Name* V2xM\_LockPseudonymChange

)

uint16 Duration, uint64\* HandleId

*Parameters (in)* Duration Number of seconds to lock

*(out)* HandleId Handle to unlock manually

*Return value* Std\_ReturnType E\_OK: request successful

the pseudonym change.

the pseudonym. The requirements from [\[22\]](#page-9-10) shall apply.⌋ ( )

*Description* This function is called by V2xGn or from the Application Service Interface to lock

The function V2xM\_LockPseudonymChange shall prevent the module from changing

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter HandleId for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

Std\_ReturnType V2xM\_LockPseudonymChange (

**[SWS\_V2xM\_00078]**⌈

*Service ID [hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Available via* V2xM.h

**[SWS\_V2xM\_00145]** ⌈

**[SWS\_V2xM\_00146]** ⌈

**[SWS\_V2xM\_00147]** ⌈

**[SWS\_V2xM\_00079]**⌈

**8.3.9 V2xM\_UnlockPseudonymChange**

*Service Name* V2xM\_UnlockPseudonymChange

E\_NOT\_OK. ⌋ ( )

*Syntax*

*Parameters* 

*Parameters* 

⌋()

<span id="page-36-1"></span>⌋ ( )

37 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Std\_ReturnType V2xM\_UnlockPseudonymChange (

*Parameters (in)* HandleId Handle to unlock manually, available from LockPseudonym Change function.

> E\_OK: request successful E\_NOT\_OK: request failed

*Description* This function is called by V2xGn or from the Application Service Interface to

The function V2xM\_UnlockPseudonymChange shall allow the module to change the

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter HandleId for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK. ⌋ ( )

unlock the pseudonym change.

uint64 HandleId

)

*Service ID [hex]* 0x0a

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* V2xM.h

**[SWS\_V2xM\_00149]** ⌈

pseudonym again.⌋ ( )

**[SWS\_V2xM\_00150]** ⌈

**[SWS\_V2xM\_00151]** ⌈

**[SWS\_V2xM\_00080]**⌈

*Syntax*

<span id="page-37-0"></span>**8.3.10 V2xM\_V2xGn\_SetGlobalRxParams**

*Service Name* V2xM\_V2xGn\_SetGlobalRxParams

)

E\_NOT\_OK. ⌋ ( )

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

38 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

void V2xM\_V2xGn\_SetGlobalRxParams (

const V2x\_ChanType\* Channel

const uint16\* Cbr\_Gs,

*Service ID [hex]* 0x0b

*(inout)* None

*Parameters (out)* None

*Return value* None

**[SWS\_V2xM\_00154]** ⌈

**[SWS\_V2xM\_00155]** ⌈

**[SWS\_V2xM\_00156]** ⌈

**[SWS\_V2xM\_00081]**⌈

*Service ID [hex]* 0x0c

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Available via* V2xM\_V2xGn.h

development error V2XM\_E\_UNINIT. ⌋ ( )

V2XM\_E\_PARAM\_POINTER.⌋ ( )

<span id="page-38-0"></span>error V2XM\_E\_PARAM\_POINTER. ⌋ ( )

)

**8.3.11 V2xM\_V2xGn\_GetGlobalTxParams**

*Service Name* V2xM\_V2xGn\_GetGlobalTxParams

uint16\* Cbr

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Cbr\_Gs List of current channel busy values

Channel List of channel types to that the busy values belong to

*Description* This function is called by V2xGn to set the current channel busy percentage for

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter Cbr\_G for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter Channel for being valid. If the check fails, the function shall raise the development

> void V2xM\_V2xGn\_GetGlobalTxParams ( const V2x\_ChanType\* channel,

the specified channel

39 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Parameters (in)* channel List of channels

the specified channel

CBR values for the specific list of channels. ⌋ ( )

development error V2XM\_E\_UNINIT. ⌋ ( )

V2XM\_E\_PARAM\_POINTER. ⌋ ( )

**8.3.12 V2xM\_CalcDistance**

*Service Name* V2xM\_CalcDistance

)

<span id="page-39-0"></span>error V2XM\_E\_PARAM\_POINTER. ⌋ ( )

*Parameters (out)* Cbr List of current channel busy values (in tenths of a percent) for the

*Description* This function is called by V2xGn to get the current channel busy percentage for

The function V2xM\_V2xGn\_GetGlobalTxParams shall change provide a list with

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter Cbr

for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter Channel for being valid. If the check fails, the function shall raise the development

Std\_ReturnType V2xM\_CalcDistance (

sint32 LatitudeA, sint32 LongitudeA, sint32 LatitudeB, sint32 LongitudeB, float32\* Distance

specified channel type

*Parameters* 

⌋()

*(inout)* None

*Return value* None

**[SWS\_V2xM\_00158]** ⌈

**[SWS\_V2xM\_00159]** ⌈

**[SWS\_V2xM\_00160]** ⌈

**[SWS\_V2xM\_00161]** ⌈

**[SWS\_V2xM\_00176]**⌈

*Service ID [hex]* 0x0e

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Available via* V2xM\_V2xGn.h

40 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

LatitudeA Latitude of geographical point A

LongitudeA Longitude of geographical point A

LatitudeB Latitude of geographical point B

LongitudeB Longitude of geographical point B

*(out)* Distance Distance between geographical points A and B [m]

range

assumption that they are on elevation 0.

*Description* Calculates the distance between two geographical points on earth with the

If development error detection is enabled: the function shall check the parameter Distance for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

boolean V2xM\_CalcHeadingInTolerance (

float32 Heading1, float32 Heading2, float32 Tolerance

Heading1 First heading value

Heading2 Second heading value

E\_OK: Calculation ok

E\_NOT\_OK: Calculation failed, input parameters out of

41 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Tolerance Allowed tolerance between heading values

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* V2xM.h

**[SWS\_V2xM\_00181]** ⌈

**[SWS\_V2xM\_00178]**⌈

*Service ID [hex]* 0x0f

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

**8.3.13 V2xM\_CalcHeadingInTolerance**

)

*Service Name* V2xM\_CalcHeadingInTolerance

⌋(SRS\_V2X\_00280)

<span id="page-40-0"></span>⌋ ( )

*Syntax*

*Return value* Std\_ReturnType

radius of the protected zone in meter, use default value of

FALSE: diff of headings is outside tolerance

*Return value* boolean TRUE: diff of headings is within tolerance

*Available via* V2xM.h

**[SWS\_V2xM\_00182]**⌈

*Service ID [hex]* 0x10

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* V2xM.h

**[SWS\_V2xM\_00190]** ⌈

be enabled. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**8.3.14 V2xM\_SetTollingZoneInformation**

*Service Name* V2xM\_SetTollingZoneInformation

protectedZone

protectedZone

protectedZone

Radius

)

<span id="page-41-0"></span>⌋()

*Syntax*

*Description* Calculates if difference of heading values are within a tolerance value

void V2xM\_SetTollingZoneInformation ( sint32 protectedZoneLatitude, sint32 protectedZoneLongitude, uint32 protectedZoneRadius,

Latitude Latitude of the tolling zone

Longitude Longitude of the tolling zone

55m if not known

protectedZoneID ID of the tolling zone, use 0xFFFFFFFF if not known

uint8 protectedZoneID

42 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The V2xM Module shall check the provided positional information. In case of a distance less than given in protectedZoneRadius, tolling zone power reduction shall

*Description* Set available tolling zone information. This is done from V2xFac that receives this

information via CAM messages.

**[SWS\_V2xM\_00170]** ⌈

**[SWS\_V2XM\_20460]** ⌈

Used for handling of tolling zone power reduction.

power reduction shall be switched off. ⌋()

be updated except by a firmware update).

<span id="page-42-1"></span>**8.4 Call-back notifications**

**8.4.1 CSM callback interfaces**

**8.5 Scheduled functions**

<span id="page-42-3"></span>**8.5.1 V2xM\_MainFunction**

*Service ID [hex]* 0x0D

*Service Name* V2xM\_MainFunction

**[SWS\_V2xM\_00163]** ⌈

<span id="page-42-2"></span>⌋ (SRS\_BSW\_00457)

**[SWS\_V2xM\_00164]**⌈

*Syntax*

<span id="page-42-0"></span>based on the CEN-DSRC mitigation CAM content. ⌋()

If the distance to a Tolling Zone position given by V2xM\_SetTollingZoneInformation is less than the distance given in protectedZoneRadius, the module shall push that to the WEthTrcv via the API EthIf\_SetRadioParams so that WEthTrcv is able to reduce output power of specific packets. If the position drops out of the range, tolling zone

The V2X Management module shall implement a protected zone center position list. The minimum is to build in the official list provided by the ASECAP (not supposed to

Protected Zones with identical protectedZone ID may be seen as a single station. In case the ASECAP database and the CEN-DSRC mitigation CAMs contains a valid protection zone with the identical protectedZone ID mitigation shall be done only

If the V2xM module uses the Csm module asynchronously to calculate or verify the signatures, V2xM shall provide callback functions according to Csm\_CallbackType.

43 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

void V2xM\_MainFunction (

void

)

*Description* Scheduled MainFunction of V2xM

Used for pushing DCC information to adjacent V2X modules. ⌋ ( )

Used for polling state of asynchronous security functions of CSM. ⌋ ( )

<span id="page-43-0"></span>Used for automatic unlocking of pseudonym changes if locking interval is due. ⌋ ( )

<span id="page-43-1"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core

*File Description*

the hash.

Used for polling DCC information via EthIf\_GetChanRxParamsAPI call from Wireless

*Available via* SchM\_V2xM.h

⌋()

**[SWS\_V2xM\_00165]** ⌈

**[SWS\_V2xM\_00166]** ⌈

**[SWS\_V2xM\_00167]** ⌈

**[SWS\_V2xM\_00168]** ⌈

**[SWS\_V2xM\_00169]** ⌈

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

*API Function Header* 

Csm\_KeyElementGet Csm.h

Generate Csm.h

Csm\_Random-

Csm\_Signature-

**[SWS\_V2xM\_00092]**⌈

Ethernet Transceiver Driver. ⌋ ( )

Used for cyclic pseudonym change. ⌋ ( )

44 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Csm\_Hash Csm.h Uses the given data to perform the hash calculation and stores

Csm\_KeyElementSet Csm.h Sets the given key element bytes to the key identified by keyId.

Generate Csm.h Generate a random number and stores it in the memory

result pointer.

Retrieves the key element bytes from a specific key element of the key identified by the keyId and stores the key element in the

Uses the given data to perform the signature calculation and stores the signature in the memory location pointed by the

memory location pointed by the key pointer.

location pointed by the result pointer.

Read values related to the receive direction of the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the

Set values related to the receive direction of a transceiver's wireless channel. For example, this could be a channel

Set values related to the transmit direction of a transceiver's wireless channel. For example, this could be the bitrate of a

Set values related to a transceiver's wireless radio. For example, this could be the selection of the radio settings

This function is called by the V2xM when not all modules are OK with the pseudonym change and the change is to be rolled

This function is called by the V2xM when all modules are OK

By this API primitive the V2xFac module gets an indication that the given Pseudonym and hereby the StationId is about to be

By this API primitive the V2xFac module gets an indication of

By this API primitive the V2xFac module gets an indication of

This function is called by the V2xM when not all modules are OK with the pseudonym change and the change is to be rolled

This function is called by the V2xM when all modules are OK

This function is called by the V2xM when a decapsulation has

with the pseudonym change and the change is to be

with the pseudonym change and the change is to be

the current operation state of the CA Basic Service.

the current TGenCamDcc value.

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature is

channel.

EthIf\_SetPhysAddr EthIf.h Sets the physical source address used by the indexed controller.

(channel, ...).

RAM block.

NV block.

committed.

changed

back.

committed.

been finished.

back.

V2xFac\_ V2xM.h

V2xFac\_ V2xM.h

V2xFac\_ V2xM.h

V2xFac\_ V2xM.h

V2xFac\_ V2xM.h

V2xGn\_ V2xM.h

V2xGn\_ V2xM.h

V2xGn\_ V2xM.h

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status information.

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its corresponding

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its corresponding

EthIf\_GetChanRx-

EthIf\_SetChanRx-

EthIf\_SetChanTx-

EthIf\_SetRadio-

V2xFac\_V2xM\_Abort-PseudonymChange

V2xFac\_V2xM\_- CommitPseudonym-

V2xFac\_V2xM\_- PreparePseudonym-

V2xFac\_V2xM\_Set-CaBsOperation

V2xFac\_V2xM\_SetT-

V2xGn\_V2xM\_Abort-PseudonymChange

V2xGn\_V2xM\_Decap-

V2xGn\_V2xM\_- CommitPseudonym-

Change

Confirmation

GenCamDcc

Change

Change

Params EthIf.h

Params EthIf.h

Params EthIf.h

Params EthIf.h

generated with the given data.

average Channel Idle Time (CIT).

parameter like the frequency.

45 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

V2xGn\_V2xM\_Encap- V2xGn\_ This function is called by the V2xM when an encapsulation has

This function is called by the V2xM when a Pseudonym Change

occurs to prepare the change in every module using it.

This chapter defines all external interfaces which are required to fulfill an optional

Confirmation V2xM.h been finished.

V2xGn\_ V2xM.h

*File Description*

Det\_ReportError Det.h Service to report development errors.

\_u32 Efx.h This service computes the inverse cosine of a value.

\_s32 Efx.h This service computes the inverse sine of a value.

\_s32 Efx.h This service computes the cosine of an angle.

\_u32 Efx.h This service computes the square root of a value

TimerValue Gpt.h Delivers the current value of the desired GPT Predef Timer.

Mfl\_ArcCos\_f32 Mfl.h Returns the arc cosine of an angle, in the range of 0.0 through pi.

Mfl\_ArcSin\_f32 Mfl.h Returns the arc sine of an angle, in the range of -pi/2 through pi/2.

Mfl\_Sqrt\_f32 Mfl.h Returns the square root of the operand (ValSqrt), determined according to the following equation

Base) in standard format.

Base) in extended format.

Efx\_Sin\_s32\_s32 Efx.h This service computes the sine of an angle.

Mfl\_Cos\_f32 Mfl.h Calculates the cosine of the argument.

Mfl\_Sin\_f32 Mfl.h Calculates the sine of the argument.

Gpt\_StartTimer Gpt.h Starts a timer channel.

V2xGn\_V2xM\_- PreparePseudonym-

**8.6.2 Optional Interfaces**

functionality of the module.

**[SWS\_V2xM\_00093]**⌈

Efx\_ArcCos\_s32-

Efx\_ArcSin\_s32-

Efx\_Cos\_s32-

Efx\_Sqrt\_u32-

Gpt\_GetPredef-

StbM\_Get-

StbM\_Get-CurrentTime-

CurrentTime StbM.h

*API Function Header* 

Change

<span id="page-45-0"></span>⌋()

46 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

stamp is outdated on return of the function call).

StbM.h Returns a time value (Local Time Base derived from Global Time

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time

Exclusive Area to prevent interruption (i.e., the risk that the time

stamp is outdated on return of the function call).

Extended Note: This API shall be called with locked interrupts / within an

*Comment* Interfaces for Vehicle Data Provider (VDP) to get and set V2X related vehicle

0 E\_OK Operation successful

*Comment* Service to get the certificate expiration date of the long term certificates that expires

*Comment* Date is based on format Time32 that is specified in IEEE 1609.2 as

1 E\_NOT\_OK Operation failed

mentioned in [19].

information in the BSW V2X-Stack

*Operation* GetNextLongTermCertificateExpirationDate

in the nearest future.

ExpirationDate

*Type* uint32

*Direction* OUT

*Variation* --

*Operation* GetNextPseudonymCertificateExpirationDate

expires in the nearest future.

E\_OK E\_NOT\_OK

<span id="page-46-0"></span>⌋()

**8.7 Service Interfaces**

**8.7.1.1 V2xM\_Vdp**

**[SWS\_V2xM\_00095]**⌈ *Name* V2xM\_Vdp

*IsService* true

*Variation* --

*Variation* --

*Parameters*

*Possible Errors*

*Possible Errors*

<span id="page-46-1"></span>**8.7.1 Client-Server-Interfaces**

47 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Comment* Service to get the certificate expiration date of the pseudonym certificates that

*Comment* Date is based on format Time32 that is specified in IEEE 1609.2 as

*Comment* Time is based on TAI mod 2^32, where TAI is the number of elapsed TAI milliseconds since 2004-01-01 00:00:00.000.

*Variation* --

ExpirationDate

*Type* uint32

*Direction* OUT

*Variation* --

*Comment* Service to get the current reference time.

*Type* uint32

*Direction* OUT

*Variation* --

positionAndTime

E\_NOT\_OK

⌋(SRS\_V2X\_00412, SRS\_V2X\_00413, SRS\_V2X\_00190)

*Direction* IN

*Comment* --

*Variation* --

E\_OK E\_NOT\_OK

*Operation* SetPositionAndTime

E\_OK E\_NOT\_OK

Time32

*Operation* GetTime32

*Variation* --

*Parameters*

*Possible Errors*

*Variation* --

*Possible Errors* E\_OK

*Parameters*

mentioned in [19]

*Parameters*

*Possible Errors*

48 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Comment* Service for setting positional and time information relevant for the V2X-Stack

*Type* V2xM\_PositionAndTimeType

**8.7.1.2 V2xM\_PseudonymChange**

*Name* V2xM\_PseudonymChange

Duration

HandleId

E\_OK E\_NOT\_OK

HandleId

BSW-Stack.

*Comment* Interfaces for Applications to lock and unlock pseudonym changes within the V2X-

0 E\_OK Operation successful

*Comment* Service for locking the pseudonym change. See [SWS\_V2xM\_00078] for more

1 E\_NOT\_OK Operation failed

information about locking the pseudonym change.

*Type* uint16

*Comment* Duration to lock.

*Comment* HandleId for manual Unlock

*Direction* IN

*Variation* --

*Type* uint64

*Direction* OUT

*Variation* --

**[SWS\_V2xM\_00172]**⌈

*IsService* true

*Operation* Lock

*Variation* --

*Parameters*

*Possible Errors*

*Operation* Unlock

*Variation* --

*Parameters*

*Variation* --

*Possible Errors*

49 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Comment* Service for unlocking the pseudonym change. See [SWS\_V2xM\_00079] for more

information about locking the pseudonym change.

*Type* uint64

*Direction* IN

*Comment* HandleId to unlock

*Variation* --

*Comment* Security related interfaces for applications

incoming messages, to reduce ECU load.

*Type* V2xM\_SecReportType

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Interfaces for Applications to verify messages on demand instead of verify all

*Comment* TransactionId of the packet to be verified

*Possible Errors*

⌋()

E\_OK E\_NOT\_OK

*Name* V2xM\_Sec

TransactionId32

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

SecReport

E\_OK E\_NOT\_OK

*IsService* true

*Variation* --

*Possible Errors*

*Operation* Verify

*Variation* --

*Parameters*

*Possible Errors*

⌋()

**8.7.1.3 V2xM\_Sec**

**[SWS\_V2xM\_00173]**⌈

50 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

**8.7.1.4 V2xM\_GeoMath**

*IsService* true

*Variation* --

*Operation* Distance

*Variation* --

*Parameters*

*Possible Errors*

*Name* V2xM\_GeoMath

latitudeA

*Type* sint32

*Direction* IN

*Variation* --

*Type* sint32

*Direction* IN

*Variation* --

*Type* sint32

*Direction* IN

*Variation* --

*Type* sint32

*Direction* IN

longitudeB

latitudeB

longitudeA

*Comment* Interfaces for Applications to math functions

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Service for Calculating the distance between two geographical points

*Comment* Latitude of geographical point A

*Comment* Longitude of geographical point A

*Comment* Latitude of geographical point B

**[SWS\_V2xM\_00180]**⌈

51 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Comment* Longitude of geographical point B

*Variation* --

*Type* float32

*Direction* OUT

*Variation* --

*Type* float32

*Comment* First heading value

*Comment* Next heading value

*Direction* IN

*Variation* --

*Type* float32

*Direction* IN

*Variation* --

*Type* float32

*Direction* IN

*Variation* --

*Type* boolean

*Comment* Return value

*Direction* OUT

*Variation* --

tolerated

toleranceValue

heading2

E\_NOT\_OK

*Comment* Distance between geographical points A and B in [m].

*Comment* Service for Calculating if difference of heading values are within a tolerance value

distance

*Possible Errors* E\_OK

*Variation* --

*Parameters*

*Operation* HeadingInTolerance

heading1

52 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Comment* Tolerated difference between heading1 and heading2

successfully executed

*Possible Errors* E\_OK

**[SWS\_V2xM\_91000]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

<span id="page-52-0"></span>⌋()

E\_NOT\_OK

**8.7.2 Implementation Data Types**

*Name* V2xM\_SecReportType

**8.7.2.1 ImplementationDataType V2xM\_SecReportType**

V2X\_SECREP\_REVOKED\_

V2X\_SECREP\_INVALID\_MOBILITY\_

V2X\_SECREP\_SIGNER\_CERTIFICATE\_

V2X\_SECREP\_UNSUPPORTED\_

V2X\_SECREP\_INCOMPATIBLE\_

V2X\_SECREP\_UNENCRYPTED\_

Decapsulation (verify or decrypt)

53 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description* Used to describe the security report after invocation of security services for

V2X\_SECREP\_SUCCESS 0x00 Indicating security service has

V2X\_SECREP\_FALSE\_SIGNATURE 0x01 Indicating false signature

V2X\_SECREP\_INVALID\_CERTIFICATE 0x02 Indicating invalid certificate

CERTIFICATE 0x03 Indicating revoked certificate

V2X\_SECREP\_INVALID\_TIMESTAMP 0x05 Indicating invalid timestamp

V2X\_SECREP\_DUPLICATE\_MESSAGE 0x06 Indicating duplicate message

DATA 0x07 Indicating invalid mobility data

V2X\_SECREP\_UNSIGNED\_MESSAGE 0x08 Indicating unsigned message

NOT\_FOUND 0x09 Indicating signer certificate not

SIGNER\_IDENTIFIER\_TYPE 0x0a Indicating unsupported signer

PROTOCOL 0x0b Indicating incompatible protocol

MESSAGE 0x0c Indicating unencrypted message

V2X\_SECREP\_NONE 0xff Indicating no security service has

V2X\_SECREP\_DECRYPTION\_ERROR 0x0d Indicating decryption error

V2X\_SECREP\_INCONSISTENT\_CHAIN 0x04 Indicating inconsistent certificate

chain

found

identifier type

been executed.

*Variation* --

*via* Rte\_V2xM\_Type.h

*Name* V2xM\_PositionAndTimeType

latitude

longitude

altitude

speed

heading

timestamp

*Type* sint32

*Type* sint32

*Type* sint32

*Type* sint16

*Type* uint16

*Type* uint32

semiMajorConfidence

semiMinorConfidence

*Type* uint16

*Type* uint16

*Comment* Timestamp [ms]

*Comment* Altitude [1/100 m]

*Comment* Speed [1/100 m/s]

*Comment* Heading [1/10 degrees]

**[SWS\_V2xM\_00047]**⌈

*Kind* Structure

**8.7.2.2 ImplementationDataType V2xM\_PositionAndTimeType**

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Available* 

*Elements*

⌋()

54 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Comment* From position confidence ellipse

*Comment* From position confidence ellipse

*Comment* From position confidence ellipse

*Comment* Positional accuracy indicator

*Comment* Indicates that position information is valid

*Description* Position and time related information as defined within [25] chapter 8.2.

*Kind* ProvidedPort *Interface* V2xM\_GeoMath

*Kind* ProvidedPort *Interface* V2xM\_PseudonymChange

*Description* Service port for pseudonym lock and unlock requests.

*Description* Service port for geographical calculation requests.

semiMajorOrientation

pai

*Available via* Rte\_V2xM\_Type.h

**8.7.3.1 V2xM\_V2xM\_GeoMath**

*Name* V2xM\_GeoMath

**8.7.3.2 V2xM\_V2xM\_PseudonymChange**

*Name* V2xM\_PseudonymChange

**[SWS\_V2xM\_00192]**⌈

*Variation* --

**[SWS\_V2xM\_00193]**⌈

*Variation* --

*Variation* --

**8.7.3 Ports**

<span id="page-54-0"></span>⌋()

⌋()

⌋()

*Type* uint16

*Type* boolean

*Type* boolean

informationValid

55 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

**8.7.3.3 V2xM\_V2xM\_Sec**

*Name* V2xM\_Sec

*Kind* ProvidedPort *Interface* V2xM\_Sec

*Kind* ProvidedPort *Interface* V2xM\_Vdp

*Description* Service port for exchange of vehicle related data. This port is used by the Vehicle Data

*Description* Service port for security operations of V2X messages.

**[SWS\_V2xM\_00194]**⌈

*Variation* --

**8.7.3.4 V2xM\_V2xM\_Vdp**

Provider SW-C.

**[SWS\_V2xM\_00195]**⌈ *Name* V2xM\_Vdp

*Variation* --

⌋()

⌋()

56 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

«module» V2xBtp

V2xFac\_Init(const void \*)

V2xBtp\_Init(void\*)

<span id="page-56-0"></span>**9 Sequence diagrams**

«module» V2xM

<span id="page-56-1"></span>**9.1 V2xM\_Init – Time initialization**

V2xM\_GetRefTimePtr(Std\_ReturnType, uint32\*\* const\*)

**Figure 9-1: V2xM\_Init - Time initialization**

«module» V2xGn

V2xM\_Init(const void \*)

V2xGn\_Init(const void \*)

«module» EcuM

V2xM\_GetRefTimePtr(Std\_ReturnType, uint32\*\* const\*)

57 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» V2xFac

<span id="page-57-0"></span>**9.2 Position and time update V2xGn**

«module» V2xM

V2xM\_Vdp\_SetPositionAndTime(positionAndTime: V2xM\_PositionAndTimeType)

loop Every 100ms (V2xGn\_MainFunction)

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*)

Update ECU time (Gpt, StbM or other means)

Vehicle Data Provider SW-C

loop Application activation interval

**Figure 9-2: Position and time update V2xGn**

58 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» V2xGn

«module» V2xGn

<span id="page-58-0"></span>**9.3 Position and time update V2xFac**

«module» V2xFac

«module» V2xBtp

V2xGn\_Transmit(V2x\_GnTxResultType, uint16, const V2xGn\_TxParamsType\*, uint16)

V2xBtp\_CopyTxData(Std\_ReturnType, uint16, uint8\*, uint16\*\*)

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const uint8\*)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xBtp

Timestamp comparison()

V2xBtp\_RxIndication(uint32, const V2xBtp\_RxParamsType\*, uint16, const uint8\*)

Check CAM generation()

Generate CAM()

«module» V2xM

loop V2xFac\_CaBs\_MainFunction

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*)

<span id="page-58-1"></span>**Figure 9-3: Position and time update V2xFac**

**9.4 Time handling at reception**

<span id="page-58-2"></span>Figure 9-4 – Time handling at reception

**9.5 Initialization of Wireless Drivers**

V2xGn\_RxIndication()

«module» V2xGn

«module» EthIf

alt Timestamp [valid]

59 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The Initialization of the Wireless Ethernet Driver and the Wireless Ethernet

Transceiver Driver shall be done as depicted in [Figure 9-5.](#page-59-0)

AUTOSAR CP R19-11

Update position and time in GN header()

Packet transmission via EthIf()

Protocol operations()

V2xFac\_V2xApplRxIndication\_xxx()

«module» V2X Application SW-C

«module» V2xFac

60 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-59-0"></span>Figure 9-5: WEth and WEthTrcv initialization

<span id="page-60-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

<span id="page-60-2"></span>meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [8.](#page-20-0)

*Module Description* Configuration of the V2xM (V2XManagement) module.

<span id="page-60-4"></span>V2xMGeneral 1 General configuration of V2xM module.

V2xM.

**10.1.1 Variants**

**10.1.2 V2xM**

*SWS Item* 

<span id="page-60-3"></span>(SRS\_BSW\_00345)

*Included Containers* 

**10.1.3 V2xMConfig**

*Module Name V2xM*

*Post-Build Variant Support* false

*Supported Config Variants* VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_V2xM\_00001 :** 

*Container Name* V2xMConfig

*Parent Container* V2xM

*Configuration Parameters* 

*Included Containers* 

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-60-1"></span>Chapter 10.2 specifies additionally published information of the module V2xM.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xM\_00191]** ⌈ The V2xM module only supports VARIANT-PRE-COMPILE ⌋

V2xMConfig 1 This container contains the configuration parameters and sub

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR V2xM module.

V2xMSecurityConfig 1 Configuration of the security services of V2xM.

containers of the AUTOSAR V2xM module.

61 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-61-0"></span>**10.1.4 V2xMSecurityConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00007 :** 

*Parent Container* V2xMSecurityConfig

*Name* V2xMSignatureGenerationConfigRef

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00003 :** 

*Parent Container* V2xMSecurityConfig

*Scope / Dependency* scope: local

*Parent Container* V2xMConfig

*SWS Item* **ECUC\_V2xM\_00002 :**  *Container Name* V2xMSecurityConfig

*SWS Item* **ECUC\_V2xM\_00005 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xM\_00004 :** 

*Parent Container* V2xMSecurityConfig

*Parent Container* V2xMSecurityConfig

*Description* Configuration of the security services of V2xM.

*Value Configuration Class Pre-compile time* X All Variants

certificates.

*Description* Switches the Verification on Demand (VoD) ON or OFF.

true: enabled (ON)

false: disabled (OFF)

*Link time* -- *Post-build time* --

*Description* Reference to NVRAM block containing the none volatile data of long term

*Name* V2xMSecurityNvMBlockDescriptorLongTermCertificates

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Link time* -- *Post-build time* --

*Name* V2xMSecurityNvMBlockDescriptorPseudonymCertificates

pseudonym certificates.

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to NVRAM block containing the none volatile data of

*Link time* -- *Post-build time* --

*Description* Select CSM service configuration that is used for authentication.

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xMSecurityVerificationOnDemand

62 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Type* Reference to [ CsmSignatureGenerateConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ CsmSignatureVerifyConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Select CSM service configuration that is used for authentication.

*Link time* -- *Post-build time* --

*Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-62-0"></span>*No Included Containers* 

**10.1.5 V2xMGeneral**

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00008 :** 

*SWS Item* **ECUC\_V2xM\_00009 :**  *Name* V2xMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xM\_00015 :**  *Name* V2xMMainFunctionPeriod

*Type* EcucFloatParamDef

[s]

*Description* General configuration of V2xM module.

OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* V2xMGeneral

*Parent Container* V2xMGeneral

*Parent Container* V2xM

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xMGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00006 :** 

*Parent Container* V2xMSecurityConfig

*Name* V2xMSignatureVerifyConfigRef

63 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description* This parameter defines the schedule period of V2xM\_MainFunction.Unit:

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

true: enabled (ON)

false: disabled (OFF)

*Link time* -- *Post-build time* --

*Range* ]0 .. 0.1[ *Default value* 0.1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xMGeneral

*Scope / Dependency* scope: local

*Parent Container* V2xMGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_V2xM\_00011 :**  *Name* V2xMNvMBlockDescriptor

*Multiplicity* 0..1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_V2xM\_00013 :** 

*Name* V2xMGptChannelConfigurationRef

*Description* Reference to General Purpose Timer.

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00010 :**  *Name* V2xMVersionInfoApi *Parent Container* V2xMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xM\_00012 :**  *Name* V2xMEthIfCtrlRef *Parent Container* V2xMGeneral

*Value Configuration Class Pre-compile time* X All Variants

Module.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

true: enabled (ON)

false: disabled (OFF)

*Link time* -- *Post-build time* --

should be read and written to.

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ GptChannelConfiguration ]

*Link time* -- *Post-build time* --

*Description* Reference to NVRAM block containing the none volatile data.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to EthIf controller where the channel and radio parameters

*Description* Enable/disables the API for reading the version information of the V2xM

64 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

65 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-65-0"></span>**11 Not applicable requirements**

66 of 66 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -